local Config = require('config')

local isNUIOpen = false

local function OpenNUI()
    if not isNUIOpen then
        isNUIOpen = true
        SetNuiFocus(true, true)
        SendNUIMessage({
            action = 'setVisible',
            data = { visible = true }
        })
        
        SendNUIMessage({
            action = 'showMenu',
            data = {
                title = Config.DisplayName,
                items = {
                    {id = '1', label = 'Opção 1'},
                    {id = '2', label = 'Opção 2'}
                }
            }
        })
    end
end

local function CloseNUI()
    if isNUIOpen then
        isNUIOpen = false
        SetNuiFocus(false, false)
        SendNUIMessage({
            action = 'setVisible',
            data = { visible = false }
        })
    end
end

local function ToggleNUI()
    if isNUIOpen then
        CloseNUI()
    else
        OpenNUI()
    end
end

RegisterNUICallback('closeMenu', function(data, cb)
    CloseNUI()
    cb('ok')
end)

RegisterNUICallback('selectItem', function(data, cb)
    lib.notify({
        title = Config.DisplayName,
        description = 'Item selecionado: ' .. data.id,
        type = 'success'
    })
    cb('ok')
end)

RegisterCommand('{{resourceName}}', function()
    ToggleNUI()
end, false)

RegisterKeyMapping('{{resourceName}}', 'Abrir/Fechar NUI', 'keyboard', 'F2')

exports('OpenNUI', OpenNUI)
exports('CloseNUI', CloseNUI)
exports('ToggleNUI', ToggleNUI)