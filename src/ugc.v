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

// ugc_query_handle_invalid is the invalid UGC query handle.
pub const ugc_query_handle_invalid = u64(0xffffffffffffffff)
// ugc_update_handle_invalid is the invalid UGC update handle.
pub const ugc_update_handle_invalid = u64(0xffffffffffffffff)
// ugc_published_file_id_invalid is the invalid published file ID.
pub const ugc_published_file_id_invalid = u64(0)
// ugc_results_per_page is the number of UGC query results on one page.
pub const ugc_results_per_page = u32(50)
// ugc_developer_metadata_max is the maximum developer metadata length.
pub const ugc_developer_metadata_max = 10000
// ugc_matching_items matches Workshop items and ready-to-use items.
pub const ugc_matching_items = 0
// ugc_matching_items_mtx matches microtransaction Workshop items.
pub const ugc_matching_items_mtx = 1
// ugc_matching_items_ready_to_use matches ready-to-use Workshop items.
pub const ugc_matching_items_ready_to_use = 2
// ugc_matching_collections matches Workshop collections.
pub const ugc_matching_collections = 3
// ugc_matching_artwork matches Workshop artwork.
pub const ugc_matching_artwork = 4
// ugc_matching_videos matches Workshop videos.
pub const ugc_matching_videos = 5
// ugc_matching_screenshots matches Workshop screenshots.
pub const ugc_matching_screenshots = 6
// ugc_matching_all_guides matches web guides and integrated guides.
pub const ugc_matching_all_guides = 7
// ugc_matching_web_guides matches Steam web guides.
pub const ugc_matching_web_guides = 8
// ugc_matching_integrated_guides matches integrated guides.
pub const ugc_matching_integrated_guides = 9
// ugc_matching_usable_in_game matches ready-to-use items and integrated guides.
pub const ugc_matching_usable_in_game = 10
// ugc_matching_controller_bindings matches controller bindings.
pub const ugc_matching_controller_bindings = 11
// ugc_matching_game_managed_items matches game-managed Workshop items.
pub const ugc_matching_game_managed_items = 12
// ugc_matching_all matches every Workshop item type in a user query.
pub const ugc_matching_all = i32(-1)
// ugc_user_list_published is the user's published Workshop items.
pub const ugc_user_list_published = 0
// ugc_user_list_voted_on is the Workshop items the user voted on.
pub const ugc_user_list_voted_on = 1
// ugc_user_list_voted_up is the Workshop items the user voted up.
pub const ugc_user_list_voted_up = 2
// ugc_user_list_voted_down is the Workshop items the user voted down.
pub const ugc_user_list_voted_down = 3
// ugc_user_list_will_vote_later is the Workshop items marked to vote later.
pub const ugc_user_list_will_vote_later = 4
// ugc_user_list_favorited is the user's favorited Workshop items.
pub const ugc_user_list_favorited = 5
// ugc_user_list_subscribed is the user's subscribed Workshop items.
pub const ugc_user_list_subscribed = 6
// ugc_user_list_used_or_played is the Workshop items the user used or played.
pub const ugc_user_list_used_or_played = 7
// ugc_user_list_followed is the Workshop items the user followed.
pub const ugc_user_list_followed = 8
// ugc_user_list_sort_creation_desc sorts user Workshop items by newest creation.
pub const ugc_user_list_sort_creation_desc = 0
// ugc_user_list_sort_creation_asc sorts user Workshop items by oldest creation.
pub const ugc_user_list_sort_creation_asc = 1
// ugc_user_list_sort_title_asc sorts user Workshop items by title.
pub const ugc_user_list_sort_title_asc = 2
// ugc_user_list_sort_last_updated_desc sorts user Workshop items by last update.
pub const ugc_user_list_sort_last_updated_desc = 3
// ugc_user_list_sort_subscription_desc sorts user Workshop items by subscription date.
pub const ugc_user_list_sort_subscription_desc = 4
// ugc_user_list_sort_vote_score_desc sorts user Workshop items by vote score.
pub const ugc_user_list_sort_vote_score_desc = 5
// ugc_user_list_sort_for_moderation sorts user Workshop items for moderation.
pub const ugc_user_list_sort_for_moderation = 6
// ugc_query_ranked_by_vote ranks Workshop items by vote.
pub const ugc_query_ranked_by_vote = 0
// ugc_query_ranked_by_publication_date ranks Workshop items by publication date.
pub const ugc_query_ranked_by_publication_date = 1
// ugc_query_accepted_for_game ranks accepted Workshop items by acceptance date.
pub const ugc_query_accepted_for_game = 2
// ugc_query_ranked_by_trend ranks Workshop items by trend.
pub const ugc_query_ranked_by_trend = 3
// ugc_query_favorited_by_friends ranks Workshop items favorited by friends.
pub const ugc_query_favorited_by_friends = 4
// ugc_query_created_by_friends ranks Workshop items created by friends.
pub const ugc_query_created_by_friends = 5
// ugc_query_ranked_by_num_times_reported ranks Workshop items by report count.
pub const ugc_query_ranked_by_num_times_reported = 6
// ugc_query_created_by_followed_users ranks Workshop items created by followed users.
pub const ugc_query_created_by_followed_users = 7
// ugc_query_not_yet_rated ranks Workshop items that are not yet rated.
pub const ugc_query_not_yet_rated = 8
// ugc_query_ranked_by_total_votes_asc ranks Workshop items by total votes ascending.
pub const ugc_query_ranked_by_total_votes_asc = 9
// ugc_query_ranked_by_votes_up ranks Workshop items by votes up.
pub const ugc_query_ranked_by_votes_up = 10
// ugc_query_ranked_by_text_search ranks Workshop items by text search.
pub const ugc_query_ranked_by_text_search = 11
// ugc_query_ranked_by_total_unique_subscriptions ranks Workshop items by unique subscriptions.
pub const ugc_query_ranked_by_total_unique_subscriptions = 12
// ugc_query_ranked_by_playtime_trend ranks Workshop items by playtime trend.
pub const ugc_query_ranked_by_playtime_trend = 13
// ugc_query_ranked_by_total_playtime ranks Workshop items by total playtime.
pub const ugc_query_ranked_by_total_playtime = 14
// ugc_query_ranked_by_average_playtime_trend ranks Workshop items by average playtime trend.
pub const ugc_query_ranked_by_average_playtime_trend = 15
// ugc_query_ranked_by_lifetime_average_playtime ranks Workshop items by lifetime average playtime.
pub const ugc_query_ranked_by_lifetime_average_playtime = 16
// ugc_query_ranked_by_playtime_sessions_trend ranks Workshop items by playtime sessions trend.
pub const ugc_query_ranked_by_playtime_sessions_trend = 17
// ugc_query_ranked_by_lifetime_playtime_sessions ranks Workshop items by lifetime playtime sessions.
pub const ugc_query_ranked_by_lifetime_playtime_sessions = 18
// ugc_query_ranked_by_last_updated_date ranks Workshop items by last update date.
pub const ugc_query_ranked_by_last_updated_date = 19
// ugc_query_ranked_by_num_parent_items ranks Workshop items by parent item count.
pub const ugc_query_ranked_by_num_parent_items = 20
// ugc_query_ranked_by_num_parent_collections ranks Workshop items by parent collection count.
pub const ugc_query_ranked_by_num_parent_collections = 21
// ugc_item_update_status_invalid means the UGC update handle is invalid.
pub const ugc_item_update_status_invalid = 0
// ugc_item_update_status_preparing_config means the UGC update is preparing configuration.
pub const ugc_item_update_status_preparing_config = 1
// ugc_item_update_status_preparing_content means the UGC update is preparing content.
pub const ugc_item_update_status_preparing_content = 2
// ugc_item_update_status_uploading_content means the UGC update is uploading content.
pub const ugc_item_update_status_uploading_content = 3
// ugc_item_update_status_uploading_preview means the UGC update is uploading a preview.
pub const ugc_item_update_status_uploading_preview = 4
// ugc_item_update_status_committing means the UGC update is committing changes.
pub const ugc_item_update_status_committing = 5
// ugc_item_state_none means the Workshop item is not tracked on this client.
pub const ugc_item_state_none = u32(0)
// ugc_item_state_subscribed means the current user is subscribed to the Workshop item.
pub const ugc_item_state_subscribed = u32(1)
// ugc_item_state_legacy means the Workshop item was created with Remote Storage.
pub const ugc_item_state_legacy = u32(2)
// ugc_item_state_installed means the Workshop item is installed.
pub const ugc_item_state_installed = u32(4)
// ugc_item_state_needs_update means the Workshop item needs an update.
pub const ugc_item_state_needs_update = u32(8)
// ugc_item_state_downloading means the Workshop item is downloading.
pub const ugc_item_state_downloading = u32(16)
// ugc_item_state_download_pending means a Workshop item download is pending.
pub const ugc_item_state_download_pending = u32(32)
// ugc_item_state_disabled_locally means the Workshop item is disabled locally.
pub const ugc_item_state_disabled_locally = u32(64)
// ugc_item_statistic_subscriptions is the Workshop item subscription count.
pub const ugc_item_statistic_subscriptions = 0
// ugc_item_statistic_favorites is the Workshop item favorite count.
pub const ugc_item_statistic_favorites = 1
// ugc_item_statistic_followers is the Workshop item follower count.
pub const ugc_item_statistic_followers = 2
// ugc_item_statistic_unique_subscriptions is the unique Workshop item subscription count.
pub const ugc_item_statistic_unique_subscriptions = 3
// ugc_item_statistic_unique_favorites is the unique Workshop item favorite count.
pub const ugc_item_statistic_unique_favorites = 4
// ugc_item_statistic_unique_followers is the unique Workshop item follower count.
pub const ugc_item_statistic_unique_followers = 5
// ugc_item_statistic_unique_website_views is the unique Workshop item website view count.
pub const ugc_item_statistic_unique_website_views = 6
// ugc_item_statistic_report_score is the Workshop item report score.
pub const ugc_item_statistic_report_score = 7
// ugc_item_statistic_seconds_played is the Workshop item playtime in seconds.
pub const ugc_item_statistic_seconds_played = 8
// ugc_item_statistic_playtime_sessions is the Workshop item playtime session count.
pub const ugc_item_statistic_playtime_sessions = 9
// ugc_item_statistic_comments is the Workshop item comment count.
pub const ugc_item_statistic_comments = 10
// ugc_item_statistic_seconds_played_during_period is the Workshop item playtime in the requested period.
pub const ugc_item_statistic_seconds_played_during_period = 11
// ugc_item_statistic_playtime_sessions_during_period is the Workshop item sessions in the requested period.
pub const ugc_item_statistic_playtime_sessions_during_period = 12
// ugc_item_preview_image is a standard Workshop preview image.
pub const ugc_item_preview_image = 0
// ugc_item_preview_youtube is a YouTube Workshop preview.
pub const ugc_item_preview_youtube = 1
// ugc_item_preview_sketchfab is a Sketchfab Workshop preview.
pub const ugc_item_preview_sketchfab = 2
// ugc_item_preview_environment_horizontal_cross is a horizontal cross environment map preview.
pub const ugc_item_preview_environment_horizontal_cross = 3
// ugc_item_preview_environment_lat_long is a lat-long environment map preview.
pub const ugc_item_preview_environment_lat_long = 4
// ugc_item_preview_clip is a Workshop clip preview.
pub const ugc_item_preview_clip = 5
// ugc_content_descriptor_nudity is the nudity or sexual content descriptor.
pub const ugc_content_descriptor_nudity = 1
// ugc_content_descriptor_violence is the frequent violence or gore descriptor.
pub const ugc_content_descriptor_violence = 2
// ugc_content_descriptor_adult_only is the adult-only sexual content descriptor.
pub const ugc_content_descriptor_adult_only = 3
// ugc_content_descriptor_gratuitous_sexual is the gratuitous sexual content descriptor.
pub const ugc_content_descriptor_gratuitous_sexual = 4
// ugc_content_descriptor_any_mature is the any mature content descriptor.
pub const ugc_content_descriptor_any_mature = 5
// ugc_visibility_public makes a Workshop item public.
pub const ugc_visibility_public = 0
// ugc_visibility_friends_only makes a Workshop item visible to friends.
pub const ugc_visibility_friends_only = 1
// ugc_visibility_private makes a Workshop item private.
pub const ugc_visibility_private = 2
// ugc_visibility_unlisted makes a Workshop item unlisted.
pub const ugc_visibility_unlisted = 3
// ugc_file_type_community is a normal Workshop item.
pub const ugc_file_type_community = 0
// ugc_file_type_microtransaction is a microtransaction Workshop item.
pub const ugc_file_type_microtransaction = 1
// ugc_file_type_collection is a Workshop collection.
pub const ugc_file_type_collection = 2
// ugc_file_type_art is Workshop artwork.
pub const ugc_file_type_art = 3
// ugc_file_type_video is a Workshop video.
pub const ugc_file_type_video = 4
// ugc_file_type_screenshot is a Workshop screenshot.
pub const ugc_file_type_screenshot = 5
// ugc_file_type_game is a Greenlight game entry.
pub const ugc_file_type_game = 6
// ugc_file_type_software is a Greenlight software entry.
pub const ugc_file_type_software = 7
// ugc_file_type_concept is a Greenlight concept.
pub const ugc_file_type_concept = 8
// ugc_file_type_web_guide is a Steam web guide.
pub const ugc_file_type_web_guide = 9
// ugc_file_type_integrated_guide is an integrated guide.
pub const ugc_file_type_integrated_guide = 10
// ugc_file_type_merch is Workshop merchandise.
pub const ugc_file_type_merch = 11
// ugc_file_type_controller_binding is a Steam Controller binding.
pub const ugc_file_type_controller_binding = 12
// ugc_file_type_game_managed_item is a game-managed Workshop item.
pub const ugc_file_type_game_managed_item = 15

