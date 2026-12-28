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

// auth_ticket_invalid is the invalid auth ticket handle.
pub const auth_ticket_invalid = u32(0)
// voice_result_ok means the voice call succeeded.
pub const voice_result_ok = 0
// voice_result_not_recording means voice capture is not running.
pub const voice_result_not_recording = 2
// voice_result_no_data means no captured voice is available yet.
pub const voice_result_no_data = 3
// voice_result_buffer_too_small means the output buffer was too small.
pub const voice_result_buffer_too_small = 4
// begin_auth_session_ok means the ticket is valid for this game and user.
pub const begin_auth_session_ok = 0
// user_has_license means the authenticated user owns the app.
pub const user_has_license = 0

// AuthTicket is a session ticket handle and its bytes.
pub struct AuthTicket {
pub:
	handle u32
	data   []u8
}

// VoiceAvailable is the result of checking captured voice data.
pub struct VoiceAvailable {
pub:
	result     i32
	compressed u32
}

const user_data_folder_len = 1024
const auth_ticket_max_len = 2560
const voice_buffer_len = 20480

type SteamAPIISteamUserBLoggedOnFn = fn (voidptr) bool
type SteamAPIISteamUserGetPlayerSteamLevelFn = fn (voidptr) i32
type SteamAPIISteamUserBIsBehindNATFn = fn (voidptr) bool
type SteamAPIISteamUserBIsPhoneVerifiedFn = fn (voidptr) bool
type SteamAPIISteamUserBIsTwoFactorEnabledFn = fn (voidptr) bool
type SteamAPIISteamUserGetUserDataFolderFn = fn (voidptr, &char, i32) bool
type SteamAPIISteamUserStartVoiceRecordingFn = fn (voidptr)
type SteamAPIISteamUserStopVoiceRecordingFn = fn (voidptr)
type SteamAPIISteamUserGetAvailableVoiceFn = fn (voidptr, &u32, &u32, u32) i32
type SteamAPIISteamUserGetVoiceFn = fn (voidptr, bool, voidptr, u32, &u32, bool, voidptr, u32, &u32, u32) i32
type SteamAPIISteamUserDecompressVoiceFn = fn (voidptr, voidptr, u32, voidptr, u32, &u32, u32) i32
type SteamAPIISteamUserGetVoiceOptimalSampleRateFn = fn (voidptr) u32
type SteamAPIISteamUserGetAuthSessionTicketFn = fn (voidptr, voidptr, i32, &u32, voidptr) u32
type SteamAPIISteamUserGetAuthTicketForWebApiFn = fn (voidptr, &char) u32
type SteamAPIISteamUserBeginAuthSessionFn = fn (voidptr, voidptr, i32, u64) i32
type SteamAPIISteamUserEndAuthSessionFn = fn (voidptr, u64)
type SteamAPIISteamUserCancelAuthTicketFn = fn (voidptr, u32)
type SteamAPIISteamUserUserHasLicenseForAppFn = fn (voidptr, u64, u32) i32
type SteamAPIISteamUserRequestEncryptedAppTicketFn = fn (voidptr, voidptr, i32) u64
type SteamAPIISteamUserGetEncryptedAppTicketFn = fn (voidptr, voidptr, i32, &u32) bool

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

// get_auth_session_ticket returns a ticket for authenticating with a game server or peer.
pub fn get_auth_session_ticket() !AuthTicket {
	user := steam_user()!
	mut data := []u8{len: auth_ticket_max_len}
	mut size := u32(0)
	func := SteamAPIISteamUserGetAuthSessionTicketFn(bridge.sym('SteamAPI_ISteamUser_GetAuthSessionTicket')!)
	handle := func(user, data.data, auth_ticket_max_len, &size, unsafe { nil })
	if handle == auth_ticket_invalid || size == 0 {
		return error('Steam auth session ticket is unavailable')
	}
	return AuthTicket{
		handle: handle
		data:   data[..int(size)].clone()
	}
}

// get_auth_ticket_for_web_api requests a ticket for ISteamUserAuth/AuthenticateUserTicket.
pub fn get_auth_ticket_for_web_api(identity string) !u32 {
	user := steam_user()!
	func := SteamAPIISteamUserGetAuthTicketForWebApiFn(bridge.sym('SteamAPI_ISteamUser_GetAuthTicketForWebApi')!)
	identity_ptr := if identity == '' { &char(unsafe { nil }) } else { identity.str }
	handle := func(user, identity_ptr)
	if handle == auth_ticket_invalid {
		return error('Steam web API auth ticket is unavailable')
	}
	return handle
}

// begin_auth_session starts authenticating a ticket from the given user.
pub fn begin_auth_session(ticket []u8, steam_id u64) !i32 {
	user := steam_user()!
	func := SteamAPIISteamUserBeginAuthSessionFn(bridge.sym('SteamAPI_ISteamUser_BeginAuthSession')!)
	payload := if ticket.len > 0 { ticket.data } else { voidptr(0) }
	return func(user, payload, i32(ticket.len), steam_id)
}

// end_auth_session stops tracking an auth session for the given user.
pub fn end_auth_session(steam_id u64) ! {
	user := steam_user()!
	func := SteamAPIISteamUserEndAuthSessionFn(bridge.sym('SteamAPI_ISteamUser_EndAuthSession')!)
	func(user, steam_id)
}

