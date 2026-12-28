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

fn test_user_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := get_user_id() {
		assert false, 'get_user_id should fail before initialize'
	}
	if _ := get_persona_name() {
		assert false, 'get_persona_name should fail before initialize'
	}
	if _ := get_app_id() {
		assert false, 'get_app_id should fail before initialize'
	}
	if _ := is_overlay_enabled() {
		assert false, 'is_overlay_enabled should fail before initialize'
	}
	if _ := get_ip_country() {
		assert false, 'get_ip_country should fail before initialize'
	}
	if _ := get_ui_language() {
		assert false, 'get_ui_language should fail before initialize'
	}
	if _ := get_server_real_time() {
		assert false, 'get_server_real_time should fail before initialize'
	}
	if _ := is_subscribed() {
		assert false, 'is_subscribed should fail before initialize'
	}
	if _ := is_subscribed_app(480) {
		assert false, 'is_subscribed_app should fail before initialize'
	}
	if _ := is_dlc_installed(481) {
		assert false, 'is_dlc_installed should fail before initialize'
	}
	if _ := get_current_game_language() {
		assert false, 'get_current_game_language should fail before initialize'
	}
	if _ := get_available_game_languages() {
		assert false, 'get_available_game_languages should fail before initialize'
	}
	if _ := get_app_owner() {
		assert false, 'get_app_owner should fail before initialize'
	}
	if _ := get_dlc_count() {
		assert false, 'get_dlc_count should fail before initialize'
	}
	if _ := is_logged_on() {
		assert false, 'is_logged_on should fail before initialize'
	}
	if _ := get_player_steam_level() {
		assert false, 'get_player_steam_level should fail before initialize'
	}
	if _ := is_behind_nat() {
		assert false, 'is_behind_nat should fail before initialize'
	}
	if _ := is_phone_verified() {
		assert false, 'is_phone_verified should fail before initialize'
	}
	if _ := is_two_factor_enabled() {
		assert false, 'is_two_factor_enabled should fail before initialize'
	}
	if _ := get_user_data_folder() {
		assert false, 'get_user_data_folder should fail before initialize'
	}
	if _ := get_persona_state() {
		assert false, 'get_persona_state should fail before initialize'
	}
	if _ := get_friend_count(friend_flag_immediate) {
		assert false, 'get_friend_count should fail before initialize'
	}
	if _ := get_friend_by_index(0, friend_flag_immediate) {
		assert false, 'get_friend_by_index should fail before initialize'
	}
	if _ := get_friend_persona_name(0) {
		assert false, 'get_friend_persona_name should fail before initialize'
	}
	if _ := get_friend_persona_state(0) {
		assert false, 'get_friend_persona_state should fail before initialize'
	}
	if _ := get_friend_steam_level(0) {
		assert false, 'get_friend_steam_level should fail before initialize'
	}
	if _ := has_friend(0, friend_flag_immediate) {
		assert false, 'has_friend should fail before initialize'
	}
	if _ := request_user_information(0, true) {
		assert false, 'request_user_information should fail before initialize'
	}
	if _ := get_stat_int('NumWins') {
		assert false, 'get_stat_int should fail before initialize'
	}
	if _ := get_stat_float('FeetTraveled') {
		assert false, 'get_stat_float should fail before initialize'
	}
	if _ := set_stat_int('NumWins', 0) {
		assert false, 'set_stat_int should fail before initialize'
	}
	if _ := set_stat_float('FeetTraveled', 0) {
		assert false, 'set_stat_float should fail before initialize'
	}
	if _ := store_stats() {
		assert false, 'store_stats should fail before initialize'
	}
	if _ := get_achievement('ACH_WIN_ONE_GAME') {
		assert false, 'get_achievement should fail before initialize'
	}
	if _ := set_achievement('ACH_WIN_ONE_GAME') {
		assert false, 'set_achievement should fail before initialize'
	}
	if _ := clear_achievement('ACH_WIN_ONE_GAME') {
		assert false, 'clear_achievement should fail before initialize'
	}
	if _ := get_achievement_unlock_time('ACH_WIN_ONE_GAME') {
		assert false, 'get_achievement_unlock_time should fail before initialize'
	}
	if _ := get_achievement_display_attribute('ACH_WIN_ONE_GAME', 'name') {
		assert false, 'get_achievement_display_attribute should fail before initialize'
	}
	if _ := indicate_achievement_progress('ACH_WIN_ONE_GAME', 0, 1) {
		assert false, 'indicate_achievement_progress should fail before initialize'
	}
	if _ := get_achievement_count() {
		assert false, 'get_achievement_count should fail before initialize'
	}
	if _ := get_achievement_name(0) {
		assert false, 'get_achievement_name should fail before initialize'
	}
	if _ := write_cloud_file('save.dat', []u8{}) {
		assert false, 'write_cloud_file should fail before initialize'
	}
	if _ := read_cloud_file('save.dat') {
		assert false, 'read_cloud_file should fail before initialize'
	}
	if _ := cloud_file_exists('save.dat') {
		assert false, 'cloud_file_exists should fail before initialize'
	}
	if _ := cloud_file_persisted('save.dat') {
		assert false, 'cloud_file_persisted should fail before initialize'
	}
	if _ := delete_cloud_file('save.dat') {
		assert false, 'delete_cloud_file should fail before initialize'
	}
	if _ := forget_cloud_file('save.dat') {
		assert false, 'forget_cloud_file should fail before initialize'
	}
	if _ := get_cloud_file_size('save.dat') {
		assert false, 'get_cloud_file_size should fail before initialize'
	}
	if _ := get_cloud_file_timestamp('save.dat') {
		assert false, 'get_cloud_file_timestamp should fail before initialize'
	}
	if _ := get_cloud_file_sync_platforms('save.dat') {
		assert false, 'get_cloud_file_sync_platforms should fail before initialize'
	}
	if _ := set_cloud_file_sync_platforms('save.dat', 0xffffffff) {
		assert false, 'set_cloud_file_sync_platforms should fail before initialize'
	}
	if _ := get_cloud_file_count() {
		assert false, 'get_cloud_file_count should fail before initialize'
	}
	if _ := get_cloud_file(0) {
		assert false, 'get_cloud_file should fail before initialize'
	}
	if _ := get_cloud_quota() {
		assert false, 'get_cloud_quota should fail before initialize'
	}
	if _ := is_cloud_enabled_for_account() {
		assert false, 'is_cloud_enabled_for_account should fail before initialize'
	}
	if _ := is_cloud_enabled_for_app() {
		assert false, 'is_cloud_enabled_for_app should fail before initialize'
	}
	if _ := set_cloud_enabled_for_app(true) {
		assert false, 'set_cloud_enabled_for_app should fail before initialize'
	}
	if _ := begin_cloud_write_batch() {
		assert false, 'begin_cloud_write_batch should fail before initialize'
	}
	if _ := end_cloud_write_batch() {
		assert false, 'end_cloud_write_batch should fail before initialize'
	}
	if _ := get_favorite_game_count() {
		assert false, 'get_favorite_game_count should fail before initialize'
	}
	if _ := get_favorite_game(0) {
		assert false, 'get_favorite_game should fail before initialize'
	}
	if _ := add_favorite_game(480, 0, 0, 0, favorite_flag_favorite, 0) {
		assert false, 'add_favorite_game should fail before initialize'
	}
	if _ := remove_favorite_game(480, 0, 0, 0, favorite_flag_favorite) {
		assert false, 'remove_favorite_game should fail before initialize'
	}
	if _ := request_lobby_list() {
		assert false, 'request_lobby_list should fail before initialize'
	}
	if _ := add_lobby_list_string_filter('name', 'test', lobby_comparison_equal) {
		assert false, 'add_lobby_list_string_filter should fail before initialize'
	}
	if _ := add_lobby_list_numerical_filter('score', 0, lobby_comparison_equal) {
		assert false, 'add_lobby_list_numerical_filter should fail before initialize'
	}
	if _ := add_lobby_list_near_value_filter('score', 0) {
		assert false, 'add_lobby_list_near_value_filter should fail before initialize'
	}
	if _ := add_lobby_list_slots_available_filter(1) {
		assert false, 'add_lobby_list_slots_available_filter should fail before initialize'
	}
	if _ := add_lobby_list_distance_filter(lobby_distance_worldwide) {
		assert false, 'add_lobby_list_distance_filter should fail before initialize'
	}
	if _ := add_lobby_list_result_count_filter(10) {
		assert false, 'add_lobby_list_result_count_filter should fail before initialize'
	}
	if _ := add_lobby_list_compatible_members_filter(0) {
		assert false, 'add_lobby_list_compatible_members_filter should fail before initialize'
	}
	if _ := get_lobby_by_index(0) {
		assert false, 'get_lobby_by_index should fail before initialize'
	}
	if _ := create_lobby(lobby_type_private, 2) {
		assert false, 'create_lobby should fail before initialize'
	}
	if _ := join_lobby(0) {
		assert false, 'join_lobby should fail before initialize'
	}
	if _ := leave_lobby(0) {
		assert false, 'leave_lobby should fail before initialize'
	}
	if _ := invite_user_to_lobby(0, 0) {
		assert false, 'invite_user_to_lobby should fail before initialize'
	}
	if _ := get_lobby_member_count(0) {
		assert false, 'get_lobby_member_count should fail before initialize'
	}
	if _ := get_lobby_member_by_index(0, 0) {
		assert false, 'get_lobby_member_by_index should fail before initialize'
	}
	if _ := get_lobby_data(0, 'name') {
		assert false, 'get_lobby_data should fail before initialize'
	}
	if _ := set_lobby_data(0, 'name', 'test') {
		assert false, 'set_lobby_data should fail before initialize'
	}
	if _ := get_lobby_data_count(0) {
		assert false, 'get_lobby_data_count should fail before initialize'
	}
	if _ := get_lobby_data_by_index(0, 0) {
		assert false, 'get_lobby_data_by_index should fail before initialize'
	}
	if _ := delete_lobby_data(0, 'name') {
		assert false, 'delete_lobby_data should fail before initialize'
	}
	if _ := get_lobby_member_data(0, 0, 'name') {
		assert false, 'get_lobby_member_data should fail before initialize'
	}
	if _ := set_lobby_member_data(0, 'name', 'test') {
		assert false, 'set_lobby_member_data should fail before initialize'
	}
	if _ := send_lobby_chat_msg(0, []u8{}) {
		assert false, 'send_lobby_chat_msg should fail before initialize'
	}
	if _ := get_lobby_chat_entry(0, 0) {
		assert false, 'get_lobby_chat_entry should fail before initialize'
	}
	if _ := request_lobby_data(0) {
		assert false, 'request_lobby_data should fail before initialize'
	}
	if _ := set_lobby_game_server(0, 0, 0, 0) {
		assert false, 'set_lobby_game_server should fail before initialize'
	}
	if _ := get_lobby_game_server(0) {
		assert false, 'get_lobby_game_server should fail before initialize'
	}
	if _ := set_lobby_member_limit(0, 2) {
		assert false, 'set_lobby_member_limit should fail before initialize'
	}
	if _ := get_lobby_member_limit(0) {
		assert false, 'get_lobby_member_limit should fail before initialize'
	}
	if _ := set_lobby_type(0, lobby_type_private) {
		assert false, 'set_lobby_type should fail before initialize'
	}
	if _ := set_lobby_joinable(0, true) {
		assert false, 'set_lobby_joinable should fail before initialize'
	}
	if _ := get_lobby_owner(0) {
		assert false, 'get_lobby_owner should fail before initialize'
	}
	if _ := set_lobby_owner(0, 0) {
		assert false, 'set_lobby_owner should fail before initialize'
	}
	if _ := set_linked_lobby(0, 0) {
		assert false, 'set_linked_lobby should fail before initialize'
	}
	run_callbacks()
	if _ := next_callback() {
		assert false, 'next_callback should be empty before initialize'
	}
	shutdown()
}

