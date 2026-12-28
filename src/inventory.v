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

// inventory_result_invalid is the invalid inventory result handle.
pub const inventory_result_invalid = i32(-1)
// inventory_item_instance_invalid is the invalid item instance id.
pub const inventory_item_instance_invalid = u64(-1)
// inventory_item_no_trade marks an item that cannot be traded.
pub const inventory_item_no_trade = u16(1)
// inventory_item_removed marks an item that was destroyed or transferred.
pub const inventory_item_removed = u16(1 << 8)
// inventory_item_consumed marks an item whose quantity was decreased.
pub const inventory_item_consumed = u16(1 << 9)

// InventoryItem is one item instance from an inventory result.
pub struct InventoryItem {
pub:
	instance_id u64
	definition  i32
	quantity    u16
	flags       u16
}

// InventoryPrice is the current and base price of an item definition.
pub struct InventoryPrice {
pub:
	definition i32
	current    u64
	base       u64
}

const inventory_item_size = 16

type SteamAPISteamInventoryFn = fn () voidptr
type SteamAPIISteamInventoryGetResultStatusFn = fn (voidptr, i32) i32
type SteamAPIISteamInventoryGetResultItemsFn = fn (voidptr, i32, voidptr, &u32) bool
type SteamAPIISteamInventoryGetResultItemPropertyFn = fn (voidptr, i32, u32, &char, &char, &u32) bool
type SteamAPIISteamInventoryGetResultTimestampFn = fn (voidptr, i32) u32
type SteamAPIISteamInventoryCheckResultSteamIDFn = fn (voidptr, i32, u64) bool
type SteamAPIISteamInventoryDestroyResultFn = fn (voidptr, i32)
type SteamAPIISteamInventoryGetAllItemsFn = fn (voidptr, &i32) bool
type SteamAPIISteamInventoryGetItemsByIDFn = fn (voidptr, &i32, &u64, u32) bool
type SteamAPIISteamInventorySerializeResultFn = fn (voidptr, i32, voidptr, &u32) bool
type SteamAPIISteamInventoryDeserializeResultFn = fn (voidptr, &i32, voidptr, u32, bool) bool
type SteamAPIISteamInventoryGenerateItemsFn = fn (voidptr, &i32, &i32, &u32, u32) bool
type SteamAPIISteamInventoryGrantPromoItemsFn = fn (voidptr, &i32) bool
type SteamAPIISteamInventoryAddPromoItemFn = fn (voidptr, &i32, i32) bool
type SteamAPIISteamInventoryAddPromoItemsFn = fn (voidptr, &i32, &i32, u32) bool
type SteamAPIISteamInventoryConsumeItemFn = fn (voidptr, &i32, u64, u32) bool
type SteamAPIISteamInventoryExchangeItemsFn = fn (voidptr, &i32, &i32, &u32, u32, &u64, &u32, u32) bool
type SteamAPIISteamInventoryTransferItemQuantityFn = fn (voidptr, &i32, u64, u32, u64) bool
type SteamAPIISteamInventorySendItemDropHeartbeatFn = fn (voidptr)
type SteamAPIISteamInventoryTriggerItemDropFn = fn (voidptr, &i32, i32) bool
type SteamAPIISteamInventoryTradeItemsFn = fn (voidptr, &i32, u64, &u64, &u32, u32, &u64, &u32, u32) bool
type SteamAPIISteamInventoryLoadItemDefinitionsFn = fn (voidptr) bool
type SteamAPIISteamInventoryGetItemDefinitionIDsFn = fn (voidptr, &i32, &u32) bool
type SteamAPIISteamInventoryGetItemDefinitionPropertyFn = fn (voidptr, i32, &char, &char, &u32) bool
type SteamAPIISteamInventoryRequestEligiblePromoItemDefinitionsIDsFn = fn (voidptr, u64) u64
type SteamAPIISteamInventoryGetEligiblePromoItemDefinitionIDsFn = fn (voidptr, u64, &i32, &u32) bool
type SteamAPIISteamInventoryStartPurchaseFn = fn (voidptr, &i32, &u32, u32) u64
type SteamAPIISteamInventoryRequestPricesFn = fn (voidptr) u64
type SteamAPIISteamInventoryGetNumItemsWithPricesFn = fn (voidptr) u32
type SteamAPIISteamInventoryGetItemsWithPricesFn = fn (voidptr, &i32, &u64, &u64, u32) bool
type SteamAPIISteamInventoryGetItemPriceFn = fn (voidptr, i32, &u64, &u64) bool
type SteamAPIISteamInventoryStartUpdatePropertiesFn = fn (voidptr) u64
type SteamAPIISteamInventoryRemovePropertyFn = fn (voidptr, u64, u64, &char) bool
type SteamAPIISteamInventorySetPropertyStringFn = fn (voidptr, u64, u64, &char, &char) bool
type SteamAPIISteamInventorySetPropertyBoolFn = fn (voidptr, u64, u64, &char, bool) bool
type SteamAPIISteamInventorySetPropertyInt64Fn = fn (voidptr, u64, u64, &char, i64) bool
type SteamAPIISteamInventorySetPropertyFloatFn = fn (voidptr, u64, u64, &char, f32) bool
type SteamAPIISteamInventorySubmitUpdatePropertiesFn = fn (voidptr, u64, &i32) bool
type SteamAPIISteamInventoryInspectItemFn = fn (voidptr, &i32, &char) bool

