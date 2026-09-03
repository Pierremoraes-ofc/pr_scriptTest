local lang = pr_lib.locale()

local MENU_ID = "pr_scriptTest:manifest"
local ASSET_VIEWER_ID = "pr_scriptTest:manifest:assetViewer"
local openManifestMenu
local openManifestAssetViewerMenu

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

local function encodeManifestForDebug(value)
    if json and json.encode then
        local ok, encoded = pcall(json.encode, value)
        if ok then return encoded end
    end

    return tostring(value)
end

local function getManifestLib()
    if _G and _G.pr_scriptTestExportFallbackUsed then
        return nil, "export-contaminated"
    end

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
    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest:%s] pr_lib=%s _G.pr_lib=%s source=%s"):format(
        stage,
        tostring(pr_lib ~= nil),
        tostring(_G and _G.pr_lib ~= nil),
        source
    ))

    return libRef, source
end

local function returnToManifestMenu(libRef, delay)
    SetTimeout(delay or 250, function()
        local activeLib = libRef
        if not activeLib then
            activeLib = getManifestLib()
        end

        if activeLib and openManifestMenu then
            bridgeDebug(activeLib, "info", "[pr_scriptTest:manifest] Retornando ao menu /prtestmanifest.")
            openManifestMenu(activeLib)
        end
    end)
end

local function getCurrentVehicle()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if vehicle == 0 then
        vehicle = GetVehiclePedIsIn(ped, true)
    end

    return vehicle ~= 0 and vehicle or nil
end

