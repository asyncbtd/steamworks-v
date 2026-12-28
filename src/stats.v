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

import bridge

// global_stats_history_max_days is the maximum number of daily global stat history values.
pub const global_stats_history_max_days = 60

type SteamAPISteamUserStatsFn = fn () voidptr
type SteamAPIISteamUserStatsGetStatInt32Fn = fn (voidptr, &char, &i32) bool
type SteamAPIISteamUserStatsGetStatFloatFn = fn (voidptr, &char, &f32) bool
type SteamAPIISteamUserStatsSetStatInt32Fn = fn (voidptr, &char, i32) bool
type SteamAPIISteamUserStatsSetStatFloatFn = fn (voidptr, &char, f32) bool
type SteamAPIISteamUserStatsStoreStatsFn = fn (voidptr) bool
type SteamAPIISteamUserStatsUpdateAvgRateStatFn = fn (voidptr, &char, f32, f64) bool
type SteamAPIISteamUserStatsRequestUserStatsFn = fn (voidptr, u64) u64
type SteamAPIISteamUserStatsGetUserStatInt32Fn = fn (voidptr, u64, &char, &i32) bool
type SteamAPIISteamUserStatsGetUserStatFloatFn = fn (voidptr, u64, &char, &f32) bool
type SteamAPIISteamUserStatsResetAllStatsFn = fn (voidptr, bool) bool
type SteamAPIISteamUserStatsGetNumberOfCurrentPlayersFn = fn (voidptr) u64
type SteamAPIISteamUserStatsRequestGlobalStatsFn = fn (voidptr, i32) u64
type SteamAPIISteamUserStatsGetGlobalStatInt64Fn = fn (voidptr, &char, &i64) bool
type SteamAPIISteamUserStatsGetGlobalStatDoubleFn = fn (voidptr, &char, &f64) bool
type SteamAPIISteamUserStatsGetGlobalStatHistoryInt64Fn = fn (voidptr, &char, &i64, u32) i32
type SteamAPIISteamUserStatsGetGlobalStatHistoryDoubleFn = fn (voidptr, &char, &f64, u32) i32

// get_stat_int returns the integer value of the named stat.
pub fn get_stat_int(name string) !i32 {
	stats := steam_user_stats()!
	mut value := i32(0)
	func := SteamAPIISteamUserStatsGetStatInt32Fn(bridge.sym('SteamAPI_ISteamUserStats_GetStatInt32')!)
	if !func(stats, name.str, &value) {
		return error('Steam stat ${name} is unavailable')
	}
	return value
}

// get_stat_float returns the float value of the named stat.
pub fn get_stat_float(name string) !f32 {
	stats := steam_user_stats()!
	mut value := f32(0)
	func := SteamAPIISteamUserStatsGetStatFloatFn(bridge.sym('SteamAPI_ISteamUserStats_GetStatFloat')!)
	if !func(stats, name.str, &value) {
		return error('Steam stat ${name} is unavailable')
	}
	return value
}

// set_stat_int writes the integer value of the named stat.
pub fn set_stat_int(name string, value i32) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsSetStatInt32Fn(bridge.sym('SteamAPI_ISteamUserStats_SetStatInt32')!)
	if !func(stats, name.str, value) {
		return error('Steam stat ${name} could not be set')
	}
}

// set_stat_float writes the float value of the named stat.
pub fn set_stat_float(name string, value f32) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsSetStatFloatFn(bridge.sym('SteamAPI_ISteamUserStats_SetStatFloat')!)
	if !func(stats, name.str, value) {
		return error('Steam stat ${name} could not be set')
	}
}

// store_stats uploads pending stats and achievements to Steam.
pub fn store_stats() ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsStoreStatsFn(bridge.sym('SteamAPI_ISteamUserStats_StoreStats')!)
	if !func(stats) {
		return error('Steam stats could not be stored')
	}
}

// update_avg_rate_stat updates an AVGRATE stat with a session count and duration.
pub fn update_avg_rate_stat(name string, count_this_session f32, session_length f64) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsUpdateAvgRateStatFn(bridge.sym('SteamAPI_ISteamUserStats_UpdateAvgRateStat')!)
	if !func(stats, name.str, count_this_session, session_length) {
		return error('Steam stat ${name} could not be updated')
	}
}

// request_user_stats downloads stats and achievements for the given user.
pub fn request_user_stats(steam_id u64) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsRequestUserStatsFn(bridge.sym('SteamAPI_ISteamUserStats_RequestUserStats')!)
	call := func(stats, steam_id)
	if call == 0 {
		return error('Steam user stats could not be requested')
	}
	return call
}

