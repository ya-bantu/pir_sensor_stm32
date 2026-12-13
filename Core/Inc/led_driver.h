/*
 * led_driver.h
 *
 *  Created on: Dec 6, 2026
 *      Author: christidourah
 */

#ifndef INC_LED_DRIVER_H_
#define INC_LED_DRIVER_H_


#include <stdint.h>
#include "driver_status.h"

typedef struct{

	void *context;

	DriverStatus_t (*init)(void *context);

	DriverStatus_t (*deinit)(void *context);

	void(*set_state)(void *context, uint8_t state);

} LED_Driver_t;


#endif /* INC_LED_DRIVER_H_ */
