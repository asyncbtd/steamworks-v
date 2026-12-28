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

// leaderboard_sort_ascending keeps the lowest score at the top.
pub const leaderboard_sort_ascending = 1
// leaderboard_sort_descending keeps the highest score at the top.
pub const leaderboard_sort_descending = 2
// leaderboard_display_numeric shows scores as plain numbers.
pub const leaderboard_display_numeric = 1
// leaderboard_display_seconds shows scores as times in seconds.
pub const leaderboard_display_seconds = 2
// leaderboard_request_global downloads rows from the full leaderboard.
pub const leaderboard_request_global = 0
// leaderboard_request_around_user downloads rows around the current user.
pub const leaderboard_request_around_user = 1
// leaderboard_request_friends downloads rows for the current user's friends.
pub const leaderboard_request_friends = 2
// leaderboard_upload_keep_best keeps the user's best score.
pub const leaderboard_upload_keep_best = 1
// leaderboard_upload_force_update always replaces the stored score.
pub const leaderboard_upload_force_update = 2

// LeaderboardEntry is one downloaded leaderboard row.
pub struct LeaderboardEntry {
pub:
	steam_id u64
	rank     i32
	score    i32
	details  []i32
	ugc      u64
}

const leaderboard_entry_size = 28
const leaderboard_details_max = 64

type SteamAPIISteamUserStatsFindOrCreateLeaderboardFn = fn (voidptr, &char, i32, i32) u64
type SteamAPIISteamUserStatsFindLeaderboardFn = fn (voidptr, &char) u64
type SteamAPIISteamUserStatsGetLeaderboardNameFn = fn (voidptr, u64) &char
type SteamAPIISteamUserStatsGetLeaderboardEntryCountFn = fn (voidptr, u64) i32
type SteamAPIISteamUserStatsGetLeaderboardSortMethodFn = fn (voidptr, u64) i32
type SteamAPIISteamUserStatsGetLeaderboardDisplayTypeFn = fn (voidptr, u64) i32
type SteamAPIISteamUserStatsDownloadLeaderboardEntriesFn = fn (voidptr, u64, i32, i32, i32) u64
type SteamAPIISteamUserStatsDownloadLeaderboardEntriesForUsersFn = fn (voidptr, u64, &u64, i32) u64
type SteamAPIISteamUserStatsGetDownloadedLeaderboardEntryFn = fn (voidptr, u64, i32, voidptr, &i32, i32) bool
type SteamAPIISteamUserStatsUploadLeaderboardScoreFn = fn (voidptr, u64, i32, i32, &i32, i32) u64
type SteamAPIISteamUserStatsAttachLeaderboardUGCFn = fn (voidptr, u64, u64) u64

// find_or_create_leaderboard finds a leaderboard by name and creates it if needed.
pub fn find_or_create_leaderboard(name string, sort_method i32, display_type i32) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsFindOrCreateLeaderboardFn(bridge.sym('SteamAPI_ISteamUserStats_FindOrCreateLeaderboard')!)
	call := func(stats, name.str, sort_method, display_type)
	if call == 0 {
		return error('Steam leaderboard ${name} could not be requested')
	}
	return call
}

// find_leaderboard finds a leaderboard by name.
pub fn find_leaderboard(name string) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsFindLeaderboardFn(bridge.sym('SteamAPI_ISteamUserStats_FindLeaderboard')!)
	call := func(stats, name.str)
	if call == 0 {
		return error('Steam leaderboard ${name} could not be requested')
	}
	return call
}

// get_leaderboard_name returns the name of a leaderboard.
pub fn get_leaderboard_name(leaderboard u64) !string {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetLeaderboardNameFn(bridge.sym('SteamAPI_ISteamUserStats_GetLeaderboardName')!)
	return native_string(func(stats, leaderboard), 'Steam leaderboard name is unavailable')
}

// get_leaderboard_entry_count returns the number of entries in a leaderboard.
pub fn get_leaderboard_entry_count(leaderboard u64) !i32 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetLeaderboardEntryCountFn(bridge.sym('SteamAPI_ISteamUserStats_GetLeaderboardEntryCount')!)
	count := func(stats, leaderboard)
	if count < 0 {
		return error('Steam leaderboard entry count is unavailable')
	}
	return count
}

