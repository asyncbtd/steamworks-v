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

// net_connection_invalid is the invalid Steam networking connection handle.
pub const net_connection_invalid = u32(0)
// net_listen_socket_invalid is the invalid Steam networking listen socket handle.
pub const net_listen_socket_invalid = u32(0)
// net_poll_group_invalid is the invalid Steam networking poll group handle.
pub const net_poll_group_invalid = u32(0)
// net_identity_invalid is an empty Steam networking identity.
pub const net_identity_invalid = 0
// net_identity_ip_address is an identity stored as an IP address.
pub const net_identity_ip_address = 1
// net_identity_generic_string is a generic string identity.
pub const net_identity_generic_string = 2
// net_identity_generic_bytes is a generic binary identity.
pub const net_identity_generic_bytes = 3
// net_identity_unknown_type is a parsed identity of an unrecognized type.
pub const net_identity_unknown_type = 4
// net_identity_steam_id is a Steam ID identity.
pub const net_identity_steam_id = 16
// net_identity_xbox_pairwise_id is an Xbox pairwise identity.
pub const net_identity_xbox_pairwise_id = 17
// net_identity_sony_psn is a PlayStation Network identity.
pub const net_identity_sony_psn = 18
// net_fake_ip_invalid means the value is not an IP address.
pub const net_fake_ip_invalid = 0
// net_fake_ip_not_fake means the address is a real IP, not a FakeIP.
pub const net_fake_ip_not_fake = 1
// net_fake_ip_global_ipv4 is a globally unique FakeIPv4 address.
pub const net_fake_ip_global_ipv4 = 2
// net_fake_ip_local_ipv4 is a locally unique FakeIPv4 address.
pub const net_fake_ip_local_ipv4 = 3
// net_connection_state_none means the connection does not exist.
pub const net_connection_state_none = 0
// net_connection_state_connecting means the connection handshake is in progress.
pub const net_connection_state_connecting = 1
// net_connection_state_finding_route means the connection is finding a route.
pub const net_connection_state_finding_route = 2
// net_connection_state_connected means the connection is established.
pub const net_connection_state_connected = 3
// net_connection_state_closed_by_peer means the remote host closed the connection.
pub const net_connection_state_closed_by_peer = 4
// net_connection_state_problem_detected_locally means the local host closed the connection.
pub const net_connection_state_problem_detected_locally = 5
// net_connection_end_app_generic is a normal application disconnect reason.
pub const net_connection_end_app_generic = 1000
// net_send_unreliable sends a message unreliably.
pub const net_send_unreliable = 0
// net_send_no_nagle disables Nagle delay for a message.
pub const net_send_no_nagle = 1
// net_send_unreliable_no_nagle sends an unreliable message without Nagle delay.
pub const net_send_unreliable_no_nagle = 1
// net_send_no_delay sends a message without delay.
pub const net_send_no_delay = 4
// net_send_unreliable_no_delay sends an unreliable message without delay.
pub const net_send_unreliable_no_delay = 5
// net_send_reliable sends a message reliably.
pub const net_send_reliable = 8
// net_send_reliable_no_nagle sends a reliable message without Nagle delay.
pub const net_send_reliable_no_nagle = 9
// net_send_use_current_thread sends a message on the current thread.
pub const net_send_use_current_thread = 16
// net_send_auto_restart_broken_session restarts a broken messages session.
pub const net_send_auto_restart_broken_session = 32
// net_availability_cannot_try means a dependent resource is missing.
pub const net_availability_cannot_try = -102
// net_availability_failed means the resource is unavailable after retries.
pub const net_availability_failed = -101
// net_availability_previously means the resource was available and is now failing.
pub const net_availability_previously = -100
// net_availability_retrying means the resource is being retried.
pub const net_availability_retrying = -10
// net_availability_never_tried means the resource has not been checked yet.
pub const net_availability_never_tried = 1
// net_availability_waiting means the resource is waiting on a dependency.
pub const net_availability_waiting = 2
// net_availability_attempting means the resource is being acquired.
pub const net_availability_attempting = 3
// net_availability_current means the resource is available.
pub const net_availability_current = 100
// net_availability_unknown means the resource status is unknown.
pub const net_availability_unknown = 0
// net_ping_failed means a ping estimate failed.
pub const net_ping_failed = -1
// net_ping_unknown means a ping estimate is unavailable.
pub const net_ping_unknown = -2
// net_config_scope_global applies a networking config value globally.
pub const net_config_scope_global = 1
// net_config_scope_sockets_interface applies a networking config value to the sockets interface.
pub const net_config_scope_sockets_interface = 2
// net_config_scope_listen_socket applies a networking config value to a listen socket.
pub const net_config_scope_listen_socket = 3
// net_config_scope_connection applies a networking config value to a connection.
pub const net_config_scope_connection = 4
// net_config_int32 is a 32-bit integer networking config value.
pub const net_config_int32 = 1
// net_config_int64 is a 64-bit integer networking config value.
pub const net_config_int64 = 2
// net_config_float is a float networking config value.
pub const net_config_float = 3
// net_config_string is a string networking config value.
pub const net_config_string = 4
// net_config_ptr is a pointer networking config value.
pub const net_config_ptr = 5
// net_config_timeout_initial is the initial connection timeout in milliseconds.
pub const net_config_timeout_initial = 24
// net_config_timeout_connected is the connected timeout in milliseconds.
pub const net_config_timeout_connected = 25
// net_config_send_buffer_size is the send buffer size in bytes.
pub const net_config_send_buffer_size = 9
// net_config_symmetric_connect enables symmetric connection mode.
pub const net_config_symmetric_connect = 37
// net_config_callback_connection_status_changed is the connection status callback pointer.
pub const net_config_callback_connection_status_changed = 201
// net_get_config_bad_value means the config value does not exist.
pub const net_get_config_bad_value = -1
// net_get_config_bad_scope_obj means the config scope object is invalid.
pub const net_get_config_bad_scope_obj = -2
// net_get_config_buffer_too_small means the config result buffer is too small.
pub const net_get_config_buffer_too_small = -3
// net_get_config_ok means the config value was returned.
pub const net_get_config_ok = 1
// net_get_config_ok_inherited means an inherited config value was returned.
pub const net_get_config_ok_inherited = 2
// net_debug_output_none disables networking debug output.
pub const net_debug_output_none = 0
// net_debug_output_bug reports networking API bugs.
pub const net_debug_output_bug = 1
// net_debug_output_error reports networking runtime errors.
pub const net_debug_output_error = 2
// net_debug_output_important reports important networking messages.
pub const net_debug_output_important = 3
// net_debug_output_warning reports networking warnings.
pub const net_debug_output_warning = 4
// net_debug_output_msg reports the recommended networking debug messages.
pub const net_debug_output_msg = 5
// net_debug_output_verbose reports verbose networking debug messages.
pub const net_debug_output_verbose = 6
// net_debug_output_debug reports detailed networking debug messages.
pub const net_debug_output_debug = 7
// net_debug_output_everything reports every networking debug message.
pub const net_debug_output_everything = 8
// net_max_message_size_send is the maximum size of a sent networking message.
pub const net_max_message_size_send = 512 * 1024
// net_fake_udp_recommended_mtu is the recommended FakeUDP message size.
pub const net_fake_udp_recommended_mtu = 1200
// net_fake_udp_max_message_size is the maximum FakeUDP message size.
pub const net_fake_udp_max_message_size = 4096
// net_max_serialized_ticket is the maximum serialized SDR ticket size.
pub const net_max_serialized_ticket = 512
// net_max_game_coordinator_login_serialized is the maximum hosted server login blob size.
pub const net_max_game_coordinator_login_serialized = 4096

