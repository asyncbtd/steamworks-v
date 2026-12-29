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

fn test_http_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
