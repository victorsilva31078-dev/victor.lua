--[[
    PROJECT: VICTOR EDITION
    GAME: VOLLEYBALL LEGENDS / GENERAL
    FUNCTION: HITBOX ENHANCER
]]

-- Carregando a Biblioteca de Interface (Orion - Estável e leve)
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- Criando a Janela com o seu nome
local Window = OrionLib:MakeWindow({
    Name = "Victor Edition | VBL Project", 
    HidePremium = true, 
    SaveConfig = false, 
    IntroText = "Victor Edition",
    IntroIcon = "rbxassetid://4483345998"
})

-- Variáveis Globais de Controle
_G.HitboxSize = 10
_G.HitboxEnabled = false

-- Função Principal da Hitbox (Otimizada para Executors)
task.spawn(function()
    while true do
        if _G.HitboxEnabled then
            for _, player in pairs(game:GetService("Players"):GetPlayers()) do
                if player ~= game:GetService("Players").LocalPlayer then
                    pcall(function()
                        local character = player.Character
                        local root = character and character:FindFirstChild("HumanoidRootPart")
                        
                        if root then
                            root.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                            root.Transparency = 0.8 -- 0.8 para ver a hitbox, 1 para invisível
                            root.Shape = Enum.PartType.Ball -- Melhor para esportes (bola)
                            root.CanCollide = false
                            root.Massless = true
                        end
                    end)
                end
            end
        end
        task.wait(1) -- Verifica novos jogadores ou respawns a cada 1 segundo
    end
end)

-- Criando a Aba
local MainTab = Window:MakeTab({
    Name = "Hitbox",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

MainTab:AddSection({
    Name = "Controle de Hitbox - Victor"
})

-- Botão de Ativar/Desativar
MainTab:AddToggle({
    Name = "Ativar Hitbox Expandida",
    Default = false,
    Callback = function(Value)
        _G.HitboxEnabled = Value
        
        -- Reset visual imediato quando desliga para não deixar rastro
        if not Value then
            for _, player in pairs(game:GetService("Players"):GetPlayers()) do
                pcall(function()
                    player.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                    player.Character.HumanoidRootPart.Transparency = 1
                end)
            end
            OrionLib:MakeNotification({
                Name = "Victor Edition",
                Content = "Hitbox Desativada!",
                Duration = 3
            })
        end
    end    
})

-- Slider de Tamanho
MainTab:AddSlider({
    Name = "Tamanho da Hitbox",
    Min = 2,
    Max = 50,
    Default = 10,
    Color = Color3.fromRGB(255, 120, 0),
    Increment = 1,
    ValueName = "Studs",
    Callback = function(Value)
        _G.HitboxSize = Value
    end    
})

-- Inicializa a Interface
OrionLib:Init()
