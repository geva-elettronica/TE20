/*
 * define.h - include unico del progetto TE20-Modbus
 *
 * Created: 15/02/2026
 *  Author: x-gio
 */


#ifndef define_h
#define define_h

// PetitModbusPort.c include TR20_hw.h se questa macro non e' definita:
// sul TE20 non esiste, le macro UART0_IsTxReady/UART0_Write arrivano da uart/usart0.h
#define TR20_WIEGAND_PROJECT

#include "TE20_hw.h"
#include "PetitModbus/PetitModbus.h"
#include "PetitModbus/PetitModbusPort.h"
#include "uart/usart0.h"
#include "system/system.h"

// Il tick 1 ms del TE20 chiama timer1ms_callback (vedi TE20_hw.c): in main()
// gli si assegna PetitModBus_TimerValues, che incrementa PetitModbusTimerValue.

void putch(char c);


#endif /* define_h */
