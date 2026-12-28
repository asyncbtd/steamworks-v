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
// friend_relationship_none means there is no relationship with the user.
pub const friend_relationship_none = 0
// friend_relationship_blocked means the user was ignored on a friendship invite.
pub const friend_relationship_blocked = 1
// friend_relationship_request_recipient means a friendship invite was received.
pub const friend_relationship_request_recipient = 2
// friend_relationship_friend means the user is a regular friend.
pub const friend_relationship_friend = 3
// friend_relationship_request_initiator means a friendship invite was sent.
pub const friend_relationship_request_initiator = 4
// friend_relationship_ignored means the user is blocked from comments and chat.
pub const friend_relationship_ignored = 5
// friend_relationship_ignored_friend means a friend is blocked from comments and chat.
pub const friend_relationship_ignored_friend = 6
// friends_group_id_invalid is the invalid friends group identifier.
pub const friends_group_id_invalid = i16(-1)
// friends_group_name_max is the maximum friends group name length without the terminator.
pub const friends_group_name_max = 64
// friends_group_limit is the maximum number of friends groups.
pub const friends_group_limit = 100
// enumerate_following_max is the maximum number of followed users returned by one request.
pub const enumerate_following_max = 50
// friend_game_query_port_not_initialized means the query port has not been requested yet.
pub const friend_game_query_port_not_initialized = u16(0xffff)
// friend_game_query_port_error means the query port could not be retrieved.
pub const friend_game_query_port_error = u16(0xfffe)
// profile_item_animated_avatar is an equipped animated avatar.
pub const profile_item_animated_avatar = 0
// profile_item_avatar_frame is an equipped avatar frame.
pub const profile_item_avatar_frame = 1
// profile_item_profile_modifier is an equipped profile modifier.
pub const profile_item_profile_modifier = 2
// profile_item_profile_background is an equipped profile background.
pub const profile_item_profile_background = 3
// profile_item_mini_profile_background is an equipped mini-profile background.
pub const profile_item_mini_profile_background = 4
// profile_item_image_small is the small image URL of a profile item.
pub const profile_item_image_small = 0
// profile_item_image_large is the large image URL of a profile item.
pub const profile_item_image_large = 1
// profile_item_internal_name is the internal name of a profile item.
pub const profile_item_internal_name = 2
// profile_item_title is the title of a profile item.
pub const profile_item_title = 3
// profile_item_description is the description of a profile item.
pub const profile_item_description = 4
// profile_item_app_id is the app ID of a profile item.
pub const profile_item_app_id = 5
// profile_item_type_id is the type ID of a profile item.
pub const profile_item_type_id = 6
// profile_item_class is the class of a profile item.
pub const profile_item_class = 7
// profile_item_movie_webm is the WebM movie URL of a profile item.
pub const profile_item_movie_webm = 8
// profile_item_movie_mp4 is the MP4 movie URL of a profile item.
pub const profile_item_movie_mp4 = 9
// profile_item_movie_webm_small is the small WebM movie URL of a profile item.
pub const profile_item_movie_webm_small = 10
// profile_item_movie_mp4_small is the small MP4 movie URL of a profile item.
pub const profile_item_movie_mp4_small = 11
// chat_entry_invalid is an invalid chat entry.
pub const chat_entry_invalid = 0
// chat_entry_chat_msg is a normal chat message.
pub const chat_entry_chat_msg = 1
// chat_entry_typing means the other user is typing.
pub const chat_entry_typing = 2
// chat_entry_invite_game is a game invite chat entry.
pub const chat_entry_invite_game = 3
// chat_entry_emote is an emote chat entry.
pub const chat_entry_emote = 4
// chat_entry_left_conversation means the user left the conversation.
pub const chat_entry_left_conversation = 6
// chat_entry_entered means the user entered the conversation.
pub const chat_entry_entered = 7
// chat_entry_was_kicked means the user was kicked.
pub const chat_entry_was_kicked = 8
// chat_entry_was_banned means the user was banned.
pub const chat_entry_was_banned = 9
// chat_entry_disconnected means the user disconnected.
pub const chat_entry_disconnected = 10
// chat_entry_historical_chat is a historical chat message.
pub const chat_entry_historical_chat = 11
// chat_entry_link_blocked means a link was removed by the chat filter.
pub const chat_entry_link_blocked = 14

