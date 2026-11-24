function mayor_return_setup()
	mayor_returned = true
	MAYOR.talks = false
	MAYOR.x = 103 * 8 + 4
	MAYOR.y = 35 * 8 - 1

	movenpc(BEAVER, 101, 40, false)
	movenpc(HEDGEHOG, 102, 40, false)
	movenpc(SQUIRREL, 106, 40, true)
	movenpc(RABBIT, 101, 42, false)
	movenpc(RED_CLOAK, 106, 42, true)
	movenpc(WOLF1, 101, 44, false)
	movenpc(WOLF2, 106, 44, true)
end

show_scarecrow = false

function task_goto(x, y, aft, freq)
    return {
        act = function(e)
            if e.x < x then
                e.x += 1
                e.flp = false
            elseif e.x > x then
                e.x -= 1
                if e.flippable then
                    e.flp = true
                end
            end
            if e.y < y then
                e.y += 1
            elseif e.y > y then
                e.y -= 1
            end
            if e.flippable then
                e.talks = true
            end
        end,
        done = function(e)
            local d = e.x == x and e.y == y
            if d then e.talks = false end
            return d
        end,
        aft = aft,
        freq = freq or 2
    }
end

function post_stage_setup()
    if stage_scene_finished then return end
    stage_scene_finished = true
    add(npcs, {
        x = 87 * 8 + 4,
        y = 41 * 8,
        flp = false,
        talks = false,
        sprite = 125,
        talk_sprite = 125,
        id = ID_SAPLING_STORAGE,
        flippable = false,
        int = 0 -- interaction count
    })
    mset(88, 41, solidbg)
    mset(87, 41, solidbg)
    movenpc(SQUIRREL, 89, 41)
    movenpc(MAYOR, 106, 49)
    movenpc(RED_CLOAK, 107, 50)
    speakers[ID_MAYOR] = function(e)
     -- it's easier to replace the function completely at this point lmao
        local dial = dialoguem_postm1
        if e.int > 0 then
            dial = dialoguem_postm2
        end
        say(e, dial)
    end
    mark_plantable(80, 51)
    mark_plantable(56, 53)
    mark_plantable(62, 55)
    mark_plantable(52, 50)
    mark_plantable(58, 51)
    mark_plantable(65, 59)
    mark_plantable(72, 53)
    mark_plantable(66, 51)
    mark_plantable(63, 54)

    cool_seedling(70, 61)
    cool_seedling(65, 55)
    cool_seedling(51, 52)
    cool_seedling(60, 54)
    cool_seedling(61, 53)


    movenpc(BEAVER, 71, 61)
    BEAVER.flp = true
    movenpc(HEDGEHOG, 69, 61)
    BEAVER.flippable = false
    HEDGEHOG.flippable = false

    cool_seedling(53, 47)
    cool_seedling(56, 46)
    cool_seedling(55, 45)
    cool_seedling(58, 46)
    cool_seedling(62, 47)
    cool_seedling(59, 44)
    RABBIT.flp = true
    movenpc(RABBIT, 54, 47)
end

function cool_seedling(x, y)
    add(npcs, {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 124,
        talk_sprite = 124,
        id = ID_MARK,
        flippable = false,
        snd = nil,
        int = 0 -- interaction count
    })
end

total_marks = 0
total_planted = 0

function mark_plantable(x, y)
    local npc = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 114,
        talk_sprite = 114,
        id = ID_MARK,
        flippable = false,
        snd = nil,
        int = 0 -- interaction count
    }
    total_marks += 1
    add(npcs, npc)
end

function post_cloud_dialogues_squirrel_setup()
    mset(106, 40, 0)
    SQUIRREL.task = task_goto(SQUIRREL.x - 16, SQUIRREL.y, function(e)
        return task_goto(e.x, e.y + 64, function()
            e.x = -16
        end, 2)
    end, 2)
end

function post_cloud_dialogues_setup()
    say(MAYOR, dialoguem_r22, function()
        stage_scene_started = true
        mset(101, 40)
        mset(102, 40)
        mset(106, 42)
        mset(101, 42)
        mset(106, 44)
        mset(101, 44)

        -- wolfs
        ntw = function(e)
            return task_goto(99*8, 44*8, function(e)
                return task_goto(99*8, 40*8, function(e)
                    return task_goto(94*8, 40*8, function(e)
                        movenpc(WOLF1, 83, 43)
                        movenpc(WOLF2, 92, 43)
                    end)
                end)
            end)
        end
        WOLF1.task = task_goto(WOLF1.x + 16, WOLF1.y, ntw)
        WOLF2.task = task_goto(WOLF2.x - 16, WOLF2.y, ntw)

        MAYOR.task = task_goto(109*8, 35*8, function(e)
            return task_goto(109*8, 42*8, function(e)
                return task_goto(109*8, 42*8, function(e)
                    return task_goto(107*8, 42*8, function(e)
                        local t = task_goto(104*8, 42*8, function(e)
                            return task_goto(104*8, 49*8)
                        end)
                        RED_CLOAK.task = t
                        return t
                    end)
                end)
            end)
        end)

        RABBIT.task = task_goto(RABBIT.x + 16, RABBIT.y, function(e)
            return task_goto(103*8, 48*8, function(e)
                return nil
            end)
        end)

        BEAVER.task = task_goto(95*8, 40*8, function(e)
            HEDGEHOG.flp = true
            return task_goto(100*8, 40*8, function(e)
                return task_goto(100*8, 38*8, function(e)
                    HEDGEHOG.flp = false
                    return task_goto(103*8, 38*8, function(e)
                        HEDGEHOG.flp = true
                        return task_goto(103*8, 40*8, function(e)
                            local t = task_goto(99*8, 40*8, function(e)
                                HEDGEHOG.flp = false
                                return task_goto(95*8, 40*8, function(e)
                                    HEDGEHOG.flippable = true
                                    HEDGEHOG.flp = false
                                    if e == BEAVER then post_stage_setup() end
                                end)
                            end)
                            HEDGEHOG.flippable = false
                            HEDGEHOG.task = t
                            return t
                        end)
                    end)
                end)
            end)
        end)
    end)
