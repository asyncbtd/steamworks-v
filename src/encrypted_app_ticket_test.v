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

fn test_encrypted_app_ticket_rejects_invalid_input() {
	if _ := decrypt_encrypted_app_ticket([]u8{}, []u8{len: encrypted_app_ticket_key_len}) {
		assert false, 'decrypt_encrypted_app_ticket should fail for an empty ticket'
	}
	if _ := decrypt_encrypted_app_ticket([u8(1), 2, 3], [u8(1), 2, 3]) {
		assert false, 'decrypt_encrypted_app_ticket should fail for a short key'
	}
	if _ := is_encrypted_app_ticket_for_app([]u8{}, 480) {
		assert false, 'is_encrypted_app_ticket_for_app should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_issue_time([]u8{}) {
		assert false, 'get_encrypted_app_ticket_issue_time should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_steam_id([]u8{}) {
		assert false, 'get_encrypted_app_ticket_steam_id should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_app_id([]u8{}) {
		assert false, 'get_encrypted_app_ticket_app_id should fail for an empty ticket'
	}
	if _ := encrypted_app_ticket_user_owns_app([]u8{}, 480) {
		assert false, 'encrypted_app_ticket_user_owns_app should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_vac_banned([]u8{}) {
		assert false, 'is_encrypted_app_ticket_vac_banned should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_app_defined_value([]u8{}) {
		assert false, 'get_encrypted_app_ticket_app_defined_value should fail for an empty ticket'
	}
	if _ := get_encrypted_app_ticket_user_data([]u8{}) {
		assert false, 'get_encrypted_app_ticket_user_data should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_signed([]u8{}, [u8(1)]) {
		assert false, 'is_encrypted_app_ticket_signed should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_license_borrowed([]u8{}) {
		assert false, 'is_encrypted_app_ticket_license_borrowed should fail for an empty ticket'
	}
	if _ := is_encrypted_app_ticket_license_temporary([]u8{}) {
		assert false, 'is_encrypted_app_ticket_license_temporary should fail for an empty ticket'
	}
}
