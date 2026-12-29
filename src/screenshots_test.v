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

fn test_screenshots_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
