Route44_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, Route44SetUpPaletteSwap

	def_warp_events
	warp_event 56,  7, ICE_PATH_1F, 1
	warp_event 28,  8, HIDDEN_TREE_GROTTO, 1

	def_coord_events

	def_bg_events
	bg_event 53,  7, BGEVENT_JUMPTEXT, Route44Sign1Text
	bg_event  6, 10, BGEVENT_JUMPTEXT, Route44Sign2Text
	bg_event 33,  9, BGEVENT_ITEM + ELIXIR, EVENT_ROUTE_44_HIDDEN_ELIXIR
	bg_event 28,  7, BGEVENT_JUMPSTD, treegrotto, HIDDENGROTTO_ROUTE_44
	bg_event 29,  7, BGEVENT_JUMPSTD, treegrotto, HIDDENGROTTO_ROUTE_44

	def_object_events
	object_event 33,  8, SPRITE_VETERAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route44VeteranmScript, -1
	object_event 35,  3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerFisherWilton1, -1
	object_event 19, 13, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerFisherEdgar, -1
	object_event 10,  9, SPRITE_PSYCHIC, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPsychicPhil, -1
	object_event 43,  2, SPRITE_POKEMANIAC, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemaniacZach, -1
	object_event 51,  5, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerBird_keeperVance1, -1
	object_event 41, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerCooltrainermAllen, -1
	object_event 31, 14, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerCooltrainerfCybil, -1
	fruittree_event  9,  5, FRUITTREE_ROUTE_44, ASPEAR_BERRY, PAL_NPC_BROWN
	itemball_event 30,  8, MAX_REVIVE, 1, EVENT_ROUTE_44_MAX_REVIVE
	itemball_event 45,  4, ULTRA_BALL, 1, EVENT_ROUTE_44_ULTRA_BALL
	itemball_event 14,  9, MAX_REPEL, 1, EVENT_ROUTE_44_MAX_REPEL

	object_const_def
	const ROUTE44_VETERAN_M

Route44SetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 48, 63, 0, 255, PAL_BG_YELLOW, PAL_BG_YELLOW, SnowPalettes
	db -1 ; end

Route44VeteranmScript:
	checkevent EVENT_GOT_ROCKY_HELMET_FROM_ROUTE_44_LEADER
	iftrue_jumptextfaceplayer .AfterText2
	faceplayer
	checkevent EVENT_BEAT_VETERANM_BARKHORN
	iftruefwd .Beaten
	checkevent EVENT_BEAT_BIRD_KEEPER_VANCE
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_PSYCHIC_PHIL
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_FISHER_WILTON
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_FISHER_EDGAR
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_COOLTRAINERF_CYBIL
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEMANIAC_ZACH
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_COOLTRAINERM_ALLEN
	iffalse_jumptext .IntroText
	opentext
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE44_VETERAN_M
	loadtrainer VETERANM, BARKHORN
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_VETERANM_BARKHORN
.Beaten:
	opentext
	writetext .AfterText1
	promptbutton
	verbosegiveitem ROCKY_HELMET, iffalse_endtext
	setevent EVENT_GOT_ROCKY_HELMET_FROM_ROUTE_44_LEADER
	jumpthisopenedtext

.AfterText2:
	text "Du bist ein sehr"
	line "stiller Mensch."

	para "Hat dir das schon"
	line "mal jemand gesagt?"
	done

.IntroText:
	text "Meine #mon"
	line "tragen Beulen-"
	cont "helme."

	para "Willst du sie"
	line "herausfordern?"

	para "OK, dann musst"
	line "du zuerst jeden"

	para "Trainer auf dieser"
	line "Route besiegen."
	done

.QuestionText:
	text "Ich habe deine"
	line "Kämpfe gesehen."

	para "Deine #mon sind"
	line "richtig zäh."

	para "Bist du bereit?"
	done

.RefusedText:
	text "Du hast Team"
	line "Rocket besiegt und"
	cont "hast Angst vor"
	cont "mir?"

	para "Sehe ich so"
	line "furchterregend"
	cont "aus?"
	done

.SeenText:
	text "Ich zeige dir die"
	line "Kraft meiner"
	cont "Beulenhelme!"
	done

.BeatenText:
	text "Pah. Die Helme"
	line "haben nicht"
	cont "gereicht."
	done

