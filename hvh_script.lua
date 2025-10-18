-- Подгружаем библиотеку для GUI (популярный выбор)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard"))()

-- Создаем главное окно
local Window = Library:NewWindow("МОЩНЫЙ HVH ЧИТ")

-- Создаем вкладки
local MainTab = Window:NewTab("Боевые функции")
local VisualTab = Window:NewTab("Визуальные функции")
local MovementTab = Window:NewTab("Передвижение")

-- ===== БОЕВЫЕ ФУНКЦИИ =====
local CombatSection = MainTab:NewSection("Аимбот и Триггербот")

-- Включение аимбота
CombatSection:CreateToggle("Включить Аимбот", function(State)
    _G.Aimbot = State
    
    while _G.Aimbot do
        wait(0.1)
        -- Поиск ближайшего врага
        local closestPlayer = nil
        local shortestDistance = math.huge
        
        for i, v in pairs(game:GetService("Players"):GetPlayers()) do
            if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).Magnitude
                if distance < shortestDistance then
                    closestPlayer = v
                    shortestDistance = distance
                end
            end
        end
        
        -- Автоматическое наведение на цель
        if closestPlayer and closestPlayer.Character then
            local Target = closestPlayer.Character:FindFirstChild("Head")
            if Target then
                game:GetService("Workspace").CurrentCamera.CFrame = CFrame.new(game:GetService("Workspace").CurrentCamera.CFrame.Position, Target.Position)
            end
        end
    end
end)

-- Настройка части тела для аима
CombatSection:CreateDropdown("Цель аимбота", {"Голова", "Торс", "Ноги"}, function(Selected)
    _G.AimbotPart = Selected
end)

-- Триггербот (автовыстрел при наведении)
CombatSection:CreateToggle("Триггербот", function(State)
    _G.Triggerbot = State
    
    while _G.Triggerbot do
        wait()
        -- Проверка прицеливания на врага
        local ray = Ray.new(game.Workspace.CurrentCamera.CFrame.Position, game.Workspace.CurrentCamera.CFrame.LookVector * 1000)
        local hit, position = game.Workspace:FindPartOnRay(ray, game.Players.LocalPlayer.Character)
        
        if hit and hit.Parent:FindFirstChildOfClass("Humanoid") then
            -- Симуляция выстрела (зависит от оружия в игре)
            mouse1click()
            wait(0.2)
        end
    end
end)

-- ===== ВИЗУАЛЬНЫЕ ФУНКЦИИ =====
local VisualSection = VisualTab:NewSection("ESP и подсветка")

-- ESP (обводка врагов)
VisualSection:CreateToggle("ESP Boxes", function(State)
    _G.ESP = State
    
    for i, v in pairs(game:GetService("Players"):GetPlayers()) do
        if v ~= game.Players.LocalPlayer then
            if v.Character and _G.ESP then
                -- Создание обводки
                local Highlight = Instance.new("Highlight")
                Highlight.Parent = v.Character
                Highlight.FillTransparency = 1
                Highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
            else
                -- Удаление обводки
                if v.Character and v.Character:FindFirstChildOfClass("Highlight") then
                    v.Character:FindFirstChildOfClass("Highlight"):Destroy()
                end
            end
        end
    end
end)

-- Подсветка через стены
VisualSection:CreateToggle("Сквозь стены", function(State)
    if State then
        for i, v in pairs(game:GetService("Workspace"):GetDescendants()) do
            if v:IsA("Part") and v.Name ~= "HumanoidRootPart" then
                v.LocalTransparencyModifier = 0.5
            end
        end
    else
        for i, v in pairs(game:GetService("Workspace"):GetDescendants()) do
            if v:IsA("Part") then
                v.LocalTransparencyModifier = 0
            end
        end
    end
end)

-- ===== ФУНКЦИИ ПЕРЕДВИЖЕНИЯ =====
local MovementSection = MovementTab:NewSection("Улучшение передвижения")

-- Увеличение скорости
MovementSection:CreateSlider("Скорость бега", 16, 100, function(Value)
    game:GetService("Players").LocalPlayer.Character.Humanoid.WalkSpeed = Value
end)

-- Увеличение высоты прыжка
MovementSection:CreateSlider("Сила прыжка", 50, 200, function(Value)
    game:GetService("Players").LocalPlayer.Character.Humanoid.JumpPower = Value
end)

-- Бессмертие (NoClip)
MovementSection:CreateToggle("Бессмертие (NoClip)", function(State)
    _G.Noclip = State
    
    game:GetService("RunService").Stepped:connect(function()
        if _G.Noclip and game.Players.LocalPlayer.Character ~= nil then
            for _, part in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end)
end)

-- Сообщение об успешной загрузке
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "HVH ЧИТ ЗАГРУЖЕН!",
    Text = "GUI активирован. Удачи в бою!",
    Icon = "",
    Duration = 5
})