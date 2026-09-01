function love.conf(t)
    t.window = false      -- Disattiva completamente la creazione della finestra
    t.modules.audio = false
    t.modules.physics = false
    -- t.console = true   -- Utile su Windows se avviato da GUI/editor
end