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

fn test_remote_play_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
