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

// callback_steam_servers_connected is issued when the client connects to Steam servers.
pub const callback_steam_servers_connected = 101
// callback_steam_server_connect_failure is issued for SteamServerConnectFailure_t.
pub const callback_steam_server_connect_failure = 102
// callback_steam_servers_disconnected is issued for SteamServersDisconnected_t.
pub const callback_steam_servers_disconnected = 103
// callback_client_game_server_deny is issued for ClientGameServerDeny_t.
pub const callback_client_game_server_deny = 113
// callback_ipc_failure is issued for IPCFailure_t.
pub const callback_ipc_failure = 117
// callback_licenses_updated is issued for LicensesUpdated_t.
pub const callback_licenses_updated = 125
// callback_validate_auth_ticket_response is issued when an auth session ticket is validated.
pub const callback_validate_auth_ticket_response = 143
// callback_micro_txn_authorization_response is issued for MicroTxnAuthorizationResponse_t.
pub const callback_micro_txn_authorization_response = 152
// callback_encrypted_app_ticket_response is issued when an encrypted app ticket request completes.
pub const callback_encrypted_app_ticket_response = 154
// callback_get_auth_session_ticket_response is issued when a session auth ticket is ready.
pub const callback_get_auth_session_ticket_response = 163
// callback_game_web_callback is issued for GameWebCallback_t.
pub const callback_game_web_callback = 164
// callback_store_auth_url_response is issued for StoreAuthURLResponse_t.
pub const callback_store_auth_url_response = 165
// callback_market_eligibility_response is issued for MarketEligibilityResponse_t.
pub const callback_market_eligibility_response = 166
// callback_duration_control is issued for DurationControl_t.
pub const callback_duration_control = 167
// callback_get_ticket_for_web_api_response is issued when a web API auth ticket is ready.
pub const callback_get_ticket_for_web_api_response = 168
// callback_persona_state_change is issued when a user's persona data changes.
pub const callback_persona_state_change = 304
// callback_game_overlay_activated is issued when the Steam overlay opens or closes.
pub const callback_game_overlay_activated = 331
// callback_game_server_change_requested is issued for GameServerChangeRequested_t.
pub const callback_game_server_change_requested = 332
// callback_game_lobby_join_requested is issued for GameLobbyJoinRequested_t.
pub const callback_game_lobby_join_requested = 333
// callback_avatar_image_loaded is issued when a requested avatar image is ready.
pub const callback_avatar_image_loaded = 334
// callback_clan_officer_list_response is issued for ClanOfficerListResponse_t.
pub const callback_clan_officer_list_response = 335
// callback_friend_rich_presence_update is issued for FriendRichPresenceUpdate_t.
pub const callback_friend_rich_presence_update = 336
// callback_game_rich_presence_join_requested is issued for GameRichPresenceJoinRequested_t.
pub const callback_game_rich_presence_join_requested = 337
// callback_game_connected_clan_chat_msg is issued for GameConnectedClanChatMsg_t.
pub const callback_game_connected_clan_chat_msg = 338
// callback_game_connected_chat_join is issued for GameConnectedChatJoin_t.
pub const callback_game_connected_chat_join = 339
// callback_game_connected_chat_leave is issued for GameConnectedChatLeave_t.
pub const callback_game_connected_chat_leave = 340
// callback_download_clan_activity_counts_result is issued for DownloadClanActivityCountsResult_t.
pub const callback_download_clan_activity_counts_result = 341
// callback_join_clan_chat_room_completion_result is issued for JoinClanChatRoomCompletionResult_t.
pub const callback_join_clan_chat_room_completion_result = 342
// callback_game_connected_friend_chat_msg is issued for GameConnectedFriendChatMsg_t.
pub const callback_game_connected_friend_chat_msg = 343
// callback_friends_get_follower_count is issued for FriendsGetFollowerCount_t.
pub const callback_friends_get_follower_count = 344
// callback_friends_is_following is issued for FriendsIsFollowing_t.
pub const callback_friends_is_following = 345
// callback_friends_enumerate_following_list is issued for FriendsEnumerateFollowingList_t.
pub const callback_friends_enumerate_following_list = 346
// callback_unread_chat_messages_changed is issued for UnreadChatMessagesChanged_t.
pub const callback_unread_chat_messages_changed = 348
// callback_overlay_browser_protocol_navigation is issued for OverlayBrowserProtocolNavigation_t.
pub const callback_overlay_browser_protocol_navigation = 349
// callback_equipped_profile_items_changed is issued for EquippedProfileItemsChanged_t.
pub const callback_equipped_profile_items_changed = 350
// callback_equipped_profile_items is issued for EquippedProfileItems_t.
pub const callback_equipped_profile_items = 351
// callback_ip_country is issued when the client IP country changes.
pub const callback_ip_country = 701
// callback_low_battery_power is issued when remaining battery time is low.
pub const callback_low_battery_power = 702
// callback_api_call_completed is issued when an async Steam API call finishes.
pub const callback_api_call_completed = 703
// callback_steam_shutdown is issued when Steam wants the game to shut down.
pub const callback_steam_shutdown = 704
// callback_check_file_signature is issued when a file signature check completes.
pub const callback_check_file_signature = 705
// callback_gamepad_text_input_dismissed is issued when the full-screen gamepad text input closes.
pub const callback_gamepad_text_input_dismissed = 714
// callback_app_resuming_from_suspend is issued when the app resumes from suspend.
pub const callback_app_resuming_from_suspend = 736
// callback_floating_gamepad_text_input_dismissed is issued when the floating gamepad keyboard closes.
pub const callback_floating_gamepad_text_input_dismissed = 738
// callback_filter_text_dictionary_changed is issued when the text filtering dictionary changes.
pub const callback_filter_text_dictionary_changed = 739
// callback_favorites_list_changed is issued for FavoritesListChanged_t.
pub const callback_favorites_list_changed = 502
// callback_lobby_invite is issued for LobbyInvite_t.
pub const callback_lobby_invite = 503
// callback_lobby_enter is issued when the local user enters a lobby.
pub const callback_lobby_enter = 504
// callback_lobby_data_update is issued when lobby metadata changes.
pub const callback_lobby_data_update = 505
// callback_lobby_chat_update is issued when lobby membership changes.
pub const callback_lobby_chat_update = 506
// callback_lobby_chat_msg is issued when a lobby chat message arrives.
pub const callback_lobby_chat_msg = 507
// callback_lobby_game_created is issued for LobbyGameCreated_t.
pub const callback_lobby_game_created = 509
// callback_lobby_match_list is issued when a lobby list request completes.
pub const callback_lobby_match_list = 510
// callback_lobby_kicked is issued for LobbyKicked_t.
pub const callback_lobby_kicked = 512
// callback_lobby_created is issued when a create lobby request completes.
pub const callback_lobby_created = 513
// callback_favorites_list_accounts_updated is issued for FavoritesListAccountsUpdated_t.
pub const callback_favorites_list_accounts_updated = 516
// callback_join_party is issued when a join party request completes.
pub const callback_join_party = 5301
// callback_create_party_beacon is issued when a create party beacon request completes.
pub const callback_create_party_beacon = 5302
// callback_party_reservation is issued when a user reserves a slot on a party beacon.
pub const callback_party_reservation = 5303
// callback_change_party_beacon_slots is issued when a change open slots request completes.
pub const callback_change_party_beacon_slots = 5304
// callback_available_party_beacon_locations_updated is issued when party beacon locations change.
pub const callback_available_party_beacon_locations_updated = 5305
// callback_active_party_beacons_updated is issued when the active party beacon list changes.
pub const callback_active_party_beacons_updated = 5306
// callback_remote_storage_file_share_result is issued for RemoteStorageFileShareResult_t.
pub const callback_remote_storage_file_share_result = 1307
// callback_remote_storage_publish_file_result is issued for RemoteStoragePublishFileResult_t.
pub const callback_remote_storage_publish_file_result = 1309
// callback_remote_storage_delete_published_file_result is issued for RemoteStorageDeletePublishedFileResult_t.
pub const callback_remote_storage_delete_published_file_result = 1311
// callback_remote_storage_enumerate_user_published_files_result is issued for RemoteStorageEnumerateUserPublishedFilesResult_t.
pub const callback_remote_storage_enumerate_user_published_files_result = 1312
// callback_remote_storage_subscribe_published_file_result is issued for RemoteStorageSubscribePublishedFileResult_t.
pub const callback_remote_storage_subscribe_published_file_result = 1313
// callback_remote_storage_enumerate_user_subscribed_files_result is issued for RemoteStorageEnumerateUserSubscribedFilesResult_t.
pub const callback_remote_storage_enumerate_user_subscribed_files_result = 1314
// callback_remote_storage_unsubscribe_published_file_result is issued for RemoteStorageUnsubscribePublishedFileResult_t.
pub const callback_remote_storage_unsubscribe_published_file_result = 1315
// callback_remote_storage_update_published_file_result is issued for RemoteStorageUpdatePublishedFileResult_t.
pub const callback_remote_storage_update_published_file_result = 1316
// callback_remote_storage_download_ugc_result is issued for RemoteStorageDownloadUGCResult_t.
pub const callback_remote_storage_download_ugc_result = 1317
// callback_remote_storage_get_published_file_details_result is issued for RemoteStorageGetPublishedFileDetailsResult_t.
pub const callback_remote_storage_get_published_file_details_result = 1318
// callback_remote_storage_enumerate_workshop_files_result is issued for RemoteStorageEnumerateWorkshopFilesResult_t.
pub const callback_remote_storage_enumerate_workshop_files_result = 1319
// callback_remote_storage_get_published_item_vote_details_result is issued for RemoteStorageGetPublishedItemVoteDetailsResult_t.
pub const callback_remote_storage_get_published_item_vote_details_result = 1320
// callback_remote_storage_published_file_subscribed is issued for RemoteStoragePublishedFileSubscribed_t.
pub const callback_remote_storage_published_file_subscribed = 1321
// callback_remote_storage_published_file_unsubscribed is issued for RemoteStoragePublishedFileUnsubscribed_t.
pub const callback_remote_storage_published_file_unsubscribed = 1322
// callback_remote_storage_published_file_deleted is issued for RemoteStoragePublishedFileDeleted_t.
pub const callback_remote_storage_published_file_deleted = 1323
// callback_remote_storage_update_user_published_item_vote_result is issued for RemoteStorageUpdateUserPublishedItemVoteResult_t.
pub const callback_remote_storage_update_user_published_item_vote_result = 1324
// callback_remote_storage_user_vote_details is issued for RemoteStorageUserVoteDetails_t.
pub const callback_remote_storage_user_vote_details = 1325
// callback_remote_storage_enumerate_user_shared_workshop_files_result is issued for RemoteStorageEnumerateUserSharedWorkshopFilesResult_t.
pub const callback_remote_storage_enumerate_user_shared_workshop_files_result = 1326
// callback_remote_storage_set_user_published_file_action_result is issued for RemoteStorageSetUserPublishedFileActionResult_t.
pub const callback_remote_storage_set_user_published_file_action_result = 1327
// callback_remote_storage_enumerate_published_files_by_user_action_result is issued for RemoteStorageEnumeratePublishedFilesByUserActionResult_t.
pub const callback_remote_storage_enumerate_published_files_by_user_action_result = 1328
// callback_remote_storage_publish_file_progress is issued for RemoteStoragePublishFileProgress_t.
pub const callback_remote_storage_publish_file_progress = 1329
// callback_remote_storage_published_file_updated is issued for RemoteStoragePublishedFileUpdated_t.
pub const callback_remote_storage_published_file_updated = 1330
// callback_remote_storage_file_write_async_complete is issued for RemoteStorageFileWriteAsyncComplete_t.
pub const callback_remote_storage_file_write_async_complete = 1331
// callback_remote_storage_file_read_async_complete is issued for RemoteStorageFileReadAsyncComplete_t.
pub const callback_remote_storage_file_read_async_complete = 1332
// callback_remote_storage_local_file_change is issued for RemoteStorageLocalFileChange_t.
pub const callback_remote_storage_local_file_change = 1333
// callback_user_stats_received is issued when current user stats are ready.
pub const callback_user_stats_received = 1101
// callback_user_stats_stored is issued when stats and achievements are stored.
pub const callback_user_stats_stored = 1102
// callback_user_achievement_stored is issued when an achievement is stored.
pub const callback_user_achievement_stored = 1103
// callback_leaderboard_find_result is issued when a leaderboard find request completes.
pub const callback_leaderboard_find_result = 1104
// callback_leaderboard_scores_downloaded is issued when leaderboard rows are ready.
pub const callback_leaderboard_scores_downloaded = 1105
// callback_leaderboard_score_uploaded is issued when a leaderboard score upload completes.
pub const callback_leaderboard_score_uploaded = 1106
// callback_number_of_current_players is issued for NumberOfCurrentPlayers_t.
pub const callback_number_of_current_players = 1107
// callback_user_stats_unloaded is issued for UserStatsUnloaded_t.
pub const callback_user_stats_unloaded = 1108
// callback_user_achievement_icon_fetched is issued for UserAchievementIconFetched_t.
pub const callback_user_achievement_icon_fetched = 1109
// callback_global_achievement_percentages_ready is issued for GlobalAchievementPercentagesReady_t.
pub const callback_global_achievement_percentages_ready = 1110
// callback_leaderboard_ugc_set is issued for LeaderboardUGCSet_t.
pub const callback_leaderboard_ugc_set = 1111
// callback_global_stats_received is issued for GlobalStatsReceived_t.
pub const callback_global_stats_received = 1112
// callback_dlc_installed is issued for DlcInstalled_t.
pub const callback_dlc_installed = 1005
// callback_new_url_launch_parameters is issued for NewUrlLaunchParameters_t.
pub const callback_new_url_launch_parameters = 1014
// callback_app_proof_of_purchase_key_response is issued for AppProofOfPurchaseKeyResponse_t.
pub const callback_app_proof_of_purchase_key_response = 1021
// callback_file_details_result is issued for FileDetailsResult_t.
pub const callback_file_details_result = 1023
// callback_timed_trial_status is issued for TimedTrialStatus_t.
pub const callback_timed_trial_status = 1030
// callback_p2p_session_request is issued for P2PSessionRequest_t.
pub const callback_p2p_session_request = 1202
// callback_p2p_session_connect_fail is issued for P2PSessionConnectFail_t.
pub const callback_p2p_session_connect_fail = 1203
// callback_socket_status is issued for SocketStatusCallback_t.
pub const callback_socket_status = 1201
// callback_screenshot_ready is issued when a screenshot is added to the library.
pub const callback_screenshot_ready = 2301
// callback_screenshot_requested is issued when the user requests a screenshot and the game hooked it.
pub const callback_screenshot_requested = 2302
// callback_music_playback_status_changed is issued when Steam music playback status changes.
pub const callback_music_playback_status_changed = 4001
// callback_music_volume_changed is issued when Steam music volume changes.
pub const callback_music_volume_changed = 4002
// callback_http_request_completed is issued when an HTTP request finishes.
pub const callback_http_request_completed = 2101
// callback_http_request_headers_received is issued when HTTP response headers arrive.
pub const callback_http_request_headers_received = 2102
// callback_http_request_data_received is issued when a streaming HTTP response chunk arrives.
pub const callback_http_request_data_received = 2103
// callback_input_device_connected is issued when a Steam Input device connects.
pub const callback_input_device_connected = 2801
// callback_input_device_disconnected is issued when a Steam Input device disconnects.
pub const callback_input_device_disconnected = 2802
// callback_input_configuration_loaded is issued when a Steam Input configuration is loaded.
pub const callback_input_configuration_loaded = 2803
// callback_input_gamepad_slot_change is issued when a Steam Input gamepad slot changes.
pub const callback_input_gamepad_slot_change = 2804
// callback_ugc_query_completed is issued when a Workshop query completes.
pub const callback_ugc_query_completed = 3401
// callback_ugc_details_result is issued when a Workshop details request completes.
pub const callback_ugc_details_result = 3402
// callback_ugc_item_created is issued when a Workshop item is created.
pub const callback_ugc_item_created = 3403
// callback_ugc_item_update_submitted is issued when a Workshop item update is submitted.
pub const callback_ugc_item_update_submitted = 3404
// callback_ugc_item_installed is issued when a Workshop item is installed or updated.
pub const callback_ugc_item_installed = 3405
// callback_ugc_item_downloaded is issued when a Workshop item download completes.
pub const callback_ugc_item_downloaded = 3406
// callback_ugc_favorite_changed is issued when a Workshop favorite is added or removed.
pub const callback_ugc_favorite_changed = 3407
// callback_ugc_item_vote_set is issued when a Workshop item vote is stored.
pub const callback_ugc_item_vote_set = 3408
// callback_ugc_item_vote_got is issued when a Workshop item vote is retrieved.
pub const callback_ugc_item_vote_got = 3409
// callback_ugc_playtime_tracking_started is issued when Workshop playtime tracking starts.
pub const callback_ugc_playtime_tracking_started = 3410
// callback_ugc_playtime_tracking_stopped is issued when Workshop playtime tracking stops.
pub const callback_ugc_playtime_tracking_stopped = 3411
// callback_ugc_dependency_added is issued when a Workshop item dependency is added.
pub const callback_ugc_dependency_added = 3412
// callback_ugc_dependency_removed is issued when a Workshop item dependency is removed.
pub const callback_ugc_dependency_removed = 3413
// callback_ugc_app_dependency_added is issued when a Workshop app dependency is added.
pub const callback_ugc_app_dependency_added = 3414
// callback_ugc_app_dependency_removed is issued when a Workshop app dependency is removed.
pub const callback_ugc_app_dependency_removed = 3415
// callback_ugc_app_dependencies_got is issued when Workshop app dependencies are retrieved.
pub const callback_ugc_app_dependencies_got = 3416
// callback_ugc_item_deleted is issued when a Workshop item is deleted.
pub const callback_ugc_item_deleted = 3417
// callback_ugc_subscribed_items_changed is issued when the subscribed Workshop item list changes.
pub const callback_ugc_subscribed_items_changed = 3418
// callback_workshop_eula_status is issued when the Workshop EULA status is retrieved.
pub const callback_workshop_eula_status = 3420
// callback_html_browser_ready is issued when an HTML browser is ready.
pub const callback_html_browser_ready = 4501
// callback_html_needs_paint is issued when an HTML browser needs a paint.
pub const callback_html_needs_paint = 4502
// callback_html_start_request is issued when an HTML browser wants to navigate.
pub const callback_html_start_request = 4503
// callback_html_close_browser is issued when an HTML browser asks to close.
pub const callback_html_close_browser = 4504
// callback_html_url_changed is issued when an HTML browser URL changes.
pub const callback_html_url_changed = 4505
// callback_html_finished_request is issued when an HTML page finishes loading.
pub const callback_html_finished_request = 4506
// callback_html_open_link_in_new_tab is issued when an HTML page opens a link in a new tab.
pub const callback_html_open_link_in_new_tab = 4507
// callback_html_changed_title is issued when an HTML page title changes.
pub const callback_html_changed_title = 4508
// callback_html_search_results is issued when an HTML find operation completes.
pub const callback_html_search_results = 4509
// callback_html_can_go_back_and_forward is issued when HTML history navigation availability changes.
pub const callback_html_can_go_back_and_forward = 4510
// callback_html_horizontal_scroll is issued when HTML horizontal scroll state changes.
pub const callback_html_horizontal_scroll = 4511
// callback_html_vertical_scroll is issued when HTML vertical scroll state changes.
pub const callback_html_vertical_scroll = 4512
// callback_html_link_at_position is issued when an HTML link query completes.
pub const callback_html_link_at_position = 4513
// callback_html_js_alert is issued when an HTML page shows a JavaScript alert.
pub const callback_html_js_alert = 4514
// callback_html_js_confirm is issued when an HTML page shows a JavaScript confirm dialog.
pub const callback_html_js_confirm = 4515
// callback_html_file_open_dialog is issued when an HTML page opens a file dialog.
pub const callback_html_file_open_dialog = 4516
// callback_html_new_window is issued when an HTML page tries to open a new window.
pub const callback_html_new_window = 4521
// callback_html_set_cursor is issued when an HTML browser requests a cursor change.
pub const callback_html_set_cursor = 4522
// callback_html_status_text is issued when an HTML browser reports status text.
pub const callback_html_status_text = 4523
// callback_html_show_tooltip is issued when an HTML browser shows a tooltip.
pub const callback_html_show_tooltip = 4524
// callback_html_update_tooltip is issued when an HTML browser updates a tooltip.
pub const callback_html_update_tooltip = 4525
// callback_html_hide_tooltip is issued when an HTML browser hides a tooltip.
pub const callback_html_hide_tooltip = 4526
// callback_html_browser_restarted is issued when an HTML browser restarts after a failure.
pub const callback_html_browser_restarted = 4527
// callback_inventory_result_ready is issued when an inventory result handle is ready.
pub const callback_inventory_result_ready = 4700
// callback_inventory_full_update is issued when a newer full inventory result is ready.
pub const callback_inventory_full_update = 4701
// callback_inventory_definition_update is issued when item definitions are updated.
pub const callback_inventory_definition_update = 4702
// callback_inventory_eligible_promo_item_defs is issued when eligible promo definitions are ready.
pub const callback_inventory_eligible_promo_item_defs = 4703
// callback_inventory_start_purchase_result is issued when an inventory purchase starts.
pub const callback_inventory_start_purchase_result = 4704
// callback_inventory_request_prices_result is issued when inventory prices are ready.
pub const callback_inventory_request_prices_result = 4705
// callback_timeline_game_phase_recording_exists is issued when a game phase recording query completes.
pub const callback_timeline_game_phase_recording_exists = 6001
// callback_timeline_event_recording_exists is issued when a timeline event recording query completes.
pub const callback_timeline_event_recording_exists = 6002
// callback_video_url_result is issued when a video streaming URL request completes.
pub const callback_video_url_result = 4611
// callback_opf_settings_result is issued when an OPF settings request completes.
pub const callback_opf_settings_result = 4624
// callback_broadcast_upload_start is issued when a Steam broadcast upload starts.
pub const callback_broadcast_upload_start = 4604
// callback_broadcast_upload_stop is issued when a Steam broadcast upload stops.
pub const callback_broadcast_upload_stop = 4605
// callback_parental_settings_changed is issued when Steam parental settings change.
pub const callback_parental_settings_changed = 5001
// callback_remote_play_session_connected is issued when a Remote Play session connects.
pub const callback_remote_play_session_connected = 5701
// callback_remote_play_session_disconnected is issued when a Remote Play session disconnects.
pub const callback_remote_play_session_disconnected = 5702
// callback_remote_play_together_guest_invite is issued when a Remote Play Together guest invite is created.
pub const callback_remote_play_together_guest_invite = 5703
// callback_remote_play_session_avatar_loaded is issued when a Remote Play session avatar is ready.
pub const callback_remote_play_session_avatar_loaded = 5704
// callback_networking_messages_session_request is issued when a remote host wants a messages session.
pub const callback_networking_messages_session_request = 1251
// callback_networking_messages_session_failed is issued when a messages session fails.
pub const callback_networking_messages_session_failed = 1252
// callback_net_connection_status_changed is issued when a networking connection changes state.
pub const callback_net_connection_status_changed = 1221
// callback_net_authentication_status is issued when networking authentication status changes.
pub const callback_net_authentication_status = 1222
// callback_networking_relay_network_status is issued when Steam Datagram Relay status changes.
pub const callback_networking_relay_network_status = 1281
// callback_gs_client_approve is issued for GSClientApprove_t.
pub const callback_gs_client_approve = 201
// callback_gs_client_deny is issued for GSClientDeny_t.
pub const callback_gs_client_deny = 202
// callback_gs_client_kick is issued for GSClientKick_t.
pub const callback_gs_client_kick = 203
// callback_gs_client_achievement_status is issued for GSClientAchievementStatus_t.
pub const callback_gs_client_achievement_status = 206
// callback_gs_policy_response is issued for GSPolicyResponse_t.
pub const callback_gs_policy_response = 115
// callback_gs_gameplay_stats is issued for GSGameplayStats_t.
pub const callback_gs_gameplay_stats = 207
// callback_gs_client_group_status is issued for GSClientGroupStatus_t.
pub const callback_gs_client_group_status = 208
// callback_gs_reputation is issued for GSReputation_t.
pub const callback_gs_reputation = 209
// callback_associate_with_clan_result is issued for AssociateWithClanResult_t.
pub const callback_associate_with_clan_result = 210
// callback_compute_new_player_compatibility_result is issued for ComputeNewPlayerCompatibilityResult_t.
pub const callback_compute_new_player_compatibility_result = 211
// callback_gs_stats_received is issued for GSStatsReceived_t.
pub const callback_gs_stats_received = 1800
// callback_gs_stats_stored is issued for GSStatsStored_t.
pub const callback_gs_stats_stored = 1801
// callback_gs_stats_unloaded is issued for GSStatsUnloaded_t.
pub const callback_gs_stats_unloaded = 1108
// callback_net_fake_ip_result is issued when a FakeIP allocation request completes.
pub const callback_net_fake_ip_result = 1223

