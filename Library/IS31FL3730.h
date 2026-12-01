/*
 * IS31FL3730-QFLS2-TR
 * ad 0x60 & 0x63
 * 
*/

#ifndef _IS31FL3730_H_
#define _IS31FL3730_H_

//#include "mcc_generated_files/i2c_host/i2c_host_interface.h"
//#include "mcc_generated_files/i2c_host/twi0.h"
#include "i2c_host/i2c_host_interface.h"
#include "i2c_host/twi0.h"

// Prima tutti i define
#define ISSI_REG_CONFIG   0x00
#define ISSI_REG_MATRIX1  0x01    
#define ISSI_REG_MATRIX2  0x0E    
#define ISSI_REG_UPDATE   0x0C
#define ISSI_REG_LE       0x0D
#define ISSI_REG_BRIGHT   0x19
#define ISSI_REG_RESET    0xFF

#define Default_Mode      0B00001000  // Single color display 2
#define Default_reg_le    0x17  // 35mA

// PRIMA definisci la struttura
typedef struct {
    uint8_t i2caddr1;  // Indirizzo del primo IC
    uint8_t i2caddr2;  // Indirizzo del secondo IC
    uint8_t brightness;  // Luminosità comune per entrambi gli IC
    uint8_t buf_matrix[16];  // Buffer unico per entrambi gli IC
} IS31FL3730;

// POI dichiara la variabile esterna
extern IS31FL3730 driver;

// Dichiarazioni delle funzioni
void IS31FL3730_begin(void);
void IS31FL3730_update(void);
void IS31FL3730_clear(void);
void IS31FL3730_set_bright(uint8_t bright);
void IS31FL3730_set_le(uint8_t light_effect_register);
void IS31FL3730_set_decimal(uint8_t c);
void IS31FL3730_set_pixel(uint8_t x, uint8_t y, uint8_t c);
void IS31FL3730_set_col(uint8_t col, uint8_t data);
void IS31FL3730_set_row(uint8_t row, uint8_t data);
void IS31FL3730_set_data(uint8_t *data);
bool IS31FL3730_writeRegister8(uint8_t addr, uint8_t reg, uint8_t data);

#endif