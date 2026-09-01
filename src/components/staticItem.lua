local Concord = require("libs.concord")

Concord.component("staticItem", function(c,scoreValue,playingValue,type)
    c.scoreValue = scoreValue or 0
    c.playingValue = playingValue or 0
    c.type = type or "default"
end)