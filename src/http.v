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

// http_request_invalid is the invalid HTTP request handle.
pub const http_request_invalid = u32(0)
// http_cookie_invalid is the invalid HTTP cookie container handle.
pub const http_cookie_invalid = u32(0)
// http_method_get is an HTTP GET request.
pub const http_method_get = 1
// http_method_head is an HTTP HEAD request.
pub const http_method_head = 2
// http_method_post is an HTTP POST request.
pub const http_method_post = 3
// http_method_put is an HTTP PUT request.
pub const http_method_put = 4
// http_method_delete is an HTTP DELETE request.
pub const http_method_delete = 5
// http_method_options is an HTTP OPTIONS request.
pub const http_method_options = 6
// http_method_patch is an HTTP PATCH request.
pub const http_method_patch = 7
// http_status_ok is HTTP 200 OK.
pub const http_status_ok = 200

type SteamAPISteamHTTPFn = fn () voidptr
type SteamAPIISteamHTTPCreateHTTPRequestFn = fn (voidptr, i32, &char) u32
type SteamAPIISteamHTTPSetHTTPRequestContextValueFn = fn (voidptr, u32, u64) bool
type SteamAPIISteamHTTPSetHTTPRequestNetworkActivityTimeoutFn = fn (voidptr, u32, u32) bool
type SteamAPIISteamHTTPSetHTTPRequestHeaderValueFn = fn (voidptr, u32, &char, &char) bool
type SteamAPIISteamHTTPSetHTTPRequestGetOrPostParameterFn = fn (voidptr, u32, &char, &char) bool
type SteamAPIISteamHTTPSendHTTPRequestFn = fn (voidptr, u32, &u64) bool
type SteamAPIISteamHTTPDeferHTTPRequestFn = fn (voidptr, u32) bool
type SteamAPIISteamHTTPPrioritizeHTTPRequestFn = fn (voidptr, u32) bool
type SteamAPIISteamHTTPGetHTTPResponseHeaderSizeFn = fn (voidptr, u32, &char, &u32) bool
type SteamAPIISteamHTTPGetHTTPResponseHeaderValueFn = fn (voidptr, u32, &char, &u8, u32) bool
type SteamAPIISteamHTTPGetHTTPResponseBodySizeFn = fn (voidptr, u32, &u32) bool
type SteamAPIISteamHTTPGetHTTPResponseBodyDataFn = fn (voidptr, u32, &u8, u32) bool
type SteamAPIISteamHTTPGetHTTPStreamingResponseBodyDataFn = fn (voidptr, u32, u32, &u8, u32) bool
type SteamAPIISteamHTTPReleaseHTTPRequestFn = fn (voidptr, u32) bool
type SteamAPIISteamHTTPGetHTTPDownloadProgressPctFn = fn (voidptr, u32, &f32) bool
type SteamAPIISteamHTTPSetHTTPRequestRawPostBodyFn = fn (voidptr, u32, &char, &u8, u32) bool
type SteamAPIISteamHTTPCreateCookieContainerFn = fn (voidptr, bool) u32
type SteamAPIISteamHTTPReleaseCookieContainerFn = fn (voidptr, u32) bool
type SteamAPIISteamHTTPSetCookieFn = fn (voidptr, u32, &char, &char, &char) bool
type SteamAPIISteamHTTPSetHTTPRequestCookieContainerFn = fn (voidptr, u32, u32) bool
type SteamAPIISteamHTTPSetHTTPRequestUserAgentInfoFn = fn (voidptr, u32, &char) bool
type SteamAPIISteamHTTPSetHTTPRequestRequiresVerifiedCertificateFn = fn (voidptr, u32, bool) bool
type SteamAPIISteamHTTPSetHTTPRequestAbsoluteTimeoutMSFn = fn (voidptr, u32, u32) bool
type SteamAPIISteamHTTPGetHTTPRequestWasTimedOutFn = fn (voidptr, u32, &bool) bool

// create_http_request creates an HTTP request for the given method and URL.
pub fn create_http_request(method i32, url string) !u32 {
	http := steam_http()!
	func := SteamAPIISteamHTTPCreateHTTPRequestFn(bridge.sym('SteamAPI_ISteamHTTP_CreateHTTPRequest')!)
	handle := func(http, method, url.str)
	if handle == http_request_invalid {
		return error('Steam HTTP request could not be created')
	}
	return handle
}

