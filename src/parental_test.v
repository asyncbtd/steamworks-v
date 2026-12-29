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

fn test_parental_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := is_parental_lock_enabled() {
		assert false, 'is_parental_lock_enabled should fail before initialize'
	}
	if _ := is_parental_lock_locked() {
		assert false, 'is_parental_lock_locked should fail before initialize'
	}
	if _ := is_parental_app_blocked(480) {
		assert false, 'is_parental_app_blocked should fail before initialize'
	}
	if _ := is_parental_app_in_block_list(480) {
		assert false, 'is_parental_app_in_block_list should fail before initialize'
	}
	if _ := is_parental_feature_blocked(parental_feature_store) {
		assert false, 'is_parental_feature_blocked should fail before initialize'
	}
	if _ := is_parental_feature_in_block_list(parental_feature_store) {
		assert false, 'is_parental_feature_in_block_list should fail before initialize'
	}
}
