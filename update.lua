function _update()
 if gamestate == 0 then
  pltctrlbegin()
 elseif gamestate == 1 then
  if PARR == 1 then
   player_ctrl()
  end
  update_water_treatments()
 elseif gamestate == 2 then
  updatesnowflakes()
 elseif gamestate >= 3 then

 end
 if speech == "" then
 elseif btnp(🅾️) and gamestate != 1 then
  speech_press_c()
 end


 if #speech < #speecht then
  local len = #speech
  speech ..= speecht[len+1]
 elseif #speech == #speecht then
  if spfin != nil then
   spfin()
   spfin = nil
 	end
 end
 updates+=1
end

function update_water_treatments()
 local cx = player.x + 4
 local cy = player.y + 4
 local mx = flr(cx/128)*16
 local my = flr(cy/128)*16

 local sid = (mx/16) + my/2;

 if wtst == 0 or sid != 15 then return end
 if wtst >= WT_FIN and updates % 10 == 0 then
  add(particles, {
   x = ei(4 + rnd(7)),
   y = ei(8 + rnd(6)),
   col = 6 + rnd(2),
   rad = 3 + rnd(7)
  })
  sfx(24)
  return
 end
 if updates % 50 == 0 then
 	wtst += 1
    if wtst == 2 then
     mset(123, 19, 0)
     mset(124, 19, 0)
     mset(125, 19, 0)
     mset(126, 19, 0)
     mset(124, 20, 0)
     mset(125, 20, 0)
     mset(124, 21, 0)
    end
    if wtst == 4 then
     sfx(20)
    end
    if wtst == 6 then
     mset(123, 28, 80)
    end
 end
end

teleportation = nil
teleportation_stage = 0

function teleport_player(d)
 teleportation = d
 teleportation_stage = 0
end

playing_now = nil

function music_of(sid)
    if sid < 3 then return 63 end -- beginning is silent
    if sid == 3 then return 18 end -- cafe
    if sid == 8 then return 63 end -- dedik
    if sid == 7 or sid == 15 then if no_cave_music and wtst < WT_FIN then return 63 else return 16 end end -- mountain cave
    if sid == 6 or sid == 14 then return 62 end -- near the mountain
    if sid == 24 then return 63 end -- unused house
    if total_planted >= total_marks then return 40 end -- post planting music
    if stage_scene_started then return 32 end -- planting music
    if MRET then return 63 end
    return 7
end

function update_music(sid)
--   if do_not_update_music then return end
  local m = music_of(sid)
  if playing_now != m then
	music(-1, 1000)
    music(m)
    playing_now = m
  end
end

