# Sony ULT WEAR GUI

A small open-source GTK4 / libadwaita desktop app for GNOME and other Linux
desktops to control **Sony ULT WEAR (WH-ULT900N)** Bluetooth headphones — a
desktop alternative to Sony's Sound Connect (Headphones Connect) phone app,
no phone needed.

**Keywords:** Sony ULT WEAR, WH-ULT900N, Sony Sound Connect alternative,
Headphones Connect, ANC, ambient sound, ULT bass, LDAC, codec, PipeWire,
GTK4, libadwaita, GNOME, Linux, Python.

![Sony ULT WEAR window showing noise cancelling, ULT sound and connection quality controls](docs/screenshot-en.png)

## Features

- **Noise cancelling**: Off, ANC, Ambient, Voice (Focus on Voice)
- **ULT Sound**: Off, ULT 1, ULT 2
- **Connection quality**: switch between the codecs advertised for the
  current connection (AAC, SBC, SBC XQ, LDAC) through PipeWire's runtime
  Bluetooth interface
- **Battery** level and a live summary of the active modes
- **Live sync**: changes made with the physical headphone buttons update the
  window automatically
- Keyboard/mouse friendly, follows the system light/dark theme
- Translations via gettext `.po` files (Portuguese included — more languages welcome)

## Supported devices

Tested on the Sony ULT WEAR (WH-ULT900N). The same protocol family may work on
other Sony headphones that expose the ULT WEAR V2 RFCOMM interface, but only
the ULT WEAR is verified.

## How it works

The Bluetooth protocol is not implemented here. The app is a GUI over the
MIT-licensed backend [pats01/sony-ult-wear-omarchy](https://github.com/pats01/sony-ult-wear-omarchy),
pinned to a known commit by the installer. It talks to the backend's
`sony-ult serve --address <MAC>` JSON-lines interface, keeping the RFCOMM
control session alive for fast responses and live state notifications.

## Install

Requirements: Linux with BlueZ (`bluetoothctl`), Git, Python 3 with PyGObject,
GTK 4 and libadwaita (on Ubuntu: `python3-gi gir1.2-gtk-4.0 gir1.2-adw-1`).

```sh
git clone https://github.com/jjunho/sony-ult-gui.git
cd sony-ult-gui
./install.sh
```

The installer:

- clones the pinned backend into `~/.local/share/sony-ult-gui/sony-ult-wear-omarchy`
- copies the app and its locales into `~/.local/share/sony-ult-gui`
- links `~/.local/bin/sony-ult-gui` and installs the desktop entry + icon

Then open **Sony ULT WEAR** from the app menu or run `sony-ult-gui`.

## Notes

- The headphones accept one control connection at a time: while the window is
  open, the backend CLI and Sony's phone app cannot connect. Close the window
  to release it.
- The headphone address is discovered with `bluetoothctl devices Connected`
  (names `ULT WEAR` / `WH-ULT900N`). Override with `SONY_ULT_ADDRESS=MAC`.
- Environment variables: `SONY_ULT_BACKEND` (backend checkout),
  `SONY_ULT_LANG` (`pt_BR`, `en`, …), `SONY_ULT_ADDRESS`.
- `./sony-ult-gui --screenshot out.png` renders the window to a PNG and exits
  (useful for docs).

## Translations

Catalogues live in `locale/<lang>/LC_MESSAGES/sony-ult-gui.po` (gettext PO
format, read directly at startup — no compilation step). The UI follows
`LANG`/`LC_MESSAGES`; `SONY_ULT_LANG` overrides it for testing.

**Help wanted:** new languages are welcome. Copy
`locale/pt_BR/LC_MESSAGES/sony-ult-gui.po` to
`locale/<lang>/LC_MESSAGES/sony-ult-gui.po`, translate every `msgstr`, and
re-run `./install.sh`. See [CONTRIBUTING.md](CONTRIBUTING.md) for the rules
and how to test without headphones.

## Contributing

Contributions are welcome — both **translations** (no headphones needed) and
**code improvements**. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before
opening an issue or a pull request.

## Credits & license

- Control backend and protocol implementation:
  [pats01/sony-ult-wear-omarchy](https://github.com/pats01/sony-ult-wear-omarchy) (MIT)
- Protocol research: [Leonard013/sony-ult-ctl](https://github.com/Leonard013/sony-ult-ctl) (MIT)
- This app: MIT, see [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
