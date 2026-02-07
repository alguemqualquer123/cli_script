# {{displayName}} - NUI React Template

Template para criação de recursos FiveM com NUI usando React, TypeScript e Tailwind CSS.

## 🚀 Recursos

- ⚛️ **React 18** com TypeScript
- 🎨 **Tailwind CSS** com design system customizado
- 🎭 **Framer Motion** para animações suaves
- 🔄 **Zustand** para gerenciamento de estado
- 🎯 **Lucide React** para ícones modernos
- 📱 **Design responsivo** e acessível
- 🔧 **Vite** para desenvolvimento rápido
- ✅ **TypeScript** com tipagem completa
- 🎨 **Componentes reutilizáveis** e customizáveis

## 📁 Estrutura

```
templates/nui-react/
├── fxmanifest.lua           # Configuração do recurso FiveM
├── config.lua              # Configurações do recurso
├── client/                 # Scripts do cliente
├── server/                 # Scripts do servidor
└── web/                    # Aplicação NUI
    ├── package.json        # Dependências e scripts
    ├── vite.config.ts      # Configuração do Vite
    ├── tailwind.config.js  # Configuração do Tailwind
    ├── tsconfig.json       # Configuração do TypeScript
    ├── src/                # Código fonte
    │   ├── components/     # Componentes React
    │   ├── hooks/          # Hooks customizados
    │   ├── store/          # Estado global (Zustand)
    │   ├── utils/          # Utilitários
    │   ├── types/          # Tipos TypeScript
    │   ├── App.tsx         # Componente principal
    │   └── main.tsx        # Ponto de entrada
    └── public/             # Arquivos estáticos
```

## 🛠️ Desenvolvimento

### Pré-requisitos

- Node.js 16+ 
- npm ou yarn

### Instalação

```bash
cd web
npm install
```

### Scripts Disponíveis

```bash
# Desenvolvimento com hot reload
npm run dev

# Build para produção
npm run build

# Preview do build
npm run preview

# Linting
npm run lint

# Type checking
npm run type-check
```

## 🎮 Como Usar

### 1. Configuração do NUI

No arquivo `fxmanifest.lua`, os arquivos NUI já estão configurados:

```lua
ui_page 'web/build/index.html'

files {
    'web/build/index.html',
    'web/build/**/*'
}
```

### 2. Comunicação Lua ↔ JavaScript

#### Enviando mensagens do Lua para o NUI:

```lua
-- Mostrar menu
SendNUIMessage({
    action = 'showMenu',
    data = {
        title = 'Meu Menu',
        items = {
            { id = 'item1', label = 'Opção 1' },
            { id = 'item2', label = 'Opção 2' }
        }
    }
})

-- Enviar dados do jogador
SendNUIMessage({
    action = 'updatePlayerData',
    data = {
        id = playerId,
        name = playerName,
        money = playerMoney,
        bank = playerBank
    }
})

-- Mostrar notificação
SendNUIMessage({
    action = 'showNotification',
    data = {
        type = 'success',
        title = 'Sucesso',
        message = 'Operação concluída!'
    }
})
```

#### Recebendo mensagens do NUI no Lua:

```lua
-- No client.lua
RegisterNUICallback('closeMenu', function(data, cb)
    -- Fechar menu
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback('selectMenuItem', function(data, cb)
    -- Processar seleção do menu
    print('Item selecionado:', data.id)
    cb('ok')
end)

RegisterNUICallback('submitForm', function(data, cb)
    -- Processar formulário
    print('Dados recebidos:', json.encode(data))
    cb('ok')
end)
```

### 3. Componentes Disponíveis

#### Menu System
```typescript
// Mostrar menu
useAppStore().setMenu(true, [
    { id: 'option1', label: 'Opção 1', icon: '🚗' },
    { id: 'option2', label: 'Opção 2', description: 'Descrição' }
], 'Menu Principal')
```

#### Notifications
```typescript
// Adicionar notificação
useAppStore().addNotification({
    type: 'success',
    title: 'Sucesso',
    message: 'Operação concluída!',
    duration: 5000
})
```

#### Modal
```typescript
// Mostrar modal
useAppStore().setModal(true, MyModalComponent, { 
    title: 'Confirmar Ação',
    data: formData 
})
```

#### Loading
```typescript
// Mostrar loading
useAppStore().setLoading(true, 'Processando...')

// Esconder loading
useAppStore().setLoading(false)
```

## 🎨 Design System

### Cores

- **Primary**: Azul (#3b82f6)
- **Secondary**: Cinza (#64748b)
- **Success**: Verde (#10b981)
- **Warning**: Laranja (#f59e0b)
- **Error**: Vermelho (#ef4444)

### Componentes

- **Button**: Botões com várias variantes e estados
- **Input**: Campos de entrada com validação
- **Modal**: Modais customizáveis
- **Notifications**: Sistema de notificações toast
- **Loading**: Estados de carregamento
- **ProgressBar**: Barras de progresso animadas

## 🔧 Customização

### Adicionar Novas Cores

No `tailwind.config.js`:

```javascript
theme: {
  extend: {
    colors: {
      customColor: {
        50: '#eff6ff',
        500: '#3b82f6',
        900: '#1e3a8a'
      }
    }
  }
}
```

### Criar Novos Componentes

```typescript
// src/components/MyComponent.tsx
import React from 'react'
import { motion } from 'framer-motion'

const MyComponent: React.FC = () => {
  return (
    <motion.div
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      className="bg-gray-800 p-4 rounded-lg"
    >
      Meu Componente
    </motion.div>
  )
}

export default MyComponent
```

## 📱 Features Implementadas

- ✅ Sistema de menus interativos
- ✅ Sistema de notificações toast
- ✅ Sistema de modais
- ✅ Estados de carregamento
- ✅ Comunicação bidirecional Lua ↔ JavaScript
- ✅ Design responsivo
- ✅ Animações suaves
- ✅ Tipagem completa
- ✅ Componentes reutilizáveis
- ✅ Sistema de theming
- ✅ Hot reload em desenvolvimento

## 🚀 Deploy

1. Build do projeto NUI:
```bash
cd web
npm run build
```

2. Copiar a pasta `web/build` para o servidor FiveM
3. Iniciar o recurso

## 📝 Licença

MIT License