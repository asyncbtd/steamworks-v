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

// input_max_count is the maximum number of connected Steam Input devices.
pub const input_max_count = 16
// input_max_origins is the maximum number of origins returned for an action.
pub const input_max_origins = 8
// input_max_active_layers is the maximum number of active action set layers.
pub const input_max_active_layers = 16
// input_handle_all_controllers targets every connected Steam Input device.
pub const input_handle_all_controllers = u64(0xffffffffffffffff)
// input_type_unknown is an unknown Steam Input device type.
pub const input_type_unknown = 0
// input_type_steam_controller is the original Steam Controller.
pub const input_type_steam_controller = 1
// input_type_xbox_360 is an Xbox 360 controller.
pub const input_type_xbox_360 = 2
// input_type_xbox_one is an Xbox One controller.
pub const input_type_xbox_one = 3
// input_type_generic_gamepad is a generic DirectInput gamepad.
pub const input_type_generic_gamepad = 4
// input_type_ps4 is a PlayStation 4 controller.
pub const input_type_ps4 = 5
// input_type_switch_pro is a Nintendo Switch Pro controller.
pub const input_type_switch_pro = 10
// input_type_ps5 is a PlayStation 5 controller.
pub const input_type_ps5 = 13
// input_type_steam_deck is a Steam Deck controller.
pub const input_type_steam_deck = 14
// input_glyph_small is a 32x32 action origin glyph.
pub const input_glyph_small = 0
// input_glyph_medium is a 128x128 action origin glyph.
pub const input_glyph_medium = 1
// input_glyph_large is a 256x256 action origin glyph.
pub const input_glyph_large = 2
// input_led_set_color sets the controller LED color.
pub const input_led_set_color = u32(0)
// input_led_restore_user_default restores the user's controller LED color.
pub const input_led_restore_user_default = u32(1)
// input_haptic_left is the left haptic location.
pub const input_haptic_left = 1
// input_haptic_right is the right haptic location.
pub const input_haptic_right = 2
// input_haptic_both is both haptic locations.
pub const input_haptic_both = 3
// input_pad_left is the left Steam Controller pad.
pub const input_pad_left = 0
// input_pad_right is the right Steam Controller pad.
pub const input_pad_right = 1
// input_pad_both is both Steam Controller pads.
pub const input_pad_both = 2
// dualsense_trigger_effect_size is the byte size of ScePadTriggerEffectParam.
pub const dualsense_trigger_effect_size = 120
// input_action_event_digital is a digital Steam Input action event.
pub const input_action_event_digital = 0
// input_action_event_analog is an analog Steam Input action event.
pub const input_action_event_analog = 1

// InputDigitalActionData is the current state of a digital Steam Input action.
pub struct InputDigitalActionData {
pub:
	state  bool
	active bool
}

// InputAnalogActionData is the current state of an analog Steam Input action.
pub struct InputAnalogActionData {
pub:
	mode   i32
	x      f32
	y      f32
	active bool
}

// InputMotionData is the current motion sensor state of a Steam Input device.
pub struct InputMotionData {
pub:
	rot_quat_x  f32
	rot_quat_y  f32
	rot_quat_z  f32
	rot_quat_w  f32
	pos_accel_x f32
	pos_accel_y f32
	pos_accel_z f32
	rot_vel_x   f32
	rot_vel_y   f32
	rot_vel_z   f32
}

// InputBindingRevision is the major and minor revision of a device binding.
pub struct InputBindingRevision {
pub:
	major i32
	minor i32
}

// InputActionEvent is a Steam Input action state change.
pub struct InputActionEvent {
pub:
	controller    u64
	event_type    i32
	action        u64
	digital_state bool
	analog_mode   i32
	analog_x      f32
	analog_y      f32
	active        bool
}

