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
	if _ := is_low_violence() {
		assert false, 'is_low_violence should fail before initialize'
	}
	if _ := is_vac_banned() {
		assert false, 'is_vac_banned should fail before initialize'
	}
	if _ := get_earliest_purchase_unix_time(480) {
		assert false, 'get_earliest_purchase_unix_time should fail before initialize'
	}
	if _ := is_subscribed_from_free_weekend() {
		assert false, 'is_subscribed_from_free_weekend should fail before initialize'
	}
	if _ := get_dlc_data(0) {
		assert false, 'get_dlc_data should fail before initialize'
	}
	if _ := install_dlc(481) {
		assert false, 'install_dlc should fail before initialize'
	}
	if _ := uninstall_dlc(481) {
		assert false, 'uninstall_dlc should fail before initialize'
	}
	if _ := request_app_proof_of_purchase_key(480) {
		assert false, 'request_app_proof_of_purchase_key should fail before initialize'
	}
	if _ := get_current_beta_name() {
		assert false, 'get_current_beta_name should fail before initialize'
	}
	if _ := mark_content_corrupt(true) {
		assert false, 'mark_content_corrupt should fail before initialize'
	}
	if _ := get_installed_depots(480) {
		assert false, 'get_installed_depots should fail before initialize'
	}
	if _ := get_app_install_dir(480) {
		assert false, 'get_app_install_dir should fail before initialize'
	}
	if _ := is_app_installed(480) {
		assert false, 'is_app_installed should fail before initialize'
	}
	if _ := get_launch_query_param('param1') {
		assert false, 'get_launch_query_param should fail before initialize'
	}
	if _ := get_dlc_download_progress(481) {
		assert false, 'get_dlc_download_progress should fail before initialize'
	}
	if _ := get_app_build_id() {
		assert false, 'get_app_build_id should fail before initialize'
	}
	if _ := get_file_details('steam_appid.txt') {
		assert false, 'get_file_details should fail before initialize'
	}
	if _ := get_launch_command_line() {
		assert false, 'get_launch_command_line should fail before initialize'
	}
	if _ := is_subscribed_from_family_sharing() {
		assert false, 'is_subscribed_from_family_sharing should fail before initialize'
	}
	if _ := get_timed_trial() {
		assert false, 'get_timed_trial should fail before initialize'
	}
	if _ := set_dlc_context(0) {
		assert false, 'set_dlc_context should fail before initialize'
	}
	if _ := get_beta_count() {
		assert false, 'get_beta_count should fail before initialize'
	}
	if _ := get_beta_info(0) {
		assert false, 'get_beta_info should fail before initialize'
	}
	if _ := set_active_beta('public') {
		assert false, 'set_active_beta should fail before initialize'
	}
	if _ := set_game_performance_setting(game_performance_not_set) {
		assert false, 'set_game_performance_setting should fail before initialize'
	}
	if _ := set_game_render_resolution(640, 480) {
		assert false, 'set_game_render_resolution should fail before initialize'
	}
	if _ := write_screenshot([]u8{}, 1, 1) {
		assert false, 'write_screenshot should fail before initialize'
	}
	if _ := add_screenshot_to_library('shot.jpg', '', 1, 1) {
		assert false, 'add_screenshot_to_library should fail before initialize'
	}
	if _ := trigger_screenshot() {
		assert false, 'trigger_screenshot should fail before initialize'
	}
	if _ := hook_screenshots(true) {
		assert false, 'hook_screenshots should fail before initialize'
	}
	if _ := set_screenshot_location(0, 'map') {
		assert false, 'set_screenshot_location should fail before initialize'
	}
	if _ := tag_screenshot_user(0, 0) {
		assert false, 'tag_screenshot_user should fail before initialize'
	}
	if _ := tag_screenshot_published_file(0, 0) {
		assert false, 'tag_screenshot_published_file should fail before initialize'
	}
	if _ := is_screenshots_hooked() {
		assert false, 'is_screenshots_hooked should fail before initialize'
	}
	if _ := add_vr_screenshot_to_library(vr_screenshot_mono, 'shot.jpg', 'shot_vr.jpg') {
		assert false, 'add_vr_screenshot_to_library should fail before initialize'
	}
	if _ := create_http_request(http_method_get, 'https://store.steampowered.com') {
		assert false, 'create_http_request should fail before initialize'
	}
	if _ := set_http_request_context_value(0, 0) {
		assert false, 'set_http_request_context_value should fail before initialize'
	}
	if _ := set_http_request_network_activity_timeout(0, 10) {
		assert false, 'set_http_request_network_activity_timeout should fail before initialize'
	}
	if _ := set_http_request_header_value(0, 'Accept', '*/*') {
		assert false, 'set_http_request_header_value should fail before initialize'
	}
	if _ := set_http_request_get_or_post_parameter(0, 'appids', '480') {
		assert false, 'set_http_request_get_or_post_parameter should fail before initialize'
	}
	if _ := send_http_request(0) {
		assert false, 'send_http_request should fail before initialize'
	}
	if _ := send_http_request_and_stream_response(0) {
		assert false, 'send_http_request_and_stream_response should fail before initialize'
	}
	if _ := defer_http_request(0) {
		assert false, 'defer_http_request should fail before initialize'
	}
	if _ := prioritize_http_request(0) {
		assert false, 'prioritize_http_request should fail before initialize'
	}
	if _ := get_http_response_header_size(0, 'Content-Type') {
		assert false, 'get_http_response_header_size should fail before initialize'
	}
	if _ := get_http_response_header_value(0, 'Content-Type') {
		assert false, 'get_http_response_header_value should fail before initialize'
	}
	if _ := get_http_response_body_size(0) {
		assert false, 'get_http_response_body_size should fail before initialize'
	}
	if _ := get_http_response_body_data(0) {
		assert false, 'get_http_response_body_data should fail before initialize'
	}
	if _ := get_http_streaming_response_body_data(0, 0, 1) {
		assert false, 'get_http_streaming_response_body_data should fail before initialize'
	}
	if _ := release_http_request(0) {
		assert false, 'release_http_request should fail before initialize'
	}
	if _ := get_http_download_progress_pct(0) {
		assert false, 'get_http_download_progress_pct should fail before initialize'
	}
	if _ := set_http_request_raw_post_body(0, 'text/plain', []u8{}) {
		assert false, 'set_http_request_raw_post_body should fail before initialize'
	}
	if _ := create_http_cookie_container(false) {
		assert false, 'create_http_cookie_container should fail before initialize'
	}
	if _ := release_http_cookie_container(0) {
		assert false, 'release_http_cookie_container should fail before initialize'
	}
	if _ := set_http_cookie(0, 'steampowered.com', '/', 'a=b') {
		assert false, 'set_http_cookie should fail before initialize'
	}
	if _ := set_http_request_cookie_container(0, 0) {
		assert false, 'set_http_request_cookie_container should fail before initialize'
	}
	if _ := set_http_request_user_agent_info(0, 'steamworks-v') {
		assert false, 'set_http_request_user_agent_info should fail before initialize'
	}
	if _ := set_http_request_requires_verified_certificate(0, true) {
		assert false, 'set_http_request_requires_verified_certificate should fail before initialize'
	}
	if _ := set_http_request_absolute_timeout_ms(0, 1000) {
		assert false, 'set_http_request_absolute_timeout_ms should fail before initialize'
	}
	if _ := get_http_request_was_timed_out(0) {
		assert false, 'get_http_request_was_timed_out should fail before initialize'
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
	if _ := get_auth_session_ticket() {
		assert false, 'get_auth_session_ticket should fail before initialize'
	}
	if _ := get_auth_ticket_for_web_api('steamworks-v') {
		assert false, 'get_auth_ticket_for_web_api should fail before initialize'
	}
	if _ := begin_auth_session([]u8{}, 0) {
		assert false, 'begin_auth_session should fail before initialize'
	}
	if _ := end_auth_session(0) {
		assert false, 'end_auth_session should fail before initialize'
	}
	if _ := cancel_auth_ticket(0) {
		assert false, 'cancel_auth_ticket should fail before initialize'
	}
	if _ := user_has_license_for_app(0, 480) {
		assert false, 'user_has_license_for_app should fail before initialize'
	}
	if _ := request_encrypted_app_ticket([]u8{}) {
		assert false, 'request_encrypted_app_ticket should fail before initialize'
	}
	if _ := get_encrypted_app_ticket() {
		assert false, 'get_encrypted_app_ticket should fail before initialize'
	}
	if _ := get_app_ownership_ticket_data(480) {
		assert false, 'get_app_ownership_ticket_data should fail before initialize'
	}
	if _ := start_voice_recording() {
		assert false, 'start_voice_recording should fail before initialize'
	}
	if _ := stop_voice_recording() {
		assert false, 'stop_voice_recording should fail before initialize'
	}
	if _ := get_available_voice() {
		assert false, 'get_available_voice should fail before initialize'
	}
	if _ := get_voice() {
		assert false, 'get_voice should fail before initialize'
	}
	if _ := decompress_voice([]u8{}, 48000) {
		assert false, 'decompress_voice should fail before initialize'
	}
	if _ := get_voice_optimal_sample_rate() {
		assert false, 'get_voice_optimal_sample_rate should fail before initialize'
	}
	if _ := get_hsteam_user() {
		assert false, 'get_hsteam_user should fail before initialize'
	}
	if _ := track_app_usage_event(480, 0, '') {
		assert false, 'track_app_usage_event should fail before initialize'
	}
	if _ := advertise_game(0, 0, 0) {
		assert false, 'advertise_game should fail before initialize'
	}
	if _ := get_game_badge_level(1, false) {
		assert false, 'get_game_badge_level should fail before initialize'
	}
	if _ := request_store_auth_url('https://store.steampowered.com') {
		assert false, 'request_store_auth_url should fail before initialize'
	}
	if _ := is_phone_identifying() {
		assert false, 'is_phone_identifying should fail before initialize'
	}
	if _ := is_phone_requiring_verification() {
		assert false, 'is_phone_requiring_verification should fail before initialize'
	}
	if _ := get_market_eligibility() {
		assert false, 'get_market_eligibility should fail before initialize'
	}
	if _ := get_duration_control() {
		assert false, 'get_duration_control should fail before initialize'
	}
	if _ := set_duration_control_online_state(duration_control_online_online) {
		assert false, 'set_duration_control_online_state should fail before initialize'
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
	if _ := get_image_size(0) {
		assert false, 'get_image_size should fail before initialize'
	}
	if _ := get_image_rgba(0) {
		assert false, 'get_image_rgba should fail before initialize'
	}
	if _ := get_seconds_since_app_active() {
		assert false, 'get_seconds_since_app_active should fail before initialize'
	}
	if _ := get_seconds_since_computer_active() {
		assert false, 'get_seconds_since_computer_active should fail before initialize'
	}
	if _ := get_connected_universe() {
		assert false, 'get_connected_universe should fail before initialize'
	}
	if _ := get_current_battery_power() {
		assert false, 'get_current_battery_power should fail before initialize'
	}
	if _ := set_overlay_notification_position(overlay_notification_bottom_right) {
		assert false, 'set_overlay_notification_position should fail before initialize'
	}
	if _ := is_api_call_completed(0) {
		assert false, 'is_api_call_completed should fail before initialize'
	}
	if _ := get_api_call_failure_reason(0) {
		assert false, 'get_api_call_failure_reason should fail before initialize'
	}
	if _ := get_api_call_result(0, 0, 0) {
		assert false, 'get_api_call_result should fail before initialize'
	}
	if _ := get_ipc_call_count() {
		assert false, 'get_ipc_call_count should fail before initialize'
	}
	if _ := overlay_needs_present() {
		assert false, 'overlay_needs_present should fail before initialize'
	}
	if _ := check_file_signature('main') {
		assert false, 'check_file_signature should fail before initialize'
	}
	if _ := show_gamepad_text_input(gamepad_text_input_normal, gamepad_text_input_single_line,
		'text', 16, '') {
		assert false, 'show_gamepad_text_input should fail before initialize'
	}
	if _ := get_entered_gamepad_text_length() {
		assert false, 'get_entered_gamepad_text_length should fail before initialize'
	}
	if _ := get_entered_gamepad_text_input() {
		assert false, 'get_entered_gamepad_text_input should fail before initialize'
	}
	if _ := is_steam_running_in_vr() {
		assert false, 'is_steam_running_in_vr should fail before initialize'
	}
	if _ := set_overlay_notification_inset(0, 0) {
		assert false, 'set_overlay_notification_inset should fail before initialize'
	}
	if _ := is_steam_in_big_picture_mode() {
		assert false, 'is_steam_in_big_picture_mode should fail before initialize'
	}
	if _ := start_vr_dashboard() {
		assert false, 'start_vr_dashboard should fail before initialize'
	}
	if _ := is_vr_headset_streaming_enabled() {
		assert false, 'is_vr_headset_streaming_enabled should fail before initialize'
	}
	if _ := set_vr_headset_streaming_enabled(false) {
		assert false, 'set_vr_headset_streaming_enabled should fail before initialize'
	}
	if _ := is_steam_china_launcher() {
		assert false, 'is_steam_china_launcher should fail before initialize'
	}
	if _ := init_filter_text(0) {
		assert false, 'init_filter_text should fail before initialize'
	}
	if _ := filter_text(text_filter_game_content, 0, 'hello') {
		assert false, 'filter_text should fail before initialize'
	}
	if _ := get_ipv6_connectivity_state(ipv6_protocol_http) {
		assert false, 'get_ipv6_connectivity_state should fail before initialize'
	}
	if _ := show_floating_gamepad_text_input(floating_gamepad_text_single_line, 0, 0, 100, 20) {
		assert false, 'show_floating_gamepad_text_input should fail before initialize'
	}
	if _ := set_game_launcher_mode(false) {
		assert false, 'set_game_launcher_mode should fail before initialize'
	}
	if _ := dismiss_floating_gamepad_text_input() {
		assert false, 'dismiss_floating_gamepad_text_input should fail before initialize'
	}
	if _ := dismiss_gamepad_text_input() {
		assert false, 'dismiss_gamepad_text_input should fail before initialize'
	}
	if _ := is_running_on_steam_hardware() {
		assert false, 'is_running_on_steam_hardware should fail before initialize'
	}
	if _ := get_steam_hardware_default_config() {
		assert false, 'get_steam_hardware_default_config should fail before initialize'
	}
	if _ := is_running_under_proton() {
		assert false, 'is_running_under_proton should fail before initialize'
	}
	if _ := set_warning_message_hook() {
		assert false, 'set_warning_message_hook should fail before initialize'
	}
	if _ := initialize_input(true) {
		assert false, 'initialize_input should fail before initialize'
	}
	if _ := shutdown_input() {
		assert false, 'shutdown_input should fail before initialize'
	}
	if _ := set_input_action_manifest_file_path('actions.vdf') {
		assert false, 'set_input_action_manifest_file_path should fail before initialize'
	}
	if _ := run_input_frame() {
		assert false, 'run_input_frame should fail before initialize'
	}
	if _ := wait_for_input_data(false, 0) {
		assert false, 'wait_for_input_data should fail before initialize'
	}
	if _ := input_new_data_available() {
		assert false, 'input_new_data_available should fail before initialize'
	}
	if _ := get_connected_input_controllers() {
		assert false, 'get_connected_input_controllers should fail before initialize'
	}
	if _ := enable_input_device_callbacks() {
		assert false, 'enable_input_device_callbacks should fail before initialize'
	}
	if _ := enable_input_action_event_callbacks() {
		assert false, 'enable_input_action_event_callbacks should fail before initialize'
	}
	if _ := get_input_action_set_handle('menu') {
		assert false, 'get_input_action_set_handle should fail before initialize'
	}
	if _ := activate_input_action_set(0, 0) {
		assert false, 'activate_input_action_set should fail before initialize'
	}
	if _ := get_current_input_action_set(0) {
		assert false, 'get_current_input_action_set should fail before initialize'
	}
	if _ := activate_input_action_set_layer(0, 0) {
		assert false, 'activate_input_action_set_layer should fail before initialize'
	}
	if _ := deactivate_input_action_set_layer(0, 0) {
		assert false, 'deactivate_input_action_set_layer should fail before initialize'
	}
	if _ := deactivate_all_input_action_set_layers(0) {
		assert false, 'deactivate_all_input_action_set_layers should fail before initialize'
	}
	if _ := get_active_input_action_set_layers(0) {
		assert false, 'get_active_input_action_set_layers should fail before initialize'
	}
	if _ := get_input_digital_action_handle('confirm') {
		assert false, 'get_input_digital_action_handle should fail before initialize'
	}
	if _ := get_input_digital_action_data(0, 0) {
		assert false, 'get_input_digital_action_data should fail before initialize'
	}
	if _ := get_input_digital_action_origins(0, 0, 0) {
		assert false, 'get_input_digital_action_origins should fail before initialize'
	}
	if _ := get_string_for_input_digital_action_name(0) {
		assert false, 'get_string_for_input_digital_action_name should fail before initialize'
	}
	if _ := get_input_analog_action_handle('move') {
		assert false, 'get_input_analog_action_handle should fail before initialize'
	}
	if _ := get_input_analog_action_data(0, 0) {
		assert false, 'get_input_analog_action_data should fail before initialize'
	}
	if _ := get_input_analog_action_origins(0, 0, 0) {
		assert false, 'get_input_analog_action_origins should fail before initialize'
	}
	if _ := get_glyph_png_for_input_action_origin(0, input_glyph_small, 0) {
		assert false, 'get_glyph_png_for_input_action_origin should fail before initialize'
	}
	if _ := get_glyph_svg_for_input_action_origin(0, 0) {
		assert false, 'get_glyph_svg_for_input_action_origin should fail before initialize'
	}
	if _ := get_glyph_for_input_action_origin_legacy(0) {
		assert false, 'get_glyph_for_input_action_origin_legacy should fail before initialize'
	}
	if _ := get_string_for_input_action_origin(0) {
		assert false, 'get_string_for_input_action_origin should fail before initialize'
	}
	if _ := get_string_for_input_analog_action_name(0) {
		assert false, 'get_string_for_input_analog_action_name should fail before initialize'
	}
	if _ := stop_input_analog_action_momentum(0, 0) {
		assert false, 'stop_input_analog_action_momentum should fail before initialize'
	}
	if _ := get_input_motion_data(0) {
		assert false, 'get_input_motion_data should fail before initialize'
	}
	if _ := trigger_input_vibration(0, 0, 0) {
		assert false, 'trigger_input_vibration should fail before initialize'
	}
	if _ := trigger_input_vibration_extended(0, 0, 0, 0, 0) {
		assert false, 'trigger_input_vibration_extended should fail before initialize'
	}
	if _ := trigger_input_simple_haptic_event(0, input_haptic_both, 0, 0, 0, 0) {
		assert false, 'trigger_input_simple_haptic_event should fail before initialize'
	}
	if _ := set_input_led_color(0, 0, 0, 0, input_led_restore_user_default) {
		assert false, 'set_input_led_color should fail before initialize'
	}
	if _ := trigger_input_legacy_haptic_pulse(0, input_pad_both, 0) {
		assert false, 'trigger_input_legacy_haptic_pulse should fail before initialize'
	}
	if _ := trigger_input_legacy_repeated_haptic_pulse(0, input_pad_both, 0, 0, 0, 0) {
		assert false, 'trigger_input_legacy_repeated_haptic_pulse should fail before initialize'
	}
	if _ := show_input_binding_panel(0) {
		assert false, 'show_input_binding_panel should fail before initialize'
	}
	if _ := get_input_type_for_handle(0) {
		assert false, 'get_input_type_for_handle should fail before initialize'
	}
	if _ := get_input_controller_for_gamepad_index(0) {
		assert false, 'get_input_controller_for_gamepad_index should fail before initialize'
	}
	if _ := get_input_gamepad_index_for_controller(0) {
		assert false, 'get_input_gamepad_index_for_controller should fail before initialize'
	}
	if _ := get_string_for_xbox_origin(0) {
		assert false, 'get_string_for_xbox_origin should fail before initialize'
	}
	if _ := get_glyph_for_xbox_origin(0) {
		assert false, 'get_glyph_for_xbox_origin should fail before initialize'
	}
	if _ := get_input_action_origin_from_xbox_origin(0, 0) {
		assert false, 'get_input_action_origin_from_xbox_origin should fail before initialize'
	}
	if _ := translate_input_action_origin(input_type_xbox_one, 0) {
		assert false, 'translate_input_action_origin should fail before initialize'
	}
	if _ := get_input_device_binding_revision(0) {
		assert false, 'get_input_device_binding_revision should fail before initialize'
	}
	if _ := get_input_remote_play_session_id(0) {
		assert false, 'get_input_remote_play_session_id should fail before initialize'
	}
	if _ := get_input_session_configuration_settings() {
		assert false, 'get_input_session_configuration_settings should fail before initialize'
	}
	if _ := set_dualsense_trigger_effect(0, []u8{len: dualsense_trigger_effect_size}) {
		assert false, 'set_dualsense_trigger_effect should fail before initialize'
	}
	if _ := is_music_enabled() {
		assert false, 'is_music_enabled should fail before initialize'
	}
	if _ := is_music_playing() {
		assert false, 'is_music_playing should fail before initialize'
	}
	if _ := get_music_playback_status() {
		assert false, 'get_music_playback_status should fail before initialize'
	}
	if _ := play_music() {
		assert false, 'play_music should fail before initialize'
	}
	if _ := pause_music() {
		assert false, 'pause_music should fail before initialize'
	}
	if _ := play_previous_music() {
		assert false, 'play_previous_music should fail before initialize'
	}
	if _ := play_next_music() {
		assert false, 'play_next_music should fail before initialize'
	}
	if _ := set_music_volume(0.5) {
		assert false, 'set_music_volume should fail before initialize'
	}
	if _ := get_music_volume() {
		assert false, 'get_music_volume should fail before initialize'
	}
	if _ := get_video_url(480) {
		assert false, 'get_video_url should fail before initialize'
	}
	if _ := is_broadcasting() {
		assert false, 'is_broadcasting should fail before initialize'
	}
	if _ := get_opf_settings(480) {
		assert false, 'get_opf_settings should fail before initialize'
	}
	if _ := get_opf_string_for_app(480) {
		assert false, 'get_opf_string_for_app should fail before initialize'
	}
	if _ := is_parental_lock_enabled() {
		assert false, 'is_parental_lock_enabled should fail before initialize'
	}
	if _ := is_parental_lock_locked() {
		assert false, 'is_parental_lock_locked should fail before initialize'
	}
	if _ := is_parental_app_blocked(480) {
		assert false, 'is_parental_app_blocked should fail before initialize'
	}
	if _ := is_parental_app_in_block_list(480) {
		assert false, 'is_parental_app_in_block_list should fail before initialize'
	}
	if _ := is_parental_feature_blocked(parental_feature_store) {
		assert false, 'is_parental_feature_blocked should fail before initialize'
	}
	if _ := is_parental_feature_in_block_list(parental_feature_store) {
		assert false, 'is_parental_feature_in_block_list should fail before initialize'
	}
	if _ := get_active_party_beacon_count() {
		assert false, 'get_active_party_beacon_count should fail before initialize'
	}
	if _ := get_party_beacon_by_index(0) {
		assert false, 'get_party_beacon_by_index should fail before initialize'
	}
	if _ := get_party_beacon_details(0) {
		assert false, 'get_party_beacon_details should fail before initialize'
	}
	if _ := join_party(0) {
		assert false, 'join_party should fail before initialize'
	}
	if _ := get_available_party_beacon_locations() {
		assert false, 'get_available_party_beacon_locations should fail before initialize'
	}
	if _ := create_party_beacon(1, PartyBeaconLocation{}, '', '') {
		assert false, 'create_party_beacon should fail before initialize'
	}
	if _ := complete_party_reservation(0, 0) {
		assert false, 'complete_party_reservation should fail before initialize'
	}
	if _ := cancel_party_reservation(0, 0) {
		assert false, 'cancel_party_reservation should fail before initialize'
	}
	if _ := change_party_beacon_open_slots(0, 1) {
		assert false, 'change_party_beacon_open_slots should fail before initialize'
	}
	if _ := destroy_party_beacon(0) {
		assert false, 'destroy_party_beacon should fail before initialize'
	}
	if _ := get_party_beacon_location_data(PartyBeaconLocation{}, party_beacon_location_data_name) {
		assert false, 'get_party_beacon_location_data should fail before initialize'
	}
	if _ := get_remote_play_session_count() {
		assert false, 'get_remote_play_session_count should fail before initialize'
	}
	if _ := get_remote_play_session_id(0) {
		assert false, 'get_remote_play_session_id should fail before initialize'
	}
	if _ := is_remote_play_together_session(0) {
		assert false, 'is_remote_play_together_session should fail before initialize'
	}
	if _ := get_remote_play_session_steam_id(0) {
		assert false, 'get_remote_play_session_steam_id should fail before initialize'
	}
	if _ := get_remote_play_session_guest_id(0) {
		assert false, 'get_remote_play_session_guest_id should fail before initialize'
	}
	if _ := get_small_remote_play_session_avatar(0) {
		assert false, 'get_small_remote_play_session_avatar should fail before initialize'
	}
	if _ := get_medium_remote_play_session_avatar(0) {
		assert false, 'get_medium_remote_play_session_avatar should fail before initialize'
	}
	if _ := get_large_remote_play_session_avatar(0) {
		assert false, 'get_large_remote_play_session_avatar should fail before initialize'
	}
	if _ := get_remote_play_session_client_name(0) {
		assert false, 'get_remote_play_session_client_name should fail before initialize'
	}
	if _ := get_remote_play_session_client_form_factor(0) {
		assert false, 'get_remote_play_session_client_form_factor should fail before initialize'
	}
	if _ := get_remote_play_session_client_resolution(0) {
		assert false, 'get_remote_play_session_client_resolution should fail before initialize'
	}
	if _ := show_remote_play_together_ui() {
		assert false, 'show_remote_play_together_ui should fail before initialize'
	}
	if _ := send_remote_play_together_invite(0) {
		assert false, 'send_remote_play_together_invite should fail before initialize'
	}
	if _ := enable_remote_play_together_direct_input() {
		assert false, 'enable_remote_play_together_direct_input should fail before initialize'
	}
	if _ := disable_remote_play_together_direct_input() {
		assert false, 'disable_remote_play_together_direct_input should fail before initialize'
	}
	if _ := get_remote_play_input() {
		assert false, 'get_remote_play_input should fail before initialize'
	}
	if _ := set_remote_play_mouse_visibility(0, true) {
		assert false, 'set_remote_play_mouse_visibility should fail before initialize'
	}
	if _ := set_remote_play_mouse_position(0, 0, 0) {
		assert false, 'set_remote_play_mouse_position should fail before initialize'
	}
	if _ := create_remote_play_mouse_cursor(1, 1, 0, 0, []u8{len: 4}, 0) {
		assert false, 'create_remote_play_mouse_cursor should fail before initialize'
	}
	if _ := set_remote_play_mouse_cursor(0, 0) {
		assert false, 'set_remote_play_mouse_cursor should fail before initialize'
	}
	if _ := set_timeline_tooltip('phase', 0) {
		assert false, 'set_timeline_tooltip should fail before initialize'
	}
	if _ := clear_timeline_tooltip(0) {
		assert false, 'clear_timeline_tooltip should fail before initialize'
	}
	if _ := set_timeline_game_mode(timeline_game_mode_playing) {
		assert false, 'set_timeline_game_mode should fail before initialize'
	}
	if _ := add_instantaneous_timeline_event('title', 'desc', 'steam_flag', 0, 0, timeline_event_clip_priority_none) {
		assert false, 'add_instantaneous_timeline_event should fail before initialize'
	}
	if _ := add_range_timeline_event('title', 'desc', 'steam_flag', 0, 0, 1, timeline_event_clip_priority_none) {
		assert false, 'add_range_timeline_event should fail before initialize'
	}
	if _ := start_range_timeline_event('title', 'desc', 'steam_flag', 0, 0, timeline_event_clip_priority_none) {
		assert false, 'start_range_timeline_event should fail before initialize'
	}
	if _ := update_range_timeline_event(0, 'title', 'desc', 'steam_flag', 0, timeline_event_clip_priority_none) {
		assert false, 'update_range_timeline_event should fail before initialize'
	}
	if _ := end_range_timeline_event(0, 0) {
		assert false, 'end_range_timeline_event should fail before initialize'
	}
	if _ := remove_timeline_event(0) {
		assert false, 'remove_timeline_event should fail before initialize'
	}
	if _ := timeline_event_recording_exists(0) {
		assert false, 'timeline_event_recording_exists should fail before initialize'
	}
	if _ := start_game_phase() {
		assert false, 'start_game_phase should fail before initialize'
	}
	if _ := end_game_phase() {
		assert false, 'end_game_phase should fail before initialize'
	}
	if _ := set_game_phase_id('phase') {
		assert false, 'set_game_phase_id should fail before initialize'
	}
	if _ := game_phase_recording_exists('phase') {
		assert false, 'game_phase_recording_exists should fail before initialize'
	}
	if _ := add_game_phase_tag('tag', 'steam_flag', 'group', 0) {
		assert false, 'add_game_phase_tag should fail before initialize'
	}
	if _ := set_game_phase_attribute('group', 'value', 0) {
		assert false, 'set_game_phase_attribute should fail before initialize'
	}
	if _ := open_overlay_to_game_phase('phase') {
		assert false, 'open_overlay_to_game_phase should fail before initialize'
	}
	if _ := open_overlay_to_timeline_event(0) {
		assert false, 'open_overlay_to_timeline_event should fail before initialize'
	}
	if _ := create_ugc_user_query(0, ugc_user_list_subscribed, ugc_matching_items, ugc_user_list_sort_creation_desc,
		480, 480, 1) {
		assert false, 'create_ugc_user_query should fail before initialize'
	}
	if _ := create_ugc_all_query_page(ugc_query_ranked_by_vote, ugc_matching_items, 480, 480, 1) {
		assert false, 'create_ugc_all_query_page should fail before initialize'
	}
	if _ := create_ugc_all_query(ugc_query_ranked_by_vote, ugc_matching_items, 480, 480, '*') {
		assert false, 'create_ugc_all_query should fail before initialize'
	}
	if _ := create_ugc_details_query([u64(1)]) {
		assert false, 'create_ugc_details_query should fail before initialize'
	}
	if _ := send_ugc_query(0) {
		assert false, 'send_ugc_query should fail before initialize'
	}
	if _ := get_ugc_query_result(0, 0) {
		assert false, 'get_ugc_query_result should fail before initialize'
	}
	if _ := get_ugc_query_tag_count(0, 0) {
		assert false, 'get_ugc_query_tag_count should fail before initialize'
	}
	if _ := get_ugc_query_tag(0, 0, 0) {
		assert false, 'get_ugc_query_tag should fail before initialize'
	}
	if _ := get_ugc_query_tag_display_name(0, 0, 0) {
		assert false, 'get_ugc_query_tag_display_name should fail before initialize'
	}
	if _ := get_ugc_query_preview_url(0, 0) {
		assert false, 'get_ugc_query_preview_url should fail before initialize'
	}
	if _ := get_ugc_query_metadata(0, 0) {
		assert false, 'get_ugc_query_metadata should fail before initialize'
	}
	if _ := get_ugc_query_children(0, 0) {
		assert false, 'get_ugc_query_children should fail before initialize'
	}
	if _ := get_ugc_query_statistic(0, 0, ugc_item_statistic_subscriptions) {
		assert false, 'get_ugc_query_statistic should fail before initialize'
	}
	if _ := get_ugc_query_additional_preview_count(0, 0) {
		assert false, 'get_ugc_query_additional_preview_count should fail before initialize'
	}
	if _ := get_ugc_query_additional_preview(0, 0, 0) {
		assert false, 'get_ugc_query_additional_preview should fail before initialize'
	}
	if _ := get_ugc_query_key_value_tag_count(0, 0) {
		assert false, 'get_ugc_query_key_value_tag_count should fail before initialize'
	}
	if _ := get_ugc_query_key_value_tag(0, 0, 0) {
		assert false, 'get_ugc_query_key_value_tag should fail before initialize'
	}
	if _ := get_ugc_query_first_key_value_tag(0, 0, 'key') {
		assert false, 'get_ugc_query_first_key_value_tag should fail before initialize'
	}
	if _ := get_ugc_query_game_version_count(0, 0) {
		assert false, 'get_ugc_query_game_version_count should fail before initialize'
	}
	if _ := get_ugc_query_game_version(0, 0, 0) {
		assert false, 'get_ugc_query_game_version should fail before initialize'
	}
	if _ := get_ugc_query_content_descriptors(0, 0) {
		assert false, 'get_ugc_query_content_descriptors should fail before initialize'
	}
	if _ := release_ugc_query(0) {
		assert false, 'release_ugc_query should fail before initialize'
	}
	if _ := add_ugc_required_tag(0, 'tag') {
		assert false, 'add_ugc_required_tag should fail before initialize'
	}
	if _ := add_ugc_required_tag_group(0, ['tag']) {
		assert false, 'add_ugc_required_tag_group should fail before initialize'
	}
	if _ := add_ugc_excluded_tag(0, 'tag') {
		assert false, 'add_ugc_excluded_tag should fail before initialize'
	}
	if _ := set_ugc_return_only_ids(0, true) {
		assert false, 'set_ugc_return_only_ids should fail before initialize'
	}
	if _ := set_ugc_return_key_value_tags(0, true) {
		assert false, 'set_ugc_return_key_value_tags should fail before initialize'
	}
	if _ := set_ugc_return_long_description(0, true) {
		assert false, 'set_ugc_return_long_description should fail before initialize'
	}
	if _ := set_ugc_return_metadata(0, true) {
		assert false, 'set_ugc_return_metadata should fail before initialize'
	}
	if _ := set_ugc_return_children(0, true) {
		assert false, 'set_ugc_return_children should fail before initialize'
	}
	if _ := set_ugc_return_additional_previews(0, true) {
		assert false, 'set_ugc_return_additional_previews should fail before initialize'
	}
	if _ := set_ugc_return_total_only(0, true) {
		assert false, 'set_ugc_return_total_only should fail before initialize'
	}
	if _ := set_ugc_return_playtime_stats(0, 7) {
		assert false, 'set_ugc_return_playtime_stats should fail before initialize'
	}
	if _ := set_ugc_language(0, 'english') {
		assert false, 'set_ugc_language should fail before initialize'
	}
	if _ := set_ugc_allow_cached_response(0, 60) {
		assert false, 'set_ugc_allow_cached_response should fail before initialize'
	}
	if _ := set_ugc_admin_query(0, true) {
		assert false, 'set_ugc_admin_query should fail before initialize'
	}
	if _ := set_ugc_cloud_file_name_filter(0, 'file') {
		assert false, 'set_ugc_cloud_file_name_filter should fail before initialize'
	}
	if _ := set_ugc_match_any_tag(0, true) {
		assert false, 'set_ugc_match_any_tag should fail before initialize'
	}
	if _ := set_ugc_search_text(0, 'text') {
		assert false, 'set_ugc_search_text should fail before initialize'
	}
	if _ := set_ugc_ranked_by_trend_days(0, 7) {
		assert false, 'set_ugc_ranked_by_trend_days should fail before initialize'
	}
	if _ := set_ugc_time_created_range(0, 1, 2) {
		assert false, 'set_ugc_time_created_range should fail before initialize'
	}
	if _ := set_ugc_time_updated_range(0, 1, 2) {
		assert false, 'set_ugc_time_updated_range should fail before initialize'
	}
	if _ := add_ugc_required_key_value_tag(0, 'key', 'value') {
		assert false, 'add_ugc_required_key_value_tag should fail before initialize'
	}
	if _ := request_ugc_details(1, 0) {
		assert false, 'request_ugc_details should fail before initialize'
	}
	if _ := create_ugc_item(480, ugc_file_type_community) {
		assert false, 'create_ugc_item should fail before initialize'
	}
	if _ := start_ugc_item_update(480, 1) {
		assert false, 'start_ugc_item_update should fail before initialize'
	}
	if _ := set_ugc_item_title(0, 'title') {
		assert false, 'set_ugc_item_title should fail before initialize'
	}
	if _ := set_ugc_item_description(0, 'desc') {
		assert false, 'set_ugc_item_description should fail before initialize'
	}
	if _ := set_ugc_item_update_language(0, 'english') {
		assert false, 'set_ugc_item_update_language should fail before initialize'
	}
	if _ := set_ugc_item_metadata(0, 'meta') {
		assert false, 'set_ugc_item_metadata should fail before initialize'
	}
	if _ := set_ugc_item_visibility(0, ugc_visibility_private) {
		assert false, 'set_ugc_item_visibility should fail before initialize'
	}
	if _ := set_ugc_item_tags(0, ['tag'], false) {
		assert false, 'set_ugc_item_tags should fail before initialize'
	}
	if _ := set_ugc_item_content(0, 'folder') {
		assert false, 'set_ugc_item_content should fail before initialize'
	}
	if _ := set_ugc_item_preview(0, 'preview.jpg') {
		assert false, 'set_ugc_item_preview should fail before initialize'
	}
	if _ := set_ugc_allow_legacy_upload(0, true) {
		assert false, 'set_ugc_allow_legacy_upload should fail before initialize'
	}
	if _ := remove_all_ugc_item_key_value_tags(0) {
		assert false, 'remove_all_ugc_item_key_value_tags should fail before initialize'
	}
	if _ := remove_ugc_item_key_value_tags(0, 'key') {
		assert false, 'remove_ugc_item_key_value_tags should fail before initialize'
	}
	if _ := add_ugc_item_key_value_tag(0, 'key', 'value') {
		assert false, 'add_ugc_item_key_value_tag should fail before initialize'
	}
	if _ := add_ugc_item_preview_file(0, 'preview.jpg', ugc_item_preview_image) {
		assert false, 'add_ugc_item_preview_file should fail before initialize'
	}
	if _ := add_ugc_item_preview_video(0, 'video') {
		assert false, 'add_ugc_item_preview_video should fail before initialize'
	}
	if _ := update_ugc_item_preview_file(0, 0, 'preview.jpg') {
		assert false, 'update_ugc_item_preview_file should fail before initialize'
	}
	if _ := update_ugc_item_preview_video(0, 0, 'video') {
		assert false, 'update_ugc_item_preview_video should fail before initialize'
	}
	if _ := remove_ugc_item_preview(0, 0) {
		assert false, 'remove_ugc_item_preview should fail before initialize'
	}
	if _ := add_ugc_content_descriptor(0, ugc_content_descriptor_violence) {
		assert false, 'add_ugc_content_descriptor should fail before initialize'
	}
	if _ := remove_ugc_content_descriptor(0, ugc_content_descriptor_violence) {
		assert false, 'remove_ugc_content_descriptor should fail before initialize'
	}
	if _ := set_ugc_required_game_versions(0, '', '') {
		assert false, 'set_ugc_required_game_versions should fail before initialize'
	}
	if _ := submit_ugc_item_update(0, 'note') {
		assert false, 'submit_ugc_item_update should fail before initialize'
	}
	if _ := get_ugc_item_update_progress(0) {
		assert false, 'get_ugc_item_update_progress should fail before initialize'
	}
	if _ := set_ugc_item_vote(1, true) {
		assert false, 'set_ugc_item_vote should fail before initialize'
	}
	if _ := get_ugc_item_vote(1) {
		assert false, 'get_ugc_item_vote should fail before initialize'
	}
	if _ := add_ugc_item_to_favorites(480, 1) {
		assert false, 'add_ugc_item_to_favorites should fail before initialize'
	}
	if _ := remove_ugc_item_from_favorites(480, 1) {
		assert false, 'remove_ugc_item_from_favorites should fail before initialize'
	}
	if _ := subscribe_ugc_item(1) {
		assert false, 'subscribe_ugc_item should fail before initialize'
	}
	if _ := unsubscribe_ugc_item(1) {
		assert false, 'unsubscribe_ugc_item should fail before initialize'
	}
	if _ := get_subscribed_ugc_item_count(false) {
		assert false, 'get_subscribed_ugc_item_count should fail before initialize'
	}
	if _ := get_subscribed_ugc_items(false) {
		assert false, 'get_subscribed_ugc_items should fail before initialize'
	}
	if _ := get_ugc_item_state(1) {
		assert false, 'get_ugc_item_state should fail before initialize'
	}
	if _ := get_ugc_item_install_info(1) {
		assert false, 'get_ugc_item_install_info should fail before initialize'
	}
	if _ := get_ugc_item_download_info(1) {
		assert false, 'get_ugc_item_download_info should fail before initialize'
	}
	if _ := download_ugc_item(1, false) {
		assert false, 'download_ugc_item should fail before initialize'
	}
	if _ := init_ugc_workshop_for_game_server(480, 'workshop') {
		assert false, 'init_ugc_workshop_for_game_server should fail before initialize'
	}
	if _ := suspend_ugc_downloads(false) {
		assert false, 'suspend_ugc_downloads should fail before initialize'
	}
	if _ := start_ugc_playtime_tracking([u64(1)]) {
		assert false, 'start_ugc_playtime_tracking should fail before initialize'
	}
	if _ := stop_ugc_playtime_tracking([u64(1)]) {
		assert false, 'stop_ugc_playtime_tracking should fail before initialize'
	}
	if _ := stop_ugc_playtime_tracking_for_all_items() {
		assert false, 'stop_ugc_playtime_tracking_for_all_items should fail before initialize'
	}
	if _ := add_ugc_dependency(1, 2) {
		assert false, 'add_ugc_dependency should fail before initialize'
	}
	if _ := remove_ugc_dependency(1, 2) {
		assert false, 'remove_ugc_dependency should fail before initialize'
	}
	if _ := add_ugc_app_dependency(1, 480) {
		assert false, 'add_ugc_app_dependency should fail before initialize'
	}
	if _ := remove_ugc_app_dependency(1, 480) {
		assert false, 'remove_ugc_app_dependency should fail before initialize'
	}
	if _ := get_ugc_app_dependencies(1) {
		assert false, 'get_ugc_app_dependencies should fail before initialize'
	}
	if _ := delete_ugc_item(1) {
		assert false, 'delete_ugc_item should fail before initialize'
	}
	if _ := show_workshop_eula() {
		assert false, 'show_workshop_eula should fail before initialize'
	}
	if _ := get_workshop_eula_status() {
		assert false, 'get_workshop_eula_status should fail before initialize'
	}
	if _ := get_ugc_user_content_descriptor_preferences() {
		assert false, 'get_ugc_user_content_descriptor_preferences should fail before initialize'
	}
	if _ := set_ugc_items_disabled_locally([u64(1)], true) {
		assert false, 'set_ugc_items_disabled_locally should fail before initialize'
	}
	if _ := set_ugc_subscriptions_load_order([u64(1)]) {
		assert false, 'set_ugc_subscriptions_load_order should fail before initialize'
	}
	if _ := mark_downloaded_ugc_item_unused(1) {
		assert false, 'mark_downloaded_ugc_item_unused should fail before initialize'
	}
	if _ := get_downloaded_ugc_item_count() {
		assert false, 'get_downloaded_ugc_item_count should fail before initialize'
	}
	if _ := get_downloaded_ugc_items() {
		assert false, 'get_downloaded_ugc_items should fail before initialize'
	}
	if _ := create_listen_socket_ip(NetworkingIPAddr{}, []NetworkingConfigValue{}) {
		assert false, 'create_listen_socket_ip should fail before initialize'
	}
	if _ := connect_by_ip_address(NetworkingIPAddr{}, []NetworkingConfigValue{}) {
		assert false, 'connect_by_ip_address should fail before initialize'
	}
	if _ := create_listen_socket_p2p(0, []NetworkingConfigValue{}) {
		assert false, 'create_listen_socket_p2p should fail before initialize'
	}
	if _ := connect_p2p(NetworkingIdentity{}, 0, []NetworkingConfigValue{}) {
		assert false, 'connect_p2p should fail before initialize'
	}
	if _ := accept_net_connection(0) {
		assert false, 'accept_net_connection should fail before initialize'
	}
	if _ := close_net_connection(0, net_connection_end_app_generic, '', false) {
		assert false, 'close_net_connection should fail before initialize'
	}
	if _ := close_listen_socket(0) {
		assert false, 'close_listen_socket should fail before initialize'
	}
	if _ := set_connection_user_data(0, 0) {
		assert false, 'set_connection_user_data should fail before initialize'
	}
	if _ := get_connection_user_data(0) {
		assert false, 'get_connection_user_data should fail before initialize'
	}
	if _ := set_connection_name(0, 'name') {
		assert false, 'set_connection_name should fail before initialize'
	}
	if _ := get_connection_name(0) {
		assert false, 'get_connection_name should fail before initialize'
	}
	if _ := send_message_to_connection(0, [u8(1)], net_send_reliable) {
		assert false, 'send_message_to_connection should fail before initialize'
	}
	if _ := send_networking_messages([u64(1)], false) {
		assert false, 'send_networking_messages should fail before initialize'
	}
	if _ := flush_messages_on_connection(0) {
		assert false, 'flush_messages_on_connection should fail before initialize'
	}
	if _ := receive_messages_on_connection(0, 1) {
		assert false, 'receive_messages_on_connection should fail before initialize'
	}
	if _ := get_connection_info(0) {
		assert false, 'get_connection_info should fail before initialize'
	}
	if _ := get_connection_real_time_status(0, 0) {
		assert false, 'get_connection_real_time_status should fail before initialize'
	}
	if _ := get_connection_lane_status(0, 1) {
		assert false, 'get_connection_lane_status should fail before initialize'
	}
	if _ := get_detailed_connection_status(0) {
		assert false, 'get_detailed_connection_status should fail before initialize'
	}
	if _ := get_listen_socket_address(0) {
		assert false, 'get_listen_socket_address should fail before initialize'
	}
	if _ := create_socket_pair(false) {
		assert false, 'create_socket_pair should fail before initialize'
	}
	if _ := configure_connection_lanes(0, [0], [u16(1)]) {
		assert false, 'configure_connection_lanes should fail before initialize'
	}
	if _ := get_networking_identity() {
		assert false, 'get_networking_identity should fail before initialize'
	}
	if _ := init_networking_authentication() {
		assert false, 'init_networking_authentication should fail before initialize'
	}
	if _ := get_networking_authentication_status() {
		assert false, 'get_networking_authentication_status should fail before initialize'
	}
	if _ := create_poll_group() {
		assert false, 'create_poll_group should fail before initialize'
	}
	if _ := destroy_poll_group(0) {
		assert false, 'destroy_poll_group should fail before initialize'
	}
	if _ := set_connection_poll_group(0, 0) {
		assert false, 'set_connection_poll_group should fail before initialize'
	}
	if _ := receive_messages_on_poll_group(0, 1) {
		assert false, 'receive_messages_on_poll_group should fail before initialize'
	}
	if _ := received_relay_auth_ticket([u8(1)]) {
		assert false, 'received_relay_auth_ticket should fail before initialize'
	}
	if _ := find_relay_auth_ticket_for_server(NetworkingIdentity{}, 0) {
		assert false, 'find_relay_auth_ticket_for_server should fail before initialize'
	}
	if _ := connect_to_hosted_dedicated_server(NetworkingIdentity{}, 0, []NetworkingConfigValue{}) {
		assert false, 'connect_to_hosted_dedicated_server should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_port() {
		assert false, 'get_hosted_dedicated_server_port should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_pop_id() {
		assert false, 'get_hosted_dedicated_server_pop_id should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_address() {
		assert false, 'get_hosted_dedicated_server_address should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_pop_id_from_address() {
		assert false, 'get_hosted_dedicated_server_pop_id_from_address should fail before initialize'
	}
	if _ := create_hosted_dedicated_server_listen_socket(0, []NetworkingConfigValue{}) {
		assert false, 'create_hosted_dedicated_server_listen_socket should fail before initialize'
	}
	if _ := get_game_coordinator_server_login([]u8{}) {
		assert false, 'get_game_coordinator_server_login should fail before initialize'
	}
	if _ := connect_p2p_custom_signaling(unsafe { nil }, NetworkingIdentity{}, 0, []NetworkingConfigValue{}) {
		assert false, 'connect_p2p_custom_signaling should fail before initialize'
	}
	if _ := received_p2p_custom_signal([u8(1)], unsafe { nil }) {
		assert false, 'received_p2p_custom_signal should fail before initialize'
	}
	if _ := get_networking_certificate_request() {
		assert false, 'get_networking_certificate_request should fail before initialize'
	}
	if _ := set_networking_certificate([u8(1)]) {
		assert false, 'set_networking_certificate should fail before initialize'
	}
	if _ := reset_networking_identity(NetworkingIdentity{}) {
		assert false, 'reset_networking_identity should fail before initialize'
	}
	if _ := reset_networking_identity_default() {
		assert false, 'reset_networking_identity_default should fail before initialize'
	}
	if _ := run_networking_sockets_callbacks() {
		assert false, 'run_networking_sockets_callbacks should fail before initialize'
	}
	if _ := begin_async_request_fake_ip(1) {
		assert false, 'begin_async_request_fake_ip should fail before initialize'
	}
	if _ := get_fake_ip(0) {
		assert false, 'get_fake_ip should fail before initialize'
	}
	if _ := create_listen_socket_p2p_fake_ip(0, []NetworkingConfigValue{}) {
		assert false, 'create_listen_socket_p2p_fake_ip should fail before initialize'
	}
	if _ := get_remote_fake_ip_for_connection(0) {
		assert false, 'get_remote_fake_ip_for_connection should fail before initialize'
	}
	if _ := create_fake_udp_port(-1) {
		assert false, 'create_fake_udp_port should fail before initialize'
	}
	if _ := destroy_fake_udp_port(1) {
		assert false, 'destroy_fake_udp_port should fail before initialize'
	}
	if _ := send_message_to_fake_ip(1, NetworkingIPAddr{}, [u8(1)], net_send_unreliable_no_nagle) {
		assert false, 'send_message_to_fake_ip should fail before initialize'
	}
	if _ := receive_fake_udp_messages(1, 1) {
		assert false, 'receive_fake_udp_messages should fail before initialize'
	}
	if _ := schedule_fake_udp_cleanup(1, NetworkingIPAddr{}) {
		assert false, 'schedule_fake_udp_cleanup should fail before initialize'
	}
	if _ := send_message_to_user(NetworkingIdentity{}, [u8(1)], net_send_reliable, 0) {
		assert false, 'send_message_to_user should fail before initialize'
	}
	if _ := receive_messages_on_channel(0, 1) {
		assert false, 'receive_messages_on_channel should fail before initialize'
	}
	if _ := accept_session_with_user(NetworkingIdentity{}) {
		assert false, 'accept_session_with_user should fail before initialize'
	}
	if _ := close_session_with_user(NetworkingIdentity{}) {
		assert false, 'close_session_with_user should fail before initialize'
	}
	if _ := close_channel_with_user(NetworkingIdentity{}, 0) {
		assert false, 'close_channel_with_user should fail before initialize'
	}
	if _ := get_session_connection_info(NetworkingIdentity{}) {
		assert false, 'get_session_connection_info should fail before initialize'
	}
	if _ := allocate_networking_message(8) {
		assert false, 'allocate_networking_message should fail before initialize'
	}
	if _ := release_networking_message(1) {
		assert false, 'release_networking_message should fail before initialize'
	}
	if _ := init_relay_network_access() {
		assert false, 'init_relay_network_access should fail before initialize'
	}
	if _ := get_relay_network_status() {
		assert false, 'get_relay_network_status should fail before initialize'
	}
	if _ := get_local_ping_location() {
		assert false, 'get_local_ping_location should fail before initialize'
	}
	if _ := estimate_ping_time_between_two_locations(NetworkingPingLocation{}, NetworkingPingLocation{}) {
		assert false, 'estimate_ping_time_between_two_locations should fail before initialize'
	}
	if _ := estimate_ping_time_from_local_host(NetworkingPingLocation{}) {
		assert false, 'estimate_ping_time_from_local_host should fail before initialize'
	}
	if _ := convert_ping_location_to_string(NetworkingPingLocation{}) {
		assert false, 'convert_ping_location_to_string should fail before initialize'
	}
	if _ := parse_ping_location_string('x') {
		assert false, 'parse_ping_location_string should fail before initialize'
	}
	if _ := check_ping_data_up_to_date(1) {
		assert false, 'check_ping_data_up_to_date should fail before initialize'
	}
	if _ := get_ping_to_data_center(0) {
		assert false, 'get_ping_to_data_center should fail before initialize'
	}
	if _ := get_direct_ping_to_pop(0) {
		assert false, 'get_direct_ping_to_pop should fail before initialize'
	}
	if _ := get_networking_pop_count() {
		assert false, 'get_networking_pop_count should fail before initialize'
	}
	if _ := get_networking_pop_list() {
		assert false, 'get_networking_pop_list should fail before initialize'
	}
	if _ := get_networking_local_timestamp() {
		assert false, 'get_networking_local_timestamp should fail before initialize'
	}
	if _ := set_networking_debug_output_function(net_debug_output_warning, unsafe { nil }) {
		assert false, 'set_networking_debug_output_function should fail before initialize'
	}
	if _ := is_fake_ipv4(0) {
		assert false, 'is_fake_ipv4 should fail before initialize'
	}
	if _ := get_ipv4_fake_ip_type(0) {
		assert false, 'get_ipv4_fake_ip_type should fail before initialize'
	}
	if _ := get_real_identity_for_fake_ip(NetworkingIPAddr{}) {
		assert false, 'get_real_identity_for_fake_ip should fail before initialize'
	}
	if _ := set_global_networking_config_int32(net_config_timeout_initial, 1000) {
		assert false, 'set_global_networking_config_int32 should fail before initialize'
	}
	if _ := set_global_networking_config_float(net_config_timeout_initial, 1) {
		assert false, 'set_global_networking_config_float should fail before initialize'
	}
	if _ := set_global_networking_config_string(net_config_timeout_initial, '1') {
		assert false, 'set_global_networking_config_string should fail before initialize'
	}
	if _ := set_global_networking_config_ptr(net_config_callback_connection_status_changed, unsafe { nil }) {
		assert false, 'set_global_networking_config_ptr should fail before initialize'
	}
	if _ := set_connection_networking_config_int32(0, net_config_timeout_initial, 1000) {
		assert false, 'set_connection_networking_config_int32 should fail before initialize'
	}
	if _ := set_connection_networking_config_float(0, net_config_timeout_initial, 1) {
		assert false, 'set_connection_networking_config_float should fail before initialize'
	}
	if _ := set_connection_networking_config_string(0, net_config_timeout_initial, '1') {
		assert false, 'set_connection_networking_config_string should fail before initialize'
	}
	if _ := set_global_callback_connection_status_changed(unsafe { nil }) {
		assert false, 'set_global_callback_connection_status_changed should fail before initialize'
	}
	if _ := set_global_callback_authentication_status_changed(unsafe { nil }) {
		assert false, 'set_global_callback_authentication_status_changed should fail before initialize'
	}
	if _ := set_global_callback_relay_network_status_changed(unsafe { nil }) {
		assert false, 'set_global_callback_relay_network_status_changed should fail before initialize'
	}
	if _ := set_global_callback_fake_ip_result(unsafe { nil }) {
		assert false, 'set_global_callback_fake_ip_result should fail before initialize'
	}
	if _ := set_global_callback_messages_session_request(unsafe { nil }) {
		assert false, 'set_global_callback_messages_session_request should fail before initialize'
	}
	if _ := set_global_callback_messages_session_failed(unsafe { nil }) {
		assert false, 'set_global_callback_messages_session_failed should fail before initialize'
	}
	if _ := set_networking_config_value(net_config_timeout_initial, net_config_scope_global, 0,
		net_config_int32, unsafe { nil }) {
		assert false, 'set_networking_config_value should fail before initialize'
	}
	if _ := set_networking_config_value_struct(NetworkingConfigValue{}, net_config_scope_global,
		0) {
		assert false, 'set_networking_config_value_struct should fail before initialize'
	}
	if _ := get_networking_config_value(net_config_timeout_initial, net_config_scope_global, 0) {
		assert false, 'get_networking_config_value should fail before initialize'
	}
	if _ := get_networking_config_value_info(net_config_timeout_initial) {
		assert false, 'get_networking_config_value_info should fail before initialize'
	}
	if _ := iterate_generic_editable_config_values(0, false) {
		assert false, 'iterate_generic_editable_config_values should fail before initialize'
	}
	if _ := networking_utils_ip_addr_to_string(NetworkingIPAddr{}, true) {
		assert false, 'networking_utils_ip_addr_to_string should fail before initialize'
	}
	if _ := networking_utils_ip_addr_parse_string('127.0.0.1:1') {
		assert false, 'networking_utils_ip_addr_parse_string should fail before initialize'
	}
	if _ := networking_utils_ip_addr_fake_ip_type(NetworkingIPAddr{}) {
		assert false, 'networking_utils_ip_addr_fake_ip_type should fail before initialize'
	}
	if _ := networking_utils_identity_to_string(NetworkingIdentity{}) {
		assert false, 'networking_utils_identity_to_string should fail before initialize'
	}
	if _ := networking_utils_identity_parse_string('steamid:1') {
		assert false, 'networking_utils_identity_parse_string should fail before initialize'
	}
	if _ := init_html_surface() {
		assert false, 'init_html_surface should fail before initialize'
	}
	if _ := shutdown_html_surface() {
		assert false, 'shutdown_html_surface should fail before initialize'
	}
	if _ := create_html_browser('steamworks-v', '') {
		assert false, 'create_html_browser should fail before initialize'
	}
	if _ := remove_html_browser(0) {
		assert false, 'remove_html_browser should fail before initialize'
	}
	if _ := load_html_url(0, 'about:blank', '') {
		assert false, 'load_html_url should fail before initialize'
	}
	if _ := set_html_browser_size(0, 640, 480) {
		assert false, 'set_html_browser_size should fail before initialize'
	}
	if _ := stop_html_load(0) {
		assert false, 'stop_html_load should fail before initialize'
	}
	if _ := reload_html_browser(0) {
		assert false, 'reload_html_browser should fail before initialize'
	}
	if _ := html_browser_go_back(0) {
		assert false, 'html_browser_go_back should fail before initialize'
	}
	if _ := html_browser_go_forward(0) {
		assert false, 'html_browser_go_forward should fail before initialize'
	}
	if _ := add_html_header(0, 'X-Test', '1') {
		assert false, 'add_html_header should fail before initialize'
	}
	if _ := execute_html_javascript(0, 'void 0') {
		assert false, 'execute_html_javascript should fail before initialize'
	}
	if _ := html_mouse_up(0, html_mouse_button_left) {
		assert false, 'html_mouse_up should fail before initialize'
	}
	if _ := html_mouse_down(0, html_mouse_button_left) {
		assert false, 'html_mouse_down should fail before initialize'
	}
	if _ := html_mouse_double_click(0, html_mouse_button_left) {
		assert false, 'html_mouse_double_click should fail before initialize'
	}
	if _ := html_mouse_move(0, 0, 0) {
		assert false, 'html_mouse_move should fail before initialize'
	}
	if _ := html_mouse_wheel(0, 1) {
		assert false, 'html_mouse_wheel should fail before initialize'
	}
	if _ := html_key_down(0, 65, html_key_modifier_none, false) {
		assert false, 'html_key_down should fail before initialize'
	}
	if _ := html_key_up(0, 65, html_key_modifier_none) {
		assert false, 'html_key_up should fail before initialize'
	}
	if _ := html_key_char(0, 65, html_key_modifier_none) {
		assert false, 'html_key_char should fail before initialize'
	}
	if _ := set_html_horizontal_scroll(0, 0) {
		assert false, 'set_html_horizontal_scroll should fail before initialize'
	}
	if _ := set_html_vertical_scroll(0, 0) {
		assert false, 'set_html_vertical_scroll should fail before initialize'
	}
	if _ := set_html_key_focus(0, true) {
		assert false, 'set_html_key_focus should fail before initialize'
	}
	if _ := view_html_source(0) {
		assert false, 'view_html_source should fail before initialize'
	}
	if _ := copy_html_to_clipboard(0) {
		assert false, 'copy_html_to_clipboard should fail before initialize'
	}
	if _ := paste_html_from_clipboard(0) {
		assert false, 'paste_html_from_clipboard should fail before initialize'
	}
	if _ := find_html_text(0, 'steam', false, false) {
		assert false, 'find_html_text should fail before initialize'
	}
	if _ := stop_html_find(0) {
		assert false, 'stop_html_find should fail before initialize'
	}
	if _ := get_html_link_at_position(0, 0, 0) {
		assert false, 'get_html_link_at_position should fail before initialize'
	}
	if _ := set_html_cookie('localhost', 'k', 'v', '/', 0, false, false) {
		assert false, 'set_html_cookie should fail before initialize'
	}
	if _ := set_html_page_scale_factor(0, 1, 0, 0) {
		assert false, 'set_html_page_scale_factor should fail before initialize'
	}
	if _ := set_html_background_mode(0, false) {
		assert false, 'set_html_background_mode should fail before initialize'
	}
	if _ := set_html_dpi_scaling_factor(0, 1) {
		assert false, 'set_html_dpi_scaling_factor should fail before initialize'
	}
	if _ := open_html_developer_tools(0) {
		assert false, 'open_html_developer_tools should fail before initialize'
	}
	if _ := allow_html_start_request(0, true) {
		assert false, 'allow_html_start_request should fail before initialize'
	}
	if _ := html_js_dialog_response(0, true) {
		assert false, 'html_js_dialog_response should fail before initialize'
	}
	if _ := html_file_load_dialog_response(0, []string{}) {
		assert false, 'html_file_load_dialog_response should fail before initialize'
	}
	if _ := get_inventory_result_status(0) {
		assert false, 'get_inventory_result_status should fail before initialize'
	}
	if _ := get_inventory_result_items(0) {
		assert false, 'get_inventory_result_items should fail before initialize'
	}
	if _ := get_inventory_result_item_property(0, 0, 'name') {
		assert false, 'get_inventory_result_item_property should fail before initialize'
	}
	if _ := get_inventory_result_timestamp(0) {
		assert false, 'get_inventory_result_timestamp should fail before initialize'
	}
	if _ := check_inventory_result_steam_id(0, 0) {
		assert false, 'check_inventory_result_steam_id should fail before initialize'
	}
	if _ := destroy_inventory_result(0) {
		assert false, 'destroy_inventory_result should fail before initialize'
	}
	if _ := get_all_inventory_items() {
		assert false, 'get_all_inventory_items should fail before initialize'
	}
	if _ := get_inventory_items_by_id([]u64{}) {
		assert false, 'get_inventory_items_by_id should fail before initialize'
	}
	if _ := serialize_inventory_result(0) {
		assert false, 'serialize_inventory_result should fail before initialize'
	}
	if _ := deserialize_inventory_result([]u8{}) {
		assert false, 'deserialize_inventory_result should fail before initialize'
	}
	if _ := generate_inventory_items([]i32{}, []u32{}) {
		assert false, 'generate_inventory_items should fail before initialize'
	}
	if _ := grant_inventory_promo_items() {
		assert false, 'grant_inventory_promo_items should fail before initialize'
	}
	if _ := add_inventory_promo_item(1) {
		assert false, 'add_inventory_promo_item should fail before initialize'
	}
	if _ := add_inventory_promo_items([]i32{}) {
		assert false, 'add_inventory_promo_items should fail before initialize'
	}
	if _ := consume_inventory_item(0, 1) {
		assert false, 'consume_inventory_item should fail before initialize'
	}
	if _ := exchange_inventory_items([]i32{}, []u32{}, []u64{}, []u32{}) {
		assert false, 'exchange_inventory_items should fail before initialize'
	}
	if _ := transfer_inventory_item_quantity(0, 1, inventory_item_instance_invalid) {
		assert false, 'transfer_inventory_item_quantity should fail before initialize'
	}
	if _ := send_inventory_item_drop_heartbeat() {
		assert false, 'send_inventory_item_drop_heartbeat should fail before initialize'
	}
	if _ := trigger_inventory_item_drop(1) {
		assert false, 'trigger_inventory_item_drop should fail before initialize'
	}
	if _ := trade_inventory_items(0, []u64{}, []u32{}, []u64{}, []u32{}) {
		assert false, 'trade_inventory_items should fail before initialize'
	}
	if _ := load_inventory_item_definitions() {
		assert false, 'load_inventory_item_definitions should fail before initialize'
	}
	if _ := get_inventory_item_definition_ids() {
		assert false, 'get_inventory_item_definition_ids should fail before initialize'
	}
	if _ := get_inventory_item_definition_property(1, 'name') {
		assert false, 'get_inventory_item_definition_property should fail before initialize'
	}
	if _ := request_eligible_inventory_promo_item_definitions(0) {
		assert false, 'request_eligible_inventory_promo_item_definitions should fail before initialize'
	}
	if _ := get_eligible_inventory_promo_item_definitions(0) {
		assert false, 'get_eligible_inventory_promo_item_definitions should fail before initialize'
	}
	if _ := start_inventory_purchase([]i32{}, []u32{}) {
		assert false, 'start_inventory_purchase should fail before initialize'
	}
	if _ := request_inventory_prices() {
		assert false, 'request_inventory_prices should fail before initialize'
	}
	if _ := get_inventory_items_with_prices() {
		assert false, 'get_inventory_items_with_prices should fail before initialize'
	}
	if _ := get_inventory_item_price(1) {
		assert false, 'get_inventory_item_price should fail before initialize'
	}
	if _ := start_inventory_update_properties() {
		assert false, 'start_inventory_update_properties should fail before initialize'
	}
	if _ := remove_inventory_property(0, 0, 'tag') {
		assert false, 'remove_inventory_property should fail before initialize'
	}
	if _ := set_inventory_property_string(0, 0, 'tag', 'value') {
		assert false, 'set_inventory_property_string should fail before initialize'
	}
	if _ := set_inventory_property_bool(0, 0, 'tag', true) {
		assert false, 'set_inventory_property_bool should fail before initialize'
	}
	if _ := set_inventory_property_int(0, 0, 'tag', 1) {
		assert false, 'set_inventory_property_int should fail before initialize'
	}
	if _ := set_inventory_property_float(0, 0, 'tag', 1.0) {
		assert false, 'set_inventory_property_float should fail before initialize'
	}
	if _ := submit_inventory_update_properties(0) {
		assert false, 'submit_inventory_update_properties should fail before initialize'
	}
	if _ := inspect_inventory_item('token') {
		assert false, 'inspect_inventory_item should fail before initialize'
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
	if _ := update_avg_rate_stat('FeetTraveled', 0, 1) {
		assert false, 'update_avg_rate_stat should fail before initialize'
	}
	if _ := request_user_stats(0) {
		assert false, 'request_user_stats should fail before initialize'
	}
	if _ := get_user_stat_int(0, 'NumWins') {
		assert false, 'get_user_stat_int should fail before initialize'
	}
	if _ := get_user_stat_float(0, 'FeetTraveled') {
		assert false, 'get_user_stat_float should fail before initialize'
	}
	if _ := reset_all_stats(false) {
		assert false, 'reset_all_stats should fail before initialize'
	}
	if _ := get_number_of_current_players() {
		assert false, 'get_number_of_current_players should fail before initialize'
	}
	if _ := request_global_stats(1) {
		assert false, 'request_global_stats should fail before initialize'
	}
	if _ := get_global_stat_int('NumWins') {
		assert false, 'get_global_stat_int should fail before initialize'
	}
	if _ := get_global_stat_float('FeetTraveled') {
		assert false, 'get_global_stat_float should fail before initialize'
	}
	if _ := get_global_stat_history_int('NumWins', 1) {
		assert false, 'get_global_stat_history_int should fail before initialize'
	}
	if _ := get_global_stat_history_float('FeetTraveled', 1) {
		assert false, 'get_global_stat_history_float should fail before initialize'
	}
	if _ := find_or_create_leaderboard('Feet Traveled', leaderboard_sort_descending, leaderboard_display_numeric) {
		assert false, 'find_or_create_leaderboard should fail before initialize'
	}
	if _ := find_leaderboard('Feet Traveled') {
		assert false, 'find_leaderboard should fail before initialize'
	}
	if _ := get_leaderboard_name(0) {
		assert false, 'get_leaderboard_name should fail before initialize'
	}
	if _ := get_leaderboard_entry_count(0) {
		assert false, 'get_leaderboard_entry_count should fail before initialize'
	}
	if _ := get_leaderboard_sort_method(0) {
		assert false, 'get_leaderboard_sort_method should fail before initialize'
	}
	if _ := get_leaderboard_display_type(0) {
		assert false, 'get_leaderboard_display_type should fail before initialize'
	}
	if _ := download_leaderboard_entries(0, leaderboard_request_global, 1, 10) {
		assert false, 'download_leaderboard_entries should fail before initialize'
	}
	if _ := download_leaderboard_entries_for_users(0, [u64(1)]) {
		assert false, 'download_leaderboard_entries_for_users should fail before initialize'
	}
	if _ := get_downloaded_leaderboard_entry(0, 0) {
		assert false, 'get_downloaded_leaderboard_entry should fail before initialize'
	}
	if _ := upload_leaderboard_score(0, leaderboard_upload_keep_best, 0, []i32{}) {
		assert false, 'upload_leaderboard_score should fail before initialize'
	}
	if _ := attach_leaderboard_ugc(0, 0) {
		assert false, 'attach_leaderboard_ugc should fail before initialize'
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
	if _ := get_achievement_icon('ACH_WIN_ONE_GAME') {
		assert false, 'get_achievement_icon should fail before initialize'
	}
	if _ := get_user_achievement(0, 'ACH_WIN_ONE_GAME') {
		assert false, 'get_user_achievement should fail before initialize'
	}
	if _ := get_user_achievement_unlock_time(0, 'ACH_WIN_ONE_GAME') {
		assert false, 'get_user_achievement_unlock_time should fail before initialize'
	}
	if _ := request_global_achievement_percentages() {
		assert false, 'request_global_achievement_percentages should fail before initialize'
	}
	if _ := get_most_achieved_achievement_info() {
		assert false, 'get_most_achieved_achievement_info should fail before initialize'
	}
	if _ := get_next_most_achieved_achievement_info(0) {
		assert false, 'get_next_most_achieved_achievement_info should fail before initialize'
	}
	if _ := get_achievement_achieved_percent('ACH_WIN_ONE_GAME') {
		assert false, 'get_achievement_achieved_percent should fail before initialize'
	}
	if _ := get_achievement_progress_limits_int('ACH_WIN_ONE_GAME') {
		assert false, 'get_achievement_progress_limits_int should fail before initialize'
	}
	if _ := get_achievement_progress_limits_float('ACH_WIN_ONE_GAME') {
		assert false, 'get_achievement_progress_limits_float should fail before initialize'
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
	if _ := write_cloud_file_async('save.dat', []u8{}) {
		assert false, 'write_cloud_file_async should fail before initialize'
	}
	if _ := read_cloud_file_async('save.dat', 0, 1) {
		assert false, 'read_cloud_file_async should fail before initialize'
	}
	if _ := complete_cloud_file_read_async(0, 1) {
		assert false, 'complete_cloud_file_read_async should fail before initialize'
	}
	if _ := share_cloud_file('save.dat') {
		assert false, 'share_cloud_file should fail before initialize'
	}
	if _ := open_cloud_file_write_stream('save.dat') {
		assert false, 'open_cloud_file_write_stream should fail before initialize'
	}
	if _ := write_cloud_file_stream_chunk(0, []u8{}) {
		assert false, 'write_cloud_file_stream_chunk should fail before initialize'
	}
	if _ := close_cloud_file_write_stream(0) {
		assert false, 'close_cloud_file_write_stream should fail before initialize'
	}
	if _ := cancel_cloud_file_write_stream(0) {
		assert false, 'cancel_cloud_file_write_stream should fail before initialize'
	}
	if _ := download_cloud_ugc(0, 0) {
		assert false, 'download_cloud_ugc should fail before initialize'
	}
	if _ := get_cloud_ugc_download_progress(0) {
		assert false, 'get_cloud_ugc_download_progress should fail before initialize'
	}
	if _ := get_cloud_ugc_details(0) {
		assert false, 'get_cloud_ugc_details should fail before initialize'
	}
	if _ := read_cloud_ugc(0, 1, 0, cloud_ugc_read_close) {
		assert false, 'read_cloud_ugc should fail before initialize'
	}
	if _ := get_cached_cloud_ugc_count() {
		assert false, 'get_cached_cloud_ugc_count should fail before initialize'
	}
	if _ := get_cached_cloud_ugc_handle(0) {
		assert false, 'get_cached_cloud_ugc_handle should fail before initialize'
	}
	if _ := download_cloud_ugc_to_location(0, '/tmp/ugc', 0) {
		assert false, 'download_cloud_ugc_to_location should fail before initialize'
	}
	if _ := get_cloud_local_file_change_count() {
		assert false, 'get_cloud_local_file_change_count should fail before initialize'
	}
	if _ := get_cloud_local_file_change(0) {
		assert false, 'get_cloud_local_file_change should fail before initialize'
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
	if _ := request_game_server_user_stats(0) {
		assert false, 'request_game_server_user_stats should fail before initialize'
	}
	if _ := get_game_server_user_stat_int(0, 'stat') {
		assert false, 'get_game_server_user_stat_int should fail before initialize'
	}
	if _ := get_game_server_user_stat_float(0, 'stat') {
		assert false, 'get_game_server_user_stat_float should fail before initialize'
	}
	if _ := get_game_server_user_achievement(0, 'ach') {
		assert false, 'get_game_server_user_achievement should fail before initialize'
	}
	if _ := set_game_server_user_stat_int(0, 'stat', 1) {
		assert false, 'set_game_server_user_stat_int should fail before initialize'
	}
	if _ := set_game_server_user_stat_float(0, 'stat', 1.0) {
		assert false, 'set_game_server_user_stat_float should fail before initialize'
	}
	if _ := update_game_server_user_avg_rate_stat(0, 'stat', 1.0, 1.0) {
		assert false, 'update_game_server_user_avg_rate_stat should fail before initialize'
	}
	if _ := set_game_server_user_achievement(0, 'ach') {
		assert false, 'set_game_server_user_achievement should fail before initialize'
	}
	if _ := clear_game_server_user_achievement(0, 'ach') {
		assert false, 'clear_game_server_user_achievement should fail before initialize'
	}
	if _ := store_game_server_user_stats(0) {
		assert false, 'store_game_server_user_stats should fail before initialize'
	}
	if _ := decrypt_encrypted_app_ticket([]u8{}, []u8{len: encrypted_app_ticket_key_len}) {
		assert false, 'decrypt_encrypted_app_ticket should fail for an empty ticket'
	}
	if _ := decrypt_encrypted_app_ticket([u8(1), 2, 3], [u8(1), 2, 3]) {
		assert false, 'decrypt_encrypted_app_ticket should fail for a short key'
	}
	if _ := is_encrypted_app_ticket_for_app([]u8{}, 480) {
		assert false, 'is_encrypted_app_ticket_for_app should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_issue_time([]u8{}) {
		assert false, 'get_encrypted_app_ticket_issue_time should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_steam_id([]u8{}) {
		assert false, 'get_encrypted_app_ticket_steam_id should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_app_id([]u8{}) {
		assert false, 'get_encrypted_app_ticket_app_id should fail for an empty ticket'
	}
	if _ := encrypted_app_ticket_user_owns_app([]u8{}, 480) {
		assert false, 'encrypted_app_ticket_user_owns_app should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_vac_banned([]u8{}) {
		assert false, 'is_encrypted_app_ticket_vac_banned should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_app_defined_value([]u8{}) {
		assert false, 'get_encrypted_app_ticket_app_defined_value should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_user_data([]u8{}) {
		assert false, 'get_encrypted_app_ticket_user_data should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_signed([]u8{}, [u8(1)]) {
		assert false, 'is_encrypted_app_ticket_signed should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_license_borrowed([]u8{}) {
		assert false, 'is_encrypted_app_ticket_license_borrowed should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_license_temporary([]u8{}) {
		assert false, 'is_encrypted_app_ticket_license_temporary should fail for an empty ticket'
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

fn test_leaderboard_find_result_parses_payload() {
	mut data := []u8{len: 12}
	leaderboard := u64(123456789)
	unsafe {
		*(&u64(data.data)) = leaderboard
		data[8] = 1
	}
	callback := Callback{
		id:   callback_leaderboard_find_result
		data: data
	}
	parsed := callback.leaderboard_find_result() or {
		assert false, 'leaderboard_find_result should parse a 12-byte payload'
		return
	}
	assert parsed.leaderboard == leaderboard
	assert parsed.found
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

fn test_inventory_result_ready_parses_payload() {
	mut data := []u8{len: 8}
	handle := i32(3)
	result := i32(1)
	unsafe {
		*(&i32(data.data)) = handle
		*(&i32(u64(data.data) + 4)) = result
	}
	callback := Callback{
		id:   callback_inventory_result_ready
		data: data
	}
	parsed := callback.inventory_result_ready() or {
		assert false, 'inventory_result_ready should parse an 8-byte payload'
		return
	}
	assert parsed.result_handle == handle
	assert parsed.result == result
}

fn test_inventory_request_prices_result_parses_payload() {
	mut data := []u8{len: 8}
	result := i32(1)
	unsafe {
		*(&i32(data.data)) = result
		data[4] = `U`
		data[5] = `S`
		data[6] = `D`
		data[7] = 0
	}
	callback := Callback{
		id:   callback_inventory_request_prices_result
		data: data
	}
	parsed := callback.inventory_request_prices_result() or {
		assert false, 'inventory_request_prices_result should parse an 8-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.currency == 'USD'
}

fn test_get_auth_session_ticket_response_parses_payload() {
	mut data := []u8{len: 8}
	ticket := u32(7)
	result := i32(1)
	unsafe {
		*(&u32(data.data)) = ticket
		*(&i32(u64(data.data) + 4)) = result
	}
	callback := Callback{
		id:   callback_get_auth_session_ticket_response
		data: data
	}
	parsed := callback.get_auth_session_ticket_response() or {
		assert false, 'get_auth_session_ticket_response should parse an 8-byte payload'
		return
	}
	assert parsed.ticket == ticket
	assert parsed.result == result
}

fn test_validate_auth_ticket_response_parses_payload() {
	mut data := []u8{len: 20}
	steam_id := u64(76561198409417758)
	response := i32(0)
	owner := u64(76561198409417758)
	unsafe {
		*(&u64(data.data)) = steam_id
		*(&i32(u64(data.data) + 8)) = response
		*(&u64(u64(data.data) + 12)) = owner
	}
	callback := Callback{
		id:   callback_validate_auth_ticket_response
		data: data
	}
	parsed := callback.validate_auth_ticket_response() or {
		assert false, 'validate_auth_ticket_response should parse a 20-byte payload'
		return
	}
	assert parsed.steam_id == steam_id
	assert parsed.response == response
	assert parsed.owner_steam_id == owner
}

fn test_screenshot_ready_parses_payload() {
	mut data := []u8{len: 8}
	handle := u32(9)
	result := i32(1)
	unsafe {
		*(&u32(data.data)) = handle
		*(&i32(u64(data.data) + 4)) = result
	}
	callback := Callback{
		id:   callback_screenshot_ready
		data: data
	}
	parsed := callback.screenshot_ready() or {
		assert false, 'screenshot_ready should parse an 8-byte payload'
		return
	}
	assert parsed.handle == handle
	assert parsed.result == result
}

fn test_http_request_completed_parses_payload() {
	mut data := []u8{len: 24}
	request := u32(11)
	context := u64(42)
	status := i32(200)
	body_size := u32(128)
	unsafe {
		*(&u32(data.data)) = request
		*(&u64(u64(data.data) + 4)) = context
		data[12] = 1
		*(&i32(u64(data.data) + 16)) = status
		*(&u32(u64(data.data) + 20)) = body_size
	}
	callback := Callback{
		id:   callback_http_request_completed
		data: data
	}
	parsed := callback.http_request_completed() or {
		assert false, 'http_request_completed should parse a 24-byte payload'
		return
	}
	assert parsed.request == request
	assert parsed.context == context
	assert parsed.successful
	assert parsed.status == status
	assert parsed.body_size == body_size
}

fn test_low_battery_power_parses_payload() {
	callback := Callback{
		id:   callback_low_battery_power
		data: [u8(7)]
	}
	parsed := callback.low_battery_power() or {
		assert false, 'low_battery_power should parse a 1-byte payload'
		return
	}
	assert parsed.minutes_left == 7
}

fn test_gamepad_text_input_dismissed_parses_payload() {
	mut data := []u8{len: 12}
	length := u32(5)
	app_id := u32(480)
	unsafe {
		data[0] = 1
		*(&u32(u64(data.data) + 4)) = length
		*(&u32(u64(data.data) + 8)) = app_id
	}
	callback := Callback{
		id:   callback_gamepad_text_input_dismissed
		data: data
	}
	parsed := callback.gamepad_text_input_dismissed() or {
		assert false, 'gamepad_text_input_dismissed should parse a 12-byte payload'
		return
	}
	assert parsed.submitted
	assert parsed.length == length
	assert parsed.app_id == app_id
}

fn test_input_configuration_loaded_parses_payload() {
	mut data := []u8{len: 32}
	app_id := u32(480)
	handle := u64(11)
	creator := u64(22)
	major := u32(3)
	minor := u32(4)
	unsafe {
		*(&u32(data.data)) = app_id
		*(&u64(u64(data.data) + 4)) = handle
		*(&u64(u64(data.data) + 12)) = creator
		*(&u32(u64(data.data) + 20)) = major
		*(&u32(u64(data.data) + 24)) = minor
		data[28] = 1
		data[29] = 0
	}
	callback := Callback{
		id:   callback_input_configuration_loaded
		data: data
	}
	parsed := callback.input_configuration_loaded() or {
		assert false, 'input_configuration_loaded should parse a 32-byte payload'
		return
	}
	assert parsed.app_id == app_id
	assert parsed.handle == handle
	assert parsed.mapping_creator == creator
	assert parsed.major_revision == major
	assert parsed.minor_revision == minor
	assert parsed.uses_steam_input
	assert !parsed.uses_gamepad_api
}

fn test_input_gamepad_slot_change_parses_payload() {
	mut data := []u8{len: 24}
	app_id := u32(480)
	handle := u64(11)
	device_type := i32(3)
	old_slot := i32(-1)
	new_slot := i32(0)
	unsafe {
		*(&u32(data.data)) = app_id
		*(&u64(u64(data.data) + 4)) = handle
		*(&i32(u64(data.data) + 12)) = device_type
		*(&i32(u64(data.data) + 16)) = old_slot
		*(&i32(u64(data.data) + 20)) = new_slot
	}
	callback := Callback{
		id:   callback_input_gamepad_slot_change
		data: data
	}
	parsed := callback.input_gamepad_slot_change() or {
		assert false, 'input_gamepad_slot_change should parse a 24-byte payload'
		return
	}
	assert parsed.app_id == app_id
	assert parsed.handle == handle
	assert parsed.device_type == device_type
	assert parsed.old_slot == old_slot
	assert parsed.new_slot == new_slot
}

fn test_music_volume_changed_parses_payload() {
	mut data := []u8{len: 4}
	volume := f32(0.25)
	unsafe {
		*(&f32(data.data)) = volume
	}
	callback := Callback{
		id:   callback_music_volume_changed
		data: data
	}
	parsed := callback.music_volume_changed() or {
		assert false, 'music_volume_changed should parse a 4-byte payload'
		return
	}
	assert parsed.volume == volume
}

fn test_video_url_result_parses_payload() {
	mut data := []u8{len: 264}
	result := i32(1)
	app_id := u32(480)
	unsafe {
		*(&i32(data.data)) = result
		*(&u32(u64(data.data) + 4)) = app_id
		data[8] = `h`
		data[9] = `t`
		data[10] = `t`
		data[11] = `p`
	}
	callback := Callback{
		id:   callback_video_url_result
		data: data
	}
	parsed := callback.video_url_result() or {
		assert false, 'video_url_result should parse a 264-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.app_id == app_id
	assert parsed.url == 'http'
}

fn test_opf_settings_result_parses_payload() {
	mut data := []u8{len: 8}
	result := i32(1)
	app_id := u32(480)
	unsafe {
		*(&i32(data.data)) = result
		*(&u32(u64(data.data) + 4)) = app_id
	}
	callback := Callback{
		id:   callback_opf_settings_result
		data: data
	}
	parsed := callback.opf_settings_result() or {
		assert false, 'opf_settings_result should parse an 8-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.app_id == app_id
}

fn test_join_party_parses_payload() {
	mut data := []u8{len: 276}
	result := i32(1)
	beacon := u64(11)
	owner := u64(22)
	unsafe {
		*(&i32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = beacon
		*(&u64(u64(data.data) + 12)) = owner
		data[20] = `+`
		data[21] = `c`
	}
	callback := Callback{
		id:   callback_join_party
		data: data
	}
	parsed := callback.join_party() or {
		assert false, 'join_party should parse a 276-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.beacon == beacon
	assert parsed.owner == owner
	assert parsed.connect_string == '+c'
}

fn test_create_party_beacon_parses_payload() {
	mut data := []u8{len: 12}
	result := i32(1)
	beacon := u64(33)
	unsafe {
		*(&i32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = beacon
	}
	callback := Callback{
		id:   callback_create_party_beacon
		data: data
	}
	parsed := callback.create_party_beacon() or {
		assert false, 'create_party_beacon should parse a 12-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.beacon == beacon
}

fn test_party_reservation_parses_payload() {
	mut data := []u8{len: 16}
	beacon := u64(44)
	joiner := u64(55)
	unsafe {
		*(&u64(data.data)) = beacon
		*(&u64(u64(data.data) + 8)) = joiner
	}
	callback := Callback{
		id:   callback_party_reservation
		data: data
	}
	parsed := callback.party_reservation() or {
		assert false, 'party_reservation should parse a 16-byte payload'
		return
	}
	assert parsed.beacon == beacon
	assert parsed.joiner == joiner
}

fn test_parse_remote_play_input_reads_mouse_motion() {
	mut data := []u8{len: 64}
	session_id := u32(17)
	kind := i32(remote_play_input_mouse_motion)
	mouse_x := f32(0.25)
	mouse_y := f32(0.75)
	delta_x := i32(3)
	delta_y := i32(-2)
	unsafe {
		*(&u32(data.data)) = session_id
		*(&i32(u64(data.data) + 4)) = kind
		data[8] = 1
		*(&f32(u64(data.data) + 12)) = mouse_x
		*(&f32(u64(data.data) + 16)) = mouse_y
		*(&i32(u64(data.data) + 20)) = delta_x
		*(&i32(u64(data.data) + 24)) = delta_y
	}
	parsed := parse_remote_play_input(data, 0)
	assert parsed.session_id == session_id
	assert parsed.kind == kind
	assert parsed.mouse_absolute
	assert parsed.mouse_x == mouse_x
	assert parsed.mouse_y == mouse_y
	assert parsed.mouse_delta_x == delta_x
	assert parsed.mouse_delta_y == delta_y
}

fn test_remote_play_session_connected_parses_payload() {
	mut data := []u8{len: 4}
	session_id := u32(17)
	unsafe {
		*(&u32(data.data)) = session_id
	}
	callback := Callback{
		id:   callback_remote_play_session_connected
		data: data
	}
	parsed := callback.remote_play_session_connected() or {
		assert false, 'remote_play_session_connected should parse a 4-byte payload'
		return
	}
	assert parsed.session_id == session_id
}

fn test_remote_play_session_avatar_loaded_parses_payload() {
	mut data := []u8{len: 16}
	session_id := u32(17)
	image := i32(3)
	width := i32(32)
	height := i32(32)
	unsafe {
		*(&u32(data.data)) = session_id
		*(&i32(u64(data.data) + 4)) = image
		*(&i32(u64(data.data) + 8)) = width
		*(&i32(u64(data.data) + 12)) = height
	}
	callback := Callback{
		id:   callback_remote_play_session_avatar_loaded
		data: data
	}
	parsed := callback.remote_play_session_avatar_loaded() or {
		assert false, 'remote_play_session_avatar_loaded should parse a 16-byte payload'
		return
	}
	assert parsed.session_id == session_id
	assert parsed.image == image
	assert parsed.width == width
	assert parsed.height == height
}

fn test_remote_play_together_guest_invite_parses_payload() {
	mut data := []u8{len: 1024}
	data[0] = `s`
	data[1] = `t`
	data[2] = `e`
	data[3] = `a`
	data[4] = `m`
	callback := Callback{
		id:   callback_remote_play_together_guest_invite
		data: data
	}
	parsed := callback.remote_play_together_guest_invite() or {
		assert false, 'remote_play_together_guest_invite should parse a 1024-byte payload'
		return
	}
	assert parsed.connect_url == 'steam'
}

fn test_timeline_game_phase_recording_exists_parses_payload() {
	mut data := []u8{len: 88}
	recording_ms := u64(1200)
	longest_clip_ms := u64(400)
	clip_count := u32(2)
	screenshot_count := u32(3)
	data[0] = `p`
	data[1] = `1`
	unsafe {
		*(&u64(u64(data.data) + 64)) = recording_ms
		*(&u64(u64(data.data) + 72)) = longest_clip_ms
		*(&u32(u64(data.data) + 80)) = clip_count
		*(&u32(u64(data.data) + 84)) = screenshot_count
	}
	callback := Callback{
		id:   callback_timeline_game_phase_recording_exists
		data: data
	}
	parsed := callback.timeline_game_phase_recording_exists() or {
		assert false, 'timeline_game_phase_recording_exists should parse an 88-byte payload'
		return
	}
	assert parsed.phase_id == 'p1'
	assert parsed.recording_ms == recording_ms
	assert parsed.longest_clip_ms == longest_clip_ms
	assert parsed.clip_count == clip_count
	assert parsed.screenshot_count == screenshot_count
}

fn test_timeline_event_recording_exists_parses_payload() {
	mut data := []u8{len: 12}
	event_id := u64(99)
	unsafe {
		*(&u64(data.data)) = event_id
	}
	data[8] = 1
	callback := Callback{
		id:   callback_timeline_event_recording_exists
		data: data
	}
	parsed := callback.timeline_event_recording_exists() or {
		assert false, 'timeline_event_recording_exists should parse a 12-byte payload'
		return
	}
	assert parsed.event_id == event_id
	assert parsed.recording_exists
}

fn test_html_browser_ready_parses_payload() {
	mut data := []u8{len: 4}
	browser := u32(9)
	unsafe {
		*(&u32(data.data)) = browser
	}
	callback := Callback{
		id:   callback_html_browser_ready
		data: data
	}
	parsed := callback.html_browser_ready() or {
		assert false, 'html_browser_ready should parse a 4-byte payload'
		return
	}
	assert parsed.browser == browser
}

fn test_html_start_request_parses_stabilized_payload() {
	mut data := []u8{len: 32}
	url := 'https://example.com'
	unsafe {
		*(&u32(data.data)) = 3
		*(&u64(u64(data.data) + 4)) = 32
	}
	data << url.bytes()
	data << u8(0)
	callback := Callback{
		id:   callback_html_start_request
		data: data
	}
	parsed := callback.html_start_request() or {
		assert false, 'html_start_request should parse a stabilized payload'
		return
	}
	assert parsed.browser == 3
	assert parsed.url == url
}

fn test_html_finished_request_parses_stabilized_payload() {
	mut data := []u8{len: 20}
	url := 'data:text/html,ok'
	title := 'steamworks-v'
	unsafe {
		*(&u32(data.data)) = 5
		*(&u64(u64(data.data) + 4)) = 20
		*(&u64(u64(data.data) + 12)) = 20 + u64(url.len) + 1
	}
	data << url.bytes()
	data << u8(0)
	data << title.bytes()
	data << u8(0)
	callback := Callback{
		id:   callback_html_finished_request
		data: data
	}
	parsed := callback.html_finished_request() or {
		assert false, 'html_finished_request should parse a stabilized payload'
		return
	}
	assert parsed.browser == 5
	assert parsed.url == url
	assert parsed.page_title == title
}

fn test_html_needs_paint_parses_stabilized_payload() {
	mut data := []u8{len: 52}
	unsafe {
		*(&u32(data.data)) = 4
		*(&u64(u64(data.data) + 4)) = 52
		*(&u32(u64(data.data) + 12)) = 1
		*(&u32(u64(data.data) + 16)) = 1
	}
	data << [u8(1), 2, 3, 4]
	callback := Callback{
		id:   callback_html_needs_paint
		data: data
	}
	parsed := callback.html_needs_paint() or {
		assert false, 'html_needs_paint should parse a stabilized payload'
		return
	}
	assert parsed.browser == 4
	assert parsed.wide == 1
	assert parsed.tall == 1
	assert parsed.bgra == [u8(1), 2, 3, 4]
}

fn test_ugc_query_completed_parses_payload() {
	mut data := []u8{len: 280}
	handle := u64(11)
	result := i32(1)
	results := u32(2)
	total := u32(9)
	unsafe {
		*(&u64(data.data)) = handle
		*(&i32(u64(data.data) + 8)) = result
		*(&u32(u64(data.data) + 12)) = results
		*(&u32(u64(data.data) + 16)) = total
		data[20] = 1
		data[21] = `*`
	}
	callback := Callback{
		id:   callback_ugc_query_completed
		data: data
	}
	parsed := callback.ugc_query_completed() or {
		assert false, 'ugc_query_completed should parse a 280-byte payload'
		return
	}
	assert parsed.handle == handle
	assert parsed.result == result
	assert parsed.results == results
	assert parsed.total == total
	assert parsed.cached
	assert parsed.next_cursor == '*'
}

fn test_ugc_item_created_parses_payload() {
	mut data := []u8{len: 16}
	result := i32(1)
	published_file_id := u64(77)
	unsafe {
		*(&i32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = published_file_id
		data[12] = 1
	}
	callback := Callback{
		id:   callback_ugc_item_created
		data: data
	}
	parsed := callback.ugc_item_created() or {
		assert false, 'ugc_item_created should parse a 16-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.published_file_id == published_file_id
	assert parsed.needs_legal
}

fn test_net_connection_status_changed_parses_payload() {
	mut data := []u8{len: 704}
	connection := u32(7)
	old_state := i32(1)
	unsafe {
		*(&u32(data.data)) = connection
		*(&i32(u64(data.data) + 4)) = net_identity_steam_id
		*(&i32(u64(data.data) + 180)) = net_connection_state_connected
		*(&i32(u64(data.data) + 700)) = old_state
	}
	callback := Callback{
		id:   callback_net_connection_status_changed
		data: data
	}
	parsed := callback.net_connection_status_changed() or {
		assert false, 'net_connection_status_changed should parse a 704-byte payload'
		return
	}
	assert parsed.connection == connection
	assert parsed.info.identity_remote.identity_type == net_identity_steam_id
	assert parsed.info.state == net_connection_state_connected
	assert parsed.old_state == old_state
}

fn test_networking_messages_session_request_parses_payload() {
	mut data := []u8{len: 136}
	unsafe {
		*(&i32(data.data)) = net_identity_steam_id
	}
	callback := Callback{
		id:   callback_networking_messages_session_request
		data: data
	}
	parsed := callback.networking_messages_session_request() or {
		assert false, 'networking_messages_session_request should parse a 136-byte payload'
		return
	}
	assert parsed.identity_remote.identity_type == net_identity_steam_id
}

fn test_networking_relay_network_status_parses_payload() {
	mut data := []u8{len: 272}
	unsafe {
		*(&i32(data.data)) = net_availability_current
		*(&i32(u64(data.data) + 4)) = 1
		data[16] = `o`
		data[17] = `k`
	}
	callback := Callback{
		id:   callback_networking_relay_network_status
		data: data
	}
	parsed := callback.networking_relay_network_status() or {
		assert false, 'networking_relay_network_status should parse a 272-byte payload'
		return
	}
	assert parsed.availability == net_availability_current
	assert parsed.ping_measurement_active
	assert parsed.debug_msg == 'ok'
}

fn test_parse_ugc_details_reads_title() {
	mut data := []u8{len: 9772}
	published_file_id := u64(42)
	unsafe {
		*(&u64(data.data)) = published_file_id
		data[24] = `A`
	}
	parsed := parse_ugc_details(data, 0)
	assert parsed.published_file_id == published_file_id
	assert parsed.title == 'A'
}

fn test_steam_server_connect_failure_parses_payload() {
	mut data := []u8{len: 8}
	result := i32(3)
	unsafe {
		*(&i32(data.data)) = result
		data[4] = 1
	}
	callback := Callback{
		id:   callback_steam_server_connect_failure
		data: data
	}
	parsed := callback.steam_server_connect_failure() or {
		assert false, 'steam_server_connect_failure should parse an 8-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.still_retrying
}

fn test_duration_control_parses_payload() {
	mut data := []u8{len: 32}
	app_id := u32(480)
	unsafe {
		*(&i32(data.data)) = 1
		*(&u32(u64(data.data) + 4)) = app_id
		data[8] = 1
		*(&i32(u64(data.data) + 12)) = 120
		*(&i32(u64(data.data) + 24)) = 60
		*(&i32(u64(data.data) + 28)) = 30
	}
	callback := Callback{
		id:   callback_duration_control
		data: data
	}
	parsed := callback.duration_control() or {
		assert false, 'duration_control should parse a 32-byte payload'
		return
	}
	assert parsed.app_id == app_id
	assert parsed.applicable
	assert parsed.seconds_last_5h == 120
	assert parsed.seconds_today == 60
	assert parsed.seconds_remaining == 30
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

fn test_warning_message_hook_queues_payload() {
	C.steam_warning_queue_clear()
	C.steam_warning_message_hook(warning_severity_warning, c'Steam API warning')
	parsed := next_warning_message() or {
		assert false, 'next_warning_message should return the queued warning'
		return
	}
	assert parsed.severity == warning_severity_warning
	assert parsed.message == 'Steam API warning'
	if _ := next_warning_message() {
		assert false, 'next_warning_message should be empty after the last warning'
	}
}

fn test_input_action_event_hook_queues_digital_payload() {
	C.steam_input_action_event_queue_clear()
	mut data := []u8{len: 33}
	controller := u64(7)
	action := u64(11)
	unsafe {
		*(&u64(data.data)) = controller
		*(&i32(u64(data.data) + 8)) = input_action_event_digital
		*(&u64(u64(data.data) + 12)) = action
		data[20] = 1
		data[21] = 1
	}
	C.steam_input_action_event_hook(data.data)
	parsed := next_input_action_event() or {
		assert false, 'next_input_action_event should return the queued digital event'
		return
	}
	assert parsed.controller == controller
	assert parsed.event_type == input_action_event_digital
	assert parsed.action == action
	assert parsed.digital_state
	assert parsed.active
}

fn test_input_action_event_hook_queues_analog_payload() {
	C.steam_input_action_event_queue_clear()
	mut data := []u8{len: 33}
	controller := u64(8)
	action := u64(12)
	unsafe {
		*(&u64(data.data)) = controller
		*(&i32(u64(data.data) + 8)) = input_action_event_analog
		*(&u64(u64(data.data) + 12)) = action
		*(&i32(u64(data.data) + 20)) = 2
		*(&f32(u64(data.data) + 24)) = 0.5
		*(&f32(u64(data.data) + 28)) = -0.25
		data[32] = 1
	}
	C.steam_input_action_event_hook(data.data)
	parsed := next_input_action_event() or {
		assert false, 'next_input_action_event should return the queued analog event'
		return
	}
	assert parsed.controller == controller
	assert parsed.event_type == input_action_event_analog
	assert parsed.action == action
	assert parsed.analog_mode == 2
	assert parsed.analog_x == 0.5
	assert parsed.analog_y == -0.25
	assert parsed.active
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
