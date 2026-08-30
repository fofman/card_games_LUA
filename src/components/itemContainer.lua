local Concord = require("libs.concord")

Concord.component("itemContainer", function(c, minSize, maxSize, defaultQuantity)
    c.minSize = minSize or 0
    c.maxSize = maxSize or 1
    c.defaultQuantity = defaultQuantity or 0

end)