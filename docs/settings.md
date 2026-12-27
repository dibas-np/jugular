# All settings

The settings window has all of these. Jugular saves your changes in `~/.config/jugular/config.json`. You can also edit that file or make it a link.

```json
{
	"hold": "control+option",
	"style": "list",
	"shortcuts": [{ "hold": "option", "key": "s", "spaces": "current" }],
	"exceptions": [{ "app": "Mail", "windows": "title", "title": "draft" }]
}
```

## Settings for the panel

Switches are `true` or `false`, and `true` by default.

| Name | Values | Default |
| --- | --- | --- |
| `hold` | `option`, `command`, `control`, or two joined with `+` | `option` |
| `key` | `tab`, `space`, `grave` | `tab` |
| `app_key` | switch: <code>`</code> shows one app's windows | |
| `letters` | `search`, or `act`: W, M, F, H, and Q work without Command | `search` |
| `hover` | switch: the pointer chooses | |
| `show_delay` | 0 to 1000 ms | 0 |
| `order` | `recent`, `title`, `app` | `recent` |
| `screens` | `all`, `pointer` | `all` |
| `minimized`, `hidden`, `other_spaces` | switches: show these windows | |
| `windowless` | switch: show apps without windows | |
| `style` | `thumbnails`, `icons`, `list` | `thumbnails` |
| `list_from` | 0 (never) to 50 windows | 0 |
| `material` | `glass`, `clear`, `frosted`, `solid` | `glass` |
| `theme` | `system`, `light`, `dark` | `system` |
| `size` | 60 to 400 pt | 170 |
| `spacing` | 4 to 30 pt | 10 |
| `corners` | 0 to 40 pt | 22 |
| `text` | 10 to 20 pt | 13 |
| `buttons` | `chosen`, `always`, `never` | `chosen` |
| `status`, `badges` | switches: status icons, unread counts | |
| `menubar` | switch: menu bar icon | |
| `updates` | switch: ask GitHub once a day | |

## Settings for Dock previews

| Name | Values | Default |
| --- | --- | --- |
| `dock` | switch | |
| `dock_delay` | 0 to 2000 ms | 250 |
| `dock_size` | 60 to 300 pt | 120 |

## More shortcuts

`shortcuts` holds up to 7 more. Each has its own `hold`, `key` (also a letter or digit), `screens`, `minimized`, `hidden`, and:

| Name | Values |
| --- | --- |
| `apps` | `all`, `active`, `others` |
| `spaces` | `all`, `current` |

## Exceptions for one app

| Name | Values |
| --- | --- |
| `app` | the app's name |
| `windows` | `show`, `hide`, `title` (hide by `title`), `none` (hide without windows) |
| `shortcuts` | `on`, `off`, `fullscreen` (off in full screen) |

## Command-Tab

`"hold": "command"` takes Command-Tab from macOS. Quit other window switchers first. Quitting Jugular gives it back. After a crash, start Jugular again.

## Limits

- Jugular uses private macOS functions. If Apple removes them, Jugular reaches only the current Space.
- In a Space you have not visited yet, Jugular can miss untitled windows and can fail to close or minimize others.
