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

type SteamAPISteamNetworkingSocketsFn = fn () voidptr
type SteamAPIISteamNetworkingSocketsCreateListenSocketIPFn = fn (voidptr, voidptr, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsConnectByIPAddressFn = fn (voidptr, voidptr, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsCreateListenSocketP2PFn = fn (voidptr, i32, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsConnectP2PFn = fn (voidptr, voidptr, i32, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsAcceptConnectionFn = fn (voidptr, u32) i32
type SteamAPIISteamNetworkingSocketsCloseConnectionFn = fn (voidptr, u32, i32, &char, bool) bool
type SteamAPIISteamNetworkingSocketsCloseListenSocketFn = fn (voidptr, u32) bool
type SteamAPIISteamNetworkingSocketsSetConnectionUserDataFn = fn (voidptr, u32, i64) bool
type SteamAPIISteamNetworkingSocketsGetConnectionUserDataFn = fn (voidptr, u32) i64
type SteamAPIISteamNetworkingSocketsSetConnectionNameFn = fn (voidptr, u32, &char)
type SteamAPIISteamNetworkingSocketsGetConnectionNameFn = fn (voidptr, u32, &char, i32) bool
type SteamAPIISteamNetworkingSocketsSendMessageToConnectionFn = fn (voidptr, u32, voidptr, u32, i32, &i64) i32
type SteamAPIISteamNetworkingSocketsSendMessagesFn = fn (voidptr, i32, voidptr, &i64, bool)
type SteamAPIISteamNetworkingSocketsFlushMessagesOnConnectionFn = fn (voidptr, u32) i32
type SteamAPIISteamNetworkingSocketsReceiveMessagesFn = fn (voidptr, u32, voidptr, i32) i32
type SteamAPIISteamNetworkingSocketsGetConnectionInfoFn = fn (voidptr, u32, voidptr) bool
type SteamAPIISteamNetworkingSocketsGetConnectionRealTimeStatusFn = fn (voidptr, u32, voidptr, i32, voidptr) i32
type SteamAPIISteamNetworkingSocketsGetDetailedConnectionStatusFn = fn (voidptr, u32, &char, i32) i32
type SteamAPIISteamNetworkingSocketsGetListenSocketAddressFn = fn (voidptr, u32, voidptr) bool
type SteamAPIISteamNetworkingSocketsCreateSocketPairFn = fn (voidptr, &u32, &u32, bool, voidptr, voidptr) bool
type SteamAPIISteamNetworkingSocketsConfigureConnectionLanesFn = fn (voidptr, u32, i32, &i32, &u16) i32
type SteamAPIISteamNetworkingSocketsGetIdentityFn = fn (voidptr, voidptr) bool
type SteamAPIISteamNetworkingSocketsInitAuthenticationFn = fn (voidptr) i32
type SteamAPIISteamNetworkingSocketsGetAuthenticationStatusFn = fn (voidptr, voidptr) i32
type SteamAPIISteamNetworkingSocketsCreatePollGroupFn = fn (voidptr) u32
type SteamAPIISteamNetworkingSocketsDestroyPollGroupFn = fn (voidptr, u32) bool
type SteamAPIISteamNetworkingSocketsSetConnectionPollGroupFn = fn (voidptr, u32, u32) bool
type SteamAPIISteamNetworkingSocketsReceivedRelayAuthTicketFn = fn (voidptr, voidptr, i32, voidptr) bool
type SteamAPIISteamNetworkingSocketsFindRelayAuthTicketForServerFn = fn (voidptr, voidptr, i32, voidptr) i32
type SteamAPIISteamNetworkingSocketsConnectToHostedDedicatedServerFn = fn (voidptr, voidptr, i32, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerPortFn = fn (voidptr) u16
type SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerPOPIDFn = fn (voidptr) u32
type SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerAddressFn = fn (voidptr, voidptr) i32
type SteamAPIISteamNetworkingSocketsCreateHostedDedicatedServerListenSocketFn = fn (voidptr, i32, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsGetGameCoordinatorServerLoginFn = fn (voidptr, voidptr, &i32, voidptr) i32
type SteamAPIISteamNetworkingSocketsConnectP2PCustomSignalingFn = fn (voidptr, voidptr, voidptr, i32, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsReceivedP2PCustomSignalFn = fn (voidptr, voidptr, i32, voidptr) bool
type SteamAPIISteamNetworkingSocketsGetCertificateRequestFn = fn (voidptr, &i32, voidptr, &char) bool
type SteamAPIISteamNetworkingSocketsSetCertificateFn = fn (voidptr, voidptr, i32, &char) bool
type SteamAPIISteamNetworkingSocketsResetIdentityFn = fn (voidptr, voidptr)
type SteamAPIISteamNetworkingSocketsRunCallbacksFn = fn (voidptr)
type SteamAPIISteamNetworkingSocketsBeginAsyncRequestFakeIPFn = fn (voidptr, i32) bool
type SteamAPIISteamNetworkingSocketsGetFakeIPFn = fn (voidptr, i32, voidptr)
type SteamAPIISteamNetworkingSocketsCreateListenSocketP2PFakeIPFn = fn (voidptr, i32, i32, voidptr) u32
type SteamAPIISteamNetworkingSocketsGetRemoteFakeIPForConnectionFn = fn (voidptr, u32, voidptr) i32
type SteamAPIISteamNetworkingSocketsCreateFakeUDPPortFn = fn (voidptr, i32) voidptr
type SteamAPISteamDatagramHostedAddressClearFn = fn (voidptr)
type SteamAPISteamDatagramHostedAddressGetPopIDFn = fn (voidptr) u32

// create_listen_socket_ip creates a listen socket bound to a local IP address.
pub fn create_listen_socket_ip(addr NetworkingIPAddr, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	raw_addr := pack_networking_ip_addr(addr)
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsCreateListenSocketIPFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreateListenSocketIP')!)
	return networking_handle(func(sockets, raw_addr.data, options.len, networking_config_ptr(options,
		raw_options)), 'Steam listen socket could not be created')
}

// connect_by_ip_address connects to a remote IP address.
pub fn connect_by_ip_address(addr NetworkingIPAddr, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	raw_addr := pack_networking_ip_addr(addr)
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsConnectByIPAddressFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ConnectByIPAddress')!)
	return networking_handle(func(sockets, raw_addr.data, options.len, networking_config_ptr(options,
		raw_options)), 'Steam IP connection could not be created')
}

// create_listen_socket_p2p creates a listen socket for P2P connections.
pub fn create_listen_socket_p2p(local_virtual_port i32, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsCreateListenSocketP2PFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreateListenSocketP2P')!)
	return networking_handle(func(sockets, local_virtual_port, options.len, networking_config_ptr(options,
		raw_options)), 'Steam P2P listen socket could not be created')
}

// connect_p2p connects to a remote Steam networking identity.
pub fn connect_p2p(identity NetworkingIdentity, remote_virtual_port i32, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	raw_identity := pack_networking_identity(identity)
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsConnectP2PFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ConnectP2P')!)
	return networking_handle(func(sockets, raw_identity.data, remote_virtual_port, options.len,
		networking_config_ptr(options, raw_options)), 'Steam P2P connection could not be created')
}

// accept_net_connection accepts an incoming networking connection.
pub fn accept_net_connection(connection u32) !i32 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsAcceptConnectionFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_AcceptConnection')!)
	return func(sockets, connection)
}

// close_net_connection closes a networking connection.
pub fn close_net_connection(connection u32, reason i32, debug string, linger bool) !bool {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsCloseConnectionFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CloseConnection')!)
	debug_ptr := if debug == '' { &char(unsafe { nil }) } else { debug.str }
	return func(sockets, connection, reason, debug_ptr, linger)
}

// close_listen_socket closes a networking listen socket.
pub fn close_listen_socket(socket u32) !bool {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsCloseListenSocketFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CloseListenSocket')!)
	return func(sockets, socket)
}

// set_connection_user_data stores application data on a networking connection.
pub fn set_connection_user_data(connection u32, user_data i64) !bool {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsSetConnectionUserDataFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_SetConnectionUserData')!)
	return func(sockets, connection, user_data)
}

// get_connection_user_data returns application data stored on a networking connection.
pub fn get_connection_user_data(connection u32) !i64 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsGetConnectionUserDataFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetConnectionUserData')!)
	return func(sockets, connection)
}

// set_connection_name sets the debug name of a networking connection.
pub fn set_connection_name(connection u32, name string) ! {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsSetConnectionNameFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_SetConnectionName')!)
	func(sockets, connection, name.str)
}

// get_connection_name returns the debug name of a networking connection.
pub fn get_connection_name(connection u32) !string {
	sockets := steam_networking_sockets()!
	mut buffer := []u8{len: net_connection_name_len}
	func := SteamAPIISteamNetworkingSocketsGetConnectionNameFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetConnectionName')!)
	if !func(sockets, connection, &char(buffer.data), buffer.len) {
		return error('Steam connection name is unavailable')
	}
	return native_cstring(&char(buffer.data))
}

// send_message_to_connection sends a message on a networking connection.
pub fn send_message_to_connection(connection u32, data []u8, send_flags i32) !i64 {
	if data.len == 0 {
		return error('Steam networking message needs payload data')
	}
	sockets := steam_networking_sockets()!
	mut message_number := i64(0)
	func := SteamAPIISteamNetworkingSocketsSendMessageToConnectionFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_SendMessageToConnection')!)
	result := func(sockets, connection, data.data, u32(data.len), send_flags, &message_number)
	if result != 1 {
		return error('Steam networking message could not be sent: ${result}')
	}
	return message_number
}

// send_networking_messages sends previously allocated networking messages.
pub fn send_networking_messages(messages []u64, delete_failed bool) ![]i64 {
	if messages.len == 0 {
		return error('Steam networking send needs at least one message')
	}
	sockets := steam_networking_sockets()!
	mut ptrs := []voidptr{cap: messages.len}
	for message in messages {
		ptrs << voidptr(message)
	}
	mut results := []i64{len: messages.len}
	func := SteamAPIISteamNetworkingSocketsSendMessagesFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_SendMessages')!)
	func(sockets, messages.len, ptrs.data, &i64(results.data), delete_failed)
	return results
}

// flush_messages_on_connection flushes queued messages on a networking connection.
pub fn flush_messages_on_connection(connection u32) !i32 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsFlushMessagesOnConnectionFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_FlushMessagesOnConnection')!)
	return func(sockets, connection)
}

// receive_messages_on_connection receives messages from a networking connection.
pub fn receive_messages_on_connection(connection u32, max_messages int) ![]NetworkingMessage {
	sockets := steam_networking_sockets()!
	return receive_networking_messages('SteamAPI_ISteamNetworkingSockets_ReceiveMessagesOnConnection',
		sockets, connection, max_messages)
}

// get_connection_info returns the current info of a networking connection.
pub fn get_connection_info(connection u32) !NetworkingConnectionInfo {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_connection_info_size}
	func := SteamAPIISteamNetworkingSocketsGetConnectionInfoFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetConnectionInfo')!)
	if !func(sockets, connection, raw.data) {
		return error('Steam connection info is unavailable')
	}
	return parse_networking_connection_info(raw, 0)
}

// get_connection_real_time_status returns live status and optional lane status of a connection.
pub fn get_connection_real_time_status(connection u32, lanes int) !NetworkingRealTimeStatus {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_realtime_status_size}
	mut lane_raw := []u8{}
	mut lane_ptr := voidptr(unsafe { nil })
	if lanes > 0 {
		lane_raw = []u8{len: lanes * net_lane_status_size}
		lane_ptr = lane_raw.data
	}
	func := SteamAPIISteamNetworkingSocketsGetConnectionRealTimeStatusFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetConnectionRealTimeStatus')!)
	result := func(sockets, connection, raw.data, lanes, lane_ptr)
	if result != 1 {
		return error('Steam connection realtime status is unavailable: ${result}')
	}
	return parse_networking_realtime_status(raw)
}

// get_connection_lane_status returns live status of connection lanes.
pub fn get_connection_lane_status(connection u32, lanes int) ![]NetworkingLaneStatus {
	if lanes <= 0 {
		return error('Steam connection lane status needs at least one lane')
	}
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_realtime_status_size}
	mut lane_raw := []u8{len: lanes * net_lane_status_size}
	func := SteamAPIISteamNetworkingSocketsGetConnectionRealTimeStatusFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetConnectionRealTimeStatus')!)
	result := func(sockets, connection, raw.data, lanes, lane_raw.data)
	if result != 1 {
		return error('Steam connection lane status is unavailable: ${result}')
	}
	mut statuses := []NetworkingLaneStatus{cap: lanes}
	for i in 0 .. lanes {
		statuses << parse_networking_lane_status(lane_raw, i * net_lane_status_size)
	}
	return statuses
}

// get_detailed_connection_status returns a diagnostic string for a networking connection.
pub fn get_detailed_connection_status(connection u32) !string {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsGetDetailedConnectionStatusFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetDetailedConnectionStatus')!)
	needed := func(sockets, connection, &char(unsafe { nil }), 0)
	size := if needed < 0 { -needed } else { 2048 }
	mut buffer := []u8{len: size}
	written := func(sockets, connection, &char(buffer.data), buffer.len)
	if written < 0 {
		return error('Steam detailed connection status is unavailable')
	}
	return native_cstring(&char(buffer.data))
}

// get_listen_socket_address returns the local address of a listen socket.
pub fn get_listen_socket_address(socket u32) !NetworkingIPAddr {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_ip_addr_size}
	func := SteamAPIISteamNetworkingSocketsGetListenSocketAddressFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetListenSocketAddress')!)
	if !func(sockets, socket, raw.data) {
		return error('Steam listen socket address is unavailable')
	}
	return parse_networking_ip_addr(raw, 0)
}

