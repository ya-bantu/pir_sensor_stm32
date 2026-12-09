################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/examples/example_2/src/ProductionCode.c \
../tests/unity/examples/example_2/src/ProductionCode2.c 

OBJS += \
./tests/unity/examples/example_2/src/ProductionCode.o \
./tests/unity/examples/example_2/src/ProductionCode2.o 

C_DEPS += \
./tests/unity/examples/example_2/src/ProductionCode.d \
./tests/unity/examples/example_2/src/ProductionCode2.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/examples/example_2/src/%.o tests/unity/examples/example_2/src/%.su tests/unity/examples/example_2/src/%.cyclo: ../tests/unity/examples/example_2/src/%.c tests/unity/examples/example_2/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-examples-2f-example_2-2f-src

clean-tests-2f-unity-2f-examples-2f-example_2-2f-src:
	-$(RM) ./tests/unity/examples/example_2/src/ProductionCode.cyclo ./tests/unity/examples/example_2/src/ProductionCode.d ./tests/unity/examples/example_2/src/ProductionCode.o ./tests/unity/examples/example_2/src/ProductionCode.su ./tests/unity/examples/example_2/src/ProductionCode2.cyclo ./tests/unity/examples/example_2/src/ProductionCode2.d ./tests/unity/examples/example_2/src/ProductionCode2.o ./tests/unity/examples/example_2/src/ProductionCode2.su

.PHONY: clean-tests-2f-unity-2f-examples-2f-example_2-2f-src

