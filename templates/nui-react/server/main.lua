local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP")

-- Importar configuração
local cfg = require('config')

-- Funções auxiliares
local Utils = {}

function Utils.GetPlayerData(user_id)
    local identity = vRP.getUserIdentity(user_id)
    local money = vRP.getMoney(user_id)
    local bank = vRP.getBankMoney(user_id)
    local inventory = vRP.getInventory(user_id)
    local source = vRP.getUserSource(user_id)
    
    return {
        user_id = user_id,
        source = source,
        identity = identity,
        money = money or 0,
        bank = bank or 0,
        inventory = inventory or {},
        permissions = vRP.getUserPermissions(user_id),
        coords = source and GetEntityCoords(GetPlayerPed(source)) or nil
    }
end

function Utils.HasPermission(user_id, permission)
    return vRP.hasPermission(user_id, permission)
end

function Utils.Notify(user_id, message, type)
    type = type or 'info'
    
    local source = vRP.getUserSource(user_id)
    if source then
        local color = "~w~"
        if type == 'success' then color = "~g~"
        elseif type == 'error' then color = "~r~"
        elseif type == 'warning' then color = "~y~"
        elseif type == 'info' then color = "~b~"
        end
        
        vRPclient.notify(source, {color .. message})
        return true
    end
    return false
end

function Utils.ShowNUI(user_id, title, items, callback)
    local source = vRP.getUserSource(user_id)
    if source then
        TriggerClientEvent('{{resourceName}}:client:ShowMenu', source, title, items, callback)
    end
end

function Utils.ShowNotificationNUI(user_id, ntype, title, message, duration)
    local source = vRP.getUserSource(user_id)
    if source then
        TriggerClientEvent('{{resourceName}}:client:ShowNotification', source, ntype, title, message, duration)
    end
end

-- Funções principais do servidor
local function InitializeResource()
    print('[{{displayName}}] Servidor inicializado')
    
    -- Carregar configurações adicionais se necessário
    if cfg.settings and cfg.settings.welcome_bonus then
        print('[{{displayName}}] Bônus de boas-vindas configurado: $' .. cfg.settings.welcome_bonus)
    end
end

-- Eventos do servidor
AddEventHandler("vRP:playerSpawn", function(user_id, source, first_spawn)
    if first_spawn then
        print('[{{displayName}}] Player ' .. user_id .. ' entrou no servidor')
        
        -- Dar boas-vindas se configurado
        if cfg.settings.welcome_bonus and vRP.hasPermission(user_id, '{{resourceName}}.user') then
            vRP.giveMoney(user_id, cfg.settings.welcome_bonus)
            Utils.Notify(user_id, "Bônus de boas-vindas recebido!", "success")
            
            -- Mostrar notificação no NUI se disponível
            Utils.ShowNotificationNUI(user_id, 'success', 'Bem-vindo!', 
                string.format('Você recebeu $%d de bônus de boas-vindas!', cfg.settings.welcome_bonus))
        end
    end
end)

-- Comandos do servidor
RegisterCommand('{{resourceName}}_open', function(source, args, rawCommand)
    local user_id = vRP.getUserId(source)
    
    if user_id and vRP.hasPermission(user_id, '{{resourceName}}.user') then
        TriggerClientEvent('{{resourceName}}:client:OpenNUI', source)
    else
        Utils.Notify(user_id, "Você não tem permissão para usar este comando!", "error")
    end
end, false)

RegisterCommand('{{resourceName}}_admin', function(source, args, rawCommand)
    local user_id = vRP.getUserId(source)
    
    if source == 0 or vRP.hasPermission(user_id, '{{resourceName}}.admin') then
        -- Menu admin
        local target_id = tonumber(args[1])
        
        if target_id then
            local target_source = vRP.getUserSource(target_id)
            if target_source then
                local target_data = Utils.GetPlayerData(target_id)
                
                Utils.ShowNUI(user_id, "Menu Admin - Player " .. target_id, {
                    {
                        id = 'info',
                        label = 'Informações',
                        description = string.format('Nome: %s %s | Dinheiro: $%d', 
                            target_data.identity.firstname, target_data.identity.name, target_data.money)
                    },
                    {
                        id = 'give_money',
                        label = 'Dinheiro',
                        description = 'Dar dinheiro ao jogador'
                    },
                    {
                        id = 'kick',
                        label = 'Kickar',
                        description = 'Kickar jogador',
                        color = 'error'
                    }
                }, function(action)
                    if action == 'give_money' then
                        -- Lógica para dar dinheiro
                        vRP.prompt(source, "Valor:", "1000", function(amount)
                            amount = tonumber(amount)
                            if amount and amount > 0 then
                                vRP.giveMoney(target_id, amount)
                                Utils.Notify(user_id, "Dinheiro dado com sucesso!", "success")
                                Utils.Notify(target_id, string.format("Você recebeu $%d!", amount), "success")
                            end
                        end)
                    elseif action == 'kick' then
                        -- Lógica para kickar
                        local reason = "Kickado pelo admin"
                        DropPlayer(target_source, reason)
                        Utils.Notify(user_id, "Jogador kickado com sucesso!", "success")
                    end
                end)
            else
                Utils.Notify(user_id, "Jogador não encontrado!", "error")
            end
        else
            Utils.Notify(user_id, "Use: /{{resourceName}}_admin [player_id]", "error")
        end
    else
        Utils.Notify(user_id, "Sem permissão!", "error")
    end
end, false)

