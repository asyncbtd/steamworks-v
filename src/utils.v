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

// overlay_notification_top_left places overlay notifications in the top-left corner.
pub const overlay_notification_top_left = 0
// overlay_notification_top_right places overlay notifications in the top-right corner.
pub const overlay_notification_top_right = 1
// overlay_notification_bottom_left places overlay notifications in the bottom-left corner.
pub const overlay_notification_bottom_left = 2
// overlay_notification_bottom_right places overlay notifications in the bottom-right corner.
pub const overlay_notification_bottom_right = 3
// gamepad_text_input_normal is the normal gamepad text input mode.
pub const gamepad_text_input_normal = 0
// gamepad_text_input_password is the password gamepad text input mode.
pub const gamepad_text_input_password = 1
// gamepad_text_input_single_line allows one line of gamepad text input.
pub const gamepad_text_input_single_line = 0
// gamepad_text_input_multiple_lines allows multiple lines of gamepad text input.
pub const gamepad_text_input_multiple_lines = 1
// floating_gamepad_text_single_line is a single-line floating keyboard.
pub const floating_gamepad_text_single_line = 0
// floating_gamepad_text_multiple_lines is a multi-line floating keyboard.
pub const floating_gamepad_text_multiple_lines = 1
// floating_gamepad_text_email is an email floating keyboard.
pub const floating_gamepad_text_email = 2
// floating_gamepad_text_numeric is a numeric floating keyboard.
pub const floating_gamepad_text_numeric = 3
// text_filter_unknown is an unknown text filtering context.
pub const text_filter_unknown = 0
// text_filter_game_content filters game content.
pub const text_filter_game_content = 1
// text_filter_chat filters chat from another player.
pub const text_filter_chat = 2
// text_filter_name filters a character or item name.
pub const text_filter_name = 3
// ipv6_protocol_http checks IPv6 connectivity over HTTP.
pub const ipv6_protocol_http = 1
// ipv6_protocol_udp checks IPv6 connectivity over UDP.
pub const ipv6_protocol_udp = 2
// ipv6_connectivity_unknown means IPv6 connectivity has not been tested yet.
pub const ipv6_connectivity_unknown = 0
// ipv6_connectivity_good means a recent IPv6 request succeeded.
pub const ipv6_connectivity_good = 1
// ipv6_connectivity_bad means a recent IPv6 request failed.
pub const ipv6_connectivity_bad = 2
// battery_on_ac_power means the current system is on AC power.
pub const battery_on_ac_power = u8(255)
// universe_public is the public Steam universe.
pub const universe_public = 1
// api_call_failure_none means the async Steam API call did not fail.
pub const api_call_failure_none = i32(-1)
// api_call_failure_steam_gone means the local Steam process has gone away.
pub const api_call_failure_steam_gone = 0
// api_call_failure_network means the network connection to Steam was broken.
pub const api_call_failure_network = 1
// api_call_failure_invalid_handle means the Steam API call handle no longer exists.
pub const api_call_failure_invalid_handle = 2
// api_call_failure_mismatched_callback means GetAPICallResult used the wrong callback type.
pub const api_call_failure_mismatched_callback = 3
// check_file_signature_invalid means the file signature does not match.
pub const check_file_signature_invalid = 0
// check_file_signature_valid means the file signature is valid.
pub const check_file_signature_valid = 1
// check_file_signature_missing means the file was not found on disk.
pub const check_file_signature_missing = 2
// check_file_signature_no_app_signatures means this app has no configured signatures.
pub const check_file_signature_no_app_signatures = 3
// check_file_signature_no_file_signatures means this file is not listed for signing.
pub const check_file_signature_no_file_signatures = 4
// steam_hardware_none means the process is not running on Steam hardware.
pub const steam_hardware_none = 0
// steam_hardware_deck means the process is running on a Steam Deck.
pub const steam_hardware_deck = 1
// steam_hardware_machine means the process is running on a Steam Machine.
pub const steam_hardware_machine = 2
// steam_hardware_frame means the process is running on a Steam Frame.
pub const steam_hardware_frame = 3
// steam_hardware_config_none means there is no Steam hardware default config.
pub const steam_hardware_config_none = 0
// steam_hardware_config_low is the low Steam hardware settings profile.
pub const steam_hardware_config_low = 1
// steam_hardware_config_medium is the medium Steam hardware settings profile.
pub const steam_hardware_config_medium = 2
// steam_hardware_config_high is the high Steam hardware settings profile.
pub const steam_hardware_config_high = 3
// steam_hardware_config_max is the maximum Steam hardware settings profile.
pub const steam_hardware_config_max = 4
// steam_hardware_config_deck is the Steam Deck default settings profile.
pub const steam_hardware_config_deck = 5
// steam_hardware_config_machine is the Steam Machine default settings profile.
pub const steam_hardware_config_machine = 6
// steam_hardware_config_frame is the Steam Frame default settings profile.
pub const steam_hardware_config_frame = 7
// warning_severity_message is an informational Steam API message.
pub const warning_severity_message = 0
// warning_severity_warning is a Steam API warning.
pub const warning_severity_warning = 1

