local vehicleState = pr_lib.fivem and pr_lib.fivem.vehicleState
local diagnostics = vehicleState and vehicleState.channel("diagnostics", {
    replicated = true,
    authority = "server",
    maxPayloadBytes = 2048,
})

local function respond(source, result)
    TriggerClientEvent("pr_scriptTest:vehicleState:result", source, result)
end

RegisterNetEvent("pr_scriptTest:vehicleState:run", function(netId)
    local src = source
    if not diagnostics then
        respond(src, { success = false, reason = "module_unavailable" })
        return
    end

    netId = tonumber(netId)
    local vehicle = netId and NetworkGetEntityFromNetworkId(netId) or 0
    local ped = GetPlayerPed(src)
    if vehicle <= 0 or not DoesEntityExist(vehicle) or GetEntityType(vehicle) ~= 2 then
        respond(src, { success = false, reason = "invalid_vehicle" })
        return
    end
    if ped <= 0 or #(GetEntityCoords(ped) - GetEntityCoords(vehicle)) > 10.0 then
        respond(src, { success = false, reason = "vehicle_too_far" })
        return
    end

    local oversized, oversizedReason = diagnostics.set(vehicle, "oversized", string.rep("x", 4096))
    if oversized or oversizedReason ~= "payload_too_large" then
        respond(src, { success = false, reason = "payload_limit_failed", received = oversizedReason })
        return
    end

    local payload = {
        source = src,
        netId = netId,
        nonce = ("%s:%s"):format(os.time(), GetGameTimer()),
        status = "ok",
    }
    local written, bytes = diagnostics.set(vehicle, "status", payload)
    if not written then
        respond(src, { success = false, reason = bytes or "write_failed" })
        return
    end

    local duplicate, duplicateReason = diagnostics.set(vehicle, "status", payload)
    if duplicate or duplicateReason ~= "unchanged" then
        respond(src, { success = false, reason = "unchanged_guard_failed", received = duplicateReason })
        return
    end

    local stored = diagnostics.get(vehicle, "status")
    local metrics = vehicleState.getMetrics()
    local success = type(stored) == "table" and stored.nonce == payload.nonce
    local failureReason = nil
    if not success then
        failureReason = "read_failed"
    end
    respond(src, {
        success = success,
        reason = failureReason,
        bytes = bytes,
        writes = metrics.writes,
        rejected = metrics.rejected,
        oversized = metrics.oversized,
        watchers = metrics.watchers,
    })
end)
