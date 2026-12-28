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

type SteamAPISteamNetworkingUtilsFn = fn () voidptr
type SteamAPIISteamNetworkingUtilsAllocateMessageFn = fn (voidptr, i32) voidptr
type SteamAPIISteamNetworkingUtilsInitRelayNetworkAccessFn = fn (voidptr)
type SteamAPIISteamNetworkingUtilsGetRelayNetworkStatusFn = fn (voidptr, voidptr) i32
type SteamAPIISteamNetworkingUtilsGetLocalPingLocationFn = fn (voidptr, voidptr) f32
type SteamAPIISteamNetworkingUtilsEstimatePingTimeBetweenTwoLocationsFn = fn (voidptr, voidptr, voidptr) i32
type SteamAPIISteamNetworkingUtilsEstimatePingTimeFromLocalHostFn = fn (voidptr, voidptr) i32
type SteamAPIISteamNetworkingUtilsConvertPingLocationToStringFn = fn (voidptr, voidptr, &char, i32)
type SteamAPIISteamNetworkingUtilsParsePingLocationStringFn = fn (voidptr, &char, voidptr) bool
type SteamAPIISteamNetworkingUtilsCheckPingDataUpToDateFn = fn (voidptr, f32) bool
type SteamAPIISteamNetworkingUtilsGetPingToDataCenterFn = fn (voidptr, u32, &u32) i32
type SteamAPIISteamNetworkingUtilsGetDirectPingToPOPFn = fn (voidptr, u32) i32
type SteamAPIISteamNetworkingUtilsGetPOPCountFn = fn (voidptr) i32
type SteamAPIISteamNetworkingUtilsGetPOPListFn = fn (voidptr, &u32, i32) i32
type SteamAPIISteamNetworkingUtilsGetLocalTimestampFn = fn (voidptr) i64
type SteamAPIISteamNetworkingUtilsSetDebugOutputFunctionFn = fn (voidptr, i32, voidptr)
type SteamAPIISteamNetworkingUtilsIsFakeIPv4Fn = fn (voidptr, u32) bool
type SteamAPIISteamNetworkingUtilsGetIPv4FakeIPTypeFn = fn (voidptr, u32) i32
type SteamAPIISteamNetworkingUtilsGetRealIdentityForFakeIPFn = fn (voidptr, voidptr, voidptr) i32
type SteamAPIISteamNetworkingUtilsSetGlobalConfigValueInt32Fn = fn (voidptr, i32, i32) bool
type SteamAPIISteamNetworkingUtilsSetGlobalConfigValueFloatFn = fn (voidptr, i32, f32) bool
type SteamAPIISteamNetworkingUtilsSetGlobalConfigValueStringFn = fn (voidptr, i32, &char) bool
type SteamAPIISteamNetworkingUtilsSetGlobalConfigValuePtrFn = fn (voidptr, i32, voidptr) bool
type SteamAPIISteamNetworkingUtilsSetConnectionConfigValueInt32Fn = fn (voidptr, u32, i32, i32) bool
type SteamAPIISteamNetworkingUtilsSetConnectionConfigValueFloatFn = fn (voidptr, u32, i32, f32) bool
type SteamAPIISteamNetworkingUtilsSetConnectionConfigValueStringFn = fn (voidptr, u32, i32, &char) bool
type SteamAPIISteamNetworkingUtilsSetGlobalCallbackFn = fn (voidptr, voidptr) bool
type SteamAPIISteamNetworkingUtilsSetConfigValueFn = fn (voidptr, i32, i32, i64, i32, voidptr) bool
type SteamAPIISteamNetworkingUtilsSetConfigValueStructFn = fn (voidptr, voidptr, i32, i64) bool
type SteamAPIISteamNetworkingUtilsGetConfigValueFn = fn (voidptr, i32, i32, i64, &i32, voidptr, &u64) i32
type SteamAPIISteamNetworkingUtilsGetConfigValueInfoFn = fn (voidptr, i32, &i32, &i32) &char
type SteamAPIISteamNetworkingUtilsIterateGenericEditableConfigValuesFn = fn (voidptr, i32, bool) i32
type SteamAPIISteamNetworkingUtilsIPAddrToStringFn = fn (voidptr, voidptr, &char, u32, bool)
type SteamAPIISteamNetworkingUtilsIPAddrParseStringFn = fn (voidptr, voidptr, &char) bool
type SteamAPIISteamNetworkingUtilsIPAddrGetFakeIPTypeFn = fn (voidptr, voidptr) i32
type SteamAPIISteamNetworkingUtilsIdentityToStringFn = fn (voidptr, voidptr, &char, u32)
type SteamAPIISteamNetworkingUtilsIdentityParseStringFn = fn (voidptr, voidptr, &char) bool

