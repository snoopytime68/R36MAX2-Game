

function love.load()
    
end

function love.update()

end

function love.draw()
    -- Dark blue background
    love.graphics.clear(0.1, 0.1, 0.3)
    
    -- Draw a bright green rectangle in the middle
    love.graphics.setColor(--[[red]] 0.7, --[[green]] 0.2, --[[blue]].4)
    love.graphics.rectangle("fill", 245, 160, 150, 150)
end