// ImageSize is the pixel size of a Steam image handle.
pub struct ImageSize {
pub:
	width  u32
	height u32
}

// APICallResult is the payload of a completed Steam API call.
pub struct APICallResult {
pub:
	failed bool
	data   []u8
}

// WarningMessage is a Steam API warning or informational message.
pub struct WarningMessage {
pub:
	severity i32
	message  string
}

type SteamAPISteamUtilsFn = fn () voidptr
type SteamAPIISteamUtilsGetAppIDFn = fn (voidptr) u32
type SteamAPIISteamUtilsIsOverlayEnabledFn = fn (voidptr) bool
type SteamAPIISteamUtilsGetIPCountryFn = fn (voidptr) &char
type SteamAPIISteamUtilsGetSteamUILanguageFn = fn (voidptr) &char
type SteamAPIISteamUtilsGetServerRealTimeFn = fn (voidptr) u32
type SteamAPIISteamUtilsGetImageSizeFn = fn (voidptr, i32, &u32, &u32) bool
type SteamAPIISteamUtilsGetImageRGBAFn = fn (voidptr, i32, &u8, i32) bool
type SteamAPIISteamUtilsGetSecondsSinceAppActiveFn = fn (voidptr) u32
type SteamAPIISteamUtilsGetSecondsSinceComputerActiveFn = fn (voidptr) u32
type SteamAPIISteamUtilsGetConnectedUniverseFn = fn (voidptr) i32
type SteamAPIISteamUtilsGetCurrentBatteryPowerFn = fn (voidptr) u8
type SteamAPIISteamUtilsSetOverlayNotificationPositionFn = fn (voidptr, i32)
type SteamAPIISteamUtilsIsAPICallCompletedFn = fn (voidptr, u64, &bool) bool
type SteamAPIISteamUtilsGetAPICallFailureReasonFn = fn (voidptr, u64) i32
type SteamAPIISteamUtilsGetAPICallResultFn = fn (voidptr, u64, voidptr, i32, i32, &bool) bool
type SteamAPIISteamUtilsGetIPCCallCountFn = fn (voidptr) u32
type SteamAPIISteamUtilsBOverlayNeedsPresentFn = fn (voidptr) bool
type SteamAPIISteamUtilsCheckFileSignatureFn = fn (voidptr, &char) u64
type SteamAPIISteamUtilsShowGamepadTextInputFn = fn (voidptr, i32, i32, &char, u32, &char) bool
type SteamAPIISteamUtilsGetEnteredGamepadTextLengthFn = fn (voidptr) u32
type SteamAPIISteamUtilsGetEnteredGamepadTextInputFn = fn (voidptr, &char, u32) bool
type SteamAPIISteamUtilsIsSteamRunningInVRFn = fn (voidptr) bool
type SteamAPIISteamUtilsSetOverlayNotificationInsetFn = fn (voidptr, i32, i32)
type SteamAPIISteamUtilsIsSteamInBigPictureModeFn = fn (voidptr) bool
type SteamAPIISteamUtilsStartVRDashboardFn = fn (voidptr)
type SteamAPIISteamUtilsIsVRHeadsetStreamingEnabledFn = fn (voidptr) bool
type SteamAPIISteamUtilsSetVRHeadsetStreamingEnabledFn = fn (voidptr, bool)
type SteamAPIISteamUtilsIsSteamChinaLauncherFn = fn (voidptr) bool
type SteamAPIISteamUtilsInitFilterTextFn = fn (voidptr, u32) bool
type SteamAPIISteamUtilsFilterTextFn = fn (voidptr, i32, u64, &char, &char, u32) i32
type SteamAPIISteamUtilsGetIPv6ConnectivityStateFn = fn (voidptr, i32) i32
type SteamAPIISteamUtilsShowFloatingGamepadTextInputFn = fn (voidptr, i32, i32, i32, i32, i32) bool
type SteamAPIISteamUtilsSetGameLauncherModeFn = fn (voidptr, bool)
type SteamAPIISteamUtilsDismissFloatingGamepadTextInputFn = fn (voidptr) bool
type SteamAPIISteamUtilsDismissGamepadTextInputFn = fn (voidptr) bool
type SteamAPIISteamUtilsIsRunningOnSteamHardwareFn = fn (voidptr) i32
type SteamAPIISteamUtilsGetSteamHardwareDefaultConfigFn = fn (voidptr) i32
type SteamAPIISteamUtilsIsRunningUnderProtonFn = fn (voidptr) bool
type SteamAPIISteamUtilsSetWarningMessageHookFn = fn (voidptr, voidptr)

