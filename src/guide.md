## Omarchy themes

Omaclip follows your Omarchy theme, including the tray icon. Switch themes while Omaclip is open to see the colors change. Outside Omarchy, the default is Tokyo Night.

To try a different palette in Omaclip without changing your desktop, point it at an existing theme file:

```sh
omaclip --theme-color-path="$HOME/themes/custom/colors.toml"
```

This file takes precedence over your desktop theme. If an edit breaks the TOML syntax, Omaclip keeps the last working colors until you fix it.

### Match the launcher icon

The app launcher uses a separate icon. If you have the Papercraft icon set installed, run this once as your regular user:

```sh
omaclip --setup-themed-icon-omarchy
```

Enter `y` to install the template. Existing icons stay intact. If Papercraft isn’t active, you’ll see the new icon next time you select it.

## Copy hooks

A copy hook runs **after you choose a clip in Omaclip**, not every time you copy something in another app. It works for local and remote clips, including images.

### Confirm a selection

To show a notification when you pick a clip, start Omaclip with one of these commands.

**Linux** (requires `notify-send`)

```sh
omaclip --copy-hook='notify-send "Omaclip" "Copied from history"'
```

**macOS**

```sh
omaclip --copy-hook="osascript -e 'display notification \"Copied from history\" with title \"Omaclip\"'"
```

### Run your own command

Omaclip runs the hook as your user through `sh -c`. For longer commands, use a script:

```sh
omaclip --copy-hook='sh "$HOME/.local/bin/after-copy.sh"'
```

The hook gets no clip argument. It can read the system clipboard, but another selection may replace the contents before the script reads them. Treat clipboard contents as data, never as shell commands. Keep secrets out of the hook command itself: it appears in the startup log.

### Paste into the previous window

On Hyprland, the [Omarchy Omaclip plugin](https://github.com/rhemvi/omarchy-omaclip) can return focus to the previous window and paste your selection. Try it in an empty editor first. The paste goes to whichever window has focus.

## Configuration

Omaclip reads settings at startup. Quit the running instance, including any tray instance, before changing options. Run `omaclip --help` for the full list of flags and defaults in your version.

### Flags and environment variables

To keep 100 entries and pin up to five, start Omaclip with:

```sh
omaclip --clipboard-max-history=100 --clipboard-max-pinned=5
```

Keep the pin limit below the history limit so there’s room for new copies. Set the pin limit to `0` to disable pinning.

For a desktop shortcut, put the flags in its launch command. For repeated launches from a shell, set the same options as environment variables:

```sh
export OMACLIP_CLIPBOARD_MAX_HISTORY=100
export OMACLIP_CLIPBOARD_MAX_PINNED=5
omaclip
```

To convert a flag, drop the leading dashes, uppercase the name, replace hyphens with underscores and add `OMACLIP_`. For example, `--tray-enable` becomes `OMACLIP_TRAY_ENABLE=true`.

## Troubleshooting

### A copy never appears

Quit Omaclip and start it in a terminal in the same desktop session:

```sh
omaclip --remote-clipboards-disable --debug
```

Copy a short line in a text editor. Leave it on the clipboard for a few seconds, then look below any pins in **Clipboard**. If it’s missing, check the terminal for `clipboard backend selected` or `clipboard unavailable`.

| Desktop | What to check |
| --- | --- |
| Wayland | `command -v wl-paste wl-copy` should print two paths. [Install `wl-clipboard`](#installation) if either is missing. |
| X11 | Use `xclip` for images. `xsel` handles text only. If installed, `wl-paste` takes priority even on X11. |
| macOS | Copy something new after launch. Omaclip uses the built-in pasteboard tools. |

If only images are missing, try a small PNG and check the [capture limits](#image-and-text-limits).

### Rapid copies go missing

On X11, or when the log says `falling back to polling`, Omaclip reads the clipboard every two seconds by default. It misses anything you overwrite between checks. To check more often, add `--clipboard-poll-interval=500ms` to your launch command.

On GNOME, polling can briefly steal focus. If you see flicker, try a longer interval such as `--clipboard-poll-interval=5s` instead.

### A computer is missing

Start Omaclip on both computers with your usual options plus `--debug`. Check that both use the same passphrase and support sync protocol v2 (introduced in Omaclip 0.10.0).

- **No Remote Clipboard tab:** Remove `--remote-clipboards-disable` or its environment variable. Look for `sync server started` in the log and note the port.
- **No computers listed:** Check the interfaces in `mdns registered`. Guest Wi-Fi can block connections between devices. If you see `using manual peers list`, [automatic discovery is off](#manual-peers).
- **Discovered but still missing:** If `mdns peer discovered` is followed by `failed to fetch peer clipboard`, check the sender’s port and [firewall](#firewall-rules). For certificate errors, check both clocks and restart Omaclip after connecting a VPN or changing addresses.
- **Only one direction works:** Check the address and port on the receiving computer’s peer list. The sender must allow incoming TCP from the receiver.

**No content yet** means the computer connected but shared an empty list. Copy a harmless line of text there and check its [sharing limit](#choose-what-to-share).

**Missing older clips?** After reconnecting, Omaclip fetches the current list, not every copy it missed. If you copied ten items while your laptop was asleep, it gets the latest five by default.

### Report a problem

In a [GitHub issue](https://github.com/rhemvi/omaclip/issues), include `omaclip --version` output, your OS and desktop, and steps to reproduce the problem with non-sensitive text or images. For sync issues, include both versions and how the computers connect.

Remove private paths, hostnames, addresses and hook commands from logs. **Never attach your passphrase file.**

## Build from source

Install Go 1.27.5, Node.js 22 with npm, Git and [Task](https://taskfile.dev/). On macOS, install the Xcode Command Line Tools. On Linux, install a [clipboard tool](#installation), a C toolchain and the GTK 3 and WebKit2GTK 4.1 development files. On Debian or Ubuntu:

```sh
sudo apt install build-essential pkg-config libgtk-3-dev libwebkit2gtk-4.1-dev
```

Build and run a local copy without replacing your installed version:

```sh
git clone https://github.com/rhemvi/omaclip.git
cd omaclip
export PATH="${GOBIN:-$(go env GOPATH)/bin}:$PATH"
task app:build
./build/bin/omaclip --remote-clipboards-disable
```
