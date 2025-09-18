fx_version 'cerulean'
game 'gta5'
author 'AProject'
description 'Police Dog Script for QBCore'
version '1.0.0'

lua54 'yes'

shared_script '@ox_lib/init.lua'

shared_script 'config.lua'

client_scripts {
    'bridge/client_bridge.lua',
    'client/commands.lua',
    'client/menu.lua',
    'client/main.lua'
}

server_scripts {
    'bridge/server_bridge.lua',
    'server/main.lua'
}