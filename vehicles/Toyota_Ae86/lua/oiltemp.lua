local M = {}

local function init()
	electrics.values.oilwarn = 0
end

local function reset()
	init()
end

local function updateGFX(dt)
	if electrics.values.oiltemp > 150 then
		electrics.values.oilwarn = 1
	else
		electrics.values.oilwarn = 0
	end
end

M.onInit = init
M.onReset = init
M.updateGFX = updateGFX

return M
