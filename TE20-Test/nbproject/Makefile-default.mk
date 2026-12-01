#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=mcc_generated_files/adc/src/adc.c mcc_generated_files/exint/src/exint.c mcc_generated_files/i2c_host/src/twi0.c mcc_generated_files/spi/src/spi0.c mcc_generated_files/system/src/cpuint.c mcc_generated_files/system/src/cpu.c mcc_generated_files/system/src/pins.c mcc_generated_files/system/src/protected_io.S mcc_generated_files/system/src/system.c mcc_generated_files/system/src/config_bits.c mcc_generated_files/tc0/src/tc0.c mcc_generated_files/tc16/src/tc3.c mcc_generated_files/tc16/src/tc1.c mcc_generated_files/touch/example/touch_example.c mcc_generated_files/touch/touch.c mcc_generated_files/uart/src/usart0.c main.c ../Library/IS31FL3730.c ../Library/TE20_hw.c ../Library/font.c ../Library/Timer.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/mcc_generated_files/adc/src/adc.o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o ${OBJECTDIR}/mcc_generated_files/system/src/system.o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o ${OBJECTDIR}/mcc_generated_files/touch/touch.o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o ${OBJECTDIR}/main.o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ${OBJECTDIR}/_ext/150355788/font.o ${OBJECTDIR}/_ext/150355788/Timer.o
POSSIBLE_DEPFILES=${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d ${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d ${OBJECTDIR}/mcc_generated_files/system/src/system.o.d ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d ${OBJECTDIR}/mcc_generated_files/touch/touch.o.d ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d ${OBJECTDIR}/_ext/150355788/TE20_hw.o.d ${OBJECTDIR}/_ext/150355788/font.o.d ${OBJECTDIR}/_ext/150355788/Timer.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/mcc_generated_files/adc/src/adc.o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o ${OBJECTDIR}/mcc_generated_files/system/src/system.o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o ${OBJECTDIR}/mcc_generated_files/touch/touch.o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o ${OBJECTDIR}/main.o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ${OBJECTDIR}/_ext/150355788/font.o ${OBJECTDIR}/_ext/150355788/Timer.o

# Source Files
SOURCEFILES=mcc_generated_files/adc/src/adc.c mcc_generated_files/exint/src/exint.c mcc_generated_files/i2c_host/src/twi0.c mcc_generated_files/spi/src/spi0.c mcc_generated_files/system/src/cpuint.c mcc_generated_files/system/src/cpu.c mcc_generated_files/system/src/pins.c mcc_generated_files/system/src/protected_io.S mcc_generated_files/system/src/system.c mcc_generated_files/system/src/config_bits.c mcc_generated_files/tc0/src/tc0.c mcc_generated_files/tc16/src/tc3.c mcc_generated_files/tc16/src/tc1.c mcc_generated_files/touch/example/touch_example.c mcc_generated_files/touch/touch.c mcc_generated_files/uart/src/usart0.c main.c ../Library/IS31FL3730.c ../Library/TE20_hw.c ../Library/font.c ../Library/Timer.c



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=ATmega328PB
# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/adc/src/adc.o: mcc_generated_files/adc/src/adc.c  .generated_files/flags/default/1202bc055c16a6748704e47c6c815b05629ac39 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/adc/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o -o ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o mcc_generated_files/adc/src/adc.c 
	
${OBJECTDIR}/mcc_generated_files/exint/src/exint.o: mcc_generated_files/exint/src/exint.c  .generated_files/flags/default/25e77c205b7ab88db039773efe7179fc9d0a9757 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/exint/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o -o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o mcc_generated_files/exint/src/exint.c 
	
${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o: mcc_generated_files/i2c_host/src/twi0.c  .generated_files/flags/default/58f075b91040a8072dfbe2c20282561ebd972aec .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/i2c_host/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o -o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o mcc_generated_files/i2c_host/src/twi0.c 
	
${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o: mcc_generated_files/spi/src/spi0.c  .generated_files/flags/default/97f36d2b7f37f06d7294d1cadad7fed2063e930f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/spi/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o -o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o mcc_generated_files/spi/src/spi0.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o: mcc_generated_files/system/src/cpuint.c  .generated_files/flags/default/c26f67f7476e9f4ce9b8afd324164012fd2b4f33 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o mcc_generated_files/system/src/cpuint.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpu.o: mcc_generated_files/system/src/cpu.c  .generated_files/flags/default/3cdf7394ada9314ca174959e3edc2c8f9cc38628 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o mcc_generated_files/system/src/cpu.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/pins.o: mcc_generated_files/system/src/pins.c  .generated_files/flags/default/8f57cf99ff521b88efe66dddfeced9bb3b1ae3f6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/pins.o -o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o mcc_generated_files/system/src/pins.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/system.o: mcc_generated_files/system/src/system.c  .generated_files/flags/default/56f63fd424529f7bc4c3ea00248984928dfa6845 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/system.o -o ${OBJECTDIR}/mcc_generated_files/system/src/system.o mcc_generated_files/system/src/system.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o: mcc_generated_files/system/src/config_bits.c  .generated_files/flags/default/b84e9d73e997dfe021a1bd786f0b01e5e789b469 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o -o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o mcc_generated_files/system/src/config_bits.c 
	
${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o: mcc_generated_files/tc0/src/tc0.c  .generated_files/flags/default/6286971e851d3ae32897965ffd8ec95b9fa318ce .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc0/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o -o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o mcc_generated_files/tc0/src/tc0.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o: mcc_generated_files/tc16/src/tc3.c  .generated_files/flags/default/47b42ce3a5252d08163128c632942e3e99372f49 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o mcc_generated_files/tc16/src/tc3.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o: mcc_generated_files/tc16/src/tc1.c  .generated_files/flags/default/b523356cdff07e3550ae2006451ac5f4bd2f2c81 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o mcc_generated_files/tc16/src/tc1.c 
	
${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o: mcc_generated_files/touch/example/touch_example.c  .generated_files/flags/default/516cc8412f66544d1ca9ff08fcbe91e0eb9cc0dd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch/example" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o -o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o mcc_generated_files/touch/example/touch_example.c 
	
${OBJECTDIR}/mcc_generated_files/touch/touch.o: mcc_generated_files/touch/touch.c  .generated_files/flags/default/226fe3ac5fecbcb64d5901f703362857a518dc80 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/touch.o -o ${OBJECTDIR}/mcc_generated_files/touch/touch.o mcc_generated_files/touch/touch.c 
	
${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o: mcc_generated_files/uart/src/usart0.c  .generated_files/flags/default/eaef8b19127aa14dec6424f0da046d1fb406597e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/uart/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o -o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o mcc_generated_files/uart/src/usart0.c 
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/aed66a439cc8f9c24f6c8fc03ce213c08515c9c5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/main.o.d" -MT "${OBJECTDIR}/main.o.d" -MT ${OBJECTDIR}/main.o -o ${OBJECTDIR}/main.o main.c 
	
${OBJECTDIR}/_ext/150355788/IS31FL3730.o: ../Library/IS31FL3730.c  .generated_files/flags/default/cf337a00e872c3a5a7407a2114f3094fad47afb6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT ${OBJECTDIR}/_ext/150355788/IS31FL3730.o -o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ../Library/IS31FL3730.c 
	
${OBJECTDIR}/_ext/150355788/TE20_hw.o: ../Library/TE20_hw.c  .generated_files/flags/default/eba63b344dd940b8b96c0ade3ca0f0e30dbf5a4c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT ${OBJECTDIR}/_ext/150355788/TE20_hw.o -o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ../Library/TE20_hw.c 
	
${OBJECTDIR}/_ext/150355788/font.o: ../Library/font.c  .generated_files/flags/default/241f56105ef4625cc90a5baadc8e2adc391f79e9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/font.o.d" -MT "${OBJECTDIR}/_ext/150355788/font.o.d" -MT ${OBJECTDIR}/_ext/150355788/font.o -o ${OBJECTDIR}/_ext/150355788/font.o ../Library/font.c 
	
${OBJECTDIR}/_ext/150355788/Timer.o: ../Library/Timer.c  .generated_files/flags/default/b8854aaa38c0aa2c720d08dbda78250a83f98354 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT ${OBJECTDIR}/_ext/150355788/Timer.o -o ${OBJECTDIR}/_ext/150355788/Timer.o ../Library/Timer.c 
	
else
${OBJECTDIR}/mcc_generated_files/adc/src/adc.o: mcc_generated_files/adc/src/adc.c  .generated_files/flags/default/8a0ca24f21f9868d5fd9d5a42e3f9619a2a70151 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/adc/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o -o ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o mcc_generated_files/adc/src/adc.c 
	
${OBJECTDIR}/mcc_generated_files/exint/src/exint.o: mcc_generated_files/exint/src/exint.c  .generated_files/flags/default/2ea47c86164096f2e86b9fedc3d6168fa6b07801 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/exint/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o -o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o mcc_generated_files/exint/src/exint.c 
	
${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o: mcc_generated_files/i2c_host/src/twi0.c  .generated_files/flags/default/1243825dd9ece93365405d50e41dd3c906a18215 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/i2c_host/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o -o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o mcc_generated_files/i2c_host/src/twi0.c 
	
${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o: mcc_generated_files/spi/src/spi0.c  .generated_files/flags/default/2100431b98000acad48614cf995610e8e1ed4796 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/spi/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o -o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o mcc_generated_files/spi/src/spi0.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o: mcc_generated_files/system/src/cpuint.c  .generated_files/flags/default/80fefe0c2a800bdcc5dcf912067ac7197b0d9537 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o mcc_generated_files/system/src/cpuint.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpu.o: mcc_generated_files/system/src/cpu.c  .generated_files/flags/default/e96f3374aaad730baf51e73fae6fa7f335628ec4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o mcc_generated_files/system/src/cpu.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/pins.o: mcc_generated_files/system/src/pins.c  .generated_files/flags/default/8c7d4f07ef317631493d888b767299f562d03176 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/pins.o -o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o mcc_generated_files/system/src/pins.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/system.o: mcc_generated_files/system/src/system.c  .generated_files/flags/default/a90e61efa28cde0b65aabfcfdb9c02647230323c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/system.o -o ${OBJECTDIR}/mcc_generated_files/system/src/system.o mcc_generated_files/system/src/system.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o: mcc_generated_files/system/src/config_bits.c  .generated_files/flags/default/8154744888085f7390fb82e4d27ca61707e6b66b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o -o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o mcc_generated_files/system/src/config_bits.c 
	
${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o: mcc_generated_files/tc0/src/tc0.c  .generated_files/flags/default/b1afef40c8a63ca69465f8ee66dc72d4ef4f993a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc0/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o -o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o mcc_generated_files/tc0/src/tc0.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o: mcc_generated_files/tc16/src/tc3.c  .generated_files/flags/default/f066320f1f330b95319931aef80771746fe203a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o mcc_generated_files/tc16/src/tc3.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o: mcc_generated_files/tc16/src/tc1.c  .generated_files/flags/default/738550cedfd15e883b41fd9f26db9a05c160003f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o mcc_generated_files/tc16/src/tc1.c 
	
${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o: mcc_generated_files/touch/example/touch_example.c  .generated_files/flags/default/c9724069f4884c1fd9d02070e8be55aa3cd353d9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch/example" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o -o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o mcc_generated_files/touch/example/touch_example.c 
	
${OBJECTDIR}/mcc_generated_files/touch/touch.o: mcc_generated_files/touch/touch.c  .generated_files/flags/default/dac3ae4049baff28d5f4100a993192d2b3488397 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/touch.o -o ${OBJECTDIR}/mcc_generated_files/touch/touch.o mcc_generated_files/touch/touch.c 
	
${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o: mcc_generated_files/uart/src/usart0.c  .generated_files/flags/default/328c7ebbd877bbef9a05a6a67f4308b19413e741 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/uart/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o -o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o mcc_generated_files/uart/src/usart0.c 
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/9395b370e51062959419e839a5208137996d6e93 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/main.o.d" -MT "${OBJECTDIR}/main.o.d" -MT ${OBJECTDIR}/main.o -o ${OBJECTDIR}/main.o main.c 
	
${OBJECTDIR}/_ext/150355788/IS31FL3730.o: ../Library/IS31FL3730.c  .generated_files/flags/default/c614bddad22a0466a5c3ddaae56933a5c0f69789 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT ${OBJECTDIR}/_ext/150355788/IS31FL3730.o -o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ../Library/IS31FL3730.c 
	
${OBJECTDIR}/_ext/150355788/TE20_hw.o: ../Library/TE20_hw.c  .generated_files/flags/default/eb0517636f14243fe5a5804a44c267029c67bba1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT ${OBJECTDIR}/_ext/150355788/TE20_hw.o -o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ../Library/TE20_hw.c 
	
${OBJECTDIR}/_ext/150355788/font.o: ../Library/font.c  .generated_files/flags/default/f7adbadf4e2d35213e19531e28b6e968d3fd0003 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/font.o.d" -MT "${OBJECTDIR}/_ext/150355788/font.o.d" -MT ${OBJECTDIR}/_ext/150355788/font.o -o ${OBJECTDIR}/_ext/150355788/font.o ../Library/font.c 
	
${OBJECTDIR}/_ext/150355788/Timer.o: ../Library/Timer.c  .generated_files/flags/default/f6ca9c759dcd575aab2a3591779117791dd8802b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT ${OBJECTDIR}/_ext/150355788/Timer.o -o ${OBJECTDIR}/_ext/150355788/Timer.o ../Library/Timer.c 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assembleWithPreprocess
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o: mcc_generated_files/system/src/protected_io.S  .generated_files/flags/default/6fdb901305f995646af89cdd488b4766bdaba61f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o 
	${MP_CC} -c $(MP_EXTRA_AS_PRE) -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x assembler-with-cpp -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  -fno-lto -gdwarf-3 -mno-const-data-in-progmem -Wa,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,--defsym=__MPLAB_DEBUGGER_PK5=1   -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o -o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o  mcc_generated_files/system/src/protected_io.S 
	
else
${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o: mcc_generated_files/system/src/protected_io.S  .generated_files/flags/default/eae7bd8dbba34dbc7aa082d1cef714f074d994e5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o 
	${MP_CC} -c $(MP_EXTRA_AS_PRE) -mcpu=$(MP_PROCESSOR_OPTION)  -x assembler-with-cpp -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  -fno-lto -gdwarf-3 -mno-const-data-in-progmem -Wa,--defsym=__MPLAB_BUILD=1   -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o -o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o  mcc_generated_files/system/src/protected_io.S 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk  mcc_generated_files/touch/libraries/libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files/touch/libraries/libqtm_touch_key_m328pb_0x0002.X.a  
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -Wl,-Map=${DISTDIR}/TE20-Test.${IMAGE_TYPE}.map  -D__DEBUG=1  -DXPRJ_default=$(CND_CONF)  -Wl,--defsym=__MPLAB_BUILD=1   -mdfp="${DFP_DIR}/xc8"  -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2 -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -fno-lto -gdwarf-3 -mno-const-data-in-progmem     $(COMPARISON_BUILD) -Wl,--memorysummary,${DISTDIR}/memoryfile.xml -o ${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  -o ${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}    mcc_generated_files\touch\libraries\libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files\touch\libraries\libqtm_touch_key_m328pb_0x0002.X.a  -Wl,--start-group  -Wl,-lm -Wl,--end-group  -Wl,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,--defsym=__MPLAB_DEBUGGER_PK5=1
	@${RM} ${DISTDIR}/TE20-Test.${IMAGE_TYPE}.hex 
	
	
else
${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk  mcc_generated_files/touch/libraries/libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files/touch/libraries/libqtm_touch_key_m328pb_0x0002.X.a 
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -Wl,-Map=${DISTDIR}/TE20-Test.${IMAGE_TYPE}.map  -DXPRJ_default=$(CND_CONF)  -Wl,--defsym=__MPLAB_BUILD=1   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"mcc_generated_files" -I"../Library" -Wall -fno-lto -gdwarf-3 -mno-const-data-in-progmem     $(COMPARISON_BUILD) -Wl,--memorysummary,${DISTDIR}/memoryfile.xml -o ${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  -o ${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}    mcc_generated_files\touch\libraries\libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files\touch\libraries\libqtm_touch_key_m328pb_0x0002.X.a  -Wl,--start-group  -Wl,-lm -Wl,--end-group 
	${MP_CC_DIR}\\avr-objcopy -O ihex "${DISTDIR}/TE20-Test.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}" "${DISTDIR}/TE20-Test.${IMAGE_TYPE}.hex"
	
endif


# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(wildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
