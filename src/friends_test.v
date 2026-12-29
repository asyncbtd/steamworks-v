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

fn test_friends_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
	if _ := activate_game_overlay('Friends') {
		assert false, 'activate_game_overlay should fail before initialize'
	}
	if _ := activate_game_overlay_to_user('steamid', 0) {
		assert false, 'activate_game_overlay_to_user should fail before initialize'
	}
	if _ := activate_game_overlay_to_web_page('https://store.steampowered.com', overlay_webpage_default) {
		assert false, 'activate_game_overlay_to_web_page should fail before initialize'
	}
	if _ := activate_game_overlay_to_store(480, overlay_store_none) {
		assert false, 'activate_game_overlay_to_store should fail before initialize'
	}
	if _ := activate_game_overlay_invite_dialog(0) {
		assert false, 'activate_game_overlay_invite_dialog should fail before initialize'
	}
	if _ := activate_game_overlay_remote_play_together_invite_dialog(0) {
		assert false, 'activate_game_overlay_remote_play_together_invite_dialog should fail before initialize'
	}
	if _ := activate_game_overlay_invite_dialog_connect_string('+connect') {
		assert false, 'activate_game_overlay_invite_dialog_connect_string should fail before initialize'
	}
	if _ := get_small_friend_avatar(0) {
		assert false, 'get_small_friend_avatar should fail before initialize'
	}
	if _ := get_medium_friend_avatar(0) {
		assert false, 'get_medium_friend_avatar should fail before initialize'
	}
	if _ := get_large_friend_avatar(0) {
		assert false, 'get_large_friend_avatar should fail before initialize'
	}
	if _ := set_rich_presence('status', 'testing') {
		assert false, 'set_rich_presence should fail before initialize'
	}
	if _ := clear_rich_presence() {
		assert false, 'clear_rich_presence should fail before initialize'
	}
	if _ := get_friend_rich_presence(0, 'status') {
		assert false, 'get_friend_rich_presence should fail before initialize'
	}
	if _ := get_friend_rich_presence_key_count(0) {
		assert false, 'get_friend_rich_presence_key_count should fail before initialize'
	}
	if _ := get_friend_rich_presence_key_by_index(0, 0) {
		assert false, 'get_friend_rich_presence_key_by_index should fail before initialize'
	}
	if _ := request_friend_rich_presence(0) {
		assert false, 'request_friend_rich_presence should fail before initialize'
	}
	if _ := get_friend_relationship(0) {
		assert false, 'get_friend_relationship should fail before initialize'
	}
	if _ := get_friend_game_played(0) {
		assert false, 'get_friend_game_played should fail before initialize'
	}
	if _ := get_friend_persona_name_history(0, 0) {
		assert false, 'get_friend_persona_name_history should fail before initialize'
	}
	if _ := get_friends_group_count() {
		assert false, 'get_friends_group_count should fail before initialize'
	}
	if _ := get_friends_group_id_by_index(0) {
		assert false, 'get_friends_group_id_by_index should fail before initialize'
	}
	if _ := get_friends_group_name(0) {
		assert false, 'get_friends_group_name should fail before initialize'
	}
	if _ := get_friends_group_members_count(0) {
		assert false, 'get_friends_group_members_count should fail before initialize'
	}
	if _ := get_friends_group_members_list(0) {
		assert false, 'get_friends_group_members_list should fail before initialize'
	}
	if _ := get_clan_count() {
		assert false, 'get_clan_count should fail before initialize'
	}
	if _ := get_clan_by_index(0) {
		assert false, 'get_clan_by_index should fail before initialize'
	}
	if _ := get_clan_name(0) {
		assert false, 'get_clan_name should fail before initialize'
	}
	if _ := get_clan_tag(0) {
		assert false, 'get_clan_tag should fail before initialize'
	}
	if _ := get_clan_activity_counts(0) {
		assert false, 'get_clan_activity_counts should fail before initialize'
	}
	if _ := download_clan_activity_counts([u64(0)]) {
		assert false, 'download_clan_activity_counts should fail before initialize'
	}
	if _ := get_friend_count_from_source(0) {
		assert false, 'get_friend_count_from_source should fail before initialize'
	}
	if _ := get_friend_from_source_by_index(0, 0) {
		assert false, 'get_friend_from_source_by_index should fail before initialize'
	}
	if _ := is_user_in_source(0, 0) {
		assert false, 'is_user_in_source should fail before initialize'
	}
	if _ := set_in_game_voice_speaking(0, false) {
		assert false, 'set_in_game_voice_speaking should fail before initialize'
	}
	if _ := set_played_with(0) {
		assert false, 'set_played_with should fail before initialize'
	}
	if _ := request_clan_officer_list(0) {
		assert false, 'request_clan_officer_list should fail before initialize'
	}
	if _ := get_clan_owner(0) {
		assert false, 'get_clan_owner should fail before initialize'
	}
	if _ := get_clan_officer_count(0) {
		assert false, 'get_clan_officer_count should fail before initialize'
	}
	if _ := get_clan_officer_by_index(0, 0) {
		assert false, 'get_clan_officer_by_index should fail before initialize'
	}
	if _ := invite_user_to_game(0, '+connect') {
		assert false, 'invite_user_to_game should fail before initialize'
	}
	if _ := get_coplay_friend_count() {
		assert false, 'get_coplay_friend_count should fail before initialize'
	}
	if _ := get_coplay_friend(0) {
		assert false, 'get_coplay_friend should fail before initialize'
	}
	if _ := get_friend_coplay_time(0) {
		assert false, 'get_friend_coplay_time should fail before initialize'
	}
	if _ := get_friend_coplay_game(0) {
		assert false, 'get_friend_coplay_game should fail before initialize'
	}
	if _ := join_clan_chat_room(0) {
		assert false, 'join_clan_chat_room should fail before initialize'
	}
	if _ := leave_clan_chat_room(0) {
		assert false, 'leave_clan_chat_room should fail before initialize'
	}
	if _ := get_clan_chat_member_count(0) {
		assert false, 'get_clan_chat_member_count should fail before initialize'
	}
	if _ := get_chat_member_by_index(0, 0) {
		assert false, 'get_chat_member_by_index should fail before initialize'
	}
	if _ := send_clan_chat_message(0, 'hello') {
		assert false, 'send_clan_chat_message should fail before initialize'
	}
	if _ := get_clan_chat_message(0, 0) {
		assert false, 'get_clan_chat_message should fail before initialize'
	}
	if _ := is_clan_chat_admin(0, 0) {
		assert false, 'is_clan_chat_admin should fail before initialize'
	}
	if _ := is_clan_chat_window_open_in_steam(0) {
		assert false, 'is_clan_chat_window_open_in_steam should fail before initialize'
	}
	if _ := open_clan_chat_window_in_steam(0) {
		assert false, 'open_clan_chat_window_in_steam should fail before initialize'
	}
	if _ := close_clan_chat_window_in_steam(0) {
		assert false, 'close_clan_chat_window_in_steam should fail before initialize'
	}
	if _ := set_listen_for_friends_messages(false) {
		assert false, 'set_listen_for_friends_messages should fail before initialize'
	}
	if _ := reply_to_friend_message(0, 'hello') {
		assert false, 'reply_to_friend_message should fail before initialize'
	}
	if _ := get_friend_message(0, 0) {
		assert false, 'get_friend_message should fail before initialize'
	}
	if _ := get_follower_count(0) {
		assert false, 'get_follower_count should fail before initialize'
	}
	if _ := is_following(0) {
		assert false, 'is_following should fail before initialize'
	}
	if _ := enumerate_following_list(0) {
		assert false, 'enumerate_following_list should fail before initialize'
	}
	if _ := is_clan_public(0) {
		assert false, 'is_clan_public should fail before initialize'
	}
	if _ := is_clan_official_game_group(0) {
		assert false, 'is_clan_official_game_group should fail before initialize'
	}
	if _ := get_num_chats_with_unread_priority_messages() {
		assert false, 'get_num_chats_with_unread_priority_messages should fail before initialize'
	}
	if _ := register_protocol_in_overlay_browser('steamworks') {
		assert false, 'register_protocol_in_overlay_browser should fail before initialize'
	}
	if _ := request_equipped_profile_items(0) {
		assert false, 'request_equipped_profile_items should fail before initialize'
	}
	if _ := has_equipped_profile_item(0, profile_item_avatar_frame) {
		assert false, 'has_equipped_profile_item should fail before initialize'
	}
	if _ := get_profile_item_property_string(0, profile_item_avatar_frame, profile_item_image_small) {
		assert false, 'get_profile_item_property_string should fail before initialize'
	}
	if _ := get_profile_item_property_uint(0, profile_item_avatar_frame, profile_item_app_id) {
		assert false, 'get_profile_item_property_uint should fail before initialize'
	}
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

