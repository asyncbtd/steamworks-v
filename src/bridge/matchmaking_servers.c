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

enum {
	steam_server_list_responded = 0,
	steam_server_list_failed = 1,
	steam_server_list_complete = 2,
	steam_server_ping_responded = 0,
	steam_server_ping_failed = 1,
	steam_server_players_player = 0,
	steam_server_players_failed = 1,
	steam_server_players_complete = 2,
	steam_server_rules_rule = 0,
	steam_server_rules_failed = 1,
	steam_server_rules_complete = 2,
	steam_server_friends_friend = 0,
	steam_server_friends_failed = 1,
	steam_server_friends_complete = 2,
	steam_server_query_invalid = -1
};

typedef struct {
	void **vt;
	void *request;
} steam_server_list_response;

typedef struct {
	void **vt;
	int32_t query;
} steam_server_query_response;

typedef struct {
	void *request;
	int32_t kind;
	int32_t server;
	int32_t response;
} steam_queued_server_list_event;

typedef struct {
	int32_t query;
	int32_t kind;
	steam_game_server_item server;
} steam_queued_server_ping_event;

typedef struct {
	int32_t query;
	int32_t kind;
	char *name;
	int32_t score;
	float time_played;
} steam_queued_server_players_event;

typedef struct {
	int32_t query;
	int32_t kind;
	char *rule;
	char *value;
} steam_queued_server_rules_event;

typedef struct {
	int32_t query;
	int32_t kind;
	uint64_t steam_id;
	char *name;
	uint8_t connected;
} steam_queued_server_friends_event;

typedef struct {
	char key[256];
	char value[256];
} steam_matchmaking_filter;

typedef struct {
	int count;
	steam_matchmaking_filter *items;
	void **ptrs;
} steam_matchmaking_filters;

static steam_server_list_response **steam_server_list_live_items;
static int steam_server_list_live_count;
static int steam_server_list_live_cap;

static steam_server_query_response **steam_server_query_live_items;
static int steam_server_query_live_count;
static int steam_server_query_live_cap;

static steam_queued_server_list_event *steam_server_list_queue_items;
static int steam_server_list_queue_count;
static int steam_server_list_queue_cap;
static int steam_server_list_queue_index;

static steam_queued_server_ping_event *steam_server_ping_queue_items;
static int steam_server_ping_queue_count;
static int steam_server_ping_queue_cap;
static int steam_server_ping_queue_index;

static steam_queued_server_players_event *steam_server_players_queue_items;
static int steam_server_players_queue_count;
static int steam_server_players_queue_cap;
static int steam_server_players_queue_index;

static steam_queued_server_rules_event *steam_server_rules_queue_items;
static int steam_server_rules_queue_count;
static int steam_server_rules_queue_cap;
static int steam_server_rules_queue_index;

static steam_queued_server_friends_event *steam_server_friends_queue_items;
static int steam_server_friends_queue_count;
static int steam_server_friends_queue_cap;
static int steam_server_friends_queue_index;

static char *steam_matchmaking_strdup(const char *text) {
	const char *value = text != 0 ? text : "";
	size_t length = strlen(value);
	char *copy = malloc(length + 1);
	if (copy == 0) {
		return 0;
	}
	memcpy(copy, value, length + 1);
	return copy;
}

static void steam_matchmaking_copy_text(char *dst, size_t dst_len, const char *src) {
	memset(dst, 0, dst_len);
	if (src == 0 || dst_len == 0) {
		return;
	}
	strncpy(dst, src, dst_len - 1);
}

static int steam_matchmaking_grow(void **items, int *cap, int count, size_t item_size) {
	if (count < *cap) {
		return 1;
	}
	int next_cap = *cap == 0 ? 8 : *cap * 2;
	void *next_items = realloc(*items, (size_t)next_cap * item_size);
	if (next_items == 0) {
		return 0;
	}
	*items = next_items;
	*cap = next_cap;
	return 1;
}

