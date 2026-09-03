local MENU_ID = "pr_scriptTest:main"
local DETAILS_ID = "pr_scriptTest:details"
local ASSET_VIEWER_ID = "pr_scriptTest:assetViewer"
local DUI_MENU_ID = "pr_scriptTest:dui"
local STORAGE_TOOLS_ID = "pr_scriptTest:storageTools"
local STORAGE_TOOLS_ID = "pr_scriptTest:storageTools"
local openMainMenu
local openAssetViewerMenu
local openAceManagerMenu
local openStorageToolsMenu
local openStorageToolsMenu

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
            _G.pr_scriptTestExportFallbackUsed = true
        end
        return true
    end

    bridgeDebug("error", "[pr_scriptTest] pr_lib nao carregou. Verifique se @pr_bridge/init.lua esta no fxmanifest e se pr_bridge iniciou antes.")
    return false
end

local function notify(title, description, notifyType)
    if not bridgeReady() then return end

    bridgeDebug("info", lang("info.notify_client", { title = title or "N/A", description = description or "N/A", type = notifyType or "inform" }))

    local nativeNotify = pr_lib.Notify or (pr_lib.interface and pr_lib.interface.Notify)
    if type(nativeNotify) ~= "function" then
        bridgeDebug("error", "[pr_scriptTest] Notify nativo do pr_bridge indisponivel.")
        return
    end

    nativeNotify({
        title = title,
        description = description,
        type = notifyType or "inform",
        duration = 5000
    })
end

local function returnToMainMenu(delay)
    SetTimeout(delay or 250, function()
        if bridgeReady() and openMainMenu then
            bridgeDebug("info", lang("info.returning_menu"))
            openMainMenu()
        end
    end)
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

local function encodeForDebug(value)
    if json and json.encode then
        local ok, encoded = pcall(json.encode, value)
        if ok then return encoded end
    end

    return tostring(value)
end

local function getMoney(account)
    return pr_lib.cache.remember(("money:%s"):format(account), function()
        return safeCall(function()
            return pr_lib.framework.GetMoney(account)
        end, 0) or 0
    end, 1000)
end

local function getItemCount(itemName)
    return pr_lib.cache.remember(("item:%s"):format(itemName), function()
        if not pr_lib.inventory.GetItemCount then return 0 end

        return safeCall(function()
            return pr_lib.inventory.GetItemCount(itemName)
        end, 0) or 0
    end, 1000)
end

local function getPlayerStatus()
    if not bridgeReady() then return {} end

    bridgeDebug("info", lang("info.loading_player_data"))

    local player = pr_lib.cache.GetPlayer(1000) or {}
    local job = safeCall(function()
        return pr_lib.framework.GetJobInfo()
    end, {}) or {}

    local hunger = pr_lib.cache.GetMetadata("hunger", 1000)
    local thirst = pr_lib.cache.GetMetadata("thirst", 1000)
    local stress = pr_lib.cache.GetMetadata("stress", 1000)

    return {
        player = player,
        job = job,
        cash = getMoney("cash"),
        bank = getMoney("bank"),
        black = getMoney("black"),
        hunger = hunger,
        thirst = thirst,
        stress = stress,
        water = getItemCount("water"),
        active = pr_lib.activeBridges or {}
    }
end

local function formatPlayerName(player)
    return player.fullName or ("%s %s"):format(player.firstName or "", player.lastName or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function refreshCache()
    bridgeDebug("info", lang("info.clearing_cache"))
    pr_lib.cache.InvalidatePlayer()
    pr_lib.cache.clearPrefix("money:")
    pr_lib.cache.clearPrefix("item:")
end

local function openDetailsMenu()
    bridgeDebug("info", lang("info.opening_details"))

    local status = getPlayerStatus()
    local playerName = formatPlayerName(status.player)

    pr_lib.registerContext({
        id = DETAILS_ID,
        title = "Detalhes do Player",
        menu = MENU_ID,
        options = {
            {
                title = playerName ~= "" and playerName or "Player",
                description = ("Nascimento: %s | Genero: %s"):format(status.player.dob or "N/A", status.player.gender or "N/A"),
                icon = "user"
            },
            {
                title = status.job.jobLabel or status.job.jobName or "Sem emprego",
                description = ("Cargo: %s | Grade: %s"):format(status.job.gradeName or "N/A", status.job.grade or "N/A"),
                icon = "briefcase"
            },
            {
                title = "Necessidades",
                description = ("Fome: %s | Sede: %s | Stress: %s"):format(status.hunger or "N/A", status.thirst or "N/A", status.stress or "N/A"),
                icon = "heart-pulse"
            },
            {
                title = "Recursos Ativos",
                description = ("Framework: %s | Inventario: %s | Notify: %s | Menu: %s"):format(
                    status.active.frameworks or "default",
                    status.active.inventory or "default",
                    status.active.notification or "default",
                    status.active.menus or "default"
                ),
                icon = "plug"
            },
            {
                title = "Metadata completa",
                description = "Valida label, value, imagem e progresso no contexto nativo.",
                icon = "list-checks",
                colorScheme = "cyan",
                progress = 64,
                metadata = {
                    { label = "Imagem", value = "Preview remoto", image = "https://docs-backend.fivem.net/vehicles/glendale2.webp" },
                    { label = "Value 1", value = "Some value" },
                    { label = "Value 2", value = 300 },
                    { label = "Progresso", value = "64%", progress = 64, colorScheme = "green" },
                }
            }
        }
    })

    pr_lib.showContext(DETAILS_ID)
end

local function runProgressExample()
    if type(pr_lib.progressbar) ~= "table" or type(pr_lib.progressbar.progressBar) ~= "function" then
        bridgeDebug("warn", lang("info.progressbar_unavailable"))
        notify("Progress", lang("notify.no_progressbar"), "error")
        returnToMainMenu()
        return
    end

    bridgeDebug("info", "[pr_scriptTest] Iniciando pr_lib.progressbar compativel com ox_lib.")

    local success = pr_lib.progressbar({
        duration = 5000,
        label = "Testando pr_bridge",
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            combat = true,
        },
        anim = {
            dict = "amb@world_human_clipboard@male@idle_a",
            clip = "idle_c",
        },
    })

    bridgeDebug(success and "success" or "warn", ("[pr_scriptTest] Progressbar finalizado. success=%s"):format(tostring(success)))
    notify("Progress", success and "Concluido com sucesso." or "Cancelado ou indisponivel.", success and "success" or "error")
    returnToMainMenu()
end

local function getCurrentVehicle()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if vehicle == 0 then
        vehicle = GetVehiclePedIsIn(ped, true)
    end

    return vehicle ~= 0 and vehicle or nil
end

