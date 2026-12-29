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

fn test_matchmaking_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