.AfterText1:
	text "Du bist echt stark"
	line "für jemanden, der"
	cont "so jung ist."
	cont "Weiter so!"

	para "Nimm einen dieser"
	line "Beulenhelme."

	para "Du kannst ihn ge-"
	line "nauso gut ein-"
	cont "setzen wie ich."
	done

TrainerBird_keeperVance1:
	trainer BIRD_KEEPER, VANCE1, EVENT_BEAT_BIRD_KEEPER_VANCE, Bird_keeperVance1SeenText, Bird_keeperVance1BeatenText, 0, Bird_keeperVance1Script

Bird_keeperVance1Script:
	loadvar VAR_CALLERID, PHONE_BIRDKEEPER_VANCE
	opentext
	checkflag ENGINE_VANCE_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	checkcellnum PHONE_BIRDKEEPER_VANCE
	iftruefwd Route44NumberAcceptedM
	checkevent EVENT_VANCE_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	writetext BirdKeeperVanceLegendaryBirdsText
	promptbutton
	setevent EVENT_VANCE_ASKED_FOR_PHONE_NUMBER
	scall Route44AskNumber1M
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route44AskNumber2M
.AskForNumber:
	askforphonenumber PHONE_BIRDKEEPER_VANCE
	ifequalfwd $1, Route44PhoneFullM
	ifequalfwd $2, Route44NumberDeclinedM
	gettrainername BIRD_KEEPER, VANCE1, STRING_BUFFER_3
	scall Route44RegisteredNumberM
	sjumpfwd Route44NumberAcceptedM

.WantsBattle:
	scall Route44RematchM
	winlosstext Bird_keeperVance1BeatenText, 0
	readmem wVanceFightCount
	ifequalfwd 2, .Fight2
	ifequalfwd 1, .Fight1
	ifequalfwd 0, .LoadFight0
.Fight2:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .LoadFight2
.Fight1:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .LoadFight1
.LoadFight0:
	loadtrainer BIRD_KEEPER, VANCE1
	startbattle
	reloadmapafterbattle
	loadmem wVanceFightCount, 1
	clearflag ENGINE_VANCE_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer BIRD_KEEPER, VANCE2
	startbattle
	reloadmapafterbattle
	loadmem wVanceFightCount, 2
	clearflag ENGINE_VANCE_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer BIRD_KEEPER, VANCE3
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_VANCE_READY_FOR_REMATCH
	checkevent EVENT_VANCE_CARBOS
	iftruefwd .Carbos
	checkevent EVENT_GOT_CARBOS_FROM_VANCE
	iftruefwd .ReceivedCarbosBefore
	scall Route44RematchGiftM
	verbosegiveitem CARBOS, iffalsefwd VancePackFull
	setevent EVENT_GOT_CARBOS_FROM_VANCE
	sjumpfwd Route44NumberAcceptedM

.ReceivedCarbosBefore:
	end

.Carbos:
	opentext
	writetext BirdKeeperVance2BeatenText
	waitbutton
	verbosegiveitem CARBOS, iffalsefwd VancePackFull
	clearevent EVENT_VANCE_CARBOS
	setevent EVENT_GOT_CARBOS_FROM_VANCE
	sjumpfwd Route44NumberAcceptedM

Route44AskNumber1M:
	jumpstd asknumber1m

Route44AskNumber2M:
	jumpstd asknumber2m

Route44RegisteredNumberM:
	jumpstd registerednumberm

Route44NumberAcceptedM:
	jumpstd numberacceptedm

Route44NumberDeclinedM:
	jumpstd numberdeclinedm

Route44PhoneFullM:
	jumpstd phonefullm

Route44RematchM:
	jumpstd rematchm

Route44GiftM:
	jumpstd giftm

Route44PackFullM:
	jumpstd packfullm

VancePackFull:
	setevent EVENT_VANCE_CARBOS
	jumpstd packfullm
	end

Route44RematchGiftM:
	jumpstd rematchgiftm

GenericTrainerPsychicPhil:
	generictrainer PSYCHIC_T, PHIL, EVENT_BEAT_PSYCHIC_PHIL, PsychicPhilSeenText, PsychicPhilBeatenText

	text "Es ist wichtig,"
	line "von sich selbst"
	cont "überzeugt zu sein."
	done

TrainerFisherWilton1:
	trainer FISHER, WILTON1, EVENT_BEAT_FISHER_WILTON, FisherWilton1SeenText, FisherWilton1BeatenText, 0, FisherWilton1Script

