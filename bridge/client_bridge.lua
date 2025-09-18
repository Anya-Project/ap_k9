Framework = {}
ESX = nil
QBCore = nil

CreateThread(function()
    if Config.Framework == 'autodetect' then
        if GetResourceState('es_extended') == 'started' then
            Config.Framework = 'esx'
            TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        elseif GetResourceState('qb-core') == 'started' then
            Config.Framework = 'qb'
            QBCore = exports['qb-core']:GetCoreObject()
        end
    end
end)

function Framework.GetPlayerData()
    local playerData
    if Config.Framework == 'esx' and ESX then
        playerData = ESX.GetPlayerData()
    elseif Config.Framework == 'qb' and QBCore then
        playerData = QBCore.Functions.GetPlayerData()
    end
    return playerData
end

function Framework.ShowNotification(message, type)
    if type == 'error' then
        lib.notify({title = 'K9', description = message, type = 'error'})
    elseif type == 'success' then
        lib.notify({title = 'K9', description = message, type = 'success'})
    else
        lib.notify({title = 'K9', description = message, type = 'inform'})
    end
end
