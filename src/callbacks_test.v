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

fn test_callbacks_are_empty_before_initialize() {
	if is_ready() {
		shutdown()
	}
	run_callbacks()
	if _ := next_callback() {
		assert false, 'next_callback should be empty before initialize'
	}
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