type SteamAPISteamInputFn = fn () voidptr
type SteamAPIISteamInputInitFn = fn (voidptr, bool) bool
type SteamAPIISteamInputShutdownFn = fn (voidptr) bool
type SteamAPIISteamInputSetInputActionManifestFilePathFn = fn (voidptr, &char) bool
type SteamAPIISteamInputRunFrameFn = fn (voidptr, bool)
type SteamAPIISteamInputBWaitForDataFn = fn (voidptr, bool, u32) bool
type SteamAPIISteamInputBNewDataAvailableFn = fn (voidptr) bool
type SteamAPIISteamInputGetConnectedControllersFn = fn (voidptr, &u64) i32
type SteamAPIISteamInputEnableDeviceCallbacksFn = fn (voidptr)
type SteamAPIISteamInputGetActionSetHandleFn = fn (voidptr, &char) u64
type SteamAPIISteamInputActivateActionSetFn = fn (voidptr, u64, u64)
type SteamAPIISteamInputGetCurrentActionSetFn = fn (voidptr, u64) u64
type SteamAPIISteamInputActivateActionSetLayerFn = fn (voidptr, u64, u64)
type SteamAPIISteamInputDeactivateActionSetLayerFn = fn (voidptr, u64, u64)
type SteamAPIISteamInputDeactivateAllActionSetLayersFn = fn (voidptr, u64)
type SteamAPIISteamInputGetActiveActionSetLayersFn = fn (voidptr, u64, &u64) i32
type SteamAPIISteamInputGetDigitalActionHandleFn = fn (voidptr, &char) u64
type SteamAPIISteamInputGetDigitalActionOriginsFn = fn (voidptr, u64, u64, u64, &i32) i32
type SteamAPIISteamInputGetStringForDigitalActionNameFn = fn (voidptr, u64) &char
type SteamAPIISteamInputGetAnalogActionHandleFn = fn (voidptr, &char) u64
type SteamAPIISteamInputGetAnalogActionOriginsFn = fn (voidptr, u64, u64, u64, &i32) i32
type SteamAPIISteamInputGetGlyphPNGForActionOriginFn = fn (voidptr, i32, i32, u32) &char
type SteamAPIISteamInputGetGlyphSVGForActionOriginFn = fn (voidptr, i32, u32) &char
type SteamAPIISteamInputGetGlyphForActionOriginLegacyFn = fn (voidptr, i32) &char
type SteamAPIISteamInputGetStringForActionOriginFn = fn (voidptr, i32) &char
type SteamAPIISteamInputGetStringForAnalogActionNameFn = fn (voidptr, u64) &char
type SteamAPIISteamInputStopAnalogActionMomentumFn = fn (voidptr, u64, u64)
type SteamAPIISteamInputTriggerVibrationFn = fn (voidptr, u64, u16, u16)
type SteamAPIISteamInputTriggerVibrationExtendedFn = fn (voidptr, u64, u16, u16, u16, u16)
type SteamAPIISteamInputTriggerSimpleHapticEventFn = fn (voidptr, u64, i32, u8, i8, u8, i8)
type SteamAPIISteamInputSetLEDColorFn = fn (voidptr, u64, u8, u8, u8, u32)
type SteamAPIISteamInputLegacyTriggerHapticPulseFn = fn (voidptr, u64, i32, u16)
type SteamAPIISteamInputLegacyTriggerRepeatedHapticPulseFn = fn (voidptr, u64, i32, u16, u16, u16, u32)
type SteamAPIISteamInputShowBindingPanelFn = fn (voidptr, u64) bool
type SteamAPIISteamInputGetInputTypeForHandleFn = fn (voidptr, u64) i32
type SteamAPIISteamInputGetControllerForGamepadIndexFn = fn (voidptr, i32) u64
type SteamAPIISteamInputGetGamepadIndexForControllerFn = fn (voidptr, u64) i32
type SteamAPIISteamInputGetStringForXboxOriginFn = fn (voidptr, i32) &char
type SteamAPIISteamInputGetGlyphForXboxOriginFn = fn (voidptr, i32) &char
type SteamAPIISteamInputGetActionOriginFromXboxOriginFn = fn (voidptr, u64, i32) i32
type SteamAPIISteamInputTranslateActionOriginFn = fn (voidptr, i32, i32) i32
type SteamAPIISteamInputGetDeviceBindingRevisionFn = fn (voidptr, u64, &i32, &i32) bool
type SteamAPIISteamInputGetRemotePlaySessionIDFn = fn (voidptr, u64) u32
type SteamAPIISteamInputGetSessionInputConfigurationSettingsFn = fn (voidptr) u16
type SteamAPIISteamInputSetDualSenseTriggerEffectFn = fn (voidptr, u64, voidptr)
type SteamAPIISteamInputEnableActionEventCallbacksFn = fn (voidptr, voidptr)

