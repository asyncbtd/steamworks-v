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

fn test_html_surface_api_requires_initialize() {
	if is_ready() {
		shutdown()
	}
	if _ := init_html_surface() {
		assert false, 'init_html_surface should fail before initialize'
	}
	if _ := shutdown_html_surface() {
		assert false, 'shutdown_html_surface should fail before initialize'
	}
	if _ := create_html_browser('steamworks-v', '') {
		assert false, 'create_html_browser should fail before initialize'
	}
	if _ := remove_html_browser(0) {
		assert false, 'remove_html_browser should fail before initialize'
	}
	if _ := load_html_url(0, 'about:blank', '') {
		assert false, 'load_html_url should fail before initialize'
	}
	if _ := set_html_browser_size(0, 640, 480) {
		assert false, 'set_html_browser_size should fail before initialize'
	}
	if _ := stop_html_load(0) {
		assert false, 'stop_html_load should fail before initialize'
	}
	if _ := reload_html_browser(0) {
		assert false, 'reload_html_browser should fail before initialize'
	}
	if _ := html_browser_go_back(0) {
		assert false, 'html_browser_go_back should fail before initialize'
	}
	if _ := html_browser_go_forward(0) {
		assert false, 'html_browser_go_forward should fail before initialize'
	}
	if _ := add_html_header(0, 'X-Test', '1') {
		assert false, 'add_html_header should fail before initialize'
	}
	if _ := execute_html_javascript(0, 'void 0') {
		assert false, 'execute_html_javascript should fail before initialize'
	}
	if _ := html_mouse_up(0, html_mouse_button_left) {
		assert false, 'html_mouse_up should fail before initialize'
	}
	if _ := html_mouse_down(0, html_mouse_button_left) {
		assert false, 'html_mouse_down should fail before initialize'
	}
	if _ := html_mouse_double_click(0, html_mouse_button_left) {
		assert false, 'html_mouse_double_click should fail before initialize'
	}
	if _ := html_mouse_move(0, 0, 0) {
		assert false, 'html_mouse_move should fail before initialize'
	}
	if _ := html_mouse_wheel(0, 1) {
		assert false, 'html_mouse_wheel should fail before initialize'
	}
	if _ := html_key_down(0, 65, html_key_modifier_none, false) {
		assert false, 'html_key_down should fail before initialize'
	}
	if _ := html_key_up(0, 65, html_key_modifier_none) {
		assert false, 'html_key_up should fail before initialize'
	}
	if _ := html_key_char(0, 65, html_key_modifier_none) {
		assert false, 'html_key_char should fail before initialize'
	}
	if _ := set_html_horizontal_scroll(0, 0) {
		assert false, 'set_html_horizontal_scroll should fail before initialize'
	}
	if _ := set_html_vertical_scroll(0, 0) {
		assert false, 'set_html_vertical_scroll should fail before initialize'
	}
	if _ := set_html_key_focus(0, true) {
		assert false, 'set_html_key_focus should fail before initialize'
	}
	if _ := view_html_source(0) {
		assert false, 'view_html_source should fail before initialize'
	}
	if _ := copy_html_to_clipboard(0) {
		assert false, 'copy_html_to_clipboard should fail before initialize'
	}
	if _ := paste_html_from_clipboard(0) {
		assert false, 'paste_html_from_clipboard should fail before initialize'
	}
	if _ := find_html_text(0, 'steam', false, false) {
		assert false, 'find_html_text should fail before initialize'
	}
	if _ := stop_html_find(0) {
		assert false, 'stop_html_find should fail before initialize'
	}
	if _ := get_html_link_at_position(0, 0, 0) {
		assert false, 'get_html_link_at_position should fail before initialize'
	}
	if _ := set_html_cookie('localhost', 'k', 'v', '/', 0, false, false) {
		assert false, 'set_html_cookie should fail before initialize'
	}
	if _ := set_html_page_scale_factor(0, 1, 0, 0) {
		assert false, 'set_html_page_scale_factor should fail before initialize'
	}
	if _ := set_html_background_mode(0, false) {
		assert false, 'set_html_background_mode should fail before initialize'
	}
	if _ := set_html_dpi_scaling_factor(0, 1) {
		assert false, 'set_html_dpi_scaling_factor should fail before initialize'
	}
	if _ := open_html_developer_tools(0) {
		assert false, 'open_html_developer_tools should fail before initialize'
	}
	if _ := allow_html_start_request(0, true) {
		assert false, 'allow_html_start_request should fail before initialize'
	}
	if _ := html_js_dialog_response(0, true) {
		assert false, 'html_js_dialog_response should fail before initialize'
	}
	if _ := html_file_load_dialog_response(0, []string{}) {
		assert false, 'html_file_load_dialog_response should fail before initialize'
	}
}

fn test_html_browser_ready_parses_payload() {
	mut data := []u8{len: 4}
	browser := u32(9)
	unsafe {
		*(&u32(data.data)) = browser
	}
	callback := Callback{
		id:   callback_html_browser_ready
		data: data
	}
	parsed := callback.html_browser_ready() or {
		assert false, 'html_browser_ready should parse a 4-byte payload'
		return
	}
	assert parsed.browser == browser
}

fn test_html_start_request_parses_stabilized_payload() {
	mut data := []u8{len: 32}
	url := 'https://example.com'
	unsafe {
		*(&u32(data.data)) = 3
		*(&u64(u64(data.data) + 4)) = 32
	}
	data << url.bytes()
	data << u8(0)
	callback := Callback{
		id:   callback_html_start_request
		data: data
	}
	parsed := callback.html_start_request() or {
		assert false, 'html_start_request should parse a stabilized payload'
		return
	}
	assert parsed.browser == 3
	assert parsed.url == url
}

fn test_html_finished_request_parses_stabilized_payload() {
	mut data := []u8{len: 20}
	url := 'data:text/html,ok'
	title := 'steamworks-v'
	unsafe {
		*(&u32(data.data)) = 5
		*(&u64(u64(data.data) + 4)) = 20
		*(&u64(u64(data.data) + 12)) = 20 + u64(url.len) + 1
	}
	data << url.bytes()
	data << u8(0)
	data << title.bytes()
	data << u8(0)
	callback := Callback{
		id:   callback_html_finished_request
		data: data
	}
	parsed := callback.html_finished_request() or {
		assert false, 'html_finished_request should parse a stabilized payload'
		return
	}
	assert parsed.browser == 5
	assert parsed.url == url
	assert parsed.page_title == title
}

fn test_html_needs_paint_parses_stabilized_payload() {
	mut data := []u8{len: 52}
	unsafe {
		*(&u32(data.data)) = 4
		*(&u64(u64(data.data) + 4)) = 52
		*(&u32(u64(data.data) + 12)) = 1
		*(&u32(u64(data.data) + 16)) = 1
	}
	data << [u8(1), 2, 3, 4]
	callback := Callback{
		id:   callback_html_needs_paint
		data: data
	}
	parsed := callback.html_needs_paint() or {
		assert false, 'html_needs_paint should parse a stabilized payload'
		return
	}
	assert parsed.browser == 4
	assert parsed.wide == 1
	assert parsed.tall == 1
	assert parsed.bgra == [u8(1), 2, 3, 4]
}
