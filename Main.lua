-- ═══════════════════════════════════════════════════════════
-- ⚡ MEGA ADMIN SCRIPT v4.1 - MOBILE STABLE (50+ FUNCTIONS)
-- ═══════════════════════════════════════════════════════════

local CoreGui = game:GetService("CoreGui")
local oldGui = CoreGui:FindFirstChild("MegaAdminGUI")
if oldGui then oldGui:Destroy() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer

-- ТАБЛИЦА НАСТРОЕК
local S = { 
    WalkSpeed = 16, JumpPower = 50, FlySpeed = 50, HipHeight = 0, Gravity = 196.2, FOV = 70,
    Noclip = false, Fly = false, InfJump = false, ClickTP = false, AutoHeal = false, AntiAFK = false,
    Fullbright = false, NoFog = false, SpinBot = false, Fling = false, PaperMode = false, ScreenShake = false,
    RainbowBody = false, ObjectExpander = false, BoxESP = false, SavedX = "0", SavedY = "10", SavedZ = "0", 
    Checkpoint = nil, _flyBV = nil, _flyBG = nil 
}

local function Char() return LP.Character end
local function Hum() return Char() and Char():FindFirstChildOfClass("Humanoid") end
local function Root() return Char() and Char():FindFirstChild("HumanoidRootPart") end
local function Msg(title, text) pcall(function() StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = 2}) end) end

-- 🎨 ИНТЕРФЕЙС (Оптимизирован под тачскрин)
local Gui = Instance.new("ScreenGui", CoreGui)
Gui.Name = "MegaAdminGUI"
Gui.ResetOnSpawn = false

local OpenBtn = Instance.new("ImageButton", Gui)
OpenBtn.Size, OpenBtn.Position, OpenBtn.BackgroundColor3, OpenBtn.Active, OpenBtn.Draggable = UDim2.new(0, 50, 0, 50), UDim2.new(0, 10, 0.35, 0), Color3.fromRGB(88, 101, 242), true, true
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
local OBText = Instance.new("TextLabel", OpenBtn)
OBText.Size, OBText.BackgroundTransparency, OBText.Text, OBText.TextSize, OBText.TextColor3, OBText.Font = UDim2.new(1, 0, 1, 0), 1, "⚡", 24, Color3.new(1, 1, 1), Enum.Font.GothamBold

local Main = Instance.new("Frame", Gui)
Main.Size, Main.Position, Main.BackgroundColor3, Main.Visible, Main.Active, Main.Draggable = UDim2.new(0, 330, 0, 380), UDim2.new(0.5, -165, 0.5, -190), Color3.fromRGB(15, 15, 28), false, true, true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
local MStroke = Instance.new("UIStroke", Main) MStroke.Color, MStroke.Thickness = Color3.fromRGB(88, 101, 242), 2

OpenBtn.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

local Title = Instance.new("Frame", Main) Title.Size, Title.BackgroundColor3 = UDim2.new(1, 0, 0, 35), Color3.fromRGB(25, 25, 42)
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 10)
local TLabel = Instance.new("TextLabel", Title) TLabel.Size, TLabel.Position, TLabel.BackgroundTransparency, TLabel.Text, TLabel.TextColor3, TLabel.TextSize, TLabel.Font, TLabel.TextXAlignment = UDim2.new(1, -40, 1, 0), UDim2.new(0, 10, 0, 0), 1, "MEGA ADMIN v4.1 (Stable)", Color3.fromRGB(88, 101, 242), 12, Enum.Font.GothamBold, Enum.TextXAlignment.Left

local XBtn = Instance.new("TextButton", Title) XBtn.Size, XBtn.Position, XBtn.BackgroundColor3, XBtn.Text, XBtn.TextColor3, XBtn.Font, XBtn.TextSize = UDim2.new(0, 22, 0, 22), UDim2.new(1, -28, 0, 6), Color3.fromRGB(255, 50, 50), "✕", Color3.new(1, 1, 1), Enum.Font.GothamBold, 11
Instance.new("UICorner", XBtn).CornerRadius = UDim.new(0, 5)
XBtn.MouseButton1Click:Connect(function() Main.Visible = false end)

