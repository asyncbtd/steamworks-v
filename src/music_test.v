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

fn test_music_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := is_music_enabled() {
		assert false, 'is_music_enabled should fail before initialize'
	}
	if _ := is_music_playing() {
		assert false, 'is_music_playing should fail before initialize'
	}
	if _ := get_music_playback_status() {
		assert false, 'get_music_playback_status should fail before initialize'
	}
	if _ := play_music() {
		assert false, 'play_music should fail before initialize'
	}
	if _ := pause_music() {
		assert false, 'pause_music should fail before initialize'
	}
	if _ := play_previous_music() {
		assert false, 'play_previous_music should fail before initialize'
	}
	if _ := play_next_music() {
		assert false, 'play_next_music should fail before initialize'
	}
	if _ := set_music_volume(0.5) {
		assert false, 'set_music_volume should fail before initialize'
	}
	if _ := get_music_volume() {
		assert false, 'get_music_volume should fail before initialize'
	}
}

fn test_music_volume_changed_parses_payload() {
	mut data := []u8{len: 4}
	volume := f32(0.25)
	unsafe {
		*(&f32(data.data)) = volume
	}
	callback := Callback{
		id:   callback_music_volume_changed
		data: data
	}
	parsed := callback.music_volume_changed() or {
		assert false, 'music_volume_changed should parse a 4-byte payload'
		return
	}
	assert parsed.volume == volume
}
