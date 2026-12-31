local plr = game.Players.LocalPlayer
local input = game:GetService("UserInputService")


local ac2 = script.Parent.Accel2

local br2 = script.Parent.Brake2

input.InputBegan:connect(function(key,processed)
	
	if processed then return end
	if key.KeyCode == Enum.KeyCode.W then
   ac2.Visible = true
   br2.Visible = false
end
end)

input.InputEnded:connect(function(key,processed)
	
	if processed then return end
	if key.KeyCode == Enum.KeyCode.W then
   ac2.Visible = false
   br2.Visible = false
end
end)

input.InputBegan:connect(function(key,processed)
	
	if processed then return end
	if key.KeyCode == Enum.KeyCode.S then
   ac2.Visible = false
   br2.Visible = true
end
end)

input.InputEnded:connect(function(key,processed)
	
	if processed then return end
	if key.KeyCode == Enum.KeyCode.S then
   ac2.Visible = false
   br2.Visible = false
end
end)
