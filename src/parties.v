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

// party_beacon_invalid is the invalid party beacon handle.
pub const party_beacon_invalid = u64(0)
// party_beacon_location_invalid is an invalid party beacon location type.
pub const party_beacon_location_invalid = 0
// party_beacon_location_chat_group is a chat group party beacon location.
pub const party_beacon_location_chat_group = 1
// party_beacon_location_data_invalid is invalid party beacon location data.
pub const party_beacon_location_data_invalid = 0
// party_beacon_location_data_name is the party beacon location name.
pub const party_beacon_location_data_name = 1
// party_beacon_location_data_icon_small is the small party beacon location icon URL.
pub const party_beacon_location_data_icon_small = 2
// party_beacon_location_data_icon_medium is the medium party beacon location icon URL.
pub const party_beacon_location_data_icon_medium = 3
// party_beacon_location_data_icon_large is the large party beacon location icon URL.
pub const party_beacon_location_data_icon_large = 4

// PartyBeaconLocation is a Steam party beacon location.
pub struct PartyBeaconLocation {
pub:
	kind        i32
	location_id u64
}

// PartyBeaconDetails is the owner, location, and metadata of a party beacon.
pub struct PartyBeaconDetails {
pub:
	owner    u64
	location PartyBeaconLocation
	metadata string
}

const party_beacon_location_size = 12
const party_beacon_metadata_len = 1024
const party_beacon_location_data_len = 1024

type SteamAPISteamPartiesFn = fn () voidptr
type SteamAPIISteamPartiesGetNumActiveBeaconsFn = fn (voidptr) u32
type SteamAPIISteamPartiesGetBeaconByIndexFn = fn (voidptr, u32) u64
type SteamAPIISteamPartiesGetBeaconDetailsFn = fn (voidptr, u64, &u64, voidptr, &char, i32) bool
type SteamAPIISteamPartiesJoinPartyFn = fn (voidptr, u64) u64
type SteamAPIISteamPartiesGetNumAvailableBeaconLocationsFn = fn (voidptr, &u32) bool
type SteamAPIISteamPartiesGetAvailableBeaconLocationsFn = fn (voidptr, voidptr, u32) bool
type SteamAPIISteamPartiesCreateBeaconFn = fn (voidptr, u32, voidptr, &char, &char) u64
type SteamAPIISteamPartiesOnReservationCompletedFn = fn (voidptr, u64, u64)
type SteamAPIISteamPartiesCancelReservationFn = fn (voidptr, u64, u64)
type SteamAPIISteamPartiesChangeNumOpenSlotsFn = fn (voidptr, u64, u32) u64
type SteamAPIISteamPartiesDestroyBeaconFn = fn (voidptr, u64) bool
type SteamAPIISteamPartiesGetBeaconLocationDataSysVFn = fn (voidptr, i64, &char, i64, i64, i64, u64, u64) bool
type SteamAPIISteamPartiesGetBeaconLocationDataArm64Fn = fn (voidptr, u64, u64, i32, &char, i32) bool

// get_active_party_beacon_count returns the number of active party beacons.
pub fn get_active_party_beacon_count() !u32 {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesGetNumActiveBeaconsFn(bridge.sym('SteamAPI_ISteamParties_GetNumActiveBeacons')!)
	return func(parties)
}

// get_party_beacon_by_index returns the party beacon handle at the given index.
pub fn get_party_beacon_by_index(index u32) !u64 {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesGetBeaconByIndexFn(bridge.sym('SteamAPI_ISteamParties_GetBeaconByIndex')!)
	beacon := func(parties, index)
	if beacon == party_beacon_invalid {
		return error('Steam party beacon ${index} is unavailable')
	}
	return beacon
}

// get_party_beacon_details returns the owner, location, and metadata of a party beacon.
pub fn get_party_beacon_details(beacon u64) !PartyBeaconDetails {
	parties := steam_parties()!
	mut owner := u64(0)
	mut location := []u8{len: party_beacon_location_size}
	mut metadata := []u8{len: party_beacon_metadata_len}
	func := SteamAPIISteamPartiesGetBeaconDetailsFn(bridge.sym('SteamAPI_ISteamParties_GetBeaconDetails')!)
	if !func(parties, beacon, &owner, location.data, &char(metadata.data), i32(metadata.len)) {
		return error('Steam party beacon details are unavailable')
	}
	return PartyBeaconDetails{
		owner:    owner
		location: parse_party_beacon_location(location, 0)
		metadata: native_cstring(&char(metadata.data))
	}
}

// join_party reserves a slot on the given party beacon.
pub fn join_party(beacon u64) !u64 {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesJoinPartyFn(bridge.sym('SteamAPI_ISteamParties_JoinParty')!)
	call := func(parties, beacon)
	if call == 0 {
		return error('Steam party could not be joined')
	}
	return call
}

