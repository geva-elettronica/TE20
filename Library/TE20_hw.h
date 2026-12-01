/*
 * Hardware.h
 *
 * Created: 28/03/2023 14:17:53
 *  Author: x-gio
 * 
 * 
 */ 


#ifndef HARDWARE_H_
#define HARDWARE_H_

#define _tc *(unsigned char*)&
#define _ti *(unsigned int*)(void*)&
#define _tl *(unsigned long*)&
#define _uc unsigned char
#define _sc signed char
#define _ui unsigned int
#define _si signed int
#define _ul unsigned long
#define _tcp (unsigned char *)&

//#define F_CPU 16000000UL  // 16 MHz
#include "system/system.h"
#include "touch/touch.h"
#include "util/delay.h"
//#include "mcc_generated_files/system/system.h"
#include "IS31FL3730.h"
#include <string.h>
#include <avr/pgmspace.h>
#include "font.h"

//#include "spi/spi0.h"
//#include <stdint.h>
//#include <string.h>
//#include <SX126x.h>
//#include <avr/eeprom.h>
#include <avr/io.h>
#include "Timer.h"
#include <stdio.h>
//#include "uart/usart0.h"
// Dichiarazioni delle funzioni EEPROM - Singolo byte
void writeEEPROM(uint16_t address, uint8_t data);
uint8_t readEEPROM(uint16_t address);

// Dichiarazioni delle funzioni EEPROM - Blocchi di dati
void writeEEPROM_block(uint16_t address, const uint8_t* data, uint16_t length);
void readEEPROM_block(uint16_t address, uint8_t* data, uint16_t length);
// EEPROM map per bootloader
#define EE_Address 1		// 2 byte
#define EE_VerFw 3			// 1 byte
#define EE_TypFw 4			// 1 byte

// extern FILE uart_output; // Rimosso per disassociare UART da putchar

#define KA 10
#define KC 11

// Bit-Field
#define SetBit(x,y) ((x) |= (1<<y))
#define ResBit(x,y) ((x) &=(~(1<<y)))
#define ClearBit(x,y) ((x) &=(~(1<<y)))
#define CheckBit(x,y) ((x) & (1<<y))

bool Key ( uint8_t * );
void prn(char character, int* currentX, uint8_t fontWidth, uint8_t yShift);
void prn_space(int* currentX);
void ADC_Init(void); // ADC0 su PC0 - riferimento AVCC, prescaler 128 (125kHz @ 16MHz)
uint16_t ADC_Read(void);
void print(int16_t i, uint8_t mode, uint8_t dots);
unsigned long millis( void );
void delay ( int );
void initHw( void );
void TWI0_BusRecovery(void);
void play(int,int);		// Buzz sound, freq, time    Resonating 2700hz
void PlayOk(void);
bool ReadTemp(void);        // misura completa, blocca ~10 ms
bool ReadTempStart(void);   // avvia la misura (non bloccante)
bool ReadTempEnd(void);     // legge il risultato, >= 10 ms dopo ReadTempStart()
extern int cursor;

#define SensironAddress 0x46  // Sensirion SHT4x I2C address

//uint8_t mapSx[] = {34, 54, 23, 76, 34, 54, 23, 76, 34, 54, 23, 76, 34, 54, 23, 76, 34, 54, 23, 76,34, 54, 23, 76, 34, 54, 23, 76, 34, 54, 23, 76, 87};
extern void (*timer1ms_callback)(void);
extern unsigned long waitCounter;
extern int16_t light;
extern uint16_t degC;  // temperatura in decimi di grado (es. 235 = 23.5°C)
extern uint16_t degC_comp; // temperatura compensata umidita' (decimi)
extern uint16_t pRH;   // umidita' in percentuale intera
extern uint8_t KeyLoc;

// Stagione per compensazione umidita'
#define SEASON_SUMMER 1
#define SEASON_WINTER 0
extern uint8_t season;

// Calcola degC_comp a partire da degC, pRH e season
void ComputeCompensatedTemp(void);

#define SetVibro ResBit(PORTD,2)
#define ResVibro SetBit(PORTD,2)
#define CheckVibro CheckBit(PORTD,2)
#define set_TxEn	SetBit(PORTE,2)
#define res_TxEn	ResBit(PORTE,2)
#define ck_TxEn		CheckBit(PORTE,2)
#define Button	    !CheckBit(PINC,3)
#define SetV1 SetBit(PORTB,0)
#define ResV1 ResBit(PORTB,0)
#define CkV1  CheckBit(PORTB,0)
#define SetV2 SetBit(PORTD,5)
#define ResV2 ResBit(PORTD,5)
#define CkV2  CheckBit(PORTD,5)
//#define SetV3 SetBit(PORTD,4)
//#define ResV3 ResBit(PORTD,4)
#define SetV3 SetBit(PORTD,3)
#define ResV3 ResBit(PORTD,3)
#define CkV3  CheckBit(PORTD,3)
#define SetValv SetBit(PORTC,2)
#define ResValv ResBit(PORTC,2)
#define ckIn1 CheckBit(PINB,2)
#define ckIn2 CheckBit(PINC,1)

void PlayPerElisa(void);

int uart_putchar(char c, FILE *stream);

#define DO4	  261
#define DO4_  277
#define RE4   293
#define RE4_  311
#define MI4   329
#define FA4   349
#define FA4_  370
#define SOL4  392
#define SOL4_ 415
#define LA4   440
#define LA4_  466
#define SI4   494
#define DO5   523
#define DO5_  554
#define RE5   587
#define RE5_  622
#define MI5   659
#define FA5   689
#define FA5_  689
#define SOL5  784
#define LA5   880
#define SI5   988
#define DO6   1046
#define RE6   1174
#define MI6   1318
#define FA6   1397
#define SOL6  1568
#define LA6   1760
#define SI6   1975
#define DO7   2093
#define RE7   2349
#define MI7   2637
#define FA7   2794
#define SOL7  3136
#define LA7   3520
#define SI7   3951

#endif /* HARDWARE_H_ */