// set_http_request_context_value stores a context value on an HTTP request.
pub fn set_http_request_context_value(request u32, context u64) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestContextValueFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestContextValue')!)
	return func(http, request, context)
}

// set_http_request_network_activity_timeout sets the idle timeout of an HTTP request in seconds.
pub fn set_http_request_network_activity_timeout(request u32, timeout_seconds u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestNetworkActivityTimeoutFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestNetworkActivityTimeout')!)
	return func(http, request, timeout_seconds)
}

// set_http_request_header_value sets a header on an HTTP request.
pub fn set_http_request_header_value(request u32, name string, value string) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestHeaderValueFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestHeaderValue')!)
	return func(http, request, name.str, value.str)
}

// set_http_request_get_or_post_parameter sets a GET or POST parameter on an HTTP request.
pub fn set_http_request_get_or_post_parameter(request u32, name string, value string) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestGetOrPostParameterFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestGetOrPostParameter')!)
	return func(http, request, name.str, value.str)
}

// send_http_request sends an HTTP request and returns the async call handle.
pub fn send_http_request(request u32) !u64 {
	http := steam_http()!
	mut call := u64(0)
	func := SteamAPIISteamHTTPSendHTTPRequestFn(bridge.sym('SteamAPI_ISteamHTTP_SendHTTPRequest')!)
	if !func(http, request, &call) || call == 0 {
		return error('Steam HTTP request could not be sent')
	}
	return call
}

// send_http_request_and_stream_response sends an HTTP request and streams the response body.
pub fn send_http_request_and_stream_response(request u32) !u64 {
	http := steam_http()!
	mut call := u64(0)
	func := SteamAPIISteamHTTPSendHTTPRequestFn(bridge.sym('SteamAPI_ISteamHTTP_SendHTTPRequestAndStreamResponse')!)
	if !func(http, request, &call) || call == 0 {
		return error('Steam HTTP streaming request could not be sent')
	}
	return call
}

// defer_http_request moves a sent HTTP request to the end of the queue.
pub fn defer_http_request(request u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPDeferHTTPRequestFn(bridge.sym('SteamAPI_ISteamHTTP_DeferHTTPRequest')!)
	return func(http, request)
}

// prioritize_http_request moves a sent HTTP request to the front of the queue.
pub fn prioritize_http_request(request u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPPrioritizeHTTPRequestFn(bridge.sym('SteamAPI_ISteamHTTP_PrioritizeHTTPRequest')!)
	return func(http, request)
}

// get_http_response_header_size returns the size of a response header value.
pub fn get_http_response_header_size(request u32, name string) !u32 {
	http := steam_http()!
	mut size := u32(0)
	func := SteamAPIISteamHTTPGetHTTPResponseHeaderSizeFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPResponseHeaderSize')!)
	if !func(http, request, name.str, &size) {
		return error('Steam HTTP response header ${name} is unavailable')
	}
	return size
}

// get_http_response_header_value returns a response header value.
pub fn get_http_response_header_value(request u32, name string) !string {
	size := get_http_response_header_size(request, name)!
	if size == 0 {
		return ''
	}
	http := steam_http()!
	mut data := []u8{len: int(size)}
	func := SteamAPIISteamHTTPGetHTTPResponseHeaderValueFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPResponseHeaderValue')!)
	if !func(http, request, name.str, data.data, size) {
		return error('Steam HTTP response header ${name} is unavailable')
	}
	return native_cstring(&char(data.data))
}

// get_http_response_body_size returns the HTTP response body size.
pub fn get_http_response_body_size(request u32) !u32 {
	http := steam_http()!
	mut size := u32(0)
	func := SteamAPIISteamHTTPGetHTTPResponseBodySizeFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPResponseBodySize')!)
	if !func(http, request, &size) {
		return error('Steam HTTP response body size is unavailable')
	}
	return size
}

// get_http_response_body_data returns the HTTP response body.
pub fn get_http_response_body_data(request u32) ![]u8 {
	size := get_http_response_body_size(request)!
	if size == 0 {
		return []u8{}
	}
	http := steam_http()!
	mut data := []u8{len: int(size)}
	func := SteamAPIISteamHTTPGetHTTPResponseBodyDataFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPResponseBodyData')!)
	if !func(http, request, data.data, size) {
		return error('Steam HTTP response body is unavailable')
	}
	return data
}

