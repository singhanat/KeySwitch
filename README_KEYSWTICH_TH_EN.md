# KeySwitch TH-EN
### Lightweight Thai–English Keyboard Layout Converter for Windows

KeySwitch TH-EN is a lightweight Windows utility designed to instantly fix
mistyped Thai–English text caused by using the wrong keyboard layout.

It allows users to correct text with a single keyboard shortcut, without retyping
or manually switching input languages. The tool runs silently in the background
and focuses on speed, reliability, and minimal system impact.

Implemented using **AutoHotkey v2**.

---

## Key Features
- Thai ↔ English conversion (Thai Kedmanee layout)
- Single hotkey correction (**Shift + Backspace**)
- Works across most Windows applications
- No UI, runs silently in the system tray
- Minimal, fast, and easy to extend

---

## Requirements
- Windows 10 / Windows 11
- AutoHotkey v2  
  https://www.autohotkey.com/

---

## Usage
**Hotkey:**  
`Shift + Backspace`

- Converts selected text
- Or converts the previous word if nothing is selected

---

## Compile to EXE
Right-click the `.ahk` file and choose:

```
Compile Script
```

The generated `.exe` can run without AutoHotkey installed.

---

## Run at Startup
1. Press `Win + R`
2. Type:
   ```
   shell:startup
   ```
3. Place the `.ahk` or `.exe` file into the Startup folder

---

## License (MIT)

This project is licensed under the **MIT License**.

### In short (human-readable summary):
- You can **use**, **modify**, **copy**, **distribute**, and **sell** this software
- You can use it in **personal**, **educational**, or **commercial** projects
- You **must keep** the copyright notice and license text
- The software is provided **“as is”**, without warranty

### Full license text:
See the `LICENSE` file for the complete and legally binding MIT License text.

---

## 🙌 Notes
- Supports **Thai Kedmanee keyboard layout**
- Pattachote layout is not supported (yet)
- This is a focused utility project — simple by design
