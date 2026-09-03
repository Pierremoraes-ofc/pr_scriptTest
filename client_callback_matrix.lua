local callback = pr_lib.callback
local environment = pr_lib.environment
local running = false
local currentServerStatus = {}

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
    unknownServer = "pr_scriptTest:callbackMatrix:server:unknown",
}

local function notify(description, notificationType)
    local api = pr_lib.notifications or pr_lib.notify
    if type(api) == "table" and type(api.Notify) == "function" then
        api.Notify({ title = "Callback Matrix", description = description, type = notificationType or "inform" })
    elseif type(api) == "function" then
        api({ title = "Callback Matrix", description = description, type = notificationType or "inform" })
    end
end

local function report(testName, passed, detail)
    local state = passed and "PASS" or "FAIL"
    print(("[pr_scriptTest:callback-matrix] %s %s | %s"):format(state, testName, tostring(detail or "")))
    return passed == true
end

local function runClientLimit()
    if callback.getMode() ~= "secure" or type(callback.getStats) ~= "function" then
        return nil, "secure_callback_required"
    end

    local stats = callback.getStats()
    local maximum = tonumber(stats.maxPending) or 0
    local baseline = tonumber(stats.pending) or 0
    if maximum < 1 or maximum > 64 then
        return nil, ("configure_maxPending_between_16_and_64_current=%s"):format(maximum)
    end

    local requestIds = {}
    local capacity = math.max(0, maximum - baseline)
    for index = 1, capacity do
        local ok, requestId = pcall(callback.trigger, events.unknownServer, function() end)
        if not ok then
            for i = 1, #requestIds do callback.cancel(requestIds[i], "matrix_cleanup") end
            return false, ("capacity_rejected_early=%s"):format(index)
        end
        requestIds[#requestIds + 1] = requestId
    end

    local overflowAccepted, overflowRequestId = pcall(callback.trigger, events.unknownServer, function() end)
    for index = 1, #requestIds do callback.cancel(requestIds[index], "matrix_cleanup") end
    if overflowAccepted and overflowRequestId then callback.cancel(overflowRequestId, "matrix_cleanup") end
    return overflowAccepted == false, ("baseline=%s maximum=%s allocated=%s"):format(baseline, maximum, #requestIds)
end

local function runSafeMatrix(serverStatus)
    if running then return notify("Uma matriz já está em execução.", "error") end
    if environment.isProduction() then return notify("Fault injection bloqueado em production.", "error") end

    running = true
    local statsBefore = type(callback.getStats) == "function" and callback.getStats() or nil
    local passed, failed, skipped = 0, 0, 0

    local function record(name, result, detail)
        if result == nil then
            skipped = skipped + 1
            print(("[pr_scriptTest:callback-matrix] SKIP %s | %s"):format(name, tostring(detail or "")))
        elseif report(name, result, detail) then
            passed = passed + 1
        else
            failed = failed + 1
        end
    end

    local localMode = environment.getMode()
    local localCallback = callback.getMode()
    record("environment_match", localMode == serverStatus.environment and localCallback == serverStatus.callback,
        ("client=%s/%s server=%s/%s"):format(localMode, localCallback, serverStatus.environment, serverStatus.callback))

    local marker = ("echo:%s"):format(GetGameTimer())
    local echoed, echoMode = callback.await(events.echo, 2500, marker)
    record("client_to_server", echoed == marker and echoMode == localCallback, echoMode or "no_response")

    local multiMarker = ("multi:%s"):format(GetGameTimer())
    local first, middle, third, returnedMarker = callback.await(events.multiple, 2500, multiMarker)
    record("multiple_values_nil", first == "first" and middle == nil and third == "third" and returnedMarker == multiMarker,
        ("first=%s middle=%s third=%s"):format(tostring(first), tostring(middle), tostring(third)))

    local roundTrip = ("roundtrip:%s"):format(GetGameTimer())
    local roundTripResult, roundTripError = callback.await(events.serverRoundTrip, 3500, roundTrip)
    record("server_to_client", roundTripResult == roundTrip, roundTripError or tostring(roundTripResult))

    local timeoutStarted = GetGameTimer()
    local unknownValue, unknownError = callback.await(events.unknownServer, 350)
    local timeoutElapsed = GetGameTimer() - timeoutStarted
    record("unknown_timeout", unknownValue == nil and unknownError == "timeout",
        ("reason=%s elapsed=%sms"):format(tostring(unknownError), timeoutElapsed))

    local lateValue, lateError = callback.await(events.delayed, 200, 700, "late_response")
    record("late_response_ignored", lateValue == nil and lateError == "timeout", lateError or tostring(lateValue))
    Wait(650)

    if localCallback == "secure" then
        local errorValue, handlerError = callback.await(events.intentionalError, 1500)
        record("handler_error_envelope", errorValue == nil and tostring(handlerError):find("matrix_intentional_error", 1, true) ~= nil,
            handlerError or tostring(errorValue))
    else
        record("handler_error_envelope", nil, "secure_callback_required")
    end

    local cancellationReason, lateSuccess
    local requestId = callback.trigger(events.delayed, function(value, reason)
        if value == "cancel_late" then lateSuccess = true else cancellationReason = reason end
    end, 600, "cancel_late")
    local cancelled = callback.cancel(requestId, "matrix_cancelled")
    Wait(700)
    if localCallback == "secure" then
        record("cancel_cleanup", cancelled == true and cancellationReason == "matrix_cancelled" and not lateSuccess,
            cancellationReason or "no_reason")
    else
        record("cancel_cleanup", lateSuccess ~= true, "legacy_has_no_cancel_reason")
    end

    running = false
    if localCallback == "secure" and type(callback.ox) == "table" and type(callback.ox.await) == "function" then
        local oxMarker = ("ox:%s"):format(GetGameTimer())
        local oxResult = callback.ox.await(events.echo, 750, oxMarker)
        local limitedValue, limitedReason = callback.ox.await(events.echo, 750, oxMarker)
        record("callback_ox_and_cooldown", oxResult == oxMarker and limitedValue == nil and limitedReason == "rate_limited",
            limitedReason or tostring(limitedValue))

        local overloadMarker = ("overload:%s"):format(GetGameTimer())
        local overloadResult = callback(events.echo, false, false, overloadMarker)
        record("callback_overload", overloadResult == overloadMarker, tostring(overloadResult))
    else
        record("callback_ox_and_cooldown", nil, "secure_callback_required")
        record("callback_overload", nil, "secure_callback_required")
    end

    if statsBefore then
        Wait(100)
        local statsAfter = callback.getStats()
        local metricsPassed = tonumber(statsAfter.pending) == 0
            and (tonumber(statsAfter.timedOut) or 0) >= (tonumber(statsBefore.timedOut) or 0) + 2
            and (tonumber(statsAfter.cancelled) or 0) >= (tonumber(statsBefore.cancelled) or 0) + 1
        record("metrics_cleanup", metricsPassed, ("pending=%s timeout=%s cancelled=%s"):format(statsAfter.pending, statsAfter.timedOut, statsAfter.cancelled))
    else
        record("metrics_cleanup", nil, "secure_callback_required")
    end

    notify(("Concluído: %s passou, %s falhou, %s ignorado."):format(passed, failed, skipped), failed == 0 and "success" or "error")
end

local function runLimits(serverStatus)
    if running then return notify("Uma matriz já está em execução.", "error") end
    if environment.isProduction() then return notify("Teste de limites bloqueado em production.", "error") end

    running = true
    local clientPassed, clientDetail = runClientLimit()
    if clientPassed == nil then
        print(("[pr_scriptTest:callback-matrix] SKIP client_limit | %s"):format(clientDetail))
    else
        report("client_limit", clientPassed, clientDetail)
    end

    local serverResult, serverError = callback.await(events.serverLimit, 5000)
    if type(serverResult) == "table" and serverResult.skipped then
        print(("[pr_scriptTest:callback-matrix] SKIP server_limit | %s max=%s"):format(serverResult.reason, tostring(serverResult.maximum)))
    else
        report("server_limit", type(serverResult) == "table" and serverResult.passed == true,
            serverError or (type(serverResult) == "table" and ("allocated=%s max=%s perPlayer=%s boundary=%s"):format(serverResult.allocated, serverResult.maximum, serverResult.perPlayer, serverResult.boundary) or "no_result"))
    end
    running = false
end

callback.register(events.clientEcho, function(marker)

    local inboundMaximum = tonumber(currentServerStatus.maxInboundPerPlayer) or 0
    if callback.getMode() ~= "secure" then
        print("[pr_scriptTest:callback-matrix] SKIP inbound_limit | secure_callback_required")
    elseif type(callback.getStats) == "function" and inboundMaximum + 1 > (tonumber(callback.getStats().maxPending) or 0) then
        print(("[pr_scriptTest:callback-matrix] SKIP inbound_limit | client maxPending must exceed maxInboundPerPlayer (%s)"):format(inboundMaximum))
    elseif inboundMaximum < 1 or inboundMaximum > 32 then
        print(("[pr_scriptTest:callback-matrix] SKIP inbound_limit | maxInboundPerPlayer=%s expected=1..32"):format(inboundMaximum))
    else
        local completed, rejected = 0, 0
        -- serverRoundTrip is still active and occupies one inbound slot.
        -- Sending exactly the configured maximum must therefore reject one.
        for index = 1, inboundMaximum do
            callback.trigger(events.delayed, function(value, reason)
                completed = completed + 1
                if value == nil and reason == "too_many_requests" then rejected = rejected + 1 end
            end, 700, ("inbound:%s"):format(index))
        end
        local deadline = GetGameTimer() + 2500
        while completed < inboundMaximum and GetGameTimer() < deadline do Wait(25) end
        report("inbound_limit", completed == inboundMaximum and rejected == 1,
            ("completed=%s rejected=%s maximum=%s"):format(completed, rejected, inboundMaximum))
    end
    if environment.isProduction() then return nil, "production_blocked" end
    return tostring(marker or "")
end)

callback.register(events.clientDelayed, function(delay, marker)
    if environment.isProduction() then return nil, "production_blocked" end
    Wait(math.min(30000, math.max(50, tonumber(delay) or 500)))
    return tostring(marker or "delayed")
end)

callback.register(events.clientDrop, function()
    if environment.isProduction() then return nil, "production_blocked" end
    Wait(30000)
    return "target_remained_online"
end)

RegisterNetEvent(events.run, function(mode, serverStatus)
    if environment.isProduction() then return notify("Execução direta bloqueada em production.", "error") end
    currentServerStatus = serverStatus or {}
    if mode == "safe" then return CreateThread(function() runSafeMatrix(currentServerStatus) end) end
    if mode == "limits" then return CreateThread(function() runLimits(currentServerStatus) end) end
    if mode == "stop" then
        if callback.getMode() ~= "secure" then return notify("O teste de resource stop exige callback seguro.", "error") end
        local requestId = callback.trigger(events.unknownServer, function(_, reason)
            print(("[pr_scriptTest:callback-matrix] resource_stop cleanup=%s"):format(tostring(reason)))
        end)
        print(("[pr_scriptTest:callback-matrix] STOP preparado request=%s; execute restart pr_scriptTest."):format(requestId))
        return notify("Teste preparado. Execute restart pr_scriptTest e confira cleanup=resource_stopped no F8.", "inform")
    end
end)

RegisterNetEvent(events.status, function(status)
    status = status or {}
    currentServerStatus = status
    local matches = status.environment == environment.getMode() and status.callback == callback.getMode()
    local detail = ("client=%s/%s server=%s/%s timeout=%s maxPending=%s ACE=%s"):format(
        environment.getMode(), callback.getMode(), tostring(status.environment), tostring(status.callback),
        tostring(status.timeout), tostring(status.maxPending), tostring(status.developerAce)
    )
    report("status", matches, detail)
    notify(detail, matches and "success" or "error")
end)

RegisterNetEvent(events.result, function(data)
    data = data or {}
    report(data.test or "server", data.passed == true, data.detail)
    notify(("%s: %s"):format(data.test or "server", data.detail or ""), data.passed and "success" or "error")
end)

RegisterNetEvent(events.forgedProbe, function(requestId, unknownRequestId)
    if environment.isProduction() or callback.getMode() ~= "secure" or type(requestId) ~= "string" then return end
    TriggerServerEvent("pr_bridge:callback:response:pr_scriptTest", requestId, { __prCallback = true, ok = true }, "forged")
    TriggerServerEvent("pr_bridge:callback:response:pr_scriptTest", unknownRequestId, { __prCallback = true, ok = true }, "unknown")
end)

RegisterCommand("prcbtest", function(_, args)
    local mode = tostring(args[1] or "status"):lower()
    TriggerServerEvent(events.request, mode, tonumber(args[2]))
end, false)

