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

// html_browser_invalid is the invalid HTML browser handle.
pub const html_browser_invalid = u32(0)
// html_mouse_button_left is the left HTML mouse button.
pub const html_mouse_button_left = 0
// html_mouse_button_right is the right HTML mouse button.
pub const html_mouse_button_right = 1
// html_mouse_button_middle is the middle HTML mouse button.
pub const html_mouse_button_middle = 2
// html_key_modifier_none means no HTML key modifiers are held.
pub const html_key_modifier_none = 0
// html_key_modifier_alt means the Alt key is held.
pub const html_key_modifier_alt = 1
// html_key_modifier_ctrl means the Ctrl key is held.
pub const html_key_modifier_ctrl = 2
// html_key_modifier_shift means the Shift key is held.
pub const html_key_modifier_shift = 4
// html_mouse_cursor_arrow is the default HTML arrow cursor.
pub const html_mouse_cursor_arrow = 2
// html_mouse_cursor_hand is the HTML hand cursor.
pub const html_mouse_cursor_hand = 20

type SteamAPISteamHTMLSurfaceFn = fn () voidptr
type SteamAPIISteamHTMLSurfaceInitFn = fn (voidptr) bool
type SteamAPIISteamHTMLSurfaceCreateBrowserFn = fn (voidptr, &char, &char) u64
type SteamAPIISteamHTMLSurfaceRemoveBrowserFn = fn (voidptr, u32)
type SteamAPIISteamHTMLSurfaceLoadURLFn = fn (voidptr, u32, &char, &char)
type SteamAPIISteamHTMLSurfaceSetSizeFn = fn (voidptr, u32, u32, u32)
type SteamAPIISteamHTMLSurfaceBrowserFn = fn (voidptr, u32)
type SteamAPIISteamHTMLSurfaceAddHeaderFn = fn (voidptr, u32, &char, &char)
type SteamAPIISteamHTMLSurfaceExecuteJavascriptFn = fn (voidptr, u32, &char)
type SteamAPIISteamHTMLSurfaceMouseButtonFn = fn (voidptr, u32, i32)
type SteamAPIISteamHTMLSurfaceMouseMoveFn = fn (voidptr, u32, i32, i32)
type SteamAPIISteamHTMLSurfaceMouseWheelFn = fn (voidptr, u32, i32)
type SteamAPIISteamHTMLSurfaceKeyDownFn = fn (voidptr, u32, u32, i32, bool)
type SteamAPIISteamHTMLSurfaceKeyUpFn = fn (voidptr, u32, u32, i32)
type SteamAPIISteamHTMLSurfaceKeyCharFn = fn (voidptr, u32, u32, i32)
type SteamAPIISteamHTMLSurfaceSetScrollFn = fn (voidptr, u32, u32)
type SteamAPIISteamHTMLSurfaceSetKeyFocusFn = fn (voidptr, u32, bool)
type SteamAPIISteamHTMLSurfaceFindFn = fn (voidptr, u32, &char, bool, bool)
type SteamAPIISteamHTMLSurfaceGetLinkAtPositionFn = fn (voidptr, u32, i32, i32)
type SteamAPIISteamHTMLSurfaceSetCookieFn = fn (voidptr, &char, &char, &char, &char, u32, bool, bool)
type SteamAPIISteamHTMLSurfaceSetPageScaleFactorFn = fn (voidptr, u32, f32, i32, i32)
type SteamAPIISteamHTMLSurfaceSetBackgroundModeFn = fn (voidptr, u32, bool)
type SteamAPIISteamHTMLSurfaceSetDPIScalingFactorFn = fn (voidptr, u32, f32)
type SteamAPIISteamHTMLSurfaceAllowStartRequestFn = fn (voidptr, u32, bool)
type SteamAPIISteamHTMLSurfaceJSDialogResponseFn = fn (voidptr, u32, bool)
type SteamAPIISteamHTMLSurfaceFileLoadDialogResponseFn = fn (voidptr, u32, voidptr)

// init_html_surface starts the Steam HTML surface interface.
pub fn init_html_surface() !bool {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceInitFn(bridge.sym('SteamAPI_ISteamHTMLSurface_Init')!)
	return func(html)
}

// shutdown_html_surface stops the Steam HTML surface interface.
pub fn shutdown_html_surface() !bool {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceInitFn(bridge.sym('SteamAPI_ISteamHTMLSurface_Shutdown')!)
	return func(html)
}

// create_html_browser creates an HTML browser and returns the async call handle.
pub fn create_html_browser(user_agent string, user_css string) !u64 {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceCreateBrowserFn(bridge.sym('SteamAPI_ISteamHTMLSurface_CreateBrowser')!)
	user_agent_ptr := if user_agent == '' { &char(unsafe { nil }) } else { user_agent.str }
	user_css_ptr := if user_css == '' { &char(unsafe { nil }) } else { user_css.str }
	call := func(html, user_agent_ptr, user_css_ptr)
	if call == 0 {
		return error('Steam HTML browser could not be created')
	}
	return call
}