steps = 0
function player_ctrl()
 if not guide_declared and steps > 30 then
  player.moving = false
  say({}, dialogueguide)
  guide_declared = true
  return
 end

 if MWALK then
  MAYOR.x -= 1.8
  if MAYOR.x < ei(30) then
   MWALK = false
   mayor_return_setup()
  end
  MAYOR.talks = true
  if player.y + 8 > MAYOR.y and player.y < MAYOR.y + 8 then
   player.y -= 2
  end
  return
 end

 for e in all(npcs) do
     local t = e.task
     if t != nil then
         local freq = 1
         if t.freq != nil then freq = t.freq end
         for i = 1, freq do
             t.act(e)
             if t.done(e) then
                if t.aft != nil then
                    e.task = t.aft(e)
                else
                    e.task = nil
                end
             end
         end
     end
 end

 if teleportation != nil or (wtst > 0 and wtst < WT_FIN) or (stage_scene_started and not SSF) then
  return
 end

 local cx = player.x + 4
 local cy = player.y + 4
 local mx = flr(cx/128)*16
 local my = flr(cy/128)*16

 local sid = (mx/16) + my/2;

 update_music(sid)

 x = player.x
 y = player.y

 if MRET and sid == 22 and not mrt_played then
  player.moving = false
  mayor_return_setup2()
  return
 end
 if total_planted >= total_marks and sid == 20 and not CTSU then
     CTSU = true
     fin_setup()
 end

 local mvx, mvy, noalign = false, false, false;
 if speech == "" then
  if btn(➡️) then
   player.flp = false
   player.dir = right
   if colch(x+1, y) then
    x += 1
    mvx = true
   end
  end

  if btn(⬅️) then
   player.flp = true
   player.dir = left
   if colch(x-1, y) and x > 0 then
    x -= 1
    mvx = true
   end
  end

  if btn(⬇️) then
   player.dir = down
   if colch(x, y+1) then
    y += 1
    mvy = true
   end
  end

  if btn(⬆️) then
   player.dir = up
   if colch(x, y-1) then
    y -= 1
    mvy = true
   end
  end


  for s in all(stoppers) do
   if s.x+3 >= x and s.x-3 <= x + 8 and s.y+3 >= y and s.y-3 <= y + 8 then
    if s.act(s) then
     x = player.x
     y = player.y
     mvx = false
     mvy = false
     noalign = true
    end
   end
  end

  function natural_align4(x) return flr(x/4 + 0.5) * 4 end
  player.moving = mvx or mvy
  if player.moving then steps += 1 end
  if not (mvx or noalign) then
        x = natural_align4(x)
  end
  if not (mvy or noalign) then
        y = natural_align4(y)
  end
  player.x = x
  player.y = y

  tp = false
  for d in all(doors) do
   if d.x >= x and d.x <= x + 8 and d.y >= y and d.y <= y + 8 then
    teleport_player(d)
    break
   end
  end
 end


 if btnp(🅾️) then
  if speech == "" then
   local inct = nil
   for e in all(npcs) do
     if player.dir == right then
      if e.x >= player.x and e.x <= player.x + 12 and e.y >= player.y - 4 and e.y <= player.y + 12 then
       inct = e
       break
      end
     elseif player.dir == left then
      if e.x <= player.x and e.x >= player.x - 12 and e.y >= player.y - 4 and e.y <= player.y + 12 then
       inct = e
       break
      end
     elseif player.dir == up then
      if e.y <= player.y and e.y >= player.y - 12 and e.x >= player.x - 4 and e.x <= player.x + 12 then
       inct = e
       break
      end
     elseif player.dir == down then
      if e.y >= player.y and e.y <= player.y + 12 and e.x >= player.x - 4 and e.x <= player.x + 12 then
       inct = e
       break
      end
     end
   end
   if inct != nil then
    local e = inct
    if player.dir == right and e.flippable then
     e.flp = true
    elseif player.dir == left and e.flippable then
     e.flp = false
    end

   player.moving = false
    speak_by_e(e)
    e.int += 1
    guide_declared = true -- we conveniently don't need a guide anymore
   end
  else -- if speech == ""
   speech_press_c()
  end
 end
end

function speech_press_c()
 if #speech == #speecht then
  speech = ""
  speecht = ""
  if spaft != nil then
  spaft()
  --spaft = nil
  end
 else
  speech = speecht
 end
end

wolfint = 0

lastanecdot = 0

