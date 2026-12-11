# Windows Terminal

Targets the Microsoft Store installation of Windows Terminal 1.25 or newer.
The `einstein-windows` Dotter package enables these settings.

In `.dotter/local.toml`, select the machine and load the Windows overrides:

```toml
packages = ["einstein-windows"]
includes = [".dotter/windows.toml"]
```

Run `dotter -d deploy` to inspect the plan, then `dotter deploy` to apply it.
Back up an existing regular `settings.json` before the first deployment; Dotter
will otherwise skip it. The target is
`~/AppData/Local/Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json`.

The font, disabled ligatures, dark/light palettes, 95% opacity without acrylic,
PowerShell launch command, and MSYS2 PATH additions follow `wezterm/wezterm.lua`.
Install JetBrains Mono Nerd Font Mono. Windows Terminal uses its Windows family
name `JetBrainsMono NFM`; WezTerm uses `JetBrainsMono Nerd Font Mono`.
The palettes were exported from the installed WezTerm
`20240203-110809-5046fc22`, including its version of Catppuccin Latte.

| Shortcut | Action |
| --- | --- |
| Ctrl+Shift+Left / Right | Previous / next tab, without the tab switcher |
| Ctrl+Shift+H | Open the Fish login shell in a Host tab |
| Ctrl+Shift+W | Close the current tab |
| Ctrl+Shift+C / V | Copy / paste |

Ctrl+C and Ctrl+V pass through to the running application. Existing Windows,
WSL, and Visual Studio profiles are retained. The Host profile requires MSYS2
Fish at `C:\msys64\usr\bin\fish.exe`.

Windows Terminal places the tab strip at the top; WezTerm's bottom tab strip
cannot be reproduced. Cursor shape is a filled box, with blink behavior left
to Terminal and the running application.