// Callback is a Steamworks event delivered by run_callbacks.
pub struct Callback {
pub:
	user i32
	id   int
	data []u8
}

// SteamServerConnectFailure is the typed payload of this Steam callback.
pub struct SteamServerConnectFailure {
pub:
	result         i32
	still_retrying bool
}

// SteamServersDisconnected is the typed payload of this Steam callback.
pub struct SteamServersDisconnected {
pub:
	result i32
}

// ClientGameServerDeny is the typed payload of this Steam callback.
pub struct ClientGameServerDeny {
pub:
	app_id           u32
	game_server_ip   u32
	game_server_port u16
	secure           u16
	reason           u32
}

// IPCFailure is the typed payload of this Steam callback.
pub struct IPCFailure {
pub:
	failure_type u8
}

// ValidateAuthTicketResponse is the typed payload of callback_validate_auth_ticket_response.
pub struct ValidateAuthTicketResponse {
pub:
	steam_id       u64
	response       i32
	owner_steam_id u64
}

// MicroTxnAuthorizationResponse is the typed payload of this Steam callback.
pub struct MicroTxnAuthorizationResponse {
pub:
	app_id     u32
	order_id   u64
	authorized u8
}

// EncryptedAppTicketResponse is the typed payload of callback_encrypted_app_ticket_response.
pub struct EncryptedAppTicketResponse {
pub:
	result i32
}

// GetAuthSessionTicketResponse is the typed payload of callback_get_auth_session_ticket_response.
pub struct GetAuthSessionTicketResponse {
pub:
	ticket u32
	result i32
}

// GameWebCallback is the typed payload of this Steam callback.
pub struct GameWebCallback {
pub:
	url string
}

// StoreAuthURLResponse is the typed payload of this Steam callback.
pub struct StoreAuthURLResponse {
pub:
	url string
}

// MarketEligibilityResponse is the typed payload of this Steam callback.
pub struct MarketEligibilityResponse {
pub:
	allowed                   bool
	not_allowed_reason        i32
	allowed_at_time           u32
	steam_guard_required_days i32
	new_device_cooldown       i32
}

// DurationControl is the typed payload of this Steam callback.
pub struct DurationControl {
pub:
	result            i32
	app_id            u32
	applicable        bool
	seconds_last_5h   i32
	progress          i32
	notification      i32
	seconds_today     i32
	seconds_remaining i32
}

// GetTicketForWebApiResponse is the typed payload of callback_get_ticket_for_web_api_response.
pub struct GetTicketForWebApiResponse {
pub:
	ticket u32
	result i32
	data   []u8
}

// PersonaStateChange is the typed payload of callback_persona_state_change.
pub struct PersonaStateChange {
pub:
	steam_id     u64
	change_flags i32
}

// GameOverlayActivated is the typed payload of callback_game_overlay_activated.
pub struct GameOverlayActivated {
pub:
	active         bool
	user_initiated bool
	app_id         u32
	overlay_pid    u32
}

// GameServerChangeRequested is the typed payload of this Steam callback.
pub struct GameServerChangeRequested {
pub:
	server   string
	password string
}

// GameLobbyJoinRequested is the typed payload of this Steam callback.
pub struct GameLobbyJoinRequested {
pub:
	steam_id_lobby  u64
	steam_id_friend u64
}

// AvatarImageLoaded is the typed payload of callback_avatar_image_loaded.
pub struct AvatarImageLoaded {
pub:
	steam_id u64
	image    i32
	width    i32
	height   i32
}

// ClanOfficerListResponse is the typed payload of this Steam callback.
pub struct ClanOfficerListResponse {
pub:
	steam_id_clan u64
	officers      i32
	success       u8
}

// FriendRichPresenceUpdate is the typed payload of this Steam callback.
pub struct FriendRichPresenceUpdate {
pub:
	steam_id_friend u64
	app_id          u32
}

// GameRichPresenceJoinRequested is the typed payload of this Steam callback.
pub struct GameRichPresenceJoinRequested {
pub:
	steam_id_friend u64
	connect         string
}

// GameConnectedClanChatMsg is the typed payload of this Steam callback.
pub struct GameConnectedClanChatMsg {
pub:
	steam_id_clan_chat u64
	steam_id_user      u64
	message_id         i32
}

// GameConnectedChatJoin is the typed payload of this Steam callback.
pub struct GameConnectedChatJoin {
pub:
	steam_id_clan_chat u64
	steam_id_user      u64
}

// GameConnectedChatLeave is the typed payload of this Steam callback.
pub struct GameConnectedChatLeave {
pub:
	steam_id_clan_chat u64
	steam_id_user      u64
	kicked             bool
	dropped            bool
}

// DownloadClanActivityCountsResult is the typed payload of this Steam callback.
pub struct DownloadClanActivityCountsResult {
pub:
	success bool
}

// JoinClanChatRoomCompletionResult is the typed payload of this Steam callback.
pub struct JoinClanChatRoomCompletionResult {
pub:
	steam_id_clan_chat       u64
	chat_room_enter_response i32
}

// GameConnectedFriendChatMsg is the typed payload of this Steam callback.
pub struct GameConnectedFriendChatMsg {
pub:
	steam_id_user u64
	message_id    i32
}

// FriendsGetFollowerCount is the typed payload of this Steam callback.
pub struct FriendsGetFollowerCount {
pub:
	result   i32
	steam_id u64
	count    i32
}

// FriendsIsFollowing is the typed payload of this Steam callback.
pub struct FriendsIsFollowing {
pub:
	result       i32
	steam_id     u64
	is_following bool
}

// FriendsEnumerateFollowingList is the typed payload of this Steam callback.
pub struct FriendsEnumerateFollowingList {
pub:
	result             i32
	steam_ids          []u64
	results_returned   i32
	total_result_count i32
}

// OverlayBrowserProtocolNavigation is the typed payload of this Steam callback.
pub struct OverlayBrowserProtocolNavigation {
pub:
	uri string
}

// EquippedProfileItemsChanged is the typed payload of this Steam callback.
pub struct EquippedProfileItemsChanged {
pub:
	steam_id u64
}

// EquippedProfileItems is the typed payload of this Steam callback.
pub struct EquippedProfileItems {
pub:
	result                      i32
	steam_id                    u64
	has_animated_avatar         bool
	has_avatar_frame            bool
	has_profile_modifier        bool
	has_profile_background      bool
	has_mini_profile_background bool
	from_cache                  bool
}

// LowBatteryPower is the typed payload of callback_low_battery_power.
pub struct LowBatteryPower {
pub:
	minutes_left u8
}

// APICallCompleted is the typed payload of this Steam callback.
pub struct APICallCompleted {
pub:
	async_call u64
	callback   i32
	param      u32
}

// CheckFileSignature is the typed payload of callback_check_file_signature.
pub struct CheckFileSignature {
pub:
	result i32
}

// GamepadTextInputDismissed is the typed payload of callback_gamepad_text_input_dismissed.
pub struct GamepadTextInputDismissed {
pub:
	submitted bool
	length    u32
	app_id    u32
}

// FilterTextDictionaryChanged is the typed payload of callback_filter_text_dictionary_changed.
pub struct FilterTextDictionaryChanged {
pub:
	language i32
}

// FavoritesListChanged is the typed payload of this Steam callback.
pub struct FavoritesListChanged {
pub:
	ip         u32
	query_port u32
	conn_port  u32
	app_id     u32
	flags      u32
	add        bool
	account_id u32
}

// LobbyInvite is the typed payload of this Steam callback.
pub struct LobbyInvite {
pub:
	steam_id_user  u64
	steam_id_lobby u64
	game_id        u64
}

// LobbyEnter is the typed payload of callback_lobby_enter.
pub struct LobbyEnter {
pub:
	lobby_id    u64
	permissions u32
	locked      bool
	response    u32
}

// LobbyDataUpdate is the typed payload of callback_lobby_data_update.
pub struct LobbyDataUpdate {
pub:
	lobby_id  u64
	member_id u64
	success   bool
}

// LobbyChatUpdate is the typed payload of this Steam callback.
pub struct LobbyChatUpdate {
pub:
	steam_id_lobby           u64
	steam_id_user_changed    u64
	steam_id_making_change   u64
	chat_member_state_change u32
}

// LobbyChatMsg is the typed payload of callback_lobby_chat_msg.
pub struct LobbyChatMsg {
pub:
	lobby_id   u64
	steam_id   u64
	entry_type u8
	chat_id    u32
}

// LobbyGameCreated is the typed payload of this Steam callback.
pub struct LobbyGameCreated {
pub:
	steam_id_lobby       u64
	steam_id_game_server u64
	ip                   u32
	port                 u16
}

// LobbyMatchList is the typed payload of callback_lobby_match_list.
pub struct LobbyMatchList {
pub:
	matching u32
}

// LobbyKicked is the typed payload of this Steam callback.
pub struct LobbyKicked {
pub:
	steam_id_lobby           u64
	steam_id_admin           u64
	kicked_due_to_disconnect u8
}

// LobbyCreated is the typed payload of callback_lobby_created.
pub struct LobbyCreated {
pub:
	result   i32
	lobby_id u64
}

// FavoritesListAccountsUpdated is the typed payload of this Steam callback.
pub struct FavoritesListAccountsUpdated {
pub:
	result i32
}

// JoinParty is the typed payload of callback_join_party.
pub struct JoinParty {
pub:
	result         i32
	beacon         u64
	owner          u64
	connect_string string
}

// CreatePartyBeacon is the typed payload of callback_create_party_beacon.
pub struct CreatePartyBeacon {
pub:
	result i32
	beacon u64
}

// PartyReservation is the typed payload of callback_party_reservation.
pub struct PartyReservation {
pub:
	beacon u64
	joiner u64
}

// ChangePartyBeaconSlots is the typed payload of callback_change_party_beacon_slots.
pub struct ChangePartyBeaconSlots {
pub:
	result i32
}

// RemoteStorageFileShareResult is the typed payload of this Steam callback.
pub struct RemoteStorageFileShareResult {
pub:
	result   i32
	file     u64
	filename string
}

// RemoteStoragePublishFileResult is the typed payload of this Steam callback.
pub struct RemoteStoragePublishFileResult {
pub:
	result                                        i32
	published_file_id                             u64
	user_needs_to_accept_workshop_legal_agreement bool
}

// RemoteStorageDeletePublishedFileResult is the typed payload of this Steam callback.
pub struct RemoteStorageDeletePublishedFileResult {
pub:
	result            i32
	published_file_id u64
}

// RemoteStorageEnumerateUserPublishedFilesResult is the typed payload of this Steam callback.
pub struct RemoteStorageEnumerateUserPublishedFilesResult {
pub:
	result             i32
	results_returned   i32
	total_result_count i32
	published_file_ids []u64
}

// RemoteStorageSubscribePublishedFileResult is the typed payload of this Steam callback.
pub struct RemoteStorageSubscribePublishedFileResult {
pub:
	result            i32
	published_file_id u64
}

// RemoteStorageEnumerateUserSubscribedFilesResult is the typed payload of this Steam callback.
pub struct RemoteStorageEnumerateUserSubscribedFilesResult {
pub:
	result             i32
	results_returned   i32
	total_result_count i32
	published_file_ids []u64
	subscribed_times   []u32
}

// RemoteStorageUnsubscribePublishedFileResult is the typed payload of this Steam callback.
pub struct RemoteStorageUnsubscribePublishedFileResult {
pub:
	result            i32
	published_file_id u64
}

// RemoteStorageUpdatePublishedFileResult is the typed payload of this Steam callback.
pub struct RemoteStorageUpdatePublishedFileResult {
pub:
	result                                        i32
	published_file_id                             u64
	user_needs_to_accept_workshop_legal_agreement bool
}

// RemoteStorageDownloadUGCResult is the typed payload of this Steam callback.
pub struct RemoteStorageDownloadUGCResult {
pub:
	result         i32
	file           u64
	app_id         u32
	size_in_bytes  i32
	file_name      string
	steam_id_owner u64
}

// RemoteStorageGetPublishedFileDetailsResult is the typed payload of this Steam callback.
pub struct RemoteStorageGetPublishedFileDetailsResult {
pub:
	result            i32
	published_file_id u64
	creator_app_id    u32
	consumer_app_id   u32
	title             string
	description       string
	file              u64
	preview_file      u64
	steam_id_owner    u64
	created_time      u32
	updated_time      u32
	visibility        i32
	banned            bool
	tags              string
	tags_truncated    bool
	file_name         string
	file_size         i32
	preview_file_size i32
	url               string
	file_type         i32
	accepted_for_use  bool
}

// RemoteStorageEnumerateWorkshopFilesResult is the typed payload of this Steam callback.
pub struct RemoteStorageEnumerateWorkshopFilesResult {
pub:
	result             i32
	results_returned   i32
	total_result_count i32
	published_file_ids []u64
	scores             []f32
	app_id             u32
	start_index        u32
}

// RemoteStorageGetPublishedItemVoteDetailsResult is the typed payload of this Steam callback.
pub struct RemoteStorageGetPublishedItemVoteDetailsResult {
pub:
	result            i32
	published_file_id u64
	votes_for         i32
	votes_against     i32
	reports           i32
	score             f32
}

// RemoteStoragePublishedFileSubscribed is the typed payload of this Steam callback.
pub struct RemoteStoragePublishedFileSubscribed {
pub:
	published_file_id u64
	app_id            u32
}

// RemoteStoragePublishedFileUnsubscribed is the typed payload of this Steam callback.
pub struct RemoteStoragePublishedFileUnsubscribed {
pub:
	published_file_id u64
	app_id            u32
}

// RemoteStoragePublishedFileDeleted is the typed payload of this Steam callback.
pub struct RemoteStoragePublishedFileDeleted {
pub:
	published_file_id u64
	app_id            u32
}

// RemoteStorageUpdateUserPublishedItemVoteResult is the typed payload of this Steam callback.
pub struct RemoteStorageUpdateUserPublishedItemVoteResult {
pub:
	result            i32
	published_file_id u64
}

// RemoteStorageUserVoteDetails is the typed payload of this Steam callback.
pub struct RemoteStorageUserVoteDetails {
pub:
	result            i32
	published_file_id u64
	vote              i32
}

// RemoteStorageEnumerateUserSharedWorkshopFilesResult is the typed payload of this Steam callback.
pub struct RemoteStorageEnumerateUserSharedWorkshopFilesResult {
pub:
	result             i32
	results_returned   i32
	total_result_count i32
	published_file_ids []u64
}

// RemoteStorageSetUserPublishedFileActionResult is the typed payload of this Steam callback.
pub struct RemoteStorageSetUserPublishedFileActionResult {
pub:
	result            i32
	published_file_id u64
	action            i32
}

