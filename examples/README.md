## Run the examples

Start with a single machine, then try a second one on your network. Quit any running instance of Omaclip first. If you enabled the tray, choose **Quit Omaclip** from its menu.

### Recover a previous copy

Launch Omaclip with networking off, room for 100 entries and five pins. This is the command in `examples/local/start.sh`.

```sh
omaclip --remote-clipboards-disable \
  --clipboard-max-history=100 \
  --clipboard-max-pinned=5
```

1. In a text editor, copy `first draft`, wait until it appears in Omaclip, then copy `final draft`.
2. Focus Omaclip. Press **Ctrl+2** to put `first draft` back on your clipboard. Paste in the editor to check the result.
3. Return to Omaclip, select `first draft` with the arrow keys and press **P**. Copy another line in your editor. The pinned row stays at the top, ready for **Ctrl+1**.

### Send an image over Wi-Fi

Quit the local-only instance. On two computers connected to the same trusted LAN, run:

```sh
omaclip
```

Use the same passphrase on both. Copy a small PNG on the first computer. On the second, press **]** in Omaclip to open **Remote Clipboard**. Find the first computer’s name, select the image and press **Space** to preview it. Press **Enter**, then paste into an image editor. Press **[** to return to your own history.

### Connect two machines over a VPN

If multicast doesn’t reach the other computer, use `examples/mesh/start.sh` instead. Both machines need a route to one another and permission to receive TCP traffic on port `36742` over the VPN.

From the directory containing the script, run the launcher with the **other computer’s** VPN address. For example, if the laptop is `100.101.102.103` and the desktop is `100.104.105.106`, run `sh start.sh 100.104.105.106` on the laptop and `sh start.sh 100.101.102.103` on the desktop. Replace both addresses with your own and use the same passphrase. Try the image example again.
