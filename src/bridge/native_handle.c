/*
 * Copyright 2026 Timofey Brukhanchik
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#include "native.h"

static void *steam_native_handle_value;
static void *steam_encrypted_ticket_handle_value;

void steam_native_set_handle(void *handle) {
	steam_native_handle_value = handle;
}

void *steam_native_handle(void) {
	return steam_native_handle_value;
}

void steam_encrypted_ticket_set_handle(void *handle) {
	steam_encrypted_ticket_handle_value = handle;
}

void *steam_encrypted_ticket_handle(void) {
	return steam_encrypted_ticket_handle_value;
}
