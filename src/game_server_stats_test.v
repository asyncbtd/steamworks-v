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

fn test_game_server_stats_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := request_game_server_user_stats(0) {
		assert false, 'request_game_server_user_stats should fail before initialize'
	}
	if _ := get_game_server_user_stat_int(0, 'stat') {
		assert false, 'get_game_server_user_stat_int should fail before initialize'
	}
	if _ := get_game_server_user_stat_float(0, 'stat') {
		assert false, 'get_game_server_user_stat_float should fail before initialize'
	}
	if _ := get_game_server_user_achievement(0, 'ach') {
		assert false, 'get_game_server_user_achievement should fail before initialize'
	}
	if _ := set_game_server_user_stat_int(0, 'stat', 1) {
		assert false, 'set_game_server_user_stat_int should fail before initialize'
	}
	if _ := set_game_server_user_stat_float(0, 'stat', 1.0) {
		assert false, 'set_game_server_user_stat_float should fail before initialize'
	}
	if _ := update_game_server_user_avg_rate_stat(0, 'stat', 1.0, 1.0) {
		assert false, 'update_game_server_user_avg_rate_stat should fail before initialize'
	}
	if _ := set_game_server_user_achievement(0, 'ach') {
		assert false, 'set_game_server_user_achievement should fail before initialize'
	}
	if _ := clear_game_server_user_achievement(0, 'ach') {
		assert false, 'clear_game_server_user_achievement should fail before initialize'
	}
	if _ := store_game_server_user_stats(0) {
		assert false, 'store_game_server_user_stats should fail before initialize'
	}
}
