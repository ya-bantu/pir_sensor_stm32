/*
 * pir_stm32.c
 *
 *  Created on: Dec 7, 2026
 *      Author: christidourah
 */


#include "pir_stm32.h"
#include "main.h"

static PIR_STM32_Context_t *active_pir = NULL;

static DriverStatus_t PIR_STM32_Init(void* context){

	if(context == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	PIR_STM32_Context_t *pir = (PIR_STM32_Context_t *)context;

	if(pir->clock == NULL || pir->clock->get_ticks == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	uint32_t primask = __get_PRIMASK();

	__disable_irq();

	pir->event_timestamp = 0U;
	pir->motion_events_pending = 0U;

	active_pir = pir;

	__set_PRIMASK(primask);

	return DRIVER_OK;

}

static DriverStatus_t PIR_STM32_Deinit(void *context){
	if(context == NULL) return DRIVER_INVALID_ARGUMENT;

	PIR_STM32_Context_t *pir = (PIR_STM32_Context_t)context;


	active_pir = NULL;

	return DRIVER_OK;
}

static uint8_t PIR_STM32_ReadEvent(void *context, PIR_Event_t *event){

	PIR_STM32_Context_t *pir = (PIR_STM32_Context_t*)context;

	uint8_t available = 0U;

	uint32_t primask = __get_PRIMASK();

	__disable_irq();

	if(pir->motion_events_pending > 0){

		event->timestamp_ticks = pir->event_timestamp;
		event->motion_pending = 0U;

		available = 1U;

	}

	__set_PRIMASK(primask);

	return available;
}


void HAL_GPIO_EXTI_Callback(uint16_t GPIO_Pin){

	if((GPIO_Pin == GPIO_PIN_5) && (active_pir != NULL)){

		 active_pir->event_timestamp = active_pir->clock->get_ticks(active_pir->clock->context);

		 active_pir->motion_events_pending += 1;
	}
}

void PIR_STM32_CreateDriver(PIR_Driver_t *driver, PIR_STM32_Context_t *context){
	driver->context = context;
	driver->init = PIR_STM32_Init;
	driver->deinit = PIR_STM32_Deinit;
	driver->read_event = PIR_STM32_ReadEvent;
}
