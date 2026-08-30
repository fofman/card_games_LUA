local Concord = require("libs.concord")

Concord.component("staticItem", function(c,scoreValue,playingValue,type,state)
    c.scoreValue = scoreValue or 0
    c.playingValue = playingValue or 0
    c.type = type or "default"
    c.state = state or "default"
end)