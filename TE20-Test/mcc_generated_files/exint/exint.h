/**
 * EXINT Generated Driver API Header File
 *
 * @file exint.h
 *
 * @defgroup exint Exint Driver
 *
 * @brief This file contains the API prototypes for the External Interrupt driver.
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
  
#ifndef EXINT_H
#define EXINT_H

#include "../system/utils/compiler.h"
#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif 

/**
 * @ingroup exint
 * @brief Initializes the Exint interface
 * @param None.
 * @retval 0 - The external interrupt initialization is successful .
 * @retval 1 - The external interrupt initialization is unsuccessful .
 */
int8_t EXINT_Initialize(void);

/**
 * @ingroup exint
 * @brief Checks the INT0 flag status
 * @param None.
 * @retval True  - External interrupt on INT0 detected.
 * @retval False - No External interrupt on INT0 detected.
 */
bool EXINT_Get_INT0_InterruptFlagStatus(void);

/**
 * @ingroup exint
 * @brief Checks the INT1 flag status.
 * @param None.
 * @retval True  - External interrupt on INT1 detected.
 * @retval False - No External interrupt on INT1 detected.
 */
bool EXINT_Get_INT1_InterruptFlagStatus(void);

/**
 * @ingroup exint
 * @brief Enables the INT0 external interrupt.
 * @param None.
 * @return None.
 */
void EXINT_Enable_INT0_Interrupt(void);

/**
 * @ingroup exint
 * @brief Enables the INT1 external interrupt.
 * @param None.
 * @return None.
 */
void EXINT_Enable_INT1_Interrupt(void);

/**
 * @ingroup exint
 * @brief Disables the INT0 external interrupt.
 * @param None.
 * @return None.
 */
void EXINT_Disable_INT0_Interrupt(void);

/**
 * @ingroup exint
 * @brief Disables the INT1 external interrupt.
 * @param None.
 * @return None.
 */
void EXINT_Disable_INT1_Interrupt(void);

#ifdef __cplusplus
}
#endif

#endif    //EXINT_H
