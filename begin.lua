
lasttx = 0

function drawtree(tx, ty)
    local tx = (tx-lasttx)%146-8

    spr(31, tx, ty, 1, 1)
    line(tx, ty+8, tx+7, ty+8, 6)
    line(tx+2, ty+9, tx+8, ty+9, 6)
end


-- function drawgrass(tx, ty)
--     local tx = (tx-lasttx)%146-8
--
--     spr(30, tx, ty, 1, 1)
-- end

speedmod = 1
lastx = 0

function drawwind(y, basex, len, speed)
    local speed = speed or 2
    speed = speed * speedmod
    lastx += 0.05*speed
    local x = (basex - lastx) % (128+len) - len
    line(x, y, x + len, y, 6)
end


function drawbegin()
    rectfill(0, 0, 127, 127, 7)

    lasttx += 2 * (speedmod-1)

    local trail = (updates - movstart) * speedmod
    trail = lasttx
    if movstart == 0 then
        trail = 0
    end
    line(60-trail, 65, 64, 65, 6)
    line(60-trail, 67, 68, 67, 6)

    local ps = 14
    spr(ps, 60, 60, 1, 1)
    line(61, 68, 68, 68, 6)
    line(63, 69, 67, 69, 6)

    drawtree(35, 30)
    drawtree(84, 48)
    drawtree(67, 99)
    drawtree(90, 7)
    drawtree(40, 71)
    drawtree(52, 83)
    drawtree(3, 28)
    drawtree(131, 47)
    --drawtree(81, 51)
    drawtree(30, 117)

--     if movstart == 0
    if lasttx < 30
    and flr(updates/20) % 2 == 0
    and updates > 120
    and speech == ""
    then
        rectfill(56, 40, 72, 56, 13)
        rect(56, 40, 72, 56, 1)
        for i = 44, 52, 1 do
            line(60, i, 70, 48, 1)
        end
    end

    drawwind(0,  104, 12)
    drawwind(3,  92, 12)
    drawwind(3,  81, 12)
    drawwind(11, 115, 12)
    drawwind(17, 53, 12)
    drawwind(19, 28, 12)
    drawwind(28, 57, 12)
    drawwind(28, 62, 12)
    drawwind(30, 112, 12)
    drawwind(33, 106, 12)
    drawwind(51, 108, 12)
    drawwind(51, 3, 12)
    drawwind(54, 17, 12)
    drawwind(69, 24, 12)
    drawwind(72, 70, 12)
    drawwind(81, 83, 12)
    drawwind(85, 35, 12)
    drawwind(86, 128, 12)
    drawwind(97, 27, 12)
    drawwind(123,78,  12)
-- drawwind(64, 10, 12)
    drawwind(30, 74, 20, 3)
    drawwind(123, 53, 20, 3)
    drawwind(19, 26, 20, 3)
    drawwind(59, 29, 20, 3)
    drawwind(66, 81, 20, 3)
-- drawwind(94, 40, 12)

end

-- update

movstart = 0

arrivelim = 1000

function pltctrlbegin()
    if lasttx > arrivelim-200 then
        gamestate = 1
        return
    end

    if speedmod >= 3 then
        return
    end
-- btn(➡️)
    if btn() > 0 and speech == "" then
        speedmod += 0.01
        if updates % flr(10/speedmod) == 0 then
            sfx(0)
        end

        if movstart == 0 then
            movstart = updates
        end
    end
end

ASP = false