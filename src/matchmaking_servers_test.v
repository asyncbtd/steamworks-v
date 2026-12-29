// Copyright 2026 Timofey Brukhanchik
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

module steamworks

fn test_matchmaking_servers_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := request_internet_server_list(480, []ServerListFilter{}) {
		assert false, 'request_internet_server_list should fail before initialize'
	}
	if _ := request_lan_server_list(480) {
		assert false, 'request_lan_server_list should fail before initialize'
	}
	if _ := request_friends_server_list(480, []ServerListFilter{}) {
		assert false, 'request_friends_server_list should fail before initialize'
	}
	if _ := request_favorites_server_list(480, []ServerListFilter{}) {
		assert false, 'request_favorites_server_list should fail before initialize'
	}
	if _ := request_history_server_list(480, []ServerListFilter{}) {
		assert false, 'request_history_server_list should fail before initialize'
	}
	if _ := request_spectator_server_list(480, []ServerListFilter{}) {
		assert false, 'request_spectator_server_list should fail before initialize'
	}
	if _ := release_server_list_request(0) {
		assert false, 'release_server_list_request should fail before initialize'
	}
	if _ := get_server_details(0, 0) {
		assert false, 'get_server_details should fail before initialize'
	}
	if _ := cancel_server_list_query(0) {
		assert false, 'cancel_server_list_query should fail before initialize'
	}
	if _ := refresh_server_list_query(0) {
		assert false, 'refresh_server_list_query should fail before initialize'
	}
	if _ := is_server_list_refreshing(0) {
		assert false, 'is_server_list_refreshing should fail before initialize'
	}
	if _ := get_server_list_count(0) {
		assert false, 'get_server_list_count should fail before initialize'
	}
	if _ := refresh_server_list_server(0, 0) {
		assert false, 'refresh_server_list_server should fail before initialize'
	}
	if _ := ping_server(0, 0) {
		assert false, 'ping_server should fail before initialize'
	}
	if _ := request_server_player_details(0, 0) {
		assert false, 'request_server_player_details should fail before initialize'
	}
	if _ := request_server_rules(0, 0) {
		assert false, 'request_server_rules should fail before initialize'
	}
	if _ := request_server_friends(0, 0) {
		assert false, 'request_server_friends should fail before initialize'
	}
	if _ := cancel_server_query(server_query_invalid) {
		assert false, 'cancel_server_query should fail before initialize'
	}
}