// NetworkingIPAddr is an IPv6 or IPv4-mapped Steam networking address.
pub struct NetworkingIPAddr {
pub:
	ipv6 [16]u8
	port u16
}

// NetworkingIdentity is a Steam networking host identity.
pub struct NetworkingIdentity {
pub:
	identity_type i32
	size          i32
	data          [128]u8
}

// NetworkingConnectionInfo describes the current state of a networking connection.
pub struct NetworkingConnectionInfo {
pub:
	identity_remote        NetworkingIdentity
	user_data              i64
	listen_socket          u32
	addr_remote            NetworkingIPAddr
	pop_remote             u32
	pop_relay              u32
	state                  i32
	end_reason             i32
	end_debug              string
	connection_description string
	flags                  i32
}

// NetworkingRealTimeStatus is a compact live status of a networking connection.
pub struct NetworkingRealTimeStatus {
pub:
	state                      i32
	ping                       i32
	connection_quality_local   f32
	connection_quality_remote  f32
	out_packets_per_sec        f32
	out_bytes_per_sec          f32
	in_packets_per_sec         f32
	in_bytes_per_sec           f32
	send_rate_bytes_per_second i32
	pending_unreliable         i32
	pending_reliable           i32
	sent_unacked_reliable      i32
	queue_time_usec            i64
	max_jitter_usec            i32
}

