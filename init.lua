-- summer = {
--     prim = 11,
--     sec = 3
-- };
--
-- autumn = {
--     prim = 9,
--     sec = 10,
-- }
--
-- winter = {
--     prim = 12,
--     sec = 1,
-- }
--
-- spring = {
--     prim = 14,
--     sec = 2,
-- }

function ei(x, a) return x * 8 + (a or 0) end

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
ID_MARK = 23
ID_DEDIK = 24

function npc_ctor(x, y, flp, sprite, talk_sprite, id, flippable, snd)
    return {
        x = ei(x),
        y = ei(y),
        flp = flp,
        talks = false,
        sprite = sprite,
        talk_sprite = talk_sprite,
        id = id,
        flippable = flippable,
        snd = snd,
        int = 0 -- interaction count
    }
end

GOVROCK = npc_ctor(87, 40, false, 43, 43, ID_GOVROCK, false)
GOVROCK.x += 5
GOVROCK.y += 1
-- GOVROCK = {
--  x = ei(87, 5),
--  y = ei(40, 1),
--  flp = false,
--  talks = false,
--  sprite = 43,
--  talk_sprite = 43,
--  id = ID_GOVROCK,
--  flippable = false,
--  int = 0 -- interaction count
-- }

speakers = {}

npcas = {}

guide_declared = false

govblocked = false
slotfilled = false
hostsatisfied = false
watertreatmentsoff = false
wtst = 0
snowscene_played = false
post_snowflakes_beaver_talked = false
MWALK = false
MRET = false
mrt_played = false
stage_scene_started = false
SSF = false

WT_FIN = 10

-- add wolfs
npcas[5] = function(x, y)
    WOLF1 = npc_ctor(x, y, false, 5, 6, ID_WOLF1, true, {27, 28})
    return WOLF1
end
npcas[6] = function(x, y)
    WOLF2 = npc_ctor(x, y, true, 5, 6, ID_WOLF2, true, {27, 28})
    return WOLF2
end
-- add mayor
npcas[32] = function(x, y)
    MAYOR = npc_ctor(x, y, false, 32, 33, ID_MAYOR, true, {17, 18, 19})
    return MAYOR
end
-- rabbit
npcas[21] = function(x, y)
    RABBIT = npc_ctor(x, y, false, 21, 22, ID_RABBIT, true, {8, 10})
    return RABBIT
end
-- hedgehog
npcas[19] = function(x, y)
    HEDGEHOG = npc_ctor(x, y, false, 19, 20, ID_HEDGEHOG, true, {14, 15})
    return HEDGEHOG
end

-- beaver
npcas[35] = function(x, y)
    BEAVER = npc_ctor(x, y, true, 35, 36, ID_BEAVER, true, {9, 16})
    return BEAVER
end
-- red_cloak
npcas[16] = function(x, y)
    RED_CLOAK = npc_ctor(x, y, false, 16, 17, ID_REDCLOAK, true, {11, 13})
    return RED_CLOAK
end
-- host
npcas[34] = function(x, y)
    return npc_ctor(x, y, false, 34, 34, ID_HOST, false)
end
-- rockslot
npcas[23] = function(x, y)
    return npc_ctor(x, y, false, 23, 23, ID_ROCKSLOT, false)
end

-- shroom inside the mountain
npcas[97] = function(x, y)
    return npc_ctor(x, y, false, 97, 97, ID_SHROOM, false)
end
npcas[80] = function(x, y)
    return npc_ctor(x, y, false, 80, 80, ID_WATERTREATMENTS, false)
end

-- squirrel

npcas[52] = function(x, y)
    SQUIRREL = npc_ctor(x, y, false, 52, 53, ID_SQUIRREL, true, {25, 26})
    return SQUIRREL
end

-- dedik
npcas[50] = function(x, y)
    return npc_ctor(x, y, false, 50, 51, ID_DEDIK, false, {32})
end


function dor(x, y, dx, dy)
    add(doors, {
        x = x,
        y = y,
        dx = dx,
        dy = dy,
    })
end

function _init()
    player = {
        x = 40, --70 + 40 + 3 * 128,
        y = 63, --60 + 128*1,
        flp = false,
        moving = false,
        dir = right,
        rock = false,
        seedling = false,
    }
    npcs = {}
    stoppers = {}
    doors = {}
    particles = {}
    updates = 0
    gamestate = 0
    PARR = 0

    sfx(3, 0)

    -- cafe doors
    dor(ei(53), ei(23, 2), ei(53), ei(12))
    dor(ei(53),ei(13, 6), ei(53), ei(24))

    -- mountain cave doors
    dor(ei(103),ei(5, 2),ei(119),ei(4))
    dor(
        ei(119),
        ei(3, 2),
        ei(103),
        ei(6)
    )

    -- regular cave doors
    dor(
        ei(7),
        ei(33, 2),
        ei(7),
        ei(28)
    )
    dor(
        ei(7),
        ei(29, 2),
        ei(7),
        ei(34)
    )

    --poke(0x5f34, 2)


    for x = 0, 512 do
        for y = 0, 512 do
            local til = mget(x, y)
            --mset(x, y, 49)
            npca = npcas[til]
            if npca != nil then
                if til != 80 then
                 mset(x, y, 48)
                end
                add(npcs, npca(x, y))
            end
        end
    end

--     add(npcs, {
--         x = 54 * 8,
--         y = 11 * 8,
--         flp = false,
--         talks = false,
--         sprite = 77,
--         talk_sprite = 77,
--         id = ID_MENU,
--         flippable = false,
--         int = 0 -- interaction count
--     })

    add(npcs, npc_ctor(54, 11, false, 77, 77, ID_MENU, false))

--     add(npcs, {
--         x = 91 * 8,
--         y = 27 * 8,
--         flp = false,
--         talks = false,
--         sprite = 48,
--         talk_sprite = 48,
--         id = ID_ROCKNEST,
--         flippable = false,
--         int = 0 -- interaction count
--     })
    add(npcs, npc_ctor(91, 27, false, 48, 48, ID_ROCKNEST, false))


    -- debug
--     lasttx = arrivelim
--     guide_declared = true
--     PARR = 1
--     player.x = 7 * 8
--     player.y = 25 * 8
--     player.rock = false
--     sfx(-1, 0)
--     wtst = 10
--     ssetup()
--     snowscene_played = true
--     mset(91, 27, 0)
--     mset(84, 29, 0)
--     post_snowflakes_beaver_talked = true
--     mayor_return_setup()
-- 	mrt_played = true
-- 	post_cloud_cutscene_dialogues()
--     post_cloud_dialogues_squirrel_setup()
--     say(SQUIRREL, dialogue_squirrel_r21, function()
--         post_cloud_dialogues_setup()
--     end)
--     add_rat()
--     total_marks = 0
--     la_fin()
--     gamestate = 3
    --cloud_cutscene_dialogues()
    -- end debug

    say({snd = {63}}, {
            "you were out sledding when,\nall of a sudden, you\nnoticed a suspiciously dark\narea on the snowy horizon.",
            "you decided to\ninvestigate..."})
end

function add_rat()
    local rx = 109
    local ry = 12
    RAT = npc_ctor(rx, ry, false, 7, 8, ID_RAT, true, {29})
--     RAT = {
--         x = rx * 8,
--         y = ry * 8,
--         flp = false,
--         talks = false,
--         sprite = 7,
--         talk_sprite = 8,
--         id = ID_RAT,
--         flippable = true,
--         snd = {29},
--         int = 0 -- interaction count
--     }
    add(npcs, RAT)
    mset(rx, ry, 48)
end