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
FINAL_IMAGE=${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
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
SOURCEFILES_QUOTED_IF_SPACED=mcc_generated_files/adc/src/adc.c mcc_generated_files/exint/src/exint.c mcc_generated_files/i2c_host/src/twi0.c mcc_generated_files/spi/src/spi0.c mcc_generated_files/system/src/cpuint.c mcc_generated_files/system/src/cpu.c mcc_generated_files/system/src/pins.c mcc_generated_files/system/src/protected_io.S mcc_generated_files/system/src/system.c mcc_generated_files/system/src/config_bits.c mcc_generated_files/tc0/src/tc0.c mcc_generated_files/tc16/src/tc3.c mcc_generated_files/tc16/src/tc1.c mcc_generated_files/touch/example/touch_example.c mcc_generated_files/touch/touch.c mcc_generated_files/uart/src/usart0.c main.c ../Library/IS31FL3730.c ../Library/TE20_hw.c ../Library/font.c ../Library/Timer.c ../Library/PetitModbus/PetitModbus.c ../Library/PetitModbus/PetitModbusPort.c ../Library/PetitModbus/PetitRegConstant.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/mcc_generated_files/adc/src/adc.o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o ${OBJECTDIR}/mcc_generated_files/system/src/system.o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o ${OBJECTDIR}/mcc_generated_files/touch/touch.o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o ${OBJECTDIR}/main.o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ${OBJECTDIR}/_ext/150355788/font.o ${OBJECTDIR}/_ext/150355788/Timer.o ${OBJECTDIR}/_ext/203071227/PetitModbus.o ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o
POSSIBLE_DEPFILES=${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d ${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d ${OBJECTDIR}/mcc_generated_files/system/src/system.o.d ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d ${OBJECTDIR}/mcc_generated_files/touch/touch.o.d ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d ${OBJECTDIR}/_ext/150355788/TE20_hw.o.d ${OBJECTDIR}/_ext/150355788/font.o.d ${OBJECTDIR}/_ext/150355788/Timer.o.d ${OBJECTDIR}/_ext/203071227/PetitModbus.o.d ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/mcc_generated_files/adc/src/adc.o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o ${OBJECTDIR}/mcc_generated_files/system/src/system.o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o ${OBJECTDIR}/mcc_generated_files/touch/touch.o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o ${OBJECTDIR}/main.o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ${OBJECTDIR}/_ext/150355788/font.o ${OBJECTDIR}/_ext/150355788/Timer.o ${OBJECTDIR}/_ext/203071227/PetitModbus.o ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o

# Source Files
SOURCEFILES=mcc_generated_files/adc/src/adc.c mcc_generated_files/exint/src/exint.c mcc_generated_files/i2c_host/src/twi0.c mcc_generated_files/spi/src/spi0.c mcc_generated_files/system/src/cpuint.c mcc_generated_files/system/src/cpu.c mcc_generated_files/system/src/pins.c mcc_generated_files/system/src/protected_io.S mcc_generated_files/system/src/system.c mcc_generated_files/system/src/config_bits.c mcc_generated_files/tc0/src/tc0.c mcc_generated_files/tc16/src/tc3.c mcc_generated_files/tc16/src/tc1.c mcc_generated_files/touch/example/touch_example.c mcc_generated_files/touch/touch.c mcc_generated_files/uart/src/usart0.c main.c ../Library/IS31FL3730.c ../Library/TE20_hw.c ../Library/font.c ../Library/Timer.c ../Library/PetitModbus/PetitModbus.c ../Library/PetitModbus/PetitModbusPort.c ../Library/PetitModbus/PetitRegConstant.c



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
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=ATmega328PB
# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/adc/src/adc.o: mcc_generated_files/adc/src/adc.c  .generated_files/flags/default/eeb25d42b394598e64f1ba586afea49d46c9ef5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/adc/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o -o ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o mcc_generated_files/adc/src/adc.c 
	
${OBJECTDIR}/mcc_generated_files/exint/src/exint.o: mcc_generated_files/exint/src/exint.c  .generated_files/flags/default/561ccbc5e1ef3459d76b14a03b35d598cd07b5f4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/exint/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o -o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o mcc_generated_files/exint/src/exint.c 
	
${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o: mcc_generated_files/i2c_host/src/twi0.c  .generated_files/flags/default/59a4b2611bb84fd347e2df821abbdc00ca9476dd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/i2c_host/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o -o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o mcc_generated_files/i2c_host/src/twi0.c 
	
${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o: mcc_generated_files/spi/src/spi0.c  .generated_files/flags/default/b808da135380983ff1e4e8f3ec75392cb168ff62 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/spi/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o -o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o mcc_generated_files/spi/src/spi0.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o: mcc_generated_files/system/src/cpuint.c  .generated_files/flags/default/7521dc7299918983b077771446f65559565f6722 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o mcc_generated_files/system/src/cpuint.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpu.o: mcc_generated_files/system/src/cpu.c  .generated_files/flags/default/232f644a1914be4a2b1bcfb932ccf98dafab62c7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o mcc_generated_files/system/src/cpu.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/pins.o: mcc_generated_files/system/src/pins.c  .generated_files/flags/default/106c64578dae81083b12cb2395874d23222e2678 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/pins.o -o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o mcc_generated_files/system/src/pins.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/system.o: mcc_generated_files/system/src/system.c  .generated_files/flags/default/47294427f9c12ba87bc7fa181ca32ab4bc460e66 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/system.o -o ${OBJECTDIR}/mcc_generated_files/system/src/system.o mcc_generated_files/system/src/system.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o: mcc_generated_files/system/src/config_bits.c  .generated_files/flags/default/d331ed46d7bf9b6ab8a99e231865ac809432c441 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o -o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o mcc_generated_files/system/src/config_bits.c 
	
${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o: mcc_generated_files/tc0/src/tc0.c  .generated_files/flags/default/9f908fdf20585db62d93bc9215ce4207110a83a1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc0/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o -o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o mcc_generated_files/tc0/src/tc0.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o: mcc_generated_files/tc16/src/tc3.c  .generated_files/flags/default/f1d48621b226df2d2414b8377d8ee601e175aaed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o mcc_generated_files/tc16/src/tc3.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o: mcc_generated_files/tc16/src/tc1.c  .generated_files/flags/default/e9b18cafe538cca6bbda246df7c9d6b18db2a182 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o mcc_generated_files/tc16/src/tc1.c 
	
${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o: mcc_generated_files/touch/example/touch_example.c  .generated_files/flags/default/2768a7da1adbbff60199b6b6ea66b6a0b668a62a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch/example" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o -o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o mcc_generated_files/touch/example/touch_example.c 
	
${OBJECTDIR}/mcc_generated_files/touch/touch.o: mcc_generated_files/touch/touch.c  .generated_files/flags/default/202fc53fa48f1affc47fbdc302ffd382266ac95a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/touch.o -o ${OBJECTDIR}/mcc_generated_files/touch/touch.o mcc_generated_files/touch/touch.c 
	
${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o: mcc_generated_files/uart/src/usart0.c  .generated_files/flags/default/2bda676523f09f7698f4d4b41e9483950293c10f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/uart/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o -o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o mcc_generated_files/uart/src/usart0.c 
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/83a17c22c31b8b19ddd558107f9d4e38dd3e770a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/main.o.d" -MT "${OBJECTDIR}/main.o.d" -MT ${OBJECTDIR}/main.o -o ${OBJECTDIR}/main.o main.c 
	
${OBJECTDIR}/_ext/150355788/IS31FL3730.o: ../Library/IS31FL3730.c  .generated_files/flags/default/ac158b80891174e7c80501bc3271680f76ccb406 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT ${OBJECTDIR}/_ext/150355788/IS31FL3730.o -o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ../Library/IS31FL3730.c 
	
${OBJECTDIR}/_ext/150355788/TE20_hw.o: ../Library/TE20_hw.c  .generated_files/flags/default/1930befec3e380a576df75da7772f123f21f57ff .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT ${OBJECTDIR}/_ext/150355788/TE20_hw.o -o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ../Library/TE20_hw.c 
	
${OBJECTDIR}/_ext/150355788/font.o: ../Library/font.c  .generated_files/flags/default/a05eabe97c56dfdcdfd6ddf063dcbc3f7d39502c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/font.o.d" -MT "${OBJECTDIR}/_ext/150355788/font.o.d" -MT ${OBJECTDIR}/_ext/150355788/font.o -o ${OBJECTDIR}/_ext/150355788/font.o ../Library/font.c 
	
${OBJECTDIR}/_ext/150355788/Timer.o: ../Library/Timer.c  .generated_files/flags/default/6f061cc2843845254807a42dd118513c7b54e29a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT ${OBJECTDIR}/_ext/150355788/Timer.o -o ${OBJECTDIR}/_ext/150355788/Timer.o ../Library/Timer.c 
	
${OBJECTDIR}/_ext/203071227/PetitModbus.o: ../Library/PetitModbus/PetitModbus.c  .generated_files/flags/default/129e83a8932e3867a53b580e8f172d17fa10f7ea .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/203071227" 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbus.o.d 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbus.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/203071227/PetitModbus.o.d" -MT "${OBJECTDIR}/_ext/203071227/PetitModbus.o.d" -MT ${OBJECTDIR}/_ext/203071227/PetitModbus.o -o ${OBJECTDIR}/_ext/203071227/PetitModbus.o ../Library/PetitModbus/PetitModbus.c 
	
${OBJECTDIR}/_ext/203071227/PetitModbusPort.o: ../Library/PetitModbus/PetitModbusPort.c  .generated_files/flags/default/516303d28dc4f1162a38aa5f579747229c3b32db .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/203071227" 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d" -MT "${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d" -MT ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o -o ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o ../Library/PetitModbus/PetitModbusPort.c 
	
${OBJECTDIR}/_ext/203071227/PetitRegConstant.o: ../Library/PetitModbus/PetitRegConstant.c  .generated_files/flags/default/19fdaa5d6bdbd2620c46f49658f8cd023e530e31 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/203071227" 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d" -MT "${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d" -MT ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o -o ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o ../Library/PetitModbus/PetitRegConstant.c 
	
else
${OBJECTDIR}/mcc_generated_files/adc/src/adc.o: mcc_generated_files/adc/src/adc.c  .generated_files/flags/default/557a4db8722d601cb1259b527035f3539c6615ff .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/adc/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT "${OBJECTDIR}/mcc_generated_files/adc/src/adc.o.d" -MT ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o -o ${OBJECTDIR}/mcc_generated_files/adc/src/adc.o mcc_generated_files/adc/src/adc.c 
	
${OBJECTDIR}/mcc_generated_files/exint/src/exint.o: mcc_generated_files/exint/src/exint.c  .generated_files/flags/default/f0c2b7e3f2d2ee9d57431b51560573e25ec6aa78 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/exint/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/exint/src/exint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o -o ${OBJECTDIR}/mcc_generated_files/exint/src/exint.o mcc_generated_files/exint/src/exint.c 
	
${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o: mcc_generated_files/i2c_host/src/twi0.c  .generated_files/flags/default/121041efdd07ed21cf4f0bf585506c23cad8ccc7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/i2c_host/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o -o ${OBJECTDIR}/mcc_generated_files/i2c_host/src/twi0.o mcc_generated_files/i2c_host/src/twi0.c 
	
${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o: mcc_generated_files/spi/src/spi0.c  .generated_files/flags/default/7700000244bc05ee4cf319a651ab6c1a61a47e4a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/spi/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o -o ${OBJECTDIR}/mcc_generated_files/spi/src/spi0.o mcc_generated_files/spi/src/spi0.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o: mcc_generated_files/system/src/cpuint.c  .generated_files/flags/default/9b77f7bdca36b49dceb566ad7ff70f591138d53a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpuint.o mcc_generated_files/system/src/cpuint.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/cpu.o: mcc_generated_files/system/src/cpu.c  .generated_files/flags/default/bf063406ceb5cf2aa92b1d07d3ee3f24cb88c0fd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/cpu.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o -o ${OBJECTDIR}/mcc_generated_files/system/src/cpu.o mcc_generated_files/system/src/cpu.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/pins.o: mcc_generated_files/system/src/pins.c  .generated_files/flags/default/8e7714e1b63606309106eccf04442e1f6f07ab90 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/pins.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/pins.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/pins.o -o ${OBJECTDIR}/mcc_generated_files/system/src/pins.o mcc_generated_files/system/src/pins.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/system.o: mcc_generated_files/system/src/system.c  .generated_files/flags/default/3cbbde507d0eaf9abf21cedd088ea8aff33eed00 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/system.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/system.o -o ${OBJECTDIR}/mcc_generated_files/system/src/system.o mcc_generated_files/system/src/system.c 
	
${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o: mcc_generated_files/system/src/config_bits.c  .generated_files/flags/default/3dff1212f4b9672429628063bb2d79454fed7711 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o -o ${OBJECTDIR}/mcc_generated_files/system/src/config_bits.o mcc_generated_files/system/src/config_bits.c 
	
${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o: mcc_generated_files/tc0/src/tc0.c  .generated_files/flags/default/7bee9ca6d1a0cd6c9343ac4b6710f37997e96aa3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc0/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o -o ${OBJECTDIR}/mcc_generated_files/tc0/src/tc0.o mcc_generated_files/tc0/src/tc0.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o: mcc_generated_files/tc16/src/tc3.c  .generated_files/flags/default/c4587f6deae368f544b4bc9b3e40d4d52fde698d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc3.o mcc_generated_files/tc16/src/tc3.c 
	
${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o: mcc_generated_files/tc16/src/tc1.c  .generated_files/flags/default/73d01a26d06e19036cc6c6dba6173408f393a6d9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/tc16/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT "${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o.d" -MT ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o -o ${OBJECTDIR}/mcc_generated_files/tc16/src/tc1.o mcc_generated_files/tc16/src/tc1.c 
	
${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o: mcc_generated_files/touch/example/touch_example.c  .generated_files/flags/default/990b2158eb78b71d46192a395655b5bf275436c6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch/example" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o -o ${OBJECTDIR}/mcc_generated_files/touch/example/touch_example.o mcc_generated_files/touch/example/touch_example.c 
	
${OBJECTDIR}/mcc_generated_files/touch/touch.o: mcc_generated_files/touch/touch.c  .generated_files/flags/default/bea77ddd73015caa362c43f31c48f1fbc31cceab .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/touch" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/touch/touch.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT "${OBJECTDIR}/mcc_generated_files/touch/touch.o.d" -MT ${OBJECTDIR}/mcc_generated_files/touch/touch.o -o ${OBJECTDIR}/mcc_generated_files/touch/touch.o mcc_generated_files/touch/touch.c 
	
${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o: mcc_generated_files/uart/src/usart0.c  .generated_files/flags/default/492a52012115535598dc2ca63faeb73fb5af642e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/uart/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT "${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o.d" -MT ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o -o ${OBJECTDIR}/mcc_generated_files/uart/src/usart0.o mcc_generated_files/uart/src/usart0.c 
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/f50a3cd7df2263a41020bdb2b3bb49d824c366ac .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/main.o.d" -MT "${OBJECTDIR}/main.o.d" -MT ${OBJECTDIR}/main.o -o ${OBJECTDIR}/main.o main.c 
	
${OBJECTDIR}/_ext/150355788/IS31FL3730.o: ../Library/IS31FL3730.c  .generated_files/flags/default/9b340885250cce1df4cbb57be7047828f8b14e7b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/IS31FL3730.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT "${OBJECTDIR}/_ext/150355788/IS31FL3730.o.d" -MT ${OBJECTDIR}/_ext/150355788/IS31FL3730.o -o ${OBJECTDIR}/_ext/150355788/IS31FL3730.o ../Library/IS31FL3730.c 
	
${OBJECTDIR}/_ext/150355788/TE20_hw.o: ../Library/TE20_hw.c  .generated_files/flags/default/1dbb2b58ca6ec82cd1c0f4a827e86ef9e68d2a6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/TE20_hw.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT "${OBJECTDIR}/_ext/150355788/TE20_hw.o.d" -MT ${OBJECTDIR}/_ext/150355788/TE20_hw.o -o ${OBJECTDIR}/_ext/150355788/TE20_hw.o ../Library/TE20_hw.c 
	
${OBJECTDIR}/_ext/150355788/font.o: ../Library/font.c  .generated_files/flags/default/739eba63ea89b0a1e3d9514c392143d4f45aaac2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/font.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/font.o.d" -MT "${OBJECTDIR}/_ext/150355788/font.o.d" -MT ${OBJECTDIR}/_ext/150355788/font.o -o ${OBJECTDIR}/_ext/150355788/font.o ../Library/font.c 
	
${OBJECTDIR}/_ext/150355788/Timer.o: ../Library/Timer.c  .generated_files/flags/default/535cb96a5ceee08836957f333e82a42948fd73dc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/150355788" 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o.d 
	@${RM} ${OBJECTDIR}/_ext/150355788/Timer.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT "${OBJECTDIR}/_ext/150355788/Timer.o.d" -MT ${OBJECTDIR}/_ext/150355788/Timer.o -o ${OBJECTDIR}/_ext/150355788/Timer.o ../Library/Timer.c 
	
${OBJECTDIR}/_ext/203071227/PetitModbus.o: ../Library/PetitModbus/PetitModbus.c  .generated_files/flags/default/820832a6996c936c1b6a6287ca6b3734a39e1084 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/203071227" 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbus.o.d 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbus.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/203071227/PetitModbus.o.d" -MT "${OBJECTDIR}/_ext/203071227/PetitModbus.o.d" -MT ${OBJECTDIR}/_ext/203071227/PetitModbus.o -o ${OBJECTDIR}/_ext/203071227/PetitModbus.o ../Library/PetitModbus/PetitModbus.c 
	
${OBJECTDIR}/_ext/203071227/PetitModbusPort.o: ../Library/PetitModbus/PetitModbusPort.c  .generated_files/flags/default/c52151bef457c5bd48610697933ec1487021dc20 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/203071227" 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d" -MT "${OBJECTDIR}/_ext/203071227/PetitModbusPort.o.d" -MT ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o -o ${OBJECTDIR}/_ext/203071227/PetitModbusPort.o ../Library/PetitModbus/PetitModbusPort.c 
	
${OBJECTDIR}/_ext/203071227/PetitRegConstant.o: ../Library/PetitModbus/PetitRegConstant.c  .generated_files/flags/default/3e4205dd3f7dfe61d40a50312342478ed45bc9b4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/203071227" 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d 
	@${RM} ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o 
	${MP_CC} $(MP_EXTRA_CC_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -c  -x c -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -gdwarf-3 -mno-const-data-in-progmem -fno-lto -mconst-data-in-progmem     -MD -MP -MF "${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d" -MT "${OBJECTDIR}/_ext/203071227/PetitRegConstant.o.d" -MT ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o -o ${OBJECTDIR}/_ext/203071227/PetitRegConstant.o ../Library/PetitModbus/PetitRegConstant.c 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assembleWithPreprocess
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o: mcc_generated_files/system/src/protected_io.S  .generated_files/flags/default/b617e35e97f7b903a1ae16c07da6c693bc2ced3e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o 
	${MP_CC} -c $(MP_EXTRA_AS_PRE) -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG=1 -g -DDEBUG -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2  -x assembler-with-cpp -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  -fno-lto -gdwarf-3 -mno-const-data-in-progmem -Wa,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,--defsym=__MPLAB_DEBUGGER_PK5=1 -mconst-data-in-progmem   -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o -o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o  mcc_generated_files/system/src/protected_io.S 
	
else
${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o: mcc_generated_files/system/src/protected_io.S  .generated_files/flags/default/70b32f91ab56e9f789c9a1e025bc3d0f176b012e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files/system/src" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o 
	${MP_CC} -c $(MP_EXTRA_AS_PRE) -mcpu=$(MP_PROCESSOR_OPTION)  -x assembler-with-cpp -D__$(MP_PROCESSOR_OPTION)__   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -DXPRJ_default=$(CND_CONF)  -fno-lto -gdwarf-3 -mno-const-data-in-progmem -Wa,--defsym=__MPLAB_BUILD=1 -mconst-data-in-progmem   -MD -MP -MF "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT "${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o.d" -MT ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o -o ${OBJECTDIR}/mcc_generated_files/system/src/protected_io.o  mcc_generated_files/system/src/protected_io.S 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk  mcc_generated_files/touch/libraries/libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files/touch/libraries/libqtm_touch_key_m328pb_0x0002.X.a  
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -Wl,-Map=${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.map  -D__DEBUG=1  -DXPRJ_default=$(CND_CONF)  -Wl,--defsym=__MPLAB_BUILD=1   -mdfp="${DFP_DIR}/xc8"  -D__MPLAB_DEBUGGER_PK5=1 -gdwarf-2 -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -fno-lto -gdwarf-3 -mno-const-data-in-progmem     $(COMPARISON_BUILD) -Wl,--memorysummary,${DISTDIR}/memoryfile.xml -o ${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  -o ${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}    mcc_generated_files\touch\libraries\libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files\touch\libraries\libqtm_touch_key_m328pb_0x0002.X.a  -Wl,--start-group  -Wl,-lm -Wl,--end-group  -Wl,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,--defsym=__MPLAB_DEBUGGER_PK5=1
	@${RM} ${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.hex 
	
	
else
${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk  mcc_generated_files/touch/libraries/libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files/touch/libraries/libqtm_touch_key_m328pb_0x0002.X.a 
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -mcpu=$(MP_PROCESSOR_OPTION) -Wl,-Map=${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.map  -DXPRJ_default=$(CND_CONF)  -Wl,--defsym=__MPLAB_BUILD=1   -mdfp="${DFP_DIR}/xc8"  -Wl,--gc-sections -O2 -ffunction-sections -fdata-sections -fshort-enums -funsigned-char -funsigned-bitfields -I"." -I"mcc_generated_files" -I"../Library" -Wall -fno-lto -gdwarf-3 -mno-const-data-in-progmem     $(COMPARISON_BUILD) -Wl,--memorysummary,${DISTDIR}/memoryfile.xml -o ${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  -o ${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}    mcc_generated_files\touch\libraries\libqtm_acq_runtime_m328pb_0x0003.X.a mcc_generated_files\touch\libraries\libqtm_touch_key_m328pb_0x0002.X.a  -Wl,--start-group  -Wl,-lm -Wl,--end-group 
	${MP_CC_DIR}\\avr-objcopy -O ihex "${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}" "${DISTDIR}/TE20-Modbus.${IMAGE_TYPE}.hex"
	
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
