local vehicleState = pr_lib.fivem and pr_lib.fivem.vehicleState
local diagnostics = vehicleState and vehicleState.channel("diagnostics", {
    replicated = true,
    authority = "server",
    maxPayloadBytes = 2048,
})
local activeGlobalWatcher
local activeWatcher

local function notify(description, notifyType)
    local fn = pr_lib.Notify or (pr_lib.notify and pr_lib.notify.Notify)
    if type(fn) == "function" then
        fn({
            title = "Vehicle State",
            description = description,
            type = notifyType or "inform",
        })
    end
end

RegisterNetEvent("pr_scriptTest:vehicleState:result", function(result)
    print(("[pr_scriptTest:vehicleState] %s"):format(json.encode(result or {})))
    if result and result.success then
        notify(("Replicacao validada. bytes=%s watchers=%s"):format(result.bytes or 0, result.watchers or 0), "success")
    else
        notify(("Falha no teste: %s"):format(result and result.reason or "resultado_invalido"), "error")
    end
end)

RegisterCommand("pr_vehicle_state_test", function()
    if not diagnostics then
        notify("Modulo vehicleState indisponivel.", "error")
        return
    end

    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)
    if not vehicle or vehicle <= 0 then
        notify("Entre em um veiculo de rede para executar o teste.", "error")
        return
    end
    if not NetworkGetEntityIsNetworked(vehicle) then
        notify("O veiculo atual nao esta em rede.", "error")
        return
    end

    if activeGlobalWatcher then vehicleState.unwatch(activeGlobalWatcher) activeGlobalWatcher = nil end
    local globalWatcher, globalReason = diagnostics.watchAny("status", function(value, _, _, entity, replicated)
        print(("[pr_scriptTest:vehicleState] global entity=%s replicated=%s new=%s"):format(
            entity,
            tostring(replicated),
            json.encode(value)
        ))
    end)
    if not globalWatcher then
        notify(("Nao foi possivel observar globalmente: %s"):format(globalReason or "erro"), "error")
        return
    end
    activeGlobalWatcher = globalWatcher

    if activeWatcher then vehicleState.unwatch(activeWatcher) activeWatcher = nil end
    local watcher, reason = diagnostics.watch(vehicle, "status", function(value, oldValue, _, entity, replicated)
        print(("[pr_scriptTest:vehicleState] change entity=%s replicated=%s old=%s new=%s"):format(
            entity,
            tostring(replicated),
            json.encode(oldValue),
            json.encode(value)
        ))
    end)
    if not watcher then
        notify(("Nao foi possivel observar o statebag: %s"):format(reason or "erro"), "error")
        return
    end

    activeWatcher = watcher
    TriggerServerEvent("pr_scriptTest:vehicleState:run", NetworkGetNetworkIdFromEntity(vehicle))
    notify("Teste iniciado. O resultado sera validado pelo servidor.", "inform")
end, false)

AddEventHandler("onResourceStop", function(resource)
    if resource == GetCurrentResourceName() then
        if activeWatcher then vehicleState.unwatch(activeWatcher) end
        if activeGlobalWatcher then vehicleState.unwatch(activeGlobalWatcher) end
    end
end)
