# Dotter configuration

Run `just init` from the repository to create an ignored `.dotter/local.toml`:

```toml
includes = [".dotter/linux.toml"]
packages = []
```

The recipe selects `linux.toml`, `macos.toml`, or `windows.toml` according to
the OS running Just, and `termux.toml` on Android or when `TERMUX_VERSION` is set.
It preserves any existing local configuration. WSL uses the Linux configuration;
native Windows uses the Windows configuration.

Choose individual packages or a host profile before running `just deploy`:

| OS include | Existing host profile |
| --- | --- |
| `.dotter/linux.toml` | `einstein-linux` |
| `.dotter/macos.toml` | `macbook-air` |
| `.dotter/windows.toml` | `einstein-windows` (`ryzenpc-windows` alias) |
| `.dotter/termux.toml` | `weierstrass-termux` |

`global.toml` defines packages, dependencies, and host profiles. All file
destinations live in the four platform includes. Include exactly one platform file;
unsupported platform packages have no file mappings on that platform.
Include paths are relative to the repository, where Dotter is run.

## Platform destinations

| Package | Linux | macOS | Windows |
| --- | --- | --- | --- |
| Git | `~/.config/git` | `~/.config/git` | `~/.config/git` |
| Neovim | `~/.config/nvim` | `~/.config/nvim` | `$LOCALAPPDATA/nvim` |
| Nushell | `~/.config/nushell` | `~/Library/Application Support/nushell` | `$APPDATA/nushell` |
| WezTerm | `~/.config/wezterm` | `~/.config/wezterm` | `~/.config/wezterm` |
| VSCodium | `~/.config/VSCodium/User` | `~/Library/Application Support/VSCodium/User` | `$APPDATA/VSCodium/User` |
| Zed | `~/.config/zed` | `~/.config/zed` | `$APPDATA/Zed` |
| Yazi | `~/.config/yazi` | `~/.config/yazi` | `$APPDATA/yazi/config` |
| clangd | `~/.config/clangd/config.yaml` | `~/Library/Preferences/clangd/config.yaml` | `$LOCALAPPDATA/clangd/config.yaml` |
| clang-format / clang-tidy | `~/.clang-format`, `~/.clang-tidy` | Same | Same |
| Starship | `~/.config/starship.toml` | Same | Same |
| Global Justfile | `~/justfile` | Not deployed | Not deployed |

Fish and its integrations, tmux, and Kitty are mapped only on Unix. Hyprland,
Niri, Rofi, Waybar, and wpaperd are Linux-only. Yabai, skhd, Colima, and the
Homebrew Fish profile are macOS-only. The Linux Git credential helper is an
extra file in the regular `git` package, without a separate `git-linux` package.
The global Justfile contains Linux/GNU-specific migration commands, so its
package is Linux-only. It is explicitly symlinked so Dotter does not interpret
Just's `{{ ... }}` expressions as Handlebars templates.

Termux uses its own include for Unix CLI tools and the Kanagawa terminal palette,
without the Linux desktop credential helper. Select the phone profile with:

```toml
includes = [".dotter/termux.toml"]
packages = ["weierstrass-termux"]
```

The `termux` package deploys only the palette; `weierstrass-termux` also selects
`unix-cli`. Existing local services such as the mDNS responder are preserved.

Windows Terminal, Komorebi, and whkd are mapped only on Windows and are
included in the Windows host profile. See `windows-terminal/README.md`
for terminal setup and shortcuts.

`posh` targets the default PowerShell 7 current-user/current-host profile at
`~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1`. For redirected
Documents folders or a different PowerShell host, inspect `$PROFILE` in that
host and override the destination in `local.toml`, for example:

```toml
[files]
"Microsoft.PowerShell_profile.ps1" = "C:/Users/Albert/OneDrive/Documents/PowerShell/Microsoft.PowerShell_profile.ps1"
```

Paths assume the applications' default configuration roots. Custom
`XDG_CONFIG_HOME`, Nushell's `--config-home`, Neovim app names, or portable application
installs may need local `[files]` overrides. Windows mappings use the actual
`APPDATA` and `LOCALAPPDATA` environment variables rather than hardcoded drive
letters. Home-directory clang-format/clang-tidy defaults only apply to source
trees underneath that home directory; project configuration still takes precedence.

## Hooks

Unix uses `post_deploy.sh`; Windows uses `post_deploy.bat`. Dotter 0.13.5+
discovers the batch sibling automatically. The shell hook also forwards to
the batch template on Windows so native Dotter 0.13.4 works too.

The hooks create a local, unversioned `~/.gitconfig` only when the `git`
package is selected and its XDG configuration exists. Existing files and
symlinks are preserved. No hook actions run for the initial empty package set.
