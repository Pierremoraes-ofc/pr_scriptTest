pr_lib.addCommand("pr_bubble_server_test", {
    help = "Testa o notify em balao enviado pelo servidor",
}, function(source)
    if source <= 0 then return end
    local id = pr_lib.NotifyBubble(source, {
        title = "SERVIDOR",
        description = "Balão enviado pelo server através do pr_bridge.",
        icon = "server",
        color = "#3b82f6",
        duration = 8000,
    })
    print(("[pr_scriptTest:bubble] server source=%s id=%s"):format(source, tostring(id)))
end)
pr_lib.addCommand("pr_bubble_server_all_test", {
    help = "Testa um balao global enviado diretamente pelo servidor",
}, function(source)
    if source <= 0 then return end
    local id = pr_lib.NotifyBubbleAll(source, {
        title = "SERVIDOR PARA TODOS",
        description = "Este balão está ancorado no emissor e visível para todos.",
        icon = "broadcast",
        color = "#eab308",
        duration = 10000,
    })
    print(("[pr_scriptTest:bubble] server global source=%s id=%s"):format(source, tostring(id)))
end)