local function runVehiclePropertiesExample()
    if not pr_lib.fivem or not pr_lib.fivem.getVehicleProperties or not pr_lib.fivem.setVehicleProperties then
        bridgeDebug("error", "[pr_scriptTest] Modulo vehicleProperties indisponivel.")
        notify("Vehicle Properties", "Modulo pr_lib.fivem indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local vehicle = getCurrentVehicle()
    if not vehicle then
        bridgeDebug("warn", "[pr_scriptTest] Vehicle Properties sem veiculo atual.")
        notify("Vehicle Properties", "Entre em um veiculo para testar.", "error")
        returnToMainMenu()
        return
    end

    local props = pr_lib.fivem.getVehicleProperties(vehicle)
    if not props then
        bridgeDebug("error", "[pr_scriptTest] Falha ao ler propriedades do veiculo.")
        notify("Vehicle Properties", "Nao foi possivel ler as propriedades.", "error")
        returnToMainMenu()
        return
    end

    bridgeDebug("info", ("[pr_scriptTest] Props carregadas do veiculo. entity=%s plate=%s fuel=%s"):format(vehicle, props.plate or "N/A", props.fuelLevel or "N/A"))

    pr_lib.fivem.setVehicleProperties(vehicle, props, false)

    local netId = pr_lib.fivem.net and pr_lib.fivem.net.getNetId and pr_lib.fivem.net.getNetId(vehicle)
    local owner = pr_lib.fivem.net and pr_lib.fivem.net.getOwner and pr_lib.fivem.net.getOwner(vehicle) or "N/A"

    if pr_lib.fivem.vehicleCache then
        pr_lib.fivem.vehicleCache.set(vehicle, {
            entity = vehicle,
            netId = netId,
            plate = props.plate,
            props = props,
            type = "test",
            updatedAt = GetGameTimer(),
        })
    end

    local message = ("Plate: %s | NetId: %s | Owner: %s | Fuel: %s"):format(
        props.plate or "N/A",
        netId or "N/A",
        owner or "N/A",
        props.fuelLevel or "N/A"
    )

    notify("Vehicle Properties", message, "success")
    bridgeDebug("success", ("[pr_scriptTest] Vehicle Properties client OK: %s"):format(message))

    if netId then
        bridgeDebug("info", ("[pr_scriptTest] Enviando props ao server. netId=%s"):format(netId))
        TriggerServerEvent("pr_scriptTest:server:vehiclePropertiesApply", netId, props)
    else
        returnToMainMenu()
    end
end

local function runVehicleNetCacheExample()
    if not pr_lib.fivem or not pr_lib.fivem.net or not pr_lib.fivem.vehicleCache then
        bridgeDebug("error", "[pr_scriptTest] Modulo net/cache indisponivel.")
        notify("Net / Cache / State", "Modulo pr_lib.fivem.net ou vehicleCache indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local vehicle = getCurrentVehicle()
    if not vehicle then
        bridgeDebug("warn", "[pr_scriptTest] Net/cache sem veiculo atual.")
        notify("Net / Cache / State", "Entre em um veiculo para testar.", "error")
        returnToMainMenu()
        return
    end

    local netId = pr_lib.fivem.net.getNetId(vehicle)
    local resolvedVehicle, resolvedNetId = pr_lib.fivem.net.resolveVehicle(netId or vehicle, 1000)
    local owner = pr_lib.fivem.net.getOwner(resolvedVehicle or vehicle) or "N/A"
    local plate = GetVehicleNumberPlateText(vehicle)

    pr_lib.fivem.vehicleCache.set(vehicle, {
        entity = vehicle,
        netId = netId,
        plate = plate,
        type = "client_net_cache_test",
        updatedAt = GetGameTimer(),
    })

    local cacheByEntity = pr_lib.fivem.vehicleCache.get(vehicle)
    local cacheByPlate = pr_lib.fivem.vehicleCache.getByPlate(plate)
    local cacheOk = cacheByEntity ~= nil and cacheByPlate ~= nil

    bridgeDebug(cacheOk and "success" or "warn", ("[pr_scriptTest] Net/cache client. vehicle=%s netId=%s resolved=%s plate=%s cache=%s"):format(
        vehicle,
        netId or "N/A",
        resolvedNetId or "N/A",
        plate or "N/A",
        cacheOk and "OK" or "FAIL"
    ))

    notify("Net / Cache / State", ("NetId: %s | Owner: %s | Cache: %s"):format(
        resolvedNetId or netId or "N/A",
        owner,
        cacheOk and "OK" or "FAIL"
    ), cacheOk and "success" or "error")

    if netId then
        bridgeDebug("info", ("[pr_scriptTest] Enviando net/cache ao server. netId=%s plate=%s"):format(netId, plate or "N/A"))
        TriggerServerEvent("pr_scriptTest:server:netCacheCheck", netId, plate)
    else
        returnToMainMenu()
    end
end

local function runAssetUrlsExample()
    if not pr_lib.fivem or not pr_lib.fivem.blips then
        bridgeDebug("error", "[pr_scriptTest] Modulo blips indisponivel.")
        notify("Blips / URLs", "Modulo pr_lib.fivem.blips indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local blipInfo = pr_lib.fivem.blips.describe(60, 2)
    local pedUrl = pr_lib.fivem.blips.getPedImageUrl("a_m_m_business_01")
    local vehicleUrl = pr_lib.fivem.blips.getVehicleImageUrl("adder")
    local weaponUrl = pr_lib.fivem.blips.getWeaponImageUrl("weapon_pistol")
    local markerUrl = pr_lib.fivem.blips.getMarkerImageUrl(1)

    bridgeDebug("info", ("[pr_scriptTest] Blip URL: %s"):format(blipInfo.image or "N/A"))
    bridgeDebug("info", ("[pr_scriptTest] Ped URL: %s | Vehicle URL: %s | Weapon URL: %s | Marker URL: %s"):format(
        pedUrl or "N/A",
        vehicleUrl or "N/A",
        weaponUrl or "N/A",
        markerUrl or "N/A"
    ))

    notify("Blips / URLs", ("Blip: %s | Cor: %s"):format(
        blipInfo.name or "N/A",
        blipInfo.color and blipInfo.color.name or "N/A"
    ), "success")
    returnToMainMenu()
end

local function showAssetSelection(title, url)
    bridgeDebug("info", ("[pr_scriptTest] Asset viewer: %s | %s"):format(title or "N/A", url or "N/A"))
    notify("Asset Viewer", title or "Asset selecionado.", "inform")

    SetTimeout(250, function()
        if openAssetViewerMenu then openAssetViewerMenu() end
    end)
end

local function buildAssetOption(data)
    return {
        title = data.title,
        description = data.description,
        icon = data.icon,
        iconColor = data.iconColor,
        image = data.image,
        metadata = data.metadata,
        onSelect = function()
            showAssetSelection(data.title, data.image)
        end
    }
end

openAssetViewerMenu = function()
    if not bridgeReady() or not pr_lib.fivem or not pr_lib.fivem.blips then
        notify("Asset Viewer", "Modulo pr_lib.fivem.blips indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local assets = pr_lib.fivem.blips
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

    pr_lib.registerContext({
        id = ASSET_VIEWER_ID,
        title = "Asset Viewer",
        menu = MENU_ID,
        options = {
            buildAssetOption({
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
            buildAssetOption({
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
            buildAssetOption({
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
            buildAssetOption({
                title = "Blip Color 2",
                description = ("%s | %s"):format(green.name or "Green", green.color or "#71cb71"),
                icon = "palette",
                iconColor = green.color or "#71cb71",
                metadata = {
                    { label = "Name", value = green.name or "Green" },
                    { label = "HEX", value = green.color or "#71cb71" },
                }
            }),
            buildAssetOption({
                title = "Blip Color 4",
                description = ("%s | %s"):format(blue.name or "Blue", blue.color or "#5db6e5"),
                icon = "palette",
                iconColor = blue.color or "#5db6e5",
                metadata = {
                    { label = "Name", value = blue.name or "Blue" },
                    { label = "HEX", value = blue.color or "#5db6e5" },
                }
            }),
            buildAssetOption({
                title = "Marker 1",
                description = "docs.fivem.net/markers/1.png",
                icon = "locate-fixed",
                image = markerUrl,
                metadata = {
                    { label = "URL", value = markerUrl or "N/A" },
                }
            }),
            buildAssetOption({
                title = "Checkpoint 4",
                description = "docs.fivem.net/checkpoints/4.png",
                icon = "circle-dot",
                image = checkpointUrl,
                metadata = {
                    { label = "URL", value = checkpointUrl or "N/A" },
                }
            }),
            buildAssetOption({
                title = "Ped a_m_m_business_01",
                description = "Modelo de ped comum",
                icon = "user",
                image = pedUrl,
                metadata = {
                    { label = "Model", value = "a_m_m_business_01" },
                    { label = "URL", value = pedUrl or "N/A" },
                }
            }),
            buildAssetOption({
                title = "Ped mp_m_freemode_01",
                description = "Modelo player masculino",
                icon = "user",
                image = playerPedUrl,
                metadata = {
                    { label = "Model", value = "mp_m_freemode_01" },
                    { label = "URL", value = playerPedUrl or "N/A" },
                }
            }),
            buildAssetOption({
                title = "Vehicle adder",
                description = "Modelo de veiculo",
                icon = "car",
                image = vehicleUrl,
                metadata = {
                    { label = "Model", value = "adder" },
                    { label = "URL", value = vehicleUrl or "N/A" },
                }
            }),
            buildAssetOption({
                title = "Vehicle police",
                description = "Modelo de veiculo policial",
                icon = "car",
                image = policeVehicleUrl,
                metadata = {
                    { label = "Model", value = "police" },
                    { label = "URL", value = policeVehicleUrl or "N/A" },
                }
            }),
            buildAssetOption({
                title = "Weapon pistol",
                description = "Modelo de arma",
                icon = "target",
                image = weaponUrl,
                metadata = {
                    { label = "Model", value = "weapon_pistol" },
                    { label = "URL", value = weaponUrl or "N/A" },
                }
            }),
            buildAssetOption({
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

    pr_lib.showContext(ASSET_VIEWER_ID)
end

local function runStreamingObjectsExample()
    if not pr_lib.fivem or not pr_lib.fivem.streaming or not pr_lib.fivem.objects then
        bridgeDebug("error", "[pr_scriptTest] Modulo streaming/objects indisponivel.")
        notify("Streaming / Objects", "Modulo streaming ou objects indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local model = "prop_toolchest_05"
        local loaded = pr_lib.fivem.streaming.requestModel(model, 1500)
        local coords = GetEntityCoords(PlayerPedId())
        local heading = GetEntityHeading(PlayerPedId())
        local objectPreview
        local pedPreview
        local vehiclePreview

        if pr_lib.fivem.streaming.createObject then
            objectPreview = pr_lib.fivem.streaming.createObject("prop_barrel_02a", GetOffsetFromEntityInWorldCoords(PlayerPedId(), -1.5, 3.0, 0.0), {
                alpha = 150,
                collision = false,
                freeze = true,
                invincible = true,
                modelTimeout = 2000,
            })
        end

        if pr_lib.fivem.streaming.createPed then
            pedPreview = pr_lib.fivem.streaming.createPed("a_m_m_business_01", GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 3.0, 0.0), heading, {
                alpha = 150,
                collision = false,
                freeze = true,
                invincible = true,
                modelTimeout = 2000,
            })
        end

        if pr_lib.fivem.streaming.createVehicle then
            vehiclePreview = pr_lib.fivem.streaming.createVehicle("pounder", GetOffsetFromEntityInWorldCoords(PlayerPedId(), 2.5, 5.5, 0.0), heading, {
                alpha = 150,
                collision = false,
                freeze = true,
                invincible = true,
                modelTimeout = 2500,
            })
        end

        local nearObjects = pr_lib.fivem.objects.getByModelInRadius(model, coords, 15.0)
        local nearVehicles = pr_lib.fivem.objects.getVehiclesInRadius(coords, 30.0)
        local poolObjects = pr_lib.fivem.objects.getObjectsInRadiusUsingPool(coords, 30.0)
        local poolVehicles = pr_lib.fivem.objects.getVehiclesInRadiusUsingPool(coords, 30.0)
        local poolPeds = pr_lib.fivem.objects.getPedsInRadius(coords, 30.0)
        local poolNetObjects = pr_lib.fivem.objects.getNetworkedObjectsInRadius(coords, 30.0)
        local poolPickups = pr_lib.fivem.objects.getPickupsInRadius(coords, 30.0)

        pr_lib.fivem.streaming.releaseModel(model)

        SetTimeout(4500, function()
            if pr_lib and pr_lib.fivem and pr_lib.fivem.streaming and pr_lib.fivem.streaming.deleteEntity then
                pr_lib.fivem.streaming.deleteEntity(objectPreview)
                pr_lib.fivem.streaming.deleteEntity(pedPreview)
                pr_lib.fivem.streaming.deleteEntity(vehiclePreview)
            end
        end)

        bridgeDebug(loaded and "success" or "warn", ("[pr_scriptTest] Streaming model=%s loaded=%s previewObject=%s previewPed=%s previewVehicle=%s noPoolObjects=%s noPoolVehicles=%s poolObjects=%s poolVehicles=%s poolPeds=%s poolNetObjects=%s poolPickups=%s"):format(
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

        notify("Streaming / Objects", ("Model: %s | NoPool O/V: %s/%s | Pool P/O/V/N/P: %s/%s/%s/%s/%s"):format(
            loaded and "OK" or "FAIL",
            #nearObjects,
            #nearVehicles,
            #poolPeds,
            #poolObjects,
            #poolVehicles,
            #poolNetObjects,
            #poolPickups
        ), loaded and "success" or "error")
        returnToMainMenu()
    end)
end

local function runStreamingInteractionExample()
    if not pr_lib.fivem or not pr_lib.fivem.streaming or not pr_lib.fivem.streaming.playInteraction then
        bridgeDebug("error", "[pr_scriptTest] playInteraction indisponivel no streaming.")
        notify("Streaming Interaction", "Funcao playInteraction indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local streaming = pr_lib.fivem.streaming
        local ped = PlayerPedId()
        local heading = GetEntityHeading(ped)
        local vehiclePreview
        local pedPreview
        local objectPreview
        local results = {}
        local allOk = true

        notify("Streaming Interaction", "Criando entidades de teste...", "inform")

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
                    distance = 0.85,
                    moveTo = true,
                    ground = true,
                    arriveDistance = 0.85,
                    maxDistance = 2.0,
                    timeout = 4500,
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
        bridgeDebug(allOk and "success" or "warn", ("[pr_scriptTest] Streaming Interaction: %s"):format(message))
        notify("Streaming Interaction", message, allOk and "success" or "error")
        returnToMainMenu(2500)
    end)
end

local function runStreamingInteractionSingleExample(kind)
    if not pr_lib.fivem or not pr_lib.fivem.streaming or not pr_lib.fivem.streaming.playInteraction then
        bridgeDebug("error", "[pr_scriptTest] playInteraction indisponivel no streaming.")
        notify("Streaming Interaction", "Funcao playInteraction indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local streaming = pr_lib.fivem.streaming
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
            notify(("Interaction %s"):format(label), "Falha ao criar entidade de teste.", "error")
            returnToMainMenu()
            return
        end

        Wait(500)

        local ok, result = streaming.playInteraction(data)
        local message = ok and ("OK duration=%sms"):format(data.anim.duration) or tostring(result)

        if streaming.deleteEntity then
            streaming.deleteEntity(target)
        end

        bridgeDebug(ok and "success" or "warn", ("[pr_scriptTest] Streaming Interaction %s: %s"):format(label, message))
        notify(("Interaction %s"):format(label), message, ok and "success" or "error")
        returnToMainMenu(500)
    end)
end

local function runStreamingSimpleAnimExample()
    if not pr_lib.fivem or not pr_lib.fivem.streaming or not pr_lib.fivem.streaming.playAnim then
        bridgeDebug("error", "[pr_scriptTest] playAnim indisponivel no streaming.")
        notify("Simple Anim", "Funcao playAnim indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local duration = 3000
        local ok, result = pr_lib.fivem.streaming.playAnim({
            anim = {
                dict = "amb@world_human_clipboard@male@idle_a",
                clip = "idle_c",
                duration = duration,
                flags = 49,
                clearTasks = true,
            },
        })

        local message = ok and ("TaskPlayAnim OK duration=%sms"):format(duration) or tostring(result)
        bridgeDebug(ok and "success" or "warn", ("[pr_scriptTest] Simple Anim: %s"):format(message))
        notify("Simple Anim", message, ok and "success" or "error")
        returnToMainMenu(500)
    end)
end

local function runCallbackTuningExample()
    if not pr_lib.callback or not pr_lib.callback.await then
        bridgeDebug("error", "[pr_scriptTest] Callback bridge indisponivel.")
        notify("Callback / Tuning", "Modulo pr_lib.callback indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local data, err = pr_lib.callback.await("pr_scriptTest:server:callbackSummary", 5000, {
            action = "callback_tuning",
            command = "prtest",
        })

        local vehicle = getCurrentVehicle()
        local tuningOk = false

        if vehicle and pr_lib.fivem and pr_lib.fivem.tuning then
            local snapshot = pr_lib.fivem.tuning.snapshot(vehicle)
            tuningOk = snapshot and pr_lib.fivem.tuning.restore(vehicle, snapshot, false) == true
        end

        bridgeDebug(data and "success" or "error", ("[pr_scriptTest] Callback result player=%s err=%s tuning=%s"):format(
            data and data.player or "N/A",
            err or "N/A",
            tostring(tuningOk)
        ))

        notify("Callback / Tuning", data and ("Server: %s | Tuning: %s"):format(data.player or "Player", tuningOk and "OK" or "sem veiculo") or ("Falha: %s"):format(err or "N/A"), data and "success" or "error")
        returnToMainMenu()
    end)
end

local function runInstructionalButtonsExample(clickable)
    if not pr_lib.fivem or not pr_lib.fivem.instructionalButtons then
        bridgeDebug("error", "[pr_scriptTest] Modulo instructionalButtons indisponivel.")
        notify("Instructional Buttons", "Modulo pr_lib.fivem.instructionalButtons indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local pressed, button, controlId

        if clickable then
            pressed, button, controlId = pr_lib.fivem.instructionalButtons.showClickable("Select", "~INPUT_FRONTEND_ACCEPT~", 201, {
                duration = 5000,
                disableMouseControls = true,
            })
        else
            pressed, button, controlId = pr_lib.fivem.instructionalButtons.showSimple("Select", "~INPUT_FRONTEND_ACCEPT~", {
                duration = 5000,
                controlId = 201,
            })
        end

        bridgeDebug(pressed and "success" or "info", ("[pr_scriptTest] Instructional Buttons %s finalizado. pressed=%s label=%s control=%s"):format(
            clickable and "clickable" or "simple",
            tostring(pressed),
            button and (button.label or button.text) or "N/A",
            controlId or "N/A"
        ))

        notify("Instructional Buttons", pressed and ("Controle pressionado: %s"):format(controlId or "N/A") or "Preview finalizado sem input.", pressed and "success" or "inform")
        returnToMainMenu()
    end)
end

local function runDrawTextExample()
    if not pr_lib.fivem or not pr_lib.fivem.drawtext or not pr_lib.fivem.drawtext.drawText2d or not pr_lib.fivem.drawtext.drawText3d then
        bridgeDebug("error", "[pr_scriptTest] Modulo drawtext indisponivel.")
        notify("DrawText", "Modulo pr_lib.fivem.drawtext indisponivel.", "error")
        returnToMainMenu()
        return
    end

    bridgeDebug("info", "[pr_scriptTest] Exibindo DrawText via pr_lib.fivem.drawtext.")

    CreateThread(function()
        local expires = GetGameTimer() + 3500

        while GetGameTimer() < expires do
            local ped = PlayerPedId()
            local coords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 1.8, 0.6)

            pr_lib.fivem.drawtext.drawText2d({
                text = "pr_bridge drawText2d nativo",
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

            pr_lib.fivem.drawtext.drawText3d({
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

        notify("DrawText", "DrawText exibido e removido com sucesso.", "success")
        returnToMainMenu()
    end)
end

local function getDuiApi()
    if not bridgeReady() then return nil end

    local duiApi = pr_lib.dui or (pr_lib.fivem and pr_lib.fivem.dui)
    if not duiApi or not duiApi.create then
        bridgeDebug("error", "[pr_scriptTest] Modulo pr_lib.dui indisponivel.")
        notify("DUI", "Modulo pr_lib.dui indisponivel.", "error")
        return nil
    end

    return duiApi
end

local function getDuiDemoUrl(duiApi)
    if duiApi and duiApi.nuiUrl then
        return duiApi.nuiUrl("nui/ui.html")
    end

    return ("https://cfx-nui-%s/nui/ui.html"):format(GetCurrentResourceName())
end

local function getDuiDemoPayload(title)
    local status = getPlayerStatus()
    local player = status.player or {}
    local fullName = formatPlayerName(player)

    return {
        action = "openUI",
        labels = {
            title = title or "DUI pr_bridge",
            nameLabel = "Nome",
            lastNameLabel = "Sobrenome",
            ageLabel = "Registro",
            nationalityLabel = "Origem",
            welcomeMessage = "Renderizado via pr_lib.dui com pagina NUI do pr_scriptTest.",
            closeBtnLabel = "DUI",
        },
        player = {
            firstName = player.firstName or player.firstname or fullName or "Pierre",
            lastName = player.lastName or player.lastname or "Moraes",
            age = player.citizenid or player.charid or player.identifier or player.dob or "N/A",
            nationality = player.nationality or player.jobName or "pr_bridge",
        }
    }
end

local function sendDuiDemoPayloadRepeated(screen, title, attempts, interval)
    attempts = attempts or 5
    interval = interval or 450

    CreateThread(function()
        for i = 1, attempts do
            Wait(i == 1 and 350 or interval)

            if not screen or type(screen.send) ~= "function" then
                bridgeDebug("warn", ("[pr_scriptTest] DUI payload interrompido. title=%s tentativa=%s"):format(title or "N/A", i))
                return
            end

            local ok, err = pcall(function()
                screen:send(getDuiDemoPayload(title))
            end)

            bridgeDebug(ok and "info" or "warn", ("[pr_scriptTest] DUI payload title=%s tentativa=%s ok=%s err=%s"):format(
                title or "N/A",
                i,
                tostring(ok),
                tostring(err or "N/A")
            ))
        end
    end)
end

local function debugDuiCreated(label, screen, extra)
    bridgeDebug("success", ("[pr_scriptTest] %s criado. id=%s txd=%s txn=%s %s"):format(
        label or "DUI",
        screen and screen.id or "N/A",
        screen and screen.txd or "N/A",
        screen and screen.txn or "N/A",
        extra or ""
    ))
end
local function getDuiMouseOptions(map, entity, bounds)
    return {
        toggleKey = 19,
        startActive = false,
        map = map,
        entity = entity,
        bounds = bounds,
        clamp = true,
        requireInside = true,
        helpText = "ALT desativa o mouse do DUI",
    }
end
local activeDuiDemoScreen = nil
local activeDuiDemoObject = nil

local function destroyActiveDuiDemo()
    if activeDuiDemoScreen then
        local duiApi = pr_lib and (pr_lib.dui or (pr_lib.fivem and pr_lib.fivem.dui))
        if type(activeDuiDemoScreen.destroy) == "function" then
            activeDuiDemoScreen:destroy()
        elseif duiApi and activeDuiDemoScreen.id then
            duiApi.destroy(activeDuiDemoScreen.id)
        end
        activeDuiDemoScreen = nil
    end

    if activeDuiDemoObject and DoesEntityExist(activeDuiDemoObject) then
        local streaming = pr_lib and pr_lib.fivem and pr_lib.fivem.streaming
        if streaming and streaming.deleteEntity then
            streaming.deleteEntity(activeDuiDemoObject)
        else
            DeleteEntity(activeDuiDemoObject)
        end
        activeDuiDemoObject = nil
    end
end

RegisterNUICallback("closeNui", function(data, cb)
    cb("ok")
    destroyActiveDuiDemo()
    notify("DUI", "DUI de teste fechado via NUI.", "success")
    returnToMainMenu()
end)

local function cleanupDuiDemo(screen, entity, delay, title)
    -- Destroy previous if any was left
    destroyActiveDuiDemo()

    activeDuiDemoScreen = screen
    activeDuiDemoObject = entity

    -- The DUI is kept active until the player clicks the Close button in NUI.
    -- We show a prompt indicating how they can interact.
    notify(title or "DUI", "DUI ativo. ALT ativa o mouse. Clique em Fechar para encerrar.", "inform")
end

local function spawnDuiDemoObject(model, offset, headingOffset)
    local streaming = pr_lib.fivem and pr_lib.fivem.streaming
    if not streaming or not streaming.createObject then return nil end

    local ped = PlayerPedId()
    offset = offset or vec3(0.0, 3.0, 0.0)

    local coords = GetOffsetFromEntityInWorldCoords(ped, offset.x or 0.0, offset.y or 3.0, offset.z or 0.0)
    local object = streaming.createObject(model, coords, {
        freeze = true,
        collision = true,
        invincible = true,
        placeProperly = true,
        modelTimeout = 3000,
    })

    if object and DoesEntityExist(object) then
        SetEntityHeading(object, GetEntityHeading(ped) + (headingOffset or 180.0))
        FreezeEntityPosition(object, true)
    end

    return object
end

local function runDuiSpriteExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.createSprite then
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local screen, err = duiApi.createSprite({
            id = "pr_scriptTest_sprite_demo",
            url = getDuiDemoUrl(duiApi),
            mouse = getDuiMouseOptions("sprite"),
            width = 720,
            height = 720,
            sprite = {
                coords = vec2(0.78, 0.50),
                width = 0.22,
                height = 0.36,
                color = vec4(255, 255, 255, 245),
            }
        })

        if not screen then
            bridgeDebug("error", ("[pr_scriptTest] DUI Sprite falhou: %s"):format(tostring(err)))
            notify("DUI Sprite", "Falha ao criar DUI sprite.", "error")
            returnToMainMenu()
            return
        end

        sendDuiDemoPayloadRepeated(screen, "DUI Sprite 2D")
        debugDuiCreated("DUI Sprite", screen, "modo=sprite")
        notify("DUI Sprite", "Renderizado no HUD. ALT alterna o mouse.", "success")
        cleanupDuiDemo(screen, nil, 7000, "DUI Sprite")
    end)
end

local function runDuiPolyExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.createPoly then
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local ped = PlayerPedId()
        local pointA = GetOffsetFromEntityInWorldCoords(ped, -1.25, 3.0, 0.20)
        local pointB = GetOffsetFromEntityInWorldCoords(ped, 1.25, 3.0, 1.65)

        local screen, err = duiApi.createPoly({
            id = "pr_scriptTest_poly_demo",
            url = getDuiDemoUrl(duiApi),
            mouse = getDuiMouseOptions("poly"),
            width = 1024,
            height = 512,
            pointA = pointA,
            pointB = pointB,
            renderDistance = 35.0,
            color = vec4(255, 255, 255, 255),
        })

        if not screen then
            bridgeDebug("error", ("[pr_scriptTest] DUI Poly falhou: %s"):format(tostring(err)))
            notify("DUI Poly", "Falha ao criar poly DUI.", "error")
            returnToMainMenu()
            return
        end

        sendDuiDemoPayloadRepeated(screen, "DUI Poly World")
        debugDuiCreated("DUI Poly", screen, "modo=poly")
        notify("DUI Poly", "DUI em area 3D. ALT alterna o mouse.", "success")
        cleanupDuiDemo(screen, nil, 9000, "DUI Poly")
    end)
end

local function runDuiPolyBuilderExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.builder or not duiApi.builder.createPoly then
        notify("DUI Builder", "Builder de poly DUI indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        notify("DUI Builder", "Mire e pressione E no primeiro e segundo ponto. BACKSPACE cancela.", "inform")

        local screen, err = duiApi.builder.createPoly({
            id = "pr_scriptTest_poly_builder_demo",
            url = getDuiDemoUrl(duiApi),
            mouse = getDuiMouseOptions("poly"),
            width = 1024,
            height = 512,
            renderDistance = 35.0,
            builder = {
                maxSize = 25.0,
                rayDistance = 150.0,
            }
        })

        if not screen then
            bridgeDebug("info", ("[pr_scriptTest] DUI Builder finalizado sem criar: %s"):format(tostring(err)))
            notify("DUI Builder", "Builder cancelado ou sem area valida.", "inform")
            returnToMainMenu()
            return
        end

        sendDuiDemoPayloadRepeated(screen, "DUI Poly Builder")
        debugDuiCreated("DUI Poly Builder", screen, "modo=builder")
        notify("DUI Builder", "Area escolhida. ALT alterna o mouse.", "success")
        cleanupDuiDemo(screen, nil, 10000, "DUI Builder")
    end)
end

local function runDuiPoly4BuilderExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.builder or not duiApi.builder.createPoly4 then
        notify("DUI 4-Points Builder", "Builder de poly 4 pontos indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        notify("DUI 4-Points Builder", "Pressione E nos 4 cantos em sequencia (Sup. Esq, Sup. Dir, Inf. Dir, Inf. Esq).", "inform")

        local screen, err = duiApi.builder.createPoly4({
            id = "pr_scriptTest_poly4_builder_demo",
            url = getDuiDemoUrl(duiApi),
            mouse = getDuiMouseOptions("poly"),
            width = 1024,
            height = 512,
            renderDistance = 35.0,
            builder = {
                maxSize = 25.0,
                rayDistance = 150.0,
            }
        })

        if not screen then
            bridgeDebug("info", ("[pr_scriptTest] DUI 4-Points Builder finalizado sem criar: %s"):format(tostring(err)))
            notify("DUI 4-Points Builder", "Builder cancelado ou sem area valida.", "inform")
            returnToMainMenu()
            return
        end

        -- Demonstrates Option 3 (Opacity & Brightness control)
        screen:setOpacity(0.85)
        screen:setBrightness(1.3)

        sendDuiDemoPayloadRepeated(screen, "DUI Poly4 Builder (Opacity 85%)")
        debugDuiCreated("DUI Poly4 Builder", screen, "modo=builder4 opacidade=0.85 brilho=1.3")
        notify("DUI 4-Points Builder", "Area criada com opacidade 85% e brilho 1.3. ALT alterna o mouse.", "success")
        cleanupDuiDemo(screen, nil, 12000, "DUI 4-Points Builder")
    end)
end

local function runDuiReplaceTextureExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.createReplaceTexture then
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local object = spawnDuiDemoObject("prop_busstop_05", vec3(0.0, 3.2, 0.0), 180.0)
        if not object then
            notify("DUI Replace", "Nao foi possivel criar o prop de teste.", "error")
            returnToMainMenu()
            return
        end

        local screen, err = duiApi.createReplaceTexture({
            id = "pr_scriptTest_replace_demo",
            url = getDuiDemoUrl(duiApi),
            mouse = getDuiMouseOptions("entity", object),
            width = 512,
            height = 1024,
            originalTxd = "prop_valet_04",
            originalTxn = "prop_valet_04",
        })
        

        if not screen then
            bridgeDebug("error", ("[pr_scriptTest] DUI Replace falhou: %s"):format(tostring(err)))
            notify("DUI Replace", "Falha ao substituir textura.", "error")
            if object and DoesEntityExist(object) then
                local streaming = pr_lib.fivem and pr_lib.fivem.streaming
                if streaming and streaming.deleteEntity then
                    streaming.deleteEntity(object)
                else
                    DeleteEntity(object)
                end
            end
            returnToMainMenu()
            return
        end

        sendDuiDemoPayloadRepeated(screen, "DUI Replace Texture")
        debugDuiCreated("DUI Replace Texture", screen, "modelo=prop_busstop_05 textura=prop_busstop_poster_02 alvo=poster")
        notify("DUI Replace", "Teste no poster do prop_busstop_05. ALT alterna o mouse.", "success")
        cleanupDuiDemo(screen, object, 9000, "DUI Replace")
    end)
end

local function runDuiReplaceTextureInteractiveExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.builder or not duiApi.builder.createReplaceTextureInteractive then
        notify("DUI Texture Identifier", "Builder interativo de textura indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        notify("DUI Texture Identifier", "Mire em um prop/objeto do mapa e pressione E para selecionar.", "inform")

        local screen, target = duiApi.builder.createReplaceTextureInteractive({
            id = "pr_scriptTest_replace_interactive_demo",
            url = getDuiDemoUrl(duiApi),
            width = 512,
            height = 1024,
            builder = {
                rayDistance = 150.0
            }
        })

        if not screen then
            if target == "cancelled" then
                notify("DUI Texture Identifier", "Identificacao cancelada.", "inform")
            else
                notify("DUI Texture Identifier", "Falha ao criar substituicao.", "error")
            end
            returnToMainMenu()
            return
        end

        -- Map the mouse to the entity we just replaced the texture on
        screen:enableMouse(getDuiMouseOptions("entity", target.entity))

        sendDuiDemoPayloadRepeated(screen, "DUI Interactive Replace")
        debugDuiCreated("DUI Interactive Replace", screen, ("txd=%s txn=%s"):format(target.txd or "N/A", target.txn or "N/A"))
        
        notify("DUI Texture Identifier", ("Substituido: %s [%s]"):format(target.txd or "N/A", target.txn or "N/A"), "success")
        cleanupDuiDemo(screen, nil, 15000, "DUI Texture Identifier")
    end)
end

local function runDuiRenderTargetExample()
    local duiApi = getDuiApi()
    if not duiApi or not duiApi.createRenderTarget then
        returnToMainMenu()
        return
    end

    CreateThread(function()
        local tvModel = "prop_tv_flat_01"
        local monitor = spawnDuiDemoObject(tvModel, vec3(0.0, 2.8, 0.0), 180.0)
        if not monitor then
            notify("DUI Render Target", "Nao foi possivel criar o monitor de teste.", "error")
            returnToMainMenu()
            return
        end

        local screen, err = duiApi.createRenderTarget({
            id = "pr_scriptTest_render_target_demo",
            url = getDuiDemoUrl(duiApi),
            mouse = getDuiMouseOptions("entity", monitor),
            width = 1024,
            height = 512,
            renderTargetOptions = {
                entity = monitor,
                model = tvModel,
                renderTarget = "tvscreen",
                spriteWidth = 1.0,
                spriteHeight = 1.0,
                renderDistance = 35.0,
            }
        })

        if not screen then
            bridgeDebug("error", ("[pr_scriptTest] DUI Render Target falhou: %s"):format(tostring(err)))
            notify("DUI Render Target", "Falha ao criar render target.", "error")
            if monitor and DoesEntityExist(monitor) then
                local streaming = pr_lib.fivem and pr_lib.fivem.streaming
                if streaming and streaming.deleteEntity then
                    streaming.deleteEntity(monitor)
                else
                    DeleteEntity(monitor)
                end
            end
            returnToMainMenu()
            return
        end

        sendDuiDemoPayloadRepeated(screen, "DUI Render Target")
        debugDuiCreated("DUI Render Target", screen, "modelo=prop_tv_flat_01 target=tvscreen")
        notify("DUI Render Target", "DUI na TV. ALT alterna o mouse.", "success")
        cleanupDuiDemo(screen, monitor, 9000, "DUI Render Target")
    end)
end

local function runDuiAdjustOpacity()
    if not activeDuiDemoScreen then
        notify("DUI Opacity", "Nenhum DUI ativo para ajustar a opacidade.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        AddTextEntry("PR_DUI_OPACITY_INPUT", "Digite a opacidade (0.0 a 1.0):")
        local currentOpacity = tostring(activeDuiDemoScreen.opacity or 1.0)
        DisplayOnscreenKeyboard(1, "PR_DUI_OPACITY_INPUT", "", currentOpacity, "", "", "", 10)
        
        while UpdateOnscreenKeyboard() == 0 do
            Wait(0)
        end
        
        if UpdateOnscreenKeyboard() == 1 then
            local result = GetOnscreenKeyboardResult()
            local opacity = tonumber(result)
            if opacity then
                if type(activeDuiDemoScreen.setOpacity) == "function" then
                    activeDuiDemoScreen:setOpacity(opacity)
                    notify("DUI Opacity", ("Opacidade alterada para %.2f"):format(opacity), "success")
                else
                    notify("DUI Opacity", "Funcao setOpacity nao disponivel no DUI.", "error")
                end
            else
                notify("DUI Opacity", "Valor invalido. Digite um numero entre 0.0 e 1.0.", "error")
            end
        end
        
        returnToMainMenu()
    end)
end

local function runDuiAdjustBrightness()
    if not activeDuiDemoScreen then
        notify("DUI Brilho", "Nenhum DUI ativo para ajustar o brilho.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        AddTextEntry("PR_DUI_BRIGHTNESS_INPUT", "Digite o multiplicador de brilho (ex: 1.0, 1.5, 0.5):")
        local currentBrightness = tostring(activeDuiDemoScreen.brightness or 1.0)
        DisplayOnscreenKeyboard(1, "PR_DUI_BRIGHTNESS_INPUT", "", currentBrightness, "", "", "", 10)
        
        while UpdateOnscreenKeyboard() == 0 do
            Wait(0)
        end
        
        if UpdateOnscreenKeyboard() == 1 then
            local result = GetOnscreenKeyboardResult()
            local brightness = tonumber(result)
            if brightness then
                if type(activeDuiDemoScreen.setBrightness) == "function" then
                    activeDuiDemoScreen:setBrightness(brightness)
                    notify("DUI Brilho", ("Brilho alterado para %.2f"):format(brightness), "success")
                else
                    notify("DUI Brilho", "Funcao setBrightness nao disponivel no DUI.", "error")
                end
            else
                notify("DUI Brilho", "Valor invalido. Digite um numero.", "error")
            end
        end
        
        returnToMainMenu()
    end)
end

local function openDuiExamplesMenu()
    if not bridgeReady() then return end

    pr_lib.registerContext({
        id = DUI_MENU_ID,
        title = "DUI pr_bridge",
        menu = MENU_ID,
        options = {
            {
                title = "Sprite 2D",
                description = "Cria um DUI e desenha como sprite na tela.",
                icon = "monitor",
                onSelect = runDuiSpriteExample
            },
            {
                title = "Poly World",
                description = "Renderiza uma pagina NUI em uma area 3D no mundo.",
                icon = "panel-top",
                onSelect = runDuiPolyExample
            },
            {
                title = "Poly Builder",
                description = "Usa a ferramenta de construcao para escolher a area.",
                icon = "mouse-pointer-2",
                onSelect = runDuiPolyBuilderExample
            },
            {
                title = "Poly 4-Pontos Builder",
                description = "Builder de poly definindo 4 pontos de forma livre.",
                icon = "drafting-compass",
                onSelect = runDuiPoly4BuilderExample
            },
            {
                title = "Replace Texture",
                description = "Substitui textura de um prop por uma pagina DUI.",
                icon = "image",
                onSelect = runDuiReplaceTextureExample
            },
            {
                title = "Identify & Replace Texture",
                description = "Mire em um prop no mundo e substitua uma de suas texturas.",
                icon = "search",
                onSelect = runDuiReplaceTextureInteractiveExample
            },
            {
                title = "Render Target",
                description = "Renderiza DUI no render target tvscreen de uma TV.",
                icon = "screen-share",
                onSelect = runDuiRenderTargetExample
            },
            {
                title = "Ajustar Opacidade",
                description = "Ajusta a opacidade do DUI ativo no momento.",
                icon = "sliders",
                onSelect = runDuiAdjustOpacity
            },
            {
                title = "Ajustar Brilho",
                description = "Ajusta a intensidade do brilho do DUI ativo.",
                icon = "sun",
                onSelect = runDuiAdjustBrightness
            }
        }
    })

    pr_lib.showContext(DUI_MENU_ID)
end
local function runDevLaserExample()
    if not pr_lib.fivem or not pr_lib.fivem.devlaser or not pr_lib.fivem.devlaser.toggle then
        bridgeDebug("error", "[pr_scriptTest] Modulo devlaser indisponivel.")
        notify("DevLaser", "Modulo pr_lib.fivem.devlaser indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local starting = not pr_lib.fivem.devlaser.isActive()

    pr_lib.fivem.devlaser.toggle({
        distance = 1000.0,
        flags = -1,
        onCopy = function(action, value, data)
            bridgeDebug("info", ("[pr_scriptTest] DevLaser copy action=%s value=%s entity=%s netId=%s model=%s"):format(
                action or "N/A",
                value or "N/A",
                data and data.entity or "N/A",
                data and data.netId or "N/A",
                data and data.modelHash or "N/A"
            ))
        end,
        onStop = function()
            notify("DevLaser", "DevLaser finalizado.", "inform")
            returnToMainMenu()
        end,
    })

    bridgeDebug("info", ("[pr_scriptTest] DevLaser %s. Mire em objeto, ped ou veiculo."):format(starting and "iniciado" or "parado"))
    notify("DevLaser", starting and "Laser iniciado. BACKSPACE finaliza." or "Laser parado.", starting and "inform" or "success")
end

local function getDevTools()
    if not pr_lib.fivem then return nil end
    return pr_lib.fivem.devtools or pr_lib.fivem.devTools or pr_lib.devtools or pr_lib.devTools
end

local function finishDevToolsExample(label, result)
    local hasResult = result ~= nil
    bridgeDebug(hasResult and "success" or "info", ("[pr_scriptTest] %s finalizado result=%s"):format(label, encodeForDebug(result or {})))
    notify(label, hasResult and "Resultado enviado ao F8 via pr_lib.debug." or "Ferramenta cancelada.", hasResult and "success" or "inform")
    returnToMainMenu()
end

local function runDevToolsPlacementExample(kind)
    local devtools = getDevTools()
    if not devtools then
        bridgeDebug("error", "[pr_scriptTest] Modulo devtools indisponivel.")
        notify("DevTools", "Modulo pr_lib.fivem.devtools indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local setups = {
        vehicle = { method = "placeVehicle", model = "pounder", maxSlots = 0, title = "DevTools Vehicle" },
        ped = { method = "placePed", model = "a_m_m_business_01", maxSlots = 0, title = "DevTools Ped" },
        object = { method = "placeObject", model = "prop_barrel_02a", maxSlots = 0, title = "DevTools Object" },
    }
    local setup = setups[kind]

    if not setup or type(devtools[setup.method]) ~= "function" then
        bridgeDebug("error", ("[pr_scriptTest] Metodo devtools ausente para %s."):format(tostring(kind)))
        notify("DevTools", "Metodo de placement indisponivel.", "error")
        returnToMainMenu()
        return
    end

    bridgeDebug("info", ("[pr_scriptTest] Iniciando %s model=%s maxSlots=%s"):format(setup.title, setup.model, setup.maxSlots))
    notify(setup.title, "LMB posiciona, setas cima/baixo ajustam altura, G encosta no chao, ENTER salva.", "inform")

    local callbackCalled = false
    local started = devtools[setup.method](setup.model, setup.maxSlots, function(result)
        callbackCalled = true
        finishDevToolsExample(setup.title, result)
    end, {
        freezePlayer = true,
        moveSpeed = 0.6,
    })

    if not started and not callbackCalled then
        bridgeDebug("error", ("[pr_scriptTest] Falha ao iniciar %s."):format(setup.title))
        notify(setup.title, "Nao foi possivel iniciar a ferramenta.", "error")
        returnToMainMenu()
    end
end

local function runDevToolsPolyzoneExample()
    local devtools = getDevTools()
    if not devtools or type(devtools.drawPolyzone3D or devtools.createPolyzone) ~= "function" then
        bridgeDebug("error", "[pr_scriptTest] DevTools polyzone indisponivel.")
        notify("DevTools Polyzone", "Modulo de polyzone indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local drawPolyzone = devtools.drawPolyzone3D or devtools.createPolyzone
    bridgeDebug("info", "[pr_scriptTest] Iniciando DevTools Polyzone.")
    notify("DevTools Polyzone", "LMB adiciona ponto, RMB desfaz, ENTER salva, BACKSPACE cancela.", "inform")

    local callbackCalled = false
    local started = drawPolyzone({
        freezePlayer = true,
        minPoints = 3,
        wallHeight = 2.5,
        moveSpeed = 0.6,
    }, function(points)
        callbackCalled = true
        finishDevToolsExample("DevTools Polyzone", points)
    end)

    if not started and not callbackCalled then
        bridgeDebug("error", "[pr_scriptTest] Falha ao iniciar DevTools Polyzone.")
        notify("DevTools Polyzone", "Nao foi possivel iniciar a ferramenta.", "error")
        returnToMainMenu()
    end
end

local function runDevToolsSphereZoneExample()
    local devtools = getDevTools()
    if not devtools or type(devtools.drawSphereZone3D or devtools.createSphereZone) ~= "function" then
        bridgeDebug("error", "[pr_scriptTest] DevTools sphere zone indisponivel.")
        notify("DevTools Sphere", "Modulo de sphere zone indisponivel.", "error")
        returnToMainMenu()
        return
    end

    local drawSphere = devtools.drawSphereZone3D or devtools.createSphereZone
    bridgeDebug("info", "[pr_scriptTest] Iniciando DevTools Sphere Zone.")
    notify("DevTools Sphere", "LMB fixa centro, RMB move centro, scroll ajusta raio, ENTER salva.", "inform")

    local callbackCalled = false
    local started = drawSphere({
        freezePlayer = true,
        radius = 2.0,
        radiusStep = 0.25,
        moveSpeed = 0.6,
    }, function(result)
        callbackCalled = true
        finishDevToolsExample("DevTools Sphere", result)
    end)

    if not started and not callbackCalled then
        bridgeDebug("error", "[pr_scriptTest] Falha ao iniciar DevTools Sphere Zone.")
        notify("DevTools Sphere", "Nao foi possivel iniciar a ferramenta.", "error")
        returnToMainMenu()
    end
end

local gizmoTestActive = false

local function cleanupGizmoTest(object)
    if pr_lib and pr_lib.fivem then
        if pr_lib.fivem.gizmo and pr_lib.fivem.gizmo.stop then
            pr_lib.fivem.gizmo.stop()
        end

        if pr_lib.fivem.drawtext and pr_lib.fivem.drawtext.hide then
            pr_lib.fivem.drawtext.hide()
        end
    end

    if object and DoesEntityExist(object) then
        DeleteObject(object)
    end

    gizmoTestActive = false
end

local function runGizmoEditorExample()
    if gizmoTestActive then
        notify("Gizmo", "Teste de gizmo ja esta aberto.", "error")
        returnToMainMenu()
        return
    end

    if not pr_lib.fivem
        or not pr_lib.fivem.gizmo
        or not pr_lib.fivem.editorCamera
        or not pr_lib.fivem.streaming
    then
        bridgeDebug("error", "[pr_scriptTest] Modulos gizmo/editorCamera/streaming indisponiveis.")
        notify("Gizmo", "Modulo de gizmo/editorCamera indisponivel.", "error")
        returnToMainMenu()
        return
    end

    CreateThread(function()
        gizmoTestActive = true

        local model = "prop_toolchest_05"
        local loaded, modelHash = pr_lib.fivem.streaming.requestModel(model, 3000)
        if not loaded then
            gizmoTestActive = false
            notify("Gizmo", "Nao foi possivel carregar o objeto de teste.", "error")
            returnToMainMenu()
            return
        end

        local ped = PlayerPedId()
        local spawnCoords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 2.0, 0.0)
        local object = CreateObjectNoOffset(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, true, true, false)
        pr_lib.fivem.streaming.releaseModel(modelHash)

        if not object or object == 0 then
            gizmoTestActive = false
            notify("Gizmo", "Falha ao criar objeto de teste.", "error")
            returnToMainMenu()
            return
        end

        SetEntityHeading(object, GetEntityHeading(ped))
        SetEntityAsMissionEntity(object, true, true)
        SetEntityCollision(object, false, false)
        FreezeEntityPosition(object, true)

        local session = pr_lib.fivem.gizmo.start(object, function()
            return true
        end, vector3(0.0, 0.0, 0.0), {
            title = "pr_bridge Gizmo Test",
            showPreview = true,
            previewTitle = "pr_bridge Gizmo Test",
            handlePrecisionToggle = true,
            allowFreeCameraToggle = true,
            restoreOnCancel = true,
            onPrecisionModeChange = function(enabled)
                bridgeDebug("info", ("[pr_scriptTest] Gizmo precisionMode=%s"):format(tostring(enabled)))
            end,
            onFinish = function(result)
                local confirmed = result and result.confirmed == true
                local coords = result and result.coords or GetEntityCoords(object)
                local rotation = result and result.rotation or GetEntityRotation(object, 2)
                bridgeDebug(confirmed and "success" or "info", ("[pr_scriptTest] Gizmo finalizado. confirm=%s reason=%s coords=%.3f %.3f %.3f rot=%.2f %.2f %.2f"):format(
                    tostring(confirmed), tostring(result and result.reason),
                    coords.x, coords.y, coords.z,
                    rotation.x, rotation.y, rotation.z
                ))

                cleanupGizmoTest(object)
                notify("Gizmo", confirmed and "Editor confirmado." or "Editor cancelado e transform restaurado.", confirmed and "success" or "inform")
                returnToMainMenu()
            end,
        })

        if not session then
            cleanupGizmoTest(object)
            notify("Gizmo", "Não foi possível iniciar a sessão modal.", "error")
            returnToMainMenu()
            return
        end

        bridgeDebug("info", "[pr_scriptTest] Gizmo modal iniciado. TAB precisão, R modo, L espaço, ENTER confirma, BACKSPACE cancela.")
        notify("Gizmo", "Editor modal iniciado. Toda a entrada agora pertence ao pr_bridge.", "inform")
    end)
end

openAceManagerMenu = function()
    if not bridgeReady() then return end

    local ACE_MANAGER_ID = "pr_scriptTest:ace_manager"

    pr_lib.registerContext({
        id = ACE_MANAGER_ID,
        title = "ACE Permissions Manager",
        menu = MENU_ID,
        options = {
            {
                title = "Verificar permissão do jogador (IsPlayerAceAllowed)",
                description = "Verifica se você ou outro jogador tem uma ACE específica.",
                icon = "circle-question",
                onSelect = function()
                    local input = pr_lib.inputDialog("Verificar Permissão ACE", {
                        { type = 'input', label = 'ID do Jogador (vazio para você)', placeholder = 'e.g. 1' },
                        { type = 'input', label = 'Permissão ACE', placeholder = 'e.g. command.admin' }
                    })
                    if not input or not input[2] or input[2] == "" then 
                        returnToMainMenu()
                        return 
                    end

                    local targetSrc = tonumber(input[1]) or GetPlayerServerId(PlayerId())
                    local aceName = input[2]

                    local allowed = pr_lib.callback.await("pr_scriptTest:server:checkPlayerAce", 5000, targetSrc, aceName)
                    notify("Verificação ACE", ("Jogador %s %s permissão %s"):format(targetSrc, allowed and "TEM" or "NÃO TEM", aceName), allowed and "success" or "error")
                    returnToMainMenu()
                end
            },
            {
                title = "Conceder Permissão (add_ace)",
                description = "Adiciona uma permissão ACE a um principal/jogador.",
                icon = "user-plus",
                onSelect = function()
                    local input = pr_lib.inputDialog("Conceder Permissão ACE", {
                        { type = 'input', label = 'Principal (ex: group.admin ou ID)', placeholder = 'group.admin ou 1' },
                        { type = 'input', label = 'Permissão ACE', placeholder = 'command.admin' },
                        { type = 'checkbox', label = 'Permitir (Desmarcado = Deny)', checked = true }
                    })
                    if not input or not input[1] or input[1] == "" or not input[2] or input[2] == "" then 
                        returnToMainMenu()
                        return 
                    end

                    local principal = tonumber(input[1]) or input[1]
                    local aceName = input[2]
                    local allow = input[3]

                    local success = pr_lib.callback.await("pr_scriptTest:server:addAce", 5000, principal, aceName, allow)
                    if success then
                        notify("Conceder ACE", ("Permissão %s concedida com sucesso para %s."):format(aceName, principal), "success")
                    else
                        notify("Conceder ACE", "Falha ao conceder permissão.", "error")
                    end
                    returnToMainMenu()
                end
            },
            {
                title = "Remover Permissão (remove_ace)",
                description = "Remove uma permissão ACE de um principal/jogador.",
                icon = "user-minus",
                onSelect = function()
                    local input = pr_lib.inputDialog("Remover Permissão ACE", {
                        { type = 'input', label = 'Principal (ex: group.admin ou ID)', placeholder = 'group.admin ou 1' },
                        { type = 'input', label = 'Permissão ACE', placeholder = 'command.admin' },
                        { type = 'checkbox', label = 'Permitir (Desmarcado = Deny)', checked = true }
                    })
                    if not input or not input[1] or input[1] == "" or not input[2] or input[2] == "" then 
                        returnToMainMenu()
                        return 
                    end

                    local principal = tonumber(input[1]) or input[1]
                    local aceName = input[2]
                    local allow = input[3]

                    local success = pr_lib.callback.await("pr_scriptTest:server:removeAce", 5000, principal, aceName, allow)
                    if success then
                        notify("Remover ACE", ("Permissão %s removida com sucesso de %s."):format(aceName, principal), "success")
                    else
                        notify("Remover ACE", "Falha ao remover permissão.", "error")
                    end
                    returnToMainMenu()
                end
            },
            {
                title = "Adicionar Principal (add_principal)",
                description = "Associa um principal filho a um pai (ex: player.1 a group.admin).",
                icon = "shield-plus",
                onSelect = function()
                    local input = pr_lib.inputDialog("Adicionar Principal", {
                        { type = 'input', label = 'Principal Filho (ex: player.1 ou ID)', placeholder = 'player.1 ou 1' },
                        { type = 'input', label = 'Principal Pai (ex: group.admin)', placeholder = 'group.admin' }
                    })
                    if not input or not input[1] or input[1] == "" or not input[2] or input[2] == "" then 
                        returnToMainMenu()
                        return 
                    end

                    local child = tonumber(input[1]) or input[1]
                    local parent = input[2]

                    local success = pr_lib.callback.await("pr_scriptTest:server:addPrincipal", 5000, child, parent)
                    if success then
                        notify("Adicionar Principal", ("Principal %s adicionado ao pai %s."):format(child, parent), "success")
                    else
                        notify("Adicionar Principal", "Falha ao associar principal.", "error")
                    end
                    returnToMainMenu()
                end
            },
            {
                title = "Remover Principal (remove_principal)",
                description = "Desassocia um principal filho de um pai.",
                icon = "shield-minus",
                onSelect = function()
                    local input = pr_lib.inputDialog("Remover Principal", {
                        { type = 'input', label = 'Principal Filho (ex: player.1 ou ID)', placeholder = 'player.1 ou 1' },
                        { type = 'input', label = 'Principal Pai (ex: group.admin)', placeholder = 'group.admin' }
                    })
                    if not input or not input[1] or input[1] == "" or not input[2] or input[2] == "" then 
                        returnToMainMenu()
                        return 
                    end

                    local child = tonumber(input[1]) or input[1]
                    local parent = input[2]

                    local success = pr_lib.callback.await("pr_scriptTest:server:removePrincipal", 5000, child, parent)
                    if success then
                        notify("Remover Principal", ("Principal %s removido do pai %s."):format(child, parent), "success")
                    else
                        notify("Remover Principal", "Falha ao desassociar principal.", "error")
                    end
                    returnToMainMenu()
                end
            }
        }
    })

    pr_lib.showContext(ACE_MANAGER_ID)
end

openStorageToolsMenu = function()
    if not bridgeReady() then return end

    pr_lib.registerContext({
        id = STORAGE_TOOLS_ID,
        title = "JSON / SQL Backup",
        menu = MENU_ID,
        options = {
            {
                title = "Salvar JSON",
                description = "Cria data/pr_bridge_json_test.json usando pr_lib.saveJson.",
                icon = "floppy-disk",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:jsonFileTest", "save")
                end
            },
            {
                title = "Ler JSON",
                description = "Confere a existencia e le o arquivo usando jsonExists/readJson.",
                icon = "file-code",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:jsonFileTest", "read")
                end
            },
            {
                title = "Atualizar JSON",
                description = "Mescla novos dados usando pr_lib.updateJson.",
                icon = "file-pen",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:jsonFileTest", "update")
                end
            },
            {
                title = "Remover conteudo JSON",
                description = "Grava null no arquivo usando pr_lib.deleteJson.",
                icon = "file-circle-xmark",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:jsonFileTest", "delete")
                end
            },
            {
                title = "Backup SQL: apenas tabelas",
                description = "Exporta somente CREATE TABLE para backups/schema_backup.sql.",
                icon = "table",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:sqlBackupTest", "schema")
                end
            },
            {
                title = "Backup SQL: apenas inserts",
                description = "Exporta somente os dados para backups/data_backup.sql.",
                icon = "database",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:sqlBackupTest", "data")
                end
            },
            {
                title = "Backup SQL: completo",
                description = "Exporta CREATE TABLE e INSERTS para backups/full_backup.sql.",
                icon = "hard-drive",
                onSelect = function()
                    TriggerServerEvent("pr_scriptTest:server:sqlBackupTest", "both")
                end
            }
        }
    })

    pr_lib.showContext(STORAGE_TOOLS_ID)
end

openMainMenu = function()
    bridgeDebug("info", "[pr_scriptTest] Abrindo menu principal /prtest.")

    local getOpenContext = pr_lib.getOpenContextMenu or pr_lib.GetOpenContextMenu
    local hideContext = pr_lib.hideContext or pr_lib.HideContext
    if type(getOpenContext) == "function" and getOpenContext() and type(hideContext) == "function" then
        hideContext(false)
    end

    local status = getPlayerStatus()
    local playerName = formatPlayerName(status.player)

    bridgeDebug("info", "[pr_scriptTest] Registrando menu principal com DUI Examples.")

    pr_lib.registerContext({
        id = MENU_ID,
        title = "pr_bridge Test",
        options = {
            {
                title = playerName ~= "" and playerName or "Player",
                description = "Dados vindos de pr_lib.framework + pr_lib.cache",
                icon = "user",
                onSelect = openDetailsMenu
            },
            {
                title = "ACE Permissions Manager",
                description = "Visualizar, conceder e remover permissões ACE/Principals.",
                icon = "shield-alert",
                onSelect = openAceManagerMenu
            },
            {
                title = "Dinheiro",
                description = ("Cash: %s | Banco: %s | Black: %s"):format(status.cash, status.bank, status.black),
                icon = "wallet",
                readOnly = true
            },
            {
                title = "Inventario",
                description = ("water: %s"):format(status.water),
                icon = "box",
                readOnly = true
            },
            {
                title = "Notify",
                description = "Envia uma notificacao pelo adapter ativo.",
                icon = "bell",
                onSelect = function()
                    notify("pr_bridge", "Notificacao enviada via pr_lib.notifications.Notify", "success")
                    bridgeDebug("success", "[pr_scriptTest] Opcao Notify executada.")
                    returnToMainMenu()
                end
            },
            {
                title = "Progress",
                description = "Testa pr_lib.progressbar com API compativel ao ox_lib.",
                icon = "spinner",
                onSelect = runProgressExample
            },
            {
                title = "Vehicle Properties",
                description = "Le e reaplica props via pr_lib.fivem.",
                icon = "car",
                onSelect = runVehiclePropertiesExample
            },
            {
                title = "Net / Cache / State",
                description = "Testa netId, cache e metadata statebag pequena.",
                icon = "network-wired",
                onSelect = runVehicleNetCacheExample
            },
            {
                title = "Asset Viewer",
                description = "Visualiza exemplos de blips, cores, markers, peds e veiculos.",
                icon = "map-location-dot",
                onSelect = openAssetViewerMenu
            },
            {
                title = "Streaming / Objects",
                description = "Carrega model e busca objetos/veiculos proximos sem pool global.",
                icon = "cube",
                onSelect = runStreamingObjectsExample
            },
            {
                title = "Streaming Interaction",
                description = "Testa interacao animada com veiculo, ped e objeto.",
                icon = "person-digging",
                onSelect = runStreamingInteractionExample
            },
            {
                title = "Interaction Vehicle",
                description = "Testa apenas veiculo: capo, porta e animacao de reparo.",
                icon = "car",
                onSelect = function()
                    runStreamingInteractionSingleExample("vehicle")
                end
            },
            {
                title = "Interaction Ped",
                description = "Testa apenas ped: distancia, heading e animacao.",
                icon = "user-round",
                onSelect = function()
                    runStreamingInteractionSingleExample("ped")
                end
            },
            {
                title = "Interaction Object",
                description = "Testa apenas objeto: offset, heading e animacao.",
                icon = "package",
                onSelect = function()
                    runStreamingInteractionSingleExample("object")
                end
            },
            {
                title = "Simple Anim",
                description = "Testa TaskPlayAnim simples com requestAnimDict.",
                icon = "person-walking",
                onSelect = runStreamingSimpleAnimExample
            },
            {
                title = "Callback / Tuning",
                description = "Testa callback await e snapshot/restore de tuning.",
                icon = "sliders",
                onSelect = runCallbackTuningExample
            },
            {
                title = "Buttons Simple",
                description = "Mostra instructional buttons sem clique de mouse.",
                icon = "keyboard",
                onSelect = function()
                    runInstructionalButtonsExample(false)
                end
            },
            {
                title = "Buttons Clickable",
                description = "Mostra instructional buttons com clique de mouse.",
                icon = "mouse-pointer-click",
                onSelect = function()
                    runInstructionalButtonsExample(true)
                end
            },
            {
                title = "DrawText",
                description = "Mostra wrapper de DrawText baseado no qbx_core.",
                icon = "message-square",
                onSelect = runDrawTextExample
            },
            {
                title = "DUI Examples",
                description = "Testa sprite, poly, builder, replace texture e render target.",
                icon = "monitor-up",
                onSelect = openDuiExamplesMenu
            },
            {
                title = "DevLaser",
                description = "Inspeciona entities com laser, drawText3d, buttons e gizmo.",
                icon = "scan-line",
                onSelect = runDevLaserExample
            },
            {
                title = "DevTools Vehicle",
                description = "Cria posicionamentos de veiculos com freecam do bridge.",
                icon = "truck",
                onSelect = function()
                    runDevToolsPlacementExample("vehicle")
                end
            },
            {
                title = "DevTools Ped",
                description = "Cria posicionamento de ped/npc com preview fantasma.",
                icon = "user-round-plus",
                onSelect = function()
                    runDevToolsPlacementExample("ped")
                end
            },
            {
                title = "DevTools Object",
                description = "Cria posicionamento de props/entities com preview fantasma.",
                icon = "package-plus",
                onSelect = function()
                    runDevToolsPlacementExample("object")
                end
            },
            {
                title = "DevTools Polyzone",
                description = "Desenha uma polyzone 3D e envia pontos no F8.",
                icon = "pentagon",
                onSelect = runDevToolsPolyzoneExample
            },
            {
                title = "DevTools Sphere",
                description = "Cria uma sphere zone com centro e raio visual.",
                icon = "circle-dot",
                onSelect = runDevToolsSphereZoneExample
            },
            {
                title = "Gizmo Editor",
                description = "Testa camera, gizmo, TAB precision e preview.",
                icon = "move-3d",
                onSelect = runGizmoEditorExample
            },
            {
                title = "Servidor",
                description = "Pede um resumo ao server usando o mesmo pr_lib.",
                icon = "server",
                onSelect = function()
                    bridgeDebug("info", "[pr_scriptTest] Solicitando status server-side.")
                    TriggerServerEvent("pr_scriptTest:server:statusRequest")
                end
            },
            {
                title = "Banco de Dados",
                description = "Executa consultas server-side usando pr_lib.db.",
                icon = "database",
                onSelect = function()
                    bridgeDebug("info", "[pr_scriptTest] Solicitando consulta DB server-side.")
                    TriggerServerEvent("pr_scriptTest:server:dbRequest")
                end
            },
            {
                title = "JSON / SQL Backup",
                description = "Testa leitura, gravacao e atualizacao JSON e os tres modos de backup SQL.",
                icon = "file-shield",
                onSelect = openStorageToolsMenu
            },
            {
                title = "Atualizar Cache",
                description = "Limpa cache local e reabre o menu.",
                icon = "rotate",
                onSelect = function()
                    refreshCache()
                    returnToMainMenu(100)
                end
            }
        }
    })

    SetTimeout(50, function()
        local shown = pr_lib.showContext(MENU_ID)
        bridgeDebug(shown == false and "error" or "success", ("[pr_scriptTest] Menu principal exibido=%s."):format(tostring(shown)))
    end)
end

pr_lib.addCommand("prtest", {
    help = "Abre o menu principal do pr_scriptTest",
}, function()
    if not bridgeReady() then return end

    bridgeDebug("info", "[pr_scriptTest] Comando /prtest executado via pr_lib.addCommand.")
    openMainMenu()
end)

pr_lib.addCommand("prtestdui", {
    help = "Abre os exemplos de DUI do pr_scriptTest",
}, function()
    if not bridgeReady() then return end

    bridgeDebug("info", "[pr_scriptTest] Comando /prtestdui executado via pr_lib.addCommand.")
    openDuiExamplesMenu()
end)

local function resolveTextUIFunctions()
    local adapter = pr_lib.textuiAdapter
    local show = pr_lib.ShowTextUI or pr_lib.showTextUI
        or (adapter and (adapter.Show or adapter.show))
    local hide = pr_lib.HideTextUI or pr_lib.hideTextUI
        or (adapter and (adapter.Hide or adapter.hide))

    return show, hide
end

pr_lib.addCommand("prtextui", {
    help = "Diagnostica o TextUI Svelte do pr_bridge",
}, function()
    local directPayload = {
        text = "[E] TEXTUI DIRETO - HOST NUI",
        position = "right-center",
        icon = "hand",
        iconColor = "#ff7900",
        debug = true,
        __resource = GetCurrentResourceName(),
    }

    TriggerEvent("pr_bridge:ui:textuiDebug", true)
    print("[pr_scriptTest:textui] stage=direct_show duration=5000ms")
    TriggerEvent("pr_bridge:ui:send", "textui:show", directPayload)

    SetTimeout(5000, function()
        print("[pr_scriptTest:textui] stage=direct_hide")
        TriggerEvent("pr_bridge:ui:send", "textui:hide")

        SetTimeout(1000, function()
            local show, hide = resolveTextUIFunctions()
            if type(show) ~= "function" then
                print("[pr_scriptTest:textui] stage=api_show error=function_not_found")
                TriggerEvent("pr_bridge:ui:textuiDebug", false)
                return
            end

            print("[pr_scriptTest:textui] stage=api_show duration=5000ms")
            local ok, err = pcall(show, "[E] TEXTUI API PR_BRIDGE", {
                position = "right-center",
                icon = "hand",
                iconColor = "#ff7900",
                debug = true,
            })

            print(("[pr_scriptTest:textui] stage=api_result ok=%s error=%s")
                :format(tostring(ok), ok and "none" or tostring(err)))

            if not ok then
                TriggerEvent("pr_bridge:ui:textuiDebug", false)
                return
            end

            SetTimeout(5000, function()
                print("[pr_scriptTest:textui] stage=api_hide")
                if type(hide) == "function" then
                    pcall(hide)
                else
                    TriggerEvent("pr_bridge:ui:send", "textui:hide")
                end

                SetTimeout(250, function()
                    TriggerEvent("pr_bridge:ui:textuiDebug", false)
                    print("[pr_scriptTest:textui] stage=complete")
                end)
            end)
        end)
    end)
end)

pr_lib.addCommand("prtextuihide", {
    help = "Fecha o teste do TextUI e desativa a telemetria",
}, function()
    local _, hide = resolveTextUIFunctions()
    if type(hide) == "function" then
        pcall(hide)
    end

    TriggerEvent("pr_bridge:ui:send", "textui:hide")
    TriggerEvent("pr_bridge:ui:textuiDebug", false)
    print("[pr_scriptTest:textui] stage=forced_hide")
end)

pr_lib.addKeybind({
    name = "pr_scriptTest_menu",
    description = "Abrir menu pr_scriptTest",
    defaultKey = "F2",
    onPressed = function()
        bridgeDebug("info", "[pr_scriptTest] Keybind F2 executado.")
        openMainMenu()
    end,
})

pr_lib.addKeybind({
    name = "pr_scriptTest_manifest_menu",
    description = "Abrir menu pr_scriptTest manifest",
    defaultKey = "F3",
    onPressed = function()
        bridgeDebug("info", "[pr_scriptTest] Keybind F3 executado.")
        TriggerEvent("pr_scriptTest:manifest:openMenu")
    end,
})

pr_lib.addKeybind({
    name = "pr_scriptTest_combo_demo",
    description = "Teste combo pr_bridge",
    defaultKey = {"CTRL", "Z ", "F1"},
    onPressed = function(self)
        local combo = self and self.currentKey or "CTRL + Z + F1"
        bridgeDebug("success", ("[pr_scriptTest] Combo executado: %s"):format(combo))
        notify("Keybind Combo", ("Combo executado: %s"):format(combo), "success")
    end,
})

RegisterNetEvent("pr_scriptTest:client:serverStatus", function(data)
    data = data or {}

    bridgeDebug("info", ("[pr_scriptTest] Resultado Server Status: %s"):format(data.message or "N/A"))
    notify("Server Status", data.message or "Resposta recebida.", "inform")
    returnToMainMenu()
end)

RegisterNetEvent("pr_scriptTest:client:dbResult", function(data)
    data = data or {}

    bridgeDebug(data.type == "error" and "error" or "info", ("[pr_scriptTest] Resultado DB: %s"):format(data.message or "N/A"))
    notify(data.title or "Banco de Dados", data.message or "Resposta recebida.", data.type or "inform")
    returnToMainMenu()
end)

RegisterNetEvent("pr_scriptTest:client:storageResult", function(data)
    data = data or {}

    bridgeDebug(data.type == "error" and "error" or "info", ("[pr_scriptTest] Resultado Storage: %s"):format(data.message or "N/A"))
    notify(data.title or "JSON / SQL Backup", data.message or "Resposta recebida.", data.type or "inform")

    SetTimeout(250, function()
        if bridgeReady() and openStorageToolsMenu then
            openStorageToolsMenu()
        end
    end)
end)

RegisterNetEvent("pr_scriptTest:client:vehiclePropertiesResult", function(data)
    data = data or {}

    bridgeDebug(data.type == "error" and "error" or "info", ("[pr_scriptTest] Resultado Vehicle Properties: %s"):format(data.message or "N/A"))
    notify(data.title or "Vehicle Properties", data.message or "Resposta recebida.", data.type or "inform")
    returnToMainMenu()
end)

RegisterNetEvent("pr_scriptTest:client:netCacheResult", function(data)
    data = data or {}

    bridgeDebug(data.type == "error" and "error" or "info", ("[pr_scriptTest] Resultado Net/Cache/State: %s"):format(data.message or "N/A"))
    notify(data.title or "Net / Cache / State", data.message or "Resposta recebida.", data.type or "inform")
    returnToMainMenu()
end)

if bridgeReady() then
    bridgeDebug("info", "[pr_scriptTest] Use /prtest ou F2 para abrir o menu de exemplo.")
end

CreateThread(function()
    Wait(1500)
    if not bridgeReady() or type(pr_lib.registerRadial) ~= "function" then return end

    pr_lib.registerRadial({
        id = "pr_scriptTest_tools",
        items = {
            { id = "prtest_notify", label = "Notificacao", icon = "bell", onSelect = function() notify("Radial", "NUI radial funcionando.", "success") end },
            { id = "prtest_progress", label = "Progress", icon = "hourglass-split", onSelect = runProgressExample },
        }
    })
    pr_lib.addRadialItem({
        { id = "prtest_menu", label = "Ferramentas", icon = "tools", menu = "pr_scriptTest_tools" },
        { id = "prtest_open", label = "Abrir Testes", icon = "flask", onSelect = function() openMainMenu() end },
    })
    bridgeDebug("success", "[pr_scriptTest] Radial registrado. Use F1.")
end)