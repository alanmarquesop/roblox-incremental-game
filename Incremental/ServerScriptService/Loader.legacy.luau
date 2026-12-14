--Services
local ServerScriptService = game:GetService("ServerScriptService")

local function RequireModule (module: ModuleScript)
	if not module:IsA("ModuleScript") then return end
	
	module = require(module)
	if type(module) == 'function' then return end
	if type(module.Init) == 'function' then module:Init() end
	if type(module.OnStart) == 'function' then task.defer(module.OnStart) end
end

for _, module: ModuleScript in ServerScriptService.Server:GetDescendants() do
	RequireModule(module)
end