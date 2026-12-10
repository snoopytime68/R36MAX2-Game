

function love.load()
    
end

function love.update()

end

function love.draw()
    -- Dark blue background
    love.graphics.clear(0.1, 0.1, 0.3)
    
    --circle
    love.graphics.setColor(--[[red]] 0.7, --[[green]] 0.2, --[[blue]].4)
    love.graphics.circle("fill", --[[x axis to center]] 640/2, --[[y axis to center]] 480/2, --[[distance from center. size]] 100, --[[sides of circle]]10)
    
    --rectangle
    love.graphics.setColor(0.5, 0, 0.5)
    love.graphics.rectangle("fill", 20, 20, 20, 20)

    --polygon
    love.graphics.setColor(1, 0, 1)
    love.graphics.polygon("fill", 40, 40, 20, 20, 60, 80)



end