fn C.steam_input_get_digital_action_data(voidptr, voidptr, u64, u64, &u8, &u8)
fn C.steam_input_get_analog_action_data(voidptr, voidptr, u64, u64, &i32, &f32, &f32, &u8)
fn C.steam_input_get_motion_data(voidptr, voidptr, u64, &f32, &f32, &f32)
fn C.steam_input_action_event_queue_clear()
fn C.steam_input_action_event_hook(voidptr)
fn C.steam_input_action_event_queue_pop(&u64, &i32, &u64, &i32, &f32, &f32, &u8, &u8) int

// initialize_input starts the Steam Input interface.
pub fn initialize_input(explicit_run_frame bool) !bool {
	input := steam_input()!
	func := SteamAPIISteamInputInitFn(bridge.sym('SteamAPI_ISteamInput_Init')!)
	return func(input, explicit_run_frame)
}

// shutdown_input releases the Steam Input interface.
pub fn shutdown_input() !bool {
	input := steam_input()!
	clear_input_action_event_callbacks(input)
	func := SteamAPIISteamInputShutdownFn(bridge.sym('SteamAPI_ISteamInput_Shutdown')!)
	return func(input)
}

// set_input_action_manifest_file_path sets the absolute path of the action manifest.
pub fn set_input_action_manifest_file_path(path string) !bool {
	input := steam_input()!
	func := SteamAPIISteamInputSetInputActionManifestFilePathFn(bridge.sym('SteamAPI_ISteamInput_SetInputActionManifestFilePath')!)
	return func(input, path.str)
}

// run_input_frame updates Steam Input state for the current frame.
pub fn run_input_frame() ! {
	input := steam_input()!
	func := SteamAPIISteamInputRunFrameFn(bridge.sym('SteamAPI_ISteamInput_RunFrame')!)
	func(input, true)
}

// wait_for_input_data waits until Steam Input has new data or the timeout expires.
pub fn wait_for_input_data(wait_forever bool, timeout_ms u32) !bool {
	input := steam_input()!
	func := SteamAPIISteamInputBWaitForDataFn(bridge.sym('SteamAPI_ISteamInput_BWaitForData')!)
	return func(input, wait_forever, timeout_ms)
}

// input_new_data_available reports whether Steam Input received new data.
pub fn input_new_data_available() !bool {
	input := steam_input()!
	func := SteamAPIISteamInputBNewDataAvailableFn(bridge.sym('SteamAPI_ISteamInput_BNewDataAvailable')!)
	return func(input)
}

// get_connected_input_controllers returns handles of currently connected Steam Input devices.
pub fn get_connected_input_controllers() ![]u64 {
	input := steam_input()!
	mut handles := []u64{len: input_max_count}
	func := SteamAPIISteamInputGetConnectedControllersFn(bridge.sym('SteamAPI_ISteamInput_GetConnectedControllers')!)
	count := func(input, handles.data)
	if count <= 0 {
		return []u64{}
	}
	return handles[..count].clone()
}

// enable_input_device_callbacks enables connect and disconnect callbacks for Steam Input devices.
pub fn enable_input_device_callbacks() ! {
	input := steam_input()!
	func := SteamAPIISteamInputEnableDeviceCallbacksFn(bridge.sym('SteamAPI_ISteamInput_EnableDeviceCallbacks')!)
	func(input)
}

// enable_input_action_event_callbacks installs a C hook that queues Steam Input action events.
pub fn enable_input_action_event_callbacks() ! {
	input := steam_input()!
	C.steam_input_action_event_queue_clear()
	func := SteamAPIISteamInputEnableActionEventCallbacksFn(bridge.sym('SteamAPI_ISteamInput_EnableActionEventCallbacks')!)
	func(input, voidptr(C.steam_input_action_event_hook))
}

// next_input_action_event returns the next queued Steam Input action event, if any.
pub fn next_input_action_event() ?InputActionEvent {
	mut controller := u64(0)
	mut event_type := i32(0)
	mut action := u64(0)
	mut analog_mode := i32(0)
	mut analog_x := f32(0)
	mut analog_y := f32(0)
	mut digital_state := u8(0)
	mut active := u8(0)
	if C.steam_input_action_event_queue_pop(&controller, &event_type, &action, &analog_mode,
		&analog_x, &analog_y, &digital_state, &active) == 0 {
		return none
	}
	return InputActionEvent{
		controller:    controller
		event_type:    event_type
		action:        action
		digital_state: digital_state != 0
		analog_mode:   analog_mode
		analog_x:      analog_x
		analog_y:      analog_y
		active:        active != 0
	}
}

