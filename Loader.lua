local BASE_URL = "https://raw.githubusercontent.com/TaoLaPheDepZai/MeowHub/refs/heads/main/"
local DEFAULT_ROUTE = "mainbf"
local function getRoute()
	local route = getgenv().MeowHubRoute or DEFAULT_ROUTE
	if type(route) ~= "string" or route == "" then
		return nil
	end
	if not route:match("^[%w_%-]+$") then
		return nil
	end
	return route
end
local function kick(reason)
	pcall(function()
		game:GetService("Players").LocalPlayer:Kick(reason)
	end)
end
local function main()
	local route = getRoute()
	if not route then
		kick("No script route specified.")
		return
	end

	local url = BASE_URL .. route .. ".lua"

	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if not ok or type(body) ~= "string" or body == "" then
		warn("[Meow Loader] Khong tai duoc script cho route '" .. route .. "': " .. url)
		return
	end

	local chunk, compileErr = loadstring(body)
	if not chunk then
		warn("[Meow Loader] Script tai ve bi loi cu phap: " .. tostring(compileErr))
		return
	end

	local okRun, runErr = pcall(chunk)
	if not okRun then
		warn("[Meow Loader] Loi khi chay script: " .. tostring(runErr))
	end
end

main()
