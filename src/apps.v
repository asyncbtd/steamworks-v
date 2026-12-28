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

type SteamAPISteamAppsFn = fn () voidptr
type SteamAPIISteamAppsBIsSubscribedFn = fn (voidptr) bool
type SteamAPIISteamAppsBIsSubscribedAppFn = fn (voidptr, u32) bool
type SteamAPIISteamAppsBIsDlcInstalledFn = fn (voidptr, u32) bool
type SteamAPIISteamAppsGetCurrentGameLanguageFn = fn (voidptr) &char
type SteamAPIISteamAppsGetAvailableGameLanguagesFn = fn (voidptr) &char
type SteamAPIISteamAppsGetAppOwnerFn = fn (voidptr) u64
type SteamAPIISteamAppsGetDLCCountFn = fn (voidptr) i32

// is_subscribed reports whether the current user owns the running app.
pub fn is_subscribed() !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsSubscribedFn(bridge.sym('SteamAPI_ISteamApps_BIsSubscribed')!)
	return func(apps)
}

// is_subscribed_app reports whether the current user owns the given app.
pub fn is_subscribed_app(app_id u32) !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsSubscribedAppFn(bridge.sym('SteamAPI_ISteamApps_BIsSubscribedApp')!)
	return func(apps, app_id)
}

// is_dlc_installed reports whether the given DLC is owned and installed.
pub fn is_dlc_installed(app_id u32) !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsDlcInstalledFn(bridge.sym('SteamAPI_ISteamApps_BIsDlcInstalled')!)
	return func(apps, app_id)
}

// get_current_game_language returns the language selected for the running app.
pub fn get_current_game_language() !string {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetCurrentGameLanguageFn(bridge.sym('SteamAPI_ISteamApps_GetCurrentGameLanguage')!)
	return native_string(func(apps), 'Steam game language is unavailable')
}

// get_available_game_languages returns the languages supported by the running app.
pub fn get_available_game_languages() !string {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetAvailableGameLanguagesFn(bridge.sym('SteamAPI_ISteamApps_GetAvailableGameLanguages')!)
	return native_string(func(apps), 'Steam available game languages are unavailable')
}

// get_app_owner returns the Steam ID of the app owner.
pub fn get_app_owner() !u64 {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetAppOwnerFn(bridge.sym('SteamAPI_ISteamApps_GetAppOwner')!)
	return func(apps)
}

// get_dlc_count returns the number of DLC entries for the running app.
pub fn get_dlc_count() !i32 {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetDLCCountFn(bridge.sym('SteamAPI_ISteamApps_GetDLCCount')!)
	return func(apps)
}

fn steam_apps() !voidptr {
	func := SteamAPISteamAppsFn(bridge.sym('SteamAPI_SteamApps_v009')!)
	apps := func()
	if isnil(apps) {
		return error('Steam is not initialized')
	}
	return apps
}
