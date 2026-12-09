/*
 * pir_stm32.h
 *
 *  Created on: Dec 7, 2026
 *      Author: christidourah
 */

#ifndef INC_PIR_STM32_H_
#define INC_PIR_STM32_H_

#include "pir_driver.h"
#include "clock_driver.h"

typedef struct{
	Clock_Driver_t *clock;
	volatile uint32_t motion_events_pending;
	volatile uint32_t event_timestamp;
}PIR_STM32_Context_t;

void PIR_STM32_CreateDriver(PIR_Driver_t *driver, PIR_STM32_Context_t *context);


#endif /* INC_PIR_STM32_H_ */
