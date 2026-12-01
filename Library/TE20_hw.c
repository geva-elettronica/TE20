/*
 * TE20-hw.c
 *
 * Created: 10/02/2026
 *  Author: Giorgio Evangelista
 * 
 */ 

#include "TE20_hw.h"

uint8_t ffkey;
int cursor = 0;
volatile unsigned long mil = 0 ;
//char cnt = 0, forsec = 0, CNTerrore = 0, ResetErrori = 0;
char forsec = 0;
extern volatile uint8_t measurement_done_touch;
extern volatile i2c_event_status_t twi0_Status;
volatile uint16_t BuzzTime;
unsigned long waitCounter;

int16_t light = 50;
uint16_t degC = 0;  // temperatura in decimi di grado (es. 235 = 23.5°C)
uint16_t degC_comp = 0; // temperatura compensata umidita' (decimi)
uint16_t pRH = 0;   // umidita' in percentuale intera
uint8_t KeyLoc;
uint8_t season = SEASON_SUMMER; // default estate


// Callback per mantenere attiva la comunicazione durante rfid() (es. ProcessPetitModbus)
void (*rfid_keepalive_callback)(void) = 0;

// Callback chiamato ogni 1ms dal timer ISR (es. per timeout UART rete)
void (*timer1ms_callback)(void) = 0;

// Funzioni EEPROM usando i registri hardware AVR

// Lettura EEPROM
uint8_t readEEPROM(uint16_t address) {
    while(EECR & (1<<EEPE));    // Attendi che la scrittura precedente sia completata
    EEAR = address;    // Imposta l'indirizzo EEPROM
    EECR |= (1<<EERE); // Avvia la lettura scrivendo EERE
    return EEDR;       // Restituisci il dato letto
}

// Scrittura EEPROM con update (scrive solo se diverso)
void writeEEPROM(uint16_t address, uint8_t data) {
    uint8_t oldValue = readEEPROM(address); // Leggi il valore attuale
    if(oldValue != data) { // Scrivi solo se il valore � diverso (riduce usura EEPROM)
        while(EECR & (1<<EEPE)); // Attendi che la scrittura precedente sia completata
        // EEPE va scritto ENTRO 4 cicli da EEMPE: un interrupt (Timer3, RX, buzzer)
        // tra le due istruzioni fa fallire la scrittura in silenzio. Protetto con cli().
        uint8_t sreg = SREG;
        cli();
        EEAR = address; // Imposta l'indirizzo EEPROM
        EEDR = data; // Imposta il dato da scrivere
        EECR |= (1<<EEMPE); // Scrivi il bit EEMPE (Master Program Enable)
        EECR |= (1<<EEPE); // Entro 4 cicli clock, scrivi EEPE per avviare la scrittura
        SREG = sreg;
        while(EECR & (1<<EEPE)); // ATTENDI che la scrittura CORRENTE sia completata
    }
}

void writeEEPROM_block(uint16_t address, const uint8_t* data, uint16_t length) {
    for(uint16_t i = 0; i < length; i++) {
        writeEEPROM(address + i, data[i]);
    }
}

void readEEPROM_block(uint16_t address, uint8_t* data, uint16_t length) {
    for(uint16_t i = 0; i < length; i++) {
        data[i] = readEEPROM(address + i);
    }
}


void initHw( void ){

    SYSTEM_Initialize();
    
    OCR3A = (F_CPU/1000UL);  // 1mS (16MHz=0x3E80) Dovrebbe impostarlo MCC ma non lo fa.
	delay(100);

    ADC_Init();
    IS31FL3730_begin();

}

// Lettura SHT4x divisa in due fasi, per non bloccare il bus Modbus durante
// la conversione (~10 ms): ReadTempStart() invia il comando, ReadTempEnd()
// legge il risultato almeno 10 ms dopo. ReadTemp() fa le due cose in sequenza.

