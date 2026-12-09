/*
 * clock_driver.h
 *
 *  Created on: Dec 7, 2026
 *      Author: christidourah
 */

#ifndef INC_CLOCK_DRIVER_H_
#define INC_CLOCK_DRIVER_H_

#include <stdint.h>

typedef struct{
	void *context;
	void(*init)(void *context);
	uint32_t (*get_ticks)(void *context);

} Clock_Driver_t;



#endif /* INC_CLOCK_DRIVER_H_ */