local TabHolder = Instance.new("ScrollingFrame", Main) TabHolder.Size, TabHolder.Position, TabHolder.BackgroundTransparency, TabHolder.ScrollBarThickness, TabHolder.CanvasSize, TabHolder.ScrollingDirection = UDim2.new(1, -6, 0, 30), UDim2.new(0, 3, 0, 40), 1, 0, UDim2.new(0, 480, 0, 0), Enum.ScrollingDirection.X
Instance.new("UIListLayout", TabHolder).FillDirection, TabHolder.UIListLayout.Padding = Enum.FillDirection.Horizontal, UDim.new(0, 4)

local Content = Instance.new("Frame", Main) Content.Size, Content.Position, Content.BackgroundColor3 = UDim2.new(1, -6, 1, -76), UDim2.new(0, 3, 0, 72), Color3.fromRGB(20, 20, 35)
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 6)

local Tabs = {}
local function CreateTab(name, color, isDefault)
    local btn = Instance.new("TextButton", TabHolder) btn.Size, btn.BackgroundColor3, btn.Text, btn.TextColor3, btn.Font, btn.TextSize = UDim2.new(0, 75, 0, 24), isDefault and color or Color3.fromRGB(30, 30, 48), name, isDefault and Color3.new(1, 1, 1) or Color3.fromRGB(150, 150, 160), Enum.Font.GothamBold, 10
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    local page = Instance.new("ScrollingFrame", Content) page.Size, page.Position, page.BackgroundTransparency, page.ScrollBarThickness, page.Visible = UDim2.new(1, -4, 1, -4), UDim2.new(0, 2, 0, 2), 1, 2, isDefault
    local lay = Instance.new("UIListLayout", page) lay.Padding = UDim.new(0, 4)
    lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() page.CanvasSize = UDim2.new(0, 0, 0, lay.AbsoluteContentSize.Y + 6) end)
    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do t.P.Visible = false t.B.BackgroundColor3 = Color3.fromRGB(30, 30, 48) t.B.TextColor3 = Color3.fromRGB(150, 150, 160) end
        page.Visible = true btn.BackgroundColor3 = color btn.TextColor3 = Color3.new(1, 1, 1)
    end)
    Tabs[name] = {P = page, B = btn} return page
end

local P_Page = CreateTab("👤Игрок", Color3.fromRGB(88, 101, 242), true)
local T_Page = CreateTab("📍Телепорт", Color3.fromRGB(255, 80, 80), false)
local M_Page = CreateTab("🎮Режимы", Color3.fromRGB(255, 165, 0), false)
local W_Page = CreateTab("🌍Мир", Color3.fromRGB(0, 200, 100), false)
local V_Page = CreateTab("🎭Визуал", Color3.fromRGB(0, 200, 255), false)
local F_Page = CreateTab("🎪Фан", Color3.fromRGB(255, 105, 180), false)

-- ⚙️ КОНСТРУКТОРЫ ЭЛЕМЕНТОВ
local function CreateToggle(parent, text, callback)
    local f = Instance.new("Frame", parent) f.Size, f.BackgroundColor3 = UDim2.new(1, -4, 0, 28), Color3.fromRGB(26, 26, 44)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)
    local l = Instance.new("TextLabel", f) l.Size, l.Position, l.BackgroundTransparency, l.Text, l.TextColor3, l.Font, l.TextSize, l.TextXAlignment = UDim2.new(1, -45, 1, 0), UDim2.new(0, 8, 0, 0), 1, text, Color3.fromRGB(200, 200, 210), Enum.Font.GothamSemibold, 10, Enum.TextXAlignment.Left
    local tb = Instance.new("TextButton", f) tb.Size, tb.Position, tb.BackgroundColor3, tb.Text = UDim2.new(0, 32, 0, 16), UDim2.new(1, -40, 0.5, -8), Color3.fromRGB(50, 50, 70), ""
    Instance.new("UICorner", tb).CornerRadius = UDim.new(1, 0)
    local state = false
    tb.MouseButton1Click:Connect(function() state = not state tb.BackgroundColor3 = state and Color3.fromRGB(88, 101, 242) or Color3.fromRGB(50, 50, 70) task.spawn(callback, state) end)
