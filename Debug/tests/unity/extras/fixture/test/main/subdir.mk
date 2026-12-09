################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/extras/fixture/test/main/AllTests.c 

OBJS += \
./tests/unity/extras/fixture/test/main/AllTests.o 

C_DEPS += \
./tests/unity/extras/fixture/test/main/AllTests.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/extras/fixture/test/main/%.o tests/unity/extras/fixture/test/main/%.su tests/unity/extras/fixture/test/main/%.cyclo: ../tests/unity/extras/fixture/test/main/%.c tests/unity/extras/fixture/test/main/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-extras-2f-fixture-2f-test-2f-main

clean-tests-2f-unity-2f-extras-2f-fixture-2f-test-2f-main:
	-$(RM) ./tests/unity/extras/fixture/test/main/AllTests.cyclo ./tests/unity/extras/fixture/test/main/AllTests.d ./tests/unity/extras/fixture/test/main/AllTests.o ./tests/unity/extras/fixture/test/main/AllTests.su

.PHONY: clean-tests-2f-unity-2f-extras-2f-fixture-2f-test-2f-main