// create_socket_pair creates two connected loopback networking connections.
pub fn create_socket_pair(use_network_loopback bool) !NetworkingSocketPair {
	sockets := steam_networking_sockets()!
	mut connection1 := u32(0)
	mut connection2 := u32(0)
	func := SteamAPIISteamNetworkingSocketsCreateSocketPairFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreateSocketPair')!)
	if !func(sockets, &connection1, &connection2, use_network_loopback, unsafe { nil }, unsafe { nil }) {
		return error('Steam socket pair could not be created')
	}
	return NetworkingSocketPair{
		connection1: connection1
		connection2: connection2
	}
}

// configure_connection_lanes configures lane priorities and weights on a connection.
pub fn configure_connection_lanes(connection u32, priorities []i32, weights []u16) !i32 {
	if priorities.len == 0 || priorities.len != weights.len {
		return error('Steam connection lanes need matching priorities and weights')
	}
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsConfigureConnectionLanesFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ConfigureConnectionLanes')!)
	return func(sockets, connection, priorities.len, &i32(priorities.data), &u16(weights.data))
}

// get_networking_identity returns the local Steam networking identity.
pub fn get_networking_identity() !NetworkingIdentity {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_identity_size}
	func := SteamAPIISteamNetworkingSocketsGetIdentityFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetIdentity')!)
	if !func(sockets, raw.data) {
		return error('Steam networking identity is unavailable')
	}
	return parse_networking_identity(raw, 0)
}

