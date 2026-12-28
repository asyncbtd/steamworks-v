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

// CloudFile is a Steam Cloud file name and size in bytes.
pub struct CloudFile {
pub:
	name string
	size i32
}

// CloudQuota is the Steam Cloud quota for the current app.
pub struct CloudQuota {
pub:
	total     u64
	available u64
}

type SteamAPISteamRemoteStorageFn = fn () voidptr
type SteamAPIISteamRemoteStorageFileWriteFn = fn (voidptr, &char, voidptr, i32) bool
type SteamAPIISteamRemoteStorageFileReadFn = fn (voidptr, &char, voidptr, i32) i32
type SteamAPIISteamRemoteStorageFileForgetFn = fn (voidptr, &char) bool
type SteamAPIISteamRemoteStorageFileDeleteFn = fn (voidptr, &char) bool
type SteamAPIISteamRemoteStorageSetSyncPlatformsFn = fn (voidptr, &char, u32) bool
type SteamAPIISteamRemoteStorageFileExistsFn = fn (voidptr, &char) bool
type SteamAPIISteamRemoteStorageFilePersistedFn = fn (voidptr, &char) bool
type SteamAPIISteamRemoteStorageGetFileSizeFn = fn (voidptr, &char) i32
type SteamAPIISteamRemoteStorageGetFileTimestampFn = fn (voidptr, &char) i64
type SteamAPIISteamRemoteStorageGetSyncPlatformsFn = fn (voidptr, &char) u32
type SteamAPIISteamRemoteStorageGetFileCountFn = fn (voidptr) i32
type SteamAPIISteamRemoteStorageGetFileNameAndSizeFn = fn (voidptr, i32, &i32) &char
type SteamAPIISteamRemoteStorageGetQuotaFn = fn (voidptr, &u64, &u64) bool
type SteamAPIISteamRemoteStorageIsCloudEnabledForAccountFn = fn (voidptr) bool
type SteamAPIISteamRemoteStorageIsCloudEnabledForAppFn = fn (voidptr) bool
type SteamAPIISteamRemoteStorageSetCloudEnabledForAppFn = fn (voidptr, bool)
type SteamAPIISteamRemoteStorageBeginFileWriteBatchFn = fn (voidptr) bool
type SteamAPIISteamRemoteStorageEndFileWriteBatchFn = fn (voidptr) bool

// write_cloud_file writes data to a Steam Cloud file.
pub fn write_cloud_file(name string, data []u8) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileWriteFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileWrite')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	if !func(storage, name.str, payload, i32(data.len)) {
		return error('Steam Cloud file ${name} could not be written')
	}
}

// read_cloud_file reads a Steam Cloud file.
pub fn read_cloud_file(name string) ![]u8 {
	storage := steam_remote_storage()!
	if !cloud_file_exists(name)! {
		return error('Steam Cloud file ${name} is unavailable')
	}
	size := get_cloud_file_size(name)!
	if size <= 0 {
		return []u8{}
	}
	mut data := []u8{len: int(size)}
	func := SteamAPIISteamRemoteStorageFileReadFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileRead')!)
	read := func(storage, name.str, data.data, size)
	if read != size {
		return error('Steam Cloud file ${name} could not be read')
	}
	return data
}

// cloud_file_exists reports whether a Steam Cloud file exists.
pub fn cloud_file_exists(name string) !bool {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileExistsFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileExists')!)
	return func(storage, name.str)
}

// cloud_file_persisted reports whether a Steam Cloud file is stored in the cloud.
pub fn cloud_file_persisted(name string) !bool {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFilePersistedFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FilePersisted')!)
	return func(storage, name.str)
}

// delete_cloud_file deletes a Steam Cloud file.
pub fn delete_cloud_file(name string) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileDeleteFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileDelete')!)
	if !func(storage, name.str) {
		return error('Steam Cloud file ${name} could not be deleted')
	}
}

// forget_cloud_file removes a file from the local cache without deleting it from the cloud.
pub fn forget_cloud_file(name string) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileForgetFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileForget')!)
	if !func(storage, name.str) {
		return error('Steam Cloud file ${name} could not be forgotten')
	}
}

// get_cloud_file_size returns the size of a Steam Cloud file in bytes.
pub fn get_cloud_file_size(name string) !i32 {
	storage := steam_remote_storage()!
	if !cloud_file_exists(name)! {
		return error('Steam Cloud file ${name} is unavailable')
	}
	func := SteamAPIISteamRemoteStorageGetFileSizeFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetFileSize')!)
	return func(storage, name.str)
}

