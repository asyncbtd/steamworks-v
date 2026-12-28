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

// remote_play_form_factor_unknown is an unknown Remote Play client form factor.
pub const remote_play_form_factor_unknown = 0
// remote_play_form_factor_phone is a phone Remote Play client.
pub const remote_play_form_factor_phone = 1
// remote_play_form_factor_tablet is a tablet Remote Play client.
pub const remote_play_form_factor_tablet = 2
// remote_play_form_factor_computer is a computer Remote Play client.
pub const remote_play_form_factor_computer = 3
// remote_play_form_factor_tv is a TV Remote Play client.
pub const remote_play_form_factor_tv = 4
// remote_play_form_factor_vr_headset is a VR headset Remote Play client.
pub const remote_play_form_factor_vr_headset = 5
// remote_play_input_unknown is an unknown Remote Play input event.
pub const remote_play_input_unknown = 0
// remote_play_input_mouse_motion is a Remote Play mouse motion event.
pub const remote_play_input_mouse_motion = 1
// remote_play_input_mouse_button_down is a Remote Play mouse button press.
pub const remote_play_input_mouse_button_down = 2
// remote_play_input_mouse_button_up is a Remote Play mouse button release.
pub const remote_play_input_mouse_button_up = 3
// remote_play_input_mouse_wheel is a Remote Play mouse wheel event.
pub const remote_play_input_mouse_wheel = 4
// remote_play_input_key_down is a Remote Play key press.
pub const remote_play_input_key_down = 5
// remote_play_input_key_up is a Remote Play key release.
pub const remote_play_input_key_up = 6
// remote_play_mouse_button_left is the left Remote Play mouse button.
pub const remote_play_mouse_button_left = 0x0001
// remote_play_mouse_button_right is the right Remote Play mouse button.
pub const remote_play_mouse_button_right = 0x0002
// remote_play_mouse_button_middle is the middle Remote Play mouse button.
pub const remote_play_mouse_button_middle = 0x0010
// remote_play_mouse_button_x1 is the first extra Remote Play mouse button.
pub const remote_play_mouse_button_x1 = 0x0020
// remote_play_mouse_button_x2 is the second extra Remote Play mouse button.
pub const remote_play_mouse_button_x2 = 0x0040
// remote_play_mouse_wheel_up is an upward Remote Play mouse wheel tick.
pub const remote_play_mouse_wheel_up = 1
// remote_play_mouse_wheel_down is a downward Remote Play mouse wheel tick.
pub const remote_play_mouse_wheel_down = 2
// remote_play_mouse_wheel_left is a leftward Remote Play mouse wheel tick.
pub const remote_play_mouse_wheel_left = 3
// remote_play_mouse_wheel_right is a rightward Remote Play mouse wheel tick.
pub const remote_play_mouse_wheel_right = 4
// remote_play_key_modifier_none means no Remote Play key modifiers are active.
pub const remote_play_key_modifier_none = 0x0000
// remote_play_key_modifier_left_shift is the left Shift Remote Play modifier.
pub const remote_play_key_modifier_left_shift = 0x0001
// remote_play_key_modifier_right_shift is the right Shift Remote Play modifier.
pub const remote_play_key_modifier_right_shift = 0x0002
// remote_play_key_modifier_left_control is the left Control Remote Play modifier.
pub const remote_play_key_modifier_left_control = 0x0040
// remote_play_key_modifier_right_control is the right Control Remote Play modifier.
pub const remote_play_key_modifier_right_control = 0x0080
// remote_play_key_modifier_left_alt is the left Alt Remote Play modifier.
pub const remote_play_key_modifier_left_alt = 0x0100
// remote_play_key_modifier_right_alt is the right Alt Remote Play modifier.
pub const remote_play_key_modifier_right_alt = 0x0200
// remote_play_key_modifier_left_gui is the left GUI Remote Play modifier.
pub const remote_play_key_modifier_left_gui = 0x0400
// remote_play_key_modifier_right_gui is the right GUI Remote Play modifier.
pub const remote_play_key_modifier_right_gui = 0x0800
// remote_play_key_modifier_num_lock is the Num Lock Remote Play modifier.
pub const remote_play_key_modifier_num_lock = 0x1000
// remote_play_key_modifier_caps_lock is the Caps Lock Remote Play modifier.
pub const remote_play_key_modifier_caps_lock = 0x2000
// remote_play_key_modifier_mask is the mask of all Remote Play key modifiers.
pub const remote_play_key_modifier_mask = 0xFFFF
// remote_play_scancode_unknown is an unknown Remote Play USB scancode.
pub const remote_play_scancode_unknown = 0
// remote_play_scancode_a is the A key USB scancode.
pub const remote_play_scancode_a = 4
// remote_play_scancode_b is the B key USB scancode.
pub const remote_play_scancode_b = 5
// remote_play_scancode_c is the C key USB scancode.
pub const remote_play_scancode_c = 6
// remote_play_scancode_d is the D key USB scancode.
pub const remote_play_scancode_d = 7
// remote_play_scancode_e is the E key USB scancode.
pub const remote_play_scancode_e = 8
// remote_play_scancode_f is the F key USB scancode.
pub const remote_play_scancode_f = 9
// remote_play_scancode_g is the G key USB scancode.
pub const remote_play_scancode_g = 10
// remote_play_scancode_h is the H key USB scancode.
pub const remote_play_scancode_h = 11
// remote_play_scancode_i is the I key USB scancode.
pub const remote_play_scancode_i = 12
// remote_play_scancode_j is the J key USB scancode.
pub const remote_play_scancode_j = 13
// remote_play_scancode_k is the K key USB scancode.
pub const remote_play_scancode_k = 14
// remote_play_scancode_l is the L key USB scancode.
pub const remote_play_scancode_l = 15
// remote_play_scancode_m is the M key USB scancode.
pub const remote_play_scancode_m = 16
// remote_play_scancode_n is the N key USB scancode.
pub const remote_play_scancode_n = 17
// remote_play_scancode_o is the O key USB scancode.
pub const remote_play_scancode_o = 18
// remote_play_scancode_p is the P key USB scancode.
pub const remote_play_scancode_p = 19
// remote_play_scancode_q is the Q key USB scancode.
pub const remote_play_scancode_q = 20
// remote_play_scancode_r is the R key USB scancode.
pub const remote_play_scancode_r = 21
// remote_play_scancode_s is the S key USB scancode.
pub const remote_play_scancode_s = 22
// remote_play_scancode_t is the T key USB scancode.
pub const remote_play_scancode_t = 23
// remote_play_scancode_u is the U key USB scancode.
pub const remote_play_scancode_u = 24
// remote_play_scancode_v is the V key USB scancode.
pub const remote_play_scancode_v = 25
// remote_play_scancode_w is the W key USB scancode.
pub const remote_play_scancode_w = 26
// remote_play_scancode_x is the X key USB scancode.
pub const remote_play_scancode_x = 27
// remote_play_scancode_y is the Y key USB scancode.
pub const remote_play_scancode_y = 28
// remote_play_scancode_z is the Z key USB scancode.
pub const remote_play_scancode_z = 29
// remote_play_scancode_1 is the 1 key USB scancode.
pub const remote_play_scancode_1 = 30
// remote_play_scancode_2 is the 2 key USB scancode.
pub const remote_play_scancode_2 = 31
// remote_play_scancode_3 is the 3 key USB scancode.
pub const remote_play_scancode_3 = 32
// remote_play_scancode_4 is the 4 key USB scancode.
pub const remote_play_scancode_4 = 33
// remote_play_scancode_5 is the 5 key USB scancode.
pub const remote_play_scancode_5 = 34
// remote_play_scancode_6 is the 6 key USB scancode.
pub const remote_play_scancode_6 = 35
// remote_play_scancode_7 is the 7 key USB scancode.
pub const remote_play_scancode_7 = 36
// remote_play_scancode_8 is the 8 key USB scancode.
pub const remote_play_scancode_8 = 37
// remote_play_scancode_9 is the 9 key USB scancode.
pub const remote_play_scancode_9 = 38
// remote_play_scancode_0 is the 0 key USB scancode.
pub const remote_play_scancode_0 = 39
// remote_play_scancode_return is the Return key USB scancode.
pub const remote_play_scancode_return = 40
// remote_play_scancode_escape is the Escape key USB scancode.
pub const remote_play_scancode_escape = 41
// remote_play_scancode_backspace is the Backspace key USB scancode.
pub const remote_play_scancode_backspace = 42
// remote_play_scancode_tab is the Tab key USB scancode.
pub const remote_play_scancode_tab = 43
// remote_play_scancode_space is the Space key USB scancode.
pub const remote_play_scancode_space = 44
// remote_play_scancode_minus is the Minus key USB scancode.
pub const remote_play_scancode_minus = 45
// remote_play_scancode_equals is the Equals key USB scancode.
pub const remote_play_scancode_equals = 46
// remote_play_scancode_left_bracket is the Left Bracket key USB scancode.
pub const remote_play_scancode_left_bracket = 47
// remote_play_scancode_right_bracket is the Right Bracket key USB scancode.
pub const remote_play_scancode_right_bracket = 48
// remote_play_scancode_backslash is the Backslash key USB scancode.
pub const remote_play_scancode_backslash = 49
// remote_play_scancode_semicolon is the Semicolon key USB scancode.
pub const remote_play_scancode_semicolon = 51
// remote_play_scancode_apostrophe is the Apostrophe key USB scancode.
pub const remote_play_scancode_apostrophe = 52
// remote_play_scancode_grave is the Grave key USB scancode.
pub const remote_play_scancode_grave = 53
// remote_play_scancode_comma is the Comma key USB scancode.
pub const remote_play_scancode_comma = 54
// remote_play_scancode_period is the Period key USB scancode.
pub const remote_play_scancode_period = 55
// remote_play_scancode_slash is the Slash key USB scancode.
pub const remote_play_scancode_slash = 56
// remote_play_scancode_caps_lock is the Caps Lock key USB scancode.
pub const remote_play_scancode_caps_lock = 57
// remote_play_scancode_f1 is the F1 key USB scancode.
pub const remote_play_scancode_f1 = 58
// remote_play_scancode_f2 is the F2 key USB scancode.
pub const remote_play_scancode_f2 = 59
// remote_play_scancode_f3 is the F3 key USB scancode.
pub const remote_play_scancode_f3 = 60
// remote_play_scancode_f4 is the F4 key USB scancode.
pub const remote_play_scancode_f4 = 61
// remote_play_scancode_f5 is the F5 key USB scancode.
pub const remote_play_scancode_f5 = 62
// remote_play_scancode_f6 is the F6 key USB scancode.
pub const remote_play_scancode_f6 = 63
// remote_play_scancode_f7 is the F7 key USB scancode.
pub const remote_play_scancode_f7 = 64
// remote_play_scancode_f8 is the F8 key USB scancode.
pub const remote_play_scancode_f8 = 65
// remote_play_scancode_f9 is the F9 key USB scancode.
pub const remote_play_scancode_f9 = 66
// remote_play_scancode_f10 is the F10 key USB scancode.
pub const remote_play_scancode_f10 = 67
// remote_play_scancode_f11 is the F11 key USB scancode.
pub const remote_play_scancode_f11 = 68
// remote_play_scancode_f12 is the F12 key USB scancode.
pub const remote_play_scancode_f12 = 69
// remote_play_scancode_insert is the Insert key USB scancode.
pub const remote_play_scancode_insert = 73
// remote_play_scancode_home is the Home key USB scancode.
pub const remote_play_scancode_home = 74
// remote_play_scancode_page_up is the Page Up key USB scancode.
pub const remote_play_scancode_page_up = 75
// remote_play_scancode_delete is the Delete key USB scancode.
pub const remote_play_scancode_delete = 76
// remote_play_scancode_end is the End key USB scancode.
pub const remote_play_scancode_end = 77
// remote_play_scancode_page_down is the Page Down key USB scancode.
pub const remote_play_scancode_page_down = 78
// remote_play_scancode_right is the Right Arrow key USB scancode.
pub const remote_play_scancode_right = 79
// remote_play_scancode_left is the Left Arrow key USB scancode.
pub const remote_play_scancode_left = 80
// remote_play_scancode_down is the Down Arrow key USB scancode.
pub const remote_play_scancode_down = 81
// remote_play_scancode_up is the Up Arrow key USB scancode.
pub const remote_play_scancode_up = 82
// remote_play_scancode_keypad_divide is the keypad Divide USB scancode.
pub const remote_play_scancode_keypad_divide = 84
// remote_play_scancode_keypad_multiply is the keypad Multiply USB scancode.
pub const remote_play_scancode_keypad_multiply = 85
// remote_play_scancode_keypad_minus is the keypad Minus USB scancode.
pub const remote_play_scancode_keypad_minus = 86
// remote_play_scancode_keypad_plus is the keypad Plus USB scancode.
pub const remote_play_scancode_keypad_plus = 87
// remote_play_scancode_keypad_enter is the keypad Enter USB scancode.
pub const remote_play_scancode_keypad_enter = 88
// remote_play_scancode_keypad_1 is the keypad 1 USB scancode.
pub const remote_play_scancode_keypad_1 = 89
// remote_play_scancode_keypad_2 is the keypad 2 USB scancode.
pub const remote_play_scancode_keypad_2 = 90
// remote_play_scancode_keypad_3 is the keypad 3 USB scancode.
pub const remote_play_scancode_keypad_3 = 91
// remote_play_scancode_keypad_4 is the keypad 4 USB scancode.
pub const remote_play_scancode_keypad_4 = 92
// remote_play_scancode_keypad_5 is the keypad 5 USB scancode.
pub const remote_play_scancode_keypad_5 = 93
// remote_play_scancode_keypad_6 is the keypad 6 USB scancode.
pub const remote_play_scancode_keypad_6 = 94
// remote_play_scancode_keypad_7 is the keypad 7 USB scancode.
pub const remote_play_scancode_keypad_7 = 95
// remote_play_scancode_keypad_8 is the keypad 8 USB scancode.
pub const remote_play_scancode_keypad_8 = 96
// remote_play_scancode_keypad_9 is the keypad 9 USB scancode.
pub const remote_play_scancode_keypad_9 = 97
// remote_play_scancode_keypad_0 is the keypad 0 USB scancode.
pub const remote_play_scancode_keypad_0 = 98
// remote_play_scancode_keypad_period is the keypad Period USB scancode.
pub const remote_play_scancode_keypad_period = 99
// remote_play_scancode_left_control is the left Control USB scancode.
pub const remote_play_scancode_left_control = 224
// remote_play_scancode_left_shift is the left Shift USB scancode.
pub const remote_play_scancode_left_shift = 225
// remote_play_scancode_left_alt is the left Alt USB scancode.
pub const remote_play_scancode_left_alt = 226
// remote_play_scancode_left_gui is the left GUI USB scancode.
pub const remote_play_scancode_left_gui = 227
// remote_play_scancode_right_control is the right Control USB scancode.
pub const remote_play_scancode_right_control = 228
// remote_play_scancode_right_shift is the right Shift USB scancode.
pub const remote_play_scancode_right_shift = 229
// remote_play_scancode_right_alt is the right Alt USB scancode.
pub const remote_play_scancode_right_alt = 230
// remote_play_scancode_right_gui is the right GUI USB scancode.
pub const remote_play_scancode_right_gui = 231

