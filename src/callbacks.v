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
// callback_persona_state_change is issued when a user's persona data changes.
pub const callback_persona_state_change = 304
// callback_api_call_completed is issued when an async Steam API call finishes.
pub const callback_api_call_completed = 703
// callback_steam_shutdown is issued when Steam wants the game to shut down.
pub const callback_steam_shutdown = 704
// callback_user_stats_received is issued when current user stats are ready.
pub const callback_user_stats_received = 1101
// callback_user_stats_stored is issued when stats and achievements are stored.
pub const callback_user_stats_stored = 1102
// callback_user_achievement_stored is issued when an achievement is stored.
pub const callback_user_achievement_stored = 1103
// callback_lobby_enter is issued when the local user enters a lobby.
pub const callback_lobby_enter = 504
// callback_lobby_data_update is issued when lobby metadata changes.
pub const callback_lobby_data_update = 505
// callback_lobby_chat_update is issued when lobby membership changes.
pub const callback_lobby_chat_update = 506
// callback_lobby_chat_msg is issued when a lobby chat message arrives.
pub const callback_lobby_chat_msg = 507
// callback_lobby_match_list is issued when a lobby list request completes.
pub const callback_lobby_match_list = 510
// callback_lobby_created is issued when a create lobby request completes.
pub const callback_lobby_created = 513
// callback_leaderboard_find_result is issued when a leaderboard find request completes.
pub const callback_leaderboard_find_result = 1104
// callback_leaderboard_scores_downloaded is issued when leaderboard rows are ready.
pub const callback_leaderboard_scores_downloaded = 1105
// callback_leaderboard_score_uploaded is issued when a leaderboard score upload completes.
pub const callback_leaderboard_score_uploaded = 1106
// callback_game_overlay_activated is issued when the Steam overlay opens or closes.
pub const callback_game_overlay_activated = 331
// callback_avatar_image_loaded is issued when a requested avatar image is ready.
pub const callback_avatar_image_loaded = 334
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
// callback_validate_auth_ticket_response is issued when an auth session ticket is validated.
pub const callback_validate_auth_ticket_response = 143
// callback_encrypted_app_ticket_response is issued when an encrypted app ticket request completes.
pub const callback_encrypted_app_ticket_response = 154
// callback_get_auth_session_ticket_response is issued when a session auth ticket is ready.
pub const callback_get_auth_session_ticket_response = 163
// callback_get_ticket_for_web_api_response is issued when a web API auth ticket is ready.
pub const callback_get_ticket_for_web_api_response = 168
// callback_screenshot_ready is issued when a screenshot is added to the library.
pub const callback_screenshot_ready = 2301
// callback_screenshot_requested is issued when the user requests a screenshot and the game hooked it.
pub const callback_screenshot_requested = 2302
// callback_http_request_completed is issued when an HTTP request finishes.
pub const callback_http_request_completed = 2101
// callback_http_request_headers_received is issued when HTTP response headers arrive.
pub const callback_http_request_headers_received = 2102
// callback_http_request_data_received is issued when a streaming HTTP response chunk arrives.
pub const callback_http_request_data_received = 2103
// callback_ip_country is issued when the client IP country changes.
pub const callback_ip_country = 701
// callback_low_battery_power is issued when remaining battery time is low.
pub const callback_low_battery_power = 702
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
// callback_input_device_connected is issued when a Steam Input device connects.
pub const callback_input_device_connected = 2801
// callback_input_device_disconnected is issued when a Steam Input device disconnects.
pub const callback_input_device_disconnected = 2802
// callback_input_configuration_loaded is issued when a Steam Input configuration is loaded.
pub const callback_input_configuration_loaded = 2803
// callback_input_gamepad_slot_change is issued when a Steam Input gamepad slot changes.
pub const callback_input_gamepad_slot_change = 2804
// callback_music_playback_status_changed is issued when Steam music playback status changes.
pub const callback_music_playback_status_changed = 4001
// callback_music_volume_changed is issued when Steam music volume changes.
pub const callback_music_volume_changed = 4002
// callback_broadcast_upload_start is issued when a Steam broadcast upload starts.
pub const callback_broadcast_upload_start = 4604
// callback_broadcast_upload_stop is issued when a Steam broadcast upload stops.
pub const callback_broadcast_upload_stop = 4605
// callback_video_url_result is issued when a video streaming URL request completes.
pub const callback_video_url_result = 4611
// callback_opf_settings_result is issued when an OPF settings request completes.
pub const callback_opf_settings_result = 4624
// callback_parental_settings_changed is issued when Steam parental settings change.
pub const callback_parental_settings_changed = 5001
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
// callback_remote_play_session_connected is issued when a Remote Play session connects.
pub const callback_remote_play_session_connected = 5701
// callback_remote_play_session_disconnected is issued when a Remote Play session disconnects.
pub const callback_remote_play_session_disconnected = 5702
// callback_remote_play_together_guest_invite is issued when a Remote Play Together guest invite is created.
pub const callback_remote_play_together_guest_invite = 5703
// callback_remote_play_session_avatar_loaded is issued when a Remote Play session avatar is ready.
pub const callback_remote_play_session_avatar_loaded = 5704
// callback_timeline_game_phase_recording_exists is issued when a game phase recording query completes.
pub const callback_timeline_game_phase_recording_exists = 6001
// callback_timeline_event_recording_exists is issued when a timeline event recording query completes.
pub const callback_timeline_event_recording_exists = 6002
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
// callback_net_connection_status_changed is issued when a networking connection changes state.
pub const callback_net_connection_status_changed = 1221
// callback_net_authentication_status is issued when networking authentication status changes.
pub const callback_net_authentication_status = 1222
// callback_net_fake_ip_result is issued when a FakeIP allocation request completes.
pub const callback_net_fake_ip_result = 1223
// callback_networking_messages_session_request is issued when a remote host wants a messages session.
pub const callback_networking_messages_session_request = 1251
// callback_networking_messages_session_failed is issued when a messages session fails.
pub const callback_networking_messages_session_failed = 1252
// callback_networking_relay_network_status is issued when Steam Datagram Relay status changes.
pub const callback_networking_relay_network_status = 1281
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

