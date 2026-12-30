-- Your keybinds. dms setup never overwrites this file.
-- Loaded after binds.lua: binding a stock key here replaces it, hl.unbind("SUPER + X") frees it.
-- Saving in the DMS keybind editor rewrites this file and keeps only hl.bind/hl.unbind lines.

hl.unbind("F6")
hl.bind("F6", hl.dsp.global("com.discordapp.Discord:discord-toggle-mute"), { description = "Toggle Mute" })
hl.unbind("F7")
hl.bind("F7", hl.dsp.global("com.discordapp.Discord:discord-toggle-deafen"), { description = "Toggle Deafen" })
