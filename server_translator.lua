-- =========================================================================
-- SISTEMA DE TRADUÇÃO AUTOMÁTICA (SERVER-SIDE TEST)
-- =========================================================================

-- Teste opcional do tradutor do lado do servidor
RegisterCommand("testtranslatordeservidor", function(source, args)
    if not pr_lib or not pr_lib.translator then
        print("[pr_scriptTest] Translator API nao carregou no servidor.")
        return
    end

    local text = args[1] or "Olá, seja bem-vindo ao servidor!"
    local targetLang = args[2] or "en"

    pr_lib.translator.translateText(text, targetLang, function(translated)
        print(("[Translator Server Test] '%s' -> '%s' (%s)"):format(text, translated, targetLang))
    end)
end, true)
