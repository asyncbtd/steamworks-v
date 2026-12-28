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

// cloud_file_chunk_max is the largest Steam Cloud write chunk in bytes.
pub const cloud_file_chunk_max = 100 * 1024 * 1024
// cloud_ugc_handle_invalid is the invalid shared UGC handle.
pub const cloud_ugc_handle_invalid = u64(0xffffffffffffffff)
// cloud_file_stream_invalid is the invalid Steam Cloud write stream handle.
pub const cloud_file_stream_invalid = u64(0xffffffffffffffff)
// cloud_platform_none syncs a Cloud file to no platforms.
pub const cloud_platform_none = u32(0)
// cloud_platform_windows syncs a Cloud file to Windows.
pub const cloud_platform_windows = u32(1)
// cloud_platform_osx syncs a Cloud file to macOS.
pub const cloud_platform_osx = u32(2)
// cloud_platform_ps3 syncs a Cloud file to PlayStation 3.
pub const cloud_platform_ps3 = u32(4)
// cloud_platform_linux syncs a Cloud file to Linux.
pub const cloud_platform_linux = u32(8)
// cloud_platform_switch syncs a Cloud file to Nintendo Switch.
pub const cloud_platform_switch = u32(16)
// cloud_platform_android syncs a Cloud file to Android.
pub const cloud_platform_android = u32(32)
// cloud_platform_ios syncs a Cloud file to iOS.
pub const cloud_platform_ios = u32(64)
// cloud_platform_all syncs a Cloud file to every platform.
pub const cloud_platform_all = u32(0xffffffff)
// cloud_ugc_read_continue_until_finished keeps the UGC handle open until the last byte is read.
pub const cloud_ugc_read_continue_until_finished = 0
// cloud_ugc_read_continue keeps the UGC handle open for further reads.
pub const cloud_ugc_read_continue = 1
// cloud_ugc_read_close closes the UGC handle after the read.
pub const cloud_ugc_read_close = 2
// cloud_local_file_change_invalid is an invalid local Cloud file change.
pub const cloud_local_file_change_invalid = 0
// cloud_local_file_updated means a local Cloud file was updated from another device.
pub const cloud_local_file_updated = 1
// cloud_local_file_deleted means a local Cloud file was deleted from another device.
pub const cloud_local_file_deleted = 2
// cloud_file_path_invalid is an invalid local Cloud file path type.
pub const cloud_file_path_invalid = 0
// cloud_file_path_absolute means the local Cloud change path is absolute.
pub const cloud_file_path_absolute = 1
// cloud_file_path_api_filename means the local Cloud change path is an API filename.
pub const cloud_file_path_api_filename = 2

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

// CloudUGCDetails is metadata for a downloaded shared Cloud UGC file.
pub struct CloudUGCDetails {
pub:
	app_id u32
	name   string
	size   i32
	owner  u64
}

// CloudUGCDownloadProgress is the download progress of a shared Cloud UGC file.
pub struct CloudUGCDownloadProgress {
pub:
	downloaded i32
	expected   i32
}

