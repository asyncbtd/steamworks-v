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

#if defined(__linux__) || defined(__APPLE__) || defined(__FreeBSD__)
#pragma pack(push, 4)
#else
#pragma pack(push, 8)
#endif

typedef struct {
	int32_t m_hSteamUser;
	int32_t m_iCallback;
	uint8_t *m_pubParam;
	int32_t m_cubParam;
} steam_callback_msg;

typedef struct {
	uint64_t m_nGameID;
	uint8_t m_bGroupAchievement;
	char m_rgchAchievementName[128];
	uint32_t m_nCurProgress;
	uint32_t m_nMaxProgress;
} steam_user_achievement_stored;

#pragma pack(pop)

typedef struct {
	int32_t user;
	int32_t id;
	uint8_t *data;
	int32_t size;
} steam_queued_callback;

static steam_queued_callback *steam_callback_queue_items;
static int steam_callback_queue_count;
static int steam_callback_queue_cap;
static int steam_callback_queue_index;

void *steam_callback_msg_new(void) {
	return calloc(1, sizeof(steam_callback_msg));
}

void steam_callback_msg_free(void *msg) {
	free(msg);
}

int32_t steam_callback_msg_user(void *msg) {
	return ((steam_callback_msg *)msg)->m_hSteamUser;
}

int32_t steam_callback_msg_id(void *msg) {
	return ((steam_callback_msg *)msg)->m_iCallback;
}

void *steam_callback_msg_param(void *msg) {
	return ((steam_callback_msg *)msg)->m_pubParam;
}

int32_t steam_callback_msg_size(void *msg) {
	return ((steam_callback_msg *)msg)->m_cubParam;
}

void steam_callback_queue_clear(void) {
	for (int i = steam_callback_queue_index; i < steam_callback_queue_count; i++) {
		free(steam_callback_queue_items[i].data);
	}
	free(steam_callback_queue_items);
	steam_callback_queue_items = 0;
	steam_callback_queue_count = 0;
	steam_callback_queue_cap = 0;
	steam_callback_queue_index = 0;
}

int steam_callback_queue_push(int32_t user, int32_t id, const uint8_t *data, int32_t size) {
	int32_t payload_size = size > 0 ? size : 0;
	for (int i = steam_callback_queue_index; i < steam_callback_queue_count; i++) {
		steam_queued_callback *item = &steam_callback_queue_items[i];
		if (item->user == user && item->id == id && item->size == payload_size
			&& (payload_size == 0 || (item->data != 0 && data != 0 && memcmp(item->data, data, (size_t)payload_size) == 0))) {
			return 1;
		}
	}
	if (steam_callback_queue_count == steam_callback_queue_cap) {
		int next_cap = steam_callback_queue_cap == 0 ? 8 : steam_callback_queue_cap * 2;
		steam_queued_callback *next_items = realloc(steam_callback_queue_items, (size_t)next_cap * sizeof(steam_queued_callback));
		if (next_items == 0) {
			return 0;
		}
		steam_callback_queue_items = next_items;
		steam_callback_queue_cap = next_cap;
	}
	uint8_t *copy = 0;
	if (size > 0 && data != 0) {
		copy = malloc((size_t)size);
		if (copy == 0) {
			return 0;
		}
		memcpy(copy, data, (size_t)size);
	}
	steam_callback_queue_items[steam_callback_queue_count++] = (steam_queued_callback){
		.user = user,
		.id = id,
		.data = copy,
		.size = payload_size,
	};
	return 1;
}

int steam_callback_queue_pop(int32_t *user, int32_t *id, void **data, int32_t *size) {
	if (steam_callback_queue_index >= steam_callback_queue_count) {
		steam_callback_queue_clear();
		return 0;
	}
	steam_queued_callback item = steam_callback_queue_items[steam_callback_queue_index++];
	*user = item.user;
	*id = item.id;
	*data = item.data;
	*size = item.size;
	return 1;
}

void steam_callback_queue_release(uint8_t *data) {
	free(data);
}

int steam_user_achievement_stored_parse(const uint8_t *data, int32_t size, uint64_t *game_id, int32_t *group, char *name, int32_t name_len, uint32_t *cur, uint32_t *max) {
	if (data == 0 || size < (int32_t)sizeof(steam_user_achievement_stored) || name == 0 || name_len <= 0) {
		return 0;
	}
	const steam_user_achievement_stored *stored = (const steam_user_achievement_stored *)data;
	*game_id = stored->m_nGameID;
	*group = stored->m_bGroupAchievement ? 1 : 0;
	memset(name, 0, (size_t)name_len);
	strncpy(name, stored->m_rgchAchievementName, (size_t)name_len - 1);
	*cur = stored->m_nCurProgress;
	*max = stored->m_nMaxProgress;
	return 1;
}
