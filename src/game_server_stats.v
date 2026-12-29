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

type SteamAPISteamGameServerStatsFn = fn () voidptr
type SteamAPIISteamGameServerStatsRequestUserStatsFn = fn (voidptr, u64) u64
type SteamAPIISteamGameServerStatsGetUserStatInt32Fn = fn (voidptr, u64, &char, &i32) bool
type SteamAPIISteamGameServerStatsGetUserStatFloatFn = fn (voidptr, u64, &char, &f32) bool
type SteamAPIISteamGameServerStatsGetUserAchievementFn = fn (voidptr, u64, &char, &bool) bool
type SteamAPIISteamGameServerStatsSetUserStatInt32Fn = fn (voidptr, u64, &char, i32) bool
type SteamAPIISteamGameServerStatsSetUserStatFloatFn = fn (voidptr, u64, &char, f32) bool
type SteamAPIISteamGameServerStatsUpdateUserAvgRateStatFn = fn (voidptr, u64, &char, f32, f64) bool
type SteamAPIISteamGameServerStatsSetUserAchievementFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamGameServerStatsClearUserAchievementFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamGameServerStatsStoreUserStatsFn = fn (voidptr, u64) u64

// request_game_server_user_stats downloads stats for the given user.
pub fn request_game_server_user_stats(steam_id u64) !u64 {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsRequestUserStatsFn(bridge.sym('SteamAPI_ISteamGameServerStats_RequestUserStats')!)
	call := func(stats, steam_id)
	if call == 0 {
		return error('Steam game server user stats could not be requested')
	}
	return call
}

// get_game_server_user_stat_int returns the integer stat value for the given user.
pub fn get_game_server_user_stat_int(steam_id u64, name string) !i32 {
	stats := steam_game_server_stats()!
	mut value := i32(0)
	func := SteamAPIISteamGameServerStatsGetUserStatInt32Fn(bridge.sym('SteamAPI_ISteamGameServerStats_GetUserStatInt32')!)
	if !func(stats, steam_id, name.str, &value) {
		return error('Steam game server stat ${name} is unavailable')
	}
	return value
}

// get_game_server_user_stat_float returns the float stat value for the given user.
pub fn get_game_server_user_stat_float(steam_id u64, name string) !f32 {
	stats := steam_game_server_stats()!
	mut value := f32(0)
	func := SteamAPIISteamGameServerStatsGetUserStatFloatFn(bridge.sym('SteamAPI_ISteamGameServerStats_GetUserStatFloat')!)
	if !func(stats, steam_id, name.str, &value) {
		return error('Steam game server stat ${name} is unavailable')
	}
	return value
}

// get_game_server_user_achievement reports whether the given user has unlocked the named achievement.
pub fn get_game_server_user_achievement(steam_id u64, name string) !bool {
	stats := steam_game_server_stats()!
	mut achieved := false
	func := SteamAPIISteamGameServerStatsGetUserAchievementFn(bridge.sym('SteamAPI_ISteamGameServerStats_GetUserAchievement')!)
	if !func(stats, steam_id, name.str, &achieved) {
		return error('Steam game server achievement ${name} is unavailable')
	}
	return achieved
}

// set_game_server_user_stat_int writes the integer stat value for the given user.
pub fn set_game_server_user_stat_int(steam_id u64, name string, value i32) ! {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsSetUserStatInt32Fn(bridge.sym('SteamAPI_ISteamGameServerStats_SetUserStatInt32')!)
	if !func(stats, steam_id, name.str, value) {
		return error('Steam game server stat ${name} could not be set')
	}
}

// set_game_server_user_stat_float writes the float stat value for the given user.
pub fn set_game_server_user_stat_float(steam_id u64, name string, value f32) ! {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsSetUserStatFloatFn(bridge.sym('SteamAPI_ISteamGameServerStats_SetUserStatFloat')!)
	if !func(stats, steam_id, name.str, value) {
		return error('Steam game server stat ${name} could not be set')
	}
}

// update_game_server_user_avg_rate_stat updates an average-rate stat for the given user.
pub fn update_game_server_user_avg_rate_stat(steam_id u64, name string, count f32, session_length f64) ! {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsUpdateUserAvgRateStatFn(bridge.sym('SteamAPI_ISteamGameServerStats_UpdateUserAvgRateStat')!)
	if !func(stats, steam_id, name.str, count, session_length) {
		return error('Steam game server stat ${name} could not be updated')
	}
}

// set_game_server_user_achievement unlocks the named achievement for the given user.
pub fn set_game_server_user_achievement(steam_id u64, name string) ! {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsSetUserAchievementFn(bridge.sym('SteamAPI_ISteamGameServerStats_SetUserAchievement')!)
	if !func(stats, steam_id, name.str) {
		return error('Steam game server achievement ${name} could not be set')
	}
}

// clear_game_server_user_achievement locks the named achievement for the given user.
pub fn clear_game_server_user_achievement(steam_id u64, name string) ! {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsClearUserAchievementFn(bridge.sym('SteamAPI_ISteamGameServerStats_ClearUserAchievement')!)
	if !func(stats, steam_id, name.str) {
		return error('Steam game server achievement ${name} could not be cleared')
	}
}

// store_game_server_user_stats uploads pending stats and achievements for the given user.
pub fn store_game_server_user_stats(steam_id u64) !u64 {
	stats := steam_game_server_stats()!
	func := SteamAPIISteamGameServerStatsStoreUserStatsFn(bridge.sym('SteamAPI_ISteamGameServerStats_StoreUserStats')!)
	call := func(stats, steam_id)
	if call == 0 {
		return error('Steam game server user stats could not be stored')
	}
	return call
}

fn steam_game_server_stats() !voidptr {
	func := SteamAPISteamGameServerStatsFn(bridge.sym('SteamAPI_SteamGameServerStats_v001')!)
	stats := func()
	if isnil(stats) {
		return error('Steam game server is not initialized')
	}
	return stats
}
