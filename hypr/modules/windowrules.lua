-- Window rules (new hl.window_rule API: match table + effects)
-- Static effects are evaluated once at window open (matching initial title/class).

-- Float everything by default, tile the classes we care about
hl.window_rule({ match = { class = ".*" }, float = true })
hl.window_rule({ match = { class = "^(org.wezfurlong.wezterm)$" }, tile = true })
hl.window_rule({ match = { class = "^(zen)$" }, tile = true })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, tile = true })
hl.window_rule({ match = { class = "^(Chromium-browser)$" }, tile = true })
hl.window_rule({ match = { class = "^(obsidian)$" }, tile = true })

-- Zen: transient download/open popups
hl.window_rule({ match = { class = "^(zen)$", title = " (Opening)(.*)" }, float = true })
hl.window_rule({ match = { class = "^(zen)$", title = "^()$" }, float = true })

-- Prevent Steam focus issues
hl.window_rule({ match = { title = "^()$", class = "^(steam)$" }, stay_focused = true })
hl.window_rule({ match = { title = "^()$", class = "^(steam)$" }, min_size = "1 1" })

-- Ignore noisy Xwayland windows with no class/title
hl.window_rule({
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- Zen Picture-in-Picture
hl.window_rule({ match = { class = "^(zen)$", title = "^(Picture-in-Picture)$" }, keep_aspect_ratio = true })
hl.window_rule({ match = { class = "^(zen)$", title = "^(Picture-in-Picture)$" }, border_size = 0 })
hl.window_rule({ match = { class = "^(zen)$", title = "^(Zen)$" }, pin = true })
hl.window_rule({ match = { class = "^(zen)$", title = "^(Picture-in-Picture)$" }, pin = true })
hl.window_rule({ match = { class = "^(zen)$", title = "^(Zen)$" }, float = true })
hl.window_rule({ match = { class = "^(zen)$", title = "^(Picture-in-Picture)$" }, float = true })

-- Workspace assignment on open
hl.window_rule({ match = { class = "^(zen)$" }, workspace = "1 silent" })
hl.window_rule({ match = { class = "^(org.wezfurlong.wezterm)$" }, workspace = "2 silent" })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, workspace = "3 silent" })
hl.window_rule({ match = { class = "^(obsidian)$" }, workspace = "4 silent" })