// RemoteStorageEnumeratePublishedFilesByUserActionResult is the typed payload of this Steam callback.
pub struct RemoteStorageEnumeratePublishedFilesByUserActionResult {
pub:
	result             i32
	action             i32
	results_returned   i32
	total_result_count i32
	published_file_ids []u64
	updated_times      []u32
}

// RemoteStoragePublishFileProgress is the typed payload of this Steam callback.
pub struct RemoteStoragePublishFileProgress {
pub:
	percent_file f64
	preview      bool
}

// RemoteStoragePublishedFileUpdated is the typed payload of this Steam callback.
pub struct RemoteStoragePublishedFileUpdated {
pub:
	published_file_id u64
	app_id            u32
	unused            u64
}

// RemoteStorageFileWriteAsyncComplete is the typed payload of this Steam callback.
pub struct RemoteStorageFileWriteAsyncComplete {
pub:
	result i32
}

// RemoteStorageFileReadAsyncComplete is the typed payload of this Steam callback.
pub struct RemoteStorageFileReadAsyncComplete {
pub:
	file_read_async u64
	result          i32
	offset          u32
	read            u32
}

// UserStatsReceived is the typed payload of callback_user_stats_received.
pub struct UserStatsReceived {
pub:
	game_id  u64
	result   i32
	steam_id u64
}

// UserStatsStored is the typed payload of callback_user_stats_stored.
pub struct UserStatsStored {
pub:
	game_id u64
	result  i32
}

// UserAchievementStored is the typed payload of callback_user_achievement_stored.
pub struct UserAchievementStored {
pub:
	game_id u64
	group   bool
	name    string
	current u32
	max     u32
}

// LeaderboardFindResult is the typed payload of callback_leaderboard_find_result.
pub struct LeaderboardFindResult {
pub:
	leaderboard u64
	found       bool
}

// LeaderboardScoresDownloaded is the typed payload of callback_leaderboard_scores_downloaded.
pub struct LeaderboardScoresDownloaded {
pub:
	leaderboard u64
	entries     u64
	count       i32
}

// LeaderboardScoreUploaded is the typed payload of callback_leaderboard_score_uploaded.
pub struct LeaderboardScoreUploaded {
pub:
	success       bool
	leaderboard   u64
	score         i32
	score_changed bool
	rank_new      i32
	rank_previous i32
}

// NumberOfCurrentPlayers is the typed payload of this Steam callback.
pub struct NumberOfCurrentPlayers {
pub:
	success u8
	players i32
}

// UserStatsUnloaded is the typed payload of this Steam callback.
pub struct UserStatsUnloaded {
pub:
	steam_id_user u64
}

// UserAchievementIconFetched is the typed payload of this Steam callback.
pub struct UserAchievementIconFetched {
pub:
	game_id          u64
	achievement_name string
	achieved         bool
	icon_handle      i32
}

// GlobalAchievementPercentagesReady is the typed payload of this Steam callback.
pub struct GlobalAchievementPercentagesReady {
pub:
	game_id u64
	result  i32
}

// LeaderboardUGCSet is the typed payload of this Steam callback.
pub struct LeaderboardUGCSet {
pub:
	result            i32
	steam_leaderboard u64
}

// GlobalStatsReceived is the typed payload of this Steam callback.
pub struct GlobalStatsReceived {
pub:
	game_id u64
	result  i32
}

// DlcInstalled is the typed payload of this Steam callback.
pub struct DlcInstalled {
pub:
	app_id u32
}

// AppProofOfPurchaseKeyResponse is the typed payload of this Steam callback.
pub struct AppProofOfPurchaseKeyResponse {
pub:
	result     i32
	app_id     u32
	key_length u32
	key        string
}

// FileDetailsResult is the typed payload of this Steam callback.
pub struct FileDetailsResult {
pub:
	result    i32
	file_size u64
	file_sha  []u8
	flags     u32
}

// TimedTrialStatus is the typed payload of this Steam callback.
pub struct TimedTrialStatus {
pub:
	app_id          u32
	is_offline      bool
	seconds_allowed u32
	seconds_played  u32
}

// P2PSessionRequest is the typed payload of this Steam callback.
pub struct P2PSessionRequest {
pub:
	steam_id_remote u64
}

// P2PSessionConnectFail is the typed payload of this Steam callback.
pub struct P2PSessionConnectFail {
pub:
	steam_id_remote   u64
	p2p_session_error u8
}

// SocketStatus is the typed payload of this Steam callback.
pub struct SocketStatus {
pub:
	socket          u32
	listen_socket   u32
	steam_id_remote u64
	socket_state    i32
}

// ScreenshotReady is the typed payload of callback_screenshot_ready.
pub struct ScreenshotReady {
pub:
	handle u32
	result i32
}

// MusicVolumeChanged is the typed payload of callback_music_volume_changed.
pub struct MusicVolumeChanged {
pub:
	volume f32
}

// HTTPRequestCompleted is the typed payload of callback_http_request_completed.
pub struct HTTPRequestCompleted {
pub:
	request    u32
	context    u64
	successful bool
	status     i32
	body_size  u32
}

// HTTPRequestHeadersReceived is the typed payload of callback_http_request_headers_received.
pub struct HTTPRequestHeadersReceived {
pub:
	request u32
	context u64
}

// HTTPRequestDataReceived is the typed payload of callback_http_request_data_received.
pub struct HTTPRequestDataReceived {
pub:
	request u32
	context u64
	offset  u32
	bytes   u32
}

// InputDeviceConnected is the typed payload of callback_input_device_connected.
pub struct InputDeviceConnected {
pub:
	handle u64
}

// InputDeviceDisconnected is the typed payload of callback_input_device_disconnected.
pub struct InputDeviceDisconnected {
pub:
	handle u64
}

// InputConfigurationLoaded is the typed payload of callback_input_configuration_loaded.
pub struct InputConfigurationLoaded {
pub:
	app_id           u32
	handle           u64
	mapping_creator  u64
	major_revision   u32
	minor_revision   u32
	uses_steam_input bool
	uses_gamepad_api bool
}

// InputGamepadSlotChange is the typed payload of callback_input_gamepad_slot_change.
pub struct InputGamepadSlotChange {
pub:
	app_id      u32
	handle      u64
	device_type i32
	old_slot    i32
	new_slot    i32
}

// UGCQueryCompleted is the typed payload of callback_ugc_query_completed.
pub struct UGCQueryCompleted {
pub:
	handle      u64
	result      i32
	results     u32
	total       u32
	cached      bool
	next_cursor string
}

// UGCDetailsResult is the typed payload of callback_ugc_details_result.
pub struct UGCDetailsResult {
pub:
	details UGCDetails
	cached  bool
}

// UGCItemCreated is the typed payload of callback_ugc_item_created.
pub struct UGCItemCreated {
pub:
	result            i32
	published_file_id u64
	needs_legal       bool
}

// UGCItemUpdateSubmitted is the typed payload of callback_ugc_item_update_submitted.
pub struct UGCItemUpdateSubmitted {
pub:
	result            i32
	needs_legal       bool
	published_file_id u64
}

// UGCItemInstalled is the typed payload of callback_ugc_item_installed.
pub struct UGCItemInstalled {
pub:
	app_id            u32
	published_file_id u64
	legacy_content    u64
	manifest_id       u64
}

// UGCItemDownloaded is the typed payload of callback_ugc_item_downloaded.
pub struct UGCItemDownloaded {
pub:
	app_id            u32
	published_file_id u64
	result            i32
}

// UGCFavoriteChanged is the typed payload of callback_ugc_favorite_changed.
pub struct UGCFavoriteChanged {
pub:
	published_file_id u64
	result            i32
	was_add           bool
}

// UGCItemVoteSet is the typed payload of callback_ugc_item_vote_set.
pub struct UGCItemVoteSet {
pub:
	published_file_id u64
	result            i32
	vote_up           bool
}

// UGCItemVoteGot is the typed payload of callback_ugc_item_vote_got.
pub struct UGCItemVoteGot {
pub:
	published_file_id u64
	result            i32
	voted_up          bool
	voted_down        bool
	vote_skipped      bool
}

// UGCPlaytimeTracking is the typed payload of playtime tracking callbacks.
pub struct UGCPlaytimeTracking {
pub:
	result i32
}

// UGCDependencyChanged is the typed payload of dependency add and remove callbacks.
pub struct UGCDependencyChanged {
pub:
	result                  i32
	published_file_id       u64
	child_published_file_id u64
}

// UGCAppDependencyChanged is the typed payload of app dependency add and remove callbacks.
pub struct UGCAppDependencyChanged {
pub:
	result            i32
	published_file_id u64
	app_id            u32
}

// UGCAppDependencies is the typed payload of callback_ugc_app_dependencies_got.
pub struct UGCAppDependencies {
pub:
	result            i32
	published_file_id u64
	app_ids           []u32
	total             u32
}

// UGCItemDeleted is the typed payload of callback_ugc_item_deleted.
pub struct UGCItemDeleted {
pub:
	result            i32
	published_file_id u64
}

// UGCSubscribedItemsChanged is the typed payload of callback_ugc_subscribed_items_changed.
pub struct UGCSubscribedItemsChanged {
pub:
	app_id u32
}

// WorkshopEULAStatus is the typed payload of callback_workshop_eula_status.
pub struct WorkshopEULAStatus {
pub:
	result       i32
	app_id       u32
	version      u32
	action_time  u32
	accepted     bool
	needs_action bool
}

// HTMLBrowserReady is the typed payload of callback_html_browser_ready.
pub struct HTMLBrowserReady {
pub:
	browser u32
}

// HTMLNeedsPaint is the typed payload of callback_html_needs_paint.
pub struct HTMLNeedsPaint {
pub:
	browser     u32
	bgra        []u8
	wide        u32
	tall        u32
	update_x    u32
	update_y    u32
	update_wide u32
	update_tall u32
	scroll_x    u32
	scroll_y    u32
	page_scale  f32
	page_serial u32
}

// HTMLStartRequest is the typed payload of callback_html_start_request.
pub struct HTMLStartRequest {
pub:
	browser     u32
	url         string
	target      string
	post_data   string
	is_redirect bool
}

// HTMLCloseBrowser is the typed payload of callback_html_close_browser.
pub struct HTMLCloseBrowser {
pub:
	browser u32
}

// HTMLURLChanged is the typed payload of callback_html_url_changed.
pub struct HTMLURLChanged {
pub:
	browser        u32
	url            string
	post_data      string
	is_redirect    bool
	page_title     string
	new_navigation bool
}

// HTMLFinishedRequest is the typed payload of callback_html_finished_request.
pub struct HTMLFinishedRequest {
pub:
	browser    u32
	url        string
	page_title string
}

// HTMLOpenLinkInNewTab is the typed payload of callback_html_open_link_in_new_tab.
pub struct HTMLOpenLinkInNewTab {
pub:
	browser u32
	url     string
}

// HTMLChangedTitle is the typed payload of callback_html_changed_title.
pub struct HTMLChangedTitle {
pub:
	browser u32
	title   string
}

// HTMLSearchResults is the typed payload of callback_html_search_results.
pub struct HTMLSearchResults {
pub:
	browser       u32
	results       u32
	current_match u32
}

// HTMLCanGoBackAndForward is the typed payload of callback_html_can_go_back_and_forward.
pub struct HTMLCanGoBackAndForward {
pub:
	browser        u32
	can_go_back    bool
	can_go_forward bool
}

// HTMLScroll is the typed payload of HTML horizontal and vertical scroll callbacks.
pub struct HTMLScroll {
pub:
	browser        u32
	scroll_max     u32
	scroll_current u32
	page_scale     f32
	visible        bool
	page_size      u32
}

// HTMLLinkAtPosition is the typed payload of callback_html_link_at_position.
pub struct HTMLLinkAtPosition {
pub:
	browser   u32
	x         u32
	y         u32
	url       string
	input     bool
	live_link bool
}

// HTMLJSDialog is the typed payload of HTML JavaScript alert and confirm callbacks.
pub struct HTMLJSDialog {
pub:
	browser u32
	message string
}

// HTMLFileOpenDialog is the typed payload of callback_html_file_open_dialog.
pub struct HTMLFileOpenDialog {
pub:
	browser      u32
	title        string
	initial_file string
}

// HTMLNewWindow is the typed payload of callback_html_new_window.
pub struct HTMLNewWindow {
pub:
	browser u32
	url     string
	x       u32
	y       u32
	wide    u32
	tall    u32
}

// HTMLSetCursor is the typed payload of callback_html_set_cursor.
pub struct HTMLSetCursor {
pub:
	browser u32
	cursor  u32
}

// HTMLStatusText is the typed payload of HTML status and tooltip callbacks.
pub struct HTMLStatusText {
pub:
	browser u32
	message string
}

// HTMLHideToolTip is the typed payload of callback_html_hide_tooltip.
pub struct HTMLHideToolTip {
pub:
	browser u32
}

// HTMLBrowserRestarted is the typed payload of callback_html_browser_restarted.
pub struct HTMLBrowserRestarted {
pub:
	browser     u32
	old_browser u32
}

// InventoryResultReady is the typed payload of callback_inventory_result_ready.
pub struct InventoryResultReady {
pub:
	result_handle i32
	result        i32
}

// InventoryFullUpdate is the typed payload of callback_inventory_full_update.
pub struct InventoryFullUpdate {
pub:
	result_handle i32
}

// InventoryEligiblePromoItemDefs is the typed payload of callback_inventory_eligible_promo_item_defs.
pub struct InventoryEligiblePromoItemDefs {
pub:
	result   i32
	steam_id u64
	count    i32
	cached   bool
}

// InventoryStartPurchaseResult is the typed payload of callback_inventory_start_purchase_result.
pub struct InventoryStartPurchaseResult {
pub:
	result   i32
	order_id u64
	trans_id u64
}

// InventoryRequestPricesResult is the typed payload of callback_inventory_request_prices_result.
pub struct InventoryRequestPricesResult {
pub:
	result   i32
	currency string
}

// TimelineGamePhaseRecordingExists is the typed payload of callback_timeline_game_phase_recording_exists.
pub struct TimelineGamePhaseRecordingExists {
pub:
	phase_id         string
	recording_ms     u64
	longest_clip_ms  u64
	clip_count       u32
	screenshot_count u32
}

// TimelineEventRecordingExists is the typed payload of callback_timeline_event_recording_exists.
pub struct TimelineEventRecordingExists {
pub:
	event_id         u64
	recording_exists bool
}

// VideoURLResult is the typed payload of callback_video_url_result.
pub struct VideoURLResult {
pub:
	result i32
	app_id u32
	url    string
}

// OPFSettingsResult is the typed payload of callback_opf_settings_result.
pub struct OPFSettingsResult {
pub:
	result i32
	app_id u32
}

// BroadcastUploadStart is the typed payload of callback_broadcast_upload_start.
pub struct BroadcastUploadStart {
pub:
	rtmp bool
}

// BroadcastUploadStop is the typed payload of callback_broadcast_upload_stop.
pub struct BroadcastUploadStop {
pub:
	result i32
}

// RemotePlaySessionConnected is the typed payload of callback_remote_play_session_connected.
pub struct RemotePlaySessionConnected {
pub:
	session_id u32
}

// RemotePlaySessionDisconnected is the typed payload of callback_remote_play_session_disconnected.
pub struct RemotePlaySessionDisconnected {
pub:
	session_id u32
}

// RemotePlayTogetherGuestInvite is the typed payload of callback_remote_play_together_guest_invite.
pub struct RemotePlayTogetherGuestInvite {
pub:
	connect_url string
}

// RemotePlaySessionAvatarLoaded is the typed payload of callback_remote_play_session_avatar_loaded.
pub struct RemotePlaySessionAvatarLoaded {
pub:
	session_id u32
	image      i32
	width      i32
	height     i32
}

// NetworkingMessagesSessionRequest is the typed payload of callback_networking_messages_session_request.
pub struct NetworkingMessagesSessionRequest {
pub:
	identity_remote NetworkingIdentity
}

// NetworkingMessagesSessionFailed is the typed payload of callback_networking_messages_session_failed.
pub struct NetworkingMessagesSessionFailed {
pub:
	info NetworkingConnectionInfo
}

// NetConnectionStatusChanged is the typed payload of callback_net_connection_status_changed.
pub struct NetConnectionStatusChanged {
pub:
	connection u32
	info       NetworkingConnectionInfo
	old_state  i32
}

// NetAuthenticationStatus is the typed payload of callback_net_authentication_status.
pub struct NetAuthenticationStatus {
pub:
	availability i32
	debug_msg    string
}

// GSClientApprove is the typed payload of this Steam callback.
pub struct GSClientApprove {
pub:
	steam_id       u64
	owner_steam_id u64
}

// GSClientDeny is the typed payload of this Steam callback.
pub struct GSClientDeny {
pub:
	steam_id      u64
	deny_reason   i32
	optional_text string
}

// GSClientKick is the typed payload of this Steam callback.
pub struct GSClientKick {
pub:
	steam_id    u64
	deny_reason i32
}

// GSClientAchievementStatus is the typed payload of this Steam callback.
pub struct GSClientAchievementStatus {
pub:
	steam_id    u64
	achievement string
	unlocked    bool
}

// GSPolicyResponse is the typed payload of this Steam callback.
pub struct GSPolicyResponse {
pub:
	secure u8
}

// GSGameplayStats is the typed payload of this Steam callback.
pub struct GSGameplayStats {
pub:
	result               i32
	rank                 i32
	total_connects       u32
	total_minutes_played u32
}

// GSClientGroupStatus is the typed payload of this Steam callback.
pub struct GSClientGroupStatus {
pub:
	steam_id_user  u64
	steam_id_group u64
	member         bool
	officer        bool
}

// GSReputation is the typed payload of this Steam callback.
pub struct GSReputation {
pub:
	result           i32
	reputation_score u32
	banned           bool
	banned_ip        u32
	banned_port      u16
	banned_game_id   u64
	ban_expires      u32
}

// AssociateWithClanResult is the typed payload of this Steam callback.
pub struct AssociateWithClanResult {
pub:
	result i32
}

// ComputeNewPlayerCompatibilityResult is the typed payload of this Steam callback.
pub struct ComputeNewPlayerCompatibilityResult {
pub:
	result                                i32
	players_that_dont_like_candidate      i32
	players_that_candidate_doesnt_like    i32
	clan_players_that_dont_like_candidate i32
	steam_id_candidate                    u64
}

// GSStatsReceived is the typed payload of this Steam callback.
pub struct GSStatsReceived {
pub:
	result        i32
	steam_id_user u64
}

// GSStatsStored is the typed payload of this Steam callback.
pub struct GSStatsStored {
pub:
	result        i32
	steam_id_user u64
}

// GSStatsUnloaded is the typed payload of this Steam callback.
pub struct GSStatsUnloaded {
pub:
	steam_id_user u64
}

@[packed]
struct SteamAPICallCompleted {
	async_call u64
	callback   i32
	param_size u32
}

@[packed]
struct PersonaStateChangeRaw {
	steam_id     u64
	change_flags i32
}

@[packed]
struct UserStatsReceivedRaw {
	game_id  u64
	result   i32
	steam_id u64
}

@[packed]
struct UserStatsStoredRaw {
	game_id u64
	result  i32
}

type SteamAPIGetHSteamPipeFn = fn () i32
type SteamAPIManualDispatchInitFn = fn ()
type SteamAPIManualDispatchRunFrameFn = fn (i32)
type SteamAPIManualDispatchGetNextCallbackFn = fn (i32, voidptr) bool
type SteamAPIManualDispatchFreeLastCallbackFn = fn (i32)
type SteamAPIManualDispatchGetAPICallResultFn = fn (i32, u64, voidptr, i32, i32, &bool) bool

fn C.steam_callback_msg_new() voidptr
fn C.steam_callback_msg_free(voidptr)
fn C.steam_callback_msg_user(voidptr) i32
fn C.steam_callback_msg_id(voidptr) i32
fn C.steam_callback_msg_param(voidptr) voidptr
fn C.steam_callback_msg_size(voidptr) i32
fn C.steam_callback_queue_clear()
fn C.steam_callback_queue_push(i32, i32, voidptr, i32) int
fn C.steam_callback_queue_pop(&i32, &i32, &voidptr, &i32) int
fn C.steam_callback_queue_release(voidptr)
fn C.steam_user_achievement_stored_parse(voidptr, i32, &u64, &i32, &char, i32, &u32, &u32) int

