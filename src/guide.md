## Keyboard shortcuts

These shortcuts work while the Omaclip window has focus. On macOS, use **Control**, not Command, for the shortcuts below. Use your target app’s usual shortcut to paste.

| Keys | Action |
| --- | --- |
| <kbd>↑</kbd> / <kbd>↓</kbd> | Move through the entries in the current tab. |
| <kbd>Enter</kbd> | Copy the selected entry to the system clipboard. |
| <kbd>Ctrl</kbd> + <kbd>1</kbd> … <kbd>9</kbd> | Copy a numbered row directly, including pins. |
| <kbd>Space</kbd> | Expand or collapse long text or an image. |
| <kbd>P</kbd> | Pin or unpin a local entry. |
| <kbd>Esc</kbd> | Collapse all previews, then press again to clear the selection. |
| <kbd>[</kbd> / <kbd>]</kbd> | Open local / remote history when sync is enabled. |
| <kbd>Ctrl</kbd> + <kbd>K</kbd> | Show or hide the shortcuts panel. |

Prefer the mouse? Click a row to copy it, right-click to preview it, or use the pin icon to keep it at the top.

## History and images

Omaclip keeps the last **50 entries** in memory by default. When history fills up, the oldest unpinned entry goes first. You can pin three items on the local tab. Pin a fourth and Omaclip releases the oldest pin. Set `--clipboard-max-pinned=0` to disable pinning.

**Quitting clears history and pins.** Hiding the window in the tray keeps them available. Quitting doesn’t erase the system clipboard, so its current contents can appear again on the next launch.

Copy a screenshot or copy a supported image file in Finder or a Linux file manager. Omaclip captures the image itself. The default limits are 5 MB for PNG and 2 MB for other image formats, including JPEG. Oversized images get a notice instead of a copyable entry and aren’t shared with peers. Supported non-PNG images are converted to PNG when copied back out.

```sh
omaclip --clipboard-max-png-image-mb=10 --clipboard-max-non-png-image-mb=5
```

## Sync and privacy

Each machine keeps its own clipboard. Omaclip shows other machines’ recent entries in **Remote Clipboard**. New entries there don’t replace your system clipboard until you select one to copy.

### Set a passphrase

Use the same strong, unique passphrase on every trusted computer. Choose 8–128 bytes with no leading or trailing whitespace. Omaclip saves it as plain text in `~/.config/omaclip/config.json` with owner-only permissions. Keep this file private. Use `--config-path` to choose another location.

To change the passphrase, quit Omaclip on each computer, move the config file to a private backup location and restart. Set the new passphrase on all machines. If a saved passphrase is invalid, correct it or move the file before restarting.

### Choose what to share

The default shared history is the five most recent eligible items. Pins only affect local ordering. **Anything you copy, including secrets, can enter the shared history.** To share just the newest entry, run `omaclip --remote-clipboards-max-history=1`. For no discovery, listening server or remote requests, start with `omaclip --remote-clipboards-disable`.

### How transfers work

Peers discover each other using IPv4 mDNS (`_omaclip._tcp`). They must match both the passphrase and sync protocol. Use protocol v2 on every computer (Omaclip 0.10.0 or later), including manual peers.

Each peer checks the other’s history fingerprint every two seconds. When it changes, the peer fetches a list of entries and downloads only missing text and images. Transfers use HTTPS with certificate validation based on the shared passphrase. The receiver verifies content checksums before replacing the visible list. An interrupted download leaves the last complete list in place.

## Network setup

### Wi-Fi and Ethernet

Omaclip normally advertises and browses on all eligible interfaces. Choose one if a computer has several active connections. Replace `wlan0` with your actual interface, such as `en0` on a Mac.

```sh
omaclip --peers-mdns-interface=wlan0 --sync-server-port=36742
```

The interface option controls **discovery only**. The HTTPS server listens on all IPv4 interfaces. Restrict inbound traffic to trusted networks with your firewall.

### Manual peers

`--peers-list` replaces mDNS entirely. Each entry takes an IP and port, with an optional display name before `@`. Quote semicolon-separated lists so the shell passes them as one argument. Use a fixed port on each computer and list the other computers you want to pull from.

```sh
omaclip --sync-server-port=36742 \
  --peers-list='desk@100.101.102.103:36742;laptop@100.104.105.106:36742'
```

### Firewall rules

For automatic discovery, allow IPv4 mDNS queries to `224.0.0.251:5353` and UDP replies from port `5353` to your ephemeral ports. Allow the chosen TCP sync port for both automatic and manual setups. Manual peers don’t need mDNS rules.

On Linux, use `sysctl net.ipv4.ip_local_port_range` to find the ephemeral range. Adapt the following UFW example to your trusted subnet, interface, port and range **before** running it:

```sh
sudo ufw allow in on wlan0 proto udp from 192.168.1.0/24 to 224.0.0.251 port 5353
sudo ufw allow in on wlan0 proto udp from 192.168.1.0/24 port 5353 to any port 32768:60999
sudo ufw allow in on wlan0 proto tcp from 192.168.1.0/24 to any port 36742
```

## System tray

By default, closing the window quits Omaclip. Use `--tray-enable` to hide the window instead and keep collecting entries. To start directly in the tray:

```sh
omaclip --tray-enable --tray-start-hidden
```

