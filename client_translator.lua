-- =========================================================================
-- CLIENT-SIDE TRADUÇÃO DO MENU (AMBIENTE DE TESTE)
-- =========================================================================

local pr_lib = nil

-- Função para garantir que a biblioteca pr_lib (bridge) está carregada
local function getBridge()
    if pr_lib then return pr_lib end
    if _G and _G.pr_lib then
        pr_lib = _G.pr_lib
        return pr_lib
    end

    local ok, exportedLib = pcall(function()
        return exports.pr_bridge:getLib()
    end)

    if ok and exportedLib then
        pr_lib = exportedLib
        if _G then _G.pr_lib = exportedLib end
        return pr_lib
    end

    return nil
end

-- Função para obter os dados do jogador de forma segura via pr_lib ou fallback
local function getPlayerData()
    local bridge = getBridge()
    local player = {}

    if bridge and bridge.cache and bridge.cache.GetPlayer then
        player = bridge.cache.GetPlayer(1000) or {}
    end

    local firstName = player.firstName or (player.charinfo and player.charinfo.firstname) or "N/A"
    local lastName = player.lastName or (player.charinfo and player.charinfo.lastname) or "N/A"
    local dob = player.dob or (player.charinfo and player.charinfo.birthdate) or "N/A"
    local age = dob
    local nationality = player.nationality or (player.charinfo and player.charinfo.nationality) or "N/A"

    return {
        firstName = firstName,
        lastName = lastName,
        age = age,
        nationality = nationality
    }
end

-- Função para abrir o menu de teste
local function OpenTestMenu(targetLang)
    targetLang = targetLang or "pt"
    local playerData = getPlayerData()

    if playerData.firstName == "N/A" then
        playerData.firstName = "Bruno"
        playerData.lastName = "Silva"
        playerData.age = "25"
        playerData.nationality = "Brasileira"
    end

    local menuData = {
        id = "menu_translator_test",
        title = "Menu com tradutor",
        options = {
            {
                title = "Nome",
                description = playerData.firstName,
                icon = "user",
                onSelect = function()
                    pr_lib.notifications.Notify({
                        title = "Perfil do Cidadão",
                        description = "Este menu exibe as credenciais de identificação do cidadão no servidor. Qualquer alteração ou erro cadastral deve ser reportado à prefeitura local imediatamente!",
                        type = "info",
                        lang = targetLang
                    })
                end
            },
            {
                title = "Sobrenome",
                description = playerData.lastName,
                icon = "id-card",
                onSelect = function()
                    pr_lib.notifications.Notify({
                        title = "Perfil do Cidadão",
                        description = "Você está visualizando o sobrenome cadastrado no sistema federal. Lembre-se de portar seus documentos sempre que estiver dirigindo pelas vias públicas.",
                        type = "info",
                        lang = targetLang
                    })
                end
            },
            {
                title = "Idade",
                description = playerData.age,
                icon = "calendar-days",
                onSelect = function()
                    pr_lib.notifications.Notify({
                        title = "Idade e Nascimento",
                        description = "O registro indica que você nasceu e vive nesta cidade. O cálculo da sua idade é feito de forma automática com base no ano de nascimento registrado na sua ficha criminal e de identidade.",
                        type = "info",
                        lang = targetLang
                    })
                end
            },
            {
                title = "Nacionalidade",
                description = playerData.nationality,
                icon = "earth-americas",
                onSelect = function()
                    pr_lib.notifications.Notify({
                        title = "Documento de Nacionalidade",
                        description = "A nacionalidade declarada concede a você todos os direitos constitucionais do estado de San Andreas, incluindo o porte civil de armas e o direito de adquirir propriedades legalizadas.",
                        type = "warning",
                        lang = targetLang
                    })
                end
            },
            {
                title = "seja bem vindo(a) a cidade teste!",
                icon = "face-smile",
                iconColor = "#5db6e5",
                onSelect = function()
                    pr_lib.notifications.Notify({
                        title = "Mensagem de Boas-vindas",
                        description = "Seja muito bem-vindo à nossa cidade de testes! Este script foi desenvolvido como um exemplo de tradução automática dinâmica em tempo real para múltiplos idiomas usando a API pública gratuita do Google Translate.",
                        type = "success",
                        lang = targetLang
                    })
                end
            }
        }
    }

    -- Traduz e exibe o menu usando a API global do pr_bridge
    local translatedMenu = pr_lib.translator.translateMenu(menuData, targetLang)

    pr_lib.registerContext(translatedMenu)
    pr_lib.showContext(translatedMenu.id)
end

RegisterCommand("testtranslator", function(source, args)
    if not getBridge() or not pr_lib.translator then
        print("[pr_scriptTest] Translator API nao carregou no client.")
        return
    end
    local targetLang = args[1] or "pt"
    OpenTestMenu(targetLang:lower())
end, false)

-- NUI
local function OpenProfileNUI(targetLang)
    local playerData = getPlayerData()

    if playerData.firstName == "N/A" then
        playerData.firstName = "Bruno"
        playerData.lastName = "Silva"
        playerData.age = "25"
        playerData.nationality = "Brasileira"
    end

    local rawLabels = {
        title = "Perfil do Cidadão",
        nameLabel = "Nome",
        lastNameLabel = "Sobrenome",
        ageLabel = "Idade",
        nationalityLabel = "Nacionalidade",
        welcomeMessage = "seja bem vindo(a) a cidade teste!",
        closeBtnLabel = "Fechar"
    }

    local stringsToTranslate = {
        rawLabels.title,
        rawLabels.nameLabel,
        rawLabels.lastNameLabel,
        rawLabels.ageLabel,
        rawLabels.nationalityLabel,
        rawLabels.welcomeMessage,
        rawLabels.closeBtnLabel
    }

    print(("[Translator] Solicitando traduções da NUI para o idioma '%s'..."):format(targetLang))

    -- Usa pr_lib.translator.translateBatch
    local translated = pr_lib.translator.translateBatch(stringsToTranslate, targetLang)

    local labels = rawLabels
    if type(translated) == "table" and #translated > 0 then
        labels = {
            title = translated[1] or rawLabels.title,
            nameLabel = translated[2] or rawLabels.nameLabel,
            lastNameLabel = translated[3] or rawLabels.lastNameLabel,
            ageLabel = translated[4] or rawLabels.ageLabel,
            nationalityLabel = translated[5] or rawLabels.nationalityLabel,
            welcomeMessage = translated[6] or rawLabels.welcomeMessage,
            closeBtnLabel = translated[7] or rawLabels.closeBtnLabel
        }
        print("[Translator] NUI traduzida com sucesso via pr_bridge!")
    else
        print("[Translator] Falha ao traduzir NUI, exibindo textos originais.")
    end

    SendNUIMessage({
        action = "openUI",
        labels = labels,
        player = playerData
    })
    
    SetNuiFocus(true, true)
end

RegisterNUICallback('closeNui', function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterCommand("testnui", function(source, args)
    if not getBridge() or not pr_lib.translator then
        print("[pr_scriptTest] Translator API nao carregou no client.")
        return
    end
    local targetLang = args[1] or "pt"
    OpenProfileNUI(targetLang:lower())
end, false)
