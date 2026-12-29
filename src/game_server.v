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

// server_mode_no_authentication does not authenticate user logins and does not list the server.
pub const server_mode_no_authentication = 1
// server_mode_authentication authenticates users and lists the server without VAC.
pub const server_mode_authentication = 2
// server_mode_authentication_and_secure authenticates users, lists the server, and enables VAC.
pub const server_mode_authentication_and_secure = 3
// game_server_query_port_shared uses the game socket for server browser queries.
pub const game_server_query_port_shared = u16(0xffff)

// GameServerOutgoingPacket is a master server packet that should be sent on the shared game socket.
pub struct GameServerOutgoingPacket {
pub:
	data []u8
	ip   u32
	port u16
}

const game_server_outgoing_packet_len = 16 * 1024

type SteamInternalGameServerInitV2Fn = fn (u32, u16, u16, i32, &char, &char, &char) i32
type SteamGameServerShutdownFn = fn ()
type SteamGameServerBSecureFn = fn () bool
type SteamGameServerGetSteamIDFn = fn () u64
type SteamGameServerGetHSteamPipeFn = fn () i32
type SteamGameServerGetHSteamUserFn = fn () i32
type SteamAPISteamGameServerFn = fn () voidptr
type SteamAPIISteamGameServerSetProductFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetGameDescriptionFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetModDirFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetDedicatedServerFn = fn (voidptr, bool)
type SteamAPIISteamGameServerLogOnFn = fn (voidptr, &char)
type SteamAPIISteamGameServerLogOnAnonymousFn = fn (voidptr)
type SteamAPIISteamGameServerLogOffFn = fn (voidptr)
type SteamAPIISteamGameServerBLoggedOnFn = fn (voidptr) bool
type SteamAPIISteamGameServerBSecureFn = fn (voidptr) bool
type SteamAPIISteamGameServerGetSteamIDFn = fn (voidptr) u64
type SteamAPIISteamGameServerWasRestartRequestedFn = fn (voidptr) bool
type SteamAPIISteamGameServerSetMaxPlayerCountFn = fn (voidptr, i32)
type SteamAPIISteamGameServerSetBotPlayerCountFn = fn (voidptr, i32)
type SteamAPIISteamGameServerSetServerNameFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetMapNameFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetPasswordProtectedFn = fn (voidptr, bool)
type SteamAPIISteamGameServerSetSpectatorPortFn = fn (voidptr, u16)
type SteamAPIISteamGameServerSetSpectatorServerNameFn = fn (voidptr, &char)
type SteamAPIISteamGameServerClearAllKeyValuesFn = fn (voidptr)
type SteamAPIISteamGameServerSetKeyValueFn = fn (voidptr, &char, &char)
type SteamAPIISteamGameServerSetGameTagsFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetGameDataFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetRegionFn = fn (voidptr, &char)
type SteamAPIISteamGameServerSetAdvertiseServerActiveFn = fn (voidptr, bool)
type SteamAPIISteamGameServerGetAuthSessionTicketFn = fn (voidptr, voidptr, i32, &u32, voidptr) u32
type SteamAPIISteamGameServerBeginAuthSessionFn = fn (voidptr, voidptr, i32, u64) i32
type SteamAPIISteamGameServerEndAuthSessionFn = fn (voidptr, u64)
type SteamAPIISteamGameServerCancelAuthTicketFn = fn (voidptr, u32)
type SteamAPIISteamGameServerUserHasLicenseForAppFn = fn (voidptr, u64, u32) i32
type SteamAPIISteamGameServerRequestUserGroupStatusFn = fn (voidptr, u64, u64) bool
type SteamAPIISteamGameServerHandleIncomingPacketFn = fn (voidptr, voidptr, i32, u32, u16) bool
type SteamAPIISteamGameServerGetNextOutgoingPacketFn = fn (voidptr, voidptr, i32, &u32, &u16) i32
type SteamAPIISteamGameServerAssociateWithClanFn = fn (voidptr, u64) u64
type SteamAPIISteamGameServerComputeNewPlayerCompatibilityFn = fn (voidptr, u64) u64
type SteamAPIISteamGameServerCreateUnauthenticatedUserConnectionFn = fn (voidptr) u64
type SteamAPIISteamGameServerBUpdateUserDataFn = fn (voidptr, u64, &char, u32) bool