// next_callback returns the next queued Steamworks callback, if any.
pub fn next_callback() ?Callback {
	mut user := i32(0)
	mut callback_id := i32(0)
	mut data_ptr := voidptr(0)
	mut size := i32(0)
	if C.steam_callback_queue_pop(&user, &callback_id, &data_ptr, &size) == 0 {
		return none
	}
	defer {
		C.steam_callback_queue_release(data_ptr)
	}
	return Callback{
		user: user
		id:   int(callback_id)
		data: copy_bytes(data_ptr, int(size))
	}
}

// steam_servers_connected reports a SteamServersConnected_t payload.
pub fn (callback Callback) steam_servers_connected() bool {
	return callback.id == callback_steam_servers_connected
}

// steam_server_connect_failure parses a SteamServerConnectFailure_t payload.
pub fn (callback Callback) steam_server_connect_failure() ?SteamServerConnectFailure {
	if callback.id != callback_steam_server_connect_failure || callback.data.len < 8 {
		return none
	}
	return SteamServerConnectFailure{
		result:         callback_i32(callback.data, 0)
		still_retrying: callback.data[4] != 0
	}
}

// steam_servers_disconnected parses a SteamServersDisconnected_t payload.
pub fn (callback Callback) steam_servers_disconnected() ?SteamServersDisconnected {
	if callback.id != callback_steam_servers_disconnected || callback.data.len < 4 {
		return none
	}
	return SteamServersDisconnected{
		result: callback_i32(callback.data, 0)
	}
}

// client_game_server_deny parses a ClientGameServerDeny_t payload.
pub fn (callback Callback) client_game_server_deny() ?ClientGameServerDeny {
	if callback.id != callback_client_game_server_deny || callback.data.len < 16 {
		return none
	}
	return ClientGameServerDeny{
		app_id:           callback_u32(callback.data, 0)
		game_server_ip:   callback_u32(callback.data, 4)
		game_server_port: callback_u16(callback.data, 8)
		secure:           callback_u16(callback.data, 10)
		reason:           callback_u32(callback.data, 12)
	}
}

// ipc_failure parses a IPCFailure_t payload.
pub fn (callback Callback) ipc_failure() ?IPCFailure {
	if callback.id != callback_ipc_failure || callback.data.len < 1 {
		return none
	}
	return IPCFailure{
		failure_type: callback.data[0]
	}
}

// licenses_updated reports a LicensesUpdated_t payload.
pub fn (callback Callback) licenses_updated() bool {
	return callback.id == callback_licenses_updated
}

// validate_auth_ticket_response parses a ValidateAuthTicketResponse_t payload.
pub fn (callback Callback) validate_auth_ticket_response() ?ValidateAuthTicketResponse {
	if callback.id != callback_validate_auth_ticket_response || callback.data.len < 20 {
		return none
	}
	return ValidateAuthTicketResponse{
		steam_id:       callback_u64(callback.data, 0)
		response:       callback_i32(callback.data, 8)
		owner_steam_id: callback_u64(callback.data, 12)
	}
}

// micro_txn_authorization_response parses a MicroTxnAuthorizationResponse_t payload.
pub fn (callback Callback) micro_txn_authorization_response() ?MicroTxnAuthorizationResponse {
	if callback.id != callback_micro_txn_authorization_response || callback.data.len < 16 {
		return none
	}
	return MicroTxnAuthorizationResponse{
		app_id:     callback_u32(callback.data, 0)
		order_id:   callback_u64(callback.data, 4)
		authorized: callback.data[12]
	}
}

// encrypted_app_ticket_response parses an EncryptedAppTicketResponse_t payload.
pub fn (callback Callback) encrypted_app_ticket_response() ?EncryptedAppTicketResponse {
	if callback.id != callback_encrypted_app_ticket_response || callback.data.len < 4 {
		return none
	}
	return EncryptedAppTicketResponse{
		result: callback_i32(callback.data, 0)
	}
}

// get_auth_session_ticket_response parses a GetAuthSessionTicketResponse_t payload.
pub fn (callback Callback) get_auth_session_ticket_response() ?GetAuthSessionTicketResponse {
	if callback.id != callback_get_auth_session_ticket_response || callback.data.len < 8 {
		return none
	}
	return GetAuthSessionTicketResponse{
		ticket: callback_u32(callback.data, 0)
		result: callback_i32(callback.data, 4)
	}
}

// game_web_callback parses a GameWebCallback_t payload.
pub fn (callback Callback) game_web_callback() ?GameWebCallback {
	if callback.id != callback_game_web_callback || callback.data.len < 256 {
		return none
	}
	return GameWebCallback{
		url: callback_string(callback.data, 0, 256)
	}
}

// store_auth_url_response parses a StoreAuthURLResponse_t payload.
pub fn (callback Callback) store_auth_url_response() ?StoreAuthURLResponse {
	if callback.id != callback_store_auth_url_response || callback.data.len < 512 {
		return none
	}
	return StoreAuthURLResponse{
		url: callback_string(callback.data, 0, 512)
	}
}

// market_eligibility_response parses a MarketEligibilityResponse_t payload.
pub fn (callback Callback) market_eligibility_response() ?MarketEligibilityResponse {
	if callback.id != callback_market_eligibility_response || callback.data.len < 20 {
		return none
	}
	return MarketEligibilityResponse{
		allowed:                   callback.data[0] != 0
		not_allowed_reason:        callback_i32(callback.data, 4)
		allowed_at_time:           callback_u32(callback.data, 8)
		steam_guard_required_days: callback_i32(callback.data, 12)
		new_device_cooldown:       callback_i32(callback.data, 16)
	}
}

// duration_control parses a DurationControl_t payload.
pub fn (callback Callback) duration_control() ?DurationControl {
	if callback.id != callback_duration_control || callback.data.len < 32 {
		return none
	}
	return DurationControl{
		result:            callback_i32(callback.data, 0)
		app_id:            callback_u32(callback.data, 4)
		applicable:        callback.data[8] != 0
		seconds_last_5h:   callback_i32(callback.data, 12)
		progress:          callback_i32(callback.data, 16)
		notification:      callback_i32(callback.data, 20)
		seconds_today:     callback_i32(callback.data, 24)
		seconds_remaining: callback_i32(callback.data, 28)
	}
}

// get_ticket_for_web_api_response parses a GetTicketForWebApiResponse_t payload.
pub fn (callback Callback) get_ticket_for_web_api_response() ?GetTicketForWebApiResponse {
	if callback.id != callback_get_ticket_for_web_api_response || callback.data.len < 12 {
		return none
	}
	size := callback_i32(callback.data, 8)
	mut data := []u8{}
	if size > 0 && callback.data.len >= 12 + size {
		data = callback.data[12..12 + size].clone()
	}
	return GetTicketForWebApiResponse{
		ticket: callback_u32(callback.data, 0)
		result: callback_i32(callback.data, 4)
		data:   data
	}
}

// persona_state_change parses a PersonaStateChange_t payload.
pub fn (callback Callback) persona_state_change() ?PersonaStateChange {
	if callback.id != callback_persona_state_change || callback.data.len < 12 {
		return none
	}
	raw := unsafe { &PersonaStateChangeRaw(callback.data.data) }
	return PersonaStateChange{
		steam_id:     raw.steam_id
		change_flags: raw.change_flags
	}
}

// game_overlay_activated parses a GameOverlayActivated_t payload.
pub fn (callback Callback) game_overlay_activated() ?GameOverlayActivated {
	if callback.id != callback_game_overlay_activated || callback.data.len < 12 {
		return none
	}
	return GameOverlayActivated{
		active:         callback.data[0] != 0
		user_initiated: callback.data[1] != 0
		app_id:         callback_u32(callback.data, 4)
		overlay_pid:    callback_u32(callback.data, 8)
	}
}

// game_server_change_requested parses a GameServerChangeRequested_t payload.
pub fn (callback Callback) game_server_change_requested() ?GameServerChangeRequested {
	if callback.id != callback_game_server_change_requested || callback.data.len < 128 {
		return none
	}
	return GameServerChangeRequested{
		server:   callback_string(callback.data, 0, 64)
		password: callback_string(callback.data, 64, 64)
	}
}

// game_lobby_join_requested parses a GameLobbyJoinRequested_t payload.
pub fn (callback Callback) game_lobby_join_requested() ?GameLobbyJoinRequested {
	if callback.id != callback_game_lobby_join_requested || callback.data.len < 16 {
		return none
	}
	return GameLobbyJoinRequested{
		steam_id_lobby:  callback_u64(callback.data, 0)
		steam_id_friend: callback_u64(callback.data, 8)
	}
}

// avatar_image_loaded parses an AvatarImageLoaded_t payload.
pub fn (callback Callback) avatar_image_loaded() ?AvatarImageLoaded {
	if callback.id != callback_avatar_image_loaded || callback.data.len < 20 {
		return none
	}
	return AvatarImageLoaded{
		steam_id: callback_u64(callback.data, 0)
		image:    callback_i32(callback.data, 8)
		width:    callback_i32(callback.data, 12)
		height:   callback_i32(callback.data, 16)
	}
}

// clan_officer_list_response parses a ClanOfficerListResponse_t payload.
pub fn (callback Callback) clan_officer_list_response() ?ClanOfficerListResponse {
	if callback.id != callback_clan_officer_list_response || callback.data.len < 16 {
		return none
	}
	return ClanOfficerListResponse{
		steam_id_clan: callback_u64(callback.data, 0)
		officers:      callback_i32(callback.data, 8)
		success:       callback.data[12]
	}
}

// friend_rich_presence_update parses a FriendRichPresenceUpdate_t payload.
pub fn (callback Callback) friend_rich_presence_update() ?FriendRichPresenceUpdate {
	if callback.id != callback_friend_rich_presence_update || callback.data.len < 12 {
		return none
	}
	return FriendRichPresenceUpdate{
		steam_id_friend: callback_u64(callback.data, 0)
		app_id:          callback_u32(callback.data, 8)
	}
}

// game_rich_presence_join_requested parses a GameRichPresenceJoinRequested_t payload.
pub fn (callback Callback) game_rich_presence_join_requested() ?GameRichPresenceJoinRequested {
	if callback.id != callback_game_rich_presence_join_requested || callback.data.len < 264 {
		return none
	}
	return GameRichPresenceJoinRequested{
		steam_id_friend: callback_u64(callback.data, 0)
		connect:         callback_string(callback.data, 8, 256)
	}
}

// game_connected_clan_chat_msg parses a GameConnectedClanChatMsg_t payload.
pub fn (callback Callback) game_connected_clan_chat_msg() ?GameConnectedClanChatMsg {
	if callback.id != callback_game_connected_clan_chat_msg || callback.data.len < 20 {
		return none
	}
	return GameConnectedClanChatMsg{
		steam_id_clan_chat: callback_u64(callback.data, 0)
		steam_id_user:      callback_u64(callback.data, 8)
		message_id:         callback_i32(callback.data, 16)
	}
}

// game_connected_chat_join parses a GameConnectedChatJoin_t payload.
pub fn (callback Callback) game_connected_chat_join() ?GameConnectedChatJoin {
	if callback.id != callback_game_connected_chat_join || callback.data.len < 16 {
		return none
	}
	return GameConnectedChatJoin{
		steam_id_clan_chat: callback_u64(callback.data, 0)
		steam_id_user:      callback_u64(callback.data, 8)
	}
}

// game_connected_chat_leave parses a GameConnectedChatLeave_t payload.
pub fn (callback Callback) game_connected_chat_leave() ?GameConnectedChatLeave {
	if callback.id != callback_game_connected_chat_leave || callback.data.len < 18 {
		return none
	}
	return GameConnectedChatLeave{
		steam_id_clan_chat: callback_u64(callback.data, 0)
		steam_id_user:      callback_u64(callback.data, 8)
		kicked:             callback.data[16] != 0
		dropped:            callback.data[17] != 0
	}
}

// download_clan_activity_counts_result parses a DownloadClanActivityCountsResult_t payload.
pub fn (callback Callback) download_clan_activity_counts_result() ?DownloadClanActivityCountsResult {
	if callback.id != callback_download_clan_activity_counts_result || callback.data.len < 1 {
		return none
	}
	return DownloadClanActivityCountsResult{
		success: callback.data[0] != 0
	}
}

// join_clan_chat_room_completion_result parses a JoinClanChatRoomCompletionResult_t payload.
pub fn (callback Callback) join_clan_chat_room_completion_result() ?JoinClanChatRoomCompletionResult {
	if callback.id != callback_join_clan_chat_room_completion_result || callback.data.len < 12 {
		return none
	}
	return JoinClanChatRoomCompletionResult{
		steam_id_clan_chat:       callback_u64(callback.data, 0)
		chat_room_enter_response: callback_i32(callback.data, 8)
	}
}

// game_connected_friend_chat_msg parses a GameConnectedFriendChatMsg_t payload.
pub fn (callback Callback) game_connected_friend_chat_msg() ?GameConnectedFriendChatMsg {
	if callback.id != callback_game_connected_friend_chat_msg || callback.data.len < 12 {
		return none
	}
	return GameConnectedFriendChatMsg{
		steam_id_user: callback_u64(callback.data, 0)
		message_id:    callback_i32(callback.data, 8)
	}
}

// friends_get_follower_count parses a FriendsGetFollowerCount_t payload.
pub fn (callback Callback) friends_get_follower_count() ?FriendsGetFollowerCount {
	if callback.id != callback_friends_get_follower_count || callback.data.len < 16 {
		return none
	}
	return FriendsGetFollowerCount{
		result:   callback_i32(callback.data, 0)
		steam_id: callback_u64(callback.data, 4)
		count:    callback_i32(callback.data, 12)
	}
}

// friends_is_following parses a FriendsIsFollowing_t payload.
pub fn (callback Callback) friends_is_following() ?FriendsIsFollowing {
	if callback.id != callback_friends_is_following || callback.data.len < 16 {
		return none
	}
	return FriendsIsFollowing{
		result:       callback_i32(callback.data, 0)
		steam_id:     callback_u64(callback.data, 4)
		is_following: callback.data[12] != 0
	}
}

// friends_enumerate_following_list parses a FriendsEnumerateFollowingList_t payload.
pub fn (callback Callback) friends_enumerate_following_list() ?FriendsEnumerateFollowingList {
	if callback.id != callback_friends_enumerate_following_list || callback.data.len < 412 {
		return none
	}
	mut steam_ids := []u64{}
	steam_ids_count := callback_i32(callback.data, 404)
	mut limit_steam_ids := if steam_ids_count < 50 { steam_ids_count } else { 50 }
	if limit_steam_ids < 0 {
		limit_steam_ids = 0
	}
	for i in 0 .. limit_steam_ids {
		steam_ids << callback_u64(callback.data, 4 + i * 8)
	}
	return FriendsEnumerateFollowingList{
		result:             callback_i32(callback.data, 0)
		steam_ids:          steam_ids
		results_returned:   callback_i32(callback.data, 404)
		total_result_count: callback_i32(callback.data, 408)
	}
}

// unread_chat_messages_changed reports a UnreadChatMessagesChanged_t payload.
pub fn (callback Callback) unread_chat_messages_changed() bool {
	return callback.id == callback_unread_chat_messages_changed
}

// overlay_browser_protocol_navigation parses a OverlayBrowserProtocolNavigation_t payload.
pub fn (callback Callback) overlay_browser_protocol_navigation() ?OverlayBrowserProtocolNavigation {
	if callback.id != callback_overlay_browser_protocol_navigation || callback.data.len < 1024 {
		return none
	}
	return OverlayBrowserProtocolNavigation{
		uri: callback_string(callback.data, 0, 1024)
	}
}

// equipped_profile_items_changed parses a EquippedProfileItemsChanged_t payload.
pub fn (callback Callback) equipped_profile_items_changed() ?EquippedProfileItemsChanged {
	if callback.id != callback_equipped_profile_items_changed || callback.data.len < 8 {
		return none
	}
	return EquippedProfileItemsChanged{
		steam_id: callback_u64(callback.data, 0)
	}
}

// equipped_profile_items parses a EquippedProfileItems_t payload.
pub fn (callback Callback) equipped_profile_items() ?EquippedProfileItems {
	if callback.id != callback_equipped_profile_items || callback.data.len < 20 {
		return none
	}
	return EquippedProfileItems{
		result:                      callback_i32(callback.data, 0)
		steam_id:                    callback_u64(callback.data, 4)
		has_animated_avatar:         callback.data[12] != 0
		has_avatar_frame:            callback.data[13] != 0
		has_profile_modifier:        callback.data[14] != 0
		has_profile_background:      callback.data[15] != 0
		has_mini_profile_background: callback.data[16] != 0
		from_cache:                  callback.data[17] != 0
	}
}

// ip_country reports an IPCountry_t payload.
pub fn (callback Callback) ip_country() bool {
	return callback.id == callback_ip_country
}

// low_battery_power parses a LowBatteryPower_t payload.
pub fn (callback Callback) low_battery_power() ?LowBatteryPower {
	if callback.id != callback_low_battery_power || callback.data.len < 1 {
		return none
	}
	return LowBatteryPower{
		minutes_left: callback.data[0]
	}
}

// api_call_completed parses a SteamAPICallCompleted_t payload.
pub fn (callback Callback) api_call_completed() ?APICallCompleted {
	if callback.id != callback_api_call_completed || callback.data.len < 16 {
		return none
	}
	return APICallCompleted{
		async_call: callback_u64(callback.data, 0)
		callback:   callback_i32(callback.data, 8)
		param:      callback_u32(callback.data, 12)
	}
}

// steam_shutdown reports a SteamShutdown_t payload.
pub fn (callback Callback) steam_shutdown() bool {
	return callback.id == callback_steam_shutdown
}

// check_file_signature parses a CheckFileSignature_t payload.
pub fn (callback Callback) check_file_signature() ?CheckFileSignature {
	if callback.id != callback_check_file_signature || callback.data.len < 4 {
		return none
	}
	return CheckFileSignature{
		result: callback_i32(callback.data, 0)
	}
}

// gamepad_text_input_dismissed parses a GamepadTextInputDismissed_t payload.
pub fn (callback Callback) gamepad_text_input_dismissed() ?GamepadTextInputDismissed {
	if callback.id != callback_gamepad_text_input_dismissed || callback.data.len < 12 {
		return none
	}
	return GamepadTextInputDismissed{
		submitted: callback.data[0] != 0
		length:    callback_u32(callback.data, 4)
		app_id:    callback_u32(callback.data, 8)
	}
}

// app_resuming_from_suspend reports an AppResumingFromSuspend_t payload.
pub fn (callback Callback) app_resuming_from_suspend() bool {
	return callback.id == callback_app_resuming_from_suspend
}

// floating_gamepad_text_input_dismissed reports a FloatingGamepadTextInputDismissed_t payload.
pub fn (callback Callback) floating_gamepad_text_input_dismissed() bool {
	return callback.id == callback_floating_gamepad_text_input_dismissed
}

// filter_text_dictionary_changed parses a FilterTextDictionaryChanged_t payload.
pub fn (callback Callback) filter_text_dictionary_changed() ?FilterTextDictionaryChanged {
	if callback.id != callback_filter_text_dictionary_changed || callback.data.len < 4 {
		return none
	}
	return FilterTextDictionaryChanged{
		language: callback_i32(callback.data, 0)
	}
}