FisherWilton1Script:
	loadvar VAR_CALLERID, PHONE_FISHER_WILTON
	opentext
	checkflag ENGINE_WILTON_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	checkflag ENGINE_WILTON_HAS_ITEM
	iftruefwd .HasItem
	checkcellnum PHONE_FISHER_WILTON
	iftrue Route44NumberAcceptedM
	checkevent EVENT_WILTON_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	checkunits
	iftruefwd .metric
	writetext FisherWiltonHugePoliwagText_Imperial
	sjumpfwd .ok
.metric
	writetext FisherWiltonHugePoliwagText_Metric
.ok
	promptbutton
	setevent EVENT_WILTON_ASKED_FOR_PHONE_NUMBER
	scall Route44AskNumber1M
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route44AskNumber2M
.AskForNumber:
	askforphonenumber PHONE_FISHER_WILTON
	ifequal $1, Route44PhoneFullM
	ifequal $2, Route44NumberDeclinedM
	gettrainername FISHER, WILTON1, STRING_BUFFER_3
	scall Route44RegisteredNumberM
	sjump Route44NumberAcceptedM

.WantsBattle:
	scall Route44RematchM
	winlosstext FisherWilton1BeatenText, 0
	readmem wWiltonFightCount
	ifequalfwd 2, .Fight2
	ifequalfwd 1, .Fight1
	ifequalfwd 0, .LoadFight0
.Fight2:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .LoadFight2
.Fight1:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .LoadFight1
.LoadFight0:
	loadtrainer FISHER, WILTON1
	startbattle
	reloadmapafterbattle
	loadmem wWiltonFightCount, 1
	clearflag ENGINE_WILTON_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer FISHER, WILTON2
	startbattle
	reloadmapafterbattle
	loadmem wWiltonFightCount, 2
	clearflag ENGINE_WILTON_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer FISHER, WILTON3
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_WILTON_READY_FOR_REMATCH
	end

.HasItem:
	scall Route44GiftM
	checkevent EVENT_WILTON_HAS_ULTRA_BALL
	iftruefwd .UltraBall
	checkevent EVENT_WILTON_HAS_GREAT_BALL
	iftruefwd .GreatBall
	checkevent EVENT_WILTON_HAS_POKE_BALL
	iftruefwd .PokeBall
.UltraBall:
	verbosegiveitem ULTRA_BALL, iffalsefwd .Route44PackFullM
	sjumpfwd .ItemReceived

.GreatBall:
	verbosegiveitem GREAT_BALL, iffalsefwd .Route44PackFullM
	sjumpfwd .ItemReceived

.PokeBall:
	verbosegiveitem POKE_BALL, iffalsefwd .Route44PackFullM
.ItemReceived:
	clearflag ENGINE_WILTON_HAS_ITEM
	sjump Route44NumberAcceptedM

.Route44PackFullM:
	sjump Route44PackFullM

GenericTrainerFisherEdgar:
	generictrainer FISHER, EDGAR, EVENT_BEAT_FISHER_EDGAR, FisherEdgarSeenText, FisherEdgarBeatenText

	text "Das sind 100 Siege"
	line "und 101 verlorene"
	cont "Kämpfe."

	para "Ich kämpfe jetzt"
	line "eine Weile lang"
	cont "nicht mehr."
	done

GenericTrainerCooltrainerfCybil:
	generictrainer COOLTRAINERF, CYBIL, EVENT_BEAT_COOLTRAINERF_CYBIL, CooltrainerfCybilSeenText, CooltrainerfCybilBeatenText

	text "Mit den Kämpfen"
	line "steigen unsere"
	cont "Erfahrungen und"
	cont "wir werden besser."

	para "Ich habe viele"
	line "Kämpfe ausge-"
	cont "tragen, um das zu"
	cont "werden, was ich"
	cont "heute bin - ein"
	cont "Profi."
	done

GenericTrainerPokemaniacZach:
	generictrainer POKEMANIAC, ZACH, EVENT_BEAT_POKEMANIAC_ZACH, PokemaniacZachSeenText, PokemaniacZachBeatenText

	text "Ein #mon,"
	line "dessen Färbung"

	para "sich von der"
	line "normalen unter-"
	cont "scheidet, ist"
	cont "wertvoller."

	para "Was? Willst du"
	line "behaupten, das sei"
	cont "nicht wahr?"
	done