// RemotePlayResolution is the pixel size of a Remote Play client display.
pub struct RemotePlayResolution {
pub:
	width  int
	height int
}

// RemotePlayInput is one mouse or keyboard event from a Remote Play Together session.
pub struct RemotePlayInput {
pub:
	session_id      u32
	kind            i32
	mouse_absolute  bool
	mouse_x         f32
	mouse_y         f32
	mouse_delta_x   i32
	mouse_delta_y   i32
	mouse_button    i32
	wheel_direction i32
	wheel_amount    f32
	key_scancode    i32
	key_modifiers   u32
	keycode         u32
}

const remote_play_input_size = 64
const remote_play_input_union = 8

type SteamAPISteamRemotePlayFn = fn () voidptr
type SteamAPIISteamRemotePlayGetSessionCountFn = fn (voidptr) u32
type SteamAPIISteamRemotePlayGetSessionIDFn = fn (voidptr, i32) u32
type SteamAPIISteamRemotePlayBSessionRemotePlayTogetherFn = fn (voidptr, u32) bool
type SteamAPIISteamRemotePlayGetSessionSteamIDFn = fn (voidptr, u32) u64
type SteamAPIISteamRemotePlayGetSessionGuestIDFn = fn (voidptr, u32) u32
type SteamAPIISteamRemotePlayGetSessionAvatarFn = fn (voidptr, u32) i32
type SteamAPIISteamRemotePlayGetSessionClientNameFn = fn (voidptr, u32) &char
type SteamAPIISteamRemotePlayGetSessionClientFormFactorFn = fn (voidptr, u32) i32
type SteamAPIISteamRemotePlayBGetSessionClientResolutionFn = fn (voidptr, u32, &i32, &i32) bool
type SteamAPIISteamRemotePlayShowRemotePlayTogetherUIFn = fn (voidptr) bool
type SteamAPIISteamRemotePlayBSendRemotePlayTogetherInviteFn = fn (voidptr, u64) bool
type SteamAPIISteamRemotePlayBEnableRemotePlayTogetherDirectInputFn = fn (voidptr) bool
type SteamAPIISteamRemotePlayDisableRemotePlayTogetherDirectInputFn = fn (voidptr)
type SteamAPIISteamRemotePlayGetInputFn = fn (voidptr, voidptr, u32) u32
type SteamAPIISteamRemotePlaySetMouseVisibilityFn = fn (voidptr, u32, bool)
type SteamAPIISteamRemotePlaySetMousePositionFn = fn (voidptr, u32, f32, f32)
type SteamAPIISteamRemotePlayCreateMouseCursorFn = fn (voidptr, i32, i32, i32, i32, voidptr, i32) u32
type SteamAPIISteamRemotePlaySetMouseCursorFn = fn (voidptr, u32, u32)