// allocate_networking_message allocates a Steam networking message buffer.
pub fn allocate_networking_message(size int) !u64 {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsAllocateMessageFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_AllocateMessage')!)
	msg := func(utils, size)
	if isnil(msg) {
		return error('Steam networking message could not be allocated')
	}
	return u64(msg)
}

// release_networking_message releases a Steam networking message.
pub fn release_networking_message(message u64) ! {
	if message == 0 {
		return error('Steam networking message handle is invalid')
	}
	_ := steam_networking_utils()!
	func := SteamAPISteamNetworkingMessageReleaseFn(bridge.sym('SteamAPI_SteamNetworkingMessage_t_Release')!)
	func(voidptr(message))
}

// init_relay_network_access starts Steam Datagram Relay initialization.
pub fn init_relay_network_access() ! {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsInitRelayNetworkAccessFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_InitRelayNetworkAccess')!)
	func(utils)
}

// get_relay_network_status returns the Steam Datagram Relay network status.
pub fn get_relay_network_status() !NetworkingRelayStatus {
	utils := steam_networking_utils()!
	mut raw := []u8{len: net_relay_status_size}
	func := SteamAPIISteamNetworkingUtilsGetRelayNetworkStatusFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetRelayNetworkStatus')!)
	availability := func(utils, raw.data)
	return NetworkingRelayStatus{
		availability:            availability
		ping_measurement_active: callback_i32(raw, 4) != 0
		network_config:          callback_i32(raw, 8)
		any_relay:               callback_i32(raw, 12)
		debug_msg:               callback_string(raw, 16, 256)
	}
}

// get_local_ping_location returns the local Steam networking ping location and its age in seconds.
pub fn get_local_ping_location() !NetworkingPingLocation {
	utils := steam_networking_utils()!
	mut raw := []u8{len: net_ping_location_size}
	func := SteamAPIISteamNetworkingUtilsGetLocalPingLocationFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetLocalPingLocation')!)
	age := func(utils, raw.data)
	if age < 0 {
		return error('Steam networking ping location is unavailable')
	}
	mut data := [512]u8{}
	unsafe { vmemcpy(data, raw.data, net_ping_location_size) }
	return NetworkingPingLocation{
		data: data
	}
}

// estimate_ping_time_between_two_locations estimates ping between two Steam networking locations.
pub fn estimate_ping_time_between_two_locations(location1 NetworkingPingLocation, location2 NetworkingPingLocation) !i32 {
	utils := steam_networking_utils()!
	raw1 := pack_networking_ping_location(location1)
	raw2 := pack_networking_ping_location(location2)
	func := SteamAPIISteamNetworkingUtilsEstimatePingTimeBetweenTwoLocationsFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_EstimatePingTimeBetweenTwoLocations')!)
	return func(utils, raw1.data, raw2.data)
}

// estimate_ping_time_from_local_host estimates ping from the local host to a Steam networking location.
pub fn estimate_ping_time_from_local_host(location NetworkingPingLocation) !i32 {
	utils := steam_networking_utils()!
	raw := pack_networking_ping_location(location)
	func := SteamAPIISteamNetworkingUtilsEstimatePingTimeFromLocalHostFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_EstimatePingTimeFromLocalHost')!)
	return func(utils, raw.data)
}

// convert_ping_location_to_string formats a Steam networking ping location as a string.
pub fn convert_ping_location_to_string(location NetworkingPingLocation) !string {
	utils := steam_networking_utils()!
	raw := pack_networking_ping_location(location)
	mut buffer := []u8{len: net_ping_location_string_len}
	func := SteamAPIISteamNetworkingUtilsConvertPingLocationToStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_ConvertPingLocationToString')!)
	func(utils, raw.data, &char(buffer.data), buffer.len)
	return native_cstring(&char(buffer.data))
}