// get_inventory_result_status returns the status of an inventory result handle.
pub fn get_inventory_result_status(result i32) !i32 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetResultStatusFn(bridge.sym('SteamAPI_ISteamInventory_GetResultStatus')!)
	return func(inventory, result)
}

// get_inventory_result_items returns the items in an inventory result handle.
pub fn get_inventory_result_items(result i32) ![]InventoryItem {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetResultItemsFn(bridge.sym('SteamAPI_ISteamInventory_GetResultItems')!)
	mut count := u32(0)
	if !func(inventory, result, unsafe { nil }, &count) {
		return error('Steam inventory result items are unavailable')
	}
	if count == 0 {
		return []InventoryItem{}
	}
	mut raw := []u8{len: int(count) * inventory_item_size}
	if !func(inventory, result, raw.data, &count) {
		return error('Steam inventory result items are unavailable')
	}
	mut items := []InventoryItem{cap: int(count)}
	for i in 0 .. int(count) {
		offset := i * inventory_item_size
		items << InventoryItem{
			instance_id: callback_u64(raw, offset)
			definition:  callback_i32(raw, offset + 8)
			quantity:    inventory_u16(raw, offset + 12)
			flags:       inventory_u16(raw, offset + 14)
		}
	}
	return items
}

// get_inventory_result_item_property returns a property of an item in a result handle.
pub fn get_inventory_result_item_property(result i32, index u32, name string) !string {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetResultItemPropertyFn(bridge.sym('SteamAPI_ISteamInventory_GetResultItemProperty')!)
	return inventory_property(func, inventory, result, index, name, 'Steam inventory item property is unavailable')
}

// get_inventory_result_timestamp returns the server time of an inventory result.
pub fn get_inventory_result_timestamp(result i32) !u32 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetResultTimestampFn(bridge.sym('SteamAPI_ISteamInventory_GetResultTimestamp')!)
	return func(inventory, result)
}

// check_inventory_result_steam_id reports whether a result belongs to the given user.
pub fn check_inventory_result_steam_id(result i32, steam_id u64) !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryCheckResultSteamIDFn(bridge.sym('SteamAPI_ISteamInventory_CheckResultSteamID')!)
	return func(inventory, result, steam_id)
}

// destroy_inventory_result releases an inventory result handle.
pub fn destroy_inventory_result(result i32) ! {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryDestroyResultFn(bridge.sym('SteamAPI_ISteamInventory_DestroyResult')!)
	func(inventory, result)
}

// get_all_inventory_items requests the current user's full inventory.
pub fn get_all_inventory_items() !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryGetAllItemsFn(bridge.sym('SteamAPI_ISteamInventory_GetAllItems')!)
	return inventory_result(func(inventory, &result), result, 'Steam inventory could not be requested')
}