// UGCDetails is the published details of one Workshop item.
pub struct UGCDetails {
pub:
	published_file_id   u64
	result              i32
	file_type           i32
	creator_app_id      u32
	consumer_app_id     u32
	title               string
	description         string
	owner               u64
	time_created        u32
	time_updated        u32
	time_added          u32
	visibility          i32
	banned              bool
	accepted_for_use    bool
	tags_truncated      bool
	tags                string
	file_handle         u64
	preview_file_handle u64
	file_name           string
	file_size           i32
	preview_file_size   i32
	url                 string
	votes_up            u32
	votes_down          u32
	score               f32
	num_children        u32
	total_files_size    u64
}

// UGCInstallInfo is the local install path and size of a Workshop item.
pub struct UGCInstallInfo {
pub:
	size_on_disk u64
	folder       string
	timestamp    u32
}

// UGCDownloadInfo is the download progress of a Workshop item.
pub struct UGCDownloadInfo {
pub:
	bytes_downloaded u64
	bytes_total      u64
}

// UGCUpdateProgress is the upload progress of a Workshop item update.
pub struct UGCUpdateProgress {
pub:
	status          i32
	bytes_processed u64
	bytes_total     u64
}

// UGCAdditionalPreview is one extra preview of a Workshop item.
pub struct UGCAdditionalPreview {
pub:
	url_or_video_id    string
	original_file_name string
	preview_type       i32
}

// UGCKeyValueTag is one key-value tag of a Workshop item.
pub struct UGCKeyValueTag {
pub:
	key   string
	value string
}

// UGCGameVersion is a supported game branch range of a Workshop item.
pub struct UGCGameVersion {
pub:
	branch_min string
	branch_max string
}

const ugc_details_size = 9772
const ugc_title_len = 129
const ugc_description_len = 8000
const ugc_tags_len = 1025
const ugc_filename_len = 260
const ugc_url_len = 256
const ugc_folder_len = 1024
const ugc_tag_len = 256
const ugc_key_len = 256
const ugc_branch_len = 256
const ugc_content_descriptor_max = 32