// favorites_list_changed parses a FavoritesListChanged_t payload.
pub fn (callback Callback) favorites_list_changed() ?FavoritesListChanged {
	if callback.id != callback_favorites_list_changed || callback.data.len < 28 {
		return none
	}
	return FavoritesListChanged{
		ip:         callback_u32(callback.data, 0)
		query_port: callback_u32(callback.data, 4)
		conn_port:  callback_u32(callback.data, 8)
		app_id:     callback_u32(callback.data, 12)
		flags:      callback_u32(callback.data, 16)
		add:        callback.data[20] != 0
		account_id: callback_u32(callback.data, 24)
	}
}

// lobby_invite parses a LobbyInvite_t payload.
pub fn (callback Callback) lobby_invite() ?LobbyInvite {
	if callback.id != callback_lobby_invite || callback.data.len < 24 {
		return none
	}
	return LobbyInvite{
		steam_id_user:  callback_u64(callback.data, 0)
		steam_id_lobby: callback_u64(callback.data, 8)
		game_id:        callback_u64(callback.data, 16)
	}
}

// lobby_enter parses a LobbyEnter_t payload.
pub fn (callback Callback) lobby_enter() ?LobbyEnter {
	if callback.id != callback_lobby_enter || callback.data.len < 20 {
		return none
	}
	return LobbyEnter{
		lobby_id:    callback_u64(callback.data, 0)
		permissions: callback_u32(callback.data, 8)
		locked:      callback.data[12] != 0
		response:    callback_u32(callback.data, 16)
	}
}

// lobby_data_update parses a LobbyDataUpdate_t payload.
pub fn (callback Callback) lobby_data_update() ?LobbyDataUpdate {
	if callback.id != callback_lobby_data_update || callback.data.len < 20 {
		return none
	}
	return LobbyDataUpdate{
		lobby_id:  callback_u64(callback.data, 0)
		member_id: callback_u64(callback.data, 8)
		success:   callback.data[16] != 0
	}
}

// lobby_chat_update parses a LobbyChatUpdate_t payload.
pub fn (callback Callback) lobby_chat_update() ?LobbyChatUpdate {
	if callback.id != callback_lobby_chat_update || callback.data.len < 28 {
		return none
	}
	return LobbyChatUpdate{
		steam_id_lobby:           callback_u64(callback.data, 0)
		steam_id_user_changed:    callback_u64(callback.data, 8)
		steam_id_making_change:   callback_u64(callback.data, 16)
		chat_member_state_change: callback_u32(callback.data, 24)
	}
}

// lobby_chat_msg parses a LobbyChatMsg_t payload.
pub fn (callback Callback) lobby_chat_msg() ?LobbyChatMsg {
	if callback.id != callback_lobby_chat_msg || callback.data.len < 24 {
		return none
	}
	return LobbyChatMsg{
		lobby_id:   callback_u64(callback.data, 0)
		steam_id:   callback_u64(callback.data, 8)
		entry_type: callback.data[16]
		chat_id:    callback_u32(callback.data, 20)
	}
}

// lobby_game_created parses a LobbyGameCreated_t payload.
pub fn (callback Callback) lobby_game_created() ?LobbyGameCreated {
	if callback.id != callback_lobby_game_created || callback.data.len < 24 {
		return none
	}
	return LobbyGameCreated{
		steam_id_lobby:       callback_u64(callback.data, 0)
		steam_id_game_server: callback_u64(callback.data, 8)
		ip:                   callback_u32(callback.data, 16)
		port:                 callback_u16(callback.data, 20)
	}
}

// lobby_match_list parses a LobbyMatchList_t payload.
pub fn (callback Callback) lobby_match_list() ?LobbyMatchList {
	if callback.id != callback_lobby_match_list || callback.data.len < 4 {
		return none
	}
	return LobbyMatchList{
		matching: callback_u32(callback.data, 0)
	}
}

// lobby_kicked parses a LobbyKicked_t payload.
pub fn (callback Callback) lobby_kicked() ?LobbyKicked {
	if callback.id != callback_lobby_kicked || callback.data.len < 20 {
		return none
	}
	return LobbyKicked{
		steam_id_lobby:           callback_u64(callback.data, 0)
		steam_id_admin:           callback_u64(callback.data, 8)
		kicked_due_to_disconnect: callback.data[16]
	}
}

// lobby_created parses a LobbyCreated_t payload.
pub fn (callback Callback) lobby_created() ?LobbyCreated {
	if callback.id != callback_lobby_created || callback.data.len < 12 {
		return none
	}
	return LobbyCreated{
		result:   i32(callback_u32(callback.data, 0))
		lobby_id: callback_u64(callback.data, 4)
	}
}

// favorites_list_accounts_updated parses a FavoritesListAccountsUpdated_t payload.
pub fn (callback Callback) favorites_list_accounts_updated() ?FavoritesListAccountsUpdated {
	if callback.id != callback_favorites_list_accounts_updated || callback.data.len < 4 {
		return none
	}
	return FavoritesListAccountsUpdated{
		result: callback_i32(callback.data, 0)
	}
}

// join_party parses a JoinPartyCallback_t payload.
pub fn (callback Callback) join_party() ?JoinParty {
	if callback.id != callback_join_party || callback.data.len < 276 {
		return none
	}
	return JoinParty{
		result:         callback_i32(callback.data, 0)
		beacon:         callback_u64(callback.data, 4)
		owner:          callback_u64(callback.data, 12)
		connect_string: callback_string(callback.data, 20, 256)
	}
}

// create_party_beacon parses a CreateBeaconCallback_t payload.
pub fn (callback Callback) create_party_beacon() ?CreatePartyBeacon {
	if callback.id != callback_create_party_beacon || callback.data.len < 12 {
		return none
	}
	return CreatePartyBeacon{
		result: callback_i32(callback.data, 0)
		beacon: callback_u64(callback.data, 4)
	}
}

// party_reservation parses a ReservationNotificationCallback_t payload.
pub fn (callback Callback) party_reservation() ?PartyReservation {
	if callback.id != callback_party_reservation || callback.data.len < 16 {
		return none
	}
	return PartyReservation{
		beacon: callback_u64(callback.data, 0)
		joiner: callback_u64(callback.data, 8)
	}
}

// change_party_beacon_slots parses a ChangeNumOpenSlotsCallback_t payload.
pub fn (callback Callback) change_party_beacon_slots() ?ChangePartyBeaconSlots {
	if callback.id != callback_change_party_beacon_slots || callback.data.len < 4 {
		return none
	}
	return ChangePartyBeaconSlots{
		result: callback_i32(callback.data, 0)
	}
}

// available_party_beacon_locations_updated reports an AvailableBeaconLocationsUpdated_t payload.
pub fn (callback Callback) available_party_beacon_locations_updated() bool {
	return callback.id == callback_available_party_beacon_locations_updated
}

// active_party_beacons_updated reports an ActiveBeaconsUpdated_t payload.
pub fn (callback Callback) active_party_beacons_updated() bool {
	return callback.id == callback_active_party_beacons_updated
}

// remote_storage_file_share_result parses a RemoteStorageFileShareResult_t payload.
pub fn (callback Callback) remote_storage_file_share_result() ?RemoteStorageFileShareResult {
	if callback.id != callback_remote_storage_file_share_result || callback.data.len < 272 {
		return none
	}
	return RemoteStorageFileShareResult{
		result:   callback_i32(callback.data, 0)
		file:     callback_u64(callback.data, 4)
		filename: callback_string(callback.data, 12, 260)
	}
}

// remote_storage_publish_file_result parses a RemoteStoragePublishFileResult_t payload.
pub fn (callback Callback) remote_storage_publish_file_result() ?RemoteStoragePublishFileResult {
	if callback.id != callback_remote_storage_publish_file_result || callback.data.len < 16 {
		return none
	}
	return RemoteStoragePublishFileResult{
		result:                                        callback_i32(callback.data, 0)
		published_file_id:                             callback_u64(callback.data, 4)
		user_needs_to_accept_workshop_legal_agreement: callback.data[12] != 0
	}
}

// remote_storage_delete_published_file_result parses a RemoteStorageDeletePublishedFileResult_t payload.
pub fn (callback Callback) remote_storage_delete_published_file_result() ?RemoteStorageDeletePublishedFileResult {
	if callback.id != callback_remote_storage_delete_published_file_result || callback.data.len < 12 {
		return none
	}
	return RemoteStorageDeletePublishedFileResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
	}
}

// remote_storage_enumerate_user_published_files_result parses a RemoteStorageEnumerateUserPublishedFilesResult_t payload.
pub fn (callback Callback) remote_storage_enumerate_user_published_files_result() ?RemoteStorageEnumerateUserPublishedFilesResult {
	if callback.id != callback_remote_storage_enumerate_user_published_files_result || callback.data.len < 412 {
		return none
	}
	mut published_file_ids := []u64{}
	published_file_ids_count := callback_i32(callback.data, 4)
	mut limit_published_file_ids := if published_file_ids_count < 50 {
		published_file_ids_count
	} else {
		50
	}
	if limit_published_file_ids < 0 {
		limit_published_file_ids = 0
	}
	for i in 0 .. limit_published_file_ids {
		published_file_ids << callback_u64(callback.data, 12 + i * 8)
	}
	return RemoteStorageEnumerateUserPublishedFilesResult{
		result:             callback_i32(callback.data, 0)
		results_returned:   callback_i32(callback.data, 4)
		total_result_count: callback_i32(callback.data, 8)
		published_file_ids: published_file_ids
	}
}

// remote_storage_subscribe_published_file_result parses a RemoteStorageSubscribePublishedFileResult_t payload.
pub fn (callback Callback) remote_storage_subscribe_published_file_result() ?RemoteStorageSubscribePublishedFileResult {
	if callback.id != callback_remote_storage_subscribe_published_file_result || callback.data.len < 12 {
		return none
	}
	return RemoteStorageSubscribePublishedFileResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
	}
}

// remote_storage_enumerate_user_subscribed_files_result parses a RemoteStorageEnumerateUserSubscribedFilesResult_t payload.
pub fn (callback Callback) remote_storage_enumerate_user_subscribed_files_result() ?RemoteStorageEnumerateUserSubscribedFilesResult {
	if callback.id != callback_remote_storage_enumerate_user_subscribed_files_result || callback.data.len < 612 {
		return none
	}
	mut published_file_ids := []u64{}
	published_file_ids_count := callback_i32(callback.data, 4)
	mut limit_published_file_ids := if published_file_ids_count < 50 {
		published_file_ids_count
	} else {
		50
	}
	if limit_published_file_ids < 0 {
		limit_published_file_ids = 0
	}
	for i in 0 .. limit_published_file_ids {
		published_file_ids << callback_u64(callback.data, 12 + i * 8)
	}
	mut subscribed_times := []u32{}
	subscribed_times_count := callback_i32(callback.data, 4)
	mut limit_subscribed_times := if subscribed_times_count < 50 {
		subscribed_times_count
	} else {
		50
	}
	if limit_subscribed_times < 0 {
		limit_subscribed_times = 0
	}
	for i in 0 .. limit_subscribed_times {
		subscribed_times << callback_u32(callback.data, 412 + i * 4)
	}
	return RemoteStorageEnumerateUserSubscribedFilesResult{
		result:             callback_i32(callback.data, 0)
		results_returned:   callback_i32(callback.data, 4)
		total_result_count: callback_i32(callback.data, 8)
		published_file_ids: published_file_ids
		subscribed_times:   subscribed_times
	}
}

// remote_storage_unsubscribe_published_file_result parses a RemoteStorageUnsubscribePublishedFileResult_t payload.
pub fn (callback Callback) remote_storage_unsubscribe_published_file_result() ?RemoteStorageUnsubscribePublishedFileResult {
	if callback.id != callback_remote_storage_unsubscribe_published_file_result || callback.data.len < 12 {
		return none
	}
	return RemoteStorageUnsubscribePublishedFileResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
	}
}

// remote_storage_update_published_file_result parses a RemoteStorageUpdatePublishedFileResult_t payload.
pub fn (callback Callback) remote_storage_update_published_file_result() ?RemoteStorageUpdatePublishedFileResult {
	if callback.id != callback_remote_storage_update_published_file_result || callback.data.len < 16 {
		return none
	}
	return RemoteStorageUpdatePublishedFileResult{
		result:                                        callback_i32(callback.data, 0)
		published_file_id:                             callback_u64(callback.data, 4)
		user_needs_to_accept_workshop_legal_agreement: callback.data[12] != 0
	}
}

// remote_storage_download_ugc_result parses a RemoteStorageDownloadUGCResult_t payload.
pub fn (callback Callback) remote_storage_download_ugc_result() ?RemoteStorageDownloadUGCResult {
	if callback.id != callback_remote_storage_download_ugc_result || callback.data.len < 288 {
		return none
	}
	return RemoteStorageDownloadUGCResult{
		result:         callback_i32(callback.data, 0)
		file:           callback_u64(callback.data, 4)
		app_id:         callback_u32(callback.data, 12)
		size_in_bytes:  callback_i32(callback.data, 16)
		file_name:      callback_string(callback.data, 20, 260)
		steam_id_owner: callback_u64(callback.data, 280)
	}
}

// remote_storage_get_published_file_details_result parses a RemoteStorageGetPublishedFileDetailsResult_t payload.
pub fn (callback Callback) remote_storage_get_published_file_details_result() ?RemoteStorageGetPublishedFileDetailsResult {
	if callback.id != callback_remote_storage_get_published_file_details_result || callback.data.len < 9748 {
		return none
	}
	return RemoteStorageGetPublishedFileDetailsResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		creator_app_id:    callback_u32(callback.data, 12)
		consumer_app_id:   callback_u32(callback.data, 16)
		title:             callback_string(callback.data, 20, 129)
		description:       callback_string(callback.data, 149, 8000)
		file:              callback_u64(callback.data, 8152)
		preview_file:      callback_u64(callback.data, 8160)
		steam_id_owner:    callback_u64(callback.data, 8168)
		created_time:      callback_u32(callback.data, 8176)
		updated_time:      callback_u32(callback.data, 8180)
		visibility:        callback_i32(callback.data, 8184)
		banned:            callback.data[8188] != 0
		tags:              callback_string(callback.data, 8189, 1025)
		tags_truncated:    callback.data[9214] != 0
		file_name:         callback_string(callback.data, 9215, 260)
		file_size:         callback_i32(callback.data, 9476)
		preview_file_size: callback_i32(callback.data, 9480)
		url:               callback_string(callback.data, 9484, 256)
		file_type:         callback_i32(callback.data, 9740)
		accepted_for_use:  callback.data[9744] != 0
	}
}

// remote_storage_enumerate_workshop_files_result parses a RemoteStorageEnumerateWorkshopFilesResult_t payload.
pub fn (callback Callback) remote_storage_enumerate_workshop_files_result() ?RemoteStorageEnumerateWorkshopFilesResult {
	if callback.id != callback_remote_storage_enumerate_workshop_files_result || callback.data.len < 620 {
		return none
	}
	mut published_file_ids := []u64{}
	published_file_ids_count := callback_i32(callback.data, 4)
	mut limit_published_file_ids := if published_file_ids_count < 50 {
		published_file_ids_count
	} else {
		50
	}
	if limit_published_file_ids < 0 {
		limit_published_file_ids = 0
	}
	for i in 0 .. limit_published_file_ids {
		published_file_ids << callback_u64(callback.data, 12 + i * 8)
	}
	mut scores := []f32{}
	scores_count := callback_i32(callback.data, 4)
	mut limit_scores := if scores_count < 50 { scores_count } else { 50 }
	if limit_scores < 0 {
		limit_scores = 0
	}
	for i in 0 .. limit_scores {
		scores << callback_f32(callback.data, 412 + i * 4)
	}
	return RemoteStorageEnumerateWorkshopFilesResult{
		result:             callback_i32(callback.data, 0)
		results_returned:   callback_i32(callback.data, 4)
		total_result_count: callback_i32(callback.data, 8)
		published_file_ids: published_file_ids
		scores:             scores
		app_id:             callback_u32(callback.data, 612)
		start_index:        callback_u32(callback.data, 616)
	}
}

// remote_storage_get_published_item_vote_details_result parses a RemoteStorageGetPublishedItemVoteDetailsResult_t payload.
pub fn (callback Callback) remote_storage_get_published_item_vote_details_result() ?RemoteStorageGetPublishedItemVoteDetailsResult {
	if callback.id != callback_remote_storage_get_published_item_vote_details_result || callback.data.len < 28 {
		return none
	}
	return RemoteStorageGetPublishedItemVoteDetailsResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		votes_for:         callback_i32(callback.data, 12)
		votes_against:     callback_i32(callback.data, 16)
		reports:           callback_i32(callback.data, 20)
		score:             callback_f32(callback.data, 24)
	}
}

// remote_storage_published_file_subscribed parses a RemoteStoragePublishedFileSubscribed_t payload.
pub fn (callback Callback) remote_storage_published_file_subscribed() ?RemoteStoragePublishedFileSubscribed {
	if callback.id != callback_remote_storage_published_file_subscribed || callback.data.len < 12 {
		return none
	}
	return RemoteStoragePublishedFileSubscribed{
		published_file_id: callback_u64(callback.data, 0)
		app_id:            callback_u32(callback.data, 8)
	}
}

// remote_storage_published_file_unsubscribed parses a RemoteStoragePublishedFileUnsubscribed_t payload.
pub fn (callback Callback) remote_storage_published_file_unsubscribed() ?RemoteStoragePublishedFileUnsubscribed {
	if callback.id != callback_remote_storage_published_file_unsubscribed || callback.data.len < 12 {
		return none
	}
	return RemoteStoragePublishedFileUnsubscribed{
		published_file_id: callback_u64(callback.data, 0)
		app_id:            callback_u32(callback.data, 8)
	}
}

// remote_storage_published_file_deleted parses a RemoteStoragePublishedFileDeleted_t payload.
pub fn (callback Callback) remote_storage_published_file_deleted() ?RemoteStoragePublishedFileDeleted {
	if callback.id != callback_remote_storage_published_file_deleted || callback.data.len < 12 {
		return none
	}
	return RemoteStoragePublishedFileDeleted{
		published_file_id: callback_u64(callback.data, 0)
		app_id:            callback_u32(callback.data, 8)
	}
}

// remote_storage_update_user_published_item_vote_result parses a RemoteStorageUpdateUserPublishedItemVoteResult_t payload.
pub fn (callback Callback) remote_storage_update_user_published_item_vote_result() ?RemoteStorageUpdateUserPublishedItemVoteResult {
	if callback.id != callback_remote_storage_update_user_published_item_vote_result || callback.data.len < 12 {
		return none
	}
	return RemoteStorageUpdateUserPublishedItemVoteResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
	}
}

// remote_storage_user_vote_details parses a RemoteStorageUserVoteDetails_t payload.
pub fn (callback Callback) remote_storage_user_vote_details() ?RemoteStorageUserVoteDetails {
	if callback.id != callback_remote_storage_user_vote_details || callback.data.len < 16 {
		return none
	}
	return RemoteStorageUserVoteDetails{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		vote:              callback_i32(callback.data, 12)
	}
}

// remote_storage_enumerate_user_shared_workshop_files_result parses a RemoteStorageEnumerateUserSharedWorkshopFilesResult_t payload.
pub fn (callback Callback) remote_storage_enumerate_user_shared_workshop_files_result() ?RemoteStorageEnumerateUserSharedWorkshopFilesResult {
	if callback.id != callback_remote_storage_enumerate_user_shared_workshop_files_result || callback.data.len < 412 {
		return none
	}
	mut published_file_ids := []u64{}
	published_file_ids_count := callback_i32(callback.data, 4)
	mut limit_published_file_ids := if published_file_ids_count < 50 {
		published_file_ids_count
	} else {
		50
	}
	if limit_published_file_ids < 0 {
		limit_published_file_ids = 0
	}
	for i in 0 .. limit_published_file_ids {
		published_file_ids << callback_u64(callback.data, 12 + i * 8)
	}
	return RemoteStorageEnumerateUserSharedWorkshopFilesResult{
		result:             callback_i32(callback.data, 0)
		results_returned:   callback_i32(callback.data, 4)
		total_result_count: callback_i32(callback.data, 8)
		published_file_ids: published_file_ids
	}
}

