

function love.load()
    local win_wid = love.graphics.getWidth() / 2
    local win_hgt = love.graphics.getHeight() / 2

    pla = {
        x = win_wid,
        y = win_hgt,
        speed = 200
    }
    
end

function love.update(dt)
    local dx, dy = 0, 0

    if love.keyboard.isDown("right", "d") then dx = dx + 1 end
    if love.keyboard.isDown("left", "a")  then dx = dx - 1 end
    if love.keyboard.isDown("down", "s")  then dy = dy + 1 end
    if love.keyboard.isDown("up", "w")    then dy = dy - 1 end
    pla.x = pla.x + dx * pla.speed * dt
    pla.y = pla.y + dy * pla.speed * dt

    if love.keyboard.isDown("escape") then love.event.quit() end
end

function love.draw()
    love.graphics.circle("fill", pla.x, pla.y, 16)
end