// get_inventory_items_by_id requests the given item instances.
pub fn get_inventory_items_by_id(instance_ids []u64) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryGetItemsByIDFn(bridge.sym('SteamAPI_ISteamInventory_GetItemsByID')!)
	ids_ptr := if instance_ids.len > 0 { instance_ids.data } else { &u64(unsafe { nil }) }
	return inventory_result(func(inventory, &result, ids_ptr, u32(instance_ids.len)), result,
		'Steam inventory items could not be requested')
}

// serialize_inventory_result serializes an inventory result with a signature.
pub fn serialize_inventory_result(result i32) ![]u8 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventorySerializeResultFn(bridge.sym('SteamAPI_ISteamInventory_SerializeResult')!)
	mut size := u32(0)
	if !func(inventory, result, unsafe { nil }, &size) {
		return error('Steam inventory result could not be serialized')
	}
	if size == 0 {
		return []u8{}
	}
	mut data := []u8{len: int(size)}
	if !func(inventory, result, data.data, &size) {
		return error('Steam inventory result could not be serialized')
	}
	return data[..int(size)]
}

// deserialize_inventory_result verifies and loads a serialized inventory result.
pub fn deserialize_inventory_result(data []u8) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryDeserializeResultFn(bridge.sym('SteamAPI_ISteamInventory_DeserializeResult')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	return inventory_result(func(inventory, &result, payload, u32(data.len), false), result,
		'Steam inventory result could not be deserialized')
}

// generate_inventory_items creates items for publisher accounts during prototyping.
pub fn generate_inventory_items(definitions []i32, quantities []u32) !i32 {
	if quantities.len != 0 && quantities.len != definitions.len {
		return error('Steam inventory generate quantities do not match definitions')
	}
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryGenerateItemsFn(bridge.sym('SteamAPI_ISteamInventory_GenerateItems')!)
	defs_ptr := if definitions.len > 0 { definitions.data } else { &i32(unsafe { nil }) }
	qty_ptr := if quantities.len > 0 { quantities.data } else { &u32(unsafe { nil }) }
	return inventory_result(func(inventory, &result, defs_ptr, qty_ptr, u32(definitions.len)),
		result, 'Steam inventory items could not be generated')
}

// grant_inventory_promo_items grants eligible promotional items.
pub fn grant_inventory_promo_items() !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryGrantPromoItemsFn(bridge.sym('SteamAPI_ISteamInventory_GrantPromoItems')!)
	return inventory_result(func(inventory, &result), result, 'Steam inventory promo items could not be granted')
}

// add_inventory_promo_item grants one promotional item definition.
pub fn add_inventory_promo_item(definition i32) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryAddPromoItemFn(bridge.sym('SteamAPI_ISteamInventory_AddPromoItem')!)
	return inventory_result(func(inventory, &result, definition), result, 'Steam inventory promo item could not be granted')
}

// add_inventory_promo_items grants the given promotional item definitions.
pub fn add_inventory_promo_items(definitions []i32) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryAddPromoItemsFn(bridge.sym('SteamAPI_ISteamInventory_AddPromoItems')!)
	defs_ptr := if definitions.len > 0 { definitions.data } else { &i32(unsafe { nil }) }
	return inventory_result(func(inventory, &result, defs_ptr, u32(definitions.len)), result,
		'Steam inventory promo items could not be granted')
}

// consume_inventory_item permanently removes quantity from an item instance.
pub fn consume_inventory_item(instance_id u64, quantity u32) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryConsumeItemFn(bridge.sym('SteamAPI_ISteamInventory_ConsumeItem')!)
	return inventory_result(func(inventory, &result, instance_id, quantity), result,
		'Steam inventory item could not be consumed')
}

// exchange_inventory_items crafts items from the given generate and destroy lists.
pub fn exchange_inventory_items(generate []i32, generate_quantity []u32, destroy []u64, destroy_quantity []u32) !i32 {
	if generate.len != generate_quantity.len || destroy.len != destroy_quantity.len {
		return error('Steam inventory exchange quantities do not match items')
	}
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryExchangeItemsFn(bridge.sym('SteamAPI_ISteamInventory_ExchangeItems')!)
	generate_ptr := if generate.len > 0 { generate.data } else { &i32(unsafe { nil }) }
	generate_qty_ptr := if generate_quantity.len > 0 {
		generate_quantity.data
	} else {
		&u32(unsafe { nil })
	}
	destroy_ptr := if destroy.len > 0 { destroy.data } else { &u64(unsafe { nil }) }
	destroy_qty_ptr := if destroy_quantity.len > 0 {
		destroy_quantity.data
	} else {
		&u32(unsafe { nil })
	}
	return inventory_result(func(inventory, &result, generate_ptr, generate_qty_ptr, u32(generate.len),
		destroy_ptr, destroy_qty_ptr, u32(destroy.len)), result, 'Steam inventory items could not be exchanged')
}

