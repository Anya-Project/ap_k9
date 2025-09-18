local function SendToDiscord(embed)
    if not Config.Webhook.Enabled or Config.Webhook.URL == "WEBHOOK_URL" then return end
    PerformHttpRequest(Config.Webhook.URL, function(err, text, headers) end, 'POST', json.encode({username = Config.Webhook.BotName, avatar_url = Config.Webhook.BotAvatar, embeds = {embed}}), { ['Content-Type'] = 'application/json' })
end

RegisterCommand(Config.Command, function(source, args, raw)
    local source = source
    local job = Framework.GetPlayerJob(source)
    local requiredJob = Config.PoliceJobName[Config.Framework]

    if not job or string.lower(job) ~= string.lower(requiredJob) then
        TriggerClientEvent('ox_lib:notify', source, {title='K9 System', description=Config.Locales.not_a_cop, type='error'})
        return
    end

    if Config.Permissions.Enabled then
        if Config.Permissions.Method == 'grade' then
            local playerGrade = Framework.GetPlayerGrade(source)
            if playerGrade < Config.Permissions.RequiredGrade then
                TriggerClientEvent('ox_lib:notify', source, {title='K9 System', description=Config.Locales.no_permission_rank, type='error'})
                return
            end
        elseif Config.Permissions.Method == 'ace' then
            if not IsPlayerAceAllowed(source, Config.Permissions.AcePermission) then
                TriggerClientEvent('ox_lib:notify', source, {title='K9 System', description=Config.Locales.no_permission_ace, type='error'})
                return
            end
        end
    end

    local dogToSpawn = Config.ActiveDogBreed
    if Config.DogModels[dogToSpawn] then
        TriggerClientEvent('ap_k9:client:toggleDog', source, dogToSpawn)
        local officerName = Framework.GetPlayerName(source)
        local embed = {
            title = "Unit K9 Dikerahkan",
            color = 3447003,
            fields = {
                { name = "Nama Polisi", value = officerName, inline = true },
                { name = "Jenis Anjing", value = Config.DogModels[dogToSpawn].name, inline = true }
            },
            footer = { text = "Waktu Pengerahan" },
            timestamp = os.date("!%Y-%m-%dT%H:%M:%S.000Z")
        }
        SendToDiscord(embed)
    else
        print(('[ap_k9] ERROR: Config.ActiveDogBreed ("%s") tidak valid!'):format(dogToSpawn))
    end
end, false)

RegisterNetEvent('ap_k9:server:targetKilled', function(targetIsPlayer, targetData)
    local source = source
    local officerName = Framework.GetPlayerName(source)
    local targetName = "Warga Sipil (NPC)"

    if targetIsPlayer then
        local targetNetId = tonumber(targetData)
        if targetNetId and targetNetId > 0 then
            local targetSource = NetworkGetPlayerFromNetworkId(targetNetId)
            if targetSource and targetSource ~= -1 then
                targetName = Framework.GetPlayerName(targetSource)
            else
                targetName = "Pemain (Offline)"
            end
        end
    else
        targetName = targetData or "Warga Sipil (NPC)"
    end

    local embed = {
        title = "Target K9 Dilumpuhkan",
        color = 15158332,
        fields = {
            { name = "Nama Polisi", value = officerName, inline = true },
            { name = "Nama Target", value = targetName, inline = true }
        },
        footer = { text = "Waktu Insiden" },
        timestamp = os.date("!%Y-%m-%dT%H:%M:%S.000Z")
    }
    SendToDiscord(embed)
end)
