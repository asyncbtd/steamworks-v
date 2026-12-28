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

// game_performance_not_set means the game performance setting is unset.
pub const game_performance_not_set = 0
// game_performance_low is the low game performance setting.
pub const game_performance_low = 1
// game_performance_medium is the medium game performance setting.
pub const game_performance_medium = 2
// game_performance_high is the high game performance setting.
pub const game_performance_high = 3
// game_performance_ultra is the ultra game performance setting.
pub const game_performance_ultra = 4
// game_performance_custom is the custom game performance setting.
pub const game_performance_custom = 5
// beta_branch_none means the beta branch has no flags.
pub const beta_branch_none = u32(0)
// beta_branch_default means the branch is the default public branch.
pub const beta_branch_default = u32(1)
// beta_branch_available means the branch can be selected.
pub const beta_branch_available = u32(2)
// beta_branch_private means the branch is password protected.
pub const beta_branch_private = u32(4)
// beta_branch_selected means the branch is currently selected.
pub const beta_branch_selected = u32(8)
// beta_branch_installed means the branch is currently installed.
pub const beta_branch_installed = u32(16)

// DLCData is metadata for one DLC of the running app.
pub struct DLCData {
pub:
	app_id    u32
	available bool
	name      string
}

// DLCDownloadProgress is the download progress of optional DLC.
pub struct DLCDownloadProgress {
pub:
	downloaded u64
	total      u64
}

// TimedTrial is the allowed and played time of a timed trial license.
pub struct TimedTrial {
pub:
	seconds_allowed u32
	seconds_played  u32
}

// BetaCount is the number of known, available, and private app branches.
pub struct BetaCount {
pub:
	total     i32
	available i32
	private   i32
}

// BetaInfo is the name, description, and state of an app branch.
pub struct BetaInfo {
pub:
	flags        u32
	build_id     u32
	name         string
	description  string
	last_updated u32
}

const dlc_name_len = 128
const beta_name_len = 128
const beta_description_len = 1024
const app_install_dir_len = 1024
const launch_command_line_len = 1024
const installed_depots_max = 256

type SteamAPISteamAppsFn = fn () voidptr
type SteamAPIISteamAppsBIsSubscribedFn = fn (voidptr) bool
type SteamAPIISteamAppsBIsSubscribedAppFn = fn (voidptr, u32) bool
type SteamAPIISteamAppsBIsDlcInstalledFn = fn (voidptr, u32) bool
type SteamAPIISteamAppsGetCurrentGameLanguageFn = fn (voidptr) &char
type SteamAPIISteamAppsGetAvailableGameLanguagesFn = fn (voidptr) &char
type SteamAPIISteamAppsGetAppOwnerFn = fn (voidptr) u64
type SteamAPIISteamAppsGetDLCCountFn = fn (voidptr) i32
type SteamAPIISteamAppsBIsLowViolenceFn = fn (voidptr) bool
type SteamAPIISteamAppsBIsVACBannedFn = fn (voidptr) bool
type SteamAPIISteamAppsGetEarliestPurchaseUnixTimeFn = fn (voidptr, u32) u32
type SteamAPIISteamAppsBIsSubscribedFromFreeWeekendFn = fn (voidptr) bool
type SteamAPIISteamAppsBGetDLCDataByIndexFn = fn (voidptr, i32, &u32, &bool, &char, i32) bool
type SteamAPIISteamAppsInstallDLCFn = fn (voidptr, u32)
type SteamAPIISteamAppsUninstallDLCFn = fn (voidptr, u32)
type SteamAPIISteamAppsRequestAppProofOfPurchaseKeyFn = fn (voidptr, u32)
type SteamAPIISteamAppsGetCurrentBetaNameFn = fn (voidptr, &char, i32) bool
type SteamAPIISteamAppsMarkContentCorruptFn = fn (voidptr, bool) bool
type SteamAPIISteamAppsGetInstalledDepotsFn = fn (voidptr, u32, &u32, u32) u32
type SteamAPIISteamAppsGetAppInstallDirFn = fn (voidptr, u32, &char, u32) u32
type SteamAPIISteamAppsBIsAppInstalledFn = fn (voidptr, u32) bool
type SteamAPIISteamAppsGetLaunchQueryParamFn = fn (voidptr, &char) &char
type SteamAPIISteamAppsGetDlcDownloadProgressFn = fn (voidptr, u32, &u64, &u64) bool
type SteamAPIISteamAppsGetAppBuildIdFn = fn (voidptr) i32
type SteamAPIISteamAppsGetFileDetailsFn = fn (voidptr, &char) u64
type SteamAPIISteamAppsGetLaunchCommandLineFn = fn (voidptr, &char, i32) i32
type SteamAPIISteamAppsBIsSubscribedFromFamilySharingFn = fn (voidptr) bool
type SteamAPIISteamAppsBIsTimedTrialFn = fn (voidptr, &u32, &u32) bool
type SteamAPIISteamAppsSetDlcContextFn = fn (voidptr, u32) bool
type SteamAPIISteamAppsGetNumBetasFn = fn (voidptr, &i32, &i32) i32
type SteamAPIISteamAppsGetBetaInfoFn = fn (voidptr, i32, &u32, &u32, &char, i32, &char, i32, &u32) bool
type SteamAPIISteamAppsSetActiveBetaFn = fn (voidptr, &char) bool
type SteamAPIISteamAppsSetGamePerformanceSettingFn = fn (voidptr, i32)
type SteamAPIISteamAppsSetGameRenderResolutionFn = fn (voidptr, u32, u32)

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

