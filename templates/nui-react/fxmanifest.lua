fx_version 'cerulean'
game 'gta5'

author '{{author}}'
description '{{description}}'
version '1.0.0'

-- Configuração compartilhada
shared_script '@ox_lib/init.lua'
shared_script 'config.lua'

-- Scripts do cliente
client_scripts {
    'client/**/*.lua'
}

-- Scripts do servidor
server_scripts {
    'server/**/*.lua'
}

-- Arquivos NUI
ui_page 'web/build/index.html'

files {
    'web/build/index.html',
    'web/build/**/*',
    'web/public/**/*'
}

-- Dependências
dependencies {
    'ox_lib'
}