speakers[ID_MAYOR] = function(e)
 local dial = dialoguem1

 if e.int > 0 then
  if player.rock then
   if e.nevermind != nil then
   dial = {anecdoterock[#anecdoterock]}
   else
    dial = anecdoterock
   end
   e.nevermind = true
  else
   lastanecdot += 1
   if lastanecdot > #anecdotes then lastanecdot = 1 end
   dial = anecdotes[lastanecdot]
  end

  if post_snowflakes_beaver_talked then
   dial = dialoguem2
   if e.int2 == nil then e.int2 = 0 else e.int2 += 1 end
   if e.int2 == 1 then
    dial = dialoguem3
   elseif e.int2 == 2 then
    dial = dialoguem4
   elseif e.int2 == 3 then
    dial = dialoguem5
   end
  end
 end

 say(e, dial, function()
  if e.int2 != 3 then
   e.flp = false
  else
   e.flp = true
  end
 end, 1, function()
  if e.int2 == 3 then
   MWALK = true
   mset(44, 8, 0)
  end
 end)
end

speakers[ID_SLED] = function(e)
 local dial = dialoguesled

 say(e, dial)
end

speakers[ID_WOLF1] = function(e)
 if (not SSF) and govblocked then
  say(e, dialoguewolfs_postrock, function()
   e.flp = e.id == ID_WOLF2
  end)
  return
 elseif player.rock then
  say(e, dialoguewolfs_rock, function()
   e.flp = e.id == ID_WOLF2
   player.rock = false
   sfx(23)
   govblocked = true
   add(npcs, GOVROCK)
  end)
  return
 end
 local dial = dialoguewolfs

 if wolfint > 0 then
  dial = dialoguewolfs2
 end

 if SSF then
  dial = dialoguewolfs_ssf
 end

 if CTSU then dial = {"there is nothing wrong\nabout this tree."} end


 wolfint += 1

 say(e, dial, function()
  if CTSU then e.flp = false else e.flp = (e.id == ID_WOLF2) != SSF end
 end)
end

speakers[ID_WOLF2] = speakers[ID_WOLF1]

speakers[ID_GOVROCK] = function(e)
    if not SSF then
  say(e, dialoguegovrock) end
end

speakers[ID_RABBIT] = function(e)
 if SSF then
  local dial = dialoguerabbit_postm1

  if e.int > 0 then dial = dialoguerabbit_postm2 end

  if CTSU then
   dial = dialoguerabbit_fin
   if e.int == 1 then dial = dialoguerabbit_fin2
   elseif e.int > 1 then dial = dialoguerabbit_fin3 end
  end

  say(e, dial, function()
   e.flp = true
  end)
 elseif snowscene_played then
  local dial = dialoguerabbit_tree

  say(e, dial, function()
   e.flp = true
  end)
 else
  local dial = dialoguerabbit

  if e.int == 1 then
   dial = dialoguerabbit2
  end
  if e.int > 1 then
   dial = dialoguerabbit3
  end

  if player.rock then
   dial = dialoguerabbit_rock
  end

  say(e, dial, function()
   e.flp = false
  end)
 end
end

gen_h = 0
gen_b = 0

speakers[ID_BEAVER] = function(e)
 if CTSU then last_dialogue() return end
 if SSF then
  local dial = {"a normal seedling."}

  if gen_h > 0 then if gen_h == 1 then
    gen_b = 2
    dial = {"it appears normal to me.", "what's special about it?"}
  elseif gen_h == 2 then
    gen_b = 3
    dial = {"it appears normal to me."}
  elseif gen_h == 3 then
    gen_b = 4
    dial = {"no, it's pretty normal."}
  elseif gen_h == 4 then
    gen_b = 5
    dial = {"i don't think it's cool.", "i think it's pretty normal after all."}
  else
    gen_b = 6
    dial = {"yes, it's 100% normal.", "all seedlings smile."}
  end end
  say(e, dial, function()
   e.flp = true
  end)
  return
 end
 if snowscene_played then
  local dial = dialoguebeaver_tree

  if e.int > 0 then
   dial = dialoguebeaver2_tree

   say(e, dial, function()
    e.flp = false
   end)
   return
  end

  say(e, dial, function()
   e.flp = false
   HEDGEHOG.flp = true
   say(HEDGEHOG, dialoguehedgehog_tree_postb, function()
    HEDGEHOG.flp = false
    post_snowflakes_beaver_talked = true
    add_rat()
   end)
  end)
 else
  local dial = dialoguebeaver

  if player.rock then
   dial = dialoguebeaver_rock2
   if e.rint == nil then
    dial = dialoguebeaver_rock
    e.rint = true
   end
   e.int -= 1
  end

  say(e, dial, function()
   e.flp = true
  end)
 end
end

inc_materials = false

speakers[ID_HEDGEHOG] = function(e)
 if CTSU then last_dialogue() return end
 if SSF then
   local dial = {"cool seedling?"}

   if gen_b == 0 then
       gen_h = 1
   elseif gen_b == 1 then
       dial = {"it's cool."}
       gen_h = 2
   elseif gen_b == 2 then
       dial = {"no, it's cool."}
       gen_h = 3
   elseif gen_b == 3 then
       dial = {"i don't think so.", "i think it's cool."}
       gen_h = 4
   elseif gen_b == 4 then
       dial = {"nah.", "it's cool.", "it's even smiling."}
       gen_h = 5
   else
       dial = {"no, it's not normal, i'm\ntelling you.", "it's cool."}
       gen_h = 6
   end
   say(e, dial, function()
    e.flp = false
   end)
   return
  end
 if snowscene_played then
  local dial = dialoguehedgehog_tree

  say(e, dial, function()
   e.flp = false
  end)
 else
  local dial = dialoguehedgehog

  if player.rock then
   dial = dialoguehedgehog_rock
  elseif inc_materials then
   dial = dialoguehedgehog_postmaterials
  elseif BEAVER.int > 0 then
   dial = dialoguehedgehog_postbeaver
   inc_materials = true
   say(e, dial, function()
    say(BEAVER, {"better"}, function()
     say(e, {"what then?"}, function()
      say(BEAVER, {"better to not speak about\nit to someone you have an\nincriminating material on."})
     end)
    end)
   end)
   e.flp = false
   return
  end

  say(e, dial, function()
   e.flp = false
  end)
 end
end

speakers[ID_REDCLOAK] = function(e)
 if snowscene_played then
  local dial = dialogueredcloak_tree

  if e.int > 0 then
   dial = dialogueredcloak2_tree
  end

 if SSF then
  dial = dialogue_redcloak_postm
  if e.int > 0 then
   dial = dialogue_redcloak_postm2
  end

--   if player.seedling then
--    dial = dialoguesquirrel_seedling
--   end
 end



dialoguerabbit_fin_prc = {
    "yeah",
     "i can already picture\nmyself telling my\ngrandchildren:",
     "\"back in year 27, we didn't\nget any snow because the\nmayor of our forest planted\ntrees of a different color-",
     "arranged in the shape of a\nradiation hazard symbol,\nand the clouds were afraid\nof getting contaminated-",
     "with radiation.\"",
     --"damn the more i think about\nit the less sense it makes."
}
  if CTSU then
   dial = dialogueredcloak_fin
   say(e, dial, function()
    e.flp = true
    RABBIT.flp = false
    say(RABBIT, dialoguerabbit_fin_prc, function()
        RABBIT.flp = true
    end)
   end)
   return
  end

  say(e, dial, function()
   e.flp = true
  end)
 else
  local dial = dialogueredcloak

  if e.int > 0 then
   dial = dialogueredcloak2
  end

  if player.rock then
   dial = dialogueredcloak_rock
   e.int -= 1
  end

  say(e, dial, function()
   e.flp = false
  end)
 end
end

speakers[ID_HOST] = function(e)
 local dial = dialoguehost

 if hostsatisfied then
  if snowscene_played then
   say(e, dialogueverysmartrock)
  else
   say(e, dialoguesmartrock)
  end
  return
 elseif player.rock then
  say(e, dialoguehost_rock, function()
   player.rock = false
   sfx(23)
   hostsatisfied = true
--    add(npcs, {
--     x = 59 * 8 + 1,
--     y = 4 * 8,
--     flp = false,
--     talks = false,
--     sprite = 43,
--     talk_sprite = 43,
--     id = ID_SMARTROCK,
--     flippable = false,
--     int = 0 -- interaction count
--    })
    local r = npc_ctor(59, 4, false, 43, 43, ID_SMARTROCK, false)
    r.x += 1
    add(npcs, r)
  end)
  return
 end

 if e.int == 1 then
  dial = dialoguehost2
 end
 if e.int > 1 then
  dial = {dialoguehost[1]}
 end

 say(e, dial)
end

speakers[ID_SMARTROCK] = function(e)
 say(e, dialoguesmartrock)
end

speakers[ID_MENU] = function(e)
 local dial = dialoguemenu
 if e.int == 1 then
  dial = dialoguemenu2
 end
 say(e, dial)
end

speakers[ID_ROCKNEST] = function(e)
 if e.empty != nil then return end

 if player.rock then
  player.rock = false
  sfx(23)
  local t = mget(91, 27)
  mset(91, 27, t - 1)
 else
  if mget(91, 27) < 41 then say(e, {"what?"}) return end -- that shouldn't be possible but just in case
  local dial = dialoguerocknest
  if e.int > 0 then dial = {dialoguerocknest[#dialoguerocknest]} end
  say(e, dial, function()
   player.rock = true
   sfx(22)
   RSP = true
   local t = mget(91, 27)
   if t == 43 then
    t = -1
    e.empty = true
    local sact = function(e)
     if player.rock then
      say(e, dialoguerockstopper)
      player.flp = false
      return true
     end
     return false
    end
    add(stoppers, {
     x = ei(91),
     y = ei(21),
     act = sact
    })
    add(stoppers, {
     x = ei(84),
     y = ei(29),
     act = sact
    })
   end
   mset(91, 27, t + 1)
  end)
 end
end

speakers[ID_ROCKSLOT] = function(e)
 if slotfilled then
  say(e, dialoguerslot_postrock)
  return
 end
 if player.rock then
  say(e, dialoguerslot_rock, function()
   player.rock = false
   slotfilled = true
   add(npcs, {
    x = e.x + 1,
    y = e.y - 2,
    flp = false,
    talks = false,
    sprite = 43,
    talk_sprite = 43,
    id = ID_TRIANGLEROCK,
    flippable = false,
    int = 0 -- interaction count
   })
  end)
  return
 end

 say(e, dialoguerslot)
end
speakers[ID_TRIANGLEROCK] = speakers[ID_ROCKSLOT]

speakers[ID_SHROOM] = function(e)
 local dial = dialogueshroom
 if watertreatmentsoff then dial = dialogueshroom2 end
 say(e, dial)
end

no_cave_music = false
speakers[ID_WATERTREATMENTS] = function(e)
 if player.rock then
  no_cave_music = true
  say(e, dialoguewatertreatments, function()
   player.rock = false
   sfx(23)
   watertreatmentsoff = true
   wtst = 1
   add(npcs, {
    x = e.x + 2,
    y = e.y + 1,
    flp = false,
    talks = false,
    sprite = 43,
    talk_sprite = 43,
    id = ID_WATERROCK,
    flippable = false,
    int = 0 -- interaction count
   })
  end)
 end
end

speakers[ID_SQUIRREL] = function(e)
 local dial = dialoguesquirrel

 --if e.int == 1 then
 -- dial = dialoguerabbit2
 --end
 if e.int > 0 then
  dial = dialoguesquirrel2
 end

 if player.rock then
  dial = dialoguesquirrel_rock
 end

 if SSF then
  dial = dialogue_squirrel_postm
  if e.int > 0 then
   dial = dialogue_squirrel_postm2
  end

  if player.seedling then
   dial = dialoguesquirrel_seedling
  end
 end
 if CTSU then dial = {"my business's shares rose\nby 100 centimeters and\ncontinue to grow!", "are you into investments by\nany chance?"} end

 say(e, dial)
end

speakers[ID_RAT] = function(e)
 local dial = dialoguerat

 if e.int == 1 then
  dial = dialoguerat2
 end
 if e.int == 2 then
  dial = dialoguerat3
 end
 if e.int > 2 then
  dial = dialoguerat4
 end


 say(e, dial, function()
  e.flp = false
 end)
end

speakers[ID_SAPLING_STORAGE] = function(e)
 local dial = dialoguestor
 if player.seedling then
  say(e, dialoguestor_back, function()
    player.seedling = false
    sfx(23)
  end)
  return
 else
  if total_planted >= total_marks then
    dial = {"the box is empty."}
  else
    if e.int > 0 then dial = {dialoguestor[#dialoguestor]} end
    say(e, dial, function()
     player.seedling = true
     sfx(22)
    end)
    return
  end
 end
 say(e, dial)
end

speakers[ID_MARK] = function(e)
    if e.sprite == 124 then
        return
    end
 local dial = dialoguemark
 if player.seedling then
    player.seedling = false
    total_planted += 1
    dial = {"seedling planted: "..total_planted.."/"..total_marks}
    e.sprite = 124
    e.talk_sprite = 124
 end
 say(e, dial)
end


function hint()
    local is = "i see... i see..."
    if total_planted >= total_marks then
        if RAT.int == 0 then
            return {is, "go right, right, the\nmountain ahead.", "or right just once, to the\ncelebration you deserve.", "take any road you want."}
        else
            return {"phew... enough of these\npredictions.", "my horizon is limited\nto this year.", "what will happen next...\nis yet to be determined.", "...", "it's tough having a\nbirthday on the same day\nas christmas."}
        end
        end
    if mrt_played then
        return {is, "master finding red crosses\nand you can have your\ncelebration.", "it's not a secret to\nanyone."}
        end
    if MRET then
        return {is, "meet the young man at the\nstage.", "the whole forest knows\nabout this."}
        end
    if post_snowflakes_beaver_talked then
        return {is, "meet the young man at the\nlake.", "the secret is in yellow\ntrees.", "there is only one road."}
        end
    if snowscene_played then
        return {is, "every road leads to a tree.", "take any road you want."}
        end
    if player.rock then
        return {is, "show this to the cafe's\nhost.", "it's a secret to everybody."}
        end
    if mget(91, 27) != 41 then
        return {is, "snow likes fog.", "secret is in water\ntreatments.", "show this to the river."}
        end
    return {is, "go right, right, the\nmountain ahead.", "secret is in the old rocks.", "take any road you want."}
end

speakers[ID_DEDIK] = function(e)
 local dial = {"no, i wear triangle hat not\nbecause i'm a wizard.", "it's just my birthday!"}
 if e.int == 1 then
     dial = {"i see... i see... you're\nwalking...", "walking through a dark\nforest...", "and you get lost!\noh, the horror!",
     "i can't watch, this is too\nmuch for me...", "if you reach this part,\nplease come here! and i\nwill try to enlighten your\npath."}
 elseif e.int > 1 then
    dial = hint()
 else
  say(e, dial, function()
      sfx(33)
      say(e, {"but, that doesn't mean that\ni can't see the future.", "after all, isn't it the\nmain purpose of a human\nbrain?"})
  end)
  return
 end
 say(e, dial)
end

function speak_by_e(e)
 local spf = speakers[e.id]
 if spf != nil then
  spf(e)
 end
end

-- collision check
function colch(x, y)
 local ul = mget(x/8,(y+4)/8)
 local ur = mget((x+7)/8,(y+4)/8)
 local dl = mget(x/8,(y+7)/8)
 local dr = mget((x+7)/8,(y+7)/8)
 ul = fget(ul, 7)
 ur = fget(ur, 7)
 dl = fget(dl, 7)
 dr = fget(dr, 7)

 return not (ul or ur or dl or dr)
end
