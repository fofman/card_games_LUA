local deck = {}
local suits = { "swords", "cups", "coins", "batons" }
local ranks = {
	{ name = "ace", number = 1 },
	{ name = "two", number = 2 },
	{ name = "three", number = 3 },
	{ name = "four", number = 4 },
	{ name = "five", number = 5 },
	{ name = "six", number = 6 },
	{ name = "seven", number = 7 },
	{ name = "jack", number = 8 },
	{ name = "knight", number = 9 },
	{ name = "king", number = 10 },
}

for _, suit in ipairs(suits) do
	for _, rank in ipairs(ranks) do
		table.insert(deck, {
			suit = suit,
			name = rank.name,
			number = rank.number,
		})
	end
end

return deck
