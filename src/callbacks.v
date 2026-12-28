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

// callback_steam_servers_connected is issued when the client connects to Steam servers.
pub const callback_steam_servers_connected = 101
// callback_persona_state_change is issued when a user's persona data changes.
pub const callback_persona_state_change = 304
// callback_api_call_completed is issued when an async Steam API call finishes.
pub const callback_api_call_completed = 703
// callback_steam_shutdown is issued when Steam wants the game to shut down.
pub const callback_steam_shutdown = 704

// Callback is a Steamworks event delivered by run_callbacks.
pub struct Callback {
pub:
	user i32
	id   int
	data []u8
}

@[packed]
struct SteamAPICallCompleted {
	async_call u64
	callback   i32
	param_size u32
}

type SteamAPIGetHSteamPipeFn = fn () i32
type SteamAPIManualDispatchInitFn = fn ()
type SteamAPIManualDispatchRunFrameFn = fn (i32)
type SteamAPIManualDispatchGetNextCallbackFn = fn (i32, voidptr) bool
type SteamAPIManualDispatchFreeLastCallbackFn = fn (i32)
type SteamAPIManualDispatchGetAPICallResultFn = fn (i32, u64, voidptr, i32, i32, &bool) bool

fn C.steam_callback_msg_new() voidptr
fn C.steam_callback_msg_free(voidptr)
fn C.steam_callback_msg_user(voidptr) i32
fn C.steam_callback_msg_id(voidptr) i32
fn C.steam_callback_msg_param(voidptr) voidptr
fn C.steam_callback_msg_size(voidptr) i32
fn C.steam_callback_queue_clear()
fn C.steam_callback_queue_push(i32, i32, voidptr, i32) int
fn C.steam_callback_queue_pop(&i32, &i32, &voidptr, &i32) int
fn C.steam_callback_queue_release(voidptr)

// next_callback returns the next queued Steamworks callback, if any.
pub fn next_callback() ?Callback {
	mut user := i32(0)
	mut callback_id := i32(0)
	mut data_ptr := voidptr(0)
	mut size := i32(0)
	if C.steam_callback_queue_pop(&user, &callback_id, &data_ptr, &size) == 0 {
		return none
	}
	defer {
		C.steam_callback_queue_release(data_ptr)
	}
	return Callback{
		user: user
		id:   int(callback_id)
		data: copy_bytes(data_ptr, int(size))
	}
}

fn start_manual_dispatch() ! {
	func := SteamAPIManualDispatchInitFn(bridge.sym('SteamAPI_ManualDispatch_Init')!)
	func()
	C.steam_callback_queue_clear()
}

fn stop_manual_dispatch() {
	C.steam_callback_queue_clear()
}

fn dispatch_callbacks() {
	pipe_fn := SteamAPIGetHSteamPipeFn(bridge.sym('SteamAPI_GetHSteamPipe') or { return })
	pipe := pipe_fn()
	if pipe == 0 {
		return
	}
	run_frame := SteamAPIManualDispatchRunFrameFn(bridge.sym('SteamAPI_ManualDispatch_RunFrame') or {
		return
	})
	next := SteamAPIManualDispatchGetNextCallbackFn(bridge.sym('SteamAPI_ManualDispatch_GetNextCallback') or {
		return
	})
	free_callback := SteamAPIManualDispatchFreeLastCallbackFn(bridge.sym('SteamAPI_ManualDispatch_FreeLastCallback') or {
		return
	})
	run_frame(pipe)
	msg := C.steam_callback_msg_new()
	if isnil(msg) {
		return
	}
	defer {
		C.steam_callback_msg_free(msg)
	}
	for next(pipe, msg) {
		deliver_callback(pipe, msg)
		free_callback(pipe)
	}
}

fn deliver_callback(pipe i32, msg voidptr) {
	callback_id := int(C.steam_callback_msg_id(msg))
	payload := copy_callback_payload(msg)
	if callback_id == callback_api_call_completed {
		deliver_api_call_result(pipe, C.steam_callback_msg_user(msg), payload)
		return
	}
	queue_callback(C.steam_callback_msg_user(msg), callback_id, payload)
}

fn deliver_api_call_result(pipe i32, user i32, payload []u8) {
	if payload.len < 16 {
		return
	}
	completed := unsafe { &SteamAPICallCompleted(payload.data) }
	result_size := int(completed.param_size)
	if result_size <= 0 {
		return
	}
	mut result := []u8{len: result_size}
	mut failed := false
	get_result := SteamAPIManualDispatchGetAPICallResultFn(bridge.sym('SteamAPI_ManualDispatch_GetAPICallResult') or {
		return
	})
	ok := get_result(pipe, completed.async_call, result.data, result_size, completed.callback,
		&failed)
	if !ok || failed {
		return
	}
	queue_callback(user, int(completed.callback), result)
}

fn queue_callback(user i32, callback_id int, payload []u8) {
	data_ptr := if payload.len > 0 { payload.data } else { voidptr(0) }
	C.steam_callback_queue_push(user, i32(callback_id), data_ptr, i32(payload.len))
}

fn copy_callback_payload(msg voidptr) []u8 {
	return copy_bytes(C.steam_callback_msg_param(msg), int(C.steam_callback_msg_size(msg)))
}

fn copy_bytes(param voidptr, size int) []u8 {
	if size <= 0 || isnil(param) {
		return []u8{}
	}
	mut data := []u8{len: size}
	unsafe { vmemcpy(data.data, param, size) }
	return data
}
