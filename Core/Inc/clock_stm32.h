/*
 * clock_stm32.h
 *
 *  Created on: Dec 8, 2026
 *      Author: christidourah
 */

#ifndef INC_CLOCK_STM32_H_
#define INC_CLOCK_STM32_H_

#include "clock_driver.h"
#include "stm32f4xx_hal.h"
#include <stdint.h>

typedef struct{
	TIM_HandleTypeDef *htim;
	volatile uint32_t ticks;
} Clock_STM32_Context_t;

void Clock_STM32_CreateDriver(Clock_Driver_t *clock, Clock_STM32_Context_t *context);


#endif /* INC_CLOCK_STM32_H_ */
