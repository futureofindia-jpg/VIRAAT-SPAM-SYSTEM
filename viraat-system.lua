-- VIRAAT ULTRA HD UI SYSTEM [V5 PRO FINAL]
-- Developer: VIRAAT SINGH

local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Clean old UI
if PlayerGui:FindFirstChild("ViraatUI") then PlayerGui.ViraatUI:Destroy() end

------------------------------------------------
-- LOADING SCREEN
------------------------------------------------
local loadingGui = Instance.new("ScreenGui", PlayerGui)
loadingGui.Name = "ViraatLoading"
local bg = Instance.new("Frame", loadingGui)
bg.Size = UDim2.new(1,0,1,0); bg.BackgroundColor3 = Color3.fromRGB(5,5,10)

local function Create3D(text,pos)
    local holder = Instance.new("Frame",bg)
    holder.Size = UDim2.new(1,0,0,80); holder.Position = pos; holder.BackgroundTransparency = 1
    local shadow = Instance.new("TextLabel",holder)  
    shadow.Size = UDim2.new(1,0,1,0); shadow.Position = UDim2.new(0,4,0,4); shadow.BackgroundTransparency = 1; shadow.Text = text; shadow.Font = Enum.Font.GothamBlack; shadow.TextSize = 48; shadow.TextColor3 = Color3.fromRGB(30,0,60)  
    local mainL = Instance.new("TextLabel",holder)  
    mainL.Size = UDim2.new(1,0,1,0); mainL.BackgroundTransparency = 1; mainL.Text = text; mainL.Font = Enum.Font.GothamBlack; mainL.TextSize = 48; mainL.TextColor3 = Color3.fromRGB(255,120,0)
end

Create3D("VIRAAT SYSTEM",UDim2.new(0,0,0.35,0))
Create3D("LOADING...",UDim2.new(0,0,0.45,0))
task.wait(1.5)
loadingGui:Destroy()

------------------------------------------------
-- MAIN UI
------------------------------------------------
local gui = Instance.new("ScreenGui", PlayerGui); gui.Name = "ViraatUI"
local CLICK = "6895079853"
local function Play(id)
    local s = Instance.new("Sound", SoundService); s.SoundId = "rbxassetid://"..id; s.Volume = 1.5; s:Play(); Debris:AddItem(s,3)
end

local icon = Instance.new("TextButton",gui)
icon.Size = UDim2.new(0,60,0,60); icon.Position = UDim2.new(0.05,0,0.2,0); icon.Text = "V"; icon.Font = Enum.Font.GothamBlack; icon.TextSize = 30; icon.TextColor3 = Color3.new(1,1,1); icon.BackgroundColor3 = Color3.fromRGB(20,0,40); Instance.new("UICorner",icon).CornerRadius = UDim.new(1,0)

local main = Instance.new("Frame",gui)
main.Size = UDim2.new(0,540,0,440); main.Position = UDim2.new(0.5,-270,0.5,-220); main.BackgroundColor3 = Color3.fromRGB(10,10,15); main.Visible = false; main.Active = true; main.Draggable = true
Instance.new("UICorner",main).CornerRadius = UDim.new(0,14)

icon.MouseButton1Click:Connect(function() Play(CLICK); main.Visible = not main.Visible end)

------------------------------------------------
-- TABS LOGIC
------------------------------------------------
local tabBar = Instance.new("Frame",main)
tabBar.Size = UDim2.new(0,130,1,-50); tabBar.Position = UDim2.new(0,0,0,50); tabBar.BackgroundTransparency = 1

local holder = Instance.new("Frame",main)
holder.Size = UDim2.new(1,-130,1,-50); holder.Position = UDim2.new(0,130,0,50); holder.BackgroundTransparency = 1

local pages = {}
local function CreatePage(name)
    local p = Instance.new("ScrollingFrame",holder)
    p.Size = UDim2.new(1,-10,1,-10); p.Position = UDim2.new(0,5,0,5); p.BackgroundTransparency = 1; p.Visible = false; p.CanvasSize = UDim2.new(0,0,2.5,0); p.ScrollBarThickness = 2
    pages[name] = p; return p
end

local function tab(name,pos,page)
    local b = Instance.new("TextButton",tabBar)
    b.Size = UDim2.new(1,0,0,45); b.Position = UDim2.new(0,0,0,pos); b.Text = name; b.Font = Enum.Font.GothamBold; b.BackgroundColor3 = Color3.fromRGB(25,25,30); b.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(function() 
        Play(CLICK)
        for _,pg in pairs(pages) do pg.Visible = false end
        page.Visible = true 
    end)
end

local pMain = CreatePage("MAIN"); local pTheme = CreatePage("THEME"); local pRate = CreatePage("RATE"); local pTrial = CreatePage("TRIAL"); local pCredits = CreatePage("CREDITS")
tab("MAIN", 0, pMain); tab("THEMES", 45, pTheme); tab("RATINGS", 90, pRate); tab("TRIAL", 135, pTrial); tab("CREDITS", 180, pCredits)
pMain.Visible = true

