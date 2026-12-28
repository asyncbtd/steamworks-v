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

#include <stdlib.h>
#include <string.h>

#include "native.h"

typedef struct {
	int32_t severity;
	char *message;
} steam_queued_warning;

typedef struct {
	uint64_t controller;
	int32_t event_type;
	uint64_t action;
	int32_t analog_mode;
	float analog_x;
	float analog_y;
	uint8_t digital_state;
	uint8_t active;
} steam_queued_input_action_event;

static steam_queued_warning *steam_warning_queue_items;
static int steam_warning_queue_count;
static int steam_warning_queue_cap;
static int steam_warning_queue_index;

static steam_queued_input_action_event *steam_input_action_event_queue_items;
static int steam_input_action_event_queue_count;
static int steam_input_action_event_queue_cap;
static int steam_input_action_event_queue_index;

static uint64_t steam_hook_u64(const uint8_t *data) {
	uint64_t value = 0;
	memcpy(&value, data, sizeof(value));
	return value;
}

static int32_t steam_hook_i32(const uint8_t *data) {
	int32_t value = 0;
	memcpy(&value, data, sizeof(value));
	return value;
}

static float steam_hook_f32(const uint8_t *data) {
	float value = 0;
	memcpy(&value, data, sizeof(value));
	return value;
}

void steam_warning_queue_clear(void) {
	for (int i = steam_warning_queue_index; i < steam_warning_queue_count; i++) {
		free(steam_warning_queue_items[i].message);
	}
	free(steam_warning_queue_items);
	steam_warning_queue_items = 0;
	steam_warning_queue_count = 0;
	steam_warning_queue_cap = 0;
	steam_warning_queue_index = 0;
}

void steam_warning_message_hook(int severity, const char *message) {
	const char *text = message != 0 ? message : "";
	size_t length = strlen(text);
	if (steam_warning_queue_count == steam_warning_queue_cap) {
		int next_cap = steam_warning_queue_cap == 0 ? 8 : steam_warning_queue_cap * 2;
		steam_queued_warning *next_items = realloc(steam_warning_queue_items, (size_t)next_cap * sizeof(steam_queued_warning));
		if (next_items == 0) {
			return;
		}
		steam_warning_queue_items = next_items;
		steam_warning_queue_cap = next_cap;
	}
	char *copy = malloc(length + 1);
	if (copy == 0) {
		return;
	}
	memcpy(copy, text, length + 1);
	steam_warning_queue_items[steam_warning_queue_count++] = (steam_queued_warning){
		.severity = severity,
		.message = copy,
	};
}

int steam_warning_queue_pop(int32_t *severity, char **message) {
	if (steam_warning_queue_index >= steam_warning_queue_count) {
		steam_warning_queue_clear();
		return 0;
	}
	steam_queued_warning item = steam_warning_queue_items[steam_warning_queue_index++];
	*severity = item.severity;
	*message = item.message;
	return 1;
}

void steam_warning_queue_release(char *message) {
	free(message);
}

void steam_input_action_event_queue_clear(void) {
	free(steam_input_action_event_queue_items);
	steam_input_action_event_queue_items = 0;
	steam_input_action_event_queue_count = 0;
	steam_input_action_event_queue_cap = 0;
	steam_input_action_event_queue_index = 0;
}

void steam_input_action_event_hook(void *event) {
	if (event == 0) {
		return;
	}
	const uint8_t *data = (const uint8_t *)event;
	if (steam_input_action_event_queue_count == steam_input_action_event_queue_cap) {
		int next_cap = steam_input_action_event_queue_cap == 0 ? 8 : steam_input_action_event_queue_cap * 2;
		steam_queued_input_action_event *next_items = realloc(steam_input_action_event_queue_items, (size_t)next_cap * sizeof(steam_queued_input_action_event));
		if (next_items == 0) {
			return;
		}
		steam_input_action_event_queue_items = next_items;
		steam_input_action_event_queue_cap = next_cap;
	}
	steam_queued_input_action_event item;
	memset(&item, 0, sizeof(item));
	item.controller = steam_hook_u64(data);
	item.event_type = steam_hook_i32(data + 8);
	item.action = steam_hook_u64(data + 12);
	if (item.event_type == 1) {
		item.analog_mode = steam_hook_i32(data + 20);
		item.analog_x = steam_hook_f32(data + 24);
		item.analog_y = steam_hook_f32(data + 28);
		item.active = data[32];
	} else {
		item.digital_state = data[20];
		item.active = data[21];
	}
	steam_input_action_event_queue_items[steam_input_action_event_queue_count++] = item;
}

int steam_input_action_event_queue_pop(uint64_t *controller, int32_t *event_type, uint64_t *action, int32_t *analog_mode, float *analog_x, float *analog_y, uint8_t *digital_state, uint8_t *active) {
	if (steam_input_action_event_queue_index >= steam_input_action_event_queue_count) {
		steam_input_action_event_queue_clear();
		return 0;
	}
	steam_queued_input_action_event item = steam_input_action_event_queue_items[steam_input_action_event_queue_index++];
	*controller = item.controller;
	*event_type = item.event_type;
	*action = item.action;
	*analog_mode = item.analog_mode;
	*analog_x = item.analog_x;
	*analog_y = item.analog_y;
	*digital_state = item.digital_state;
	*active = item.active;
	return 1;
}