// Avvia la misura. Ritorna 0 se ok, 1 se il bus I2C non risponde.
bool ReadTempStart(void){
    uint8_t cmd = 0xFD;   // misura T+RH high repeatability
    TWI0_Write(SensironAddress, &cmd, 1);
    uint16_t timeout = 2000;
    while (TWI0_IsBusy() && --timeout) TWI0_Tasks();
    if (!timeout) {
        TWI0_BusRecovery();
        return 1;
    }
    return 0;
}

bool ReadTemp(){
    if (ReadTempStart()) return 1;
    _delay_ms(10);
    return ReadTempEnd();
}

// Legge il risultato (chiamare >= 10 ms dopo ReadTempStart). Aggiorna degC e pRH.
// Ritorna 0 se ok, 1 se errore (I2C o CRC): degC e pRH mantengono l'ultimo valore valido.
bool ReadTempEnd(void){
    uint8_t sens[6];
    TWI0_Read(SensironAddress, sens, 6);
    uint16_t timeout = 5000;
    while(TWI0_IsBusy() && --timeout) TWI0_Tasks();
    if( timeout) {
        // Verifica CRC-8 Sensirion (poly 0x31, init 0xFF)
        uint8_t crc_t  = 0xFF;
        uint8_t crc_rh = 0xFF;
        for (uint8_t i = 0; i < 2; i++) {
            crc_t ^= sens[i];
            crc_rh ^= sens[3 + i];
            for (uint8_t b = 0; b < 8; b++) {
                crc_t  = (crc_t  & 0x80) ? ((crc_t  << 1) ^ 0x31) : (crc_t  << 1);
                crc_rh = (crc_rh & 0x80) ? ((crc_rh << 1) ^ 0x31) : (crc_rh << 1);
            }
        }
        if (crc_t != sens[2] || crc_rh != sens[5]) {
            return 1;  // CRC errato
        }

        uint16_t raw_t  = ((uint16_t)sens[0] << 8) | sens[1];
        uint16_t raw_rh = ((uint16_t)sens[3] << 8) | sens[4];
        // T decimi = -450 + 1750 * raw / 65535
        uint16_t t = (uint16_t)(1750UL * raw_t / 65535);
        degC = (t >= 450) ? (t - 450) : 0;
        // RH% = -6 + 125 * raw / 65535
        uint16_t h = (uint16_t)(125UL * raw_rh / 65535);
        pRH = (h >= 6) ? (h - 6) : 0;
        if (pRH > 100) pRH = 100;
    }else{
        TWI0_BusRecovery();
        // Mantieni l'ultima misura valida (non azzerare degC e pRH)
        return 1;
    }
    return 0;
}

void ComputeCompensatedTemp(void){
    int16_t dT10 = 0;

    if (season == SEASON_SUMMER) {
        // Estate: compensazione attiva sopra 55% UR, max -1.0°C (-10 decimi)
        if (pRH > 55) {
            dT10 = (pRH - 55) / 5;   // 1 decimo ogni 5%
            if (dT10 > 10) dT10 = 10;
        }
        degC_comp = (degC > (uint16_t)dT10) ? (degC - dT10) : 0;
    } else {
        // Inverno: compensazione attiva sotto 40% UR, max +0.5°C (+5 decimi)
        if (pRH < 40) {
            dT10 = (40 - pRH) / 4;   // 1 decimo ogni 4%
            if (dT10 > 5) dT10 = 5;
        }
        degC_comp = degC + dT10;
    }
}

void TWI0_BusRecovery(void){
    TWCR0 = (1 << TWSTO) | (1 << TWINT) | (1 << TWEN);  // STOP sul bus
    _delay_us(50);
    TWCR0 = 0;             // Disabilita TWI (rilascia SDA/SCL)
    _delay_us(10);
    TWCR0 = (1 << TWEN);   // Riabilita TWI
    twi0_Status.busy = false;
    twi0_Status.state = I2C_STATE_IDLE;
    twi0_Status.errorState = I2C_ERROR_NONE;
}

