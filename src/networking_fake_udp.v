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

type SteamAPIISteamNetworkingFakeUDPPortDestroyFakeUDPPortFn = fn (voidptr)
type SteamAPIISteamNetworkingFakeUDPPortSendMessageToFakeIPFn = fn (voidptr, voidptr, voidptr, u32, i32) i32
type SteamAPIISteamNetworkingFakeUDPPortReceiveMessagesFn = fn (voidptr, voidptr, i32) i32
type SteamAPIISteamNetworkingFakeUDPPortScheduleCleanupFn = fn (voidptr, voidptr)

// destroy_fake_udp_port destroys a FakeUDP port object.
pub fn destroy_fake_udp_port(port u64) ! {
	handle := fake_udp_port(port)!
	func := SteamAPIISteamNetworkingFakeUDPPortDestroyFakeUDPPortFn(bridge.sym('SteamAPI_ISteamNetworkingFakeUDPPort_DestroyFakeUDPPort')!)
	func(handle)
}

// send_message_to_fake_ip sends a datagram to a FakeIP address.
pub fn send_message_to_fake_ip(port u64, addr NetworkingIPAddr, data []u8, send_flags i32) !i32 {
	if data.len == 0 {
		return error('Steam FakeUDP message needs payload data')
	}
	handle := fake_udp_port(port)!
	raw_addr := pack_networking_ip_addr(addr)
	func := SteamAPIISteamNetworkingFakeUDPPortSendMessageToFakeIPFn(bridge.sym('SteamAPI_ISteamNetworkingFakeUDPPort_SendMessageToFakeIP')!)
	return func(handle, raw_addr.data, data.data, u32(data.len), send_flags)
}

// receive_fake_udp_messages receives datagrams from a FakeUDP port.
pub fn receive_fake_udp_messages(port u64, max_messages int) ![]NetworkingMessage {
	handle := fake_udp_port(port)!
	limit := if max_messages > 0 { max_messages } else { net_receive_batch }
	mut ptrs := []voidptr{cap: limit}
	for _ in 0 .. limit {
		ptrs << voidptr(unsafe { nil })
	}
	func := SteamAPIISteamNetworkingFakeUDPPortReceiveMessagesFn(bridge.sym('SteamAPI_ISteamNetworkingFakeUDPPort_ReceiveMessages')!)
	count := func(handle, ptrs.data, limit)
	if count <= 0 {
		return []NetworkingMessage{}
	}
	return copy_networking_messages(ptrs, count)
}

// schedule_fake_udp_cleanup schedules cleanup of a FakeUDP peer connection.
pub fn schedule_fake_udp_cleanup(port u64, addr NetworkingIPAddr) ! {
	handle := fake_udp_port(port)!
	raw_addr := pack_networking_ip_addr(addr)
	func := SteamAPIISteamNetworkingFakeUDPPortScheduleCleanupFn(bridge.sym('SteamAPI_ISteamNetworkingFakeUDPPort_ScheduleCleanup')!)
	func(handle, raw_addr.data)
}

fn fake_udp_port(port u64) !voidptr {
	if port == 0 {
		return error('Steam FakeUDP port handle is invalid')
	}
	if !is_ready() {
		return error('Steam is not initialized')
	}
	return voidptr(port)
}
