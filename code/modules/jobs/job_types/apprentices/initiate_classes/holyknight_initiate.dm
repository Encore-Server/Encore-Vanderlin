/datum/attribute_holder/sheet/job/initiate/holyknight_initiate
	raw_attribute_list = list(
		STAT_CONSTITUTION = 1,
		/datum/attribute/skill/combat/swords = 10,
		/datum/attribute/skill/combat/polearms = 10,
		/datum/attribute/skill/combat/axesmaces = 10,
		/datum/attribute/skill/combat/whipsflails = 10,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/crossbows = 10,
		/datum/attribute/skill/combat/wrestling = 20,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/knives = 10,
		/datum/attribute/skill/magic/holy = 20,
		/datum/attribute/skill/magic/arcane = 20,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 20,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/misc/reading = 10,
		/datum/attribute/skill/craft/weaponsmithing = 10,
		/datum/attribute/skill/craft/armorsmithing = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/visires
	raw_attribute_list = list(
		/datum/attribute/skill/labor/butchering = 10,
		/datum/attribute/skill/craft/cooking = 10,
		/datum/attribute/skill/misc/athletics = 10,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/craft/bombs = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/akan
	raw_attribute_list = list(
		/datum/attribute/skill/labor/mathematics = 10,
		/datum/attribute/skill/misc/reading = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/gani
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 10,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/valdala
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/craft/alchemy = 10,
		/datum/attribute/skill/craft/masonry = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/erdl
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/mordsol
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 20,
		/datum/attribute/skill/craft/cooking = 10,
		/datum/attribute/skill/misc/swimming = 10,
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/golerkanh
	raw_attribute_list = list(
		/datum/attribute/skill/craft/armorsmithing = 10,
		/datum/attribute/skill/craft/weaponsmithing = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/iliope
	raw_attribute_list = list(
		/datum/attribute/skill/misc/sneaking = 20,
		/datum/attribute/skill/misc/stealing = 20,
		/datum/attribute/skill/misc/lockpicking = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/pomette
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/mjallidhorn
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 20,
		/datum/attribute/skill/misc/swimming = 10
	)

/datum/job/advclass/initiate/holyknight_initiate
	title = "Templar Initiate"
	tutorial = "The stereotypical image of a Templar - a Paladin. \
	You aspire to become one clad in armour, with sword and shield aloft to protect the people. \
	Hold fast, child of the Aspects, for the enemies without are without end, and you must not see the world undone."
	outfit = /datum/outfit/initiate/holyknight_initiate
	category_tags = list(CTAG_INITIATE)

	attribute_sheet = /datum/attribute_holder/sheet/job/initiate/holyknight_initiate

	traits = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_VIRGIN,
	)
	mind_traits = list(TRAIT_KNOWBANDITS)

/datum/job/advclass/initiate/holyknight_initiate/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	switch(spawned.patron?.type)
		if(/datum/patron/divine/visires)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/visires)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAstrata.ogg'
		if(/datum/patron/divine/akan)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/akan)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatNoc.ogg'
			var/static/list/selectable_books = list(
				"Storm-Charged Tome (Lightning)" = /obj/item/spellbook/horrible/starter/lightning,
				"Thrice-Warded Tome (Arcane)" = /obj/item/spellbook/horrible/starter/arcane,
				"Windswept Tome (Air)" = /obj/item/spellbook/horrible/starter/air,
			)
			grant_selected_spellbooks(spawned, selectable_books, 1)
			form_points = 2
			technique_points = 2
			spells = list(
			/datum/action/cooldown/spell/undirected/touch/prestidigitation,
			)
		if(/datum/patron/divine/gani)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/gani)
			spawned.cmode_music = 'sound/music/cmode/church/CombatDendor.ogg'
		if(/datum/patron/divine/valdala)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/valdala)
			ADD_TRAIT(spawned, TRAIT_DEADNOSE, TRAIT_GENERIC)
			ADD_TRAIT(spawned, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatGravekeeper.ogg'
		if(/datum/patron/divine/erdl)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/erdl)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'
		if(/datum/patron/divine/pomette)
			ADD_TRAIT(spawned, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatEora.ogg'
		if(/datum/patron/divine/mordsol)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/mordsol)
			spawned.cmode_music = 'sound/music/cmode/church/CombatRavox.ogg'
		if(/datum/patron/divine/golerkanh)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/golerkanh)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatOutlander2.ogg'
		if(/datum/patron/divine/mjallidhorn)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/mjallidhorn)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAbyssor.ogg'
		if(/datum/patron/divine/iliope)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/initiate/holyknight_initiate/patron/iliope)
			spawned.cmode_music = 'sound/music/cmode/church/CombatXylix.ogg'

	var/static/list/selectable = list(
		"Silver Sword" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/scabbard/sword),
		"Silver Spear" = /obj/item/weapon/polearm/spear/silver,
		"Silver Axe" = /obj/item/weapon/axe/silver,
		"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
		"Silver Flail" = /obj/item/weapon/flail/silver,
	)
	var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "INITIATE")
	if(!choice)
		return
	switch(choice)
		if("Silver Sword")
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 20)
		if("Silver Spear")
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 20)
		if("Silver Axe")
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 20)
		if("Silver Warhammer")
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 20)
		if("Silver Flail")
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 20)

/datum/outfit/initiate/holyknight_initiate
	name = "Templar Initiate"
	neck = /obj/item/clothing/neck/chaincoif
	armor = /obj/item/clothing/armor/chainmail
	pants = /obj/item/clothing/pants/chainlegs/iron
	shoes = /obj/item/clothing/shoes/boots/leather
	gloves = /obj/item/clothing/gloves/leather

/datum/outfit/initiate/holyknight_initiate/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/visires)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/visires
			shirt = /obj/item/clothing/shirt/undershirt/colored/red
		if(/datum/patron/divine/akan)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/akan
			shirt = /obj/item/clothing/shirt/undershirt/colored/purple
		if(/datum/patron/divine/gani)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/gani
			shirt = /obj/item/clothing/shirt/undershirt/colored/green
		if(/datum/patron/divine/valdala)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/valdala
			shirt = /obj/item/clothing/shirt/undershirt/colored/blue
		if(/datum/patron/divine/erdl)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/erdl
			shirt = /obj/item/clothing/shirt/undershirt/colored/purple
		if(/datum/patron/divine/pomette)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/pomette
			shirt = /obj/item/clothing/shirt/undershirt/colored/green
		if(/datum/patron/divine/mordsol)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/mordsol
			shirt = /obj/item/clothing/shirt/undershirt/colored/blue
		if(/datum/patron/divine/golerkanh)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/golerkanh
			shirt = /obj/item/clothing/shirt/undershirt/colored/green
		if(/datum/patron/divine/mjallidhorn)
			armor = /obj/item/clothing/armor/brigandine/mjallidhorn
			shirt = /obj/item/clothing/shirt/undershirt/colored/blue
		if(/datum/patron/divine/iliope)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/iliope
			shirt = /obj/item/clothing/shirt/undershirt/colored/purple
