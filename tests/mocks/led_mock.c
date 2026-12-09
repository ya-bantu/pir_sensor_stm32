#include "led.h"
#include "led_driver.h"
#include <stdint.h>

static uint8_t mock_led_state = 0U;

static void Mock_LED_Init(void* context){

	(void)context;

	mock_led_state = 0U;
}

static void Mock_LED_SetState(void* context, uint8_t led_state){
	(void)context;

	mock_led_state = led_state;
}

static const LED_Driver_t mock_led_driver = {
	.context = NULL,
	.init = Mock_LED_Init,
	.set_state = Mock_LED_SetState
};

const LED_Driver_t* Mock_LED_GetDriver(){
	return &mock_led_driver;
}

