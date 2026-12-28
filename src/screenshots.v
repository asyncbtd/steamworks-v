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

// screenshot_invalid is the invalid screenshot handle.
pub const screenshot_invalid = u32(0)
// screenshot_thumb_width is the required thumbnail width for AddScreenshotToLibrary.
pub const screenshot_thumb_width = 200
// vr_screenshot_none is a non-VR screenshot.
pub const vr_screenshot_none = 0
// vr_screenshot_mono is a mono VR screenshot.
pub const vr_screenshot_mono = 1
// vr_screenshot_stereo is a stereo VR screenshot.
pub const vr_screenshot_stereo = 2
// vr_screenshot_mono_cubemap is a mono cubemap VR screenshot.
pub const vr_screenshot_mono_cubemap = 3
// vr_screenshot_mono_panorama is a mono panorama VR screenshot.
pub const vr_screenshot_mono_panorama = 4
// vr_screenshot_stereo_panorama is a stereo panorama VR screenshot.
pub const vr_screenshot_stereo_panorama = 5

type SteamAPISteamScreenshotsFn = fn () voidptr
type SteamAPIISteamScreenshotsWriteScreenshotFn = fn (voidptr, voidptr, u32, i32, i32) u32
type SteamAPIISteamScreenshotsAddScreenshotToLibraryFn = fn (voidptr, &char, &char, i32, i32) u32
type SteamAPIISteamScreenshotsTriggerScreenshotFn = fn (voidptr)
type SteamAPIISteamScreenshotsHookScreenshotsFn = fn (voidptr, bool)
type SteamAPIISteamScreenshotsSetLocationFn = fn (voidptr, u32, &char) bool
type SteamAPIISteamScreenshotsTagUserFn = fn (voidptr, u32, u64) bool
type SteamAPIISteamScreenshotsTagPublishedFileFn = fn (voidptr, u32, u64) bool
type SteamAPIISteamScreenshotsIsScreenshotsHookedFn = fn (voidptr) bool
type SteamAPIISteamScreenshotsAddVRScreenshotToLibraryFn = fn (voidptr, i32, &char, &char) u32

// write_screenshot writes RGB pixels to the user's screenshot library.
pub fn write_screenshot(rgb []u8, width i32, height i32) !u32 {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsWriteScreenshotFn(bridge.sym('SteamAPI_ISteamScreenshots_WriteScreenshot')!)
	payload := if rgb.len > 0 { rgb.data } else { voidptr(0) }
	handle := func(screenshots, payload, u32(rgb.len), width, height)
	if handle == screenshot_invalid {
		return error('Steam screenshot could not be written')
	}
	return handle
}

// add_screenshot_to_library adds a JPEG, TGA, or PNG screenshot from disk.
pub fn add_screenshot_to_library(filename string, thumbnail string, width i32, height i32) !u32 {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsAddScreenshotToLibraryFn(bridge.sym('SteamAPI_ISteamScreenshots_AddScreenshotToLibrary')!)
	thumb_ptr := if thumbnail == '' { &char(unsafe { nil }) } else { thumbnail.str }
	handle := func(screenshots, filename.str, thumb_ptr, width, height)
	if handle == screenshot_invalid {
		return error('Steam screenshot could not be added')
	}
	return handle
}

// trigger_screenshot asks Steam to take a screenshot.
pub fn trigger_screenshot() ! {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsTriggerScreenshotFn(bridge.sym('SteamAPI_ISteamScreenshots_TriggerScreenshot')!)
	func(screenshots)
}

// hook_screenshots lets the game handle screenshot requests.
pub fn hook_screenshots(hook bool) ! {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsHookScreenshotsFn(bridge.sym('SteamAPI_ISteamScreenshots_HookScreenshots')!)
	func(screenshots, hook)
}

// set_screenshot_location sets the location metadata of a screenshot.
pub fn set_screenshot_location(handle u32, location string) !bool {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsSetLocationFn(bridge.sym('SteamAPI_ISteamScreenshots_SetLocation')!)
	return func(screenshots, handle, location.str)
}

// tag_screenshot_user tags a user as visible in a screenshot.
pub fn tag_screenshot_user(handle u32, steam_id u64) !bool {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsTagUserFn(bridge.sym('SteamAPI_ISteamScreenshots_TagUser')!)
	return func(screenshots, handle, steam_id)
}

// tag_screenshot_published_file tags a published file as visible in a screenshot.
pub fn tag_screenshot_published_file(handle u32, published_file_id u64) !bool {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsTagPublishedFileFn(bridge.sym('SteamAPI_ISteamScreenshots_TagPublishedFile')!)
	return func(screenshots, handle, published_file_id)
}

// is_screenshots_hooked reports whether the game is handling screenshot requests.
pub fn is_screenshots_hooked() !bool {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsIsScreenshotsHookedFn(bridge.sym('SteamAPI_ISteamScreenshots_IsScreenshotsHooked')!)
	return func(screenshots)
}

// add_vr_screenshot_to_library adds a VR screenshot from disk.
pub fn add_vr_screenshot_to_library(kind i32, filename string, vr_filename string) !u32 {
	screenshots := steam_screenshots()!
	func := SteamAPIISteamScreenshotsAddVRScreenshotToLibraryFn(bridge.sym('SteamAPI_ISteamScreenshots_AddVRScreenshotToLibrary')!)
	handle := func(screenshots, kind, filename.str, vr_filename.str)
	if handle == screenshot_invalid {
		return error('Steam VR screenshot could not be added')
	}
	return handle
}

fn steam_screenshots() !voidptr {
	func := SteamAPISteamScreenshotsFn(bridge.sym('SteamAPI_SteamScreenshots_v003')!)
	screenshots := func()
	if isnil(screenshots) {
		return error('Steam is not initialized')
	}
	return screenshots
}