fn C.steam_game_server_interface_versions() &char
fn C.steam_game_server_get_public_ip(voidptr, voidptr, &u32, &u8, &i32)

// initialize_game_server starts the Steamworks game server API for the current process.
pub fn initialize_game_server(ip u32, game_port u16, query_port u16, server_mode i32, version string) ! {
	mut err_msg := [steam_err_msg_len]char{}
	func := SteamInternalGameServerInitV2Fn(bridge.sym('SteamInternal_GameServer_Init_V2')!)
	result := func(ip, game_port, query_port, server_mode, version.str, C.steam_game_server_interface_versions(),
		&err_msg[0])
	if result == steam_api_init_ok {
		ensure_manual_dispatch()!
		if !is_ready() {
			C.steam_callback_queue_clear()
		}
		return
	}
	msg := unsafe { cstring_to_vstring(&err_msg[0]) }
	if msg.len > 0 {
		return error(msg)
	}
	return error('SteamInternal_GameServer_Init_V2 failed: ${result}')
}

// shutdown_game_server releases the Steamworks game server API if it was initialized.
pub fn shutdown_game_server() {
	if !is_game_server_ready() {
		return
	}
	func := SteamGameServerShutdownFn(bridge.sym('SteamGameServer_Shutdown') or { return })
	func()
	if !is_ready() {
		stop_manual_dispatch()
	}
}

// run_game_server_callbacks dispatches pending Steamworks game server callbacks.
pub fn run_game_server_callbacks() {
	if !is_game_server_ready() {
		return
	}
	dispatch_game_server_callbacks()
}

// get_game_server_pipe returns the HSteamPipe handle of the current game server.
pub fn get_game_server_pipe() !i32 {
	if !is_game_server_ready() {
		return error('Steam game server is not initialized')
	}
	func := SteamGameServerGetHSteamPipeFn(bridge.sym('SteamGameServer_GetHSteamPipe')!)
	pipe := func()
	if pipe == 0 {
		return error('Steam game server pipe is unavailable')
	}
	return pipe
}

// get_game_server_user returns the HSteamUser handle of the current game server.
pub fn get_game_server_user() !i32 {
	if !is_game_server_ready() {
		return error('Steam game server is not initialized')
	}
	func := SteamGameServerGetHSteamUserFn(bridge.sym('SteamGameServer_GetHSteamUser')!)
	user := func()
	if user == 0 {
		return error('Steam game server user is unavailable')
	}
	return user
}

// is_game_server_secure reports whether the current game server is VAC secure.
pub fn is_game_server_secure() bool {
	func := SteamGameServerBSecureFn(bridge.sym('SteamGameServer_BSecure') or { return false })
	return func()
}

// get_game_server_steam_id returns the Steam ID of the current game server.
pub fn get_game_server_steam_id() !u64 {
	if !is_game_server_ready() {
		return error('Steam game server is not initialized')
	}
	func := SteamGameServerGetSteamIDFn(bridge.sym('SteamGameServer_GetSteamID')!)
	steam_id := func()
	if steam_id == 0 {
		return error('Steam game server ID is unavailable')
	}
	return steam_id
}

// set_game_server_product sets the game product identifier advertised by the server.
pub fn set_game_server_product(product string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetProductFn(bridge.sym('SteamAPI_ISteamGameServer_SetProduct')!)
	func(server, product.str)
}

// set_game_server_description sets the game description advertised by the server.
pub fn set_game_server_description(description string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetGameDescriptionFn(bridge.sym('SteamAPI_ISteamGameServer_SetGameDescription')!)
	func(server, description.str)
}

// set_game_server_mod_dir sets the mod directory advertised by the server.
pub fn set_game_server_mod_dir(mod_dir string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetModDirFn(bridge.sym('SteamAPI_ISteamGameServer_SetModDir')!)
	func(server, mod_dir.str)
}

