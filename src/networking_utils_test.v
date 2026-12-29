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

fn test_networking_utils_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := allocate_networking_message(8) {
		assert false, 'allocate_networking_message should fail before initialize'
	}
	if _ := release_networking_message(1) {
		assert false, 'release_networking_message should fail before initialize'
	}
	if _ := init_relay_network_access() {
		assert false, 'init_relay_network_access should fail before initialize'
	}
	if _ := get_relay_network_status() {
		assert false, 'get_relay_network_status should fail before initialize'
	}
	if _ := get_local_ping_location() {
		assert false, 'get_local_ping_location should fail before initialize'
	}
	if _ := estimate_ping_time_between_two_locations(NetworkingPingLocation{}, NetworkingPingLocation{}) {
		assert false, 'estimate_ping_time_between_two_locations should fail before initialize'
	}
	if _ := estimate_ping_time_from_local_host(NetworkingPingLocation{}) {
		assert false, 'estimate_ping_time_from_local_host should fail before initialize'
	}
	if _ := convert_ping_location_to_string(NetworkingPingLocation{}) {
		assert false, 'convert_ping_location_to_string should fail before initialize'
	}
	if _ := parse_ping_location_string('x') {
		assert false, 'parse_ping_location_string should fail before initialize'
	}
	if _ := check_ping_data_up_to_date(1) {
		assert false, 'check_ping_data_up_to_date should fail before initialize'
	}
	if _ := get_ping_to_data_center(0) {
		assert false, 'get_ping_to_data_center should fail before initialize'
	}
	if _ := get_direct_ping_to_pop(0) {
		assert false, 'get_direct_ping_to_pop should fail before initialize'
	}
	if _ := get_networking_pop_count() {
		assert false, 'get_networking_pop_count should fail before initialize'
	}
	if _ := get_networking_pop_list() {
		assert false, 'get_networking_pop_list should fail before initialize'
	}
	if _ := get_networking_local_timestamp() {
		assert false, 'get_networking_local_timestamp should fail before initialize'
	}
	if _ := set_networking_debug_output_function(net_debug_output_warning, unsafe { nil }) {
		assert false, 'set_networking_debug_output_function should fail before initialize'
	}
	if _ := is_fake_ipv4(0) {
		assert false, 'is_fake_ipv4 should fail before initialize'
	}
	if _ := get_ipv4_fake_ip_type(0) {
		assert false, 'get_ipv4_fake_ip_type should fail before initialize'
	}
	if _ := get_real_identity_for_fake_ip(NetworkingIPAddr{}) {
		assert false, 'get_real_identity_for_fake_ip should fail before initialize'
	}
	if _ := set_global_networking_config_int32(net_config_timeout_initial, 1000) {
		assert false, 'set_global_networking_config_int32 should fail before initialize'
	}
	if _ := set_global_networking_config_float(net_config_timeout_initial, 1) {
		assert false, 'set_global_networking_config_float should fail before initialize'
	}
	if _ := set_global_networking_config_string(net_config_timeout_initial, '1') {
		assert false, 'set_global_networking_config_string should fail before initialize'
	}
	if _ := set_global_networking_config_ptr(net_config_callback_connection_status_changed, unsafe { nil }) {
		assert false, 'set_global_networking_config_ptr should fail before initialize'
	}
	if _ := set_connection_networking_config_int32(0, net_config_timeout_initial, 1000) {
		assert false, 'set_connection_networking_config_int32 should fail before initialize'
	}
	if _ := set_connection_networking_config_float(0, net_config_timeout_initial, 1) {
		assert false, 'set_connection_networking_config_float should fail before initialize'
	}
	if _ := set_connection_networking_config_string(0, net_config_timeout_initial, '1') {
		assert false, 'set_connection_networking_config_string should fail before initialize'
	}
	if _ := set_global_callback_connection_status_changed(unsafe { nil }) {
		assert false, 'set_global_callback_connection_status_changed should fail before initialize'
	}
	if _ := set_global_callback_authentication_status_changed(unsafe { nil }) {
		assert false, 'set_global_callback_authentication_status_changed should fail before initialize'
	}
	if _ := set_global_callback_relay_network_status_changed(unsafe { nil }) {
		assert false, 'set_global_callback_relay_network_status_changed should fail before initialize'
	}
	if _ := set_global_callback_fake_ip_result(unsafe { nil }) {
		assert false, 'set_global_callback_fake_ip_result should fail before initialize'
	}
	if _ := set_global_callback_messages_session_request(unsafe { nil }) {
		assert false, 'set_global_callback_messages_session_request should fail before initialize'
	}
	if _ := set_global_callback_messages_session_failed(unsafe { nil }) {
		assert false, 'set_global_callback_messages_session_failed should fail before initialize'
	}
	if _ := set_networking_config_value(net_config_timeout_initial, net_config_scope_global, 0,
		net_config_int32, unsafe { nil }) {
		assert false, 'set_networking_config_value should fail before initialize'
	}
	if _ := set_networking_config_value_struct(NetworkingConfigValue{}, net_config_scope_global,
		0) {
		assert false, 'set_networking_config_value_struct should fail before initialize'
	}
	if _ := get_networking_config_value(net_config_timeout_initial, net_config_scope_global, 0) {
		assert false, 'get_networking_config_value should fail before initialize'
	}
	if _ := get_networking_config_value_info(net_config_timeout_initial) {
		assert false, 'get_networking_config_value_info should fail before initialize'
	}
	if _ := iterate_generic_editable_config_values(0, false) {
		assert false, 'iterate_generic_editable_config_values should fail before initialize'
	}
	if _ := networking_utils_ip_addr_to_string(NetworkingIPAddr{}, true) {
		assert false, 'networking_utils_ip_addr_to_string should fail before initialize'
	}
	if _ := networking_utils_ip_addr_parse_string('127.0.0.1:1') {
		assert false, 'networking_utils_ip_addr_parse_string should fail before initialize'
	}
	if _ := networking_utils_ip_addr_fake_ip_type(NetworkingIPAddr{}) {
		assert false, 'networking_utils_ip_addr_fake_ip_type should fail before initialize'
	}
	if _ := networking_utils_identity_to_string(NetworkingIdentity{}) {
		assert false, 'networking_utils_identity_to_string should fail before initialize'
	}
	if _ := networking_utils_identity_parse_string('steamid:1') {
		assert false, 'networking_utils_identity_parse_string should fail before initialize'
	}
}

fn test_networking_relay_network_status_parses_payload() {
	mut data := []u8{len: 272}
	unsafe {
		*(&i32(data.data)) = net_availability_current
		*(&i32(u64(data.data) + 4)) = 1
		data[16] = `o`
		data[17] = `k`
	}
	callback := Callback{
		id:   callback_networking_relay_network_status
		data: data
	}
	parsed := callback.networking_relay_network_status() or {
		assert false, 'networking_relay_network_status should parse a 272-byte payload'
		return
	}
	assert parsed.availability == net_availability_current
	assert parsed.ping_measurement_active
	assert parsed.debug_msg == 'ok'
}