fn C.steam_warning_queue_clear()
fn C.steam_warning_message_hook(i32, &char)
fn C.steam_warning_queue_pop(&i32, &&char) int
fn C.steam_warning_queue_release(&char)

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

// get_image_size returns the pixel size of a Steam image handle.
pub fn get_image_size(image i32) !ImageSize {
	utils := steam_utils()!
	mut width := u32(0)
	mut height := u32(0)
	func := SteamAPIISteamUtilsGetImageSizeFn(bridge.sym('SteamAPI_ISteamUtils_GetImageSize')!)
	if !func(utils, image, &width, &height) {
		return error('Steam image ${image} size is unavailable')
	}
	return ImageSize{
		width:  width
		height: height
	}
}

// get_image_rgba returns the RGBA pixels of a Steam image handle.
pub fn get_image_rgba(image i32) ![]u8 {
	size := get_image_size(image)!
	bytes := int(size.width * size.height * 4)
	if bytes <= 0 {
		return error('Steam image ${image} is empty')
	}
	utils := steam_utils()!
	mut data := []u8{len: bytes}
	func := SteamAPIISteamUtilsGetImageRGBAFn(bridge.sym('SteamAPI_ISteamUtils_GetImageRGBA')!)
	if !func(utils, image, data.data, bytes) {
		return error('Steam image ${image} pixels are unavailable')
	}
	return data
}

// get_seconds_since_app_active returns seconds since the app was last active.
pub fn get_seconds_since_app_active() !u32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetSecondsSinceAppActiveFn(bridge.sym('SteamAPI_ISteamUtils_GetSecondsSinceAppActive')!)
	return func(utils)
}

// get_seconds_since_computer_active returns seconds since the computer was last active.
pub fn get_seconds_since_computer_active() !u32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetSecondsSinceComputerActiveFn(bridge.sym('SteamAPI_ISteamUtils_GetSecondsSinceComputerActive')!)
	return func(utils)
}

// get_connected_universe returns the Steam universe the client is connected to.
pub fn get_connected_universe() !i32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetConnectedUniverseFn(bridge.sym('SteamAPI_ISteamUtils_GetConnectedUniverse')!)
	return func(utils)
}

// get_current_battery_power returns battery percent, or 255 when on AC power.
pub fn get_current_battery_power() !u8 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetCurrentBatteryPowerFn(bridge.sym('SteamAPI_ISteamUtils_GetCurrentBatteryPower')!)
	return func(utils)
}

// set_overlay_notification_position sets the overlay notification corner.
pub fn set_overlay_notification_position(position i32) ! {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsSetOverlayNotificationPositionFn(bridge.sym('SteamAPI_ISteamUtils_SetOverlayNotificationPosition')!)
	func(utils, position)
}

// is_api_call_completed reports whether an async Steam API call has finished.
pub fn is_api_call_completed(call u64) !bool {
	utils := steam_utils()!
	mut failed := false
	func := SteamAPIISteamUtilsIsAPICallCompletedFn(bridge.sym('SteamAPI_ISteamUtils_IsAPICallCompleted')!)
	return func(utils, call, &failed)
}

// get_api_call_failure_reason returns the failure reason of an async Steam API call.
pub fn get_api_call_failure_reason(call u64) !i32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetAPICallFailureReasonFn(bridge.sym('SteamAPI_ISteamUtils_GetAPICallFailureReason')!)
	return func(utils, call)
}

// get_api_call_result returns the payload of a completed async Steam API call.
pub fn get_api_call_result(call u64, callback_id i32, size int) !APICallResult {
	utils := steam_utils()!
	mut data := []u8{len: size}
	mut failed := false
	func := SteamAPIISteamUtilsGetAPICallResultFn(bridge.sym('SteamAPI_ISteamUtils_GetAPICallResult')!)
	payload := if size > 0 { data.data } else { voidptr(0) }
	if !func(utils, call, payload, size, callback_id, &failed) {
		return error('Steam API call result is unavailable')
	}
	return APICallResult{
		failed: failed
		data:   data
	}
}

