
function love.load()
    --set backround color
    love.graphics.setBackgroundColor(0, 0, 0)

    --Initiate player variables
    player_X = 320
    player_Y = 240
    player_width = 10
    player_height = 30

    --Creates a table for stars in the background
    star = {}
    star_count = 0
    star_countLimit = 25
    -- step speed for stars
    star_stepMax = 25
    --star size settings
    star_width = 5
    star_height = 20
    
end

function love.update()
    --check if out of bounds
    if player_X <= 0 then
        player_X = 0
    end
    if player_X >= 640 then
        player_X = 640
    end
    if player_Y <= 0 then
        player_Y = 0
    end
    if player_Y >= 460 then
        player_Y = 460
    end

    --input for keyboard and moves ship around
    if love.keyboard.isDown("a") then
        player_X = player_X - 5
    end
    if love.keyboard.isDown("d") then
        player_X = player_X + 5
    end
    if love.keyboard.isDown("w") then
        player_Y = player_Y - 5
    end
    if love.keyboard.isDown("s") then
        player_Y = player_Y +5
    end

    --create stars in the table
    if star_count <= star_countLimit then
        star_count = star_count + 1
        local X = math.random(0, 640)
        local O = math.random(10, 100)/100
        table.insert(star, {x = X, y = 0, o = O})
    end
    --move stars down at random speeds and gives random opacity
    
    for index, stars in ipairs(star) do
        stars.y = stars.y + math.random(5, star_stepMax)
        --moves stars back to top
        if stars.y >= 490 then
            stars.y = -20
            stars.o = math.random(10, 100)/100
        end
    end
    
    


end

function love.draw()
    --draw star particles
    for index, stars in ipairs(star) do
        love.graphics.setColor(1, 1, 1, stars.o)
        love.graphics.rectangle("fill", stars.x, stars.y, star_width, star_height)
    end

    --drawing of ship
    love.graphics.setColor(1, 1, 1)
    love.graphics.polygon("fill", player_X + 0, player_Y + 0, player_X + -player_width, player_Y + player_height, player_X + player_width, player_Y + player_height)

end