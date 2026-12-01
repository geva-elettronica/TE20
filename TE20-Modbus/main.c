#include "define.h"
#include <avr/interrupt.h>
#include <avr/power.h>
#include <avr/pgmspace.h>
#include <util/delay.h>
/*
	TE20-Modbus - termostato fan-coil stand-alone, configurabile via Modbus RTU.

	Il termostato regola da solo (valvola + ventilatore a 3 velocita'); dal bus
	si leggono le misure e si scrivono le impostazioni. Mappa registri completa
	in docs/modbus-register-map.md.

	MODALITA' (registro 10, NON salvata: all'accensione vale sempre 2)
	  0 = CheckOut        tasti disabilitati, setpoint e ventola max di CheckOut
	  1 = CheckIn         tasti disabilitati, setpoint e ventola max di CheckIn
	  2 = Camera occupata tasti attivi: +/- spostano il setpoint (entro +/- range),
	                      il tasto ventola sceglie AUTO / 1 / 2 / 3 fino al massimo impostato
	  Al cambio di modalita' le scelte dell'ospite (registri 11 e 12) si azzerano.

	EEPROM SENZA RALLENTARE IL BUS
	  Le impostazioni (registri 16..27) vivono nei registri Modbus. eePump(), a ogni
	  giro del main, confronta UN byte con la EEPROM e se diverso avvia la scrittura
	  senza attenderne la fine (~3.4 ms gestiti dall'hardware): nessuna attesa nel loop.

	FIX RS485 TRANSITORI TxEn (come TR20):
	- ISR split: UDRE_vect per byte successivi, TX_vect (TXC) per disabilitare TxEn
	  solo DOPO che ultimo byte e' completamente uscito (NO busy-waiting in interrupt!)
	- PetitModbus: reset buffer su CRC error per scartare caratteri spuri da transitori
	- TX_BUFFER_SIZE 100 byte per messaggi Modbus lunghi
*/
// V2, clock 8MHz (fuse CKDIV8 + CLKPR /2) per bootloader V6, UBRR riscalati
// V3, termostato stand-alone: 3 modalita' (CheckOut/CheckIn/Occupata), impostazioni
//     via Modbus salvate in EEPROM senza bloccare, tick Modbus agganciato al timer 1 ms,
//     lettura SHT4x non bloccante, stato finestra/temperatura/umidita'/luce sul bus.
#define Ver 3

// ---------------------------------------------------------------- Registri Modbus
#define REG(n)  (PetitRegisters[n].ActValue)

// Sola lettura (aggiornati dal firmware)
#define R_VER      0    // versione firmware
#define R_TEMP     1    // temperatura ambiente, decimi di grado (con offset)
#define R_RH       2    // umidita' relativa %
#define R_LIGHT    3    // luce ambiente 0..100
#define R_IN       4    // bit0 In1, bit1 In2, bit2 finestra aperta
#define R_FAN      5    // velocita' ventola attiva 0..3
#define R_VALVE    6    // valvola 0/1
#define R_SP       7    // setpoint attivo, decimi di grado
                        // 8 riservato
#define R_STATUS   9    // bit0 richiesta, bit1 guasto sensore, bit2 fermo per finestra
// Comandi (non salvati)
#define R_MODE     10   // 0 CheckOut, 1 CheckIn, 2 Occupata (default all'accensione)
#define R_GOFF     11   // spostamento setpoint ospite, decimi (con segno)
#define R_GFAN     12   // ventola scelta dall'ospite: 0 AUTO, 1..3
#define R_CMD      13   // bit0 = beep di identificazione (si azzera da solo)
// Impostazioni salvate in EEPROM: R_CFG + indice C_xxx
#define R_CFG      16

#define C_SP_CO    0    // setpoint CheckOut (decimi)
#define C_FAN_CO   1    // ventola max CheckOut 0..3 (0 = impianto spento)
#define C_SP_CI    2    // setpoint CheckIn
#define C_FAN_CI   3    // ventola max CheckIn
#define C_SP_OC    4    // setpoint Camera occupata
#define C_FAN_OC   5    // ventola max Camera occupata
#define C_SEASON   6    // 0 inverno (riscalda), 1 estate (raffresca)
#define C_HYST     7    // isteresi, decimi
#define C_GRANGE   8    // escursione max setpoint ospite +/-, decimi
#define C_TOFS     9    // correzione temperatura, decimi (con segno)
#define C_BRMIN    10   // luminosita' minima display 0..100
#define C_OPT      11   // opzioni, vedi OPT_xxx
#define CFG_N      12