ISR(TIMER1_COMPA_vect){		// Buzzer PB1
	if(CheckBit(PORTB,1)) ResBit(PORTB,1);
	else SetBit(PORTB,1);
	// Play
	if(!--BuzzTime){		// End Sound
		ResBit(TIMSK1,OCIE1A);
		ResBit(PORTB,1);
	}
}
ISR(TIMER3_COMPA_vect){  // 1mS
	// Callback 1ms per il progetto (es. timeout UART rete)
	if(timer1ms_callback) timer1ms_callback();

  	static int _millisecondi = 0;
	mil++; 
  	if ( ++_millisecondi >= 1000 ) {
    	_millisecondi = 0;
    	forsec++;
  	}
}
void delay( int i )	{
	unsigned long _millis = millis();
	while(millis()-_millis<i);
}

bool Key ( uint8_t *c )
{
	static char ffkey = 0;
	touch_process();
	if (measurement_done_touch == 1) {
		char localkey = 0;
		measurement_done_touch = 0;
		     if( get_sensor_state(0) & KEY_TOUCHED_MASK ) localkey = 1;
		else if( get_sensor_state(1) & KEY_TOUCHED_MASK ) localkey = 2;
		else if( get_sensor_state(2) & KEY_TOUCHED_MASK ) localkey = 3;

		if( localkey && !ffkey ){
			*c = localkey-1;
			ffkey = 1;
			return 1;
		}
		if( !localkey )	ffkey = 0;
	}
	return 0;
}

// Funzione per scrivere caratteri
// fontWidth: FONT_5X8_WIDTH (5) o FONT_4X8_WIDTH (4)
// yShift: alza il font di 0, 1 o 2 pixel (shift verso il basso del byte)
void prn(char character, int* currentX, uint8_t fontWidth, uint8_t yShift) {
    int charIndex = character - FONT_START_CHAR;
    if (charIndex < 0) return;

    const unsigned char* fontData = (fontWidth == FONT_5X8_WIDTH) ? font_5x8 : font_4x8;
    uint16_t offset = (uint16_t)charIndex * fontWidth;

    for (uint8_t col = 0; col < fontWidth; col++) {
        if (*currentX + col >= 16) return;
        uint8_t colData = pgm_read_byte(&fontData[offset + col]);
        driver.buf_matrix[*currentX + col] = colData >> yShift;
    }
    *currentX += fontWidth;
}

void prn_space(int* currentX)
{
    if (*currentX < 16) {
        driver.buf_matrix[*currentX] = 0x00;
        (*currentX)++;
    }
}

// ADC0 su PC0 - riferimento AVCC, prescaler 128 (125kHz @ 16MHz)
void ADC_Init(void) {
    ADMUX  = (1 << REFS0);                                     // AVCC, canale ADC0
    ADCSRA = (1 << ADEN) | (1 << ADPS2) | (1 << ADPS1) | (1 << ADPS0);
}

uint16_t ADC_Read(void) {
    ADCSRA |= (1 << ADSC);
    while (ADCSRA & (1 << ADSC));
    return ADC;
}

void print(int16_t i, uint8_t mode, uint8_t dots){

    cursor = 0;

    if (mode == 0) {
        // Temperatura: decine.unita'.decimi (font 5x8 + 4x8)
        uint8_t gradi  = i / 10;
        uint8_t decimi = i % 10;

        prn('0' + (gradi / 10), &cursor, FONT_5X8_WIDTH, 0);
        prn_space(&cursor);
        prn('0' + (gradi % 10), &cursor, FONT_5X8_WIDTH, 0);
        prn_space(&cursor);
        prn('0' + decimi, &cursor, FONT_4X8_WIDTH, 0);
    } else {
        // Numero a 3 cifre (font 4x8, shift 1)
        prn_space(&cursor);
        prn('0' + (i / 100) % 10, &cursor, FONT_4X8_WIDTH, mode-1);
        prn_space(&cursor);
        prn('0' + (i / 10) % 10, &cursor, FONT_4X8_WIDTH, mode-1);
        prn_space(&cursor);
        prn('0' + (i % 10), &cursor, FONT_4X8_WIDTH, mode-1);
        prn_space(&cursor);
    }

    // Pixel indicatori in alto a destra (1-16 pixel orizzontali)
    for (uint8_t d = 0; d < dots && d < 16; d++) {
        driver.buf_matrix[15 - d] |= 0x01;  // bit 0 = riga superiore
    }

    IS31FL3730_update();
}