type SteamAPISteamUGCFn = fn () voidptr
type SteamAPIISteamUGCCreateQueryUserUGCRequestFn = fn (voidptr, u32, i32, i32, i32, u32, u32, u32) u64
type SteamAPIISteamUGCCreateQueryAllUGCRequestPageFn = fn (voidptr, i32, i32, u32, u32, u32) u64
type SteamAPIISteamUGCCreateQueryAllUGCRequestCursorFn = fn (voidptr, i32, i32, u32, u32, &char) u64
type SteamAPIISteamUGCCreateQueryUGCDetailsRequestFn = fn (voidptr, &u64, u32) u64
type SteamAPIISteamUGCSendQueryUGCRequestFn = fn (voidptr, u64) u64
type SteamAPIISteamUGCGetQueryUGCResultFn = fn (voidptr, u64, u32, voidptr) bool
type SteamAPIISteamUGCGetQueryUGCNumTagsFn = fn (voidptr, u64, u32) u32
type SteamAPIISteamUGCGetQueryUGCTagFn = fn (voidptr, u64, u32, u32, &char, u32) bool
type SteamAPIISteamUGCGetQueryUGCPreviewURLFn = fn (voidptr, u64, u32, &char, u32) bool
type SteamAPIISteamUGCGetQueryUGCChildrenFn = fn (voidptr, u64, u32, &u64, u32) bool
type SteamAPIISteamUGCGetQueryUGCStatisticFn = fn (voidptr, u64, u32, i32, &u64) bool
type SteamAPIISteamUGCGetQueryUGCNumAdditionalPreviewsFn = fn (voidptr, u64, u32) u32
type SteamAPIISteamUGCGetQueryUGCAdditionalPreviewFn = fn (voidptr, u64, u32, u32, &char, u32, &char, u32, &i32) bool
type SteamAPIISteamUGCGetQueryUGCNumKeyValueTagsFn = fn (voidptr, u64, u32) u32
type SteamAPIISteamUGCGetQueryUGCKeyValueTagFn = fn (voidptr, u64, u32, u32, &char, u32, &char, u32) bool
type SteamAPIISteamUGCGetQueryFirstUGCKeyValueTagFn = fn (voidptr, u64, u32, &char, &char, u32) bool
type SteamAPIISteamUGCGetNumSupportedGameVersionsFn = fn (voidptr, u64, u32) u32
type SteamAPIISteamUGCGetSupportedGameVersionDataFn = fn (voidptr, u64, u32, u32, &char, &char, u32) bool
type SteamAPIISteamUGCGetQueryUGCContentDescriptorsFn = fn (voidptr, u64, u32, &i32, u32) u32
type SteamAPIISteamUGCReleaseQueryUGCRequestFn = fn (voidptr, u64) bool
type SteamAPIISteamUGCAddRequiredTagFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamUGCAddRequiredTagGroupFn = fn (voidptr, u64, voidptr) bool
type SteamAPIISteamUGCSetReturnOnlyIDsFn = fn (voidptr, u64, bool) bool
type SteamAPIISteamUGCSetReturnPlaytimeStatsFn = fn (voidptr, u64, u32) bool
type SteamAPIISteamUGCSetLanguageFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamUGCSetAllowCachedResponseFn = fn (voidptr, u64, u32) bool
type SteamAPIISteamUGCSetRankedByTrendDaysFn = fn (voidptr, u64, u32) bool
type SteamAPIISteamUGCSetTimeCreatedDateRangeFn = fn (voidptr, u64, u32, u32) bool
type SteamAPIISteamUGCAddRequiredKeyValueTagFn = fn (voidptr, u64, &char, &char) bool
type SteamAPIISteamUGCRequestUGCDetailsFn = fn (voidptr, u64, u32) u64
type SteamAPIISteamUGCCreateItemFn = fn (voidptr, u32, i32) u64
type SteamAPIISteamUGCStartItemUpdateFn = fn (voidptr, u32, u64) u64
type SteamAPIISteamUGCSetItemTitleFn = fn (voidptr, u64, &char) bool
type SteamAPIISteamUGCSetItemVisibilityFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamUGCSetItemTagsFn = fn (voidptr, u64, voidptr, bool) bool
type SteamAPIISteamUGCAddItemKeyValueTagFn = fn (voidptr, u64, &char, &char) bool
type SteamAPIISteamUGCAddItemPreviewFileFn = fn (voidptr, u64, &char, i32) bool
type SteamAPIISteamUGCUpdateItemPreviewFileFn = fn (voidptr, u64, u32, &char) bool
type SteamAPIISteamUGCRemoveItemPreviewFn = fn (voidptr, u64, u32) bool
type SteamAPIISteamUGCAddContentDescriptorFn = fn (voidptr, u64, i32) bool
type SteamAPIISteamUGCSetRequiredGameVersionsFn = fn (voidptr, u64, &char, &char) bool
type SteamAPIISteamUGCSubmitItemUpdateFn = fn (voidptr, u64, &char) u64
type SteamAPIISteamUGCGetItemUpdateProgressFn = fn (voidptr, u64, &u64, &u64) i32
type SteamAPIISteamUGCSetUserItemVoteFn = fn (voidptr, u64, bool) u64
type SteamAPIISteamUGCGetUserItemVoteFn = fn (voidptr, u64) u64
type SteamAPIISteamUGCAddItemToFavoritesFn = fn (voidptr, u32, u64) u64
type SteamAPIISteamUGCSubscribeItemFn = fn (voidptr, u64) u64
type SteamAPIISteamUGCGetNumSubscribedItemsFn = fn (voidptr, bool) u32
type SteamAPIISteamUGCGetSubscribedItemsFn = fn (voidptr, &u64, u32, bool) u32
type SteamAPIISteamUGCGetItemStateFn = fn (voidptr, u64) u32
type SteamAPIISteamUGCGetItemInstallInfoFn = fn (voidptr, u64, &u64, &char, u32, &u32) bool
type SteamAPIISteamUGCGetItemDownloadInfoFn = fn (voidptr, u64, &u64, &u64) bool
type SteamAPIISteamUGCDownloadItemFn = fn (voidptr, u64, bool) bool
type SteamAPIISteamUGCBInitWorkshopForGameServerFn = fn (voidptr, u32, &char) bool
type SteamAPIISteamUGCSuspendDownloadsFn = fn (voidptr, bool)
type SteamAPIISteamUGCStartPlaytimeTrackingFn = fn (voidptr, &u64, u32) u64
type SteamAPIISteamUGCStopPlaytimeTrackingForAllItemsFn = fn (voidptr) u64
type SteamAPIISteamUGCAddDependencyFn = fn (voidptr, u64, u64) u64
type SteamAPIISteamUGCAddAppDependencyFn = fn (voidptr, u64, u32) u64
type SteamAPIISteamUGCGetAppDependenciesFn = fn (voidptr, u64) u64
type SteamAPIISteamUGCDeleteItemFn = fn (voidptr, u64) u64
type SteamAPIISteamUGCShowWorkshopEULAFn = fn (voidptr) bool
type SteamAPIISteamUGCGetWorkshopEULAStatusFn = fn (voidptr) u64
type SteamAPIISteamUGCGetUserContentDescriptorPreferencesFn = fn (voidptr, &i32, u32) u32
type SteamAPIISteamUGCSetItemsDisabledLocallyFn = fn (voidptr, &u64, u32, bool) bool
type SteamAPIISteamUGCSetSubscriptionsLoadOrderFn = fn (voidptr, &u64, u32) bool
type SteamAPIISteamUGCMarkDownloadedItemAsUnusedFn = fn (voidptr, u64) bool
type SteamAPIISteamUGCGetNumDownloadedItemsFn = fn (voidptr) u32
type SteamAPIISteamUGCGetDownloadedItemsFn = fn (voidptr, &u64, u32) u32

// create_ugc_user_query creates a Workshop query for one user's items.
pub fn create_ugc_user_query(account_id u32, list_type i32, matching_type i32, sort_order i32, creator_app_id u32, consumer_app_id u32, page u32) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCCreateQueryUserUGCRequestFn(bridge.sym('SteamAPI_ISteamUGC_CreateQueryUserUGCRequest')!)
	return ugc_query_handle(func(ugc, account_id, list_type, matching_type, sort_order, creator_app_id,
		consumer_app_id, page))
}