#define CFG(n)  REG(R_CFG + (n))

#define OPT_WIN_INV  0  // finestra aperta con ingresso a 0 (default: aperta con In1 = 1)
#define OPT_WIN_OFF  1  // ignora il contatto finestra
#define OPT_NO_BEEP  2  // tasti senza suono (resta la vibrazione)

static const int16_t cfgMin[CFG_N] PROGMEM = {  50, 0,  50, 0,  50, 0, 0,  1,   0, -100,   0, 0 };
static const int16_t cfgMax[CFG_N] PROGMEM = { 350, 3, 350, 3, 350, 3, 1, 50, 100,  100, 100, 7 };
static const int16_t cfgDef[CFG_N] PROGMEM = { 170, 1, 200, 2, 210, 3, 0,  5,  30,    0,   2,  0 };

static const uint16_t ubrrTab[10] PROGMEM = { 416, 207, 103, 68, 51, 34, 25, 16, 8, 3 };

#define MODE_CHECKOUT  0
#define MODE_CHECKIN   1
#define MODE_OCCUPIED  2

// EEPROM: 1..6 configurazione bus (condivisa col bootloader), 15 firma, 16.. impostazioni
#define EE_MAGIC_ADDR  15
#define EE_MAGIC       0x5A
#define EE_CFG         16

#define VIEW_TEMP  0
#define VIEW_SET   1
#define VIEW_FAN   2

// ---------------------------------------------------------------- Stato
uint8_t mode = MODE_OCCUPIED;
uint8_t view = VIEW_TEMP;
uint8_t demand, autoSpd = 1, fanWant, fanOut, winOpen, sensErr = 5, lastBright = 255;
uint8_t lastVw = 255, lastDots;
int16_t tempC, lastV;
Timer tmrTick, tmrTemp, tmrFan, tmrView, tmrRepeat;

// ---------------------------------------------------------------- RS485 TX
// Buffer per trasmissione
#define TX_BUFFER_SIZE 100
volatile char tx_buffer[TX_BUFFER_SIZE];
volatile uint8_t tx_head = 0;
volatile uint8_t tx_tail = 0;
volatile uint8_t tx_count = 0;
volatile bool tx_in_progress = false;

/* GESTIONE TX RS485 CON TxEn PRECISO:
 * - putch() avvia trasmissione: set_TxEn, invia primo byte, abilita UDRE interrupt
 * - UDRE_vect: invia byte successivi finche' buffer non vuoto, poi abilita TXC interrupt
 * - TX_vect (TXC): scatta quando ULTIMO byte e' COMPLETAMENTE uscito -> res_TxEn sicuro
 * Questo evita transitori/eco su RS485 che corrompevano i messaggi Modbus
 */

void putch(char c){
    // Se il buffer e' pieno, attendi che si liberi
    while(tx_count >= TX_BUFFER_SIZE);

    // Disabilita interrupts durante modifica buffer
    cli();

    // Aggiungi carattere al buffer
    tx_buffer[tx_head] = c;
    tx_head = (tx_head + 1) % TX_BUFFER_SIZE;
    tx_count++;

    // Se non c'e' trasmissione in corso, avviala
    if(!tx_in_progress) {
        tx_in_progress = true;

        // Riabilita interrupts per permettere RX durante TX
        sei();

        set_TxEn;

        // Piccolo delay per stabilizzare RS485 dopo set_TxEn (pochi us)
        _delay_us(5);

        // Disabilita di nuovo per gestire buffer in modo atomico
        cli();

        // Invia primo carattere
        char first_char = tx_buffer[tx_tail];
        tx_tail = (tx_tail + 1) % TX_BUFFER_SIZE;
        tx_count--;

        while(!UART0_IsTxReady());
        UART0_Write(first_char);

        // Abilita interrupt UDRE per prossimi caratteri
        SetBit(UCSR0B, UDRIE0);
    }

    // Riabilita interrupts
    sei();
}

// Funzione putchar per compatibilita' con PetitModbus
int putchar(int c) {
    putch((char)c);
    return c;
}


