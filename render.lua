function _draw()
	cls()

	if gamestate == 0 then
		drawbegin()
	elseif gamestate == 1 then
		drawmap(player.x, player.y)
	elseif gamestate == 2 then
		drawmap(71 * 8, 40 * 8)
		drawsnowflakes()
	-- snowflakes scene
	elseif gamestate == 3 then
		drawcloudscene()
	elseif gamestate == 4 then
		cls(7)
	end


	if speech != "" then
	local base_y = 0
	if (speeche.y != nil and (speeche.y % 128) < 40) or gamestate == 3 then
		base_y = 128 - 29 - 16
	end
	drspeech(base_y)
	end
end


function drawmap(x, y)
	local cx = x + 4
	local cy = y + 4
	local mx = flr(cx/128)*16
	local my = flr(cy/128)*16


	local sid = (mx/16) + my/2;

	if sid != 13 and RSP then
	mset(84, 29, 0)
	RSP = false
	end
-- 	local theme = summer
--
-- 	pal(3, theme.sec)
-- 	pal(11, theme.prim)
-- 	if sid == 21 or sid == 22 or sid == 18 then
-- 		pal(2, 4)
-- 		pal(8, 9)
-- 		pal(14, 2)
-- 		pal(10, 8)
-- 	end
-- 	if sid == 31 or sid == 23 then
-- 		pal(2, 1)
-- 	end
-- 	if sid == 7 or sid == 15 then
-- 		pal(5, 1)
-- 		if wtst == 1 then
-- 			pal(12, 1)
-- 		end
-- 		if wtst == 7 then
-- 			pal(2, 1)
-- 			pal(8, 2)
-- 		end
-- 		if wtst == 8 then
-- 			pal(2, 13)
-- 			pal(8, 14)
-- 		end
-- 		if wtst >= 9 then
-- 			pal(2, 12)
-- 			pal(8, 6)
-- 		end
-- 	--if wtst >= 10 then
-- 	--	pal(2, 6)
-- 	--	pal(8, 13)
-- 	--end
-- 	end
pals={[21]={2,4,8,9,14,2,10,8},[22]={2,4,8,9,14,2,10,8},
      [18]={2,4,8,9,14,2,10,8},[31]={2,1},[23]={2,1}}
