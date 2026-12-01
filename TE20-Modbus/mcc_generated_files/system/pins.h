/**
 * Generated Pins Header File
 * 
 * @file pins.h
 * 
 * @defgroup  pinsdriver Pins Driver
 * 
 * @brief This file contains the API prototypes and function macros for the Pins driver.
 *
 * @version Driver Version  1.0.0
*/ 

/*
© [2026] Microchip Technology Inc. and its subsidiaries.

    Subject to your compliance with these terms, you may use Microchip 
    software and any derivatives exclusively with Microchip products. 
    You are responsible for complying with 3rd party license terms  
    applicable to your use of 3rd party software (including open source  
    software) that may accompany Microchip software. SOFTWARE IS ?AS IS.? 
    NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS 
    SOFTWARE, INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT,  
    MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT 
    WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, 
    INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY 
    KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF 
    MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE 
    FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP?S 
    TOTAL LIABILITY ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT 
    EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR 
    THIS SOFTWARE.
*/

#ifndef PINS_H_INCLUDED
#define PINS_H_INCLUDED

#include <avr/io.h>
#include "./port.h"
/**  
 * @ingroup  pinsdriver
 * @name Pin Function Macros
 * Macros for the individual pin functions.
 * @note These sets of macros are generated for all the selected pins in the Pins module.
 */
 ///@{

//get/set IO_PD0 aliases
#define IO_PD0_SetHigh() do { PORTD |= 0x1; } while(0)
#define IO_PD0_SetLow() do { PORTD &= ~0x1; } while(0)
#define IO_PD0_Toggle() do { PIND |= 0x1; } while(0)
#define IO_PD0_GetValue() (PIND & (0x1 << 0))
#define IO_PD0_SetDigitalInput() do { DDRD &= ~0x1; } while(0)
#define IO_PD0_SetDigitalOutput() do { DDRD |= 0x1; } while(0)
#define IO_PD0_SetPullUp() do { PORTD |= 0x1; } while(0)
#define IO_PD0_ResetPullUp() do { PORTD &= ~0x1; } while(0)

//get/set IO_PD1 aliases
#define IO_PD1_SetHigh() do { PORTD |= 0x2; } while(0)
#define IO_PD1_SetLow() do { PORTD &= ~0x2; } while(0)
#define IO_PD1_Toggle() do { PIND |= 0x2; } while(0)
#define IO_PD1_GetValue() (PIND & (0x1 << 1))
#define IO_PD1_SetDigitalInput() do { DDRD &= ~0x2; } while(0)
#define IO_PD1_SetDigitalOutput() do { DDRD |= 0x2; } while(0)
#define IO_PD1_SetPullUp() do { PORTD |= 0x2; } while(0)
#define IO_PD1_ResetPullUp() do { PORTD &= ~0x2; } while(0)

//get/set Buzz aliases
#define Buzz_SetHigh() do { PORTB |= 0x2; } while(0)
#define Buzz_SetLow() do { PORTB &= ~0x2; } while(0)
#define Buzz_Toggle() do { PINB |= 0x2; } while(0)
#define Buzz_GetValue() (PINB & (0x1 << 1))
#define Buzz_SetDigitalInput() do { DDRB &= ~0x2; } while(0)
#define Buzz_SetDigitalOutput() do { DDRB |= 0x2; } while(0)
#define Buzz_SetPullUp() do { PORTB |= 0x2; } while(0)
#define Buzz_ResetPullUp() do { PORTB &= ~0x2; } while(0)

//get/set K1 aliases
#define K1_SetHigh() do { PORTD |= 0x40; } while(0)
#define K1_SetLow() do { PORTD &= ~0x40; } while(0)
#define K1_Toggle() do { PIND |= 0x40; } while(0)
#define K1_GetValue() (PIND & (0x1 << 6))
#define K1_SetDigitalInput() do { DDRD &= ~0x40; } while(0)
#define K1_SetDigitalOutput() do { DDRD |= 0x40; } while(0)
#define K1_SetPullUp() do { PORTD |= 0x40; } while(0)
#define K1_ResetPullUp() do { PORTD &= ~0x40; } while(0)

