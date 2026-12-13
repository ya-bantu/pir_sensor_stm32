/*
 * driver_error.h
 *
 *  Created on: Dec 10, 2026
 *      Author: christidourah
 */

#ifndef INC_DRIVER_ERROR_H_
#define INC_DRIVER_ERROR_H_

#include "driver_status.h"

typedef enum {
	DRIVER_ID_NONE,
	DRIVER_ID_CLOCK,
	DRIVER_ID_PIR,
	DRIVER_ID_LED
} DriverId_t;

typedef struct{
	DriverId_t driver;
	DriverStatus_t status;

} DriverError_t;

#endif /* INC_DRIVER_ERROR_H_ */