end

function post_cloud_cutscene_dialogues()
    say(RABBIT, dialogue_rabbit_r8, function()
        say(RED_CLOAK, dialogue_redcloak_r8, function()
            say(WOLF1, dialogue_wolf1_r9, function()
                say(RABBIT, dialogue_rabbit_r10, function()
                    say(WOLF2, dialogue_wolf2_r11, function()
                        say(SQUIRREL, dialogue_squirrel_r12, function()
                            say(MAYOR, dialoguem_r13, function()
                                say(RABBIT, dialoguerabbit_r14, function()
                                    say(MAYOR, dialoguem_r15, function()
                                        say(RED_CLOAK, dialogueredcloak_r16, function()
                                            say(HEDGEHOG, dialogue_hedgehog_r16, function()
                                                say(SQUIRREL, dialogue_squirrel_r17, function()
                                                    say(WOLF1, dialogue_wolf1_r18, function()
                                                        say(WOLF2, dialogue_wolf2_r19, function()
                                                            say(MAYOR, dialogue_mayor_r20, function()
                                                                post_cloud_dialogues_squirrel_setup()
                                                                say(SQUIRREL, dialogue_squirrel_r21, function()
                                                                    post_cloud_dialogues_setup()
                                                                end)
        													end)
        												end)
        											end)
        										end)
        									end)
        								end)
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
function cloud_cutscene_dialogues()
	say(MAYOR, dialoguem_r5, function()
		caaaa = true
		say(MAYOR, dialoguem_r6, function()
			show_scarecrow = true
			say(MAYOR, dialoguem_r7, function()
				gamestate = 1
				post_cloud_cutscene_dialogues()
			end)
		end)
	end)
end

function mayor_return_setup2()
	mrt_played = true
	say(MAYOR, dialoguem_r1, function()
		say(RABBIT, dialoguerabbit_r2, function()
			say(MAYOR, dialoguem_r3, function()
				say(RABBIT, dialoguerabbit_r4, function()
					gamestate = 3
					cloud_cutscene_dialogues()
				end)
			end)
		end)
	end)
end

function draw_rot_line(x0, y0, len, a, col)
	local x1 = x0 + cos(a) * len
	local y1 = y0 + sin(a) * len
	line(x0, y0, x1, y1, col)
end

function draw_scarecrow()
	cls(7)
	circfill(64, 54, 45, 3)
	for i = 0, 1, 0.005 do
		if i > 1/6 and i < 2/6 then
		elseif i > 3/6 and i < 4/6 then
		elseif i > 5/6 and i < 6/6 then
		else
			draw_rot_line(64, 54, 45, i, 4)
		end
	end
	circfill(64, 54, 15, 3)
	circfill(64, 54, 10, 4)
end

cx = -10
caaaa = false

function drawcloudscene()
	local start_y = 80
	if show_scarecrow then
		draw_scarecrow()
		start_y = 0
	else
		local bg = 12
		cls(bg)
		rectfill(0, 80, 128, 128, 7)

		ovalfill(-10, 80, 10, 90, 6)
		ovalfill(110, 85, 140, 100, 6)
		ovalfill(-10, 110, 20, 125, 6)


		ovalfill(10, 90, 128-10, 128-10, 3)

		ovalfill(30, 90, 128-30, 128-30, 4)
		ovalfill(20, 110-5, 128-70, 128-7-5, 4)
		ovalfill(128-50, 110-5, 128-20, 128-7-5, 4)

		if caaaa then
			if updates%10 == 0 then
				cx -= 1
			end
		else
			if cx < 0 and updates%30 == 0 then
				cx += 1
			end
		end

		drawcloud(cx, caaaa)
		rectfill(0, 41, 128, 60, bg)
	end

	for y = start_y, 128, 3 do
		for x = 0+y%5, 128, 4 do
			if pget(x, y) == 3 then
				tinytree(x, y, 11, 4)
			elseif pget(x, y) == 6 then
				tinytree(x, y, 7, 4)
			elseif pget(x, y) == 4 then
				tinytree(x, y, 9, 8)
			else
				x += 1
			end
		end
	end
end

function drawcloud(x, eyes)
	circfill(x + 35, 34, 10, 5)
	circfill(x + 53, 34, 11, 5)
	circfill(x + 25, 40, 10, 6)
	circfill(x + 45, 40, 13, 6)
	circfill(x + 60, 40, 10, 6)

	if eyes then
		circfill(x + 55, 35, 2, 7)
		line(x + 55, 35, x + 55, 36, 5)

		circfill(x + 45, 35, 2, 7)
		line(x + 46, 35, x + 46, 36, 5)
	else
		line(x + 53, 35, x + 58, 35, 5)
		line(x + 43, 35, x + 48, 35, 5)
	end
	line(x + 47, 38, x + 52, 38, 5)
end

function tinytree(x, y, mcol, scol)
	pset(x - 1, y, mcol)
	pset(x, y - 1, mcol)
	pset(x + 1, y, mcol)
	pset(x, y, scol)
end