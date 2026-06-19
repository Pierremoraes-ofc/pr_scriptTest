return {
    error = {
        lib_not_loaded = "[pr_scriptTest] pr_lib nao carregou. Verifique se @pr_bridge/init.lua esta no fxmanifest.",
        db_unavailable = "DB bridge indisponivel no teste.",
        no_db_bridge = "Nenhum database bridge ativo.",
        invalid_props = "Dados invalidos para aplicar props.",
        props_fail = "Server nao conseguiu aplicar props.",
        manifest_lib_missing = "[pr_scriptTest:manifest-server] pr_lib ausente no serverCheck.",
        manifest_db_missing = "[pr_scriptTest:manifest-server] DB bridge indisponivel no manifest.",
    },
    info = {
        player_name = "Carregando nome do player no server. source=%{source}",
        generating_status = "Gerando status server-side. source=%{source}",
        status_format = "Player: %{name} | Job: %{job} | Cash: %{cash} | Identifier: %{identifier}",
        db_format = "Driver: %{driver} | Players: %{players} | Exemplo: %{name} (%{citizenid})",
        db_example = "DB example: %{message}",
        applying_props = "Server recebeu Vehicle Properties. source=%{source} netId=%{netId} props=%{type}",
        props_resolved = "Vehicle Properties server. vehicle=%{vehicle} resolvedNetId=%{resolvedNetId} owner=%{owner} success=%{success}",
        net_cache_received = "Server recebeu Net/Cache/State. source=%{source} netId=%{netId} plate=%{plate}",
        net_cache_resolved = "Net/Cache/State server. resolvedNetId=%{resolvedNetId} owner=%{owner} valid=%{valid} cache=%{cache} stateMeta=%{stateMeta}",
        net_cache_format = "Server NetId: %{netId} | Owner: %{owner} | Cache: %{cache} | StateMeta: %{stateMeta}",
        manifest_generating = "[pr_scriptTest:manifest-server] Gerando serverCheck. source=%{source}",
        manifest_command_not_found = "[pr_scriptTest:manifest-server] libRef.addCommand indisponivel.",
        
        -- Client specific
        notify_client = "Notify client: %{title} | %{description} | %{type}",
        returning_menu = "[pr_scriptTest] Retornando ao menu principal.",
        loading_player_data = "[pr_scriptTest] Carregando dados do player no client.",
        clearing_cache = "[pr_scriptTest] Limpando cache local de player, dinheiro e itens.",
        opening_details = "[pr_scriptTest] Abrindo submenu de detalhes do player.",
        progressbar_unavailable = "[pr_scriptTest] Progressbar indisponivel no adapter ativo.",
    },
    success = {
        status_ready = "[pr_scriptTest] Status server pronto: %{message}",
        props_applied = "Server aplicou props | NetId: %{netId} | Owner: %{owner} | cache+state meta OK",
        manifest_check_ok = "[pr_scriptTest:manifest-server] Server check OK: %{name} | %{job} | %{money}",
        manifest_check_client_format = "OK: %{name} | %{job} | $%{money}",
        manifest_callback_run = "[pr_scriptTest:manifest-server] Callback executado. source=%{src} action=%{action}",
    },
    notify = {
        summary_title = "pr_scriptTest",
        summary_desc = "Resumo enviado pelo servidor.",
        db_title = "Banco de Dados",
        vehicle_title = "Vehicle Properties",
        net_cache_title = "Net / Cache / State",
        manifest_db_title = "Manifest Database",
        manifest_vehicle_title = "Manifest Vehicle",
        manifest_net_cache_title = "Manifest Net / Cache",
        
        -- Client specific
        no_progressbar = "Nenhum progressbar detectado.",
    },
    command = {
        player_only = "[pr_scriptTest] Este comando deve ser usado por um jogador.",
    }
}
