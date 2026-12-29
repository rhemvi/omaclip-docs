## Network setup

### Wi-Fi and Ethernet

To limit discovery to one network interface, find its name with `ip -4 addr` on Linux or `ifconfig` on macOS. Replace `wlan0` with that name.

```sh
omaclip --peers-mdns-interface=wlan0
```

Omaclip skips `172.16.0.0/12` by default. Select the interface explicitly to use that range.

### Manual peers

On Tailscale or other networks without mDNS, use a fixed port and a manual peer list. This replaces automatic discovery.

For two-way sync, start Omaclip on each computer with the other computer’s VPN IPv4 address. Replace the example addresses below and use the same passphrase on both.

**Laptop** (`100.101.102.103`)

```sh
omaclip --sync-server-port=36742 --peers-list=desktop@100.104.105.106:36742
```

**Desktop** (`100.104.105.106`)

```sh
omaclip --sync-server-port=36742 --peers-list=laptop@100.101.102.103:36742
```

The name before `@` is optional. To fetch from both computers on a third machine, quote the list and separate addresses with semicolons.

```sh
omaclip --peers-list='laptop@100.101.102.103:36742;desktop@100.104.105.106:36742'
```

### Firewall rules

Omaclip listens on all IPv4 interfaces. The operating system assigns a port at launch unless you set one with `--sync-server-port`.

- **Sync** — Allow incoming TCP from your other computers on the chosen port, such as `36742`.
- **Automatic discovery** — Allow mDNS queries to `224.0.0.251` on UDP port `5353` and replies from UDP port `5353` to local ephemeral ports.

## Desktop integration

### Omarchy themes

The window and tray icon follow theme changes on Omarchy 3 and 4. Elsewhere, Omaclip uses Tokyo Night.

To override the desktop theme, specify a `colors.toml` file.

```sh
omaclip --theme-color-path="$HOME/themes/custom/colors.toml"
```

For a matching **Papercraft launcher icon**, run this once as your regular user and enter `y` to install the template.

```sh
omaclip --setup-themed-icon-omarchy
```

### System tray

Run `omaclip --tray-enable` to keep syncing when you close the window. Click the tray icon to show or hide Omaclip. Choose **Quit Omaclip** to exit.

To start in the tray, set your passphrase with the window open, then add this command to your desktop’s startup applications.

```sh
omaclip --tray-enable --tray-start-hidden
```

If the tray is unavailable at startup, Omaclip opens its window.

### Copy hooks

A copy hook runs after you copy a local or remote clip from Omaclip.

**Linux notification** (requires `notify-send`)

```sh
omaclip --copy-hook='notify-send "Omaclip" "Copied from history"'
```

**macOS notification**

```sh
omaclip --copy-hook="osascript -e 'display notification \"Copied from history\" with title \"Omaclip\"'"
```

Omaclip runs the command in the background through `sh -c`. A script can read the clip from the system clipboard.

```sh
omaclip --copy-hook='sh "$HOME/.local/bin/after-copy.sh"'
```