// set_game_server_dedicated marks whether the current process is a dedicated server.
pub fn set_game_server_dedicated(dedicated bool) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetDedicatedServerFn(bridge.sym('SteamAPI_ISteamGameServer_SetDedicatedServer')!)
	func(server, dedicated)
}

// log_on_game_server logs the game server on with a persistent server token.
pub fn log_on_game_server(token string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerLogOnFn(bridge.sym('SteamAPI_ISteamGameServer_LogOn')!)
	func(server, token.str)
}

// log_on_game_server_anonymous logs the game server on with an anonymous account.
pub fn log_on_game_server_anonymous() ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerLogOnAnonymousFn(bridge.sym('SteamAPI_ISteamGameServer_LogOnAnonymous')!)
	func(server)
}

// log_off_game_server logs the game server off Steam.
pub fn log_off_game_server() ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerLogOffFn(bridge.sym('SteamAPI_ISteamGameServer_LogOff')!)
	func(server)
}

// is_game_server_logged_on reports whether the game server is logged on to Steam.
pub fn is_game_server_logged_on() !bool {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerBLoggedOnFn(bridge.sym('SteamAPI_ISteamGameServer_BLoggedOn')!)
	return func(server)
}

// is_game_server_vac_secure reports whether the ISteamGameServer instance is VAC secure.
pub fn is_game_server_vac_secure() !bool {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerBSecureFn(bridge.sym('SteamAPI_ISteamGameServer_BSecure')!)
	return func(server)
}

// get_game_server_id returns the Steam ID of the ISteamGameServer instance.
pub fn get_game_server_id() !u64 {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerGetSteamIDFn(bridge.sym('SteamAPI_ISteamGameServer_GetSteamID')!)
	return func(server)
}

// was_game_server_restart_requested reports whether the master server asked the game server to restart.
pub fn was_game_server_restart_requested() !bool {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerWasRestartRequestedFn(bridge.sym('SteamAPI_ISteamGameServer_WasRestartRequested')!)
	return func(server)
}

// set_game_server_max_player_count sets the maximum player count advertised by the server.
pub fn set_game_server_max_player_count(players i32) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetMaxPlayerCountFn(bridge.sym('SteamAPI_ISteamGameServer_SetMaxPlayerCount')!)
	func(server, players)
}

// set_game_server_bot_player_count sets the bot player count advertised by the server.
pub fn set_game_server_bot_player_count(players i32) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetBotPlayerCountFn(bridge.sym('SteamAPI_ISteamGameServer_SetBotPlayerCount')!)
	func(server, players)
}

// set_game_server_name sets the server name advertised in the server browser.
pub fn set_game_server_name(name string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetServerNameFn(bridge.sym('SteamAPI_ISteamGameServer_SetServerName')!)
	func(server, name.str)
}

// set_game_server_map_name sets the map name advertised in the server browser.
pub fn set_game_server_map_name(map_name string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetMapNameFn(bridge.sym('SteamAPI_ISteamGameServer_SetMapName')!)
	func(server, map_name.str)
}

// set_game_server_password_protected marks whether the server requires a password.
pub fn set_game_server_password_protected(password_protected bool) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetPasswordProtectedFn(bridge.sym('SteamAPI_ISteamGameServer_SetPasswordProtected')!)
	func(server, password_protected)
}

// set_game_server_spectator_port sets the spectator port advertised by the server.
pub fn set_game_server_spectator_port(port u16) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetSpectatorPortFn(bridge.sym('SteamAPI_ISteamGameServer_SetSpectatorPort')!)
	func(server, port)
}

// set_game_server_spectator_name sets the spectator server name advertised by the server.
pub fn set_game_server_spectator_name(name string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetSpectatorServerNameFn(bridge.sym('SteamAPI_ISteamGameServer_SetSpectatorServerName')!)
	func(server, name.str)
}

