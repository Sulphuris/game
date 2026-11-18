snowflakes = {}

function drawsnowflakes()
	for s in all(snowflakes) do
		pset(s.x, s.y, 7)
	end
end

su = 0

function movenpc(npc, x, y, flp)
	mset(flr((npc.x + 4)/8), flr((npc.y + 4)/8), 0)
	mset(x, y, solidbg)
	npc.x = x * 8
	npc.y = y * 8
	if flp != nil then
		npc.flp = flp
	end
	npc.int = 0
end

snow = 0
jumping = false
SN_FIN = 500
music_stopped = false

function ssetup()
	movenpc(BEAVER, 68, 40, false)
	movenpc(HEDGEHOG, 70, 41, false)
	movenpc(RED_CLOAK, 75, 40, true)
	movenpc(RABBIT, 73, 41, true)
end

function ssetup2()
	say(RABBIT, dgrabbit_sf1, function()
		say(BEAVER, dgbeaver_sf2, function()
			say(RABBIT, dgrabbit_sf3, function()
				say(HEDGEHOG, dghedgehog_ft4, function()
					snow = 1
					music(0)
					say(RABBIT, dgrabbit_sf5, function()
						say(RABBIT, dgrabbit_sf6, function()
							say(HEDGEHOG, dghedgehog_ft7, function()
								say(BEAVER, dgbeaver_sf8, function()
									say(RED_CLOAK, dgredcloak_sf9, function()
										jumping = true
									end)
								end)
							end)
						end)
					end)
				end)
			end)
		end)
	end)
end

function dissapointment()
	say(RED_CLOAK, dgredcloak_psf, function()
		say(HEDGEHOG, dghedgehog_psf2, function()
			gamestate = 1
			--if rnd(10) == 0 then
			--	add_rat()
			--end
		end)
	end)
end

function updatesnowflakes()
	if su == 0 then
		ssetup()
	end
	if su == 50 then
		ssetup2()
	end
	if snow > SN_FIN and not music_stopped then
		music(-1, 5000)
		music_stopped = true
	end
	if snow > SN_FIN + 100 then
		jumping = false
	end
	if snow > SN_FIN + 200 then
		snow = 0
		dissapointment()
	end
	if speech == "" then
	elseif btnp(🅾️) then
		speech_press_c()
	end
	su += 1

	local forremoval = {}
	local i = 1
	for s in all(snowflakes) do
		s.y += 0.2
		s.x += s.vx
		s.vx += (rnd() - 0.5) * 0.05;
		if s.y > 127 then
			add(forremoval, i)
		end
		i += 1
	end
	for s in all(forremoval) do
		deli(snowflakes, s)
	end
	if snow > 0 then
		if su % 3 == 0 and snow < SN_FIN then add(snowflakes, {
			x = rnd(127),
			y = 0,
			vx = 0
		}) end
		snow += 1
	end
end