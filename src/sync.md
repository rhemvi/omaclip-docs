## Sync and privacy

Open **Remote Clipboard** with <kbd>]</kbd> to see recent clips grouped by computer. Click a clip to copy it, then paste as usual. Press <kbd>[</kbd> to return to your own history.

### Set a passphrase

On each computer, open Omaclip, enter the same passphrase and choose **Continue**. Omaclip starts recording clips during setup, so type the passphrase rather than copying it.

Use 8–128 characters, with spaces only between words, up to 128 UTF-8 bytes. Omaclip saves the passphrase in plain text in `~/.config/omaclip/config.json`.

### Choose what to share

By default, **Remote Clipboard** lists the five most recent clips from each computer. Pins only affect your local view.

To list only your laptop’s latest clip, run this on the laptop:

```sh
omaclip --remote-clipboards-max-history=1
```

The limit controls which clips appear in the list. Even with an empty list (`0`), a computer with the passphrase can fetch a clip by ID while it’s in your history. To turn sync off entirely, use `omaclip --remote-clipboards-disable`.

### Change or recover a passphrase

To look up your passphrase, open `~/.config/omaclip/config.json` or the file you specified with `--config-path`.

To change it, quit Omaclip on each computer you want to keep in sync. Move the file aside, restart Omaclip and enter the new passphrase on each one.

## Network setup

Computers on the same local network find each other automatically and share clips directly over HTTPS. [Can’t see another computer?](#a-computer-is-missing)

<details>
<summary>Choose a Wi-Fi or Ethernet interface</summary>
<div id="wi-fi-and-ethernet">

Omaclip uses multicast DNS (mDNS) to advertise its name, IPv4 address, port, protocol version and a short fingerprint of the passphrase.

To choose between Wi-Fi and Ethernet or use a network in the `172.16.0.0/12` range (skipped by default), specify the discovery interface. Find its name with `ip -4 addr` on Linux or `ifconfig` on macOS, then replace `wlan0`:

```sh
omaclip --peers-mdns-interface=wlan0
```

</div>
</details>

<details>
<summary>Connect over a VPN with manual peers</summary>
<div id="manual-peers">

If your VPN or router blocks automatic discovery, connect by IPv4 address instead. Give each computer a fixed port and list the computers you want to fetch from:

```sh
omaclip --sync-server-port=36742 \
  --peers-list='desk@100.101.102.103:36742;laptop@100.104.105.106:36743'
```

Here, the receiver listens on `36742` and fetches from `desk` on `36742` and `laptop` on `36743`. Use numeric IPv4 addresses. Names are optional. Quote the list so the shell passes the semicolons to Omaclip.

A manual list replaces automatic discovery. For two-way sync, add this computer’s address and port to the other computers’ lists too.

</div>
</details>

<details>
<summary>Set up firewall rules</summary>
<div id="firewall-rules">

Omaclip listens on all IPv4 interfaces. Use your firewall to choose which computers can connect.

- **Sync:** Set a fixed port with `--sync-server-port=36742` and allow incoming TCP on that port from your peers. Otherwise the port can change at each launch.
- **Automatic discovery only:** Also allow IPv4 mDNS queries to `224.0.0.251` on UDP port `5353` and replies from UDP port `5353` to local ephemeral ports.

</div>
</details>
