-- [[ 🌌 VortexCore - Loader ]]
-- Criado por Vortex

local repo = "https://raw.githubusercontent.com/VortexCoreHub/VortexCore/main/" -- VortexCoreHub

-- Função para notificar o usuário
local function notify(title, text)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = 5
    })
end

notify("VortexCore", "Verificando integridade...")

-- Proteção simples para evitar erros de execução
local success, result = pcall(function()
    return game:HttpGet(repo .. "Main.lua")
end)

if success and result ~= "404: Not Found" then
    notify("VortexCore", "Carregando abas e módulos...")
    loadstring(result)()
else
    warn("❌ Erro ao conectar ao VortexCore. Verifique o link do GitHub.")
    notify("Erro de Conexão", "Não foi possível baixar o Main.lua")
end