ISR(USART0_RX_vect) {
	ReceiveInterrupt(UDR0);
}

// Interrupt UDRE: Data Register Empty - pronto per prossimo byte
ISR(USART0_UDRE_vect) {
    if(tx_count > 0) {
        char next_char = tx_buffer[tx_tail];
        tx_tail = (tx_tail + 1) % TX_BUFFER_SIZE;
        tx_count--;
        UART0_Write(next_char);
    } else {
        // Buffer vuoto, disabilita UDRE e abilita TXC per gestire fine trasmissione
        ResBit(UCSR0B, UDRIE0);
        SetBit(UCSR0A, TXC0);     // Reset flag TXC (si resetta scrivendo 1!)
        SetBit(UCSR0B, TXCIE0);   // Abilita interrupt Transmission Complete
    }
}

// Interrupt TXC: Transmission Complete - ultimo byte completamente trasmesso
ISR(USART0_TX_vect) {
    res_TxEn;                    // Disabilita TxEn quando trasmissione completata
    ResBit(UCSR0B, TXCIE0);      // Disabilita interrupt
    tx_in_progress = false;      // Segna trasmissione come completata
}

// Delay personalizzato che continua a processare Modbus durante l'attesa
void delay_modbus(int ms) {
    unsigned long start_time = millis();
    while(millis() - start_time < ms) {
        ProcessPetitModbus();
    }
}

// ---------------------------------------------------------------- EEPROM non bloccante
// Un byte per chiamata: se la EEPROM e' libera e il byte differisce dal registro,
// avvia la scrittura e torna subito. Nessuna attesa: il bus non rallenta.
static __attribute__((noinline)) void eePump(void){
    static uint8_t i;
    if (EECR & (1 << EEPE)) return;             // scrittura precedente ancora in corso
    uint8_t v = ((uint8_t *)&CFG(0))[i];
    EEAR = EE_CFG + i;
    EECR |= (1 << EERE);
    if (EEDR != v) {
        EEDR = v;
        uint8_t sreg = SREG;
        cli();                                  // EEPE entro 4 cicli da EEMPE
        EECR |= (1 << EEMPE);
        EECR |= (1 << EEPE);
        SREG = sreg;
    }
    if (++i >= CFG_N * 2) i = 0;
}

// ---------------------------------------------------------------- Validazione registri
// Riporta nei limiti cio' che scrive il master e gestisce il cambio modalita'.
static __attribute__((noinline)) void checkRegs(void){
    for (uint8_t i = 0; i < CFG_N; i++) {
        int16_t v = CFG(i);
        int16_t mn = pgm_read_word(&cfgMin[i]);
        int16_t mx = pgm_read_word(&cfgMax[i]);
        if (v < mn) v = mn;
        if (v > mx) v = mx;
        CFG(i) = v;
    }
    if ((uint16_t)REG(R_MODE) > MODE_OCCUPIED) REG(R_MODE) = mode;   // valore non valido: ignora
    if (REG(R_MODE) != mode) {
        mode = REG(R_MODE);
        REG(R_GOFF) = 0;                        // nuovo ospite: scelte azzerate
        REG(R_GFAN) = 0;
        view = VIEW_TEMP;
    }
    int16_t r = CFG(C_GRANGE);
    if (REG(R_GOFF) >  r) REG(R_GOFF) =  r;
    if (REG(R_GOFF) < -r) REG(R_GOFF) = -r;
    if ((uint16_t)REG(R_GFAN) > (uint16_t)CFG(C_FAN_OC)) REG(R_GFAN) = CFG(C_FAN_OC);
}

// ---------------------------------------------------------------- Uscite ventola
static void setFanRelays(uint8_t n){
    ResV1; ResV2; ResV3;
    if (n == 1) { SetV1; }
    if (n == 2) { SetV2; }
    if (n == 3) { SetV3; }
}

// Cambio velocita' sempre passando da tutto spento, con pausa: mai due avvolgimenti insieme.
static void fanSequencer(void){
    if (fanWant == fanOut) return;
    if (fanOut) {
        setFanRelays(0);
        fanOut = 0;
        Timer_reset(&tmrFan);
    } else if (Timer_stato(&tmrFan)) {
        setFanRelays(fanWant);
        fanOut = fanWant;
    }
}

