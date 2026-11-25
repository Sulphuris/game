function say(e, dial, aft, i, aft_penultimate)
 e.talks = true
 if e.snd != nil then
  sfx(rnd(e.snd), 3)
 else
  sfx(12)
 end
 local len = count(dial)
 local i = i or 1
 speecht = dial[i]
 speeche = e
 spfin = function()
  e.talks = false
  sfx(-1, 3)
 end
 spaft = function()
  if i == len then
   if aft != nil then
    aft()
   end
  else
   if i == len - 1 and aft_penultimate != nil then
    aft_penultimate()
   end
   say(e, dial, aft, i+1, aft_penultimate)
  end
 end
end

dialoguem1 = {
 "oh for god's sake, why do i\nhave to talk to the press\nseparately instead of doing\nmy actual job?",
 "i'll just assign someone\nto... talk to you.",
 "i'd tell them that...\ntell them some anecdotes\nevery day, so they'll go\nentertain you.",
}

anecdotes = {
 {
  "a moose is sitting on the\nrailroad tracks.",
  "another moose walks up and\nsays: move over!",
 },
 {
  "\"there is no fish!\"",
  "\"who's saying that?\"",
  "\"director of the skating\nring!\"",
 },
 {
  "a guy goes to a\npsychiatrist.",
  "\"doctor, help! i've got a\nproblem! everyone keeps\nignoring me!\"",
  "\"next.\""
 },
 {
  "\"what's hurting you?\"\n\"my head\"",
  "\"then why is there a\nbandage on your leg?\"\n\"it slipped down.\""
 },
 {
  "a skeleton walks into a\nbar, orders a drink and a\nmop."
 },
 {
  "\"was it you who built these\nroads?\"\n\"yes, why?\"",
  "\"beautiful...\"\n\"what, are they crap?\"",
 },
 {
  "\"belkin, do you speak\nအာ,ို\nဂတ်\n                         ?\"",
 }
}

anecdoterock = {
 "once i befriended a rock,\nbut it fell into the lake",
 "such a pity, i already\nbecome a...",
 "...",
 ".....",
 "nevermind.",
}

dialoguem2 = {
 "\"doctor, help, i keep\nseeing white flies\neverywhere!...\"",
 "what?",
 "no, i can't return now,\ni'm not prepared yet.",
 "i actually ended up in the\nelection by accident!",
 "i never wanted that kind of\nresponsibility!",
}
dialoguem3 = {
 "but, wait, don't think i'm\njust escaping my duty as a\nmayor.",
 "just if i had stayed, that\nwould demonstrate my\ncomplete ignorance.",
 "because i can't allow this\nforest to be operated\nwithout a plan!",
 "this is why i went here to\nthink through everything...\nwithout distractions.",
 "and when my plan will be\ncomplete, down to the\nsmallest detail,",
 "i will go back and... and\nactually implement it.",
 "but not earlier. i will not\nallow this forest to\ndevelop haphazardly and\njust go with the flow!"
}
dialoguem4 = {
 "and you are the exact kind\nof distraction i was trying\nto avoid!",
 "go away.",
 "tell them that the mayor is\nworking... err, wait,\nactually, tell them that\nthe mayor is sick!"
}
dialoguem5 = {
 "right, that's better.\nwait, they think i might be\nkidnapped?",
 "that's perfect, go tell\nthem that...",
 "sorry? they also think that\ni might be casting a spell\nto fix the weather?",
 "they still haven't figured\nit out?!",
 "and they think just because\nsomeone voted for someone\nthat gives them a magical\npower?!",
 "ok now i see why they even\nneeded a mayor in such a\nsmall community in a first\nplace...",
 "what? they also think i'm\ncolorblind???????????????\n?????",
 "they've gone completely\ncrazy there."
}


dialogueguide = {
 "use 'c' to interact with\nstuff in front of you.",
}
dialoguesled = {
 "your sled stopped in shock\nat the sight of a clearing\nwithout snow.",
}

-- govt

