local TEST_PREFIX = "pr_scriptTest:pickup"
local activePickups = {}
local registered = false

local pickupDefinitions = {
    {
        label = "Pistola",
        pickupType = "PICKUP_WEAPON_PISTOL",
        model = "w_pi_pistol",
        lateral = -1.4,
    },
    {
        label = "Galão de combustível",
        pickupType = "PICKUP_WEAPON_PETROLCAN",
        model = "w_am_jerrycan",
        lateral = 0.0,
    },
    {
        label = "Escopeta",
        pickupType = "PICKUP_WEAPON_PUMPSHOTGUN",
        model = "w_sg_pumpshotgun",
        lateral = 1.4,
    },
}

local optionNames = {
    globalObject = TEST_PREFIX .. ":globalObject",
    globalPickup = TEST_PREFIX .. ":globalPickup",
    pickupType = TEST_PREFIX .. ":pickupType",
    model = TEST_PREFIX .. ":model",
    pickup = TEST_PREFIX .. ":pickup",
    localPickup = TEST_PREFIX .. ":localPickup",
}

local testModelHashes = {}
for index = 1, #pickupDefinitions do
    testModelHashes[joaat(pickupDefinitions[index].model)] = true
end

local function notify(description, notifyType)
    if pr_lib and type(pr_lib.Notify) == "function" then
        pr_lib.Notify({
            title = "Target de pickups",
            description = description,
            type = notifyType or "inform",
            duration = 6500,
        })
        return
    end

    print(("[pr_scriptTest:pickup] %s"):format(description))
end

local function describeSelection(source, data)
    data = type(data) == "table" and data or {}
    local message = ("%s | pickup=%s pickupType=%s entity=%s model=%s"):format(
        source,
        tostring(data.pickup),
        tostring(data.pickupType),
        tostring(data.entity),
        tostring(data.model)
    )

    print(("^2[pr_scriptTest:pickup] %s^0"):format(message))
    notify(message, "success")
end

local function option(name, label, source, canInteract)
    return {
        name = name,
        icon = "fa-solid fa-gun",
        iconColor = "#ff7a00",
        label = label,
        distance = 8.0,
        canInteract = canInteract,
        onSelect = function(data)
            describeSelection(source, data)
        end,
    }
end

local function requestModel(model)
    local hash = joaat(model)
    if not IsModelInCdimage(hash) or not IsModelValid(hash) then
        return nil, "modelo_invalido:" .. model
    end

    RequestModel(hash)
    local timeout = GetGameTimer() + 5000
    while not HasModelLoaded(hash) and GetGameTimer() < timeout do Wait(0) end
    if not HasModelLoaded(hash) then return nil, "timeout_modelo:" .. model end
    return hash
end

local function removeTargets()
    if not registered or not pr_lib or not pr_lib.target then return end
    local target = pr_lib.target

    if type(target.removeGlobalObject) == "function" then target.removeGlobalObject(optionNames.globalObject) end
    if type(target.removeGlobalPickup) == "function" then target.removeGlobalPickup(optionNames.globalPickup) end
    if type(target.removePickupType) == "function" then
        target.removePickupType(joaat(pickupDefinitions[1].pickupType), optionNames.pickupType)
    end
    if type(target.removeModel) == "function" then
        target.removeModel(pickupDefinitions[3].model, optionNames.model)
    end

    local petrol = activePickups[2]
    local shotgun = activePickups[3]
    if petrol and type(target.removePickup) == "function" then
        target.removePickup(petrol.handle, optionNames.pickup)
    end
    if shotgun and type(target.removeLocalEntity) == "function" then
        target.removeLocalEntity(shotgun.handle, optionNames.localPickup)
    end

    registered = false
end

local function clearPickups(silent)
    removeTargets()

    for index = 1, #activePickups do
        local entry = activePickups[index]
        if entry and entry.handle and DoesPickupExist(entry.handle) then
            RemovePickup(entry.handle)
        end
        if entry and entry.modelHash then SetModelAsNoLongerNeeded(entry.modelHash) end
    end

    activePickups = {}
    if not silent then notify("Pickups e targets de teste removidos.", "inform") end
end

local function registerTargets()
    local target = pr_lib and pr_lib.target
    if not target then return false, "pr_lib.target indisponível" end

    local required = {
        "addGlobalObject", "addGlobalPickup", "addPickupType",
        "addModel", "addPickup", "addLocalEntity",
    }
    for index = 1, #required do
        if type(target[required[index]]) ~= "function" then
            return false, required[index] .. " indisponível"
        end
    end

    target.addGlobalObject({
        option(optionNames.globalObject, "[Teste] Global Object", "addGlobalObject", function(entity)
            if not entity or entity == 0 or not DoesEntityExist(entity) then return false end
            local typeOk, entityType = pcall(GetEntityType, entity)
            if not typeOk or not entityType or entityType <= 0 then return false end
            local modelOk, model = pcall(GetEntityModel, entity)
            return modelOk and testModelHashes[model] == true
        end),
    })

    target.addGlobalPickup({
        option(optionNames.globalPickup, "[Teste] Qualquer pickup", "addGlobalPickup"),
    })

    target.addPickupType(joaat(pickupDefinitions[1].pickupType), {
        option(optionNames.pickupType, "[Teste] Tipo PICKUP_WEAPON_PISTOL", "addPickupType"),
    })

    target.addModel(pickupDefinitions[3].model, {
        option(optionNames.model, "[Teste] Modelo da escopeta", "addModel"),
    })

    target.addPickup(activePickups[2].handle, {
        option(optionNames.pickup, "[Teste] Pickup específico do galão", "addPickup"),
    })

    -- Valida também a compatibilidade automática: um handle CPickup passado para
    -- addLocalEntity é detectado e encaminhado à coleção de pickups.
    target.addLocalEntity(activePickups[3].handle, {
        option(optionNames.localPickup, "[Teste] Pickup via addLocalEntity", "addLocalEntity(pickup)"),
    })

    registered = true
    return true
