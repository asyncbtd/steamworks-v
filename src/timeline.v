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

// timeline_game_mode_invalid is an invalid timeline game mode.
pub const timeline_game_mode_invalid = 0
// timeline_game_mode_playing is the playing timeline game mode.
pub const timeline_game_mode_playing = 1
// timeline_game_mode_staging is the staging timeline game mode.
pub const timeline_game_mode_staging = 2
// timeline_game_mode_menus is the menus timeline game mode.
pub const timeline_game_mode_menus = 3
// timeline_game_mode_loading_screen is the loading screen timeline game mode.
pub const timeline_game_mode_loading_screen = 4
// timeline_event_clip_priority_invalid is an invalid timeline clip priority.
pub const timeline_event_clip_priority_invalid = 0
// timeline_event_clip_priority_none means Steam should not offer a clip for the event.
pub const timeline_event_clip_priority_none = 1
// timeline_event_clip_priority_standard offers a standard clip for the event.
pub const timeline_event_clip_priority_standard = 2
// timeline_event_clip_priority_featured offers a featured clip for the event.
pub const timeline_event_clip_priority_featured = 3
// timeline_max_priority is the highest timeline icon or tag priority.
pub const timeline_max_priority = u32(1000)
// timeline_priority_keep_current keeps the current range event priority.
pub const timeline_priority_keep_current = u32(1000000)
// timeline_max_event_duration is the longest timeline event duration in seconds.
pub const timeline_max_event_duration = f32(600.0)
// timeline_max_phase_id_length is the maximum game phase ID length.
pub const timeline_max_phase_id_length = 64

type SteamAPISteamTimelineFn = fn () voidptr
type SteamAPIISteamTimelineSetTimelineTooltipFn = fn (voidptr, &char, f32)
type SteamAPIISteamTimelineClearTimelineTooltipFn = fn (voidptr, f32)
type SteamAPIISteamTimelineSetTimelineGameModeFn = fn (voidptr, i32)
type SteamAPIISteamTimelineAddInstantaneousTimelineEventFn = fn (voidptr, &char, &char, &char, u32, f32, i32) u64
type SteamAPIISteamTimelineAddRangeTimelineEventFn = fn (voidptr, &char, &char, &char, u32, f32, f32, i32) u64
type SteamAPIISteamTimelineStartRangeTimelineEventFn = fn (voidptr, &char, &char, &char, u32, f32, i32) u64
type SteamAPIISteamTimelineUpdateRangeTimelineEventFn = fn (voidptr, u64, &char, &char, &char, u32, i32)
type SteamAPIISteamTimelineEndRangeTimelineEventFn = fn (voidptr, u64, f32)
type SteamAPIISteamTimelineRemoveTimelineEventFn = fn (voidptr, u64)
type SteamAPIISteamTimelineDoesEventRecordingExistFn = fn (voidptr, u64) u64
type SteamAPIISteamTimelineStartGamePhaseFn = fn (voidptr)
type SteamAPIISteamTimelineEndGamePhaseFn = fn (voidptr)
type SteamAPIISteamTimelineSetGamePhaseIDFn = fn (voidptr, &char)
type SteamAPIISteamTimelineDoesGamePhaseRecordingExistFn = fn (voidptr, &char) u64
type SteamAPIISteamTimelineAddGamePhaseTagFn = fn (voidptr, &char, &char, &char, u32)
type SteamAPIISteamTimelineSetGamePhaseAttributeFn = fn (voidptr, &char, &char, u32)
type SteamAPIISteamTimelineOpenOverlayToGamePhaseFn = fn (voidptr, &char)
type SteamAPIISteamTimelineOpenOverlayToTimelineEventFn = fn (voidptr, u64)

// set_timeline_tooltip sets the current timeline state description.
pub fn set_timeline_tooltip(description string, time_delta f32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineSetTimelineTooltipFn(bridge.sym('SteamAPI_ISteamTimeline_SetTimelineTooltip')!)
	func(timeline, description.str, time_delta)
}

// clear_timeline_tooltip removes the current timeline state description.
pub fn clear_timeline_tooltip(time_delta f32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineClearTimelineTooltipFn(bridge.sym('SteamAPI_ISteamTimeline_ClearTimelineTooltip')!)
	func(timeline, time_delta)
}

// set_timeline_game_mode changes the color of the timeline bar.
pub fn set_timeline_game_mode(mode i32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineSetTimelineGameModeFn(bridge.sym('SteamAPI_ISteamTimeline_SetTimelineGameMode')!)
	func(timeline, mode)
}

// add_instantaneous_timeline_event adds a point event to the timeline.
pub fn add_instantaneous_timeline_event(title string, description string, icon string, priority u32, start_offset f32, clip_priority i32) !u64 {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineAddInstantaneousTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_AddInstantaneousTimelineEvent')!)
	return func(timeline, title.str, description.str, icon.str, priority, start_offset, clip_priority)
}