dialoguewolfs = {
 "attention, attention! the\ngovernment is temporarily\nclosed!",
 "the mayor has gone missing!"
}
dialoguewolfs2 = {
 "investigation is underway,\nall suspects detained.",
}
dialoguewolfs = {
 "now we're guarding the box\nof seedlings.",
 "no one shall pass."
}
dialoguewolfs_rock = {
 "a rock?",
 "stop everything.\nwe're blocking the\ngovernment with this one."
}
dialoguewolfs_postrock = {
 "absolutely all legal and,\nso to speak, constitutional\nnorms were observed.",
}

dialoguegovrock = {
 "the government has been\nblocked by the state\ncommittee for the state of\nemergency.",
}
-- cafe

dialoguerabbit = {
 "yes, we'll be celebrating\nchristmas soon.",
 "noticed something weird?",
 "exactly!!! who did i dye my\nhair for? just in time for\nwinter?",
}

dialoguerabbit2 = {
 "she said there wouldn't be\nany snow or cold weather",
 "i didn't think that would\nwork, and we both ended up\nbeing wrong and this\nsituation is even worse!",
}
dialoguerabbit3 = {
 "i like your jacket by the\nway.",
}


dialoguerabbit_rock = {
 "why on earth would you\nbring this huge heavy rock\ninto the cafe?",
 "oh, were you exercising?",
 "you'd better bring it to\nthe field of triangular\nrocks, i'm sure that'll\nmake them happier."
}

dialoguebeaver = {
 "i am immensely disturbed by\nthis anomaly.",
 "i headed to the mountain to\nstudy the weather, and\nfinding the right way took\na lot of my time,",
 "yet in the end, the path\nwas blocked.",
 "something is working\nagainst us. it's all a\nconspiracy."
}

dialoguebeaver_rock = {
 "there it is! the saboteur\nwho's been preventing me\nfrom reaching the mountain!",
 "you've apprehended it, well\ndone!"
}

dialoguebeaver_rock2 = {
 "just stop parading it\naround the entire cafe.",
 "would be unpleasant if it\nsuddenly jumped out and\nblocked the door here."
}

dialogueredcloak = {
 "we just elected a new mayor\nof the forest, but the\nwinning candidate has gone\nmissing.",
 "have you seen him? he looks\nexactly like me but the\ncolor is different."
}

dialogueredcloak2 = {
 "pretty sure he himself\ndidn't expect to win, but\nthat's no reason to\ndisappear, is it?"
}

dialogueredcloak_rock = {
 "where do you put it, you\nask?",
 "now, hold on there..."
}

dialoguehedgehog = {
 "i really should've gone\ninto hibernation by now,\nbut i'm just too curious\nhow this is gonna end."
}

dialoguehedgehog_postbeaver = {
 "wow, a conspiracy? you\nalready have incriminating\nmaterials on someone?"
}

dialoguehedgehog_postmaterials = {
 "damn, maybe i should start\ngathering some materials\ntoo, just in case..."
}

dialoguehedgehog_rock = {
 "you must be a real athlete\nto carry it for so long\nwithout breaks!",
 "respect!"
}

dialoguehost = {
 "cafe's host.",
 "they don't know anything,\neven what animal they are.\nso shrug is their only\naccurate depiction."
}
dialoguehost2 = {
 "they're also hosting a\nlibrary in an attempt to\nexpand their knowledge.",
 "it's right behind them,\nmixed in with the food."
}
dialoguehost_rock = {
 "cafe's host doesn't know\nwhat to do with this rock.",
 "but, seeing you offering it\nas an act of sincere\ngenerosity, they accept it."
}
dialoguesmartrock = {
 "the rock will now study\nliterature and cookery.",
}
dialogueverysmartrock = {
 "the rock studies hard.\ncafe's host is very proud of\nit.",
}

dialoguemenu = {
 "cafe's menu: tea, coffee*,\ndances, books."
}
dialoguemenu2 = {
 "* - coffee is prohibited by\nthe forest's government\nconvention",
 "but we know that the\nnew mayor will repeal it\nregardless, so we brought\ncoffee back preemptively.",
 "enjoy."
}

