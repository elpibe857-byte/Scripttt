-- Auto Combo Script para Blox Fruits (MÓVIL DELTA - VIM + SWAP ULTRA + FIX FINAL X MELEE)
-- GUI MÓVIL: Botón minimalista sin cuadro + watermark ScriptsByAngeles

local VIM = game:GetService("VirtualInputManager")
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

----------------------------------------------------------------
-- 🔥 FUNCIONES COMBO (TU SCRIPT ORIGINAL)
----------------------------------------------------------------

local function swap(slot)
    local key = slot == 1 and Enum.KeyCode.One or Enum.KeyCode.Four
    VIM:SendKeyEvent(true, key, false, game)
    task.wait(0.05)
    VIM:SendKeyEvent(false, key, false, game)
    task.wait(0.08)
end

local function keyPress(keycode, hold)
    VIM:SendKeyEvent(true, keycode, false, game)
    task.wait(hold)
    VIM:SendKeyEvent(false, keycode, false, game)
end

local function combo()
    swap(1)
    keyPress(Enum.KeyCode.C, 0.1)
    task.wait(0.8)
    keyPress(Enum.KeyCode.Z, 0.05)
    task.wait(0.3)

    swap(4)
    keyPress(Enum.KeyCode.X, 0.3)
    task.wait(0.25)
    keyPress(Enum.KeyCode.Z, 0.3)

    task.wait(0.4)

    swap(1)
    task.wait(0.1)
    keyPress(Enum.KeyCode.X, 0.2)
end

----------------------------------------------------------------
-- ⚡ BOTÓN MINIMALISTA (SIN FONDO)
----------------------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "HUB_Combo"
gui.Parent = playerGui

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 70, 0, 70)
btn.Position = UDim2.new(0.78, 0, 0.70, 0)
btn.Text = "⚡"
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.TextColor3 = Color3.fromRGB(255, 255, 255)

-- ❌ Sin fondo
btn.BackgroundTransparency = 1
btn.BorderSizePixel = 0

btn.Parent = gui

btn.MouseButton1Click:Connect(combo)

----------------------------------------------------------------
-- 🧊 MARCA DE AGUA AL LADO DEL BOTÓN DE ESCRIBIR
----------------------------------------------------------------

local watermark = Instance.new("TextLabel")
watermark.Parent = gui
watermark.Text = "ScriptsByAngeles"
watermark.Size = UDim2.new(0, 250, 0, 30)

-- Perfecta posición junto al chat (arriba izquierda)
watermark.Position = UDim2.new(0.045, 0, 0.085, 0)

watermark.TextScaled = true
watermark.Font = Enum.Font.GothamSemibold
watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
watermark.BackgroundTransparency = 1
watermark.TextTransparency = 0.15

----------------------------------------------------------------
-- 🟦 SISTEMA DE ARRASTRAR
----------------------------------------------------------------

local dragging = false
local dragStart, startPos, dragInput

btn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        
        dragging = true
        dragStart = input.Position
        startPos = btn.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

btn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        btn.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)