// init_networking_authentication starts local networking authentication.
pub fn init_networking_authentication() !i32 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsInitAuthenticationFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_InitAuthentication')!)
	return func(sockets)
}

// get_networking_authentication_status returns local networking authentication status.
pub fn get_networking_authentication_status() !NetworkingAuthenticationStatus {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_auth_status_size}
	func := SteamAPIISteamNetworkingSocketsGetAuthenticationStatusFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetAuthenticationStatus')!)
	availability := func(sockets, raw.data)
	return NetworkingAuthenticationStatus{
		availability: availability
		debug_msg:    callback_string(raw, 4, 256)
	}
}

// create_poll_group creates a networking poll group.
pub fn create_poll_group() !u32 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsCreatePollGroupFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreatePollGroup')!)
	return networking_handle(func(sockets), 'Steam poll group could not be created')
}

// destroy_poll_group destroys a networking poll group.
pub fn destroy_poll_group(poll_group u32) !bool {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsDestroyPollGroupFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_DestroyPollGroup')!)
	return func(sockets, poll_group)
}

// set_connection_poll_group assigns a connection to a poll group.
pub fn set_connection_poll_group(connection u32, poll_group u32) !bool {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsSetConnectionPollGroupFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_SetConnectionPollGroup')!)
	return func(sockets, connection, poll_group)
}

