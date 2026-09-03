local function notifyResult(success)
    local payload = {
        title = "Teste de habilidade",
        description = success and "Todas as etapas foram concluídas." or "Falhou ou cancelou o teste.",
        type = success and "success" or "error",
    }

    if type(pr_lib.notify) == "function" then
        pr_lib.notify(payload)
    elseif type(pr_lib.notify) == "table" then
        local fn = pr_lib.notify.Notify or pr_lib.notify.notify
        if type(fn) == "function" then fn(payload) end
    end
end

local function runSkillCheckTest(position)
    local skillCheck = pr_lib.skillCheck
        or (pr_lib.minigame and (pr_lib.minigame.SkillCheck or pr_lib.minigame.skillCheck))

    if type(skillCheck) ~= "function" then
        print("^1[pr_scriptTest:skillcheck] API skillCheck nao encontrada.^0")
        return
    end

    print("^3[pr_scriptTest:skillcheck] Iniciando easy > medium > hard. ESC cancela.^0")
    local success = skillCheck({ "easy", "medium", "hard" }, { "w", "a", "s", "d" }, {
        label = "TESTE PR_BRIDGE",
        timeout = 45000,
        position = position,
    })
    print(("[pr_scriptTest:skillcheck] resultado=%s"):format(tostring(success)))
    notifyResult(success)
end

pr_lib.addCommand("pr_skillcheck_test", {
    help = "Testa o minigame nativo/skillCheck do pr_bridge",
}, function()
    runSkillCheckTest(nil)
end)

pr_lib.addCommand("pr_skillcheck_top_test", {
    help = "Testa o skillCheck na parte superior da tela",
}, function()
    runSkillCheckTest("top")
end)

pr_lib.addCommand("pr_skillcheck_bottom_test", {
    help = "Testa o skillCheck na parte inferior da tela",
}, function()
    runSkillCheckTest("bottom")
end)

RegisterCommand("pr_skillcheck_cancel", function()
    local cancel = pr_lib.cancelSkillCheck
        or (pr_lib.minigame and (pr_lib.minigame.CancelSkillCheck or pr_lib.minigame.cancelSkillCheck))
    if type(cancel) == "function" then cancel() end
end, false)