-- near the mountain

dialoguerocknest = {
 "rocks lie in peace here. if\nyou take them, they will\nneed a new reason to\nmeaningfully lie somewhere.",
 "you take one rock."
}

dialoguerockstopper = {
 "you have a strong feeling\nthat you will need this\nlast rock in whatever is\nahead."
}

-- triangle rocks field

dialoguerslot = {
 "seems like one more rock\ncould fit in there."
}

dialoguerslot_rock = {
 "this rock isn't triangular.\nbut it might grow into one.",
 "the field of triangular\nrocks accepts your rock\nunder it's care."
}

dialoguerslot_postrock = {
 "the not so triangular rock\nfound its new meaning in\nlife."
}

-- mountain cave
dialogueshroom = {
 "this mushroom is taking\nwater treatments."
}
dialogueshroom2 = {
 "water treatments are over."
}
dialoguewatertreatments = {
 "you turn off water\ntreatments."
}

-- squirrel

dialoguesquirrel = {
 "anyone wants super-rare\norange needles?",
 "cones, maybe?",
 "discount to the first\ncustomer!"
}

dialoguesquirrel2 = {
 "cheaper at night!"
}

dialoguesquirrel_rock = {
 "oh.\nsorry dear, we don't accept\nthis currency."
}

-- snowflakes scene

dgrabbit_sf1 = {
 "khem-khem...",
 "oh, thou, lunar raven...",
 "thy, eh...",
 "thy stars haven't been\nwatered for two months",
 "and, err... right...",
 "cover the sky with clouds,\nwater them, give us some\nsnow!",
 "oh, lunar raven...",
}

dgbeaver_sf2 = {
 "no, no, no, it doesn't work\nlike that.",
 "at least not without a\ntambourine."
}

dgrabbit_sf3 = {
 "where am suppose to get a\ntambourine here?"
}

dghedgehog_ft4 = {
 "ask santa!"
}

dgrabbit_sf5 = {
 "ha-h,-\nby that time i won't need\nit anymore!"
}

dgrabbit_sf6 = {
 "...wait what's going on."
}

dghedgehog_ft7 = {
 "ohhh it worked!??"
}

dgbeaver_sf8 = {
 "this defies logic..."
}

dgredcloak_sf9 = {
 "miracle!"
}

dgredcloak_psf = {
 "...and it's over."
}

dghedgehog_psf2 = {
 "welp."
}

dialoguerat = {
 "i was supposed to win the\nnext election.",
 "but rats aren't welcome\nanywhere."
}

dialoguerat2 = {
 "people seriously just voted\nfor the least meaningful\ncandidate because they\ndidn't like an idea of rat-",
 "being the only alternative.",
 "because how can a rat be\nin charge?",
 "well, they are evvviilll\nafter all",
 "and scccarrry, right?",
 "and it doesn't metter if\nthis rat is the only one\nwith higher education in\nthe entire forest.",
 "or, just any kind of\neducation whatsoever..."
}

dialoguerat3 = {
 "and how did this turn out?\nthey're still hoping for\nhim to return and fix\neverything.",
 "you think they forgot\nanother option? i still got\nthe second place. i know\nhow to fix things.",
 "and unlike him i am\nactually present.",
 "but they will unite around\nanyone to not let a rat be\nany kind of authority.",
 "even if that someone\ndoesn't exist."
}

dialoguerat4 = {
 "leave me gradma i'm in\nsadness."
}

dialogueredcloak_tree = {
 "there's something wrong\nwith this forest.",
 "it's all the previous\nforest mayor's fault.",
 "she did something about the\nclouds so they stopped\nappearing here..."
}

dialogueredcloak2_tree = {
 "well, we elected her this\nspring, and... err, since a\nnew election is held every\n6 months-",
 "we didn't think her\nattitude to winter would\naffect anything..."
}

