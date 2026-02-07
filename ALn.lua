local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- 1. إعداد الواجهة (GUI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Abu_Qaht_Classic"
ScreenGui.Parent = game.CoreGui

-- الزر الدائري (المفتاح)
local OpenBtn = Instance.new("TextButton")
OpenBtn.Parent = ScreenGui
OpenBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
OpenBtn.Position = UDim2.new(0.02, 0, 0.45, 0)
OpenBtn.Size = UDim2.new(0, 55, 0, 55)
OpenBtn.Text = "أبو\nقحط"
OpenBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
OpenBtn.Font = Enum.Font.SourceSansBold
OpenBtn.TextSize = 14
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", OpenBtn).Color = Color3.fromRGB(100, 100, 100)

-- القائمة (زخرفة عادية ومرتبة)
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.1, 0, 0.4, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 120)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame)
local FrameStroke = Instance.new("UIStroke", MainFrame)
FrameStroke.Thickness = 1.5
FrameStroke.Color = Color3.fromRGB(60, 60, 60)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "— قائمة أبو قحط —"
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSans
Title.TextSize = 16

-- شاشة الانتظار
local WaitGui = Instance.new("Frame", ScreenGui)
WaitGui.BackgroundColor3 = Color3.new(0, 0, 0)
WaitGui.Size = UDim2.new(1, 0, 1, 0)
WaitGui.Visible = false
WaitGui.ZIndex = 10
local WaitText = Instance.new("TextLabel", WaitGui)
WaitText.Size = UDim2.new(1, 0, 1, 0)
WaitText.BackgroundTransparency = 1
WaitText.Text = "جاري الانتقال المستقيم..."
WaitText.TextColor3 = Color3.new(1, 1, 1)
WaitText.Font = Enum.Font.SourceSansLight
WaitText.TextSize = 30

-- 2. البرمجة (الثبات والاندفاع)
local isMoving = false
local noclipConn

local function setStaticEffect(state)
    local char = game.Players.LocalPlayer.Character
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if state then
        if hum then hum.PlatformStand = true end
        noclipConn = RunService.Stepped:Connect(function()
            if hrp then 
                hrp.Velocity = Vector3.new(0,0,0) 
                hrp.RotVelocity = Vector3.new(0,0,0) 
            end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() noclipConn = nil end
        if hum then hum.PlatformStand = false end
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = true end
        end
    end
end

local function dashDirect()
    local char = game.Players.LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or isMoving then return end

    local areas = {}
    for _, v in pairs(game.Workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v.Name:lower():find("vip") or v.Name:lower():find("area")) then
            table.insert(areas, v)
        end
    end
    table.sort(areas, function(a, b) return a.Position.Magnitude < b.Position.Magnitude end)
    
    if #areas > 0 then
        isMoving = true
        WaitGui.Visible = true
        setStaticEffect(true)
        
        local targetPos = areas[#areas].Position + Vector3.new(0, 7, 0)
        local tween = TweenService:Create(hrp, TweenInfo.new((hrp.Position - targetPos).Magnitude/500, Enum.EasingStyle.Linear), {
            CFrame = CFrame.new(targetPos, targetPos + hrp.CFrame.LookVector)
        })
        tween:Play()
        tween.Completed:Connect(function()
            setStaticEffect(false)
            WaitGui.Visible = false
            isMoving = false
        end)
    end
end

-- 3. تفعيل الأزرار
OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

local DashBtn = Instance.new("TextButton", MainFrame)
DashBtn.Size = UDim2.new(0.85, 0, 0, 40)
DashBtn.Position = UDim2.new(0.075, 0, 0.45, 0)
DashBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
DashBtn.Text = "اندفاع مستقيم (النهاية)"
DashBtn.TextColor3 = Color3.new(1, 1, 1)
DashBtn.Font = Enum.Font.SourceSans
DashBtn.TextSize = 14
Instance.new("UICorner", DashBtn)
Instance.new("UIStroke", DashBtn).Color = Color3.fromRGB(80, 80, 80)

DashBtn.MouseButton1Click:Connect(dashDirect)