// parse_ping_location_string parses a Steam networking ping location string.
pub fn parse_ping_location_string(value string) !NetworkingPingLocation {
	utils := steam_networking_utils()!
	mut raw := []u8{len: net_ping_location_size}
	func := SteamAPIISteamNetworkingUtilsParsePingLocationStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_ParsePingLocationString')!)
	if !func(utils, value.str, raw.data) {
		return error('Steam networking ping location string is invalid')
	}
	mut data := [512]u8{}
	unsafe { vmemcpy(data, raw.data, net_ping_location_size) }
	return NetworkingPingLocation{
		data: data
	}
}

// check_ping_data_up_to_date reports whether Steam networking ping data is recent enough.
pub fn check_ping_data_up_to_date(max_age_seconds f32) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsCheckPingDataUpToDateFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_CheckPingDataUpToDate')!)
	return func(utils, max_age_seconds)
}

// get_ping_to_data_center returns the relayed ping to a Steam data center.
pub fn get_ping_to_data_center(pop_id u32) !i32 {
	utils := steam_networking_utils()!
	mut via := u32(0)
	func := SteamAPIISteamNetworkingUtilsGetPingToDataCenterFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetPingToDataCenter')!)
	return func(utils, pop_id, &via)
}

// get_direct_ping_to_pop returns the direct ping to a Steam data center.
pub fn get_direct_ping_to_pop(pop_id u32) !i32 {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsGetDirectPingToPOPFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetDirectPingToPOP')!)
	return func(utils, pop_id)
}

// get_networking_pop_count returns the number of Steam networking points of presence.
pub fn get_networking_pop_count() !i32 {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsGetPOPCountFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetPOPCount')!)
	return func(utils)
}

// get_networking_pop_list returns the Steam networking point of presence IDs.
pub fn get_networking_pop_list() ![]u32 {
	count := get_networking_pop_count()!
	if count <= 0 {
		return []u32{}
	}
	utils := steam_networking_utils()!
	mut ids := []u32{len: int(count)}
	func := SteamAPIISteamNetworkingUtilsGetPOPListFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetPOPList')!)
	written := func(utils, &u32(ids.data), count)
	return ids[..int(written)].clone()
}

// get_networking_local_timestamp returns the local Steam networking timestamp in microseconds.
pub fn get_networking_local_timestamp() !i64 {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsGetLocalTimestampFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetLocalTimestamp')!)
	return func(utils)
}

// set_networking_debug_output_function sets the native Steam networking debug output callback.
pub fn set_networking_debug_output_function(detail_level i32, callback voidptr) ! {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetDebugOutputFunctionFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetDebugOutputFunction')!)
	func(utils, detail_level, callback)
}

// is_fake_ipv4 reports whether an IPv4 address is in the FakeIP range.
pub fn is_fake_ipv4(ip u32) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsIsFakeIPv4Fn(bridge.sym('SteamAPI_ISteamNetworkingUtils_IsFakeIPv4')!)
	return func(utils, ip)
}

// get_ipv4_fake_ip_type classifies an IPv4 address as a FakeIP type.
pub fn get_ipv4_fake_ip_type(ip u32) !i32 {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsGetIPv4FakeIPTypeFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetIPv4FakeIPType')!)
	return func(utils, ip)
}

// get_real_identity_for_fake_ip returns the real identity behind a FakeIP address.
pub fn get_real_identity_for_fake_ip(addr NetworkingIPAddr) !NetworkingIdentity {
	utils := steam_networking_utils()!
	raw_addr := pack_networking_ip_addr(addr)
	mut raw_identity := []u8{len: net_identity_size}
	func := SteamAPIISteamNetworkingUtilsGetRealIdentityForFakeIPFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetRealIdentityForFakeIP')!)
	result := func(utils, raw_addr.data, raw_identity.data)
	if result != 1 {
		return error('Steam FakeIP identity is unavailable: ${result}')
	}
	return parse_networking_identity(raw_identity, 0)
}

// set_global_networking_config_int32 sets a global integer networking config value.
pub fn set_global_networking_config_int32(value i32, data i32) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetGlobalConfigValueInt32Fn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValueInt32')!)
	return func(utils, value, data)
}

// set_global_networking_config_float sets a global float networking config value.
pub fn set_global_networking_config_float(value i32, data f32) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetGlobalConfigValueFloatFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValueFloat')!)
	return func(utils, value, data)
}

