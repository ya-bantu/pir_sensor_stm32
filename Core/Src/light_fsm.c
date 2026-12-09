/*
 * pir_sensor.c
 *
 *  Created on: Dec 2, 2026
 *      Author: christidourah
 */


#include "light_fsm.h"

void LightFSM_Init(LightFSM_t* fsm){
	fsm->state = LIGHT_IDLE;
	fsm->last_motion_ms = 0;
}


void LightFSM_Update(LightFSM_t* fsm, uint32_t motion_events, uint32_t system_ms){

	switch(fsm->state){

	    case LIGHT_IDLE:{

	    	if(motion_events > 0){

	    		fsm->last_motion_ms = system_ms;

	    		fsm->state = LIGHT_ON;

	    	}

	    	break;
	    }

	    case LIGHT_ON:{

	    	if(motion_events > 0){

	    		fsm->last_motion_ms = system_ms;
	    	}

	    	if((uint32_t)(system_ms - fsm->last_motion_ms) >= MOTION_TIMEOUT_MS){

	    		fsm->state = LIGHT_IDLE;
	    	}

	    	break;
	    }

	    default:
	    	fsm->state = LIGHT_IDLE;
	    	break;
	}

}





