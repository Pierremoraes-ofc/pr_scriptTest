local function bridgeDebug(libRef, level, ...)
    local debugApi = libRef and libRef.debug
    if not debugApi then return end

    local fn = debugApi[level]
    if type(fn) == "function" then
        fn(...)
    elseif type(debugApi) == "function" then
        debugApi(...)
    end
end

local function getManifestLib()
    if pr_lib then
        return pr_lib, "pr_lib"
    end

    if _G and _G.pr_lib then
        return _G.pr_lib, "_G.pr_lib"
    end

    return nil, "missing"
end

local function printManifestState(stage)
    local libRef, source = getManifestLib()
    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest-server:%s] pr_lib=%s _G.pr_lib=%s source=%s"):format(
        stage,
        tostring(pr_lib ~= nil),
        tostring(_G and _G.pr_lib ~= nil),
        source
    ))

    return libRef
end

local function safeCall(libRef, fn, fallback)
    if type(fn) ~= "function" then return fallback end

    local ok, result = pcall(fn)
    if not ok then
        bridgeDebug(libRef, "error", ("[pr_scriptTest:manifest-server] %s"):format(result))
        return fallback
    end

    return result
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

local function registerManifestCallbacks()
    local libRef = printManifestState("callback-register")
    if not libRef or not libRef.callback or not libRef.callback.register then return end

    libRef.callback.register("pr_scriptTest:manifest:callbackSummary", function(src, payload)
        payload = payload or {}

        local name = libRef.framework.getPlayerName and libRef.framework.getPlayerName(src) or GetPlayerName(src)
        local job = libRef.framework.getPlayerJob and libRef.framework.getPlayerJob(src, "label") or "N/A"

        bridgeDebug(libRef, "success", ("[pr_scriptTest:manifest-server] Callback executado. source=%s action=%s"):format(src, payload.action or "N/A"))

        return {
            player = name,
            job = job,
            action = payload.action,
            command = payload.command,
            active = libRef.activeBridges or {},
            gameTimer = GetGameTimer(),
        }
    end)
end

CreateThread(function()
    Wait(1000)
    printManifestState("startup")
    registerManifestCallbacks()
end)

RegisterNetEvent("pr_scriptTest:manifest:serverCheck", function()
    local src = source
    local libRef = printManifestState("event")

    if not libRef then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest-server] pr_lib ausente no serverCheck.")
        TriggerClientEvent("pr_scriptTest:manifest:serverResult", src, "Servidor nao recebeu pr_lib pelo fxmanifest.")
        return
    end

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest-server] Gerando serverCheck. source=%s"):format(src))

    local name = libRef.framework.getPlayerName and libRef.framework.getPlayerName(src) or GetPlayerName(src)
    local job = libRef.framework.getPlayerJob and libRef.framework.getPlayerJob(src, "label") or "N/A"
    local money = libRef.framework.getPlayerMoney and libRef.framework.getPlayerMoney(src, "money") or 0

    bridgeDebug(libRef, "success", ("[pr_scriptTest:manifest-server] Server check OK: %s | %s | %s"):format(name or "Player", job or "N/A", money or 0))

    TriggerClientEvent("pr_scriptTest:manifest:serverResult", src, ("OK: %s | %s | $%s"):format(name or "Player", job or "N/A", money or 0))
end)

RegisterNetEvent("pr_scriptTest:manifest:dbCheck", function()
    local src = source
    local libRef = printManifestState("db-event")

    if not libRef then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest-server] pr_lib ausente no dbCheck.")
        TriggerClientEvent("pr_scriptTest:manifest:dbResult", src, {
            title = "Manifest Database",
            message = "Servidor nao recebeu pr_lib pelo fxmanifest.",
            type = "error"
        })
        return
    end

    local db = libRef.db
    if not db or not db.isReady or not db.isReady() then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest-server] DB bridge indisponivel no manifest.")
        TriggerClientEvent("pr_scriptTest:manifest:dbResult", src, {
            title = "Manifest Database",
            message = "Nenhum database bridge ativo.",
            type = "error"
        })
        return
    end

    local playerCount = safeCall(libRef, function()
        return db.scalar("SELECT COUNT(*) FROM players", {})
    end, nil)

    local firstPlayer = safeCall(libRef, function()
        return db.single("SELECT citizenid, charinfo FROM players LIMIT 1", {})
    end, nil)

    local driver = db.GetResourceName and db.GetResourceName() or db.driver or "unknown"
    local citizenid = firstPlayer and firstPlayer.citizenid or "N/A"
    local name = firstPlayer and decodeNameFromCharinfo(firstPlayer.charinfo) or "N/A"
    local message = ("Driver: %s | Players: %s | Exemplo: %s (%s)"):format(driver, playerCount or "N/A", name, citizenid)

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest-server] DB example: %s"):format(message))

    TriggerClientEvent("pr_scriptTest:manifest:dbResult", src, {
        title = "Manifest Database",
        message = message,
        type = "success"
    })
end)