// get_leaderboard_sort_method returns the sort method of a leaderboard.
pub fn get_leaderboard_sort_method(leaderboard u64) !i32 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetLeaderboardSortMethodFn(bridge.sym('SteamAPI_ISteamUserStats_GetLeaderboardSortMethod')!)
	return func(stats, leaderboard)
}

// get_leaderboard_display_type returns the display type of a leaderboard.
pub fn get_leaderboard_display_type(leaderboard u64) !i32 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsGetLeaderboardDisplayTypeFn(bridge.sym('SteamAPI_ISteamUserStats_GetLeaderboardDisplayType')!)
	return func(stats, leaderboard)
}

// download_leaderboard_entries asks Steam for a range of leaderboard rows.
pub fn download_leaderboard_entries(leaderboard u64, request i32, start i32, end i32) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsDownloadLeaderboardEntriesFn(bridge.sym('SteamAPI_ISteamUserStats_DownloadLeaderboardEntries')!)
	call := func(stats, leaderboard, request, start, end)
	if call == 0 {
		return error('Steam leaderboard entries could not be requested')
	}
	return call
}

// download_leaderboard_entries_for_users asks Steam for leaderboard rows of the given users.
pub fn download_leaderboard_entries_for_users(leaderboard u64, steam_ids []u64) !u64 {
	stats := steam_user_stats()!
	if steam_ids.len == 0 {
		return error('Steam leaderboard user list is empty')
	}
	func := SteamAPIISteamUserStatsDownloadLeaderboardEntriesForUsersFn(bridge.sym('SteamAPI_ISteamUserStats_DownloadLeaderboardEntriesForUsers')!)
	call := func(stats, leaderboard, steam_ids.data, i32(steam_ids.len))
	if call == 0 {
		return error('Steam leaderboard entries could not be requested')
	}
	return call
}

// get_downloaded_leaderboard_entry returns one downloaded leaderboard row.
pub fn get_downloaded_leaderboard_entry(entries u64, index i32) !LeaderboardEntry {
	stats := steam_user_stats()!
	mut raw := []u8{len: leaderboard_entry_size}
	mut details := []i32{len: leaderboard_details_max}
	func := SteamAPIISteamUserStatsGetDownloadedLeaderboardEntryFn(bridge.sym('SteamAPI_ISteamUserStats_GetDownloadedLeaderboardEntry')!)
	if !func(stats, entries, index, raw.data, details.data, leaderboard_details_max) {
		return error('Steam leaderboard entry is unavailable')
	}
	detail_count := callback_i32(raw, 16)
	mut used := []i32{}
	if detail_count > 0 {
		limit := if detail_count < leaderboard_details_max {
			detail_count
		} else {
			leaderboard_details_max
		}
		used = details[..limit].clone()
	}
	return LeaderboardEntry{
		steam_id: callback_u64(raw, 0)
		rank:     callback_i32(raw, 8)
		score:    callback_i32(raw, 12)
		details:  used
		ugc:      callback_u64(raw, 20)
	}
}

// upload_leaderboard_score uploads a score to the given leaderboard.
pub fn upload_leaderboard_score(leaderboard u64, method i32, score i32, details []i32) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsUploadLeaderboardScoreFn(bridge.sym('SteamAPI_ISteamUserStats_UploadLeaderboardScore')!)
	details_ptr := if details.len > 0 { details.data } else { &i32(unsafe { nil }) }
	call := func(stats, leaderboard, method, score, details_ptr, i32(details.len))
	if call == 0 {
		return error('Steam leaderboard score could not be uploaded')
	}
	return call
}

// attach_leaderboard_ugc attaches shared user generated content to a leaderboard entry.
pub fn attach_leaderboard_ugc(leaderboard u64, ugc u64) !u64 {
	stats := steam_user_stats()!
	func := SteamAPIISteamUserStatsAttachLeaderboardUGCFn(bridge.sym('SteamAPI_ISteamUserStats_AttachLeaderboardUGC')!)
	call := func(stats, leaderboard, ugc)
	if call == 0 {
		return error('Steam leaderboard UGC could not be attached')
	}
	return call
}