// is_low_violence reports whether the owned license uses low violence depots.
pub fn is_low_violence() !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsLowViolenceFn(bridge.sym('SteamAPI_ISteamApps_BIsLowViolence')!)
	return func(apps)
}

// is_vac_banned reports whether the current user has a VAC ban.
pub fn is_vac_banned() !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsVACBannedFn(bridge.sym('SteamAPI_ISteamApps_BIsVACBanned')!)
	return func(apps)
}

// get_earliest_purchase_unix_time returns the Unix purchase time of the given app.
pub fn get_earliest_purchase_unix_time(app_id u32) !u32 {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetEarliestPurchaseUnixTimeFn(bridge.sym('SteamAPI_ISteamApps_GetEarliestPurchaseUnixTime')!)
	return func(apps, app_id)
}

// is_subscribed_from_free_weekend reports whether the current app is owned through a free weekend.
pub fn is_subscribed_from_free_weekend() !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsSubscribedFromFreeWeekendFn(bridge.sym('SteamAPI_ISteamApps_BIsSubscribedFromFreeWeekend')!)
	return func(apps)
}

// get_dlc_data returns metadata for the DLC at the given index.
pub fn get_dlc_data(index i32) !DLCData {
	apps := steam_apps()!
	mut app_id := u32(0)
	mut available := false
	mut name := []u8{len: dlc_name_len}
	func := SteamAPIISteamAppsBGetDLCDataByIndexFn(bridge.sym('SteamAPI_ISteamApps_BGetDLCDataByIndex')!)
	if !func(apps, index, &app_id, &available, &char(name.data), dlc_name_len) {
		return error('Steam DLC data is unavailable')
	}
	return DLCData{
		app_id:    app_id
		available: available
		name:      native_cstring(&char(name.data))
	}
}

// install_dlc starts installing the given optional DLC.
pub fn install_dlc(app_id u32) ! {
	apps := steam_apps()!
	func := SteamAPIISteamAppsInstallDLCFn(bridge.sym('SteamAPI_ISteamApps_InstallDLC')!)
	func(apps, app_id)
}

// uninstall_dlc uninstalls the given optional DLC.
pub fn uninstall_dlc(app_id u32) ! {
	apps := steam_apps()!
	func := SteamAPIISteamAppsUninstallDLCFn(bridge.sym('SteamAPI_ISteamApps_UninstallDLC')!)
	func(apps, app_id)
}

// request_app_proof_of_purchase_key requests the legacy proof-of-purchase key for an app.
pub fn request_app_proof_of_purchase_key(app_id u32) ! {
	apps := steam_apps()!
	func := SteamAPIISteamAppsRequestAppProofOfPurchaseKeyFn(bridge.sym('SteamAPI_ISteamApps_RequestAppProofOfPurchaseKey')!)
	func(apps, app_id)
}