// remote_storage_set_user_published_file_action_result parses a RemoteStorageSetUserPublishedFileActionResult_t payload.
pub fn (callback Callback) remote_storage_set_user_published_file_action_result() ?RemoteStorageSetUserPublishedFileActionResult {
	if callback.id != callback_remote_storage_set_user_published_file_action_result || callback.data.len < 16 {
		return none
	}
	return RemoteStorageSetUserPublishedFileActionResult{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		action:            callback_i32(callback.data, 12)
	}
}

// remote_storage_enumerate_published_files_by_user_action_result parses a RemoteStorageEnumeratePublishedFilesByUserActionResult_t payload.
pub fn (callback Callback) remote_storage_enumerate_published_files_by_user_action_result() ?RemoteStorageEnumeratePublishedFilesByUserActionResult {
	if callback.id != callback_remote_storage_enumerate_published_files_by_user_action_result || callback.data.len < 616 {
		return none
	}
	mut published_file_ids := []u64{}
	published_file_ids_count := callback_i32(callback.data, 8)
	mut limit_published_file_ids := if published_file_ids_count < 50 {
		published_file_ids_count
	} else {
		50
	}
	if limit_published_file_ids < 0 {
		limit_published_file_ids = 0
	}
	for i in 0 .. limit_published_file_ids {
		published_file_ids << callback_u64(callback.data, 16 + i * 8)
	}
	mut updated_times := []u32{}
	updated_times_count := callback_i32(callback.data, 8)
	mut limit_updated_times := if updated_times_count < 50 {
		updated_times_count
	} else {
		50
	}
	if limit_updated_times < 0 {
		limit_updated_times = 0
	}
	for i in 0 .. limit_updated_times {
		updated_times << callback_u32(callback.data, 416 + i * 4)
	}
	return RemoteStorageEnumeratePublishedFilesByUserActionResult{
		result:             callback_i32(callback.data, 0)
		action:             callback_i32(callback.data, 4)
		results_returned:   callback_i32(callback.data, 8)
		total_result_count: callback_i32(callback.data, 12)
		published_file_ids: published_file_ids
		updated_times:      updated_times
	}
}

// remote_storage_publish_file_progress parses a RemoteStoragePublishFileProgress_t payload.
pub fn (callback Callback) remote_storage_publish_file_progress() ?RemoteStoragePublishFileProgress {
	if callback.id != callback_remote_storage_publish_file_progress || callback.data.len < 12 {
		return none
	}
	return RemoteStoragePublishFileProgress{
		percent_file: callback_f64(callback.data, 0)
		preview:      callback.data[8] != 0
	}
}

// remote_storage_published_file_updated parses a RemoteStoragePublishedFileUpdated_t payload.
pub fn (callback Callback) remote_storage_published_file_updated() ?RemoteStoragePublishedFileUpdated {
	if callback.id != callback_remote_storage_published_file_updated || callback.data.len < 20 {
		return none
	}
	return RemoteStoragePublishedFileUpdated{
		published_file_id: callback_u64(callback.data, 0)
		app_id:            callback_u32(callback.data, 8)
		unused:            callback_u64(callback.data, 12)
	}
}

// remote_storage_file_write_async_complete parses a RemoteStorageFileWriteAsyncComplete_t payload.
pub fn (callback Callback) remote_storage_file_write_async_complete() ?RemoteStorageFileWriteAsyncComplete {
	if callback.id != callback_remote_storage_file_write_async_complete || callback.data.len < 4 {
		return none
	}
	return RemoteStorageFileWriteAsyncComplete{
		result: callback_i32(callback.data, 0)
	}
}

// remote_storage_file_read_async_complete parses a RemoteStorageFileReadAsyncComplete_t payload.
pub fn (callback Callback) remote_storage_file_read_async_complete() ?RemoteStorageFileReadAsyncComplete {
	if callback.id != callback_remote_storage_file_read_async_complete || callback.data.len < 20 {
		return none
	}
	return RemoteStorageFileReadAsyncComplete{
		file_read_async: callback_u64(callback.data, 0)
		result:          callback_i32(callback.data, 8)
		offset:          callback_u32(callback.data, 12)
		read:            callback_u32(callback.data, 16)
	}
}

// remote_storage_local_file_change reports a RemoteStorageLocalFileChange_t payload.
pub fn (callback Callback) remote_storage_local_file_change() bool {
	return callback.id == callback_remote_storage_local_file_change
}

// user_stats_received parses a UserStatsReceived_t payload.
pub fn (callback Callback) user_stats_received() ?UserStatsReceived {
	if callback.id != callback_user_stats_received || callback.data.len < 20 {
		return none
	}
	raw := unsafe { &UserStatsReceivedRaw(callback.data.data) }
	return UserStatsReceived{
		game_id:  raw.game_id
		result:   raw.result
		steam_id: raw.steam_id
	}
}

// user_stats_stored parses a UserStatsStored_t payload.
pub fn (callback Callback) user_stats_stored() ?UserStatsStored {
	if callback.id != callback_user_stats_stored || callback.data.len < 12 {
		return none
	}
	raw := unsafe { &UserStatsStoredRaw(callback.data.data) }
	return UserStatsStored{
		game_id: raw.game_id
		result:  raw.result
	}
}

// user_achievement_stored parses a UserAchievementStored_t payload.
pub fn (callback Callback) user_achievement_stored() ?UserAchievementStored {
	if callback.id != callback_user_achievement_stored {
		return none
	}
	mut game_id := u64(0)
	mut group := i32(0)
	mut name := [128]char{}
	mut current := u32(0)
	mut max := u32(0)
	if C.steam_user_achievement_stored_parse(callback.data.data, i32(callback.data.len), &game_id,
		&group, &name[0], 128, &current, &max) == 0 {
		return none
	}
	return UserAchievementStored{
		game_id: game_id
		group:   group != 0
		name:    unsafe { cstring_to_vstring(&name[0]) }
		current: current
		max:     max
	}
}

// leaderboard_find_result parses a LeaderboardFindResult_t payload.
pub fn (callback Callback) leaderboard_find_result() ?LeaderboardFindResult {
	if callback.id != callback_leaderboard_find_result || callback.data.len < 12 {
		return none
	}
	return LeaderboardFindResult{
		leaderboard: callback_u64(callback.data, 0)
		found:       callback.data[8] != 0
	}
}

// leaderboard_scores_downloaded parses a LeaderboardScoresDownloaded_t payload.
pub fn (callback Callback) leaderboard_scores_downloaded() ?LeaderboardScoresDownloaded {
	if callback.id != callback_leaderboard_scores_downloaded || callback.data.len < 20 {
		return none
	}
	return LeaderboardScoresDownloaded{
		leaderboard: callback_u64(callback.data, 0)
		entries:     callback_u64(callback.data, 8)
		count:       callback_i32(callback.data, 16)
	}
}

// leaderboard_score_uploaded parses a LeaderboardScoreUploaded_t payload.
pub fn (callback Callback) leaderboard_score_uploaded() ?LeaderboardScoreUploaded {
	if callback.id != callback_leaderboard_score_uploaded || callback.data.len < 28 {
		return none
	}
	return LeaderboardScoreUploaded{
		success:       callback.data[0] != 0
		leaderboard:   callback_u64(callback.data, 4)
		score:         callback_i32(callback.data, 12)
		score_changed: callback.data[16] != 0
		rank_new:      callback_i32(callback.data, 20)
		rank_previous: callback_i32(callback.data, 24)
	}
}

// number_of_current_players parses a NumberOfCurrentPlayers_t payload.
pub fn (callback Callback) number_of_current_players() ?NumberOfCurrentPlayers {
	if callback.id != callback_number_of_current_players || callback.data.len < 8 {
		return none
	}
	return NumberOfCurrentPlayers{
		success: callback.data[0]
		players: callback_i32(callback.data, 4)
	}
}

// user_stats_unloaded parses a UserStatsUnloaded_t payload.
pub fn (callback Callback) user_stats_unloaded() ?UserStatsUnloaded {
	if callback.id != callback_user_stats_unloaded || callback.data.len < 8 {
		return none
	}
	return UserStatsUnloaded{
		steam_id_user: callback_u64(callback.data, 0)
	}
}

// user_achievement_icon_fetched parses a UserAchievementIconFetched_t payload.
pub fn (callback Callback) user_achievement_icon_fetched() ?UserAchievementIconFetched {
	if callback.id != callback_user_achievement_icon_fetched || callback.data.len < 144 {
		return none
	}
	return UserAchievementIconFetched{
		game_id:          callback_u64(callback.data, 0)
		achievement_name: callback_string(callback.data, 8, 128)
		achieved:         callback.data[136] != 0
		icon_handle:      callback_i32(callback.data, 140)
	}
}

// global_achievement_percentages_ready parses a GlobalAchievementPercentagesReady_t payload.
pub fn (callback Callback) global_achievement_percentages_ready() ?GlobalAchievementPercentagesReady {
	if callback.id != callback_global_achievement_percentages_ready || callback.data.len < 12 {
		return none
	}
	return GlobalAchievementPercentagesReady{
		game_id: callback_u64(callback.data, 0)
		result:  callback_i32(callback.data, 8)
	}
}

// leaderboard_ugc_set parses a LeaderboardUGCSet_t payload.
pub fn (callback Callback) leaderboard_ugc_set() ?LeaderboardUGCSet {
	if callback.id != callback_leaderboard_ugc_set || callback.data.len < 12 {
		return none
	}
	return LeaderboardUGCSet{
		result:            callback_i32(callback.data, 0)
		steam_leaderboard: callback_u64(callback.data, 4)
	}
}

// global_stats_received parses a GlobalStatsReceived_t payload.
pub fn (callback Callback) global_stats_received() ?GlobalStatsReceived {
	if callback.id != callback_global_stats_received || callback.data.len < 12 {
		return none
	}
	return GlobalStatsReceived{
		game_id: callback_u64(callback.data, 0)
		result:  callback_i32(callback.data, 8)
	}
}

// dlc_installed parses a DlcInstalled_t payload.
pub fn (callback Callback) dlc_installed() ?DlcInstalled {
	if callback.id != callback_dlc_installed || callback.data.len < 4 {
		return none
	}
	return DlcInstalled{
		app_id: callback_u32(callback.data, 0)
	}
}

// new_url_launch_parameters reports a NewUrlLaunchParameters_t payload.
pub fn (callback Callback) new_url_launch_parameters() bool {
	return callback.id == callback_new_url_launch_parameters
}

// app_proof_of_purchase_key_response parses a AppProofOfPurchaseKeyResponse_t payload.
pub fn (callback Callback) app_proof_of_purchase_key_response() ?AppProofOfPurchaseKeyResponse {
	if callback.id != callback_app_proof_of_purchase_key_response || callback.data.len < 252 {
		return none
	}
	return AppProofOfPurchaseKeyResponse{
		result:     callback_i32(callback.data, 0)
		app_id:     callback_u32(callback.data, 4)
		key_length: callback_u32(callback.data, 8)
		key:        callback_string(callback.data, 12, 240)
	}
}

// file_details_result parses a FileDetailsResult_t payload.
pub fn (callback Callback) file_details_result() ?FileDetailsResult {
	if callback.id != callback_file_details_result || callback.data.len < 36 {
		return none
	}
	mut file_sha := []u8{}
	file_sha = callback.data[12..12 + 20].clone()
	return FileDetailsResult{
		result:    callback_i32(callback.data, 0)
		file_size: callback_u64(callback.data, 4)
		file_sha:  file_sha
		flags:     callback_u32(callback.data, 32)
	}
}

// timed_trial_status parses a TimedTrialStatus_t payload.
pub fn (callback Callback) timed_trial_status() ?TimedTrialStatus {
	if callback.id != callback_timed_trial_status || callback.data.len < 16 {
		return none
	}
	return TimedTrialStatus{
		app_id:          callback_u32(callback.data, 0)
		is_offline:      callback.data[4] != 0
		seconds_allowed: callback_u32(callback.data, 8)
		seconds_played:  callback_u32(callback.data, 12)
	}
}

// p2p_session_request parses a P2PSessionRequest_t payload.
pub fn (callback Callback) p2p_session_request() ?P2PSessionRequest {
	if callback.id != callback_p2p_session_request || callback.data.len < 8 {
		return none
	}
	return P2PSessionRequest{
		steam_id_remote: callback_u64(callback.data, 0)
	}
}

// p2p_session_connect_fail parses a P2PSessionConnectFail_t payload.
pub fn (callback Callback) p2p_session_connect_fail() ?P2PSessionConnectFail {
	if callback.id != callback_p2p_session_connect_fail || callback.data.len < 9 {
		return none
	}
	return P2PSessionConnectFail{
		steam_id_remote:   callback_u64(callback.data, 0)
		p2p_session_error: callback.data[8]
	}
}

// socket_status parses a SocketStatusCallback_t payload.
pub fn (callback Callback) socket_status() ?SocketStatus {
	if callback.id != callback_socket_status || callback.data.len < 20 {
		return none
	}
	return SocketStatus{
		socket:          callback_u32(callback.data, 0)
		listen_socket:   callback_u32(callback.data, 4)
		steam_id_remote: callback_u64(callback.data, 8)
		socket_state:    callback_i32(callback.data, 16)
	}
}

// screenshot_ready parses a ScreenshotReady_t payload.
pub fn (callback Callback) screenshot_ready() ?ScreenshotReady {
	if callback.id != callback_screenshot_ready || callback.data.len < 8 {
		return none
	}
	return ScreenshotReady{
		handle: callback_u32(callback.data, 0)
		result: callback_i32(callback.data, 4)
	}
}

// screenshot_requested reports a ScreenshotRequested_t payload.
pub fn (callback Callback) screenshot_requested() bool {
	return callback.id == callback_screenshot_requested
}

// music_playback_status_changed reports a PlaybackStatusHasChanged_t payload.
pub fn (callback Callback) music_playback_status_changed() bool {
	return callback.id == callback_music_playback_status_changed
}

// music_volume_changed parses a VolumeHasChanged_t payload.
pub fn (callback Callback) music_volume_changed() ?MusicVolumeChanged {
	if callback.id != callback_music_volume_changed || callback.data.len < 4 {
		return none
	}
	return MusicVolumeChanged{
		volume: callback_f32(callback.data, 0)
	}
}

// http_request_completed parses an HTTPRequestCompleted_t payload.
pub fn (callback Callback) http_request_completed() ?HTTPRequestCompleted {
	if callback.id != callback_http_request_completed || callback.data.len < 24 {
		return none
	}
	return HTTPRequestCompleted{
		request:    callback_u32(callback.data, 0)
		context:    callback_u64(callback.data, 4)
		successful: callback.data[12] != 0
		status:     callback_i32(callback.data, 16)
		body_size:  callback_u32(callback.data, 20)
	}
}

// http_request_headers_received parses an HTTPRequestHeadersReceived_t payload.
pub fn (callback Callback) http_request_headers_received() ?HTTPRequestHeadersReceived {
	if callback.id != callback_http_request_headers_received || callback.data.len < 12 {
		return none
	}
	return HTTPRequestHeadersReceived{
		request: callback_u32(callback.data, 0)
		context: callback_u64(callback.data, 4)
	}
}

// http_request_data_received parses an HTTPRequestDataReceived_t payload.
pub fn (callback Callback) http_request_data_received() ?HTTPRequestDataReceived {
	if callback.id != callback_http_request_data_received || callback.data.len < 20 {
		return none
	}
	return HTTPRequestDataReceived{
		request: callback_u32(callback.data, 0)
		context: callback_u64(callback.data, 4)
		offset:  callback_u32(callback.data, 12)
		bytes:   callback_u32(callback.data, 16)
	}
}

// input_device_connected parses a SteamInputDeviceConnected_t payload.
pub fn (callback Callback) input_device_connected() ?InputDeviceConnected {
	if callback.id != callback_input_device_connected || callback.data.len < 8 {
		return none
	}
	return InputDeviceConnected{
		handle: callback_u64(callback.data, 0)
	}
}

// input_device_disconnected parses a SteamInputDeviceDisconnected_t payload.
pub fn (callback Callback) input_device_disconnected() ?InputDeviceDisconnected {
	if callback.id != callback_input_device_disconnected || callback.data.len < 8 {
		return none
	}
	return InputDeviceDisconnected{
		handle: callback_u64(callback.data, 0)
	}
}

// input_configuration_loaded parses a SteamInputConfigurationLoaded_t payload.
pub fn (callback Callback) input_configuration_loaded() ?InputConfigurationLoaded {
	if callback.id != callback_input_configuration_loaded || callback.data.len < 30 {
		return none
	}
	return InputConfigurationLoaded{
		app_id:           callback_u32(callback.data, 0)
		handle:           callback_u64(callback.data, 4)
		mapping_creator:  callback_u64(callback.data, 12)
		major_revision:   callback_u32(callback.data, 20)
		minor_revision:   callback_u32(callback.data, 24)
		uses_steam_input: callback.data[28] != 0
		uses_gamepad_api: callback.data[29] != 0
	}
}

// input_gamepad_slot_change parses a SteamInputGamepadSlotChange_t payload.
pub fn (callback Callback) input_gamepad_slot_change() ?InputGamepadSlotChange {
	if callback.id != callback_input_gamepad_slot_change || callback.data.len < 24 {
		return none
	}
	return InputGamepadSlotChange{
		app_id:      callback_u32(callback.data, 0)
		handle:      callback_u64(callback.data, 4)
		device_type: callback_i32(callback.data, 12)
		old_slot:    callback_i32(callback.data, 16)
		new_slot:    callback_i32(callback.data, 20)
	}
}

// ugc_query_completed parses a SteamUGCQueryCompleted_t payload.
pub fn (callback Callback) ugc_query_completed() ?UGCQueryCompleted {
	if callback.id != callback_ugc_query_completed || callback.data.len < 277 {
		return none
	}
	return UGCQueryCompleted{
		handle:      callback_u64(callback.data, 0)
		result:      callback_i32(callback.data, 8)
		results:     callback_u32(callback.data, 12)
		total:       callback_u32(callback.data, 16)
		cached:      callback.data[20] != 0
		next_cursor: callback_string(callback.data, 21, 256)
	}
}

// ugc_details_result parses a SteamUGCRequestUGCDetailsResult_t payload.
pub fn (callback Callback) ugc_details_result() ?UGCDetailsResult {
	if callback.id != callback_ugc_details_result || callback.data.len < 9773 {
		return none
	}
	return UGCDetailsResult{
		details: parse_ugc_details(callback.data, 0)
		cached:  callback.data[9772] != 0
	}
}

// ugc_item_created parses a CreateItemResult_t payload.
pub fn (callback Callback) ugc_item_created() ?UGCItemCreated {
	if callback.id != callback_ugc_item_created || callback.data.len < 13 {
		return none
	}
	return UGCItemCreated{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		needs_legal:       callback.data[12] != 0
	}
}

// ugc_item_update_submitted parses a SubmitItemUpdateResult_t payload.
pub fn (callback Callback) ugc_item_update_submitted() ?UGCItemUpdateSubmitted {
	if callback.id != callback_ugc_item_update_submitted || callback.data.len < 16 {
		return none
	}
	return UGCItemUpdateSubmitted{
		result:            callback_i32(callback.data, 0)
		needs_legal:       callback.data[4] != 0
		published_file_id: callback_u64(callback.data, 8)
	}
}

// ugc_item_installed parses an ItemInstalled_t payload.
pub fn (callback Callback) ugc_item_installed() ?UGCItemInstalled {
	if callback.id != callback_ugc_item_installed || callback.data.len < 28 {
		return none
	}
	return UGCItemInstalled{
		app_id:            callback_u32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		legacy_content:    callback_u64(callback.data, 12)
		manifest_id:       callback_u64(callback.data, 20)
	}
}

