/*
 * led_stm32.h
 *
 *  Created on: Dec 6, 2026
 *      Author: christidourah
 */

#ifndef INC_LED_STM32_H_
#define INC_LED_STM32_H_

#include <stdint.h>
#include "led_driver.h"
#include "stm32f4xx_hal.h"

typedef struct {
   GPIO_TypeDef *port;
   uint16_t pin;
} LED_STM32_Context_t;

const LED_Driver_t *LED_STM32_GetDriver(LED_STM32_Context_t* context);
void LED_STM32_CreateDriver(LED_Driver_t *driver, LED_STM32_Context_t *context);

#endif /* INC_LED_STM32_H_ */
