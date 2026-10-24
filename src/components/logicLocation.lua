local Concord = require("libs.concord")

Concord.component("logicLocation", function(c, zoneId, ownerId, stackIndex)
	c.zoneId = zoneId -- Es: "deck", "hand", "played"
	c.ownerId = ownerId -- ID del giocatore
	c.stackIndex = stackIndex or -1 --altezza della carta nella pila, se ci sono più carte nello stesso luogo
end)

-- logicLocation.zoneId — funziona, ma essendo una stringa dovrai costruire un indice (es. world:query filtrato, o una tabella zoneId -> entità contenitore) 
-- per collegare rapidamente una carta alla sua zona. Se prevedi zone dinamiche (es. pile personalizzate create a runtime), valuta di usare direttamente un 
-- riferimento all'entità contenitore invece della stringa, così eviti un livello di lookup.
-- in poche parole devo non usare l'id ma direttamente l'entità: c.zone = zoneEntity  -- entità con itemContainer, non una stringa


-- L'unico vero rischio: riferimenti pendenti (dangling)
-- Questo è il problema reale a cui prestare attenzione, non una questione di "purezza" 
-- ECS: se distruggi un'entità (es. una carta viene rimossa dal gioco, o una zona custom viene eliminata a runtime) 
-- ma un altro componente altrove continua a tenere un riferimento ad essa, hai un riferimento pendente — punti a un'entità morta/non più valida.
-- Concord ha un modo per verificarlo: le entità hanno un metodo tipo entity:isValid() 
-- (controlla in fonte/changelog della tua versione, l'API può variare leggermente). 
-- La regola pratica è: ogni volta che leggi un riferimento a entità da un componente, 
-- verifica che sia ancora valido prima di usarlo, soprattutto se nel tuo motore ci saranno eventi di 
-- distruzione entità frequenti (es. carte che vengono "consumate", pile temporanee che vengono chiuse).

-- Non c'è nulla di vietato o "antipattern" nel tenere un'entità dentro un componente — è dati, punto. 
-- L'unica accortezza pratica è gestire la validità del riferimento quando l'entità puntata può essere 
-- distrutta durante la partita, cosa che comunque per Briscola (zone fisse, mai distrutte) 
-- al momento non ti tocca nemmeno.