end

local function CreateSlider(parent, text, min, max, default, callback)
    local f = Instance.new("Frame", parent) f.Size, f.BackgroundColor3 = UDim2.new(1, -4, 0, 38), Color3.fromRGB(26, 26, 44)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)
    local l = Instance.new("TextLabel", f) l.Size, l.Position, l.BackgroundTransparency, l.Text, l.TextColor3, l.Font, l.TextSize, l.TextXAlignment = UDim2.new(1, -10, 0, 14), UDim2.new(0, 8, 0, 2), 1, text .. ": " .. default, Color3.fromRGB(200, 200, 210), Enum.Font.GothamSemibold, 10, Enum.TextXAlignment.Left
    local bg = Instance.new("Frame", f) bg.Size, bg.Position, bg.BackgroundColor3 = UDim2.new(1, -16, 0, 5), UDim2.new(0, 8, 0, 24), Color3.fromRGB(40, 40, 55)
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
    local fill = Instance.new("Frame", bg) fill.Size, fill.BackgroundColor3 = UDim2.new((default - min) / (max - min), 0, 1, 0), Color3.fromRGB(88, 101, 242)
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    local sb = Instance.new("TextButton", bg) sb.Size, sb.BackgroundTransparency, sb.Text = UDim2.new(1, 0, 2, 0), 1, ""
    local dragging = false
    sb.MouseButton1Down:Connect(function() dragging = true end)
    UserInputService.InputEnded:Connect(function(ip) if ip.UserInputType == Enum.UserInputType.MouseButton1 or ip.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
    UserInputService.InputChanged:Connect(function(ip)
        if dragging and (ip.UserInputType == Enum.UserInputType.MouseMovement or ip.UserInputType == Enum.UserInputType.Touch) then
            local relX = math.clamp((ip.Position.X - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
            local val = math.floor(min + (max - min) * relX)
            fill.Size = UDim2.new(relX, 0, 1, 0) l.Text = text .. ": " .. val task.spawn(callback, val)
        end
    end)
end

local function CreateButton(parent, text, color, callback)
    local b = Instance.new("TextButton", parent) b.Size, b.BackgroundColor3, b.Text, b.TextColor3, b.Font, b.TextSize = UDim2.new(1, -4, 0, 26), color, text, Color3.new(1, 1, 1), Enum.Font.GothamBold, 11
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    b.MouseButton1Click:Connect(function() task.spawn(callback) end)
end

local function CreateTextBox(parent, placeholder, callback)
    local t = Instance.new("TextBox", parent) t.Size, t.BackgroundColor3, t.PlaceholderText, t.Text, t.TextColor3, t.Font, t.TextSize = UDim2.new(1, -4, 0, 26), Color3.fromRGB(35, 35, 50), placeholder, "", Color3.new(1, 1, 1), Enum.Font.GothamSemibold, 11
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 5)
    t.FocusLost:Connect(function(enter) if enter then task.spawn(callback, t.Text) end end)
end

-- 🛠️ 1. ВКЛАДКА "ИГРОК"
CreateSlider(P_Page, "🏃 Скорость бега", 0, 500, 16, function(v) S.WalkSpeed = v if Hum() then Hum().WalkSpeed = v end end)
CreateSlider(P_Page, "🦘 Сила прыжка", 0, 500, 50, function(v) S.JumpPower = v if Hum() then Hum().JumpPower = v Hum().UseJumpPower = true end end)
CreateSlider(P_Page, "📏 Высота бедер", 0, 100, 0, function(v) S.HipHeight = v if Hum() then Hum().HipHeight = v end end)
CreateToggle(P_Page, "🛡️ Режим бога (MaxHealth)", function(v) if Hum() then Hum().MaxHealth = v and math.huge or 100 Hum().Health = Hum().MaxHealth end end)
CreateToggle(P_Page, "♾️ Бесконечный Прыжок", function(v) S.InfJump = v end)
CreateToggle(P_Page, "🕊️ Режим полёта (Fly)", function(v) S.Fly = v local r = Root() if v and r then S._flyBV, S._flyBG = Instance.new("BodyVelocity", r), Instance.new("BodyGyro", r) S._flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9) S._flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9) else if S._flyBV then S._flyBV:Destroy() S._flyBV = nil end if S._flyBG then S._flyBG:Destroy() S._flyBG = nil end end end)
CreateToggle(P_Page, "🩺 Пассивный Авто-Хил", function(v) S.AutoHeal = v end)
CreateToggle(P_Page, "☕ Анти-АФК система", function(v) S.AntiAFK = v end)
CreateButton(P_Page, "🔄 Мгновенный Респавн", Color3.fromRGB(60, 130, 255), function() if Char() then Char():BreakJoints() end end)
CreateButton(P_Page, "💀 Суицид", Color3.fromRGB(200, 50, 50), function() if Hum() then Hum().Health = 0 end end)
CreateButton(P_Page, "🪑 Сесть", Color3.fromRGB(120, 80, 40), function() if Hum() then Hum().Sit = true end end)
CreateButton(P_Page, "🔓 Разлочить дистанцию камеры", Color3.fromRGB(70, 150, 70), function() LP.CameraMaxZoomDistance = 100000 LP.CameraMinZoomDistance = 0 end)

