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

// server_query_invalid is the invalid individual server query handle.
pub const server_query_invalid = i32(-1)
// server_list_event_responded means a server in the list responded.
pub const server_list_event_responded = 0
// server_list_event_failed means a server in the list failed to respond.
pub const server_list_event_failed = 1
// server_list_event_complete means a server list refresh finished.
pub const server_list_event_complete = 2
// server_list_response_servers means the master server returned matching servers.
pub const server_list_response_servers = 0
// server_list_response_failed means the server list request failed.
pub const server_list_response_failed = 1
// server_list_response_no_servers means the master server listed no matching servers.
pub const server_list_response_no_servers = 2
// server_ping_event_responded means the pinged server responded.
pub const server_ping_event_responded = 0
// server_ping_event_failed means the pinged server failed to respond.
pub const server_ping_event_failed = 1
// server_players_event_player means a player entry was received.
pub const server_players_event_player = 0
// server_players_event_failed means the player details query failed.
pub const server_players_event_failed = 1
// server_players_event_complete means the player details query finished.
pub const server_players_event_complete = 2
// server_rules_event_rule means a server rule entry was received.
pub const server_rules_event_rule = 0
// server_rules_event_failed means the server rules query failed.
pub const server_rules_event_failed = 1
// server_rules_event_complete means the server rules query finished.
pub const server_rules_event_complete = 2
// server_friends_event_friend means a friend entry was received.
pub const server_friends_event_friend = 0
// server_friends_event_failed means the server friends query failed.
pub const server_friends_event_failed = 1
// server_friends_event_complete means the server friends query finished.
pub const server_friends_event_complete = 2

// ServerListFilter is a matchmaking server list filter key and value.
pub struct ServerListFilter {
pub:
	key   string
	value string
}

// GameServerItem is the details of a game server from the server browser.
pub struct GameServerItem {
pub:
	ip                      u32
	conn_port               u16
	query_port              u16
	ping                    i32
	had_successful_response bool
	do_not_refresh          bool
	game_dir                string
	map_name                string
	game_description        string
	app_id                  u32
	players                 i32
	max_players             i32
	bot_players             i32
	password                bool
	secure                  bool
	last_played             u32
	server_version          i32
	name                    string
	tags                    string
	steam_id                u64
	current_friends         i32
	total_friends           i32
}

// ServerListEvent is a queued server list response event.
pub struct ServerListEvent {
pub:
	request  u64
	kind     i32
	server   i32
	response i32
}

// ServerPingEvent is a queued individual server ping event.
pub struct ServerPingEvent {
pub:
	query  i32
	kind   i32
	server GameServerItem
}

// ServerPlayersEvent is a queued server player details event.
pub struct ServerPlayersEvent {
pub:
	query       i32
	kind        i32
	name        string
	score       i32
	time_played f32
}

// ServerRulesEvent is a queued server rules event.
pub struct ServerRulesEvent {
pub:
	query i32
	kind  i32
	rule  string
	value string
}

// ServerFriendsEvent is a queued server friends event.
pub struct ServerFriendsEvent {
pub:
	query     i32
	kind      i32
	steam_id  u64
	name      string
	connected bool
}

@[packed]
struct C.steam_game_server_item {
	ip                      u32
	conn_port               u16
	query_port              u16
	ping                    i32
	had_successful_response u8
	do_not_refresh          u8
	game_dir                [32]char
	map_name                [32]char
	game_description        [64]char
	app_id                  u32
	players                 i32
	max_players             i32
	bot_players             i32
	password                u8
	secure                  u8
	last_played             u32
	server_version          i32
	name                    [64]char
	tags                    [128]char
	steam_id                u64
	current_friends         i32
	total_friends           i32
}

