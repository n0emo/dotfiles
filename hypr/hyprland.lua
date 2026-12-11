local cfgdir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config"))
package.path = package.path .. ";" .. cfgdir .. "/hypr/modules"

local hostname_file = io.open("/etc/hostname", "r")
local hostname = hostname_file and hostname_file:read("*l") or ""
if hostname_file then
	hostname_file:close()
end
if not pcall(require, "host-" .. hostname) then
	hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
end

require("vars")
require("autostart")
require("env")
require("input")
require("visuals")
require("windowrules")
require("keybinds")
