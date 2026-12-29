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

fn test_ugc_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := create_ugc_user_query(0, ugc_user_list_subscribed, ugc_matching_items, ugc_user_list_sort_creation_desc,
		480, 480, 1) {
		assert false, 'create_ugc_user_query should fail before initialize'
	}
	if _ := create_ugc_all_query_page(ugc_query_ranked_by_vote, ugc_matching_items, 480, 480, 1) {
		assert false, 'create_ugc_all_query_page should fail before initialize'
	}
	if _ := create_ugc_all_query(ugc_query_ranked_by_vote, ugc_matching_items, 480, 480, '*') {
		assert false, 'create_ugc_all_query should fail before initialize'
	}
	if _ := create_ugc_details_query([u64(1)]) {
		assert false, 'create_ugc_details_query should fail before initialize'
	}
	if _ := send_ugc_query(0) {
		assert false, 'send_ugc_query should fail before initialize'
	}
	if _ := get_ugc_query_result(0, 0) {
		assert false, 'get_ugc_query_result should fail before initialize'
	}
	if _ := get_ugc_query_tag_count(0, 0) {
		assert false, 'get_ugc_query_tag_count should fail before initialize'
	}
	if _ := get_ugc_query_tag(0, 0, 0) {
		assert false, 'get_ugc_query_tag should fail before initialize'
	}
	if _ := get_ugc_query_tag_display_name(0, 0, 0) {
		assert false, 'get_ugc_query_tag_display_name should fail before initialize'
	}
	if _ := get_ugc_query_preview_url(0, 0) {
		assert false, 'get_ugc_query_preview_url should fail before initialize'
	}
	if _ := get_ugc_query_metadata(0, 0) {
		assert false, 'get_ugc_query_metadata should fail before initialize'
	}
	if _ := get_ugc_query_children(0, 0) {
		assert false, 'get_ugc_query_children should fail before initialize'
	}
	if _ := get_ugc_query_statistic(0, 0, ugc_item_statistic_subscriptions) {
		assert false, 'get_ugc_query_statistic should fail before initialize'
	}
	if _ := get_ugc_query_additional_preview_count(0, 0) {
		assert false, 'get_ugc_query_additional_preview_count should fail before initialize'
	}
	if _ := get_ugc_query_additional_preview(0, 0, 0) {
		assert false, 'get_ugc_query_additional_preview should fail before initialize'
	}
	if _ := get_ugc_query_key_value_tag_count(0, 0) {
		assert false, 'get_ugc_query_key_value_tag_count should fail before initialize'
	}
	if _ := get_ugc_query_key_value_tag(0, 0, 0) {
		assert false, 'get_ugc_query_key_value_tag should fail before initialize'
	}
	if _ := get_ugc_query_first_key_value_tag(0, 0, 'key') {
		assert false, 'get_ugc_query_first_key_value_tag should fail before initialize'
	}
	if _ := get_ugc_query_game_version_count(0, 0) {
		assert false, 'get_ugc_query_game_version_count should fail before initialize'
	}
	if _ := get_ugc_query_game_version(0, 0, 0) {
		assert false, 'get_ugc_query_game_version should fail before initialize'
	}
	if _ := get_ugc_query_content_descriptors(0, 0) {
		assert false, 'get_ugc_query_content_descriptors should fail before initialize'
	}
	if _ := release_ugc_query(0) {
		assert false, 'release_ugc_query should fail before initialize'
	}
	if _ := add_ugc_required_tag(0, 'tag') {
		assert false, 'add_ugc_required_tag should fail before initialize'
	}
	if _ := add_ugc_required_tag_group(0, ['tag']) {
		assert false, 'add_ugc_required_tag_group should fail before initialize'
	}
	if _ := add_ugc_excluded_tag(0, 'tag') {
		assert false, 'add_ugc_excluded_tag should fail before initialize'
	}
	if _ := set_ugc_return_only_ids(0, true) {
		assert false, 'set_ugc_return_only_ids should fail before initialize'
	}
	if _ := set_ugc_return_key_value_tags(0, true) {
		assert false, 'set_ugc_return_key_value_tags should fail before initialize'
	}
	if _ := set_ugc_return_long_description(0, true) {
		assert false, 'set_ugc_return_long_description should fail before initialize'
	}
	if _ := set_ugc_return_metadata(0, true) {
		assert false, 'set_ugc_return_metadata should fail before initialize'
	}
	if _ := set_ugc_return_children(0, true) {
		assert false, 'set_ugc_return_children should fail before initialize'
	}
	if _ := set_ugc_return_additional_previews(0, true) {
		assert false, 'set_ugc_return_additional_previews should fail before initialize'
	}
	if _ := set_ugc_return_total_only(0, true) {
		assert false, 'set_ugc_return_total_only should fail before initialize'
	}
	if _ := set_ugc_return_playtime_stats(0, 7) {
		assert false, 'set_ugc_return_playtime_stats should fail before initialize'
	}
	if _ := set_ugc_language(0, 'english') {
		assert false, 'set_ugc_language should fail before initialize'
	}
	if _ := set_ugc_allow_cached_response(0, 60) {
		assert false, 'set_ugc_allow_cached_response should fail before initialize'
	}
	if _ := set_ugc_admin_query(0, true) {
		assert false, 'set_ugc_admin_query should fail before initialize'
	}
	if _ := set_ugc_cloud_file_name_filter(0, 'file') {
		assert false, 'set_ugc_cloud_file_name_filter should fail before initialize'
	}
	if _ := set_ugc_match_any_tag(0, true) {
		assert false, 'set_ugc_match_any_tag should fail before initialize'
	}
	if _ := set_ugc_search_text(0, 'text') {
		assert false, 'set_ugc_search_text should fail before initialize'
	}
	if _ := set_ugc_ranked_by_trend_days(0, 7) {
		assert false, 'set_ugc_ranked_by_trend_days should fail before initialize'
	}
	if _ := set_ugc_time_created_range(0, 1, 2) {
		assert false, 'set_ugc_time_created_range should fail before initialize'
	}
	if _ := set_ugc_time_updated_range(0, 1, 2) {
		assert false, 'set_ugc_time_updated_range should fail before initialize'
	}
	if _ := add_ugc_required_key_value_tag(0, 'key', 'value') {
		assert false, 'add_ugc_required_key_value_tag should fail before initialize'
	}
	if _ := request_ugc_details(1, 0) {
		assert false, 'request_ugc_details should fail before initialize'
	}
	if _ := create_ugc_item(480, ugc_file_type_community) {
		assert false, 'create_ugc_item should fail before initialize'
	}
	if _ := start_ugc_item_update(480, 1) {
		assert false, 'start_ugc_item_update should fail before initialize'
	}
	if _ := set_ugc_item_title(0, 'title') {
		assert false, 'set_ugc_item_title should fail before initialize'
	}
	if _ := set_ugc_item_description(0, 'desc') {
		assert false, 'set_ugc_item_description should fail before initialize'
	}
	if _ := set_ugc_item_update_language(0, 'english') {
		assert false, 'set_ugc_item_update_language should fail before initialize'
	}
	if _ := set_ugc_item_metadata(0, 'meta') {
		assert false, 'set_ugc_item_metadata should fail before initialize'
	}
	if _ := set_ugc_item_visibility(0, ugc_visibility_private) {
		assert false, 'set_ugc_item_visibility should fail before initialize'
	}
	if _ := set_ugc_item_tags(0, ['tag'], false) {
		assert false, 'set_ugc_item_tags should fail before initialize'
	}
	if _ := set_ugc_item_content(0, 'folder') {
		assert false, 'set_ugc_item_content should fail before initialize'
	}
	if _ := set_ugc_item_preview(0, 'preview.jpg') {
		assert false, 'set_ugc_item_preview should fail before initialize'
	}
	if _ := set_ugc_allow_legacy_upload(0, true) {
		assert false, 'set_ugc_allow_legacy_upload should fail before initialize'
	}
	if _ := remove_all_ugc_item_key_value_tags(0) {
		assert false, 'remove_all_ugc_item_key_value_tags should fail before initialize'
	}
	if _ := remove_ugc_item_key_value_tags(0, 'key') {
		assert false, 'remove_ugc_item_key_value_tags should fail before initialize'
	}
	if _ := add_ugc_item_key_value_tag(0, 'key', 'value') {
		assert false, 'add_ugc_item_key_value_tag should fail before initialize'
	}
	if _ := add_ugc_item_preview_file(0, 'preview.jpg', ugc_item_preview_image) {
		assert false, 'add_ugc_item_preview_file should fail before initialize'
	}
	if _ := add_ugc_item_preview_video(0, 'video') {
		assert false, 'add_ugc_item_preview_video should fail before initialize'
	}
	if _ := update_ugc_item_preview_file(0, 0, 'preview.jpg') {
		assert false, 'update_ugc_item_preview_file should fail before initialize'
	}
	if _ := update_ugc_item_preview_video(0, 0, 'video') {
		assert false, 'update_ugc_item_preview_video should fail before initialize'
	}
	if _ := remove_ugc_item_preview(0, 0) {
		assert false, 'remove_ugc_item_preview should fail before initialize'
	}
	if _ := add_ugc_content_descriptor(0, ugc_content_descriptor_violence) {
		assert false, 'add_ugc_content_descriptor should fail before initialize'
	}
	if _ := remove_ugc_content_descriptor(0, ugc_content_descriptor_violence) {
		assert false, 'remove_ugc_content_descriptor should fail before initialize'
	}
	if _ := set_ugc_required_game_versions(0, '', '') {
		assert false, 'set_ugc_required_game_versions should fail before initialize'
	}
	if _ := submit_ugc_item_update(0, 'note') {
		assert false, 'submit_ugc_item_update should fail before initialize'
	}
	if _ := get_ugc_item_update_progress(0) {
		assert false, 'get_ugc_item_update_progress should fail before initialize'
	}
	if _ := set_ugc_item_vote(1, true) {
		assert false, 'set_ugc_item_vote should fail before initialize'
	}
	if _ := get_ugc_item_vote(1) {
		assert false, 'get_ugc_item_vote should fail before initialize'
	}
	if _ := add_ugc_item_to_favorites(480, 1) {
		assert false, 'add_ugc_item_to_favorites should fail before initialize'
	}
	if _ := remove_ugc_item_from_favorites(480, 1) {
		assert false, 'remove_ugc_item_from_favorites should fail before initialize'
	}
	if _ := subscribe_ugc_item(1) {
		assert false, 'subscribe_ugc_item should fail before initialize'
	}
	if _ := unsubscribe_ugc_item(1) {
		assert false, 'unsubscribe_ugc_item should fail before initialize'
	}
	if _ := get_subscribed_ugc_item_count(false) {
		assert false, 'get_subscribed_ugc_item_count should fail before initialize'
	}
	if _ := get_subscribed_ugc_items(false) {
		assert false, 'get_subscribed_ugc_items should fail before initialize'
	}
	if _ := get_ugc_item_state(1) {
		assert false, 'get_ugc_item_state should fail before initialize'
	}
	if _ := get_ugc_item_install_info(1) {
		assert false, 'get_ugc_item_install_info should fail before initialize'
	}
	if _ := get_ugc_item_download_info(1) {
		assert false, 'get_ugc_item_download_info should fail before initialize'
	}
	if _ := download_ugc_item(1, false) {
		assert false, 'download_ugc_item should fail before initialize'
	}
	if _ := init_ugc_workshop_for_game_server(480, 'workshop') {
		assert false, 'init_ugc_workshop_for_game_server should fail before initialize'
	}
	if _ := suspend_ugc_downloads(false) {
		assert false, 'suspend_ugc_downloads should fail before initialize'
	}
	if _ := start_ugc_playtime_tracking([u64(1)]) {
		assert false, 'start_ugc_playtime_tracking should fail before initialize'
	}
	if _ := stop_ugc_playtime_tracking([u64(1)]) {
		assert false, 'stop_ugc_playtime_tracking should fail before initialize'
	}
	if _ := stop_ugc_playtime_tracking_for_all_items() {
		assert false, 'stop_ugc_playtime_tracking_for_all_items should fail before initialize'
	}
	if _ := add_ugc_dependency(1, 2) {
		assert false, 'add_ugc_dependency should fail before initialize'
	}
	if _ := remove_ugc_dependency(1, 2) {
		assert false, 'remove_ugc_dependency should fail before initialize'
	}
	if _ := add_ugc_app_dependency(1, 480) {
		assert false, 'add_ugc_app_dependency should fail before initialize'
	}
	if _ := remove_ugc_app_dependency(1, 480) {
		assert false, 'remove_ugc_app_dependency should fail before initialize'
	}
	if _ := get_ugc_app_dependencies(1) {
		assert false, 'get_ugc_app_dependencies should fail before initialize'
	}
	if _ := delete_ugc_item(1) {
		assert false, 'delete_ugc_item should fail before initialize'
	}
	if _ := show_workshop_eula() {
		assert false, 'show_workshop_eula should fail before initialize'
	}
	if _ := get_workshop_eula_status() {
		assert false, 'get_workshop_eula_status should fail before initialize'
	}
	if _ := get_ugc_user_content_descriptor_preferences() {
		assert false, 'get_ugc_user_content_descriptor_preferences should fail before initialize'
	}
	if _ := set_ugc_items_disabled_locally([u64(1)], true) {
		assert false, 'set_ugc_items_disabled_locally should fail before initialize'
	}
	if _ := set_ugc_subscriptions_load_order([u64(1)]) {
		assert false, 'set_ugc_subscriptions_load_order should fail before initialize'
	}
	if _ := mark_downloaded_ugc_item_unused(1) {
		assert false, 'mark_downloaded_ugc_item_unused should fail before initialize'
	}
	if _ := get_downloaded_ugc_item_count() {
		assert false, 'get_downloaded_ugc_item_count should fail before initialize'
	}
	if _ := get_downloaded_ugc_items() {
		assert false, 'get_downloaded_ugc_items should fail before initialize'
	}
}

