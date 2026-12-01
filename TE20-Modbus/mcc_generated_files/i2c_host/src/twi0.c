/**
  * TWI0 Generated Driver File
  *
  * @file twi0.c
  *
  * @ingroup i2c_host
  *
  * @brief This file contains the API implementations for the TWI0 module.
  *
  * @version TWI0 Driver Version 1.0.0
*/

/*
� [2026] Microchip Technology Inc. and its subsidiaries.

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

#include "../twi0.h"
#include <stdbool.h>
#include <stdlib.h>
#include "../../system/utils/compiler.h"

#define STATUS_BIT_MASK_VALUE 0xF8

static void TWI0_Close(void);
static void TWI0_ReadStart(void);
static void TWI0_WriteStart(void);
static void TWI0_EventHandler(void);
static void TWI0_DefaultCallback(void);

/* I2C Internal API's */
static uint8_t TWI0_GetRxData(void);
static void TWI0_SendTxData(uint8_t data);
static inline void TWI0_ResetBus(void);
static inline void TWI0_EnableRestart(void);
static inline void TWI0_DisableRestart(void);
static inline void TWI0_SendStop(void);
static inline void TWI0_ClearErrorFlags(void);
static inline void TWI0_EnableInterrupts(void);
static inline void TWI0_DisableInterrupts(void);
static inline void TWI0_ClearInterrupts(void);
static inline void TWI0_HostSendAck(void);
static inline void TWI0_HostSendNack(void);

/* Host */
/* TWI0 interfaces */
static i2c_event_states_t I2C_EVENT_IDLE(void);
static i2c_event_states_t I2C_EVENT_SEND_ADR_READ(void);   
static i2c_event_states_t I2C_EVENT_SEND_ADR_WRITE(void);
static i2c_event_states_t I2C_EVENT_TX(void);
static i2c_event_states_t I2C_EVENT_RX(void);
static i2c_event_states_t I2C_EVENT_SEND_START_READ(void);
static i2c_event_states_t I2C_EVENT_SEND_START_WRITE(void);
static i2c_event_states_t I2C_EVENT_SEND_RESTART(void);
static i2c_event_states_t I2C_EVENT_SEND_STOP(void);
static i2c_event_states_t I2C_EVENT_RX_ACK(void);
static i2c_event_states_t I2C_EVENT_TX_ACK(void);
static i2c_event_states_t I2C_EVENT_NACK_STOP(void);
static i2c_event_states_t I2C_EVENT_NACK_RESTART(void);
static i2c_event_states_t I2C_EVENT_RESET(void);
static i2c_event_states_t I2C_EVENT_ADDRESS_NACK(void);
static i2c_event_states_t I2C_EVENT_BUS_ERROR(void);

/**
  Section: Driver Interface
*/
const i2c_host_interface_t I2C0_Host = {
  .Initialize = TWI0_Initialize,
  .Deinitialize = TWI0_Deinitialize,
  .Write = TWI0_Write,
  .Read = TWI0_Read,
  .WriteRead = TWI0_WriteRead,
  .TransferSetup = NULL,
  .ErrorGet = TWI0_ErrorGet,
  .IsBusy = TWI0_IsBusy,
  .CallbackRegister = TWI0_CallbackRegister,
  .Tasks = TWI0_Tasks
};

/**
 Section: Private Variable Definitions
 */

// I2C Event Callback List
typedef enum {
    I2C_DATA_COMPLETE = 0,
    I2C_WRITE_COLLISION,
    I2C_ADDRESSNACK,
    I2C_DATA_NACK,
    I2C_TIMEOUT,
    I2C_NULL
} I2C0_callbackIndex_t;

static void (*TWI0_Callback)(void) = NULL;
volatile i2c_event_status_t twi0_Status = {0};

typedef i2c_event_states_t (*twi0eventHandler)(void);
const twi0eventHandler twi0_eventTable[] = {
    I2C_EVENT_IDLE,     
    I2C_EVENT_SEND_ADR_READ,    
    I2C_EVENT_SEND_ADR_WRITE,
    I2C_EVENT_TX,
    I2C_EVENT_RX,
    I2C_EVENT_SEND_START_READ,
    I2C_EVENT_SEND_START_WRITE,
    I2C_EVENT_SEND_RESTART,
    I2C_EVENT_SEND_STOP,
    I2C_EVENT_RX_ACK,
    I2C_EVENT_TX_ACK,
    I2C_EVENT_NACK_STOP,
    I2C_EVENT_NACK_RESTART,
    I2C_EVENT_RESET,
    I2C_EVENT_ADDRESS_NACK,
    I2C_EVENT_BUS_ERROR
};

