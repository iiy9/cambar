<p align="center"><img src="docs/icon.png" width="112" alt=""></p>
<h1 align="center">Cambar</h1>
<p align="center"><b>Check your hair. Then join the call.</b></p>

<p align="center"><img src="docs/demo.gif" width="860" alt="Animation: a click opens the camera preview, another click closes it"></p>

Click the icon, see yourself, close it. The camera is on only while the panel is open, and nothing is recorded.

## Install

```sh
brew tap iiy9/cambar https://github.com/iiy9/cambar
brew install iiy9/cambar/cambar
cambar
```

The last command copies Cambar to `/Applications` and opens it. Run it again after an update.

Homebrew builds Cambar on your Mac, which needs Xcode or its Command Line Tools, version 27 on macOS 27. There is no ready-made download, because the app is not notarized by Apple.

To build it without Homebrew:

```sh
git clone https://github.com/iiy9/cambar
cd cambar
./build.sh install
```

Requires macOS 26 or later and Apple silicon. Tested on macOS 27.

## Use

- **Click the icon** to open the preview. The first time, allow the camera.
- **Mirror** flips the picture, the way video call apps show you to yourself.
- **Pick a camera** if you have more than one. Cambar remembers it.

## Limits

- Cambar needs the Camera permission. It asks for nothing else.
- After an update macOS may ask for the camera again, because the app is built on your Mac and not signed with an Apple certificate.
- It is a preview only. There is no photo or video recording.

## Uninstall

Turn off **Start at login**, then:

```sh
cambar uninstall
brew uninstall cambar
```

## Files

| File | What it does |
|---|---|
| `Sources/MenuApp.swift` | The menu bar icon, shared by this family |
| `Sources/Panel.swift` | The camera and the panel |
| `build.sh` | Build and install |
| `Tools/demo.sh` | Redraws the animation above, from the real panel and made-up data |

## More from this family

<p align="center">
  <a href="https://github.com/iiy9/tuckbar"><img src="https://raw.githubusercontent.com/iiy9/tuckbar/main/docs/card.png" width="32%" alt="Tuckbar: hide menu bar icons, or group them behind one"></a>
  <a href="https://github.com/iiy9/portbar"><img src="https://raw.githubusercontent.com/iiy9/portbar/main/docs/card.png" width="32%" alt="Portbar: see what runs on which port, and stop it"></a>
  <a href="https://github.com/iiy9/clipbar"><img src="https://raw.githubusercontent.com/iiy9/clipbar/main/docs/card.png" width="32%" alt="Clipbar: find what you copied five copies ago"></a>
</p>

Too many icons now? Tuckbar puts them behind one.

## Contributing

Bug reports, ideas and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

[MIT license](LICENSE)
