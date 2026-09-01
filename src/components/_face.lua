-- Dovrebbe gestire le facce degli oggetti per la visualizzazione


--_face.lua — è vuoto, solo un commento. E init.lua non fa require né di itemState né di face, 
-- quindi al momento questi due pezzi non sono ancora collegati al resto. Prima di andare avanti chiarirei: 
-- face deve essere un componente a sé (es. solo per la logica di rendering) o resta un campo dentro 
--itemState come è ora? Se serve solo alla visualizzazione, tienilo dentro itemState per non frammentare troppo; 
--separalo solo se sistemi diversi hanno bisogno di interrogarlo senza toccare il resto dello stato.