local Players = game:GetService("Players")
local Rules = require(script.Parent.Rules)
local V, rgb = Vector3.new, Color3.fromRGB
local function block(name, pos, size, color, material, class)
    local p = Instance.new(class or "Part")
    p.Name, p.Anchored, p.Size, p.Position = name, true, size, pos
    p.Material, p.Color = material or Enum.Material.Slate, color
    p.Parent = workspace
    return p
end
local function interact(p, title, action)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText, prompt.ObjectText = title, p.Name
    prompt.MaxActivationDistance, prompt.HoldDuration = 10, 0.25
    prompt.Parent = p
    prompt.Triggered:Connect(function(player)
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local h = char and char:FindFirstChildOfClass("Humanoid")
        if p.Parent and prompt.Enabled and root and h and h.Health > 0 and (root.Position-p.Position).Magnitude <= 11 then
            action(player,prompt)
        end
    end)
end
local function add(player, key, count)
    player:SetAttribute(key,(player:GetAttribute(key) or 0)+count)
end
local function bank(player)
    local left, score = Rules.bank(player:GetAttribute("Cargo") or 0)
    player:SetAttribute("Cargo",left)
    add(player,"Score",score)
end
local function hud(player, message)
    local gui = player:FindFirstChildOfClass("PlayerGui")
    if not gui then return end
    local panel = gui:FindFirstChild("Status")
    if not panel then
        panel = Instance.new("ScreenGui")
        panel.Name, panel.ResetOnSpawn = "Status", false
        local label = Instance.new("TextLabel")
        label.Name, label.Size = "Readout", UDim2.fromScale(0.84,0.09)
        label.Position = UDim2.fromScale(0.08,0.02)
        label.BackgroundColor3, label.BackgroundTransparency = rgb(12,20,35),0.15
        label.TextColor3, label.TextScaled, label.Font = rgb(235,245,225),true,Enum.Font.GothamBold
        label.Parent, panel.Parent = panel, gui
    end
    panel.Readout.Text = message
end
local lighting = game:GetService("Lighting")
lighting.ClockTime, lighting.Brightness = 17, 2
workspace.Terrain.WaterColor = rgb(14,86,110)
workspace.Terrain:FillBlock(CFrame.new(0,-24,0),V(160,48,160),Enum.Material.Water)
block("Shelf",V(0,-49,0),V(160,2,160),rgb(21,50,67))
block("Pontoon",V(0,0,0),V(16,1,16),rgb(186,126,64),Enum.Material.Metal,"SpawnLocation")
local bell = block("Bell",V(0,3,-6),V(3,4,3),rgb(253,178,63),Enum.Material.Neon)
local hunter = block("Listener",V(40,-22,0),V(7,4,5),rgb(253,68,62),Enum.Material.Neon)
hunter.Shape, hunter.CanCollide = Enum.PartType.Ball,false
local last, target = -100, V(0,-12,0)
local pearls = {}
for i=1,24 do
    local a, radius = i*2.4, 14+i*1.8
    local x,z,y = math.cos(a)*radius, math.sin(a)*radius, -8-(i%7)*5
    block("Chimney",V(x,(y-48)/2,z),V(5,48+y,5),rgb(36,81,84))
    local p = block("Pearl",V(x,y+1,z),V(2,2,2),rgb(106,255,210),Enum.Material.Neon)
    p.Shape, p.CanCollide = Enum.PartType.Ball,false
    local glow = Instance.new("Highlight")
    glow.Enabled, glow.FillColor, glow.Parent = false,p.Color,p
    interact(p,"Gather",function(player,prompt)
        prompt.Enabled, p.Transparency, glow.Enabled = false,1,false
        add(player,"Cargo",1)
        task.delay(30,function() p.Transparency, prompt.Enabled = 0,true end)
    end)
    pearls[p] = glow
end
interact(bell,"Bank 3 / Ping",function(player)
    bank(player)
    local now = time()
    if not Rules.audible(now,last) then return end
    last = now
    target = V(0,-9,-6)
    for p,glow in pairs(pearls) do glow.Enabled = p.Transparency == 0 end
    task.delay(5,function() for _,glow in pairs(pearls) do glow.Enabled = false end end)
end)
local prev = time()
while task.wait(0.15) do
    local now = time()
    local dt = now-prev
    prev = now
    local hunting = now-last < 8
    local goal = hunting and target or V(34*math.cos(now/6),-22,34*math.sin(now/6))
    local diff = goal-hunter.Position
    hunter.Position += diff*math.min(1,dt*(hunting and 9 or 5)/math.max(diff.Magnitude,0.01))
    for _,pl in Players:GetPlayers() do
        local char = pl.Character
        local h = char and char:FindFirstChildOfClass("Humanoid")
        local head = char and char:FindFirstChild("Head")
        if h and head and h.Health > 0 then
            local air = Rules.air(pl:GetAttribute("Air") or 45,head.Position.Y < 0,dt)
            pl:SetAttribute("Air",air)
            if air <= 0 or (head.Position-hunter.Position).Magnitude < 5 then h.Health = 0 end
            hud(pl,("AIR %02d   /   Pearls %d of 3   /   Banked sets %d\n%s"):format(math.ceil(air),pl:GetAttribute("Cargo") or 0,pl:GetAttribute("Score") or 0,hunting and "LISTENER INBOUND   â€¢   Avoid red" or "Dive for cyan pearls   â€¢   Return to gold"))
        end
        if not h or h.Health <= 0 then pl:SetAttribute("Cargo",0) pl:SetAttribute("Air",45) end
    end
end
