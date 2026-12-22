local edges = {}

local function refreshEdges()
	edges = {}
	for _, screen in ipairs(hs.screen.allScreens()) do
		local f = screen:fullFrame()
		edges[#edges + 1] = { left = f.x, right = f.x + f.w, top = f.y }
	end
end

refreshEdges()
local watcher = hs.screen.watcher.new(refreshEdges):start()

local event = hs.eventtap.event
local tap = hs.eventtap.new({ event.types.mouseMoved }, function(move)
	local p = move:location()
	for _, edge in ipairs(edges) do
		local y = p.y - edge.top
		if y >= 0 and y < 4 and p.x >= edge.left and p.x < edge.right then
			-- Let the cursor move down if blocking starts inside the strip.
			return move:getProperty(event.properties.mouseEventDeltaY) <= 0
		end
	end
	return false
end)
tap:start()

hs.urlevent.bind("toggle-menubar", function()
	if tap:isEnabled() then
		tap:stop()
	else
		tap:start()
	end
	hs.alert.show(
		tap:isEnabled() and "Menu hover guard on" or "Menu hover guard off"
	)
end)

return watcher