// ---------------------------------------------------------------- Regolazione
static __attribute__((noinline)) void regulate(void){
    uint8_t m2 = mode * 2;
    int16_t sp = CFG(m2);                       // C_SP_CO / C_SP_CI / C_SP_OC
    uint8_t fmax = CFG(m2 + 1);                 // C_FAN_CO / C_FAN_CI / C_FAN_OC
    if (mode == MODE_OCCUPIED) sp += REG(R_GOFF);
    REG(R_SP) = sp;

    int16_t err = CFG(C_SEASON) ? (tempC - sp) : (sp - tempC);   // > 0: serve energia

    if (sensErr >= 5 || winOpen || fmax == 0) demand = 0;
    else if (!demand && err >= CFG(C_HYST)) demand = 1;
    else if (demand && err <= 0) demand = 0;

    if (demand) {
        // AUTO: 1 sotto 1.0 C di scarto, 2 fino a 2.0 C, poi 3; isteresi 0.3 C in discesa
        uint8_t s = 1;
        if (err >= 10) s = 2;
        if (err >= 20) s = 3;
        if (s < autoSpd && err > (int16_t)(autoSpd - 1) * 10 - 3) s = autoSpd;
        autoSpd = s;
        if (mode == MODE_OCCUPIED && REG(R_GFAN)) s = REG(R_GFAN);
        if (s > fmax) s = fmax;
        fanWant = s;
        SetValv;
    } else {
        autoSpd = 1;
        fanWant = 0;
        ResValv;
    }
}

// ---------------------------------------------------------------- Display
// Tre caratteri 4x8 ("F A", "F 2", "OFF", "ERR"); lo spazio e' una colonna vuota.
static __attribute__((noinline)) void showText(char a, char b, char c){
    char s[3] = { a, b, c };
    memset(driver.buf_matrix, 0, sizeof(driver.buf_matrix));
    cursor = 0;
    for (uint8_t i = 0; i < 3; i++) {
        prn_space(&cursor);
        if (s[i] != ' ') prn(s[i], &cursor, FONT_4X8_WIDTH, 0);
    }
    IS31FL3730_update();
}

static __attribute__((noinline)) void display(void){
    uint8_t vw = (sensErr >= 5) ? 3 : view;     // 3 = guasto sensore: "ERR"
    int16_t v = tempC;
    uint8_t dots = fanOut;                      // vista temperatura: punti = velocita' ventola
    if (vw == VIEW_SET) { v = REG(R_SP); dots = 8; }
    if (vw >= VIEW_FAN) { v = REG(R_GFAN); dots = CFG(C_FAN_OC); }
    if (vw == lastVw && v == lastV && dots == lastDots) return;   // niente I2C se non cambia
    lastVw = vw; lastV = v; lastDots = dots;

    if (vw > VIEW_FAN) showText('E', 'R', 'R');
    else if (vw == VIEW_FAN) {
        if (!dots) showText('O', 'F', 'F');     // ventola max = 0: impianto spento
        else showText('F', ' ', v ? '0' + v : 'A');
    } else {
        if (v < 0) v = 0;
        if (v > 999) v = 999;
        print(v, 0, dots);
    }
}

// ---------------------------------------------------------------- Tasti
static void keyFeedback(void){
    SetVibro;
    if (!CheckBit(CFG(C_OPT), OPT_NO_BEEP)) play(SI4, 60);
    delay_modbus(60);
    ResVibro;
}

static void stepSetpoint(int8_t d){
    REG(R_GOFF) += d;
    checkRegs();                                // limita a +/- range
    regulate();
}

// k: 0 = ventola, 1 = meno, 2 = piu'. Primo tocco mostra il valore, i successivi lo cambiano.
static void onKey(uint8_t k){
    keyFeedback();
    if (k == 0) {
        if (view == VIEW_FAN) {
            int16_t g = REG(R_GFAN) + 1;
            if (g > CFG(C_FAN_OC)) g = 0;
            REG(R_GFAN) = g;
            regulate();
        }
        view = VIEW_FAN;
    } else {
        if (view == VIEW_SET) stepSetpoint(k == 2 ? 5 : -5);
        view = VIEW_SET;
        Timer_tempo(&tmrRepeat, 1000);          // auto-ripetizione dopo 1 s di pressione
        Timer_reset(&tmrRepeat);
    }
    Timer_reset(&tmrView);
    display();
}