local p=pals[sid]
if p then for i=1,#p,2 do pal(p[i],p[i+1]) end end

	local ox = 0
	local oy = 0
	if wtst > 3 and wtst < 6 then
		ox += rnd(2)
		oy += rnd(2)
	end
	map(mx, my, ox, oy)
	for tx = 0,15 do
		for ty = 0,15 do
			local ax = tx+mx
			local ay = ty+my
			local tile = mget(ax, ay)
			local tx8 = tx*8 + ox
			local ty8 = ty*8 + oy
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
				line(tx8, ty8,
					tx8+7, ty8, 1)
				if not fget(l, 6) then
					pset(tx8, ty8, 0)
					pset(tx8, ty8+1, 1)
				end
				if not fget(r, 6) then
					pset(tx8 + 7, ty8, 0)
					pset(tx8 + 7, ty8+1, 1)
				end
				end
			end
			local star_even = flr(updates/16) % 2 == 0
			if tile == 61 then
				local cbase = 0
				if star_even then
					cbase = 3
				end
				pset(tx8 + 2 + cbase, ty8 + 1 + cbase, 9)
				pset(tx8 + 1 + cbase, ty8 + 2 + cbase, 9)
				pset(tx8 + 3 + cbase, ty8 + 2 + cbase, 9)
				pset(tx8 + 2 + cbase, ty8 + 3 + cbase, 9)
			end
			if tile == 45 and star_even then
				pset(tx8 + 2, ty*8, 9)
				pset(tx8, ty8 + 2, 9)
				pset(tx8 + 4, ty8 + 2, 9)
				pset(tx8 + 2, ty8 + 4, 9)
			end
		end
	end
	pal()


	for e in all(npcs) do
		local ns = e.sprite
		if e.talk_sprite != nil and e.talks and flr(updates/4) % 2 == 0 then
		ns = e.talk_sprite
		end
		local ey = e.y - my * 8
		if jumping then
			local offset = max(sin((updates + e.x*3.2 + e.y*5.3)/20)*6, 0)
			if e.lastjmp == nil and offset != 0 then
				offset = 0
			else
				e.lastjmp = offset
			end
			ey -= offset
		elseif e.lastjmp != nil then
			local offset = max(sin((updates + e.x*3.2 + e.y*5.3)/20)*6, 0)
			if offset == 0 then e.lastjmp = nil end
			ey -= offset
		end
		spr(ns, e.x-mx*8 + ox, ey + oy,
			1, 1, e.flp)
	end


	if sid == 20 then
		local bx1 = 7 * 8
		for i = 4, 12 do
			local col = 4
			if i > 9 then
				col = 2
			end
			line(bx1 + 8, 3 * 8, bx1 + i, bx1, col)
		end
		local k = -1
		for i = 0, 5 do
			local I = i * 4
			line(bx1 + 8 - i/3, 3 * 8 + I, bx1 - 4 - i/2 - k, 4 * 8 + I, 11)
			line(bx1 + 8 + i/3, 3 * 8 + I, bx1 + 8 + 12 + i/2 + k, 4 * 8 + I, 11)

			line(bx1 + 8 - i/3, 3 * 8 + I + 1, bx1 - 4 - i/2 - k, 4 * 8 + I + 1, 3)
			line(bx1 + 8 + i/3, 3 * 8 + I + 1, bx1 + 8 + 12 + i/2 + k, 4 * 8 + I + 1, 3)
			k += 1
			if i % 2 == 0 then
				k = 0
			end
		end
	--rectfill(7 * 8 + 4, 4 * 8, 8 * 8 + 2, 5 * 8, 4)
	--rectfill(7 * 8 + 4, 5 * 8, 8 * 8 + 3, 7 * 8, 4)
	end

	if gamestate == 1 then

		if PARR == 1 then
			local ps = 1
			if player.moving then
				if flr(updates/4) % 2 == 0 then
					ps = 2
				end
			end
			local pgx = cx%128 - 4 + ox
			local pgy = cy%128 - 4 + oy
-- 			if player.rock then
-- 				ps += 2
-- 				spr(43, pgx + 1, pgy - 8 + ps-3,
-- 					1, 1, false)
-- 			end
-- 			if player.seedling then
-- 				ps += 2
-- 				spr(124, pgx + 1, pgy - 8 + ps-3,
-- 					1, 1, false)
-- 			end
            local hold = player.rock and 43 or player.seedling and 124
            if hold then ps+=2; spr(hold,pgx+1,pgy-8+ps-3,1,1,false) end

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
				if not ASP then
					sfx(-1, 0)
					sfx(1)
					ASP = true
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
				PARR = 1
				sfx(2)
				return
			end
			spr(sledspr, xx, 59, 1, 1)
		end


		if sid == 15 then
			local for_removal = {}
			local i = 1
			for p in all(particles) do
				circfill(p.x, p.y, p.rad, p.col)
				p.y -= 0.5
				if p.y < -10 then
					add(for_removal, i)
				end
				i += 1
			end
			for pi in all(for_removal) do
				deli(particles, pi)
			end
		end


		if teleportation != nil then
		tx = (player.x + 4) % 128
		ty = (player.y + 4) % 128
		fill_outside_circle(tx, ty, 100 - teleportation_stage, 0)
		teleportation_stage += 10
		if teleportation_stage >= 100 then
			player.x = teleportation.dx
			player.y = teleportation.dy
			if not snowscene_played and wtst >= WT_FIN then
				snowscene_played = true
				gamestate = 2
			end
			sfx(21)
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
-- 	ptext("screen "..sid, 0, 0, 7)
--
-- 	ptext("s "..teleportation_stage, 0, 8, 7)
-- 	ptext("w "..wtst, 0, 16, 7)
	end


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

function drspeech(base_y)
	local h = 29
	rectfill(8,8 + base_y,128-8,h+8 + base_y, 0)
	rect(8,8 + base_y,128-8,h+8 + base_y, 13)
	ptext(speech, 11, 11 + base_y, 7)
end

function ptext(text, x, y, col)
	print(text, x+1, y+1, 5)
	print(text, x, y, col)
end