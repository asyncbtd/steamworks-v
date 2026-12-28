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

// friend_flag_immediate is the flag for regular friends.
pub const friend_flag_immediate = 0x04
// overlay_webpage_default opens the overlay browser beside other overlay windows.
pub const overlay_webpage_default = 0
// overlay_webpage_modal opens the overlay browser as a modal window.
pub const overlay_webpage_modal = 1
// overlay_store_none opens the store page without changing the cart.
pub const overlay_store_none = 0
// overlay_store_add_to_cart adds the app to the cart.
pub const overlay_store_add_to_cart = 1
// overlay_store_add_to_cart_and_show adds the app to the cart and shows it.
pub const overlay_store_add_to_cart_and_show = 2

type SteamAPIISteamFriendsGetPersonaStateFn = fn (voidptr) i32
type SteamAPIISteamFriendsGetFriendCountFn = fn (voidptr, i32) i32
type SteamAPIISteamFriendsGetFriendByIndexFn = fn (voidptr, i32, i32) u64
type SteamAPIISteamFriendsGetFriendPersonaNameFn = fn (voidptr, u64) &char
type SteamAPIISteamFriendsGetFriendPersonaStateFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetFriendSteamLevelFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsHasFriendFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamFriendsRequestUserInformationFn = fn (voidptr, u64, bool) bool
type SteamAPIISteamFriendsActivateGameOverlayFn = fn (voidptr, &char)
type SteamAPIISteamFriendsActivateGameOverlayToUserFn = fn (voidptr, &char, u64)
type SteamAPIISteamFriendsActivateGameOverlayToWebPageFn = fn (voidptr, &char, i32)
type SteamAPIISteamFriendsActivateGameOverlayToStoreFn = fn (voidptr, u32, i32)
type SteamAPIISteamFriendsActivateGameOverlayInviteDialogFn = fn (voidptr, u64)
type SteamAPIISteamFriendsActivateGameOverlayInviteDialogConnectStringFn = fn (voidptr, &char)
type SteamAPIISteamFriendsGetFriendAvatarFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsSetRichPresenceFn = fn (voidptr, &char, &char) bool
type SteamAPIISteamFriendsClearRichPresenceFn = fn (voidptr)
type SteamAPIISteamFriendsGetFriendRichPresenceFn = fn (voidptr, u64, &char) &char
type SteamAPIISteamFriendsGetFriendRichPresenceKeyCountFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetFriendRichPresenceKeyByIndexFn = fn (voidptr, u64, i32) &char
type SteamAPIISteamFriendsRequestFriendRichPresenceFn = fn (voidptr, u64)

// get_persona_state returns the persona state of the logged-in user.
pub fn get_persona_state() !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetPersonaStateFn(bridge.sym('SteamAPI_ISteamFriends_GetPersonaState')!)
	return func(friends)
}

// get_friend_count returns the number of friends matching the given flags.
pub fn get_friend_count(flags i32) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendCountFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendCount')!)
	count := func(friends, flags)
	if count < 0 {
		return error('Steam friend count is unavailable')
	}
	return count
}

// get_friend_by_index returns the Steam ID of a friend at the given index.
pub fn get_friend_by_index(index i32, flags i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendByIndex')!)
	friend_id := func(friends, index, flags)
	if friend_id == 0 {
		return error('Steam friend is unavailable')
	}
	return friend_id
}

// get_friend_persona_name returns the persona name of the given user.
pub fn get_friend_persona_name(steam_id u64) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendPersonaNameFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendPersonaName')!)
	return native_string(func(friends, steam_id), 'Steam friend persona name is unavailable')
}

// get_friend_persona_state returns the persona state of the given user.
pub fn get_friend_persona_state(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendPersonaStateFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendPersonaState')!)
	return func(friends, steam_id)
}

// get_friend_steam_level returns the Steam level of the given user.
pub fn get_friend_steam_level(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendSteamLevelFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendSteamLevel')!)
	return func(friends, steam_id)
}

// has_friend reports whether the given user matches the friend flags.
pub fn has_friend(steam_id u64, flags i32) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsHasFriendFn(bridge.sym('SteamAPI_ISteamFriends_HasFriend')!)
	return func(friends, steam_id, flags)
}