int steam_game_server_item_parse(const void *item, steam_game_server_item *out) {
	if (item == 0 || out == 0) {
		return 0;
	}
	const uint8_t *data = (const uint8_t *)item;
	memset(out, 0, sizeof(*out));
	memcpy(&out->conn_port, data + 0, sizeof(out->conn_port));
	memcpy(&out->query_port, data + 2, sizeof(out->query_port));
	memcpy(&out->ip, data + 4, sizeof(out->ip));
	memcpy(&out->ping, data + 8, sizeof(out->ping));
	out->had_successful_response = data[12];
	out->do_not_refresh = data[13];
	steam_matchmaking_copy_text(out->game_dir, sizeof(out->game_dir), (const char *)(data + 14));
	steam_matchmaking_copy_text(out->map_name, sizeof(out->map_name), (const char *)(data + 46));
	steam_matchmaking_copy_text(out->game_description, sizeof(out->game_description), (const char *)(data + 78));
	memcpy(&out->app_id, data + 144, sizeof(out->app_id));
	memcpy(&out->players, data + 148, sizeof(out->players));
	memcpy(&out->max_players, data + 152, sizeof(out->max_players));
	memcpy(&out->bot_players, data + 156, sizeof(out->bot_players));
	out->password = data[160];
	out->secure = data[161];
	memcpy(&out->last_played, data + 164, sizeof(out->last_played));
	memcpy(&out->server_version, data + 168, sizeof(out->server_version));
	steam_matchmaking_copy_text(out->name, sizeof(out->name), (const char *)(data + 172));
	steam_matchmaking_copy_text(out->tags, sizeof(out->tags), (const char *)(data + 236));
	memcpy(&out->steam_id, data + 364, sizeof(out->steam_id));
	memcpy(&out->current_friends, data + 372, sizeof(out->current_friends));
	memcpy(&out->total_friends, data + 376, sizeof(out->total_friends));
	return 1;
}

void *steam_matchmaking_filters_new(int count) {
	if (count < 0) {
		return 0;
	}
	steam_matchmaking_filters *filters = calloc(1, sizeof(steam_matchmaking_filters));
	if (filters == 0) {
		return 0;
	}
	filters->count = count;
	if (count == 0) {
		return filters;
	}
	filters->items = calloc((size_t)count, sizeof(steam_matchmaking_filter));
	filters->ptrs = calloc((size_t)count, sizeof(void *));
	if (filters->items == 0 || filters->ptrs == 0) {
		steam_matchmaking_filters_free(filters);
		return 0;
	}
	for (int i = 0; i < count; i++) {
		filters->ptrs[i] = &filters->items[i];
	}
	return filters;
}

void steam_matchmaking_filters_set(void *filters, int index, const char *key, const char *value) {
	steam_matchmaking_filters *parsed = (steam_matchmaking_filters *)filters;
	if (parsed == 0 || index < 0 || index >= parsed->count) {
		return;
	}
	steam_matchmaking_copy_text(parsed->items[index].key, sizeof(parsed->items[index].key), key);
	steam_matchmaking_copy_text(parsed->items[index].value, sizeof(parsed->items[index].value), value);
}

void **steam_matchmaking_filters_ptrs(void *filters) {
	steam_matchmaking_filters *parsed = (steam_matchmaking_filters *)filters;
	if (parsed == 0) {
		return 0;
	}
	return parsed->ptrs;
}

void steam_matchmaking_filters_free(void *filters) {
	steam_matchmaking_filters *parsed = (steam_matchmaking_filters *)filters;
	if (parsed == 0) {
		return;
	}
	free(parsed->items);
	free(parsed->ptrs);
	free(parsed);
}

static void steam_server_list_queue_push(void *request, int32_t kind, int32_t server, int32_t response) {
	if (!steam_matchmaking_grow((void **)&steam_server_list_queue_items, &steam_server_list_queue_cap, steam_server_list_queue_count, sizeof(steam_queued_server_list_event))) {
		return;
	}
	steam_server_list_queue_items[steam_server_list_queue_count++] = (steam_queued_server_list_event){
		.request = request,
		.kind = kind,
		.server = server,
		.response = response,
	};
}

static void steam_server_list_responded_cb(steam_server_list_response *self, void *request, int server) {
	(void)self;
	steam_server_list_queue_push(request, steam_server_list_responded, server, 0);
}

static void steam_server_list_failed_cb(steam_server_list_response *self, void *request, int server) {
	(void)self;
	steam_server_list_queue_push(request, steam_server_list_failed, server, 0);
}

static void steam_server_list_complete_cb(steam_server_list_response *self, void *request, int response) {
	(void)self;
	steam_server_list_queue_push(request, steam_server_list_complete, 0, response);
}

