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

fn test_client_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := get_steam_pipe() {
		assert false, 'get_steam_pipe should fail before initialize'
	}
	if _ := get_steam_user_handle() {
		assert false, 'get_steam_user_handle should fail before initialize'
	}
	if _ := create_steam_pipe() {
		assert false, 'create_steam_pipe should fail before initialize'
	}
	if _ := release_steam_pipe(0) {
		assert false, 'release_steam_pipe should fail before initialize'
	}
	if _ := connect_to_global_user(0) {
		assert false, 'connect_to_global_user should fail before initialize'
	}
	if _ := create_local_user(account_type_anon_game_server) {
		assert false, 'create_local_user should fail before initialize'
	}
	if _ := release_user(0, 0) {
		assert false, 'release_user should fail before initialize'
	}
	if _ := get_client_steam_user(0, 0, '') {
		assert false, 'get_client_steam_user should fail before initialize'
	}
	if _ := get_client_game_server(0, 0, '') {
		assert false, 'get_client_game_server should fail before initialize'
	}
	if _ := set_local_ip_binding(SteamIPAddress{}, 0) {
		assert false, 'set_local_ip_binding should fail before initialize'
	}
	if _ := get_client_steam_friends(0, 0, '') {
		assert false, 'get_client_steam_friends should fail before initialize'
	}
	if _ := get_client_steam_utils(0, '') {
		assert false, 'get_client_steam_utils should fail before initialize'
	}
	if _ := get_client_steam_matchmaking(0, 0, '') {
		assert false, 'get_client_steam_matchmaking should fail before initialize'
	}
	if _ := get_client_steam_matchmaking_servers(0, 0, '') {
		assert false, 'get_client_steam_matchmaking_servers should fail before initialize'
	}
	if _ := get_client_generic_interface(0, 0, steam_user_interface_version) {
		assert false, 'get_client_generic_interface should fail before initialize'
	}
	if _ := get_client_steam_user_stats(0, 0, '') {
		assert false, 'get_client_steam_user_stats should fail before initialize'
	}
	if _ := get_client_game_server_stats(0, 0, '') {
		assert false, 'get_client_game_server_stats should fail before initialize'
	}
	if _ := get_client_steam_apps(0, 0, '') {
		assert false, 'get_client_steam_apps should fail before initialize'
	}
	if _ := get_client_steam_networking(0, 0, '') {
		assert false, 'get_client_steam_networking should fail before initialize'
	}
	if _ := get_client_remote_storage(0, 0, '') {
		assert false, 'get_client_remote_storage should fail before initialize'
	}
	if _ := get_client_screenshots(0, 0, '') {
		assert false, 'get_client_screenshots should fail before initialize'
	}
	if _ := get_client_ipc_call_count() {
		assert false, 'get_client_ipc_call_count should fail before initialize'
	}
	if _ := set_client_warning_message_hook() {
		assert false, 'set_client_warning_message_hook should fail before initialize'
	}
	if _ := shutdown_if_all_pipes_closed() {
		assert false, 'shutdown_if_all_pipes_closed should fail before initialize'
	}
	if _ := get_client_http(0, 0, '') {
		assert false, 'get_client_http should fail before initialize'
	}
	if _ := get_client_controller(0, 0, '') {
		assert false, 'get_client_controller should fail before initialize'
	}
	if _ := get_client_ugc(0, 0, '') {
		assert false, 'get_client_ugc should fail before initialize'
	}
	if _ := get_client_music(0, 0, '') {
		assert false, 'get_client_music should fail before initialize'
	}
	if _ := get_client_html_surface(0, 0, '') {
		assert false, 'get_client_html_surface should fail before initialize'
	}
	if _ := get_client_inventory(0, 0, '') {
		assert false, 'get_client_inventory should fail before initialize'
	}
	if _ := get_client_video(0, 0, '') {
		assert false, 'get_client_video should fail before initialize'
	}
	if _ := get_client_parental_settings(0, 0, '') {
		assert false, 'get_client_parental_settings should fail before initialize'
	}
	if _ := get_client_input(0, 0, '') {
		assert false, 'get_client_input should fail before initialize'
	}
	if _ := get_client_parties(0, 0, '') {
		assert false, 'get_client_parties should fail before initialize'
	}
	if _ := get_client_remote_play(0, 0, '') {
		assert false, 'get_client_remote_play should fail before initialize'
	}
}
