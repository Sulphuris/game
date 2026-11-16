function _draw()
	cls()

	if gamestate == 0 then
		drawbegin()
	else
		drawmap()
	end


	if speach != "" then
		local base_y = 0
		if (player.y % 128) < 40 then
			base_y = 128 - 29 - 16
		end
		drspeach(base_y)
	end
end


function drawmap()
	local x = player.x
	local y = player.y
	local cx = x + 4
	local cy = y + 4
	local mx = flr(cx/128)*16
	local my = flr(cy/128)*16


	local sid = (mx/16) + my/2;
	local theme = themes[sid+1]

	pal(3, theme.sec)
	pal(11, theme.prim)
	if sid == 21 or sid == 22 then
		pal(2, 4)
		pal(8, 9)
		pal(14, 2)
		pal(10, 8)
	end
	if sid == 31 or sid == 23 then
		pal(2, 1)
	end
	if sid == 7 or sid == 15 then
		pal(5, 1)
	end

	map(mx, my)
	for tx = 0,15 do
		for ty = 0,15 do
			local ax = tx+mx
			local ay = ty+my
			local tile = mget(ax, ay)
			if fget(tile,6) then
				local above = mget(ax, ay-1)
				local l = mget(ax-1, ay)
				local r = mget(ax+1, ay)
				local ru = mget(ax+1, ay-1)
				if ay != 0 and not fget(above, 6) then
				--local llen = 7
				--if fget(r, 6) and fget(ru, 6) then
				-- pset(tx*8+7, ty*8-1, 1)
				-- llen = 6
				--end
				line(tx*8, ty*8,
					tx*8+7, ty*8, 1)
				if not fget(l, 6) then
					pset(tx*8, ty*8, 0)
					pset(tx*8, ty*8+1, 1)
				end
				if not fget(r, 6) then
					pset(tx*8 + 7, ty*8, 0)
					pset(tx*8 + 7, ty*8+1, 1)
				end
				end
			end
			local star_even = flr(updates/16) % 2 == 0
			if tile == 61 then
				local cbase = 0
				if star_even then
					cbase = 3
				end
				pset(tx*8 + 2 + cbase, ty*8 + 1 + cbase, 9)
				pset(tx*8 + 1 + cbase, ty*8 + 2 + cbase, 9)
				pset(tx*8 + 3 + cbase, ty*8 + 2 + cbase, 9)
				pset(tx*8 + 2 + cbase, ty*8 + 3 + cbase, 9)
			end
			if tile == 45 and star_even then
				pset(tx*8 + 2, ty*8, 9)
				pset(tx*8, ty*8 + 2, 9)
				pset(tx*8 + 4, ty*8 + 2, 9)
				pset(tx*8 + 2, ty*8 + 4, 9)
			end
		end
	end
	pal()


	for e in all(npcs) do
		local ns = e.sprite
		if e.talk_sprite != nil and e.talks and flr(updates/4) % 2 == 0 then
		ns = e.talk_sprite
		end
		spr(ns, e.x-mx*8, e.y-my*8,
			1, 1, e.flp)
	end


	if playerarrived == 1 then
		local ps = 1
		if player.moving then
			if flr(updates/4) % 2 == 0 then
				ps = 2
			end
		end
		local pgx = cx%128 - 4
		local pgy = cy%128 - 4
		if player.rock then
			ps += 2
			spr(43, pgx + 1, pgy - 8 + ps-3,
				1, 1, false)
		end

		spr(ps, pgx, pgy,
			1, 1, player.flp)

		--if player.dir == up then
		--	pgy += ps-3
		--	rectfill(pgx + 2, pgy + 2, pgx + 5, pgy + 4, 4)
		--end
	else
		local sledspr = 13
		local xx = lasttx-arrivelim
		if xx < 20 then
			lasttx += 3
		elseif xx < 25 then
			if not arrivalsoundplayed then
				sfx(-1, 0)
				sfx(1)
				arrivalsoundplayed = true
			end
			lasttx += 2
		elseif xx < 30 then
			lasttx += 1
		elseif xx < 170 then
			if xx > 80 and xx < 120 then
				sledspr = 12
			end
			lasttx += 1
			xx = 30
		else
			local npc = {
				x = 30,
				y = 60,
				flp = false,
				talks = false,
				int = 0,
				id = 2,
				sprite = 15
			}
			add(npcs, npc)
			playerarrived = 1
			sfx(2)
			return
		end
		spr(sledspr, xx, 59, 1, 1)
	end


	ptext("screen "..sid, 0, 0, 7)


	if teleportation != nil then
		tx = (player.x + 4) % 128
		ty = (player.y + 4) % 128
		fill_outside_circle(tx, ty, 100 - teleportation_stage, 0)
		teleportation_stage += 10
		if teleportation_stage >= 100 then
			player.x = teleportation.dx
			player.y = teleportation.dy
			teleportation = nil
		end
	elseif teleportation_stage != 0 then
		tx = (player.x + 4) % 128
		ty = (player.y + 4) % 128
		fill_outside_circle(tx, ty, 100 - teleportation_stage, 0)
		teleportation_stage -= 10
		if teleportation_stage <= 0 then
			teleportation_stage = 0
		end
	end
	ptext("s "..teleportation_stage, 0, 8, 7)
end

function fill_outside_circle(cx, cy, r, col)
	local r2 = r * r
	for y = 0, 127 do
		for x = 0, 127 do
			local dx = x - cx
			local dy = y - cy
			if (dx*dx + dy*dy) > r2 then
				pset(x, y, col)
			end
		end
	end
end

function drspeach(base_y)
	local h = 29
	rectfill(8,8 + base_y,128-8,h+8 + base_y, 0)
	rect(8,8 + base_y,128-8,h+8 + base_y, 13)
	ptext(speach, 11, 11 + base_y, 7)
end

function ptext(text, x, y, col)
	print(text, x+1, y+1, 5)
	print(text, x, y, col)
end