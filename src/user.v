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

const user_data_folder_len = 1024

type SteamAPIISteamUserBLoggedOnFn = fn (voidptr) bool
type SteamAPIISteamUserGetPlayerSteamLevelFn = fn (voidptr) i32
type SteamAPIISteamUserBIsBehindNATFn = fn (voidptr) bool
type SteamAPIISteamUserBIsPhoneVerifiedFn = fn (voidptr) bool
type SteamAPIISteamUserBIsTwoFactorEnabledFn = fn (voidptr) bool
type SteamAPIISteamUserGetUserDataFolderFn = fn (voidptr, &char, i32) bool

// is_logged_on reports whether the Steam client has a live connection to Steam servers.
pub fn is_logged_on() !bool {
	user := steam_user()!
	func := SteamAPIISteamUserBLoggedOnFn(bridge.sym('SteamAPI_ISteamUser_BLoggedOn')!)
	return func(user)
}

// get_player_steam_level returns the Steam level of the logged-in user.
pub fn get_player_steam_level() !i32 {
	user := steam_user()!
	func := SteamAPIISteamUserGetPlayerSteamLevelFn(bridge.sym('SteamAPI_ISteamUser_GetPlayerSteamLevel')!)
	return func(user)
}

// is_behind_nat reports whether the current user is behind a NAT.
pub fn is_behind_nat() !bool {
	user := steam_user()!
	func := SteamAPIISteamUserBIsBehindNATFn(bridge.sym('SteamAPI_ISteamUser_BIsBehindNAT')!)
	return func(user)
}

// is_phone_verified reports whether the current user has a verified phone number.
pub fn is_phone_verified() !bool {
	user := steam_user()!
	func := SteamAPIISteamUserBIsPhoneVerifiedFn(bridge.sym('SteamAPI_ISteamUser_BIsPhoneVerified')!)
	return func(user)
}

// is_two_factor_enabled reports whether Steam Guard two-factor is enabled.
pub fn is_two_factor_enabled() !bool {
	user := steam_user()!
	func := SteamAPIISteamUserBIsTwoFactorEnabledFn(bridge.sym('SteamAPI_ISteamUser_BIsTwoFactorEnabled')!)
	return func(user)
}

// get_user_data_folder returns the local Steam userdata folder for the current app.
pub fn get_user_data_folder() !string {
	user := steam_user()!
	mut buffer := [user_data_folder_len]char{}
	func := SteamAPIISteamUserGetUserDataFolderFn(bridge.sym('SteamAPI_ISteamUser_GetUserDataFolder')!)
	if !func(user, &buffer[0], user_data_folder_len) {
		return error('Steam user data folder is unavailable')
	}
	return native_string(&buffer[0], 'Steam user data folder is unavailable')
}
