local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Blink = require(ReplicatedStorage.Shared.Networking.server)
local FireService = {}

function Log(text: string, level: "log" | "warn" | "error")
	if level == "log" then
		print("[FS]", text)
	elseif level == "warn" then
		warn("[FS]", text)
	elseif level == "error" then
		error("[FS] " .. text)
	end
end

function FireService:Start()
	Log("Started", "log")
	local Folder = Instance.new("Folder")
	Folder.Name = "FireParts"
	Folder.Parent = workspace

	task.spawn(function()
		while true do
			task.wait(5)
			self:StartFire()
		end
	end)
end

function FireService:StartFire()
	local MappingsInstance = ReplicatedStorage.Shared.FireMappings
	local Mappings = ReplicatedStorage.Shared.FireMappings:GetChildren()
	local Fire = Mappings[math.random(1, #Mappings)]:Clone()
	assert(Fire, "[FS] No fires in the fire folder to insert")
	if MappingsInstance:GetAttribute("LastFire") == Fire.Name or workspace.FireParts:FindFirstChild(Fire.Name) then
		Log("fire already taken or last fire", "warn")
		Log(`{workspace.FireParts:FindFirstChild(Fire.Name)} | {MappingsInstance:GetAttribute("LastFire")}`, "warn")
		return
	end
	MappingsInstance:SetAttribute("LastFire", Fire.Name)
	Fire.Parent = workspace.FireParts
	Blink.NewFire.FireAll({ location = Fire.PosPart.Position, reason = "Lowk idk", time = 1 })
end

return FireService
