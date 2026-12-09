
#include "unity.h"
#include "light_fsm.h"

static LightFSM_t fsm;

void setUp(void){

	LightFSM_Init(&fsm);
}

void tearDown(void){

}

void test_fsm_initialize_to_idle(void){

	TEST_ASSERT_EQUAL(LIGHT_IDLE, fsm.state);
	TEST_ASSERT_EQUAL_UINT32(0U, fsm.last_motion_ms);
}

void test_light_should_be_off_when_not_motion_detected(void){

	LightFSM_Update(&fsm, 0U, 100U);

	TEST_ASSERT_EQUAL(LIGHT_IDLE, fsm.state);
}

void test_fsm_state_should_be_light_on_when_motions_detected(void){

	LightFSM_Update(&fsm, 1U, 100U);
	TEST_ASSERT_EQUAL(LIGHT_ON, fsm.state);
	TEST_ASSERT_EQUAL_UINT32(100U, fsm.last_motion_ms);
}

void test_light_should_remain_on_before_timeout(void){

	LightFSM_Update(&fsm, 1U, 100U);
	LightFSM_Update(&fsm, 1U, 599U);

	TEST_ASSERT_EQUAL(LIGHT_ON, fsm.state);
}

void test_light_should_turn_off_at_timeout(void){
	LightFSM_Update(&fsm, 1U, 100U);
	LightFSM_Update(&fsm, 1U, 600U);

	TEST_ASSERT_EQUAL(LIGHT_IDLE, fsm.state);
	TEST_ASSERT_EQUAL_UINT32(600U, fsm.last_motion_ms);
}

void test_light_should_turn_off_after_timeout(void){

	LightFSM_Update(&fsm, 1U, 100U);
	LightFSM_Update(&fsm, 1U, 601U);

	TEST_ASSERT_EQUAL(LIGHT_IDLE, fsm.state);
	TEST_ASSERT_EQUAL_UINT32(601U, fsm.last_motion_ms);
}

void test_new_motion_should_restart_timeout(void){

	LightFSM_Update(&fsm, 1U, 100U);
	LightFSM_Update(&fsm, 1U, 400U);


	TEST_ASSERT_EQUAL(LIGHT_ON, fsm.state);
	TEST_ASSERT_EQUAL_UINT32(400U, fsm.last_motion_ms);

	// new timeout is 900U = 500U + 400U

	LightFSM_Update(&fsm, 0U, 899U);

	TEST_ASSERT_EQUAL(LIGHT_ON, fsm.state);
}

void test_timeout_should_work_across_tick_rollover(void){

	LightFSM_Update(&fsm, 1U, UINT32_MAX - 4U);

	LightFSM_Update(&fsm, 0U, 494U);

	TEST_ASSERT_EQUAL(LIGHT_ON, fsm.state);

	LightFSM_Update(&fsm, 0U, 495U);

	TEST_ASSERT_EQUAL(LIGHT_IDLE, fsm.state);
}
