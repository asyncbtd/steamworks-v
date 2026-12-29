# Steamworks V

Steamworks API bindings for V

- [How It Works](#how-it-works)
- [Supported Versions](#supported-versions)
- [Usage](#usage)
- [Getting Started](#getting-started)
- [Compile from source](#compile-from-source)
- [V Version](#v-version)
- [License](#license)
- [Contact Us](#contact-us)

## How It Works

The game imports `asyncbtd.steamworks` and calls the Steamworks API from V. The module loads Valve libraries at runtime:

| Platform    | Steam API            | Encrypted app tickets            |
| ----------- | -------------------- | -------------------------------- |
| Linux       | `libsteam_api.so`    | `libsdkencryptedappticket.so`    |
| macOS       | `libsteam_api.dylib` | `libsdkencryptedappticket.dylib` |
| Windows x64 | `steam_api64.dll`    | `sdkencryptedappticket64.dll`    |
| Windows x86 | `steam_api.dll`      | `sdkencryptedappticket.dll`      |

Each library is searched in this order:

1. The executable directory
2. The current working directory
3. The SDK path under `$STEAMWORKS_SDK`: `redistributable_bin/<platform>/` for Steam API, `public/steam/lib/<platform>/` for encrypted app tickets
4. The library name on the system loader path

Encrypted app ticket functions load the second library only when those APIs are used.

## Supported Versions

Each row is a Steamworks SDK release. `Supported` means this module is built and tested against that SDK.

| Steamworks SDK | Steamworks V |
| -------------- | ------------ |
| 1.65           | Supported    |

Current Steamworks interface methods from `steam_api.json` are listed in [COVERAGE.md](COVERAGE.md).

## Usage

```v
import asyncbtd.steamworks

fn main() {
	if steamworks.restart_app_if_necessary(480) {
		exit(0)
	}
	steamworks.initialize() or {
		eprintln(err)
		exit(1)
	}
	defer {
		steamworks.shutdown()
	}

	println(steamworks.get_persona_name() or { panic(err) })
	println(steamworks.get_user_id() or { panic(err) })

	for _ in 0 .. 60 {
		steamworks.run_callbacks()
		for {
			callback := steamworks.next_callback() or { break }
			if parsed := callback.game_overlay_activated() {
				println('overlay active: ${parsed.active}')
			}
		}
	}
}
```

- `restart_app_if_necessary` asks Steam to relaunch the process when it was started outside the client. Exit immediately when it returns `true`.
- `initialize` must succeed before any other Steamworks call. It uses `SteamAPI_InitFlat`.
- `run_callbacks` belongs in the game loop. Drain `next_callback` after each call.
- Matchmaking server lists use a separate queue: `next_server_list_event`, `next_server_ping_event`, `next_server_players_event`, `next_server_rules_event`, `next_server_friends_event`.
- Steam Input action events and warning messages use `next_input_action_event` and `next_warning_message`.
- A dedicated server calls `initialize_game_server`, then `log_on_game_server` or `log_on_game_server_anonymous`. `run_callbacks` also drains the game server pipe. Shut the server down with `shutdown_game_server`.
- `get_app_ownership_ticket_data` returns the signed ownership ticket for an App ID.
- Encrypted ticket helpers need the publisher key and the encrypted app ticket library.

## Getting Started

### 1. Install this module

```bash
v install asyncbtd.steamworks
```

The game `v.mod` lists the dependency, and sources import `asyncbtd.steamworks`.

### 2. Provide the Steam redistributable

Download the [Steamworks SDK](https://partner.steamgames.com/downloads/list) and copy the library for your platform next to the game executable:

| Platform    | Next to the executable | Copy from the SDK                                |
| ----------- | ---------------------- | ------------------------------------------------ |
| Linux x64   | `libsteam_api.so`      | `redistributable_bin/linux64/libsteam_api.so`    |
| Linux x86   | `libsteam_api.so`      | `redistributable_bin/linux32/libsteam_api.so`    |
| Linux arm64 | `libsteam_api.so`      | `redistributable_bin/linuxarm64/libsteam_api.so` |
| macOS       | `libsteam_api.dylib`   | `redistributable_bin/osx/libsteam_api.dylib`     |
| Windows x64 | `steam_api64.dll`      | `redistributable_bin/win64/steam_api64.dll`      |
| Windows x86 | `steam_api.dll`        | `redistributable_bin/steam_api.dll`              |

If the game decrypts encrypted app tickets, also copy the matching `sdkencryptedappticket` library from `public/steam/lib/<platform>/`.

During development you can also set `STEAMWORKS_SDK` to the unpacked SDK root. Ship the Steam library with the game.

### 3. Run Steam and set the App ID

The Steam client must be running, logged in, and using the same OS user as the game.

While developing, put `steam_appid.txt` in the working directory. The file contains only the App ID:

```
480
```

Steam also accepts this file next to the executable when the process was not launched from the client. Remove `steam_appid.txt` from depot builds.

### 4. Build and run

From the game directory:

```bash
v run .
```

`initialize` fails when the native library is missing, Steam is closed, or the App ID is unknown.

## Compile from source

```bash
git clone https://github.com/asyncbtd/steamworks-v.git
cd steamworks-v
v test src
```

The module sources live in `src/`. A game imports `asyncbtd.steamworks` after `v install`, or points `-path` at a checkout of this repository.

## V Version

This module is developed against V 0.5.3 (c53fad0).

## License

See [Apache License, Version 2.0](https://github.com/asyncbtd/steamworks-v/blob/develop/LICENSE).

## Contact Us

Issues and questions: [GitHub Issues](https://github.com/asyncbtd/steamworks-v/issues).
