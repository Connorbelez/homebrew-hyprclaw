#!/bin/sh
# Install hyprclaw on Linux or a Mac:
#
#   curl -fsSL https://raw.githubusercontent.com/Connorbelez/homebrew-hyprclaw/main/install.sh | sh
#
# It downloads the program for this machine, checks it against the published
# checksum, puts it in ~/.local/bin and offers it to the AI apps it finds.
# Pass options after `sh -s --`:
#
#   --yes            answer yes to every question
#   --version X.Y.Z  install that version instead of the newest
#   --dir DIR        install there instead of ~/.local/bin
#   --no-setup       only put the program in place, ask nothing
#   --uninstall      remove the program again
set -eu

# Where releases live: BASE/latest/download/FILE and BASE/download/vX.Y.Z/FILE.
base=${HYPRCLAW_DOWNLOAD:-https://github.com/Connorbelez/homebrew-hyprclaw/releases}

# Everything is in functions, so a download of this script that breaks off
# half way runs nothing.
say() { printf '%s\n' "$*"; }
fail() {
	printf 'hyprclaw: %s\n' "$*" >&2
	exit 1
}
has() { command -v "$1" >/dev/null 2>&1; }

# The script itself usually arrives on standard input, so a person is asked
# on the terminal.
ask() {
	[ "$yes" = 0 ] || return 0
	[ "$terminal" = 1 ] || return 1
	printf '%s [y/N] ' "$1" >/dev/tty
	read -r answer </dev/tty || return 1
	case $answer in [yY] | [yY][eE][sS]) return 0 ;; *) return 1 ;; esac
}

fetch() {
	if has curl; then
		curl -fsSL --retry 2 -o "$2" "$1"
	elif has wget; then
		wget -q -O "$2" "$1"
	else
		fail "install curl or wget first"
	fi
}

checksum() {
	if has sha256sum; then
		sha256sum "$1"
	else
		shasum -a 256 "$1"
	fi | cut -d ' ' -f 1
}

platform() {
	case $(uname -s) in
	Darwin) say macos-universal ;;
	Linux)
		case $(uname -m) in
		x86_64 | amd64) say linux-x86_64 ;;
		aarch64 | arm64) say linux-aarch64 ;;
		*) fail "there is no build for a $(uname -m) processor" ;;
		esac
		;;
	*) fail "hyprclaw runs on Linux and macOS, not on $(uname -s)" ;;
	esac
}

ring_starts() {
	ring=1
	"$1/hyprclaw-halo" --version >/dev/null 2>&1 || ring=0
}

# add WHAT-FOR PACKAGES: offer to install them with this system's own tool.
add() {
	sure=-y
	if has pacman; then
		with="pacman -S --needed" sure=--noconfirm
	elif has dnf; then
		with="dnf install"
	elif has apt-get; then
		with="apt-get install"
	elif has zypper; then
		with="zypper install"
	else
		say "$1 it needs these packages, by whatever name your system has them: $2"
		return
	fi
	[ "$(id -u)" = 0 ] || with="sudo $with"
	[ "$yes" = 0 ] || with="$with $sure"
	if ask "$1 it needs $2. Run \"$with $2\"?"; then
		input=/dev/null
		[ "$terminal" = 0 ] || input=/dev/tty
		# shellcheck disable=SC2086 # the words are separate arguments
		$with $2 <"$input" || say "That did not work. Please install them yourself: $2"
	else
		say "$1 it needs $2. Install with: $with $2"
	fi
}

# Two steps, because not every system has the ring's packages and the first
# two are needed in any case.
linux_packages() {
	need=
	has grim || need="grim"
	has wtype || need="${need:+$need }wtype"
	[ -z "$need" ] || add "To take pictures and type," "$need"
	ring_starts "$1"
	if [ "$ring" = 0 ]; then
		need="gtk4 gtk4-layer-shell"
		if has apt-get || has zypper; then need="libgtk-4-1 libgtk4-layer-shell0"; fi
		add "To ask you for a password or an answer on screen," "$need"
		ring_starts "$1"
	fi
}

# Moving into place means a running copy keeps working until it is restarted.
put() {
	cp "$1" "$dir/.$2.new"
	chmod 755 "$dir/.$2.new"
	mv -f "$dir/.$2.new" "$dir/$2"
}