// remove_html_browser destroys an HTML browser.
pub fn remove_html_browser(browser u32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceRemoveBrowserFn(bridge.sym('SteamAPI_ISteamHTMLSurface_RemoveBrowser')!)
	func(html, browser)
}

// load_html_url navigates an HTML browser to a URL.
pub fn load_html_url(browser u32, url string, post_data string) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceLoadURLFn(bridge.sym('SteamAPI_ISteamHTMLSurface_LoadURL')!)
	post_ptr := if post_data == '' { &char(unsafe { nil }) } else { post_data.str }
	func(html, browser, url.str, post_ptr)
}

// set_html_browser_size sets the HTML browser surface size in pixels.
pub fn set_html_browser_size(browser u32, width u32, height u32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetSizeFn(bridge.sym('SteamAPI_ISteamHTMLSurface_SetSize')!)
	func(html, browser, width, height)
}

// stop_html_load stops the current HTML page load.
pub fn stop_html_load(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_StopLoad', browser)!
}

// reload_html_browser reloads the current HTML page.
pub fn reload_html_browser(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_Reload', browser)!
}

// html_browser_go_back navigates back in the HTML browser history.
pub fn html_browser_go_back(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_GoBack', browser)!
}

// html_browser_go_forward navigates forward in the HTML browser history.
pub fn html_browser_go_forward(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_GoForward', browser)!
}

// add_html_header adds a request header to an HTML browser.
pub fn add_html_header(browser u32, key string, value string) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceAddHeaderFn(bridge.sym('SteamAPI_ISteamHTMLSurface_AddHeader')!)
	func(html, browser, key.str, value.str)
}

// execute_html_javascript runs JavaScript in the current HTML page.
pub fn execute_html_javascript(browser u32, script string) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceExecuteJavascriptFn(bridge.sym('SteamAPI_ISteamHTMLSurface_ExecuteJavascript')!)
	func(html, browser, script.str)
}

// html_mouse_up sends a mouse button release to an HTML browser.
pub fn html_mouse_up(browser u32, button i32) ! {
	html_mouse_button('SteamAPI_ISteamHTMLSurface_MouseUp', browser, button)!
}

// html_mouse_down sends a mouse button press to an HTML browser.
pub fn html_mouse_down(browser u32, button i32) ! {
	html_mouse_button('SteamAPI_ISteamHTMLSurface_MouseDown', browser, button)!
}

// html_mouse_double_click sends a mouse double-click to an HTML browser.
pub fn html_mouse_double_click(browser u32, button i32) ! {
	html_mouse_button('SteamAPI_ISteamHTMLSurface_MouseDoubleClick', browser, button)!
}

// html_mouse_move sends a mouse move to an HTML browser.
pub fn html_mouse_move(browser u32, x int, y int) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceMouseMoveFn(bridge.sym('SteamAPI_ISteamHTMLSurface_MouseMove')!)
	func(html, browser, x, y)
}

// html_mouse_wheel sends a mouse wheel delta to an HTML browser.
pub fn html_mouse_wheel(browser u32, delta i32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceMouseWheelFn(bridge.sym('SteamAPI_ISteamHTMLSurface_MouseWheel')!)
	func(html, browser, delta)
}

// html_key_down sends a key press to an HTML browser.
pub fn html_key_down(browser u32, native_key_code u32, modifiers i32, system_key bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceKeyDownFn(bridge.sym('SteamAPI_ISteamHTMLSurface_KeyDown')!)
	func(html, browser, native_key_code, modifiers, system_key)
}

// html_key_up sends a key release to an HTML browser.
pub fn html_key_up(browser u32, native_key_code u32, modifiers i32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceKeyUpFn(bridge.sym('SteamAPI_ISteamHTMLSurface_KeyUp')!)
	func(html, browser, native_key_code, modifiers)
}

// html_key_char sends a Unicode character to an HTML browser.
pub fn html_key_char(browser u32, unicode_char u32, modifiers i32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceKeyCharFn(bridge.sym('SteamAPI_ISteamHTMLSurface_KeyChar')!)
	func(html, browser, unicode_char, modifiers)
}

// set_html_horizontal_scroll sets the HTML browser horizontal scroll in pixels.
pub fn set_html_horizontal_scroll(browser u32, scroll u32) ! {
	html_scroll('SteamAPI_ISteamHTMLSurface_SetHorizontalScroll', browser, scroll)!
}

// set_html_vertical_scroll sets the HTML browser vertical scroll in pixels.
pub fn set_html_vertical_scroll(browser u32, scroll u32) ! {
	html_scroll('SteamAPI_ISteamHTMLSurface_SetVerticalScroll', browser, scroll)!
}

