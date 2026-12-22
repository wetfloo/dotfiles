local edges = {}
local barHeight = 32 -- Match height in sketchybarrc.

local function refreshEdges()
	edges = {}
	for _, screen in ipairs(hs.screen.allScreens()) do
		local f = screen:fullFrame()
		edges[#edges + 1] = { left = f.x, right = f.x + f.w, top = f.y }
	end
end

refreshEdges()
local watcher = hs.screen.watcher.new(refreshEdges):start()

local function inStrip(p, height)
	for _, edge in ipairs(edges) do
		local y = p.y - edge.top
		if y >= 0 and y < height and p.x >= edge.left and p.x < edge.right then
			return true
		end
	end
	return false
end

local event = hs.eventtap.event
local types = event.types
local pressedBar

local function handleMouse(input)
	local kind = input:getType()
	if kind == types.mouseMoved then
		-- Let the cursor move down if blocking starts inside the strip.
		return inStrip(input:location(), 4)
			and input:getProperty(event.properties.mouseEventDeltaY) <= 0
	end

	-- Route both halves of a bar click to SketchyBar instead of MenuBarAgent.
	if kind == types.leftMouseDown then
		pressedBar = inStrip(input:location(), barHeight)
			and hs.application.find("sketchybar", true)
	end
	if not pressedBar then
		return false
	end
	input:post(pressedBar)
	if kind == types.leftMouseUp then
		pressedBar = nil
	end
	return true
end

local tap = hs.eventtap.new({
	types.mouseMoved,
	types.leftMouseDown,
	types.leftMouseUp,
}, handleMouse)
tap:start()

hs.urlevent.bind("toggle-menubar", function()
	if tap:isEnabled() then
		tap:stop()
		pressedBar = nil
	else
		tap:start()
	end
	hs.alert.show(
		tap:isEnabled() and "Menu hover guard on" or "Menu hover guard off"
	)
end)

return watcher
