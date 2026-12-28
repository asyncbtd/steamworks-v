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

// AchievementProgress is a globally ranked achievement and its unlock percentage.
pub struct AchievementProgress {
pub:
	iterator i32
	name     string
	percent  f32
	achieved bool
}

// AchievementProgressLimitsInt is the integer progress range of an achievement.
pub struct AchievementProgressLimitsInt {
pub:
	min i32
	max i32
}

// AchievementProgressLimitsFloat is the float progress range of an achievement.
pub struct AchievementProgressLimitsFloat {
pub:
	min f32
	max f32
}

const achievement_name_len = 128

type SteamAPIISteamUserStatsGetAchievementFn = fn (voidptr, &char, &bool) bool
type SteamAPIISteamUserStatsSetAchievementFn = fn (voidptr, &char) bool
type SteamAPIISteamUserStatsClearAchievementFn = fn (voidptr, &char) bool
type SteamAPIISteamUserStatsGetAchievementAndUnlockTimeFn = fn (voidptr, &char, &bool, &u32) bool
type SteamAPIISteamUserStatsGetAchievementDisplayAttributeFn = fn (voidptr, &char, &char) &char
type SteamAPIISteamUserStatsIndicateAchievementProgressFn = fn (voidptr, &char, u32, u32) bool
type SteamAPIISteamUserStatsGetNumAchievementsFn = fn (voidptr) u32
type SteamAPIISteamUserStatsGetAchievementNameFn = fn (voidptr, u32) &char
type SteamAPIISteamUserStatsGetAchievementIconFn = fn (voidptr, &char) i32
type SteamAPIISteamUserStatsGetUserAchievementFn = fn (voidptr, u64, &char, &bool) bool
type SteamAPIISteamUserStatsGetUserAchievementAndUnlockTimeFn = fn (voidptr, u64, &char, &bool, &u32) bool
type SteamAPIISteamUserStatsRequestGlobalAchievementPercentagesFn = fn (voidptr) u64
type SteamAPIISteamUserStatsGetMostAchievedAchievementInfoFn = fn (voidptr, &char, u32, &f32, &bool) i32
type SteamAPIISteamUserStatsGetNextMostAchievedAchievementInfoFn = fn (voidptr, i32, &char, u32, &f32, &bool) i32
type SteamAPIISteamUserStatsGetAchievementAchievedPercentFn = fn (voidptr, &char, &f32) bool
type SteamAPIISteamUserStatsGetAchievementProgressLimitsInt32Fn = fn (voidptr, &char, &i32, &i32) bool
type SteamAPIISteamUserStatsGetAchievementProgressLimitsFloatFn = fn (voidptr, &char, &f32, &f32) bool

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

// get_achievement_icon returns the image handle of the named achievement icon.
pub fn get_achievement_icon(name string) !i32 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetAchievementIconFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementIcon')!)
	return func(stats, name.str)
}

// get_user_achievement reports whether the given user has unlocked the named achievement.
pub fn get_user_achievement(steam_id u64, name string) !bool {
	stats := steam_user_stats()!
	mut achieved := false
	func := SteamAPIISteamUserStatsGetUserAchievementFn(bridge.sym('SteamAPI_ISteamUserStats_GetUserAchievement')!)
	if !func(stats, steam_id, name.str, &achieved) {
		return error('Steam user achievement ${name} is unavailable')
	}
	return achieved
}

// get_user_achievement_unlock_time returns the unlock Unix time of a user's achievement.
pub fn get_user_achievement_unlock_time(steam_id u64, name string) !u32 {
	stats := steam_user_stats()!
	mut achieved := false
	mut unlock_time := u32(0)
	func := SteamAPIISteamUserStatsGetUserAchievementAndUnlockTimeFn(bridge.sym('SteamAPI_ISteamUserStats_GetUserAchievementAndUnlockTime')!)
	if !func(stats, steam_id, name.str, &achieved, &unlock_time) {
		return error('Steam user achievement ${name} is unavailable')
	}
	return unlock_time
}