// FriendGameInfo is the game, server, and lobby a friend is currently in.
pub struct FriendGameInfo {
pub:
	game_id    u64
	game_ip    u32
	game_port  u16
	query_port u16
	lobby_id   u64
}

// ClanActivityCounts is the online, in-game, and chatting counts of a clan.
pub struct ClanActivityCounts {
pub:
	online   i32
	in_game  i32
	chatting i32
}

// ClanChatMessage is a message received from a clan chat room.
pub struct ClanChatMessage {
pub:
	chatter    u64
	entry_type i32
	text       string
}

// FriendChatMessage is a message received from a friend.
pub struct FriendChatMessage {
pub:
	entry_type i32
	text       string
}

const friend_game_info_len = 24
const clan_chat_message_len = 8192
const friend_chat_message_len = 8192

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
type SteamAPIISteamFriendsGetFriendRelationshipFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetFriendGamePlayedFn = fn (voidptr, u64, voidptr) bool
type SteamAPIISteamFriendsGetFriendPersonaNameHistoryFn = fn (voidptr, u64, i32) &char
type SteamAPIISteamFriendsGetFriendsGroupCountFn = fn (voidptr) i32
type SteamAPIISteamFriendsGetFriendsGroupIDByIndexFn = fn (voidptr, i32) i16
type SteamAPIISteamFriendsGetFriendsGroupNameFn = fn (voidptr, i16) &char
type SteamAPIISteamFriendsGetFriendsGroupMembersCountFn = fn (voidptr, i16) i32
type SteamAPIISteamFriendsGetFriendsGroupMembersListFn = fn (voidptr, i16, &u64, i32)
type SteamAPIISteamFriendsGetClanCountFn = fn (voidptr) i32
type SteamAPIISteamFriendsGetClanByIndexFn = fn (voidptr, i32) u64
type SteamAPIISteamFriendsGetClanNameFn = fn (voidptr, u64) &char
type SteamAPIISteamFriendsGetClanActivityCountsFn = fn (voidptr, u64, &i32, &i32, &i32) bool
type SteamAPIISteamFriendsDownloadClanActivityCountsFn = fn (voidptr, &u64, i32) u64
type SteamAPIISteamFriendsGetFriendCountFromSourceFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetFriendFromSourceByIndexFn = fn (voidptr, u64, i32) u64
type SteamAPIISteamFriendsIsUserInSourceFn = fn (voidptr, u64, u64) bool
type SteamAPIISteamFriendsSetInGameVoiceSpeakingFn = fn (voidptr, u64, bool)
type SteamAPIISteamFriendsSetPlayedWithFn = fn (voidptr, u64)
type SteamAPIISteamFriendsRequestClanOfficerListFn = fn (voidptr, u64) u64
type SteamAPIISteamFriendsGetClanOwnerFn = fn (voidptr, u64) u64
type SteamAPIISteamFriendsGetClanOfficerCountFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetClanOfficerByIndexFn = fn (voidptr, u64, i32) u64
type SteamAPIISteamFriendsInviteUserToGameFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamFriendsGetCoplayFriendCountFn = fn (voidptr) i32
type SteamAPIISteamFriendsGetCoplayFriendFn = fn (voidptr, i32) u64
type SteamAPIISteamFriendsGetFriendCoplayTimeFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetFriendCoplayGameFn = fn (voidptr, u64) u32
type SteamAPIISteamFriendsJoinClanChatRoomFn = fn (voidptr, u64) u64
type SteamAPIISteamFriendsLeaveClanChatRoomFn = fn (voidptr, u64) bool
type SteamAPIISteamFriendsGetClanChatMemberCountFn = fn (voidptr, u64) i32
type SteamAPIISteamFriendsGetChatMemberByIndexFn = fn (voidptr, u64, i32) u64
type SteamAPIISteamFriendsSendClanChatMessageFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamFriendsGetClanChatMessageFn = fn (voidptr, u64, i32, voidptr, i32, &i32, &u64) i32
type SteamAPIISteamFriendsIsClanChatAdminFn = fn (voidptr, u64, u64) bool
type SteamAPIISteamFriendsIsClanChatWindowOpenInSteamFn = fn (voidptr, u64) bool
type SteamAPIISteamFriendsOpenClanChatWindowInSteamFn = fn (voidptr, u64) bool
type SteamAPIISteamFriendsCloseClanChatWindowInSteamFn = fn (voidptr, u64) bool
type SteamAPIISteamFriendsSetListenForFriendsMessagesFn = fn (voidptr, bool) bool
type SteamAPIISteamFriendsReplyToFriendMessageFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamFriendsGetFriendMessageFn = fn (voidptr, u64, i32, voidptr, i32, &i32) i32
type SteamAPIISteamFriendsGetFollowerCountFn = fn (voidptr, u64) u64
type SteamAPIISteamFriendsIsFollowingFn = fn (voidptr, u64) u64
type SteamAPIISteamFriendsEnumerateFollowingListFn = fn (voidptr, u32) u64
type SteamAPIISteamFriendsIsClanPublicFn = fn (voidptr, u64) bool
type SteamAPIISteamFriendsIsClanOfficialGameGroupFn = fn (voidptr, u64) bool
type SteamAPIISteamFriendsGetNumChatsWithUnreadPriorityMessagesFn = fn (voidptr) i32
type SteamAPIISteamFriendsRegisterProtocolInOverlayBrowserFn = fn (voidptr, &char) bool
type SteamAPIISteamFriendsRequestEquippedProfileItemsFn = fn (voidptr, u64) u64
type SteamAPIISteamFriendsBHasEquippedProfileItemFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamFriendsGetProfileItemPropertyStringFn = fn (voidptr, u64, i32, i32) &char
type SteamAPIISteamFriendsGetProfileItemPropertyUintFn = fn (voidptr, u64, i32, i32) u32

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

