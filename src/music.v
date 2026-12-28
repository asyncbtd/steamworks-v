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

// music_playback_undefined is an unknown Steam music playback status.
pub const music_playback_undefined = 0
// music_playback_playing means Steam music is playing.
pub const music_playback_playing = 1
// music_playback_paused means Steam music is paused.
pub const music_playback_paused = 2
// music_playback_idle means Steam music is idle.
pub const music_playback_idle = 3

type SteamAPISteamMusicFn = fn () voidptr
type SteamAPIISteamMusicBIsEnabledFn = fn (voidptr) bool
type SteamAPIISteamMusicBIsPlayingFn = fn (voidptr) bool
type SteamAPIISteamMusicGetPlaybackStatusFn = fn (voidptr) i32
type SteamAPIISteamMusicPlayFn = fn (voidptr)
type SteamAPIISteamMusicPauseFn = fn (voidptr)
type SteamAPIISteamMusicPlayPreviousFn = fn (voidptr)
type SteamAPIISteamMusicPlayNextFn = fn (voidptr)
type SteamAPIISteamMusicSetVolumeFn = fn (voidptr, f32)
type SteamAPIISteamMusicGetVolumeFn = fn (voidptr) f32

// is_music_enabled reports whether the Steam music player is enabled.
pub fn is_music_enabled() !bool {
	music := steam_music()!
	func := SteamAPIISteamMusicBIsEnabledFn(bridge.sym('SteamAPI_ISteamMusic_BIsEnabled')!)
	return func(music)
}

// is_music_playing reports whether Steam music is currently playing.
pub fn is_music_playing() !bool {
	music := steam_music()!
	func := SteamAPIISteamMusicBIsPlayingFn(bridge.sym('SteamAPI_ISteamMusic_BIsPlaying')!)
	return func(music)
}

// get_music_playback_status returns the current Steam music playback status.
pub fn get_music_playback_status() !i32 {
	music := steam_music()!
	func := SteamAPIISteamMusicGetPlaybackStatusFn(bridge.sym('SteamAPI_ISteamMusic_GetPlaybackStatus')!)
	return func(music)
}

// play_music starts or resumes Steam music playback.
pub fn play_music() ! {
	music := steam_music()!
	func := SteamAPIISteamMusicPlayFn(bridge.sym('SteamAPI_ISteamMusic_Play')!)
	func(music)
}

// pause_music pauses Steam music playback.
pub fn pause_music() ! {
	music := steam_music()!
	func := SteamAPIISteamMusicPauseFn(bridge.sym('SteamAPI_ISteamMusic_Pause')!)
	func(music)
}

// play_previous_music plays the previous Steam music track.
pub fn play_previous_music() ! {
	music := steam_music()!
	func := SteamAPIISteamMusicPlayPreviousFn(bridge.sym('SteamAPI_ISteamMusic_PlayPrevious')!)
	func(music)
}

// play_next_music plays the next Steam music track.
pub fn play_next_music() ! {
	music := steam_music()!
	func := SteamAPIISteamMusicPlayNextFn(bridge.sym('SteamAPI_ISteamMusic_PlayNext')!)
	func(music)
}

// set_music_volume sets Steam music volume from 0.0 to 1.0.
pub fn set_music_volume(volume f32) ! {
	music := steam_music()!
	func := SteamAPIISteamMusicSetVolumeFn(bridge.sym('SteamAPI_ISteamMusic_SetVolume')!)
	func(music, volume)
}

// get_music_volume returns the current Steam music volume from 0.0 to 1.0.
pub fn get_music_volume() !f32 {
	music := steam_music()!
	func := SteamAPIISteamMusicGetVolumeFn(bridge.sym('SteamAPI_ISteamMusic_GetVolume')!)
	return func(music)
}

fn steam_music() !voidptr {
	func := SteamAPISteamMusicFn(bridge.sym('SteamAPI_SteamMusic_v001')!)
	music := func()
	if isnil(music) {
		return error('Steam is not initialized')
	}
	return music
}