void TWI0_Initialize(void)
{   
    //TWPS 0; TWS 0x0; 
    TWSR0 = 0x0;
    //TWA 0x0; TWGCE disabled; 
    TWAR0 = 0x0;
    //TWDR0 undefined; 
    TWDR0 = 0x0;
    //TWEA disabled; TWEN enabled; TWIE false; TWINT disabled; TWSTA disabled; TWSTO disabled; TWWC disabled; 
    TWCR0 = 0x4;
    //TWAM 0x0; 
    TWAMR0 = 0x0;

    
    //Host Baud Rate Control
    TWBR0 = (uint8_t)TWI0_BAUD(100000, 8000000, 1);
    
    
    TWI0_CallbackRegister(TWI0_DefaultCallback);
}

void TWI0_Deinitialize(void)
{  
    //TWPS 0; TWS 0x0; 
    TWSR0 = 0x00;
    //TWA 0x0; TWGCE disabled; 
    TWAR0 = 0x00;
    //TWDR0 undefined; 
    TWDR0 = 0x00;
    //TWEA disabled; TWEN enabled; TWIE false; TWINT disabled; TWSTA disabled; TWSTO disabled; TWWC disabled; 
    TWCR0 = 0x00;
    //TWAM 0x0; 
    TWAMR0 = 0x00;


    //Host Baud Rate Control
    TWBR0 = (uint8_t)TWI0_BAUD(100000, 8000000, 1);
    
    
    TWI0_CallbackRegister(TWI0_DefaultCallback);
}

bool TWI0_Write(uint16_t address, uint8_t *data, size_t dataLength)
{
    bool retStatus = false;
    if (!TWI0_IsBusy())
    {
        twi0_Status.busy = true;
        twi0_Status.address = address;
        twi0_Status.switchToRead = false;
        twi0_Status.writePtr = data;
        twi0_Status.writeLength = dataLength;
        twi0_Status.readPtr = NULL;
        twi0_Status.readLength = 0;
        twi0_Status.errorState = I2C_ERROR_NONE;
        TWI0_WriteStart();
        retStatus = true;
    }
    return retStatus;
}

bool TWI0_Read(uint16_t address, uint8_t *data, size_t dataLength)
{
    bool retStatus = false;
    if (!TWI0_IsBusy())
    {
        twi0_Status.busy = true;
        twi0_Status.address = address;
        twi0_Status.switchToRead = false;
        twi0_Status.readPtr = data;
        twi0_Status.readLength = dataLength;
        twi0_Status.writePtr = NULL;
        twi0_Status.writeLength = 0;
        twi0_Status.errorState = I2C_ERROR_NONE;
        TWI0_ReadStart();
        retStatus = true;
    }
    return retStatus;
}

bool TWI0_WriteRead(uint16_t address, uint8_t *writeData, size_t writeLength, uint8_t *readData, size_t readLength)
{
    bool retStatus = false;
    if (!TWI0_IsBusy())
    {
        twi0_Status.busy = true;
        twi0_Status.address = address;
        twi0_Status.switchToRead = true;
        twi0_Status.writePtr = writeData;
        twi0_Status.writeLength = writeLength;
        twi0_Status.readPtr = readData;
        twi0_Status.readLength = readLength;
        twi0_Status.errorState = I2C_ERROR_NONE;
        TWI0_WriteStart();
        retStatus = true;
    }
    return retStatus;
}

i2c_host_error_t TWI0_ErrorGet(void)
{
    i2c_host_error_t retErrorState = twi0_Status.errorState;
    twi0_Status.errorState = I2C_ERROR_NONE;
    return retErrorState;
}

bool TWI0_IsBusy(void)
{
    return (twi0_Status.busy);
}

void TWI0_CallbackRegister(void (*callbackHandler)(void))
{
    if (callbackHandler != NULL)
    {
        TWI0_Callback = callbackHandler;
    }
}

void TWI0_Tasks(void)
{
    
    bool retStatus = TWI0_IsBusy();
    if (retStatus)
    {
        if(twi0_Status.errorState == I2C_ERROR_NONE)
        {
            if (TWCR0 & (1 << TWINT))
            {
                TWI0_EventHandler();
            }
        }
    }
}

