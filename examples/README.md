## Run the examples

### Recover a previous copy

Quit Omaclip if it’s already running. For local history without sync or passphrase setup, launch it with this command each time:

```sh
omaclip --remote-clipboards-disable
```

1. In a text editor, copy `first draft`. Wait for it to appear in Omaclip, then copy `final draft`.
2. Once you see both lines, switch to Omaclip and press <kbd>Ctrl</kbd> + <kbd>2</kbd>.
3. Paste in the editor. You’ll get `first draft` back.

Click the pin beside `first draft`. Now <kbd>Ctrl</kbd> + <kbd>1</kbd> brings it back, even as you copy more text.

### Send an image over Wi-Fi

Quit the local session. On two computers connected to the same trusted network, open Omaclip from the launcher or run `omaclip`.

Type the same strong passphrase on both computers and choose **Continue**. Don’t paste it: Omaclip already records copies during setup. By default, each computer shares its five most recent clips automatically.

1. Copy a small screenshot to the clipboard on the first computer.
2. On the second, press <kbd>]</kbd> in Omaclip to open **Remote Clipboard**.
3. Select the screenshot with the arrow keys. Press <kbd>Space</kbd> to preview it, then <kbd>Enter</kbd> to copy it.
4. Paste into an image editor.

### Connect two machines over a VPN

If the computers can’t find each other over your VPN, use `examples/mesh/start.sh` on both. Quit Omaclip, connect to the VPN and allow incoming TCP on port `36742` from the other computer.

Run the script from its directory with the **other computer’s VPN address**. Replace these example addresses with your own:

| On this computer | Run this command |
| --- | --- |
| Laptop (`100.101.102.103`) | `sh start.sh 100.104.105.106` |
| Desktop (`100.104.105.106`) | `sh start.sh 100.101.102.103` |

Use the same passphrase on both computers, then try the screenshot again.
