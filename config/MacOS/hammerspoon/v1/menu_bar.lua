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

local tap = hs.eventtap.new(
	{ hs.eventtap.event.types.mouseMoved },
	function(event)
		local p = event:location()
		for _, edge in ipairs(edges) do
			local dy = p.y - edge.top
			if dy >= 0 and dy < 4 and p.x >= edge.left and p.x < edge.right then
				p.y = edge.top + 4
				event:location(p)
				break
			end
		end
		return false
	end
)
tap:start()

hs.urlevent.bind("toggle-menubar", function()
	if tap:isEnabled() then
		tap:stop()
	else
		tap:start()
	end
	hs.alert.show(
		tap:isEnabled() and "Menu hover blocked" or "Menu hover allowed"
	)
end)

return watcher
