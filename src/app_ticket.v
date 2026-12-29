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

// steam_app_ticket_interface_version is the ISteamAppTicket interface version.
pub const steam_app_ticket_interface_version = 'STEAMAPPTICKET_INTERFACE_VERSION001'

// AppOwnershipTicket is a signed Steam app ownership ticket and the offsets of its fields.
pub struct AppOwnershipTicket {
pub:
	data             []u8
	app_id           u32
	steam_id         u64
	app_id_offset    u32
	steam_id_offset  u32
	signature_offset u32
	signature_len    u32
}

const app_ownership_ticket_buffer_len = 4096

type SteamInternalFindOrCreateUserInterfaceFn = fn (i32, &char) voidptr

fn C.steam_app_ticket_get_ownership_data(voidptr, u32, voidptr, u32, &u32, &u32, &u32, &u32) u32

// get_app_ownership_ticket_data returns the signed ownership ticket for the given app.
pub fn get_app_ownership_ticket_data(app_id u32) !AppOwnershipTicket {
	iface := steam_app_ticket()!
	mut data := []u8{len: app_ownership_ticket_buffer_len}
	mut app_id_offset := u32(0)
	mut steam_id_offset := u32(0)
	mut signature_offset := u32(0)
	mut signature_len := u32(0)
	size := C.steam_app_ticket_get_ownership_data(iface, app_id, data.data, app_ownership_ticket_buffer_len,
		&app_id_offset, &steam_id_offset, &signature_offset, &signature_len)
	if size == 0 {
		return error('Steam app ownership ticket is unavailable')
	}
	if size > u32(app_ownership_ticket_buffer_len) {
		data = []u8{len: int(size)}
		written := C.steam_app_ticket_get_ownership_data(iface, app_id, data.data, size,
			&app_id_offset, &steam_id_offset, &signature_offset, &signature_len)
		if written == 0 || written > size {
			return error('Steam app ownership ticket is unavailable')
		}
		return parse_app_ownership_ticket(data[..int(written)].clone(), app_id_offset, steam_id_offset,
			signature_offset, signature_len)
	}
	return parse_app_ownership_ticket(data[..int(size)].clone(), app_id_offset, steam_id_offset,
		signature_offset, signature_len)
}

fn steam_app_ticket() !voidptr {
	if !is_ready() {
		return error('Steam is not initialized')
	}
	user := get_steam_user_handle()!
	func := SteamInternalFindOrCreateUserInterfaceFn(bridge.sym('SteamInternal_FindOrCreateUserInterface')!)
	iface := func(user, steam_app_ticket_interface_version.str)
	if isnil(iface) {
		return error('Steam app ticket interface is unavailable')
	}
	return iface
}

fn parse_app_ownership_ticket(data []u8, app_id_offset u32, steam_id_offset u32, signature_offset u32, signature_len u32) !AppOwnershipTicket {
	if int(app_id_offset) + 4 > data.len || int(steam_id_offset) + 8 > data.len {
		return error('Steam app ownership ticket is invalid')
	}
	if signature_len > 0 && int(signature_offset) + int(signature_len) > data.len {
		return error('Steam app ownership ticket is invalid')
	}
	return AppOwnershipTicket{
		data:             data
		app_id:           callback_u32(data, int(app_id_offset))
		steam_id:         callback_u64(data, int(steam_id_offset))
		app_id_offset:    app_id_offset
		steam_id_offset:  steam_id_offset
		signature_offset: signature_offset
		signature_len:    signature_len
	}
}
