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

#include <stdint.h>

#include "native.h"

typedef uint32_t (*steam_app_ticket_get_ownership_data_fn)(void *self, uint32_t app_id, void *buffer, uint32_t buffer_len, uint32_t *app_id_offset, uint32_t *steam_id_offset, uint32_t *signature_offset, uint32_t *signature_len);

uint32_t steam_app_ticket_get_ownership_data(void *iface, uint32_t app_id, void *buffer, uint32_t buffer_len, uint32_t *app_id_offset, uint32_t *steam_id_offset, uint32_t *signature_offset, uint32_t *signature_len) {
	if (iface == 0) {
		return 0;
	}
	void **vtable = *(void ***)iface;
	if (vtable == 0 || vtable[0] == 0) {
		return 0;
	}
	return ((steam_app_ticket_get_ownership_data_fn)vtable[0])(iface, app_id, buffer, buffer_len, app_id_offset, steam_id_offset, signature_offset, signature_len);
}
