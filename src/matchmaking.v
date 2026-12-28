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

// lobby_type_private is a lobby that can only be joined by invite.
pub const lobby_type_private = 0
// lobby_type_friends_only is a lobby visible to friends.
pub const lobby_type_friends_only = 1
// lobby_type_public is a lobby visible in the public lobby list.
pub const lobby_type_public = 2
// lobby_type_invisible is a lobby returned by search but hidden from friends.
pub const lobby_type_invisible = 3
// lobby_comparison_equal matches lobby metadata equal to the given value.
pub const lobby_comparison_equal = 0
// lobby_distance_worldwide searches lobbies without a distance filter.
pub const lobby_distance_worldwide = 3
// favorite_flag_favorite marks a server as an explicit favorite.
pub const favorite_flag_favorite = u32(0x01)
// favorite_flag_history marks a server as recently played.
pub const favorite_flag_history = u32(0x02)

// FavoriteGame is a locally stored favorite or history game server.
pub struct FavoriteGame {
pub:
	app_id      u32
	ip          u32
	conn_port   u16
	query_port  u16
	flags       u32
	last_played u32
}

// LobbyData is a lobby metadata key and value.
pub struct LobbyData {
pub:
	key   string
	value string
}

// LobbyChatEntry is a lobby chat message retrieved from a LobbyChatMsg callback.
pub struct LobbyChatEntry {
pub:
	steam_id   u64
	data       []u8
	entry_type i32
}

// LobbyGameServer is the game server associated with a lobby.
pub struct LobbyGameServer {
pub:
	ip       u32
	port     u16
	steam_id u64
}

const lobby_key_len = 256
const lobby_value_len = 8192
const lobby_chat_len = 4096

type SteamAPISteamMatchmakingFn = fn () voidptr
type SteamAPIISteamMatchmakingGetFavoriteGameCountFn = fn (voidptr) i32
type SteamAPIISteamMatchmakingGetFavoriteGameFn = fn (voidptr, i32, &u32, &u32, &u16, &u16, &u32, &u32) bool
type SteamAPIISteamMatchmakingAddFavoriteGameFn = fn (voidptr, u32, u32, u16, u16, u32, u32) i32
type SteamAPIISteamMatchmakingRemoveFavoriteGameFn = fn (voidptr, u32, u32, u16, u16, u32) bool
type SteamAPIISteamMatchmakingRequestLobbyListFn = fn (voidptr) u64
type SteamAPIISteamMatchmakingAddRequestLobbyListStringFilterFn = fn (voidptr, &char, &char, i32)
type SteamAPIISteamMatchmakingAddRequestLobbyListNumericalFilterFn = fn (voidptr, &char, i32, i32)
type SteamAPIISteamMatchmakingAddRequestLobbyListNearValueFilterFn = fn (voidptr, &char, i32)
type SteamAPIISteamMatchmakingAddRequestLobbyListFilterSlotsAvailableFn = fn (voidptr, i32)
type SteamAPIISteamMatchmakingAddRequestLobbyListDistanceFilterFn = fn (voidptr, i32)
type SteamAPIISteamMatchmakingAddRequestLobbyListResultCountFilterFn = fn (voidptr, i32)
type SteamAPIISteamMatchmakingAddRequestLobbyListCompatibleMembersFilterFn = fn (voidptr, u64)
type SteamAPIISteamMatchmakingGetLobbyByIndexFn = fn (voidptr, i32) u64
type SteamAPIISteamMatchmakingCreateLobbyFn = fn (voidptr, i32, i32) u64
type SteamAPIISteamMatchmakingJoinLobbyFn = fn (voidptr, u64) u64
type SteamAPIISteamMatchmakingLeaveLobbyFn = fn (voidptr, u64)
type SteamAPIISteamMatchmakingInviteUserToLobbyFn = fn (voidptr, u64, u64) bool
type SteamAPIISteamMatchmakingGetNumLobbyMembersFn = fn (voidptr, u64) i32
type SteamAPIISteamMatchmakingGetLobbyMemberByIndexFn = fn (voidptr, u64, i32) u64
type SteamAPIISteamMatchmakingGetLobbyDataFn = fn (voidptr, u64, &char) &char
type SteamAPIISteamMatchmakingSetLobbyDataFn = fn (voidptr, u64, &char, &char) bool
type SteamAPIISteamMatchmakingGetLobbyDataCountFn = fn (voidptr, u64) i32
type SteamAPIISteamMatchmakingGetLobbyDataByIndexFn = fn (voidptr, u64, i32, &char, i32, &char, i32) bool
type SteamAPIISteamMatchmakingDeleteLobbyDataFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamMatchmakingGetLobbyMemberDataFn = fn (voidptr, u64, u64, &char) &char
type SteamAPIISteamMatchmakingSetLobbyMemberDataFn = fn (voidptr, u64, &char, &char)
type SteamAPIISteamMatchmakingSendLobbyChatMsgFn = fn (voidptr, u64, voidptr, i32) bool
type SteamAPIISteamMatchmakingGetLobbyChatEntryFn = fn (voidptr, u64, i32, &u64, voidptr, i32, &i32) i32
type SteamAPIISteamMatchmakingRequestLobbyDataFn = fn (voidptr, u64) bool
type SteamAPIISteamMatchmakingSetLobbyGameServerFn = fn (voidptr, u64, u32, u16, u64)
type SteamAPIISteamMatchmakingGetLobbyGameServerFn = fn (voidptr, u64, &u32, &u16, &u64) bool
type SteamAPIISteamMatchmakingSetLobbyMemberLimitFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamMatchmakingGetLobbyMemberLimitFn = fn (voidptr, u64) i32
type SteamAPIISteamMatchmakingSetLobbyTypeFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamMatchmakingSetLobbyJoinableFn = fn (voidptr, u64, bool) bool
type SteamAPIISteamMatchmakingGetLobbyOwnerFn = fn (voidptr, u64) u64
type SteamAPIISteamMatchmakingSetLobbyOwnerFn = fn (voidptr, u64, u64) bool
type SteamAPIISteamMatchmakingSetLinkedLobbyFn = fn (voidptr, u64, u64) bool

