local Blink = require("@game/ReplicatedStorage/Shared/Networking/client")

Blink.NewFire.On(function(Value: { location: Vector3, reason: string, time: number })
	print(Value)
end)