local function runManifestVehiclePropertiesExample(libRef)
    if not libRef.fivem or not libRef.fivem.getVehicleProperties or not libRef.fivem.setVehicleProperties then
        bridgeDebug(libRef, "error", lang("error.invalid_props"))
        libRef.notifications.Notify({
            title = lang("notify.manifest_vehicle_title"),
            description = lang("error.invalid_props"),
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local vehicle = getCurrentVehicle()
    if not vehicle then
        bridgeDebug(libRef, "warn", lang("error.invalid_props"))
        libRef.notifications.Notify({
            title = lang("notify.manifest_vehicle_title"),
            description = lang("error.invalid_props"),
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local props = libRef.fivem.getVehicleProperties(vehicle)
    if not props then
        bridgeDebug(libRef, "error", lang("error.invalid_props"))
        libRef.notifications.Notify({
            title = lang("notify.manifest_vehicle_title"),
            description = lang("error.invalid_props"),
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", lang("info.props_resolved", { vehicle = vehicle, resolvedNetId = "N/A", owner = "N/A", success = "true" }))

    libRef.fivem.setVehicleProperties(vehicle, props, false)

    local netId = libRef.fivem.net and libRef.fivem.net.getNetId and libRef.fivem.net.getNetId(vehicle)
    local owner = libRef.fivem.net and libRef.fivem.net.getOwner and libRef.fivem.net.getOwner(vehicle) or "N/A"

    if libRef.fivem.vehicleCache then
        libRef.fivem.vehicleCache.set(vehicle, {
            entity = vehicle,
            netId = netId,
            plate = props.plate,
            props = props,
            type = "manifest_test",
            updatedAt = GetGameTimer(),
        })
    end

    libRef.notifications.Notify({
        title = "Manifest Vehicle",
        description = ("Plate: %s | NetId: %s | Owner: %s | Fuel: %s"):format(props.plate or "N/A", netId or "N/A", owner or "N/A", props.fuelLevel or "N/A"),
        type = "success"
    })

    bridgeDebug(libRef, "success", ("[pr_scriptTest:manifest] Vehicle Properties client OK. netId=%s owner=%s"):format(netId or "N/A", owner or "N/A"))

    if netId then
        bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Enviando props ao server. netId=%s"):format(netId))
        TriggerServerEvent("pr_scriptTest:manifest:vehiclePropertiesApply", netId, props)
    else
        returnToManifestMenu(libRef)
    end
end

local function runManifestNetCacheExample(libRef)
    if not libRef.fivem or not libRef.fivem.net or not libRef.fivem.vehicleCache then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo net/cache indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest Net / Cache",
            description = "Modulo pr_lib.fivem.net ou vehicleCache indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local vehicle = getCurrentVehicle()
    if not vehicle then
        bridgeDebug(libRef, "warn", "[pr_scriptTest:manifest] Net/cache sem veiculo atual.")
        libRef.notifications.Notify({
            title = "Manifest Net / Cache",
            description = "Entre em um veiculo para testar.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local netId = libRef.fivem.net.getNetId(vehicle)
    local resolvedVehicle, resolvedNetId = libRef.fivem.net.resolveVehicle(netId or vehicle, 1000)
    local owner = libRef.fivem.net.getOwner(resolvedVehicle or vehicle) or "N/A"
    local plate = GetVehicleNumberPlateText(vehicle)

    libRef.fivem.vehicleCache.set(vehicle, {
        entity = vehicle,
        netId = netId,
        plate = plate,
        type = "manifest_client_net_cache_test",
        updatedAt = GetGameTimer(),
    })

    local cacheByEntity = libRef.fivem.vehicleCache.get(vehicle)
    local cacheByPlate = libRef.fivem.vehicleCache.getByPlate(plate)
    local cacheOk = cacheByEntity ~= nil and cacheByPlate ~= nil

    bridgeDebug(libRef, cacheOk and "success" or "warn", ("[pr_scriptTest:manifest] Net/cache client. vehicle=%s netId=%s resolved=%s plate=%s cache=%s"):format(
        vehicle,
        netId or "N/A",
        resolvedNetId or "N/A",
        plate or "N/A",
        cacheOk and "OK" or "FAIL"
    ))

    libRef.notifications.Notify({
        title = "Manifest Net / Cache",
        description = ("NetId: %s | Owner: %s | Cache: %s"):format(resolvedNetId or netId or "N/A", owner, cacheOk and "OK" or "FAIL"),
        type = cacheOk and "success" or "error"
    })

    if netId then
        bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Enviando net/cache ao server. netId=%s plate=%s"):format(netId, plate or "N/A"))
        TriggerServerEvent("pr_scriptTest:manifest:netCacheCheck", netId, plate)
    else
        returnToManifestMenu(libRef)
    end
end

local function runManifestAssetUrlsExample(libRef)
    if not libRef.fivem or not libRef.fivem.blips then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo blips indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest Blips",
            description = "Modulo pr_lib.fivem.blips indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local blipInfo = libRef.fivem.blips.describe(60, 2)
    local pedUrl = libRef.fivem.blips.getPedImageUrl("a_m_m_business_01")
    local vehicleUrl = libRef.fivem.blips.getVehicleImageUrl("adder")
    local weaponUrl = libRef.fivem.blips.getWeaponImageUrl("weapon_pistol")

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Blip URL: %s"):format(blipInfo.image or "N/A"))
    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Ped URL: %s | Vehicle URL: %s | Weapon URL: %s"):format(
        pedUrl or "N/A",
        vehicleUrl or "N/A",
        weaponUrl or "N/A"
    ))

    libRef.notifications.Notify({
        title = "Manifest Blips",
        description = ("Blip: %s | Cor: %s"):format(blipInfo.name or "N/A", blipInfo.color and blipInfo.color.name or "N/A"),
        type = "success"
    })
    returnToManifestMenu(libRef)
end

local function showManifestAssetSelection(libRef, title, url)
    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Asset viewer: %s | %s"):format(title or "N/A", url or "N/A"))

    libRef.notifications.Notify({
        title = "Manifest Asset Viewer",
        description = title or "Asset selecionado.",
        type = "inform"
    })

    SetTimeout(250, function()
        if openManifestAssetViewerMenu then openManifestAssetViewerMenu(libRef) end
    end)
end

local function buildManifestAssetOption(libRef, data)
    return {
        title = data.title,
        description = data.description,
        icon = data.icon,
        iconColor = data.iconColor,
        image = data.image,
        metadata = data.metadata,
        onSelect = function()
            showManifestAssetSelection(libRef, data.title, data.image)
        end
    }
end

openManifestAssetViewerMenu = function(libRef)
    if not libRef or not libRef.fivem or not libRef.fivem.blips then
        if libRef and libRef.notifications then
            libRef.notifications.Notify({
                title = "Manifest Asset Viewer",
                description = "Modulo pr_lib.fivem.blips indisponivel.",
                type = "error"
            })
        end

        returnToManifestMenu(libRef)
        return
    end

    local assets = libRef.fivem.blips
    local police = assets.describe(60, 2)
    local mechanic = assets.describe(72, 4)
    local hospital = assets.describe(61, 1)
    local green = assets.getColorInfo(2) or {}
    local blue = assets.getColorInfo(4) or {}
    local markerUrl = assets.getMarkerImageUrl(1)
    local checkpointUrl = assets.getCheckpointImageUrl(4)
    local pedUrl = assets.getPedImageUrl("a_m_m_business_01")
    local playerPedUrl = assets.getPedImageUrl("mp_m_freemode_01")
    local vehicleUrl = assets.getVehicleImageUrl("adder")
    local policeVehicleUrl = assets.getVehicleImageUrl("police")
    local weaponUrl = assets.getWeaponImageUrl("weapon_pistol")
    local propUrl = assets.getPropImageUrl and assets.getPropImageUrl("prop_streetlight_08") or nil
    local propHash = assets.getPropHashId and assets.getPropHashId("prop_streetlight_08") or nil

    libRef.menus.RegisterContext({
        id = ASSET_VIEWER_ID,
        title = "Manifest Asset Viewer",
        menu = MENU_ID,
        options = {
            buildManifestAssetOption(libRef, {
                title = ("Blip %s"):format(police.id or 60),
                description = police.name or "radar_police_station",
                icon = "map-pin",
                image = police.image,
                metadata = {
                    { label = "Sprite", value = police.name or "N/A" },
                    { label = "Color", value = police.color and police.color.name or "N/A" },
                    { label = "URL", value = police.image or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = ("Blip %s"):format(mechanic.id or 72),
                description = mechanic.name or "radar_car_mod_shop",
                icon = "wrench",
                image = mechanic.image,
                metadata = {
                    { label = "Sprite", value = mechanic.name or "N/A" },
                    { label = "Color", value = mechanic.color and mechanic.color.name or "N/A" },
                    { label = "URL", value = mechanic.image or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = ("Blip %s"):format(hospital.id or 61),
                description = hospital.name or "radar_hospital",
                icon = "heart-pulse",
                image = hospital.image,
                metadata = {
                    { label = "Sprite", value = hospital.name or "N/A" },
                    { label = "Color", value = hospital.color and hospital.color.name or "N/A" },
                    { label = "URL", value = hospital.image or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Blip Color 2",
                description = ("%s | %s"):format(green.name or "Green", green.color or "#71cb71"),
                icon = "palette",
                iconColor = green.color or "#71cb71",
                metadata = {
                    { label = "Name", value = green.name or "Green" },
                    { label = "HEX", value = green.color or "#71cb71" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Blip Color 4",
                description = ("%s | %s"):format(blue.name or "Blue", blue.color or "#5db6e5"),
                icon = "palette",
                iconColor = blue.color or "#5db6e5",
                metadata = {
                    { label = "Name", value = blue.name or "Blue" },
                    { label = "HEX", value = blue.color or "#5db6e5" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Marker 1",
                description = "docs.fivem.net/markers/1.png",
                icon = "locate-fixed",
                image = markerUrl,
                metadata = {
                    { label = "URL", value = markerUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Checkpoint 4",
                description = "docs.fivem.net/checkpoints/4.png",
                icon = "circle-dot",
                image = checkpointUrl,
                metadata = {
                    { label = "URL", value = checkpointUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Ped a_m_m_business_01",
                description = "Modelo de ped comum",
                icon = "user",
                image = pedUrl,
                metadata = {
                    { label = "Model", value = "a_m_m_business_01" },
                    { label = "URL", value = pedUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Ped mp_m_freemode_01",
                description = "Modelo player masculino",
                icon = "user",
                image = playerPedUrl,
                metadata = {
                    { label = "Model", value = "mp_m_freemode_01" },
                    { label = "URL", value = playerPedUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Vehicle adder",
                description = "Modelo de veiculo",
                icon = "car",
                image = vehicleUrl,
                metadata = {
                    { label = "Model", value = "adder" },
                    { label = "URL", value = vehicleUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Vehicle police",
                description = "Modelo de veiculo policial",
                icon = "car",
                image = policeVehicleUrl,
                metadata = {
                    { label = "Model", value = "police" },
                    { label = "URL", value = policeVehicleUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Weapon pistol",
                description = "Modelo de arma",
                icon = "target",
                image = weaponUrl,
                metadata = {
                    { label = "Model", value = "weapon_pistol" },
                    { label = "URL", value = weaponUrl or "N/A" },
                }
            }),
            buildManifestAssetOption(libRef, {
                title = "Prop prop_streetlight_08",
                description = "Preview Rage MP ODB",
                icon = "box",
                image = propUrl,
                metadata = {
                    { label = "Model", value = "prop_streetlight_08" },
                    { label = "Hash", value = tostring(propHash or "N/A") },
                    { label = "URL", value = propUrl or "N/A" },
                }
            }),
        }
    })

    libRef.menus.ShowContext(ASSET_VIEWER_ID)
end

local function runManifestStreamingObjectsExample(libRef)
    if not libRef.fivem or not libRef.fivem.streaming or not libRef.fivem.objects then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo streaming/objects indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest Objects",
            description = "Modulo streaming ou objects indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        local model = "prop_toolchest_05"
        local loaded = libRef.fivem.streaming.requestModel(model, 1500)
        local coords = GetEntityCoords(PlayerPedId())
        local heading = GetEntityHeading(PlayerPedId())
        local objectPreview
        local pedPreview
        local vehiclePreview

        if libRef.fivem.streaming.createObject then
            objectPreview = libRef.fivem.streaming.createObject("Wizating_Dyno_Body2WheelPlatform", GetOffsetFromEntityInWorldCoords(PlayerPedId(), -1.5, 3.0, 0.0), {
                alpha = 255,
                collision = false,
                freeze = true,
                invincible = true,
                modelTimeout = 2000,
            })
        end

        if libRef.fivem.streaming.createPed then
            pedPreview = libRef.fivem.streaming.createPed("a_m_m_business_01", GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 3.0, 0.0), heading, {
                alpha = 255,
                collision = false,
                freeze = true,
                invincible = true,
                modelTimeout = 2000,
            })
        end

        if libRef.fivem.streaming.createVehicle then
            vehiclePreview = libRef.fivem.streaming.createVehicle("pounder", GetOffsetFromEntityInWorldCoords(PlayerPedId(), 2.5, 5.5, 0.0), heading, {
                alpha = 255,
                collision = false,
                freeze = true,
                invincible = true,
                modelTimeout = 2500,
            })
        end

        local nearObjects = libRef.fivem.objects.getByModelInRadius(model, coords, 15.0)
        local nearVehicles = libRef.fivem.objects.getVehiclesInRadius(coords, 30.0)
        local poolObjects = libRef.fivem.objects.getObjectsInRadiusUsingPool(coords, 30.0)
        local poolVehicles = libRef.fivem.objects.getVehiclesInRadiusUsingPool(coords, 30.0)
        local poolPeds = libRef.fivem.objects.getPedsInRadius(coords, 30.0)
        local poolNetObjects = libRef.fivem.objects.getNetworkedObjectsInRadius(coords, 30.0)
        local poolPickups = libRef.fivem.objects.getPickupsInRadius(coords, 30.0)

        libRef.fivem.streaming.releaseModel(model)

        SetTimeout(4500, function()
            if libRef and libRef.fivem and libRef.fivem.streaming and libRef.fivem.streaming.deleteEntity then
                libRef.fivem.streaming.deleteEntity(objectPreview)
                libRef.fivem.streaming.deleteEntity(pedPreview)
                libRef.fivem.streaming.deleteEntity(vehiclePreview)
            end
        end)

        bridgeDebug(libRef, loaded and "success" or "warn", ("[pr_scriptTest:manifest] Streaming model=%s loaded=%s previewObject=%s previewPed=%s previewVehicle=%s noPoolObjects=%s noPoolVehicles=%s poolObjects=%s poolVehicles=%s poolPeds=%s poolNetObjects=%s poolPickups=%s"):format(
            model,
            tostring(loaded),
            tostring(objectPreview or "N/A"),
            tostring(pedPreview or "N/A"),
            tostring(vehiclePreview or "N/A"),
            #nearObjects,
            #nearVehicles,
            #poolObjects,
            #poolVehicles,
            #poolPeds,
            #poolNetObjects,
            #poolPickups
        ))

        libRef.notifications.Notify({
            title = "Manifest Objects",
            description = ("Model: %s | NoPool O/V: %s/%s | Pool P/O/V/N/P: %s/%s/%s/%s/%s"):format(loaded and "OK" or "FAIL", #nearObjects, #nearVehicles, #poolPeds, #poolObjects, #poolVehicles, #poolNetObjects, #poolPickups),
            type = loaded and "success" or "error"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestStreamingInteractionExample(libRef)
    if not libRef.fivem or not libRef.fivem.streaming or not libRef.fivem.streaming.playInteraction then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] playInteraction indisponivel no streaming.")
        libRef.notifications.Notify({
            title = "Manifest Interaction",
            description = "Funcao playInteraction indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        local streaming = libRef.fivem.streaming
        local ped = PlayerPedId()
        local heading = GetEntityHeading(ped)
        local vehiclePreview
        local pedPreview
        local objectPreview
        local results = {}
        local allOk = true

        libRef.notifications.Notify({
            title = "Manifest Interaction",
            description = "Criando entidades de teste...",
            type = "inform"
        })

        vehiclePreview = streaming.createVehicle("sultan", GetOffsetFromEntityInWorldCoords(ped, 2.2, 5.0, 0.0), heading, {
            freeze = true,
            invincible = true,
            collision = true,
            placeProperly = true,
            modelTimeout = 2500,
        })

        pedPreview = streaming.createPed("a_m_m_business_01", GetOffsetFromEntityInWorldCoords(ped, -1.2, 3.2, 0.0), heading + 180.0, {
            freeze = true,
            invincible = true,
            blockingEvents = true,
            placeProperly = true,
            modelTimeout = 2500,
        })

        objectPreview = streaming.createObject("prop_toolchest_05", GetOffsetFromEntityInWorldCoords(ped, 1.4, 2.7, 0.0), {
            freeze = true,
            collision = true,
            placeProperly = true,
            modelTimeout = 2500,
        })

        Wait(500)

        if vehiclePreview then
            local ok, result = streaming.playInteraction({
                target = vehiclePreview,
                type = "vehicle",
                anim = {
                    dict = "mini@repair",
                    clip = "fixing_a_ped",
                    duration = 3500,
                    flags = 1,
                },
                position = {
                    anchor = "hood",
                    distance = 0.0,
                    moveTo = true,
                    ground = true,
                    arriveDistance = 0.0,
                    maxDistance = 2.0,
                    timeout = 5000,
                },
                vehicleOptions = {
                    door = 4,
                    openDoor = true,
                    closeDoor = true,
                    waitAfterOpen = 500,
                },
            })

            results[#results + 1] = ("vehicle=%s"):format(ok and "OK" or tostring(result))
            if not ok then allOk = false end
            Wait(500)
        else
            results[#results + 1] = "vehicle=spawn_fail"
            allOk = false
        end

        if pedPreview then
            local ok, result = streaming.playInteraction({
                target = pedPreview,
                type = "ped",
                anim = {
                    dict = "amb@world_human_clipboard@male@idle_a",
                    clip = "idle_c",
                    duration = 2500,
                    flags = 49,
                },
                position = {
                    distance = 1.0,
                    moveTo = true,
                    faceTarget = true,
                    ground = true,
                    arriveDistance = 0.85,
                    maxDistance = 1.75,
                    timeout = 3500,
                },
            })

            results[#results + 1] = ("ped=%s"):format(ok and "OK" or tostring(result))
            if not ok then allOk = false end
            Wait(500)
        else
            results[#results + 1] = "ped=spawn_fail"
            allOk = false
        end

        if objectPreview then
            local ok, result = streaming.playInteraction({
                target = objectPreview,
                type = "object",
                anim = {
                    dict = "missheistdockssetup1clipboard@base",
                    clip = "base",
                    duration = 2500,
                    flags = 49,
                },
                position = {
                    offset = vector3(0.0, -0.85, 0.0),
                    moveTo = true,
                    faceTarget = true,
                    timeout = 3500,
                },
            })

            results[#results + 1] = ("object=%s"):format(ok and "OK" or tostring(result))
            if not ok then allOk = false end
        else
            results[#results + 1] = "object=spawn_fail"
            allOk = false
        end

        if streaming.deleteEntity then
            streaming.deleteEntity(vehiclePreview)
            streaming.deleteEntity(pedPreview)
            streaming.deleteEntity(objectPreview)
        end

        local message = table.concat(results, " | ")
        bridgeDebug(libRef, allOk and "success" or "warn", ("[pr_scriptTest:manifest] Streaming Interaction: %s"):format(message))
        libRef.notifications.Notify({
            title = "Manifest Interaction",
            description = message,
            type = allOk and "success" or "error"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestStreamingInteractionSingleExample(libRef, kind)
    if not libRef.fivem or not libRef.fivem.streaming or not libRef.fivem.streaming.playInteraction then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] playInteraction indisponivel no streaming.")
        libRef.notifications.Notify({
            title = "Manifest Interaction",
            description = "Funcao playInteraction indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        local streaming = libRef.fivem.streaming
        local ped = PlayerPedId()
        local heading = GetEntityHeading(ped)
        local target
        local data
        local label

        if kind == "vehicle" then
            label = "Vehicle"
            target = streaming.createVehicle("sultan", GetOffsetFromEntityInWorldCoords(ped, 2.2, 5.0, 0.0), heading, {
                freeze = true,
                invincible = true,
                collision = true,
                placeProperly = true,
                modelTimeout = 2500,
            })

            data = {
                target = target,
                type = "vehicle",
                anim = {
                    dict = "mini@repair",
                    clip = "fixing_a_ped",
                    duration = 5500,
                    flags = 1,
                },
                position = {
                    anchor = "hood",
                    distance = 0.85,
                    moveTo = true,
                    ground = true,
                    arriveDistance = 0.85,
                    maxDistance = 2.0,
                    timeout = 5500,
                },
                vehicleOptions = {
                    door = 4,
                    openDoor = true,
                    closeDoor = true,
                    waitAfterOpen = 800,
                },
            }
        elseif kind == "ped" then
            label = "Ped"
            target = streaming.createPed("a_m_m_business_01", GetOffsetFromEntityInWorldCoords(ped, -1.2, 3.2, 0.0), heading + 180.0, {
                freeze = true,
                invincible = true,
                blockingEvents = true,
                placeProperly = true,
                modelTimeout = 2500,
            })

            data = {
                target = target,
                type = "ped",
                anim = {
                    dict = "amb@world_human_clipboard@male@idle_a",
                    clip = "idle_c",
                    duration = 3000,
                    flags = 49,
                },
                position = {
                    distance = 1.0,
                    moveTo = true,
                    faceTarget = true,
                    ground = true,
                    arriveDistance = 0.85,
                    maxDistance = 1.75,
                    timeout = 4000,
                },
            }
        else
            label = "Object"
            target = streaming.createObject("prop_toolchest_05", GetOffsetFromEntityInWorldCoords(ped, 1.4, 2.7, 0.0), {
                freeze = true,
                collision = true,
                placeProperly = true,
                modelTimeout = 2500,
            })

            data = {
                target = target,
                type = "object",
                anim = {
                    dict = "missheistdockssetup1clipboard@base",
                    clip = "base",
                    duration = 2500,
                    flags = 49,
                },
                position = {
                    offset = vector3(0.0, -0.85, 0.0),
                    moveTo = true,
                    faceTarget = true,
                    ground = true,
                    arriveDistance = 0.75,
                    maxDistance = 1.5,
                    timeout = 3500,
                },
            }
        end

        if not target then
            libRef.notifications.Notify({
                title = ("Manifest %s"):format(label),
                description = "Falha ao criar entidade de teste.",
                type = "error"
            })
            returnToManifestMenu(libRef)
            return
        end

        Wait(500)

        local ok, result = streaming.playInteraction(data)
        local message = ok and ("OK duration=%sms"):format(data.anim.duration) or tostring(result)

        if streaming.deleteEntity then
            streaming.deleteEntity(target)
        end

        bridgeDebug(libRef, ok and "success" or "warn", ("[pr_scriptTest:manifest] Streaming Interaction %s: %s"):format(label, message))
        libRef.notifications.Notify({
            title = ("Manifest %s"):format(label),
            description = message,
            type = ok and "success" or "error"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestStreamingSimpleAnimExample(libRef)
    if not libRef.fivem or not libRef.fivem.streaming or not libRef.fivem.streaming.playAnim then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] playAnim indisponivel no streaming.")
        libRef.notifications.Notify({
            title = "Manifest Simple Anim",
            description = "Funcao playAnim indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        local duration = 3000
        local ok, result = libRef.fivem.streaming.playAnim({
            anim = {
                dict = "amb@world_human_clipboard@male@idle_a",
                clip = "idle_c",
                duration = duration,
                flags = 49,
                clearTasks = true,
            },
        })

        local message = ok and ("TaskPlayAnim OK duration=%sms"):format(duration) or tostring(result)
        bridgeDebug(libRef, ok and "success" or "warn", ("[pr_scriptTest:manifest] Simple Anim: %s"):format(message))
        libRef.notifications.Notify({
            title = "Manifest Simple Anim",
            description = message,
            type = ok and "success" or "error"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestCallbackTuningExample(libRef)
    if not libRef.callback or not libRef.callback.await then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Callback bridge indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest Callback",
            description = "Modulo pr_lib.callback indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        local data, err = libRef.callback.await("pr_scriptTest:manifest:callbackSummary", 5000, {
            action = "callback_tuning",
            command = "prtestmanifest",
        })

        local vehicle = getCurrentVehicle()
        local tuningOk = false

        if vehicle and libRef.fivem and libRef.fivem.tuning then
            local snapshot = libRef.fivem.tuning.snapshot(vehicle)
            tuningOk = snapshot and libRef.fivem.tuning.restore(vehicle, snapshot, false) == true
        end

        bridgeDebug(libRef, data and "success" or "error", ("[pr_scriptTest:manifest] Callback result player=%s err=%s tuning=%s"):format(
            data and data.player or "N/A",
            err or "N/A",
            tostring(tuningOk)
        ))

        libRef.notifications.Notify({
            title = "Manifest Callback",
            description = data and ("Server: %s | Tuning: %s"):format(data.player or "Player", tuningOk and "OK" or "sem veiculo") or ("Falha: %s"):format(err or "N/A"),
            type = data and "success" or "error"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestInstructionalButtonsExample(libRef, clickable)
    if not libRef.fivem or not libRef.fivem.instructionalButtons then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo instructionalButtons indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest Buttons",
            description = "Modulo pr_lib.fivem.instructionalButtons indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        local pressed, button, controlId

        if clickable then
            pressed, button, controlId = libRef.fivem.instructionalButtons.showClickable("Select", "~INPUT_FRONTEND_ACCEPT~", 201, {
                duration = 5000,
                disableMouseControls = true,
            })
        else
            pressed, button, controlId = libRef.fivem.instructionalButtons.showSimple("Select", "~INPUT_FRONTEND_ACCEPT~", {
                duration = 5000,
                controlId = 201,
            })
        end

        bridgeDebug(libRef, pressed and "success" or "info", ("[pr_scriptTest:manifest] Instructional Buttons %s finalizado. pressed=%s label=%s control=%s"):format(
            clickable and "clickable" or "simple",
            tostring(pressed),
            button and (button.label or button.text) or "N/A",
            controlId or "N/A"
        ))

        libRef.notifications.Notify({
            title = "Manifest Buttons",
            description = pressed and ("Controle pressionado: %s"):format(controlId or "N/A") or "Preview finalizado sem input.",
            type = pressed and "success" or "inform"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestDrawTextExample(libRef)
    if not libRef.fivem or not libRef.fivem.drawtext or not libRef.fivem.drawtext.drawText2d or not libRef.fivem.drawtext.drawText3d then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo drawtext indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest DrawText",
            description = "Modulo pr_lib.fivem.drawtext indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Exibindo DrawText via pr_lib.fivem.drawtext.")

    CreateThread(function()
        local expires = GetGameTimer() + 3500

        while GetGameTimer() < expires do
            local ped = PlayerPedId()
            local coords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 1.8, 0.6)

            libRef.fivem.drawtext.drawText2d({
                text = "Manifest drawText2d nativo",
                coords = vec2(0.06, 0.12),
                scale = 0.42,
                font = 4,
                color = vec4(255, 255, 255, 255),
                width = 0.0,
                height = 0.0,
                align = "left",
                wrapLeft = 0.05,
                wrapRight = 0.95,
                enableDropShadow = true,
                enableOutline = true,
            })

            libRef.fivem.drawtext.drawText3d({
                text = "drawText3d",
                coords = coords,
                scale = vec2(0.35, 0.35),
                font = 4,
                color = vec4(255, 255, 255, 255),
                align = "left",
                enableDropShadow = true,
                enableOutline = true,
            })

            Wait(0)
        end

        libRef.notifications.Notify({
            title = "Manifest DrawText",
            description = "DrawText exibido e removido com sucesso.",
            type = "success"
        })
        returnToManifestMenu(libRef)
    end)
end

local function runManifestDevLaserExample(libRef)
    if not libRef.fivem or not libRef.fivem.devlaser or not libRef.fivem.devlaser.toggle then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo devlaser indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest DevLaser",
            description = "Modulo pr_lib.fivem.devlaser indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local starting = not libRef.fivem.devlaser.isActive()

    libRef.fivem.devlaser.toggle({
        distance = 1000.0,
        flags = -1,
        debugRaycast = true,
        debugRaycastInterval = 1000,
        onCopy = function(action, value, data)
            bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] DevLaser copy action=%s value=%s entity=%s netId=%s model=%s"):format(
                action or "N/A",
                value or "N/A",
                data and data.entity or "N/A",
                data and data.netId or "N/A",
                data and data.modelHash or "N/A"
            ))
        end,
        onStop = function()
            libRef.notifications.Notify({
                title = "Manifest DevLaser",
                description = "DevLaser finalizado.",
                type = "inform"
            })
            returnToManifestMenu(libRef)
        end,
    })

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] DevLaser %s. Mire em objeto, ped ou veiculo."):format(starting and "iniciado" or "parado"))
    libRef.notifications.Notify({
        title = "Manifest DevLaser",
        description = starting and "Laser iniciado. BACKSPACE finaliza." or "Laser parado.",
        type = starting and "inform" or "success"
    })
end

local function getManifestDevTools(libRef)
    if not libRef or not libRef.fivem then return nil end
    return libRef.fivem.devtools or libRef.fivem.devTools or libRef.devtools or libRef.devTools
end

local function finishManifestDevToolsExample(libRef, label, result)
    local hasResult = result ~= nil
    bridgeDebug(libRef, hasResult and "success" or "info", ("[pr_scriptTest:manifest] %s finalizado result=%s"):format(label, encodeManifestForDebug(result or {})))
    libRef.notifications.Notify({
        title = label,
        description = hasResult and "Resultado enviado ao F8 via pr_lib.debug." or "Ferramenta cancelada.",
        type = hasResult and "success" or "inform"
    })
    returnToManifestMenu(libRef)
end

local function runManifestDevToolsPlacementExample(libRef, kind)
    local devtools = getManifestDevTools(libRef)
    if not devtools then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulo devtools indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest DevTools",
            description = "Modulo pr_lib.fivem.devtools indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local setups = {
        vehicle = { method = "placeVehicle", model = "pounder", maxSlots = 0, title = "Manifest DevTools Vehicle" },
        ped = { method = "placePed", model = "a_m_m_business_01", maxSlots = 0, title = "Manifest DevTools Ped" },
        object = { method = "placeObject", model = "Wizating_Dyno_Body2WheelPlatform", maxSlots = 0, title = "Manifest DevTools Object" },
    }
    local setup = setups[kind]

    if not setup or type(devtools[setup.method]) ~= "function" then
        bridgeDebug(libRef, "error", ("[pr_scriptTest:manifest] Metodo devtools ausente para %s."):format(tostring(kind)))
        libRef.notifications.Notify({
            title = "Manifest DevTools",
            description = "Metodo de placement indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Iniciando %s model=%s maxSlots=%s"):format(setup.title, setup.model, setup.maxSlots))
    libRef.notifications.Notify({
        title = setup.title,
        description = "LMB posiciona, setas cima/baixo ajustam altura, G encosta no chao, ENTER salva.",
        type = "inform"
    })

    local callbackCalled = false
    local started = devtools[setup.method](setup.model, setup.maxSlots, function(result)
        callbackCalled = true
        finishManifestDevToolsExample(libRef, setup.title, result)
    end, {
        freezePlayer = true,
        moveSpeed = 0.6,
    })

    if not started and not callbackCalled then
        bridgeDebug(libRef, "error", ("[pr_scriptTest:manifest] Falha ao iniciar %s."):format(setup.title))
        libRef.notifications.Notify({
            title = setup.title,
            description = "Nao foi possivel iniciar a ferramenta.",
            type = "error"
        })
        returnToManifestMenu(libRef)
    end
end

local function runManifestDevToolsPolyzoneExample(libRef)
    local devtools = getManifestDevTools(libRef)
    if not devtools or type(devtools.drawPolyzone3D or devtools.createPolyzone) ~= "function" then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] DevTools polyzone indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest DevTools Polyzone",
            description = "Modulo de polyzone indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local drawPolyzone = devtools.drawPolyzone3D or devtools.createPolyzone
    bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Iniciando DevTools Polyzone.")
    libRef.notifications.Notify({
        title = "Manifest DevTools Polyzone",
        description = "LMB adiciona ponto, RMB desfaz, ENTER salva, BACKSPACE cancela.",
        type = "inform"
    })

    local callbackCalled = false
    local started = drawPolyzone({
        freezePlayer = true,
        minPoints = 3,
        wallHeight = 2.5,
        moveSpeed = 0.6,
    }, function(points)
        callbackCalled = true
        finishManifestDevToolsExample(libRef, "Manifest DevTools Polyzone", points)
    end)

    if not started and not callbackCalled then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Falha ao iniciar DevTools Polyzone.")
        libRef.notifications.Notify({
            title = "Manifest DevTools Polyzone",
            description = "Nao foi possivel iniciar a ferramenta.",
            type = "error"
        })
        returnToManifestMenu(libRef)
    end
end

local function runManifestDevToolsSphereZoneExample(libRef)
    local devtools = getManifestDevTools(libRef)
    if not devtools or type(devtools.drawSphereZone3D or devtools.createSphereZone) ~= "function" then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] DevTools sphere zone indisponivel.")
        libRef.notifications.Notify({
            title = "Manifest DevTools Sphere",
            description = "Modulo de sphere zone indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    local drawSphere = devtools.drawSphereZone3D or devtools.createSphereZone
    bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Iniciando DevTools Sphere Zone.")
    libRef.notifications.Notify({
        title = "Manifest DevTools Sphere",
        description = "LMB fixa centro, RMB move centro, scroll ajusta raio, ENTER salva.",
        type = "inform"
    })

    local callbackCalled = false
    local started = drawSphere({
        freezePlayer = true,
        radius = 2.0,
        radiusStep = 0.25,
        moveSpeed = 0.6,
    }, function(result)
        callbackCalled = true
        finishManifestDevToolsExample(libRef, "Manifest DevTools Sphere", result)
    end)

    if not started and not callbackCalled then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Falha ao iniciar DevTools Sphere Zone.")
        libRef.notifications.Notify({
            title = "Manifest DevTools Sphere",
            description = "Nao foi possivel iniciar a ferramenta.",
            type = "error"
        })
        returnToManifestMenu(libRef)
    end
end

local manifestGizmoTestActive = false

local function cleanupManifestGizmoTest(libRef, object)
    if libRef and libRef.fivem then
        if libRef.fivem.gizmo and libRef.fivem.gizmo.stop then
            libRef.fivem.gizmo.stop()
        end

        if libRef.fivem.drawtext and libRef.fivem.drawtext.hide then
            libRef.fivem.drawtext.hide()
        end
    end

    if object and DoesEntityExist(object) then
        DeleteObject(object)
    end

    manifestGizmoTestActive = false
end

local function runManifestGizmoEditorExample(libRef)
    if manifestGizmoTestActive then
        libRef.notifications.Notify({
            title = "Manifest Gizmo",
            description = "Teste de gizmo ja esta aberto.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    if not libRef.fivem
        or not libRef.fivem.gizmo
        or not libRef.fivem.editorCamera
        or not libRef.fivem.streaming
    then
        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] Modulos gizmo/editorCamera/streaming indisponiveis.")
        libRef.notifications.Notify({
            title = "Manifest Gizmo",
            description = "Modulo de gizmo/editorCamera indisponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        manifestGizmoTestActive = true

        local model = "prop_toolchest_05"
        local loaded, modelHash = libRef.fivem.streaming.requestModel(model, 3000)
        if not loaded then
            manifestGizmoTestActive = false
            libRef.notifications.Notify({
                title = "Manifest Gizmo",
                description = "Nao foi possivel carregar o objeto de teste.",
                type = "error"
            })
            returnToManifestMenu(libRef)
            return
        end

        local ped = PlayerPedId()
        local spawnCoords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 2.0, 0.0)
        local object = CreateObjectNoOffset(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, true, true, false)
        libRef.fivem.streaming.releaseModel(modelHash)

        if not object or object == 0 then
            manifestGizmoTestActive = false
            libRef.notifications.Notify({
                title = "Manifest Gizmo",
                description = "Falha ao criar objeto de teste.",
                type = "error"
            })
            returnToManifestMenu(libRef)
            return
        end

        SetEntityHeading(object, GetEntityHeading(ped))
        SetEntityAsMissionEntity(object, true, true)
        SetEntityCollision(object, false, false)
        FreezeEntityPosition(object, true)

        local session = libRef.fivem.gizmo.start(object, function()
            return true
        end, vector3(0.0, 0.0, 0.0), {
            title = "Manifest Gizmo Test",
            showPreview = true,
            previewTitle = "Manifest Gizmo Test",
            handlePrecisionToggle = true,
            allowFreeCameraToggle = true,
            restoreOnCancel = true,
            onPrecisionModeChange = function(enabled)
                bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Gizmo precisionMode=%s"):format(tostring(enabled)))
            end,
            onFinish = function(result)
                local confirmed = result and result.confirmed == true
                local coords = result and result.coords or GetEntityCoords(object)
                local rotation = result and result.rotation or GetEntityRotation(object, 2)
                bridgeDebug(libRef, confirmed and "success" or "info", ("[pr_scriptTest:manifest] Gizmo finalizado. confirm=%s reason=%s coords=%.3f %.3f %.3f rot=%.2f %.2f %.2f"):format(
                    tostring(confirmed), tostring(result and result.reason),
                    coords.x, coords.y, coords.z,
                    rotation.x, rotation.y, rotation.z
                ))

                cleanupManifestGizmoTest(libRef, object)
                libRef.notifications.Notify({
                    title = "Manifest Gizmo",
                    description = confirmed and "Editor confirmado." or "Editor cancelado e transform restaurado.",
                    type = confirmed and "success" or "inform"
                })
                returnToManifestMenu(libRef)
            end,
        })

        if not session then
            cleanupManifestGizmoTest(libRef, object)
            libRef.notifications.Notify({ title = "Manifest Gizmo", description = "Falha ao iniciar sessão modal.", type = "error" })
            returnToManifestMenu(libRef)
            return
        end

        bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Gizmo modal iniciado; controles pertencem ao pr_bridge.")
        libRef.notifications.Notify({
            title = "Manifest Gizmo",
            description = "ENTER confirma, BACKSPACE cancela, TAB alterna precisão.",
            type = "inform"
        })
    end)
end

local function runManifestGizmoModalExample(libRef)
    if manifestGizmoTestActive then
        libRef.notifications.Notify({
            title = "Manifest Gizmo Modal",
            description = "Outro teste de gizmo ja esta aberto.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    if not libRef.fivem or not libRef.fivem.gizmo or not libRef.fivem.gizmo.await or not libRef.fivem.streaming then
        libRef.notifications.Notify({
            title = "Manifest Gizmo Modal",
            description = "A nova API gizmo.await nao esta disponivel.",
            type = "error"
        })
        returnToManifestMenu(libRef)
        return
    end

    CreateThread(function()
        manifestGizmoTestActive = true

        local loaded, modelHash = libRef.fivem.streaming.requestModel("prop_toolchest_05", 3000)
        if not loaded then
            manifestGizmoTestActive = false
            libRef.notifications.Notify({ title = "Manifest Gizmo Modal", description = "Falha ao carregar o prop.", type = "error" })
            returnToManifestMenu(libRef)
            return
        end

        local ped = PlayerPedId()
        local spawnCoords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 2.0, 0.0)
        local object = CreateObjectNoOffset(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, true, true, false)
        libRef.fivem.streaming.releaseModel(modelHash)

        if not object or object == 0 then
            manifestGizmoTestActive = false
            libRef.notifications.Notify({ title = "Manifest Gizmo Modal", description = "Falha ao criar o prop.", type = "error" })
            returnToManifestMenu(libRef)
            return
        end

        SetEntityHeading(object, GetEntityHeading(ped))
        SetEntityAsMissionEntity(object, true, true)
        SetEntityCollision(object, false, false)
        FreezeEntityPosition(object, true)

        bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Iniciando nova API gizmo.await.")
        local confirmedResult, finalResult = libRef.fivem.gizmo.await(object, {
            title = "Manifest Gizmo Modal (nova API)",
            offset = vector3(0.0, 0.0, 0.0),
            precisionMode = false,
            precisionSpeed = 1.0,
            allowFreeCameraToggle = true,
            restoreOnCancel = true,
            ui = true,
            onUpdate = function()
                return true
            end,
        })

        local result = confirmedResult or finalResult or { confirmed = false, reason = "sem_resultado" }
        local coords = result.coords or GetEntityCoords(object)
        local rotation = result.rotation or GetEntityRotation(object, 2)
        bridgeDebug(libRef, result.confirmed and "success" or "info", ("[pr_scriptTest:manifest] Nova API finalizada. confirm=%s reason=%s coords=%.3f %.3f %.3f rot=%.2f %.2f %.2f"):format(
            tostring(result.confirmed), tostring(result.reason),
            coords.x, coords.y, coords.z,
            rotation.x, rotation.y, rotation.z
        ))

        cleanupManifestGizmoTest(libRef, object)
        libRef.notifications.Notify({
            title = "Manifest Gizmo Modal",
            description = result.confirmed and "Nova API confirmou e retornou o transform." or "Nova API cancelou e restaurou o transform.",
            type = result.confirmed and "success" or "inform"
        })
        returnToManifestMenu(libRef)
    end)
end
CreateThread(function()
    Wait(1000)
    printManifestState("startup")
end)

openManifestMenu = function(libRef)
    if not libRef then return end

    bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Abrindo menu principal /prtestmanifest.")

    local player = libRef.cache.GetPlayer(1000) or {}
    local job = libRef.framework.GetJobInfo and libRef.framework.GetJobInfo() or {}
    local cash = libRef.framework.GetMoney and libRef.framework.GetMoney("cash") or 0
    local hunger = libRef.cache.GetMetadata("hunger", 1000)

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Dados carregados. player=%s cash=%s hunger=%s job=%s"):format(
        player.fullName or "Player",
        cash or 0,
        hunger or "N/A",
        job.jobLabel or job.jobName or "N/A"
    ))

    libRef.menus.RegisterContext({
        id = MENU_ID,
        title = "Manifest Only Test",
        options = {
            {
                title = player.fullName or "Player",
                description = ("Cash: %s | Hunger: %s"):format(cash or 0, hunger or "N/A"),
                icon = "user"
            },
            {
                title = job.jobLabel or job.jobName or "Job",
                description = ("Grade: %s | Grade name: %s"):format(job.grade or "N/A", job.gradeName or "N/A"),
                icon = "briefcase"
            },
            {
                title = "Notify via manifest lib",
                description = "Usa somente pr_lib vindo do fxmanifest.",
                icon = "bell",
                onSelect = function()
                    bridgeDebug(libRef, "success", "[pr_scriptTest:manifest] Opcao Notify executada.")
                    libRef.notifications.Notify({
                        title = "Manifest",
                        description = "pr_lib veio do @pr_bridge/init.lua",
                        type = "success"
                    })
                    returnToManifestMenu(libRef)
                end
            },
            {
                title = "Server manifest check",
                description = "Dispara evento para o segundo server.lua.",
                icon = "server",
                onSelect = function()
                    bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Solicitando server manifest check.")
                    TriggerServerEvent("pr_scriptTest:manifest:serverCheck")
                end
            },
            {
                title = "Database manifest check",
                description = "Consulta o banco usando pr_lib.db pelo manifest.",
                icon = "database",
                onSelect = function()
                    bridgeDebug(libRef, "info", "[pr_scriptTest:manifest] Solicitando DB manifest check.")
                    TriggerServerEvent("pr_scriptTest:manifest:dbCheck")
                end
            },
            {
                title = "Vehicle properties manifest",
                description = "Le e reaplica props via pr_lib.fivem.",
                icon = "car",
                onSelect = function()
                    runManifestVehiclePropertiesExample(libRef)
                end
            },
            {
                title = "Net cache manifest",
                description = "Testa netId, cache e metadata statebag pequena.",
                icon = "network-wired",
                onSelect = function()
                    runManifestNetCacheExample(libRef)
                end
            },
            {
                title = "Asset viewer manifest",
                description = "Visualiza exemplos de blips, cores, markers, peds e veiculos.",
                icon = "map-location-dot",
                onSelect = function()
                    openManifestAssetViewerMenu(libRef)
                end
            },
            {
                title = "Streaming objects manifest",
                description = "Carrega model e busca objetos/veiculos sem pool global.",
                icon = "cube",
                onSelect = function()
                    runManifestStreamingObjectsExample(libRef)
                end
            },
            {
                title = "Streaming interaction manifest",
                description = "Testa interacao animada com veiculo, ped e objeto.",
                icon = "person-digging",
                onSelect = function()
                    runManifestStreamingInteractionExample(libRef)
                end
            },
            {
                title = "Interaction vehicle manifest",
                description = "Testa apenas veiculo: capo, porta e animacao de reparo.",
                icon = "car",
                onSelect = function()
                    runManifestStreamingInteractionSingleExample(libRef, "vehicle")
                end
            },
            {
                title = "Interaction ped manifest",
                description = "Testa apenas ped: distancia, heading e animacao.",
                icon = "user-round",
                onSelect = function()
                    runManifestStreamingInteractionSingleExample(libRef, "ped")
                end
            },
            {
                title = "Interaction object manifest",
                description = "Testa apenas objeto: offset, heading e animacao.",
                icon = "package",
                onSelect = function()
                    runManifestStreamingInteractionSingleExample(libRef, "object")
                end
            },
            {
                title = "Simple anim manifest",
                description = "Testa TaskPlayAnim simples com requestAnimDict.",
                icon = "person-walking",
                onSelect = function()
                    runManifestStreamingSimpleAnimExample(libRef)
                end
            },
            {
                title = "Callback tuning manifest",
                description = "Testa callback await e snapshot/restore de tuning.",
                icon = "sliders",
                onSelect = function()
                    runManifestCallbackTuningExample(libRef)
                end
            },
            {
                title = "Buttons simple manifest",
                description = "Mostra instructional buttons sem clique de mouse.",
                icon = "keyboard",
                onSelect = function()
                    runManifestInstructionalButtonsExample(libRef, false)
                end
            },
            {
                title = "Buttons clickable manifest",
                description = "Mostra instructional buttons com clique de mouse.",
                icon = "mouse-pointer-click",
                onSelect = function()
                    runManifestInstructionalButtonsExample(libRef, true)
                end
            },
            {
                title = "DrawText manifest",
                description = "Mostra wrapper de DrawText baseado no qbx_core.",
                icon = "message-square",
                onSelect = function()
                    runManifestDrawTextExample(libRef)
                end
            },
            {
                title = "DevLaser manifest",
                description = "Inspeciona entities com laser, drawText3d, buttons e gizmo.",
                icon = "scan-line",
                onSelect = function()
                    runManifestDevLaserExample(libRef)
                end
            },
            {
                title = "DevTools vehicle manifest",
                description = "Cria posicionamentos de veiculos com freecam do bridge.",
                icon = "truck",
                onSelect = function()
                    runManifestDevToolsPlacementExample(libRef, "vehicle")
                end
            },
            {
                title = "DevTools ped manifest",
                description = "Cria posicionamento de ped/npc com preview fantasma.",
                icon = "user-round-plus",
                onSelect = function()
                    runManifestDevToolsPlacementExample(libRef, "ped")
                end
            },
            {
                title = "DevTools object manifest",
                description = "Cria posicionamento de props/entities com preview fantasma.",
                icon = "package-plus",
                onSelect = function()
                    runManifestDevToolsPlacementExample(libRef, "object")
                end
            },
            {
                title = "DevTools polyzone manifest",
                description = "Desenha uma polyzone 3D e envia pontos no F8.",
                icon = "pentagon",
                onSelect = function()
                    runManifestDevToolsPolyzoneExample(libRef)
                end
            },
            {
                title = "DevTools sphere manifest",
                description = "Cria uma sphere zone com centro e raio visual.",
                icon = "circle-dot",
                onSelect = function()
                    runManifestDevToolsSphereZoneExample(libRef)
                end
            },
            {
                title = "Gizmo editor manifest (API start)",
                description = "Mesmo motor visual: testa compatibilidade da API gizmo.start com callback.",
                icon = "move-3d",
                onSelect = function()
                    runManifestGizmoEditorExample(libRef)
                end
            },
            {
                title = "Gizmo modal manifest (nova API)",
                description = "Mesmo motor visual: testa a API modal gizmo.await, retorno, confirmacao e cancelamento.",
                icon = "scan",
                onSelect = function()
                    runManifestGizmoModalExample(libRef)
                end
            }
        }
    })

    libRef.menus.ShowContext(MENU_ID)
end

local function openPrTestManifestCommand()
    local libRef, source = printManifestState("command")

    if not libRef then
        if source == "export-contaminated" then
            bridgeDebug(libRef, "warn", "[pr_scriptTest:manifest] Teste contaminado: /prtest usou exports antes. Reinicie pr_scriptTest e teste /prtestmanifest primeiro.")
            return
        end

        bridgeDebug(libRef, "error", "[pr_scriptTest:manifest] @pr_bridge/init.lua nao publicou pr_lib neste ambiente. Este comando nao usa exports por escolha.")
        return
    end

    openManifestMenu(libRef)
end

local manifestLib = getManifestLib()
if manifestLib and manifestLib.addCommand then
    manifestLib.addCommand("prtestmanifest", {
        help = "Abre o menu manifest do pr_scriptTest",
    }, function()
        openPrTestManifestCommand()
    end)
else
    bridgeDebug(manifestLib, "warn", "[pr_scriptTest:manifest] pr_lib.addCommand indisponivel para registrar /prtestmanifest.")
end

RegisterNetEvent("pr_scriptTest:manifest:openMenu", function()
    openPrTestManifestCommand()
end)

RegisterNetEvent("pr_scriptTest:manifest:serverResult", function(message)
    local libRef = getManifestLib()

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] Resultado server: %s"):format(message or "N/A"))

    if libRef and libRef.notifications and libRef.notifications.Notify then
        libRef.notifications.Notify({
            title = "Manifest Server",
            description = message,
            type = "inform"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] server result: %s"):format(message))
end)

RegisterNetEvent("pr_scriptTest:manifest:dbResult", function(data)
    local libRef = getManifestLib()
    data = data or {}

    bridgeDebug(libRef, data.type == "error" and "error" or "info", ("[pr_scriptTest:manifest] Resultado DB: %s"):format(data.message or "N/A"))

    if libRef and libRef.notifications and libRef.notifications.Notify then
        libRef.notifications.Notify({
            title = data.title or "Manifest Database",
            description = data.message or "Resposta recebida.",
            type = data.type or "inform"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] db result: %s"):format(data.message or "N/A"))
end)

RegisterNetEvent("pr_scriptTest:manifest:vehiclePropertiesResult", function(data)
    local libRef = getManifestLib()
    data = data or {}

    bridgeDebug(libRef, data.type == "error" and "error" or "info", ("[pr_scriptTest:manifest] Resultado Vehicle Properties: %s"):format(data.message or "N/A"))

    if libRef and libRef.notifications and libRef.notifications.Notify then
        libRef.notifications.Notify({
            title = data.title or "Manifest Vehicle",
            description = data.message or "Resposta recebida.",
            type = data.type or "inform"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] vehicle result: %s"):format(data.message or "N/A"))
end)

RegisterNetEvent("pr_scriptTest:manifest:netCacheResult", function(data)
    local libRef = getManifestLib()
    data = data or {}

    bridgeDebug(libRef, data.type == "error" and "error" or "info", ("[pr_scriptTest:manifest] Resultado Net/Cache/State: %s"):format(data.message or "N/A"))

    if libRef and libRef.notifications and libRef.notifications.Notify then
        libRef.notifications.Notify({
            title = data.title or "Manifest Net / Cache",
            description = data.message or "Resposta recebida.",
            type = data.type or "inform"
        })
        returnToManifestMenu(libRef)
        return
    end

    bridgeDebug(libRef, "info", ("[pr_scriptTest:manifest] net/cache result: %s"):format(data.message or "N/A"))
end)
