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

// steam_client_interface_version is the ISteamClient interface version.
pub const steam_client_interface_version = 'SteamClient023'
// steam_user_interface_version is the ISteamUser interface version.
pub const steam_user_interface_version = 'SteamUser023'
// steam_game_server_interface_version is the ISteamGameServer interface version.
pub const steam_game_server_interface_version = 'SteamGameServer015'
// steam_friends_interface_version is the ISteamFriends interface version.
pub const steam_friends_interface_version = 'SteamFriends018'
// steam_utils_interface_version is the ISteamUtils interface version.
pub const steam_utils_interface_version = 'SteamUtils011'
// steam_matchmaking_interface_version is the ISteamMatchmaking interface version.
pub const steam_matchmaking_interface_version = 'SteamMatchMaking009'
// steam_matchmaking_servers_interface_version is the ISteamMatchmakingServers interface version.
pub const steam_matchmaking_servers_interface_version = 'SteamMatchMakingServers003'
// steam_user_stats_interface_version is the ISteamUserStats interface version.
pub const steam_user_stats_interface_version = 'STEAMUSERSTATS_INTERFACE_VERSION013'
// steam_game_server_stats_interface_version is the ISteamGameServerStats interface version.
pub const steam_game_server_stats_interface_version = 'SteamGameServerStats001'
// steam_apps_interface_version is the ISteamApps interface version.
pub const steam_apps_interface_version = 'STEAMAPPS_INTERFACE_VERSION009'
// steam_networking_interface_version is the ISteamNetworking interface version.
pub const steam_networking_interface_version = 'SteamNetworking006'
// steam_remote_storage_interface_version is the ISteamRemoteStorage interface version.
pub const steam_remote_storage_interface_version = 'STEAMREMOTESTORAGE_INTERFACE_VERSION016'
// steam_screenshots_interface_version is the ISteamScreenshots interface version.
pub const steam_screenshots_interface_version = 'STEAMSCREENSHOTS_INTERFACE_VERSION003'
// steam_http_interface_version is the ISteamHTTP interface version.
pub const steam_http_interface_version = 'STEAMHTTP_INTERFACE_VERSION003'
// steam_controller_interface_version is the ISteamController interface version.
pub const steam_controller_interface_version = 'SteamController008'
// steam_ugc_interface_version is the ISteamUGC interface version.
pub const steam_ugc_interface_version = 'STEAMUGC_INTERFACE_VERSION021'
// steam_music_interface_version is the ISteamMusic interface version.
pub const steam_music_interface_version = 'STEAMMUSIC_INTERFACE_VERSION001'
// steam_html_surface_interface_version is the ISteamHTMLSurface interface version.
pub const steam_html_surface_interface_version = 'STEAMHTMLSURFACE_INTERFACE_VERSION_005'
// steam_inventory_interface_version is the ISteamInventory interface version.
pub const steam_inventory_interface_version = 'STEAMINVENTORY_INTERFACE_V003'
// steam_video_interface_version is the ISteamVideo interface version.
pub const steam_video_interface_version = 'STEAMVIDEO_INTERFACE_V007'
// steam_parental_settings_interface_version is the ISteamParentalSettings interface version.
pub const steam_parental_settings_interface_version = 'STEAMPARENTALSETTINGS_INTERFACE_VERSION001'
// steam_input_interface_version is the ISteamInput interface version.
pub const steam_input_interface_version = 'SteamInput007'
// steam_parties_interface_version is the ISteamParties interface version.
pub const steam_parties_interface_version = 'SteamParties002'
// steam_remote_play_interface_version is the ISteamRemotePlay interface version.
pub const steam_remote_play_interface_version = 'STEAMREMOTEPLAY_INTERFACE_VERSION004'
// account_type_invalid is an unset Steam account type.
pub const account_type_invalid = 0
// account_type_individual is a single-user Steam account.
pub const account_type_individual = 1
// account_type_multiseat is a multiseat Steam account.
pub const account_type_multiseat = 2
// account_type_game_server is a persistent game server account.
pub const account_type_game_server = 3
// account_type_anon_game_server is an anonymous game server account.
pub const account_type_anon_game_server = 4
// account_type_pending is a pending Steam account.
pub const account_type_pending = 5
// account_type_content_server is a content server account.
pub const account_type_content_server = 6
// account_type_clan is a Steam clan account.
pub const account_type_clan = 7
// account_type_chat is a Steam chat account.
pub const account_type_chat = 8
// account_type_console_user is a console user account.
pub const account_type_console_user = 9
// account_type_anon_user is an anonymous Steam user account.
pub const account_type_anon_user = 10
// steam_ip_type_ipv4 is an IPv4 Steam address.
pub const steam_ip_type_ipv4 = 0
// steam_ip_type_ipv6 is an IPv6 Steam address.
pub const steam_ip_type_ipv6 = 1