// create_ugc_all_query_page creates a Workshop query for all matching items on a page.
pub fn create_ugc_all_query_page(query_type i32, matching_type i32, creator_app_id u32, consumer_app_id u32, page u32) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCCreateQueryAllUGCRequestPageFn(bridge.sym('SteamAPI_ISteamUGC_CreateQueryAllUGCRequestPage')!)
	return ugc_query_handle(func(ugc, query_type, matching_type, creator_app_id, consumer_app_id,
		page))
}

// create_ugc_all_query creates a Workshop query for all matching items from a cursor.
pub fn create_ugc_all_query(query_type i32, matching_type i32, creator_app_id u32, consumer_app_id u32, cursor string) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCCreateQueryAllUGCRequestCursorFn(bridge.sym('SteamAPI_ISteamUGC_CreateQueryAllUGCRequestCursor')!)
	cursor_ptr := if cursor == '' { &char(unsafe { nil }) } else { cursor.str }
	return ugc_query_handle(func(ugc, query_type, matching_type, creator_app_id, consumer_app_id,
		cursor_ptr))
}

// create_ugc_details_query creates a Workshop query for the given published file IDs.
pub fn create_ugc_details_query(published_file_ids []u64) !u64 {
	if published_file_ids.len == 0 {
		return error('Steam UGC details query needs at least one published file ID')
	}
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCCreateQueryUGCDetailsRequestFn(bridge.sym('SteamAPI_ISteamUGC_CreateQueryUGCDetailsRequest')!)
	return ugc_query_handle(func(ugc, &u64(published_file_ids.data), u32(published_file_ids.len)))
}

// send_ugc_query sends a Workshop query to Steam.
pub fn send_ugc_query(handle u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSendQueryUGCRequestFn(bridge.sym('SteamAPI_ISteamUGC_SendQueryUGCRequest')!)
	return ugc_async_call(func(ugc, handle), 'Steam UGC query could not be sent')
}

// get_ugc_query_result returns the details of one Workshop query result.
pub fn get_ugc_query_result(handle u64, index u32) !UGCDetails {
	ugc := steam_ugc()!
	mut raw := []u8{len: ugc_details_size}
	func := SteamAPIISteamUGCGetQueryUGCResultFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCResult')!)
	if !func(ugc, handle, index, raw.data) {
		return error('Steam UGC query result is unavailable')
	}
	return parse_ugc_details(raw, 0)
}

// get_ugc_query_tag_count returns the number of tags on a Workshop query result.
pub fn get_ugc_query_tag_count(handle u64, index u32) !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetQueryUGCNumTagsFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCNumTags')!)
	return func(ugc, handle, index)
}

// get_ugc_query_tag returns one tag of a Workshop query result.
pub fn get_ugc_query_tag(handle u64, index u32, tag_index u32) !string {
	return ugc_query_indexed_string('SteamAPI_ISteamUGC_GetQueryUGCTag', handle, index, tag_index,
		ugc_tag_len, 'Steam UGC query tag is unavailable')
}

// get_ugc_query_tag_display_name returns the display name of one Workshop query tag.
pub fn get_ugc_query_tag_display_name(handle u64, index u32, tag_index u32) !string {
	return ugc_query_indexed_string('SteamAPI_ISteamUGC_GetQueryUGCTagDisplayName', handle,
		index, tag_index, ugc_tag_len, 'Steam UGC query tag display name is unavailable')
}

// get_ugc_query_preview_url returns the preview URL of a Workshop query result.
pub fn get_ugc_query_preview_url(handle u64, index u32) !string {
	return ugc_query_string('SteamAPI_ISteamUGC_GetQueryUGCPreviewURL', handle, index, ugc_url_len,
		'Steam UGC query preview URL is unavailable')
}

// get_ugc_query_metadata returns the developer metadata of a Workshop query result.
pub fn get_ugc_query_metadata(handle u64, index u32) !string {
	return ugc_query_string('SteamAPI_ISteamUGC_GetQueryUGCMetadata', handle, index, ugc_developer_metadata_max,
		'Steam UGC query metadata is unavailable')
}

// get_ugc_query_children returns the child published file IDs of a Workshop query result.
pub fn get_ugc_query_children(handle u64, index u32) ![]u64 {
	details := get_ugc_query_result(handle, index)!
	if details.num_children == 0 {
		return []u64{}
	}
	ugc := steam_ugc()!
	mut ids := []u64{len: int(details.num_children)}
	func := SteamAPIISteamUGCGetQueryUGCChildrenFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCChildren')!)
	if !func(ugc, handle, index, &u64(ids.data), details.num_children) {
		return error('Steam UGC query children are unavailable')
	}
	return ids
}

// get_ugc_query_statistic returns one statistic of a Workshop query result.
pub fn get_ugc_query_statistic(handle u64, index u32, statistic i32) !u64 {
	ugc := steam_ugc()!
	mut value := u64(0)
	func := SteamAPIISteamUGCGetQueryUGCStatisticFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCStatistic')!)
	if !func(ugc, handle, index, statistic, &value) {
		return error('Steam UGC query statistic is unavailable')
	}
	return value
}

// get_ugc_query_additional_preview_count returns the number of extra previews on a Workshop query result.
pub fn get_ugc_query_additional_preview_count(handle u64, index u32) !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetQueryUGCNumAdditionalPreviewsFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCNumAdditionalPreviews')!)
	return func(ugc, handle, index)
}

// get_ugc_query_additional_preview returns one extra preview of a Workshop query result.
pub fn get_ugc_query_additional_preview(handle u64, index u32, preview_index u32) !UGCAdditionalPreview {
	ugc := steam_ugc()!
	mut url := []u8{len: ugc_url_len}
	mut file_name := []u8{len: ugc_filename_len}
	mut preview_type := i32(0)
	func := SteamAPIISteamUGCGetQueryUGCAdditionalPreviewFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCAdditionalPreview')!)
	if !func(ugc, handle, index, preview_index, &char(url.data), u32(url.len), &char(file_name.data),
		u32(file_name.len), &preview_type) {
		return error('Steam UGC query additional preview is unavailable')
	}
	return UGCAdditionalPreview{
		url_or_video_id:    native_cstring(&char(url.data))
		original_file_name: native_cstring(&char(file_name.data))
		preview_type:       preview_type
	}
}

// get_ugc_query_key_value_tag_count returns the number of key-value tags on a Workshop query result.
pub fn get_ugc_query_key_value_tag_count(handle u64, index u32) !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetQueryUGCNumKeyValueTagsFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCNumKeyValueTags')!)
	return func(ugc, handle, index)
}

// get_ugc_query_key_value_tag returns one key-value tag of a Workshop query result.
pub fn get_ugc_query_key_value_tag(handle u64, index u32, tag_index u32) !UGCKeyValueTag {
	ugc := steam_ugc()!
	mut key := []u8{len: ugc_key_len}
	mut value := []u8{len: ugc_key_len}
	func := SteamAPIISteamUGCGetQueryUGCKeyValueTagFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCKeyValueTag')!)
	if !func(ugc, handle, index, tag_index, &char(key.data), u32(key.len), &char(value.data),
		u32(value.len)) {
		return error('Steam UGC query key-value tag is unavailable')
	}
	return UGCKeyValueTag{
		key:   native_cstring(&char(key.data))
		value: native_cstring(&char(value.data))
	}
}

// get_ugc_query_first_key_value_tag returns the first value for a key on a Workshop query result.
pub fn get_ugc_query_first_key_value_tag(handle u64, index u32, key string) !string {
	ugc := steam_ugc()!
	mut value := []u8{len: ugc_key_len}
	func := SteamAPIISteamUGCGetQueryFirstUGCKeyValueTagFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryFirstUGCKeyValueTag')!)
	if !func(ugc, handle, index, key.str, &char(value.data), u32(value.len)) {
		return error('Steam UGC query key-value tag is unavailable')
	}
	return native_cstring(&char(value.data))
}