RegisterCommand('{{resourceName}}_notify', function(source, args, rawCommand)
    local user_id = vRP.getUserId(source)
    
    if user_id then
        local type = args[1] or 'info'
        local title = args[2] or 'Notificação'
        local message = table.concat(args, " ", 3)
        
        if message and message ~= "" then
            Utils.ShowNotificationNUI(user_id, type, title, message)
        else
            Utils.Notify(user_id, "Use: /{{resourceName}}_notify [type] [title] [message]", "error")
        end
    end
end, false)

-- Eventos personalizados
RegisterNetEvent('{{resourceName}}:server:ProcessAction', function(action, data)
    local source = source
    local user_id = vRP.getUserId(source)
    
    if not user_id then return end
    
    if action == "deposit" then
        local amount = tonumber(data.amount)
        if amount and amount > 0 then
            if vRP.tryPayment(user_id, amount) then
                vRP.setBankMoney(user_id, vRP.getBankMoney(user_id) + amount)
                Utils.Notify(user_id, "Depositado: $" .. amount, "success")
                Utils.ShowNotificationNUI(user_id, 'success', 'Sucesso', 'Dinheiro depositado com sucesso!')
                
                -- Atualizar dados no NUI
                TriggerClientEvent('{{resourceName}}:client:UpdatePlayerData', source)
            else
                Utils.Notify(user_id, "Dinheiro insuficiente!", "error")
                Utils.ShowNotificationNUI(user_id, 'error', 'Erro', 'Dinheiro insuficiente!')
            end
        end
        
    elseif action == "withdraw" then
        local amount = tonumber(data.amount)
        if amount and amount > 0 then
            local bank_money = vRP.getBankMoney(user_id)
            if bank_money >= amount then
                vRP.setBankMoney(user_id, bank_money - amount)
                vRP.giveMoney(user_id, amount)
                Utils.Notify(user_id, "Sacado: $" .. amount, "success")
                Utils.ShowNotificationNUI(user_id, 'success', 'Sucesso', 'Dinheiro sacado com sucesso!')
                
                -- Atualizar dados no NUI
                TriggerClientEvent('{{resourceName}}:client:UpdatePlayerData', source)
            else
                Utils.Notify(user_id, "Saldo insuficiente!", "error")
                Utils.ShowNotificationNUI(user_id, 'error', 'Erro', 'Saldo insuficiente!')
            end
        end
        
    elseif action == "transfer" then
        local target_id = tonumber(data.target)
        local amount = tonumber(data.amount)
        
        if target_id and amount and amount > 0 then
            if vRP.tryPayment(user_id, amount) then
                vRP.giveMoney(target_id, amount)
                
                Utils.Notify(user_id, "Transferido: $" .. amount .. " para ID " .. target_id, "success")
                Utils.ShowNotificationNUI(user_id, 'success', 'Sucesso', 
                    string.format('Transferido $%d para o jogador %d!', amount, target_id))
                
                local target_source = vRP.getUserSource(target_id)
                if target_source then
                    Utils.Notify(target_id, "Recebido: $" .. amount .. " do ID " .. user_id, "success")
                    Utils.ShowNotificationNUI(target_id, 'success', 'Transferência Recebida', 
                        string.format('Você recebeu $%d do jogador %d!', amount, user_id))
                    
                    -- Atualizar dados no NUI do target
                    TriggerClientEvent('{{resourceName}}:client:UpdatePlayerData', target_source)
                end
                
                -- Atualizar dados no NUI do remetente
                TriggerClientEvent('{{resourceName}}:client:UpdatePlayerData', source)
            else
                Utils.Notify(user_id, "Dinheiro insuficiente!", "error")
                Utils.ShowNotificationNUI(user_id, 'error', 'Erro', 'Dinheiro insuficiente!')
            end
        end
    end
end)

-- Exportar funções para outros recursos
exports('GetPlayerData', Utils.GetPlayerData)
exports('HasPermission', Utils.HasPermission)
exports('Notify', Utils.Notify)
exports('ShowNUI', Utils.ShowNUI)
exports('ShowNotificationNUI', Utils.ShowNotificationNUI)

-- Inicialização
CreateThread(function()
    InitializeResource()
end)