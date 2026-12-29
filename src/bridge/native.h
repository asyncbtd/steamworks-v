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
void steam_encrypted_ticket_set_handle(void *handle);
void *steam_encrypted_ticket_handle(void);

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

#pragma pack(push, 1)
typedef struct {
	uint32_t ip;
	uint16_t conn_port;
	uint16_t query_port;
	int32_t ping;
	uint8_t had_successful_response;
	uint8_t do_not_refresh;
	char game_dir[32];
	char map_name[32];
	char game_description[64];
	uint32_t app_id;
	int32_t players;
	int32_t max_players;
	int32_t bot_players;
	uint8_t password;
	uint8_t secure;
	uint32_t last_played;
	int32_t server_version;
	char name[64];
	char tags[128];
	uint64_t steam_id;
	int32_t current_friends;
	int32_t total_friends;
} steam_game_server_item;
#pragma pack(pop)

int steam_game_server_item_parse(const void *item, steam_game_server_item *out);

void *steam_matchmaking_filters_new(int count);
void steam_matchmaking_filters_set(void *filters, int index, const char *key, const char *value);
void **steam_matchmaking_filters_ptrs(void *filters);
void steam_matchmaking_filters_free(void *filters);

void *steam_server_list_response_create(void);
void steam_server_list_response_bind(void *response, void *request);
void steam_server_list_response_drop(void *response);
void steam_server_list_response_release_request(void *request);
void *steam_server_list_take_live(void);
int steam_server_list_queue_pop(void **request, int32_t *kind, int32_t *server, int32_t *response);

void *steam_server_ping_response_create(void);
void steam_server_ping_response_bind(void *response, int32_t query);
void steam_server_ping_response_drop(void *response);
void steam_server_query_response_release_query(int32_t query);
int32_t steam_server_query_take_live(void);
int steam_server_ping_queue_pop(int32_t *query, int32_t *kind, steam_game_server_item *server);

void *steam_server_players_response_create(void);
void steam_server_players_response_bind(void *response, int32_t query);
void steam_server_players_response_drop(void *response);
int steam_server_players_queue_pop(int32_t *query, int32_t *kind, char **name, int32_t *score, float *time_played);
void steam_server_players_queue_release(char *name);

void *steam_server_rules_response_create(void);
void steam_server_rules_response_bind(void *response, int32_t query);
void steam_server_rules_response_drop(void *response);
int steam_server_rules_queue_pop(int32_t *query, int32_t *kind, char **rule, char **value);
void steam_server_rules_queue_release(char *rule, char *value);

void *steam_server_friends_response_create(void);
void steam_server_friends_response_bind(void *response, int32_t query);
void steam_server_friends_response_drop(void *response);
int steam_server_friends_queue_pop(int32_t *query, int32_t *kind, uint64_t *steam_id, char **name, uint8_t *connected);
void steam_server_friends_queue_release(char *name);

void steam_matchmaking_servers_reset(void);

const char *steam_game_server_interface_versions(void);
void steam_ip_address_set_ipv4(void *addr, uint32_t ip);
void steam_ip_address_get(const void *addr, uint32_t *ipv4, uint8_t *ipv6, int32_t *kind);
void steam_game_server_get_public_ip(void *fn, void *self, uint32_t *ipv4, uint8_t *ipv6, int32_t *kind);
void steam_client_set_local_ip_binding(void *fn, void *self, uint32_t ipv4, const uint8_t *ipv6, int32_t kind, uint16_t port);

uint32_t steam_app_ticket_get_ownership_data(void *iface, uint32_t app_id, void *buffer, uint32_t buffer_len, uint32_t *app_id_offset, uint32_t *steam_id_offset, uint32_t *signature_offset, uint32_t *signature_len);

#endif