// receive_messages_on_poll_group receives messages from every connection in a poll group.
pub fn receive_messages_on_poll_group(poll_group u32, max_messages int) ![]NetworkingMessage {
	sockets := steam_networking_sockets()!
	return receive_networking_messages('SteamAPI_ISteamNetworkingSockets_ReceiveMessagesOnPollGroup',
		sockets, poll_group, max_messages)
}

// received_relay_auth_ticket stores a serialized SDR ticket in the local cache.
pub fn received_relay_auth_ticket(ticket []u8) !bool {
	if ticket.len == 0 {
		return error('Steam relay auth ticket is empty')
	}
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsReceivedRelayAuthTicketFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ReceivedRelayAuthTicket')!)
	return func(sockets, ticket.data, ticket.len, unsafe { nil })
}

// find_relay_auth_ticket_for_server returns seconds until a cached SDR ticket expires.
pub fn find_relay_auth_ticket_for_server(identity NetworkingIdentity, remote_virtual_port i32) !i32 {
	sockets := steam_networking_sockets()!
	raw_identity := pack_networking_identity(identity)
	func := SteamAPIISteamNetworkingSocketsFindRelayAuthTicketForServerFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_FindRelayAuthTicketForServer')!)
	return func(sockets, raw_identity.data, remote_virtual_port, unsafe { nil })
}