void play(int f,int t){		// Buzz sound, freq, time    Resonating 2700hz
	OCR1A = (F_CPU/2UL)/f;    // xtal / 2 / f
//  t * 1000 = uS
//	1000000 / f = uS
//	Time 1mS, se scan 0.1mS allora 10cnt
	BuzzTime = (long)t * 1000L / (1000000L / (long)f);
	SetBit(TIMSK1,OCIE1A);	
}

unsigned long millis(){
	unsigned long m;
	uint8_t oldSREG = SREG;
	// disable interrupts while we read timer0_millis or we might get an
	// inconsistent value (e.g. in the middle of a write to timer0_millis)
	cli();
	m = mil;
	SREG = oldSREG;
	return m;
}
void PlayKey( void ){
	SetVibro;
	play(SI4, 100);
	delay(40);
	ResVibro;
}
void PlayKeyReject( void ){
	SetVibro;
	play(SI4, 100);
	delay(40);
	ResVibro;
}
void PlayOk( void ){
	SetVibro;
	delay(100);
	ResVibro;
	play(DO6,50);
	delay(50);
	play(RE6,100);
}

void PlayNote( void ){
	play(DO4,100);
	delay(200);
	play(RE4,100);
	delay(200);
	play(MI4,100);
	delay(200);
	play(FA4,100);
	delay(200);
	play(SOL4,100);
	delay(200);
	play(LA4,100);
	delay(200);
	play(SI4,100);
	delay(200);
	play(DO5,100);
	delay(200);
	play(RE5,100);
	delay(200);
	play(MI5,100);
	delay(200);
	play(FA5,100);
	delay(200);
	play(SOL5,100);
	delay(200);
	play(LA5,100);
	delay(200);
	play(SI5,100);
	delay(200);
	play(DO6,100);
	delay(200);
	play(RE6,100);
	delay(200);
	play(MI6,100);
	delay(200);
	play(FA6,100);
	delay(200);
	play(SOL6,100);
	delay(200);
	play(LA6,100);
	delay(200);
	play(SI6,100);
	delay(200);
	play(DO7,100);
	delay(200);
	play(RE7,100);
	delay(200);
	play(MI7,100);
	delay(200);
	play(FA7,100);
	delay(200);
	play(SOL7,100);
	delay(200);
	play(LA7,100);
	delay(200);
	play(SI7,100);
	delay(200);
}

void PlayLoRaErr(void){
	play(DO5,100);
	delay(150);
	play(SOL4,100);
	delay(150);
	play(DO5,100);
	delay(150);
	play(SOL4,100);
	delay(150);
	play(MI4,100);
	delay(150);
}

void PlayPerElisa( void ){
	play(MI5,263);
	delay(263);
	play(RE5_,263);
	delay(263);
	play(MI5,263);
	delay(263);
	play(RE5_,263);
	delay(263);
	play(MI5,263);
	delay(263);
	play(SI4,263);
	delay(263);
	play(RE5,263);
	delay(263);
	play(DO5,263);
	delay(263);

	play(LA4,562);
	delay(562);
	
	delay(263);
	
	play(DO4,263);
	delay(263);
	play(MI4,263);
	delay(263);
	play(LA4,263);
	delay(263);

	play(SI4,562);
	delay(562);

	delay(263);

	play(MI4,263);
	delay(263);
	play(SOL4_,263);
	delay(263);
	play(SI4,263);
	delay(263);

	play(DO5,562);
	delay(562);
	
}

