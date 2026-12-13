/*
 * app_motion.c
 *
 *  Created on: Dec 4, 2026
 *      Author: christidourah
 */



#include "app_motion.h"
#include "led.h"


static const LED_Driver_t *led_driver;
static const Clock_Driver_t *clock_driver;
static const PIR_Driver_t *pir_driver;



LightFSM_t light_fsm;


DriverStatus_t App_Motion_Init(
		const LED_Driver_t* led,
		const PIR_Driver_t* pir,
		const Clock_Driver_t *clock,
		DriverError_t *error,
		DriverError_t *cleanup_error
	){

	if(error == NULL || cleanup_error == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	cleanup_error->driver = DRIVER_ID_NONE;
	cleanup_error->status = DRIVER_OK;

	error->driver = DRIVER_ID_NONE;
	error->status = DRIVER_OK;

	if(led == NULL || pir == NULL || clock == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	if(led->init == NULL || led->set_state == NULL || led->deinit == NULL){
		error->driver = DRIVER_ID_LED;
		error->status = DRIVER_INVALID_ARGUMENT;
		return DRIVER_INVALID_ARGUMENT;
	}

	if(clock->init == NULL || clock->get_ticks == NULL || clock->deinit == NULL){
		error->driver = DRIVER_ID_CLOCK;
		error->status = DRIVER_INVALID_ARGUMENT;
		return DRIVER_INVALID_ARGUMENT;
	}

	if(pir->init == NULL || pir->read_event == NULL || pir->deinit == NULL){
		error->driver = DRIVER_ID_PIR;
		error->status = DRIVER_INVALID_ARGUMENT;
		return DRIVER_INVALID_ARGUMENT;
	}



	led_driver = led;
	pir_driver = pir;
	clock_driver = clock;


	LightFSM_Init(&light_fsm);

	DriverStatus_t status;
	resources = (App_Resources_t){0};

	status = clock_driver->init(clock_driver->context);

	if(status != DRIVER_OK){
		error->driver = DRIVER_ID_CLOCK;
		error->status = status;
		goto failure;
	}

	resources.clock_initialized = 1U;

	status = pir_driver->init(pir_driver->context);

	if(status != DRIVER_OK){
		error->driver = DRIVER_ID_PIR;
		error->status = status;
		goto failure;
	}

	resources.pir_initialized = 1U;

	status = led_driver->init(led_driver->context);

	if(status != DRIVER_OK){
		error->driver = DRIVER_ID_LED;
		error->status = status;
		goto failure;
	}

	resources.led_initialized = 1U;

failure:

	App_Motion_Rollback(cleanup_error);


	return error->status;

}

DriverStatus_t App_Motion_Deinit(DriverError_t *error){

	if(error == NULL){
		return DRIVER_INVALID_ARGUMENT;
	}

	error->driver = DRIVER_ID_NONE;
	error->status = DRIVER_OK;

	App_Motion_Rollback(error);

	return error->status;
}

void App_Motion_Rollback(DriverError_t *cleanup_error){

	DriverStatus_t status;
	cleanup_error->driver = DRIVER_ID_NONE;
	cleanup_error->status = DRIVER_OK;

	if(resources.led_initialized){
		status = led_driver->deinit(led_driver->context);

		if(status == DRIVER_OK){
			resources.led_initialized = 0U;
		}

		else if(status != DRIVER_OK && cleanup_error->status == DRIVER_OK){

			cleanup_error->driver = DRIVER_ID_LED;
			cleanup_error->status = status;
		}

	}

	if(resources.pir_initialized){
		status = pir_driver->deinit(pir_driver->context);

		if(status == DRIVER_OK){
			resources.pir_initialized = 0U;
		}

		else if(status != DRIVER_OK && cleanup_error->status == DRIVER_OK){
			cleanup_error->driver = DRIVER_ID_PIR;
			cleanup_error->status = status;
		}

	}

	if(resources.clock_initialized){
		status = clock_driver->deinit(clock_driver->context);

		if(status == DRIVER_OK){
			resources.clock_initialized = 0U;
		}

		else if(status != DRIVER_OK && cleanup_error->status == DRIVER_OK){
			cleanup_error->driver = DRIVER_ID_CLOCK;
			cleanup_error->status = status;
		}
	}
}

void LightState_Update(LightFSM_t* fsm){


	switch(fsm->state){

	case LIGHT_ON:
		led_driver->set_state(led_driver->context, 1U);
		break;

	case LIGHT_IDLE:
		led_driver->set_state(led_driver->context, 0U);
		break;

	default:
		led_driver->set_state(led_driver->context, 0U);
		break;
	}
}


void App_Motion_Process(void){

	PIR_Event_t motion_event;

	uint32_t now = clock_driver->get_ticks(clock_driver->context);

	uint32_t motion_pending = pir_driver->read_event(pir_driver->context, &motion_event);

	if(motion_pending > 0) LightFSM_Update(&light_fsm, motion_pending, motion_event.timestamp_ticks);


	LightFSM_Update(&light_fsm, 0U, now);

	LightState_Update(&light_fsm);

}