// get_friend_relationship returns the relationship to the given user.
pub fn get_friend_relationship(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendRelationshipFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendRelationship')!)
	return func(friends, steam_id)
}

// get_friend_game_played returns the game, server, and lobby the given friend is in.
pub fn get_friend_game_played(steam_id u64) !FriendGameInfo {
	friends := steam_friends()!
	mut data := []u8{len: friend_game_info_len}
	func := SteamAPIISteamFriendsGetFriendGamePlayedFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendGamePlayed')!)
	if !func(friends, steam_id, data.data) {
		return error('Steam friend game is unavailable')
	}
	return FriendGameInfo{
		game_id:    callback_u64(data, 0)
		game_ip:    callback_u32(data, 8)
		game_port:  callback_u16(data, 12)
		query_port: callback_u16(data, 14)
		lobby_id:   callback_u64(data, 16)
	}
}

// get_friend_persona_name_history returns a previous persona name of the given user.
pub fn get_friend_persona_name_history(steam_id u64, index i32) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendPersonaNameHistoryFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendPersonaNameHistory')!)
	return native_cstring(func(friends, steam_id, index))
}

// get_friends_group_count returns the number of friends groups.
pub fn get_friends_group_count() !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendsGroupCountFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendsGroupCount')!)
	return func(friends)
}

// get_friends_group_id_by_index returns the friends group ID at the given index.
pub fn get_friends_group_id_by_index(index i32) !i16 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendsGroupIDByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendsGroupIDByIndex')!)
	group_id := func(friends, index)
	if group_id == friends_group_id_invalid {
		return error('Steam friends group is unavailable')
	}
	return group_id
}

// get_friends_group_name returns the name of the given friends group.
pub fn get_friends_group_name(group_id i16) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendsGroupNameFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendsGroupName')!)
	return native_string(func(friends, group_id), 'Steam friends group name is unavailable')
}

