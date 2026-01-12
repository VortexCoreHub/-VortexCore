-- [[ 🌌 VortexCore - Estrutura Fiel ao H4x ]]

local Window = Library:CreateWindow({
    Name = "VortexCore | 99 Nights",
    Logo = "rbxassetid://117956460187419", -- Seu logo
    Search = true, -- Ativa a barra de busca no topo
    Profile = { -- Ativa o rodapé com sua info
        Enabled = true,
        User = game.Players.LocalPlayer.Name,
        DisplayName = game.Players.LocalPlayer.DisplayName
    }
})

-- Ordem exata com ícones específicos
local Tabs = {
    Home = Window:CreateTab("Home", "rbxassetid://10723345667"),
    Main = Window:CreateTab("Main", "rbxassetid://10723315510"),
    Events = Window:CreateTab("Events", "rbxassetid://10723319320"),
    Bring = Window:CreateTab("Bring", "rbxassetid://10747372702"),
    Auto = Window:CreateTab("Auto", "rbxassetid://10747383819"),
    Teleport = Window:CreateTab("Teleport", "rbxassetid://10723321526"),
    Visuals = Window:CreateTab("Visuals", "rbxassetid://10723313915"),
    Player = Window:CreateTab("Player", "rbxassetid://10747303031"),
    Config = Window:CreateTab("Config", "rbxassetid://10723315114")
}

-- Exemplo de como as seções aparecem dentro da aba (Olha a Main)
local CombatSection = Tabs.Main:CreateSection("Combat")
CombatSection:AddToggle({Name = "Kill Aura", ...})
CombatSection:AddSlider({Name = "Aura Range", ...})

local WeaponSection = Tabs.Main:CreateSection("Weapon")
WeaponSection:AddToggle({Name = "No Recoil", ...})