// NetworkingLaneStatus is the live status of one connection lane.
pub struct NetworkingLaneStatus {
pub:
	pending_unreliable    i32
	pending_reliable      i32
	sent_unacked_reliable i32
	queue_time_usec       i64
}

// NetworkingMessage is a received Steam networking message.
pub struct NetworkingMessage {
pub:
	data           []u8
	connection     u32
	identity_peer  NetworkingIdentity
	conn_user_data i64
	time_received  i64
	message_number i64
	channel        i32
	flags          i32
	user_data      i64
	lane           u16
}

// NetworkingPingLocation is an opaque Steam networking ping location.
pub struct NetworkingPingLocation {
pub:
	data [512]u8
}

// NetworkingConfigValue is one networking configuration option.
pub struct NetworkingConfigValue {
pub:
	value     i32
	data_type i32
	int32     i32
	int64     i64
	float     f32
	string    string
	ptr       voidptr
}

// NetworkingConfigResult is the result of reading a networking config value.
pub struct NetworkingConfigResult {
pub:
	result    i32
	data_type i32
	data      []u8
}

// NetworkingAuthenticationStatus is the local networking authentication status.
pub struct NetworkingAuthenticationStatus {
pub:
	availability i32
	debug_msg    string
}

// NetworkingRelayStatus is the Steam Datagram Relay network status.
pub struct NetworkingRelayStatus {
pub:
	availability            i32
	ping_measurement_active bool
	network_config          i32
	any_relay               i32
	debug_msg               string
}

// NetworkingFakeIPResult is the allocated FakeIP and ports.
pub struct NetworkingFakeIPResult {
pub:
	result   i32
	identity NetworkingIdentity
	ip       u32
	ports    []u16
}

// NetworkingSocketPair is a pair of connected loopback sockets.
pub struct NetworkingSocketPair {
pub:
	connection1 u32
	connection2 u32
}

// NetworkingCertificateRequest is a generated networking certificate request.
pub struct NetworkingCertificateRequest {
pub:
	blob  []u8
	error string
}

const net_ip_addr_size = 18
const net_identity_size = 136
const net_identity_data_len = 128
const net_connection_info_size = 696
const net_realtime_status_size = 120
const net_lane_status_size = 64
const net_message_size = 216
const net_ping_location_size = 512
const net_config_value_size = 16
const net_auth_status_size = 260
const net_relay_status_size = 272
const net_fake_ip_result_size = 160
const net_ip_string_len = 48
const net_identity_string_len = 128
const net_ping_location_string_len = 1024
const net_connection_name_len = 128
const net_err_msg_len = 1024
const net_hosted_address_size = 256
const net_game_coordinator_login_size = 4096
const net_receive_batch = 32

