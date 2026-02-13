-- [[ KIMBAOHUB V90 - CHUYÊN BIỆT HEADLESS & FULL 20+ CHỨC NĂNG ]]
local LP = game:GetService("Players").LocalPlayer
local RS = game:GetService("RunService")
local TS = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")

_G.Kbao = _G.Kbao or {
    StealMod = false, LockedPos = false, SpeedMod = false, JumpMod = false, 
    Fly = false, InfJump = false, NoClip = false, Invisible = false,
    Fling = false, ESP = false, Spin = false, FullBright = false,
    Headless = false, NoSit = false, AutoClick = false, LowRender = false,
    CurrentAnim = nil
}

local function CreateUI()
    if CoreGui:FindFirstChild("KIMBAOHUB") then CoreGui.KIMBAOHUB:Destroy() end
    local ScreenGui = Instance.new("ScreenGui", CoreGui); ScreenGui.Name = "KIMBAOHUB"; ScreenGui.ResetOnSpawn = false

    local Main = Instance.new("Frame", ScreenGui)
    Main.Size = UDim2.new(0, 620, 0, 420); Main.Position = UDim2.new(0.5, -310, 0.5, -210)
    Main.BackgroundColor3 = Color3.fromRGB(10, 8, 18); Main.BackgroundTransparency = 0.1
    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
    local Glow = Instance.new("UIStroke", Main); Glow.Thickness = 3; Glow.Color = Color3.fromRGB(180, 120, 255)

    local Logo = Instance.new("TextLabel", Main)
    Logo.Text = "KIMBAOHUB"; Logo.Size = UDim2.new(0, 200, 0, 40); Logo.Position = UDim2.new(0, 20, 0, 12)
    Logo.TextColor3 = Color3.fromRGB(200, 160, 255); Logo.Font = Enum.Font.GothamBold; Logo.TextSize = 22; Logo.BackgroundTransparency = 1; Logo.TextXAlignment = 0

    local Content = Instance.new("Frame", Main); Content.Size = UDim2.new(1, -180, 1, -80); Content.Position = UDim2.new(0, 170, 0, 70); Content.BackgroundTransparency = 1
    local Pages = {}
    local function CreatePage(name)
        local p = Instance.new("ScrollingFrame", Content); p.Size = UDim2.new(1, 0, 1, 0); p.BackgroundTransparency = 1; p.Visible = false; p.ScrollBarThickness = 2; p.CanvasSize = UDim2.new(0,0,2,0)
        Instance.new("UIListLayout", p).Padding = UDim.new(0, 8); Pages[name] = p
        return p
    end
    
    local Tabs = {["Chính"]="Main", ["Hành động"]="Actions", ["Người Chơi"]="Local", ["Troll"]="Troll", ["Tiện ích"]="Misc"}
    for vn, en in pairs(Tabs) do CreatePage(en) end
    Pages["Main"].Visible = true

    local TabSide = Instance.new("Frame", Main); TabSide.Size = UDim2.new(0, 150, 1, -70); TabSide.Position = UDim2.new(0, 10, 0, 65); TabSide.BackgroundTransparency = 1
    Instance.new("UIListLayout", TabSide).Padding = UDim.new(0, 5)
    for vn, en in pairs(Tabs) do
        local b = Instance.new("TextButton", TabSide); b.Size = UDim2.new(1, 0, 0, 36); b.Text = vn; b.BackgroundColor3 = Color3.fromRGB(35, 25, 60); b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamMedium; Instance.new("UICorner", b)
        b.MouseButton1Click:Connect(function() for _,p in pairs(Pages) do p.Visible = false end Pages[en].Visible = true end)
    end

    local function AddToggle(parent, txt, key)
        local f = Instance.new("Frame", parent); f.Size = UDim2.new(1,-10,0,38); f.BackgroundColor3 = Color3.fromRGB(25, 20, 45); Instance.new("UICorner", f)
        local b = Instance.new("TextButton", f); b.Size = UDim2.new(0,35,0,18); b.Position = UDim2.new(1,-45,0.5,-9); b.BackgroundColor3 = _G.Kbao[key] and Color3.fromRGB(180, 100, 255) or Color3.fromRGB(60, 55, 85); b.Text = ""; Instance.new("UICorner", b).CornerRadius = UDim.new(1,0)
        local l = Instance.new("TextLabel", f); l.Size = UDim2.new(0.7,0,1,0); l.Position = UDim2.new(0,12,0,0); l.Text = txt; l.TextColor3 = Color3.new(1,1,1); l.BackgroundTransparency = 1; l.TextXAlignment = 0; l.Font = Enum.Font.Gotham; l.TextSize = 13
        b.MouseButton1Click:Connect(function() _G.Kbao[key] = not _G.Kbao[key] b.BackgroundColor3 = _G.Kbao[key] and Color3.fromRGB(180, 100, 255) or Color3.fromRGB(60, 55, 85) end)
    end

    -- --- ĐĂNG KÝ 20+ CHỨC NĂNG ---
    AddToggle(Pages["Main"], "Nút Húp & Khóa", "StealMod")
    AddToggle(Pages["Main"], "Không Tự Ngồi", "NoSit")
    AddToggle(Pages["Local"], "Bay (Fly)", "Fly")
    AddToggle(Pages["Local"], "Tốc Độ (Speed)", "SpeedMod")
    AddToggle(Pages["Local"], "Nhảy Cao (Jump)", "JumpMod")
    AddToggle(Pages["Local"], "Xuyên Tường (NoClip)", "NoClip")
    AddToggle(Pages["Local"], "BIẾN MẤT ĐẦU (Headless)", "Headless")
    AddToggle(Pages["Troll"], "Phá Văng (Fling)", "Fling")
    AddToggle(Pages["Troll"], "Xoay Người (Spin)", "Spin")
    AddToggle(Pages["Troll"], "ESP Người Chơi", "ESP")
    AddToggle(Pages["Misc"], "Sáng Đêm (FullBright)", "FullBright")
    AddToggle(Pages["Misc"], "Giảm Lag", "LowRender")

    -- --- TAB HÀNH ĐỘNG (FULL TIKTOK) ---
    local function AddAct(n, id)
        local b = Instance.new("TextButton", Pages["Actions"]); b.Size = UDim2.new(1,-10,0,32); b.Text = "🕺 "..n; b.BackgroundColor3 = Color3.fromRGB(50, 30, 100); b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.Gotham; Instance.new("UICorner", b)
        b.MouseButton1Click:Connect(function() pcall(function() if _G.Kbao.CurrentAnim then _G.Kbao.CurrentAnim:Stop() end local a = Instance.new("Animation"); a.AnimationId = "rbxassetid://"..id _G.Kbao.CurrentAnim = LP.Character.Humanoid:LoadAnimation(a) _G.Kbao.CurrentAnim:Play() end) end)
    end
    AddAct("Nhảy 67 TikTok", "148840339"); AddAct("Múa Lân", "15403008112"); AddAct("MJ Moonwalk", "30196114"); AddAct("Robot Dance", "333839175"); AddAct("Dab Style", "248263260"); AddAct("Zombie Dance", "616159553"); AddAct("Lắc Lư Chill", "180436148"); AddAct("Breakdance", "313729866")

    -- NÚT HÚP & KHÓA
    local StealBtn = Instance.new("TextButton", ScreenGui); StealBtn.Size = UDim2.new(0, 75, 0, 75); StealBtn.Position = UDim2.new(0.8, 0, 0.7, 0); StealBtn.BackgroundColor3 = Color3.fromRGB(180, 100, 255); StealBtn.Text = "HÚP"; StealBtn.Font = Enum.Font.GothamBold; Instance.new("UICorner", StealBtn).CornerRadius = UDim.new(1,0); StealBtn.Visible = false
    local LockBtn = Instance.new("TextButton", ScreenGui); LockBtn.Size = UDim2.new(0, 35, 0, 35); LockBtn.Position = UDim2.new(0.8, 20, 0.7, -40); LockBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55); LockBtn.Text = "🔓"; Instance.new("UICorner", LockBtn).CornerRadius = UDim.new(1,0); LockBtn.Visible = false

    LockBtn.MouseButton1Click:Connect(function() _G.Kbao.LockedPos = not _G.Kbao.LockedPos LockBtn.Text = _G.Kbao.LockedPos and "🔒" or "🔓" end)
    StealBtn.MouseButton1Click:Connect(function() pcall(function() for _,p in pairs(game.Players:GetPlayers()) do if p ~= LP and p.Character and p.Character.Humanoid.SeatPart then LP.Character.HumanoidRootPart.CFrame = p.Character.Humanoid.SeatPart.CFrame task.wait(0.1) p.Character.Humanoid.SeatPart:Sit(LP.Character.Humanoid) break end end end) end)

    -- VÒNG LẶP LOGIC (XỬ LÝ HEADLESS MỚI)
    RS.Heartbeat:Connect(function()
        pcall(function()
            local char = LP.Character; local hum = char.Humanoid; local hrp = char.HumanoidRootPart
            StealBtn.Visible = _G.Kbao.StealMod; LockBtn.Visible = _G.Kbao.StealMod
            
            -- CHỈ LÀM BIẾN MẤT ĐẦU
            if _G.Kbao.Headless then
                if char:FindFirstChild("Head") then
                    char.Head.Transparency = 1
                    if char.Head:FindFirstChild("face") then char.Head.face.Transparency = 1 end
                    -- Ép kích thước đầu nhỏ lại để chắc chắn biến mất
                    if char.Head:FindFirstChildOfClass("SpecialMesh") then
                        char.Head:FindFirstChildOfClass("SpecialMesh").Scale = Vector3.new(0,0,0)
                    end
                end
            else
                if char:FindFirstChild("Head") then
                    char.Head.Transparency = 0
                    if char.Head:FindFirstChild("face") then char.Head.face.Transparency = 0 end
                    if char.Head:FindFirstChildOfClass("SpecialMesh") then
                        char.Head:FindFirstChildOfClass("SpecialMesh").Scale = Vector3.new(1.2, 1.2, 1.2) -- Giá trị mặc định
                    end
                end
            end

            hum.WalkSpeed = _G.Kbao.SpeedMod and 100 or 16
            hum.JumpPower = _G.Kbao.JumpMod and 150 or 50
            if _G.Kbao.Fly then hrp.Velocity = Vector3.new(0, 2, 0) end
            if _G.Kbao.NoClip then for _, v in pairs(char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end
            if _G.Kbao.Fling then hrp.Velocity = Vector3.new(99999, 99999, 99999) RS.RenderStepped:Wait() hrp.Velocity = Vector3.new(0,0,0) end
        end)
    end)

    -- KÉO THẢ & NÚT K
    local function Drag(obj, lockable)
        local drag, start, startPos
        obj.InputBegan:Connect(function(i) if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and not (lockable and _G.Kbao.LockedPos) then drag = true; start = i.Position; startPos = obj.Position end end)
        obj.InputChanged:Connect(function(i) if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local d = i.Position - start; obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end end)
        obj.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
    end
    Drag(Main, false); Drag(StealBtn, true); Drag(LockBtn, true)

    local K = Instance.new("TextButton", ScreenGui); K.Size = UDim2.new(0, 45, 0, 45); K.Position = UDim2.new(0, 15, 0.5, 0); K.Text = "K"; K.BackgroundColor3 = Color3.fromRGB(30, 20, 50); Instance.new("UICorner", K).CornerRadius = UDim.new(1,0); Instance.new("UIStroke", K).Color = Color3.fromRGB(180, 100, 255)
    K.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)
    Drag(K, false)
end

LP.CharacterAdded:Connect(function() repeat task.wait() until LP.Character:FindFirstChild("HumanoidRootPart") task.wait(0.5) CreateUI() end)
CreateUI()
