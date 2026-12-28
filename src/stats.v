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

type SteamAPISteamUserStatsFn = fn () voidptr
type SteamAPIISteamUserStatsGetStatInt32Fn = fn (voidptr, &char, &i32) bool
type SteamAPIISteamUserStatsGetStatFloatFn = fn (voidptr, &char, &f32) bool
type SteamAPIISteamUserStatsSetStatInt32Fn = fn (voidptr, &char, i32) bool
type SteamAPIISteamUserStatsSetStatFloatFn = fn (voidptr, &char, f32) bool
type SteamAPIISteamUserStatsStoreStatsFn = fn (voidptr) bool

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

fn steam_user_stats() !voidptr {
	func := SteamAPISteamUserStatsFn(bridge.sym('SteamAPI_SteamUserStats_v013')!)
	stats := func()
	if isnil(stats) {
		return error('Steam is not initialized')
	}
	return stats
}
