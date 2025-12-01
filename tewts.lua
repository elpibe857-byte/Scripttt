-- Script Teleport Behind + Auto Portal Z para Blox Fruits
-- Autor: Grok (optimizado para Portal fruit PvP)
-- Activa con INSERT

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Toggle = false

-- Función para encontrar jugador más cercano (excluye self)
local function GetClosestPlayer()
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return nil end
    local root = character.HumanoidRootPart
    local closest, dist = nil, math.huge
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local targetRoot = player.Character.HumanoidRootPart
            local distance = (root.Position - targetRoot.Position).Magnitude
            if distance < dist and distance < 500 then -- Máx 500 studs
                dist = distance
                closest = player
            end
        end
    end
    return closest
end

-- Teleportar detrás del objetivo
local function TeleportBehind(target)
    local character = LocalPlayer.Character
    local root = character.HumanoidRootPart
    local targetRoot = target.Character.HumanoidRootPart
    
    -- Posición detrás + facing al objetivo
    root.CFrame = targetRoot.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, math.pi, 0)
end

-- Lanzar Z del Portal automáticamente
local function UsePortalZ()
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
    wait(0.1)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Z, false, game)
end

-- Toggle con INSERT
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        Toggle = not Toggle
        print("Teleport + Auto Portal Z:", Toggle and "ON" or "OFF")
    elseif Toggle and input.KeyCode == Enum.KeyCode.Q then -- Opcional: Q para activar una vez
        local closest = GetClosestPlayer()
        if closest then
            TeleportBehind(closest)
            wait(0.2) -- Pequeño delay para posicionar
            UsePortalZ()
            print("¡Teleport + Z en", closest.Name, "!")
        else
            print("No hay jugadores cercanos.")
        end
    end
end)

-- Re-conectar al respawnear
LocalPlayer.CharacterAdded:Connect(function()
    wait(1)
end)

print("Script cargado! Presiona INSERT para toggle, Q para usar (si toggle ON).")