<div align="center">

<img src="docs/media/icon.png" width="128" alt="">

# Jugular

Every window on your Mac, one shortcut away.<br>
The panel appears in about 50 ms. The app is 0.9 MB.<br>
Free, open source, and written in [Blood](https://blood-lang.org).

**[Download for Mac](https://github.com/dibas-np/jugular/releases/latest/download/Jugular.dmg)** or `brew install --cask dibas-np/tap/jugular`<br>
Apple silicon, macOS 15 or later. Notarized by Apple.

</div>

![Holding Option and pressing Tab moves through pictures of all open windows](docs/media/switch.webp)

Hold <kbd>⌥ Option</kbd>, press <kbd>Tab</kbd> until you reach your window, and let go. A quick tap takes you back to the last one. With <kbd>`</kbd> instead of <kbd>Tab</kbd>, you only see the windows of the app you're in.

## Type to find it

Keep holding <kbd>⌥</kbd> and type a few letters of a window's title or an app's name.

![Typing "hel" leaves only the window hello.blood](docs/media/search.webp)

## Tidy up without switching

<kbd>⌘ W</kbd> closes the chosen window, and the panel stays open for the next one. <kbd>⌘ M</kbd> minimizes, <kbd>⌘ F</kbd> goes full screen, <kbd>⌘ H</kbd> hides the app and <kbd>⌘ Q</kbd> quits it. The buttons on each window do the same.

![Closing a window from the panel](docs/media/close.webp)

## Point at the Dock

Point at an app's icon to see all of its windows, and click the one you want.

![Pointing at an icon in the Dock shows that app's windows](docs/media/dock.webp)

## Make it yours

| As a list | As icons |
| --- | --- |
| ![The windows as a list](docs/media/list.webp) | ![The windows as app icons](docs/media/icons.webp) |
| **In light mode** | **Only the app you're in** |
| ![The panel in light mode](docs/media/light.webp) | ![The two windows of one app](docs/media/app.webp) |

Choose the look, the size and your own shortcuts, or take over <kbd>⌘ Tab</kbd>. It's all in one window, and every change applies at once.

<p align="center"><img src="docs/media/settings.webp" width="560" alt="The settings window with the choices for the look"></p>

## Install

Drag Jugular to Applications and open it. The setup shows you what to allow, and lets you try the shortcut. So far it has only been used on macOS 27.

## Your privacy

Jugular goes online only to look for a new version on GitHub, usually once a day. You can turn that off in the settings. macOS asks you for two permissions:

- **Accessibility**, to switch and close windows, and to notice when you let go of the key.
- **Screen Recording**, for the pictures of your windows. Jugular never saves them. Without them, you see icons.

## Update or remove

When a new version is there, choose **Restart to Update** from Jugular's menu. It also installs when you quit.

To remove Jugular, choose **Quit Jugular** from its menu bar icon, so that macOS gets its shortcuts back. Then move the app to the Trash.

---

[All settings](docs/settings.md) · [Build Jugular](docs/building.md) · [Report a problem](https://github.com/dibas-np/jugular/issues) · [MIT license](LICENSE) and [notices](support/Licenses.txt)