static void *steam_server_list_vt[] = {
	(void *)steam_server_list_responded_cb,
	(void *)steam_server_list_failed_cb,
	(void *)steam_server_list_complete_cb,
};

static void steam_server_ping_queue_push(int32_t query, int32_t kind, const void *server) {
	if (!steam_matchmaking_grow((void **)&steam_server_ping_queue_items, &steam_server_ping_queue_cap, steam_server_ping_queue_count, sizeof(steam_queued_server_ping_event))) {
		return;
	}
	steam_queued_server_ping_event item;
	memset(&item, 0, sizeof(item));
	item.query = query;
	item.kind = kind;
	if (server != 0) {
		steam_game_server_item_parse(server, &item.server);
	}
	steam_server_ping_queue_items[steam_server_ping_queue_count++] = item;
}

static void steam_server_ping_responded_cb(steam_server_query_response *self, void *server) {
	steam_server_ping_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_ping_responded, server);
}

static void steam_server_ping_failed_cb(steam_server_query_response *self) {
	steam_server_ping_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_ping_failed, 0);
}

static void *steam_server_ping_vt[] = {
	(void *)steam_server_ping_responded_cb,
	(void *)steam_server_ping_failed_cb,
};

static void steam_server_players_queue_push(int32_t query, int32_t kind, const char *name, int32_t score, float time_played) {
	if (!steam_matchmaking_grow((void **)&steam_server_players_queue_items, &steam_server_players_queue_cap, steam_server_players_queue_count, sizeof(steam_queued_server_players_event))) {
		return;
	}
	char *copy = 0;
	if (kind == steam_server_players_player) {
		copy = steam_matchmaking_strdup(name);
		if (copy == 0) {
			return;
		}
	}
	steam_server_players_queue_items[steam_server_players_queue_count++] = (steam_queued_server_players_event){
		.query = query,
		.kind = kind,
		.name = copy,
		.score = score,
		.time_played = time_played,
	};
}

static void steam_server_players_add_cb(steam_server_query_response *self, const char *name, int score, float time_played) {
	steam_server_players_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_players_player, name, score, time_played);
}

static void steam_server_players_failed_cb(steam_server_query_response *self) {
	steam_server_players_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_players_failed, 0, 0, 0);
}

static void steam_server_players_complete_cb(steam_server_query_response *self) {
	steam_server_players_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_players_complete, 0, 0, 0);
}

static void *steam_server_players_vt[] = {
	(void *)steam_server_players_add_cb,
	(void *)steam_server_players_failed_cb,
	(void *)steam_server_players_complete_cb,
};

static void steam_server_rules_queue_push(int32_t query, int32_t kind, const char *rule, const char *value) {
	if (!steam_matchmaking_grow((void **)&steam_server_rules_queue_items, &steam_server_rules_queue_cap, steam_server_rules_queue_count, sizeof(steam_queued_server_rules_event))) {
		return;
	}
	char *rule_copy = 0;
	char *value_copy = 0;
	if (kind == steam_server_rules_rule) {
		rule_copy = steam_matchmaking_strdup(rule);
		value_copy = steam_matchmaking_strdup(value);
		if (rule_copy == 0 || value_copy == 0) {
			free(rule_copy);
			free(value_copy);
			return;
		}
	}
	steam_server_rules_queue_items[steam_server_rules_queue_count++] = (steam_queued_server_rules_event){
		.query = query,
		.kind = kind,
		.rule = rule_copy,
		.value = value_copy,
	};
}

static void steam_server_rules_responded_cb(steam_server_query_response *self, const char *rule, const char *value) {
	steam_server_rules_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_rules_rule, rule, value);
}

static void steam_server_rules_failed_cb(steam_server_query_response *self) {
	steam_server_rules_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_rules_failed, 0, 0);
}

static void steam_server_rules_complete_cb(steam_server_query_response *self) {
	steam_server_rules_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_rules_complete, 0, 0);
}

static void *steam_server_rules_vt[] = {
	(void *)steam_server_rules_responded_cb,
	(void *)steam_server_rules_failed_cb,
	(void *)steam_server_rules_complete_cb,
};

