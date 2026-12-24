--  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣦⣴⣶⣾⣿⣶⣶⣶⣶⣦⣤⣄⠀⠀⠀⠀⠀⠀⠀                                              
--  ⠀⠀⠀⠀⠀⠀⠀⢠⡶⠻⠛⠟⠋⠉⠀⠈⠤⠴⠶⠶⢾⣿⣿⣿⣷⣦⠄⠀⠀⠀               𓐓 monitor.lua 𓐔          
--  ⠀⠀⠀⠀⠀⢀⠔⠋⠀⠀⠤⠒⠒⢲⠀⠀⠀⢀⣠⣤⣤⣬⣽⣿⣿⣿⣷⣄⠀⠀                                              
--  ⠀⠀⠀⣀⣎⢤⣶⣾⠅⠀⠀⢀⡤⠏⠀⠀⠀⠠⣄⣈⡙⠻⢿⣿⣿⣿⣿⣿⣦⠀  Engineer: oezzaou <oussama.ezzaou@gmail.com>
--  ⢀⠔⠉⠀⠊⠿⠿⣿⠂⠠⠢⣤⠤⣤⣼⣿⣶⣶⣤⣝⣻⣷⣦⣍⡻⣿⣿⣿⣿⡀                                              
--  ⢾⣾⣆⣤⣤⣄⡀⠀⠀⠀⠀⠀⠀⠀⠉⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇                                              
--  ⠀⠈⢋⢹⠋⠉⠙⢦⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇       Created: 2026/01/21 17:43:45 by oezzaou
--  ⠀⠀⠀⠑⠀⠀⠀⠈⡇⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇       Updated: 2026/12/24 10:16:52 by oezzaou
--  ⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⢀⣾⣿⣿⠿⠟⠛⠋⠛⢿⣿⣿⠻⣿⣿⣿⣿⡿⠀                                              
--  ⠀⠀⠀⠀⠀⠀⠀⢀⠇⠀⢠⣿⣟⣭⣤⣶⣦⣄⡀⠀⠀⠈⠻⠀⠘⣿⣿⣿⠇⠀                                              
--  ⠀⠀⠀⠀⠀⠱⠤⠊⠀⢀⣿⡿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠘⣿⠏⠀⠀                             𓆩♕𓆪      
--  ⠀⠀⠀⠀⠀⡄⠀⠀⠀⠘⢧⡀⠀⠀⠸⣿⣿⣿⠟⠀⠀⠀⠀⠀⠀⠐⠋⠀⠀⠀                     𓄂 oussama ezzaou𓆃  
--  ⠀⠀⠀⠀⠀⠘⠄⣀⡀⠸⠓⠀⠀⠀⠠⠟⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀                                              

-- ===[ Monitors: config ]=====================================================
---@module 'hl'

-- ===[ Home: config ]===
-- monitor=eDP-1,preferred,0x0,auto
-- monitor=HDMI-A-2,preferred,1920x0,auto
-- monitor=HDMI-A-2,preferred,2880x0,auto

-- ===[ Lab: config ]===
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "960x1080",
    scale    = "auto",
})

hl.monitor({
    output   = "DP-3",
    mode     = "1920x1080@60.00",
    position = "0x0",
    scale    = "auto",
})

hl.monitor({
    output   = "DP-4",
    mode     = "1920x1080@60.00",
    position = "1920x0",
    scale    = "auto",
})

-- Place HDMI-A-1 to the right of the configured monitors at its preferred mode.
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Assigning 1 -> first workspace to eDP-1 monitor 
hl.workspace_rule({
    workspace = 1,
    monitor = "eDP-1",
})

-- HDMI-A-1 setup: uncomment this block and comment out the DP block below.
-- for workspace = 2, 9 do
--     hl.workspace_rule({
--         workspace = tostring(workspace),
--         monitor = "HDMI-A-1",
--     })
-- end

---- DP-4 / DP-5 setup: workspace 2 goes to DP-4; workspaces 3 through 9 go to DP-5.
hl.workspace_rule({
    workspace = "2",
    monitor = "DP-3",
})

for workspace = 3, 9 do
    hl.workspace_rule({
        workspace = tostring(workspace),
        monitor = "DP-4",
    })
end

-- HINT:> See https://wiki.hyprland.org/Configuring/Monitors/
