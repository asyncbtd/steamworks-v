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

#ifndef STEAMWORKS_BRIDGE_NATIVE_H
#define STEAMWORKS_BRIDGE_NATIVE_H

#include <stdint.h>

void steam_native_set_handle(void *handle);
void *steam_native_handle(void);

void *steam_callback_msg_new(void);
void steam_callback_msg_free(void *msg);
int32_t steam_callback_msg_user(void *msg);
int32_t steam_callback_msg_id(void *msg);
void *steam_callback_msg_param(void *msg);
int32_t steam_callback_msg_size(void *msg);

void steam_callback_queue_clear(void);
int steam_callback_queue_push(int32_t user, int32_t id, const uint8_t *data, int32_t size);
int steam_callback_queue_pop(int32_t *user, int32_t *id, void **data, int32_t *size);
void steam_callback_queue_release(uint8_t *data);

int steam_user_achievement_stored_parse(const uint8_t *data, int32_t size, uint64_t *game_id, int32_t *group, char *name, int32_t name_len, uint32_t *cur, uint32_t *max);

void steam_input_get_digital_action_data(void *fn, void *self, uint64_t handle, uint64_t action, uint8_t *state, uint8_t *active);
void steam_input_get_analog_action_data(void *fn, void *self, uint64_t handle, uint64_t action, int32_t *mode, float *x, float *y, uint8_t *active);
void steam_input_get_motion_data(void *fn, void *self, uint64_t handle, float *quat, float *accel, float *vel);

void steam_warning_queue_clear(void);
void steam_warning_message_hook(int severity, const char *message);
int steam_warning_queue_pop(int32_t *severity, char **message);
void steam_warning_queue_release(char *message);

void steam_input_action_event_queue_clear(void);
void steam_input_action_event_hook(void *event);
int steam_input_action_event_queue_pop(uint64_t *controller, int32_t *event_type, uint64_t *action, int32_t *analog_mode, float *analog_x, float *analog_y, uint8_t *digital_state, uint8_t *active);

#endif