// get_input_action_set_handle returns the handle of a named action set.
pub fn get_input_action_set_handle(name string) !u64 {
	input := steam_input()!
	func := SteamAPIISteamInputGetActionSetHandleFn(bridge.sym('SteamAPI_ISteamInput_GetActionSetHandle')!)
	return func(input, name.str)
}

// activate_input_action_set activates an action set for a controller.
pub fn activate_input_action_set(controller u64, action_set u64) ! {
	input := steam_input()!
	func := SteamAPIISteamInputActivateActionSetFn(bridge.sym('SteamAPI_ISteamInput_ActivateActionSet')!)
	func(input, controller, action_set)
}

// get_current_input_action_set returns the active action set for a controller.
pub fn get_current_input_action_set(controller u64) !u64 {
	input := steam_input()!
	func := SteamAPIISteamInputGetCurrentActionSetFn(bridge.sym('SteamAPI_ISteamInput_GetCurrentActionSet')!)
	return func(input, controller)
}

// activate_input_action_set_layer activates an action set layer for a controller.
pub fn activate_input_action_set_layer(controller u64, layer u64) ! {
	input := steam_input()!
	func := SteamAPIISteamInputActivateActionSetLayerFn(bridge.sym('SteamAPI_ISteamInput_ActivateActionSetLayer')!)
	func(input, controller, layer)
}

// deactivate_input_action_set_layer deactivates an action set layer for a controller.
pub fn deactivate_input_action_set_layer(controller u64, layer u64) ! {
	input := steam_input()!
	func := SteamAPIISteamInputDeactivateActionSetLayerFn(bridge.sym('SteamAPI_ISteamInput_DeactivateActionSetLayer')!)
	func(input, controller, layer)
}

// deactivate_all_input_action_set_layers deactivates every action set layer for a controller.
pub fn deactivate_all_input_action_set_layers(controller u64) ! {
	input := steam_input()!
	func := SteamAPIISteamInputDeactivateAllActionSetLayersFn(bridge.sym('SteamAPI_ISteamInput_DeactivateAllActionSetLayers')!)
	func(input, controller)
}

// get_active_input_action_set_layers returns the active action set layers for a controller.
pub fn get_active_input_action_set_layers(controller u64) ![]u64 {
	input := steam_input()!
	mut handles := []u64{len: input_max_active_layers}
	func := SteamAPIISteamInputGetActiveActionSetLayersFn(bridge.sym('SteamAPI_ISteamInput_GetActiveActionSetLayers')!)
	count := func(input, controller, handles.data)
	if count <= 0 {
		return []u64{}
	}
	return handles[..count].clone()
}

// get_input_digital_action_handle returns the handle of a named digital action.
pub fn get_input_digital_action_handle(name string) !u64 {
	input := steam_input()!
	func := SteamAPIISteamInputGetDigitalActionHandleFn(bridge.sym('SteamAPI_ISteamInput_GetDigitalActionHandle')!)
	return func(input, name.str)
}

// get_input_digital_action_data returns the current state of a digital action.
pub fn get_input_digital_action_data(controller u64, action u64) !InputDigitalActionData {
	input := steam_input()!
	func := bridge.sym('SteamAPI_ISteamInput_GetDigitalActionData')!
	mut state := u8(0)
	mut active := u8(0)
	C.steam_input_get_digital_action_data(func, input, controller, action, &state, &active)
	return InputDigitalActionData{
		state:  state != 0
		active: active != 0
	}
}

// get_input_digital_action_origins returns the origins currently bound to a digital action.
pub fn get_input_digital_action_origins(controller u64, action_set u64, action u64) ![]i32 {
	input := steam_input()!
	mut origins := []i32{len: input_max_origins}
	func := SteamAPIISteamInputGetDigitalActionOriginsFn(bridge.sym('SteamAPI_ISteamInput_GetDigitalActionOrigins')!)
	count := func(input, controller, action_set, action, origins.data)
	if count <= 0 {
		return []i32{}
	}
	return origins[..count].clone()
}