// CloudLocalFileChange is a local Steam Cloud file change from another device.
pub struct CloudLocalFileChange {
pub:
	name        string
	change_type i32
	path_type   i32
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
type SteamAPIISteamRemoteStorageFileWriteAsyncFn = fn (voidptr, &char, voidptr, u32) u64
type SteamAPIISteamRemoteStorageFileReadAsyncFn = fn (voidptr, &char, u32, u32) u64
type SteamAPIISteamRemoteStorageFileReadAsyncCompleteFn = fn (voidptr, u64, voidptr, u32) bool
type SteamAPIISteamRemoteStorageFileShareFn = fn (voidptr, &char) u64
type SteamAPIISteamRemoteStorageFileWriteStreamOpenFn = fn (voidptr, &char) u64
type SteamAPIISteamRemoteStorageFileWriteStreamWriteChunkFn = fn (voidptr, u64, voidptr, i32) bool
type SteamAPIISteamRemoteStorageFileWriteStreamCloseFn = fn (voidptr, u64) bool
type SteamAPIISteamRemoteStorageFileWriteStreamCancelFn = fn (voidptr, u64) bool
type SteamAPIISteamRemoteStorageUGCDownloadFn = fn (voidptr, u64, u32) u64
type SteamAPIISteamRemoteStorageGetUGCDownloadProgressFn = fn (voidptr, u64, &i32, &i32) bool
type SteamAPIISteamRemoteStorageGetUGCDetailsFn = fn (voidptr, u64, &u32, &&char, &i32, &u64) bool
type SteamAPIISteamRemoteStorageUGCReadFn = fn (voidptr, u64, voidptr, i32, u32, i32) i32
type SteamAPIISteamRemoteStorageGetCachedUGCCountFn = fn (voidptr) i32
type SteamAPIISteamRemoteStorageGetCachedUGCHandleFn = fn (voidptr, i32) u64
type SteamAPIISteamRemoteStorageUGCDownloadToLocationFn = fn (voidptr, u64, &char, u32) u64
type SteamAPIISteamRemoteStorageGetLocalFileChangeCountFn = fn (voidptr) i32
type SteamAPIISteamRemoteStorageGetLocalFileChangeFn = fn (voidptr, i32, &i32, &i32) &char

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

// write_cloud_file_async writes data to a Steam Cloud file asynchronously.
pub fn write_cloud_file_async(name string, data []u8) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileWriteAsyncFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileWriteAsync')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	call := func(storage, name.str, payload, u32(data.len))
	if call == 0 {
		return error('Steam Cloud file ${name} could not be written')
	}
	return call
}

// read_cloud_file_async reads a Steam Cloud file asynchronously.
pub fn read_cloud_file_async(name string, offset u32, size u32) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileReadAsyncFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileReadAsync')!)
	call := func(storage, name.str, offset, size)
	if call == 0 {
		return error('Steam Cloud file ${name} could not be read')
	}
	return call
}

// complete_cloud_file_read_async copies the result of an asynchronous Steam Cloud read.
pub fn complete_cloud_file_read_async(call u64, size u32) ![]u8 {
	if size == 0 {
		return []u8{}
	}
	storage := steam_remote_storage()!
	mut data := []u8{len: int(size)}
	func := SteamAPIISteamRemoteStorageFileReadAsyncCompleteFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileReadAsyncComplete')!)
	if !func(storage, call, data.data, size) {
		return error('Steam Cloud async read is unavailable')
	}
	return data
}

// share_cloud_file shares a Steam Cloud file and returns a UGC handle.
pub fn share_cloud_file(name string) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileShareFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileShare')!)
	call := func(storage, name.str)
	if call == 0 {
		return error('Steam Cloud file ${name} could not be shared')
	}
	return call
}

// open_cloud_file_write_stream opens a Steam Cloud file write stream.
pub fn open_cloud_file_write_stream(name string) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileWriteStreamOpenFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileWriteStreamOpen')!)
	handle := func(storage, name.str)
	if handle == cloud_file_stream_invalid {
		return error('Steam Cloud file ${name} write stream could not be opened')
	}
	return handle
}

// write_cloud_file_stream_chunk writes a chunk to a Steam Cloud file write stream.
pub fn write_cloud_file_stream_chunk(handle u64, data []u8) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileWriteStreamWriteChunkFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileWriteStreamWriteChunk')!)
	payload := if data.len > 0 { data.data } else { voidptr(0) }
	if !func(storage, handle, payload, i32(data.len)) {
		return error('Steam Cloud write stream chunk could not be written')
	}
}

// close_cloud_file_write_stream closes a Steam Cloud file write stream.
pub fn close_cloud_file_write_stream(handle u64) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileWriteStreamCloseFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileWriteStreamClose')!)
	if !func(storage, handle) {
		return error('Steam Cloud write stream could not be closed')
	}
}

// cancel_cloud_file_write_stream cancels a Steam Cloud file write stream.
pub fn cancel_cloud_file_write_stream(handle u64) ! {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageFileWriteStreamCancelFn(bridge.sym('SteamAPI_ISteamRemoteStorage_FileWriteStreamCancel')!)
	if !func(storage, handle) {
		return error('Steam Cloud write stream could not be canceled')
	}
}

// download_cloud_ugc downloads a shared Steam Cloud UGC file.
pub fn download_cloud_ugc(handle u64, priority u32) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageUGCDownloadFn(bridge.sym('SteamAPI_ISteamRemoteStorage_UGCDownload')!)
	call := func(storage, handle, priority)
	if call == 0 {
		return error('Steam Cloud UGC could not be downloaded')
	}
	return call
}

