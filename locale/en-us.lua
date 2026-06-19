return {
    error = {
        lib_not_loaded = "[pr_scriptTest] pr_lib did not load. Check if @pr_bridge/init.lua is in the fxmanifest.",
        db_unavailable = "DB bridge unavailable in the test.",
        no_db_bridge = "No active database bridge.",
        invalid_props = "Invalid data to apply props.",
        props_fail = "Server could not apply props.",
        manifest_lib_missing = "[pr_scriptTest:manifest-server] pr_lib missing from serverCheck.",

        manifest_db_missing = "[pr_scriptTest:manifest-server] DB bridge unavailable in the manifest.",
    },
    info = {
        player_name = "Loading player name on the server. source=%{source}",
        generating_status = "Generating server-side status. source=%{source}",
        status_format = "Player: %{name} | Job: %{job} | Cash: %{cash} | Identifier: %{identifier}",
        db_format = "Driver: %{driver} | Players: %{players} | Exemplo: %{name} (%{citizenid})",
        db_example = "DB example: %{message}",
        applying_props = "Server received Vehicle Properties. source=%{source} netId=%{netId} props=%{type}",
        props_resolved = "Vehicle Properties server. vehicle=%{vehicle} resolvedNetId=%{resolvedNetId} owner=%{owner} success=%{success}",
        net_cache_received = "Server received Net/Cache/State. source=%{source} netId=%{netId} plate=%{plate}",
        net_cache_resolved = "Net/Cache/State server. resolvedNetId=%{resolvedNetId} owner=%{owner} valid=%{valid} cache=%{cache} stateMeta=%{stateMeta}",
        net_cache_format = "Server NetId: %{netId} | Owner: %{owner} | Cache: %{cache} | StateMeta: %{stateMeta}",
        manifest_generating = "[pr_scriptTest:manifest-server] Generating serverCheck. source=%{source}",
        manifest_command_not_found = "[pr_scriptTest:manifest-server] libRef.addCommand unavailable.",
        
        -- Client specific
        notify_client = "Notify client: %{title} | %{description} | %{type}",
        returning_menu = "[pr_scriptTest] Returning to the main menu.",
        loading_player_data = "[pr_scriptTest] Loading player data into the client.",
        clearing_cache = "[pr_scriptTest] Clearing local cache of player, money, and items.",
        opening_details = "[pr_scriptTest] Opening player details submenu.",
        progressbar_unavailable = "[pr_scriptTest] Progressbar unavailable on the active adapter.",
    },
    success = {
        status_ready = "[pr_scriptTest] Status server ready: %{message}",
        props_applied = "Server applied props | NetId: %{netId} | Owner: %{owner} | cache+state meta OK",
        manifest_check_ok = "[pr_scriptTest:manifest-server] Server check OK: %{name} | %{job} | %{money}",
        manifest_check_client_format = "OK: %{name} | %{job} | $%{money}",
        manifest_callback_run = "[pr_scriptTest:manifest-server] Callback executed. source=%{src} action=%{action}",
    },
    notify = {
        summary_title = "pr_scriptTest",
        summary_desc = "Summary sent by the server.",
        db_title = "Database",
        vehicle_title = "Vehicle Properties",
        net_cache_title = "Net/Cache/State",
        manifest_db_title = "Manifest Database",
        manifest_vehicle_title = "Manifest Vehicle",
        manifest_net_cache_title = "Manifest Net/Cache",
        
        -- Client specific
        no_progressbar = "No progressbar detected.",
    },
    command = {
        player_only = "[pr_scriptTest] This command must be used by a player..",
    }
}