// transfer_inventory_item_quantity moves quantity between stackable item instances.
pub fn transfer_inventory_item_quantity(source u64, quantity u32, dest u64) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryTransferItemQuantityFn(bridge.sym('SteamAPI_ISteamInventory_TransferItemQuantity')!)
	return inventory_result(func(inventory, &result, source, quantity, dest), result,
		'Steam inventory item quantity could not be transferred')
}

// send_inventory_item_drop_heartbeat sends the deprecated playtime drop heartbeat.
pub fn send_inventory_item_drop_heartbeat() ! {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventorySendItemDropHeartbeatFn(bridge.sym('SteamAPI_ISteamInventory_SendItemDropHeartbeat')!)
	func(inventory)
}

// trigger_inventory_item_drop requests a playtime item drop.
pub fn trigger_inventory_item_drop(definition i32) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryTriggerItemDropFn(bridge.sym('SteamAPI_ISteamInventory_TriggerItemDrop')!)
	return inventory_result(func(inventory, &result, definition), result, 'Steam inventory item drop could not be triggered')
}

// trade_inventory_items starts the deprecated inventory trade request.
pub fn trade_inventory_items(partner u64, give []u64, give_quantity []u32, get []u64, get_quantity []u32) !i32 {
	if give.len != give_quantity.len || get.len != get_quantity.len {
		return error('Steam inventory trade quantities do not match items')
	}
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryTradeItemsFn(bridge.sym('SteamAPI_ISteamInventory_TradeItems')!)
	give_ptr := if give.len > 0 { give.data } else { &u64(unsafe { nil }) }
	give_qty_ptr := if give_quantity.len > 0 { give_quantity.data } else { &u32(unsafe { nil }) }
	get_ptr := if get.len > 0 { get.data } else { &u64(unsafe { nil }) }
	get_qty_ptr := if get_quantity.len > 0 { get_quantity.data } else { &u32(unsafe { nil }) }
	return inventory_result(func(inventory, &result, partner, give_ptr, give_qty_ptr, u32(give.len),
		get_ptr, get_qty_ptr, u32(get.len)), result, 'Steam inventory items could not be traded')
}

// load_inventory_item_definitions starts loading item definitions.
pub fn load_inventory_item_definitions() !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryLoadItemDefinitionsFn(bridge.sym('SteamAPI_ISteamInventory_LoadItemDefinitions')!)
	return func(inventory)
}

// get_inventory_item_definition_ids returns the loaded item definition ids.
pub fn get_inventory_item_definition_ids() ![]i32 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetItemDefinitionIDsFn(bridge.sym('SteamAPI_ISteamInventory_GetItemDefinitionIDs')!)
	mut count := u32(0)
	if !func(inventory, unsafe { nil }, &count) {
		return error('Steam inventory item definitions are unavailable')
	}
	if count == 0 {
		return []i32{}
	}
	mut ids := []i32{len: int(count)}
	if !func(inventory, ids.data, &count) {
		return error('Steam inventory item definitions are unavailable')
	}
	return ids[..int(count)]
}

// get_inventory_item_definition_property returns a property of an item definition.
pub fn get_inventory_item_definition_property(definition i32, name string) !string {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetItemDefinitionPropertyFn(bridge.sym('SteamAPI_ISteamInventory_GetItemDefinitionProperty')!)
	return inventory_definition_property(func, inventory, definition, name)
}

// request_eligible_inventory_promo_item_definitions requests manual promo item definitions.
pub fn request_eligible_inventory_promo_item_definitions(steam_id u64) !u64 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryRequestEligiblePromoItemDefinitionsIDsFn(bridge.sym('SteamAPI_ISteamInventory_RequestEligiblePromoItemDefinitionsIDs')!)
	call := func(inventory, steam_id)
	if call == 0 {
		return error('Steam inventory promo definitions could not be requested')
	}
	return call
}

