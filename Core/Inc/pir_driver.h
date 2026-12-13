/*
 * pir_driver.h
 *
 *  Created on: Dec 6, 2026
 *      Author: christidourah
 */

#ifndef INC_PIR_DRIVER_H_
#define INC_PIR_DRIVER_H_

#include <stdint.h>
#include "driver_status.h"

typedef struct{
	uint32_t motion_pending;
	uint32_t timestamp_ticks;
}PIR_Event_t;

typedef struct{
	void* context;
	DriverStatus_t(*init)(void *context);
	DriverStatus_t(*deinit)(void *context);
	uint8_t (*read_event)(void *context, PIR_Event_t* event);
} PIR_Driver_t ;




#endif /* INC_PIR_DRIVER_H_ */