// get_favorite_game_count returns the number of favorite and history game servers.
pub fn get_favorite_game_count() !i32 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetFavoriteGameCountFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetFavoriteGameCount')!)
	count := func(matchmaking)
	if count < 0 {
		return error('Steam favorite game count is unavailable')
	}
	return count
}

// get_favorite_game returns the favorite or history game server at the given index.
pub fn get_favorite_game(index i32) !FavoriteGame {
	matchmaking := steam_matchmaking()!
	mut app_id := u32(0)
	mut ip := u32(0)
	mut conn_port := u16(0)
	mut query_port := u16(0)
	mut flags := u32(0)
	mut last_played := u32(0)
	func := SteamAPIISteamMatchmakingGetFavoriteGameFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetFavoriteGame')!)
	if !func(matchmaking, index, &app_id, &ip, &conn_port, &query_port, &flags, &last_played) {
		return error('Steam favorite game is unavailable')
	}
	return FavoriteGame{
		app_id:      app_id
		ip:          ip
		conn_port:   conn_port
		query_port:  query_port
		flags:       flags
		last_played: last_played
	}
}

// add_favorite_game stores a favorite or history game server.
pub fn add_favorite_game(app_id u32, ip u32, conn_port u16, query_port u16, flags u32, last_played u32) !i32 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddFavoriteGameFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddFavoriteGame')!)
	index := func(matchmaking, app_id, ip, conn_port, query_port, flags, last_played)
	if index < 0 {
		return error('Steam favorite game could not be added')
	}
	return index
}

// remove_favorite_game deletes a favorite or history game server.
pub fn remove_favorite_game(app_id u32, ip u32, conn_port u16, query_port u16, flags u32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingRemoveFavoriteGameFn(bridge.sym('SteamAPI_ISteamMatchmaking_RemoveFavoriteGame')!)
	if !func(matchmaking, app_id, ip, conn_port, query_port, flags) {
		return error('Steam favorite game could not be removed')
	}
}