// set_global_networking_config_string sets a global string networking config value.
pub fn set_global_networking_config_string(value i32, data string) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetGlobalConfigValueStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValueString')!)
	return func(utils, value, data.str)
}

// set_global_networking_config_ptr sets a global pointer networking config value.
pub fn set_global_networking_config_ptr(value i32, data voidptr) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetGlobalConfigValuePtrFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValuePtr')!)
	return func(utils, value, data)
}

// set_connection_networking_config_int32 sets an integer config value on a connection.
pub fn set_connection_networking_config_int32(connection u32, value i32, data i32) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetConnectionConfigValueInt32Fn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetConnectionConfigValueInt32')!)
	return func(utils, connection, value, data)
}

// set_connection_networking_config_float sets a float config value on a connection.
pub fn set_connection_networking_config_float(connection u32, value i32, data f32) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetConnectionConfigValueFloatFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetConnectionConfigValueFloat')!)
	return func(utils, connection, value, data)
}

// set_connection_networking_config_string sets a string config value on a connection.
pub fn set_connection_networking_config_string(connection u32, value i32, data string) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetConnectionConfigValueStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetConnectionConfigValueString')!)
	return func(utils, connection, value, data.str)
}

// set_global_callback_connection_status_changed sets the native connection status callback.
pub fn set_global_callback_connection_status_changed(callback voidptr) !bool {
	return set_networking_global_callback('SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_SteamNetConnectionStatusChanged',
		callback)
}

// set_global_callback_authentication_status_changed sets the native authentication status callback.
pub fn set_global_callback_authentication_status_changed(callback voidptr) !bool {
	return set_networking_global_callback('SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_SteamNetAuthenticationStatusChanged',
		callback)
}

// set_global_callback_relay_network_status_changed sets the native relay network status callback.
pub fn set_global_callback_relay_network_status_changed(callback voidptr) !bool {
	return set_networking_global_callback('SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_SteamRelayNetworkStatusChanged',
		callback)
}

// set_global_callback_fake_ip_result sets the native FakeIP result callback.
pub fn set_global_callback_fake_ip_result(callback voidptr) !bool {
	return set_networking_global_callback('SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_FakeIPResult',
		callback)
}

// set_global_callback_messages_session_request sets the native messages session request callback.
pub fn set_global_callback_messages_session_request(callback voidptr) !bool {
	return set_networking_global_callback('SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_MessagesSessionRequest',
		callback)
}

// set_global_callback_messages_session_failed sets the native messages session failed callback.
pub fn set_global_callback_messages_session_failed(callback voidptr) !bool {
	return set_networking_global_callback('SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_MessagesSessionFailed',
		callback)
}

// set_networking_config_value sets a networking config value for a scope object.
pub fn set_networking_config_value(value i32, scope i32, scope_obj i64, data_type i32, data voidptr) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetConfigValueFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetConfigValue')!)
	return func(utils, value, scope, scope_obj, data_type, data)
}

// set_networking_config_value_struct sets a networking config value from a config struct.
pub fn set_networking_config_value_struct(option NetworkingConfigValue, scope i32, scope_obj i64) !bool {
	utils := steam_networking_utils()!
	keep, raw := pack_networking_config_values([option])
	_ = keep
	func := SteamAPIISteamNetworkingUtilsSetConfigValueStructFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SetConfigValueStruct')!)
	return func(utils, raw.data, scope, scope_obj)
}

// get_networking_config_value reads a networking config value for a scope object.
pub fn get_networking_config_value(value i32, scope i32, scope_obj i64) !NetworkingConfigResult {
	utils := steam_networking_utils()!
	mut data_type := i32(0)
	mut size := u64(256)
	mut buffer := []u8{len: int(size)}
	func := SteamAPIISteamNetworkingUtilsGetConfigValueFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetConfigValue')!)
	mut result := func(utils, value, scope, scope_obj, &data_type, buffer.data, &size)
	if result == net_get_config_buffer_too_small && size > 0 {
		buffer = []u8{len: int(size)}
		result = func(utils, value, scope, scope_obj, &data_type, buffer.data, &size)
	}
	return NetworkingConfigResult{
		result:    result
		data_type: data_type
		data:      buffer[..int(size)].clone()
	}
}

