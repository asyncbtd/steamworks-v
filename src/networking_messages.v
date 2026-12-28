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

// NetworkingSessionInfo is the connection state of a messages session.
pub struct NetworkingSessionInfo {
pub:
	state           i32
	connection_info NetworkingConnectionInfo
	realtime_status NetworkingRealTimeStatus
}

type SteamAPISteamNetworkingMessagesFn = fn () voidptr
type SteamAPIISteamNetworkingMessagesSendMessageToUserFn = fn (voidptr, voidptr, voidptr, u32, i32, i32) i32
type SteamAPIISteamNetworkingMessagesReceiveMessagesOnChannelFn = fn (voidptr, i32, voidptr, i32) i32
type SteamAPIISteamNetworkingMessagesAcceptSessionWithUserFn = fn (voidptr, voidptr) bool
type SteamAPIISteamNetworkingMessagesCloseSessionWithUserFn = fn (voidptr, voidptr) bool
type SteamAPIISteamNetworkingMessagesCloseChannelWithUserFn = fn (voidptr, voidptr, i32) bool
type SteamAPIISteamNetworkingMessagesGetSessionConnectionInfoFn = fn (voidptr, voidptr, voidptr, voidptr) i32

// send_message_to_user sends a message to a remote Steam networking identity.
pub fn send_message_to_user(identity NetworkingIdentity, data []u8, send_flags i32, remote_channel i32) !i32 {
	if data.len == 0 {
		return error('Steam networking message needs payload data')
	}
	messages := steam_networking_messages()!
	raw_identity := pack_networking_identity(identity)
	func := SteamAPIISteamNetworkingMessagesSendMessageToUserFn(bridge.sym('SteamAPI_ISteamNetworkingMessages_SendMessageToUser')!)
	return func(messages, raw_identity.data, data.data, u32(data.len), send_flags, remote_channel)
}

// receive_messages_on_channel receives messages from a local messages channel.
pub fn receive_messages_on_channel(local_channel i32, max_messages int) ![]NetworkingMessage {
	messages := steam_networking_messages()!
	limit := if max_messages > 0 { max_messages } else { net_receive_batch }
	mut ptrs := []voidptr{cap: limit}
	for _ in 0 .. limit {
		ptrs << voidptr(unsafe { nil })
	}
	func := SteamAPIISteamNetworkingMessagesReceiveMessagesOnChannelFn(bridge.sym('SteamAPI_ISteamNetworkingMessages_ReceiveMessagesOnChannel')!)
	count := func(messages, local_channel, ptrs.data, limit)
	if count <= 0 {
		return []NetworkingMessage{}
	}
	return copy_networking_messages(ptrs, count)
}

// accept_session_with_user accepts an incoming messages session.
pub fn accept_session_with_user(identity NetworkingIdentity) !bool {
	messages := steam_networking_messages()!
	raw_identity := pack_networking_identity(identity)
	func := SteamAPIISteamNetworkingMessagesAcceptSessionWithUserFn(bridge.sym('SteamAPI_ISteamNetworkingMessages_AcceptSessionWithUser')!)
	return func(messages, raw_identity.data)
}

// close_session_with_user closes a messages session with a remote identity.
pub fn close_session_with_user(identity NetworkingIdentity) !bool {
	messages := steam_networking_messages()!
	raw_identity := pack_networking_identity(identity)
	func := SteamAPIISteamNetworkingMessagesCloseSessionWithUserFn(bridge.sym('SteamAPI_ISteamNetworkingMessages_CloseSessionWithUser')!)
	return func(messages, raw_identity.data)
}

// close_channel_with_user closes one messages channel with a remote identity.
pub fn close_channel_with_user(identity NetworkingIdentity, local_channel i32) !bool {
	messages := steam_networking_messages()!
	raw_identity := pack_networking_identity(identity)
	func := SteamAPIISteamNetworkingMessagesCloseChannelWithUserFn(bridge.sym('SteamAPI_ISteamNetworkingMessages_CloseChannelWithUser')!)
	return func(messages, raw_identity.data, local_channel)
}

// get_session_connection_info returns the connection info of a messages session.
pub fn get_session_connection_info(identity NetworkingIdentity) !NetworkingSessionInfo {
	messages := steam_networking_messages()!
	raw_identity := pack_networking_identity(identity)
	mut info := []u8{len: net_connection_info_size}
	mut status := []u8{len: net_realtime_status_size}
	func := SteamAPIISteamNetworkingMessagesGetSessionConnectionInfoFn(bridge.sym('SteamAPI_ISteamNetworkingMessages_GetSessionConnectionInfo')!)
	state := func(messages, raw_identity.data, info.data, status.data)
	return NetworkingSessionInfo{
		state:           state
		connection_info: parse_networking_connection_info(info, 0)
		realtime_status: parse_networking_realtime_status(status)
	}
}

fn steam_networking_messages() !voidptr {
	func := SteamAPISteamNetworkingMessagesFn(bridge.sym('SteamAPI_SteamNetworkingMessages_SteamAPI_v002')!)
	messages := func()
	if isnil(messages) {
		return error('Steam is not initialized')
	}
	return messages
}