// get_remote_play_session_count returns the number of connected Remote Play sessions.
pub fn get_remote_play_session_count() !u32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionCountFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSessionCount')!)
	return func(remote_play)
}

// get_remote_play_session_id returns the Remote Play session ID at the given index.
pub fn get_remote_play_session_id(index i32) !u32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionIDFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSessionID')!)
	session_id := func(remote_play, index)
	if session_id == 0 {
		return error('Steam Remote Play session ${index} is unavailable')
	}
	return session_id
}

// is_remote_play_together_session reports whether the session joined through Remote Play Together.
pub fn is_remote_play_together_session(session_id u32) !bool {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayBSessionRemotePlayTogetherFn(bridge.sym('SteamAPI_ISteamRemotePlay_BSessionRemotePlayTogether')!)
	return func(remote_play, session_id)
}

// get_remote_play_session_steam_id returns the Steam ID of a Remote Play session user.
pub fn get_remote_play_session_steam_id(session_id u32) !u64 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionSteamIDFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSessionSteamID')!)
	steam_id := func(remote_play, session_id)
	if steam_id == 0 {
		return error('Steam Remote Play session user is unavailable')
	}
	return steam_id
}

// get_remote_play_session_guest_id returns the Remote Play Together guest ID of a session.
pub fn get_remote_play_session_guest_id(session_id u32) !u32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionGuestIDFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSessionGuestID')!)
	return func(remote_play, session_id)
}

