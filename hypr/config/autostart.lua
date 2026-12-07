-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("noctalia")
    -- hl.exec_cmd("env QSG_RHI_BACKEND=vulkan QSG_RENDER_LOOP=basic MALLOC_ARENA_MAX=2 MALLOC_TRIM_THRESHOLD_=131072 qs -c advent")
    -- hl.exec_cmd("awww-daemon")
    hl.exec_cmd("xhost +SI:localuser:root")
end)
