# Repository Overview

Nash integrates Fish, tmux, and yazi into a combined file-manager/shell workspace. The shell functions create and coordinate tmux panes, while `nashpy` provides the Python entry point for pane layout and `yash.yazi` implements the yazi plugin side of the integration.

# Build and Run

The Python package is in `nashpy/` and uses uv with Python 3.14:

```fish
uv sync --directory /d/0/nash/nashpy
uv build --directory /d/0/nash/nashpy
uv run --directory /d/0/nash/nashpy nashpy <main-pane> <top|bottom|left|right> [second-pane]
```

The Fish wrapper for the layout command is `lay`:

```fish
lay <main-pane> <top|bottom|left|right> [second-pane]
```

Start the full workspace with `nash`, for example:

```fish
nash
nash -d
nash --fish
```

There is currently no test suite or configured linter/type checker. There is no repository-level test command or single-test command.

# Architecture

- `functions/nash.fish` is the workspace orchestrator. Outside tmux it creates a `Nash` session and restarts itself inside it; inside tmux it records the yazi pane/window variables, creates the Fish companion pane, launches yazi, and cleans up the session integration on exit.
- `tmux.conf` contains the tmux key bindings and window options that connect yazi and Fish. It binds pane focus, pane copying, and opening a new shell window through the `nashpy` package.
- `functions/__nash_*.fish` are internal bridge functions. They communicate through tmux window options such as `@yazi_pane`, `@fish_pane`, `@fish_pid`, and `@yazi_id`, and use `ya emit` to send yazi commands.
- `nashpy/src/nashpy/tmux.py` contains the Click-based `nashpy` CLI. `Nash.set_layout()` locates pane names through tmux window options, splits/breaks panes, joins the requested main and secondary panes, and restores focus to the invoking pane.
- `yash.yazi/main.lua` is the yazi plugin entry point. It handles plugin setup and commands, including `hovered`, `set_ratios`, `reset_ratios`, and `help`.
- `yash.yazi/layout.lua` changes yazi's three pane ratios through `rt.mgr.ratio` and `ya.emit("app:resize", {})`.
- `yash.yazi/transport.lua` implements temporary-file responses for plugin commands that need to return values to Fish through `yae`.
- `functions/yae.fish` is the Fish/yazi RPC wrapper: it creates a temporary file, emits `plugin nash`, and prints the file contents as the command result.
- `yash.yazi/debug.lua` and the `DEBUG`/`YAZI_LOG` environment variables provide plugin tracing through yazi's debug API.

# Key Conventions

- Pane identity is passed by tmux window options rather than pane indices. Resolve pane names with `__nash_get_var`, and use `#{@name}`/`tmux display-message` only in tmux-facing commands.
- A yazi session is identified by `YAZI_ID`. Fish stores per-session cwd state as a universal variable named `__yazi_cwd_<YAZI_ID>` and cleans it up when the companion shell exits.
- Fish scripts inside `functions/` that are implementation details use the `__nash_` prefix; public entry points are `nash`, `lay`, and `yae`.
- Fish event hooks in `__nash_install_fish_hook.fish` are the boundary for synchronizing yazi and the shell: `PWD` emits `cd`, yazi cwd notifications update the shell cwd, and SIGHUP/fish exit remove pane state and quit yazi.
- yazi Lua modules use relative `require(".module")` imports and an explicit `setup(state)` entry for plugin initialization.
- Lua plugin commands that produce output to a Fish caller should follow the temporary-file transport pattern in `transport.respond()` and `yae.fish`.
- The yazi Lua runtime globals are LuaJIT globals and yazi/Zed APIs. Preserve the global declarations in `.zed/settings.json` for Lua language-server diagnostics.
