By default, **Remote Clipboard** shows up to five recent clips from each computer. The list updates automatically. Click a clip to copy it to your system clipboard.

Omaclip finds computers with multicast DNS (mDNS) and uses the shared passphrase to verify their HTTPS certificates. It checks for changes every two seconds and downloads only missing text and images.

### Shared history

To show only your laptop’s latest clip on other computers, run this command on the laptop.

```sh
omaclip --remote-clipboards-max-history=1
```

After reconnecting, Omaclip fetches each computer’s current list. The [sharing limit](#flags-and-environment-variables) applies even if you copied more clips while offline.

### Change or recover a passphrase

Omaclip stores the passphrase in plain text in `~/.config/omaclip/config.json` or the file specified by `--config-path`.

To change it, quit Omaclip and rename the file on each computer. Reopen Omaclip and enter the new passphrase on all of them. Use 8–128 characters (up to 128 UTF-8 bytes) with no leading or trailing spaces.