type SteamAPISteamMatchmakingServersFn = fn () voidptr
type SteamAPIISteamMatchmakingServersRequestInternetServerListFn = fn (voidptr, u32, voidptr, u32, voidptr) voidptr
type SteamAPIISteamMatchmakingServersRequestLANServerListFn = fn (voidptr, u32, voidptr) voidptr
type SteamAPIISteamMatchmakingServersRequestFriendsServerListFn = fn (voidptr, u32, voidptr, u32, voidptr) voidptr
type SteamAPIISteamMatchmakingServersRequestFavoritesServerListFn = fn (voidptr, u32, voidptr, u32, voidptr) voidptr
type SteamAPIISteamMatchmakingServersRequestHistoryServerListFn = fn (voidptr, u32, voidptr, u32, voidptr) voidptr
type SteamAPIISteamMatchmakingServersRequestSpectatorServerListFn = fn (voidptr, u32, voidptr, u32, voidptr) voidptr
type SteamAPIISteamMatchmakingServersReleaseRequestFn = fn (voidptr, voidptr)
type SteamAPIISteamMatchmakingServersGetServerDetailsFn = fn (voidptr, voidptr, i32) voidptr
type SteamAPIISteamMatchmakingServersCancelQueryFn = fn (voidptr, voidptr)
type SteamAPIISteamMatchmakingServersRefreshQueryFn = fn (voidptr, voidptr)
type SteamAPIISteamMatchmakingServersIsRefreshingFn = fn (voidptr, voidptr) bool
type SteamAPIISteamMatchmakingServersGetServerCountFn = fn (voidptr, voidptr) i32
type SteamAPIISteamMatchmakingServersRefreshServerFn = fn (voidptr, voidptr, i32)
type SteamAPIISteamMatchmakingServersPingServerFn = fn (voidptr, u32, u16, voidptr) i32
type SteamAPIISteamMatchmakingServersPlayerDetailsFn = fn (voidptr, u32, u16, voidptr) i32
type SteamAPIISteamMatchmakingServersServerRulesFn = fn (voidptr, u32, u16, voidptr) i32
type SteamAPIISteamMatchmakingServersServerFriendsFn = fn (voidptr, u32, u16, voidptr) i32
type SteamAPIISteamMatchmakingServersCancelServerQueryFn = fn (voidptr, i32)

fn C.steam_game_server_item_parse(voidptr, &C.steam_game_server_item) int
fn C.steam_matchmaking_filters_new(int) voidptr
fn C.steam_matchmaking_filters_set(voidptr, int, &char, &char)
fn C.steam_matchmaking_filters_ptrs(voidptr) voidptr
fn C.steam_matchmaking_filters_free(voidptr)
fn C.steam_server_list_response_create() voidptr
fn C.steam_server_list_response_bind(voidptr, voidptr)
fn C.steam_server_list_response_drop(voidptr)
fn C.steam_server_list_response_release_request(voidptr)
fn C.steam_server_list_take_live() voidptr
fn C.steam_server_list_queue_pop(&voidptr, &i32, &i32, &i32) int
fn C.steam_server_ping_response_create() voidptr
fn C.steam_server_ping_response_bind(voidptr, i32)
fn C.steam_server_ping_response_drop(voidptr)
fn C.steam_server_query_response_release_query(i32)
fn C.steam_server_query_take_live() i32
fn C.steam_server_ping_queue_pop(&i32, &i32, &C.steam_game_server_item) int
fn C.steam_server_players_response_create() voidptr
fn C.steam_server_players_response_bind(voidptr, i32)
fn C.steam_server_players_response_drop(voidptr)
fn C.steam_server_players_queue_pop(&i32, &i32, &&char, &i32, &f32) int
fn C.steam_server_players_queue_release(&char)
fn C.steam_server_rules_response_create() voidptr
fn C.steam_server_rules_response_bind(voidptr, i32)
fn C.steam_server_rules_response_drop(voidptr)
fn C.steam_server_rules_queue_pop(&i32, &i32, &&char, &&char) int
fn C.steam_server_rules_queue_release(&char, &char)
fn C.steam_server_friends_response_create() voidptr
fn C.steam_server_friends_response_bind(voidptr, i32)
fn C.steam_server_friends_response_drop(voidptr)
fn C.steam_server_friends_queue_pop(&i32, &i32, &u64, &&char, &u8) int
fn C.steam_server_friends_queue_release(&char)
fn C.steam_matchmaking_servers_reset()

