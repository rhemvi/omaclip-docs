## Keyboard shortcuts

These shortcuts work while Omaclip has focus. On macOS, use **Control**, not Command. Once you’ve chosen a clip, switch back to your app and paste as usual.

| Keys | Action |
| --- | --- |
| <kbd>Ctrl</kbd> + <kbd>1</kbd> … <kbd>9</kbd> | Copy a numbered row in the current tab. |
| <kbd>↑</kbd> / <kbd>↓</kbd> | Move up or down the list. |
| <kbd>Space</kbd> | Open or close a preview without copying. |
| <kbd>Enter</kbd> | Copy the selected entry. |
| <kbd>P</kbd> | Pin or unpin a local entry. |
| <kbd>Esc</kbd> | Close previews, or clear the selection if none are open. |
| <kbd>[</kbd> / <kbd>]</kbd> | Switch to **Clipboard** or **Remote Clipboard**. |
| <kbd>Ctrl</kbd> + <kbd>K</kbd> | Show or hide the shortcut list. |

### Preview before copying

Right-click a row or click its chevron to see the full text or a larger image. You can leave several previews open to compare them. Click the text or image to copy the whole entry, even when only part of it is visible.

## History and images

**Clipboard** shows your newest copies first, below any pins. Copying the same thing twice in a row creates one entry. Choosing an older clip puts it back on the system clipboard without rearranging your history.

**Quitting clears history and pins.** Both live in memory. To keep them when you close the window, use the [system tray](#system-tray). Quitting doesn’t clear the system clipboard.

### Keep frequently used entries at the top

Pins get the first shortcuts in the order you pin them. Pin an address, then a signature: <kbd>Ctrl</kbd> + <kbd>1</kbd> copies the address and <kbd>Ctrl</kbd> + <kbd>2</kbd> copies the signature.

By default, you can pin **three** of your **50** entries. Pin a fourth and the first returns to its original place in history. When history fills up, the oldest unpinned entry makes room for the next copy. You can [change both limits](#configuration).

### Copy a screenshot or image file

Save a screenshot to the clipboard, choose **Copy Image** in a browser, or copy a single image file in Finder or a Linux file manager. Click its thumbnail in Omaclip, then paste into an editor. You’ll get the image, not its path.

Omaclip pastes PNGs unchanged and converts JPEG, GIF, BMP, TIFF and WebP to PNG. For animated GIFs you get the first frame. AVIF, HEIC and HEIF support varies by platform.

### Image and text limits

A row marked **!** means the image was too large. The defaults are **5 MB for PNG** and **2 MB for other images**. To raise the limits, quit Omaclip, restart it with the new sizes and copy the image again:

```sh
omaclip --clipboard-max-png-image-mb=10 --clipboard-max-non-png-image-mb=5
```

Text uses the larger of the two limits: 5 MB by default, 10 MB in this example.

## System tray

Normally, closing the window quits Omaclip. To keep recording copies while the window is closed, launch it with `omaclip --tray-enable`. Click the tray icon to show or hide the window. Choose **Quit Omaclip** from the tray menu to end the session.

### Start in the background

For local history, add this command to your desktop’s startup applications:

```sh
omaclip --remote-clipboards-disable --tray-enable --tray-start-hidden
```

For sync, [set a passphrase](#set-a-passphrase) in a visible window first, then omit `--remote-clipboards-disable` from the startup command.

If the window opens anyway, make sure your desktop panel starts before Omaclip. Without a working tray, Omaclip opens a window so you can still reach it.