// get_friends_group_members_count returns the number of members in a friends group.
pub fn get_friends_group_members_count(group_id i16) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendsGroupMembersCountFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendsGroupMembersCount')!)
	return func(friends, group_id)
}

// get_friends_group_members_list returns the Steam IDs of members in a friends group.
pub fn get_friends_group_members_list(group_id i16) ![]u64 {
	count := get_friends_group_members_count(group_id)!
	if count <= 0 {
		return []u64{}
	}
	friends := steam_friends()!
	mut members := []u64{len: count}
	func := SteamAPIISteamFriendsGetFriendsGroupMembersListFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendsGroupMembersList')!)
	func(friends, group_id, members.data, count)
	return members
}

// get_clan_count returns the number of clans the current user belongs to.
pub fn get_clan_count() !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanCountFn(bridge.sym('SteamAPI_ISteamFriends_GetClanCount')!)
	return func(friends)
}

// get_clan_by_index returns the Steam ID of a clan at the given index.
pub fn get_clan_by_index(index i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetClanByIndex')!)
	clan_id := func(friends, index)
	if clan_id == 0 {
		return error('Steam clan is unavailable')
	}
	return clan_id
}

// get_clan_name returns the name of the given clan.
pub fn get_clan_name(clan_id u64) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanNameFn(bridge.sym('SteamAPI_ISteamFriends_GetClanName')!)
	return native_string(func(friends, clan_id), 'Steam clan name is unavailable')
}

// get_clan_tag returns the tag of the given clan.
pub fn get_clan_tag(clan_id u64) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanNameFn(bridge.sym('SteamAPI_ISteamFriends_GetClanTag')!)
	return native_cstring(func(friends, clan_id))
}

// get_clan_activity_counts returns the cached activity counts of the given clan.
pub fn get_clan_activity_counts(clan_id u64) !ClanActivityCounts {
	friends := steam_friends()!
	mut online := i32(0)
	mut in_game := i32(0)
	mut chatting := i32(0)
	func := SteamAPIISteamFriendsGetClanActivityCountsFn(bridge.sym('SteamAPI_ISteamFriends_GetClanActivityCounts')!)
	if !func(friends, clan_id, &online, &in_game, &chatting) {
		return error('Steam clan activity counts are unavailable')
	}
	return ClanActivityCounts{
		online:   online
		in_game:  in_game
		chatting: chatting
	}
}

// download_clan_activity_counts requests activity counts for the given clans.
pub fn download_clan_activity_counts(clan_ids []u64) !u64 {
	if clan_ids.len == 0 {
		return error('Steam clan activity counts need at least one clan')
	}
	friends := steam_friends()!
	func := SteamAPIISteamFriendsDownloadClanActivityCountsFn(bridge.sym('SteamAPI_ISteamFriends_DownloadClanActivityCounts')!)
	call := func(friends, clan_ids.data, clan_ids.len)
	if call == 0 {
		return error('Steam clan activity counts could not be requested')
	}
	return call
}

// get_friend_count_from_source returns the number of users in a clan, lobby, chat, or server.
pub fn get_friend_count_from_source(source_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendCountFromSourceFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendCountFromSource')!)
	return func(friends, source_id)
}

// get_friend_from_source_by_index returns a user from a clan, lobby, chat, or server.
pub fn get_friend_from_source_by_index(source_id u64, index i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendFromSourceByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendFromSourceByIndex')!)
	steam_id := func(friends, source_id, index)
	if steam_id == 0 {
		return error('Steam source member is unavailable')
	}
	return steam_id
}

// is_user_in_source reports whether the given user is in the clan, lobby, chat, or server.
pub fn is_user_in_source(steam_id u64, source_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsIsUserInSourceFn(bridge.sym('SteamAPI_ISteamFriends_IsUserInSource')!)
	return func(friends, steam_id, source_id)
}

