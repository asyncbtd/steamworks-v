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

fn test_remote_storage_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := write_cloud_file('save.dat', []u8{}) {
		assert false, 'write_cloud_file should fail before initialize'
	}
	if _ := read_cloud_file('save.dat') {
		assert false, 'read_cloud_file should fail before initialize'
	}
	if _ := cloud_file_exists('save.dat') {
		assert false, 'cloud_file_exists should fail before initialize'
	}
	if _ := cloud_file_persisted('save.dat') {
		assert false, 'cloud_file_persisted should fail before initialize'
	}
	if _ := delete_cloud_file('save.dat') {
		assert false, 'delete_cloud_file should fail before initialize'
	}
	if _ := forget_cloud_file('save.dat') {
		assert false, 'forget_cloud_file should fail before initialize'
	}
	if _ := get_cloud_file_size('save.dat') {
		assert false, 'get_cloud_file_size should fail before initialize'
	}
	if _ := get_cloud_file_timestamp('save.dat') {
		assert false, 'get_cloud_file_timestamp should fail before initialize'
	}
	if _ := get_cloud_file_sync_platforms('save.dat') {
		assert false, 'get_cloud_file_sync_platforms should fail before initialize'
	}
	if _ := set_cloud_file_sync_platforms('save.dat', 0xffffffff) {
		assert false, 'set_cloud_file_sync_platforms should fail before initialize'
	}
	if _ := get_cloud_file_count() {
		assert false, 'get_cloud_file_count should fail before initialize'
	}
	if _ := get_cloud_file(0) {
		assert false, 'get_cloud_file should fail before initialize'
	}
	if _ := get_cloud_quota() {
		assert false, 'get_cloud_quota should fail before initialize'
	}
	if _ := is_cloud_enabled_for_account() {
		assert false, 'is_cloud_enabled_for_account should fail before initialize'
	}
	if _ := is_cloud_enabled_for_app() {
		assert false, 'is_cloud_enabled_for_app should fail before initialize'
	}
	if _ := set_cloud_enabled_for_app(true) {
		assert false, 'set_cloud_enabled_for_app should fail before initialize'
	}
	if _ := begin_cloud_write_batch() {
		assert false, 'begin_cloud_write_batch should fail before initialize'
	}
	if _ := end_cloud_write_batch() {
		assert false, 'end_cloud_write_batch should fail before initialize'
	}
	if _ := write_cloud_file_async('save.dat', []u8{}) {
		assert false, 'write_cloud_file_async should fail before initialize'
	}
	if _ := read_cloud_file_async('save.dat', 0, 1) {
		assert false, 'read_cloud_file_async should fail before initialize'
	}
	if _ := complete_cloud_file_read_async(0, 1) {
		assert false, 'complete_cloud_file_read_async should fail before initialize'
	}
	if _ := share_cloud_file('save.dat') {
		assert false, 'share_cloud_file should fail before initialize'
	}
	if _ := open_cloud_file_write_stream('save.dat') {
		assert false, 'open_cloud_file_write_stream should fail before initialize'
	}
	if _ := write_cloud_file_stream_chunk(0, []u8{}) {
		assert false, 'write_cloud_file_stream_chunk should fail before initialize'
	}
	if _ := close_cloud_file_write_stream(0) {
		assert false, 'close_cloud_file_write_stream should fail before initialize'
	}
	if _ := cancel_cloud_file_write_stream(0) {
		assert false, 'cancel_cloud_file_write_stream should fail before initialize'
	}
	if _ := download_cloud_ugc(0, 0) {
		assert false, 'download_cloud_ugc should fail before initialize'
	}
	if _ := get_cloud_ugc_download_progress(0) {
		assert false, 'get_cloud_ugc_download_progress should fail before initialize'
	}
	if _ := get_cloud_ugc_details(0) {
		assert false, 'get_cloud_ugc_details should fail before initialize'
	}
	if _ := read_cloud_ugc(0, 1, 0, cloud_ugc_read_close) {
		assert false, 'read_cloud_ugc should fail before initialize'
	}
	if _ := get_cached_cloud_ugc_count() {
		assert false, 'get_cached_cloud_ugc_count should fail before initialize'
	}
	if _ := get_cached_cloud_ugc_handle(0) {
		assert false, 'get_cached_cloud_ugc_handle should fail before initialize'
	}
	if _ := download_cloud_ugc_to_location(0, '/tmp/ugc', 0) {
		assert false, 'download_cloud_ugc_to_location should fail before initialize'
	}
	if _ := get_cloud_local_file_change_count() {
		assert false, 'get_cloud_local_file_change_count should fail before initialize'
	}
	if _ := get_cloud_local_file_change(0) {
		assert false, 'get_cloud_local_file_change should fail before initialize'
	}
}
