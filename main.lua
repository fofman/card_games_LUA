-- main.lua
function love.run()
    -- 1. Librerie e Moduli
    local Concord = require("libs.concord")

    -- Carica componenti e assembler
    require("src.components")
    local cardAssembler = require("src.assemblers.card")
    local deckAssembler = require("src.assemblers.deck")
    local briscolaRuleset = require("src.games.briscola")

    -- 2. Inizializza il mondo ECS
    local world = Concord.world()

    -- 3. Crea le entità-carta usando l'assembler
    local deck = Concord.entity(world):assemble(deckAssembler, briscolaRuleset.transform2D)
    local deckTransform = briscolaRuleset.transform2D

    for i, cardData in ipairs(briscolaRuleset.deck) do
        local cardEntity = Concord.entity(world):assemble(
            cardAssembler,
            cardData,
            deckTransform,
            { zoneId = "draw_pile", ownerId = nil, stackIndex = i }
        )
        table.insert(deck, cardEntity)
    end

    -- 4. TEST: Stampa per verificare le entità
    print("=== TEST CREAZIONE MAZZO ECS ===")
    print("Gioco caricato: " .. briscolaRuleset.name)
    print("Carte generate nel mondo: " .. #deck)
    print("--------------------------------")

    for i, entity in ipairs(deck) do
        local item = entity.staticItem
        local transform2D = entity.transform2D
        local location = entity.logicLocation

        print(
            string.format(
                "Carta %d: Seme=%s | Punti=%d | Valore Giocata=%d | Zona=%s",
                i,
                item.type or "N/A",
                item.scoreValue or 0,
                item.playingValue or 0,
                tostring(location and location.zoneId)
            )
        )

        if transform2D and transform2D.position then
            print(string.format("   -> Coordinate Logiche: X=%d, Y=%d", transform2D.position.x, transform2D.position.y))
        end
    end

    -- Termina immediatamente il processo senza avviare il gameloop
    return function() return 0 end
end