/**
 Section: Private Interfaces
 */
static void TWI0_StartSend(void)
{
    //Enable TWI0 Start
    TWCR0  |= ((1 << TWSTA) | (1 << TWINT) | (1 << TWEN));
}

static inline void TWI0_ClearStart(void)
{
    //Clear TWI0 Start
    TWCR0  &= ~(1 << TWSTA);
}

static void TWI0_ReadStart(void)
{
    twi0_Status.state = I2C_EVENT_SEND_START_READ();
}

static void TWI0_WriteStart(void)
{
    twi0_Status.state = I2C_EVENT_SEND_START_WRITE();
}

static void TWI0_Close(void)
{
    twi0_Status.busy = false;
    twi0_Status.address = 0xFF;
    twi0_Status.writePtr = NULL;
    twi0_Status.readPtr = NULL;
    twi0_Status.state = I2C_STATE_IDLE;
    TWI0_ClearInterrupts();
    TWI0_DisableInterrupts();
}

static void TWI0_EventHandler(void)
{
    twi0_Status.state = twi0_eventTable[twi0_Status.state]();
}

static uint8_t TWI0_GetStatus(void)
{
    return TWSR0 & STATUS_BIT_MASK_VALUE;
}

static void TWI0_DefaultCallback(void)
{
    // Default Callback for Error Indication
}

/* I2C Event interfaces */
static i2c_event_states_t I2C_EVENT_RESET(void)
{
    TWI0_ResetBus();
    twi0_Status.busy = false;
    twi0_Status.errorState = I2C_ERROR_NONE;
    return I2C_STATE_RESET;
}

static i2c_event_states_t I2C_EVENT_IDLE(void)
{
    //TWI0_ResetBus();
    twi0_Status.busy = false;
    twi0_Status.errorState = I2C_ERROR_NONE;
    return I2C_STATE_IDLE;
}

static i2c_event_states_t I2C_EVENT_SEND_START_READ(void)
{
    TWI0_StartSend();
    return I2C_STATE_SEND_ADR_READ;
}

static i2c_event_states_t I2C_EVENT_SEND_START_WRITE(void)
{
    TWI0_StartSend();
    return I2C_STATE_SEND_ADR_WRITE;
}

static i2c_event_states_t I2C_EVENT_SEND_RESTART(void)
{
    TWI0_StartSend();
    return I2C_EVENT_SEND_START_READ();
}

static i2c_event_states_t I2C_EVENT_SEND_STOP(void)
{
    TWI0_SendStop();
    TWI0_Close();
    return I2C_STATE_IDLE;
}

static i2c_event_states_t I2C_EVENT_ADDRESS_NACK(void)
{
    twi0_Status.errorState = I2C_ERROR_FAIL;
    
	return I2C_EVENT_SEND_STOP();
}

static i2c_event_states_t I2C_EVENT_SEND_ADR_READ(void)
{
    // Check if START or REPSTART was successfully sent
	if (!(((TWI0_GetStatus() == 0x08) || (TWI0_GetStatus() == 0x10))))
		return I2C_EVENT_RESET();

	TWI0_SendTxData((twi0_Status.address << 1) | 1);
	
    // Clear Start bit
	TWI0_ClearStart();

	// Clearing INT flag starts operation
	TWI0_ClearInterrupts();

	return I2C_STATE_RX_ACK;
}

static i2c_event_states_t I2C_EVENT_SEND_ADR_WRITE(void)
{
    // Check if START or REPSTART was successfully sent
	if (!(((TWI0_GetStatus() == 0x08) || (TWI0_GetStatus() == 0x10))))
		return I2C_EVENT_RESET();

	TWI0_SendTxData(twi0_Status.address << 1);
	
    // Clear Start bit
	TWI0_ClearStart();

	// Clearing INT flag starts operation
	TWI0_ClearInterrupts();

	return I2C_STATE_TX_ACK;
}

static i2c_event_states_t I2C_EVENT_RX_ACK(void)
{
    if (twi0_Status.readLength == 1)
        TWI0_HostSendNack();   // Ultimo byte -> NACK
    else
        TWI0_HostSendAck();    // Altri byte -> ACK

	// Clearing INT flag starts receive operation
	TWI0_ClearInterrupts();

	return I2C_STATE_RX;
}