// connect_to_hosted_dedicated_server connects to a hosted dedicated server by identity.
pub fn connect_to_hosted_dedicated_server(identity NetworkingIdentity, remote_virtual_port i32, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	raw_identity := pack_networking_identity(identity)
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsConnectToHostedDedicatedServerFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ConnectToHostedDedicatedServer')!)
	return networking_handle(func(sockets, raw_identity.data, remote_virtual_port, options.len,
		networking_config_ptr(options, raw_options)), 'Steam hosted server connection could not be created')
}

// get_hosted_dedicated_server_port returns the hosted dedicated server UDP port.
pub fn get_hosted_dedicated_server_port() !u16 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerPortFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerPort')!)
	return func(sockets)
}

// get_hosted_dedicated_server_pop_id returns the hosted dedicated server POP ID.
pub fn get_hosted_dedicated_server_pop_id() !u32 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerPOPIDFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerPOPID')!)
	return func(sockets)
}

// get_hosted_dedicated_server_address returns the hosted dedicated server routing blob.
pub fn get_hosted_dedicated_server_address() ![]u8 {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_hosted_address_size}
	clear := SteamAPISteamDatagramHostedAddressClearFn(bridge.sym('SteamAPI_SteamDatagramHostedAddress_Clear')!)
	clear(raw.data)
	func := SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerAddressFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerAddress')!)
	result := func(sockets, raw.data)
	if result != 1 {
		return error('Steam hosted dedicated server address is unavailable: ${result}')
	}
	size := callback_i32(raw, 0)
	if size <= 0 || size > 128 {
		return raw.clone()
	}
	return raw[4..4 + size].clone()
}

// get_hosted_dedicated_server_pop_id_from_address returns the POP ID stored in a routing blob.
pub fn get_hosted_dedicated_server_pop_id_from_address() !u32 {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_hosted_address_size}
	clear := SteamAPISteamDatagramHostedAddressClearFn(bridge.sym('SteamAPI_SteamDatagramHostedAddress_Clear')!)
	clear(raw.data)
	func := SteamAPIISteamNetworkingSocketsGetHostedDedicatedServerAddressFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerAddress')!)
	result := func(sockets, raw.data)
	if result != 1 {
		return error('Steam hosted dedicated server address is unavailable: ${result}')
	}
	pop := SteamAPISteamDatagramHostedAddressGetPopIDFn(bridge.sym('SteamAPI_SteamDatagramHostedAddress_GetPopID')!)
	return pop(raw.data)
}

