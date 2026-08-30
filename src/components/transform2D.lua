local Concord = require("libs.concord")

Concord.component("transform2D", function(c, x, y, pivot, rotation, scale)
	c.x = x or 0 --TODO: mettere il centro del tavolo, dopo aver definito tutte le const
	c.y = y or 0
	c.pivot = pivot or { x = 0, y = 0 }
	c.rotation = rotation or 0
	c.scale = scale or { x = 1, y = 1 }
end)