//get/set K2 aliases
#define K2_SetHigh() do { PORTD |= 0x80; } while(0)
#define K2_SetLow() do { PORTD &= ~0x80; } while(0)
#define K2_Toggle() do { PIND |= 0x80; } while(0)
#define K2_GetValue() (PIND & (0x1 << 7))
#define K2_SetDigitalInput() do { DDRD &= ~0x80; } while(0)
#define K2_SetDigitalOutput() do { DDRD |= 0x80; } while(0)
#define K2_SetPullUp() do { PORTD |= 0x80; } while(0)
#define K2_ResetPullUp() do { PORTD &= ~0x80; } while(0)

//get/set K3 aliases
#define K3_SetHigh() do { PORTE |= 0x1; } while(0)
#define K3_SetLow() do { PORTE &= ~0x1; } while(0)
#define K3_Toggle() do { PINE |= 0x1; } while(0)
#define K3_GetValue() (PINE & (0x1 << 0))
#define K3_SetDigitalInput() do { DDRE &= ~0x1; } while(0)
#define K3_SetDigitalOutput() do { DDRE |= 0x1; } while(0)
#define K3_SetPullUp() do { PORTE |= 0x1; } while(0)
#define K3_ResetPullUp() do { PORTE &= ~0x1; } while(0)

//get/set Light aliases
#define Light_SetHigh() do { PORTC |= 0x1; } while(0)
#define Light_SetLow() do { PORTC &= ~0x1; } while(0)
#define Light_Toggle() do { PINC |= 0x1; } while(0)
#define Light_GetValue() (PINC & (0x1 << 0))
#define Light_SetDigitalInput() do { DDRC &= ~0x1; } while(0)
#define Light_SetDigitalOutput() do { DDRC |= 0x1; } while(0)
#define Light_SetPullUp() do { PORTC |= 0x1; } while(0)
#define Light_ResetPullUp() do { PORTC &= ~0x1; } while(0)

//get/set Xtal aliases
#define Xtal_SetHigh() do { PORTB |= 0x40; } while(0)
#define Xtal_SetLow() do { PORTB &= ~0x40; } while(0)
#define Xtal_Toggle() do { PINB |= 0x40; } while(0)
#define Xtal_GetValue() (PINB & (0x1 << 6))
#define Xtal_SetDigitalInput() do { DDRB &= ~0x40; } while(0)
#define Xtal_SetDigitalOutput() do { DDRB |= 0x40; } while(0)
#define Xtal_SetPullUp() do { PORTB |= 0x40; } while(0)
#define Xtal_ResetPullUp() do { PORTB &= ~0x40; } while(0)

//get/set SCL aliases
#define SCL_SetHigh() do { PORTC |= 0x20; } while(0)
#define SCL_SetLow() do { PORTC &= ~0x20; } while(0)
#define SCL_Toggle() do { PINC |= 0x20; } while(0)
#define SCL_GetValue() (PINC & (0x1 << 5))
#define SCL_SetDigitalInput() do { DDRC &= ~0x20; } while(0)
#define SCL_SetDigitalOutput() do { DDRC |= 0x20; } while(0)
#define SCL_SetPullUp() do { PORTC |= 0x20; } while(0)
#define SCL_ResetPullUp() do { PORTC &= ~0x20; } while(0)

//get/set SDA aliases
#define SDA_SetHigh() do { PORTC |= 0x10; } while(0)
#define SDA_SetLow() do { PORTC &= ~0x10; } while(0)
#define SDA_Toggle() do { PINC |= 0x10; } while(0)
#define SDA_GetValue() (PINC & (0x1 << 4))
#define SDA_SetDigitalInput() do { DDRC &= ~0x10; } while(0)
#define SDA_SetDigitalOutput() do { DDRC |= 0x10; } while(0)
#define SDA_SetPullUp() do { PORTC |= 0x10; } while(0)
#define SDA_ResetPullUp() do { PORTC &= ~0x10; } while(0)

//get/set IO_PB4 aliases
#define IO_PB4_SetHigh() do { PORTB |= 0x10; } while(0)
#define IO_PB4_SetLow() do { PORTB &= ~0x10; } while(0)
#define IO_PB4_Toggle() do { PINB |= 0x10; } while(0)
#define IO_PB4_GetValue() (PINB & (0x1 << 4))
#define IO_PB4_SetDigitalInput() do { DDRB &= ~0x10; } while(0)
#define IO_PB4_SetDigitalOutput() do { DDRB |= 0x10; } while(0)
#define IO_PB4_SetPullUp() do { PORTB |= 0x10; } while(0)
#define IO_PB4_ResetPullUp() do { PORTB &= ~0x10; } while(0)

