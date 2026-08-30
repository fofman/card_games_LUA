local Concord = require("libs.concord")

local CardFactory = {}

function CardFactory.createCard(world, cardData, position)
	local entity = Concord.entity(world)

	-- parametri di staticItem: scoreValue, playingValue, type, state
	entity:give("staticItem", cardData.points, cardData.playingValue, cardData.suit, "deck")
	--parametri di staticItem transform2D: x, y, pivot, rotation, scale
	entity:give("transform2D", position.x, position.y, position.pivot, position.rotation, position.scale)

	return entity
end

function CardFactory.createDeck(world, deck, position)
	local createdEntities = {}

    -- Creiamo le entità per ogni carta nel mazzo
	for index, cardData in ipairs(deck) do
		local entity = CardFactory.createCard(world, cardData, position)

		table.insert(createdEntities, entity)
	end

	return createdEntities
end

return CardFactory
