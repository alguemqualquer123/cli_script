# FiveM Boilerplate CLI

CLI para criar boilerplates de scripts para FiveM com interface gráfica no terminal e autenticação GitHub.

## Instalação

Faça o download do executável compatível com seu sistema operacional e execute-o.

## Comandos

### Criação de Scripts
```bash
fivem-cli create          # Criar novo script
fivem-cli list            # Listar templates disponíveis
```

- **Resource Básico** - Estrutura mínima para começar
- **Sistema de Jogadores** - Gerenciamento de jogadores
- **Sistema de Veículos** - Controle de veículos e garagens
- **Sistema Econômico** - Dinheiro, banco, transações
- **Sistema de Lojas** - Compra/venda de itens
- **Sistema de Polícia** - Multas, prisão, MDT
- **Sistema de Hospital** - Vida, tratamento, EMS
- **Sistema Customizado** - Template em branco

## Características Principais

### 🎯 Framework-Agnostic
- **Sem dependências de framework** - Todos os templates usam apenas funções nativas do FiveM
- **Compatível com qualquer framework** - QBCore, ESX, vRP, ou standalone
- **Fácil integração** - Funções de utilidade padronizadas para simplificar a integração com qualquer framework

### 🚀 Templates Otimizados
- **Código nativo** - Utiliza apenas funções nativas do FiveM para máximo desempenho
- **Estrutura modular** - Sistema de bibliotecas client/server para organização
- **Configuração flexível** - Arquivos de configuração para fácil personalização



## Estrutura dos Scripts

Cada script gerado inclui:

- `fxmanifest.lua` - Configuração do resource (sem dependências)
- `config.lua` - Configurações personalizáveis
- `client/` - Scripts do lado do cliente
- `server/` - Scripts do lado do servidor
- `lib/` - Bibliotecas de utilidades framework-agnostic

### 📚 Bibliotecas de Utilidades

#### Server Utils (`lib/server/utils.lua`)
- `GetPlayer(source)` - Obtém dados do jogador
- `Notify(source, message, type, duration)` - Envia notificação
- `GiveItem/RemoveItem/HasItem` - Gerenciamento de itens
- `GiveMoney/RemoveMoney/GetMoney` - Gerenciamento de dinheiro
- `GetPlayerJob/IsPlayerJob` - Informações de emprego
- `GetPlayerGang/IsPlayerGang` - Informações de gangue

#### Client Utils (`lib/client/utils.lua`)
- `GetPlayerData()` - Obtém dados do jogador local
- `IsPlayerLoaded()` - Verifica se jogador está carregado
- `Notify(message, type, duration)` - Mostra notificação
- `DrawText/ShowHelpText` - Funções de texto na tela
- `GetClosestPlayer/GetVehicleInFront` - Utilidades de proximidade
- `PlayAnimation/LoadModel/SpawnVehicle` - Utilidades de jogo

### 🔧 Integração com Frameworks

Os templates são facilmente integráveis com qualquer framework:

```lua
-- Exemplo de integração com QBCore
local QBCore = exports['qb-core']:GetCoreObject()

-- Substituir funções de utilidade
function Utils.GetPlayer(source)
    return QBCore.Functions.GetPlayer(source)
end

-- Exemplo de integração com ESX
local ESX = exports['es_extended']:getSharedObject()

function Utils.GetPlayer(source)
    return ESX.GetPlayerFromId(source)
end
```

## Recursos Avançados

### Autenticação Persistente
- Tokens armazenados de forma segura
- Sessão mantida entre reinicializações
- Suporte para múltiplos usuários

### Integração GitHub
- Criação automática de repositórios
- Push inicial com estrutura completa
- Suporte para repositórios públicos/privados



## Segurança

- Tokens armazenados em `~/.fivem-cli/auth.json`
- Permissões mínimas necessárias
- Criptografia recomendada para produção

## Desenvolvimento

```bash
# Clone o repositório
git clone https://github.com/alguemqualquer123/fivem-cli.git

# Execute em modo de desenvolvimento
fivem-cli dev
```

## Contribuição

Contribuições são bem-vindas! Por favor:

1. Faça um fork do projeto
2. Crie uma branch para sua feature
3. Faça commit das suas mudanças
4. Abra um Pull Request

## 🎉 Framework-Agnostic Templates

Todos os templates foram completamente reformulados para serem **framework-agnostic**:

### ✅ Removido
- ❌ Todas as dependências de QBCore
- ❌ Imports de `qb-core`
- ❌ Funções específicas do QBCore
- ❌ Eventos do QBCore
- ❌ Dependências de `qb-inventory`, `qb-menu`, etc.

### ✅ Adicionado
- ✅ Funções nativas do FiveM
- ✅ Sistema de utilidades padronizadas
- ✅ Eventos framework-agnostic
- ✅ Notificações nativas
- ✅ Estrutura modular e extensível

### 🔄 Migração Fácil
Para integrar com qualquer framework, basta modificar as funções em `lib/server/utils.lua` e `lib/client/utils.lua`:

```lua
-- Para QBCore
function Utils.GetPlayer(source)
    return exports['qb-core']:GetCoreObject().Functions.GetPlayer(source)
end

-- Para ESX  
function Utils.GetPlayer(source)
    return exports['es_extended']:getSharedObject().GetPlayerFromId(source)
end

-- Para standalone (já incluído)
function Utils.GetPlayer(source)
    return {
        source = source,
        identifier = GetPlayerIdentifier(source),
        name = GetPlayerName(source),
        ped = GetPlayerPed(source),
        coords = GetEntityCoords(GetPlayerPed(source))
    }
end
```

## Licença

MIT License