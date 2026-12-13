/*
 * clock_stm32.h
 *
 *  Created on: Dec 8, 2026
 *      Author: christidourah
 */


#include "clock_stm32.h"

static Clock_STM32_Context_t* active_clock = NULL;

static DriverStatus_t Clock_STM32_Init(void* context){

	if(context == NULL) return DRIVER_INVALID_ARGUMENT;

	Clock_STM32_Context_t* clock = (Clock_STM32_Context_t*)context;

	if(clock->htim == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	uint32_t primask = __get_PRIMASK();

	__disable_irq();

	clock->ticks = 0U;

	__set_PRIMASK(primask);

	HAL_StatusTypeDef status =  HAL_TIM_Base_Start_IT(clock->htim);

	if(status != HAL_OK){

		return (status == HAL_BUSY) ? DRIVER_BUSY : DRIVER_ERROR;
	}

	active_clock = clock;

	return DRIVER_OK;

}

static DriverStatus_t Clock_STM32_Deinit(void* context){

	if(context == NULL) return DRIVER_INVALID_ARGUMENT;

	Clock_STM32_Context_t * clock = (Clock_STM32_Context_t*)context;

	if(clock->htim == NULL) return DRIVER_INVALID_ARGUMENT;

	HAL_StatusTypeDef status = HAL_TIM_Base_Stop_IT(clock->htim);

	if(status != HAL_OK){
		return DRIVER_ERROR;
	}

	clock->ticks = 0U;

	active_clock = NULL;

	return DRIVER_OK;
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
	clock->deinit = Clock_STM32_Deinit;
	clock->init = Clock_STM32_Init;
}
