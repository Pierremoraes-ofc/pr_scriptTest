local callback = pr_lib.callback
local environment = pr_lib.environment

local events = {
    request = "pr_scriptTest:callbackMatrix:request",
    run = "pr_scriptTest:callbackMatrix:run",
    result = "pr_scriptTest:callbackMatrix:result",
    status = "pr_scriptTest:callbackMatrix:status",
    forgedProbe = "pr_scriptTest:callbackMatrix:forgedProbe",
    echo = "pr_scriptTest:callbackMatrix:server:echo",
    multiple = "pr_scriptTest:callbackMatrix:server:multiple",
    delayed = "pr_scriptTest:callbackMatrix:server:delayed",
    intentionalError = "pr_scriptTest:callbackMatrix:server:error",
    serverRoundTrip = "pr_scriptTest:callbackMatrix:server:roundTrip",
    serverLimit = "pr_scriptTest:callbackMatrix:server:limit",
    clientEcho = "pr_scriptTest:callbackMatrix:client:echo",
    clientDelayed = "pr_scriptTest:callbackMatrix:client:delayed",
    clientDrop = "pr_scriptTest:callbackMatrix:client:drop",
    unknownClient = "pr_scriptTest:callbackMatrix:client:unknown",
}

local function isAceAllowedResult(value)
    return value == true or value == 1
end

local function developerAccess(playerSource)
    local authVersion = "numeric-v4"
    local developerAce = environment.getDeveloperAce()
    local adminAce = type(environment.getAdminAce) == "function"
        and environment.getAdminAce()
        or "forge-core.admin"
    local aceApi = pr_lib.ace
    local checkPlayerAce = aceApi and type(aceApi.isPlayerAceAllowed) == "function"
        and aceApi.isPlayerAceAllowed
        or IsPlayerAceAllowed
    local developer = isAceAllowedResult(checkPlayerAce(playerSource, developerAce))
    local admin = isAceAllowedResult(checkPlayerAce(playerSource, adminAce))
    local identifierDeveloper = aceApi and type(aceApi.isIdentifierAceAllowed) == "function"
        and isAceAllowedResult(aceApi.isIdentifierAceAllowed(playerSource, developerAce))
        or false
    local identifierAdmin = aceApi and type(aceApi.isIdentifierAceAllowed) == "function"
        and isAceAllowedResult(aceApi.isIdentifierAceAllowed(playerSource, adminAce))
        or false

    local principal = ("player.%s"):format(tostring(tonumber(playerSource) or playerSource))
    local developerPrincipalOk, principalDeveloper = pcall(IsPrincipalAceAllowed, principal, developerAce)
    local adminPrincipalOk, principalAdmin = pcall(IsPrincipalAceAllowed, principal, adminAce)
    principalDeveloper = developerPrincipalOk and isAceAllowedResult(principalDeveloper)
    principalAdmin = adminPrincipalOk and isAceAllowedResult(principalAdmin)

    return developer or admin or identifierDeveloper or identifierAdmin or principalDeveloper or principalAdmin, {
        authVersion = authVersion,
        source = playerSource,
        name = GetPlayerName(playerSource) or "unknown",
        principal = principal,
        developerAce = developerAce,
        adminAce = adminAce,
        developer = developer,
        admin = admin,
        identifierDeveloper = identifierDeveloper,
        identifierAdmin = identifierAdmin,
        principalDeveloper = principalDeveloper,
        principalAdmin = principalAdmin,
    }
end

local function hasDeveloperAce(playerSource)
    return developerAccess(playerSource)
end

local function accessDetail(access)
    return ("auth=%s source=%s name=%s principal=%s %s=%s %s=%s identifierDeveloper=%s identifierAdmin=%s principalDeveloper=%s principalAdmin=%s"):format(
        tostring(access.authVersion), tostring(access.source), tostring(access.name), tostring(access.principal),
        tostring(access.developerAce), tostring(access.developer),
        tostring(access.adminAce), tostring(access.admin), tostring(access.identifierDeveloper),
        tostring(access.identifierAdmin), tostring(access.principalDeveloper), tostring(access.principalAdmin)
    )
end

local function canRunFaults(playerSource)
    return not environment.isProduction() and hasDeveloperAce(playerSource)
end

local function sendResult(playerSource, testName, passed, detail)
    TriggerClientEvent(events.result, playerSource, {
        test = tostring(testName or "unknown"),
        passed = passed == true,
        detail = tostring(detail or ""),
    })
end

local function getStatus()
    local limits = environment.getCallbackLimits()
    return {
        environment = environment.getMode(),
        callback = callback.getMode(),
        developerAce = environment.getDeveloperAce(),
        adminAce = environment.getAdminAce(),
        timeout = limits.timeout,
        maxPending = limits.maxPending,
        maxPendingPerPlayer = limits.maxPendingPerPlayer,
        maxInboundPerPlayer = limits.maxInboundPerPlayer,
    }
end

local function requireFaultAccess(playerSource)
    if canRunFaults(playerSource) then return true end

    local reason = environment.isProduction() and "blocked_in_production" or "missing_developer_ace"
    sendResult(playerSource, "authorization", false, reason)
    return false
end

callback.register(events.echo, function(playerSource, marker)
    if not canRunFaults(playerSource) then return nil, "forbidden" end
    return tostring(marker or ""), callback.getMode()
end)

callback.register(events.multiple, function(playerSource, marker)
    if not canRunFaults(playerSource) then return nil, "forbidden" end
    return "first", nil, "third", tostring(marker or "")
end)

