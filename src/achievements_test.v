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

fn test_achievements_api_requires_initialize() {
	if is_ready() {
		shutdown()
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
}
