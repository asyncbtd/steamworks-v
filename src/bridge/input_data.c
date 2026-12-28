/*
 * Copyright 2026 Timofey Brukhanchik
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#include "native.h"

#pragma pack(push, 1)
typedef struct {
	uint8_t bState;
	uint8_t bActive;
} steam_input_digital_action_data;

typedef struct {
	int32_t eMode;
	float x;
	float y;
	uint8_t bActive;
} steam_input_analog_action_data;

typedef struct {
	float rotQuatX;
	float rotQuatY;
	float rotQuatZ;
	float rotQuatW;
	float posAccelX;
	float posAccelY;
	float posAccelZ;
	float rotVelX;
	float rotVelY;
	float rotVelZ;
} steam_input_motion_data;
#pragma pack(pop)

typedef steam_input_digital_action_data (*steam_input_get_digital_fn)(void *, uint64_t, uint64_t);
typedef steam_input_analog_action_data (*steam_input_get_analog_fn)(void *, uint64_t, uint64_t);
typedef steam_input_motion_data (*steam_input_get_motion_fn)(void *, uint64_t);

void steam_input_get_digital_action_data(void *fn, void *self, uint64_t handle, uint64_t action, uint8_t *state, uint8_t *active) {
	steam_input_get_digital_fn get = (steam_input_get_digital_fn)fn;
	steam_input_digital_action_data data = get(self, handle, action);
	*state = data.bState;
	*active = data.bActive;
}

void steam_input_get_analog_action_data(void *fn, void *self, uint64_t handle, uint64_t action, int32_t *mode, float *x, float *y, uint8_t *active) {
	steam_input_get_analog_fn get = (steam_input_get_analog_fn)fn;
	steam_input_analog_action_data data = get(self, handle, action);
	*mode = data.eMode;
	*x = data.x;
	*y = data.y;
	*active = data.bActive;
}

void steam_input_get_motion_data(void *fn, void *self, uint64_t handle, float *quat, float *accel, float *vel) {
	steam_input_get_motion_fn get = (steam_input_get_motion_fn)fn;
	steam_input_motion_data data = get(self, handle);
	quat[0] = data.rotQuatX;
	quat[1] = data.rotQuatY;
	quat[2] = data.rotQuatZ;
	quat[3] = data.rotQuatW;
	accel[0] = data.posAccelX;
	accel[1] = data.posAccelY;
	accel[2] = data.posAccelZ;
	vel[0] = data.rotVelX;
	vel[1] = data.rotVelY;
	vel[2] = data.rotVelZ;
}
