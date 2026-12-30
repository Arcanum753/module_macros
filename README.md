# module_macros

Опциональный модуль пользовательских сценариев на реальном Lua 5.4 и cron для [EspModular-Core](https://github.com/Arcanum753/EspModular-Core) (только ESP32).
/ Optional user scripting module with real Lua 5.4 and cron automation for EspModular-Core (ESP32 only).

## Features

- One Lua 5.4 interpreter for the whole module; each `/macros/*.lua` file is a Lua chunk whose body runs once per second.
- Namespace tables expose `core_state` resources (`time.hour`, `e7.brightness`, `wifi.connected`, etc.); writes are deduplicated on the bus.
- Scheduler: `every`, `after`, `once`, `tick`; cron with 6 fields (seconds first, 5/7 fields normalized); events `on`, `term`, `button`.
- Built-in `ccronexpr` cron parser and static `/macros/resources.json` catalog generated during the filesystem build.
- Web manager `/macros.html`, module mode manager `/state.html`, and embedded Lua editor.
- Limits: up to 40 scenario files, 16 handlers, 8-event queue, 100 KB Lua heap budget, 100000 ops per tick.
- Platforms: ESP32 only.
- Environment examples: `esp32_macro`, `esp32_nonmacro`; also used by `esp32_electronica7_rgb_macros`, `esp32-uart2tcp-macros`.

## Resources (`core_state`)

Namespace `macros` is privileged (`priv = 1`).

| Resource | Type | Description |
|---|---|---|
| `macros.enabled` | BOOL, ro | Macros module enabled flag |
| `macros.files` | I32, ro | Number of scenario files |

Function: `macros.reload` (`->`) — reload all scenarios.

## Configuration

`/config_macros.json`:

| Field | Description |
|---|---|
| `enabled` | Enable the macros module |
| `files[]` | Array of scenario metadata: `name`, `prio` (0..7, 0 highest), `run`, `created` (Unix time) |

Scenario sources are stored in `/macros/*.lua` on LittleFS. Saving is performed only by explicit user actions (`save` via web/terminal, never by scenario setters).

## Web & Terminal

Web pages:

- `/macros.html` — scenario list, editor, start/stop, reload, priority, rename, delete, validation, heap;
- `/macros_help.html` — Lua API/cron help;
- `/cron.html` — cron helper page;
- `/state.html` — module namespace modes (`off`/`auto`/`macro`).

HTTP API (all GET):

| Endpoint | Purpose |
|---|---|
| `/macros/list` | JSON list of scenarios |
| `/macros/create?name=` | Create scenario |
| `/macros/delete?name=` | Delete scenario(s) |
| `/macros/rename?old=&new=` | Rename scenario |
| `/macros/state?name=&on=1\|0` | Start/stop scenario |
| `/macros/prio?name=&dir=+1\|-1` | Change priority |
| `/macros/reload?name=` | Reload one or all scenarios |
| `/macros/fire?type=&token=` | Emit external `term`/`button` event |
| `/macros/validate?cron=&body=` | Validate cron and scenario without side effects |
| `/macros/get?name=` / `/macros/save?name=&body=` | Read/save scenario body |
| `/macros/heap` | Lua heap diagnostics |
| `/macros/ver` | Module version |
| `/state/modules` | JSON list of modules/namespaces and modes |
| `/state/module_mode?ns=&mode=` | Change module mode `off/auto/macro` |

Terminal command `macro` (`macro help`):

- `macro list` — list scenarios and handler counts;
- `macro run <file.lua>` / `macro stop <file.lua>` — start/stop;
- `macro reload [file.lua]` — reload;
- `macro prio <file.lua> <+1|-1>` — change priority;
- `macro msg <words...>` — `term` event;
- `macro btn <name...>` — `button` event.

## Installation

1. Clone this repository into `src/module_macros` (or run `python python/fetch_modules.py --env esp32_macro`).
2. Add `+<module_macros/>` to the target env `src_filter`.
3. Add `src/module_macros/module_macros.ini` to `extra_configs` in `platformio.ini`.
4. Build the env; the module is registered via `[registry]`.

```bash
pio run -e esp32_macro
```

See [`AGENTS.md`](AGENTS.md) for the full Lua API, cron format, limits and architecture.

## License / Лицензия

[MIT License](LICENSE) — распространяется в виде **«как есть» (as-is)** без гарантий и ответственности автора. При использовании в производных проектах приветствуется ссылка на репозиторий и автора: **Фарсиев Ш. А. (псевдоним — Самуил Германович Арканум, [Arcanum753](https://github.com/Arcanum753))**.
