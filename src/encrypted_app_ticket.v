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

// encrypted_app_ticket_key_len is the required symmetric key length for ticket decryption.
pub const encrypted_app_ticket_key_len = 32

const encrypted_app_ticket_decrypt_buffer_len = 4096

type SteamEncryptedAppTicketBDecryptTicketFn = fn (voidptr, u32, voidptr, &u32, voidptr, i32) bool
type SteamEncryptedAppTicketBIsTicketForAppFn = fn (voidptr, u32, u32) bool
type SteamEncryptedAppTicketGetTicketIssueTimeFn = fn (voidptr, u32) u32
type SteamEncryptedAppTicketGetTicketSteamIDFn = fn (voidptr, u32, &u64)
type SteamEncryptedAppTicketGetTicketAppIDFn = fn (voidptr, u32) u32
type SteamEncryptedAppTicketBUserOwnsAppInTicketFn = fn (voidptr, u32, u32) bool
type SteamEncryptedAppTicketBUserIsVacBannedFn = fn (voidptr, u32) bool
type SteamEncryptedAppTicketBGetAppDefinedValueFn = fn (voidptr, u32, &u32) bool
type SteamEncryptedAppTicketGetUserVariableDataFn = fn (voidptr, u32, &u32) voidptr
type SteamEncryptedAppTicketBIsTicketSignedFn = fn (voidptr, u32, voidptr, u32) bool
type SteamEncryptedAppTicketBIsLicenseBorrowedFn = fn (voidptr, u32) bool
type SteamEncryptedAppTicketBIsLicenseTemporaryFn = fn (voidptr, u32) bool

// decrypt_encrypted_app_ticket decrypts an encrypted app ticket with the publisher symmetric key.
pub fn decrypt_encrypted_app_ticket(encrypted []u8, key []u8) ![]u8 {
	if encrypted.len == 0 {
		return error('Steam encrypted app ticket is empty')
	}
	if key.len != encrypted_app_ticket_key_len {
		return error('Steam encrypted app ticket key must be 32 bytes')
	}
	func := SteamEncryptedAppTicketBDecryptTicketFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BDecryptTicket')!)
	mut size := u32(encrypted_app_ticket_decrypt_buffer_len)
	mut data := []u8{len: int(size)}
	if func(encrypted.data, u32(encrypted.len), data.data, &size, key.data, encrypted_app_ticket_key_len) {
		return data[..int(size)].clone()
	}
	if size == 0 || size <= u32(encrypted_app_ticket_decrypt_buffer_len) {
		return error('Steam encrypted app ticket could not be decrypted')
	}
	data = []u8{len: int(size)}
	if !func(encrypted.data, u32(encrypted.len), data.data, &size, key.data, encrypted_app_ticket_key_len) {
		return error('Steam encrypted app ticket could not be decrypted')
	}
	return data[..int(size)].clone()
}

// is_encrypted_app_ticket_for_app reports whether the decrypted ticket belongs to the given app.
pub fn is_encrypted_app_ticket_for_app(ticket []u8, app_id u32) !bool {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketBIsTicketForAppFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BIsTicketForApp')!)
	return func(payload.data, u32(payload.len), app_id)
}

// get_encrypted_app_ticket_issue_time returns the issue time of the decrypted ticket.
pub fn get_encrypted_app_ticket_issue_time(ticket []u8) !u32 {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketGetTicketIssueTimeFn(bridge.encrypted_sym('SteamEncryptedAppTicket_GetTicketIssueTime')!)
	return func(payload.data, u32(payload.len))
}

// get_encrypted_app_ticket_steam_id returns the Steam ID stored in the decrypted ticket.
pub fn get_encrypted_app_ticket_steam_id(ticket []u8) !u64 {
	payload := encrypted_app_ticket_bytes(ticket)!
	mut steam_id := u64(0)
	func := SteamEncryptedAppTicketGetTicketSteamIDFn(bridge.encrypted_sym('SteamEncryptedAppTicket_GetTicketSteamID')!)
	func(payload.data, u32(payload.len), &steam_id)
	if steam_id == 0 {
		return error('Steam encrypted app ticket Steam ID is unavailable')
	}
	return steam_id
}

