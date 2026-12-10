

function love.load()
    --makes it actually random each time
    math.randomseed(os.time())
    x = 0
    y = 0
    
    n = 2

    col_R = 0
    col_B = 0
    col_G = 0
end

function love.update()
    x = math.random(-n, n) + x
    y = math.random(-n, n) + y

    col_R = math.random(0, 100)/100
    col_B = math.random(0, 100)/100
    col_G = math.random(0, 100)/100

    
    if x <= 0 then
        x = 0
    end

    if x >= 640 then
        x = 640
    end

    if y <= 0 then
        y = 0
    end

    if y >= 480 then
        y = 480
    end
end

function love.draw()
    

    


    -- Dark blue background
    love.graphics.clear( 0, 0.1, 0.3)
    
    love.graphics.setColor(col_R, col_B, col_G)
    love.graphics.rectangle("fill",x, y, 150, 150)
    
    


end