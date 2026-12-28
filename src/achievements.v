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

type SteamAPIISteamUserStatsGetAchievementFn = fn (voidptr, &char, &bool) bool
type SteamAPIISteamUserStatsSetAchievementFn = fn (voidptr, &char) bool
type SteamAPIISteamUserStatsClearAchievementFn = fn (voidptr, &char) bool
type SteamAPIISteamUserStatsGetAchievementAndUnlockTimeFn = fn (voidptr, &char, &bool, &u32) bool
type SteamAPIISteamUserStatsGetAchievementDisplayAttributeFn = fn (voidptr, &char, &char) &char
type SteamAPIISteamUserStatsIndicateAchievementProgressFn = fn (voidptr, &char, u32, u32) bool
type SteamAPIISteamUserStatsGetNumAchievementsFn = fn (voidptr) u32
type SteamAPIISteamUserStatsGetAchievementNameFn = fn (voidptr, u32) &char

// get_achievement reports whether the named achievement is unlocked.
pub fn get_achievement(name string) !bool {
	stats := steam_user_stats()!
	mut achieved := false
	func := SteamAPIISteamUserStatsGetAchievementFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievement')!)
	if !func(stats, name.str, &achieved) {
		return error('Steam achievement ${name} is unavailable')
	}
	return achieved
}

// set_achievement unlocks the named achievement.
pub fn set_achievement(name string) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsSetAchievementFn(bridge.sym('SteamAPI_ISteamUserStats_SetAchievement')!)
	if !func(stats, name.str) {
		return error('Steam achievement ${name} could not be set')
	}
}

// clear_achievement locks the named achievement again.
pub fn clear_achievement(name string) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsClearAchievementFn(bridge.sym('SteamAPI_ISteamUserStats_ClearAchievement')!)
	if !func(stats, name.str) {
		return error('Steam achievement ${name} could not be cleared')
	}
}

// get_achievement_unlock_time returns the unlock Unix time of the named achievement.
pub fn get_achievement_unlock_time(name string) !u32 {
	stats := steam_user_stats()!
	mut achieved := false
	mut unlock_time := u32(0)
	func := SteamAPIISteamUserStatsGetAchievementAndUnlockTimeFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementAndUnlockTime')!)
	if !func(stats, name.str, &achieved, &unlock_time) {
		return error('Steam achievement ${name} is unavailable')
	}
	return unlock_time
}

// get_achievement_display_attribute returns a display attribute of the named achievement.
pub fn get_achievement_display_attribute(name string, key string) !string {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetAchievementDisplayAttributeFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementDisplayAttribute')!)
	return native_string(func(stats, name.str, key.str), 'Steam achievement attribute is unavailable')
}

// indicate_achievement_progress shows progress toward the named achievement.
pub fn indicate_achievement_progress(name string, current u32, max u32) ! {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsIndicateAchievementProgressFn(bridge.sym('SteamAPI_ISteamUserStats_IndicateAchievementProgress')!)
	if !func(stats, name.str, current, max) {
		return error('Steam achievement ${name} progress could not be indicated')
	}
}

// get_achievement_count returns the number of achievements for the running app.
pub fn get_achievement_count() !u32 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetNumAchievementsFn(bridge.sym('SteamAPI_ISteamUserStats_GetNumAchievements')!)
	return func(stats)
}

// get_achievement_name returns the API name of the achievement at the given index.
pub fn get_achievement_name(index u32) !string {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetAchievementNameFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementName')!)
	return native_string(func(stats, index), 'Steam achievement name is unavailable')
}
