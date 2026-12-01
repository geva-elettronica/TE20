/**
  * EXINT Generated Driver File
  *
  * @file exint.c
  *
  * @ingroup exint
  *
  * @brief This file contains the API implementation for the EXINT module driver. 
  *
  * @version EXINT Driver Version 1.0.0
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
#include <avr/io.h>
#include "../exint.h"

int8_t EXINT_Initialize(void) 
{
    //ISC0 LOW_LEVEL_OF_INTX; ISC1 LOW_LEVEL_OF_INTX; 
    EICRA = 0x0;
    return 0;
}

bool EXINT_Get_INT0_InterruptFlagStatus(void)
{
    if (EIFR  & INTF0) {
        return true;
    } else {
        return false;
    }
}

bool EXINT_Get_INT1_InterruptFlagStatus(void)
{
    if (EIFR  & INTF1) {
        return true;
    } else {
        return false;
    }
}

void EXINT_Enable_INT0_Interrupt(void)
{
    EIMSK |= (1 << INT0);
}

void EXINT_Enable_INT1_Interrupt(void)
{
    EIMSK |= (1 << INT1);
}

void EXINT_Disable_INT0_Interrupt(void)
{
    EIMSK &= ~(1 << INT0);
}

void EXINT_Disable_INT1_Interrupt(void)
{
    EIMSK &= ~(1 << INT1);
}


