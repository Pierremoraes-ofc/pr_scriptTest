local function bridgeDebug(level, ...)
    if not pr_lib or not pr_lib.debug then return end

    local fn = pr_lib.debug[level]
    if type(fn) == "function" then
        fn(...)
    elseif type(pr_lib.debug) == "function" then
        pr_lib.debug(...)
    end
end

local function bridgeReady()
    if pr_lib then return true end
    if _G and _G.pr_lib then
        pr_lib = _G.pr_lib
        return true
    end

    local ok, exportedLib = pcall(function()
        return exports.pr_bridge:getLib()
    end)

    if ok and exportedLib then
        pr_lib = exportedLib
        if _G then
            _G.pr_lib = exportedLib
        end
        return true
    end

    bridgeDebug("error", "[pr_scriptTest] pr_lib nao carregou no servidor.")
    return false
end

local function safeCall(fn, fallback)
    if type(fn) ~= "function" then return fallback end

    local ok, result = pcall(fn)
    if not ok then
        bridgeDebug("error", ("[pr_scriptTest] %s"):format(result))
        return fallback
    end

    return result
end

local function getPlayerName(source)
    if not bridgeReady() then return GetPlayerName(source) or ("ID %s"):format(source) end

    bridgeDebug("info", ("[pr_scriptTest] Carregando nome do player no server. source=%s"):format(source))

    return safeCall(function()
        return pr_lib.framework.getPlayerName(source)
    end, GetPlayerName(source) or ("ID %s"):format(source))
end

local function sendStatus(src)
    if not bridgeReady() then return end

    bridgeDebug("info", ("[pr_scriptTest] Gerando status server-side. source=%s"):format(src))

    local player = pr_lib.cache.GetPlayer(src, 1000)
    local name = getPlayerName(src)
    local identifier = safeCall(function()
        return pr_lib.framework.GetIdentifier(src)
    end, "N/A")
    local job = safeCall(function()
        return pr_lib.framework.getPlayerJob(src, "label")
    end, "N/A")
    local cash = safeCall(function()
        return pr_lib.framework.getPlayerMoney(src, "money")
    end, 0) or 0

    local message = ("Player: %s | Job: %s | Cash: %s | Identifier: %s"):format(name, job or "N/A", cash, identifier or "N/A")

    bridgeDebug("success", ("[pr_scriptTest] Status server pronto: %s"):format(message))

    if pr_lib.notifications.NotifyPlayer then
        pr_lib.notifications.NotifyPlayer(src, {
            title = "pr_scriptTest",
            description = "Resumo enviado pelo servidor.",
            type = "success"
        })
    end

    TriggerClientEvent("pr_scriptTest:client:serverStatus", src, {
        player = player,
        message = message
    })
end

local function decodeNameFromCharinfo(charinfo)
    if type(charinfo) ~= "string" or charinfo == "" then return "N/A" end

    local ok, decoded = pcall(json.decode, charinfo)
    if not ok or type(decoded) ~= "table" then return "N/A" end

    local firstName = decoded.firstname or decoded.firstName or ""
    local lastName = decoded.lastname or decoded.lastName or ""
    local fullName = ("%s %s"):format(firstName, lastName):gsub("^%s+", ""):gsub("%s+$", "")

    return fullName ~= "" and fullName or "N/A"
end

local function sendDbStatus(src)
    if not bridgeReady() then return end

    bridgeDebug("info", ("[pr_scriptTest] Iniciando teste DB server-side. source=%s"):format(src))

    local db = pr_lib.db
    if not db or not db.isReady or not db.isReady() then
        bridgeDebug("error", "[pr_scriptTest] DB bridge indisponivel no teste.")
        TriggerClientEvent("pr_scriptTest:client:dbResult", src, {
            title = "Banco de Dados",
            message = "Nenhum database bridge ativo.",
            type = "error"
        })
        return
    end

    local playerCount = safeCall(function()
        return db.scalar("SELECT COUNT(*) FROM players", {})
    end, nil)

    local firstPlayer = safeCall(function()
        return db.single("SELECT citizenid, charinfo FROM players LIMIT 1", {})
    end, nil)

    local driver = db.GetResourceName and db.GetResourceName() or db.driver or "unknown"
    local citizenid = firstPlayer and firstPlayer.citizenid or "N/A"
    local name = firstPlayer and decodeNameFromCharinfo(firstPlayer.charinfo) or "N/A"
    local message = ("Driver: %s | Players: %s | Exemplo: %s (%s)"):format(driver, playerCount or "N/A", name, citizenid)

    bridgeDebug("info", ("[pr_scriptTest] DB example: %s"):format(message))

    TriggerClientEvent("pr_scriptTest:client:dbResult", src, {
        title = "Banco de Dados",
        message = message,
        type = "success"
    })
end