// get_small_remote_play_session_avatar returns the 32x32 avatar handle of a Remote Play session.
pub fn get_small_remote_play_session_avatar(session_id u32) !i32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionAvatarFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSmallSessionAvatar')!)
	return func(remote_play, session_id)
}

// get_medium_remote_play_session_avatar returns the 64x64 avatar handle of a Remote Play session.
pub fn get_medium_remote_play_session_avatar(session_id u32) !i32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionAvatarFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetMediumSessionAvatar')!)
	return func(remote_play, session_id)
}

// get_large_remote_play_session_avatar returns the 184x184 avatar handle of a Remote Play session.
pub fn get_large_remote_play_session_avatar(session_id u32) !i32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionAvatarFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetLargeSessionAvatar')!)
	return func(remote_play, session_id)
}

// get_remote_play_session_client_name returns the device name of a Remote Play session.
pub fn get_remote_play_session_client_name(session_id u32) !string {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionClientNameFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSessionClientName')!)
	name := func(remote_play, session_id)
	if isnil(name) {
		return error('Steam Remote Play client name is unavailable')
	}
	return native_cstring(name)
}

// get_remote_play_session_client_form_factor returns the form factor of a Remote Play client.
pub fn get_remote_play_session_client_form_factor(session_id u32) !i32 {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetSessionClientFormFactorFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetSessionClientFormFactor')!)
	return func(remote_play, session_id)
}

