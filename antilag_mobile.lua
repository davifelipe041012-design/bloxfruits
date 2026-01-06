-- BLOX FRUITS ANTI-LAG MOBILE (DELTA)

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

-- LIMPA EFEITOS PESADOS
for _,v in ipairs(Lighting:GetChildren()) do
	if v:IsA("PostEffect")
	or v:IsA("Atmosphere")
	or v:IsA("Sky") then
		v:Destroy()
	end
end

Lighting.Brightness = 1
Lighting.GlobalShadows = false
Lighting.FogStart = 0
Lighting.FogEnd = 9e9
Lighting.Ambient = Color3.fromRGB(170,170,170)
Lighting.OutdoorAmbient = Color3.fromRGB(170,170,170)
Lighting.ClockTime = 14
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0

-- SKY LEVE
local sky = Instance.new("Sky")
sky.SkyboxBk = "rbxassetid://0"
sky.SkyboxDn = "rbxassetid://0"
sky.SkyboxFt = "rbxassetid://0"
sky.SkyboxLf = "rbxassetid://0"
sky.SkyboxRt = "rbxassetid://0"
sky.SkyboxUp = "rbxassetid://0"
sky.Parent = Lighting

-- ANTI-LAG MAPA
local function optimize(obj)
	if obj:IsA("BasePart") then
		obj.Material = Enum.Material.SmoothPlastic
		obj.CastShadow = false
	elseif obj:IsA("Decal") or obj:IsA("Texture") then
		obj.Transparency = 1
	elseif obj:IsA("ParticleEmitter")
	or obj:IsA("Trail")
	or obj:IsA("Beam") then
		obj.Enabled = false
	end
end

for _,obj in ipairs(workspace:GetDescendants()) do
	optimize(obj)
end

workspace.DescendantAdded:Connect(function(obj)
	task.wait()
	optimize(obj)
end)

-- ÁGUA
pcall(function()
	local t = workspace:FindFirstChildOfClass("Terrain")
	if t then
		t.WaterWaveSize = 0
		t.WaterWaveSpeed = 0
		t.WaterReflectance = 0
		t.WaterTransparency = 1
	end
end)

print("ANTI-LAG BLOX FRUITS MOBILE ATIVO")
