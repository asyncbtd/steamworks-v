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

fn test_stats_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := get_stat_int('NumWins') {
		assert false, 'get_stat_int should fail before initialize'
	}
	if _ := get_stat_float('FeetTraveled') {
		assert false, 'get_stat_float should fail before initialize'
	}
	if _ := set_stat_int('NumWins', 0) {
		assert false, 'set_stat_int should fail before initialize'
	}
	if _ := set_stat_float('FeetTraveled', 0) {
		assert false, 'set_stat_float should fail before initialize'
	}
	if _ := store_stats() {
		assert false, 'store_stats should fail before initialize'
	}
	if _ := update_avg_rate_stat('FeetTraveled', 0, 1) {
		assert false, 'update_avg_rate_stat should fail before initialize'
	}
	if _ := request_user_stats(0) {
		assert false, 'request_user_stats should fail before initialize'
	}
	if _ := get_user_stat_int(0, 'NumWins') {
		assert false, 'get_user_stat_int should fail before initialize'
	}
	if _ := get_user_stat_float(0, 'FeetTraveled') {
		assert false, 'get_user_stat_float should fail before initialize'
	}
	if _ := reset_all_stats(false) {
		assert false, 'reset_all_stats should fail before initialize'
	}
	if _ := get_number_of_current_players() {
		assert false, 'get_number_of_current_players should fail before initialize'
	}
	if _ := request_global_stats(1) {
		assert false, 'request_global_stats should fail before initialize'
	}
	if _ := get_global_stat_int('NumWins') {
		assert false, 'get_global_stat_int should fail before initialize'
	}
	if _ := get_global_stat_float('FeetTraveled') {
		assert false, 'get_global_stat_float should fail before initialize'
	}
	if _ := get_global_stat_history_int('NumWins', 1) {
		assert false, 'get_global_stat_history_int should fail before initialize'
	}
	if _ := get_global_stat_history_float('FeetTraveled', 1) {
		assert false, 'get_global_stat_history_float should fail before initialize'
	}
}
