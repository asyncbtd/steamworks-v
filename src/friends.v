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

// friend_flag_immediate is the flag for regular friends.
pub const friend_flag_immediate = 0x04

type SteamAPIISteamFriendsGetPersonaStateFn = fn (voidptr) i32
type SteamAPIISteamFriendsGetFriendCountFn = fn (voidptr, i32) i32
type SteamAPIISteamFriendsGetFriendByIndexFn = fn (voidptr, i32, i32) u64
type SteamAPIISteamFriendsGetFriendPersonaNameFn = fn (voidptr, u64) &char
type SteamAPIISteamFriendsGetFriendPersonaStateFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetFriendSteamLevelFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsHasFriendFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamFriendsRequestUserInformationFn = fn (voidptr, u64, bool) bool

// get_persona_state returns the persona state of the logged-in user.
pub fn get_persona_state() !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetPersonaStateFn(bridge.sym('SteamAPI_ISteamFriends_GetPersonaState')!)
	return func(friends)
}

// get_friend_count returns the number of friends matching the given flags.
pub fn get_friend_count(flags i32) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendCountFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendCount')!)
	count := func(friends, flags)
	if count < 0 {
		return error('Steam friend count is unavailable')
	}
	return count
}

// get_friend_by_index returns the Steam ID of a friend at the given index.
pub fn get_friend_by_index(index i32, flags i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendByIndex')!)
	friend_id := func(friends, index, flags)
	if friend_id == 0 {
		return error('Steam friend is unavailable')
	}
	return friend_id
}

// get_friend_persona_name returns the persona name of the given user.
pub fn get_friend_persona_name(steam_id u64) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendPersonaNameFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendPersonaName')!)
	return native_string(func(friends, steam_id), 'Steam friend persona name is unavailable')
}

// get_friend_persona_state returns the persona state of the given user.
pub fn get_friend_persona_state(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendPersonaStateFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendPersonaState')!)
	return func(friends, steam_id)
}

// get_friend_steam_level returns the Steam level of the given user.
pub fn get_friend_steam_level(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendSteamLevelFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendSteamLevel')!)
	return func(friends, steam_id)
}

// has_friend reports whether the given user matches the friend flags.
pub fn has_friend(steam_id u64, flags i32) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsHasFriendFn(bridge.sym('SteamAPI_ISteamFriends_HasFriend')!)
	return func(friends, steam_id, flags)
}

// request_user_information asks Steam to download persona data for the given user.
pub fn request_user_information(steam_id u64, name_only bool) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsRequestUserInformationFn(bridge.sym('SteamAPI_ISteamFriends_RequestUserInformation')!)
	return func(friends, steam_id, name_only)
}
