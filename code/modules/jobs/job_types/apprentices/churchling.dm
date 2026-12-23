/datum/attribute_holder/sheet/job/churchling
	raw_attribute_list = list(
		STATKEY_PER = 1,
		STAT_SPEED = 2,
		/datum/attribute/skill/misc/climbing = 40,
		/datum/attribute/skill/misc/sneaking = 40,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/magic/holy = 20,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/misc/reading = 10,
		/datum/attribute/skill/craft/crafting = 10,
		/datum/attribute/skill/craft/cooking = 10
	)

/datum/attribute_holder/sheet/job/churchling/patron/visires
	raw_attribute_list = list(
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/cooking = 10,
		/datum/attribute/skill/misc/athletics = 10,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/craft/bombs = 10
	)

/datum/attribute_holder/sheet/job/churchling/patron/pomette
	raw_attribute_list = list(
		/datum/attribute/skill/misc/music = 20,
		/datum/attribute/skill/craft/alchemy = 10,
		/datum/attribute/skill/labor/farming = 10
	)

/datum/attribute_holder/sheet/job/churchling/patron/akan
	raw_attribute_list = list(
		/datum/attribute/skill/labor/mathematics = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/churchling/patron/erdl
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/churchling/patron/gani
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/labor/taming = 20,
	)

/datum/attribute_holder/sheet/job/churchling/patron/mjallidhorn
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 10,
		/datum/attribute/skill/misc/swimming = 10
	)
	attribute_variance = list(
		/datum/attribute/skill/combat/swords = list(10, 20),
		/datum/attribute/skill/combat/whipsflails = list(10, 20),
		/datum/attribute/skill/combat/polearms = list(10, 20)
	)

/datum/attribute_holder/sheet/job/churchling/patron/mordsol
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 10,
		/datum/attribute/skill/misc/swimming = 10
	)
	attribute_variance = list(
		/datum/attribute/skill/combat/swords = list(10, 20),
		/datum/attribute/skill/combat/whipsflails = list(10, 20),
		/datum/attribute/skill/combat/axesmaces = list(10, 20)
	)

/datum/attribute_holder/sheet/job/churchling/patron/valdala
	raw_attribute_list = list(
		/datum/attribute/skill/craft/masonry = 10,
		/datum/attribute/skill/misc/sewing = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/churchling/patron/iliope
	raw_attribute_list = list(
		/datum/attribute/skill/misc/stealing = 20,
		/datum/attribute/skill/misc/lockpicking = 20,
		/datum/attribute/skill/misc/sneaking = 20,
		/datum/attribute/skill/misc/music = 10,
	)

/datum/attribute_holder/sheet/job/churchling/patron/golerkanh
	raw_attribute_list = list(
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/craft/masonry = 10,
		/datum/attribute/skill/craft/crafting = 20
	)

/datum/job/churchling
	title = JOB_CHURCHLING
	tutorial = "Brand new to the ranks of the Katholikos, you've \
	taken your first steps towards becoming a true Acolyte, rather than wield a sword as a Templar. \
	Look toward the Acolytes to guide your steps; for how to dedicate yourself to the Aspects, \
	how to tend to the needs of the faithful, and how to tend to the grounds of the cathedral."
	department_flag = APPRENTICES
	job_flags = (JOB_ANNOUNCE_ARRIVAL | JOB_SHOW_IN_CREDITS | JOB_EQUIP_RANK | JOB_NEW_PLAYER_JOINABLE)
	display_order = JDO_CHURCHLING
	factions = list(FACTION_TOWN, FACTION_CHURCH)
	total_positions = 99
	spawn_positions = 99
	bypass_lastclass = TRUE

	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD, AGE_IMMORTAL)
	allowed_races = RACES_LESS_DISCRIMINATED
	allowed_patrons = UNDIVIDED_TEMPLE_PATRONS

	outfit = /datum/outfit/churchling
	knows_the_town = TRUE
	known_by_the_town = TRUE
	can_have_apprentices = FALSE
	can_be_apprentice = TRUE
	cmode_music = 'sound/music/cmode/towner/CombatTowner.ogg'
	job_bitflag = BITFLAG_CHURCH
	exp_types_granted = list(EXP_TYPE_CHURCH, EXP_TYPE_CLERIC)

	attribute_sheet = /datum/attribute_holder/sheet/job/churchling

	languages = list(/datum/language/newunsundered)

/datum/job/churchling/after_spawn(mob/living/carbon/human/spawned, client/player_client)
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
		devotion.make_churchling()
		devotion.grant_to(spawned)

/datum/outfit/churchling
	name = JOB_CHURCHLING
	neck = /obj/item/clothing/neck/psycross/silver/divine
	pants = /obj/item/clothing/pants/tights/colored/black
	belt = /obj/item/storage/belt/leather/rope
	ring = /obj/item/scomstone/bad
	shoes = /obj/item/clothing/shoes/simpleshoes
	beltl = /obj/item/key/church

/datum/outfit/churchling/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()

	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/visires)
			neck = /obj/item/clothing/neck/psycross/silver/divine/visires
			armor = /obj/item/clothing/shirt/robe/colored/red
			shirt = /obj/item/clothing/shirt/undershirt/colored/red
		if(/datum/patron/divine/valdala)
			neck = /obj/item/clothing/neck/psycross/silver/divine/valdala
			armor = /obj/item/clothing/shirt/robe/colored/black
			shirt = /obj/item/clothing/shirt/undershirt/colored/blue
		if(/datum/patron/divine/pomette)
			neck = /obj/item/clothing/neck/psycross/silver/divine/pomette
			armor = /obj/item/clothing/shirt/robe/colored/linen
			shirt = /obj/item/clothing/shirt/undershirt/colored/green
		if(/datum/patron/divine/akan)
			neck = /obj/item/clothing/neck/psycross/silver/divine/akan
			armor = /obj/item/clothing/shirt/robe/colored/purple
			shirt = /obj/item/clothing/shirt/undershirt/colored/purple
		if(/datum/patron/divine/erdl)
			neck = /obj/item/clothing/neck/psycross/silver/divine/erdl
			armor = /obj/item/clothing/shirt/robe/colored/purple
			shirt = /obj/item/clothing/shirt/undershirt/colored/purple
		if(/datum/patron/divine/gani)
			neck = /obj/item/clothing/neck/psycross/silver/divine/gani
			armor = /obj/item/clothing/shirt/robe/colored/linen
			shirt = /obj/item/clothing/shirt/undershirt/colored/green
		if(/datum/patron/divine/mjallidhorn)
			neck = /obj/item/clothing/neck/psycross/silver/divine/mjallidhorn
			armor = /obj/item/clothing/shirt/robe/colored/black
			shirt = /obj/item/clothing/shirt/undershirt/colored/blue
		if(/datum/patron/divine/mordsol)
			neck = /obj/item/clothing/neck/psycross/silver/divine/mordsol
			armor = /obj/item/clothing/shirt/robe/colored/black
			shirt = /obj/item/clothing/shirt/undershirt/colored/blue
		if(/datum/patron/divine/iliope)
			neck = /obj/item/clothing/neck/psycross/silver/divine/iliope
			armor = /obj/item/clothing/shirt/robe/colored/purple
			shirt = /obj/item/clothing/shirt/undershirt/colored/purple
		if(/datum/patron/divine/golerkanh)
			neck = /obj/item/clothing/neck/psycross/silver/divine/golerkanh
			armor = /obj/item/clothing/shirt/robe/colored/linen
			shirt = /obj/item/clothing/shirt/undershirt/colored/green