// get_current_beta_name returns the active beta branch name of the running app.
pub fn get_current_beta_name() !string {
	apps := steam_apps()!
	mut name := []u8{len: beta_name_len}
	func := SteamAPIISteamAppsGetCurrentBetaNameFn(bridge.sym('SteamAPI_ISteamApps_GetCurrentBetaName')!)
	if !func(apps, &char(name.data), beta_name_len) {
		return ''
	}
	return native_cstring(&char(name.data))
}

// mark_content_corrupt asks Steam to verify game content on the next launch.
pub fn mark_content_corrupt(missing_files_only bool) !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsMarkContentCorruptFn(bridge.sym('SteamAPI_ISteamApps_MarkContentCorrupt')!)
	return func(apps, missing_files_only)
}

// get_installed_depots returns the installed depots of the given app in mount order.
pub fn get_installed_depots(app_id u32) ![]u32 {
	apps := steam_apps()!
	mut depots := []u32{len: installed_depots_max}
	func := SteamAPIISteamAppsGetInstalledDepotsFn(bridge.sym('SteamAPI_ISteamApps_GetInstalledDepots')!)
	count := func(apps, app_id, depots.data, u32(installed_depots_max))
	if count == 0 {
		return []u32{}
	}
	limit := if count < u32(installed_depots_max) { int(count) } else { installed_depots_max }
	return depots[..limit].clone()
}

// get_app_install_dir returns the install folder of the given app.
pub fn get_app_install_dir(app_id u32) !string {
	apps := steam_apps()!
	mut folder := []u8{len: app_install_dir_len}
	func := SteamAPIISteamAppsGetAppInstallDirFn(bridge.sym('SteamAPI_ISteamApps_GetAppInstallDir')!)
	written := func(apps, app_id, &char(folder.data), u32(app_install_dir_len))
	if written == 0 {
		return error('Steam app install directory is unavailable')
	}
	return native_cstring(&char(folder.data))
}

// is_app_installed reports whether the given app is installed.
pub fn is_app_installed(app_id u32) !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsAppInstalledFn(bridge.sym('SteamAPI_ISteamApps_BIsAppInstalled')!)
	return func(apps, app_id)
}

// get_launch_query_param returns a Steam URL launch query parameter.
pub fn get_launch_query_param(key string) !string {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetLaunchQueryParamFn(bridge.sym('SteamAPI_ISteamApps_GetLaunchQueryParam')!)
	return native_cstring(func(apps, key.str))
}

// get_dlc_download_progress returns the download progress of optional DLC.
pub fn get_dlc_download_progress(app_id u32) !DLCDownloadProgress {
	apps := steam_apps()!
	mut downloaded := u64(0)
	mut total := u64(0)
	func := SteamAPIISteamAppsGetDlcDownloadProgressFn(bridge.sym('SteamAPI_ISteamApps_GetDlcDownloadProgress')!)
	if !func(apps, app_id, &downloaded, &total) {
		return error('Steam DLC download progress is unavailable')
	}
	return DLCDownloadProgress{
		downloaded: downloaded
		total:      total
	}
}

// get_app_build_id returns the current build ID of the running app.
pub fn get_app_build_id() !i32 {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetAppBuildIdFn(bridge.sym('SteamAPI_ISteamApps_GetAppBuildId')!)
	return func(apps)
}

// get_file_details requests depot metadata for the given file path.
pub fn get_file_details(path string) !u64 {
	apps := steam_apps()!
	func := SteamAPIISteamAppsGetFileDetailsFn(bridge.sym('SteamAPI_ISteamApps_GetFileDetails')!)
	call := func(apps, path.str)
	if call == 0 {
		return error('Steam file details could not be requested')
	}
	return call
}

