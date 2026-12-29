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

fn test_video_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
