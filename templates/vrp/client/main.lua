local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP")

RegisterCommand('{{resourceName}}', function(source, args, rawCommand)
    local user_id = vRP.getUserId(source)
    if user_id then
        vRPclient.notify(source, {"[{{displayName}}] Menu aberto"})
    end
end, false)