// create_hosted_dedicated_server_listen_socket creates a hosted dedicated server listen socket.
pub fn create_hosted_dedicated_server_listen_socket(local_virtual_port i32, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsCreateHostedDedicatedServerListenSocketFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreateHostedDedicatedServerListenSocket')!)
	return networking_handle(func(sockets, local_virtual_port, options.len, networking_config_ptr(options,
		raw_options)), 'Steam hosted dedicated server listen socket could not be created')
}

// get_game_coordinator_server_login returns a signed hosted server login blob.
pub fn get_game_coordinator_server_login(app_data []u8) ![]u8 {
	sockets := steam_networking_sockets()!
	mut login := []u8{len: net_game_coordinator_login_size}
	if app_data.len > 2048 {
		return error('Steam game coordinator login app data is too large')
	}
	mut blob := []u8{len: net_max_game_coordinator_login_serialized}
	mut blob_size := i32(blob.len)
	func := SteamAPIISteamNetworkingSocketsGetGameCoordinatorServerLoginFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetGameCoordinatorServerLogin')!)
	result := func(sockets, login.data, &blob_size, blob.data)
	if result != 1 {
		return error('Steam game coordinator server login is unavailable: ${result}')
	}
	if blob_size <= 0 {
		return []u8{}
	}
	return blob[..int(blob_size)].clone()
}

// connect_p2p_custom_signaling connects to a peer using a native custom signaling object.
pub fn connect_p2p_custom_signaling(signaling voidptr, identity NetworkingIdentity, remote_virtual_port i32, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	raw_identity := pack_networking_identity(identity)
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsConnectP2PCustomSignalingFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ConnectP2PCustomSignaling')!)
	return networking_handle(func(sockets, signaling, raw_identity.data, remote_virtual_port,
		options.len, networking_config_ptr(options, raw_options)),
		'Steam custom signaling connection could not be created')
}

// received_p2p_custom_signal delivers a custom signaling message to the native receive context.
pub fn received_p2p_custom_signal(message []u8, context voidptr) !bool {
	if message.len == 0 {
		return error('Steam custom signaling message is empty')
	}
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsReceivedP2PCustomSignalFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ReceivedP2PCustomSignal')!)
	return func(sockets, message.data, message.len, context)
}

// get_networking_certificate_request generates a networking certificate request blob.
pub fn get_networking_certificate_request() !NetworkingCertificateRequest {
	sockets := steam_networking_sockets()!
	mut size := i32(0)
	mut err_msg := [net_err_msg_len]u8{}
	func := SteamAPIISteamNetworkingSocketsGetCertificateRequestFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetCertificateRequest')!)
	func(sockets, &size, unsafe { nil }, &char(&err_msg[0]))
	if size <= 0 {
		return NetworkingCertificateRequest{
			error: native_cstring(&char(&err_msg[0]))
		}
	}
	mut blob := []u8{len: int(size)}
	ok := func(sockets, &size, blob.data, &char(&err_msg[0]))
	if !ok {
		return error(native_cstring(&char(&err_msg[0])))
	}
	return NetworkingCertificateRequest{
		blob: blob[..int(size)].clone()
	}
}

// set_networking_certificate installs a signed networking certificate.
pub fn set_networking_certificate(certificate []u8) !bool {
	if certificate.len == 0 {
		return error('Steam networking certificate is empty')
	}
	sockets := steam_networking_sockets()!
	mut err_msg := [net_err_msg_len]u8{}
	func := SteamAPIISteamNetworkingSocketsSetCertificateFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_SetCertificate')!)
	if !func(sockets, certificate.data, certificate.len, &char(&err_msg[0])) {
		return error(native_cstring(&char(&err_msg[0])))
	}
	return true
}

