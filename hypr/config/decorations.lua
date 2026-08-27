-- Date editied: 27/08/2026


-- Window decoration
hl.config({
    general = { -- General window -- [[ CHANGE WHEN THEME IS DECIDED ]] --
        gaps_in = 5, -- Between windows   
        gaps_out = { -- Between screen edges
            top = 2,
            right = 10,
            bottom = 8,
            left = 10,
        }, 

        border_size = 2,
        extend_border_grab_area = 20, -- Clickable border area
        resize_on_border = true, -- Drag border to resize
        hover_icon_on_border = false, -- Show drap icon

        col = {
            active_border = {
                colors = { CACHYLGREEN, CACHYDGREEN }, -- [[ MAKE MUTAGEN REPLACE THESE ]] --
                angle = 45, -- In degrees
            },
            inactive_border = CACHYGRAY,
        },

        float_gaps = 8, -- Floating window (DETERMINE LATER)
        snap = { -- Floating window (DETERMINE LATER)
            enabled = true,
            window_gap = 10,
            monitor_gap = 10,
            respect_gaps = true,
        },
    },
    -- group = { -- Window groups (Not used in tiled)
    --     col = {
    --         border_active = CACHYLBLUE,
    --         border_inactive = CACHYGRAY,
    --         border_locked_active = CACHYDBLUE,
    --         border_locked_inactive = CACHYGRAY,
    --     },
    --     groupbar = {
    --         col = {
    --             active = CACHYLGREEN,
    --             inactive = CACHYGRAY,
    --             locked_active = CACHYDBLUE,
    --             locked_inactive = CACHYGRAY,
    --         },
    --     },
    -- },
    decoration = { -- Window visual effects -- [[ CHANGE WHEN THEME IS DECIDED ]] --
        dim_special = 0.3, -- Dim other workspaces when special is active

        rounding = 12,
        rounding_power = 4.0, -- Larger → Increasingly smooth/square-ish curve

        active_opacity = 0.95,
        inactive_opacity = 0.85,
        fullscreen_opacity = 1,

        dim_inactive = true,
        dim_strength = 0.08,

        blur = {
            enabled = true,

            size = 5, -- Frosted-glass effect
            passes = 4, -- Smothens blur (Increases GPU load)
            ignore_opacity = false, -- Blur influenced by window opacity

            noise = 0.0, -- Adds grain [0.0 - 1.0]
            contrast = 0.0, -- Blurred background contrast [0.0 - 2.0]
            brightness = 0.0, -- Blurred background brightness [0.0 - 2.0]

            vibrancy = 0.0, -- Blurred background saturation [0.0 - 1.0]
            vibrancy_darkness = 0.0, -- Blurred background saturation for dark parts [0.0 - 1.0]

            special = true,
            popups = true, -- Right-click menus
        },

        shadow = {
            enabled = false,

            range = 8, -- Shadow size
            render_power = 3, -- How fast it fades

            color = "#00000080", -- Colour & Transparency

            offset = { 0, 2 }, -- Shift horizontal or vertical
            scale = 1.0, -- Shadow starting point
        },

        glow = { -- Similar to shadows
            enabled = false,

            range = 8,
            render_power = 3,
            color = CACHYLGREEN,
        },
    },
})