end

local function createTestPickups()
    clearPickups(true)

    local ped = PlayerPedId()
    local playerCoords = GetEntityCoords(ped)
    local forward = GetEntityForwardVector(ped)
    local right = vector3(forward.y, -forward.x, 0.0)
    local center = playerCoords + forward * 4.5

    for index = 1, #pickupDefinitions do
        local definition = pickupDefinitions[index]
        local modelHash, modelError = requestModel(definition.model)
        if not modelHash then
            clearPickups(true)
            return false, modelError
        end

        local coords = center + right * definition.lateral
        local foundGround, groundZ = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z + 2.0, false)
        if foundGround then coords = vector3(coords.x, coords.y, groundZ + 0.12) end

        local handle = CreatePickup(
            joaat(definition.pickupType),
            coords.x, coords.y, coords.z,
            8,
            20,
            false,
            modelHash
        )

        if not handle or handle == 0 or not DoesPickupExist(handle) then
            SetModelAsNoLongerNeeded(modelHash)
            clearPickups(true)
            return false, "CreatePickup falhou para " .. definition.label
        end

        if type(SetPickupUncollectable) == "function" then
            SetPickupUncollectable(handle, true)
        end

        activePickups[index] = {
            handle = handle,
            modelHash = modelHash,
            pickupType = joaat(definition.pickupType),
            label = definition.label,
        }

        print(("^3[pr_scriptTest:pickup] criado index=%s label=%s pickup=%s pickupType=%s model=%s^0"):format(
            index, definition.label, handle, activePickups[index].pickupType, modelHash
        ))
    end

    Wait(250)
    local registeredOk, registerError = registerTargets()
    if not registeredOk then
        clearPickups(true)
        return false, registerError
    end

    return true
end

RegisterCommand("prpickuptest", function()
    CreateThread(function()
        while not pr_lib or not pr_lib.target do Wait(100) end
        local ok, reason = createTestPickups()
        if not ok then
            notify("Falha ao preparar o teste: " .. tostring(reason), "error")
            return
        end

        notify("3 pickups criados à sua frente. Segure o target, aponte para cada arma e teste as opções.", "success")
    end)
end, false)

RegisterCommand("prpickupdebug", function()
    local pool = type(GetGamePool) == "function" and (GetGamePool("CPickup") or {}) or {}
    print(("^3[pr_scriptTest:pickup:debug] CPickup count=%s^0"):format(#pool))

    for index = 1, #activePickups do
        local entry = activePickups[index]
        local objectOk, object = pcall(GetPickupObject, entry.handle)
        object = objectOk and tonumber(object) or 0
        local entityType = object > 0 and DoesEntityExist(object) and GetEntityType(object) or 0
        local model = entityType > 0 and GetEntityModel(object) or 0
        local networked = entityType > 0 and NetworkGetEntityIsNetworked(object) or false
        local netId = networked and NetworkGetNetworkIdFromEntity(object) or 0
        local target = pr_lib and pr_lib.target
        local registered = target and type(target.getTargetOptions) == "function"
            and target.getTargetOptions(object, entityType, model, entry.handle, entry.pickupType) or {}
        local pickupCount = type(registered.pickup) == "table" and #registered.pickup or 0
        local localEntityCount = type(registered.localEntity) == "table" and #registered.localEntity or 0
        print(("^3[pr_scriptTest:pickup:debug] created=%s exists=%s object=%s entityType=%s networked=%s netId=%s pickupOptions=%s localEntityOptions=%s^0"):format(
            entry.handle, tostring(DoesPickupExist(entry.handle)), object, entityType,
            tostring(networked), netId, pickupCount, localEntityCount
        ))
    end

    for index = 1, #pool do
        local handle = tonumber(pool[index]) or 0
        local exists = handle > 0 and DoesEntityExist(handle)
        local entityType = exists and GetEntityType(handle) or 0
        local model = entityType > 0 and GetEntityModel(handle) or 0
        print(("^3[pr_scriptTest:pickup:debug] pool[%s]=%s entity=%s type=%s model=%s^0"):format(
            index, handle, tostring(exists), entityType, model
        ))
    end
end, false)
RegisterCommand("prpickupclear", function()
    clearPickups(false)
end, false)

AddEventHandler("onResourceStop", function(resourceName)
    if resourceName == GetCurrentResourceName() then clearPickups(true) end
end)

print("^3[pr_scriptTest:pickup] Use /prpickuptest para criar os pickups e /prpickupclear para removê-los.^0")