fn test_persona_state_change_parses_payload() {
	mut data := []u8{len: 12}
	steam_id := u64(76561197993503090)
	change_flags := i32(0x0001)
	unsafe {
		*(&u64(data.data)) = steam_id
		*(&i32(u64(data.data) + 8)) = change_flags
	}
	callback := Callback{
		id:   callback_persona_state_change
		data: data
	}
	parsed := callback.persona_state_change() or {
		assert false, 'persona_state_change should parse a 12-byte payload'
		return
	}
	assert parsed.steam_id == steam_id
	assert parsed.change_flags == change_flags
}

fn test_lobby_created_parses_payload() {
	mut data := []u8{len: 12}
	result := u32(1)
	lobby_id := u64(109775240917558369)
	unsafe {
		*(&u32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = lobby_id
	}
	callback := Callback{
		id:   callback_lobby_created
		data: data
	}
	parsed := callback.lobby_created() or {
		assert false, 'lobby_created should parse a 12-byte payload'
		return
	}
	assert parsed.result == i32(result)
	assert parsed.lobby_id == lobby_id
}

fn test_initialize_without_steam_returns_error() {
	if is_running() {
		return
	}
	initialize() or {
		assert err.msg().len > 0
		return
	}
	assert false, 'initialize should fail when Steam is not running'
}