GenericTrainerCooltrainermAllen:
	generictrainer COOLTRAINERM, ALLEN, EVENT_BEAT_COOLTRAINERM_ALLEN, CooltrainermAllenSeenText, CooltrainermAllenBeatenText

	text "Wow! Du hast ja"
	line "viele Orden!"

	para "Kein Wunder, dass"
	line "du so stark bist."

	para "Ich frage mich,"
	line "ob Jens, der"

	para "Arenaleiter von"
	line "Teak City, noch"
	cont "immer trainiert?"

	para "Er hat mich"
	line "wirklich fertig"
	cont "gemacht."
	done

FisherWilton1SeenText:
	text "Aah! Wegen dir"
	line "habe ich ein"
	cont "Quapsel verloren!"

	para "Was wirst du"
	line "deswegen unter-"
	cont "nehmen?"
	done

FisherWilton1BeatenText:
	text "Vergiss es"
	line "einfach."
	done

FisherWiltonHugePoliwagText_Imperial:
	text "Dieses Quapsel,"
	line "das geflohen ist…"
	cont "Das war riesig."

	para "Ich könnte"
	line "schwören, dass es"
	cont "5 Meter lang war!"
	done

FisherWiltonHugePoliwagText_Metric:
	text "Dieses Quapsel,"
	line "das geflohen ist…"
	cont "Das war riesig."

	para "Ich könnte"
	line "schwören, dass es"
	cont "5 Meter lang war!"
	done

FisherEdgarSeenText:
	text "Ich angle so"
	line "lange, bis ich"
	cont "nicht mehr kann."

	para "Und ich kämpfe"
	line "bis zum Umfallen."

	para "So gehe ich"
	line "auch mit meinen"
	cont "#mon um."
	done

FisherEdgarBeatenText:
	text "Hmm…"
	line "Das ist nicht"
	para "richtig."
	done

Bird_keeperVance1SeenText:
	text "Hast du schon von"
	line "dem legendären"
	cont "Vogel-#mon"
	cont "gehört?"
	done

Bird_keeperVance1BeatenText:
	text "Puh! Du bist nicht"
	line "von schlechten"
	cont "Eltern."
	done

BirdKeeperVanceLegendaryBirdsText:
	text "Arktos, Zapdos"
	line "und Lavados sind"

	para "die drei"
	line "legendären Vogel-"
	cont "#mon."

	para "Es gibt aber auch"
	line "andere legendäre"
	cont "Vogel-#mon."
	done

BirdKeeperVance2BeatenText:
	text "Warum kann ich"
	line "dich nicht"
	cont "besiegen?"

	para "Oh yeah, hier. Das"
	line "ist das Geschenk,"

	para "das ich dir das"
	line "letzte Mal nicht"
	cont "geben konnte."
	done

PsychicPhilSeenText:
	text "Ich gewinne"
	line "hundertprozentig!"
	done

PsychicPhilBeatenText:
	text "Aah… Das ist"
	line "eine schockierende"
	cont "Niederlage…"
	done

PokemaniacZachSeenText:
	text "Ich tue alles,"
	line "um seltene #mon"
	cont "in die Finger zu"
	cont "bekommen!"
	done

PokemaniacZachBeatenText:
	text "Ach, deine #mon"
	line "sind ja niedlich."
	done

CooltrainermAllenSeenText:
	text "Ich kann sehen,"
	line "dass du ein guter"
	cont "Trainer bist."

	para "Ich kenne mich gut"
	line "mit #mon aus"
	cont "und ich sehe, dass"
	cont "du das auch tust."
	done

CooltrainermAllenBeatenText:
	text "Puh! Das war ja"
	line "der totale"
	cont "Reinfall!"
	done

CooltrainerfCybilSeenText:
	text "Du siehst sehr"
	line "stark aus."

	para "Gute Trainer"
	line "suchen instinktiv"
	cont "nach starken"
	cont "Gegnern."
	done

CooltrainerfCybilBeatenText:
	text "Nein! So geht das"
	line "auf gar keinen"
	cont "Fall."
	done

Route44Sign1Text:
	text "Route 44"
	line "Eispfad voraus"
	done

Route44Sign2Text:
	text "Route 44"

	para "Mahagonia City -"
	line "Ebenholz City"
	done
