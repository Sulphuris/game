summer = {
    prim = 11,
    sec = 3
};

autumn = {
    prim = 9,
    sec = 10,
}

winter = {
    prim = 12,
    sec = 1,
}

spring = {
    prim = 14,
    sec = 2,
}

themes = {
    summer, summer, summer, summer,
    summer, summer, summer, summer,

    summer, summer, summer, summer,
    summer, summer, summer, summer,

    summer, summer, summer, summer,
    summer, summer, summer, summer,

    summer, summer, summer, summer,
    summer, summer, summer, summer,
}

height = 512
width = 512

solidbg = 48

left = 0
up = 1
right = 2
down = 3

speech = ""
speecht = ""
spfin = nil
spaft = nil

ID_MAYOR = 1
ID_SLED = 2
ID_WOLF1 = 3
ID_WOLF2 = 4
ID_RABBIT = 5
ID_BEAR = 6
ID_HEDGEHOG = 7
ID_BEAVER = 8
ID_REDCLOAK = 9
ID_HOST = 10
ID_MENU = 11
ID_ROCKSLOT = 12
ID_GOVROCK = 13
ID_TRIANGLEROCK = 14
ID_SMARTROCK = 15
ID_ROCKNEST = 16
ID_SHROOM = 17
ID_WATERTREATMENTS = 18
ID_WATERROCK = 19
ID_SQUIRREL = 20
ID_RAT = 21
ID_SAPLING_STORAGE = 22

speakers = {}

npcas = {}

guide_declared = false

govblocked = false
slotfilled = false
hostsatisfied = false
watertreatmentsoff = false
watertreatments_stage = 0
snowscene_played = false
post_snowflakes_beaver_talked = false
mayor_walking = false
mayor_returned = false
mrt_played = false
stage_scene_started = false
stage_scene_finished = false

WT_FIN = 10

-- add wolfs
npcas[5] = function(x, y)
    WOLF1 = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 5,
        talk_sprite = 6,
        id = ID_WOLF1,
        flippable = true,
        snd = {27, 28},
        int = 0 -- interaction count
    }
    return WOLF1
end
npcas[6] = function(x, y)
    WOLF2 = {
        x = x * 8,
        y = y * 8,
        flp = true,
        talks = false,
        sprite = 5,
        talk_sprite = 6,
        id = ID_WOLF2,
        flippable = true,
        snd = {27, 28},
        int = 0 -- interaction count
    }
    return WOLF2
end
-- add mayor
npcas[32] = function(x, y)
    MAYOR = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 32,
        talk_sprite = 33,
        id = ID_MAYOR,
        flippable = true,
        snd = {17, 18, 19},
        int = 0 -- interaction count
    }
    return MAYOR
end
-- rabbit
npcas[21] = function(x, y)
    RABBIT = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 21,
        talk_sprite = 22,
        id = ID_RABBIT,
        flippable = true,
        snd = {8, 10},
        int = 0 -- interaction count
    }
    return RABBIT
end
-- hedgehog
npcas[19] = function(x, y)
    HEDGEHOG = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 19,
        talk_sprite = 20,
        id = ID_HEDGEHOG,
        flippable = true,
        snd = {14, 15},
        int = 0 -- interaction count
    }
    return HEDGEHOG
end

-- beaver
npcas[35] = function(x, y)
    BEAVER = {
        x = x * 8,
        y = y * 8,
        flp = true,
        talks = false,
        sprite = 35,
        talk_sprite = 36,
        id = ID_BEAVER,
        flippable = true,
        snd = {9, 16},
        int = 0 -- interaction count
    }
    return BEAVER
end
-- red_cloak
npcas[16] = function(x, y)
    RED_CLOAK = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 16,
        talk_sprite = 17,
        id = ID_REDCLOAK,
        flippable = true,
        snd = {11, 13},
        int = 0 -- interaction count
    }
    return RED_CLOAK
end
-- host
npcas[34] = function(x, y)
    return {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 34,
        talk_sprite = 34,
        id = ID_HOST,
        flippable = false,
        int = 0 -- interaction count
    }
