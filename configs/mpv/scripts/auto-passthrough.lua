-- auto-passthrough.lua
-- Automatically switches mpv's bitstream passthrough (audio-spdif) on/off
-- depending on whether the current default audio output is digital or analog:
--
--   Digital (HDMI / IEC958 S-PDIF)  -> passthrough ON  (TrueHD Atmos, DTS-HD MA, DTS:X, E-AC-3, AC-3, DTS)
--   Analog  (speakers / USB DAC / BT / unknown) -> passthrough OFF (mpv decodes to PCM instead)
--
-- This means: no config editing when you connect/disconnect an AVR or soundbar.
-- Re-evaluated at startup, on every file load, and every 30 s.
--
-- Notes:
--  * Switching the output device *during* playback takes effect the next time
--    mpv opens an audio stream (reliably: from the next file onward).
--  * TrueHD/Atmos and DTS:X really need HDMI; over optical S/PDIF the higher
--    bitrates may not fit (if that happens, trim PASS_THROUGH below).
--  * If you pin a specific device via --audio-device in mpv.conf, this script
--    still inspects the system default sink.

local PASS_THROUGH = "ac3,eac3,dts,dts-hd,truehd"

local function default_sink_name()
    local f = io.popen("pactl info 2>/dev/null", "r")
    if not f then return nil end
    local out = f:read("*a")
    f:close()
    for line in out:gmatch("[^\r\n]+") do
        local name = line:match("^Default Sink:%s*(.+)$")
        if name then return name end
    end
    return nil
end

local function is_digital(name)
    if not name then return false end
    name = name:lower()
    if name:match("analog") then return false end
    if name:match("hdmi") or name:match("iec958")
        or name:match("spdif") or name:match("digital") then
        return true
    end
    return false -- unknown/virtual sinks (e.g. EasyEffects) -> decode, the safe choice
end

local last_state = nil

local function apply()
    local digital = is_digital(default_sink_name())
    if digital == last_state then return end
    last_state = digital
    if digital then
        mp.command(("set audio-spdif %s"):format(PASS_THROUGH))
    else
        mp.command('set audio-spdif ""')
    end
    mp.msg.info("auto-passthrough: " .. (digital
        and "digital output detected -> passthrough ON"
        or "analog/unknown output -> passthrough OFF (decoding)"))
end

apply()
mp.register_event("file-loaded", apply)
mp.add_periodic_timer(30, apply)
