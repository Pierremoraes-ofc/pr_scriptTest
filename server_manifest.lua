local lang = pr_lib.locale()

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

        bridgeDebug(libRef, "success", lang("success.manifest_callback_run", { src = src, action = payload.action or "N/A" }))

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

local manifestCommandExampleRegistered = false

local function registerManifestAddCommandExample()
    local libRef = printManifestState("command-register")
    if manifestCommandExampleRegistered or not libRef then return end
    if not libRef.addCommand then
        bridgeDebug(libRef, "warn", lang("info.manifest_command_not_found"))
        return
    end

    manifestCommandExampleRegistered = true

    libRef.addCommand("prcmdmanifest", {
        help = "Testa pr_lib.addCommand no manifest com params ordenados",
        params = {
            {
                name = "target",
                type = "playerId",
                help = "Player id or me",
            },
            {
                name = "text",
                type = "string",
                help = "Short text",
            },
            {
                name = "count",
                type = "number",
                help = "Optional amount",
                optional = true,
            },
            {
                name = "message",
                type = "longString",
                help = "Optional free message",
                optional = true,
            },
        },
    }, function(source, params, raw)
        local target = params[1].value
        local text = params[2].value
        local count = params[3].value or 1
        local message = params[4].value or "no message"
        local output = ("target=%s text=%s count=%s message=%s"):format(target, text, count, message)

        bridgeDebug(libRef, "success", ("[pr_scriptTest:manifest-server] /prcmdmanifest params[1]=%s params[2]=%s params[3]=%s params[4]=%s raw=%s"):format(
            tostring(params[1].value),
            tostring(params[2].value),
            tostring(params[3].value),
            tostring(params[4].value),
            raw
        ))

        pr_lib.triggerClientEvent("chat:addMessage", source, {
            args = { "prcmdmanifest", output },
        })
    end)
end

CreateThread(function()
    Wait(1000)
    printManifestState("startup")
    registerManifestCallbacks()
    registerManifestAddCommandExample()
end)

RegisterNetEvent("pr_scriptTest:manifest:serverCheck", function()
    local src = source
    local libRef = printManifestState("event")

    if not libRef then
        bridgeDebug(libRef, "error", lang("error.manifest_lib_missing"))
        pr_lib.triggerClientEvent("pr_scriptTest:manifest:serverResult", src, lang("error.manifest_lib_missing"))
        return
    end

    bridgeDebug(libRef, "info", lang("info.manifest_generating", { source = src }))

    local name = libRef.framework.getPlayerName and libRef.framework.getPlayerName(src) or GetPlayerName(src)
    local job = libRef.framework.getPlayerJob and libRef.framework.getPlayerJob(src, "label") or "N/A"
    local money = libRef.framework.getPlayerMoney and libRef.framework.getPlayerMoney(src, "money") or 0

    bridgeDebug(libRef, "success", lang("success.manifest_check_ok", { name = name or "Player", job = job or "N/A", money = money or 0 }))

    pr_lib.triggerClientEvent("pr_scriptTest:manifest:serverResult", src, lang("success.manifest_check_client_format", { name = name or "Player", job = job or "N/A", money = money or 0 }))
end)

