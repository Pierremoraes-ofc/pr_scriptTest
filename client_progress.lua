local function notifyResult(label, success)
    local notify = pr_lib.notify
    local payload = {
        title = "Progresso nativo",
        description = ("%s: %s"):format(label, success and "concluido" or "cancelado"),
        type = success and "success" or "warning",
    }
    if type(notify) == "function" then
        notify(payload)
    elseif type(notify) == "table" then
        local fn = notify.Notify or notify.notify
        if type(fn) == "function" then fn(payload) end
    end
end

pr_lib.addCommand("pr_progress_circle_test", {
    help = "Testa o progressCircle circular nativo do pr_bridge",
}, function()
    CreateThread(function()
        local success = pr_lib.progressCircle({
            duration = 7000,
            label = "CALIBRANDO SISTEMA",
            canCancel = true,
            disable = { move = true, combat = true },
        })
        notifyResult("Circulo", success == true)
    end)
end)

pr_lib.addCommand("pr_progress_bar_test", {
    help = "Testa a progressBar linear nativa do pr_bridge",
}, function()
    CreateThread(function()
        local success = pr_lib.progressBar({
            duration = 7000,
            label = "PROCESSANDO DADOS",
            canCancel = true,
            disable = { move = true, combat = true },
        })
        notifyResult("Barra", success == true)
    end)
end)

pr_lib.addCommand("pr_progress_cancel", {
    help = "Cancela o progresso nativo ativo",
}, function()
    pr_lib.cancelProgress()
end)