static void steam_server_friends_queue_push(int32_t query, int32_t kind, uint64_t steam_id, const char *name, uint8_t connected) {
	if (!steam_matchmaking_grow((void **)&steam_server_friends_queue_items, &steam_server_friends_queue_cap, steam_server_friends_queue_count, sizeof(steam_queued_server_friends_event))) {
		return;
	}
	char *copy = 0;
	if (kind == steam_server_friends_friend) {
		copy = steam_matchmaking_strdup(name);
		if (copy == 0) {
			return;
		}
	}
	steam_server_friends_queue_items[steam_server_friends_queue_count++] = (steam_queued_server_friends_event){
		.query = query,
		.kind = kind,
		.steam_id = steam_id,
		.name = copy,
		.connected = connected,
	};
}

static void steam_server_friends_add_cb(steam_server_query_response *self, uint64_t steam_id, const char *name, uint8_t connected) {
	steam_server_friends_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_friends_friend, steam_id, name, connected);
}

static void steam_server_friends_failed_cb(steam_server_query_response *self) {
	steam_server_friends_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_friends_failed, 0, 0, 0);
}

static void steam_server_friends_complete_cb(steam_server_query_response *self) {
	steam_server_friends_queue_push(self != 0 ? self->query : steam_server_query_invalid, steam_server_friends_complete, 0, 0, 0);
}

static void *steam_server_friends_vt[] = {
	(void *)steam_server_friends_add_cb,
	(void *)steam_server_friends_failed_cb,
	(void *)steam_server_friends_complete_cb,
};

static int steam_server_list_live_add(steam_server_list_response *response) {
	if (!steam_matchmaking_grow((void **)&steam_server_list_live_items, &steam_server_list_live_cap, steam_server_list_live_count, sizeof(steam_server_list_response *))) {
		return 0;
	}
	steam_server_list_live_items[steam_server_list_live_count++] = response;
	return 1;
}

static void steam_server_list_live_remove(steam_server_list_response *response) {
	for (int i = 0; i < steam_server_list_live_count; i++) {
		if (steam_server_list_live_items[i] == response) {
			steam_server_list_live_items[i] = steam_server_list_live_items[steam_server_list_live_count - 1];
			steam_server_list_live_count--;
			return;
		}
	}
}

static int steam_server_query_live_add(steam_server_query_response *response) {
	if (!steam_matchmaking_grow((void **)&steam_server_query_live_items, &steam_server_query_live_cap, steam_server_query_live_count, sizeof(steam_server_query_response *))) {
		return 0;
	}
	steam_server_query_live_items[steam_server_query_live_count++] = response;
	return 1;
}

static void steam_server_query_live_remove(steam_server_query_response *response) {
	for (int i = 0; i < steam_server_query_live_count; i++) {
		if (steam_server_query_live_items[i] == response) {
			steam_server_query_live_items[i] = steam_server_query_live_items[steam_server_query_live_count - 1];
			steam_server_query_live_count--;
			return;
		}
	}
}

void *steam_server_list_response_create(void) {
	steam_server_list_response *response = calloc(1, sizeof(steam_server_list_response));
	if (response == 0) {
		return 0;
	}
	response->vt = steam_server_list_vt;
	if (!steam_server_list_live_add(response)) {
		free(response);
		return 0;
	}
	return response;
}

void steam_server_list_response_bind(void *response, void *request) {
	steam_server_list_response *parsed = (steam_server_list_response *)response;
	if (parsed == 0) {
		return;
	}
	parsed->request = request;
}

void steam_server_list_response_drop(void *response) {
	steam_server_list_response *parsed = (steam_server_list_response *)response;
	if (parsed == 0) {
		return;
	}
	steam_server_list_live_remove(parsed);
	free(parsed);
}

void steam_server_list_response_release_request(void *request) {
	for (int i = 0; i < steam_server_list_live_count; i++) {
		if (steam_server_list_live_items[i]->request == request) {
			steam_server_list_response_drop(steam_server_list_live_items[i]);
			return;
		}
	}
}

void *steam_server_list_take_live(void) {
	if (steam_server_list_live_count == 0) {
		return 0;
	}
	steam_server_list_response *response = steam_server_list_live_items[steam_server_list_live_count - 1];
	void *request = response->request;
	steam_server_list_response_drop(response);
	return request;
}