// ugc_item_downloaded parses a DownloadItemResult_t payload.
pub fn (callback Callback) ugc_item_downloaded() ?UGCItemDownloaded {
	if callback.id != callback_ugc_item_downloaded || callback.data.len < 16 {
		return none
	}
	return UGCItemDownloaded{
		app_id:            callback_u32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		result:            callback_i32(callback.data, 12)
	}
}

// ugc_favorite_changed parses a UserFavoriteItemsListChanged_t payload.
pub fn (callback Callback) ugc_favorite_changed() ?UGCFavoriteChanged {
	if callback.id != callback_ugc_favorite_changed || callback.data.len < 13 {
		return none
	}
	return UGCFavoriteChanged{
		published_file_id: callback_u64(callback.data, 0)
		result:            callback_i32(callback.data, 8)
		was_add:           callback.data[12] != 0
	}
}

// ugc_item_vote_set parses a SetUserItemVoteResult_t payload.
pub fn (callback Callback) ugc_item_vote_set() ?UGCItemVoteSet {
	if callback.id != callback_ugc_item_vote_set || callback.data.len < 13 {
		return none
	}
	return UGCItemVoteSet{
		published_file_id: callback_u64(callback.data, 0)
		result:            callback_i32(callback.data, 8)
		vote_up:           callback.data[12] != 0
	}
}

// ugc_item_vote_got parses a GetUserItemVoteResult_t payload.
pub fn (callback Callback) ugc_item_vote_got() ?UGCItemVoteGot {
	if callback.id != callback_ugc_item_vote_got || callback.data.len < 15 {
		return none
	}
	return UGCItemVoteGot{
		published_file_id: callback_u64(callback.data, 0)
		result:            callback_i32(callback.data, 8)
		voted_up:          callback.data[12] != 0
		voted_down:        callback.data[13] != 0
		vote_skipped:      callback.data[14] != 0
	}
}

// ugc_playtime_tracking_started parses a StartPlaytimeTrackingResult_t payload.
pub fn (callback Callback) ugc_playtime_tracking_started() ?UGCPlaytimeTracking {
	if callback.id != callback_ugc_playtime_tracking_started || callback.data.len < 4 {
		return none
	}
	return UGCPlaytimeTracking{
		result: callback_i32(callback.data, 0)
	}
}

// ugc_playtime_tracking_stopped parses a StopPlaytimeTrackingResult_t payload.
pub fn (callback Callback) ugc_playtime_tracking_stopped() ?UGCPlaytimeTracking {
	if callback.id != callback_ugc_playtime_tracking_stopped || callback.data.len < 4 {
		return none
	}
	return UGCPlaytimeTracking{
		result: callback_i32(callback.data, 0)
	}
}

// ugc_dependency_added parses an AddUGCDependencyResult_t payload.
pub fn (callback Callback) ugc_dependency_added() ?UGCDependencyChanged {
	return callback.ugc_dependency_changed(callback_ugc_dependency_added)
}

// ugc_dependency_removed parses a RemoveUGCDependencyResult_t payload.
pub fn (callback Callback) ugc_dependency_removed() ?UGCDependencyChanged {
	return callback.ugc_dependency_changed(callback_ugc_dependency_removed)
}

// ugc_app_dependency_added parses an AddAppDependencyResult_t payload.
pub fn (callback Callback) ugc_app_dependency_added() ?UGCAppDependencyChanged {
	return callback.ugc_app_dependency_changed(callback_ugc_app_dependency_added)
}

// ugc_app_dependency_removed parses a RemoveAppDependencyResult_t payload.
pub fn (callback Callback) ugc_app_dependency_removed() ?UGCAppDependencyChanged {
	return callback.ugc_app_dependency_changed(callback_ugc_app_dependency_removed)
}

// ugc_app_dependencies_got parses a GetAppDependenciesResult_t payload.
pub fn (callback Callback) ugc_app_dependencies_got() ?UGCAppDependencies {
	if callback.id != callback_ugc_app_dependencies_got || callback.data.len < 148 {
		return none
	}
	count := callback_u32(callback.data, 140)
	limit := if count < 32 { count } else { u32(32) }
	mut app_ids := []u32{cap: int(limit)}
	for i in 0 .. int(limit) {
		app_ids << callback_u32(callback.data, 12 + i * 4)
	}
	return UGCAppDependencies{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		app_ids:           app_ids
		total:             callback_u32(callback.data, 144)
	}
}

// ugc_item_deleted parses a DeleteItemResult_t payload.
pub fn (callback Callback) ugc_item_deleted() ?UGCItemDeleted {
	if callback.id != callback_ugc_item_deleted || callback.data.len < 12 {
		return none
	}
	return UGCItemDeleted{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
	}
}

// ugc_subscribed_items_changed parses a UserSubscribedItemsListChanged_t payload.
pub fn (callback Callback) ugc_subscribed_items_changed() ?UGCSubscribedItemsChanged {
	if callback.id != callback_ugc_subscribed_items_changed || callback.data.len < 4 {
		return none
	}
	return UGCSubscribedItemsChanged{
		app_id: callback_u32(callback.data, 0)
	}
}

// workshop_eula_status parses a WorkshopEULAStatus_t payload.
pub fn (callback Callback) workshop_eula_status() ?WorkshopEULAStatus {
	if callback.id != callback_workshop_eula_status || callback.data.len < 18 {
		return none
	}
	return WorkshopEULAStatus{
		result:       callback_i32(callback.data, 0)
		app_id:       callback_u32(callback.data, 4)
		version:      callback_u32(callback.data, 8)
		action_time:  callback_u32(callback.data, 12)
		accepted:     callback.data[16] != 0
		needs_action: callback.data[17] != 0
	}
}

// html_browser_ready parses an HTML_BrowserReady_t payload.
pub fn (callback Callback) html_browser_ready() ?HTMLBrowserReady {
	if callback.id != callback_html_browser_ready || callback.data.len < 4 {
		return none
	}
	return HTMLBrowserReady{
		browser: callback_u32(callback.data, 0)
	}
}

// html_needs_paint parses an HTML_NeedsPaint_t payload.
pub fn (callback Callback) html_needs_paint() ?HTMLNeedsPaint {
	if callback.id != callback_html_needs_paint || callback.data.len < 52 {
		return none
	}
	wide := callback_u32(callback.data, 12)
	tall := callback_u32(callback.data, 16)
	return HTMLNeedsPaint{
		browser:     callback_u32(callback.data, 0)
		bgra:        callback_html_bytes(callback.data, 4, int(wide * tall * 4))
		wide:        wide
		tall:        tall
		update_x:    callback_u32(callback.data, 20)
		update_y:    callback_u32(callback.data, 24)
		update_wide: callback_u32(callback.data, 28)
		update_tall: callback_u32(callback.data, 32)
		scroll_x:    callback_u32(callback.data, 36)
		scroll_y:    callback_u32(callback.data, 40)
		page_scale:  callback_f32(callback.data, 44)
		page_serial: callback_u32(callback.data, 48)
	}
}

// html_start_request parses an HTML_StartRequest_t payload.
pub fn (callback Callback) html_start_request() ?HTMLStartRequest {
	if callback.id != callback_html_start_request || callback.data.len < 29 {
		return none
	}
	return HTMLStartRequest{
		browser:     callback_u32(callback.data, 0)
		url:         callback_html_string(callback.data, 4)
		target:      callback_html_string(callback.data, 12)
		post_data:   callback_html_string(callback.data, 20)
		is_redirect: callback.data[28] != 0
	}
}

// html_close_browser parses an HTML_CloseBrowser_t payload.
pub fn (callback Callback) html_close_browser() ?HTMLCloseBrowser {
	if callback.id != callback_html_close_browser || callback.data.len < 4 {
		return none
	}
	return HTMLCloseBrowser{
		browser: callback_u32(callback.data, 0)
	}
}

// html_url_changed parses an HTML_URLChanged_t payload.
pub fn (callback Callback) html_url_changed() ?HTMLURLChanged {
	if callback.id != callback_html_url_changed || callback.data.len < 33 {
		return none
	}
	return HTMLURLChanged{
		browser:        callback_u32(callback.data, 0)
		url:            callback_html_string(callback.data, 4)
		post_data:      callback_html_string(callback.data, 12)
		is_redirect:    callback.data[20] != 0
		page_title:     callback_html_string(callback.data, 24)
		new_navigation: callback.data[32] != 0
	}
}

// html_finished_request parses an HTML_FinishedRequest_t payload.
pub fn (callback Callback) html_finished_request() ?HTMLFinishedRequest {
	if callback.id != callback_html_finished_request || callback.data.len < 20 {
		return none
	}
	return HTMLFinishedRequest{
		browser:    callback_u32(callback.data, 0)
		url:        callback_html_string(callback.data, 4)
		page_title: callback_html_string(callback.data, 12)
	}
}

// html_open_link_in_new_tab parses an HTML_OpenLinkInNewTab_t payload.
pub fn (callback Callback) html_open_link_in_new_tab() ?HTMLOpenLinkInNewTab {
	if callback.id != callback_html_open_link_in_new_tab || callback.data.len < 12 {
		return none
	}
	return HTMLOpenLinkInNewTab{
		browser: callback_u32(callback.data, 0)
		url:     callback_html_string(callback.data, 4)
	}
}

// html_changed_title parses an HTML_ChangedTitle_t payload.
pub fn (callback Callback) html_changed_title() ?HTMLChangedTitle {
	if callback.id != callback_html_changed_title || callback.data.len < 12 {
		return none
	}
	return HTMLChangedTitle{
		browser: callback_u32(callback.data, 0)
		title:   callback_html_string(callback.data, 4)
	}
}

// html_search_results parses an HTML_SearchResults_t payload.
pub fn (callback Callback) html_search_results() ?HTMLSearchResults {
	if callback.id != callback_html_search_results || callback.data.len < 12 {
		return none
	}
	return HTMLSearchResults{
		browser:       callback_u32(callback.data, 0)
		results:       callback_u32(callback.data, 4)
		current_match: callback_u32(callback.data, 8)
	}
}

// html_can_go_back_and_forward parses an HTML_CanGoBackAndForward_t payload.
pub fn (callback Callback) html_can_go_back_and_forward() ?HTMLCanGoBackAndForward {
	if callback.id != callback_html_can_go_back_and_forward || callback.data.len < 6 {
		return none
	}
	return HTMLCanGoBackAndForward{
		browser:        callback_u32(callback.data, 0)
		can_go_back:    callback.data[4] != 0
		can_go_forward: callback.data[5] != 0
	}
}

// html_horizontal_scroll parses an HTML_HorizontalScroll_t payload.
pub fn (callback Callback) html_horizontal_scroll() ?HTMLScroll {
	return callback.html_scroll(callback_html_horizontal_scroll)
}

// html_vertical_scroll parses an HTML_VerticalScroll_t payload.
pub fn (callback Callback) html_vertical_scroll() ?HTMLScroll {
	return callback.html_scroll(callback_html_vertical_scroll)
}

// html_link_at_position parses an HTML_LinkAtPosition_t payload.
pub fn (callback Callback) html_link_at_position() ?HTMLLinkAtPosition {
	if callback.id != callback_html_link_at_position || callback.data.len < 22 {
		return none
	}
	return HTMLLinkAtPosition{
		browser:   callback_u32(callback.data, 0)
		x:         callback_u32(callback.data, 4)
		y:         callback_u32(callback.data, 8)
		url:       callback_html_string(callback.data, 12)
		input:     callback.data[20] != 0
		live_link: callback.data[21] != 0
	}
}

// html_js_alert parses an HTML_JSAlert_t payload.
pub fn (callback Callback) html_js_alert() ?HTMLJSDialog {
	return callback.html_js_dialog(callback_html_js_alert)
}

// html_js_confirm parses an HTML_JSConfirm_t payload.
pub fn (callback Callback) html_js_confirm() ?HTMLJSDialog {
	return callback.html_js_dialog(callback_html_js_confirm)
}

// html_file_open_dialog parses an HTML_FileOpenDialog_t payload.
pub fn (callback Callback) html_file_open_dialog() ?HTMLFileOpenDialog {
	if callback.id != callback_html_file_open_dialog || callback.data.len < 20 {
		return none
	}
	return HTMLFileOpenDialog{
		browser:      callback_u32(callback.data, 0)
		title:        callback_html_string(callback.data, 4)
		initial_file: callback_html_string(callback.data, 12)
	}
}

// html_new_window parses an HTML_NewWindow_t payload.
pub fn (callback Callback) html_new_window() ?HTMLNewWindow {
	if callback.id != callback_html_new_window || callback.data.len < 32 {
		return none
	}
	return HTMLNewWindow{
		browser: callback_u32(callback.data, 0)
		url:     callback_html_string(callback.data, 4)
		x:       callback_u32(callback.data, 12)
		y:       callback_u32(callback.data, 16)
		wide:    callback_u32(callback.data, 20)
		tall:    callback_u32(callback.data, 24)
	}
}

// html_set_cursor parses an HTML_SetCursor_t payload.
pub fn (callback Callback) html_set_cursor() ?HTMLSetCursor {
	if callback.id != callback_html_set_cursor || callback.data.len < 8 {
		return none
	}
	return HTMLSetCursor{
		browser: callback_u32(callback.data, 0)
		cursor:  callback_u32(callback.data, 4)
	}
}

// html_status_text parses an HTML_StatusText_t payload.
pub fn (callback Callback) html_status_text() ?HTMLStatusText {
	return callback.html_status(callback_html_status_text)
}

// html_show_tooltip parses an HTML_ShowToolTip_t payload.
pub fn (callback Callback) html_show_tooltip() ?HTMLStatusText {
	return callback.html_status(callback_html_show_tooltip)
}

// html_update_tooltip parses an HTML_UpdateToolTip_t payload.
pub fn (callback Callback) html_update_tooltip() ?HTMLStatusText {
	return callback.html_status(callback_html_update_tooltip)
}

// html_hide_tooltip parses an HTML_HideToolTip_t payload.
pub fn (callback Callback) html_hide_tooltip() ?HTMLHideToolTip {
	if callback.id != callback_html_hide_tooltip || callback.data.len < 4 {
		return none
	}
	return HTMLHideToolTip{
		browser: callback_u32(callback.data, 0)
	}
}

// html_browser_restarted parses an HTML_BrowserRestarted_t payload.
pub fn (callback Callback) html_browser_restarted() ?HTMLBrowserRestarted {
	if callback.id != callback_html_browser_restarted || callback.data.len < 8 {
		return none
	}
	return HTMLBrowserRestarted{
		browser:     callback_u32(callback.data, 0)
		old_browser: callback_u32(callback.data, 4)
	}
}

// inventory_result_ready parses a SteamInventoryResultReady_t payload.
pub fn (callback Callback) inventory_result_ready() ?InventoryResultReady {
	if callback.id != callback_inventory_result_ready || callback.data.len < 8 {
		return none
	}
	return InventoryResultReady{
		result_handle: callback_i32(callback.data, 0)
		result:        callback_i32(callback.data, 4)
	}
}

// inventory_full_update parses a SteamInventoryFullUpdate_t payload.
pub fn (callback Callback) inventory_full_update() ?InventoryFullUpdate {
	if callback.id != callback_inventory_full_update || callback.data.len < 4 {
		return none
	}
	return InventoryFullUpdate{
		result_handle: callback_i32(callback.data, 0)
	}
}

// inventory_definition_update reports a SteamInventoryDefinitionUpdate_t payload.
pub fn (callback Callback) inventory_definition_update() bool {
	return callback.id == callback_inventory_definition_update
}

// inventory_eligible_promo_item_defs parses a SteamInventoryEligiblePromoItemDefIDs_t payload.
pub fn (callback Callback) inventory_eligible_promo_item_defs() ?InventoryEligiblePromoItemDefs {
	if callback.id != callback_inventory_eligible_promo_item_defs || callback.data.len < 20 {
		return none
	}
	return InventoryEligiblePromoItemDefs{
		result:   callback_i32(callback.data, 0)
		steam_id: callback_u64(callback.data, 4)
		count:    callback_i32(callback.data, 12)
		cached:   callback.data[16] != 0
	}
}

// inventory_start_purchase_result parses a SteamInventoryStartPurchaseResult_t payload.
pub fn (callback Callback) inventory_start_purchase_result() ?InventoryStartPurchaseResult {
	if callback.id != callback_inventory_start_purchase_result || callback.data.len < 20 {
		return none
	}
	return InventoryStartPurchaseResult{
		result:   callback_i32(callback.data, 0)
		order_id: callback_u64(callback.data, 4)
		trans_id: callback_u64(callback.data, 12)
	}
}

// inventory_request_prices_result parses a SteamInventoryRequestPricesResult_t payload.
pub fn (callback Callback) inventory_request_prices_result() ?InventoryRequestPricesResult {
	if callback.id != callback_inventory_request_prices_result || callback.data.len < 8 {
		return none
	}
	mut currency := []u8{}
	for i in 4 .. 8 {
		value := callback.data[i]
		if value == 0 {
			break
		}
		if value < `A` || value > `Z` {
			currency = []u8{}
			break
		}
		currency << value
	}
	return InventoryRequestPricesResult{
		result:   callback_i32(callback.data, 0)
		currency: currency.bytestr()
	}
}

// timeline_game_phase_recording_exists parses a SteamTimelineGamePhaseRecordingExists_t payload.
pub fn (callback Callback) timeline_game_phase_recording_exists() ?TimelineGamePhaseRecordingExists {
	if callback.id != callback_timeline_game_phase_recording_exists || callback.data.len < 88 {
		return none
	}
	return TimelineGamePhaseRecordingExists{
		phase_id:         callback_string(callback.data, 0, 64)
		recording_ms:     callback_u64(callback.data, 64)
		longest_clip_ms:  callback_u64(callback.data, 72)
		clip_count:       callback_u32(callback.data, 80)
		screenshot_count: callback_u32(callback.data, 84)
	}
}

// timeline_event_recording_exists parses a SteamTimelineEventRecordingExists_t payload.
pub fn (callback Callback) timeline_event_recording_exists() ?TimelineEventRecordingExists {
	if callback.id != callback_timeline_event_recording_exists || callback.data.len < 9 {
		return none
	}
	return TimelineEventRecordingExists{
		event_id:         callback_u64(callback.data, 0)
		recording_exists: callback.data[8] != 0
	}
}

// video_url_result parses a GetVideoURLResult_t payload.
pub fn (callback Callback) video_url_result() ?VideoURLResult {
	if callback.id != callback_video_url_result || callback.data.len < 264 {
		return none
	}
	return VideoURLResult{
		result: callback_i32(callback.data, 0)
		app_id: callback_u32(callback.data, 4)
		url:    callback_string(callback.data, 8, 256)
	}
}

// opf_settings_result parses a GetOPFSettingsResult_t payload.
pub fn (callback Callback) opf_settings_result() ?OPFSettingsResult {
	if callback.id != callback_opf_settings_result || callback.data.len < 8 {
		return none
	}
	return OPFSettingsResult{
		result: callback_i32(callback.data, 0)
		app_id: callback_u32(callback.data, 4)
	}
}

// broadcast_upload_start parses a BroadcastUploadStart_t payload.
pub fn (callback Callback) broadcast_upload_start() ?BroadcastUploadStart {
	if callback.id != callback_broadcast_upload_start || callback.data.len < 1 {
		return none
	}
	return BroadcastUploadStart{
		rtmp: callback.data[0] != 0
	}
}

// broadcast_upload_stop parses a BroadcastUploadStop_t payload.
pub fn (callback Callback) broadcast_upload_stop() ?BroadcastUploadStop {
	if callback.id != callback_broadcast_upload_stop || callback.data.len < 4 {
		return none
	}
	return BroadcastUploadStop{
		result: callback_i32(callback.data, 0)
	}
}

// parental_settings_changed reports a SteamParentalSettingsChanged_t payload.
pub fn (callback Callback) parental_settings_changed() bool {
	return callback.id == callback_parental_settings_changed
}

// remote_play_session_connected parses a SteamRemotePlaySessionConnected_t payload.
pub fn (callback Callback) remote_play_session_connected() ?RemotePlaySessionConnected {
	if callback.id != callback_remote_play_session_connected || callback.data.len < 4 {
		return none
	}
	return RemotePlaySessionConnected{
		session_id: callback_u32(callback.data, 0)
	}
}

