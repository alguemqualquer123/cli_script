local Utils = {}

function Utils.GetPlayer(source)
    return {
        source = source,
        identifier = GetPlayerIdentifier(source),
        name = GetPlayerName(source)
    }
end

function Utils.Notify(source, message)
    TriggerClientEvent('ox_lib:notify', source, {
        title = '{{displayName}}',
        description = message,
        type = 'info'
    })
end

exports('GetPlayer', Utils.GetPlayer)
exports('Notify', Utils.Notify)