// request_lobby_list asks Steam for a list of matching lobbies.
pub fn request_lobby_list() !u64 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingRequestLobbyListFn(bridge.sym('SteamAPI_ISteamMatchmaking_RequestLobbyList')!)
	call := func(matchmaking)
	if call == 0 {
		return error('Steam lobby list request failed')
	}
	return call
}

// add_lobby_list_string_filter adds a string metadata filter for the next lobby list request.
pub fn add_lobby_list_string_filter(key string, value string, comparison i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListStringFilterFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListStringFilter')!)
	func(matchmaking, key.str, value.str, comparison)
}

// add_lobby_list_numerical_filter adds a numeric metadata filter for the next lobby list request.
pub fn add_lobby_list_numerical_filter(key string, value i32, comparison i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListNumericalFilterFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListNumericalFilter')!)
	func(matchmaking, key.str, value, comparison)
}

// add_lobby_list_near_value_filter prefers lobbies whose metadata is close to the given value.
pub fn add_lobby_list_near_value_filter(key string, value i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListNearValueFilterFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListNearValueFilter')!)
	func(matchmaking, key.str, value)
}

// add_lobby_list_slots_available_filter keeps lobbies with the given number of open slots.
pub fn add_lobby_list_slots_available_filter(slots i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListFilterSlotsAvailableFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable')!)
	func(matchmaking, slots)
}

// add_lobby_list_distance_filter sets the search distance for the next lobby list request.
pub fn add_lobby_list_distance_filter(distance i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListDistanceFilterFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListDistanceFilter')!)
	func(matchmaking, distance)
}

// add_lobby_list_result_count_filter limits how many lobbies the next request returns.
pub fn add_lobby_list_result_count_filter(count i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListResultCountFilterFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListResultCountFilter')!)
	func(matchmaking, count)
}

// add_lobby_list_compatible_members_filter keeps lobbies compatible with the given lobby.
pub fn add_lobby_list_compatible_members_filter(lobby_id u64) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingAddRequestLobbyListCompatibleMembersFilterFn(bridge.sym('SteamAPI_ISteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter')!)
	func(matchmaking, lobby_id)
}

// get_lobby_by_index returns a lobby Steam ID from the last lobby list request.
pub fn get_lobby_by_index(index i32) !u64 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyByIndexFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyByIndex')!)
	lobby_id := func(matchmaking, index)
	if lobby_id == 0 {
		return error('Steam lobby is unavailable')
	}
	return lobby_id
}

// create_lobby creates a lobby of the given type and member limit.
pub fn create_lobby(lobby_type i32, max_members i32) !u64 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingCreateLobbyFn(bridge.sym('SteamAPI_ISteamMatchmaking_CreateLobby')!)
	call := func(matchmaking, lobby_type, max_members)
	if call == 0 {
		return error('Steam lobby could not be created')
	}
	return call
}

// join_lobby joins an existing lobby.
pub fn join_lobby(lobby_id u64) !u64 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingJoinLobbyFn(bridge.sym('SteamAPI_ISteamMatchmaking_JoinLobby')!)
	call := func(matchmaking, lobby_id)
	if call == 0 {
		return error('Steam lobby could not be joined')
	}
	return call
}

// leave_lobby leaves the given lobby.
pub fn leave_lobby(lobby_id u64) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingLeaveLobbyFn(bridge.sym('SteamAPI_ISteamMatchmaking_LeaveLobby')!)
	func(matchmaking, lobby_id)
}

// invite_user_to_lobby invites a user to the given lobby.
pub fn invite_user_to_lobby(lobby_id u64, steam_id u64) !bool {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingInviteUserToLobbyFn(bridge.sym('SteamAPI_ISteamMatchmaking_InviteUserToLobby')!)
	return func(matchmaking, lobby_id, steam_id)
}

// get_lobby_member_count returns the number of users in the given lobby.
pub fn get_lobby_member_count(lobby_id u64) !i32 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetNumLobbyMembersFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetNumLobbyMembers')!)
	count := func(matchmaking, lobby_id)
	if count < 0 {
		return error('Steam lobby member count is unavailable')
	}
	return count
}

