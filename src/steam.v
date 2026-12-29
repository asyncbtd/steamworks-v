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

const steam_err_msg_len = 1024
const steam_api_init_ok = i32(0)

type SteamAPIInitFlatFn = fn (&char) i32
type SteamAPIShutdownFn = fn ()
type SteamAPIIsSteamRunningFn = fn () bool
type SteamAPIRestartAppIfNecessaryFn = fn (u32) bool
type SteamAPISteamUserFn = fn () voidptr
type SteamAPISteamFriendsFn = fn () voidptr
type SteamAPIISteamUserGetSteamIDFn = fn (voidptr) u64
type SteamAPIISteamFriendsGetPersonaNameFn = fn (voidptr) &char

// initialize starts the Steamworks API for the current process.
pub fn initialize() ! {
	mut err_msg := [steam_err_msg_len]char{}
	func := SteamAPIInitFlatFn(bridge.sym('SteamAPI_InitFlat')!)
	result := func(&err_msg[0])
	if result == steam_api_init_ok {
		start_manual_dispatch()!
		return
	}
	msg := unsafe { cstring_to_vstring(&err_msg[0]) }
	if msg.len > 0 {
		return error(msg)
	}
	return error('SteamAPI_InitFlat failed: ${result}')
}

// shutdown releases the Steamworks API if it was initialized.
pub fn shutdown() {
	if !is_ready() {
		return
	}
	if !is_game_server_ready() {
		stop_manual_dispatch()
	}
	clear_warning_message_hook()
	clear_matchmaking_servers()
	func := SteamAPIShutdownFn(bridge.sym('SteamAPI_Shutdown') or { return })
	func()
}

// is_running reports whether the Steam client process is running.
pub fn is_running() bool {
	func := SteamAPIIsSteamRunningFn(bridge.sym('SteamAPI_IsSteamRunning') or { return false })
	return func()
}

// restart_app_if_necessary reports whether the process should exit so Steam can relaunch it.
pub fn restart_app_if_necessary(app_id u32) bool {
	func := SteamAPIRestartAppIfNecessaryFn(bridge.sym('SteamAPI_RestartAppIfNecessary') or {
		return false
	})
	return func(app_id)
}

// get_user_id returns the Steam ID of the logged-in user.
pub fn get_user_id() !u64 {
	user := steam_user()!
	func := SteamAPIISteamUserGetSteamIDFn(bridge.sym('SteamAPI_ISteamUser_GetSteamID')!)
	return func(user)
}

// get_persona_name returns the persona name of the logged-in user.
pub fn get_persona_name() !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetPersonaNameFn(bridge.sym('SteamAPI_ISteamFriends_GetPersonaName')!)
	return native_string(func(friends), 'Steam persona name is unavailable')
}

// run_callbacks dispatches pending Steamworks callbacks.
pub fn run_callbacks() {
	if !is_ready() && !is_game_server_ready() {
		return
	}
	dispatch_callbacks()
}

fn is_ready() bool {
	user := steam_user_ptr() or { return false }
	return !isnil(user)
}

fn steam_user() !voidptr {
	user := steam_user_ptr()!
	if isnil(user) {
		return error('Steam is not initialized')
	}
	return user
}

fn steam_friends() !voidptr {
	func := SteamAPISteamFriendsFn(bridge.sym('SteamAPI_SteamFriends_v018')!)
	friends := func()
	if isnil(friends) {
		return error('Steam is not initialized')
	}
	return friends
}

fn steam_user_ptr() !voidptr {
	func := SteamAPISteamUserFn(bridge.sym('SteamAPI_SteamUser_v023')!)
	return func()
}
