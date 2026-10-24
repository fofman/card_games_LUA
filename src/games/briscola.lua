local deckOriginal = require("src.data.decks.briscola")

local BriscolaGame = {}

local CARD_PROPERTIES = {
	["ace"] = { points = 11, playingValue = 12 },
	["three"] = { points = 10, playingValue = 11 },
	["king"] = { points = 4, playingValue = 10 },
	["knight"] = { points = 3, playingValue = 9 },
	["jack"] = { points = 2, playingValue = 8 },
	["seven"] = { points = 0, playingValue = 7 },
	["six"] = { points = 0, playingValue = 6 },
	["five"] = { points = 0, playingValue = 5 },
	["four"] = { points = 0, playingValue = 4 },
	["two"] = { points = 0, playingValue = 2 },
}

function BriscolaGame.createDeck(deckTemplate)
	local deck = deckTemplate

	for _, card in ipairs(deck) do
		-- identifico la cata tramite il nome
		local props = CARD_PROPERTIES[card.name]
		-- assegno i punti del giocoj
		if props then
			card.points = props.points
			card.playingValue = props.playingValue
		else
			-- Gestione di un eventuale errore nel deck base
			card.points = 0
			card.playingValue = 0
			print("Warning: Card name not recognized - " .. tostring(card.name))
		end
	end

	return deck
end

return {
	name = "Briscola (2 giocatori)",
	starting_hand_size = 3,
	max_players = 2,
	deck = BriscolaGame.createDeck(deckOriginal),
	transform2D = {
		position = { x = 100, y = 100 },
		pivot = { x = 0, y = 0 },
		rotation = 0,
		scale = { x = 1, y = 1 }
	},
	singleton_gamestate = {
		briscolaSuit = nil, -- seme della briscola
		briscolaCard = nil, -- carta della briscola
		currentPlayerIndex = 1, -- indice del giocatore corrente
		players = {
			{
				id = 1,
				name = "Player 1",
				score = 0,
				hand = {},
				cardsPlayed = {}
			},
			{
				id = 2,
				name = "Player 2",
				score = 0,
				hand = {},
				cardsPlayed = {}
			}
		},
		gamePhase = "deal", -- fase del gioco: "deal", "play", "end"
	},
	--default_card_state = {face = "faceDown", isPlayable = false} -- Stato iniziale di tutte le carte nel mazzo
}