// get_ugc_query_game_version_count returns the number of supported game versions on a Workshop query result.
pub fn get_ugc_query_game_version_count(handle u64, index u32) !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetNumSupportedGameVersionsFn(bridge.sym('SteamAPI_ISteamUGC_GetNumSupportedGameVersions')!)
	return func(ugc, handle, index)
}

// get_ugc_query_game_version returns one supported game version range of a Workshop query result.
pub fn get_ugc_query_game_version(handle u64, index u32, version_index u32) !UGCGameVersion {
	ugc := steam_ugc()!
	mut branch_min := []u8{len: ugc_branch_len}
	mut branch_max := []u8{len: ugc_branch_len}
	func := SteamAPIISteamUGCGetSupportedGameVersionDataFn(bridge.sym('SteamAPI_ISteamUGC_GetSupportedGameVersionData')!)
	if !func(ugc, handle, index, version_index, &char(branch_min.data), &char(branch_max.data),
		u32(branch_min.len)) {
		return error('Steam UGC query game version is unavailable')
	}
	return UGCGameVersion{
		branch_min: native_cstring(&char(branch_min.data))
		branch_max: native_cstring(&char(branch_max.data))
	}
}

// get_ugc_query_content_descriptors returns the content descriptors of a Workshop query result.
pub fn get_ugc_query_content_descriptors(handle u64, index u32) ![]i32 {
	ugc := steam_ugc()!
	mut descriptors := []i32{len: ugc_content_descriptor_max}
	func := SteamAPIISteamUGCGetQueryUGCContentDescriptorsFn(bridge.sym('SteamAPI_ISteamUGC_GetQueryUGCContentDescriptors')!)
	count := func(ugc, handle, index, &i32(descriptors.data), u32(descriptors.len))
	return descriptors[..int(count)].clone()
}

// release_ugc_query frees a Workshop query handle.
pub fn release_ugc_query(handle u64) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCReleaseQueryUGCRequestFn(bridge.sym('SteamAPI_ISteamUGC_ReleaseQueryUGCRequest')!)
	return func(ugc, handle)
}

// add_ugc_required_tag requires a tag on a Workshop query.
pub fn add_ugc_required_tag(handle u64, tag string) !bool {
	return ugc_query_tag_option('SteamAPI_ISteamUGC_AddRequiredTag', handle, tag)
}

// add_ugc_required_tag_group requires any tag from a group on a Workshop query.
pub fn add_ugc_required_tag_group(handle u64, tags []string) !bool {
	ugc := steam_ugc()!
	ptrs, array := pack_ugc_string_array(tags)
	func := SteamAPIISteamUGCAddRequiredTagGroupFn(bridge.sym('SteamAPI_ISteamUGC_AddRequiredTagGroup')!)
	ok := func(ugc, handle, array.data)
	_ = ptrs
	return ok
}

// add_ugc_excluded_tag excludes a tag from a Workshop query.
pub fn add_ugc_excluded_tag(handle u64, tag string) !bool {
	return ugc_query_tag_option('SteamAPI_ISteamUGC_AddExcludedTag', handle, tag)
}

// set_ugc_return_only_ids asks a Workshop query to return only published file IDs.
pub fn set_ugc_return_only_ids(handle u64, only_ids bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnOnlyIDs', handle, only_ids)
}

// set_ugc_return_key_value_tags asks a Workshop query to return key-value tags.
pub fn set_ugc_return_key_value_tags(handle u64, return_tags bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnKeyValueTags', handle, return_tags)
}

// set_ugc_return_long_description asks a Workshop query to return long descriptions.
pub fn set_ugc_return_long_description(handle u64, return_long bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnLongDescription', handle, return_long)
}

// set_ugc_return_metadata asks a Workshop query to return developer metadata.
pub fn set_ugc_return_metadata(handle u64, return_metadata bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnMetadata', handle, return_metadata)
}

// set_ugc_return_children asks a Workshop query to return child item IDs.
pub fn set_ugc_return_children(handle u64, return_children bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnChildren', handle, return_children)
}

// set_ugc_return_additional_previews asks a Workshop query to return extra previews.
pub fn set_ugc_return_additional_previews(handle u64, return_previews bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnAdditionalPreviews', handle,
		return_previews)
}

// set_ugc_return_total_only asks a Workshop query to return only the total match count.
pub fn set_ugc_return_total_only(handle u64, total_only bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetReturnTotalOnly', handle, total_only)
}

// set_ugc_return_playtime_stats asks a Workshop query to return playtime stats for the given day count.
pub fn set_ugc_return_playtime_stats(handle u64, days u32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetReturnPlaytimeStatsFn(bridge.sym('SteamAPI_ISteamUGC_SetReturnPlaytimeStats')!)
	return func(ugc, handle, days)
}

// set_ugc_language sets the language of a Workshop query.
pub fn set_ugc_language(handle u64, language string) !bool {
	return ugc_query_tag_option('SteamAPI_ISteamUGC_SetLanguage', handle, language)
}

// set_ugc_allow_cached_response allows a Workshop query to return a cached response up to the given age.
pub fn set_ugc_allow_cached_response(handle u64, max_age_seconds u32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetAllowCachedResponseFn(bridge.sym('SteamAPI_ISteamUGC_SetAllowCachedResponse')!)
	return func(ugc, handle, max_age_seconds)
}

// set_ugc_admin_query marks a Workshop query as an admin query that can return hidden items.
pub fn set_ugc_admin_query(handle u64, admin bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetAdminQuery', handle, admin)
}

// set_ugc_cloud_file_name_filter filters a user Workshop query by cloud file name.
pub fn set_ugc_cloud_file_name_filter(handle u64, file_name string) !bool {
	return ugc_query_tag_option('SteamAPI_ISteamUGC_SetCloudFileNameFilter', handle, file_name)
}

// set_ugc_match_any_tag makes a Workshop query match any required tag.
pub fn set_ugc_match_any_tag(handle u64, match_any bool) !bool {
	return ugc_query_bool_option('SteamAPI_ISteamUGC_SetMatchAnyTag', handle, match_any)
}

// set_ugc_search_text sets the search text of a Workshop query.
pub fn set_ugc_search_text(handle u64, text string) !bool {
	return ugc_query_tag_option('SteamAPI_ISteamUGC_SetSearchText', handle, text)
}

// set_ugc_ranked_by_trend_days sets the trend window of a Workshop query.
pub fn set_ugc_ranked_by_trend_days(handle u64, days u32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetRankedByTrendDaysFn(bridge.sym('SteamAPI_ISteamUGC_SetRankedByTrendDays')!)
	return func(ugc, handle, days)
}

// set_ugc_time_created_range filters a Workshop query by creation time.
pub fn set_ugc_time_created_range(handle u64, start u32, end u32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetTimeCreatedDateRangeFn(bridge.sym('SteamAPI_ISteamUGC_SetTimeCreatedDateRange')!)
	return func(ugc, handle, start, end)
}

// set_ugc_time_updated_range filters a Workshop query by update time.
pub fn set_ugc_time_updated_range(handle u64, start u32, end u32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetTimeCreatedDateRangeFn(bridge.sym('SteamAPI_ISteamUGC_SetTimeUpdatedDateRange')!)
	return func(ugc, handle, start, end)
}

// add_ugc_required_key_value_tag requires a key-value tag on a Workshop query.
pub fn add_ugc_required_key_value_tag(handle u64, key string, value string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddRequiredKeyValueTagFn(bridge.sym('SteamAPI_ISteamUGC_AddRequiredKeyValueTag')!)
	return func(ugc, handle, key.str, value.str)
}

// request_ugc_details requests details for one published Workshop file.
pub fn request_ugc_details(published_file_id u64, max_age_seconds u32) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCRequestUGCDetailsFn(bridge.sym('SteamAPI_ISteamUGC_RequestUGCDetails')!)
	return ugc_async_call(func(ugc, published_file_id, max_age_seconds), 'Steam UGC details request failed')
}

