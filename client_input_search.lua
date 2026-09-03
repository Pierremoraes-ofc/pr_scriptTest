local function buildOptions()
	local options = {
		{ value = "police", label = "Polícia", description = "Departamento policial", keywords = { "lspd", "seguranca" } },
		{ value = "mechanic", label = "Mecânica", description = "Oficina de veículos", keywords = { "motor", "carro" } },
		{ value = "ambulance", label = "Paramédico", description = "Atendimento médico", keywords = { "ems", "hospital" } },
	}

	for index = 1, 40 do
		options[#options + 1] = {
			value = ("option_%02d"):format(index),
			label = ("Opção de teste %02d"):format(index),
			description = ("Registro pesquisável número %02d"):format(index),
		}
	end

	return options
end

RegisterCommand("pr_input_search_test", function()
	CreateThread(function()
		local options = buildOptions()
		local result = pr_lib.inputDialog("Teste do buscador", {
			{
				type = "select",
				label = "Busca simples",
				description = "Teste por Polícia, policia, LSPD, mechanic ou pelo valor.",
				searchable = true,
				searchPlaceholder = "Buscar emprego...",
				options = options,
				required = true,
			},
			{
				type = "multi-select",
				label = "Busca múltipla",
				description = "O buscador deve filtrar sem remover escolhas anteriores.",
				searchable = true,
				searchPlaceholder = "Buscar várias opções...",
				maxSelectedValues = 3,
				options = options,
			},
		}, {
			allowCancel = true,
			size = "md",
		})

		pr_lib.notify({
			title = "Busca do InputDialog",
			description = result and "Teste confirmado. Confira os valores no F8." or "Teste cancelado.",
			type = result and "success" or "inform",
		})

		if result then
			print(("[pr_scriptTest:input] select=%s multi=%s"):format(
				tostring(result[1]),
				json.encode(result[2] or {})
			))
		end
	end)
end, false)