// clear_game_server_key_values clears the key/value pairs advertised by the server.
pub fn clear_game_server_key_values() ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerClearAllKeyValuesFn(bridge.sym('SteamAPI_ISteamGameServer_ClearAllKeyValues')!)
	func(server)
}

// set_game_server_key_value sets a key/value pair advertised by the server.
pub fn set_game_server_key_value(key string, value string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetKeyValueFn(bridge.sym('SteamAPI_ISteamGameServer_SetKeyValue')!)
	func(server, key.str, value.str)
}

// set_game_server_tags sets the game tags advertised by the server.
pub fn set_game_server_tags(tags string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetGameTagsFn(bridge.sym('SteamAPI_ISteamGameServer_SetGameTags')!)
	func(server, tags.str)
}

// set_game_server_data sets the game data advertised by the server.
pub fn set_game_server_data(data string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetGameDataFn(bridge.sym('SteamAPI_ISteamGameServer_SetGameData')!)
	func(server, data.str)
}

// set_game_server_region sets the region advertised by the server.
pub fn set_game_server_region(region string) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetRegionFn(bridge.sym('SteamAPI_ISteamGameServer_SetRegion')!)
	func(server, region.str)
}

// set_game_server_advertise_active marks whether the server should be listed and answer queries.
pub fn set_game_server_advertise_active(active bool) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerSetAdvertiseServerActiveFn(bridge.sym('SteamAPI_ISteamGameServer_SetAdvertiseServerActive')!)
	func(server, active)
}

// get_game_server_auth_session_ticket returns a ticket for authenticating the game server.
pub fn get_game_server_auth_session_ticket() !AuthTicket {
	server := steam_game_server()!
	mut data := []u8{len: auth_ticket_max_len}
	mut size := u32(0)
	func := SteamAPIISteamGameServerGetAuthSessionTicketFn(bridge.sym('SteamAPI_ISteamGameServer_GetAuthSessionTicket')!)
	handle := func(server, data.data, auth_ticket_max_len, &size, unsafe { nil })
	if handle == auth_ticket_invalid || size == 0 {
		return error('Steam game server auth session ticket is unavailable')
	}
	return AuthTicket{
		handle: handle
		data:   data[..int(size)].clone()
	}
}

// begin_game_server_auth_session starts authenticating a ticket from the given user.
pub fn begin_game_server_auth_session(ticket []u8, steam_id u64) !i32 {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerBeginAuthSessionFn(bridge.sym('SteamAPI_ISteamGameServer_BeginAuthSession')!)
	payload := if ticket.len > 0 { ticket.data } else { voidptr(0) }
	return func(server, payload, i32(ticket.len), steam_id)
}

// end_game_server_auth_session stops tracking an auth session for the given user.
pub fn end_game_server_auth_session(steam_id u64) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerEndAuthSessionFn(bridge.sym('SteamAPI_ISteamGameServer_EndAuthSession')!)
	func(server, steam_id)
}

// cancel_game_server_auth_ticket cancels a ticket issued by get_game_server_auth_session_ticket.
pub fn cancel_game_server_auth_ticket(handle u32) ! {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerCancelAuthTicketFn(bridge.sym('SteamAPI_ISteamGameServer_CancelAuthTicket')!)
	func(server, handle)
}

// game_server_user_has_license_for_app reports whether an authenticated user owns the given app.
pub fn game_server_user_has_license_for_app(steam_id u64, app_id u32) !i32 {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerUserHasLicenseForAppFn(bridge.sym('SteamAPI_ISteamGameServer_UserHasLicenseForApp')!)
	return func(server, steam_id, app_id)
}

// request_game_server_user_group_status asks whether a user belongs to the given Steam group.
pub fn request_game_server_user_group_status(steam_id u64, group_id u64) !bool {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerRequestUserGroupStatusFn(bridge.sym('SteamAPI_ISteamGameServer_RequestUserGroupStatus')!)
	return func(server, steam_id, group_id)
}