// create_ugc_item creates a Workshop item for the given app.
pub fn create_ugc_item(consumer_app_id u32, file_type i32) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCCreateItemFn(bridge.sym('SteamAPI_ISteamUGC_CreateItem')!)
	return ugc_async_call(func(ugc, consumer_app_id, file_type), 'Steam UGC item could not be created')
}

// start_ugc_item_update starts an update of a Workshop item.
pub fn start_ugc_item_update(consumer_app_id u32, published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCStartItemUpdateFn(bridge.sym('SteamAPI_ISteamUGC_StartItemUpdate')!)
	handle := func(ugc, consumer_app_id, published_file_id)
	if handle == ugc_update_handle_invalid {
		return error('Steam UGC item update could not be started')
	}
	return handle
}

// set_ugc_item_title sets the title of a Workshop item update.
pub fn set_ugc_item_title(handle u64, title string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_SetItemTitle', handle, title)
}

// set_ugc_item_description sets the description of a Workshop item update.
pub fn set_ugc_item_description(handle u64, description string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_SetItemDescription', handle, description)
}

// set_ugc_item_update_language sets the language of a Workshop item update.
pub fn set_ugc_item_update_language(handle u64, language string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_SetItemUpdateLanguage', handle, language)
}

// set_ugc_item_metadata sets the developer metadata of a Workshop item update.
pub fn set_ugc_item_metadata(handle u64, metadata string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_SetItemMetadata', handle, metadata)
}

// set_ugc_item_visibility sets the visibility of a Workshop item update.
pub fn set_ugc_item_visibility(handle u64, visibility i32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetItemVisibilityFn(bridge.sym('SteamAPI_ISteamUGC_SetItemVisibility')!)
	return func(ugc, handle, visibility)
}

// set_ugc_item_tags sets the tags of a Workshop item update.
pub fn set_ugc_item_tags(handle u64, tags []string, allow_admin_tags bool) !bool {
	ugc := steam_ugc()!
	ptrs, array := pack_ugc_string_array(tags)
	func := SteamAPIISteamUGCSetItemTagsFn(bridge.sym('SteamAPI_ISteamUGC_SetItemTags')!)
	ok := func(ugc, handle, array.data, allow_admin_tags)
	_ = ptrs
	return ok
}

// set_ugc_item_content sets the content folder of a Workshop item update.
pub fn set_ugc_item_content(handle u64, folder string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_SetItemContent', handle, folder)
}

// set_ugc_item_preview sets the preview image of a Workshop item update.
pub fn set_ugc_item_preview(handle u64, preview_file string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_SetItemPreview', handle, preview_file)
}

// set_ugc_allow_legacy_upload allows a legacy single-file upload for a Workshop item update.
pub fn set_ugc_allow_legacy_upload(handle u64, allow bool) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetReturnOnlyIDsFn(bridge.sym('SteamAPI_ISteamUGC_SetAllowLegacyUpload')!)
	return func(ugc, handle, allow)
}

// remove_all_ugc_item_key_value_tags removes every key-value tag from a Workshop item update.
pub fn remove_all_ugc_item_key_value_tags(handle u64) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCReleaseQueryUGCRequestFn(bridge.sym('SteamAPI_ISteamUGC_RemoveAllItemKeyValueTags')!)
	return func(ugc, handle)
}

// remove_ugc_item_key_value_tags removes key-value tags with the given key from a Workshop item update.
pub fn remove_ugc_item_key_value_tags(handle u64, key string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_RemoveItemKeyValueTags', handle, key)
}

// add_ugc_item_key_value_tag adds a key-value tag to a Workshop item update.
pub fn add_ugc_item_key_value_tag(handle u64, key string, value string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddItemKeyValueTagFn(bridge.sym('SteamAPI_ISteamUGC_AddItemKeyValueTag')!)
	return func(ugc, handle, key.str, value.str)
}

// add_ugc_item_preview_file adds a preview file to a Workshop item update.
pub fn add_ugc_item_preview_file(handle u64, preview_file string, preview_type i32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddItemPreviewFileFn(bridge.sym('SteamAPI_ISteamUGC_AddItemPreviewFile')!)
	return func(ugc, handle, preview_file.str, preview_type)
}

// add_ugc_item_preview_video adds a preview video to a Workshop item update.
pub fn add_ugc_item_preview_video(handle u64, video_id string) !bool {
	return ugc_update_string('SteamAPI_ISteamUGC_AddItemPreviewVideo', handle, video_id)
}

// update_ugc_item_preview_file replaces a preview file on a Workshop item update.
pub fn update_ugc_item_preview_file(handle u64, index u32, preview_file string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCUpdateItemPreviewFileFn(bridge.sym('SteamAPI_ISteamUGC_UpdateItemPreviewFile')!)
	return func(ugc, handle, index, preview_file.str)
}

// update_ugc_item_preview_video replaces a preview video on a Workshop item update.
pub fn update_ugc_item_preview_video(handle u64, index u32, video_id string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCUpdateItemPreviewFileFn(bridge.sym('SteamAPI_ISteamUGC_UpdateItemPreviewVideo')!)
	return func(ugc, handle, index, video_id.str)
}

// remove_ugc_item_preview removes a preview from a Workshop item update.
pub fn remove_ugc_item_preview(handle u64, index u32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCRemoveItemPreviewFn(bridge.sym('SteamAPI_ISteamUGC_RemoveItemPreview')!)
	return func(ugc, handle, index)
}

// add_ugc_content_descriptor adds a content descriptor to a Workshop item update.
pub fn add_ugc_content_descriptor(handle u64, descriptor i32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddContentDescriptorFn(bridge.sym('SteamAPI_ISteamUGC_AddContentDescriptor')!)
	return func(ugc, handle, descriptor)
}

// remove_ugc_content_descriptor removes a content descriptor from a Workshop item update.
pub fn remove_ugc_content_descriptor(handle u64, descriptor i32) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddContentDescriptorFn(bridge.sym('SteamAPI_ISteamUGC_RemoveContentDescriptor')!)
	return func(ugc, handle, descriptor)
}

// set_ugc_required_game_versions sets the supported game branch range of a Workshop item update.
pub fn set_ugc_required_game_versions(handle u64, branch_min string, branch_max string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetRequiredGameVersionsFn(bridge.sym('SteamAPI_ISteamUGC_SetRequiredGameVersions')!)
	return func(ugc, handle, branch_min.str, branch_max.str)
}

// submit_ugc_item_update submits a Workshop item update.
pub fn submit_ugc_item_update(handle u64, change_note string) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSubmitItemUpdateFn(bridge.sym('SteamAPI_ISteamUGC_SubmitItemUpdate')!)
	return ugc_async_call(func(ugc, handle, change_note.str), 'Steam UGC item update could not be submitted')
}

// get_ugc_item_update_progress returns the upload progress of a Workshop item update.
pub fn get_ugc_item_update_progress(handle u64) !UGCUpdateProgress {
	ugc := steam_ugc()!
	mut processed := u64(0)
	mut total := u64(0)
	func := SteamAPIISteamUGCGetItemUpdateProgressFn(bridge.sym('SteamAPI_ISteamUGC_GetItemUpdateProgress')!)
	status := func(ugc, handle, &processed, &total)
	return UGCUpdateProgress{
		status:          status
		bytes_processed: processed
		bytes_total:     total
	}
}

// set_ugc_item_vote votes on a Workshop item.
pub fn set_ugc_item_vote(published_file_id u64, vote_up bool) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetUserItemVoteFn(bridge.sym('SteamAPI_ISteamUGC_SetUserItemVote')!)
	return ugc_async_call(func(ugc, published_file_id, vote_up), 'Steam UGC item vote failed')
}

// get_ugc_item_vote requests the current user's vote on a Workshop item.
pub fn get_ugc_item_vote(published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetUserItemVoteFn(bridge.sym('SteamAPI_ISteamUGC_GetUserItemVote')!)
	return ugc_async_call(func(ugc, published_file_id), 'Steam UGC item vote is unavailable')
}