local function applyVehicleProperties(src, netId, props)
    if not bridgeReady() then return end

    bridgeDebug("info", ("[pr_scriptTest] Server recebeu Vehicle Properties. source=%s netId=%s props=%s"):format(src, tostring(netId), tostring(type(props))))

    if type(netId) ~= "number" or type(props) ~= "table" or not pr_lib.fivem or not pr_lib.fivem.setVehicleProperties then
        bridgeDebug("error", "[pr_scriptTest] Dados invalidos no Vehicle Properties server.")
        TriggerClientEvent("pr_scriptTest:client:vehiclePropertiesResult", src, {
            title = "Vehicle Properties",
            message = "Dados invalidos para aplicar props.",
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = pr_lib.fivem.net and pr_lib.fivem.net.resolveVehicle and pr_lib.fivem.net.resolveVehicle(netId, 1000)
    local owner = vehicle and pr_lib.fivem.net and pr_lib.fivem.net.getOwner and pr_lib.fivem.net.getOwner(vehicle) or nil
    local success = vehicle and vehicle > 0 and pr_lib.fivem.setVehicleProperties(vehicle, props, false)

    bridgeDebug(success and "success" or "warn", ("[pr_scriptTest] Vehicle Properties server. vehicle=%s resolvedNetId=%s owner=%s success=%s"):format(
        vehicle or "N/A",
        resolvedNetId or netId,
        owner or "N/A",
        tostring(success)
    ))

    if success and pr_lib.fivem.vehicleCache then
        pr_lib.fivem.vehicleCache.set(vehicle, {
            entity = vehicle,
            netId = resolvedNetId or netId,
            plate = props.plate,
            props = props,
            type = "test",
            updatedAt = GetGameTimer(),
        })

        pr_lib.fivem.vehicleCache.setPersistentMeta(vehicle, {
            plate = props.plate,
            type = "player_vehicle_example",
            persistent = true,
            version = GetGameTimer(),
        })
    end

    TriggerClientEvent("pr_scriptTest:client:vehiclePropertiesResult", src, {
        title = "Vehicle Properties",
        message = success and ("Server aplicou props | NetId: %s | Owner: %s | cache+state meta OK"):format(resolvedNetId or netId, owner or "N/A") or "Server nao conseguiu aplicar props.",
        type = success and "success" or "error"
    })
end

local function checkNetCacheState(src, netId, plate)
    if not bridgeReady() then return end

    bridgeDebug("info", ("[pr_scriptTest] Server recebeu Net/Cache/State. source=%s netId=%s plate=%s"):format(src, tostring(netId), plate or "N/A"))

    if type(netId) ~= "number" or not pr_lib.fivem or not pr_lib.fivem.net or not pr_lib.fivem.vehicleCache then
        bridgeDebug("error", "[pr_scriptTest] Dados invalidos no Net/Cache/State server.")
        TriggerClientEvent("pr_scriptTest:client:netCacheResult", src, {
            title = "Net / Cache / State",
            message = "Dados invalidos ou modulo fivem indisponivel.",
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = pr_lib.fivem.net.resolveVehicle(netId, 1000)
    if not vehicle then
        bridgeDebug("warn", ("[pr_scriptTest] NetId nao resolveu no server. netId=%s"):format(netId))
        TriggerClientEvent("pr_scriptTest:client:netCacheResult", src, {
            title = "Net / Cache / State",
            message = ("NetId %s nao resolveu para vehicle."):format(netId),
            type = "error"
        })
        return
    end

    local owner = pr_lib.fivem.net.getOwner(vehicle) or "N/A"
    local valid = pr_lib.fivem.net.isValidNetId(resolvedNetId or netId)

    pr_lib.fivem.vehicleCache.set(vehicle, {
        entity = vehicle,
        netId = resolvedNetId or netId,
        plate = plate,
        type = "server_net_cache_test",
        updatedAt = GetGameTimer(),
    })

    pr_lib.fivem.vehicleCache.setPersistentMeta(vehicle, {
        plate = plate,
        type = "player_vehicle_net_cache_test",
        persistent = true,
        version = GetGameTimer(),
    })

    local cache = pr_lib.fivem.vehicleCache.get(vehicle)
    local stateMeta = pr_lib.fivem.vehicleCache.getPersistentMeta(vehicle)
    local ok = valid and cache ~= nil and stateMeta ~= nil

    bridgeDebug(ok and "success" or "warn", ("[pr_scriptTest] Net/Cache/State server. resolvedNetId=%s owner=%s valid=%s cache=%s stateMeta=%s"):format(
        resolvedNetId or netId,
        owner,
        tostring(valid),
        cache and "OK" or "FAIL",
        stateMeta and "OK" or "FAIL"
    ))

    TriggerClientEvent("pr_scriptTest:client:netCacheResult", src, {
        title = "Net / Cache / State",
        message = ("Server NetId: %s | Owner: %s | Cache: %s | StateMeta: %s"):format(
            resolvedNetId or netId,
            owner,
            cache and "OK" or "FAIL",
            stateMeta and "OK" or "FAIL"
        ),
        type = ok and "success" or "error"
    })
end

local function registerBridgeCallbacks()
    if not bridgeReady() or not pr_lib.callback or not pr_lib.callback.register then return end

    pr_lib.callback.register("pr_scriptTest:server:callbackSummary", function(src, payload)
        payload = payload or {}

        local name = getPlayerName(src)
        local job = safeCall(function()
            return pr_lib.framework.getPlayerJob(src, "label")
        end, "N/A")

        bridgeDebug("success", ("[pr_scriptTest] Callback server executado. source=%s action=%s"):format(src, payload.action or "N/A"))

        return {
            player = name,
            job = job,
            action = payload.action,
            command = payload.command,
            active = pr_lib.activeBridges or {},
            gameTimer = GetGameTimer(),
        }
    end)
end

RegisterNetEvent("pr_scriptTest:server:statusRequest", function()
    sendStatus(source)
end)

RegisterNetEvent("pr_scriptTest:server:dbRequest", function()
    sendDbStatus(source)
end)

RegisterNetEvent("pr_scriptTest:server:vehiclePropertiesApply", function(netId, props)
    applyVehicleProperties(source, netId, props)
end)

RegisterNetEvent("pr_scriptTest:server:netCacheCheck", function(netId, plate)
    checkNetCacheState(source, netId, plate)
end)

RegisterCommand("prtestserver", function(source)
    if source == 0 then
        bridgeDebug("info", "[pr_scriptTest] Este comando deve ser usado por um jogador.")
        return
    end

    sendStatus(source)
end, false)

CreateThread(function()
    Wait(500)
    registerBridgeCallbacks()
end)
