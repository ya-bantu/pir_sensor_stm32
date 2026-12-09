################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/test/testdata/testRunnerGenerator.c \
../tests/unity/test/testdata/testRunnerGeneratorEmpty.c \
../tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.c \
../tests/unity/test/testdata/testRunnerGeneratorSmall.c \
../tests/unity/test/testdata/testRunnerGeneratorWithMocks.c \
../tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.c 

OBJS += \
./tests/unity/test/testdata/testRunnerGenerator.o \
./tests/unity/test/testdata/testRunnerGeneratorEmpty.o \
./tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.o \
./tests/unity/test/testdata/testRunnerGeneratorSmall.o \
./tests/unity/test/testdata/testRunnerGeneratorWithMocks.o \
./tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.o 

C_DEPS += \
./tests/unity/test/testdata/testRunnerGenerator.d \
./tests/unity/test/testdata/testRunnerGeneratorEmpty.d \
./tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.d \
./tests/unity/test/testdata/testRunnerGeneratorSmall.d \
./tests/unity/test/testdata/testRunnerGeneratorWithMocks.d \
./tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/test/testdata/%.o tests/unity/test/testdata/%.su tests/unity/test/testdata/%.cyclo: ../tests/unity/test/testdata/%.c tests/unity/test/testdata/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-test-2f-testdata

clean-tests-2f-unity-2f-test-2f-testdata:
	-$(RM) ./tests/unity/test/testdata/testRunnerGenerator.cyclo ./tests/unity/test/testdata/testRunnerGenerator.d ./tests/unity/test/testdata/testRunnerGenerator.o ./tests/unity/test/testdata/testRunnerGenerator.su ./tests/unity/test/testdata/testRunnerGeneratorEmpty.cyclo ./tests/unity/test/testdata/testRunnerGeneratorEmpty.d ./tests/unity/test/testdata/testRunnerGeneratorEmpty.o ./tests/unity/test/testdata/testRunnerGeneratorEmpty.su ./tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.cyclo ./tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.d ./tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.o ./tests/unity/test/testdata/testRunnerGeneratorParameterizedArgs.su ./tests/unity/test/testdata/testRunnerGeneratorSmall.cyclo ./tests/unity/test/testdata/testRunnerGeneratorSmall.d ./tests/unity/test/testdata/testRunnerGeneratorSmall.o ./tests/unity/test/testdata/testRunnerGeneratorSmall.su ./tests/unity/test/testdata/testRunnerGeneratorWithMocks.cyclo ./tests/unity/test/testdata/testRunnerGeneratorWithMocks.d ./tests/unity/test/testdata/testRunnerGeneratorWithMocks.o ./tests/unity/test/testdata/testRunnerGeneratorWithMocks.su ./tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.cyclo ./tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.d ./tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.o ./tests/unity/test/testdata/testRunnerGeneratorWithSameNamedMocks.su

.PHONY: clean-tests-2f-unity-2f-test-2f-testdata