// get_lobby_member_by_index returns the Steam ID of a lobby member at the given index.
pub fn get_lobby_member_by_index(lobby_id u64, index i32) !u64 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyMemberByIndexFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyMemberByIndex')!)
	steam_id := func(matchmaking, lobby_id, index)
	if steam_id == 0 {
		return error('Steam lobby member is unavailable')
	}
	return steam_id
}

// get_lobby_data returns lobby metadata for the given key.
pub fn get_lobby_data(lobby_id u64, key string) !string {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyDataFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyData')!)
	return native_cstring(func(matchmaking, lobby_id, key.str))
}

// set_lobby_data writes lobby metadata for the given key.
pub fn set_lobby_data(lobby_id u64, key string, value string) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyDataFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyData')!)
	if !func(matchmaking, lobby_id, key.str, value.str) {
		return error('Steam lobby data could not be set')
	}
}

// get_lobby_data_count returns the number of metadata keys on the given lobby.
pub fn get_lobby_data_count(lobby_id u64) !i32 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyDataCountFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyDataCount')!)
	count := func(matchmaking, lobby_id)
	if count < 0 {
		return error('Steam lobby data count is unavailable')
	}
	return count
}

// get_lobby_data_by_index returns lobby metadata at the given index.
pub fn get_lobby_data_by_index(lobby_id u64, index i32) !LobbyData {
	matchmaking := steam_matchmaking()!
	mut key := [lobby_key_len]char{}
	mut value := [lobby_value_len]char{}
	func := SteamAPIISteamMatchmakingGetLobbyDataByIndexFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyDataByIndex')!)
	if !func(matchmaking, lobby_id, index, &key[0], lobby_key_len, &value[0], lobby_value_len) {
		return error('Steam lobby data is unavailable')
	}
	return LobbyData{
		key:   native_cstring(&key[0])
		value: native_cstring(&value[0])
	}
}

// delete_lobby_data removes lobby metadata for the given key.
pub fn delete_lobby_data(lobby_id u64, key string) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingDeleteLobbyDataFn(bridge.sym('SteamAPI_ISteamMatchmaking_DeleteLobbyData')!)
	if !func(matchmaking, lobby_id, key.str) {
		return error('Steam lobby data could not be deleted')
	}
}

// get_lobby_member_data returns per-user lobby metadata for the given key.
pub fn get_lobby_member_data(lobby_id u64, steam_id u64, key string) !string {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyMemberDataFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyMemberData')!)
	return native_cstring(func(matchmaking, lobby_id, steam_id, key.str))
}

// set_lobby_member_data writes per-user lobby metadata for the local user.
pub fn set_lobby_member_data(lobby_id u64, key string, value string) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyMemberDataFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyMemberData')!)
	func(matchmaking, lobby_id, key.str, value.str)
}

// send_lobby_chat_msg broadcasts a chat message to the given lobby.
pub fn send_lobby_chat_msg(lobby_id u64, data []u8) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSendLobbyChatMsgFn(bridge.sym('SteamAPI_ISteamMatchmaking_SendLobbyChatMsg')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	if !func(matchmaking, lobby_id, payload, i32(data.len)) {
		return error('Steam lobby chat message could not be sent')
	}
}

// get_lobby_chat_entry returns a lobby chat message from a LobbyChatMsg callback.
pub fn get_lobby_chat_entry(lobby_id u64, chat_id i32) !LobbyChatEntry {
	matchmaking := steam_matchmaking()!
	mut steam_id := u64(0)
	mut data := []u8{len: lobby_chat_len}
	mut entry_type := i32(0)
	func := SteamAPIISteamMatchmakingGetLobbyChatEntryFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyChatEntry')!)
	written := func(matchmaking, lobby_id, chat_id, &steam_id, data.data, lobby_chat_len,
		&entry_type)
	if written <= 0 {
		return error('Steam lobby chat entry is unavailable')
	}
	return LobbyChatEntry{
		steam_id:   steam_id
		data:       data[..written].clone()
		entry_type: entry_type
	}
}