// get_cloud_ugc_download_progress returns the download progress of a shared Cloud UGC file.
pub fn get_cloud_ugc_download_progress(handle u64) !CloudUGCDownloadProgress {
	storage := steam_remote_storage()!
	mut downloaded := i32(0)
	mut expected := i32(0)
	func := SteamAPIISteamRemoteStorageGetUGCDownloadProgressFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetUGCDownloadProgress')!)
	if !func(storage, handle, &downloaded, &expected) {
		return error('Steam Cloud UGC download progress is unavailable')
	}
	return CloudUGCDownloadProgress{
		downloaded: downloaded
		expected:   expected
	}
}

// get_cloud_ugc_details returns metadata of a downloaded shared Cloud UGC file.
pub fn get_cloud_ugc_details(handle u64) !CloudUGCDetails {
	storage := steam_remote_storage()!
	mut app_id := u32(0)
	mut name := &char(unsafe { nil })
	mut size := i32(0)
	mut owner := u64(0)
	func := SteamAPIISteamRemoteStorageGetUGCDetailsFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetUGCDetails')!)
	if !func(storage, handle, &app_id, &name, &size, &owner) {
		return error('Steam Cloud UGC details are unavailable')
	}
	return CloudUGCDetails{
		app_id: app_id
		name:   native_cstring(name)
		size:   size
		owner:  owner
	}
}

// read_cloud_ugc reads bytes from a downloaded shared Cloud UGC file.
pub fn read_cloud_ugc(handle u64, size i32, offset u32, action i32) ![]u8 {
	if size <= 0 {
		return []u8{}
	}
	storage := steam_remote_storage()!
	mut data := []u8{len: int(size)}
	func := SteamAPIISteamRemoteStorageUGCReadFn(bridge.sym('SteamAPI_ISteamRemoteStorage_UGCRead')!)
	read := func(storage, handle, data.data, size, offset, action)
	if read <= 0 {
		return error('Steam Cloud UGC could not be read')
	}
	return data[..int(read)].clone()
}

// get_cached_cloud_ugc_count returns the number of downloaded shared Cloud UGC files.
pub fn get_cached_cloud_ugc_count() !i32 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageGetCachedUGCCountFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetCachedUGCCount')!)
	return func(storage)
}

// get_cached_cloud_ugc_handle returns a cached shared Cloud UGC handle at the given index.
pub fn get_cached_cloud_ugc_handle(index i32) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageGetCachedUGCHandleFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetCachedUGCHandle')!)
	handle := func(storage, index)
	if handle == cloud_ugc_handle_invalid || handle == 0 {
		return error('Steam Cloud UGC handle is unavailable')
	}
	return handle
}

// download_cloud_ugc_to_location downloads a shared Cloud UGC file to the given path.
pub fn download_cloud_ugc_to_location(handle u64, location string, priority u32) !u64 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageUGCDownloadToLocationFn(bridge.sym('SteamAPI_ISteamRemoteStorage_UGCDownloadToLocation')!)
	call := func(storage, handle, location.str, priority)
	if call == 0 {
		return error('Steam Cloud UGC could not be downloaded')
	}
	return call
}

// get_cloud_local_file_change_count returns the number of local Steam Cloud file changes.
pub fn get_cloud_local_file_change_count() !i32 {
	storage := steam_remote_storage()!
	func := SteamAPIISteamRemoteStorageGetLocalFileChangeCountFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetLocalFileChangeCount')!)
	return func(storage)
}

// get_cloud_local_file_change returns a local Steam Cloud file change at the given index.
pub fn get_cloud_local_file_change(index i32) !CloudLocalFileChange {
	storage := steam_remote_storage()!
	mut change_type := i32(0)
	mut path_type := i32(0)
	func := SteamAPIISteamRemoteStorageGetLocalFileChangeFn(bridge.sym('SteamAPI_ISteamRemoteStorage_GetLocalFileChange')!)
	name := native_string(func(storage, index, &change_type, &path_type), 'Steam Cloud local file change is unavailable')!
	return CloudLocalFileChange{
		name:        name
		change_type: change_type
		path_type:   path_type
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
