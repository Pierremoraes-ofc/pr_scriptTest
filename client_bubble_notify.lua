local lastBubbleId = nil

local function nearestPlayer(maxDistance)
    local myPed = PlayerPedId()
    local myCoords = GetEntityCoords(myPed)
    local selected, selectedDistance

    for _, playerId in ipairs(GetActivePlayers()) do
        if playerId ~= PlayerId() then
            local ped = GetPlayerPed(playerId)
            if ped > 0 and DoesEntityExist(ped) then
                local distance = #(myCoords - GetEntityCoords(ped))
                if distance <= maxDistance and (not selectedDistance or distance < selectedDistance) then
                    selected = playerId
                    selectedDistance = distance
                end
            end
        end
    end

    return selected, selectedDistance
end

pr_lib.addCommand("pr_bubble_test", {
    help = "Mostra um notify em balao acima do proprio personagem",
}, function()
    lastBubbleId = pr_lib.notifyBubble({
        title = "PR BRIDGE",
        description = "O balão cresce conforme o conteúdo e quebra automaticamente.\\nEsta é uma nova linha controlada.",
        type = "warning",
        icon = "chat-dots-fill",
        duration = 8000,
        maxDistance = 25,
    })
    print(("[pr_scriptTest:bubble] proprio id=%s"):format(tostring(lastBubbleId)))
end)

pr_lib.addCommand("pr_bubble_all", {
    help = "Mostra para todos um balao ancorado no seu personagem",
}, function()
    lastBubbleId = pr_lib.notifyBubble({
        title = "VISÍVEL PARA TODOS",
        description = "Todos estão vendo este balão acima do meu personagem.",
        visibility = "all",
        icon = "people-fill",
        color = "#a855f7",
        duration = 10000,
        maxDistance = 35,
    })
    print(("[pr_scriptTest:bubble] global id=%s"):format(tostring(lastBubbleId)))
end)
pr_lib.addCommand("pr_bubble_nearby", {
    help = "Mostra um balao acima do player mais proximo",
}, function()
    local playerId, distance = nearestPlayer(15.0)
    if not playerId then
        print("^1[pr_scriptTest:bubble] Nenhum player encontrado em 15 metros.^0")
        return
    end

    lastBubbleId = pr_lib.notifyBubble({
        title = "PLAYER PRÓXIMO",
        description = ("Distância: %.1f m"):format(distance),
        playerId = playerId,
        icon = "person-fill",
        color = "#22c55e",
        duration = 8000,
    })
    print(("[pr_scriptTest:bubble] player=%s id=%s"):format(playerId, tostring(lastBubbleId)))
end)

pr_lib.addCommand("pr_bubble_hide", {
    help = "Fecha o ultimo balao criado pelo teste",
}, function()
    if lastBubbleId then
        pr_lib.hideNotifyBubble(lastBubbleId)
        lastBubbleId = nil
    end
end)