// Callback is a Steamworks event delivered by run_callbacks.
pub struct Callback {
pub:
	user i32
	id   int
	data []u8
}

// PersonaStateChange is the typed payload of callback_persona_state_change.
pub struct PersonaStateChange {
pub:
	steam_id     u64
	change_flags i32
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

// LobbyMatchList is the typed payload of callback_lobby_match_list.
pub struct LobbyMatchList {
pub:
	matching u32
}

// LobbyCreated is the typed payload of callback_lobby_created.
pub struct LobbyCreated {
pub:
	result   i32
	lobby_id u64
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

// LobbyChatMsg is the typed payload of callback_lobby_chat_msg.
pub struct LobbyChatMsg {
pub:
	lobby_id   u64
	steam_id   u64
	entry_type u8
	chat_id    u32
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

// GameOverlayActivated is the typed payload of callback_game_overlay_activated.
pub struct GameOverlayActivated {
pub:
	active         bool
	user_initiated bool
	app_id         u32
	overlay_pid    u32
}

// AvatarImageLoaded is the typed payload of callback_avatar_image_loaded.
pub struct AvatarImageLoaded {
pub:
	steam_id u64
	image    i32
	width    i32
	height   i32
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

// ValidateAuthTicketResponse is the typed payload of callback_validate_auth_ticket_response.
pub struct ValidateAuthTicketResponse {
pub:
	steam_id       u64
	response       i32
	owner_steam_id u64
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

// GetTicketForWebApiResponse is the typed payload of callback_get_ticket_for_web_api_response.
pub struct GetTicketForWebApiResponse {
pub:
	ticket u32
	result i32
	data   []u8
}

// ScreenshotReady is the typed payload of callback_screenshot_ready.
pub struct ScreenshotReady {
pub:
	handle u32
	result i32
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

// LowBatteryPower is the typed payload of callback_low_battery_power.
pub struct LowBatteryPower {
pub:
	minutes_left u8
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

// MusicVolumeChanged is the typed payload of callback_music_volume_changed.
pub struct MusicVolumeChanged {
pub:
	volume f32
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

// lobby_match_list parses a LobbyMatchList_t payload.
pub fn (callback Callback) lobby_match_list() ?LobbyMatchList {
	if callback.id != callback_lobby_match_list || callback.data.len < 4 {
		return none
	}
	return LobbyMatchList{
		matching: callback_u32(callback.data, 0)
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

// parental_settings_changed reports a SteamParentalSettingsChanged_t payload.
pub fn (callback Callback) parental_settings_changed() bool {
	return callback.id == callback_parental_settings_changed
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

// net_fake_ip_result parses a SteamNetworkingFakeIPResult_t payload.
pub fn (callback Callback) net_fake_ip_result() ?NetworkingFakeIPResult {
	if callback.id != callback_net_fake_ip_result || callback.data.len < 160 {
		return none
	}
	return parse_networking_fake_ip_result(callback.data)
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
	func := SteamAPIManualDispatchInitFn(bridge.sym('SteamAPI_ManualDispatch_Init')!)
	func()
	C.steam_callback_queue_clear()
}

fn stop_manual_dispatch() {
	C.steam_callback_queue_clear()
}

fn dispatch_callbacks() {
	pipe_fn := SteamAPIGetHSteamPipeFn(bridge.sym('SteamAPI_GetHSteamPipe') or { return })
	pipe := pipe_fn()
	if pipe == 0 {
		return
	}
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
