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
