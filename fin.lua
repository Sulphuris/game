CTSU = false

function fin_setup()
	movenpc(BEAVER, 68, 42, false)
	movenpc(HEDGEHOG, 70, 43, false)
	movenpc(RED_CLOAK, 75, 42, true)
	movenpc(RABBIT, 73, 43, true)

	movenpc(MAYOR, 74, 39, true)
	MAYOR.flp = false
	movenpc(SQUIRREL, 76, 39, true)
	movenpc(WOLF1, 67, 38, true)
	movenpc(WOLF2, 68, 37, true)
	WOLF1.flp = false
	WOLF2.flp = false
end

function la_fin()
    gamestate = 4
    music(42)
    playing_now = 42
    say({snd = {63}}, {
        "and they were 4 minutes\nlate.",
        "after 10 more minutes, wolf\nclimbed up a christmas tree\nto adjust the top.",
        "he failed to account for\nhis own weight and got\ncatapulted into the\nneighbouring forest.",
        "he was found 2 hours\nlater.",
        "by then, he'd already\ngotten himself a job as a\nsecurity guard in a local\nsupermarket.",
        "...",
        "the snow started falling\nfour days after new year's.",
        "for the next two months, no\none saw rabbit - she\nblended in that well.",
        "when spring arrived, she\nstill refused to change her\ncoloring for another month",
        "so as to manage to brag to\neveryone, saying, \"i've\nbeen here this whole\ntime!\".",

        "...",
        "you may celebrate without\nsnow, without a christmas\ntree, and without other\ntraditional trappings",
        "but the christmas will\nhappen no matter what.",
        "what matters is that the\nhappy memories of it last\na long time. and certainly\nuntil the next celebration.",
        "the end."})
end

-- do_not_update_music = false

function last_dialogue()
    HEDGEHOG.flp = true
    say(BEAVER, dialoguebeaver_fin, function()
        say(WOLF1, {"..."}, function()
            say(BEAVER, dialoguebeaver_fin2, function()
                say(HEDGEHOG, dialoguehedgehog_fin, function()
                    say(BEAVER, dialoguebeaver_fin3, function()
                        say(HEDGEHOG, dialoguehedgehog_fin2, function()
                            MAYOR.flp = true
                            say(BEAVER, dialoguebeaver_fin4, function()
	                            music(-1, 5000)
-- 	                            do_not_update_music = true
                                say(HEDGEHOG, dialoguehedgehog_fin3, function()
                                    HEDGEHOG.flp = false
                                    say(MAYOR, {
                                        "khem-khem...",
                                        "so",
                                        "since, following an age-old\ntradition, we do everything\nat the very last minute,",
                                        "it just so happened\nthat the snow require more\ntime than that to cover\neverything.",
                                        "but christmas is not just\nabout the snow. it's about\nyou being ready for it.\nready for the next year.",
                                        "and it's also about...",
                                        "a christmas tree being\nready.\nwhich we did not prepare.",
                                        "since we still have a whole\n12 minutes to spare, in\norder to speed up our work\nand replenish our energy-",
                                        "for this final push, please\nlisten to the following\nanecdote, which i find\nquite amusing:",
                                        "so, a moose is sitting on\nthe railroad tracks..."}, la_fin)
                                end)
                            end)
                        end)
                    end)
                end)
            end)
        end)
    end)
end
