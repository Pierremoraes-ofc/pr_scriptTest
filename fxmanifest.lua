name "pr_scriptTest"
description "Exemplos simples de uso do pr_bridge como biblioteca."
author "Pierremoraes-ofc / Codex"
version "1.0.0"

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
    "client_manifest.lua",
}

server_scripts {
    "server.lua",
    "server_manifest.lua",
}