// request_internet_server_list starts an internet game server list query.
pub fn request_internet_server_list(app_id u32, filters []ServerListFilter) !u64 {
	return request_filtered_server_list(app_id, filters, 'SteamAPI_ISteamMatchmakingServers_RequestInternetServerList')
}

// request_lan_server_list starts a LAN game server list query.
pub fn request_lan_server_list(app_id u32) !u64 {
	servers := steam_matchmaking_servers()!
	response := C.steam_server_list_response_create()
	if isnil(response) {
		return error('Steam server list response could not be created')
	}
	func := SteamAPIISteamMatchmakingServersRequestLANServerListFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_RequestLANServerList')!)
	request := func(servers, app_id, response)
	if isnil(request) {
		C.steam_server_list_response_drop(response)
		return error('Steam LAN server list request failed')
	}
	C.steam_server_list_response_bind(response, request)
	return u64(request)
}

// request_friends_server_list starts a friends game server list query.
pub fn request_friends_server_list(app_id u32, filters []ServerListFilter) !u64 {
	return request_filtered_server_list(app_id, filters, 'SteamAPI_ISteamMatchmakingServers_RequestFriendsServerList')
}

// request_favorites_server_list starts a favorites game server list query.
pub fn request_favorites_server_list(app_id u32, filters []ServerListFilter) !u64 {
	return request_filtered_server_list(app_id, filters, 'SteamAPI_ISteamMatchmakingServers_RequestFavoritesServerList')
}

// request_history_server_list starts a history game server list query.
pub fn request_history_server_list(app_id u32, filters []ServerListFilter) !u64 {
	return request_filtered_server_list(app_id, filters, 'SteamAPI_ISteamMatchmakingServers_RequestHistoryServerList')
}

// request_spectator_server_list starts a spectator game server list query.
pub fn request_spectator_server_list(app_id u32, filters []ServerListFilter) !u64 {
	return request_filtered_server_list(app_id, filters, 'SteamAPI_ISteamMatchmakingServers_RequestSpectatorServerList')
}

// release_server_list_request releases a server list request handle.
pub fn release_server_list_request(request u64) ! {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersReleaseRequestFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_ReleaseRequest')!)
	func(servers, voidptr(request))
	C.steam_server_list_response_release_request(voidptr(request))
}

// get_server_details returns details for a server in a list request.
pub fn get_server_details(request u64, server i32) !GameServerItem {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersGetServerDetailsFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_GetServerDetails')!)
	item := func(servers, voidptr(request), server)
	if isnil(item) {
		return error('Steam server details are unavailable')
	}
	return parse_game_server_item(item)!
}

// cancel_server_list_query cancels an in-progress server list query.
pub fn cancel_server_list_query(request u64) ! {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersCancelQueryFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_CancelQuery')!)
	func(servers, voidptr(request))
}

// refresh_server_list_query pings every server in a list request again.
pub fn refresh_server_list_query(request u64) ! {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersRefreshQueryFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_RefreshQuery')!)
	func(servers, voidptr(request))
}

// is_server_list_refreshing reports whether a server list request is refreshing.
pub fn is_server_list_refreshing(request u64) !bool {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersIsRefreshingFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_IsRefreshing')!)
	return func(servers, voidptr(request))
}

// get_server_list_count returns the number of servers in a list request.
pub fn get_server_list_count(request u64) !i32 {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersGetServerCountFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_GetServerCount')!)
	count := func(servers, voidptr(request))
	if count < 0 {
		return error('Steam server list count is unavailable')
	}
	return count
}

// refresh_server_list_server pings one server in a list request again.
pub fn refresh_server_list_server(request u64, server i32) ! {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersRefreshServerFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_RefreshServer')!)
	func(servers, voidptr(request), server)
}

// ping_server queries a game server directly by IP and query port.
pub fn ping_server(ip u32, port u16) !i32 {
	return start_server_query(ip, port, C.steam_server_ping_response_create, C.steam_server_ping_response_bind,
		C.steam_server_ping_response_drop, 'SteamAPI_ISteamMatchmakingServers_PingServer')
}

