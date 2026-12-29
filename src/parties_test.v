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

fn test_parties_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := get_active_party_beacon_count() {
		assert false, 'get_active_party_beacon_count should fail before initialize'
	}
	if _ := get_party_beacon_by_index(0) {
		assert false, 'get_party_beacon_by_index should fail before initialize'
	}
	if _ := get_party_beacon_details(0) {
		assert false, 'get_party_beacon_details should fail before initialize'
	}
	if _ := join_party(0) {
		assert false, 'join_party should fail before initialize'
	}
	if _ := get_available_party_beacon_locations() {
		assert false, 'get_available_party_beacon_locations should fail before initialize'
	}
	if _ := create_party_beacon(1, PartyBeaconLocation{}, '', '') {
		assert false, 'create_party_beacon should fail before initialize'
	}
	if _ := complete_party_reservation(0, 0) {
		assert false, 'complete_party_reservation should fail before initialize'
	}
	if _ := cancel_party_reservation(0, 0) {
		assert false, 'cancel_party_reservation should fail before initialize'
	}
	if _ := change_party_beacon_open_slots(0, 1) {
		assert false, 'change_party_beacon_open_slots should fail before initialize'
	}
	if _ := destroy_party_beacon(0) {
		assert false, 'destroy_party_beacon should fail before initialize'
	}
	if _ := get_party_beacon_location_data(PartyBeaconLocation{}, party_beacon_location_data_name) {
		assert false, 'get_party_beacon_location_data should fail before initialize'
	}
}

fn test_join_party_parses_payload() {
	mut data := []u8{len: 276}
	result := i32(1)
	beacon := u64(11)
	owner := u64(22)
	unsafe {
		*(&i32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = beacon
		*(&u64(u64(data.data) + 12)) = owner
		data[20] = `+`
		data[21] = `c`
	}
	callback := Callback{
		id:   callback_join_party
		data: data
	}
	parsed := callback.join_party() or {
		assert false, 'join_party should parse a 276-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.beacon == beacon
	assert parsed.owner == owner
	assert parsed.connect_string == '+c'
}

fn test_create_party_beacon_parses_payload() {
	mut data := []u8{len: 12}
	result := i32(1)
	beacon := u64(33)
	unsafe {
		*(&i32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = beacon
	}
	callback := Callback{
		id:   callback_create_party_beacon
		data: data
	}
	parsed := callback.create_party_beacon() or {
		assert false, 'create_party_beacon should parse a 12-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.beacon == beacon
}

fn test_party_reservation_parses_payload() {
	mut data := []u8{len: 16}
	beacon := u64(44)
	joiner := u64(55)
	unsafe {
		*(&u64(data.data)) = beacon
		*(&u64(u64(data.data) + 8)) = joiner
	}
	callback := Callback{
		id:   callback_party_reservation
		data: data
	}
	parsed := callback.party_reservation() or {
		assert false, 'party_reservation should parse a 16-byte payload'
		return
	}
	assert parsed.beacon == beacon
	assert parsed.joiner == joiner
}