//get/set IO_PB3 aliases
#define IO_PB3_SetHigh() do { PORTB |= 0x8; } while(0)
#define IO_PB3_SetLow() do { PORTB &= ~0x8; } while(0)
#define IO_PB3_Toggle() do { PINB |= 0x8; } while(0)
#define IO_PB3_GetValue() (PINB & (0x1 << 3))
#define IO_PB3_SetDigitalInput() do { DDRB &= ~0x8; } while(0)
#define IO_PB3_SetDigitalOutput() do { DDRB |= 0x8; } while(0)
#define IO_PB3_SetPullUp() do { PORTB |= 0x8; } while(0)
#define IO_PB3_ResetPullUp() do { PORTB &= ~0x8; } while(0)

//get/set IO_PB5 aliases
#define IO_PB5_SetHigh() do { PORTB |= 0x20; } while(0)
#define IO_PB5_SetLow() do { PORTB &= ~0x20; } while(0)
#define IO_PB5_Toggle() do { PINB |= 0x20; } while(0)
#define IO_PB5_GetValue() (PINB & (0x1 << 5))
#define IO_PB5_SetDigitalInput() do { DDRB &= ~0x20; } while(0)
#define IO_PB5_SetDigitalOutput() do { DDRB |= 0x20; } while(0)
#define IO_PB5_SetPullUp() do { PORTB |= 0x20; } while(0)
#define IO_PB5_ResetPullUp() do { PORTB &= ~0x20; } while(0)

//get/set In1 aliases
#define In1_SetHigh() do { PORTB |= 0x4; } while(0)
#define In1_SetLow() do { PORTB &= ~0x4; } while(0)
#define In1_Toggle() do { PINB |= 0x4; } while(0)
#define In1_GetValue() (PINB & (0x1 << 2))
#define In1_SetDigitalInput() do { DDRB &= ~0x4; } while(0)
#define In1_SetDigitalOutput() do { DDRB |= 0x4; } while(0)
#define In1_SetPullUp() do { PORTB |= 0x4; } while(0)
#define In1_ResetPullUp() do { PORTB &= ~0x4; } while(0)

//get/set In2 aliases
#define In2_SetHigh() do { PORTC |= 0x2; } while(0)
#define In2_SetLow() do { PORTC &= ~0x2; } while(0)
#define In2_Toggle() do { PINC |= 0x2; } while(0)
#define In2_GetValue() (PINC & (0x1 << 1))
#define In2_SetDigitalInput() do { DDRC &= ~0x2; } while(0)
#define In2_SetDigitalOutput() do { DDRC |= 0x2; } while(0)
#define In2_SetPullUp() do { PORTC |= 0x2; } while(0)
#define In2_ResetPullUp() do { PORTC &= ~0x2; } while(0)

//get/set Puls aliases
#define Puls_SetHigh() do { PORTC |= 0x8; } while(0)
#define Puls_SetLow() do { PORTC &= ~0x8; } while(0)
#define Puls_Toggle() do { PINC |= 0x8; } while(0)
#define Puls_GetValue() (PINC & (0x1 << 3))
#define Puls_SetDigitalInput() do { DDRC &= ~0x8; } while(0)
#define Puls_SetDigitalOutput() do { DDRC |= 0x8; } while(0)
#define Puls_SetPullUp() do { PORTC |= 0x8; } while(0)
#define Puls_ResetPullUp() do { PORTC &= ~0x8; } while(0)

//get/set Vel1 aliases
#define Vel1_SetHigh() do { PORTB |= 0x1; } while(0)
#define Vel1_SetLow() do { PORTB &= ~0x1; } while(0)
#define Vel1_Toggle() do { PINB |= 0x1; } while(0)
#define Vel1_GetValue() (PINB & (0x1 << 0))
#define Vel1_SetDigitalInput() do { DDRB &= ~0x1; } while(0)
#define Vel1_SetDigitalOutput() do { DDRB |= 0x1; } while(0)
#define Vel1_SetPullUp() do { PORTB |= 0x1; } while(0)
#define Vel1_ResetPullUp() do { PORTB &= ~0x1; } while(0)