// get_launch_command_line returns the Steam URL command line used to launch the app.
pub fn get_launch_command_line() !string {
	apps := steam_apps()!
	mut command_line := []u8{len: launch_command_line_len}
	func := SteamAPIISteamAppsGetLaunchCommandLineFn(bridge.sym('SteamAPI_ISteamApps_GetLaunchCommandLine')!)
	written := func(apps, &char(command_line.data), launch_command_line_len)
	if written <= 0 {
		return ''
	}
	return native_cstring(&char(command_line.data))
}

// is_subscribed_from_family_sharing reports whether the current app is borrowed through Family Sharing.
pub fn is_subscribed_from_family_sharing() !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsBIsSubscribedFromFamilySharingFn(bridge.sym('SteamAPI_ISteamApps_BIsSubscribedFromFamilySharing')!)
	return func(apps)
}

// get_timed_trial returns timed trial playtime when the current license is a timed trial.
pub fn get_timed_trial() !TimedTrial {
	apps := steam_apps()!
	mut seconds_allowed := u32(0)
	mut seconds_played := u32(0)
	func := SteamAPIISteamAppsBIsTimedTrialFn(bridge.sym('SteamAPI_ISteamApps_BIsTimedTrial')!)
	if !func(apps, &seconds_allowed, &seconds_played) {
		return error('Steam timed trial is unavailable')
	}
	return TimedTrial{
		seconds_allowed: seconds_allowed
		seconds_played:  seconds_played
	}
}

// set_dlc_context sets the DLC app ID currently being played.
pub fn set_dlc_context(app_id u32) !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsSetDlcContextFn(bridge.sym('SteamAPI_ISteamApps_SetDlcContext')!)
	return func(apps, app_id)
}

// get_beta_count returns the number of known, available, and private app branches.
pub fn get_beta_count() !BetaCount {
	apps := steam_apps()!
	mut available := i32(0)
	mut private := i32(0)
	func := SteamAPIISteamAppsGetNumBetasFn(bridge.sym('SteamAPI_ISteamApps_GetNumBetas')!)
	total := func(apps, &available, &private)
	return BetaCount{
		total:     total
		available: available
		private:   private
	}
}

// get_beta_info returns details of the app branch at the given index.
pub fn get_beta_info(index i32) !BetaInfo {
	apps := steam_apps()!
	mut flags := u32(0)
	mut build_id := u32(0)
	mut name := []u8{len: beta_name_len}
	mut description := []u8{len: beta_description_len}
	mut last_updated := u32(0)
	func := SteamAPIISteamAppsGetBetaInfoFn(bridge.sym('SteamAPI_ISteamApps_GetBetaInfo')!)
	if !func(apps, index, &flags, &build_id, &char(name.data), beta_name_len, &char(description.data),
		beta_description_len, &last_updated) {
		return error('Steam beta branch is unavailable')
	}
	return BetaInfo{
		flags:        flags
		build_id:     build_id
		name:         native_cstring(&char(name.data))
		description:  native_cstring(&char(description.data))
		last_updated: last_updated
	}
}

// set_active_beta selects the given beta branch for the running app.
pub fn set_active_beta(name string) !bool {
	apps := steam_apps()!
	func := SteamAPIISteamAppsSetActiveBetaFn(bridge.sym('SteamAPI_ISteamApps_SetActiveBeta')!)
	return func(apps, name.str)
}

// set_game_performance_setting reports the current game performance setting to Steam.
pub fn set_game_performance_setting(setting i32) ! {
	apps := steam_apps()!
	func := SteamAPIISteamAppsSetGamePerformanceSettingFn(bridge.sym('SteamAPI_ISteamApps_SetGamePerformanceSetting')!)
	func(apps, setting)
}

// set_game_render_resolution reports the current render resolution to Steam.
pub fn set_game_render_resolution(width u32, height u32) ! {
	apps := steam_apps()!
	func := SteamAPIISteamAppsSetGameRenderResolutionFn(bridge.sym('SteamAPI_ISteamApps_SetGameRenderResolution')!)
	func(apps, width, height)
}

fn steam_apps() !voidptr {
	func := SteamAPISteamAppsFn(bridge.sym('SteamAPI_SteamApps_v009')!)
	apps := func()
	if isnil(apps) {
		return error('Steam is not initialized')
	}
	return apps
}