int steam_server_list_queue_pop(void **request, int32_t *kind, int32_t *server, int32_t *response) {
	if (steam_server_list_queue_index >= steam_server_list_queue_count) {
		free(steam_server_list_queue_items);
		steam_server_list_queue_items = 0;
		steam_server_list_queue_count = 0;
		steam_server_list_queue_cap = 0;
		steam_server_list_queue_index = 0;
		return 0;
	}
	steam_queued_server_list_event item = steam_server_list_queue_items[steam_server_list_queue_index++];
	*request = item.request;
	*kind = item.kind;
	*server = item.server;
	*response = item.response;
	return 1;
}

static void *steam_server_query_response_create(void **vt) {
	steam_server_query_response *response = calloc(1, sizeof(steam_server_query_response));
	if (response == 0) {
		return 0;
	}
	response->vt = vt;
	response->query = steam_server_query_invalid;
	if (!steam_server_query_live_add(response)) {
		free(response);
		return 0;
	}
	return response;
}

void *steam_server_ping_response_create(void) {
	return steam_server_query_response_create(steam_server_ping_vt);
}

void steam_server_ping_response_bind(void *response, int32_t query) {
	steam_server_query_response *parsed = (steam_server_query_response *)response;
	if (parsed == 0) {
		return;
	}
	parsed->query = query;
}

void steam_server_ping_response_drop(void *response) {
	steam_server_query_response *parsed = (steam_server_query_response *)response;
	if (parsed == 0) {
		return;
	}
	steam_server_query_live_remove(parsed);
	free(parsed);
}

void steam_server_query_response_release_query(int32_t query) {
	for (int i = 0; i < steam_server_query_live_count; i++) {
		if (steam_server_query_live_items[i]->query == query) {
			steam_server_ping_response_drop(steam_server_query_live_items[i]);
			return;
		}
	}
}

int32_t steam_server_query_take_live(void) {
	if (steam_server_query_live_count == 0) {
		return steam_server_query_invalid;
	}
	steam_server_query_response *response = steam_server_query_live_items[steam_server_query_live_count - 1];
	int32_t query = response->query;
	steam_server_ping_response_drop(response);
	return query;
}

int steam_server_ping_queue_pop(int32_t *query, int32_t *kind, steam_game_server_item *server) {
	if (steam_server_ping_queue_index >= steam_server_ping_queue_count) {
		free(steam_server_ping_queue_items);
		steam_server_ping_queue_items = 0;
		steam_server_ping_queue_count = 0;
		steam_server_ping_queue_cap = 0;
		steam_server_ping_queue_index = 0;
		return 0;
	}
	steam_queued_server_ping_event item = steam_server_ping_queue_items[steam_server_ping_queue_index++];
	*query = item.query;
	*kind = item.kind;
	*server = item.server;
	return 1;
}

void *steam_server_players_response_create(void) {
	return steam_server_query_response_create(steam_server_players_vt);
}

void steam_server_players_response_bind(void *response, int32_t query) {
	steam_server_ping_response_bind(response, query);
}

void steam_server_players_response_drop(void *response) {
	steam_server_ping_response_drop(response);
}

int steam_server_players_queue_pop(int32_t *query, int32_t *kind, char **name, int32_t *score, float *time_played) {
	if (steam_server_players_queue_index >= steam_server_players_queue_count) {
		for (int i = steam_server_players_queue_index; i < steam_server_players_queue_count; i++) {
			free(steam_server_players_queue_items[i].name);
		}
		free(steam_server_players_queue_items);
		steam_server_players_queue_items = 0;
		steam_server_players_queue_count = 0;
		steam_server_players_queue_cap = 0;
		steam_server_players_queue_index = 0;
		return 0;
	}
	steam_queued_server_players_event item = steam_server_players_queue_items[steam_server_players_queue_index++];
	*query = item.query;
	*kind = item.kind;
	*name = item.name;
	*score = item.score;
	*time_played = item.time_played;
	return 1;
}

void steam_server_players_queue_release(char *name) {
	free(name);
}

void *steam_server_rules_response_create(void) {
	return steam_server_query_response_create(steam_server_rules_vt);
}

void steam_server_rules_response_bind(void *response, int32_t query) {
	steam_server_ping_response_bind(response, query);
}

void steam_server_rules_response_drop(void *response) {
	steam_server_ping_response_drop(response);
}

