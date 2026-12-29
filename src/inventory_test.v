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

fn test_inventory_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := get_inventory_result_status(0) {
		assert false, 'get_inventory_result_status should fail before initialize'
	}
	if _ := get_inventory_result_items(0) {
		assert false, 'get_inventory_result_items should fail before initialize'
	}
	if _ := get_inventory_result_item_property(0, 0, 'name') {
		assert false, 'get_inventory_result_item_property should fail before initialize'
	}
	if _ := get_inventory_result_timestamp(0) {
		assert false, 'get_inventory_result_timestamp should fail before initialize'
	}
	if _ := check_inventory_result_steam_id(0, 0) {
		assert false, 'check_inventory_result_steam_id should fail before initialize'
	}
	if _ := destroy_inventory_result(0) {
		assert false, 'destroy_inventory_result should fail before initialize'
	}
	if _ := get_all_inventory_items() {
		assert false, 'get_all_inventory_items should fail before initialize'
	}
	if _ := get_inventory_items_by_id([]u64{}) {
		assert false, 'get_inventory_items_by_id should fail before initialize'
	}
	if _ := serialize_inventory_result(0) {
		assert false, 'serialize_inventory_result should fail before initialize'
	}
	if _ := deserialize_inventory_result([]u8{}) {
		assert false, 'deserialize_inventory_result should fail before initialize'
	}
	if _ := generate_inventory_items([]i32{}, []u32{}) {
		assert false, 'generate_inventory_items should fail before initialize'
	}
	if _ := grant_inventory_promo_items() {
		assert false, 'grant_inventory_promo_items should fail before initialize'
	}
	if _ := add_inventory_promo_item(1) {
		assert false, 'add_inventory_promo_item should fail before initialize'
	}
	if _ := add_inventory_promo_items([]i32{}) {
		assert false, 'add_inventory_promo_items should fail before initialize'
	}
	if _ := consume_inventory_item(0, 1) {
		assert false, 'consume_inventory_item should fail before initialize'
	}
	if _ := exchange_inventory_items([]i32{}, []u32{}, []u64{}, []u32{}) {
		assert false, 'exchange_inventory_items should fail before initialize'
	}
	if _ := transfer_inventory_item_quantity(0, 1, inventory_item_instance_invalid) {
		assert false, 'transfer_inventory_item_quantity should fail before initialize'
	}
	if _ := send_inventory_item_drop_heartbeat() {
		assert false, 'send_inventory_item_drop_heartbeat should fail before initialize'
	}
	if _ := trigger_inventory_item_drop(1) {
		assert false, 'trigger_inventory_item_drop should fail before initialize'
	}
	if _ := trade_inventory_items(0, []u64{}, []u32{}, []u64{}, []u32{}) {
		assert false, 'trade_inventory_items should fail before initialize'
	}
	if _ := load_inventory_item_definitions() {
		assert false, 'load_inventory_item_definitions should fail before initialize'
	}
	if _ := get_inventory_item_definition_ids() {
		assert false, 'get_inventory_item_definition_ids should fail before initialize'
	}
	if _ := get_inventory_item_definition_property(1, 'name') {
		assert false, 'get_inventory_item_definition_property should fail before initialize'
	}
	if _ := request_eligible_inventory_promo_item_definitions(0) {
		assert false, 'request_eligible_inventory_promo_item_definitions should fail before initialize'
	}
	if _ := get_eligible_inventory_promo_item_definitions(0) {
		assert false, 'get_eligible_inventory_promo_item_definitions should fail before initialize'
	}
	if _ := start_inventory_purchase([]i32{}, []u32{}) {
		assert false, 'start_inventory_purchase should fail before initialize'
	}
	if _ := request_inventory_prices() {
		assert false, 'request_inventory_prices should fail before initialize'
	}
	if _ := get_inventory_items_with_prices() {
		assert false, 'get_inventory_items_with_prices should fail before initialize'
	}
	if _ := get_inventory_item_price(1) {
		assert false, 'get_inventory_item_price should fail before initialize'
	}
	if _ := start_inventory_update_properties() {
		assert false, 'start_inventory_update_properties should fail before initialize'
	}
	if _ := remove_inventory_property(0, 0, 'tag') {
		assert false, 'remove_inventory_property should fail before initialize'
	}
	if _ := set_inventory_property_string(0, 0, 'tag', 'value') {
		assert false, 'set_inventory_property_string should fail before initialize'
	}
	if _ := set_inventory_property_bool(0, 0, 'tag', true) {
		assert false, 'set_inventory_property_bool should fail before initialize'
	}
	if _ := set_inventory_property_int(0, 0, 'tag', 1) {
		assert false, 'set_inventory_property_int should fail before initialize'
	}
	if _ := set_inventory_property_float(0, 0, 'tag', 1.0) {
		assert false, 'set_inventory_property_float should fail before initialize'
	}
	if _ := submit_inventory_update_properties(0) {
		assert false, 'submit_inventory_update_properties should fail before initialize'
	}
	if _ := inspect_inventory_item('token') {
		assert false, 'inspect_inventory_item should fail before initialize'
	}
}

fn test_inventory_result_ready_parses_payload() {
	mut data := []u8{len: 8}
	handle := i32(3)
	result := i32(1)
	unsafe {
		*(&i32(data.data)) = handle
		*(&i32(u64(data.data) + 4)) = result
	}
	callback := Callback{
		id:   callback_inventory_result_ready
		data: data
	}
	parsed := callback.inventory_result_ready() or {
		assert false, 'inventory_result_ready should parse an 8-byte payload'
		return
	}
	assert parsed.result_handle == handle
	assert parsed.result == result
}

fn test_inventory_request_prices_result_parses_payload() {
	mut data := []u8{len: 8}
	result := i32(1)
	unsafe {
		*(&i32(data.data)) = result
		data[4] = `U`
		data[5] = `S`
		data[6] = `D`
		data[7] = 0
	}
	callback := Callback{
		id:   callback_inventory_request_prices_result
		data: data
	}
	parsed := callback.inventory_request_prices_result() or {
		assert false, 'inventory_request_prices_result should parse an 8-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.currency == 'USD'
}