// request_lobby_data refreshes metadata for a lobby the local user is not in.
pub fn request_lobby_data(lobby_id u64) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingRequestLobbyDataFn(bridge.sym('SteamAPI_ISteamMatchmaking_RequestLobbyData')!)
	if !func(matchmaking, lobby_id) {
		return error('Steam lobby data could not be requested')
	}
}

// set_lobby_game_server associates a game server with the given lobby.
pub fn set_lobby_game_server(lobby_id u64, ip u32, port u16, steam_id u64) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyGameServerFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyGameServer')!)
	func(matchmaking, lobby_id, ip, port, steam_id)
}

// get_lobby_game_server returns the game server associated with the given lobby.
pub fn get_lobby_game_server(lobby_id u64) !LobbyGameServer {
	matchmaking := steam_matchmaking()!
	mut ip := u32(0)
	mut port := u16(0)
	mut steam_id := u64(0)
	func := SteamAPIISteamMatchmakingGetLobbyGameServerFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyGameServer')!)
	if !func(matchmaking, lobby_id, &ip, &port, &steam_id) {
		return error('Steam lobby game server is unavailable')
	}
	return LobbyGameServer{
		ip:       ip
		port:     port
		steam_id: steam_id
	}
}

// set_lobby_member_limit sets the member limit of the given lobby.
pub fn set_lobby_member_limit(lobby_id u64, max_members i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyMemberLimitFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyMemberLimit')!)
	if !func(matchmaking, lobby_id, max_members) {
		return error('Steam lobby member limit could not be set')
	}
}

// get_lobby_member_limit returns the member limit of the given lobby.
pub fn get_lobby_member_limit(lobby_id u64) !i32 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyMemberLimitFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyMemberLimit')!)
	return func(matchmaking, lobby_id)
}

// set_lobby_type changes the type of the given lobby.
pub fn set_lobby_type(lobby_id u64, lobby_type i32) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyTypeFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyType')!)
	if !func(matchmaking, lobby_id, lobby_type) {
		return error('Steam lobby type could not be set')
	}
}

// set_lobby_joinable sets whether the given lobby can be joined.
pub fn set_lobby_joinable(lobby_id u64, joinable bool) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyJoinableFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyJoinable')!)
	if !func(matchmaking, lobby_id, joinable) {
		return error('Steam lobby joinable flag could not be set')
	}
}

// get_lobby_owner returns the Steam ID of the given lobby owner.
pub fn get_lobby_owner(lobby_id u64) !u64 {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingGetLobbyOwnerFn(bridge.sym('SteamAPI_ISteamMatchmaking_GetLobbyOwner')!)
	owner := func(matchmaking, lobby_id)
	if owner == 0 {
		return error('Steam lobby owner is unavailable')
	}
	return owner
}

// set_lobby_owner transfers ownership of the given lobby.
pub fn set_lobby_owner(lobby_id u64, steam_id u64) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLobbyOwnerFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLobbyOwner')!)
	if !func(matchmaking, lobby_id, steam_id) {
		return error('Steam lobby owner could not be set')
	}
}

// set_linked_lobby links two lobbies for compatibility checks.
pub fn set_linked_lobby(lobby_id u64, dependent_lobby_id u64) ! {
	matchmaking := steam_matchmaking()!
	func := SteamAPIISteamMatchmakingSetLinkedLobbyFn(bridge.sym('SteamAPI_ISteamMatchmaking_SetLinkedLobby')!)
	if !func(matchmaking, lobby_id, dependent_lobby_id) {
		return error('Steam linked lobby could not be set')
	}
}

fn steam_matchmaking() !voidptr {
	func := SteamAPISteamMatchmakingFn(bridge.sym('SteamAPI_SteamMatchmaking_v009')!)
	matchmaking := func()
	if isnil(matchmaking) {
		return error('Steam is not initialized')
	}
	return matchmaking
}

fn native_cstring(value &char) string {
	if isnil(value) {
		return ''
	}
	return unsafe { cstring_to_vstring(value) }
}
