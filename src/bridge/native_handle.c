#include "native.h"

static void *steam_native_handle_value;

void steam_native_set_handle(void *handle) {
	steam_native_handle_value = handle;
}

void *steam_native_handle(void) {
	return steam_native_handle_value;
}
