local M = {}

local function init()
	electrics.values.waterwarn = 0
end

local function reset()
	init()
end

local function updateGFX(dt)
	if electrics.values.watertemp > 120 then
		electrics.values.waterwarn = 1
	else
		electrics.values.waterwarn = 0
	end
end

M.onInit = init
M.onReset = init
M.updateGFX = updateGFX

return M
