#include <stdint.h>

#pragma pack(push, 4)
typedef struct {
	int32_t m_eType;
	uint64_t m_ulLocationID;
} steam_party_beacon_location;
#pragma pack(pop)

typedef int (*steam_parties_get_beacon_location_data_fn)(void *, steam_party_beacon_location, int32_t, char *, int32_t);

int steam_parties_get_beacon_location_data(void *fn, void *self, int32_t kind, uint64_t location_id, int32_t data, char *out, int32_t out_len) {
	steam_party_beacon_location location;
	location.m_eType = kind;
	location.m_ulLocationID = location_id;
#if defined(__linux__) && defined(__x86_64__)
	uint64_t loc0 = 0;
	uint32_t loc1 = 0;
	int result = 0;
	__builtin_memcpy(&loc0, &location, 8);
	__builtin_memcpy(&loc1, ((char *)&location) + 8, 4);
	__asm__ volatile (
		"movq %%rsp, %%r11\n\t"
		"andq $-16, %%rsp\n\t"
		"subq $16, %%rsp\n\t"
		"movq %[loc0], %%rax\n\t"
		"movq %%rax, (%%rsp)\n\t"
		"movl %[loc1], %%eax\n\t"
		"movl %%eax, 8(%%rsp)\n\t"
		"movq %[self], %%rdi\n\t"
		"movl %[data], %%esi\n\t"
		"movq %[out], %%rdx\n\t"
		"movl %[out_len], %%ecx\n\t"
		"call *%[fn]\n\t"
		"movq %%r11, %%rsp\n\t"
		"movl %%eax, %[result]\n\t"
		: [result] "=m" (result)
		: [fn] "m" (fn),
		  [self] "m" (self),
		  [loc0] "m" (loc0),
		  [loc1] "m" (loc1),
		  [data] "m" (data),
		  [out] "m" (out),
		  [out_len] "m" (out_len)
		: "rax", "rdi", "rsi", "rdx", "rcx", "r8", "r9", "r10", "r11", "memory", "cc"
	);
	return result;
#else
	steam_parties_get_beacon_location_data_fn get = (steam_parties_get_beacon_location_data_fn)fn;
	return get(self, location, data, out, out_len);
#endif
}
