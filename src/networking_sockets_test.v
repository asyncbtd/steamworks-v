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

fn test_networking_sockets_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := create_listen_socket_ip(NetworkingIPAddr{}, []NetworkingConfigValue{}) {
		assert false, 'create_listen_socket_ip should fail before initialize'
	}
	if _ := connect_by_ip_address(NetworkingIPAddr{}, []NetworkingConfigValue{}) {
		assert false, 'connect_by_ip_address should fail before initialize'
	}
	if _ := create_listen_socket_p2p(0, []NetworkingConfigValue{}) {
		assert false, 'create_listen_socket_p2p should fail before initialize'
	}
	if _ := connect_p2p(NetworkingIdentity{}, 0, []NetworkingConfigValue{}) {
		assert false, 'connect_p2p should fail before initialize'
	}
	if _ := accept_net_connection(0) {
		assert false, 'accept_net_connection should fail before initialize'
	}
	if _ := close_net_connection(0, net_connection_end_app_generic, '', false) {
		assert false, 'close_net_connection should fail before initialize'
	}
	if _ := close_listen_socket(0) {
		assert false, 'close_listen_socket should fail before initialize'
	}
	if _ := set_connection_user_data(0, 0) {
		assert false, 'set_connection_user_data should fail before initialize'
	}
	if _ := get_connection_user_data(0) {
		assert false, 'get_connection_user_data should fail before initialize'
	}
	if _ := set_connection_name(0, 'name') {
		assert false, 'set_connection_name should fail before initialize'
	}
	if _ := get_connection_name(0) {
		assert false, 'get_connection_name should fail before initialize'
	}
	if _ := send_message_to_connection(0, [u8(1)], net_send_reliable) {
		assert false, 'send_message_to_connection should fail before initialize'
	}
	if _ := send_networking_messages([u64(1)], false) {
		assert false, 'send_networking_messages should fail before initialize'
	}
	if _ := flush_messages_on_connection(0) {
		assert false, 'flush_messages_on_connection should fail before initialize'
	}
	if _ := receive_messages_on_connection(0, 1) {
		assert false, 'receive_messages_on_connection should fail before initialize'
	}
	if _ := get_connection_info(0) {
		assert false, 'get_connection_info should fail before initialize'
	}
	if _ := get_connection_real_time_status(0, 0) {
		assert false, 'get_connection_real_time_status should fail before initialize'
	}
	if _ := get_connection_lane_status(0, 1) {
		assert false, 'get_connection_lane_status should fail before initialize'
	}
	if _ := get_detailed_connection_status(0) {
		assert false, 'get_detailed_connection_status should fail before initialize'
	}
	if _ := get_listen_socket_address(0) {
		assert false, 'get_listen_socket_address should fail before initialize'
	}
	if _ := create_socket_pair(false) {
		assert false, 'create_socket_pair should fail before initialize'
	}
	if _ := configure_connection_lanes(0, [0], [u16(1)]) {
		assert false, 'configure_connection_lanes should fail before initialize'
	}
	if _ := get_networking_identity() {
		assert false, 'get_networking_identity should fail before initialize'
	}
	if _ := init_networking_authentication() {
		assert false, 'init_networking_authentication should fail before initialize'
	}
	if _ := get_networking_authentication_status() {
		assert false, 'get_networking_authentication_status should fail before initialize'
	}
	if _ := create_poll_group() {
		assert false, 'create_poll_group should fail before initialize'
	}
	if _ := destroy_poll_group(0) {
		assert false, 'destroy_poll_group should fail before initialize'
	}
	if _ := set_connection_poll_group(0, 0) {
		assert false, 'set_connection_poll_group should fail before initialize'
	}
	if _ := receive_messages_on_poll_group(0, 1) {
		assert false, 'receive_messages_on_poll_group should fail before initialize'
	}
	if _ := received_relay_auth_ticket([u8(1)]) {
		assert false, 'received_relay_auth_ticket should fail before initialize'
	}
	if _ := find_relay_auth_ticket_for_server(NetworkingIdentity{}, 0) {
		assert false, 'find_relay_auth_ticket_for_server should fail before initialize'
	}
	if _ := connect_to_hosted_dedicated_server(NetworkingIdentity{}, 0, []NetworkingConfigValue{}) {
		assert false, 'connect_to_hosted_dedicated_server should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_port() {
		assert false, 'get_hosted_dedicated_server_port should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_pop_id() {
		assert false, 'get_hosted_dedicated_server_pop_id should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_address() {
		assert false, 'get_hosted_dedicated_server_address should fail before initialize'
	}
	if _ := get_hosted_dedicated_server_pop_id_from_address() {
		assert false, 'get_hosted_dedicated_server_pop_id_from_address should fail before initialize'
	}
	if _ := create_hosted_dedicated_server_listen_socket(0, []NetworkingConfigValue{}) {
		assert false, 'create_hosted_dedicated_server_listen_socket should fail before initialize'
	}
	if _ := get_game_coordinator_server_login([]u8{}) {
		assert false, 'get_game_coordinator_server_login should fail before initialize'
	}
	if _ := connect_p2p_custom_signaling(unsafe { nil }, NetworkingIdentity{}, 0, []NetworkingConfigValue{}) {
		assert false, 'connect_p2p_custom_signaling should fail before initialize'
	}
	if _ := received_p2p_custom_signal([u8(1)], unsafe { nil }) {
		assert false, 'received_p2p_custom_signal should fail before initialize'
	}
	if _ := get_networking_certificate_request() {
		assert false, 'get_networking_certificate_request should fail before initialize'
	}
	if _ := set_networking_certificate([u8(1)]) {
		assert false, 'set_networking_certificate should fail before initialize'
	}
	if _ := reset_networking_identity(NetworkingIdentity{}) {
		assert false, 'reset_networking_identity should fail before initialize'
	}
	if _ := reset_networking_identity_default() {
		assert false, 'reset_networking_identity_default should fail before initialize'
	}
	if _ := run_networking_sockets_callbacks() {
		assert false, 'run_networking_sockets_callbacks should fail before initialize'
	}
	if _ := begin_async_request_fake_ip(1) {
		assert false, 'begin_async_request_fake_ip should fail before initialize'
	}
	if _ := get_fake_ip(0) {
		assert false, 'get_fake_ip should fail before initialize'
	}
	if _ := create_listen_socket_p2p_fake_ip(0, []NetworkingConfigValue{}) {
		assert false, 'create_listen_socket_p2p_fake_ip should fail before initialize'
	}
	if _ := get_remote_fake_ip_for_connection(0) {
		assert false, 'get_remote_fake_ip_for_connection should fail before initialize'
	}
	if _ := create_fake_udp_port(-1) {
		assert false, 'create_fake_udp_port should fail before initialize'
	}
}

fn test_net_connection_status_changed_parses_payload() {
	mut data := []u8{len: 704}
	connection := u32(7)
	old_state := i32(1)
	unsafe {
		*(&u32(data.data)) = connection
		*(&i32(u64(data.data) + 4)) = net_identity_steam_id
		*(&i32(u64(data.data) + 180)) = net_connection_state_connected
		*(&i32(u64(data.data) + 700)) = old_state
	}
	callback := Callback{
		id:   callback_net_connection_status_changed
		data: data
	}
	parsed := callback.net_connection_status_changed() or {
		assert false, 'net_connection_status_changed should parse a 704-byte payload'
		return
	}
	assert parsed.connection == connection
	assert parsed.info.identity_remote.identity_type == net_identity_steam_id
	assert parsed.info.state == net_connection_state_connected
	assert parsed.old_state == old_state
}