// request_global_achievement_percentages requests global unlock percentages for achievements.
pub fn request_global_achievement_percentages() !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsRequestGlobalAchievementPercentagesFn(bridge.sym('SteamAPI_ISteamUserStats_RequestGlobalAchievementPercentages')!)
	call := func(stats)
	if call == 0 {
		return error('Steam global achievement percentages could not be requested')
	}
	return call
}

// get_most_achieved_achievement_info returns the most unlocked achievement.
pub fn get_most_achieved_achievement_info() !AchievementProgress {
	stats := steam_user_stats()!
	mut name := []u8{len: achievement_name_len}
	mut percent := f32(0)
	mut achieved := false
	func := SteamAPIISteamUserStatsGetMostAchievedAchievementInfoFn(bridge.sym('SteamAPI_ISteamUserStats_GetMostAchievedAchievementInfo')!)
	iterator := func(stats, &char(name.data), u32(achievement_name_len), &percent, &achieved)
	if iterator < 0 {
		return error('Steam most achieved achievement is unavailable')
	}
	return AchievementProgress{
		iterator: iterator
		name:     native_cstring(&char(name.data))
		percent:  percent
		achieved: achieved
	}
}

// get_next_most_achieved_achievement_info returns the next most unlocked achievement.
pub fn get_next_most_achieved_achievement_info(previous i32) !AchievementProgress {
	stats := steam_user_stats()!
	mut name := []u8{len: achievement_name_len}
	mut percent := f32(0)
	mut achieved := false
	func := SteamAPIISteamUserStatsGetNextMostAchievedAchievementInfoFn(bridge.sym('SteamAPI_ISteamUserStats_GetNextMostAchievedAchievementInfo')!)
	iterator := func(stats, previous, &char(name.data), u32(achievement_name_len), &percent,
		&achieved)
	if iterator < 0 {
		return error('Steam next most achieved achievement is unavailable')
	}
	return AchievementProgress{
		iterator: iterator
		name:     native_cstring(&char(name.data))
		percent:  percent
		achieved: achieved
	}
}

// get_achievement_achieved_percent returns the global unlock percentage of an achievement.
pub fn get_achievement_achieved_percent(name string) !f32 {
	stats := steam_user_stats()!
	mut percent := f32(0)
	func := SteamAPIISteamUserStatsGetAchievementAchievedPercentFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementAchievedPercent')!)
	if !func(stats, name.str, &percent) {
		return error('Steam achievement ${name} percentage is unavailable')
	}
	return percent
}

// get_achievement_progress_limits_int returns the integer progress range of an achievement.
pub fn get_achievement_progress_limits_int(name string) !AchievementProgressLimitsInt {
	stats := steam_user_stats()!
	mut min := i32(0)
	mut max := i32(0)
	func := SteamAPIISteamUserStatsGetAchievementProgressLimitsInt32Fn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementProgressLimitsInt32')!)
	if !func(stats, name.str, &min, &max) {
		return error('Steam achievement ${name} progress limits are unavailable')
	}
	return AchievementProgressLimitsInt{
		min: min
		max: max
	}
}

// get_achievement_progress_limits_float returns the float progress range of an achievement.
pub fn get_achievement_progress_limits_float(name string) !AchievementProgressLimitsFloat {
	stats := steam_user_stats()!
	mut min := f32(0)
	mut max := f32(0)
	func := SteamAPIISteamUserStatsGetAchievementProgressLimitsFloatFn(bridge.sym('SteamAPI_ISteamUserStats_GetAchievementProgressLimitsFloat')!)
	if !func(stats, name.str, &min, &max) {
		return error('Steam achievement ${name} progress limits are unavailable')
	}
	return AchievementProgressLimitsFloat{
		min: min
		max: max
	}
}