int steam_server_rules_queue_pop(int32_t *query, int32_t *kind, char **rule, char **value) {
	if (steam_server_rules_queue_index >= steam_server_rules_queue_count) {
		for (int i = steam_server_rules_queue_index; i < steam_server_rules_queue_count; i++) {
			free(steam_server_rules_queue_items[i].rule);
			free(steam_server_rules_queue_items[i].value);
		}
		free(steam_server_rules_queue_items);
		steam_server_rules_queue_items = 0;
		steam_server_rules_queue_count = 0;
		steam_server_rules_queue_cap = 0;
		steam_server_rules_queue_index = 0;
		return 0;
	}
	steam_queued_server_rules_event item = steam_server_rules_queue_items[steam_server_rules_queue_index++];
	*query = item.query;
	*kind = item.kind;
	*rule = item.rule;
	*value = item.value;
	return 1;
}

void steam_server_rules_queue_release(char *rule, char *value) {
	free(rule);
	free(value);
}

void *steam_server_friends_response_create(void) {
	return steam_server_query_response_create(steam_server_friends_vt);
}

void steam_server_friends_response_bind(void *response, int32_t query) {
	steam_server_ping_response_bind(response, query);
}

void steam_server_friends_response_drop(void *response) {
	steam_server_ping_response_drop(response);
}

int steam_server_friends_queue_pop(int32_t *query, int32_t *kind, uint64_t *steam_id, char **name, uint8_t *connected) {
	if (steam_server_friends_queue_index >= steam_server_friends_queue_count) {
		for (int i = steam_server_friends_queue_index; i < steam_server_friends_queue_count; i++) {
			free(steam_server_friends_queue_items[i].name);
		}
		free(steam_server_friends_queue_items);
		steam_server_friends_queue_items = 0;
		steam_server_friends_queue_count = 0;
		steam_server_friends_queue_cap = 0;
		steam_server_friends_queue_index = 0;
		return 0;
	}
	steam_queued_server_friends_event item = steam_server_friends_queue_items[steam_server_friends_queue_index++];
	*query = item.query;
	*kind = item.kind;
	*steam_id = item.steam_id;
	*name = item.name;
	*connected = item.connected;
	return 1;
}

void steam_server_friends_queue_release(char *name) {
	free(name);
}

void steam_matchmaking_servers_reset(void) {
	while (steam_server_list_live_count > 0) {
		steam_server_list_response_drop(steam_server_list_live_items[steam_server_list_live_count - 1]);
	}
	free(steam_server_list_live_items);
	steam_server_list_live_items = 0;
	steam_server_list_live_cap = 0;
	while (steam_server_query_live_count > 0) {
		steam_server_ping_response_drop(steam_server_query_live_items[steam_server_query_live_count - 1]);
	}
	free(steam_server_query_live_items);
	steam_server_query_live_items = 0;
	steam_server_query_live_cap = 0;
	free(steam_server_list_queue_items);
	steam_server_list_queue_items = 0;
	steam_server_list_queue_count = 0;
	steam_server_list_queue_cap = 0;
	steam_server_list_queue_index = 0;
	free(steam_server_ping_queue_items);
	steam_server_ping_queue_items = 0;
	steam_server_ping_queue_count = 0;
	steam_server_ping_queue_cap = 0;
	steam_server_ping_queue_index = 0;
	for (int i = steam_server_players_queue_index; i < steam_server_players_queue_count; i++) {
		free(steam_server_players_queue_items[i].name);
	}
	free(steam_server_players_queue_items);
	steam_server_players_queue_items = 0;
	steam_server_players_queue_count = 0;
	steam_server_players_queue_cap = 0;
	steam_server_players_queue_index = 0;
	for (int i = steam_server_rules_queue_index; i < steam_server_rules_queue_count; i++) {
		free(steam_server_rules_queue_items[i].rule);
		free(steam_server_rules_queue_items[i].value);
	}
	free(steam_server_rules_queue_items);
	steam_server_rules_queue_items = 0;
	steam_server_rules_queue_count = 0;
	steam_server_rules_queue_cap = 0;
	steam_server_rules_queue_index = 0;
	for (int i = steam_server_friends_queue_index; i < steam_server_friends_queue_count; i++) {
		free(steam_server_friends_queue_items[i].name);
	}
	free(steam_server_friends_queue_items);
	steam_server_friends_queue_items = 0;
	steam_server_friends_queue_count = 0;
	steam_server_friends_queue_cap = 0;
	steam_server_friends_queue_index = 0;
}
