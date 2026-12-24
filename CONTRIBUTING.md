# Contributing

Thanks for helping! Contributions are welcome in two areas: **translations**
and **code improvements**.

## Translations

The app reads gettext `.po` catalogues directly — there is no compilation
step. English is the source language (the `msgid`); missing entries simply
fall back to English.

Included today: `pt_BR`. Other languages are wanted.

To add a language:

1. Copy `locale/pt_BR/LC_MESSAGES/sony-ult-gui.po` to
   `locale/<lang>/LC_MESSAGES/sony-ult-gui.po` (use a locale code such as
   `es`, `fr`, `de`, `ko`, `pt_BR`).
2. Translate every `msgstr`. Rules:
   - Keep placeholders and punctuation intact: `{battery}`,
     `Sony ULT WEAR — {battery}%`, ellipsis `…`.
   - Do not translate brand/product names: `Sony ULT WEAR`, `ULT WEAR`,
     `ULT Sound`, `ULT 1`, `ULT 2`, `ANC`, and codec names (`AAC`, `SBC`,
     `SBC XQ`, `LDAC`). Use the product's official naming in your language
     for features like Noise cancelling if Sony does so.
   - Update the `Language:` header in the file.
3. Test it locally:

   ```sh
   SONY_ULT_LANG=<lang> ./sony-ult-gui
   # or, without headphones connected, render a screenshot:
   SONY_ULT_APP_ID=org.jjunho.SonyUltGui.Test \
     SONY_ULT_LANG=<lang> ./sony-ult-gui --screenshot /tmp/shot.png
   ```

4. Send a pull request with only the new `.po` file (and the updated
   `Included today` line in this file).

You do not need the headphones to contribute a translation: the screenshot
mode above needs no Bluetooth connection (the window renders the
disconnected state).

## Code improvements

- **Scope:** this project is a thin GTK4/libadwaita GUI. Bluetooth protocol
  work belongs in the upstream backend
  ([pats01/sony-ult-wear-omarchy](https://github.com/pats01/sony-ult-wear-omarchy));
  fixes there should go upstream first.
- **Dependencies:** the app uses only the Python standard library plus
  PyGObject (GTK 4, libadwaita). Please do not add third-party Python
  packages without discussing it in an issue first.
- **Wire protocol:** keep talking to the backend through its
  `sony-ult serve --address <MAC>` JSON-lines interface
  (`command`, `value`, `event`, `response`); do not invoke the backend's
  internals directly.
- **Style:** match the existing single-file structure and keep changes
  focused. UI strings must go through `_()` and live in the `.po` catalogues.
- **Checks before opening a PR:**
  - `./sony-ult-gui --screenshot /tmp/shot.png` renders the window without
    Python errors.
  - For behaviour changes, test against real headphones when possible and
    describe what you verified (mode switches, physical button sync, etc.);
    state clearly what you could not test.
  - Language checks: `SONY_ULT_LANG=en` and `SONY_ULT_LANG=pt_BR` both render
    correctly.
- **Pull requests:** open against `master` with a short summary of what
  changed and why, plus the checks you ran. One focused change per PR.

## Reporting issues

Open an issue with your distribution, GTK/libadwaita versions, headphone model
and firmware if relevant, and the exact steps/output you saw.
