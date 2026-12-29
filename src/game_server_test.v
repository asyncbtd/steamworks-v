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

fn test_game_server_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := get_game_server_pipe() {
		assert false, 'get_game_server_pipe should fail before initialize'
	}
	if _ := get_game_server_user() {
		assert false, 'get_game_server_user should fail before initialize'
	}
	if _ := get_game_server_steam_id() {
		assert false, 'get_game_server_steam_id should fail before initialize'
	}
	if _ := set_game_server_product('steamworks-v') {
		assert false, 'set_game_server_product should fail before initialize'
	}
	if _ := set_game_server_description('steamworks-v') {
		assert false, 'set_game_server_description should fail before initialize'
	}
	if _ := set_game_server_mod_dir('steamworks-v') {
		assert false, 'set_game_server_mod_dir should fail before initialize'
	}
	if _ := set_game_server_dedicated(true) {
		assert false, 'set_game_server_dedicated should fail before initialize'
	}
	if _ := log_on_game_server('token') {
		assert false, 'log_on_game_server should fail before initialize'
	}
	if _ := log_on_game_server_anonymous() {
		assert false, 'log_on_game_server_anonymous should fail before initialize'
	}
	if _ := log_off_game_server() {
		assert false, 'log_off_game_server should fail before initialize'
	}
	if _ := is_game_server_logged_on() {
		assert false, 'is_game_server_logged_on should fail before initialize'
	}
	if _ := is_game_server_vac_secure() {
		assert false, 'is_game_server_vac_secure should fail before initialize'
	}
	if _ := get_game_server_id() {
		assert false, 'get_game_server_id should fail before initialize'
	}
	if _ := was_game_server_restart_requested() {
		assert false, 'was_game_server_restart_requested should fail before initialize'
	}
	if _ := set_game_server_max_player_count(8) {
		assert false, 'set_game_server_max_player_count should fail before initialize'
	}
	if _ := set_game_server_bot_player_count(0) {
		assert false, 'set_game_server_bot_player_count should fail before initialize'
	}
	if _ := set_game_server_name('steamworks-v') {
		assert false, 'set_game_server_name should fail before initialize'
	}
	if _ := set_game_server_map_name('test') {
		assert false, 'set_game_server_map_name should fail before initialize'
	}
	if _ := set_game_server_password_protected(false) {
		assert false, 'set_game_server_password_protected should fail before initialize'
	}
	if _ := set_game_server_spectator_port(0) {
		assert false, 'set_game_server_spectator_port should fail before initialize'
	}
	if _ := set_game_server_spectator_name('steamworks-v') {
		assert false, 'set_game_server_spectator_name should fail before initialize'
	}
	if _ := clear_game_server_key_values() {
		assert false, 'clear_game_server_key_values should fail before initialize'
	}
	if _ := set_game_server_key_value('key', 'value') {
		assert false, 'set_game_server_key_value should fail before initialize'
	}
	if _ := set_game_server_tags('tags') {
		assert false, 'set_game_server_tags should fail before initialize'
	}
	if _ := set_game_server_data('data') {
		assert false, 'set_game_server_data should fail before initialize'
	}
	if _ := set_game_server_region('world') {
		assert false, 'set_game_server_region should fail before initialize'
	}
	if _ := set_game_server_advertise_active(false) {
		assert false, 'set_game_server_advertise_active should fail before initialize'
	}
	if _ := get_game_server_auth_session_ticket() {
		assert false, 'get_game_server_auth_session_ticket should fail before initialize'
	}
	if _ := begin_game_server_auth_session([]u8{}, 0) {
		assert false, 'begin_game_server_auth_session should fail before initialize'
	}
	if _ := end_game_server_auth_session(0) {
		assert false, 'end_game_server_auth_session should fail before initialize'
	}
	if _ := cancel_game_server_auth_ticket(0) {
		assert false, 'cancel_game_server_auth_ticket should fail before initialize'
	}
	if _ := game_server_user_has_license_for_app(0, 480) {
		assert false, 'game_server_user_has_license_for_app should fail before initialize'
	}
	if _ := request_game_server_user_group_status(0, 0) {
		assert false, 'request_game_server_user_group_status should fail before initialize'
	}
	if _ := get_game_server_public_ip() {
		assert false, 'get_game_server_public_ip should fail before initialize'
	}
	if _ := handle_game_server_incoming_packet([]u8{}, 0, 0) {
		assert false, 'handle_game_server_incoming_packet should fail before initialize'
	}
	if _ := get_game_server_outgoing_packet() {
		assert false, 'get_game_server_outgoing_packet should fail before initialize'
	}
	if _ := associate_game_server_with_clan(0) {
		assert false, 'associate_game_server_with_clan should fail before initialize'
	}
	if _ := compute_game_server_new_player_compatibility(0) {
		assert false, 'compute_game_server_new_player_compatibility should fail before initialize'
	}
	if _ := create_game_server_unauthenticated_user() {
		assert false, 'create_game_server_unauthenticated_user should fail before initialize'
	}
	if _ := update_game_server_user_data(0, 'player', 0) {
		assert false, 'update_game_server_user_data should fail before initialize'
	}
}

fn test_initialize_game_server_without_steam_returns_error() {
	if is_running() {
		return
	}
	initialize_game_server(0, 27065, 27066, server_mode_no_authentication, '1.0.0.0') or {
		assert err.msg().len > 0
		return
	}
	assert false, 'initialize_game_server should fail when Steam is not running'
}