// get_ipc_call_count returns the number of IPC calls since the last query.
pub fn get_ipc_call_count() !u32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetIPCCallCountFn(bridge.sym('SteamAPI_ISteamUtils_GetIPCCallCount')!)
	return func(utils)
}

// overlay_needs_present reports whether the overlay currently needs a present.
pub fn overlay_needs_present() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsBOverlayNeedsPresentFn(bridge.sym('SteamAPI_ISteamUtils_BOverlayNeedsPresent')!)
	return func(utils)
}

// check_file_signature requests a signature check for the given file.
pub fn check_file_signature(path string) !u64 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsCheckFileSignatureFn(bridge.sym('SteamAPI_ISteamUtils_CheckFileSignature')!)
	call := func(utils, path.str)
	if call == 0 {
		return error('Steam file signature could not be checked')
	}
	return call
}

// show_gamepad_text_input opens the Big Picture gamepad text input dialog.
pub fn show_gamepad_text_input(mode i32, line_mode i32, description string, max_chars u32, existing string) !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsShowGamepadTextInputFn(bridge.sym('SteamAPI_ISteamUtils_ShowGamepadTextInput')!)
	return func(utils, mode, line_mode, description.str, max_chars, existing.str)
}

// get_entered_gamepad_text_length returns the length of submitted gamepad text.
pub fn get_entered_gamepad_text_length() !u32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetEnteredGamepadTextLengthFn(bridge.sym('SteamAPI_ISteamUtils_GetEnteredGamepadTextLength')!)
	return func(utils)
}

// get_entered_gamepad_text_input returns the submitted gamepad text.
pub fn get_entered_gamepad_text_input() !string {
	length := get_entered_gamepad_text_length()!
	if length == 0 {
		return ''
	}
	utils := steam_utils()!
	mut buffer := []u8{len: int(length) + 1}
	func := SteamAPIISteamUtilsGetEnteredGamepadTextInputFn(bridge.sym('SteamAPI_ISteamUtils_GetEnteredGamepadTextInput')!)
	if !func(utils, &char(buffer.data), u32(buffer.len)) {
		return error('Steam gamepad text input is unavailable')
	}
	return native_cstring(&char(buffer.data))
}

// is_steam_running_in_vr reports whether Steam is running in VR mode.
pub fn is_steam_running_in_vr() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsSteamRunningInVRFn(bridge.sym('SteamAPI_ISteamUtils_IsSteamRunningInVR')!)
	return func(utils)
}

// set_overlay_notification_inset sets the overlay notification inset from the corner.
pub fn set_overlay_notification_inset(horizontal i32, vertical i32) ! {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsSetOverlayNotificationInsetFn(bridge.sym('SteamAPI_ISteamUtils_SetOverlayNotificationInset')!)
	func(utils, horizontal, vertical)
}

// is_steam_in_big_picture_mode reports whether Steam is in Big Picture mode.
pub fn is_steam_in_big_picture_mode() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsSteamInBigPictureModeFn(bridge.sym('SteamAPI_ISteamUtils_IsSteamInBigPictureMode')!)
	return func(utils)
}

// start_vr_dashboard asks Steam to open the VR dashboard.
pub fn start_vr_dashboard() ! {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsStartVRDashboardFn(bridge.sym('SteamAPI_ISteamUtils_StartVRDashboard')!)
	func(utils)
}

// is_vr_headset_streaming_enabled reports whether VR headset streaming is enabled.
pub fn is_vr_headset_streaming_enabled() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsVRHeadsetStreamingEnabledFn(bridge.sym('SteamAPI_ISteamUtils_IsVRHeadsetStreamingEnabled')!)
	return func(utils)
}

// set_vr_headset_streaming_enabled sets whether VR headset streaming is enabled.
pub fn set_vr_headset_streaming_enabled(enabled bool) ! {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsSetVRHeadsetStreamingEnabledFn(bridge.sym('SteamAPI_ISteamUtils_SetVRHeadsetStreamingEnabled')!)
	func(utils, enabled)
}

// is_steam_china_launcher reports whether this is a Steam China client.
pub fn is_steam_china_launcher() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsSteamChinaLauncherFn(bridge.sym('SteamAPI_ISteamUtils_IsSteamChinaLauncher')!)
	return func(utils)
}

