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
hyprclaw init        # adds it to Claude Code, Codex and Claude Desktop
```

macOS then asks for one permission: in System Settings > Privacy & Security > Accessibility, switch on the app you start your agent from, such as Terminal.

**On Arch and Omarchy** you can also download the `PKGBUILD` of the [latest release](https://github.com/Connorbelez/homebrew-hyprclaw/releases/latest) and run `makepkg -si`.

Windows is not supported.

## What to expect on a Mac

The Mac version is newer than the Linux one. It reads windows, presses buttons, fills in fields, uses menus and opens apps, also in a window behind the one you are in. It can save a task as a script and run it again with other values; `hyprclaw scripts` lists what it saved. It cannot yet:

- take pictures of a window, or work in an app that shows its contents only as a picture
- ask you for a password or an answer on screen
- check its own set-up, as `hyprclaw doctor` does on Linux

## What it may do

On a Mac hyprclaw asks for no approval of its own. It can do what the agent that started it is allowed to do, so decide there what needs your permission.

On either system it never reads what is in a password field, and writes into one only when the agent passes on your permission for that step. `hyprclaw stop` ends a running session on Linux.

## License

[Apache 2.0](LICENSE). Parts come from [hypruse](https://github.com/IlyasKhallouki/hypruse) by Ilyas Khallouki, under the [MIT License](LICENSE-MIT-hypruse).
