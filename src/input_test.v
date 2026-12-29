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

fn test_input_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
