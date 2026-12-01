#ifndef _font
#define _font

// Fatto si fa per dire con The Dot Factory
// 5x8 LCD HD44780U A02 6pts

#define FONT_5X8_WIDTH  5
#define FONT_4X8_WIDTH  4
#define FONT_START_CHAR '0'

// Font 5x8 - monospaced, 5 bytes per character, starting from '0'
extern const unsigned char font_5x8[];

// Font 4x8 - monospaced, 4 bytes per character, starting from '0'
// Allineato in basso (shift <<2 rispetto all'originale)
// Esteso in ordine ASCII fino a 'Z' (':' = glifo 'o', ';' = glifo 'f')
#define FONT_4X8_LASTCHAR 'Z'
extern const unsigned char font_4x8[];

#endif