fn test_game_overlay_activated_parses_payload() {
	mut data := []u8{len: 12}
	app_id := u32(480)
	overlay_pid := u32(42)
	unsafe {
		data[0] = 1
		data[1] = 1
		*(&u32(u64(data.data) + 4)) = app_id
		*(&u32(u64(data.data) + 8)) = overlay_pid
	}
	callback := Callback{
		id:   callback_game_overlay_activated
		data: data
	}
	parsed := callback.game_overlay_activated() or {
		assert false, 'game_overlay_activated should parse a 12-byte payload'
		return
	}
	assert parsed.active
	assert parsed.user_initiated
	assert parsed.app_id == app_id
	assert parsed.overlay_pid == overlay_pid
}

fn test_avatar_image_loaded_parses_payload() {
	mut data := []u8{len: 20}
	steam_id := u64(76561198409417758)
	image := i32(7)
	width := i32(184)
	height := i32(184)
	unsafe {
		*(&u64(data.data)) = steam_id
		*(&i32(u64(data.data) + 8)) = image
		*(&i32(u64(data.data) + 12)) = width
		*(&i32(u64(data.data) + 16)) = height
	}
	callback := Callback{
		id:   callback_avatar_image_loaded
		data: data
	}
	parsed := callback.avatar_image_loaded() or {
		assert false, 'avatar_image_loaded should parse a 20-byte payload'
		return
	}
	assert parsed.steam_id == steam_id
	assert parsed.image == image
	assert parsed.width == width
	assert parsed.height == height
}

fn test_friends_enumerate_following_list_parses_payload() {
	mut data := []u8{len: 412}
	steam_id := u64(76561198409417758)
	unsafe {
		*(&i32(data.data)) = 1
		*(&u64(u64(data.data) + 4)) = steam_id
		*(&i32(u64(data.data) + 404)) = 1
		*(&i32(u64(data.data) + 408)) = 1
	}
	callback := Callback{
		id:   callback_friends_enumerate_following_list
		data: data
	}
	parsed := callback.friends_enumerate_following_list() or {
		assert false, 'friends_enumerate_following_list should parse a 412-byte payload'
		return
	}
	assert parsed.steam_ids == [steam_id]
	assert parsed.results_returned == 1
	assert parsed.total_result_count == 1
}
