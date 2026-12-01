#include "TE20_hw.h"
#include <avr/power.h>

// Firmware di collaudo TE20: nessun Modbus. Display (temperatura / luce / valore),
// tasti, buzzer, vibrazione, uscite ventola V1..V3 e valvola, ingressi In1/In2.
// Tasto ventola = cambia pagina, +/- = cambia il valore di prova (201..203 accende V1..V3).

int16_t old_light = 100, temp = 200, AWGlight_o;
unsigned long AWGlight_i = 10000;
int modo = 0;
Timer tmrMain;
Timer tmrRepeat;
Timer tmrLight;      // Timer 1 min per lettura luce in stato basso

int main(void)
{
	// Clock CPU = 16MHz/2 = 8MHz (bootloader V6, fuse CKDIV8): a 3.3V 16MHz fuori SOA.
	// Prima di initHw: timer, delay e buzzer calcolati su F_CPU=8MHz
	cli();
	clock_prescale_set(clock_div_2);

    initHw();
    Timer_init(&tmrMain, 200);
    Timer_init(&tmrRepeat, 200);
    Timer_init(&tmrLight, 1000);     // Lettura luce ogni 1 min in stato basso
    Timer_set(&tmrLight);             // Pronto subito alla prima transizione

    IS31FL3730_set_bright(50);
    PlayOk();
    
    USART0_TransmitDisable();
    set_TxEn;
    SetBit(DDRD,1);
    SetBit(PORTD,1);
    delay(500);    
    res_TxEn;
    delay(500);    
    set_TxEn;
    ClearBit(PORTD,1);
    
    while(1)
    {
        if(Button) play(SI4, 100);
        if( Timer_fronte(&tmrMain) ){
            Timer_reset(&tmrMain);
            
            if(AWGlight_o >= 70) {
                // Stato luce alta: leggi normalmente
                light = ADC_Read();
                AWGlight_i += light;
                AWGlight_o = AWGlight_i / 100;
                AWGlight_i -= AWGlight_o;
                IS31FL3730_set_bright(AWGlight_o);
              
                Timer_set(&tmrLight);
            } else {
                // Stato luce bassa: lettura vera (con display off) solo ogni minuto
                if(Timer_stato(&tmrLight)) {
                    Timer_reset(&tmrLight);
                    IS31FL3730_set_bright(0);
                    _delay_us(2500);
                    light = ADC_Read();
                    IS31FL3730_set_bright(light);
                    
                    
//                    IS31FL3730_set_bright(AWGlight_o);
//                    if( light < 40 ){
//                        AWGlight_i = light * 100;
//                        AWGlight_o = light;
//                    }
                }// else {
                    // Lettura di monitoraggio (senza spegnere): scarta a meno che >= 65
//                    int lightCheck = ADC_Read();
//                    if(lightCheck >= 60) light = lightCheck;
//                }
            }
            ReadTemp();
            ComputeCompensatedTemp();
//            if(abs(light - old_light) > 10 || light < 5) {
//                IS31FL3730_set_bright(AWGlight_o);
//                old_light = light;
//            }
            
			
			
            if(modo == 0) print(degC, 0, 1);
            if(modo == 1) print(light, 1, 2);
//            if(modo == 1) print(AWGlight_o, 1, 2);
            if(modo == 2) print(temp, 0, 3);
        }

        if( Key(&KeyLoc) ){
            if(KeyLoc==0) modo++;
            if(KeyLoc==1) temp--;
            if(KeyLoc==2) temp++;
            if(modo >= 3) modo = 0;
            Timer_tempo(&tmrRepeat, 1000);
            Timer_reset(&tmrRepeat);
            SetVibro;
            play(SI4, 100);
            delay(100);
            ResVibro;
        }

        if( Timer_fronte(&tmrRepeat) ){
            Timer_tempo(&tmrRepeat, 200);
            Timer_reset(&tmrRepeat);
            if( get_sensor_state(1) & KEY_TOUCHED_MASK ) temp--;
            if( get_sensor_state(2) & KEY_TOUCHED_MASK ) temp++;
        }
        if(ckIn1) temp = 201;
        if(ckIn2) temp = 203;
        switch(temp){
            case 201:
                SetV1;
                ResV2;
                ResV3;
                SetValv;
                break;
            case 202:
                ResV1;
                SetV2;
                ResV3;
                SetValv;
                break;
            case 203:
                ResV1;
                ResV2;
                SetV3;
                SetValv;
                break;
            default:
                ResV1;
                ResV2;
                ResV3;
                ResValv;
                break;
        }
    }
}