// get_remote_play_session_client_resolution returns the display size of a Remote Play client.
pub fn get_remote_play_session_client_resolution(session_id u32) !RemotePlayResolution {
	remote_play := steam_remote_play()!
	mut width := i32(0)
	mut height := i32(0)
	func := SteamAPIISteamRemotePlayBGetSessionClientResolutionFn(bridge.sym('SteamAPI_ISteamRemotePlay_BGetSessionClientResolution')!)
	if !func(remote_play, session_id, &width, &height) {
		return error('Steam Remote Play client resolution is unavailable')
	}
	return RemotePlayResolution{
		width:  int(width)
		height: int(height)
	}
}

// show_remote_play_together_ui opens the Remote Play Together overlay UI.
pub fn show_remote_play_together_ui() !bool {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayShowRemotePlayTogetherUIFn(bridge.sym('SteamAPI_ISteamRemotePlay_ShowRemotePlayTogetherUI')!)
	return func(remote_play)
}

// send_remote_play_together_invite invites a friend, or creates a guest invite when steam_id is 0.
pub fn send_remote_play_together_invite(steam_id u64) !bool {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayBSendRemotePlayTogetherInviteFn(bridge.sym('SteamAPI_ISteamRemotePlay_BSendRemotePlayTogetherInvite')!)
	return func(remote_play, steam_id)
}

