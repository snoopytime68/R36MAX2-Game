

function love.load()
    --makes it actually random each time
    math.randomseed(os.time())
    x = 0
    y = 0
    
    n = 4

    col_R = 0
    col_B = 0
    col_G = 0

    step = 5
end

function love.update()
    col_R = math.random(0, 100)/100
    col_B = math.random(0, 100)/100
    col_G = math.random(0, 100)/100

    --Check boundries and keeps it on screen
    if x <= 0 then
        x = 0
    end
    if x >= 640-150 then
        x = 640-150
    end
    if y <= 0 then
        y = 0
    end
    if y >= 480-150 then
        y = 480-150
    end

    if love.keyboard.isDown("s") then
        y = y + step
    end
    if love.keyboard.isDown("d") then
        x = x + step
    end
     if love.keyboard.isDown("w") then
        y = y - step
    end
    if love.keyboard.isDown("a") then
        x = x - step
    end
end

function love.draw()
    -- Dark blue background
    love.graphics.clear( 0, 0.1, 0.3)
    
    love.graphics.setColor(col_R, col_B, col_G)
    love.graphics.rectangle("fill",x, y, 150, 150)
    
end