callback.register(events.delayed, function(playerSource, delay, marker)
    if not canRunFaults(playerSource) then return nil, "forbidden" end
    Wait(math.min(2000, math.max(50, tonumber(delay) or 500)))
    return tostring(marker or "delayed")
end)

callback.register(events.intentionalError, function(playerSource)
    if not canRunFaults(playerSource) then return nil, "forbidden" end
    error("matrix_intentional_error")
end)

callback.register(events.serverRoundTrip, function(playerSource, marker)
    if not canRunFaults(playerSource) then return nil, "forbidden" end
    return callback.awaitClient(playerSource, events.clientEcho, 2500, tostring(marker or ""))
end)

callback.register(events.serverLimit, function(playerSource)
    if not canRunFaults(playerSource) then return nil, "forbidden" end
    if callback.getMode() ~= "secure" or type(callback.getStats) ~= "function" then
        return { skipped = true, reason = "secure_callback_required" }
    end

    local stats = callback.getStats()
    local maximum = tonumber(stats.maxPending) or 0
    local perPlayer = tonumber(stats.maxPendingPerPlayer) or 0
    local baseline = tonumber(stats.pending) or 0
    local boundary = math.min(maximum, perPlayer)
    if baseline ~= 0 or boundary < 1 or boundary > 64 then
        return { skipped = true, reason = "limit_boundary_must_be_between_1_and_64_with_pending_zero", maximum = maximum, perPlayer = perPlayer, baseline = baseline }
    end

    local requestIds = {}
    for index = 1, boundary do
        local ok, requestId = pcall(callback.triggerClient, playerSource, events.unknownClient, function() end)
        if not ok then
            for i = 1, #requestIds do callback.cancel(requestIds[i], "matrix_cleanup") end
            return { passed = false, reason = "capacity_rejected_early", index = index }
        end
        requestIds[#requestIds + 1] = requestId
    end

    local overflowAccepted, overflowRequestId = pcall(callback.triggerClient, playerSource, events.unknownClient, function() end)
    for index = 1, #requestIds do callback.cancel(requestIds[index], "matrix_cleanup") end
    if overflowAccepted and overflowRequestId then callback.cancel(overflowRequestId, "matrix_cleanup") end

    return {
        passed = overflowAccepted == false,
        baseline = baseline,
        maximum = maximum,
        perPlayer = perPlayer,
        boundary = perPlayer <= maximum and "per_player" or "global",
        allocated = #requestIds,
    }
end)

RegisterNetEvent(events.request, function(mode, target)
    local playerSource = tonumber(source)
    mode = tostring(mode or "status"):lower()

    if not playerSource or playerSource < 1 then return end
    if mode == "status" then
        return TriggerClientEvent(events.status, playerSource, getStatus())
    end
    local allowed, access = developerAccess(playerSource)
    if not allowed then
        local detail = "missing_developer_ace " .. accessDetail(access)
        print("[pr_scriptTest:callback-matrix] " .. detail)
        return sendResult(playerSource, "authorization", false, detail)
    end

    if not requireFaultAccess(playerSource) then return end

    if mode == "safe" or mode == "limits" or mode == "stop" then
        return TriggerClientEvent(events.run, playerSource, mode, getStatus())
    end

    if mode == "forged" then
        if not environment.isTest() then
            return sendResult(playerSource, "forged_source", false, "test_environment_required")
        end

        if callback.getMode() ~= "secure" or type(callback.getStats) ~= "function" then
            return sendResult(playerSource, "forged_source", false, "secure_callback_required")
        end

        local targetSource = tonumber(target)
        if not targetSource or targetSource < 1 or targetSource == playerSource or not GetPlayerName(targetSource) then
            return sendResult(playerSource, "forged_source", false, "different_online_target_required")
        end

        local before = callback.getStats()
        local requestId = callback.triggerClient(targetSource, events.clientDelayed, function() end, 1200, "forged_target")
        local unknownRequestId = ("pr_scriptTest:server:unknown:%s"):format(GetGameTimer())
        TriggerClientEvent(events.forgedProbe, playerSource, requestId, unknownRequestId)

        SetTimeout(300, function()
            local after = callback.getStats()
            local forgedDelta = (tonumber(after.forged) or 0) - (tonumber(before.forged) or 0)
            local receivedDelta = (tonumber(after.received) or 0) - (tonumber(before.received) or 0)
            sendResult(playerSource, "forged_and_unknown_request", forgedDelta == 1 and receivedDelta == 0,
                ("forged_delta=%s unknown_received_delta=%s"):format(forgedDelta, receivedDelta))
        end)
        return
    end

    if mode == "drop" then
        if callback.getMode() ~= "secure" then
            return sendResult(playerSource, "player_drop", false, "secure_callback_required")
        end

        local targetSource = tonumber(target)
        if not targetSource or targetSource < 1 or targetSource == playerSource or not GetPlayerName(targetSource) then
            return sendResult(playerSource, "player_drop", false, "different_online_target_required")
        end

        sendResult(playerSource, "player_drop", true, "pending_disconnect_target_now")
        callback.triggerClient(targetSource, events.clientDrop, function(value, reason)
            local passed = value == nil and reason == "player_dropped"
            sendResult(playerSource, "player_drop_cleanup", passed, reason or tostring(value))
        end)
        return
    end

    sendResult(playerSource, "command", false, "unknown_mode")
end)