// get_encrypted_app_ticket_app_id returns the App ID stored in the decrypted ticket.
pub fn get_encrypted_app_ticket_app_id(ticket []u8) !u32 {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketGetTicketAppIDFn(bridge.encrypted_sym('SteamEncryptedAppTicket_GetTicketAppID')!)
	app_id := func(payload.data, u32(payload.len))
	if app_id == 0 {
		return error('Steam encrypted app ticket App ID is unavailable')
	}
	return app_id
}

// encrypted_app_ticket_user_owns_app reports whether the decrypted ticket lists ownership of the given app.
pub fn encrypted_app_ticket_user_owns_app(ticket []u8, app_id u32) !bool {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketBUserOwnsAppInTicketFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BUserOwnsAppInTicket')!)
	return func(payload.data, u32(payload.len), app_id)
}

// is_encrypted_app_ticket_vac_banned reports whether the decrypted ticket marks the user as VAC banned.
pub fn is_encrypted_app_ticket_vac_banned(ticket []u8) !bool {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketBUserIsVacBannedFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BUserIsVacBanned')!)
	return func(payload.data, u32(payload.len))
}

// get_encrypted_app_ticket_app_defined_value returns the application-defined value from the decrypted ticket.
pub fn get_encrypted_app_ticket_app_defined_value(ticket []u8) !u32 {
	payload := encrypted_app_ticket_bytes(ticket)!
	mut value := u32(0)
	func := SteamEncryptedAppTicketBGetAppDefinedValueFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BGetAppDefinedValue')!)
	if !func(payload.data, u32(payload.len), &value) {
		return error('Steam encrypted app ticket application value is unavailable')
	}
	return value
}

// get_encrypted_app_ticket_user_data returns the user variable data from the decrypted ticket.
pub fn get_encrypted_app_ticket_user_data(ticket []u8) ![]u8 {
	payload := encrypted_app_ticket_bytes(ticket)!
	mut size := u32(0)
	func := SteamEncryptedAppTicketGetUserVariableDataFn(bridge.encrypted_sym('SteamEncryptedAppTicket_GetUserVariableData')!)
	ptr := func(payload.data, u32(payload.len), &size)
	if isnil(ptr) || size == 0 {
		return error('Steam encrypted app ticket user data is unavailable')
	}
	mut data := []u8{len: int(size)}
	unsafe {
		vmemcpy(data.data, ptr, int(size))
	}
	return data
}

// is_encrypted_app_ticket_signed reports whether the decrypted ticket is signed with the given RSA key.
pub fn is_encrypted_app_ticket_signed(ticket []u8, rsa_key []u8) !bool {
	payload := encrypted_app_ticket_bytes(ticket)!
	if rsa_key.len == 0 {
		return error('Steam encrypted app ticket RSA key is empty')
	}
	func := SteamEncryptedAppTicketBIsTicketSignedFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BIsTicketSigned')!)
	return func(payload.data, u32(payload.len), rsa_key.data, u32(rsa_key.len))
}

// is_encrypted_app_ticket_license_borrowed reports whether the decrypted ticket is a borrowed license.
pub fn is_encrypted_app_ticket_license_borrowed(ticket []u8) !bool {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketBIsLicenseBorrowedFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BIsLicenseBorrowed')!)
	return func(payload.data, u32(payload.len))
}

// is_encrypted_app_ticket_license_temporary reports whether the decrypted ticket is a temporary license.
pub fn is_encrypted_app_ticket_license_temporary(ticket []u8) !bool {
	payload := encrypted_app_ticket_bytes(ticket)!
	func := SteamEncryptedAppTicketBIsLicenseTemporaryFn(bridge.encrypted_sym('SteamEncryptedAppTicket_BIsLicenseTemporary')!)
	return func(payload.data, u32(payload.len))
}

fn encrypted_app_ticket_bytes(ticket []u8) ![]u8 {
	if ticket.len == 0 {
		return error('Steam encrypted app ticket is empty')
	}
	return ticket
}
