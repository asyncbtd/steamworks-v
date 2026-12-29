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

fn test_utils_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