// enable_remote_play_together_direct_input routes Remote Play Together mouse and keyboard input to get_remote_play_input.
pub fn enable_remote_play_together_direct_input() !bool {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayBEnableRemotePlayTogetherDirectInputFn(bridge.sym('SteamAPI_ISteamRemotePlay_BEnableRemotePlayTogetherDirectInput')!)
	return func(remote_play)
}

// disable_remote_play_together_direct_input merges Remote Play Together mouse and keyboard input with local input.
pub fn disable_remote_play_together_direct_input() ! {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayDisableRemotePlayTogetherDirectInputFn(bridge.sym('SteamAPI_ISteamRemotePlay_DisableRemotePlayTogetherDirectInput')!)
	func(remote_play)
}

// get_remote_play_input returns pending Remote Play Together mouse and keyboard events.
pub fn get_remote_play_input() ![]RemotePlayInput {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayGetInputFn(bridge.sym('SteamAPI_ISteamRemotePlay_GetInput')!)
	available := func(remote_play, unsafe { nil }, 0)
	if available == 0 {
		return []RemotePlayInput{}
	}
	mut raw := []u8{len: int(available) * remote_play_input_size}
	copied := func(remote_play, raw.data, available)
	count := if copied < available { copied } else { available }
	mut events := []RemotePlayInput{cap: int(count)}
	for i in 0 .. int(count) {
		events << parse_remote_play_input(raw, i * remote_play_input_size)
	}
	return events
}

// set_remote_play_mouse_visibility sets whether a Remote Play session shows the mouse cursor.
pub fn set_remote_play_mouse_visibility(session_id u32, visible bool) ! {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlaySetMouseVisibilityFn(bridge.sym('SteamAPI_ISteamRemotePlay_SetMouseVisibility')!)
	func(remote_play, session_id, visible)
}

