################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.c \
../tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.c \
../tests/unity/examples/example_2/test/test_runners/all_tests.c 

OBJS += \
./tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.o \
./tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.o \
./tests/unity/examples/example_2/test/test_runners/all_tests.o 

C_DEPS += \
./tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.d \
./tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.d \
./tests/unity/examples/example_2/test/test_runners/all_tests.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/examples/example_2/test/test_runners/%.o tests/unity/examples/example_2/test/test_runners/%.su tests/unity/examples/example_2/test/test_runners/%.cyclo: ../tests/unity/examples/example_2/test/test_runners/%.c tests/unity/examples/example_2/test/test_runners/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-examples-2f-example_2-2f-test-2f-test_runners

clean-tests-2f-unity-2f-examples-2f-example_2-2f-test-2f-test_runners:
	-$(RM) ./tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.cyclo ./tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.d ./tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.o ./tests/unity/examples/example_2/test/test_runners/TestProductionCode2_Runner.su ./tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.cyclo ./tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.d ./tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.o ./tests/unity/examples/example_2/test/test_runners/TestProductionCode_Runner.su ./tests/unity/examples/example_2/test/test_runners/all_tests.cyclo ./tests/unity/examples/example_2/test/test_runners/all_tests.d ./tests/unity/examples/example_2/test/test_runners/all_tests.o ./tests/unity/examples/example_2/test/test_runners/all_tests.su

.PHONY: clean-tests-2f-unity-2f-examples-2f-example_2-2f-test-2f-test_runners

