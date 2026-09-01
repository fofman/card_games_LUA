local Concord = require("libs.concord")

local function card(e, cardData, transform2D, logicLocation)
    transform2D = transform2D or {}
    logicLocation = logicLocation or {}

    e:give("staticItem", cardData.points, cardData.playingValue, cardData.suit)
     :give("transform2D", transform2D.position, transform2D.pivot, transform2D.rotation, transform2D.scale)
     :give("logicLocation", logicLocation.zoneId, logicLocation.ownerId, logicLocation.stackIndex)

    return e
end

return card