// remote_play_session_disconnected parses a SteamRemotePlaySessionDisconnected_t payload.
pub fn (callback Callback) remote_play_session_disconnected() ?RemotePlaySessionDisconnected {
	if callback.id != callback_remote_play_session_disconnected || callback.data.len < 4 {
		return none
	}
	return RemotePlaySessionDisconnected{
		session_id: callback_u32(callback.data, 0)
	}
}

// remote_play_together_guest_invite parses a SteamRemotePlayTogetherGuestInvite_t payload.
pub fn (callback Callback) remote_play_together_guest_invite() ?RemotePlayTogetherGuestInvite {
	if callback.id != callback_remote_play_together_guest_invite || callback.data.len < 1024 {
		return none
	}
	return RemotePlayTogetherGuestInvite{
		connect_url: callback_string(callback.data, 0, 1024)
	}
}

// remote_play_session_avatar_loaded parses a SteamRemotePlaySessionAvatarLoaded_t payload.
pub fn (callback Callback) remote_play_session_avatar_loaded() ?RemotePlaySessionAvatarLoaded {
	if callback.id != callback_remote_play_session_avatar_loaded || callback.data.len < 16 {
		return none
	}
	return RemotePlaySessionAvatarLoaded{
		session_id: callback_u32(callback.data, 0)
		image:      callback_i32(callback.data, 4)
		width:      callback_i32(callback.data, 8)
		height:     callback_i32(callback.data, 12)
	}
}

// networking_messages_session_request parses a SteamNetworkingMessagesSessionRequest_t payload.
pub fn (callback Callback) networking_messages_session_request() ?NetworkingMessagesSessionRequest {
	if callback.id != callback_networking_messages_session_request || callback.data.len < 136 {
		return none
	}
	return NetworkingMessagesSessionRequest{
		identity_remote: parse_networking_identity(callback.data, 0)
	}
}

// networking_messages_session_failed parses a SteamNetworkingMessagesSessionFailed_t payload.
pub fn (callback Callback) networking_messages_session_failed() ?NetworkingMessagesSessionFailed {
	if callback.id != callback_networking_messages_session_failed || callback.data.len < 696 {
		return none
	}
	return NetworkingMessagesSessionFailed{
		info: parse_networking_connection_info(callback.data, 0)
	}
}

// net_connection_status_changed parses a SteamNetConnectionStatusChangedCallback_t payload.
pub fn (callback Callback) net_connection_status_changed() ?NetConnectionStatusChanged {
	if callback.id != callback_net_connection_status_changed || callback.data.len < 704 {
		return none
	}
	return NetConnectionStatusChanged{
		connection: callback_u32(callback.data, 0)
		info:       parse_networking_connection_info(callback.data, 4)
		old_state:  callback_i32(callback.data, 700)
	}
}

// net_authentication_status parses a SteamNetAuthenticationStatus_t payload.
pub fn (callback Callback) net_authentication_status() ?NetAuthenticationStatus {
	if callback.id != callback_net_authentication_status || callback.data.len < 260 {
		return none
	}
	return NetAuthenticationStatus{
		availability: callback_i32(callback.data, 0)
		debug_msg:    callback_string(callback.data, 4, 256)
	}
}

// networking_relay_network_status parses a SteamRelayNetworkStatus_t payload.
pub fn (callback Callback) networking_relay_network_status() ?NetworkingRelayStatus {
	if callback.id != callback_networking_relay_network_status || callback.data.len < 272 {
		return none
	}
	return NetworkingRelayStatus{
		availability:            callback_i32(callback.data, 0)
		ping_measurement_active: callback_i32(callback.data, 4) != 0
		network_config:          callback_i32(callback.data, 8)
		any_relay:               callback_i32(callback.data, 12)
		debug_msg:               callback_string(callback.data, 16, 256)
	}
}

// gs_client_approve parses a GSClientApprove_t payload.
pub fn (callback Callback) gs_client_approve() ?GSClientApprove {
	if callback.id != callback_gs_client_approve || callback.data.len < 16 {
		return none
	}
	return GSClientApprove{
		steam_id:       callback_u64(callback.data, 0)
		owner_steam_id: callback_u64(callback.data, 8)
	}
}

// gs_client_deny parses a GSClientDeny_t payload.
pub fn (callback Callback) gs_client_deny() ?GSClientDeny {
	if callback.id != callback_gs_client_deny || callback.data.len < 140 {
		return none
	}
	return GSClientDeny{
		steam_id:      callback_u64(callback.data, 0)
		deny_reason:   callback_i32(callback.data, 8)
		optional_text: callback_string(callback.data, 12, 128)
	}
}

// gs_client_kick parses a GSClientKick_t payload.
pub fn (callback Callback) gs_client_kick() ?GSClientKick {
	if callback.id != callback_gs_client_kick || callback.data.len < 12 {
		return none
	}
	return GSClientKick{
		steam_id:    callback_u64(callback.data, 0)
		deny_reason: callback_i32(callback.data, 8)
	}
}

// gs_client_achievement_status parses a GSClientAchievementStatus_t payload.
pub fn (callback Callback) gs_client_achievement_status() ?GSClientAchievementStatus {
	if callback.id != callback_gs_client_achievement_status || callback.data.len < 140 {
		return none
	}
	return GSClientAchievementStatus{
		steam_id:    callback_u64(callback.data, 0)
		achievement: callback_string(callback.data, 8, 128)
		unlocked:    callback.data[136] != 0
	}
}

// gs_policy_response parses a GSPolicyResponse_t payload.
pub fn (callback Callback) gs_policy_response() ?GSPolicyResponse {
	if callback.id != callback_gs_policy_response || callback.data.len < 1 {
		return none
	}
	return GSPolicyResponse{
		secure: callback.data[0]
	}
}

// gs_gameplay_stats parses a GSGameplayStats_t payload.
pub fn (callback Callback) gs_gameplay_stats() ?GSGameplayStats {
	if callback.id != callback_gs_gameplay_stats || callback.data.len < 16 {
		return none
	}
	return GSGameplayStats{
		result:               callback_i32(callback.data, 0)
		rank:                 callback_i32(callback.data, 4)
		total_connects:       callback_u32(callback.data, 8)
		total_minutes_played: callback_u32(callback.data, 12)
	}
}

// gs_client_group_status parses a GSClientGroupStatus_t payload.
pub fn (callback Callback) gs_client_group_status() ?GSClientGroupStatus {
	if callback.id != callback_gs_client_group_status || callback.data.len < 18 {
		return none
	}
	return GSClientGroupStatus{
		steam_id_user:  callback_u64(callback.data, 0)
		steam_id_group: callback_u64(callback.data, 8)
		member:         callback.data[16] != 0
		officer:        callback.data[17] != 0
	}
}

// gs_reputation parses a GSReputation_t payload.
pub fn (callback Callback) gs_reputation() ?GSReputation {
	if callback.id != callback_gs_reputation || callback.data.len < 32 {
		return none
	}
	return GSReputation{
		result:           callback_i32(callback.data, 0)
		reputation_score: callback_u32(callback.data, 4)
		banned:           callback.data[8] != 0
		banned_ip:        callback_u32(callback.data, 12)
		banned_port:      callback_u16(callback.data, 16)
		banned_game_id:   callback_u64(callback.data, 20)
		ban_expires:      callback_u32(callback.data, 28)
	}
}

// associate_with_clan_result parses a AssociateWithClanResult_t payload.
pub fn (callback Callback) associate_with_clan_result() ?AssociateWithClanResult {
	if callback.id != callback_associate_with_clan_result || callback.data.len < 4 {
		return none
	}
	return AssociateWithClanResult{
		result: callback_i32(callback.data, 0)
	}
}

// compute_new_player_compatibility_result parses a ComputeNewPlayerCompatibilityResult_t payload.
pub fn (callback Callback) compute_new_player_compatibility_result() ?ComputeNewPlayerCompatibilityResult {
	if callback.id != callback_compute_new_player_compatibility_result || callback.data.len < 24 {
		return none
	}
	return ComputeNewPlayerCompatibilityResult{
		result:                                callback_i32(callback.data, 0)
		players_that_dont_like_candidate:      callback_i32(callback.data, 4)
		players_that_candidate_doesnt_like:    callback_i32(callback.data, 8)
		clan_players_that_dont_like_candidate: callback_i32(callback.data, 12)
		steam_id_candidate:                    callback_u64(callback.data, 16)
	}
}

// gs_stats_received parses a GSStatsReceived_t payload.
pub fn (callback Callback) gs_stats_received() ?GSStatsReceived {
	if callback.id != callback_gs_stats_received || callback.data.len < 12 {
		return none
	}
	return GSStatsReceived{
		result:        callback_i32(callback.data, 0)
		steam_id_user: callback_u64(callback.data, 4)
	}
}

// gs_stats_stored parses a GSStatsStored_t payload.
pub fn (callback Callback) gs_stats_stored() ?GSStatsStored {
	if callback.id != callback_gs_stats_stored || callback.data.len < 12 {
		return none
	}
	return GSStatsStored{
		result:        callback_i32(callback.data, 0)
		steam_id_user: callback_u64(callback.data, 4)
	}
}

// gs_stats_unloaded parses a GSStatsUnloaded_t payload.
pub fn (callback Callback) gs_stats_unloaded() ?GSStatsUnloaded {
	if callback.id != callback_gs_stats_unloaded || callback.data.len < 8 {
		return none
	}
	return GSStatsUnloaded{
		steam_id_user: callback_u64(callback.data, 0)
	}
}

// net_fake_ip_result parses a SteamNetworkingFakeIPResult_t payload.
pub fn (callback Callback) net_fake_ip_result() ?NetworkingFakeIPResult {
	if callback.id != callback_net_fake_ip_result || callback.data.len < 160 {
		return none
	}
	return parse_networking_fake_ip_result(callback.data)
}

fn (callback Callback) ugc_dependency_changed(id int) ?UGCDependencyChanged {
	if callback.id != id || callback.data.len < 20 {
		return none
	}
	return UGCDependencyChanged{
		result:                  callback_i32(callback.data, 0)
		published_file_id:       callback_u64(callback.data, 4)
		child_published_file_id: callback_u64(callback.data, 12)
	}
}

fn (callback Callback) ugc_app_dependency_changed(id int) ?UGCAppDependencyChanged {
	if callback.id != id || callback.data.len < 16 {
		return none
	}
	return UGCAppDependencyChanged{
		result:            callback_i32(callback.data, 0)
		published_file_id: callback_u64(callback.data, 4)
		app_id:            callback_u32(callback.data, 12)
	}
}

fn start_manual_dispatch() ! {
	ensure_manual_dispatch()!
	C.steam_callback_queue_clear()
}

fn ensure_manual_dispatch() ! {
	func := SteamAPIManualDispatchInitFn(bridge.sym('SteamAPI_ManualDispatch_Init')!)
	func()
}

fn stop_manual_dispatch() {
	C.steam_callback_queue_clear()
}

fn dispatch_callbacks() {
	pipe_fn := SteamAPIGetHSteamPipeFn(bridge.sym('SteamAPI_GetHSteamPipe') or { return })
	pipe := pipe_fn()
	if pipe != 0 {
		dispatch_pipe(pipe)
	}
	dispatch_game_server_callbacks()
}

fn dispatch_game_server_callbacks() {
	pipe_fn := SteamAPIGetHSteamPipeFn(bridge.sym('SteamGameServer_GetHSteamPipe') or { return })
	pipe := pipe_fn()
	if pipe == 0 {
		return
	}
	client_pipe_fn := SteamAPIGetHSteamPipeFn(bridge.sym('SteamAPI_GetHSteamPipe') or {
		dispatch_pipe(pipe)
		return
	})
	if pipe == client_pipe_fn() {
		return
	}
	dispatch_pipe(pipe)
}

fn dispatch_pipe(pipe i32) {
	run_frame := SteamAPIManualDispatchRunFrameFn(bridge.sym('SteamAPI_ManualDispatch_RunFrame') or {
		return
	})
	next := SteamAPIManualDispatchGetNextCallbackFn(bridge.sym('SteamAPI_ManualDispatch_GetNextCallback') or {
		return
	})
	free_callback := SteamAPIManualDispatchFreeLastCallbackFn(bridge.sym('SteamAPI_ManualDispatch_FreeLastCallback') or {
		return
	})
	run_frame(pipe)
	msg := C.steam_callback_msg_new()
	if isnil(msg) {
		return
	}
	defer {
		C.steam_callback_msg_free(msg)
	}
	for next(pipe, msg) {
		deliver_callback(pipe, msg)
		free_callback(pipe)
	}
}

fn deliver_callback(pipe i32, msg voidptr) {
	callback_id := int(C.steam_callback_msg_id(msg))
	payload := stabilize_callback_payload(callback_id, copy_callback_payload(msg))
	if callback_id == callback_api_call_completed {
		deliver_api_call_result(pipe, C.steam_callback_msg_user(msg), payload)
		return
	}
	queue_callback(C.steam_callback_msg_user(msg), callback_id, payload)
}

fn deliver_api_call_result(pipe i32, user i32, payload []u8) {
	if payload.len < 16 {
		return
	}
	completed := unsafe { &SteamAPICallCompleted(payload.data) }
	result_size := int(completed.param_size)
	if result_size <= 0 {
		return
	}
	mut result := []u8{len: result_size}
	mut failed := false
	get_result := SteamAPIManualDispatchGetAPICallResultFn(bridge.sym('SteamAPI_ManualDispatch_GetAPICallResult') or {
		return
	})
	ok := get_result(pipe, completed.async_call, result.data, result_size, completed.callback,
		&failed)
	if !ok || failed {
		return
	}
	queue_callback(user, int(completed.callback), stabilize_callback_payload(int(completed.callback),
		result))
}

fn queue_callback(user i32, callback_id int, payload []u8) {
	data_ptr := if payload.len > 0 { payload.data } else { voidptr(0) }
	C.steam_callback_queue_push(user, i32(callback_id), data_ptr, i32(payload.len))
}

fn copy_callback_payload(msg voidptr) []u8 {
	return copy_bytes(C.steam_callback_msg_param(msg), int(C.steam_callback_msg_size(msg)))
}

fn copy_bytes(param voidptr, size int) []u8 {
	if size <= 0 || isnil(param) {
		return []u8{}
	}
	mut data := []u8{len: size}
	unsafe { vmemcpy(data.data, param, size) }
	return data
}

fn callback_u16(data []u8, offset int) u16 {
	return unsafe { *(&u16(u64(data.data) + u64(offset))) }
}

fn callback_u32(data []u8, offset int) u32 {
	return unsafe { *(&u32(u64(data.data) + u64(offset))) }
}

fn callback_i64(data []u8, offset int) i64 {
	return unsafe { *(&i64(u64(data.data) + u64(offset))) }
}

fn callback_i32(data []u8, offset int) i32 {
	return unsafe { *(&i32(u64(data.data) + u64(offset))) }
}

fn callback_u64(data []u8, offset int) u64 {
	return unsafe { *(&u64(u64(data.data) + u64(offset))) }
}

fn callback_f32(data []u8, offset int) f32 {
	return unsafe { *(&f32(u64(data.data) + u64(offset))) }
}

fn callback_f64(data []u8, offset int) f64 {
	return unsafe { *(&f64(u64(data.data) + u64(offset))) }
}

fn (callback Callback) html_scroll(id int) ?HTMLScroll {
	if callback.id != id || callback.data.len < 24 {
		return none
	}
	return HTMLScroll{
		browser:        callback_u32(callback.data, 0)
		scroll_max:     callback_u32(callback.data, 4)
		scroll_current: callback_u32(callback.data, 8)
		page_scale:     callback_f32(callback.data, 12)
		visible:        callback.data[16] != 0
		page_size:      callback_u32(callback.data, 20)
	}
}

fn (callback Callback) html_js_dialog(id int) ?HTMLJSDialog {
	if callback.id != id || callback.data.len < 12 {
		return none
	}
	return HTMLJSDialog{
		browser: callback_u32(callback.data, 0)
		message: callback_html_string(callback.data, 4)
	}
}

fn (callback Callback) html_status(id int) ?HTMLStatusText {
	if callback.id != id || callback.data.len < 12 {
		return none
	}
	return HTMLStatusText{
		browser: callback_u32(callback.data, 0)
		message: callback_html_string(callback.data, 4)
	}
}

fn stabilize_callback_payload(callback_id int, data []u8) []u8 {
	if callback_id < callback_html_browser_ready || callback_id > callback_html_browser_restarted {
		return data
	}
	mut out := data.clone()
	match callback_id {
		callback_html_needs_paint {
			if out.len >= 52 {
				wide := callback_u32(out, 12)
				tall := callback_u32(out, 16)
				stabilize_html_bytes(mut out, 4, int(wide * tall * 4))
			}
		}
		callback_html_start_request {
			stabilize_html_string(mut out, 4)
			stabilize_html_string(mut out, 12)
			stabilize_html_string(mut out, 20)
		}
		callback_html_url_changed {
			stabilize_html_string(mut out, 4)
			stabilize_html_string(mut out, 12)
			stabilize_html_string(mut out, 24)
		}
		callback_html_finished_request {
			stabilize_html_string(mut out, 4)
			stabilize_html_string(mut out, 12)
		}
		callback_html_open_link_in_new_tab, callback_html_changed_title, callback_html_js_alert,
		callback_html_js_confirm, callback_html_status_text, callback_html_show_tooltip,
		callback_html_update_tooltip {
			stabilize_html_string(mut out, 4)
		}
		callback_html_link_at_position {
			stabilize_html_string(mut out, 12)
		}
		callback_html_file_open_dialog {
			stabilize_html_string(mut out, 4)
			stabilize_html_string(mut out, 12)
		}
		callback_html_new_window {
			stabilize_html_string(mut out, 4)
		}
		else {}
	}
	return out
}

fn stabilize_html_string(mut data []u8, offset int) {
	if data.len < offset + 8 {
		return
	}
	text := callback_html_string(data, offset)
	stabilize_html_bytes(mut data, offset, text.len + 1)
	if text.len > 0 {
		start := data.len - text.len - 1
		for i, ch in text.bytes() {
			data[start + i] = ch
		}
	}
}

fn stabilize_html_bytes(mut data []u8, offset int, size int) {
	if data.len < offset + 8 || size <= 0 {
		return
	}
	copied := callback_html_bytes(data, offset, size)
	start := data.len
	data << copied
	if copied.len < size {
		data << []u8{len: size - copied.len}
	}
	unsafe {
		*(&u64(u64(data.data) + u64(offset))) = u64(start)
	}
}

fn callback_html_string(data []u8, offset int) string {
	if data.len < offset + 8 {
		return ''
	}
	loc := callback_u64(data, offset)
	if loc == 0 {
		return ''
	}
	if loc < u64(data.len) {
		return callback_string(data, int(loc), data.len - int(loc))
	}
	return unsafe { native_cstring(&char(voidptr(loc))) }
}

fn callback_html_bytes(data []u8, offset int, size int) []u8 {
	if data.len < offset + 8 {
		return []u8{}
	}
	loc := callback_u64(data, offset)
	if loc == 0 {
		return []u8{}
	}
	if loc < u64(data.len) {
		start := int(loc)
		if size <= 0 {
			return callback_string(data, start, data.len - start).bytes()
		}
		end := if start + size < data.len { start + size } else { data.len }
		return data[start..end].clone()
	}
	ptr := voidptr(loc)
	if size <= 0 {
		text := unsafe { native_cstring(&char(ptr)) }
		return text.bytes()
	}
	return copy_bytes(ptr, size)
}

fn callback_string(data []u8, offset int, max int) string {
	mut end := offset
	limit := if data.len < offset + max { data.len } else { offset + max }
	for end < limit && data[end] != 0 {
		end++
	}
	return data[offset..end].clone().bytestr()
}