type SteamAPISteamNetworkingIdentityClearFn = fn (voidptr)
type SteamAPISteamNetworkingIdentitySetSteamID64Fn = fn (voidptr, u64)
type SteamAPISteamNetworkingIdentityGetSteamID64Fn = fn (voidptr) u64
type SteamAPISteamNetworkingIdentityToStringFn = fn (voidptr, &char, u32)
type SteamAPISteamNetworkingIdentityParseStringFn = fn (voidptr, &char) bool
type SteamAPISteamNetworkingIPAddrClearFn = fn (voidptr)
type SteamAPISteamNetworkingIPAddrSetIPv4Fn = fn (voidptr, u32, u16)
type SteamAPISteamNetworkingIPAddrGetIPv4Fn = fn (voidptr) u32
type SteamAPISteamNetworkingIPAddrIsIPv4Fn = fn (voidptr) bool
type SteamAPISteamNetworkingIPAddrToStringFn = fn (voidptr, &char, u32, bool)
type SteamAPISteamNetworkingIPAddrParseStringFn = fn (voidptr, &char) bool
type SteamAPISteamNetworkingMessageReleaseFn = fn (voidptr)

// networking_identity_from_steam_id builds a Steam networking identity from a Steam ID.
pub fn networking_identity_from_steam_id(steam_id u64) NetworkingIdentity {
	mut raw := []u8{len: net_identity_size}
	func := SteamAPISteamNetworkingIdentityClearFn(bridge.sym('SteamAPI_SteamNetworkingIdentity_Clear') or {
		return NetworkingIdentity{}
	})
	func(raw.data)
	set_id := SteamAPISteamNetworkingIdentitySetSteamID64Fn(bridge.sym('SteamAPI_SteamNetworkingIdentity_SetSteamID64') or {
		return NetworkingIdentity{}
	})
	set_id(raw.data, steam_id)
	return parse_networking_identity(raw, 0)
}

// networking_identity_from_string parses a Steam networking identity string.
pub fn networking_identity_from_string(value string) !NetworkingIdentity {
	mut raw := []u8{len: net_identity_size}
	func := SteamAPISteamNetworkingIdentityParseStringFn(bridge.sym('SteamAPI_SteamNetworkingIdentity_ParseString')!)
	if !func(raw.data, value.str) {
		return error('Steam networking identity string is invalid')
	}
	return parse_networking_identity(raw, 0)
}

// networking_identity_to_string formats a Steam networking identity as a string.
pub fn networking_identity_to_string(identity NetworkingIdentity) !string {
	raw := pack_networking_identity(identity)
	mut buffer := []u8{len: net_identity_string_len}
	func := SteamAPISteamNetworkingIdentityToStringFn(bridge.sym('SteamAPI_SteamNetworkingIdentity_ToString')!)
	func(raw.data, &char(buffer.data), u32(buffer.len))
	return native_cstring(&char(buffer.data))
}

// networking_identity_steam_id returns the Steam ID stored in a networking identity.
pub fn networking_identity_steam_id(identity NetworkingIdentity) u64 {
	raw := pack_networking_identity(identity)
	func := SteamAPISteamNetworkingIdentityGetSteamID64Fn(bridge.sym('SteamAPI_SteamNetworkingIdentity_GetSteamID64') or {
		return 0
	})
	return func(raw.data)
}

// networking_ip_addr_from_ipv4 builds a Steam networking address from an IPv4 address and port.
pub fn networking_ip_addr_from_ipv4(ip u32, port u16) NetworkingIPAddr {
	mut raw := []u8{len: net_ip_addr_size}
	clear := SteamAPISteamNetworkingIPAddrClearFn(bridge.sym('SteamAPI_SteamNetworkingIPAddr_Clear') or {
		return NetworkingIPAddr{}
	})
	clear(raw.data)
	set_ip := SteamAPISteamNetworkingIPAddrSetIPv4Fn(bridge.sym('SteamAPI_SteamNetworkingIPAddr_SetIPv4') or {
		return NetworkingIPAddr{}
	})
	set_ip(raw.data, ip, port)
	return parse_networking_ip_addr(raw, 0)
}

// networking_ip_addr_from_string parses a Steam networking address string.
pub fn networking_ip_addr_from_string(value string) !NetworkingIPAddr {
	mut raw := []u8{len: net_ip_addr_size}
	func := SteamAPISteamNetworkingIPAddrParseStringFn(bridge.sym('SteamAPI_SteamNetworkingIPAddr_ParseString')!)
	if !func(raw.data, value.str) {
		return error('Steam networking address string is invalid')
	}
	return parse_networking_ip_addr(raw, 0)
}

