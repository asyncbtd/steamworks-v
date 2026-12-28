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

type SteamAPISteamUtilsFn = fn () voidptr
type SteamAPIISteamUtilsGetAppIDFn = fn (voidptr) u32
type SteamAPIISteamUtilsIsOverlayEnabledFn = fn (voidptr) bool
type SteamAPIISteamUtilsGetIPCountryFn = fn (voidptr) &char
type SteamAPIISteamUtilsGetSteamUILanguageFn = fn (voidptr) &char
type SteamAPIISteamUtilsGetServerRealTimeFn = fn (voidptr) u32

// get_app_id returns the Steam App ID of the current process.
pub fn get_app_id() !u32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetAppIDFn(bridge.sym('SteamAPI_ISteamUtils_GetAppID')!)
	return func(utils)
}

// is_overlay_enabled reports whether the Steam overlay is enabled.
pub fn is_overlay_enabled() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsOverlayEnabledFn(bridge.sym('SteamAPI_ISteamUtils_IsOverlayEnabled')!)
	return func(utils)
}

// get_ip_country returns the two-letter country code of the client IP.
pub fn get_ip_country() !string {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetIPCountryFn(bridge.sym('SteamAPI_ISteamUtils_GetIPCountry')!)
	return native_string(func(utils), 'Steam IP country is unavailable')
}

// get_ui_language returns the language of the Steam client UI.
pub fn get_ui_language() !string {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetSteamUILanguageFn(bridge.sym('SteamAPI_ISteamUtils_GetSteamUILanguage')!)
	return native_string(func(utils), 'Steam UI language is unavailable')
}

// get_server_real_time returns the current Steam server Unix time.
pub fn get_server_real_time() !u32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetServerRealTimeFn(bridge.sym('SteamAPI_ISteamUtils_GetServerRealTime')!)
	return func(utils)
}

fn steam_utils() !voidptr {
	func := SteamAPISteamUtilsFn(bridge.sym('SteamAPI_SteamUtils_v011')!)
	utils := func()
	if isnil(utils) {
		return error('Steam is not initialized')
	}
	return utils
}

fn native_string(value &char, missing string) !string {
	if isnil(value) {
		return error(missing)
	}
	text := unsafe { cstring_to_vstring(value) }
	if text.len == 0 {
		return error(missing)
	}
	return text
}