// get_http_streaming_response_body_data returns a chunk of a streaming HTTP response.
pub fn get_http_streaming_response_body_data(request u32, offset u32, size u32) ![]u8 {
	if size == 0 {
		return []u8{}
	}
	http := steam_http()!
	mut data := []u8{len: int(size)}
	func := SteamAPIISteamHTTPGetHTTPStreamingResponseBodyDataFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPStreamingResponseBodyData')!)
	if !func(http, request, offset, data.data, size) {
		return error('Steam HTTP streaming response body is unavailable')
	}
	return data
}

// release_http_request releases an HTTP request handle.
pub fn release_http_request(request u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPReleaseHTTPRequestFn(bridge.sym('SteamAPI_ISteamHTTP_ReleaseHTTPRequest')!)
	return func(http, request)
}

// get_http_download_progress_pct returns the download progress of an HTTP request.
pub fn get_http_download_progress_pct(request u32) !f32 {
	http := steam_http()!
	mut percent := f32(0)
	func := SteamAPIISteamHTTPGetHTTPDownloadProgressPctFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPDownloadProgressPct')!)
	if !func(http, request, &percent) {
		return error('Steam HTTP download progress is unavailable')
	}
	return percent
}

// set_http_request_raw_post_body sets the raw POST body of an HTTP request.
pub fn set_http_request_raw_post_body(request u32, content_type string, body []u8) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestRawPostBodyFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestRawPostBody')!)
	payload := if body.len > 0 { body.data } else { &u8(unsafe { nil }) }
	return func(http, request, content_type.str, payload, u32(body.len))
}

// create_http_cookie_container creates an HTTP cookie container.
pub fn create_http_cookie_container(allow_responses_to_modify bool) !u32 {
	http := steam_http()!
	func := SteamAPIISteamHTTPCreateCookieContainerFn(bridge.sym('SteamAPI_ISteamHTTP_CreateCookieContainer')!)
	handle := func(http, allow_responses_to_modify)
	if handle == http_cookie_invalid {
		return error('Steam HTTP cookie container could not be created')
	}
	return handle
}

// release_http_cookie_container releases an HTTP cookie container.
pub fn release_http_cookie_container(container u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPReleaseCookieContainerFn(bridge.sym('SteamAPI_ISteamHTTP_ReleaseCookieContainer')!)
	return func(http, container)
}

// set_http_cookie adds a cookie to an HTTP cookie container.
pub fn set_http_cookie(container u32, host string, url string, cookie string) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetCookieFn(bridge.sym('SteamAPI_ISteamHTTP_SetCookie')!)
	return func(http, container, host.str, url.str, cookie.str)
}

// set_http_request_cookie_container assigns a cookie container to an HTTP request.
pub fn set_http_request_cookie_container(request u32, container u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestCookieContainerFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestCookieContainer')!)
	return func(http, request, container)
}

// set_http_request_user_agent_info appends extra user agent text to an HTTP request.
pub fn set_http_request_user_agent_info(request u32, info string) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestUserAgentInfoFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestUserAgentInfo')!)
	return func(http, request, info.str)
}

// set_http_request_requires_verified_certificate toggles TLS certificate checks for an HTTP request.
pub fn set_http_request_requires_verified_certificate(request u32, require bool) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestRequiresVerifiedCertificateFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestRequiresVerifiedCertificate')!)
	return func(http, request, require)
}

// set_http_request_absolute_timeout_ms sets the absolute timeout of an HTTP request in milliseconds.
pub fn set_http_request_absolute_timeout_ms(request u32, timeout_ms u32) !bool {
	http := steam_http()!
	func := SteamAPIISteamHTTPSetHTTPRequestAbsoluteTimeoutMSFn(bridge.sym('SteamAPI_ISteamHTTP_SetHTTPRequestAbsoluteTimeoutMS')!)
	return func(http, request, timeout_ms)
}

// get_http_request_was_timed_out reports whether an HTTP request failed because it timed out.
pub fn get_http_request_was_timed_out(request u32) !bool {
	http := steam_http()!
	mut timed_out := false
	func := SteamAPIISteamHTTPGetHTTPRequestWasTimedOutFn(bridge.sym('SteamAPI_ISteamHTTP_GetHTTPRequestWasTimedOut')!)
	if !func(http, request, &timed_out) {
		return error('Steam HTTP timeout state is unavailable')
	}
	return timed_out
}

fn steam_http() !voidptr {
	func := SteamAPISteamHTTPFn(bridge.sym('SteamAPI_SteamHTTP_v003')!)
	http := func()
	if isnil(http) {
		return error('Steam is not initialized')
	}
	return http
}
