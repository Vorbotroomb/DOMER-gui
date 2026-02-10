local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local UIList = Instance.new("UIListLayout") -- Organiza os botões sozinhos

ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "DomerSystemV2"

-- Janela Principal
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 217, 15) -- Amarelo Homer
MainFrame.Position = UDim2.new(0.5, -100, 0.4, -100)
MainFrame.Size = UDim2.new(0, 220, 0, 320) -- Aumentado para caber mais botões
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "YOU VS HOMER V2"
Title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true

UIList.Parent = MainFrame
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.Padding = UDim3.new(0, 5)
UIList.SortOrder = Enum.SortOrder.LayoutOrder

-- Função para criar botões rápido
local function createBtn(text, color)
    local btn = Instance.new("TextButton")
    btn.Parent = MainFrame
    btn.Size = UDim2.new(0, 200, 0, 45)
    btn.Text = text
    btn.BackgroundColor3 = color or Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 18
    btn.BorderSizePixel = 2
    return btn
end

-- Botões originais
local BtnName = createBtn("CHANGE NAME")
local BtnAnim = createBtn("ANIMATION")
local BtnIRL = createBtn("IRL DOMER.")

-- NOVOS BOTÕES DE SOM
local BtnSound1 = createBtn("DOMER SOUND 🍩", Color3.fromRGB(255, 150, 150))
local BtnSound2 = createBtn("LEE KEY BUM 🗣️🔥", Color3.fromRGB(150, 255, 150))

-- Função de Som
local function playSfx(id)
    local s = Instance.new("Sound")
    s.SoundId = "rbxassetid://" .. tostring(id)
    s.Volume = 2
    s.Parent = game.Players.LocalPlayer.Character:WaitForChild("Head")
    s:Play()
    s.Ended:Connect(function() s:Destroy() end)
end

-- Lógica
local spinning = false
local spinPart = nil

BtnName.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Head") then
        if char.Head:FindFirstChild("DomerTag") then char.Head.DomerTag:Destroy() end
        local bg = Instance.new("BillboardGui", char.Head)
        bg.Name = "DomerTag"; bg.Size = UDim2.new(0, 200, 0, 50); bg.StudsOffset = Vector3.new(0, 3, 0); bg.AlwaysOnTop = true
        local tl = Instance.new("TextLabel", bg)
        tl.Size = UDim2.new(1, 0, 1, 0); tl.Text = "Domer ✅"; tl.TextColor3 = Color3.new(1, 1, 0); tl.BackgroundTransparency = 1; tl.TextScaled = true
    end
end)

BtnAnim.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    local hrp = char:WaitForChild("HumanoidRootPart")
    spinning = not spinning
    if spinning then
        char.Humanoid.PlatformStand = true
        hrp.CFrame = hrp.CFrame * CFrame.Angles(math.rad(90), 0, 0)
        spinPart = Instance.new("AngularVelocity", hrp)
        spinPart.Attachment0 = Instance.new("Attachment", hrp)
        spinPart.MaxTorque = math.huge; spinPart.AngularVelocity = Vector3.new(0, 50, 0)
    else
        char.Humanoid.PlatformStand = false
        if spinPart then spinPart:Destroy() end
        hrp.CFrame = hrp.CFrame * CFrame.Angles(math.rad(-90), 0, 0)
    end
end)

BtnIRL.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    for _, v in pairs(char:GetChildren()) do if v:IsA("Shirt") or v:IsA("Pants") or v:IsA("Accessory") or v:IsA("BodyColors") then v:Destroy() end end
    local bc = Instance.new("BodyColors", char)
    bc.HeadColor = BrickColor.new("New Yeller"); bc.TorsoColor = BrickColor.new("White"); bc.LeftLegColor = BrickColor.new("Bright blue"); bc.RightLegColor = BrickColor.new("Bright blue")
end)

-- Ativando os sons
BtnSound1.MouseButton1Click:Connect(function() playSfx(137288714033943) end)
BtnSound2.MouseButton1Click:Connect(function() playSfx(92739537893475) end)
