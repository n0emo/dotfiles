local wezterm = require 'wezterm'

local function get_appearance()
  -- Keep KDE startup dark even if the desktop appearance isn't ready yet.
  if os.getenv('KDE_FULL_SESSION') == 'true' then
    return 'Dark'
  end
  if wezterm.gui then
    return wezterm.gui.get_appearance()
  end
  return 'Dark'
end

local config = wezterm.config_builder()

if get_appearance():find 'Dark' then
  config.color_scheme = 'Kanagawa (Gogh)'
else
  config.color_scheme = 'Catppuccin Latte'
end

config.window_background_opacity = 0.95
config.win32_system_backdrop = "Disable"
config.window_close_confirmation = 'NeverPrompt'

config.tab_bar_at_bottom = true

config.font = wezterm.font {
  family = 'JetBrainsMono Nerd Font Mono',
  harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' },
}
config.font_size = 14
config.warn_about_missing_glyphs = false

local host_profile = {
  label = 'Host',
  args = { 'fish', '-l' },
  cwd = '$HOME',
}

local act = wezterm.action

config.keys = {
  {
    key = "LeftArrow",
    mods = "CTRL|SHIFT",
    action = act.ActivateTabRelative(-1),
  },
  {
    key = "RightArrow",
    mods = "CTRL|SHIFT",
    action = act.ActivateTabRelative(1),
  },
  {
    key = 'h',
    mods = 'CTRL|SHIFT',
    action = act.SpawnCommandInNewTab(host_profile)
  },
  {
    key = 'w',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.CloseCurrentTab { confirm = false },
  },
}

if wezterm.target_triple == 'x86_64-pc-windows-msvc' then
  config.set_environment_variables = {
    PATH =
      os.getenv("PATH")
      .. ";C:\\msys64\\ucrt64\\bin"
      .. ";C:\\msys64\\usr\\bin",
  }

  -- GUI launches may omit the Microsoft Store aliases from PATH.
  local pwsh = "pwsh.exe"
  local appdata = os.getenv("LOCALAPPDATA")
  local alias = "Microsoft/WindowsApps/pwsh.exe"
  if appdata and #wezterm.glob(alias, appdata) > 0 then
    pwsh = appdata .. "/" .. alias
  end
  config.default_prog = { pwsh, "-NoLogo" }
end

wezterm.on("open-uri", function(window, pane, uri)
  if os.getenv("KDE_FULL_SESSION") ~= "true" then
    return true
  end

  local nuri, n = string.gsub(uri, "file://" .. wezterm.hostname(), "file://")
  if n == 1 then
    window:perform_action(
      wezterm.action.SpawnCommandInNewWindow({
        args = { "kioclient", "exec", nuri },
      }),
      pane
    )
    return false
  end
end)

return config