RegisterNetEvent("pr_scriptTest:manifest:dbCheck", function()
    local src = source
    local libRef = printManifestState("db-event")

    if not libRef then
        bridgeDebug(libRef, "error", lang("error.manifest_lib_missing"))
        pr_lib.triggerClientEvent("pr_scriptTest:manifest:dbResult", src, {
            title = lang("notify.manifest_db_title"),
            message = lang("error.manifest_lib_missing"),
            type = "error"
        })
        return
    end

    local db = libRef.db
    if not db or not db.isReady or not db.isReady() then
        bridgeDebug(libRef, "error", lang("error.manifest_db_missing"))
        TriggerClientEvent("pr_scriptTest:manifest:dbResult", src, {
            title = lang("notify.manifest_db_title"),
            message = lang("error.no_db_bridge"),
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
    local message = lang("info.db_format", { driver = driver, players = playerCount or "N/A", name = name, citizenid = citizenid })

    bridgeDebug(libRef, "info", lang("info.db_example", { message = message }))

    pr_lib.triggerClientEvent("pr_scriptTest:manifest:dbResult", src, {
        title = lang("notify.manifest_db_title"),
        message = message,
        type = "success"
    })
end)

RegisterNetEvent("pr_scriptTest:manifest:vehiclePropertiesApply", function(netId, props)
    local src = source
    local libRef = printManifestState("vehicle-event")

    bridgeDebug(libRef, "info", lang("info.applying_props", { source = src, netId = tostring(netId), type = tostring(type(props)) }))

    if not libRef or type(netId) ~= "number" or type(props) ~= "table" or not libRef.fivem or not libRef.fivem.setVehicleProperties then
        bridgeDebug(libRef, "error", lang("error.invalid_props"))
        pr_lib.triggerClientEvent("pr_scriptTest:manifest:vehiclePropertiesResult", src, {
            title = lang("notify.manifest_vehicle_title"),
            message = lang("error.invalid_props"),
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = libRef.fivem.net and libRef.fivem.net.resolveVehicle and libRef.fivem.net.resolveVehicle(netId, 1000)
    local owner = vehicle and libRef.fivem.net and libRef.fivem.net.getOwner and libRef.fivem.net.getOwner(vehicle) or nil
    local success = vehicle and vehicle > 0 and libRef.fivem.setVehicleProperties(vehicle, props, false)

    bridgeDebug(libRef, success and "success" or "warn", lang("info.props_resolved", { vehicle = vehicle or "N/A", resolvedNetId = resolvedNetId or netId, owner = owner or "N/A", success = tostring(success) }))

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

    pr_lib.triggerClientEvent("pr_scriptTest:manifest:vehiclePropertiesResult", src, {
        title = lang("notify.manifest_vehicle_title"),
        message = success and lang("success.props_applied", { netId = resolvedNetId or netId, owner = owner or "N/A" }) or lang("error.props_fail"),
        type = success and "success" or "error"
    })
end)

RegisterNetEvent("pr_scriptTest:manifest:netCacheCheck", function(netId, plate)
    local src = source
    local libRef = printManifestState("net-cache-event")

    bridgeDebug(libRef, "info", lang("info.net_cache_received", { source = src, netId = tostring(netId), plate = plate or "N/A" }))

    if not libRef or type(netId) ~= "number" or not libRef.fivem or not libRef.fivem.net or not libRef.fivem.vehicleCache then
        bridgeDebug(libRef, "error", lang("error.invalid_props"))
        pr_lib.triggerClientEvent("pr_scriptTest:manifest:netCacheResult", src, {
            title = lang("notify.manifest_net_cache_title"),
            message = lang("error.invalid_props"),
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = libRef.fivem.net.resolveVehicle(netId, 1000)
    if not vehicle then
        bridgeDebug(libRef, "warn", lang("info.netid_not_resolved", { netId = netId }))
        pr_lib.triggerClientEvent("pr_scriptTest:manifest:netCacheResult", src, {
            title = lang("notify.manifest_net_cache_title"),
            message = lang("info.netid_not_resolved", { netId = netId }),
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

    bridgeDebug(libRef, ok and "success" or "warn", lang("info.net_cache_resolved", { resolvedNetId = resolvedNetId or netId, owner = owner, valid = tostring(valid), cache = cache and "OK" or "FAIL", stateMeta = stateMeta and "OK" or "FAIL" }))

    pr_lib.triggerClientEvent("pr_scriptTest:manifest:netCacheResult", src, {
        title = lang("notify.manifest_net_cache_title"),
        message = lang("info.net_cache_format", { netId = resolvedNetId or netId, owner = owner, cache = cache and "OK" or "FAIL", stateMeta = stateMeta and "OK" or "FAIL" }),
        type = ok and "success" or "error"
    })
end)