// set_in_game_voice_speaking tells Steam whether the local user is speaking in game voice.
pub fn set_in_game_voice_speaking(steam_id u64, speaking bool) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsSetInGameVoiceSpeakingFn(bridge.sym('SteamAPI_ISteamFriends_SetInGameVoiceSpeaking')!)
	func(friends, steam_id, speaking)
}

// set_played_with marks the given user as recently played with.
pub fn set_played_with(steam_id u64) ! {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsSetPlayedWithFn(bridge.sym('SteamAPI_ISteamFriends_SetPlayedWith')!)
	func(friends, steam_id)
}

// request_clan_officer_list requests the officer list of a clan the user belongs to.
pub fn request_clan_officer_list(clan_id u64) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsRequestClanOfficerListFn(bridge.sym('SteamAPI_ISteamFriends_RequestClanOfficerList')!)
	call := func(friends, clan_id)
	if call == 0 {
		return error('Steam clan officer list could not be requested')
	}
	return call
}

// get_clan_owner returns the Steam ID of the clan owner.
pub fn get_clan_owner(clan_id u64) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanOwnerFn(bridge.sym('SteamAPI_ISteamFriends_GetClanOwner')!)
	owner := func(friends, clan_id)
	if owner == 0 {
		return error('Steam clan owner is unavailable')
	}
	return owner
}

// get_clan_officer_count returns the number of officers in the given clan.
pub fn get_clan_officer_count(clan_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanOfficerCountFn(bridge.sym('SteamAPI_ISteamFriends_GetClanOfficerCount')!)
	return func(friends, clan_id)
}

// get_clan_officer_by_index returns the Steam ID of a clan officer at the given index.
pub fn get_clan_officer_by_index(clan_id u64, index i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanOfficerByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetClanOfficerByIndex')!)
	officer := func(friends, clan_id, index)
	if officer == 0 {
		return error('Steam clan officer is unavailable')
	}
	return officer
}

// invite_user_to_game sends a rich presence invite to the given friend.
pub fn invite_user_to_game(steam_id u64, connect string) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsInviteUserToGameFn(bridge.sym('SteamAPI_ISteamFriends_InviteUserToGame')!)
	return func(friends, steam_id, connect.str)
}

// get_coplay_friend_count returns the number of recently played-with users.
pub fn get_coplay_friend_count() !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetCoplayFriendCountFn(bridge.sym('SteamAPI_ISteamFriends_GetCoplayFriendCount')!)
	return func(friends)
}

// get_coplay_friend returns the Steam ID of a recently played-with user.
pub fn get_coplay_friend(index i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetCoplayFriendFn(bridge.sym('SteamAPI_ISteamFriends_GetCoplayFriend')!)
	steam_id := func(friends, index)
	if steam_id == 0 {
		return error('Steam coplay friend is unavailable')
	}
	return steam_id
}

// get_friend_coplay_time returns the Unix time when the user last played with the friend.
pub fn get_friend_coplay_time(steam_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendCoplayTimeFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendCoplayTime')!)
	return func(friends, steam_id)
}

// get_friend_coplay_game returns the app ID last played with the friend.
pub fn get_friend_coplay_game(steam_id u64) !u32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFriendCoplayGameFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendCoplayGame')!)
	return func(friends, steam_id)
}

// join_clan_chat_room joins the chat room of the given clan.
pub fn join_clan_chat_room(clan_id u64) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsJoinClanChatRoomFn(bridge.sym('SteamAPI_ISteamFriends_JoinClanChatRoom')!)
	call := func(friends, clan_id)
	if call == 0 {
		return error('Steam clan chat room could not be joined')
	}
	return call
}

// leave_clan_chat_room leaves the chat room of the given clan.
pub fn leave_clan_chat_room(clan_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsLeaveClanChatRoomFn(bridge.sym('SteamAPI_ISteamFriends_LeaveClanChatRoom')!)
	return func(friends, clan_id)
}

// get_clan_chat_member_count returns the number of members in a clan chat room.
pub fn get_clan_chat_member_count(clan_id u64) !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetClanChatMemberCountFn(bridge.sym('SteamAPI_ISteamFriends_GetClanChatMemberCount')!)
	return func(friends, clan_id)
}

