-- Workspace rules wiki: https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Date edited: 22/08/2026


-- Set default starting workspace for 1st monitor
hl.workspace_rule({ 
    workspace = "1",
    monitor = PRIMARY_MONITOR,
    persistent = true,
    default = true,
})

-- Set default starting workspace for 2nd monitor
hl.workspace_rule({
    workspace = "6",
    monitor = SECONDARY_MONITOR,
    persistent = true,
    default = true,
})

-- Assign workspaces to monitors
for i = 2, 5 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor = PRIMARY_MONITOR,
        persistent = true,
    })
end

for i = 7, 10 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor = SECONDARY_MONITOR,
        persistent = true,
    })
end