// init_filter_text loads text filtering dictionaries for the current language.
pub fn init_filter_text(options u32) !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsInitFilterTextFn(bridge.sym('SteamAPI_ISteamUtils_InitFilterText')!)
	return func(utils, options)
}

// filter_text filters the given text for the specified context.
pub fn filter_text(context i32, source_steam_id u64, text string) !string {
	utils := steam_utils()!
	mut buffer := []u8{len: text.len + 1}
	func := SteamAPIISteamUtilsFilterTextFn(bridge.sym('SteamAPI_ISteamUtils_FilterText')!)
	func(utils, context, source_steam_id, text.str, &char(buffer.data), u32(buffer.len))
	return native_cstring(&char(buffer.data))
}

// get_ipv6_connectivity_state returns the current IPv6 connectivity for a protocol.
pub fn get_ipv6_connectivity_state(protocol i32) !i32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetIPv6ConnectivityStateFn(bridge.sym('SteamAPI_ISteamUtils_GetIPv6ConnectivityState')!)
	return func(utils, protocol)
}

// show_floating_gamepad_text_input opens the floating gamepad keyboard.
pub fn show_floating_gamepad_text_input(mode i32, x i32, y i32, width i32, height i32) !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsShowFloatingGamepadTextInputFn(bridge.sym('SteamAPI_ISteamUtils_ShowFloatingGamepadTextInput')!)
	return func(utils, mode, x, y, width, height)
}

// set_game_launcher_mode enables or disables launcher mouse/keyboard translation.
pub fn set_game_launcher_mode(launcher_mode bool) ! {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsSetGameLauncherModeFn(bridge.sym('SteamAPI_ISteamUtils_SetGameLauncherMode')!)
	func(utils, launcher_mode)
}

// dismiss_floating_gamepad_text_input closes the floating gamepad keyboard.
pub fn dismiss_floating_gamepad_text_input() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsDismissFloatingGamepadTextInputFn(bridge.sym('SteamAPI_ISteamUtils_DismissFloatingGamepadTextInput')!)
	return func(utils)
}

// dismiss_gamepad_text_input closes the full-screen gamepad text input dialog.
pub fn dismiss_gamepad_text_input() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsDismissGamepadTextInputFn(bridge.sym('SteamAPI_ISteamUtils_DismissGamepadTextInput')!)
	return func(utils)
}

// is_running_on_steam_hardware returns the Steam hardware type of the current device.
pub fn is_running_on_steam_hardware() !i32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsRunningOnSteamHardwareFn(bridge.sym('SteamAPI_ISteamUtils_IsRunningOnSteamHardware')!)
	return func(utils)
}

// get_steam_hardware_default_config returns the default settings profile for this device.
pub fn get_steam_hardware_default_config() !i32 {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsGetSteamHardwareDefaultConfigFn(bridge.sym('SteamAPI_ISteamUtils_GetSteamHardwareDefaultConfig')!)
	return func(utils)
}

// is_running_under_proton reports whether the process is running under Proton.
pub fn is_running_under_proton() !bool {
	utils := steam_utils()!
	func := SteamAPIISteamUtilsIsRunningUnderProtonFn(bridge.sym('SteamAPI_ISteamUtils_IsRunningUnderProton')!)
	return func(utils)
}

// set_warning_message_hook installs a C hook that queues Steam API warning messages.
pub fn set_warning_message_hook() ! {
	utils := steam_utils()!
	C.steam_warning_queue_clear()
	func := SteamAPIISteamUtilsSetWarningMessageHookFn(bridge.sym('SteamAPI_ISteamUtils_SetWarningMessageHook')!)
	func(utils, voidptr(C.steam_warning_message_hook))
}

// next_warning_message returns the next queued Steam warning message, if any.
pub fn next_warning_message() ?WarningMessage {
	mut severity := i32(0)
	mut message := &char(unsafe { nil })
	if C.steam_warning_queue_pop(&severity, &message) == 0 {
		return none
	}
	defer {
		C.steam_warning_queue_release(message)
	}
	text := if isnil(message) { '' } else { unsafe { cstring_to_vstring(message) } }
	return WarningMessage{
		severity: severity
		message:  text
	}
}

fn clear_warning_message_hook() {
	utils := steam_utils() or { return }
	func := SteamAPIISteamUtilsSetWarningMessageHookFn(bridge.sym('SteamAPI_ISteamUtils_SetWarningMessageHook') or {
		return
	})
	func(utils, unsafe { nil })
	C.steam_warning_queue_clear()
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
