## Using Omaclip

Press <kbd>[</kbd> for **Clipboard** or <kbd>]</kbd> for **Remote Clipboard**.

### Keyboard shortcuts

Shortcuts work while Omaclip has focus. On macOS, use **Control**.

| Keys | Action |
| --- | --- |
| <kbd>Ctrl</kbd> + <kbd>1</kbd> … <kbd>9</kbd> | Copy a numbered row in the current tab |
| <kbd>↑</kbd> / <kbd>↓</kbd> | Select a row |
| <kbd>Enter</kbd> | Copy the selected clip |
| <kbd>Space</kbd> | Open or close a preview |
| <kbd>Esc</kbd> | Close all previews, or clear the selection if none are open |
| <kbd>P</kbd> | Pin or unpin a local clip |
| <kbd>[</kbd> / <kbd>]</kbd> | Switch to local or remote history |
| <kbd>Ctrl</kbd> + <kbd>K</kbd> | Show or hide shortcuts |

Right-click a row to preview its text or image. You can open several previews at once. Click a preview to copy the whole clip.

### History and pins

**Clipboard** holds up to 50 clips by default. New clips appear below your pins, newest first. Copying an older clip leaves it in place. History and pins stay in memory until you quit.

<kbd>Ctrl</kbd> + <kbd>1</kbd> copies the first clip you pin, <kbd>Ctrl</kbd> + <kbd>2</kbd> the second, and so on. Pinning changes the order on this computer only. Recent pinned clips still sync.

By default, pinning a fourth clip unpins the oldest pin. When history fills up, Omaclip removes the oldest unpinned clip. [Change the history and pin limits](#configuration).

### Screenshots and image files

Copy a screenshot, choose **Copy Image** in a browser, or copy a single image file in Finder or a Linux file manager. Click its thumbnail in Omaclip, then paste the image into an editor.

Omaclip preserves PNGs and converts JPEG, GIF, BMP, TIFF and WebP to PNG when you copy from history. Animated GIFs use the first frame. AVIF, HEIC and HEIF support varies by platform.

### Image and text limits

The default limits are 5 MB for PNGs and 2 MB for other images. Text uses the larger of the two limits.

An exclamation mark means the image exceeded its limit. On Linux, an oversized screenshot can be skipped without appearing in history.

To raise the limits, restart Omaclip with the new sizes and copy the image again.

```sh
omaclip --clipboard-max-png-image-mb=10 --clipboard-max-non-png-image-mb=5
```