// reset_networking_identity resets the local networking identity.
pub fn reset_networking_identity(identity NetworkingIdentity) ! {
	sockets := steam_networking_sockets()!
	raw := pack_networking_identity(identity)
	func := SteamAPIISteamNetworkingSocketsResetIdentityFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ResetIdentity')!)
	func(sockets, raw.data)
}

// reset_networking_identity_default resets the local networking identity to the default.
pub fn reset_networking_identity_default() ! {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsResetIdentityFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_ResetIdentity')!)
	func(sockets, unsafe { nil })
}

// run_networking_sockets_callbacks dispatches ISteamNetworkingSockets callbacks.
pub fn run_networking_sockets_callbacks() ! {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsRunCallbacksFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_RunCallbacks')!)
	func(sockets)
}

// begin_async_request_fake_ip starts a FakeIP allocation request.
pub fn begin_async_request_fake_ip(port_count int) !bool {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsBeginAsyncRequestFakeIPFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_BeginAsyncRequestFakeIP')!)
	return func(sockets, port_count)
}

// get_fake_ip returns the allocated FakeIP and ports.
pub fn get_fake_ip(first_port int) !NetworkingFakeIPResult {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_fake_ip_result_size}
	func := SteamAPIISteamNetworkingSocketsGetFakeIPFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetFakeIP')!)
	func(sockets, first_port, raw.data)
	return parse_networking_fake_ip_result(raw)
}

// create_listen_socket_p2p_fake_ip creates a FakeIP P2P listen socket.
pub fn create_listen_socket_p2p_fake_ip(fake_port_index int, options []NetworkingConfigValue) !u32 {
	sockets := steam_networking_sockets()!
	keep, raw_options := pack_networking_config_values(options)
	_ = keep
	func := SteamAPIISteamNetworkingSocketsCreateListenSocketP2PFakeIPFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreateListenSocketP2PFakeIP')!)
	return networking_handle(func(sockets, fake_port_index, options.len, networking_config_ptr(options,
		raw_options)), 'Steam FakeIP listen socket could not be created')
}

// get_remote_fake_ip_for_connection returns the FakeIP of a remote connection.
pub fn get_remote_fake_ip_for_connection(connection u32) !NetworkingIPAddr {
	sockets := steam_networking_sockets()!
	mut raw := []u8{len: net_ip_addr_size}
	func := SteamAPIISteamNetworkingSocketsGetRemoteFakeIPForConnectionFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_GetRemoteFakeIPForConnection')!)
	result := func(sockets, connection, raw.data)
	if result != 1 {
		return error('Steam remote FakeIP is unavailable: ${result}')
	}
	return parse_networking_ip_addr(raw, 0)
}

// create_fake_udp_port creates a FakeUDP port object.
pub fn create_fake_udp_port(fake_server_port int) !u64 {
	sockets := steam_networking_sockets()!
	func := SteamAPIISteamNetworkingSocketsCreateFakeUDPPortFn(bridge.sym('SteamAPI_ISteamNetworkingSockets_CreateFakeUDPPort')!)
	port := func(sockets, fake_server_port)
	if isnil(port) {
		return error('Steam FakeUDP port could not be created')
	}
	return u64(port)
}

fn steam_networking_sockets() !voidptr {
	func := SteamAPISteamNetworkingSocketsFn(bridge.sym('SteamAPI_SteamNetworkingSockets_SteamAPI_v013')!)
	sockets := func()
	if isnil(sockets) {
		return error('Steam is not initialized')
	}
	return sockets
}

fn receive_networking_messages(symbol string, self voidptr, handle u32, max_messages int) ![]NetworkingMessage {
	limit := if max_messages > 0 { max_messages } else { net_receive_batch }
	mut ptrs := []voidptr{cap: limit}
	for _ in 0 .. limit {
		ptrs << voidptr(unsafe { nil })
	}
	func := SteamAPIISteamNetworkingSocketsReceiveMessagesFn(bridge.sym(symbol)!)
	count := func(self, handle, ptrs.data, limit)
	if count <= 0 {
		return []NetworkingMessage{}
	}
	return copy_networking_messages(ptrs, count)
}
