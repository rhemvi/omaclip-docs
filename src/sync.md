## Sync and privacy

Copy a link on your laptop and it appears in **Remote Clipboard** on your desktop. It won’t replace what you were about to paste. **You choose when to put a remote clip on your clipboard.**

Omaclip connects directly to your other computers over HTTPS. There’s no cloud account. Use sync only on networks and computers you trust.

### Set a passphrase

Launch `omaclip` on each computer. Type the same strong, unique passphrase and choose **Continue**. Use 8–128 characters, with spaces only between words. The total must fit in 128 UTF-8 bytes, so some characters count for more than one byte.

**Type the passphrase rather than pasting it.** Omaclip monitors the clipboard during setup. It saves the passphrase in plain text in `~/.config/omaclip/config.json`. Keep that file and its backups private.

### Choose what to share

Each computer automatically shares its **five newest text and image clips** by default, including anything sensitive. Pinning a clip doesn’t make it private.

To show only your laptop’s latest clip on other computers, run this on the laptop:

```sh
omaclip --remote-clipboards-max-history=1
```

**The limit controls the list, not access to clips.** Even if you set it to `0`, a computer with the passphrase and a clip’s ID can still fetch that clip while it’s in your history.

For a private session, quit Omaclip and run `omaclip --remote-clipboards-disable`. This stops discovery, incoming connections and downloads. It doesn’t erase copies that other computers already have.

### Change or recover a passphrase

If you lose a computer or no longer trust it, change the passphrase on **every remaining computer**:

1. Quit Omaclip. If it’s in the tray, choose **Quit Omaclip**.
2. Move `~/.config/omaclip/config.json` to a private backup location. If you set `--config-path`, move that file instead.
3. Restart Omaclip and type the new passphrase on each computer.

If setup appears unexpectedly, check the file path on the setup screen before saving. Omaclip may have been unable to read the file, and saving can overwrite it.

## Network setup

### Wi-Fi and Ethernet

On the same local network, computers normally find each other automatically using multicast DNS (mDNS). Omaclip advertises its name, IPv4 address, port, protocol version and a short fingerprint of the passphrase. Clipboard contents travel separately over HTTPS.

If you have both Wi-Fi and Ethernet, or your LAN uses `172.16.0.0/12` (skipped by default), choose the interface explicitly. Find its name with `ip -4 addr` on Linux or `ifconfig` on macOS, then replace `wlan0`:

```sh
omaclip --peers-mdns-interface=wlan0
```

### Manual peers

If a VPN or router blocks discovery, [connect two computers by address](#connect-two-machines-over-a-vpn). To fetch from more than one computer, give each a fixed sync port and list their addresses on the receiving computer:

```sh
omaclip --sync-server-port=36742 \
  --peers-list='desk@100.101.102.103:36742;laptop@100.104.105.106:36743'
```

Here, the receiver listens on `36742` and fetches from `desk` on `36742` and `laptop` on `36743`. Use numeric IPv4 addresses. Names are optional. Quote the list so the shell passes the semicolons to Omaclip.

With a manual list, Omaclip stops advertising and looking for computers over mDNS. The list tells this computer **where to fetch clips**, not who can connect to it. For two-way sync, add this computer’s address and port to the other computers’ lists too.

### Firewall rules

Omaclip listens on **all IPv4 interfaces**, even when you pick a discovery interface or list peers manually. Restrict incoming connections to trusted computers with your firewall.

- **Sync:** Set a fixed port with `--sync-server-port=36742` and allow incoming TCP on that port from your peers. Otherwise the port can change at each launch.
- **Automatic discovery only:** Also allow IPv4 mDNS queries to `224.0.0.251` on UDP port `5353` and replies from UDP port `5353` to local ephemeral ports.

If a computer still doesn’t appear, [check where the connection stops](#a-computer-is-missing).
