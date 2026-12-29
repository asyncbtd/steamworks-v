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

fn test_timeline_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := set_timeline_tooltip('phase', 0) {
		assert false, 'set_timeline_tooltip should fail before initialize'
	}
	if _ := clear_timeline_tooltip(0) {
		assert false, 'clear_timeline_tooltip should fail before initialize'
	}
	if _ := set_timeline_game_mode(timeline_game_mode_playing) {
		assert false, 'set_timeline_game_mode should fail before initialize'
	}
	if _ := add_instantaneous_timeline_event('title', 'desc', 'steam_flag', 0, 0, timeline_event_clip_priority_none) {
		assert false, 'add_instantaneous_timeline_event should fail before initialize'
	}
	if _ := add_range_timeline_event('title', 'desc', 'steam_flag', 0, 0, 1, timeline_event_clip_priority_none) {
		assert false, 'add_range_timeline_event should fail before initialize'
	}
	if _ := start_range_timeline_event('title', 'desc', 'steam_flag', 0, 0, timeline_event_clip_priority_none) {
		assert false, 'start_range_timeline_event should fail before initialize'
	}
	if _ := update_range_timeline_event(0, 'title', 'desc', 'steam_flag', 0, timeline_event_clip_priority_none) {
		assert false, 'update_range_timeline_event should fail before initialize'
	}
	if _ := end_range_timeline_event(0, 0) {
		assert false, 'end_range_timeline_event should fail before initialize'
	}
	if _ := remove_timeline_event(0) {
		assert false, 'remove_timeline_event should fail before initialize'
	}
	if _ := timeline_event_recording_exists(0) {
		assert false, 'timeline_event_recording_exists should fail before initialize'
	}
	if _ := start_game_phase() {
		assert false, 'start_game_phase should fail before initialize'
	}
	if _ := end_game_phase() {
		assert false, 'end_game_phase should fail before initialize'
	}
	if _ := set_game_phase_id('phase') {
		assert false, 'set_game_phase_id should fail before initialize'
	}
	if _ := game_phase_recording_exists('phase') {
		assert false, 'game_phase_recording_exists should fail before initialize'
	}
	if _ := add_game_phase_tag('tag', 'steam_flag', 'group', 0) {
		assert false, 'add_game_phase_tag should fail before initialize'
	}
	if _ := set_game_phase_attribute('group', 'value', 0) {
		assert false, 'set_game_phase_attribute should fail before initialize'
	}
	if _ := open_overlay_to_game_phase('phase') {
		assert false, 'open_overlay_to_game_phase should fail before initialize'
	}
	if _ := open_overlay_to_timeline_event(0) {
		assert false, 'open_overlay_to_timeline_event should fail before initialize'
	}
}

fn test_timeline_game_phase_recording_exists_parses_payload() {
	mut data := []u8{len: 88}
	recording_ms := u64(1200)
	longest_clip_ms := u64(400)
	clip_count := u32(2)
	screenshot_count := u32(3)
	data[0] = `p`
	data[1] = `1`
	unsafe {
		*(&u64(u64(data.data) + 64)) = recording_ms
		*(&u64(u64(data.data) + 72)) = longest_clip_ms
		*(&u32(u64(data.data) + 80)) = clip_count
		*(&u32(u64(data.data) + 84)) = screenshot_count
	}
	callback := Callback{
		id:   callback_timeline_game_phase_recording_exists
		data: data
	}
	parsed := callback.timeline_game_phase_recording_exists() or {
		assert false, 'timeline_game_phase_recording_exists should parse an 88-byte payload'
		return
	}
	assert parsed.phase_id == 'p1'
	assert parsed.recording_ms == recording_ms
	assert parsed.longest_clip_ms == longest_clip_ms
	assert parsed.clip_count == clip_count
	assert parsed.screenshot_count == screenshot_count
}

fn test_timeline_event_recording_exists_parses_payload() {
	mut data := []u8{len: 12}
	event_id := u64(99)
	unsafe {
		*(&u64(data.data)) = event_id
	}
	data[8] = 1
	callback := Callback{
		id:   callback_timeline_event_recording_exists
		data: data
	}
	parsed := callback.timeline_event_recording_exists() or {
		assert false, 'timeline_event_recording_exists should parse a 12-byte payload'
		return
	}
	assert parsed.event_id == event_id
	assert parsed.recording_exists
}