// get_networking_config_value_info returns the name of a networking config value.
pub fn get_networking_config_value_info(value i32) !string {
	utils := steam_networking_utils()!
	mut data_type := i32(0)
	mut scope := i32(0)
	func := SteamAPIISteamNetworkingUtilsGetConfigValueInfoFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_GetConfigValueInfo')!)
	name := func(utils, value, &data_type, &scope)
	return native_string(name, 'Steam networking config value is unavailable')
}

// iterate_generic_editable_config_values returns the next editable networking config value.
pub fn iterate_generic_editable_config_values(current i32, enumerate_dev_vars bool) !i32 {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsIterateGenericEditableConfigValuesFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_IterateGenericEditableConfigValues')!)
	return func(utils, current, enumerate_dev_vars)
}

// networking_utils_ip_addr_to_string formats an address using ISteamNetworkingUtils.
pub fn networking_utils_ip_addr_to_string(addr NetworkingIPAddr, with_port bool) !string {
	utils := steam_networking_utils()!
	raw := pack_networking_ip_addr(addr)
	mut buffer := []u8{len: net_ip_string_len}
	func := SteamAPIISteamNetworkingUtilsIPAddrToStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SteamNetworkingIPAddr_ToString')!)
	func(utils, raw.data, &char(buffer.data), u32(buffer.len), with_port)
	return native_cstring(&char(buffer.data))
}

// networking_utils_ip_addr_parse_string parses an address using ISteamNetworkingUtils.
pub fn networking_utils_ip_addr_parse_string(value string) !NetworkingIPAddr {
	utils := steam_networking_utils()!
	mut raw := []u8{len: net_ip_addr_size}
	func := SteamAPIISteamNetworkingUtilsIPAddrParseStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SteamNetworkingIPAddr_ParseString')!)
	if !func(utils, raw.data, value.str) {
		return error('Steam networking address string is invalid')
	}
	return parse_networking_ip_addr(raw, 0)
}

// networking_utils_ip_addr_fake_ip_type classifies an address using ISteamNetworkingUtils.
pub fn networking_utils_ip_addr_fake_ip_type(addr NetworkingIPAddr) !i32 {
	utils := steam_networking_utils()!
	raw := pack_networking_ip_addr(addr)
	func := SteamAPIISteamNetworkingUtilsIPAddrGetFakeIPTypeFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SteamNetworkingIPAddr_GetFakeIPType')!)
	return func(utils, raw.data)
}

// networking_utils_identity_to_string formats an identity using ISteamNetworkingUtils.
pub fn networking_utils_identity_to_string(identity NetworkingIdentity) !string {
	utils := steam_networking_utils()!
	raw := pack_networking_identity(identity)
	mut buffer := []u8{len: net_identity_string_len}
	func := SteamAPIISteamNetworkingUtilsIdentityToStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SteamNetworkingIdentity_ToString')!)
	func(utils, raw.data, &char(buffer.data), u32(buffer.len))
	return native_cstring(&char(buffer.data))
}

// networking_utils_identity_parse_string parses an identity using ISteamNetworkingUtils.
pub fn networking_utils_identity_parse_string(value string) !NetworkingIdentity {
	utils := steam_networking_utils()!
	mut raw := []u8{len: net_identity_size}
	func := SteamAPIISteamNetworkingUtilsIdentityParseStringFn(bridge.sym('SteamAPI_ISteamNetworkingUtils_SteamNetworkingIdentity_ParseString')!)
	if !func(utils, raw.data, value.str) {
		return error('Steam networking identity string is invalid')
	}
	return parse_networking_identity(raw, 0)
}

fn steam_networking_utils() !voidptr {
	func := SteamAPISteamNetworkingUtilsFn(bridge.sym('SteamAPI_SteamNetworkingUtils_SteamAPI_v004')!)
	utils := func()
	if isnil(utils) {
		return error('Steam is not initialized')
	}
	return utils
}

fn set_networking_global_callback(symbol string, callback voidptr) !bool {
	utils := steam_networking_utils()!
	func := SteamAPIISteamNetworkingUtilsSetGlobalCallbackFn(bridge.sym(symbol)!)
	return func(utils, callback)
}

fn pack_networking_ping_location(location NetworkingPingLocation) []u8 {
	mut raw := []u8{len: net_ping_location_size}
	unsafe { vmemcpy(raw.data, location.data, net_ping_location_size) }
	return raw
}