// get_eligible_inventory_promo_item_definitions returns eligible manual promo item definitions.
pub fn get_eligible_inventory_promo_item_definitions(steam_id u64) ![]i32 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryGetEligiblePromoItemDefinitionIDsFn(bridge.sym('SteamAPI_ISteamInventory_GetEligiblePromoItemDefinitionIDs')!)
	mut count := u32(0)
	if !func(inventory, steam_id, unsafe { nil }, &count) {
		return error('Steam inventory promo definitions are unavailable')
	}
	if count == 0 {
		return []i32{}
	}
	mut ids := []i32{len: int(count)}
	if !func(inventory, steam_id, ids.data, &count) {
		return error('Steam inventory promo definitions are unavailable')
	}
	return ids[..int(count)]
}

// start_inventory_purchase starts a purchase for the given item definitions.
pub fn start_inventory_purchase(definitions []i32, quantities []u32) !u64 {
	if definitions.len != quantities.len {
		return error('Steam inventory purchase quantities do not match definitions')
	}
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryStartPurchaseFn(bridge.sym('SteamAPI_ISteamInventory_StartPurchase')!)
	defs_ptr := if definitions.len > 0 { definitions.data } else { &i32(unsafe { nil }) }
	qty_ptr := if quantities.len > 0 { quantities.data } else { &u32(unsafe { nil }) }
	call := func(inventory, defs_ptr, qty_ptr, u32(definitions.len))
	if call == 0 {
		return error('Steam inventory purchase could not be started')
	}
	return call
}

// request_inventory_prices requests current prices for item definitions.
pub fn request_inventory_prices() !u64 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryRequestPricesFn(bridge.sym('SteamAPI_ISteamInventory_RequestPrices')!)
	call := func(inventory)
	if call == 0 {
		return error('Steam inventory prices could not be requested')
	}
	return call
}

// get_inventory_items_with_prices returns item definitions that have prices.
pub fn get_inventory_items_with_prices() ![]InventoryPrice {
	inventory := steam_inventory()!
	count_fn := SteamAPIISteamInventoryGetNumItemsWithPricesFn(bridge.sym('SteamAPI_ISteamInventory_GetNumItemsWithPrices')!)
	count := count_fn(inventory)
	if count == 0 {
		return []InventoryPrice{}
	}
	mut definitions := []i32{len: int(count)}
	mut current := []u64{len: int(count)}
	mut base := []u64{len: int(count)}
	func := SteamAPIISteamInventoryGetItemsWithPricesFn(bridge.sym('SteamAPI_ISteamInventory_GetItemsWithPrices')!)
	if !func(inventory, definitions.data, current.data, base.data, count) {
		return error('Steam inventory prices are unavailable')
	}
	mut prices := []InventoryPrice{cap: int(count)}
	for i in 0 .. int(count) {
		prices << InventoryPrice{
			definition: definitions[i]
			current:    current[i]
			base:       base[i]
		}
	}
	return prices
}

// get_inventory_item_price returns the price of one item definition.
pub fn get_inventory_item_price(definition i32) !InventoryPrice {
	inventory := steam_inventory()!
	mut current := u64(0)
	mut base := u64(0)
	func := SteamAPIISteamInventoryGetItemPriceFn(bridge.sym('SteamAPI_ISteamInventory_GetItemPrice')!)
	if !func(inventory, definition, &current, &base) {
		return error('Steam inventory item price is unavailable')
	}
	return InventoryPrice{
		definition: definition
		current:    current
		base:       base
	}
}

// start_inventory_update_properties starts a property update request.
pub fn start_inventory_update_properties() !u64 {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryStartUpdatePropertiesFn(bridge.sym('SteamAPI_ISteamInventory_StartUpdateProperties')!)
	handle := func(inventory)
	if handle == u64(-1) {
		return error('Steam inventory property update could not be started')
	}
	return handle
}

// remove_inventory_property removes a dynamic property from an item instance.
pub fn remove_inventory_property(handle u64, instance_id u64, name string) !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventoryRemovePropertyFn(bridge.sym('SteamAPI_ISteamInventory_RemoveProperty')!)
	return func(inventory, handle, instance_id, name.str)
}