end
-- rockslot
npcas[23] = function(x, y)
    return {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 23,
        talk_sprite = 23,
        id = ID_ROCKSLOT,
        flippable = false,
        int = 0 -- interaction count
    }
end

-- shroom inside the mountain
npcas[97] = function(x, y)
    return {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 97,
        talk_sprite = 97,
        id = ID_SHROOM,
        flippable = false,
        int = 0 -- interaction count
    }
end
npcas[80] = function(x, y)
    return {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 80,
        talk_sprite = 80,
        id = ID_WATERTREATMENTS,
        flippable = false,
        int = 0 -- interaction count
    }
end

-- squirrel

npcas[52] = function(x, y)
    SQUIRREL = {
        x = x * 8,
        y = y * 8,
        flp = false,
        talks = false,
        sprite = 52,
        talk_sprite = 53,
        id = ID_SQUIRREL,
        flippable = true,
        snd = {25, 26},
        int = 0 -- interaction count
    }
    return SQUIRREL
end

function _init()
    player = {
        x = 40, --70 + 40 + 3 * 128,
        y = 63, --60 + 128*1,
        flp = false,
        moving = false,
        dir = right,
        rock = false
    }
    npcs = {}
    stoppers = {}
    doors = {}
    particles = {}
    updates = 0
    gamestate = 0
    playerarrived = 0

    sfx(3, 0)

    -- cafe doors
    add(doors, {
        x = 53 * 8,
        y = 23 * 8 + 2,
        dx = 53 * 8,
        dy = 12 * 8,
    })
    add(doors, {
        dx = 53 * 8,
        dy = 24 * 8,
        x = 53 * 8,
        y = 13 * 8 + 6,
    })

    -- mountain cave doors
    add(doors, {
        x = 103 * 8,
        y = 5 * 8 + 2,
        dx = 119 * 8,
        dy = 4 * 8,
    })
    add(doors, {
        dx = 103 * 8,
        dy = 6 * 8,
        x = 119 * 8,
        y = 3 * 8 + 2,
    })

    --poke(0x5f34, 2)


    for x = 0, width do
        for y = 0, height do
            local til = mget(x, y)
            --mset(x, y, 49)
            npca = npcas[til]
            if npca != nil then
                printh(""..til, "aaa")
                if til != 80 then
                 mset(x, y, solidbg)
                end
                add(npcs, npca(x, y))
            end
        end
    end

    add(npcs, {
        x = 54 * 8,
        y = 11 * 8,
        flp = false,
        talks = false,
        sprite = 77,
        talk_sprite = 77,
        id = ID_MENU,
        flippable = false,
        int = 0 -- interaction count
    })

    add(npcs, {
        x = 91 * 8,
        y = 27 * 8,
        flp = false,
        talks = false,
        sprite = 48,
        talk_sprite = 48,
        id = ID_ROCKNEST,
        flippable = false,
        int = 0 -- interaction count
    })


    -- debug
    lasttx = arrivelim
    guide_declared = true
    playerarrived = 1
    player.x = 96 * 8
    player.y = 41 * 8
    player.rock = false
    sfx(-1, 0)
    watertreatments_stage = 10
    ssetup()
    snowscene_played = true
    mset(91, 27, 0)
    mset(84, 29, 0)
    post_snowflakes_beaver_talked = true
    mayor_return_setup()
	mrt_played = true
-- 	post_cloud_cutscene_dialogues()
    post_cloud_dialogues_squirrel_setup()
    say(SQUIRREL, dialogue_squirrel_r21, function()
        post_cloud_dialogues_setup()
    end)
    --gamestate = 3
    --cloud_cutscene_dialogues()
    -- end debug
end

function add_rat()
    local rx = 109
    local ry = 12
    add(npcs, {
        x = rx * 8,
        y = ry * 8,
        flp = false,
        talks = false,
        sprite = 7,
        talk_sprite = 8,
        id = ID_RAT,
        flippable = true,
        snd = {29},
        int = 0 -- interaction count
    })
    mset(rx, ry, solidbg)
end