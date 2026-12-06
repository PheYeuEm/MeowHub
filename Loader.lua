local route = getgenv().__MEOW_SCRIPT_ROUTE or "bf_main"
if not route then
	local p = game:GetService("Players").LocalPlayer
	if p then
		p:Kick("No script route specified.")
	end
	return
end
return loadstring(game:HttpGet("https://raw.githubusercontent.com/TaoLaPheDepZai/MeowHub/refs/heads/main/" .. route .. ".lua"))()