// get_string_for_input_digital_action_name returns the name of a digital action handle.
pub fn get_string_for_input_digital_action_name(action u64) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetStringForDigitalActionNameFn(bridge.sym('SteamAPI_ISteamInput_GetStringForDigitalActionName')!)
	return native_cstring(func(input, action))
}

// get_input_analog_action_handle returns the handle of a named analog action.
pub fn get_input_analog_action_handle(name string) !u64 {
	input := steam_input()!
	func := SteamAPIISteamInputGetAnalogActionHandleFn(bridge.sym('SteamAPI_ISteamInput_GetAnalogActionHandle')!)
	return func(input, name.str)
}

// get_input_analog_action_data returns the current state of an analog action.
pub fn get_input_analog_action_data(controller u64, action u64) !InputAnalogActionData {
	input := steam_input()!
	func := bridge.sym('SteamAPI_ISteamInput_GetAnalogActionData')!
	mut mode := i32(0)
	mut x := f32(0)
	mut y := f32(0)
	mut active := u8(0)
	C.steam_input_get_analog_action_data(func, input, controller, action, &mode, &x, &y,
		&active)
	return InputAnalogActionData{
		mode:   mode
		x:      x
		y:      y
		active: active != 0
	}
}

// get_input_analog_action_origins returns the origins currently bound to an analog action.
pub fn get_input_analog_action_origins(controller u64, action_set u64, action u64) ![]i32 {
	input := steam_input()!
	mut origins := []i32{len: input_max_origins}
	func := SteamAPIISteamInputGetAnalogActionOriginsFn(bridge.sym('SteamAPI_ISteamInput_GetAnalogActionOrigins')!)
	count := func(input, controller, action_set, action, origins.data)
	if count <= 0 {
		return []i32{}
	}
	return origins[..count].clone()
}

// get_glyph_png_for_input_action_origin returns the PNG path for an action origin glyph.
pub fn get_glyph_png_for_input_action_origin(origin i32, size i32, flags u32) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetGlyphPNGForActionOriginFn(bridge.sym('SteamAPI_ISteamInput_GetGlyphPNGForActionOrigin')!)
	return native_cstring(func(input, origin, size, flags))
}

// get_glyph_svg_for_input_action_origin returns the SVG path for an action origin glyph.
pub fn get_glyph_svg_for_input_action_origin(origin i32, flags u32) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetGlyphSVGForActionOriginFn(bridge.sym('SteamAPI_ISteamInput_GetGlyphSVGForActionOrigin')!)
	return native_cstring(func(input, origin, flags))
}

// get_glyph_for_input_action_origin_legacy returns the legacy glyph path for an action origin.
pub fn get_glyph_for_input_action_origin_legacy(origin i32) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetGlyphForActionOriginLegacyFn(bridge.sym('SteamAPI_ISteamInput_GetGlyphForActionOrigin_Legacy')!)
	return native_cstring(func(input, origin))
}

// get_string_for_input_action_origin returns the localized name of an action origin.
pub fn get_string_for_input_action_origin(origin i32) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetStringForActionOriginFn(bridge.sym('SteamAPI_ISteamInput_GetStringForActionOrigin')!)
	return native_cstring(func(input, origin))
}

// get_string_for_input_analog_action_name returns the name of an analog action handle.
pub fn get_string_for_input_analog_action_name(action u64) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetStringForAnalogActionNameFn(bridge.sym('SteamAPI_ISteamInput_GetStringForAnalogActionName')!)
	return native_cstring(func(input, action))
}

// stop_input_analog_action_momentum stops residual mouse motion from an analog action.
pub fn stop_input_analog_action_momentum(controller u64, action u64) ! {
	input := steam_input()!
	func := SteamAPIISteamInputStopAnalogActionMomentumFn(bridge.sym('SteamAPI_ISteamInput_StopAnalogActionMomentum')!)
	func(input, controller, action)
}