// add_ugc_item_to_favorites adds a Workshop item to the user's favorites.
pub fn add_ugc_item_to_favorites(app_id u32, published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddItemToFavoritesFn(bridge.sym('SteamAPI_ISteamUGC_AddItemToFavorites')!)
	return ugc_async_call(func(ugc, app_id, published_file_id), 'Steam UGC favorite could not be added')
}

// remove_ugc_item_from_favorites removes a Workshop item from the user's favorites.
pub fn remove_ugc_item_from_favorites(app_id u32, published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddItemToFavoritesFn(bridge.sym('SteamAPI_ISteamUGC_RemoveItemFromFavorites')!)
	return ugc_async_call(func(ugc, app_id, published_file_id), 'Steam UGC favorite could not be removed')
}

// subscribe_ugc_item subscribes to a Workshop item.
pub fn subscribe_ugc_item(published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSubscribeItemFn(bridge.sym('SteamAPI_ISteamUGC_SubscribeItem')!)
	return ugc_async_call(func(ugc, published_file_id), 'Steam UGC item could not be subscribed')
}

// unsubscribe_ugc_item unsubscribes from a Workshop item.
pub fn unsubscribe_ugc_item(published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSubscribeItemFn(bridge.sym('SteamAPI_ISteamUGC_UnsubscribeItem')!)
	return ugc_async_call(func(ugc, published_file_id), 'Steam UGC item could not be unsubscribed')
}

// get_subscribed_ugc_item_count returns the number of subscribed Workshop items.
pub fn get_subscribed_ugc_item_count(include_disabled bool) !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetNumSubscribedItemsFn(bridge.sym('SteamAPI_ISteamUGC_GetNumSubscribedItems')!)
	return func(ugc, include_disabled)
}

// get_subscribed_ugc_items returns the published file IDs of subscribed Workshop items.
pub fn get_subscribed_ugc_items(include_disabled bool) ![]u64 {
	count := get_subscribed_ugc_item_count(include_disabled)!
	if count == 0 {
		return []u64{}
	}
	ugc := steam_ugc()!
	mut ids := []u64{len: int(count)}
	func := SteamAPIISteamUGCGetSubscribedItemsFn(bridge.sym('SteamAPI_ISteamUGC_GetSubscribedItems')!)
	written := func(ugc, &u64(ids.data), count, include_disabled)
	return ids[..int(written)].clone()
}

// get_ugc_item_state returns the local state flags of a Workshop item.
pub fn get_ugc_item_state(published_file_id u64) !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetItemStateFn(bridge.sym('SteamAPI_ISteamUGC_GetItemState')!)
	return func(ugc, published_file_id)
}

// get_ugc_item_install_info returns the local install path of a Workshop item.
pub fn get_ugc_item_install_info(published_file_id u64) !UGCInstallInfo {
	ugc := steam_ugc()!
	mut size := u64(0)
	mut folder := []u8{len: ugc_folder_len}
	mut timestamp := u32(0)
	func := SteamAPIISteamUGCGetItemInstallInfoFn(bridge.sym('SteamAPI_ISteamUGC_GetItemInstallInfo')!)
	if !func(ugc, published_file_id, &size, &char(folder.data), u32(folder.len), &timestamp) {
		return error('Steam UGC item install info is unavailable')
	}
	return UGCInstallInfo{
		size_on_disk: size
		folder:       native_cstring(&char(folder.data))
		timestamp:    timestamp
	}
}

// get_ugc_item_download_info returns the download progress of a Workshop item.
pub fn get_ugc_item_download_info(published_file_id u64) !UGCDownloadInfo {
	ugc := steam_ugc()!
	mut downloaded := u64(0)
	mut total := u64(0)
	func := SteamAPIISteamUGCGetItemDownloadInfoFn(bridge.sym('SteamAPI_ISteamUGC_GetItemDownloadInfo')!)
	if !func(ugc, published_file_id, &downloaded, &total) {
		return error('Steam UGC item download info is unavailable')
	}
	return UGCDownloadInfo{
		bytes_downloaded: downloaded
		bytes_total:      total
	}
}

// download_ugc_item starts a Workshop item download.
pub fn download_ugc_item(published_file_id u64, high_priority bool) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCDownloadItemFn(bridge.sym('SteamAPI_ISteamUGC_DownloadItem')!)
	return func(ugc, published_file_id, high_priority)
}

// init_ugc_workshop_for_game_server sets the Workshop folder for a game server.
pub fn init_ugc_workshop_for_game_server(depot_id u32, folder string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCBInitWorkshopForGameServerFn(bridge.sym('SteamAPI_ISteamUGC_BInitWorkshopForGameServer')!)
	return func(ugc, depot_id, folder.str)
}

// suspend_ugc_downloads suspends or resumes Workshop downloads.
pub fn suspend_ugc_downloads(suspend bool) ! {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSuspendDownloadsFn(bridge.sym('SteamAPI_ISteamUGC_SuspendDownloads')!)
	func(ugc, suspend)
}

// start_ugc_playtime_tracking starts playtime tracking for Workshop items.
pub fn start_ugc_playtime_tracking(published_file_ids []u64) !u64 {
	return ugc_playtime_tracking('SteamAPI_ISteamUGC_StartPlaytimeTracking', published_file_ids,
		'Steam UGC playtime tracking could not be started')
}

// stop_ugc_playtime_tracking stops playtime tracking for Workshop items.
pub fn stop_ugc_playtime_tracking(published_file_ids []u64) !u64 {
	return ugc_playtime_tracking('SteamAPI_ISteamUGC_StopPlaytimeTracking', published_file_ids,
		'Steam UGC playtime tracking could not be stopped')
}

// stop_ugc_playtime_tracking_for_all_items stops playtime tracking for every Workshop item.
pub fn stop_ugc_playtime_tracking_for_all_items() !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCStopPlaytimeTrackingForAllItemsFn(bridge.sym('SteamAPI_ISteamUGC_StopPlaytimeTrackingForAllItems')!)
	return ugc_async_call(func(ugc), 'Steam UGC playtime tracking could not be stopped')
}

// add_ugc_dependency adds a child dependency to a Workshop item.
pub fn add_ugc_dependency(parent_id u64, child_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddDependencyFn(bridge.sym('SteamAPI_ISteamUGC_AddDependency')!)
	return ugc_async_call(func(ugc, parent_id, child_id), 'Steam UGC dependency could not be added')
}

// remove_ugc_dependency removes a child dependency from a Workshop item.
pub fn remove_ugc_dependency(parent_id u64, child_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddDependencyFn(bridge.sym('SteamAPI_ISteamUGC_RemoveDependency')!)
	return ugc_async_call(func(ugc, parent_id, child_id), 'Steam UGC dependency could not be removed')
}

// add_ugc_app_dependency adds an app dependency to a Workshop item.
pub fn add_ugc_app_dependency(published_file_id u64, app_id u32) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddAppDependencyFn(bridge.sym('SteamAPI_ISteamUGC_AddAppDependency')!)
	return ugc_async_call(func(ugc, published_file_id, app_id), 'Steam UGC app dependency could not be added')
}

// remove_ugc_app_dependency removes an app dependency from a Workshop item.
pub fn remove_ugc_app_dependency(published_file_id u64, app_id u32) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddAppDependencyFn(bridge.sym('SteamAPI_ISteamUGC_RemoveAppDependency')!)
	return ugc_async_call(func(ugc, published_file_id, app_id), 'Steam UGC app dependency could not be removed')
}

// get_ugc_app_dependencies requests the app dependencies of a Workshop item.
pub fn get_ugc_app_dependencies(published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetAppDependenciesFn(bridge.sym('SteamAPI_ISteamUGC_GetAppDependencies')!)
	return ugc_async_call(func(ugc, published_file_id), 'Steam UGC app dependencies are unavailable')
}

// delete_ugc_item deletes a Workshop item.
pub fn delete_ugc_item(published_file_id u64) !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCDeleteItemFn(bridge.sym('SteamAPI_ISteamUGC_DeleteItem')!)
	return ugc_async_call(func(ugc, published_file_id), 'Steam UGC item could not be deleted')
}

