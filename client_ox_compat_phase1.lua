local ox = pr_lib.ox
local testZone

local required = {
    "alertDialog", "setClipboard", "registerContext", "showContext", "hideContext",
    "inputDialog", "registerMenu", "showMenu", "hideMenu", "notify",
    "progressBar", "progressCircle", "progressActive", "cancelProgress",
    "addRadialItem", "removeRadialItem", "registerRadial", "skillCheck",
    "cancelSkillCheck", "showTextUI", "hideTextUI", "isTextUIOpen",
}

local function notify(description, kind)
    ox.notify({
        title = "Compatibilidade ox - etapa 1",
        description = description,
        type = kind or "success",
    })
end

local function verify()
    assert(type(ox) == "table", "pr_lib.ox nao foi criado")
    assert(ox.bridge == "pr_bridge", "compatibilidade nao aponta para pr_bridge")
    assert(type(pr_lib.ox_target) == "table", "pr_lib.ox_target nao foi criado")

    for index = 1, #required do
        local name = required[index]
        assert(type(ox[name]) == "function", ("funcao ausente: %s"):format(name))
    end

    local targetRequired = {
        "addGlobalOption", "removeGlobalOption", "addGlobalObject", "removeGlobalObject",
        "addGlobalPed", "removeGlobalPed", "addGlobalPlayer", "removeGlobalPlayer",
        "addGlobalVehicle", "removeGlobalVehicle", "addModel", "removeModel",
        "addEntity", "removeEntity", "addLocalEntity", "removeLocalEntity",
        "addSphereZone", "addBoxZone", "addPolyZone", "removeZone",
        "disableTargeting",
    }

    for index = 1, #targetRequired do
        local name = targetRequired[index]
        assert(type(ox.target[name]) == "function", ("target ausente: %s"):format(name))
    end

    return true
end

local function createTargetTest()
    if testZone then ox.target:removeZone(testZone); testZone = nil end

    local coords = GetEntityCoords(PlayerPedId())
    testZone = ox.target:addSphereZone({
        name = "pr_ox_compat_phase1_zone",
        coords = coords,
        radius = 1.5,
        debug = true,
        drawSprite = true,
        options = {
            {
                name = "pr_ox_compat_phase1_action",
                label = "[Compat] Acionar target",
                icon = "fa-solid fa-check",
                distance = 2.5,
                onSelect = function()
                    notify("Target ox_target executado pelo pr_bridge.")
                end,
            },
        },
    })

    notify(("Zona de target criada (id %s). Use o target neste ponto."):format(tostring(testZone)))
end

local function openTestMenu()
    verify()

    ox.registerContext({
        id = "pr_ox_compat_phase1",
        title = "Compatibilidade ox - etapa 1",
        options = {
            {
                title = "AlertDialog",
                onSelect = function()
                    CreateThread(function()
                        local result = ox.alertDialog({
                            header = "Teste AlertDialog",
                            content = "Esta janela foi chamada por lib.alertDialog.",
                            centered = true,
                            cancel = true,
                        })
                        notify("Retorno do AlertDialog: " .. tostring(result), "inform")
                    end)
                end,
            },
            {
                title = "InputDialog e Clipboard",
                onSelect = function()
                    CreateThread(function()
                        local values = ox.inputDialog("Teste InputDialog", {
                            { type = "input", label = "Texto", default = "pr_bridge", required = true },
                        })
                        if values and values[1] then
                            ox.setClipboard(tostring(values[1]))
                            notify("Texto copiado: " .. tostring(values[1]))
                        end
                    end)
                end,
            },
            {
                title = "ProgressBar",
                onSelect = function()
                    CreateThread(function()
                        local result = ox.progressBar({ duration = 1800, label = "TESTANDO PROGRESSBAR", canCancel = true })
                        notify("ProgressBar: " .. tostring(result), result and "success" or "error")
                    end)
                end,
            },
            {
                title = "ProgressCircle",
                onSelect = function()
                    CreateThread(function()
                        local result = ox.progressCircle({ duration = 1800, label = "TESTANDO PROGRESSCIRCLE", canCancel = true })
                        notify("ProgressCircle: " .. tostring(result), result and "success" or "error")
                    end)
                end,
            },
            {
                title = "SkillCheck",
                onSelect = function()
                    CreateThread(function()
                        local result = ox.skillCheck({ "easy", "medium" }, { "w", "a", "s", "d" })
                        notify("SkillCheck: " .. tostring(result), result and "success" or "error")
                    end)
                end,
            },
            {
                title = "TextUI",
                onSelect = function()
                    ox.showTextUI("[E] TextUI compativel", { icon = "fa-solid fa-flask" })
                    SetTimeout(2500, ox.hideTextUI)
                end,
            },
            {
                title = "Criar zona ox_target aqui",
                description = "Registra uma zona usando lib.target:addSphereZone.",
                onSelect = createTargetTest,
            },
            {
                title = "Adicionar item radial",
                onSelect = function()
                    ox.addRadialItem({
                        id = "pr_ox_compat_radial",
                        label = "Compat ox",
                        icon = "flask",
                        onSelect = function() notify("Item radial compativel acionado.") end,
                    })
                    notify("Item adicionado ao radial. Abra pela tecla configurada.")
                end,
            },
        },
    })

    ox.showContext("pr_ox_compat_phase1")
end

RegisterCommand("pr_ox_compat_test", openTestMenu, false)
RegisterCommand("pr_ox_compat_cleanup", function()
    if testZone then ox.target:removeZone(testZone); testZone = nil end
    ox.removeRadialItem("pr_ox_compat_radial")
    notify("Recursos temporarios removidos.", "inform")
end, false)

AddEventHandler("onResourceStop", function(resource)
    if resource ~= GetCurrentResourceName() then return end
    if testZone then ox.target:removeZone(testZone) end
end)
