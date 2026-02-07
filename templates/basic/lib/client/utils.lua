local Utils = {}

function Utils.Notify(message)
    lib.notify({
        title = '{{displayName}}',
        description = message,
        type = 'info'
    })
end

exports('Notify', Utils.Notify)