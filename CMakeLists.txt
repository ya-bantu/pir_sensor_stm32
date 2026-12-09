cmake_minimum_required(VERSION 3.16)

project(MotionLightTests LANGUAGES C)

option(ENABLE_COVERAGE, "Enable GCC coverage" OFF)

if(ENABLE_COVERAGE AND CMAKE_COMPILER_ID STREQUAL "GNU")

	target_compile_options(light_fsm PRIVATE 
		--coverage
		-O0
		-g
	)
	
	target_link_options(light_fsm PRIVATE
		--coverage
	)
	
	target_compile_options(test_light_fsm PRIVATE
		--coverage
		-O0
		-g
	)
	
	target_link_options(test_light_fsm PRIVATE
		--coverage
	)

endif()

# Use C11
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

# Production FSM library
add_library(light_fsm
    Core/Src/light_fsm.c
)

target_include_directories(light_fsm
    PUBLIC
        Core/Inc
)


# Production firmware
add_executable(firmware
	Core/Src/app_motion.c
	Core/Src/light_fsm.c 
	Core/Src/led_stm32.c 
)

# Host-sid test 
add_executable(test_application
	Core/Src/app_motion.c
	Core/Src/light_fsm.c
	tests/mocks/led_mock.c
)

# Unity testing executable
add_executable(test_light_fsm
    tests/test_runner.c
    tests/test_light_fsm.c
    tests/unity/src/unity.c
)

target_include_directories(test_light_fsm
    PRIVATE
        tests/unity/src
)

target_link_libraries(test_light_fsm
    PRIVATE
        light_fsm
)

# Compiler warnings
if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(light_fsm PRIVATE
        -Wall -Wextra -Wpedantic
    )

    target_compile_options(test_light_fsm PRIVATE
        -Wall -Wextra -Wpedantic
    )
endif()

# Register tests with CTest
enable_testing()

add_test(
    NAME LightFSM_UnitTests
    COMMAND test_light_fsm
)
