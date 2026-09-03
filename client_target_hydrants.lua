local HYDRANT_MODELS = {
	"prop_fire_hydrant_1",
	"prop_fire_hydrant_2",
	"prop_fire_hydrant_3",
	"prop_fire_hydrant_4",
}

local PR_TARGET_OPTION = "pr_scriptTest:hydrant:gizmo:pr_bridge"
local OX_TARGET_OPTION = "pr_scriptTest:hydrant:gizmo:ox_target"
local editingEntity = 0
local originalTransform

local function sendNotify(description, notifyType)
	if not pr_lib or type(pr_lib.Notify) ~= "function" then
		print(("[pr_scriptTest:hydrant] %s"):format(description))
		return
	end

	pr_lib.Notify({
		title = "Target + Gizmo",
		description = description,
		type = notifyType or "inform",
		duration = 5000,
	})
end

local function stopEditor(restore)
	local entity = editingEntity

	if pr_lib and pr_lib.gizmo and pr_lib.gizmo.stop then
		pr_lib.gizmo.stop()
	end

	if entity ~= 0 and DoesEntityExist(entity) then
		if restore and originalTransform then
			local coords = originalTransform.coords
			local rotation = originalTransform.rotation

			SetEntityCoordsNoOffset(entity, coords.x, coords.y, coords.z, false, false, false)
			SetEntityRotation(entity, rotation.x, rotation.y, rotation.z, 2, true)
		end

		FreezeEntityPosition(entity, true)
	end

	editingEntity = 0
	originalTransform = nil
end

local function requestEntityControl(entity)
	if not NetworkGetEntityIsNetworked(entity) or NetworkHasControlOfEntity(entity) then
		return true
	end

	NetworkRequestControlOfEntity(entity)
	local timeout = GetGameTimer() + 750

	while not NetworkHasControlOfEntity(entity) and GetGameTimer() < timeout do
		Wait(0)
		NetworkRequestControlOfEntity(entity)
	end

	return NetworkHasControlOfEntity(entity)
end

local function openHydrantGizmo(entity)
	if editingEntity ~= 0 then
		sendNotify("Já existe um hidrante sendo editado.", "error")
		return
	end

	if not entity or entity == 0 or not DoesEntityExist(entity) or GetEntityType(entity) ~= 3 then
		sendNotify("O target não retornou um hidrante válido.", "error")
		return
	end

	if not pr_lib.gizmo or type(pr_lib.gizmo.start) ~= "function" then
		sendNotify("O módulo de gizmo do pr_bridge não está disponível.", "error")
		return
	end

	if not requestEntityControl(entity) then
		sendNotify("Sem controle de rede; a edição será apenas local.", "warning")
	end

	editingEntity = entity
	originalTransform = {
		coords = GetEntityCoords(entity),
		rotation = GetEntityRotation(entity, 2),
	}

	FreezeEntityPosition(entity, true)
	local session = pr_lib.gizmo.start(entity, function()
		return DoesEntityExist(entity)
	end, vector3(0.0, 0.0, 0.0), {
		title = "Hidrante selecionado pelo Target",
		showPreview = true,
		previewTitle = "Hidrante selecionado pelo Target",
		editorCameraRadius = 2.0,
		handlePrecisionToggle = true,
		restoreOnCancel = true,
		onFinish = function(result)
			if result and result.confirmed then
				local coords, rotation = result.coords, result.rotation
				print(("[pr_scriptTest:hydrant] confirmado entity=%s coords=%.3f, %.3f, %.3f rot=%.2f, %.2f, %.2f"):format(
					entity, coords.x, coords.y, coords.z, rotation.x, rotation.y, rotation.z
				))
				stopEditor(false)
				sendNotify("Posição confirmada localmente. Confira as coordenadas no console F8.", "success")
			else
				stopEditor(false)
				sendNotify("Edição cancelada; posição original restaurada pelo gizmo.", "inform")
			end
		end,
	})

	if not session then
		stopEditor(true)
		sendNotify("Não foi possível abrir a sessão do gizmo.", "error")
		return
	end

	sendNotify("Gizmo modal aberto. ENTER confirma, BACKSPACE cancela e TAB alterna a precisão.", "inform")
end

