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

fn test_apps_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := is_subscribed() {
		assert false, 'is_subscribed should fail before initialize'
	}
	if _ := is_subscribed_app(480) {
		assert false, 'is_subscribed_app should fail before initialize'
	}
	if _ := is_dlc_installed(481) {
		assert false, 'is_dlc_installed should fail before initialize'
	}
	if _ := get_current_game_language() {
		assert false, 'get_current_game_language should fail before initialize'
	}
	if _ := get_available_game_languages() {
		assert false, 'get_available_game_languages should fail before initialize'
	}
	if _ := get_app_owner() {
		assert false, 'get_app_owner should fail before initialize'
	}
	if _ := get_dlc_count() {
		assert false, 'get_dlc_count should fail before initialize'
	}
	if _ := is_low_violence() {
		assert false, 'is_low_violence should fail before initialize'
	}
	if _ := is_vac_banned() {
		assert false, 'is_vac_banned should fail before initialize'
	}
	if _ := get_earliest_purchase_unix_time(480) {
		assert false, 'get_earliest_purchase_unix_time should fail before initialize'
	}
	if _ := is_subscribed_from_free_weekend() {
		assert false, 'is_subscribed_from_free_weekend should fail before initialize'
	}
	if _ := get_dlc_data(0) {
		assert false, 'get_dlc_data should fail before initialize'
	}
	if _ := install_dlc(481) {
		assert false, 'install_dlc should fail before initialize'
	}
	if _ := uninstall_dlc(481) {
		assert false, 'uninstall_dlc should fail before initialize'
	}
	if _ := request_app_proof_of_purchase_key(480) {
		assert false, 'request_app_proof_of_purchase_key should fail before initialize'
	}
	if _ := get_current_beta_name() {
		assert false, 'get_current_beta_name should fail before initialize'
	}
	if _ := mark_content_corrupt(true) {
		assert false, 'mark_content_corrupt should fail before initialize'
	}
	if _ := get_installed_depots(480) {
		assert false, 'get_installed_depots should fail before initialize'
	}
	if _ := get_app_install_dir(480) {
		assert false, 'get_app_install_dir should fail before initialize'
	}
	if _ := is_app_installed(480) {
		assert false, 'is_app_installed should fail before initialize'
	}
	if _ := get_launch_query_param('param1') {
		assert false, 'get_launch_query_param should fail before initialize'
	}
	if _ := get_dlc_download_progress(481) {
		assert false, 'get_dlc_download_progress should fail before initialize'
	}
	if _ := get_app_build_id() {
		assert false, 'get_app_build_id should fail before initialize'
	}
	if _ := get_file_details('steam_appid.txt') {
		assert false, 'get_file_details should fail before initialize'
	}
	if _ := get_launch_command_line() {
		assert false, 'get_launch_command_line should fail before initialize'
	}
	if _ := is_subscribed_from_family_sharing() {
		assert false, 'is_subscribed_from_family_sharing should fail before initialize'
	}
	if _ := get_timed_trial() {
		assert false, 'get_timed_trial should fail before initialize'
	}
	if _ := set_dlc_context(0) {
		assert false, 'set_dlc_context should fail before initialize'
	}
	if _ := get_beta_count() {
		assert false, 'get_beta_count should fail before initialize'
	}
	if _ := get_beta_info(0) {
		assert false, 'get_beta_info should fail before initialize'
	}
	if _ := set_active_beta('public') {
		assert false, 'set_active_beta should fail before initialize'
	}
	if _ := set_game_performance_setting(game_performance_not_set) {
		assert false, 'set_game_performance_setting should fail before initialize'
	}
	if _ := set_game_render_resolution(640, 480) {
		assert false, 'set_game_render_resolution should fail before initialize'
	}
}
