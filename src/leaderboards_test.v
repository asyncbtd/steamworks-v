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

fn test_leaderboards_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