Click the icon to toggle the window or choose **Show Omaclip**, **Hide Omaclip** or **Quit Omaclip** from its menu. Without a tray host, Omaclip opens a normal window so you can still reach it.

## Omarchy themes

Omaclip looks for Omarchy 4’s `~/.local/state/omarchy/current/theme/colors.toml` first, then Omarchy 3’s `~/.config/omarchy/current/theme/colors.toml`. Switch themes and the window and tray icon update live. Without a usable theme file, Omaclip uses Tokyo Night.

To watch a different palette, pass a full path:

```sh
omaclip --theme-color-path="$HOME/themes/custom/colors.toml"
```

For a themed **launcher icon**, run the following once as your regular user after installation. This is separate from the tray icon.

```sh
omaclip --setup-themed-icon-omarchy
```

Confirm to install the Papercraft template at `~/.config/omarchy/icons/papercraft/omaclip.svg.tpl`, or press Enter to cancel. Existing icons are preserved. The command exits without launching the app.

## Copy hooks

Use `--copy-hook` to run a shell command after you successfully copy a local or remote history entry. Ordinary copies in other apps don’t trigger the hook. Try a Linux desktop notification with `notify-send` installed:

```sh
omaclip --copy-hook='notify-send "Omaclip" "Copied from history"'
```

The command runs asynchronously through `sh -c` as your user. Only run hooks you trust. On Hyprland, the [Omaclip shell plugin](https://github.com/rhemvi/omarchy-omaclip) can start the app in a special workspace, close it on selection and paste into the previous window.

## Configuration

Run `omaclip --help` for the options in your installed version. Set a flag for one launch or export its environment variable before starting the app. For example:

```sh
export OMACLIP_CLIPBOARD_MAX_HISTORY=100
export OMACLIP_TRAY_ENABLE=true
omaclip
```

For each flag below, drop `--`, uppercase the name, replace hyphens with underscores and prefix `OMACLIP_`. For example, `--sync-server-port` becomes `OMACLIP_SYNC_SERVER_PORT`. Durations accept units such as `500ms` and `2s`.

### Local clipboard

| Flag | Default | Purpose |
| --- | --- | --- |
| `--clipboard-max-history` | `50` | Local entries to keep. |
| `--clipboard-max-pinned` | `3` | Pins allowed at once. |
| `--clipboard-max-png-image-mb` | `5` | PNG limit in MB. |
| `--clipboard-max-non-png-image-mb` | `2` | Other images in MB. |
| `--clipboard-poll-interval` | `2s` | Time between reads when watching isn’t available. |
| `--copy-hook` | Off | Shell command after a selection is copied. |

### Networking

| Flag | Default | Purpose |
| --- | --- | --- |
| `--remote-clipboards-disable` | `false` | Turn off all sync networking. |
| `--remote-clipboards-max-history` | `5` | Recent local entries to share. |
| `--remote-clipboards-poll-interval` | `2s` | Time between peer history checks. |
| `--peers-poll-interval` | `2s` | Time between discovery scans. |
| `--peers-mdns-interface` | All eligible | Interface for mDNS. |
| `--peers-list` | Empty | Manual peers instead of discovery. |
| `--sync-server-port` | `0` | HTTPS port; zero lets the OS choose. |

### Application

| Flag | Default | Purpose |
| --- | --- | --- |
| `--tray-enable` | `false` | Hide on close when a tray is available. |
| `--tray-start-hidden` | `false` | Start hidden with the tray enabled. |
| `--theme-color-path` | Auto | Custom Omarchy `colors.toml` file. |
| `--setup-themed-icon-omarchy` | `false` | Offer to install the launcher icon and exit. |
| `--config-path` | `~/.config/omaclip/config.json` | Passphrase file. |
| `--debug` | `false` | Enable debug logs. |

## Troubleshooting

### A computer is missing

Check both passphrases and versions. Remove `--remote-clipboards-disable` and check for a `--peers-list` override. Make sure both machines are on the same multicast-capable network, or use [manual peers](#manual-peers). If you specified a network interface, verify it exists. Run `omaclip --debug` from a terminal to see discovery and connection errors.

### Clipboard monitoring flickers on GNOME

On GNOME’s Mutter compositor, Wayland may require `wl-paste` to briefly take focus while polling. A longer interval such as `--clipboard-poll-interval=5s` reduces the frequency but can miss quick copies. Hyprland and Sway support background watching with `wl-paste --watch`. X11 and macOS aren’t affected by this Wayland limitation.

### A copy never appears

Check that `wl-clipboard` is installed on Wayland or `xclip` on X11. For an image, check its size against the limits in [History and images](#history-and-images). If you’re polling, leave the item on the clipboard for a full interval before copying another.

## Build from source

Use Go 1.27.5, Node.js with npm, Git and [Task](https://taskfile.dev/). On Linux you’ll also need GTK 3 and WebKit2GTK 4.1 development files. On Debian or Ubuntu, install them with:

```sh
sudo apt install build-essential pkg-config libgtk-3-dev libwebkit2gtk-4.1-dev
```

```sh
git clone https://github.com/rhemvi/omaclip.git
cd omaclip
task app:build
./build/bin/omaclip
```

Use `task app:dev` for development with Wails and Vite hot reload. The task installs the pinned Wails CLI.