// cancel_auth_ticket cancels a ticket issued by get_auth_session_ticket or get_auth_ticket_for_web_api.
pub fn cancel_auth_ticket(handle u32) ! {
	user := steam_user()!
	func := SteamAPIISteamUserCancelAuthTicketFn(bridge.sym('SteamAPI_ISteamUser_CancelAuthTicket')!)
	func(user, handle)
}

// user_has_license_for_app reports whether an authenticated user owns the given app.
pub fn user_has_license_for_app(steam_id u64, app_id u32) !i32 {
	user := steam_user()!
	func := SteamAPIISteamUserUserHasLicenseForAppFn(bridge.sym('SteamAPI_ISteamUser_UserHasLicenseForApp')!)
	return func(user, steam_id, app_id)
}

// request_encrypted_app_ticket requests an encrypted app ticket.
pub fn request_encrypted_app_ticket(data []u8) !u64 {
	user := steam_user()!
	func := SteamAPIISteamUserRequestEncryptedAppTicketFn(bridge.sym('SteamAPI_ISteamUser_RequestEncryptedAppTicket')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	call := func(user, payload, i32(data.len))
	if call == 0 {
		return error('Steam encrypted app ticket could not be requested')
	}
	return call
}

// get_encrypted_app_ticket returns the last requested encrypted app ticket.
pub fn get_encrypted_app_ticket() ![]u8 {
	user := steam_user()!
	func := SteamAPIISteamUserGetEncryptedAppTicketFn(bridge.sym('SteamAPI_ISteamUser_GetEncryptedAppTicket')!)
	mut size := u32(0)
	func(user, unsafe { nil }, 0, &size)
	if size == 0 {
		return error('Steam encrypted app ticket is unavailable')
	}
	mut data := []u8{len: int(size)}
	if !func(user, data.data, i32(size), &size) {
		return error('Steam encrypted app ticket is unavailable')
	}
	return data[..int(size)].clone()
}

// start_voice_recording starts capturing microphone audio.
pub fn start_voice_recording() ! {
	user := steam_user()!
	func := SteamAPIISteamUserStartVoiceRecordingFn(bridge.sym('SteamAPI_ISteamUser_StartVoiceRecording')!)
	func(user)
}

// stop_voice_recording stops capturing microphone audio.
pub fn stop_voice_recording() ! {
	user := steam_user()!
	func := SteamAPIISteamUserStopVoiceRecordingFn(bridge.sym('SteamAPI_ISteamUser_StopVoiceRecording')!)
	func(user)
}

// get_available_voice returns how much compressed voice data is ready.
pub fn get_available_voice() !VoiceAvailable {
	user := steam_user()!
	mut compressed := u32(0)
	func := SteamAPIISteamUserGetAvailableVoiceFn(bridge.sym('SteamAPI_ISteamUser_GetAvailableVoice')!)
	result := func(user, &compressed, unsafe { nil }, 0)
	return VoiceAvailable{
		result:     result
		compressed: compressed
	}
}

// get_voice reads compressed microphone data.
pub fn get_voice() ![]u8 {
	available := get_available_voice()!
	if available.result == voice_result_no_data || available.result == voice_result_not_recording {
		return []u8{}
	}
	if available.result != voice_result_ok {
		return error('Steam voice data is unavailable')
	}
	if available.compressed == 0 {
		return []u8{}
	}
	user := steam_user()!
	mut data := []u8{len: int(available.compressed)}
	mut written := u32(0)
	func := SteamAPIISteamUserGetVoiceFn(bridge.sym('SteamAPI_ISteamUser_GetVoice')!)
	result := func(user, true, data.data, available.compressed, &written, false, unsafe { nil },
		0, unsafe { nil }, 0)
	if result == voice_result_no_data {
		return []u8{}
	}
	if result != voice_result_ok {
		return error('Steam voice data is unavailable')
	}
	return data[..int(written)].clone()
}

// decompress_voice decodes compressed voice data into 16-bit PCM.
pub fn decompress_voice(compressed []u8, sample_rate u32) ![]u8 {
	user := steam_user()!
	func := SteamAPIISteamUserDecompressVoiceFn(bridge.sym('SteamAPI_ISteamUser_DecompressVoice')!)
	payload := if compressed.len > 0 { compressed.data } else { voidptr(0) }
	mut size := u32(voice_buffer_len)
	mut data := []u8{len: voice_buffer_len}
	mut written := u32(0)
	mut result := func(user, payload, u32(compressed.len), data.data, size, &written, sample_rate)
	if result == voice_result_buffer_too_small && written > size {
		size = written
		data = []u8{len: int(size)}
		result = func(user, payload, u32(compressed.len), data.data, size, &written, sample_rate)
	}
	if result != voice_result_ok {
		return error('Steam voice data could not be decompressed')
	}
	return data[..int(written)].clone()
}

// get_voice_optimal_sample_rate returns the native Steam voice sample rate.
pub fn get_voice_optimal_sample_rate() !u32 {
	user := steam_user()!
	func := SteamAPIISteamUserGetVoiceOptimalSampleRateFn(bridge.sym('SteamAPI_ISteamUser_GetVoiceOptimalSampleRate')!)
	return func(user)
}
