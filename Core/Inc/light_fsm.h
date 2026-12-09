/*
 * pire_sensor.h
 *
 *  Created on: Dec 2, 2026
 *      Author: christidourah
 */

#ifndef INC_PIR_SENSOR_H_
#define INC_PIR_SENSOR_H_

#include <stdint.h>

#define MOTION_TIMEOUT_MS 500


typedef enum {
	LIGHT_IDLE,
	LIGHT_ON,
} LightState_t;

typedef struct{
	uint32_t last_motion_ms;
	LightState_t state;
} LightFSM_t;


void LightState_Update(LightFSM_t* fsm);
void LightFSM_Update(LightFSM_t*, uint32_t, uint32_t);
void LightFSM_Init(LightFSM_t*);

#endif /* INC_PIR_SENSOR_H_ */