// request_user_information asks Steam to download persona data for the given user.
pub fn request_user_information(steam_id u64, name_only bool) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsRequestUserInformationFn(bridge.sym('SteamAPI_ISteamFriends_RequestUserInformation')!)
	return func(friends, steam_id, name_only)
}

// activate_game_overlay opens the Steam overlay to the named dialog.
pub fn activate_game_overlay(dialog string) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlay')!)
	func(friends, dialog.str)
}

// activate_game_overlay_to_user opens the Steam overlay for the given user.
pub fn activate_game_overlay_to_user(dialog string, steam_id u64) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayToUserFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlayToUser')!)
	func(friends, dialog.str, steam_id)
}

// activate_game_overlay_to_web_page opens the Steam overlay browser at the given URL.
pub fn activate_game_overlay_to_web_page(url string, mode i32) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayToWebPageFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlayToWebPage')!)
	func(friends, url.str, mode)
}

// activate_game_overlay_to_store opens the Steam overlay store page for the given app.
pub fn activate_game_overlay_to_store(app_id u32, flag i32) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayToStoreFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlayToStore')!)
	func(friends, app_id, flag)
}

// activate_game_overlay_invite_dialog opens the overlay invite dialog for the given lobby.
pub fn activate_game_overlay_invite_dialog(lobby_id u64) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayInviteDialogFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlayInviteDialog')!)
	func(friends, lobby_id)
}

// activate_game_overlay_remote_play_together_invite_dialog opens the Remote Play Together invite dialog.
pub fn activate_game_overlay_remote_play_together_invite_dialog(lobby_id u64) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayInviteDialogFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlayRemotePlayTogetherInviteDialog')!)
	func(friends, lobby_id)
}

// activate_game_overlay_invite_dialog_connect_string opens the overlay invite dialog with a connect string.
pub fn activate_game_overlay_invite_dialog_connect_string(connect string) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsActivateGameOverlayInviteDialogConnectStringFn(bridge.sym('SteamAPI_ISteamFriends_ActivateGameOverlayInviteDialogConnectString')!)
	func(friends, connect.str)
}

// get_small_friend_avatar returns the 32x32 avatar image handle for the given user.
pub fn get_small_friend_avatar(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendAvatarFn(bridge.sym('SteamAPI_ISteamFriends_GetSmallFriendAvatar')!)
	return func(friends, steam_id)
}

// get_medium_friend_avatar returns the 64x64 avatar image handle for the given user.
pub fn get_medium_friend_avatar(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendAvatarFn(bridge.sym('SteamAPI_ISteamFriends_GetMediumFriendAvatar')!)
	return func(friends, steam_id)
}

// get_large_friend_avatar returns the 184x184 avatar image handle for the given user.
pub fn get_large_friend_avatar(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendAvatarFn(bridge.sym('SteamAPI_ISteamFriends_GetLargeFriendAvatar')!)
	return func(friends, steam_id)
}

// set_rich_presence sets a rich presence key for the current user.
pub fn set_rich_presence(key string, value string) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsSetRichPresenceFn(bridge.sym('SteamAPI_ISteamFriends_SetRichPresence')!)
	return func(friends, key.str, value.str)
}

// clear_rich_presence removes all rich presence keys for the current user.
pub fn clear_rich_presence() ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsClearRichPresenceFn(bridge.sym('SteamAPI_ISteamFriends_ClearRichPresence')!)
	func(friends)
}

// get_friend_rich_presence returns a rich presence value for the given user.
pub fn get_friend_rich_presence(steam_id u64, key string) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendRichPresenceFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendRichPresence')!)
	return native_cstring(func(friends, steam_id, key.str))
}

// get_friend_rich_presence_key_count returns the number of rich presence keys for the given user.
pub fn get_friend_rich_presence_key_count(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendRichPresenceKeyCountFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendRichPresenceKeyCount')!)
	return func(friends, steam_id)
}

// get_friend_rich_presence_key_by_index returns a rich presence key name for the given user.
pub fn get_friend_rich_presence_key_by_index(steam_id u64, index i32) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendRichPresenceKeyByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendRichPresenceKeyByIndex')!)
	return native_cstring(func(friends, steam_id, index))
}

// request_friend_rich_presence asks Steam to download rich presence for the given user.
pub fn request_friend_rich_presence(steam_id u64) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsRequestFriendRichPresenceFn(bridge.sym('SteamAPI_ISteamFriends_RequestFriendRichPresence')!)
	func(friends, steam_id)
}
