name "pr_scriptTest"
description "Exemplos simples de uso do pr_bridge como biblioteca."
author "Pierremoraes-ofc / Codex"
version "1.0.0"

fx_version "cerulean"
game "gta5"
lua54 "yes"

dependency "ox_lib"
dependency "pr_bridge"

pr_bridge_debug "true"

shared_scripts {
    "@ox_lib/init.lua",
    "@pr_bridge/init.lua",
}

client_scripts {
    "client.lua",
    "client_manifest.lua",
    "client_translator.lua",
}

server_scripts {
    "server.lua",
    "server_manifest.lua",
    "server_translator.lua",
}

ui_page "nui/ui.html"

files {
    "nui/ui.html",
    "locale/*.lua",
    "locale/*.json",
}

data_file 'DLC_ITYP_REQUEST' 'stream/Wizating_Dyno_Body2WheelPlatform.ytyp'