// get_chat_member_by_index returns a clan chat member at the given index.
pub fn get_chat_member_by_index(clan_id u64, index i32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetChatMemberByIndexFn(bridge.sym('SteamAPI_ISteamFriends_GetChatMemberByIndex')!)
	steam_id := func(friends, clan_id, index)
	if steam_id == 0 {
		return error('Steam clan chat member is unavailable')
	}
	return steam_id
}

// send_clan_chat_message sends a text message to the given clan chat room.
pub fn send_clan_chat_message(clan_chat_id u64, text string) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsSendClanChatMessageFn(bridge.sym('SteamAPI_ISteamFriends_SendClanChatMessage')!)
	return func(friends, clan_chat_id, text.str)
}

// get_clan_chat_message reads a received clan chat message.
pub fn get_clan_chat_message(clan_chat_id u64, message_id i32) !ClanChatMessage {
	friends := steam_friends()!
	mut data := []u8{len: clan_chat_message_len}
	mut entry_type := i32(0)
	mut chatter := u64(0)
	func := SteamAPIISteamFriendsGetClanChatMessageFn(bridge.sym('SteamAPI_ISteamFriends_GetClanChatMessage')!)
	written := func(friends, clan_chat_id, message_id, data.data, clan_chat_message_len, &entry_type,
		&chatter)
	if written <= 0 {
		return error('Steam clan chat message is unavailable')
	}
	return ClanChatMessage{
		chatter:    chatter
		entry_type: entry_type
		text:       native_cstring(&char(data.data))
	}
}

// is_clan_chat_admin reports whether the given user is an admin of the clan chat.
pub fn is_clan_chat_admin(clan_chat_id u64, steam_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsIsClanChatAdminFn(bridge.sym('SteamAPI_ISteamFriends_IsClanChatAdmin')!)
	return func(friends, clan_chat_id, steam_id)
}

// is_clan_chat_window_open_in_steam reports whether the clan chat window is open in Steam.
pub fn is_clan_chat_window_open_in_steam(clan_chat_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsIsClanChatWindowOpenInSteamFn(bridge.sym('SteamAPI_ISteamFriends_IsClanChatWindowOpenInSteam')!)
	return func(friends, clan_chat_id)
}

// open_clan_chat_window_in_steam opens the clan chat window in Steam.
pub fn open_clan_chat_window_in_steam(clan_chat_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsOpenClanChatWindowInSteamFn(bridge.sym('SteamAPI_ISteamFriends_OpenClanChatWindowInSteam')!)
	return func(friends, clan_chat_id)
}

// close_clan_chat_window_in_steam closes the clan chat window in Steam.
pub fn close_clan_chat_window_in_steam(clan_chat_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsCloseClanChatWindowInSteamFn(bridge.sym('SteamAPI_ISteamFriends_CloseClanChatWindowInSteam')!)
	return func(friends, clan_chat_id)
}

// set_listen_for_friends_messages enables or disables intercepting friend chat messages.
pub fn set_listen_for_friends_messages(intercept bool) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsSetListenForFriendsMessagesFn(bridge.sym('SteamAPI_ISteamFriends_SetListenForFriendsMessages')!)
	return func(friends, intercept)
}

// reply_to_friend_message sends a chat message to the given friend.
pub fn reply_to_friend_message(steam_id u64, message string) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsReplyToFriendMessageFn(bridge.sym('SteamAPI_ISteamFriends_ReplyToFriendMessage')!)
	return func(friends, steam_id, message.str)
}

// get_friend_message reads an intercepted friend chat message.
pub fn get_friend_message(steam_id u64, message_id i32) !FriendChatMessage {
	friends := steam_friends()!
	mut data := []u8{len: friend_chat_message_len}
	mut entry_type := i32(0)
	func := SteamAPIISteamFriendsGetFriendMessageFn(bridge.sym('SteamAPI_ISteamFriends_GetFriendMessage')!)
	written := func(friends, steam_id, message_id, data.data, friend_chat_message_len, &entry_type)
	if written <= 0 {
		return error('Steam friend message is unavailable')
	}
	return FriendChatMessage{
		entry_type: entry_type
		text:       native_cstring(&char(data.data))
	}
}