// get_input_motion_data returns the current motion sensor state of a controller.
pub fn get_input_motion_data(controller u64) !InputMotionData {
	input := steam_input()!
	func := bridge.sym('SteamAPI_ISteamInput_GetMotionData')!
	mut quat := []f32{len: 4}
	mut accel := []f32{len: 3}
	mut vel := []f32{len: 3}
	C.steam_input_get_motion_data(func, input, controller, quat.data, accel.data, vel.data)
	return InputMotionData{
		rot_quat_x:  quat[0]
		rot_quat_y:  quat[1]
		rot_quat_z:  quat[2]
		rot_quat_w:  quat[3]
		pos_accel_x: accel[0]
		pos_accel_y: accel[1]
		pos_accel_z: accel[2]
		rot_vel_x:   vel[0]
		rot_vel_y:   vel[1]
		rot_vel_z:   vel[2]
	}
}

// trigger_input_vibration starts controller vibration at the given speeds.
pub fn trigger_input_vibration(controller u64, left_speed u16, right_speed u16) ! {
	input := steam_input()!
	func := SteamAPIISteamInputTriggerVibrationFn(bridge.sym('SteamAPI_ISteamInput_TriggerVibration')!)
	func(input, controller, left_speed, right_speed)
}

// trigger_input_vibration_extended starts controller and trigger vibration.
pub fn trigger_input_vibration_extended(controller u64, left_speed u16, right_speed u16, left_trigger u16, right_trigger u16) ! {
	input := steam_input()!
	func := SteamAPIISteamInputTriggerVibrationExtendedFn(bridge.sym('SteamAPI_ISteamInput_TriggerVibrationExtended')!)
	func(input, controller, left_speed, right_speed, left_trigger, right_trigger)
}

// trigger_input_simple_haptic_event plays a simple haptic pulse on a controller.
pub fn trigger_input_simple_haptic_event(controller u64, location i32, intensity u8, gain_db i8, other_intensity u8, other_gain_db i8) ! {
	input := steam_input()!
	func := SteamAPIISteamInputTriggerSimpleHapticEventFn(bridge.sym('SteamAPI_ISteamInput_TriggerSimpleHapticEvent')!)
	func(input, controller, location, intensity, gain_db, other_intensity, other_gain_db)
}

// set_input_led_color sets the LED color of a controller.
pub fn set_input_led_color(controller u64, red u8, green u8, blue u8, flags u32) ! {
	input := steam_input()!
	func := SteamAPIISteamInputSetLEDColorFn(bridge.sym('SteamAPI_ISteamInput_SetLEDColor')!)
	func(input, controller, red, green, blue, flags)
}

// trigger_input_legacy_haptic_pulse plays a legacy haptic pulse on a Steam Controller pad.
pub fn trigger_input_legacy_haptic_pulse(controller u64, pad i32, duration_us u16) ! {
	input := steam_input()!
	func := SteamAPIISteamInputLegacyTriggerHapticPulseFn(bridge.sym('SteamAPI_ISteamInput_Legacy_TriggerHapticPulse')!)
	func(input, controller, pad, duration_us)
}

// trigger_input_legacy_repeated_haptic_pulse plays a repeated legacy haptic pulse.
pub fn trigger_input_legacy_repeated_haptic_pulse(controller u64, pad i32, duration_us u16, off_us u16, repeat u16, flags u32) ! {
	input := steam_input()!
	func := SteamAPIISteamInputLegacyTriggerRepeatedHapticPulseFn(bridge.sym('SteamAPI_ISteamInput_Legacy_TriggerRepeatedHapticPulse')!)
	func(input, controller, pad, duration_us, off_us, repeat, flags)
}

// show_input_binding_panel opens the Steam Input binding panel for a controller.
pub fn show_input_binding_panel(controller u64) !bool {
	input := steam_input()!
	func := SteamAPIISteamInputShowBindingPanelFn(bridge.sym('SteamAPI_ISteamInput_ShowBindingPanel')!)
	return func(input, controller)
}

// get_input_type_for_handle returns the device type of a Steam Input handle.
pub fn get_input_type_for_handle(controller u64) !i32 {
	input := steam_input()!
	func := SteamAPIISteamInputGetInputTypeForHandleFn(bridge.sym('SteamAPI_ISteamInput_GetInputTypeForHandle')!)
	return func(input, controller)
}

// get_input_controller_for_gamepad_index returns the controller handle for a gamepad slot.
pub fn get_input_controller_for_gamepad_index(index i32) !u64 {
	input := steam_input()!
	func := SteamAPIISteamInputGetControllerForGamepadIndexFn(bridge.sym('SteamAPI_ISteamInput_GetControllerForGamepadIndex')!)
	return func(input, index)
}

