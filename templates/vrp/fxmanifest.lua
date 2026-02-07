fx_version 'cerulean'
game 'gta5'

author '{{author}}'
description '{{description}}'
version '1.0.0'

shared_script '@ox_lib/init.lua'
shared_script 'config.lua'

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}

dependencies {
    'ox_lib',
    'vrp'
}