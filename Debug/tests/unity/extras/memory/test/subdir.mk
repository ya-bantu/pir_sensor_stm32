################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/extras/memory/test/unity_memory_Test.c \
../tests/unity/extras/memory/test/unity_memory_TestRunner.c \
../tests/unity/extras/memory/test/unity_output_Spy.c 

OBJS += \
./tests/unity/extras/memory/test/unity_memory_Test.o \
./tests/unity/extras/memory/test/unity_memory_TestRunner.o \
./tests/unity/extras/memory/test/unity_output_Spy.o 

C_DEPS += \
./tests/unity/extras/memory/test/unity_memory_Test.d \
./tests/unity/extras/memory/test/unity_memory_TestRunner.d \
./tests/unity/extras/memory/test/unity_output_Spy.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/extras/memory/test/%.o tests/unity/extras/memory/test/%.su tests/unity/extras/memory/test/%.cyclo: ../tests/unity/extras/memory/test/%.c tests/unity/extras/memory/test/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-extras-2f-memory-2f-test

clean-tests-2f-unity-2f-extras-2f-memory-2f-test:
	-$(RM) ./tests/unity/extras/memory/test/unity_memory_Test.cyclo ./tests/unity/extras/memory/test/unity_memory_Test.d ./tests/unity/extras/memory/test/unity_memory_Test.o ./tests/unity/extras/memory/test/unity_memory_Test.su ./tests/unity/extras/memory/test/unity_memory_TestRunner.cyclo ./tests/unity/extras/memory/test/unity_memory_TestRunner.d ./tests/unity/extras/memory/test/unity_memory_TestRunner.o ./tests/unity/extras/memory/test/unity_memory_TestRunner.su ./tests/unity/extras/memory/test/unity_output_Spy.cyclo ./tests/unity/extras/memory/test/unity_output_Spy.d ./tests/unity/extras/memory/test/unity_output_Spy.o ./tests/unity/extras/memory/test/unity_output_Spy.su

.PHONY: clean-tests-2f-unity-2f-extras-2f-memory-2f-test

