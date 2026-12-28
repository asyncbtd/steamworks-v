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

// parental_feature_invalid is an invalid parental feature.
pub const parental_feature_invalid = 0
// parental_feature_store is the Steam store feature.
pub const parental_feature_store = 1
// parental_feature_community is the Steam community feature.
pub const parental_feature_community = 2
// parental_feature_profile is the Steam profile feature.
pub const parental_feature_profile = 3
// parental_feature_friends is the Steam friends feature.
pub const parental_feature_friends = 4
// parental_feature_news is the Steam news feature.
pub const parental_feature_news = 5
// parental_feature_trading is the Steam trading feature.
pub const parental_feature_trading = 6
// parental_feature_settings is the Steam settings feature.
pub const parental_feature_settings = 7
// parental_feature_console is the Steam console feature.
pub const parental_feature_console = 8
// parental_feature_browser is the Steam browser feature.
pub const parental_feature_browser = 9
// parental_feature_parental_setup is the parental setup feature.
pub const parental_feature_parental_setup = 10
// parental_feature_library is the Steam library feature.
pub const parental_feature_library = 11
// parental_feature_test is the Steam test feature.
pub const parental_feature_test = 12
// parental_feature_site_license is the site license feature.
pub const parental_feature_site_license = 13
// parental_feature_block_always is a feature that is always blocked.
pub const parental_feature_block_always = 15
// parental_feature_desktop is the Steam desktop feature.
pub const parental_feature_desktop = 16

type SteamAPISteamParentalSettingsFn = fn () voidptr
type SteamAPIISteamParentalSettingsBIsParentalLockEnabledFn = fn (voidptr) bool
type SteamAPIISteamParentalSettingsBIsParentalLockLockedFn = fn (voidptr) bool
type SteamAPIISteamParentalSettingsBIsAppBlockedFn = fn (voidptr, u32) bool
type SteamAPIISteamParentalSettingsBIsAppInBlockListFn = fn (voidptr, u32) bool
type SteamAPIISteamParentalSettingsBIsFeatureBlockedFn = fn (voidptr, i32) bool
type SteamAPIISteamParentalSettingsBIsFeatureInBlockListFn = fn (voidptr, i32) bool

// is_parental_lock_enabled reports whether Steam parental lock is enabled.
pub fn is_parental_lock_enabled() !bool {
	parental := steam_parental_settings()!
	func := SteamAPIISteamParentalSettingsBIsParentalLockEnabledFn(bridge.sym('SteamAPI_ISteamParentalSettings_BIsParentalLockEnabled')!)
	return func(parental)
}

// is_parental_lock_locked reports whether Steam parental lock is currently locked.
pub fn is_parental_lock_locked() !bool {
	parental := steam_parental_settings()!
	func := SteamAPIISteamParentalSettingsBIsParentalLockLockedFn(bridge.sym('SteamAPI_ISteamParentalSettings_BIsParentalLockLocked')!)
	return func(parental)
}

// is_parental_app_blocked reports whether the given App ID is blocked by parental settings.
pub fn is_parental_app_blocked(app_id u32) !bool {
	parental := steam_parental_settings()!
	func := SteamAPIISteamParentalSettingsBIsAppBlockedFn(bridge.sym('SteamAPI_ISteamParentalSettings_BIsAppBlocked')!)
	return func(parental, app_id)
}

// is_parental_app_in_block_list reports whether the given App ID is in the parental block list.
pub fn is_parental_app_in_block_list(app_id u32) !bool {
	parental := steam_parental_settings()!
	func := SteamAPIISteamParentalSettingsBIsAppInBlockListFn(bridge.sym('SteamAPI_ISteamParentalSettings_BIsAppInBlockList')!)
	return func(parental, app_id)
}

// is_parental_feature_blocked reports whether the given parental feature is blocked.
pub fn is_parental_feature_blocked(feature i32) !bool {
	parental := steam_parental_settings()!
	func := SteamAPIISteamParentalSettingsBIsFeatureBlockedFn(bridge.sym('SteamAPI_ISteamParentalSettings_BIsFeatureBlocked')!)
	return func(parental, feature)
}

// is_parental_feature_in_block_list reports whether the given parental feature is in the block list.
pub fn is_parental_feature_in_block_list(feature i32) !bool {
	parental := steam_parental_settings()!
	func := SteamAPIISteamParentalSettingsBIsFeatureInBlockListFn(bridge.sym('SteamAPI_ISteamParentalSettings_BIsFeatureInBlockList')!)
	return func(parental, feature)
}

fn steam_parental_settings() !voidptr {
	func := SteamAPISteamParentalSettingsFn(bridge.sym('SteamAPI_SteamParentalSettings_v001')!)
	parental := func()
	if isnil(parental) {
		return error('Steam is not initialized')
	}
	return parental
}
