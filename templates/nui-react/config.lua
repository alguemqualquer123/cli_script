local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP")

local cfg = {}

cfg.resourceName = '{{resourceName}}'
cfg.displayName = '{{displayName}}'
cfg.debug = true

-- Configurações do resource
cfg.settings = {
    enabled = true,
    language = 'pt-br',
    welcome_bonus = 1000, -- Bônus de boas-vindas em dinheiro
    auto_close_on_death = true,
    show_player_data_on_spawn = true
}

-- Configurações do NUI
cfg.nui = {
    width = '100%',
    height = '100%',
    position = 'center',
    blur_background = true,
    enable_animations = true,
    animation_duration = 300
}

-- Configurações de permissões
cfg.permissions = {
    ['{{resourceName}}.user'] = true,
    ['{{resourceName}}.admin'] = false,
    ['{{resourceName}}.moderator'] = false
}

-- Configurações de comandos
cfg.commands = {
    toggle_nui = '{{resourceName}}',
    open_nui = '{{resourceName}}_open',
    close_nui = '{{resourceName}}_close',
    admin_menu = '{{resourceName}}_admin',
    notify = '{{resourceName}}_notify'
}

-- Configurações de teclas
cfg.keybinds = {
    toggle = 'F2', -- Tecla para abrir/fechar o NUI
    escape = 'ESCAPE' -- Tecla para fechar (não modificável)
}

-- Configurações de menu padrão
cfg.default_menu = {
    title = 'Menu Principal',
    items = {
        {
            id = 'inventory',
            label = 'Inventário',
            description = 'Ver seu inventário',
            icon = '📦'
        },
        {
            id = 'wallet',
            label = 'Carteira',
            description = 'Gerenciar seu dinheiro',
            icon = '💰'
        },
        {
            id = 'bank',
            label = 'Banco',
            description = 'Acessar serviços bancários',
            icon = '🏦'
        },
        {
            id = 'vehicles',
            label = 'Veículos',
            description = 'Gerenciar seus veículos',
            icon = '🚗'
        },
        {
            id = 'properties',
            label = 'Propriedades',
            description = 'Ver suas propriedades',
            icon: '🏠'
        },
        {
            id = 'settings',
            label = 'Configurações',
            description = 'Ajustar preferências',
            icon = '⚙️'
        }
    }
}

-- Configurações de notificações
cfg.notifications = {
    default_duration = 5000,
    max_notifications = 5,
    position = 'top-right',
    show_progress = true,
    play_sound = false
}

-- Configurações de loading
cfg.loading = {
    min_duration = 1000,
    default_message = 'Carregando...',
    show_spinner = true,
    enable_blur = true
}

-- Configurações de modais
cfg.modals = {
    enable_escape_close = true,
    enable_click_outside_close = true,
    show_header = true,
    show_footer = true
}

-- Configurações de cores (para customização via NUI)
cfg.colors = {
    primary = '#3b82f6',
    secondary = '#64748b',
    success = '#10b981',
    warning = '#f59e0b',
    error = '#ef4444'
}

-- Configurações de validação
cfg.validation = {
    max_menu_items = 20,
    max_input_length = 255,
    min_deposit_amount = 1,
    max_deposit_amount = 1000000,
    min_transfer_amount = 1,
    max_transfer_amount = 1000000
}

-- Configurações de log
cfg.logging = {
    enable_logging = true,
    log_level = 'info', -- debug, info, warning, error
    log_file = '{{resourceName}}.log',
    log_to_console = true
}

return cfg