// request_server_player_details queries the player list of a game server.
pub fn request_server_player_details(ip u32, port u16) !i32 {
	return start_server_query(ip, port, C.steam_server_players_response_create, C.steam_server_players_response_bind,
		C.steam_server_players_response_drop, 'SteamAPI_ISteamMatchmakingServers_PlayerDetails')
}

// request_server_rules queries the rules of a game server.
pub fn request_server_rules(ip u32, port u16) !i32 {
	return start_server_query(ip, port, C.steam_server_rules_response_create, C.steam_server_rules_response_bind,
		C.steam_server_rules_response_drop, 'SteamAPI_ISteamMatchmakingServers_ServerRules')
}

// request_server_friends queries friends who have played on a game server.
pub fn request_server_friends(ip u32, port u16) !i32 {
	return start_server_query(ip, port, C.steam_server_friends_response_create, C.steam_server_friends_response_bind,
		C.steam_server_friends_response_drop, 'SteamAPI_ISteamMatchmakingServers_ServerFriends')
}

// cancel_server_query cancels an individual server query.
pub fn cancel_server_query(query i32) ! {
	servers := steam_matchmaking_servers()!
	func := SteamAPIISteamMatchmakingServersCancelServerQueryFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_CancelServerQuery')!)
	func(servers, query)
	C.steam_server_query_response_release_query(query)
}

// next_server_list_event returns the next queued server list event, if any.
pub fn next_server_list_event() ?ServerListEvent {
	mut request := voidptr(0)
	mut kind := i32(0)
	mut server := i32(0)
	mut response := i32(0)
	if C.steam_server_list_queue_pop(&request, &kind, &server, &response) == 0 {
		return none
	}
	return ServerListEvent{
		request:  u64(request)
		kind:     kind
		server:   server
		response: response
	}
}

// next_server_ping_event returns the next queued server ping event, if any.
pub fn next_server_ping_event() ?ServerPingEvent {
	mut query := i32(0)
	mut kind := i32(0)
	mut server := C.steam_game_server_item{}
	if C.steam_server_ping_queue_pop(&query, &kind, &server) == 0 {
		return none
	}
	return ServerPingEvent{
		query:  query
		kind:   kind
		server: game_server_item_from_native(server)
	}
}

// next_server_players_event returns the next queued server players event, if any.
pub fn next_server_players_event() ?ServerPlayersEvent {
	mut query := i32(0)
	mut kind := i32(0)
	mut name := &char(unsafe { nil })
	mut score := i32(0)
	mut time_played := f32(0)
	if C.steam_server_players_queue_pop(&query, &kind, &name, &score, &time_played) == 0 {
		return none
	}
	defer {
		C.steam_server_players_queue_release(name)
	}
	return ServerPlayersEvent{
		query:       query
		kind:        kind
		name:        native_cstring(name)
		score:       score
		time_played: time_played
	}
}

// next_server_rules_event returns the next queued server rules event, if any.
pub fn next_server_rules_event() ?ServerRulesEvent {
	mut query := i32(0)
	mut kind := i32(0)
	mut rule := &char(unsafe { nil })
	mut value := &char(unsafe { nil })
	if C.steam_server_rules_queue_pop(&query, &kind, &rule, &value) == 0 {
		return none
	}
	defer {
		C.steam_server_rules_queue_release(rule, value)
	}
	return ServerRulesEvent{
		query: query
		kind:  kind
		rule:  native_cstring(rule)
		value: native_cstring(value)
	}
}

// next_server_friends_event returns the next queued server friends event, if any.
pub fn next_server_friends_event() ?ServerFriendsEvent {
	mut query := i32(0)
	mut kind := i32(0)
	mut steam_id := u64(0)
	mut name := &char(unsafe { nil })
	mut connected := u8(0)
	if C.steam_server_friends_queue_pop(&query, &kind, &steam_id, &name, &connected) == 0 {
		return none
	}
	defer {
		C.steam_server_friends_queue_release(name)
	}
	return ServerFriendsEvent{
		query:     query
		kind:      kind
		steam_id:  steam_id
		name:      native_cstring(name)
		connected: connected != 0
	}
}

