local Concord = require("libs.concord")

Concord.component("transform2D", function(c, position, pivot, rotation, scale, zIndex)
	c.position = position or { x = 0, y = 0 }
	c.pivot = pivot or { x = 0, y = 0 }
	c.rotation = rotation or 0
	c.scale = scale or { x = 1, y = 1 }
	c.zIndex = zIndex or 0
end)