// get_follower_count requests the follower count of the given user.
pub fn get_follower_count(steam_id u64) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetFollowerCountFn(bridge.sym('SteamAPI_ISteamFriends_GetFollowerCount')!)
	call := func(friends, steam_id)
	if call == 0 {
		return error('Steam follower count could not be requested')
	}
	return call
}

// is_following requests whether the current user follows the given user.
pub fn is_following(steam_id u64) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsIsFollowingFn(bridge.sym('SteamAPI_ISteamFriends_IsFollowing')!)
	call := func(friends, steam_id)
	if call == 0 {
		return error('Steam following state could not be requested')
	}
	return call
}

// enumerate_following_list requests the list of users the current user follows.
pub fn enumerate_following_list(start_index u32) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsEnumerateFollowingListFn(bridge.sym('SteamAPI_ISteamFriends_EnumerateFollowingList')!)
	call := func(friends, start_index)
	if call == 0 {
		return error('Steam following list could not be requested')
	}
	return call
}

// is_clan_public reports whether the given clan is public.
pub fn is_clan_public(clan_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsIsClanPublicFn(bridge.sym('SteamAPI_ISteamFriends_IsClanPublic')!)
	return func(friends, clan_id)
}

// is_clan_official_game_group reports whether the given clan is the official game group.
pub fn is_clan_official_game_group(clan_id u64) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsIsClanOfficialGameGroupFn(bridge.sym('SteamAPI_ISteamFriends_IsClanOfficialGameGroup')!)
	return func(friends, clan_id)
}

// get_num_chats_with_unread_priority_messages returns the number of chats with unread priority messages.
pub fn get_num_chats_with_unread_priority_messages() !i32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetNumChatsWithUnreadPriorityMessagesFn(bridge.sym('SteamAPI_ISteamFriends_GetNumChatsWithUnreadPriorityMessages')!)
	return func(friends)
}

// register_protocol_in_overlay_browser intercepts overlay browser navigations for the given protocol.
pub fn register_protocol_in_overlay_browser(protocol string) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsRegisterProtocolInOverlayBrowserFn(bridge.sym('SteamAPI_ISteamFriends_RegisterProtocolInOverlayBrowser')!)
	return func(friends, protocol.str)
}

// request_equipped_profile_items requests the equipped community profile items of the given user.
pub fn request_equipped_profile_items(steam_id u64) !u64 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsRequestEquippedProfileItemsFn(bridge.sym('SteamAPI_ISteamFriends_RequestEquippedProfileItems')!)
	call := func(friends, steam_id)
	if call == 0 {
		return error('Steam equipped profile items could not be requested')
	}
	return call
}

// has_equipped_profile_item reports whether the user has the given profile item equipped.
pub fn has_equipped_profile_item(steam_id u64, item_type i32) !bool {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsBHasEquippedProfileItemFn(bridge.sym('SteamAPI_ISteamFriends_BHasEquippedProfileItem')!)
	return func(friends, steam_id, item_type)
}

// get_profile_item_property_string returns a string property of an equipped profile item.
pub fn get_profile_item_property_string(steam_id u64, item_type i32, property i32) !string {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetProfileItemPropertyStringFn(bridge.sym('SteamAPI_ISteamFriends_GetProfileItemPropertyString')!)
	return native_cstring(func(friends, steam_id, item_type, property))
}

// get_profile_item_property_uint returns an integer property of an equipped profile item.
pub fn get_profile_item_property_uint(steam_id u64, item_type i32, property i32) !u32 {
	friends := steam_friends()!
	func := SteamAPIISteamFriendsGetProfileItemPropertyUintFn(bridge.sym('SteamAPI_ISteamFriends_GetProfileItemPropertyUint')!)
	return func(friends, steam_id, item_type, property)
}
