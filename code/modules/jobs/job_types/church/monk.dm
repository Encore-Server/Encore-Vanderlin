/datum/attribute_holder/sheet/job/acolyte
	raw_attribute_list = list(
		STAT_INTELLIGENCE = 1,
		STAT_ENDURANCE = 2,
		STAT_PERCEPTION = -1,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/misc/medicine = 30,
		/datum/attribute/skill/craft/alchemy = 30,
		/datum/attribute/skill/combat/polearms = 20,
		/datum/attribute/skill/combat/unarmed = 10,
		/datum/attribute/skill/combat/wrestling = 10,
		/datum/attribute/skill/combat/axesmaces = 10,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/misc/reading = 30,
		/datum/attribute/skill/magic/holy = 30,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/magic/arcane = 30,
	)

/datum/attribute_holder/sheet/job/acolyte/old
	raw_attribute_list = list(
		STAT_INTELLIGENCE = 1,
		STAT_ENDURANCE = 2,
		STAT_PERCEPTION = -1,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/misc/medicine = 30,
		/datum/attribute/skill/craft/alchemy = 30,
		/datum/attribute/skill/combat/polearms = 20,
		/datum/attribute/skill/combat/unarmed = 10,
		/datum/attribute/skill/combat/wrestling = 10,
		/datum/attribute/skill/combat/axesmaces = 10,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/misc/reading = 30,
		/datum/attribute/skill/magic/holy = 40,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/magic/arcane = 40,
	)

/datum/attribute_holder/sheet/job/acolyte/patron/visires
	raw_attribute_list = list(
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/cooking = 10,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/misc/climbing = 20,
		/datum/attribute/skill/craft/bombs = 30
	)

/datum/attribute_holder/sheet/job/acolyte/patron/pomette
	raw_attribute_list = list(
		/datum/attribute/skill/misc/music = 20,
		/datum/attribute/skill/craft/alchemy = 10,
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/craft/cooking = 20
	)

/datum/attribute_holder/sheet/job/acolyte/patron/akan
	raw_attribute_list = list(
		/datum/attribute/skill/labor/mathematics = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/acolyte/patron/erdl
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/acolyte/patron/gani
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/labor/taming = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/acolyte/patron/mjallidhorn
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 20,
		/datum/attribute/skill/misc/swimming = 20
	)

/datum/attribute_holder/sheet/job/acolyte/patron/mordsol
	raw_attribute_list = list(
		/datum/attribute/skill/combat/polearms = 10
	)
	attribute_variance = list(
		/datum/attribute/skill/combat/swords = list(10, 20),
		/datum/attribute/skill/combat/whipsflails = list(10, 20),
		/datum/attribute/skill/combat/axesmaces = list(0, 10)
	)