static i2c_event_states_t I2C_EVENT_TX_ACK(void)
{
    // Check if SLA+W received NACK
	//if (!((TWI0_GetStatus() == 0x18)))
	//	return I2C_EVENT_ADDRESS_NACK();
        
	return I2C_STATE_TX;
}

static i2c_event_states_t I2C_EVENT_NACK_STOP(void)
{
	TWI0_SendStop();
	return I2C_STATE_IDLE;
}

static i2c_event_states_t I2C_EVENT_NACK_RESTART(void)
{
	TWI0_StartSend();
	return I2C_EVENT_SEND_START_READ();
}

static i2c_event_states_t I2C_EVENT_TX(void)
{
    if (((TWI0_GetStatus() == 0x30) || (TWI0_GetStatus() == 0x48) || (TWI0_GetStatus() == 0x20))) // Slave replied with NACK
	{

		return I2C_EVENT_SEND_STOP();
	} 
    else
    {
        if((twi0_Status.writeLength)--)
        {
            TWI0_SendTxData(*twi0_Status.writePtr++);
            // Clearing INT flag starts operation
            TWI0_ClearInterrupts();
            return I2C_STATE_TX;
        }
        else
        {
            if(twi0_Status.switchToRead) 
            {
                twi0_Status.switchToRead = false;
                return I2C_EVENT_SEND_START_READ();
            }
            else
                return I2C_EVENT_SEND_STOP();
        }
	}
}

static i2c_event_states_t I2C_EVENT_RX(void)
{
	if ((TWI0_GetStatus() != 0x50) && (TWI0_GetStatus() != 0x58))
		return I2C_EVENT_RESET();

	*twi0_Status.readPtr = TWI0_GetRxData();
	twi0_Status.readPtr++;

	if (--twi0_Status.readLength)
    {
		// Imposta ACK/NACK per il prossimo byte
		if (twi0_Status.readLength == 1)
			TWI0_HostSendNack();   // Prossimo è l'ultimo -> NACK
		else
			TWI0_HostSendAck();    // Altri da leggere -> ACK

		// Clearing INT flag starts operation
	    TWI0_ClearInterrupts();
		return I2C_STATE_RX;
	}
    else
    {
		// Ultimo byte ricevuto, manda STOP
		TWI0_SendStop();
		TWI0_Close();
        return I2C_STATE_IDLE;
	}
}

static i2c_event_states_t I2C_EVENT_BUS_ERROR(void)
{
    TWI0_ResetBus();
    twi0_Status.busy = false;
    twi0_Status.errorState = I2C_ERROR_FAIL;
    return I2C_EVENT_RESET();
}

/**
 Section: Register Level Interfaces
 */

static uint8_t TWI0_GetRxData(void)
{
    return TWDR0;
}

static void TWI0_SendTxData(uint8_t data)
{
    TWDR0 = data;
}

static inline void TWI0_ResetBus(void)
{
    //Set Clear Buffer Flag
    TWCR0 = ((1 << TWSTO) | (1 << TWINT));
}

static inline void TWI0_EnableRestart(void)
{
    //Enable TWI0 Restart
    TWCR0  |= ((1 << TWSTA)| (1 << TWINT));
}

static inline void TWI0_DisableRestart(void)
{
    /*
    //Disable TWI0 Restart
    TWCR0  &= ~(1 << TWSTA);
    */
}

static inline void TWI0_SendStop(void)
{
    //Clear Start Bit
    TWCR0 |= ((1 << TWSTO) | (1 << TWINT) | (1 << TWEN));
}

static inline void TWI0_ClearErrorFlags(void)
{
    TWCR0 &= ~(1 << TWEA);
}

static inline void TWI0_HostSendAck(void)
{
    TWCR0 |= (1 << TWEA);    // TWEA=1 -> ACK
}

static inline void TWI0_HostSendNack(void)
{
    TWCR0 &= ~(1 << TWEA);   // TWEA=0 -> NACK
}

static inline void TWI0_EnableInterrupts(void)
{
    TWCR0 |= (1 << TWIE);
}

static inline void TWI0_DisableInterrupts(void)
{
    TWCR0 &= ~(1 << TWIE);
}

static inline void TWI0_ClearInterrupts(void)
{
    TWCR0 |= (1 << TWINT);
}