------------------------------------------------
-- 1. MAIN TAB (V5 WORDS & MAX COVERAGE)
------------------------------------------------
local TargetName = Instance.new("TextBox", pMain); TargetName.Size = UDim2.new(0.9,0,0,40); TargetName.PlaceholderText = "TARGET USERNAME"; TargetName.BackgroundColor3 = Color3.fromRGB(20,20,25); TargetName.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner",TargetName)
local DelayInput = Instance.new("TextBox", pMain); DelayInput.Size = UDim2.new(0.9,0,0,40); DelayInput.Position = UDim2.new(0,0,0,50); DelayInput.PlaceholderText = "DELAY (1.5s)"; DelayInput.BackgroundColor3 = Color3.fromRGB(20,20,25); DelayInput.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner",DelayInput)

local currentPattern = "@@@@"
local patterns = {"@@@@", "__", "//__/", "¢°¢°", "====", "$=$=", "¥=¥", "§×§", "####", "!!!!", "????"}
local patLbl = Instance.new("TextLabel", pMain); patLbl.Size = UDim2.new(1,0,0,30); patLbl.Position = UDim2.new(0,0,0,100); patLbl.Text = "PATTERN: "..currentPattern; patLbl.TextColor3 = Color3.new(1,1,1); patLbl.BackgroundTransparency = 1
local nextPat = Instance.new("TextButton", pMain); nextPat.Size = UDim2.new(0.9,0,0,35); nextPat.Position = UDim2.new(0,0,0,135); nextPat.Text = "CHANGE PATTERN"; nextPat.BackgroundColor3 = Color3.fromRGB(40,40,50); nextPat.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner",nextPat)

local StartBtn = Instance.new("TextButton", pMain); StartBtn.Size = UDim2.new(0.9,0,0,50); StartBtn.Position = UDim2.new(0,0,0,185); StartBtn.Text = "START SPAM BOT"; StartBtn.BackgroundColor3 = Color3.fromRGB(0,150,0); StartBtn.TextColor3 = Color3.new(1,1,1); StartBtn.Font = Enum.Font.GothamBlack; Instance.new("UICorner",StartBtn)