// networking_ip_addr_to_string formats a Steam networking address as a string.
pub fn networking_ip_addr_to_string(addr NetworkingIPAddr, with_port bool) !string {
	raw := pack_networking_ip_addr(addr)
	mut buffer := []u8{len: net_ip_string_len}
	func := SteamAPISteamNetworkingIPAddrToStringFn(bridge.sym('SteamAPI_SteamNetworkingIPAddr_ToString')!)
	func(raw.data, &char(buffer.data), u32(buffer.len), with_port)
	return native_cstring(&char(buffer.data))
}

// networking_ip_addr_ipv4 returns the IPv4 address stored in a networking address.
pub fn networking_ip_addr_ipv4(addr NetworkingIPAddr) u32 {
	raw := pack_networking_ip_addr(addr)
	func := SteamAPISteamNetworkingIPAddrGetIPv4Fn(bridge.sym('SteamAPI_SteamNetworkingIPAddr_GetIPv4') or {
		return 0
	})
	return func(raw.data)
}

// networking_ip_addr_is_ipv4 reports whether a networking address is IPv4-mapped.
pub fn networking_ip_addr_is_ipv4(addr NetworkingIPAddr) bool {
	raw := pack_networking_ip_addr(addr)
	func := SteamAPISteamNetworkingIPAddrIsIPv4Fn(bridge.sym('SteamAPI_SteamNetworkingIPAddr_IsIPv4') or {
		return false
	})
	return func(raw.data)
}

fn pack_networking_identity(identity NetworkingIdentity) []u8 {
	mut raw := []u8{len: net_identity_size}
	unsafe {
		*(&i32(raw.data)) = identity.identity_type
		*(&i32(u64(raw.data) + 4)) = identity.size
		vmemcpy(voidptr(u64(raw.data) + 8), identity.data, net_identity_data_len)
	}
	return raw
}

fn parse_networking_identity(data []u8, offset int) NetworkingIdentity {
	mut payload := [128]u8{}
	if data.len >= offset + net_identity_size {
		unsafe { vmemcpy(payload, voidptr(u64(data.data) + u64(offset + 8)), net_identity_data_len) }
	}
	return NetworkingIdentity{
		identity_type: callback_i32(data, offset)
		size:          callback_i32(data, offset + 4)
		data:          payload
	}
}

fn pack_networking_ip_addr(addr NetworkingIPAddr) []u8 {
	mut raw := []u8{len: net_ip_addr_size}
	unsafe {
		vmemcpy(raw.data, addr.ipv6, 16)
		*(&u16(u64(raw.data) + 16)) = addr.port
	}
	return raw
}

fn parse_networking_ip_addr(data []u8, offset int) NetworkingIPAddr {
	mut ipv6 := [16]u8{}
	if data.len >= offset + net_ip_addr_size {
		unsafe { vmemcpy(ipv6, voidptr(u64(data.data) + u64(offset)), 16) }
	}
	return NetworkingIPAddr{
		ipv6: ipv6
		port: callback_u16(data, offset + 16)
	}
}

fn parse_networking_connection_info(data []u8, offset int) NetworkingConnectionInfo {
	return NetworkingConnectionInfo{
		identity_remote:        parse_networking_identity(data, offset)
		user_data:              callback_i64(data, offset + 136)
		listen_socket:          callback_u32(data, offset + 144)
		addr_remote:            parse_networking_ip_addr(data, offset + 148)
		pop_remote:             callback_u32(data, offset + 168)
		pop_relay:              callback_u32(data, offset + 172)
		state:                  callback_i32(data, offset + 176)
		end_reason:             callback_i32(data, offset + 180)
		end_debug:              callback_string(data, offset + 184, 128)
		connection_description: callback_string(data, offset + 312, 128)
		flags:                  callback_i32(data, offset + 440)
	}
}