// set_html_key_focus sets whether an HTML browser has keyboard focus.
pub fn set_html_key_focus(browser u32, has_focus bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetKeyFocusFn(bridge.sym('SteamAPI_ISteamHTMLSurface_SetKeyFocus')!)
	func(html, browser, has_focus)
}

// view_html_source opens the current HTML page source in a local editor.
pub fn view_html_source(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_ViewSource', browser)!
}

// copy_html_to_clipboard copies the selected HTML text to the clipboard.
pub fn copy_html_to_clipboard(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_CopyToClipboard', browser)!
}

// paste_html_from_clipboard pastes clipboard text into the current HTML page.
pub fn paste_html_from_clipboard(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_PasteFromClipboard', browser)!
}

// find_html_text searches for text in the current HTML page.
pub fn find_html_text(browser u32, search string, currently_in_find bool, reverse bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceFindFn(bridge.sym('SteamAPI_ISteamHTMLSurface_Find')!)
	func(html, browser, search.str, currently_in_find, reverse)
}

// stop_html_find cancels the current HTML page search.
pub fn stop_html_find(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_StopFind', browser)!
}

// get_html_link_at_position requests the link at a pixel position in an HTML browser.
pub fn get_html_link_at_position(browser u32, x int, y int) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceGetLinkAtPositionFn(bridge.sym('SteamAPI_ISteamHTMLSurface_GetLinkAtPosition')!)
	func(html, browser, x, y)
}

// set_html_cookie sets a cookie for an HTML hostname.
pub fn set_html_cookie(hostname string, key string, value string, path string, expires u32, secure bool, http_only bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetCookieFn(bridge.sym('SteamAPI_ISteamHTMLSurface_SetCookie')!)
	func(html, hostname.str, key.str, value.str, path.str, expires, secure, http_only)
}

// set_html_page_scale_factor zooms an HTML page around a pixel point.
pub fn set_html_page_scale_factor(browser u32, zoom f32, point_x int, point_y int) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetPageScaleFactorFn(bridge.sym('SteamAPI_ISteamHTMLSurface_SetPageScaleFactor')!)
	func(html, browser, zoom, point_x, point_y)
}

// set_html_background_mode enables or disables HTML background throttling.
pub fn set_html_background_mode(browser u32, background_mode bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetBackgroundModeFn(bridge.sym('SteamAPI_ISteamHTMLSurface_SetBackgroundMode')!)
	func(html, browser, background_mode)
}

// set_html_dpi_scaling_factor sets the HTML browser DPI scale.
pub fn set_html_dpi_scaling_factor(browser u32, dpi_scaling f32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetDPIScalingFactorFn(bridge.sym('SteamAPI_ISteamHTMLSurface_SetDPIScalingFactor')!)
	func(html, browser, dpi_scaling)
}

// open_html_developer_tools opens HTML developer tools for a browser.
pub fn open_html_developer_tools(browser u32) ! {
	html_browser_call('SteamAPI_ISteamHTMLSurface_OpenDeveloperTools', browser)!
}

// allow_html_start_request allows or denies a pending HTML navigation request.
pub fn allow_html_start_request(browser u32, allowed bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceAllowStartRequestFn(bridge.sym('SteamAPI_ISteamHTMLSurface_AllowStartRequest')!)
	func(html, browser, allowed)
}

// html_js_dialog_response answers a JavaScript alert or confirm dialog.
pub fn html_js_dialog_response(browser u32, result bool) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceJSDialogResponseFn(bridge.sym('SteamAPI_ISteamHTMLSurface_JSDialogResponse')!)
	func(html, browser, result)
}

// html_file_load_dialog_response answers an HTML file open dialog.
pub fn html_file_load_dialog_response(browser u32, selected_files []string) ! {
	html := steam_html_surface()!
	mut keep := []voidptr{cap: selected_files.len + 1}
	for value in selected_files {
		keep << voidptr(value.str)
	}
	keep << voidptr(unsafe { nil })
	func := SteamAPIISteamHTMLSurfaceFileLoadDialogResponseFn(bridge.sym('SteamAPI_ISteamHTMLSurface_FileLoadDialogResponse')!)
	func(html, browser, keep.data)
}

fn steam_html_surface() !voidptr {
	func := SteamAPISteamHTMLSurfaceFn(bridge.sym('SteamAPI_SteamHTMLSurface_v005')!)
	html := func()
	if isnil(html) {
		return error('Steam is not initialized')
	}
	return html
}

fn html_browser_call(symbol string, browser u32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceBrowserFn(bridge.sym(symbol)!)
	func(html, browser)
}

fn html_mouse_button(symbol string, browser u32, button i32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceMouseButtonFn(bridge.sym(symbol)!)
	func(html, browser, button)
}

fn html_scroll(symbol string, browser u32, scroll u32) ! {
	html := steam_html_surface()!
	func := SteamAPIISteamHTMLSurfaceSetScrollFn(bridge.sym(symbol)!)
	func(html, browser, scroll)
}
