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

fn test_networking_messages_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := send_message_to_user(NetworkingIdentity{}, [u8(1)], net_send_reliable, 0) {
		assert false, 'send_message_to_user should fail before initialize'
	}
	if _ := receive_messages_on_channel(0, 1) {
		assert false, 'receive_messages_on_channel should fail before initialize'
	}
	if _ := accept_session_with_user(NetworkingIdentity{}) {
		assert false, 'accept_session_with_user should fail before initialize'
	}
	if _ := close_session_with_user(NetworkingIdentity{}) {
		assert false, 'close_session_with_user should fail before initialize'
	}
	if _ := close_channel_with_user(NetworkingIdentity{}, 0) {
		assert false, 'close_channel_with_user should fail before initialize'
	}
	if _ := get_session_connection_info(NetworkingIdentity{}) {
		assert false, 'get_session_connection_info should fail before initialize'
	}
}

fn test_networking_messages_session_request_parses_payload() {
	mut data := []u8{len: 136}
	unsafe {
		*(&i32(data.data)) = net_identity_steam_id
	}
	callback := Callback{
		id:   callback_networking_messages_session_request
		data: data
	}
	parsed := callback.networking_messages_session_request() or {
		assert false, 'networking_messages_session_request should parse a 136-byte payload'
		return
	}
	assert parsed.identity_remote.identity_type == net_identity_steam_id
}