uninstall() {
	[ -e "$dir/hyprclaw" ] || fail "there is no hyprclaw in $dir"
	rm -f "$dir/hyprclaw" "$dir/hyprclaw-dash" "$dir/hyprclaw-halo"
	say "Removed hyprclaw from $dir."
	say "AI apps it was added to still list it. For Claude Code: claude mcp remove -s user hyprclaw"
	say "For Codex: codex mcp remove hyprclaw"
}

main() {
	yes=0 setup=1 remove=0 version='' dir=${HYPRCLAW_BIN_DIR:-$HOME/.local/bin}
	while [ $# -gt 0 ]; do
		case $1 in
		--yes | -y) yes=1 ;;
		--no-setup) setup=0 ;;
		--uninstall) remove=1 ;;
		--version | --dir)
			[ $# -ge 2 ] || fail "$1 needs a value"
			if [ "$1" = --dir ]; then dir=$2; else version=${2#v}; fi
			shift
			;;
		*) fail "unknown option $1 (see the top of install.sh)" ;;
		esac
		shift
	done
	case $dir in /*) ;; *) dir=$PWD/$dir ;; esac
	if [ "$remove" = 1 ]; then
		uninstall
		return
	fi
	terminal=0
	if (: </dev/tty) 2>/dev/null; then terminal=1; fi

	on=$(platform)
	tmp=$(mktemp -d)
	trap 'rm -rf "$tmp"' EXIT
	trap 'exit 1' HUP INT TERM

	from=$base/latest/download
	[ -z "$version" ] || from=$base/download/v$version
	fetch "$from/SHA256SUMS" "$tmp/sums" || fail "cannot download $from/SHA256SUMS"
	line=$(grep -- "-$on\.tar\.gz\$" "$tmp/sums") || fail "this release has no build for $on"
	want=${line%% *}
	file=${line##* }
	version=${file#hyprclaw-}
	version=${version%-"$on".tar.gz}
	say "Downloading hyprclaw $version for $on"
	# By its version, because a newer release may have become the latest since.
	fetch "$base/download/v$version/$file" "$tmp/$file" || fail "cannot download $file"
	[ "$(checksum "$tmp/$file")" = "$want" ] ||
		fail "$file does not match its checksum; nothing was installed"
	tar -xzf "$tmp/$file" -C "$tmp"
	new=$tmp/${file%.tar.gz}
	"$new/hyprclaw" --version >/dev/null || fail "the downloaded program does not start here"

	mkdir -p "$dir"
	put "$new/hyprclaw" hyprclaw
	say "Installed $dir/hyprclaw"
	# Not in the downloads up to 0.2.0.
	if [ -e "$new/hyprclaw-dash" ]; then
		put "$new/hyprclaw-dash" hyprclaw-dash
		say "Installed $dir/hyprclaw-dash, the dashboard: it shows what agents did, on this computer only"
	fi

	if [ "${on%%-*}" = linux ]; then
		if [ "$setup" = 1 ]; then
			linux_packages "$new"
		else
			ring_starts "$new"
		fi
		# A ring that cannot start would only fail later, when it is needed.
		if [ "$ring" = 1 ]; then
			put "$new/hyprclaw-halo" hyprclaw-halo
		else
			rm -f "$dir/hyprclaw-halo"
			say "hyprclaw works without GTK 4 and gtk4-layer-shell, but cannot ask you questions on screen."
			say "Once you have them, run this installer again."
		fi
	fi

	found=$(command -v hyprclaw || :)
	if [ -z "$found" ]; then
		say "$dir is not on your PATH, so call it as $dir/hyprclaw or add that directory."
	elif [ "$found" != "$dir/hyprclaw" ]; then
		say "Typing hyprclaw still runs another copy, $found. This one is $dir/hyprclaw."
	fi
	[ "$setup" = 1 ] || return 0

	say
	if [ "$yes" = 1 ]; then
		"$dir/hyprclaw" init --yes || :
	elif [ "$terminal" = 1 ]; then
		"$dir/hyprclaw" init </dev/tty || :
	else
		say "To add hyprclaw to your AI apps, run: $dir/hyprclaw init"
	fi
}

main "$@"