// get_available_party_beacon_locations returns the locations that can host a party beacon.
pub fn get_available_party_beacon_locations() ![]PartyBeaconLocation {
	count := get_available_party_beacon_location_count()!
	if count == 0 {
		return []PartyBeaconLocation{}
	}
	parties := steam_parties()!
	mut raw := []u8{len: int(count) * party_beacon_location_size}
	func := SteamAPIISteamPartiesGetAvailableBeaconLocationsFn(bridge.sym('SteamAPI_ISteamParties_GetAvailableBeaconLocations')!)
	if !func(parties, raw.data, count) {
		return error('Steam party beacon locations are unavailable')
	}
	mut locations := []PartyBeaconLocation{cap: int(count)}
	for i in 0 .. int(count) {
		locations << parse_party_beacon_location(raw, i * party_beacon_location_size)
	}
	return locations
}

// create_party_beacon creates a party beacon at the given location.
pub fn create_party_beacon(open_slots u32, location PartyBeaconLocation, connect_string string, metadata string) !u64 {
	parties := steam_parties()!
	raw := pack_party_beacon_location(location)
	func := SteamAPIISteamPartiesCreateBeaconFn(bridge.sym('SteamAPI_ISteamParties_CreateBeacon')!)
	call := func(parties, open_slots, raw.data, connect_string.str, metadata.str)
	if call == 0 {
		return error('Steam party beacon could not be created')
	}
	return call
}

// complete_party_reservation marks a reserved party user as joined.
pub fn complete_party_reservation(beacon u64, steam_id u64) ! {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesOnReservationCompletedFn(bridge.sym('SteamAPI_ISteamParties_OnReservationCompleted')!)
	func(parties, beacon, steam_id)
}

// cancel_party_reservation cancels a reserved party slot.
pub fn cancel_party_reservation(beacon u64, steam_id u64) ! {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesCancelReservationFn(bridge.sym('SteamAPI_ISteamParties_CancelReservation')!)
	func(parties, beacon, steam_id)
}

// change_party_beacon_open_slots changes the number of open slots on a party beacon.
pub fn change_party_beacon_open_slots(beacon u64, open_slots u32) !u64 {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesChangeNumOpenSlotsFn(bridge.sym('SteamAPI_ISteamParties_ChangeNumOpenSlots')!)
	call := func(parties, beacon, open_slots)
	if call == 0 {
		return error('Steam party beacon slots could not be changed')
	}
	return call
}

// destroy_party_beacon turns off the given party beacon.
pub fn destroy_party_beacon(beacon u64) !bool {
	parties := steam_parties()!
	func := SteamAPIISteamPartiesDestroyBeaconFn(bridge.sym('SteamAPI_ISteamParties_DestroyBeacon')!)
	return func(parties, beacon)
}

// get_party_beacon_location_data returns a string field of a party beacon location.
pub fn get_party_beacon_location_data(location PartyBeaconLocation, data i32) !string {
	parties := steam_parties()!
	func := bridge.sym('SteamAPI_ISteamParties_GetBeaconLocationData')!
	raw := pack_party_beacon_location(location)
	mut slots := [2]u64{}
	unsafe { vmemcpy(&slots[0], raw.data, raw.len) }
	mut buffer := []u8{len: party_beacon_location_data_len}
	out := &char(buffer.data)
	mut ok := false
	$if amd64 && !windows {
		// TCC misplaces this by-value struct: the zeros fill r8 and r9 so both slots go to the stack.
		call := SteamAPIISteamPartiesGetBeaconLocationDataSysVFn(func)
		ok = call(parties, i64(data), out, i64(buffer.len), 0, 0, slots[0], slots[1])
	} $else $if arm64 && !windows {
		call := SteamAPIISteamPartiesGetBeaconLocationDataArm64Fn(func)
		ok = call(parties, slots[0], slots[1], data, out, i32(buffer.len))
	} $else {
		return error('Steam party beacon location data is not supported on this platform')
	}
	if !ok {
		return error('Steam party beacon location data is unavailable')
	}
	return native_cstring(out)
}

fn get_available_party_beacon_location_count() !u32 {
	parties := steam_parties()!
	mut count := u32(0)
	func := SteamAPIISteamPartiesGetNumAvailableBeaconLocationsFn(bridge.sym('SteamAPI_ISteamParties_GetNumAvailableBeaconLocations')!)
	if !func(parties, &count) {
		return error('Steam party beacon location count is unavailable')
	}
	return count
}

fn steam_parties() !voidptr {
	func := SteamAPISteamPartiesFn(bridge.sym('SteamAPI_SteamParties_v002')!)
	parties := func()
	if isnil(parties) {
		return error('Steam is not initialized')
	}
	return parties
}

fn parse_party_beacon_location(data []u8, offset int) PartyBeaconLocation {
	return PartyBeaconLocation{
		kind:        unsafe { *(&i32(u64(data.data) + u64(offset))) }
		location_id: unsafe { *(&u64(u64(data.data) + u64(offset) + 4)) }
	}
}

fn pack_party_beacon_location(location PartyBeaconLocation) []u8 {
	mut data := []u8{len: party_beacon_location_size}
	unsafe {
		*(&i32(data.data)) = location.kind
		*(&u64(u64(data.data) + 4)) = location.location_id
	}
	return data
}