// add_range_timeline_event adds a timed range event to the timeline.
pub fn add_range_timeline_event(title string, description string, icon string, priority u32, start_offset f32, duration f32, clip_priority i32) !u64 {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineAddRangeTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_AddRangeTimelineEvent')!)
	return func(timeline, title.str, description.str, icon.str, priority, start_offset, duration,
		clip_priority)
}

// start_range_timeline_event starts an open range event on the timeline.
pub fn start_range_timeline_event(title string, description string, icon string, priority u32, start_offset f32, clip_priority i32) !u64 {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineStartRangeTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_StartRangeTimelineEvent')!)
	return func(timeline, title.str, description.str, icon.str, priority, start_offset, clip_priority)
}

// update_range_timeline_event updates an open range event on the timeline.
pub fn update_range_timeline_event(event u64, title string, description string, icon string, priority u32, clip_priority i32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineUpdateRangeTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_UpdateRangeTimelineEvent')!)
	func(timeline, event, title.str, description.str, icon.str, priority, clip_priority)
}

// end_range_timeline_event ends an open range event and shows it on the timeline.
pub fn end_range_timeline_event(event u64, end_offset f32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineEndRangeTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_EndRangeTimelineEvent')!)
	func(timeline, event, end_offset)
}

// remove_timeline_event deletes a timeline event created by the current process.
pub fn remove_timeline_event(event u64) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineRemoveTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_RemoveTimelineEvent')!)
	func(timeline, event)
}

// timeline_event_recording_exists requests whether a recording exists for a timeline event.
pub fn timeline_event_recording_exists(event u64) !u64 {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineDoesEventRecordingExistFn(bridge.sym('SteamAPI_ISteamTimeline_DoesEventRecordingExist')!)
	call := func(timeline, event)
	if call == 0 {
		return error('Steam timeline event recording query failed')
	}
	return call
}

// start_game_phase starts a new timeline game phase.
pub fn start_game_phase() ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineStartGamePhaseFn(bridge.sym('SteamAPI_ISteamTimeline_StartGamePhase')!)
	func(timeline)
}

// end_game_phase ends the current timeline game phase.
pub fn end_game_phase() ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineEndGamePhaseFn(bridge.sym('SteamAPI_ISteamTimeline_EndGamePhase')!)
	func(timeline)
}

// set_game_phase_id sets a persistent ID for the current timeline game phase.
pub fn set_game_phase_id(phase_id string) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineSetGamePhaseIDFn(bridge.sym('SteamAPI_ISteamTimeline_SetGamePhaseID')!)
	func(timeline, phase_id.str)
}

// game_phase_recording_exists requests whether a recording exists for a game phase.
pub fn game_phase_recording_exists(phase_id string) !u64 {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineDoesGamePhaseRecordingExistFn(bridge.sym('SteamAPI_ISteamTimeline_DoesGamePhaseRecordingExist')!)
	call := func(timeline, phase_id.str)
	if call == 0 {
		return error('Steam timeline phase recording query failed')
	}
	return call
}

// add_game_phase_tag adds a tag to the current timeline game phase.
pub fn add_game_phase_tag(name string, icon string, group string, priority u32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineAddGamePhaseTagFn(bridge.sym('SteamAPI_ISteamTimeline_AddGamePhaseTag')!)
	func(timeline, name.str, icon.str, group.str, priority)
}

// set_game_phase_attribute sets a text attribute on the current timeline game phase.
pub fn set_game_phase_attribute(group string, value string, priority u32) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineSetGamePhaseAttributeFn(bridge.sym('SteamAPI_ISteamTimeline_SetGamePhaseAttribute')!)
	func(timeline, group.str, value.str, priority)
}

// open_overlay_to_game_phase opens the Steam overlay to a timeline game phase.
pub fn open_overlay_to_game_phase(phase_id string) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineOpenOverlayToGamePhaseFn(bridge.sym('SteamAPI_ISteamTimeline_OpenOverlayToGamePhase')!)
	func(timeline, phase_id.str)
}

// open_overlay_to_timeline_event opens the Steam overlay to a timeline event.
pub fn open_overlay_to_timeline_event(event u64) ! {
	timeline := steam_timeline()!
	func := SteamAPIISteamTimelineOpenOverlayToTimelineEventFn(bridge.sym('SteamAPI_ISteamTimeline_OpenOverlayToTimelineEvent')!)
	func(timeline, event)
}

fn steam_timeline() !voidptr {
	func := SteamAPISteamTimelineFn(bridge.sym('SteamAPI_SteamTimeline_v004')!)
	timeline := func()
	if isnil(timeline) {
		return error('Steam is not initialized')
	}
	return timeline
}