// get_game_server_public_ip returns the public IP address of the game server.
pub fn get_game_server_public_ip() !SteamIPAddress {
	server := steam_game_server()!
	func := bridge.sym('SteamAPI_ISteamGameServer_GetPublicIP')!
	mut ipv4 := u32(0)
	mut ipv6 := [16]u8{}
	mut kind := i32(0)
	C.steam_game_server_get_public_ip(func, server, &ipv4, &ipv6[0], &kind)
	return SteamIPAddress{
		ipv4: ipv4
		ipv6: ipv6
		kind: kind
	}
}

// handle_game_server_incoming_packet handles a shared-socket server browser query packet.
pub fn handle_game_server_incoming_packet(data []u8, ip u32, port u16) !bool {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerHandleIncomingPacketFn(bridge.sym('SteamAPI_ISteamGameServer_HandleIncomingPacket')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	return func(server, payload, i32(data.len), ip, port)
}

// get_game_server_outgoing_packet returns the next shared-socket master server packet, if any.
pub fn get_game_server_outgoing_packet() !GameServerOutgoingPacket {
	server := steam_game_server()!
	mut data := []u8{len: game_server_outgoing_packet_len}
	mut ip := u32(0)
	mut port := u16(0)
	func := SteamAPIISteamGameServerGetNextOutgoingPacketFn(bridge.sym('SteamAPI_ISteamGameServer_GetNextOutgoingPacket')!)
	size := func(server, data.data, game_server_outgoing_packet_len, &ip, &port)
	if size <= 0 {
		return GameServerOutgoingPacket{}
	}
	return GameServerOutgoingPacket{
		data: data[..size].clone()
		ip:   ip
		port: port
	}
}

// associate_game_server_with_clan associates the game server with a Steam clan.
pub fn associate_game_server_with_clan(clan_id u64) !u64 {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerAssociateWithClanFn(bridge.sym('SteamAPI_ISteamGameServer_AssociateWithClan')!)
	call := func(server, clan_id)
	if call == 0 {
		return error('Steam game server clan association could not be requested')
	}
	return call
}

// compute_game_server_new_player_compatibility asks whether current players are compatible with a new player.
pub fn compute_game_server_new_player_compatibility(steam_id u64) !u64 {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerComputeNewPlayerCompatibilityFn(bridge.sym('SteamAPI_ISteamGameServer_ComputeNewPlayerCompatibility')!)
	call := func(server, steam_id)
	if call == 0 {
		return error('Steam game server player compatibility could not be requested')
	}
	return call
}

// create_game_server_unauthenticated_user creates a bot user listed as playing on the server.
pub fn create_game_server_unauthenticated_user() !u64 {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerCreateUnauthenticatedUserConnectionFn(bridge.sym('SteamAPI_ISteamGameServer_CreateUnauthenticatedUserConnection')!)
	steam_id := func(server)
	if steam_id == 0 {
		return error('Steam game server bot user could not be created')
	}
	return steam_id
}

// update_game_server_user_data updates the advertised name and score of a connected user.
pub fn update_game_server_user_data(steam_id u64, player_name string, score u32) !bool {
	server := steam_game_server()!
	func := SteamAPIISteamGameServerBUpdateUserDataFn(bridge.sym('SteamAPI_ISteamGameServer_BUpdateUserData')!)
	return func(server, steam_id, player_name.str, score)
}

fn steam_game_server() !voidptr {
	server := steam_game_server_ptr()!
	if isnil(server) {
		return error('Steam game server is not initialized')
	}
	return server
}

fn steam_game_server_ptr() !voidptr {
	func := SteamAPISteamGameServerFn(bridge.sym('SteamAPI_SteamGameServer_v015')!)
	return func()
}

fn is_game_server_ready() bool {
	server := steam_game_server_ptr() or { return false }
	return !isnil(server)
}

fn steam_interface_with_fallback(client_symbol string, server_symbol string) !voidptr {
	client_func := SteamAPISteamGameServerFn(bridge.sym(client_symbol)!)
	client := client_func()
	if !isnil(client) {
		return client
	}
	server_func := SteamAPISteamGameServerFn(bridge.sym(server_symbol)!)
	server := server_func()
	if isnil(server) {
		return error('Steam is not initialized')
	}
	return server
}