// get_cloud_file_timestamp returns the Unix timestamp of a Steam Cloud file.
pub fn get_cloud_file_timestamp(name string) !i64 {
	storage := steam_remote_storage()!
	if !cloud_file_exists(name)! {
		return error('Steam Cloud file ${name} is unavailable')
	}
	func := SteamAPIISteamRemoteStorageGetFileTimestampFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetFileTimestamp')!)
	return func(storage, name.str)
}

// get_cloud_file_sync_platforms returns the sync platforms of a Steam Cloud file.
pub fn get_cloud_file_sync_platforms(name string) !u32 {
	storage := steam_remote_storage()!
	if !cloud_file_exists(name)! {
		return error('Steam Cloud file ${name} is unavailable')
	}
	func := SteamAPIISteamRemoteStorageGetSyncPlatformsFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetSyncPlatforms')!)
	return func(storage, name.str)
}

// set_cloud_file_sync_platforms sets the sync platforms of a Steam Cloud file.
pub fn set_cloud_file_sync_platforms(name string, platforms u32) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageSetSyncPlatformsFn(bridge.sym('SteamAPI_ISteamRemoteStorage_SetSyncPlatforms')!)
	if !func(storage, name.str, platforms) {
		return error('Steam Cloud file ${name} sync platforms could not be set')
	}
}

// get_cloud_file_count returns the number of Steam Cloud files for the current app.
pub fn get_cloud_file_count() !i32 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageGetFileCountFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetFileCount')!)
	count := func(storage)
	if count < 0 {
		return error('Steam Cloud file count is unavailable')
	}
	return count
}

// get_cloud_file returns the Steam Cloud file at the given index.
pub fn get_cloud_file(index i32) !CloudFile {
	storage := steam_remote_storage()!
	mut size := i32(0)
	func := SteamAPIISteamRemoteStorageGetFileNameAndSizeFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetFileNameAndSize')!)
	name := native_string(func(storage, index, &size), 'Steam Cloud file is unavailable')!
	return CloudFile{
		name: name
		size: size
	}
}

// get_cloud_quota returns the Steam Cloud quota for the current app.
pub fn get_cloud_quota() !CloudQuota {
	storage := steam_remote_storage()!
	mut total := u64(0)
	mut available := u64(0)
	func := SteamAPIISteamRemoteStorageGetQuotaFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetQuota')!)
	if !func(storage, &total, &available) {
		return error('Steam Cloud quota is unavailable')
	}
	return CloudQuota{
		total:     total
		available: available
	}
}

// is_cloud_enabled_for_account reports whether Steam Cloud is enabled for the account.
pub fn is_cloud_enabled_for_account() !bool {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageIsCloudEnabledForAccountFn(bridge.sym('SteamAPI_ISteamRemoteStorage_IsCloudEnabledForAccount')!)
	return func(storage)
}

// is_cloud_enabled_for_app reports whether Steam Cloud is enabled for the current app.
pub fn is_cloud_enabled_for_app() !bool {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageIsCloudEnabledForAppFn(bridge.sym('SteamAPI_ISteamRemoteStorage_IsCloudEnabledForApp')!)
	return func(storage)
}

// set_cloud_enabled_for_app enables or disables Steam Cloud for the current app.
pub fn set_cloud_enabled_for_app(enabled bool) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageSetCloudEnabledForAppFn(bridge.sym('SteamAPI_ISteamRemoteStorage_SetCloudEnabledForApp')!)
	func(storage, enabled)
}

// begin_cloud_write_batch starts a batch of Steam Cloud file writes.
pub fn begin_cloud_write_batch() ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageBeginFileWriteBatchFn(bridge.sym('SteamAPI_ISteamRemoteStorage_BeginFileWriteBatch')!)
	if !func(storage) {
		return error('Steam Cloud write batch could not be started')
	}
}

// end_cloud_write_batch finishes a batch of Steam Cloud file writes.
pub fn end_cloud_write_batch() ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageEndFileWriteBatchFn(bridge.sym('SteamAPI_ISteamRemoteStorage_EndFileWriteBatch')!)
	if !func(storage) {
		return error('Steam Cloud write batch could not be finished')
	}
}

fn steam_remote_storage() !voidptr {
	func := SteamAPISteamRemoteStorageFn(bridge.sym('SteamAPI_SteamRemoteStorage_v016')!)
	storage := func()
	if isnil(storage) {
		return error('Steam is not initialized')
	}
	return storage
}
