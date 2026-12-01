#include "IS31FL3730.h"
#include <string.h>  // Per memcpy

extern void TWI0_BusRecovery(void);

// Aggiungi una variabile globale statica per il driver
IS31FL3730 driver;

void IS31FL3730_begin( void ) {
    driver.i2caddr1 = 0x60;// Definizione degli indirizzi I2C per i due oggetti
    driver.i2caddr2 = 0x63;
    driver.brightness = 40;
    
    // Inizializza entrambi gli IC
    IS31FL3730_writeRegister8(driver.i2caddr1, ISSI_REG_CONFIG, Default_Mode);
    IS31FL3730_writeRegister8(driver.i2caddr2, ISSI_REG_CONFIG, Default_Mode);
    IS31FL3730_writeRegister8(driver.i2caddr1, ISSI_REG_BRIGHT, driver.brightness);
    IS31FL3730_writeRegister8(driver.i2caddr2, ISSI_REG_BRIGHT, driver.brightness);
    IS31FL3730_set_le(Default_reg_le);

    IS31FL3730_clear();
}

void IS31FL3730_update(void) {
    uint8_t locbuf[9] = {ISSI_REG_MATRIX2};
    
    for (int r = 0; r < 8; ++r) {
        locbuf[r+1] = 0; // Inizializza il byte di destinazione
        for (int c = 0; c < 8; ++c) {
            // Sposta il bit corrispondente
            if (driver.buf_matrix[15-c] & (1 << r)) {
                locbuf[r+1] |= (1 << (7 - c));
            }
        }
    }
    if (!I2C0_Host_Write(driver.i2caddr1, locbuf, 9)) {
        return;
    }
    uint16_t timeout = 5000;
    while (I2C0_Host_IsBusy() && --timeout) I2C0_Host_Tasks();
    if (!timeout) { TWI0_BusRecovery(); return; }

    IS31FL3730_writeRegister8(driver.i2caddr1, ISSI_REG_UPDATE, 0x01);

    // Invia i secondi 8 byte al secondo IC
    for (int r = 0; r < 8; ++r) {
        locbuf[r+1] = 0; // Inizializza il byte di destinazione
        for (int c = 0; c < 8; ++c) {
            // Sposta il bit corrispondente
            if (driver.buf_matrix[7-c] & (1 << r)) {
                locbuf[r+1] |= (1 << (7 - c));
            }
        }
    }
    if (!I2C0_Host_Write(driver.i2caddr2, locbuf, 9)) {
        return;
    }
    timeout = 5000;
    while (I2C0_Host_IsBusy() && --timeout) I2C0_Host_Tasks();
    if (!timeout) { TWI0_BusRecovery(); return; }

    IS31FL3730_writeRegister8(driver.i2caddr2, ISSI_REG_UPDATE, 0x01);
}

void IS31FL3730_clear(void) {
    for (uint8_t i = 0; i < 16; i++) {
        driver.buf_matrix[i] = 0;
    }
    IS31FL3730_update();
}

void IS31FL3730_set_le(uint8_t light_effect_register) {
    IS31FL3730_writeRegister8(driver.i2caddr1, ISSI_REG_LE, light_effect_register);
    IS31FL3730_writeRegister8(driver.i2caddr2, ISSI_REG_LE, light_effect_register);
}

void IS31FL3730_set_bright(uint8_t bright) {
    driver.brightness = bright;
    if (driver.brightness > 127) driver.brightness = 127;
    IS31FL3730_writeRegister8(driver.i2caddr1, ISSI_REG_BRIGHT, driver.brightness);
    IS31FL3730_writeRegister8(driver.i2caddr2, ISSI_REG_BRIGHT, driver.brightness);
}

void IS31FL3730_set_decimal(uint8_t c) {
    if (c == 1) driver.buf_matrix[7] |= 0x40;
    else driver.buf_matrix[7] &= 0xBF;
}

void IS31FL3730_set_pixel(uint8_t x, uint8_t y, uint8_t c) {
    if (c == 1) driver.buf_matrix[x] |= (1 << y);
    else driver.buf_matrix[x] &= ~(1 << y);
}

void IS31FL3730_set_col(uint8_t col, uint8_t data) {
    if (col >= 16) return;  // Controllo dei limiti
    driver.buf_matrix[col] = data;
}

void IS31FL3730_set_row(uint8_t row, uint8_t data) {
    for (uint8_t x = 0; x < 5; x++)
        IS31FL3730_set_pixel(x, row, (data & (1 << (4 - x))) > 0);
}

void IS31FL3730_set_data(uint8_t *data) {
    for (uint8_t y = 0; y < 7; y++)
        IS31FL3730_set_row(y, data[y]);
}

bool IS31FL3730_writeRegister8(uint8_t addr, uint8_t reg, uint8_t data) {
    uint8_t writeData[] = {reg, data};
    bool success = I2C0_Host_Write(addr, writeData, 2);

    uint16_t timeout = 5000;
    while (I2C0_Host_IsBusy() && --timeout) I2C0_Host_Tasks();
    if (!timeout) { TWI0_BusRecovery(); return false; }

    return success;
}

