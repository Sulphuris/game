function say(e, dial, aft, i)
 e.talks = true
 local len = count(dial)
 local i = i or 1
 speecht = dial[i]
 spfin = function()
  e.talks = false
 end
 spaft = function()
  if i == len then
   if aft != nil then
    aft()
   end
  else
   say(e, dial, aft, i+1)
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
  "there is no fish!",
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
 }
}

anecdoterock = {
 "once i befriended a rock,\nbut it fell into the lake",
 "such a pity, i already\nbecome a...",
 "...",
 ".....",
 "nevermind.",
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
 "now, hold on there,\ncitizen!"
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
 "the rock studies hard. cafe's host is very proud of it.",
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
 "but they will unite around\nanyone to not let a rat be\nany kind of authority."
}

dialoguerat4 = {
 "leave me gradma i'm in\nsadness."
}

dialogueredcloak_tree = {
 "there's something wrong\nwith this forest.",
 "it's all the previous\nforest mayor's fault.",
 "she did something about the\nclouds so they stopped\nappearing here."
}

dialogueredcloak2_tree = {
 "well, we elected her this\nspring, and, er, since a\nnew election is held every\n6 months-",
 "we didn't think her\nattitude to winter would\naffect anything..."
}

dialoguerabbit_tree = {
 "i hate myself for voting\nfor heron.",
 "did she actually think that\nsnow itself is the reason\nof the cold weather?"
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

