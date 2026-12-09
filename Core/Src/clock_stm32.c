/*
 * clock_stm32.h
 *
 *  Created on: Dec 8, 2026
 *      Author: christidourah
 */


#include "clock_stm32.h"

static Clock_STM32_Context_t* active_clock = NULL;

static void Clock_STM32_Init(void* context){

	Clock_STM32_Context_t* clock = (Clock_STM32_Context_t*)context;

	uint32_t primask = __get_PRIMASK();

	__disable_irq();

	clock->ticks = 0U;
	active_clock = clock;

	__set_PRIMASK(primask);

	HAL_TIM_Base_Start_IT(active_clock->htim);

}


static uint32_t Clock_STM32_GetTicks(void* context){

	Clock_STM32_Context_t* clock = (Clock_STM32_Context_t*)context;

	return clock->ticks;

}

void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef* htim){

	if((active_clock != NULL) && htim == active_clock->htim ){
		active_clock->ticks++;
	}
}

void Clock_STM32_CreateDriver(Clock_Driver_t *clock, Clock_STM32_Context_t *context){
	clock->context = context;
	clock->get_ticks = Clock_STM32_GetTicks;
	clock->init = Clock_STM32_Init;
}
