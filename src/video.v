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

// broadcast_upload_none is an unknown broadcast upload result.
pub const broadcast_upload_none = 0
// broadcast_upload_ok means the broadcast upload completed without problems.
pub const broadcast_upload_ok = 1

// BroadcastStatus is the current Steam broadcast upload state.
pub struct BroadcastStatus {
pub:
	broadcasting bool
	viewers      int
}

type SteamAPISteamVideoFn = fn () voidptr
type SteamAPIISteamVideoGetVideoURLFn = fn (voidptr, u32)
type SteamAPIISteamVideoIsBroadcastingFn = fn (voidptr, &i32) bool
type SteamAPIISteamVideoGetOPFSettingsFn = fn (voidptr, u32)
type SteamAPIISteamVideoGetOPFStringForAppFn = fn (voidptr, u32, &char, &i32) bool

// get_video_url requests a streaming URL for the given video App ID.
pub fn get_video_url(app_id u32) ! {
	video := steam_video()!
	func := SteamAPIISteamVideoGetVideoURLFn(bridge.sym('SteamAPI_ISteamVideo_GetVideoURL')!)
	func(video, app_id)
}

// is_broadcasting reports whether the user is uploading a live broadcast.
pub fn is_broadcasting() !BroadcastStatus {
	video := steam_video()!
	mut viewers := i32(0)
	func := SteamAPIISteamVideoIsBroadcastingFn(bridge.sym('SteamAPI_ISteamVideo_IsBroadcasting')!)
	broadcasting := func(video, &viewers)
	return BroadcastStatus{
		broadcasting: broadcasting
		viewers:      int(viewers)
	}
}

// get_opf_settings requests OPF details for 360 video playback of the given App ID.
pub fn get_opf_settings(app_id u32) ! {
	video := steam_video()!
	func := SteamAPIISteamVideoGetOPFSettingsFn(bridge.sym('SteamAPI_ISteamVideo_GetOPFSettings')!)
	func(video, app_id)
}

// get_opf_string_for_app returns the OPF string for 360 video playback of the given App ID.
pub fn get_opf_string_for_app(app_id u32) !string {
	video := steam_video()!
	mut size := i32(0)
	func := SteamAPIISteamVideoGetOPFStringForAppFn(bridge.sym('SteamAPI_ISteamVideo_GetOPFStringForApp')!)
	if !func(video, app_id, unsafe { nil }, &size) {
		return error('Steam OPF string is unavailable')
	}
	if size <= 0 {
		return ''
	}
	mut buffer := []u8{len: int(size)}
	if !func(video, app_id, &char(buffer.data), &size) {
		return error('Steam OPF string is unavailable')
	}
	return native_cstring(&char(buffer.data))
}

fn steam_video() !voidptr {
	func := SteamAPISteamVideoFn(bridge.sym('SteamAPI_SteamVideo_v007')!)
	video := func()
	if isnil(video) {
		return error('Steam is not initialized')
	}
	return video
}
