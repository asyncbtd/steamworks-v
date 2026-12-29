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

module bridge

import dl
import os

#include "@DIR/native.h"
#flag @DIR/native_handle.c
#flag @DIR/callback_msg.c
#flag @DIR/input_data.c
#flag @DIR/hooks.c
#flag @DIR/matchmaking_servers.c
#flag @DIR/game_server.c
#flag @DIR/app_ticket.c

fn C.steam_native_set_handle(voidptr)
fn C.steam_native_handle() voidptr
fn C.steam_encrypted_ticket_set_handle(voidptr)
fn C.steam_encrypted_ticket_handle() voidptr

// sym returns the address of a symbol from the loaded Steam native library.
pub fn sym(name string) !voidptr {
	return dl.sym_opt(native_handle()!, name)
}

// encrypted_sym returns the address of a symbol from the loaded encrypted app ticket library.
pub fn encrypted_sym(name string) !voidptr {
	return dl.sym_opt(encrypted_ticket_handle()!, name)
}

fn native_lib_name() string {
	$if windows && amd64 {
		return 'steam_api64.dll'
	} $else $if windows {
		return 'steam_api.dll'
	} $else $if macos {
		return 'libsteam_api.dylib'
	} $else {
		return 'libsteam_api.so'
	}
}

fn native_sdk_lib_path() string {
	sdk := os.getenv('STEAMWORKS_SDK')
	if sdk.len == 0 {
		return ''
	}
	$if linux && amd64 {
		return os.join_path(sdk, 'redistributable_bin', 'linux64', native_lib_name())
	} $else $if linux && i386 {
		return os.join_path(sdk, 'redistributable_bin', 'linux32', native_lib_name())
	} $else $if linux && arm64 {
		return os.join_path(sdk, 'redistributable_bin', 'linuxarm64', native_lib_name())
	} $else $if macos {
		return os.join_path(sdk, 'redistributable_bin', 'osx', native_lib_name())
	} $else $if windows && amd64 {
		return os.join_path(sdk, 'redistributable_bin', 'win64', native_lib_name())
	} $else $if windows {
		return os.join_path(sdk, 'redistributable_bin', native_lib_name())
	} $else {
		return ''
	}
}

fn native_lib_candidates() []string {
	name := native_lib_name()
	mut paths := []string{}
	exe_dir := os.dir(os.executable())
	if exe_dir.len > 0 {
		paths << os.join_path(exe_dir, name)
	}
	paths << os.join_path(os.getwd(), name)
	sdk_path := native_sdk_lib_path()
	if sdk_path.len > 0 {
		paths << sdk_path
	}
	paths << name
	return paths
}

fn native_handle() !voidptr {
	cached := C.steam_native_handle()
	if !isnil(cached) {
		return cached
	}
	mut last_error := 'Steam native library ${native_lib_name()} was not found'
	for path in native_lib_candidates() {
		handle := dl.open_opt(path, dl.rtld_now) or {
			last_error = err.msg()
			continue
		}
		C.steam_native_set_handle(handle)
		return handle
	}
	return error(last_error)
}

fn encrypted_ticket_lib_name() string {
	$if windows && amd64 {
		return 'sdkencryptedappticket64.dll'
	} $else $if windows {
		return 'sdkencryptedappticket.dll'
	} $else $if macos {
		return 'libsdkencryptedappticket.dylib'
	} $else {
		return 'libsdkencryptedappticket.so'
	}
}

fn encrypted_ticket_sdk_lib_path() string {
	sdk := os.getenv('STEAMWORKS_SDK')
	if sdk.len == 0 {
		return ''
	}
	$if linux && amd64 {
		return os.join_path(sdk, 'public', 'steam', 'lib', 'linux64', encrypted_ticket_lib_name())
	} $else $if linux && i386 {
		return os.join_path(sdk, 'public', 'steam', 'lib', 'linux32', encrypted_ticket_lib_name())
	} $else $if linux && arm64 {
		return os.join_path(sdk, 'public', 'steam', 'lib', 'linuxarm64', encrypted_ticket_lib_name())
	} $else $if macos {
		return os.join_path(sdk, 'public', 'steam', 'lib', 'osx', encrypted_ticket_lib_name())
	} $else $if windows && amd64 {
		return os.join_path(sdk, 'public', 'steam', 'lib', 'win64', encrypted_ticket_lib_name())
	} $else $if windows {
		return os.join_path(sdk, 'public', 'steam', 'lib', 'win32', encrypted_ticket_lib_name())
	} $else {
		return ''
	}
}

fn encrypted_ticket_lib_candidates() []string {
	name := encrypted_ticket_lib_name()
	mut paths := []string{}
	exe_dir := os.dir(os.executable())
	if exe_dir.len > 0 {
		paths << os.join_path(exe_dir, name)
	}
	paths << os.join_path(os.getwd(), name)
	sdk_path := encrypted_ticket_sdk_lib_path()
	if sdk_path.len > 0 {
		paths << sdk_path
	}
	paths << name
	return paths
}

fn encrypted_ticket_handle() !voidptr {
	cached := C.steam_encrypted_ticket_handle()
	if !isnil(cached) {
		return cached
	}
	mut last_error := 'Steam encrypted app ticket library ${encrypted_ticket_lib_name()} was not found'
	for path in encrypted_ticket_lib_candidates() {
		handle := dl.open_opt(path, dl.rtld_now) or {
			last_error = err.msg()
			continue
		}
		C.steam_encrypted_ticket_set_handle(handle)
		return handle
	}
	return error(last_error)
}
