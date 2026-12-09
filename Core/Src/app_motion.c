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


void App_Motion_Init(
		const LED_Driver_t* led,
		const PIR_Driver_t* pir,
		const Clock_Driver_t *clock
	){

	led_driver = led;
	pir_driver = pir;
	clock_driver = clock;


	LightFSM_Init(&light_fsm);

	led_driver->init(led_driver->context);
	clock_driver->init(clock_driver->context);
	pir_driver->init(pir_driver->context);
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