fn test_ugc_query_completed_parses_payload() {
	mut data := []u8{len: 280}
	handle := u64(11)
	result := i32(1)
	results := u32(2)
	total := u32(9)
	unsafe {
		*(&u64(data.data)) = handle
		*(&i32(u64(data.data) + 8)) = result
		*(&u32(u64(data.data) + 12)) = results
		*(&u32(u64(data.data) + 16)) = total
		data[20] = 1
		data[21] = `*`
	}
	callback := Callback{
		id:   callback_ugc_query_completed
		data: data
	}
	parsed := callback.ugc_query_completed() or {
		assert false, 'ugc_query_completed should parse a 280-byte payload'
		return
	}
	assert parsed.handle == handle
	assert parsed.result == result
	assert parsed.results == results
	assert parsed.total == total
	assert parsed.cached
	assert parsed.next_cursor == '*'
}

fn test_ugc_item_created_parses_payload() {
	mut data := []u8{len: 16}
	result := i32(1)
	published_file_id := u64(77)
	unsafe {
		*(&i32(data.data)) = result
		*(&u64(u64(data.data) + 4)) = published_file_id
		data[12] = 1
	}
	callback := Callback{
		id:   callback_ugc_item_created
		data: data
	}
	parsed := callback.ugc_item_created() or {
		assert false, 'ugc_item_created should parse a 16-byte payload'
		return
	}
	assert parsed.result == result
	assert parsed.published_file_id == published_file_id
	assert parsed.needs_legal
}

fn test_parse_ugc_details_reads_title() {
	mut data := []u8{len: 9772}
	published_file_id := u64(42)
	unsafe {
		*(&u64(data.data)) = published_file_id
		data[24] = `A`
	}
	parsed := parse_ugc_details(data, 0)
	assert parsed.published_file_id == published_file_id
	assert parsed.title == 'A'
}