// SteamLocalUser is a locally created Steam user and its pipe.
pub struct SteamLocalUser {
pub:
	user i32
	pipe i32
}

// SteamIPAddress is a Steam IPv4 or IPv6 address.
pub struct SteamIPAddress {
pub:
	ipv4 u32
	ipv6 [16]u8
	kind i32
}

type SteamAPISteamClientFn = fn () voidptr
type SteamAPIGetHSteamPipeFnClient = fn () i32
type SteamAPIGetHSteamUserFn = fn () i32
type SteamAPIISteamClientCreateSteamPipeFn = fn (voidptr) i32
type SteamAPIISteamClientBReleaseSteamPipeFn = fn (voidptr, i32) bool
type SteamAPIISteamClientConnectToGlobalUserFn = fn (voidptr, i32) i32
type SteamAPIISteamClientCreateLocalUserFn = fn (voidptr, &i32, i32) i32
type SteamAPIISteamClientReleaseUserFn = fn (voidptr, i32, i32)
type SteamAPIISteamClientGetISteamUserFn = fn (voidptr, i32, i32, &char) voidptr
type SteamAPIISteamClientGetISteamUtilsFn = fn (voidptr, i32, &char) voidptr
type SteamAPIISteamClientGetIPCCallCountFn = fn (voidptr) u32
type SteamAPIISteamClientSetWarningMessageHookFn = fn (voidptr, voidptr)
type SteamAPIISteamClientBShutdownIfAllPipesClosedFn = fn (voidptr) bool

fn C.steam_client_set_local_ip_binding(voidptr, voidptr, u32, &u8, i32, u16)
fn C.steam_warning_message_hook(i32, &char)
fn C.steam_warning_queue_clear()

// get_steam_pipe returns the HSteamPipe handle of the current Steam client.
pub fn get_steam_pipe() !i32 {
	func := SteamAPIGetHSteamPipeFnClient(bridge.sym('SteamAPI_GetHSteamPipe')!)
	pipe := func()
	if pipe == 0 {
		return error('Steam pipe is unavailable')
	}
	return pipe
}

// get_steam_user_handle returns the HSteamUser handle of the current Steam client.
pub fn get_steam_user_handle() !i32 {
	func := SteamAPIGetHSteamUserFn(bridge.sym('SteamAPI_GetHSteamUser')!)
	user := func()
	if user == 0 {
		return error('Steam user handle is unavailable')
	}
	return user
}

// create_steam_pipe creates a communication pipe to the Steam client.
pub fn create_steam_pipe() !i32 {
	client := steam_client()!
	func := SteamAPIISteamClientCreateSteamPipeFn(bridge.sym('SteamAPI_ISteamClient_CreateSteamPipe')!)
	pipe := func(client)
	if pipe == 0 {
		return error('Steam pipe could not be created')
	}
	return pipe
}

// release_steam_pipe releases a previously created Steam communication pipe.
pub fn release_steam_pipe(pipe i32) !bool {
	client := steam_client()!
	func := SteamAPIISteamClientBReleaseSteamPipeFn(bridge.sym('SteamAPI_ISteamClient_BReleaseSteamPipe')!)
	return func(client, pipe)
}

// connect_to_global_user connects to the existing global Steam user.
pub fn connect_to_global_user(pipe i32) !i32 {
	client := steam_client()!
	func := SteamAPIISteamClientConnectToGlobalUserFn(bridge.sym('SteamAPI_ISteamClient_ConnectToGlobalUser')!)
	user := func(client, pipe)
	if user == 0 {
		return error('Steam global user is unavailable')
	}
	return user
}

