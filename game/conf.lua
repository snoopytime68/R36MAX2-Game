function love.conf(t)
    t.identity = "asteroid_shooter"     -- The name of the save directory
    t.window.title = "Asteroid Shooter" -- Title displayed on the window bar
    t.window.width = 640                -- Window width in pixels
    t.window.height = 480               -- Window height in pixels
    t.window.resizable = false          -- Keep the browser canvas at a fixed size
    t.console = true                    -- Open a console window for debugging
    print("love.conf dimensions", t.window.width, t.window.height, t.window.resizable)
end