On Hyprland, the [Omarchy Omaclip plugin](https://github.com/rhemvi/omarchy-omaclip) opens Omaclip in a special workspace and pastes your selection into the previous window.

## Configuration

Command-line flags apply to one session. Quit Omaclip before relaunching with new flags. To reuse them, add them to your launcher command or set environment variables. Run `omaclip --help` for all flags and defaults.

### Flags and environment variables

| Flag | Default |
| --- | --- |
| `--remote-clipboards-max-history` | 5 recent clips listed for other computers |
| `--remote-clipboards-poll-interval` | 2s between checks for remote clips |
| `--peers-poll-interval` | 2s between mDNS searches |
| `--sync-server-port` | 0 (system-assigned TCP port) |
| `--clipboard-max-history` | 50 local clips, including pins |
| `--clipboard-max-pinned` | 3 pins (0 disables pinning) |
| `--clipboard-max-png-image-mb` | 5 MB per PNG |
| `--clipboard-max-non-png-image-mb` | 2 MB per other image |
| `--clipboard-poll-interval` | 2s between checks when polling the local clipboard |

`--remote-clipboards-max-history` controls which clips appear in the list. A connected peer can still fetch a clip by ID while it remains in history. To turn off sharing, use [local-only mode](#local-only-mode).

Keep the pin limit below the history limit to leave room for new clips. This example allows 100 clips and five pins.

```sh
omaclip --clipboard-max-history=100 --clipboard-max-pinned=5
```

For environment variables, drop the leading dashes, uppercase the flag name, replace hyphens with underscores and add the `OMACLIP_` prefix.

```sh
export OMACLIP_CLIPBOARD_MAX_HISTORY=100
export OMACLIP_CLIPBOARD_MAX_PINNED=5
omaclip
```

### Local-only mode

This flag turns off sync and discovery for the current session.

```sh
omaclip --remote-clipboards-disable
```

## Troubleshooting

### A computer is missing

If **Remote Clipboard** shows **No remote peers found**, check that both computers use the same passphrase and run Omaclip 0.10.0 or later.

Quit Omaclip on both computers and run `omaclip --debug` in a terminal on each. Include any [manual peer](#manual-peers) and port flags you normally use.

| Log entry | What to check |
| --- | --- |
| `mdns peer skipped: passphrase mismatch` | [Check the saved passphrase](#change-or-recover-a-passphrase) on each computer. |
| `mdns peer skipped: incompatible protocol` | [Update Omaclip](#updating) on both computers. |
| `mdns registered` with no peers discovered | Check the [network interface](#wi-fi-and-ethernet) and [mDNS rules](#firewall-rules). Guest Wi-Fi may isolate devices. |
| `using manual peers list` | Check the other computer’s IPv4 address and port in each list. |
| `failed to fetch peer clipboard` | Find the port in the other computer’s `sync server started` log entry. Check that its [firewall](#firewall-rules) allows incoming TCP on that port. |

For certificate errors, check both clocks and restart Omaclip after changing networks.

### No content yet

The other computer returned an empty list. Copy a line of text on that computer.

- If the line is missing from **Clipboard**, [check local clipboard capture](#a-copy-never-appears).
- If it appears locally, check that the [shared history limit](#shared-history) is above zero.
- If the remote list stays empty or stops updating, look for `failed to fetch peer clipboard` in the [receiving computer’s log](#a-computer-is-missing).

### A copy never appears

Restart Omaclip with `omaclip --debug` in your desktop session. Look for `clipboard backend selected` or `clipboard unavailable` in the terminal.

| Desktop | What to check |
| --- | --- |
| Wayland | `command -v wl-paste && command -v wl-copy` should print two paths. Install `wl-clipboard` if either is missing. |
| X11 | Use `xclip` for text and images. `xsel` handles text only. Omaclip picks `wl-paste` first if installed. |
| macOS | Copy something after launch. Omaclip uses the built-in pasteboard tools. |

For a missing image, try a small PNG and check the [size limits](#image-and-text-limits).

### Rapid copies go missing

On X11 or when the log shows `falling back to polling`, Omaclip can miss clips you overwrite between checks. Use `--clipboard-poll-interval=500ms` to check more often.

For focus flicker on GNOME Wayland, try a longer interval such as `--clipboard-poll-interval=5s`.

### Report a problem

[Open a GitHub issue](https://github.com/rhemvi/omaclip/issues) with your OS, desktop, `omaclip --version` output and steps to reproduce the issue. For sync problems, include both versions and how the computers connect.

## Build from source

Install Git, Go 1.27.5, Node.js 22.12 or later with npm and [Task](https://taskfile.dev/).

- **macOS** — Install the Xcode Command Line Tools.
- **Linux** — Install a [clipboard tool](#installation), a C toolchain and the GTK 4 and WebKitGTK 6.0 development packages.

**Debian and Ubuntu build dependencies**

```sh
sudo apt install build-essential pkg-config libgtk-4-dev libwebkitgtk-6.0-dev
```

**Build and run Omaclip**

```sh
git clone https://github.com/rhemvi/omaclip.git
cd omaclip
export PATH="${GOBIN:-$(go env GOPATH)/bin}:$PATH"
task app:build
./build/bin/omaclip
```