// create_local_user creates a Steam user that is not shared with other processes.
pub fn create_local_user(account_type i32) !SteamLocalUser {
	client := steam_client()!
	mut pipe := i32(0)
	func := SteamAPIISteamClientCreateLocalUserFn(bridge.sym('SteamAPI_ISteamClient_CreateLocalUser')!)
	user := func(client, &pipe, account_type)
	if user == 0 || pipe == 0 {
		return error('Steam local user could not be created')
	}
	return SteamLocalUser{
		user: user
		pipe: pipe
	}
}

// release_user releases a previously created Steam user.
pub fn release_user(pipe i32, user i32) ! {
	client := steam_client()!
	func := SteamAPIISteamClientReleaseUserFn(bridge.sym('SteamAPI_ISteamClient_ReleaseUser')!)
	func(client, pipe, user)
}

// get_client_steam_user returns the ISteamUser interface for the given user and pipe.
pub fn get_client_steam_user(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamUser', user, pipe, version,
		steam_user_interface_version)
}

// get_client_game_server returns the ISteamGameServer interface for the given user and pipe.
pub fn get_client_game_server(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamGameServer', user, pipe,
		version, steam_game_server_interface_version)
}

// set_local_ip_binding sets the local IP and port used before creating a local user.
pub fn set_local_ip_binding(address SteamIPAddress, port u16) ! {
	client := steam_client()!
	func := bridge.sym('SteamAPI_ISteamClient_SetLocalIPBinding')!
	C.steam_client_set_local_ip_binding(func, client, address.ipv4, &address.ipv6[0], address.kind,
		port)
}

// get_client_steam_friends returns the ISteamFriends interface for the given user and pipe.
pub fn get_client_steam_friends(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamFriends', user, pipe, version,
		steam_friends_interface_version)
}

// get_client_steam_utils returns the ISteamUtils interface for the given pipe.
pub fn get_client_steam_utils(pipe i32, version string) !u64 {
	client := steam_client()!
	func := SteamAPIISteamClientGetISteamUtilsFn(bridge.sym('SteamAPI_ISteamClient_GetISteamUtils')!)
	iface := func(client, pipe, client_interface_version(version, steam_utils_interface_version))
	return client_interface_handle(iface, 'Steam utils interface is unavailable')
}

// get_client_steam_matchmaking returns the ISteamMatchmaking interface for the given user and pipe.
pub fn get_client_steam_matchmaking(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamMatchmaking', user, pipe,
		version, steam_matchmaking_interface_version)
}

// get_client_steam_matchmaking_servers returns the ISteamMatchmakingServers interface for the given user and pipe.
pub fn get_client_steam_matchmaking_servers(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamMatchmakingServers', user,
		pipe, version, steam_matchmaking_servers_interface_version)
}

// get_client_generic_interface returns a generic Steam interface for the given user, pipe, and version.
pub fn get_client_generic_interface(user i32, pipe i32, version string) !u64 {
	if version == '' {
		return error('Steam interface version is required')
	}
	return client_user_interface('SteamAPI_ISteamClient_GetISteamGenericInterface', user, pipe,
		version, version)
}

// get_client_steam_user_stats returns the ISteamUserStats interface for the given user and pipe.
pub fn get_client_steam_user_stats(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamUserStats', user, pipe, version,
		steam_user_stats_interface_version)
}

// get_client_game_server_stats returns the ISteamGameServerStats interface for the given user and pipe.
pub fn get_client_game_server_stats(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamGameServerStats', user, pipe,
		version, steam_game_server_stats_interface_version)
}

// get_client_steam_apps returns the ISteamApps interface for the given user and pipe.
pub fn get_client_steam_apps(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamApps', user, pipe, version,
		steam_apps_interface_version)
}

// get_client_steam_networking returns the ISteamNetworking interface for the given user and pipe.
pub fn get_client_steam_networking(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamNetworking', user, pipe, version,
		steam_networking_interface_version)
}

// get_client_remote_storage returns the ISteamRemoteStorage interface for the given user and pipe.
pub fn get_client_remote_storage(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamRemoteStorage', user, pipe,
		version, steam_remote_storage_interface_version)
}

// get_client_screenshots returns the ISteamScreenshots interface for the given user and pipe.
pub fn get_client_screenshots(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamScreenshots', user, pipe,
		version, steam_screenshots_interface_version)
}