local function createTargetOption(name, label, color)
	return {
		name = name,
		icon = "fa-solid fa-arrows-up-down-left-right",
		iconColor = color,
		label = label,
		distance = 2.5,
		canInteract = function(entity)
			return editingEntity == 0 and entity ~= 0 and DoesEntityExist(entity) and GetEntityType(entity) == 3
		end,
		onSelect = function(data)
			local entity = data and data.entity
			SetTimeout(100, function()
				openHydrantGizmo(entity)
			end)
		end,
	}
end

local function auditPrBridgeModels()
	if type(pr_lib.target.inspectModels) ~= "function" then
		print("^1[pr_scriptTest:hydrant][pr_bridge] inspectModels nao esta disponivel.^0")
		return
	end

	local audit = pr_lib.target.inspectModels(HYDRANT_MODELS)
	for i = 1, #audit do
		local entry = audit[i]
		print(("^3[pr_scriptTest:hydrant][pr_bridge] modelo=%s hash=%s opcoes=%s nomes=%s^0"):format(
			tostring(entry.input), tostring(entry.hash), tostring(entry.count), table.concat(entry.names or {}, ",")
		))
	end
end

local function startNearbyHydrantAudit()
	local hashes = {}
	for i = 1, #HYDRANT_MODELS do hashes[joaat(HYDRANT_MODELS[i])] = HYDRANT_MODELS[i] end

	CreateThread(function()
		local lastEntity = 0
		while true do
			Wait(1000)
			local playerCoords = GetEntityCoords(PlayerPedId())
			local closestEntity, closestDistance, closestModel = 0, 8.0, nil
			local objects = GetGamePool("CObject")

			for i = 1, #objects do
				local entity = objects[i]
				local model = DoesEntityExist(entity) and GetEntityModel(entity) or 0
				if hashes[model] then
					local distance = #(playerCoords - GetEntityCoords(entity))
					if distance < closestDistance then
						closestEntity, closestDistance, closestModel = entity, distance, model
					end
				end
			end

			if closestEntity ~= lastEntity then
				lastEntity = closestEntity
				if closestEntity ~= 0 then
					print(("^5[pr_scriptTest:hydrant][probe] entity=%s modelo=%s hash=%s distancia=%.2f^0"):format(
						tostring(closestEntity), tostring(hashes[closestModel]), tostring(closestModel), closestDistance
					))
				end
			end
		end
	end)
end

CreateThread(function()
	while not pr_lib or not pr_lib.target do Wait(100) end

	if type(pr_lib.target.addModel) ~= "function" then
		print("^1[pr_scriptTest:hydrant][pr_bridge] pr_lib.target.addModel nao esta disponivel.^0")
		return
	end

	local prRegistered = pr_lib.target.addModel(HYDRANT_MODELS, {
		createTargetOption(PR_TARGET_OPTION, "[PR] Abrir Gizmo no hidrante", "#ff6b22"),
	})
	print(("^2[pr_scriptTest:hydrant][pr_bridge] addModel retorno=%s^0"):format(tostring(prRegistered)))
	auditPrBridgeModels()

	if GetResourceState("ox_target"):find("start") then
		local oxOk, oxError = pcall(function()
			exports.ox_target:addModel(HYDRANT_MODELS, {
				createTargetOption(OX_TARGET_OPTION, "[OX] Abrir Gizmo no hidrante", "#22aaff"),
			})
		end)
		if oxOk then
			print("^2[pr_scriptTest:hydrant][ox_target] addModel executado com sucesso.^0")
		else
			print(("^1[pr_scriptTest:hydrant][ox_target] addModel falhou: %s^0"):format(tostring(oxError)))
		end
	else
		print("^3[pr_scriptTest:hydrant][ox_target] recurso nao iniciado; teste ignorado.^0")
	end

	startNearbyHydrantAudit()
end)

AddEventHandler("onResourceStop", function(resourceName)
	if resourceName ~= GetCurrentResourceName() then return end
	if editingEntity ~= 0 then stopEditor(true) end

	if pr_lib and pr_lib.target and type(pr_lib.target.removeModel) == "function" then
		pr_lib.target.removeModel(HYDRANT_MODELS, PR_TARGET_OPTION)
	end

	if GetResourceState("ox_target"):find("start") then
		pcall(function()
			exports.ox_target:removeModel(HYDRANT_MODELS, OX_TARGET_OPTION)
		end)
	end
end)