fn parse_networking_realtime_status(data []u8) NetworkingRealTimeStatus {
	return NetworkingRealTimeStatus{
		state:                      callback_i32(data, 0)
		ping:                       callback_i32(data, 4)
		connection_quality_local:   callback_f32(data, 8)
		connection_quality_remote:  callback_f32(data, 12)
		out_packets_per_sec:        callback_f32(data, 16)
		out_bytes_per_sec:          callback_f32(data, 20)
		in_packets_per_sec:         callback_f32(data, 24)
		in_bytes_per_sec:           callback_f32(data, 28)
		send_rate_bytes_per_second: callback_i32(data, 32)
		pending_unreliable:         callback_i32(data, 36)
		pending_reliable:           callback_i32(data, 40)
		sent_unacked_reliable:      callback_i32(data, 44)
		queue_time_usec:            callback_i64(data, 48)
		max_jitter_usec:            callback_i32(data, 56)
	}
}

fn parse_networking_lane_status(data []u8, offset int) NetworkingLaneStatus {
	return NetworkingLaneStatus{
		pending_unreliable:    callback_i32(data, offset)
		pending_reliable:      callback_i32(data, offset + 4)
		sent_unacked_reliable: callback_i32(data, offset + 8)
		queue_time_usec:       callback_i64(data, offset + 16)
	}
}

fn parse_networking_fake_ip_result(data []u8) NetworkingFakeIPResult {
	mut ports := []u16{cap: 8}
	for i in 0 .. 8 {
		ports << callback_u16(data, 144 + i * 2)
	}
	return NetworkingFakeIPResult{
		result:   callback_i32(data, 0)
		identity: parse_networking_identity(data, 4)
		ip:       callback_u32(data, 140)
		ports:    ports
	}
}

fn pack_networking_config_values(options []NetworkingConfigValue) ([]voidptr, []u8) {
	mut keep := []voidptr{cap: options.len}
	mut raw := []u8{len: options.len * net_config_value_size}
	for i, option in options {
		offset := i * net_config_value_size
		unsafe {
			*(&i32(u64(raw.data) + u64(offset))) = option.value
			*(&i32(u64(raw.data) + u64(offset + 4))) = option.data_type
			match option.data_type {
				net_config_int32 {
					*(&i32(u64(raw.data) + u64(offset + 8))) = option.int32
				}
				net_config_int64 {
					*(&i64(u64(raw.data) + u64(offset + 8))) = option.int64
				}
				net_config_float {
					*(&f32(u64(raw.data) + u64(offset + 8))) = option.float
				}
				net_config_string {
					keep << voidptr(option.string.str)
					*(&voidptr(u64(raw.data) + u64(offset + 8))) = voidptr(option.string.str)
				}
				else {
					*(&voidptr(u64(raw.data) + u64(offset + 8))) = option.ptr
				}
			}
		}
	}
	return keep, raw
}

fn networking_config_ptr(options []NetworkingConfigValue, raw []u8) voidptr {
	if options.len == 0 {
		return unsafe { nil }
	}
	return raw.data
}

fn copy_networking_messages(ptrs []voidptr, count int) []NetworkingMessage {
	mut messages := []NetworkingMessage{cap: count}
	release := SteamAPISteamNetworkingMessageReleaseFn(bridge.sym('SteamAPI_SteamNetworkingMessage_t_Release') or {
		return messages
	})
	for i in 0 .. count {
		msg := ptrs[i]
		if isnil(msg) {
			continue
		}
		messages << parse_networking_message(msg)
		release(msg)
	}
	return messages
}

fn parse_networking_message(msg voidptr) NetworkingMessage {
	raw := copy_bytes(msg, net_message_size)
	size := callback_i32(raw, 8)
	data_ptr := unsafe { *(&voidptr(msg)) }
	return NetworkingMessage{
		data:           copy_bytes(data_ptr, size)
		connection:     callback_u32(raw, 12)
		identity_peer:  parse_networking_identity(raw, 16)
		conn_user_data: callback_i64(raw, 152)
		time_received:  callback_i64(raw, 160)
		message_number: callback_i64(raw, 168)
		channel:        callback_i32(raw, 192)
		flags:          callback_i32(raw, 196)
		user_data:      callback_i64(raw, 200)
		lane:           callback_u16(raw, 208)
	}
}

fn networking_handle(handle u32, message string) !u32 {
	if handle == 0 {
		return error(message)
	}
	return handle
}