// get_client_ipc_call_count returns the number of IPC calls made since the last query.
pub fn get_client_ipc_call_count() !u32 {
	client := steam_client()!
	func := SteamAPIISteamClientGetIPCCallCountFn(bridge.sym('SteamAPI_ISteamClient_GetIPCCallCount')!)
	return func(client)
}

// set_client_warning_message_hook installs a C hook that queues Steam API warning messages.
pub fn set_client_warning_message_hook() ! {
	client := steam_client()!
	C.steam_warning_queue_clear()
	func := SteamAPIISteamClientSetWarningMessageHookFn(bridge.sym('SteamAPI_ISteamClient_SetWarningMessageHook')!)
	func(client, voidptr(C.steam_warning_message_hook))
}

// shutdown_if_all_pipes_closed shuts down the Steam client library when every pipe is closed.
pub fn shutdown_if_all_pipes_closed() !bool {
	client := steam_client()!
	func := SteamAPIISteamClientBShutdownIfAllPipesClosedFn(bridge.sym('SteamAPI_ISteamClient_BShutdownIfAllPipesClosed')!)
	return func(client)
}

// get_client_http returns the ISteamHTTP interface for the given user and pipe.
pub fn get_client_http(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamHTTP', user, pipe, version,
		steam_http_interface_version)
}

// get_client_controller returns the ISteamController interface for the given user and pipe.
pub fn get_client_controller(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamController', user, pipe, version,
		steam_controller_interface_version)
}

// get_client_ugc returns the ISteamUGC interface for the given user and pipe.
pub fn get_client_ugc(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamUGC', user, pipe, version,
		steam_ugc_interface_version)
}

// get_client_music returns the ISteamMusic interface for the given user and pipe.
pub fn get_client_music(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamMusic', user, pipe, version,
		steam_music_interface_version)
}

// get_client_html_surface returns the ISteamHTMLSurface interface for the given user and pipe.
pub fn get_client_html_surface(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamHTMLSurface', user, pipe,
		version, steam_html_surface_interface_version)
}

// get_client_inventory returns the ISteamInventory interface for the given user and pipe.
pub fn get_client_inventory(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamInventory', user, pipe, version,
		steam_inventory_interface_version)
}

// get_client_video returns the ISteamVideo interface for the given user and pipe.
pub fn get_client_video(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamVideo', user, pipe, version,
		steam_video_interface_version)
}

// get_client_parental_settings returns the ISteamParentalSettings interface for the given user and pipe.
pub fn get_client_parental_settings(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamParentalSettings', user, pipe,
		version, steam_parental_settings_interface_version)
}

// get_client_input returns the ISteamInput interface for the given user and pipe.
pub fn get_client_input(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamInput', user, pipe, version,
		steam_input_interface_version)
}

// get_client_parties returns the ISteamParties interface for the given user and pipe.
pub fn get_client_parties(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamParties', user, pipe, version,
		steam_parties_interface_version)
}

// get_client_remote_play returns the ISteamRemotePlay interface for the given user and pipe.
pub fn get_client_remote_play(user i32, pipe i32, version string) !u64 {
	return client_user_interface('SteamAPI_ISteamClient_GetISteamRemotePlay', user, pipe, version,
		steam_remote_play_interface_version)
}

fn steam_client() !voidptr {
	if !is_ready() && !is_game_server_ready() {
		return error('Steam is not initialized')
	}
	func := SteamAPISteamClientFn(bridge.sym('SteamClient')!)
	client := func()
	if isnil(client) {
		return error('Steam is not initialized')
	}
	return client
}

fn client_user_interface(symbol string, user i32, pipe i32, version string, fallback string) !u64 {
	client := steam_client()!
	func := SteamAPIISteamClientGetISteamUserFn(bridge.sym(symbol)!)
	iface := func(client, user, pipe, client_interface_version(version, fallback))
	return client_interface_handle(iface, 'Steam interface is unavailable')
}

fn client_interface_handle(iface voidptr, missing string) !u64 {
	if isnil(iface) {
		return error(missing)
	}
	return u64(iface)
}

fn client_interface_version(version string, fallback string) &char {
	if version == '' {
		return fallback.str
	}
	return version.str
}