fn request_filtered_server_list(app_id u32, filters []ServerListFilter, symbol string) !u64 {
	servers := steam_matchmaking_servers()!
	response := C.steam_server_list_response_create()
	if isnil(response) {
		return error('Steam server list response could not be created')
	}
	native_filters := C.steam_matchmaking_filters_new(filters.len)
	if isnil(native_filters) {
		C.steam_server_list_response_drop(response)
		return error('Steam server list filters could not be created')
	}
	defer {
		C.steam_matchmaking_filters_free(native_filters)
	}
	for i, filter in filters {
		C.steam_matchmaking_filters_set(native_filters, i, filter.key.str, filter.value.str)
	}
	func := SteamAPIISteamMatchmakingServersRequestInternetServerListFn(bridge.sym(symbol)!)
	request := func(servers, app_id, C.steam_matchmaking_filters_ptrs(native_filters), u32(filters.len),
		response)
	if isnil(request) {
		C.steam_server_list_response_drop(response)
		return error('Steam server list request failed')
	}
	C.steam_server_list_response_bind(response, request)
	return u64(request)
}

fn start_server_query(ip u32, port u16, create fn () voidptr, bind fn (voidptr, i32), drop fn (voidptr), symbol string) !i32 {
	servers := steam_matchmaking_servers()!
	response := create()
	if isnil(response) {
		return error('Steam server query response could not be created')
	}
	func := SteamAPIISteamMatchmakingServersPingServerFn(bridge.sym(symbol)!)
	query := func(servers, ip, port, response)
	if query == server_query_invalid {
		drop(response)
		return error('Steam server query failed')
	}
	bind(response, query)
	return query
}

fn parse_game_server_item(item voidptr) !GameServerItem {
	mut parsed := C.steam_game_server_item{}
	if C.steam_game_server_item_parse(item, &parsed) == 0 {
		return error('Steam server details are unavailable')
	}
	return game_server_item_from_native(parsed)
}

fn game_server_item_from_native(item C.steam_game_server_item) GameServerItem {
	return GameServerItem{
		ip:                      item.ip
		conn_port:               item.conn_port
		query_port:              item.query_port
		ping:                    item.ping
		had_successful_response: item.had_successful_response != 0
		do_not_refresh:          item.do_not_refresh != 0
		game_dir:                native_cstring(&item.game_dir[0])
		map_name:                native_cstring(&item.map_name[0])
		game_description:        native_cstring(&item.game_description[0])
		app_id:                  item.app_id
		players:                 item.players
		max_players:             item.max_players
		bot_players:             item.bot_players
		password:                item.password != 0
		secure:                  item.secure != 0
		last_played:             item.last_played
		server_version:          item.server_version
		name:                    native_cstring(&item.name[0])
		tags:                    native_cstring(&item.tags[0])
		steam_id:                item.steam_id
		current_friends:         item.current_friends
		total_friends:           item.total_friends
	}
}

fn steam_matchmaking_servers() !voidptr {
	func := SteamAPISteamMatchmakingServersFn(bridge.sym('SteamAPI_SteamMatchmakingServers_v003')!)
	servers := func()
	if isnil(servers) {
		return error('Steam is not initialized')
	}
	return servers
}

fn clear_matchmaking_servers() {
	servers := steam_matchmaking_servers() or {
		C.steam_matchmaking_servers_reset()
		return
	}
	cancel_query := SteamAPIISteamMatchmakingServersCancelQueryFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_CancelQuery') or {
		C.steam_matchmaking_servers_reset()
		return
	})
	release_request := SteamAPIISteamMatchmakingServersReleaseRequestFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_ReleaseRequest') or {
		C.steam_matchmaking_servers_reset()
		return
	})
	cancel_query_server := SteamAPIISteamMatchmakingServersCancelServerQueryFn(bridge.sym('SteamAPI_ISteamMatchmakingServers_CancelServerQuery') or {
		C.steam_matchmaking_servers_reset()
		return
	})
	for {
		request := C.steam_server_list_take_live()
		if isnil(request) {
			break
		}
		cancel_query(servers, request)
		release_request(servers, request)
	}
	for {
		query := C.steam_server_query_take_live()
		if query == server_query_invalid {
			break
		}
		cancel_query_server(servers, query)
	}
	C.steam_matchmaking_servers_reset()
}