// get_input_gamepad_index_for_controller returns the gamepad slot of a controller handle.
pub fn get_input_gamepad_index_for_controller(controller u64) !i32 {
	input := steam_input()!
	func := SteamAPIISteamInputGetGamepadIndexForControllerFn(bridge.sym('SteamAPI_ISteamInput_GetGamepadIndexForController')!)
	return func(input, controller)
}

// get_string_for_xbox_origin returns the localized name of an Xbox origin.
pub fn get_string_for_xbox_origin(origin i32) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetStringForXboxOriginFn(bridge.sym('SteamAPI_ISteamInput_GetStringForXboxOrigin')!)
	return native_cstring(func(input, origin))
}

// get_glyph_for_xbox_origin returns the glyph path for an Xbox origin.
pub fn get_glyph_for_xbox_origin(origin i32) !string {
	input := steam_input()!
	func := SteamAPIISteamInputGetGlyphForXboxOriginFn(bridge.sym('SteamAPI_ISteamInput_GetGlyphForXboxOrigin')!)
	return native_cstring(func(input, origin))
}

// get_input_action_origin_from_xbox_origin maps an Xbox origin onto a controller's action origin.
pub fn get_input_action_origin_from_xbox_origin(controller u64, origin i32) !i32 {
	input := steam_input()!
	func := SteamAPIISteamInputGetActionOriginFromXboxOriginFn(bridge.sym('SteamAPI_ISteamInput_GetActionOriginFromXboxOrigin')!)
	return func(input, controller, origin)
}

// translate_input_action_origin maps an action origin onto another controller type.
pub fn translate_input_action_origin(destination_type i32, source_origin i32) !i32 {
	input := steam_input()!
	func := SteamAPIISteamInputTranslateActionOriginFn(bridge.sym('SteamAPI_ISteamInput_TranslateActionOrigin')!)
	return func(input, destination_type, source_origin)
}

// get_input_device_binding_revision returns the binding revision of a controller.
pub fn get_input_device_binding_revision(controller u64) !InputBindingRevision {
	input := steam_input()!
	mut major := i32(0)
	mut minor := i32(0)
	func := SteamAPIISteamInputGetDeviceBindingRevisionFn(bridge.sym('SteamAPI_ISteamInput_GetDeviceBindingRevision')!)
	if !func(input, controller, &major, &minor) {
		return error('Steam Input binding revision is unavailable')
	}
	return InputBindingRevision{
		major: major
		minor: minor
	}
}

// get_input_remote_play_session_id returns the Remote Play session of a controller.
pub fn get_input_remote_play_session_id(controller u64) !u32 {
	input := steam_input()!
	func := SteamAPIISteamInputGetRemotePlaySessionIDFn(bridge.sym('SteamAPI_ISteamInput_GetRemotePlaySessionID')!)
	return func(input, controller)
}

// get_input_session_configuration_settings returns the session input configuration bitmask.
pub fn get_input_session_configuration_settings() !u16 {
	input := steam_input()!
	func := SteamAPIISteamInputGetSessionInputConfigurationSettingsFn(bridge.sym('SteamAPI_ISteamInput_GetSessionInputConfigurationSettings')!)
	return func(input)
}

// set_dualsense_trigger_effect applies a DualSense trigger effect parameter block.
pub fn set_dualsense_trigger_effect(controller u64, param []u8) ! {
	if param.len != dualsense_trigger_effect_size {
		return error('DualSense trigger effect must be ${dualsense_trigger_effect_size} bytes')
	}
	input := steam_input()!
	func := SteamAPIISteamInputSetDualSenseTriggerEffectFn(bridge.sym('SteamAPI_ISteamInput_SetDualSenseTriggerEffect')!)
	func(input, controller, param.data)
}

fn steam_input() !voidptr {
	func := SteamAPISteamInputFn(bridge.sym('SteamAPI_SteamInput_v007')!)
	input := func()
	if isnil(input) {
		return error('Steam is not initialized')
	}
	return input
}

fn clear_input_action_event_callbacks(input voidptr) {
	func := SteamAPIISteamInputEnableActionEventCallbacksFn(bridge.sym('SteamAPI_ISteamInput_EnableActionEventCallbacks') or {
		return
	})
	func(input, unsafe { nil })
	C.steam_input_action_event_queue_clear()
}
