fx_version 'cerulean'
game 'gta5'

author '{{author}}'
description '{{description}} - Sistema Customizado'
version '1.0.0'

shared_script '@ox_lib/init.lua'
shared_script 'config.lua'

client_scripts {
    'lib/client/utils.lua',
    'client/main.lua'
}

server_scripts {
    'lib/server/utils.lua',
    'server/main.lua'
}

dependencies {
    'ox_lib'
}