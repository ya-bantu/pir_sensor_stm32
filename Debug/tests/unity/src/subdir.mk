################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/src/unity.c 

OBJS += \
./tests/unity/src/unity.o 

C_DEPS += \
./tests/unity/src/unity.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/src/%.o tests/unity/src/%.su tests/unity/src/%.cyclo: ../tests/unity/src/%.c tests/unity/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-src

clean-tests-2f-unity-2f-src:
	-$(RM) ./tests/unity/src/unity.cyclo ./tests/unity/src/unity.d ./tests/unity/src/unity.o ./tests/unity/src/unity.su

.PHONY: clean-tests-2f-unity-2f-src

