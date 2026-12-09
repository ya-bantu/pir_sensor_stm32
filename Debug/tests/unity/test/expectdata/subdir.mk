################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../tests/unity/test/expectdata/testsample_cmd.c \
../tests/unity/test/expectdata/testsample_def.c \
../tests/unity/test/expectdata/testsample_head1.c \
../tests/unity/test/expectdata/testsample_mock_cmd.c \
../tests/unity/test/expectdata/testsample_mock_def.c \
../tests/unity/test/expectdata/testsample_mock_head1.c \
../tests/unity/test/expectdata/testsample_mock_new1.c \
../tests/unity/test/expectdata/testsample_mock_new2.c \
../tests/unity/test/expectdata/testsample_mock_param.c \
../tests/unity/test/expectdata/testsample_mock_run1.c \
../tests/unity/test/expectdata/testsample_mock_run2.c \
../tests/unity/test/expectdata/testsample_mock_yaml.c \
../tests/unity/test/expectdata/testsample_new1.c \
../tests/unity/test/expectdata/testsample_new2.c \
../tests/unity/test/expectdata/testsample_param.c \
../tests/unity/test/expectdata/testsample_run1.c \
../tests/unity/test/expectdata/testsample_run2.c \
../tests/unity/test/expectdata/testsample_yaml.c 

OBJS += \
./tests/unity/test/expectdata/testsample_cmd.o \
./tests/unity/test/expectdata/testsample_def.o \
./tests/unity/test/expectdata/testsample_head1.o \
./tests/unity/test/expectdata/testsample_mock_cmd.o \
./tests/unity/test/expectdata/testsample_mock_def.o \
./tests/unity/test/expectdata/testsample_mock_head1.o \
./tests/unity/test/expectdata/testsample_mock_new1.o \
./tests/unity/test/expectdata/testsample_mock_new2.o \
./tests/unity/test/expectdata/testsample_mock_param.o \
./tests/unity/test/expectdata/testsample_mock_run1.o \
./tests/unity/test/expectdata/testsample_mock_run2.o \
./tests/unity/test/expectdata/testsample_mock_yaml.o \
./tests/unity/test/expectdata/testsample_new1.o \
./tests/unity/test/expectdata/testsample_new2.o \
./tests/unity/test/expectdata/testsample_param.o \
./tests/unity/test/expectdata/testsample_run1.o \
./tests/unity/test/expectdata/testsample_run2.o \
./tests/unity/test/expectdata/testsample_yaml.o 

C_DEPS += \
./tests/unity/test/expectdata/testsample_cmd.d \
./tests/unity/test/expectdata/testsample_def.d \
./tests/unity/test/expectdata/testsample_head1.d \
./tests/unity/test/expectdata/testsample_mock_cmd.d \
./tests/unity/test/expectdata/testsample_mock_def.d \
./tests/unity/test/expectdata/testsample_mock_head1.d \
./tests/unity/test/expectdata/testsample_mock_new1.d \
./tests/unity/test/expectdata/testsample_mock_new2.d \
./tests/unity/test/expectdata/testsample_mock_param.d \
./tests/unity/test/expectdata/testsample_mock_run1.d \
./tests/unity/test/expectdata/testsample_mock_run2.d \
./tests/unity/test/expectdata/testsample_mock_yaml.d \
./tests/unity/test/expectdata/testsample_new1.d \
./tests/unity/test/expectdata/testsample_new2.d \
./tests/unity/test/expectdata/testsample_param.d \
./tests/unity/test/expectdata/testsample_run1.d \
./tests/unity/test/expectdata/testsample_run2.d \
./tests/unity/test/expectdata/testsample_yaml.d 


# Each subdirectory must supply rules for building sources it contributes
tests/unity/test/expectdata/%.o tests/unity/test/expectdata/%.su tests/unity/test/expectdata/%.cyclo: ../tests/unity/test/expectdata/%.c tests/unity/test/expectdata/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-tests-2f-unity-2f-test-2f-expectdata

