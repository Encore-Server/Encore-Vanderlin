/datum/job/initiate
	title = JOB_INITIATE
	tutorial = "You've always had greater aspirations than the simple life of a peasant. \n\
	Perhaps you witnessed some horror perpetrated by a heretic or monster, perhaps you come from particularly faithful origins, perhaps you feel you must atone for a sin. \n\
	Whatever the case, the Bishop took notice of your potential, and recruited you into the Katholikos' service as a Templar Initiate. \
	\n\n\
	Learn from the Templars and train hard, and someday you will be inducted into the Katholikon as a Templar yourself; a true warrior for the faithful, for the Aspects, and for the Goblet."
	department_flag = APPRENTICES
	job_flags = (JOB_ANNOUNCE_ARRIVAL | JOB_SHOW_IN_CREDITS | JOB_EQUIP_RANK | JOB_NEW_PLAYER_JOINABLE)
	factions = list(FACTION_TOWN, FACTION_CHURCH)
	total_positions = 99
	spawn_positions = 99
	display_order = JDO_INITIATE
	give_bank_account = TRUE
	knows_the_town = TRUE
	known_by_the_town = TRUE
	bypass_lastclass = TRUE
	selection_color = "#304529"
	advclass_cat_rolls = list(CTAG_INITIATE = 20)
	can_have_apprentices = FALSE
	can_be_apprentice = TRUE

	job_bitflag = BITFLAG_CHURCH
	mind_traits = list(TRAIT_KNOWBANDITS)
	exp_types_granted = list(EXP_TYPE_CHURCH, EXP_TYPE_COMBAT, EXP_TYPE_CLERIC)
	languages = list(/datum/language/newunsundered)

	allowed_races = RACES_LESS_DISCRIMINATED
	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD, AGE_IMMORTAL)

	outfit = /datum/outfit/initiate

/datum/outfit/initiate
	name = JOB_INITIATE
	belt = /obj/item/storage/belt/leather/black
	ring = /obj/item/scomstone/bad
	backl = /obj/item/storage/backpack/satchel/otavan
	backpack_contents = list(/obj/item/key/church = 1, /obj/item/storage/belt/pouch/coins/poor = 1)

/datum/outfit/initiate/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/visires)
			cloak = /obj/item/clothing/cloak/stabard/templar/visires
		if(/datum/patron/divine/akan)
			cloak = /obj/item/clothing/cloak/stabard/templar/akan
			backpack_contents += /obj/item/chalk
		if(/datum/patron/divine/gani)
			cloak = /obj/item/clothing/cloak/stabard/templar/gani
		if(/datum/patron/divine/valdala)
			cloak = /obj/item/clothing/cloak/stabard/templar/valdala
		if(/datum/patron/divine/erdl)
			cloak = /obj/item/clothing/cloak/stabard/templar/erdl
			backpack_contents += /obj/item/reagent_containers/glass/bottle/poison
		if(/datum/patron/divine/pomette)
			cloak = /obj/item/clothing/cloak/stabard/templar/pomette
		if(/datum/patron/divine/mordsol)
			cloak = /obj/item/clothing/cloak/stabard/templar/mordsol
		if(/datum/patron/divine/golerkanh)
			cloak = /obj/item/clothing/cloak/stabard/templar/golerkanh
		if(/datum/patron/divine/mjallidhorn)
			cloak = /obj/item/clothing/cloak/stabard/templar/mjallidhorn
		if(/datum/patron/divine/iliope)
			cloak = /obj/item/clothing/cloak/stabard/templar/iliope

/datum/job/advclass/initiate/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	var/holder = spawned.patron?.devotion_holder
	if(holder)
		var/datum/devotion/devotion = new holder()
		devotion.make_churchling()
		devotion.grant_to(spawned)

/datum/job/advclass/initiate
	exp_types_granted = list(EXP_TYPE_CHURCH, EXP_TYPE_COMBAT, EXP_TYPE_CLERIC)
	factions = list(FACTION_TOWN, FACTION_CHURCH)