// Setup da tastiera: - / + cambiano il valore (0..max, circolare), ventola conferma.
// I punti in alto a destra dicono quale parametro si sta impostando.
static uint8_t setupValue(uint8_t v, uint8_t max, uint8_t dots){
    uint8_t tasto;
    print(v, 1, dots);
    while (1) {
        if (Key(&tasto)) {
            SetVibro;
            play(SI4, 50);
            delay_modbus(50);
            ResVibro;
            if (tasto == 0) break;                  // ventola = conferma
            if (tasto == 1) v = v ? v - 1 : max;
            if (tasto == 2) v = (v < max) ? v + 1 : 0;
            print(v, 1, dots);
        }
    }
    play(DO6, 50);
    delay_modbus(200);
    return v;
}

// ---------------------------------------------------------------- main
int main(void)
{
	uint8_t Conf[10];
	uint16_t ModBusAddress;
	uint8_t tBusy = 0, k;

	// Clock CPU = 16MHz/2 = 8MHz (bootloader V6, fuse CKDIV8): a 3.3V 16MHz fuori SOA.
	// Prima di initHw: UART, timer, delay calcolati su F_CPU=8MHz
	cli();
	clock_prescale_set(clock_div_2);

    initHw();
    timer1ms_callback = PetitModBus_TimerValues;   // tick Modbus dal timer 1 ms

    Timer_init(&tmrTick, 200);
    Timer_init(&tmrTemp, 100);
    Timer_init(&tmrFan, 500);
    Timer_init(&tmrView, 3000);
    Timer_init(&tmrRepeat, 1000);

    IS31FL3730_set_bright(50);

	// Lettura configurazione bus dalla EEPROM (1..6, condivisa col bootloader)
	readEEPROM_block(1, Conf, 6);

	if( Conf[2] == 0xff ){
		Conf[0] = 0;	// Addr Low
		Conf[1] = 0;	// Addr High
		Conf[2] = Ver;	// Firmware Version
		Conf[3] = 4;	// Firmware type 4 = Modbus
		Conf[4] = 6;	// Baud
		Conf[5] = 0;	// Riservato
		writeEEPROM_block(1, Conf, 6);
	}
	writeEEPROM(3, Ver);	// Firmware Version

	// Impostazioni termostato: default alla prima accensione, altrimenti da EEPROM
	if (readEEPROM(EE_MAGIC_ADDR) != EE_MAGIC) {
		for (uint8_t i = 0; i < CFG_N; i++) CFG(i) = pgm_read_word(&cfgDef[i]);
		writeEEPROM_block(EE_CFG, (const uint8_t *)&CFG(0), CFG_N * 2);
		writeEEPROM(EE_MAGIC_ADDR, EE_MAGIC);
	} else {
		readEEPROM_block(EE_CFG, (uint8_t *)&CFG(0), CFG_N * 2);
	}
	REG(R_VER) = Ver;
	REG(R_MODE) = MODE_OCCUPIED;			// modalita' NON salvata: all'accensione camera occupata
	checkRegs();

	play(SI5,100);
	delay_modbus(200);

	ModBusAddress = (((uint16_t)Conf[1])<<8) | Conf[0];

	// Setup mode - se Button premuto all'accensione
	if(Button){
		// Fase 1: indirizzo Modbus 0..255 (4 punti), fase 2: baudrate 0..9 (5 punti)
		Conf[0] = setupValue(Conf[1] ? 255 : Conf[0], 255, 4);
		Conf[1] = 0;
		Conf[2] = Ver;
		Conf[3] = 4;		// Firmware type Modbus
		Conf[4] = setupValue(Conf[4] > 9 ? 6 : Conf[4], 9, 5);
		Conf[5] = 0;
		writeEEPROM_block(1, Conf, 6);
		ModBusAddress = Conf[0];

		// Feedback conferma salvataggio
		play(RE6, 100);
		delay_modbus(200);
	}

	/* Abilita USART0 */
	PRR0 &= ~(1 << PRUSART0);

	UCSR0A = 1 << U2X0
	       | 0 << MPCM0;   // Multi-processor mode disabilitato

	UCSR0B = 1 << RXCIE0   // Interrupt RX abilitato
	       | 0 << TXCIE0   // Interrupt TX disabilitato
	       | 0 << UDRIE0   // Data Register Empty interrupt disabilitato
	       | 1 << RXEN0    // RX abilitato
	       | 1 << TXEN0    // TX abilitato
	       | 0 << UCSZ02;

	// Reset flag TXC e stato trasmissione all'init
	SetBit(UCSR0A, TXC0);
	tx_in_progress = false;
	tx_count = 0;
	tx_head = 0;
	tx_tail = 0;

	// Baudrate secondo configurazione EEPROM (indice 0..9, UBRR @ 8 MHz con U2X):
	// 2400 4800 9600 14400 19200 28800 38400 57600 115200(-3.5%) 250000
	if (Conf[4] <= 9) UBRR0 = pgm_read_word(&ubrrTab[Conf[4]]);

	// Abilitazione interrupt RX USART0
	SetBit(UCSR0B, RXCIE0);

	InitPetitModbus(ModBusAddress);


    while(1)
    {
		ProcessPetitModbus();		// SEMPRE per primo
		checkRegs();
		eePump();

		// Identificazione da bus
		if (REG(R_CMD) & 1) {
			REG(R_CMD) = 0;
			play(LA5, 300);
		}

		// Sensore SHT4x in due fasi: avvio, 15 ms dopo lettura, poi pausa 2 s
		if (Timer_stato(&tmrTemp)) {
			Timer_reset(&tmrTemp);
			uint8_t err;
			if (!tBusy) {
				err = ReadTempStart();
				tBusy = !err;
				Timer_tempo(&tmrTemp, err ? 2000 : 15);
			} else {
				tBusy = 0;
				Timer_tempo(&tmrTemp, 2000);
				err = ReadTempEnd();
				if (!err) {
					sensErr = 0;
					tempC = (int16_t)degC + CFG(C_TOFS);
				}
			}
			if (err && sensErr < 5) sensErr++;		// 5 errori di fila = guasto
		}

		// Tasti: attivi solo in camera occupata
		if (Key(&k) && mode == MODE_OCCUPIED && sensErr < 5) onKey(k);
		if (view == VIEW_SET && Timer_stato(&tmrRepeat)) {
			Timer_tempo(&tmrRepeat, 200);
			Timer_reset(&tmrRepeat);
			if (get_sensor_state(1) & KEY_TOUCHED_MASK) stepSetpoint(-5);
			if (get_sensor_state(2) & KEY_TOUCHED_MASK) stepSetpoint(5);
			if (get_sensor_state(1) & KEY_TOUCHED_MASK || get_sensor_state(2) & KEY_TOUCHED_MASK)
				Timer_reset(&tmrView);
		}
		if (view != VIEW_TEMP && Timer_stato(&tmrView)) view = VIEW_TEMP;

		// Ogni 200 ms: ingressi, luce, regolazione, uscite, registri, display
		if (Timer_stato(&tmrTick)) {
			Timer_reset(&tmrTick);

			uint8_t in = 0;
			if (ckIn1) in |= 1;
			if (ckIn2) in |= 2;
			winOpen = 0;
			if (!CheckBit(CFG(C_OPT), OPT_WIN_OFF))
				winOpen = ((in & 1) != 0) ^ (CheckBit(CFG(C_OPT), OPT_WIN_INV) != 0);
			if (winOpen) in |= 4;
			REG(R_IN) = in;

			int16_t l = ADC_Read();
			l = (l > 15) ? l - 15 : 0;
			if (l > 100) l = 100;
			REG(R_LIGHT) = l;
			uint8_t b = l;
			if (b < CFG(C_BRMIN)) b = CFG(C_BRMIN);
			if (view != VIEW_TEMP && b < 40) b = 40;	// piu' luminoso mentre l'ospite regola
			if (b != lastBright) {
				lastBright = b;
				IS31FL3730_set_bright(b);
			}

			regulate();
			fanSequencer();

			REG(R_TEMP) = tempC;
			REG(R_RH) = pRH;
			REG(R_FAN) = fanOut;
			REG(R_VALVE) = demand;
			REG(R_STATUS) = demand | ((sensErr >= 5) << 1) | (winOpen << 2);

			display();
		}
    }
}
