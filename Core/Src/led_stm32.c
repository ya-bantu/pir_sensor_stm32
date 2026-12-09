/*
 * led_stm32.h
 *
 *  Created on: Dec 5, 2026
 *      Author: christidourah
 */


#include "led_driver.h"
#include "led_stm32.h"
#include "main.h"



static void STM32_LED_Init(void *context){


	LED_STM32_Context_t *led = (LED_STM32_Context_t*)context;


	HAL_GPIO_WritePin(led->port, led->pin, GPIO_PIN_RESET);
}

static void STM32_LED_SetState(void *context, uint8_t state){

	LED_STM32_Context_t *led = (LED_STM32_Context_t*)context;

	HAL_GPIO_WritePin(led->port, led->pin, state ? GPIO_PIN_SET : GPIO_PIN_RESET);

}


void LED_STM32_CreateDriver(LED_Driver_t *driver, LED_STM32_Context_t *context){

	driver->context = context;
	driver->init = STM32_LED_Init;
	driver->set_state = STM32_LED_SetState;
}
