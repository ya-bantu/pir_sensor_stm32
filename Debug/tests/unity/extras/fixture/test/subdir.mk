################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/extras/fixture/test/template_fixture_tests.c \
../tests/unity/extras/fixture/test/unity_fixture_Test.c \
../tests/unity/extras/fixture/test/unity_fixture_TestRunner.c 

OBJS += \
./tests/unity/extras/fixture/test/template_fixture_tests.o \
./tests/unity/extras/fixture/test/unity_fixture_Test.o \
./tests/unity/extras/fixture/test/unity_fixture_TestRunner.o 

C_DEPS += \
./tests/unity/extras/fixture/test/template_fixture_tests.d \
./tests/unity/extras/fixture/test/unity_fixture_Test.d \
./tests/unity/extras/fixture/test/unity_fixture_TestRunner.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/extras/fixture/test/%.o tests/unity/extras/fixture/test/%.su tests/unity/extras/fixture/test/%.cyclo: ../tests/unity/extras/fixture/test/%.c tests/unity/extras/fixture/test/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-extras-2f-fixture-2f-test

clean-tests-2f-unity-2f-extras-2f-fixture-2f-test:
	-$(RM) ./tests/unity/extras/fixture/test/template_fixture_tests.cyclo ./tests/unity/extras/fixture/test/template_fixture_tests.d ./tests/unity/extras/fixture/test/template_fixture_tests.o ./tests/unity/extras/fixture/test/template_fixture_tests.su ./tests/unity/extras/fixture/test/unity_fixture_Test.cyclo ./tests/unity/extras/fixture/test/unity_fixture_Test.d ./tests/unity/extras/fixture/test/unity_fixture_Test.o ./tests/unity/extras/fixture/test/unity_fixture_Test.su ./tests/unity/extras/fixture/test/unity_fixture_TestRunner.cyclo ./tests/unity/extras/fixture/test/unity_fixture_TestRunner.d ./tests/unity/extras/fixture/test/unity_fixture_TestRunner.o ./tests/unity/extras/fixture/test/unity_fixture_TestRunner.su

.PHONY: clean-tests-2f-unity-2f-extras-2f-fixture-2f-test

