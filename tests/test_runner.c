
#include "unity.h"

void test_fsm_initialize_to_idle(void);
void test_fsm_state_should_be_light_on_when_motions_detected(void);
void test_light_should_remain_on_before_timeout(void);
void test_timeout_should_work_across_tick_rollover(void);
void test_light_should_be_off_when_not_motion_detected(void);


int main(){

	UNITY_BEGIN();

	RUN_TEST(test_fsm_initialize_to_idle);

	RUN_TEST(test_fsm_state_should_be_light_on_when_motions_detected);

	RUN_TEST(test_light_should_remain_on_before_timeout);

	RUN_TEST(test_timeout_should_work_across_tick_rollover);

	RUN_TEST(test_light_should_be_off_when_not_motion_detected);

	return UNITY_END();
}
