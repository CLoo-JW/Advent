-- Monitor Wiki: https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Date edited: 21/08/2026


-- Left monitor
hl.monitor({
    output    = "HDMI-A-1",
    mode      = "1920x1080@74.97",
    position  = "0x0",
    scale     = "1",
})

-- Right monitor (Main)
hl.monitor({
    output    = "HDMI-A-2",
    mode      = "1920x1080@200",
    position  = "1920x0",
    scale     = "1",
})

-- Set default monitor for cursor
hl.config({
    cursor = {
        default_monitor = "HDMI-A-2"
    }
})