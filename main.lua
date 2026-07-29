-- ════════════════════════════════════════════════════════
-- 👹 GEF ULTIMATE HUB | Best Survival Script
-- ════════════════════════════════════════════════════════

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "👹 GEF: ULTIMATE HUB 2026",
   Icon = 0,
   LoadingTitle = "Загрузка GEF Hub...",
   LoadingSubtitle = "by Gemini Collaborator",
   Theme = "Bloom", -- Стильная неоновая тема

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false,

   ConfigurationSaving = {
      Enabled = true,
      FolderName = "GEF_Hub_Configs",
      FileName = "GEF_Config"
   },

   KeySystem = false -- Без ключей, сразу запуск
})

-- ════════════════  ПЕРЕМЕННЫЕ И СТЕЙТЫ  ════════════════
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

local States = {
    AutoCollect = false,
    GefESP = false,
    ItemESP = false,
    Fullbright = false,
    Noclip = false,
    Fly = false,
    Speed = 16,
    Jump = 50
}

-- ════════════════  ВКЛАДКИ  ════════════════
local MainTab = Window:CreateTab("🌾 Фарм и Лут", 4483362458)
local GefTab = Window:CreateTab("👹 Монстр (GEF)", 4483362458)
local VisualTab = Window:CreateTab("👁️ Визуалы / ESP", 4483362458)
local PlayerTab = Window:CreateTab("⚡ Игрок & Физика", 4483362458)
local TeleportTab = Window:CreateTab("🌀 Телепорты", 4483362458)

-- ════════════════  1. ФАРМ И ЛУТ  ════════════════
MainTab:CreateSection("Автоматизация сбора")

MainTab:CreateToggle({
   Name = "💰 Авто-сбор всего Лута / Скрапа",
   CurrentValue = false,
   Flag = "AutoCollectLoot",
   Callback = function(Value)
      States.AutoCollect = Value
      if Value then
          Rayfield:Notify({Title = "Фарм включен", Content = "Скрипт собирает близлежащий лут!", Duration = 3})
      end
   end,
})

-- Логика Автосбора
task.spawn(function()
    while task.wait(0.3) do
        if States.AutoCollect then
            pcall(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("BasePart") or obj:IsA("MeshPart") then
                            local name = obj.Name:lower()
                            if name:find("scrap") or name:find("money") or name:find("coin") or name:find("medkit") or name:find("item") or name:find("bandage") then
                                firetouchinterest(hrp, obj, 0)
                                firetouchinterest(hrp, obj, 1)
                            end
                        end
                    end
                end
            end)
        end
    end
end)

-- ════════════════  2. ВСЁ ПРО ГЕФА (GEF)  ════════════════
GefTab:CreateSection("Детектор и защиты")

GefTab:CreateToggle({
   Name = "🔴 ESP / Подсветка ГЕФа",
   CurrentValue = false,
   Flag = "GefESP_Toggle",
   Callback = function(Value)
      States.GefESP = Value
   end,
})

GefTab:CreateButton({
   Name = "🚨 Телепорт в безопасное место от ГЕФа",
   Callback = function()
      local char = LocalPlayer.Character
      local hrp = char and char:FindFirstChild("HumanoidRootPart")
      if hrp then
          hrp.CFrame = hrp.CFrame + Vector3.new(0, 120, 0) -- Взлёт в воздух в безопасную зону
          Rayfield:Notify({Title = "Спасение!", Content = "Вы подпрыгнули над картой!", Duration = 2})
      end
   end,
})

-- ════════════════  3. ВИЗУАЛЫ И ESP  ════════════════
VisualTab:CreateSection("Освещение и подсветка")

VisualTab:CreateToggle({
   Name = "💡 Ночное зрение (Fullbright)",
   CurrentValue = false,
   Flag = "Fullbright_Toggle",
   Callback = function(Value)
      States.Fullbright = Value
      if Value then
          Lighting.Ambient = Color3.fromRGB(255, 255, 255)
          Lighting.Brightness = 2
          Lighting.GlobalShadows = false
      else
          Lighting.Ambient = Color3.fromRGB(127, 127, 127)
          Lighting.Brightness = 1
          Lighting.GlobalShadows = true
      end
   end,
})

VisualTab:CreateToggle({
   Name = "📦 ESP на предметы и ящики",
   CurrentValue = false,
   Flag = "ItemESP_Toggle",
   Callback = function(Value)
      States.ItemESP = Value
   end,
})

-- Loop для ESP
RunService.RenderStepped:Connect(function()
    if States.GefESP or States.ItemESP then
        for _, v in pairs(Workspace:GetChildren()) do
            -- ESP на ГЕФа
            if States.GefESP and (v.Name:lower():find("gef") or v:FindFirstChild("GEF")) then
                if not v:FindFirstChild("GEF_Highlight") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "GEF_Highlight"
                    hl.FillColor = Color3.fromRGB(255, 0, 0)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.Parent = v
                end
            end
            -- ESP на Лут
            if States.ItemESP and (v.Name:lower():find("scrap") or v.Name:lower():find("chest") or v.Name:lower():find("item")) then
                if not v:FindFirstChild("Item_Highlight") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "Item_Highlight"
                    hl.FillColor = Color3.fromRGB(0, 255, 150)
                    hl.Parent = v
                end
            end
        end
    end
end)

-- ════════════════  4. ИГРОК И ДВИЖЕНИЕ  ════════════════
PlayerTab:CreateSection("Характеристики персонажа")

PlayerTab:CreateSlider({
   Name = "Скорость ходьбы (Speed)",
   Range = {16, 250},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
      States.Speed = Value
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
          LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end
   end,
})

PlayerTab:CreateSlider({
   Name = "Сила прыжка (Jump)",
   Range = {50, 300},
   Increment = 5,
   Suffix = "Power",
   CurrentValue = 50,
   Flag = "JumpSlider",
   Callback = function(Value)
      States.Jump = Value
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
          LocalPlayer.Character.Humanoid.JumpPower = Value
      end
   end,
})

PlayerTab:CreateToggle({
   Name = "👻 Проход сквозь стены (Noclip)",
   CurrentValue = false,
   Flag = "Noclip_Toggle",
   Callback = function(Value)
      States.Noclip = Value
   end,
})

RunService.Stepped:Connect(function()
    if States.Noclip and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- ════════════════  5. ТЕЛЕПОРТЫ  ════════════════
TeleportTab:CreateSection("Точки телепортации")

TeleportTab:CreateButton({
   Name = "🏕️ ТП на Базу / Спавн",
   Callback = function()
      local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
      if hrp and Workspace:FindFirstChild("SpawnLocation") then
          hrp.CFrame = Workspace.SpawnLocation.CFrame + Vector3.new(0, 5, 0)
      end
   end,
})

TeleportTab:CreateButton({
   Name = "📦 ТП к случайному скрапу",
   Callback = function()
      local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
      if hrp then
          for _, v in pairs(Workspace:GetDescendants()) do
              if v:IsA("BasePart") and v.Name:lower():find("scrap") then
                  hrp.CFrame = v.CFrame + Vector3.new(0, 3, 0)
                  break
              end
          end
      end
   end,
})

-- Автоматический респавн настроек
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.8)
    local hum = char:WaitForChild("Humanoid")
    hum.WalkSpeed = States.Speed
    hum.JumpPower = States.Jump
end)

Rayfield:Notify({
   Title = "Успешный запуск!",
   Content = "GEF Hub загружен. Наслаждайся игрой!",
   Duration = 5,
   Image = 4483362458,
})
