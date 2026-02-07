
local Config = require('config')

RegisterCommand('{{resourceName}}', function()
    print('[{{displayName}}] Comando executado')
end, false)