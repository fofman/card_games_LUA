local Concord = require("libs.concord")

local function deck(e, transform2D, logicLocation)
    transform2D = transform2D or {}
    logicLocation = logicLocation or {}

    e:give("transform2D", transform2D.position, transform2D.pivot, transform2D.rotation, transform2D.scale)
     :give("logicLocation", logicLocation.zoneId, logicLocation.ownerId, logicLocation.stackIndex)
     :give("itemContainer")

    return e
end

return deck