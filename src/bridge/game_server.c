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
#include <string.h>

#include "native.h"

#pragma pack(push, 1)
typedef struct {
	union {
		uint32_t ipv4;
		uint8_t ipv6[16];
	};
	int32_t kind;
} steam_ip_address;
#pragma pack(pop)

typedef steam_ip_address (*steam_game_server_get_public_ip_fn)(void *self);
typedef void (*steam_client_set_local_ip_binding_fn)(void *self, const steam_ip_address *addr, uint16_t port);

const char *steam_game_server_interface_versions(void) {
	return "SteamUtils011\0"
		"SteamNetworkingUtils004\0"
		"SteamGameServer015\0"
		"SteamGameServerStats001\0"
		"STEAMHTTP_INTERFACE_VERSION003\0"
		"STEAMINVENTORY_INTERFACE_V003\0"
		"SteamNetworking006\0"
		"SteamNetworkingMessages002\0"
		"SteamNetworkingSockets013\0"
		"STEAMUGC_INTERFACE_VERSION021\0";
}

void steam_ip_address_set_ipv4(void *addr, uint32_t ip) {
	steam_ip_address *parsed = (steam_ip_address *)addr;
	if (parsed == 0) {
		return;
	}
	memset(parsed, 0, sizeof(*parsed));
	parsed->ipv4 = ip;
	parsed->kind = 0;
}

void steam_ip_address_get(const void *addr, uint32_t *ipv4, uint8_t *ipv6, int32_t *kind) {
	const steam_ip_address *parsed = (const steam_ip_address *)addr;
	if (parsed == 0) {
		return;
	}
	if (ipv4 != 0) {
		*ipv4 = parsed->ipv4;
	}
	if (ipv6 != 0) {
		memcpy(ipv6, parsed->ipv6, 16);
	}
	if (kind != 0) {
		*kind = parsed->kind;
	}
}

void steam_game_server_get_public_ip(void *fn, void *self, uint32_t *ipv4, uint8_t *ipv6, int32_t *kind) {
	if (fn == 0 || self == 0) {
		return;
	}
	steam_ip_address addr = ((steam_game_server_get_public_ip_fn)fn)(self);
	steam_ip_address_get(&addr, ipv4, ipv6, kind);
}

void steam_client_set_local_ip_binding(void *fn, void *self, uint32_t ipv4, const uint8_t *ipv6, int32_t kind, uint16_t port) {
	if (fn == 0 || self == 0) {
		return;
	}
	steam_ip_address addr;
	memset(&addr, 0, sizeof(addr));
	addr.kind = kind;
	if (kind == 1 && ipv6 != 0) {
		memcpy(addr.ipv6, ipv6, 16);
	} else {
		addr.ipv4 = ipv4;
	}
	((steam_client_set_local_ip_binding_fn)fn)(self, &addr, port);
}