// set_remote_play_mouse_position warps a Remote Play session cursor to a normalized window position.
pub fn set_remote_play_mouse_position(session_id u32, x f32, y f32) ! {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlaySetMousePositionFn(bridge.sym('SteamAPI_ISteamRemotePlay_SetMousePosition')!)
	func(remote_play, session_id, x, y)
}

// create_remote_play_mouse_cursor creates a Remote Play cursor from BGRA pixels.
pub fn create_remote_play_mouse_cursor(width int, height int, hot_x int, hot_y int, pixels []u8, pitch int) !u32 {
	if width <= 0 || height <= 0 {
		return error('Steam Remote Play cursor size is invalid')
	}
	row := if pitch == 0 { width * 4 } else { pitch }
	if row < width * 4 || pixels.len < height * row {
		return error('Steam Remote Play cursor pixels are incomplete')
	}
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlayCreateMouseCursorFn(bridge.sym('SteamAPI_ISteamRemotePlay_CreateMouseCursor')!)
	return func(remote_play, i32(width), i32(height), i32(hot_x), i32(hot_y), pixels.data, i32(pitch))
}

// set_remote_play_mouse_cursor sets the mouse cursor of a Remote Play session.
pub fn set_remote_play_mouse_cursor(session_id u32, cursor_id u32) ! {
	remote_play := steam_remote_play()!
	func := SteamAPIISteamRemotePlaySetMouseCursorFn(bridge.sym('SteamAPI_ISteamRemotePlay_SetMouseCursor')!)
	func(remote_play, session_id, cursor_id)
}

fn steam_remote_play() !voidptr {
	func := SteamAPISteamRemotePlayFn(bridge.sym('SteamAPI_SteamRemotePlay_v004')!)
	remote_play := func()
	if isnil(remote_play) {
		return error('Steam is not initialized')
	}
	return remote_play
}

fn parse_remote_play_input(data []u8, offset int) RemotePlayInput {
	kind := callback_i32(data, offset + 4)
	payload := offset + remote_play_input_union
	mut mouse_absolute := false
	mut mouse_x := f32(0)
	mut mouse_y := f32(0)
	mut mouse_delta_x := i32(0)
	mut mouse_delta_y := i32(0)
	mut mouse_button := i32(0)
	mut wheel_direction := i32(0)
	mut wheel_amount := f32(0)
	mut key_scancode := i32(0)
	mut key_modifiers := u32(0)
	mut keycode := u32(0)
	if kind == remote_play_input_mouse_motion {
		mouse_absolute = data[payload] != 0
		mouse_x = callback_f32(data, payload + 4)
		mouse_y = callback_f32(data, payload + 8)
		mouse_delta_x = callback_i32(data, payload + 12)
		mouse_delta_y = callback_i32(data, payload + 16)
	} else if kind == remote_play_input_mouse_button_down
		|| kind == remote_play_input_mouse_button_up {
		mouse_button = callback_i32(data, payload)
	} else if kind == remote_play_input_mouse_wheel {
		wheel_direction = callback_i32(data, payload)
		wheel_amount = callback_f32(data, payload + 4)
	} else if kind == remote_play_input_key_down || kind == remote_play_input_key_up {
		key_scancode = callback_i32(data, payload)
		key_modifiers = callback_u32(data, payload + 4)
		keycode = callback_u32(data, payload + 8)
	}
	return RemotePlayInput{
		session_id:      callback_u32(data, offset)
		kind:            kind
		mouse_absolute:  mouse_absolute
		mouse_x:         mouse_x
		mouse_y:         mouse_y
		mouse_delta_x:   mouse_delta_x
		mouse_delta_y:   mouse_delta_y
		mouse_button:    mouse_button
		wheel_direction: wheel_direction
		wheel_amount:    wheel_amount
		key_scancode:    key_scancode
		key_modifiers:   key_modifiers
		keycode:         keycode
	}
}