/datum/attribute_holder/sheet/job/acolyte/patron/iliope
	raw_attribute_list = list(
		/datum/attribute/skill/misc/stealing = 40,
		/datum/attribute/skill/misc/lockpicking = 40,
		/datum/attribute/skill/misc/sneaking = 40,
		/datum/attribute/skill/misc/music = 30,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/acolyte/patron/golerkanh
	raw_attribute_list = list(
		/datum/attribute/skill/craft/blacksmithing = 20,
		/datum/attribute/skill/craft/smelting = 20,
		/datum/attribute/skill/craft/armorsmithing = 20,
		/datum/attribute/skill/craft/weaponsmithing = 20,
		/datum/attribute/skill/craft/engineering = 10,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/craft/masonry = 10,
		/datum/attribute/skill/craft/crafting = 10
	)

/datum/job/monk
	title = JOB_ACOLYTE
	alt_titles = list("Cleric", "Deacon", "Shaman", "Ustad", "Kannushi", "Bhikkhu")
	unique_alt_honororary = TRUE
	alt_honorary = list("Brother")
	alt_honorary_female = list("Sister")
	tutorial = "A true member of the Katholikos in good standing, \
	you are an Acolyte - one of the spiritual shepherds of the Goblet, \
	tending to the needs of the faithful wherever you may so reside. \
	Your connection to the Aspects is powerful, and you wield the most potent of \
	your patron's miracles. Tend to the faithful, tend to the cathedral, \
	and do as your Bishop asks of you."
	department_flag = CHURCHMEN
	job_flags = (JOB_ANNOUNCE_ARRIVAL | JOB_SHOW_IN_CREDITS | JOB_EQUIP_RANK | JOB_NEW_PLAYER_JOINABLE)
	display_order = JDO_MONK
	factions = list(FACTION_TOWN, FACTION_CHURCH)
	total_positions = 99
	spawn_positions = 99
	bypass_lastclass = TRUE

	allowed_races = RACES_LESS_DISCRIMINATED
	allowed_patrons = list(
		/datum/patron/divine/centrist,
		/datum/patron/divine/visires,
		/datum/patron/divine/akan,
		/datum/patron/divine/iliope,
		/datum/patron/divine/erdl,
		/datum/patron/divine/gani,
		/datum/patron/divine/golerkanh,
		/datum/patron/divine/pomette,
		/datum/patron/divine/mjallidhorn,
		/datum/patron/divine/mordsol,
		)//Valdala isn't on this list because Gravetenders are her Acolytes.

	outfit = /datum/outfit/monk
	give_bank_account = TRUE
	knows_the_town = TRUE
	known_by_the_town = TRUE
	job_bitflag = BITFLAG_CHURCH

	exp_types_granted = list(EXP_TYPE_CHURCH, EXP_TYPE_CLERIC)

	attribute_sheet = /datum/attribute_holder/sheet/job/acolyte
	attribute_sheet_old = /datum/attribute_holder/sheet/job/acolyte/old

	languages = list(/datum/language/newunsundered)
	traits = list(TRAIT_VIRGIN)

/datum/job/monk/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	switch(spawned.patron?.type)
		if(/datum/patron/divine/visires)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/visires)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'
		if(/datum/patron/divine/pomette)
			ADD_TRAIT(spawned, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			ADD_TRAIT(spawned, TRAIT_EMPATH, TRAIT_GENERIC)
			REMOVE_TRAIT(spawned, TRAIT_VIRGIN, JOB_TRAIT)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/pomette)
			spawned.cmode_music = 'sound/music/cmode/church/CombatEora.ogg'
		if(/datum/patron/divine/akan)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/akan)
			var/language = pickweight(list("Dwarvish" = 1, "Elvish" = 1, "Hellspeak" = 1, "Qadirid" = 1, "Orcish" = 1,))
			switch(language)
				if("Dwarvish")
					spawned.grant_language(/datum/language/dwarvish)
					to_chat(spawned,span_info("\
					I learned the tongue of the mountain dwellers.")
					)
				if("Elvish")
					spawned.grant_language(/datum/language/elvish)
					to_chat(spawned,span_info("\
					I learned the tongue of the primordial species.")
					)
				if("Hellspeak")
					spawned.grant_language(/datum/language/hellspeak)
					to_chat(spawned,span_info("\
					I learned the tongue of the hellspawn.")
					)
				if("Qadirid")
					spawned.grant_language(/datum/language/qadirid)
					to_chat(spawned,span_info("\
					I learned the tongue of the Sultanate.")
					)
				if("Orcish")
					spawned.grant_language(/datum/language/orcish)
					to_chat(spawned,span_info("\
					I learned the tongue of the savages in my time.")
					)
			spawned.cmode_music = 'sound/music/cmode/church/CombatNoc.ogg'
		if(/datum/patron/divine/erdl)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/erdl)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'
		if(/datum/patron/divine/gani)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/gani)
			ADD_TRAIT(spawned, TRAIT_SEEDKNOW, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatDendor.ogg'
		if(/datum/patron/divine/mjallidhorn)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/mjallidhorn)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAbyssor.ogg'
		if(/datum/patron/divine/mordsol)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/mordsol)
			spawned.cmode_music = 'sound/music/cmode/church/CombatRavox.ogg'
		if(/datum/patron/divine/iliope)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/iliope)
			spawned.cmode_music = 'sound/music/cmode/church/CombatXylix.ogg'
		if(/datum/patron/divine/golerkanh)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/acolyte/patron/golerkanh)
			ADD_TRAIT(spawned, TRAIT_GOLERKANHFIRE, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'

	var/holder = spawned.patron?.devotion_holder
	if(holder)
		var/datum/devotion/devotion = new holder()
		devotion.make_acolyte()
		devotion.grant_to(spawned)

/datum/job/monk/on_roundstart(mob/living/spawned, client/player_client)
	. = ..()

	switch(spawned.patron?.type)
		if(/datum/patron/divine/akan)
			var/static/list/selectable_books = list(
				"Storm-Charged Tome (Lightning)" = /obj/item/spellbook/apprentice/starter/lightning,
				"Thrice-Warded Tome (Arcane)" = /obj/item/spellbook/apprentice/starter/arcane,
				"Windswept Tome (Air)" = /obj/item/spellbook/apprentice/starter/air,
			)

			grant_selected_spellbooks(spawned, selectable_books, 2)

			form_points = 4
			technique_points = 4

			spells = list(
			/datum/action/cooldown/spell/undirected/touch/prestidigitation,
			)

/datum/outfit/monk
	name = JOB_ACOLYTE
	belt = /obj/item/storage/belt/leather/rope
	beltr = /obj/item/storage/belt/pouch/coins/poor
	beltl = /obj/item/key/church
	backl = /obj/item/weapon/polearm/woodstaff/quarterstaff
	backr = /obj/item/storage/backpack/satchel
	backpack_contents = list(
		/obj/item/needle = 1,
		/obj/item/weapon/knife/dagger/steel/holysee = 1,
		/obj/item/weapon/scabbard/knife/noble = 1
	)

/datum/outfit/monk/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/visires)
			head = /obj/item/clothing/head/roguehood/visires
			neck = /obj/item/clothing/neck/psycross/silver/divine/visires
			wrists = /obj/item/clothing/wrists/wrappings
			shoes = /obj/item/clothing/shoes/sandals
			armor = /obj/item/clothing/shirt/robe/visires
		if(/datum/patron/divine/pomette)
			mask = /obj/item/clothing/face/operavisage
			neck = /obj/item/clothing/neck/psycross/silver/divine/pomette
			shoes = /obj/item/clothing/shoes/sandals
			armor = /obj/item/clothing/shirt/robe/pomette
		if(/datum/patron/divine/akan)
			head = /obj/item/clothing/head/roguehood/nochood
			neck = /obj/item/clothing/neck/psycross/silver/divine/akan
			wrists = /obj/item/clothing/wrists/nocwrappings
			shoes = /obj/item/clothing/shoes/sandals
			armor = /obj/item/clothing/shirt/robe/akan
			backpack_contents += /obj/item/chalk
		if(/datum/patron/divine/erdl)
			head = /obj/item/clothing/head/padded/erdl
			neck = /obj/item/clothing/neck/psycross/silver/divine/erdl
			shoes = /obj/item/clothing/shoes/sandals
			armor = /obj/item/clothing/shirt/robe/erdl
			backpack_contents += /obj/item/needle/blessed
		if(/datum/patron/divine/gani)
			head = /obj/item/clothing/head/padded/briarthorns
			neck = /obj/item/clothing/neck/psycross/silver/divine/gani
			shoes = /obj/item/clothing/shoes/sandals
			armor = /obj/item/clothing/shirt/robe/gani
		if(/datum/patron/divine/mjallidhorn)
			head = /obj/item/clothing/head/padded/mjallidhorn
			neck = /obj/item/clothing/neck/psycross/silver/divine/mjallidhorn
			shoes = /obj/item/clothing/shoes/boots/darkboots
			armor = /obj/item/clothing/shirt/robe/mjallidhorn
		if(/datum/patron/divine/mordsol)
			head = /obj/item/clothing/head/helmet/leather/headscarf
			neck = /obj/item/clothing/neck/psycross/silver/divine/mordsol
			shoes = /obj/item/clothing/shoes/boots
			shirt = /obj/item/clothing/armor/gambeson/light
			armor = /obj/item/clothing/armor/leather
			cloak = /obj/item/clothing/cloak/stabard/templar/mordsol
		if(/datum/patron/divine/iliope)
			head = /obj/item/clothing/head/roguehood/colored/random
			neck = /obj/item/clothing/neck/psycross/silver/divine/iliope
			shoes = /obj/item/clothing/shoes/boots
			armor = /obj/item/clothing/shirt/robe/colored/purple
		if(/datum/patron/divine/golerkanh)
			head = /obj/item/clothing/head/headband/colored/red
			neck = /obj/item/clothing/neck/psycross/silver/divine/golerkanh
			shoes = /obj/item/clothing/shoes/boots
			armor = /obj/item/clothing/shirt/robe/colored/red
			backl = /obj/item/weapon/polearm/woodstaff/quarterstaff
			backpack_contents += /obj/item/weapon/hammer/iron
		else
			head = /obj/item/clothing/head/roguehood/colored/random
			neck = /obj/item/clothing/neck/psycross/silver
			shoes = /obj/item/clothing/shoes/boots/darkboots
			armor = /obj/item/clothing/shirt/robe/colored/plain
