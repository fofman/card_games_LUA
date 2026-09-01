local Concord = require("libs.concord")

Concord.component("itemState", function(c, face, isPlayable, otherStates)
	c.face = face or "default" -- Es: "faceUp", "faceDown", "default"
	c.isPlayable = isPlayable or false
    c.otherStates = otherStates or {} -- Es: { "frozen", "stunned" } TODO: da togliere e gestire con una soluzione alternativa siccome antiECS
end)

-- Concord.component("frozen", function(c) end)
Concord.component("stunned", function(c) end)

-- Vantaggi: i sistemi possono fare query dirette (world:query("frozen")) invece di iterare array e 
--fare confronti su stringhe; puoi aggiungere/rimuovere lo stato con entity:give("frozen") / entity:remove("frozen"); 
--se uno stato ha bisogno di dati propri (es. frozen con "turni rimanenti"), il componente-tag diventa semplicemente 
--un componente con un campo, senza rompere il pattern. Ti consiglio di eliminare otherStates e sostituirlo così.