-- 📍 2. ВКЛАДКА "ТЕЛЕПОРТ"
CreateTextBox(T_Page, "Координата X", function(t) S.SavedX = t end)
CreateTextBox(T_Page, "Координата Y", function(t) S.SavedY = t end)
CreateTextBox(T_Page, "Координата Z", function(t) S.SavedZ = t end)
CreateButton(T_Page, "🚀 ТП по введённым координатам", Color3.fromRGB(230, 50, 50), function() if Root() then Root().CFrame = CFrame.new(tonumber(S.SavedX) or 0, tonumber(S.SavedY) or 10, tonumber(S.SavedZ) or 0) end end)
CreateButton(T_Page, "💾 Запомнить текущую позицию", Color3.fromRGB(88, 101, 242), function() if Root() then S.Checkpoint = Root().CFrame Msg("Позиция", "Точка сохранена!") end end)
CreateButton(T_Page, "⏳ Вернуться на точку", Color3.fromRGB(0, 180, 100), function() if Root() and S.Checkpoint then Root().CFrame = S.Checkpoint end end)
CreateToggle(T_Page, "🖱️ Клик-Телепорт (Тап по экрану)", function(v) S.ClickTP = v end)
CreateTextBox(T_Page, "Ник игрока для ТП", function(t)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name:lower():find(t:lower()) or (p.DisplayName and p.DisplayName:lower():find(t:lower())) then
            if Root() and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                Root().CFrame = p.Character.HumanoidRootPart.CFrame break
            end
        end
    end
end)
CreateButton(T_Page, "🌌 ТП в центр карты (0, 50, 0)", Color3.fromRGB(100, 50, 150), function() if Root() then Root().CFrame = CFrame.new(0, 50, 0) end end)

