name "pr_scriptTest"
description "Exemplos simples de uso do pr_bridge como biblioteca."
author "Pierremoraes-ofc / Codex"
version "1.0.1"
repository "https://github.com/Pierremoraes-ofc/pr_scriptTest"

fx_version "cerulean"
game "gta5"
lua54 "yes"

dependency "pr_bridge"

pr_bridge_debug "true"

shared_scripts {
    "@pr_bridge/init.lua",
}

client_scripts {
    "client.lua",
    "client_callback_matrix.lua",
    "client_manifest.lua",
    "client_translator.lua",
    "client_target_hydrants.lua",
    "client_target_pickups.lua",
    "client_interact_trunk.lua",
    "client_input_search.lua",
    "client_skillcheck.lua",
    "client_bubble_notify.lua",
    "client_progress.lua",
    "client_ox_compat_phase1.lua",
    "client_vehicle_state.lua",
    "client_consumer_nui.lua",
}

server_scripts {
    "server.lua",
    "server_callback_matrix.lua",
    "server_manifest.lua",
    "server_translator.lua",
    "server_bubble_notify.lua",
    "server_vehicle_state.lua",
}

ui_page "nui/ui.html"

files {
    "nui/ui.html",
    "locale/*.lua",
    "locale/*.json",
}