clean-tests-2f-unity-2f-test-2f-expectdata:
	-$(RM) ./tests/unity/test/expectdata/testsample_cmd.cyclo ./tests/unity/test/expectdata/testsample_cmd.d ./tests/unity/test/expectdata/testsample_cmd.o ./tests/unity/test/expectdata/testsample_cmd.su ./tests/unity/test/expectdata/testsample_def.cyclo ./tests/unity/test/expectdata/testsample_def.d ./tests/unity/test/expectdata/testsample_def.o ./tests/unity/test/expectdata/testsample_def.su ./tests/unity/test/expectdata/testsample_head1.cyclo ./tests/unity/test/expectdata/testsample_head1.d ./tests/unity/test/expectdata/testsample_head1.o ./tests/unity/test/expectdata/testsample_head1.su ./tests/unity/test/expectdata/testsample_mock_cmd.cyclo ./tests/unity/test/expectdata/testsample_mock_cmd.d ./tests/unity/test/expectdata/testsample_mock_cmd.o ./tests/unity/test/expectdata/testsample_mock_cmd.su ./tests/unity/test/expectdata/testsample_mock_def.cyclo ./tests/unity/test/expectdata/testsample_mock_def.d ./tests/unity/test/expectdata/testsample_mock_def.o ./tests/unity/test/expectdata/testsample_mock_def.su ./tests/unity/test/expectdata/testsample_mock_head1.cyclo ./tests/unity/test/expectdata/testsample_mock_head1.d ./tests/unity/test/expectdata/testsample_mock_head1.o ./tests/unity/test/expectdata/testsample_mock_head1.su ./tests/unity/test/expectdata/testsample_mock_new1.cyclo ./tests/unity/test/expectdata/testsample_mock_new1.d ./tests/unity/test/expectdata/testsample_mock_new1.o ./tests/unity/test/expectdata/testsample_mock_new1.su ./tests/unity/test/expectdata/testsample_mock_new2.cyclo ./tests/unity/test/expectdata/testsample_mock_new2.d ./tests/unity/test/expectdata/testsample_mock_new2.o ./tests/unity/test/expectdata/testsample_mock_new2.su ./tests/unity/test/expectdata/testsample_mock_param.cyclo ./tests/unity/test/expectdata/testsample_mock_param.d ./tests/unity/test/expectdata/testsample_mock_param.o ./tests/unity/test/expectdata/testsample_mock_param.su ./tests/unity/test/expectdata/testsample_mock_run1.cyclo ./tests/unity/test/expectdata/testsample_mock_run1.d ./tests/unity/test/expectdata/testsample_mock_run1.o ./tests/unity/test/expectdata/testsample_mock_run1.su ./tests/unity/test/expectdata/testsample_mock_run2.cyclo ./tests/unity/test/expectdata/testsample_mock_run2.d ./tests/unity/test/expectdata/testsample_mock_run2.o ./tests/unity/test/expectdata/testsample_mock_run2.su ./tests/unity/test/expectdata/testsample_mock_yaml.cyclo ./tests/unity/test/expectdata/testsample_mock_yaml.d ./tests/unity/test/expectdata/testsample_mock_yaml.o ./tests/unity/test/expectdata/testsample_mock_yaml.su ./tests/unity/test/expectdata/testsample_new1.cyclo ./tests/unity/test/expectdata/testsample_new1.d ./tests/unity/test/expectdata/testsample_new1.o ./tests/unity/test/expectdata/testsample_new1.su ./tests/unity/test/expectdata/testsample_new2.cyclo ./tests/unity/test/expectdata/testsample_new2.d ./tests/unity/test/expectdata/testsample_new2.o ./tests/unity/test/expectdata/testsample_new2.su ./tests/unity/test/expectdata/testsample_param.cyclo ./tests/unity/test/expectdata/testsample_param.d ./tests/unity/test/expectdata/testsample_param.o ./tests/unity/test/expectdata/testsample_param.su ./tests/unity/test/expectdata/testsample_run1.cyclo ./tests/unity/test/expectdata/testsample_run1.d ./tests/unity/test/expectdata/testsample_run1.o ./tests/unity/test/expectdata/testsample_run1.su ./tests/unity/test/expectdata/testsample_run2.cyclo ./tests/unity/test/expectdata/testsample_run2.d ./tests/unity/test/expectdata/testsample_run2.o ./tests/unity/test/expectdata/testsample_run2.su ./tests/unity/test/expectdata/testsample_yaml.cyclo ./tests/unity/test/expectdata/testsample_yaml.d ./tests/unity/test/expectdata/testsample_yaml.o ./tests/unity/test/expectdata/testsample_yaml.su

.PHONY: clean-tests-2f-unity-2f-test-2f-expectdata