RegisterNetEvent("pr_scriptTest:manifest:vehiclePropertiesApply", function(netId, props)
    local src = source
    local libRef = printManifestState("vehicle-event")

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest-server] Vehicle Properties recebido. source=%s netId=%s props=%s"):format(src, tostring(netId), tostring(type(props))))

    if not libRef or type(netId) ~= "number" or type(props) ~= "table" or not libRef.fivem or not libRef.fivem.setVehicleProperties then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest-server] Dados invalidos no Vehicle Properties.")
        TriggerClientEvent("pr_scriptTest:manifest:vehiclePropertiesResult", src, {
            title = "Manifest Vehicle",
            message = "Dados invalidos para aplicar props.",
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = libRef.fivem.net and libRef.fivem.net.resolveVehicle and libRef.fivem.net.resolveVehicle(netId, 1000)
    local owner = vehicle and libRef.fivem.net and libRef.fivem.net.getOwner and libRef.fivem.net.getOwner(vehicle) or nil
    local success = vehicle and vehicle > 0 and libRef.fivem.setVehicleProperties(vehicle, props, false)

    bridgeDebug(libRef, success and "success" or "warn", ("[pr_scriptTest:manifest-server] Vehicle Properties. vehicle=%s resolvedNetId=%s owner=%s success=%s"):format(
        vehicle or "N/A",
        resolvedNetId or netId,
        owner or "N/A",
        tostring(success)
    ))

    if success and libRef.fivem.vehicleCache then
        libRef.fivem.vehicleCache.set(vehicle, {
            entity = vehicle,
            netId = resolvedNetId or netId,
            plate = props.plate,
            props = props,
            type = "manifest_test",
            updatedAt = GetGameTimer(),
        })

        libRef.fivem.vehicleCache.setPersistentMeta(vehicle, {
            plate = props.plate,
            type = "player_vehicle_manifest_example",
            persistent = true,
            version = GetGameTimer(),
        })
    end

    TriggerClientEvent("pr_scriptTest:manifest:vehiclePropertiesResult", src, {
        title = "Manifest Vehicle",
        message = success and ("Server aplicou props | NetId: %s | Owner: %s | cache+state meta OK"):format(resolvedNetId or netId, owner or "N/A") or "Server nao conseguiu aplicar props.",
        type = success and "success" or "error"
    })
end)

RegisterNetEvent("pr_scriptTest:manifest:netCacheCheck", function(netId, plate)
    local src = source
    local libRef = printManifestState("net-cache-event")

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest-server] Net/cache recebido. source=%s netId=%s plate=%s"):format(src, tostring(netId), plate or "N/A"))

    if not libRef or type(netId) ~= "number" or not libRef.fivem or not libRef.fivem.net or not libRef.fivem.vehicleCache then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest-server] Dados invalidos no Net/cache.")
        TriggerClientEvent("pr_scriptTest:manifest:netCacheResult", src, {
            title = "Manifest Net / Cache",
            message = "Dados invalidos ou modulo fivem indisponivel.",
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = libRef.fivem.net.resolveVehicle(netId, 1000)
    if not vehicle then
        bridgeDebug(libRef, "warn", ("[pr_scriptTest:manifest-server] NetId nao resolveu. netId=%s"):format(netId))
        TriggerClientEvent("pr_scriptTest:manifest:netCacheResult", src, {
            title = "Manifest Net / Cache",
            message = ("NetId %s nao resolveu para vehicle."):format(netId),
            type = "error"
        })
        return
    end

    local owner = libRef.fivem.net.getOwner(vehicle) or "N/A"
    local valid = libRef.fivem.net.isValidNetId(resolvedNetId or netId)

    libRef.fivem.vehicleCache.set(vehicle, {
        entity = vehicle,
        netId = resolvedNetId or netId,
        plate = plate,
        type = "manifest_server_net_cache_test",
        updatedAt = GetGameTimer(),
    })

    libRef.fivem.vehicleCache.setPersistentMeta(vehicle, {
        plate = plate,
        type = "player_vehicle_manifest_net_cache_test",
        persistent = true,
        version = GetGameTimer(),
    })

    local cache = libRef.fivem.vehicleCache.get(vehicle)
    local stateMeta = libRef.fivem.vehicleCache.getPersistentMeta(vehicle)
    local ok = valid and cache ~= nil and stateMeta ~= nil

    bridgeDebug(libRef, ok and "success" or "warn", ("[pr_scriptTest:manifest-server] Net/cache OK=%s resolvedNetId=%s owner=%s cache=%s stateMeta=%s"):format(
        tostring(ok),
        resolvedNetId or netId,
        owner,
        cache and "OK" or "FAIL",
        stateMeta and "OK" or "FAIL"
    ))

    TriggerClientEvent("pr_scriptTest:manifest:netCacheResult", src, {
        title = "Manifest Net / Cache",
        message = ("Server NetId: %s | Owner: %s | Cache: %s | StateMeta: %s"):format(
            resolvedNetId or netId,
            owner,
            cache and "OK" or "FAIL",
            stateMeta and "OK" or "FAIL"
        ),
        type = ok and "success" or "error"
    })
end)
