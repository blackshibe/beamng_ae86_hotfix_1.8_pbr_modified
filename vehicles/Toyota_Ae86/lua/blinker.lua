local module = {}

local chimenode
local chime

local function init()
	for k, node in pairs(v.data.nodes) do
		if node.name == "speedchime" then
			chimenode = k
		end
	end

	if not chimenode then
		return
	end

	chime = obj:createSFXSource("vehicles/Toyota_Ae86/sounds/chime.wav", "AudioDefaultLoop3D", "", chimenode)
	obj:setVolume(chime, 0)
	obj:playSFX(chime)
end

local function updateGFX()
	if not chimenode then
		return
	end

	obj:setVolume(chime, electrics.values.wheelspeed > 27.78 and 2 or 0)
end

module.onInit = init
module.onReset = init
module.updateGFX = updateGFX

return module
