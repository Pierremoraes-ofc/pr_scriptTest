local function bridgeDebug(level, ...)
    if not pr_lib or not pr_lib.debug then return end

    local fn = pr_lib.debug[level]
    if type(fn) == "function" then
        fn(...)
    elseif type(pr_lib.debug) == "function" then
        pr_lib.debug(...)
    end
end

local lang

local function bridgeReady()
    if pr_lib then
        if not lang then lang = pr_lib.locale() end
        return true
    end
    if _G and _G.pr_lib then
        pr_lib = _G.pr_lib
        lang = pr_lib.locale()
        return true
    end

    local ok, exportedLib = pcall(function()
        return exports.pr_bridge:getLib()
    end)

    if ok and exportedLib then
        pr_lib = exportedLib
        lang = pr_lib.locale()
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

    bridgeDebug("info", lang("info.player_name", { source = source }))

    return safeCall(function()
        return pr_lib.framework.getPlayerName(source)
    end, GetPlayerName(source) or ("ID %s"):format(source))
end

local function sendStatus(src)
    if not bridgeReady() then return end

    bridgeDebug("info", lang("info.generating_status", { source = src }))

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

    local message = lang("info.status_format", { name = name, job = job or "N/A", cash = cash, identifier = identifier or "N/A" })

    bridgeDebug("success", lang("success.status_ready", { message = message }))

    if pr_lib.notifications.NotifyPlayer then
        pr_lib.notifications.NotifyPlayer(src, {
            title = lang("notify.summary_title"),
            description = lang("notify.summary_desc"),
            type = "success"
        })
    end

    pr_lib.triggerClientEvent("pr_scriptTest:client:serverStatus", src, {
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

    bridgeDebug("info", lang("info.generating_status", { source = src }))

    local db = pr_lib.db
    if not db or not db.isReady or not db.isReady() then
        bridgeDebug("error", lang("error.db_unavailable"))
        pr_lib.triggerClientEvent("pr_scriptTest:client:dbResult", src, {
            title = lang("notify.db_title"),
            message = lang("error.no_db_bridge"),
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
    local message = lang("info.db_format", { driver = driver, players = playerCount or "N/A", name = name, citizenid = citizenid })

    bridgeDebug("info", lang("info.db_example", { message = message }))

    pr_lib.triggerClientEvent("pr_scriptTest:client:dbResult", src, {
        title = lang("notify.db_title"),
        message = message,
        type = "success"
    })
end

local function applyVehicleProperties(src, netId, props)
    if not bridgeReady() then return end

    bridgeDebug("info", lang("info.applying_props", { source = src, netId = tostring(netId), type = tostring(type(props)) }))

    if type(netId) ~= "number" or type(props) ~= "table" or not pr_lib.fivem or not pr_lib.fivem.setVehicleProperties then
        bridgeDebug("error", lang("error.invalid_props"))
        pr_lib.triggerClientEvent("pr_scriptTest:client:vehiclePropertiesResult", src, {
            title = lang("notify.vehicle_title"),
            message = lang("error.invalid_props"),
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = pr_lib.fivem.net and pr_lib.fivem.net.resolveVehicle and pr_lib.fivem.net.resolveVehicle(netId, 1000)
    local owner = vehicle and pr_lib.fivem.net and pr_lib.fivem.net.getOwner and pr_lib.fivem.net.getOwner(vehicle) or nil
    local success = vehicle and vehicle > 0 and pr_lib.fivem.setVehicleProperties(vehicle, props, false)

    bridgeDebug(success and "success" or "warn", lang("info.props_resolved", { vehicle = vehicle or "N/A", resolvedNetId = resolvedNetId or netId, owner = owner or "N/A", success = tostring(success) }))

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

    pr_lib.triggerClientEvent("pr_scriptTest:client:vehiclePropertiesResult", src, {
        title = lang("notify.vehicle_title"),
        message = success and lang("success.props_applied", { netId = resolvedNetId or netId, owner = owner or "N/A" }) or lang("error.props_fail"),
        type = success and "success" or "error"
    })
end

local function checkNetCacheState(src, netId, plate)
    if not bridgeReady() then return end

    bridgeDebug("info", lang("info.net_cache_received", { source = src, netId = tostring(netId), plate = plate or "N/A" }))

    if type(netId) ~= "number" or not pr_lib.fivem or not pr_lib.fivem.net or not pr_lib.fivem.vehicleCache then
        bridgeDebug("error", lang("error.invalid_props"))
        pr_lib.triggerClientEvent("pr_scriptTest:client:netCacheResult", src, {
            title = lang("notify.net_cache_title"),
            message = lang("error.invalid_props"),
            type = "error"
        })
        return
    end

    local vehicle, resolvedNetId = pr_lib.fivem.net.resolveVehicle(netId, 1000)
    if not vehicle then
        bridgeDebug("warn", lang("info.netid_not_resolved", { netId = netId }))
        pr_lib.triggerClientEvent("pr_scriptTest:client:netCacheResult", src, {
            title = lang("notify.net_cache_title"),
            message = lang("info.netid_not_resolved", { netId = netId }),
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

    bridgeDebug(ok and "success" or "warn", lang("info.net_cache_resolved", { resolvedNetId = resolvedNetId or netId, owner = owner, valid = tostring(valid), cache = cache and "OK" or "FAIL", stateMeta = stateMeta and "OK" or "FAIL" }))

    pr_lib.triggerClientEvent("pr_scriptTest:client:netCacheResult", src, {
        title = lang("notify.net_cache_title"),
        message = lang("info.net_cache_format", { netId = resolvedNetId or netId, owner = owner, cache = cache and "OK" or "FAIL", stateMeta = stateMeta and "OK" or "FAIL" }),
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

    pr_lib.callback.register("pr_scriptTest:server:checkPlayerAce", function(src, targetSrc, aceName)
        bridgeDebug("info", ("[pr_scriptTest] checkPlayerAce: src=%s targetSrc=%s aceName=%s"):format(src, targetSrc, aceName))
        return IsPlayerAceAllowed(targetSrc, aceName)
    end)

    pr_lib.callback.register("pr_scriptTest:server:addAce", function(src, principal, aceName, allow)
        bridgeDebug("info", ("[pr_scriptTest] addAce: src=%s principal=%s ace=%s allow=%s"):format(src, principal, aceName, allow))
        if pr_lib.ace and pr_lib.ace.addAce then
            pr_lib.ace.addAce(principal, aceName, allow)
            return true
        end
        return false
    end)

    pr_lib.callback.register("pr_scriptTest:server:removeAce", function(src, principal, aceName, allow)
        bridgeDebug("info", ("[pr_scriptTest] removeAce: src=%s principal=%s ace=%s allow=%s"):format(src, principal, aceName, allow))
        if pr_lib.ace and pr_lib.ace.removeAce then
            pr_lib.ace.removeAce(principal, aceName, allow)
            return true
        end
        return false
    end)

    pr_lib.callback.register("pr_scriptTest:server:addPrincipal", function(src, child, parent)
        bridgeDebug("info", ("[pr_scriptTest] addPrincipal: src=%s child=%s parent=%s"):format(src, child, parent))
        if pr_lib.ace and pr_lib.ace.addPrincipal then
            pr_lib.ace.addPrincipal(child, parent)
            return true
        end
        return false
    end)

    pr_lib.callback.register("pr_scriptTest:server:removePrincipal", function(src, child, parent)
        bridgeDebug("info", ("[pr_scriptTest] removePrincipal: src=%s child=%s parent=%s"):format(src, child, parent))
        if pr_lib.ace and pr_lib.ace.removePrincipal then
            pr_lib.ace.removePrincipal(child, parent)
            return true
        end
        return false
    end)
end

if bridgeReady() and pr_lib.addCommand then
    pr_lib.addCommand("prcmdtest", {
        help = "Testa pr_lib.addCommand com params ordenados",
        params = {
            {
                name = "target",
                type = "playerId",
                help = "ID do jogador ou me",
            },
            {
                name = "text",
                type = "string",
                help = "Texto curto",
            },
            {
                name = "count",
                type = "number",
                help = "Quantidade opcional",
                optional = true,
            },
            {
                name = "message",
                type = "longString",
                help = "Mensagem livre opcional",
                optional = true,
            },
        },
    }, function(source, params, raw)
        local target = params[1].value
        local text = params[2].value
        local count = params[3].value or 1
        local message = params[4].value or "sem mensagem"

        local output = ("target=%s text=%s count=%s message=%s"):format(target, text, count, message)

        bridgeDebug("success", ("[pr_scriptTest] /prcmdtest params[1]=%s params[2]=%s params[3]=%s params[4]=%s raw=%s"):format(
            tostring(params[1].value),
            tostring(params[2].value),
            tostring(params[3].value),
            tostring(params[4].value),
            raw
        ))

        pr_lib.triggerClientEvent("chat:addMessage", source, {
            args = { "prcmdtest", output },
        })
    end)

    pr_lib.addCommand("prtestserver", {
        help = "Pede status do servidor pelo pr_bridge",
    }, function(source)
        if source == 0 then
            bridgeDebug("info", lang("command.player_only"))
            return
        end

        sendStatus(source)
    end)
else
    bridgeDebug("warn", "[pr_scriptTest] pr_lib.addCommand indisponivel.")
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

registerBridgeCallbacks()

-- Verifica se o pr_scriptTest está atualizado usando a API do pr_bridge
CreateThread(function()
    Wait(5000) -- Aguarda a inicialização completa do servidor e do bridge
    if bridgeReady() and pr_lib.versionCheck then
        pr_lib.versionCheck("Pierremoraes-ofc/pr_scriptTest")
    end
end)