// get_user_stat_int returns the integer stat of the given user.
pub fn get_user_stat_int(steam_id u64, name string) !i32 {
	stats := steam_user_stats()!
	mut value := i32(0)
	func := SteamAPIISteamUserStatsGetUserStatInt32Fn(bridge.sym('SteamAPI_ISteamUserStats_GetUserStatInt32')!)
	if !func(stats, steam_id, name.str, &value) {
		return error('Steam user stat ${name} is unavailable')
	}
	return value
}

// get_user_stat_float returns the float stat of the given user.
pub fn get_user_stat_float(steam_id u64, name string) !f32 {
	stats := steam_user_stats()!
	mut value := f32(0)
	func := SteamAPIISteamUserStatsGetUserStatFloatFn(bridge.sym('SteamAPI_ISteamUserStats_GetUserStatFloat')!)
	if !func(stats, steam_id, name.str, &value) {
		return error('Steam user stat ${name} is unavailable')
	}
	return value
}

// reset_all_stats resets the current user's stats and optionally achievements.
pub fn reset_all_stats(achievements_too bool) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsResetAllStatsFn(bridge.sym('SteamAPI_ISteamUserStats_ResetAllStats')!)
	if !func(stats, achievements_too) {
		return error('Steam stats could not be reset')
	}
}

// get_number_of_current_players requests the number of players currently in the game.
pub fn get_number_of_current_players() !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetNumberOfCurrentPlayersFn(bridge.sym('SteamAPI_ISteamUserStats_GetNumberOfCurrentPlayers')!)
	call := func(stats)
	if call == 0 {
		return error('Steam current player count could not be requested')
	}
	return call
}

// request_global_stats requests aggregated global stats and optional daily history.
pub fn request_global_stats(history_days i32) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsRequestGlobalStatsFn(bridge.sym('SteamAPI_ISteamUserStats_RequestGlobalStats')!)
	call := func(stats, history_days)
	if call == 0 {
		return error('Steam global stats could not be requested')
	}
	return call
}

// get_global_stat_int returns the lifetime total of an aggregated integer stat.
pub fn get_global_stat_int(name string) !i64 {
	stats := steam_user_stats()!
	mut value := i64(0)
	func := SteamAPIISteamUserStatsGetGlobalStatInt64Fn(bridge.sym('SteamAPI_ISteamUserStats_GetGlobalStatInt64')!)
	if !func(stats, name.str, &value) {
		return error('Steam global stat ${name} is unavailable')
	}
	return value
}

// get_global_stat_float returns the lifetime total of an aggregated float stat.
pub fn get_global_stat_float(name string) !f64 {
	stats := steam_user_stats()!
	mut value := f64(0)
	func := SteamAPIISteamUserStatsGetGlobalStatDoubleFn(bridge.sym('SteamAPI_ISteamUserStats_GetGlobalStatDouble')!)
	if !func(stats, name.str, &value) {
		return error('Steam global stat ${name} is unavailable')
	}
	return value
}

// get_global_stat_history_int returns daily history of an aggregated integer stat.
pub fn get_global_stat_history_int(name string, days i32) ![]i64 {
	if days <= 0 {
		return error('Steam global stat history needs at least one day')
	}
	limit := if days < global_stats_history_max_days { days } else { global_stats_history_max_days }
	stats := steam_user_stats()!
	mut values := []i64{len: limit}
	func := SteamAPIISteamUserStatsGetGlobalStatHistoryInt64Fn(bridge.sym('SteamAPI_ISteamUserStats_GetGlobalStatHistoryInt64')!)
	count := func(stats, name.str, values.data, u32(limit) * 8)
	if count <= 0 {
		return []i64{}
	}
	return values[..int(count)].clone()
}

// get_global_stat_history_float returns daily history of an aggregated float stat.
pub fn get_global_stat_history_float(name string, days i32) ![]f64 {
	if days <= 0 {
		return error('Steam global stat history needs at least one day')
	}
	limit := if days < global_stats_history_max_days { days } else { global_stats_history_max_days }
	stats := steam_user_stats()!
	mut values := []f64{len: limit}
	func := SteamAPIISteamUserStatsGetGlobalStatHistoryDoubleFn(bridge.sym('SteamAPI_ISteamUserStats_GetGlobalStatHistoryDouble')!)
	count := func(stats, name.str, values.data, u32(limit) * 8)
	if count <= 0 {
		return []f64{}
	}
	return values[..int(count)].clone()
}

fn steam_user_stats() !voidptr {
	func := SteamAPISteamUserStatsFn(bridge.sym('SteamAPI_SteamUserStats_v013')!)
	stats := func()
	if isnil(stats) {
		return error('Steam is not initialized')
	}
	return stats
}
