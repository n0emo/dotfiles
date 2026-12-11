-- Keybinds
local v = require("vars")
local MOD = "SUPER"

hl.bind(MOD .. " + Q", hl.dsp.exec_cmd(v.terminal))
-- hl.bind(MOD .. " + C", hl.dsp.window.close())
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind(MOD .. " + M", hl.dsp.exit())
hl.bind(MOD .. " + E", hl.dsp.exec_cmd(v.fileManager))
hl.bind(MOD .. " + V", hl.dsp.window.float())
hl.bind(MOD .. " + R", hl.dsp.exec_cmd(v.menu))
hl.bind(MOD .. " + B", hl.dsp.exec_cmd("/home/albert/waybar.sh"))
hl.bind("Print", hl.dsp.exec_cmd("hyprshot --freeze --mode region"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot --freeze --mode output"))

-- Fullscreen mode 1 (maximize, keeps bars/gaps)
hl.bind(MOD .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Move focus with mainMod + hjkl
hl.bind(MOD .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(MOD .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(MOD .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(MOD .. " + j", hl.dsp.focus({ direction = "down" }))

hl.bind(MOD .. " + SHIFT + l", hl.dsp.exec_cmd("hyprlock"))

-- Switch workspaces with mainMod + [0-9]
for i = 1, 9 do
	hl.bind(MOD .. " + " .. i, hl.dsp.focus({ workspace = tostring(i) }))
	hl.bind(MOD .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = tostring(i) }))
end
hl.bind(MOD .. " + 0", hl.dsp.focus({ workspace = "10" }))
hl.bind(MOD .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }))
hl.bind(MOD .. " + W", hl.dsp.focus({ workspace = "11" }))
hl.bind(MOD .. " + SHIFT + W", hl.dsp.window.move({ workspace = "11" }))

-- Scratchpad (special workspace)
hl.bind(MOD .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(MOD .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces with mainMod + scroll
hl.bind(MOD .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(MOD .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB drag
hl.bind(MOD .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(MOD .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