//get/set Valvola aliases
#define Valvola_SetHigh() do { PORTC |= 0x4; } while(0)
#define Valvola_SetLow() do { PORTC &= ~0x4; } while(0)
#define Valvola_Toggle() do { PINC |= 0x4; } while(0)
#define Valvola_GetValue() (PINC & (0x1 << 2))
#define Valvola_SetDigitalInput() do { DDRC &= ~0x4; } while(0)
#define Valvola_SetDigitalOutput() do { DDRC |= 0x4; } while(0)
#define Valvola_SetPullUp() do { PORTC |= 0x4; } while(0)
#define Valvola_ResetPullUp() do { PORTC &= ~0x4; } while(0)

//get/set Vibro aliases
#define Vibro_SetHigh() do { PORTD |= 0x4; } while(0)
#define Vibro_SetLow() do { PORTD &= ~0x4; } while(0)
#define Vibro_Toggle() do { PIND |= 0x4; } while(0)
#define Vibro_GetValue() (PIND & (0x1 << 2))
#define Vibro_SetDigitalInput() do { DDRD &= ~0x4; } while(0)
#define Vibro_SetDigitalOutput() do { DDRD |= 0x4; } while(0)
#define Vibro_SetPullUp() do { PORTD |= 0x4; } while(0)
#define Vibro_ResetPullUp() do { PORTD &= ~0x4; } while(0)

//get/set IO_PD3 aliases
#define IO_PD3_SetHigh() do { PORTD |= 0x8; } while(0)
#define IO_PD3_SetLow() do { PORTD &= ~0x8; } while(0)
#define IO_PD3_Toggle() do { PIND |= 0x8; } while(0)
#define IO_PD3_GetValue() (PIND & (0x1 << 3))
#define IO_PD3_SetDigitalInput() do { DDRD &= ~0x8; } while(0)
#define IO_PD3_SetDigitalOutput() do { DDRD |= 0x8; } while(0)
#define IO_PD3_SetPullUp() do { PORTD |= 0x8; } while(0)
#define IO_PD3_ResetPullUp() do { PORTD &= ~0x8; } while(0)

//get/set Vel3 aliases
#define Vel3_SetHigh() do { PORTD |= 0x10; } while(0)
#define Vel3_SetLow() do { PORTD &= ~0x10; } while(0)
#define Vel3_Toggle() do { PIND |= 0x10; } while(0)
#define Vel3_GetValue() (PIND & (0x1 << 4))
#define Vel3_SetDigitalInput() do { DDRD &= ~0x10; } while(0)
#define Vel3_SetDigitalOutput() do { DDRD |= 0x10; } while(0)
#define Vel3_SetPullUp() do { PORTD |= 0x10; } while(0)
#define Vel3_ResetPullUp() do { PORTD &= ~0x10; } while(0)

//get/set Vel2 aliases
#define Vel2_SetHigh() do { PORTD |= 0x20; } while(0)
#define Vel2_SetLow() do { PORTD &= ~0x20; } while(0)
#define Vel2_Toggle() do { PIND |= 0x20; } while(0)
#define Vel2_GetValue() (PIND & (0x1 << 5))
#define Vel2_SetDigitalInput() do { DDRD &= ~0x20; } while(0)
#define Vel2_SetDigitalOutput() do { DDRD |= 0x20; } while(0)
#define Vel2_SetPullUp() do { PORTD |= 0x20; } while(0)
#define Vel2_ResetPullUp() do { PORTD &= ~0x20; } while(0)

//get/set TxEn aliases
#define TxEn_SetHigh() do { PORTE |= 0x4; } while(0)
#define TxEn_SetLow() do { PORTE &= ~0x4; } while(0)
#define TxEn_Toggle() do { PINE |= 0x4; } while(0)
#define TxEn_GetValue() (PINE & (0x1 << 2))
#define TxEn_SetDigitalInput() do { DDRE &= ~0x4; } while(0)
#define TxEn_SetDigitalOutput() do { DDRE |= 0x4; } while(0)
#define TxEn_SetPullUp() do { PORTE |= 0x4; } while(0)
#define TxEn_ResetPullUp() do { PORTE &= ~0x4; } while(0)
///@}

/**
 * @ingroup  pinsdriver
 * @brief Initializes the General Purpose Input/Output (GPIO), peripheral I/O pins and related registers.
 * @param None.
 * @return None.
 */
void PIN_MANAGER_Initialize();

#endif /* PINS_H_INCLUDED */
