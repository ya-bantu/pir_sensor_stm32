/*
 * app_motion.h
 *
 *  Created on: Dec 4, 2026
 *      Author: christidourah
 */

#ifndef INC_APP_MOTION_H_
#define INC_APP_MOTION_H_

#include "driver_status.h"
#include "light_fsm.h"
#include "led_driver.h"
#include "pir_driver.h"
#include "clock_driver.h"
#include "driver_error.h"
#include "main.h"





/* USER CODE BEGIN PV */
static volatile uint32_t system_ms = 0U;
static volatile uint32_t motion_event_ticks = 0U;
static volatile uint32_t motion_event_pending = 0U;

typedef struct {
	uint8_t clock_initialized;
	uint8_t pir_initialized;
	uint8_t led_initialized;

} App_Resources_t;

static App_Resources_t resources = {0};

DriverStatus_t App_Motion_Init(
		const LED_Driver_t *led,
		const PIR_Driver_t *pir,
		const Clock_Driver_t *clock,
		DriverError_t *error,
		DriverError_t *cleanup_error
	);
void App_Motion_Process(void);
void App_Motion_Rollback(DriverError_t *cleanup_error);
DriverStatus_t App_Motion_Deinit(DriverError_t *cleanup_error);
void LightState_Update(LightFSM_t* fsm);


#endif /* INC_APP_MOTION_H_ */
