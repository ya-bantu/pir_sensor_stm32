################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/test/tests/test_unity_arrays.c \
../tests/unity/test/tests/test_unity_core.c \
../tests/unity/test/tests/test_unity_doubles.c \
../tests/unity/test/tests/test_unity_floats.c \
../tests/unity/test/tests/test_unity_integers.c \
../tests/unity/test/tests/test_unity_integers_64.c \
../tests/unity/test/tests/test_unity_memory.c \
../tests/unity/test/tests/test_unity_parameterized.c \
../tests/unity/test/tests/test_unity_parameterizedDemo.c \
../tests/unity/test/tests/test_unity_strings.c 

OBJS += \
./tests/unity/test/tests/test_unity_arrays.o \
./tests/unity/test/tests/test_unity_core.o \
./tests/unity/test/tests/test_unity_doubles.o \
./tests/unity/test/tests/test_unity_floats.o \
./tests/unity/test/tests/test_unity_integers.o \
./tests/unity/test/tests/test_unity_integers_64.o \
./tests/unity/test/tests/test_unity_memory.o \
./tests/unity/test/tests/test_unity_parameterized.o \
./tests/unity/test/tests/test_unity_parameterizedDemo.o \
./tests/unity/test/tests/test_unity_strings.o 

C_DEPS += \
./tests/unity/test/tests/test_unity_arrays.d \
./tests/unity/test/tests/test_unity_core.d \
./tests/unity/test/tests/test_unity_doubles.d \
./tests/unity/test/tests/test_unity_floats.d \
./tests/unity/test/tests/test_unity_integers.d \
./tests/unity/test/tests/test_unity_integers_64.d \
./tests/unity/test/tests/test_unity_memory.d \
./tests/unity/test/tests/test_unity_parameterized.d \
./tests/unity/test/tests/test_unity_parameterizedDemo.d \
./tests/unity/test/tests/test_unity_strings.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/test/tests/%.o tests/unity/test/tests/%.su tests/unity/test/tests/%.cyclo: ../tests/unity/test/tests/%.c tests/unity/test/tests/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-test-2f-tests

clean-tests-2f-unity-2f-test-2f-tests:
	-$(RM) ./tests/unity/test/tests/test_unity_arrays.cyclo ./tests/unity/test/tests/test_unity_arrays.d ./tests/unity/test/tests/test_unity_arrays.o ./tests/unity/test/tests/test_unity_arrays.su ./tests/unity/test/tests/test_unity_core.cyclo ./tests/unity/test/tests/test_unity_core.d ./tests/unity/test/tests/test_unity_core.o ./tests/unity/test/tests/test_unity_core.su ./tests/unity/test/tests/test_unity_doubles.cyclo ./tests/unity/test/tests/test_unity_doubles.d ./tests/unity/test/tests/test_unity_doubles.o ./tests/unity/test/tests/test_unity_doubles.su ./tests/unity/test/tests/test_unity_floats.cyclo ./tests/unity/test/tests/test_unity_floats.d ./tests/unity/test/tests/test_unity_floats.o ./tests/unity/test/tests/test_unity_floats.su ./tests/unity/test/tests/test_unity_integers.cyclo ./tests/unity/test/tests/test_unity_integers.d ./tests/unity/test/tests/test_unity_integers.o ./tests/unity/test/tests/test_unity_integers.su ./tests/unity/test/tests/test_unity_integers_64.cyclo ./tests/unity/test/tests/test_unity_integers_64.d ./tests/unity/test/tests/test_unity_integers_64.o ./tests/unity/test/tests/test_unity_integers_64.su ./tests/unity/test/tests/test_unity_memory.cyclo ./tests/unity/test/tests/test_unity_memory.d ./tests/unity/test/tests/test_unity_memory.o ./tests/unity/test/tests/test_unity_memory.su ./tests/unity/test/tests/test_unity_parameterized.cyclo ./tests/unity/test/tests/test_unity_parameterized.d ./tests/unity/test/tests/test_unity_parameterized.o ./tests/unity/test/tests/test_unity_parameterized.su ./tests/unity/test/tests/test_unity_parameterizedDemo.cyclo ./tests/unity/test/tests/test_unity_parameterizedDemo.d ./tests/unity/test/tests/test_unity_parameterizedDemo.o ./tests/unity/test/tests/test_unity_parameterizedDemo.su ./tests/unity/test/tests/test_unity_strings.cyclo ./tests/unity/test/tests/test_unity_strings.d ./tests/unity/test/tests/test_unity_strings.o ./tests/unity/test/tests/test_unity_strings.su

.PHONY: clean-tests-2f-unity-2f-test-2f-tests