-- 🎮 3. ВКЛАДКА "РЕЖИМЫ"
local function setVisualTrans(v) if not Char() then return end for _, p in pairs(Char():GetDescendants()) do if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.Transparency = v and 0.6 or 0 end end end
CreateToggle(M_Page, "🥷 Спецрежим: Ниндзя", function(v) if Hum() then Hum().WalkSpeed = v and 90 or S.WalkSpeed end setVisualTrans(v) end)
CreateToggle(M_Page, "👻 Спецрежим: Призрак (Noclip)", function(v) S.Noclip = v setVisualTrans(v) end)
CreateToggle(M_Page, "🌪️ SpinBot (Вращение)", function(v) S.SpinBot = v end)
CreateToggle(M_Page, "⚡ Fling Мод", function(v) S.Fling = v end)
CreateToggle(M_Page, "📜 Бумажный режим", function(v) S.PaperMode = v if Root() then Root().Size = v and Vector3.new(2, 2, 0.1) or Vector3.new(2, 2, 1) end end)

-- 🌍 4. ВКЛАДКА "МИР"
CreateSlider(W_Page, "📉 Гравитация мира", 0, 1000, 196, function(v) Workspace.Gravity = v end)
CreateSlider(W_Page, "👁️ Изменить FOV", 30, 120, 70, function(v) Workspace.CurrentCamera.FieldOfView = v end)
CreateToggle(W_Page, "💡 Fullbright (Свет везде)", function(v) S.Fullbright = v if v then Lighting.Ambient = Color3.new(1,1,1) Lighting.Brightness = 2 else Lighting.Ambient = Color3.new(0.5,0.5,0.5) end end)
CreateToggle(W_Page, "🌫️ Отключить туман", function(v) S.NoFog = v if v then Lighting.FogEnd = 9e9 end end)
CreateButton(W_Page, "☀️ День", Color3.fromRGB(240, 180, 50), function() Lighting.TimeOfDay = "14:00:00" end)
CreateButton(W_Page, "🌙 Ночь", Color3.fromRGB(30, 30, 80), function() Lighting.TimeOfDay = "00:00:00" end)
CreateButton(W_Page, "🛑 Стереть Двери и Стены карты", Color3.fromRGB(150, 0, 0), function() for _, o in pairs(Workspace:GetDescendants()) do if o:IsA("BasePart") and (o.Name:lower():find("wall") or o.Name:lower():find("door")) then o:Destroy() end end end)

-- 🎭 5. ВКЛАДКА "ВИЗУАЛ"
CreateToggle(V_Page, "📦 Включить Box ESP", function(v) S.BoxESP = v end)
CreateToggle(V_Page, "🌈 Радужное тело", function(v) S.RainbowBody = v end)
CreateToggle(V_Page, "🫨 Тряска камеры в движении", function(v) S.ScreenShake = v end)
CreateButton(V_Page, "🌌 Розовое Небо", Color3.fromRGB(255, 100, 200), function() local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting) sky.SkyboxBk, sky.SkyboxDn, sky.SkyboxFt, sky.SkyboxHy, sky.SkyboxLf, sky.SkyboxRt = "rbxassetid://6008304462", "rbxassetid://6008304462", "rbxassetid://6008304462", "rbxassetid://6008304462", "rbxassetid://6008304462", "rbxassetid://6008304462" end)
CreateButton(V_Page, "🕶️ Инвертировать цвета игры", Color3.fromRGB(50, 50, 50), function() local cc = Instance.new("ColorCorrectionEffect", Lighting) cc.Invert = true end)

-- 🎪 6. ВКЛАДКА "ФАН"
CreateToggle(F_Page, "💥 Расширитель триггеров/зон", function(v) S.ObjectExpander = v end)
CreateToggle(F_Page, "🎈 Большая Голова", function(v) local c = Char() if c and c:FindFirstChild("Head") then c.Head.Size = v and Vector3.new(4, 4, 4) or Vector3.new(2, 1, 1) end end)
CreateButton(F_Page, "🔥 Поджечь себя (Визуал)", function(v) if Root() then Instance.new("Fire", Root()).Size = 8 end end)
CreateButton(F_Page, "✨ Искры на персонажа", function(v) if Root() then Instance.new("Sparkles", Root()) end end)