local pIdx = 1
nextPat.MouseButton1Click:Connect(function() Play(CLICK); pIdx = (pIdx % #patterns) + 1; currentPattern = patterns[pIdx]; patLbl.Text = "PATTERN: "..currentPattern end)

local isSpamming = false
local roasts = {"GRAVITY","QUANTUM","ENTROPY","EVOLUTION","DNA","NEURON","PHOTOSYNTHESIS","BLACK HOLE","RELATIVITY","OXIDATION","FUSION","FISSION","GENETICS","MITOCHONDRIA","CELL","ATOM","MOLECULE","PROTON","NEUTRON","ELECTRON","PHOTON","WAVE FUNCTION","BIG BANG","DARK MATTER","DARK ENERGY","SUPERNOVA","NEUTRON STAR","QUASAR","HYPERSONIC","THERMODYNAMICS","DOOR","HONEY","TOY","AIR","BAG","AIR CONDITIONER","KADDA","REHMAN DAIKAT","ALLAH","PAKISTAN","REMOTE","TABLE","TV","CAR","TYRE","SHOES","WIFI","CHASHMA","EARPHONE","BALLS OF STEEL","DIO","SUZUKI ACCESS 125","PERFUME","SCREEN","PANIPURI","PILLOW","FAN","BAR","HOSTEL","THHUK","BMW-S1000RR","REDMI","XIAOMI","POTTY","BLOOD","TEETH","TISSUE","BOOKS","WOWWW","BILLI","VEGETA","CRAZE","SPICES","MASALA","HONDA","DHURANDAR","VACCUM","GRIPER KI BIWI","PEN","INK","VWS","TATTI","LAITRING","UNGLI","HEHEHE","BHAR BHAR DAPABIM","TUNG TUNG SAHUR","EGG","MOUNTAIN","CHHADI","LIPSTICK"}

StartBtn.MouseButton1Click:Connect(function()
    Play(CLICK); isSpamming = not isSpamming; StartBtn.Text = isSpamming and "STOP SPAM BOT" or "START SPAM BOT"; StartBtn.BackgroundColor3 = isSpamming and Color3.fromRGB(150,0,0) or Color3.fromRGB(0,150,0)
    if isSpamming then task.spawn(function()
        local rIdx = 1
        while isSpamming do
            local target = TargetName.Text ~= "" and TargetName.Text:upper() or "USER"
            local d = tonumber(DelayInput.Text) or 1.5
            local word = roasts[rIdx]
            local base = " " .. target .. " TMKX MEH " .. word
            local rep = math.floor((198 - #base) / #currentPattern)
            local msg = string.rep(currentPattern, rep) .. base
            local ch = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
            if ch then ch:SendAsync(msg) end
            rIdx = (rIdx % #roasts) + 1; task.wait(d)
        end
    end) end
end)

------------------------------------------------
-- 2. THEMES TAB
------------------------------------------------
local tList = {["Yellow"]=Color3.fromRGB(255,220,0),["Blood"]=Color3.fromRGB(140,0,0),["Red"]=Color3.fromRGB(255,0,0),["Purple"]=Color3.fromRGB(160,32,240),["Green"]=Color3.fromRGB(0,255,0),["Blue Dark"]=Color3.fromRGB(0,0,150),["Sky Blue"]=Color3.fromRGB(0,190,255),["Black"]=Color3.fromRGB(0,0,0)}
local ty = 0
for name, col in pairs(tList) do
    local b = Instance.new("TextButton", pTheme); b.Size = UDim2.new(0.9,0,0,35); b.Position = UDim2.new(0,0,0,ty); b.Text = name.." THEME"; b.BackgroundColor3 = col; b.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(function() Play(CLICK); main.BackgroundColor3 = col end); ty = ty + 40
end

------------------------------------------------
-- 3. RATINGS TAB (NEWLY ADDED)
------------------------------------------------
local rateTitle = Instance.new("TextLabel", pRate); rateTitle.Size = UDim2.new(1,0,0,40); rateTitle.Text = "RATE V5 SCRIPT"; rateTitle.TextColor3 = Color3.new(1,1,1); rateTitle.BackgroundTransparency = 1; rateTitle.Font = Enum.Font.GothamBold; rateTitle.TextSize = 20

local stars = {}
local selectedRating = 0
for i = 1, 10 do
    local s = Instance.new("TextButton", pRate)
    s.Size = UDim2.new(0, 30, 0, 30); s.Position = UDim2.new(0, (i-1)*34, 0, 50)
    s.Text = "★"; s.TextColor3 = Color3.fromRGB(50, 50, 50); s.BackgroundTransparency = 1; s.TextSize = 25; stars[i] = s
    s.MouseButton1Click:Connect(function()
        Play(CLICK); selectedRating = i
        for index, star in pairs(stars) do star.TextColor3 = index <= i and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(50, 50, 50) end
    end)
end

local subBtn = Instance.new("TextButton", pRate); subBtn.Size = UDim2.new(0.9,0,0,45); subBtn.Position = UDim2.new(0,0,0,100); subBtn.Text = "SUBMIT RATING"; subBtn.BackgroundColor3 = Color3.fromRGB(255, 120, 0); subBtn.TextColor3 = Color3.new(1,1,1); subBtn.Font = Enum.Font.GothamBlack; Instance.new("UICorner", subBtn)
subBtn.MouseButton1Click:Connect(function() 
    Play(CLICK) 
    if selectedRating > 0 then subBtn.Text = "THANK YOU FOR "..selectedRating.."/10!" task.wait(2) subBtn.Text = "SUBMIT RATING" end 
end)

------------------------------------------------
-- 4. TRIAL TAB
------------------------------------------------
local tl = Instance.new("TextLabel", pTrial); tl.Size = UDim2.new(1,0,1,0); tl.BackgroundTransparency = 1; tl.TextColor3 = Color3.new(1,1,1); tl.TextWrapped = true; tl.Font = Enum.Font.GothamBold; tl.TextXAlignment = 0; tl.TextYAlignment = 0; tl.TextSize = 14
tl.Text = [[USE THESE PATTERNS FOR NO TAGS @@@@ and ___ and simple is that

ANTI TAG SYSTEM
A FIRST COMMUNITY SCRIPT WHO HAS AN ANTI TAG FEATURE AND IN FUTURE WE ARE GONNA BRING MORE TABS FORYALL IF ANY GLOBAL ISSUE OR SERVER ISSUE IN THIS SCRIPT KINDLY CONTACT US FROM THE CREDITS SECTION

79 PATTERNS IN THE SCRIPT
69 FPS SCRIPT
2 GB SCRIPT]]

------------------------------------------------
-- 5. CREDITS TAB
------------------------------------------------
local cr = Instance.new("TextLabel", pCredits); cr.Size = UDim2.new(1,0,1,0); cr.BackgroundTransparency = 1; cr.TextColor3 = Color3.new(1,1,1); cr.Font = Enum.Font.GothamBold; cr.TextXAlignment = 0; cr.TextYAlignment = 0; cr.TextSize = 15; cr.TextWrapped = true
cr.Text = [[SCRIPT MADE BY VIRAAT SINGH

INSTAGRAM ID;- viraatsingh1617

Roblox ld ;- VIRAATI0

Roblox id ;- viraat_shukla16

Script developer ;- Viraat Singh

Pattern designer ;- Manbir Khalsa Singh

Co Investers and Funders of our script ;- NEXUS BROTHERS]]

print("VIRAAT V5 PRO [FULL VERSION] LOADED")
