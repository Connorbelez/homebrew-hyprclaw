# hyprclaw

hyprclaw lets an AI agent such as Claude Code or Codex see and use the apps on your desktop. It runs on Linux with Hyprland, and on macOS.

## Install

**On Linux**, in a Hyprland session:

```sh
curl -fsSL https://raw.githubusercontent.com/Connorbelez/homebrew-hyprclaw/main/install.sh | sh
```

It asks before it installs a missing package or adds hyprclaw to an AI app. Run it again to update. To remove hyprclaw, put `sh -s -- --uninstall` in place of the last `sh`.

**On a Mac**, with [Homebrew](https://brew.sh):

```sh
brew install connorbelez/hyprclaw/hyprclaw
hyprclaw init        # finds your AI apps and asks before it adds itself to one
```

macOS then asks for one permission: in System Settings > Privacy & Security > Accessibility, switch on the app you start your agent from, such as Terminal.

**On Arch and Omarchy** you can also download the `PKGBUILD` of the [latest release](https://github.com/Connorbelez/homebrew-hyprclaw/releases/latest) and run `makepkg -si`.

## Which systems are supported

| System | State |
|---|---|
| Linux with Hyprland, x86-64 | Supported |
| Linux with Hyprland, ARM | Its installation is tested, and it has not been tried on a desktop |
| macOS on Apple processors | Supported, and tried on macOS 26 |
| macOS on Intel processors | It has never been tried on one |
| Linux with Sway | On trial, at your own risk, and off until you set `HYPRCLAW_SWAY=1` in the environment of the server. It has been tried with small test windows only, never on a desktop that somebody works at |
| Linux with another desktop, such as GNOME or KDE | Not supported: it starts, says so, and refuses every call |
| Windows | Not supported |

## What to expect on a Mac

The Mac version is newer than the Linux one. It reads windows, presses buttons, fills in fields, uses menus and opens apps, also in a window behind the one you are in. It takes pictures of a window and works at a point of one, and it can ask you for a password or an answer in a small ring on the screen. It can save a task as a script and run it again with other values; `hyprclaw scripts` lists what it saved.

Good to know:

- **Pictures need a second permission**, Screen & System Audio Recording, and macOS 14 or newer. macOS asks for it when the first picture is taken.
- **In a browser or Electron window that others cover completely**, hovering and drawing a freehand line are refused, and other pointer steps may be reported as unclear.
- **The ring that asks you something uses about 15 % of one processor core** while it waits for your answer.
- `hyprclaw doctor` does not check a Mac yet.

## The dashboard

`hyprclaw-dash` is installed with hyprclaw and shows in your browser what your agents did, on the computer it runs on and nowhere else. It shows runs only after you turn on their recording:

1. Write `{"v": 1, "global": {"run_files": true}}` to `~/.config/hypruse-rs/settings.json`, and start your agent anew.
2. Run `hyprclaw-dash` and leave it running. Open the address it prints.
3. Run `hyprclaw-dash setup` in another terminal. It prints a code with which you make your sign-in.

What agents type is never recorded. The titles of windows and the names of buttons are, except where they repeat something that was typed. In this version such a name is sometimes left out although nothing private was typed, for example after clicks on several numbered pages.

## What it may do

On a Mac hyprclaw asks for no approval of its own. It can do what the agent that started it is allowed to do, so decide there what needs your permission.

On either system it never reads what is in a password field, and writes into one only when the agent passes on your permission for that step. `hyprclaw stop` ends a running session on Linux.

hyprclaw sends no telemetry and does not look for updates. What it reads for an agent goes to that agent, which sends it to its model.

## License

[Apache 2.0](LICENSE). Parts come from [hypruse](https://github.com/IlyasKhallouki/hypruse) by Ilyas Khallouki, under the [MIT License](LICENSE-MIT-hypruse).