// show_workshop_eula shows the Workshop EULA overlay.
pub fn show_workshop_eula() !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCShowWorkshopEULAFn(bridge.sym('SteamAPI_ISteamUGC_ShowWorkshopEULA')!)
	return func(ugc)
}

// get_workshop_eula_status requests the Workshop EULA acceptance status.
pub fn get_workshop_eula_status() !u64 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetWorkshopEULAStatusFn(bridge.sym('SteamAPI_ISteamUGC_GetWorkshopEULAStatus')!)
	return ugc_async_call(func(ugc), 'Steam Workshop EULA status is unavailable')
}

// get_ugc_user_content_descriptor_preferences returns the user's Workshop content descriptor preferences.
pub fn get_ugc_user_content_descriptor_preferences() ![]i32 {
	ugc := steam_ugc()!
	mut descriptors := []i32{len: ugc_content_descriptor_max}
	func := SteamAPIISteamUGCGetUserContentDescriptorPreferencesFn(bridge.sym('SteamAPI_ISteamUGC_GetUserContentDescriptorPreferences')!)
	count := func(ugc, &i32(descriptors.data), u32(descriptors.len))
	return descriptors[..int(count)].clone()
}

// set_ugc_items_disabled_locally enables or disables Workshop items locally.
pub fn set_ugc_items_disabled_locally(published_file_ids []u64, disabled bool) !bool {
	if published_file_ids.len == 0 {
		return error('Steam UGC local disable needs at least one published file ID')
	}
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetItemsDisabledLocallyFn(bridge.sym('SteamAPI_ISteamUGC_SetItemsDisabledLocally')!)
	return func(ugc, &u64(published_file_ids.data), u32(published_file_ids.len), disabled)
}

// set_ugc_subscriptions_load_order sets the local load order of subscribed Workshop items.
pub fn set_ugc_subscriptions_load_order(published_file_ids []u64) !bool {
	if published_file_ids.len == 0 {
		return error('Steam UGC load order needs at least one published file ID')
	}
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetSubscriptionsLoadOrderFn(bridge.sym('SteamAPI_ISteamUGC_SetSubscriptionsLoadOrder')!)
	return func(ugc, &u64(published_file_ids.data), u32(published_file_ids.len))
}

// mark_downloaded_ugc_item_unused marks a downloaded Workshop item as unused.
pub fn mark_downloaded_ugc_item_unused(published_file_id u64) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCMarkDownloadedItemAsUnusedFn(bridge.sym('SteamAPI_ISteamUGC_MarkDownloadedItemAsUnused')!)
	return func(ugc, published_file_id)
}

// get_downloaded_ugc_item_count returns the number of locally downloaded Workshop items.
pub fn get_downloaded_ugc_item_count() !u32 {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCGetNumDownloadedItemsFn(bridge.sym('SteamAPI_ISteamUGC_GetNumDownloadedItems')!)
	return func(ugc)
}

// get_downloaded_ugc_items returns the published file IDs of locally downloaded Workshop items.
pub fn get_downloaded_ugc_items() ![]u64 {
	count := get_downloaded_ugc_item_count()!
	if count == 0 {
		return []u64{}
	}
	ugc := steam_ugc()!
	mut ids := []u64{len: int(count)}
	func := SteamAPIISteamUGCGetDownloadedItemsFn(bridge.sym('SteamAPI_ISteamUGC_GetDownloadedItems')!)
	written := func(ugc, &u64(ids.data), count)
	return ids[..int(written)].clone()
}

fn steam_ugc() !voidptr {
	func := SteamAPISteamUGCFn(bridge.sym('SteamAPI_SteamUGC_v021')!)
	ugc := func()
	if isnil(ugc) {
		return error('Steam is not initialized')
	}
	return ugc
}

fn ugc_query_handle(handle u64) !u64 {
	if handle == ugc_query_handle_invalid {
		return error('Steam UGC query could not be created')
	}
	return handle
}

fn ugc_async_call(call u64, message string) !u64 {
	if call == 0 {
		return error(message)
	}
	return call
}

fn ugc_query_string(symbol string, handle u64, index u32, size int, message string) !string {
	ugc := steam_ugc()!
	mut buffer := []u8{len: size}
	func := SteamAPIISteamUGCGetQueryUGCPreviewURLFn(bridge.sym(symbol)!)
	if !func(ugc, handle, index, &char(buffer.data), u32(buffer.len)) {
		return error(message)
	}
	return native_cstring(&char(buffer.data))
}

fn ugc_query_indexed_string(symbol string, handle u64, index u32, tag_index u32, size int, message string) !string {
	ugc := steam_ugc()!
	mut buffer := []u8{len: size}
	func := SteamAPIISteamUGCGetQueryUGCTagFn(bridge.sym(symbol)!)
	if !func(ugc, handle, index, tag_index, &char(buffer.data), u32(buffer.len)) {
		return error(message)
	}
	return native_cstring(&char(buffer.data))
}

fn ugc_query_tag_option(symbol string, handle u64, value string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCAddRequiredTagFn(bridge.sym(symbol)!)
	return func(ugc, handle, value.str)
}

fn ugc_query_bool_option(symbol string, handle u64, value bool) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetReturnOnlyIDsFn(bridge.sym(symbol)!)
	return func(ugc, handle, value)
}

fn ugc_update_string(symbol string, handle u64, value string) !bool {
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCSetItemTitleFn(bridge.sym(symbol)!)
	return func(ugc, handle, value.str)
}

fn ugc_playtime_tracking(symbol string, published_file_ids []u64, message string) !u64 {
	if published_file_ids.len == 0 {
		return error('Steam UGC playtime tracking needs at least one published file ID')
	}
	ugc := steam_ugc()!
	func := SteamAPIISteamUGCStartPlaytimeTrackingFn(bridge.sym(symbol)!)
	return ugc_async_call(func(ugc, &u64(published_file_ids.data), u32(published_file_ids.len)),
		message)
}

fn pack_ugc_string_array(strings []string) ([]voidptr, []u8) {
	mut ptrs := []voidptr{cap: strings.len}
	for value in strings {
		ptrs << voidptr(value.str)
	}
	mut raw := []u8{len: ugc_string_array_size()}
	unsafe {
		if ptrs.len > 0 {
			*(&voidptr(raw.data)) = ptrs.data
		}
		*(&i32(u64(raw.data) + 8)) = i32(strings.len)
	}
	return ptrs, raw
}

fn ugc_string_array_size() int {
	$if windows {
		return 16
	} $else {
		return 12
	}
}

fn parse_ugc_details(data []u8, offset int) UGCDetails {
	return UGCDetails{
		published_file_id:   callback_u64(data, offset)
		result:              callback_i32(data, offset + 8)
		file_type:           callback_i32(data, offset + 12)
		creator_app_id:      callback_u32(data, offset + 16)
		consumer_app_id:     callback_u32(data, offset + 20)
		title:               callback_string(data, offset + 24, ugc_title_len)
		description:         callback_string(data, offset + 153, ugc_description_len)
		owner:               callback_u64(data, offset + 8156)
		time_created:        callback_u32(data, offset + 8164)
		time_updated:        callback_u32(data, offset + 8168)
		time_added:          callback_u32(data, offset + 8172)
		visibility:          callback_i32(data, offset + 8176)
		banned:              data[offset + 8180] != 0
		accepted_for_use:    data[offset + 8181] != 0
		tags_truncated:      data[offset + 8182] != 0
		tags:                callback_string(data, offset + 8183, ugc_tags_len)
		file_handle:         callback_u64(data, offset + 9208)
		preview_file_handle: callback_u64(data, offset + 9216)
		file_name:           callback_string(data, offset + 9224, ugc_filename_len)
		file_size:           callback_i32(data, offset + 9484)
		preview_file_size:   callback_i32(data, offset + 9488)
		url:                 callback_string(data, offset + 9492, ugc_url_len)
		votes_up:            callback_u32(data, offset + 9748)
		votes_down:          callback_u32(data, offset + 9752)
		score:               callback_f32(data, offset + 9756)
		num_children:        callback_u32(data, offset + 9760)
		total_files_size:    callback_u64(data, offset + 9764)
	}
}
