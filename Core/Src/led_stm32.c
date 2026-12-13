/*
 * led_stm32.h
 *
 *  Created on: Dec 5, 2026
 *      Author: christidourah
 */


#include "led_driver.h"
#include "led_stm32.h"
#include "main.h"



static DriverStatus_t STM32_LED_Init(void *context){

	if(context == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	LED_STM32_Context_t *led = (LED_STM32_Context_t*)context;

	if(led->port == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}


	HAL_GPIO_WritePin(led->port, led->pin, GPIO_PIN_RESET);

	return DRIVER_OK;
}

static DriverStatus_t LED_STM32_Deinit(void *context){
	if(context == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	LED_STM32_Context_t *led = (LED_STM32_Context_t*)context;

	return DRIVER_OK;
}

static void STM32_LED_SetState(void *context, uint8_t state){

	LED_STM32_Context_t *led = (LED_STM32_Context_t*)context;

	HAL_GPIO_WritePin(led->port, led->pin, state ? GPIO_PIN_SET : GPIO_PIN_RESET);

}


void LED_STM32_CreateDriver(LED_Driver_t *driver, LED_STM32_Context_t *context){

	driver->context = context;
	driver->init = STM32_LED_Init;
	driver->deinit = LED_STM32_Deinit;
	driver->set_state = STM32_LED_SetState;
}