dialoguerabbit_tree = {
 "we've been waiting for this\nsnow for literal weeks. and\nthis is all what we got?",
 "i hate myself for voting\nfor heron.",
 "did she actually think that\nsnow itself is the reason\nof the cold weather?",
 "what difference does it\nmake whether the forest is\nwhite if the winds are\ncolorblind?"
}

dialoguebeaver_tree = {
 "i told you it's all a\nconspiracy! first out mayor\ncurses the clouds,",
 "then we all push into one\ncandidate just to overthrow\nher,",
 "and right before winning he\ndisappears!",
 "how can that be a\ncoincidence?"
}

dialoguebeaver2_tree = {
 "how can we know that? he\nmight have been kidnapped!"
}

dialoguehedgehog_tree = {
 "c'mon, that nearly worked!\njust summon the raven\nagain!",
 "what?",
 "what's the problem?"
}

dialoguehedgehog_tree_postb = {
 "i'm sure he'll show up\neventually!",
 "maybe he's just... err,\njust busy casting a spell\nthat will cure the sky!"
}


dialoguem_r1 = {
 "so, about weather...",
 "clouds were avoiding this\nforest for some time now.",
}
dialoguerabbit_r2 = {
 "freaking two months with no\nrain or snow whatsoever,\nthat's-",
}

dialoguem_r3 = {
 "that's all because of\nyellow spruces brought from\nanother forest.",
 "they were used to turn a\nforest into a big scarecrow\nthat can only be seen from\nabove."
}
dialoguerabbit_r4 = {
 "what?",
}
dialoguem_r5 = {"when a cloud flies near the\nforest, first thing is sees\nis that scarecrow."}
dialoguem_r6 = {"so the ones, you know, responsible for weather, get scared and the cloud flies somewhere else."}
dialoguem_r7 = {"must be a very convincing\nscarecrow, given that every\nsingle cloud avoided it so\nfar..."}
dialogue_rabbit_r8 = {"holy cow are you serious?"}
dialogue_redcloak_r8 = {"so what should we do?.. if\nthe trees are the\nproblem?.. in a forest?"}
dialogue_wolf1_r9 = {"destroy them then."}
dialogue_rabbit_r10 = {"we can't just chop them\ndown!"}
dialogue_wolf2_r11 = {"keep them then."}
dialogue_squirrel_r12 = {
 "yes, i've already built a\nbusiness around those\nspruces!",
 "i mean... that's violence!"
}
dialoguem_r13 = {
 "...",
 "the trees aren't the\nproblem itself-",
 "it's the shape they're\narranged in."
}
dialoguerabbit_r14 = {
 "are you suggesting\ntransplanting half the\nforest?"
}
dialoguem_r15 = {
 "well, that isn't very\nrealistic.",
}
dialogueredcloak_r16 = {
 "maybe just... plant more\nyellow spruces?",
 "to make it, er, a different\nshape...",
 "the one that isn't scary.",
 "although we may spend more\ntime just gathering spruce\ncones than we will on the\nactual planting process..."
}
dialogue_hedgehog_r16 = {"oh yeah that's a great\nidea!"}
dialogue_squirrel_r17 = {
 "no it's not! what about my\nbusiness??",
 "it'll be destroyed if these\nspruces become less rare!"
}
dialogue_wolf1_r18 = {"there is no saving it now."}
dialogue_wolf2_r19 = {"not that it's particularly\nneeded."}
dialogue_mayor_r20 = {
 "we'll just be wasting our\ntime that way. unless-",
 "yes, actually",
 "squirrel",
 "i conduct public\nprocurement",
 "for all the yellow spruce\ncones you have left."
}
dialogue_squirrel_r21 = {
 "woooooooooooooooooooooooooo\nooooooooooooooooooooooooooo\nooooooooooooooooooooooooooo\nooooooooooooooooooooooooooo"
}
dialoguem_r22 = {
    "well, let's get to work."
}