-- 🔄 ЯДРО СКРИПТА (БЕЗОПАСНЫЙ ЦИКЛ)
RunService.Heartbeat:Connect(function()
    local char = Char()
    local root = Root()
    local hum = Hum()
    
    if S.Noclip and char then
        for _, p in pairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    end
    
    if S.Fly and root and hum then
        local cam = Workspace.CurrentCamera.CFrame
        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + cam.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - cam.LookVector end
        if S._flyBV then S._flyBV.Velocity = move * S.FlySpeed end
        if S._flyBG then S._flyBG.CFrame = cam end
    end

    if S.SpinBot and root then root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(20), 0) end
    if S.Fling and root then root.Velocity = Vector3.new(400, 0, 400) end

    if S.RainbowBody and char then
        for _, p in pairs(char:GetChildren()) do
            if p:IsA("BasePart") then p.Color = Color3.fromHSV(tick() % 4 / 4, 1, 1) end
        end
    end

    if S.ScreenShake and hum and hum.MoveDirection.Magnitude > 0 then
        Workspace.CurrentCamera.CFrame = Workspace.CurrentCamera.CFrame * CFrame.new(math.random(-5,5)/100, math.random(-5,5)/100, 0)
    end

    if S.ObjectExpander then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("TouchTransmitter") and obj.Parent and obj.Parent:IsA("BasePart") then
                obj.Parent.Size = Vector3.new(12, 12, 12)
                obj.Parent.CanCollide = false
            end
        end
    end
end)

-- МОБИЛЬНЫЙ КЛИК-ТЕЛЕПОРТ
UserInputService.InputBegan:Connect(function(input, processed)
    if S.ClickTP and not processed and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        local ray = Workspace.CurrentCamera:ViewportPointToRay(input.Position.X, input.Position.Y)
        local hitPart, hitPos = Workspace:FindPartOnRay(Ray.new(ray.Origin, ray.Direction * 1000))
        if hitPos and Root() then Root().CFrame = CFrame.new(hitPos + Vector3.new(0, 3, 0)) end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if S.InfJump and Hum() then Hum():ChangeState(Enum.HumanoidStateType.Jumping) end
end)

-- СТАБИЛЬНЫЙ ЦИКЛ ПОДДЕРЖКИ
task.spawn(function()
    while true do
        task.wait(1)
        if S.AutoHeal and Hum() and Hum().Health < Hum().MaxHealth then
            Hum().Health = math.min(Hum().Health + 5, Hum().MaxHealth)
        end
        if S.AntiAFK and Hum() then
            -- Безопасная мобильная альтернатива VirtualUser
            Hum():ChangeState(Enum.HumanoidStateType.Jumping)
            task.wait(0.2)
            if Hum() then Hum():ChangeState(Enum.HumanoidStateType.Landed) end
            task.wait(10)
        end
    end
end)

-- ОПТИМИЗИРОВАННЫЙ BOX ESP ТАКТ
local EspContainer = Instance.new("Folder", CoreGui)
EspContainer.Name = "StableEspContainer"

RunService.RenderStepped:Connect(function()
    EspContainer:ClearAllChildren()
    if not S.BoxESP then return end
    
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local pos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
            if onScreen then
                local box = Instance.new("Frame", EspContainer)
                box.BackgroundTransparency = 1
                box.BorderColor3 = Color3.fromRGB(255, 50, 50)
                box.BorderSizePixel = 1
                box.Position = UDim2.new(0, pos.X - 18, 0, pos.Y - 22)
                box.Size = UDim2.new(0, 36, 0, 44)
            end
        end
    end
  end
