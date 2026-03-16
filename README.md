# US-hi Keyboard Layout
**Created by Mauricio Feijo** | **License:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

If you've ever used the **US International** layout on Windows to type accents, this is the Linux equivalent — but cleaner. No accidental triggers on common punctuation.

A customized US QWERTY layout for Portuguese and Spanish speakers. Uses a selective **Dead Key** system to provide essential accents without leaving the standard US keyboard feel.

Works on any Linux system running X11/XKB (GNOME, KDE, etc.).

---

> **What's a dead key?** It's a key that "waits" — press it, then press a letter, and you get an accented character. Nothing happens until you press the second key.

## Typing Guide — The "Wait" System

Press the **Trigger Key** first, then the **Letter**.

| Want... | Press Trigger | Then Letter |
| :--- | :--- | :--- |
| **á / é / í / ó / ú** | `'` (Single Quote) | vowel |
| **ç** | `'` (Single Quote) | `c` |
| **ã / õ** | `~` (Shift + \`) | `a` or `o` |
| **ñ** | `~` (Shift + \`) | `n` |
| **à** | `` ` `` (Grave) | `a` |
| **€** | Right Alt (AltGr) | `e` |

> **Literal `'` or `~`?** Press the trigger key followed by **Space**.

---

## Installation

1. Download `us_hi` and `install.sh` to the same folder.
2. Open a terminal in that folder.
3. Run:
```bash
   sudo chmod +x install.sh && sudo ./install.sh
```
4. Done — US-hi is now your active layout. No logout required.

---

## Uninstallation
```bash
sudo chmod +x uninstall.sh && sudo ./uninstall.sh
```

Then log out and back in.

---

## Dependencies

- **X11/XKB** — standard on most Linux distros
- **Python 3** — used by the installer for reliable XML editing (pre-installed on virtually all Linux systems)
- **Root privileges** — required to write to `/usr/share/X11/xkb/`

---

## Files

| File | Description |
| :--- | :--- |
| `us_hi` | XKB symbol definition |
| `install.sh` | Installer script |
| `uninstall.sh` | Uninstaller script |

---

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — free to use, share, and adapt with attribution.