// set_inventory_property_string sets a string property on an item instance.
pub fn set_inventory_property_string(handle u64, instance_id u64, name string, value string) !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventorySetPropertyStringFn(bridge.sym('SteamAPI_ISteamInventory_SetPropertyString')!)
	return func(inventory, handle, instance_id, name.str, value.str)
}

// set_inventory_property_bool sets a bool property on an item instance.
pub fn set_inventory_property_bool(handle u64, instance_id u64, name string, value bool) !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventorySetPropertyBoolFn(bridge.sym('SteamAPI_ISteamInventory_SetPropertyBool')!)
	return func(inventory, handle, instance_id, name.str, value)
}

// set_inventory_property_int sets an integer property on an item instance.
pub fn set_inventory_property_int(handle u64, instance_id u64, name string, value i64) !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventorySetPropertyInt64Fn(bridge.sym('SteamAPI_ISteamInventory_SetPropertyInt64')!)
	return func(inventory, handle, instance_id, name.str, value)
}

// set_inventory_property_float sets a float property on an item instance.
pub fn set_inventory_property_float(handle u64, instance_id u64, name string, value f32) !bool {
	inventory := steam_inventory()!
	func := SteamAPIISteamInventorySetPropertyFloatFn(bridge.sym('SteamAPI_ISteamInventory_SetPropertyFloat')!)
	return func(inventory, handle, instance_id, name.str, value)
}

// submit_inventory_update_properties submits a property update request.
pub fn submit_inventory_update_properties(handle u64) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventorySubmitUpdatePropertiesFn(bridge.sym('SteamAPI_ISteamInventory_SubmitUpdateProperties')!)
	return inventory_result(func(inventory, handle, &result), result, 'Steam inventory properties could not be updated')
}

// inspect_inventory_item requests details for an item inspect token.
pub fn inspect_inventory_item(token string) !i32 {
	inventory := steam_inventory()!
	mut result := i32(0)
	func := SteamAPIISteamInventoryInspectItemFn(bridge.sym('SteamAPI_ISteamInventory_InspectItem')!)
	return inventory_result(func(inventory, &result, token.str), result, 'Steam inventory item could not be inspected')
}

fn steam_inventory() !voidptr {
	func := SteamAPISteamInventoryFn(bridge.sym('SteamAPI_SteamInventory_v003')!)
	inventory := func()
	if isnil(inventory) {
		return error('Steam is not initialized')
	}
	return inventory
}

fn inventory_result(ok bool, result i32, missing string) !i32 {
	if !ok || result == inventory_result_invalid {
		return error(missing)
	}
	return result
}

fn inventory_property(func SteamAPIISteamInventoryGetResultItemPropertyFn, inventory voidptr, result i32, index u32, name string, missing string) !string {
	name_ptr := inventory_name_ptr(name)
	mut size := u32(0)
	if !func(inventory, result, index, name_ptr, unsafe { nil }, &size) {
		return error(missing)
	}
	if size == 0 {
		return ''
	}
	mut buf := []u8{len: int(size)}
	if !func(inventory, result, index, name_ptr, &char(buf.data), &size) {
		return error(missing)
	}
	return native_cstring(&char(buf.data))
}

fn inventory_definition_property(func SteamAPIISteamInventoryGetItemDefinitionPropertyFn, inventory voidptr, definition i32, name string) !string {
	name_ptr := inventory_name_ptr(name)
	mut size := u32(0)
	if !func(inventory, definition, name_ptr, unsafe { nil }, &size) {
		return error('Steam inventory item definition property is unavailable')
	}
	if size == 0 {
		return ''
	}
	mut buf := []u8{len: int(size)}
	if !func(inventory, definition, name_ptr, &char(buf.data), &size) {
		return error('Steam inventory item definition property is unavailable')
	}
	return native_cstring(&char(buf.data))
}

fn inventory_name_ptr(name string) &char {
	if name == '' {
		return &char(unsafe { nil })
	}
	return name.str
}

fn inventory_u16(data []u8, offset int) u16 {
	return unsafe { *(&u16(u64(data.data) + u64(offset))) }
}