dialogue_squirrel_postm = {
    "after discussing the deal\ni realized that seedlings\nare much faster and easier\nto sell-",
    "i mean to plant. faster and\neasier to plant."
}
dialogue_squirrel_postm2 = {
    "oh, and you can help, too!\njust take a seedling from\nthis box and ask the mayor\nwhere to plant it."
}

dialoguesquirrel_seedling = {
 "err, you should rather ask\nthe mayor where to plant\nthose.",
 "(i'm not the mayor).",
 "i think he is somewhere\nsouth of the stage."
}
dialoguestor = {
    "a box filled with yellow\nspruce seedlings.",
    "the backside says\n\"oranges\".",
    "you take one seedling."
}
dialoguestor_back = {
    "you looked thoughtfully at\nthe box, imbued with all\nits thoughts and concerns,\nexchanged opinions and-",
    "put the seedling back."
}

dialoguem_postm1 = {
    "we made a map of the places\nwhere yellow seedlings\nshould be planted to create\nan adequate pattern.",
    "but we realized that it was\ninconvenient, so we just,\nerr, marked the places with\nred 'x's on the ground.",
    "all of which just\nconveniently happen to be\nin a thicket to the left\nfrom hence.",
    "how very convenient\neverything is now."
}
dialoguem_postm2 = {
    "also i just noticed that my\ncomprehensive plan didn't\nmanage to include what do i\ndo with that swamp.",
    "well, that's irrelevant.\njust thinking aloud."
}
dialogue_redcloak_postm = {
    "please be careful, our\nbudget is limited.",
    "...well, it is now."
}
dialogue_redcloak_postm2 = {
    "the whole business thing\nseemingly wasn't prepared\nfor such a scale..."
}
dialoguemark = {
    "a mark indicating where a\nseedling should be planted."
}
dialoguerabbit_postm1 = {
    "phew, i'm tired, boss...",
    "i've already buried 30 of\nthem... phew..."
}
dialoguerabbit_postm2 = {
    "it's alright, it's alright.\nit'll finally snow soon...",
    "and i'll become\ninvisible...",
    "and i'll become\ninvisible!!!!!!!!"
}
dialoguerabbit_fin = {
    "phew, looks like we've made\nit in time...",
    "i wouldn't be able to do\nany more."
}
dialoguerabbit_fin2 = {
    "although thinking about it,\nwe did plant them, but they\nwon't have time to grow\nbefore christmas!",
    "so who was that all for?"
}

dialogueredcloak_fin = {
    "the snow might not manage\nto reach us before next\nyear, yet i feel so\nrelived now."
}

dialoguerabbit_fin_prc = {
    "yeah",
     "i can already picture\nmyself telling my\ngrandchildren:",
     "\"back in year 27, we didn't\nget any snow because the\nmayor of our forest planted\ntrees of a different color-",
     "arranged in the shape of a\nradiation hazard symbol,\nand the clouds were afraid\nof getting contaminated-",
     "with radiation.\"",
     --"damn the more i think about\nit the less sense it makes."
}

dialoguebeaver_fin = {
    "finally, no more anomalies.\nthe mayor returned, and no\none even tried to overthrow\nthe government."
}
dialoguebeaver_fin2 = {
    "maybe the next year has\nsome perspectives."
}
dialoguehedgehog_fin = {
    "well i don't know.",
    "we did all that to have\nsome snow for christmas",
    "and in the end the snow\njust won't have time to\nfall."
}
dialoguebeaver_fin3 = {
    "you cannot simply undo the\nconsequences of others'\nactions by taking new\nactions of your own...",
    "but we did our best.",
    "at least life is calmer\nnow, no conspiracies..."
}
dialoguehedgehog_fin2 = {
    "well i don't know about\nthat either",
    "after all...",
    "what if it's a fake mayor\nand it's all a conspiracy\nto overthrow the\ngovernment???"
}
dialoguebeaver_fin4 = {
--     "\|f.\|h_\|f.",
    "\027_\027",
}
dialoguehedgehog_fin3 = {
    "oh wait the totally real\nmayor is about to say\nsomething epic!"
}
