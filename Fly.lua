local a=game.Players.LocalPlayer;local b=false;local c=80;local d=game:GetService("RunService")
local e=Instance.new("ScreenGui")e.Name="MacTopFly";e.ResetOnSpawn=false;e.Parent=a:WaitForChild("PlayerGui")
local f=Instance.new("Frame",e)f.Size=UDim2.new(0,220,0,180)f.Position=UDim2.new(0.5,-110,0.5,-90)f.BackgroundColor3=Color3.fromRGB(20,20,20)f.Active=true;f.Draggable=true
local g=Instance.new("TextLabel",f)g.Size=UDim2.new(0.8,0,0.15,0)g.Position=UDim2.new(0,5,0,0)g.Text="⚡ ! Mac Top"g.TextColor3=Color3.fromRGB(255,0,0)g.BackgroundTransparency=1;g.TextScaled=true
local h=Instance.new("TextButton",f)h.Size=UDim2.new(0.2,0,0.15,0)h.Position=UDim2.new(0.8,0,0,0)h.Text="X"h.BackgroundColor3=Color3.fromRGB(255,0,0)h.TextColor3=Color3.new(1,1,1)
h.MouseButton1Click:Connect(function()f.Visible=false end)
local i=Instance.new("TextButton",f)i.Size=UDim2.new(1,-20,0.25,0)i.Position=UDim2.new(0,10,0.18,0)i.Text="FLY OFF"i.BackgroundColor3=Color3.fromRGB(255,0,0)i.TextColor3=Color3.new(1,1,1)
local j=Instance.new("TextLabel",f)j.Size=UDim2.new(1,0,0.15,0)j.Position=UDim2.new(0,0,0.45,0)j.Text="Speed: "..c;j.TextColor3=Color3.new(1,1,1)j.BackgroundTransparency=1
local k=Instance.new("TextButton",f)k.Size=UDim2.new(0.3,0,0.15,0)k.Position=UDim2.new(0.05,0,0.65,0)k.Text="-10"
local l=Instance.new("TextLabel",f)l.Size=UDim2.new(0.3,0,0.15,0)l.Position=UDim2.new(0.35,0,0.65,0)l.Text=c;l.BackgroundTransparency=1;l.TextColor3=Color3.new(1,1,1)
local m=Instance.new("TextButton",f)m.Size=UDim2.new(0.3,0,0.15,0)m.Position=UDim2.new(0.65,0,0.65,0)m.Text="+10"
local n=Instance.new("TextButton",f)n.Size=UDim2.new(0.4,0,0.15,0)n.Position=UDim2.new(0.05,0,0.82,0)n.Text="⬆️"
local o=Instance.new("TextButton",f)o.Size=UDim2.new(0.4,0,0.15,0)o.Position=UDim2.new(0.55,0,0.82,0)o.Text="⬇️"
local p=false;local q=false
n.MouseButton1Down:Connect(function()p=true end)n.MouseButton1Up:Connect(function()p=false end)
o.MouseButton1Down:Connect(function()q=true end)o.MouseButton1Up:Connect(function()q=false end)
local r;local s
local function t(u)local v=u:WaitForChild("HumanoidRootPart")r=Instance.new("Attachment",v)s=Instance.new("LinearVelocity")s.Attachment0=r;s.MaxForce=math.huge;s.VectorVelocity=Vector3.new(0,0,0)s.Parent=v end
local function w()if s then s:Destroy()end;if r then r:Destroy()end end
i.MouseButton1Click:Connect(function()b=not b;if b then i.Text="FLY ON"i.BackgroundColor3=Color3.fromRGB(0,255,0)local x=a.Character or a.CharacterAdded:Wait()t(x)else i.Text="FLY OFF"i.BackgroundColor3=Color3.fromRGB(255,0,0)w()end end)
a.CharacterAdded:Connect(function(y)if b then task.wait(1)t(y)end end)
k.MouseButton1Click:Connect(function()c-=10;j.Text="Speed: "..c;l.Text=c end)
m.MouseButton1Click:Connect(function()c+=10;j.Text="Speed: "..c;l.Text=c end)
d.RenderStepped:Connect(function()if b and s then local z=a.Character;if not z then return end;local A=z:FindFirstChild("Humanoid")if not A then return end;local B=A.MoveDirection;local C=0;if p then C=c end;if q then C=-c end;s.VectorVelocity=Vector3.new(B.X*c,C,B.Z*c)end end)
