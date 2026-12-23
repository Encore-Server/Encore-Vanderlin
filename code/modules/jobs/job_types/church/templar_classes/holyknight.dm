/datum/attribute_holder/sheet/job/templar/holyknight
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_CONSTITUTION = 2,
		STAT_ENDURANCE = 2,
		STAT_SPEED = -1,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/polearms = 30,
		/datum/attribute/skill/combat/axesmaces = 30,
		/datum/attribute/skill/combat/whipsflails = 30,
		/datum/attribute/skill/combat/bows = 20,
		/datum/attribute/skill/combat/crossbows = 20,
		/datum/attribute/skill/combat/knives = 30,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/shields = 40,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/misc/reading = 20,
		/datum/attribute/skill/magic/holy = 30,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/magic/arcane = 30,
		/datum/attribute/skill/craft/alchemy = 10,
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/visires
	raw_attribute_list = list(
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/misc/athletics = 10,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/craft/bombs = 20
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/akan
	raw_attribute_list = list(
		/datum/attribute/skill/labor/mathematics = 20,
		/datum/attribute/skill/misc/reading = 20,
		/datum/attribute/skill/craft/alchemy = 20
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/gani
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/valdala
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/craft/alchemy = 20,
		/datum/attribute/skill/craft/masonry = 20
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/erdl
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/craft/alchemy = 20
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/mordsol
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 30,
		/datum/attribute/skill/craft/cooking = 20
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/golerkanh
	raw_attribute_list = list(
		/datum/attribute/skill/craft/armorsmithing = 10,
		/datum/attribute/skill/craft/weaponsmithing = 10
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/iliope
	raw_attribute_list = list(
		/datum/attribute/skill/misc/sneaking = 30,
		/datum/attribute/skill/misc/stealing = 30,
		/datum/attribute/skill/misc/lockpicking = 30,
		/datum/attribute/skill/craft/alchemy = 20
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/pomette
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/templar/holyknight/patron/mjallidhorn
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 20
	)

/datum/job/advclass/templar/holyknight
	title = "Templar"
	tutorial = "The classic picture that most imagine in their mind's eye when thinking of a Templar - a Paladin. \
	Clad in armour and with blade and shield aloft, you protect the faithful with both your strength of arm and strength of conviction. \
	Hold fast, child of the Aspects, for the enemies without are without end, and you must not see the world undone."
	outfit = /datum/outfit/templar/holyknight
	category_tags = list(CTAG_TEMPLAR)

	attribute_sheet = /datum/attribute_holder/sheet/job/templar/holyknight

	traits = list(
		TRAIT_HEAVYARMOR,
		TRAIT_MEDIUMARMOR,
		TRAIT_STEELHEARTED,
		TRAIT_VIRGIN,
	)
	mind_traits = list(TRAIT_KNOWBANDITS)

/datum/job/advclass/templar/holyknight/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	switch(spawned.patron?.type)
		if(/datum/patron/divine/visires)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/visires)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAstrata.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Flame's Hunger (Longsword)" = /obj/item/weapon/sword/long/exe/visires
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Flame's Hunger (Longsword)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
		if(/datum/patron/divine/akan)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/akan)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatNoc.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Moonlight Khopesh (Swords)" = list(/obj/item/weapon/sword/sabre/akan, /obj/item/weapon/sword/sabre/akan, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/sword/noble)
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Moonlight Khopesh (Swords)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)

			var/static/list/selectable_books = list(
				"Storm-Charged Tome (Lightning)" = /obj/item/spellbook/mid/starter/lightning,
				"Thrice-Warded Tome (Arcane)" = /obj/item/spellbook/mid/starter/arcane,
				"Windswept Tome (Air)" = /obj/item/spellbook/mid/starter/air,
			)

			grant_selected_spellbooks(spawned, selectable_books, 1)

			form_points = 3
			technique_points = 3

			spells = list(
			/datum/action/cooldown/spell/undirected/touch/prestidigitation,
			)

		if(/datum/patron/divine/gani)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/gani)
			spawned.cmode_music = 'sound/music/cmode/church/CombatDendor.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Summer Scythe (Polearm)" = /obj/item/weapon/polearm/halberd/bardiche/gani,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Summer Scythe (Polearm)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
		if(/datum/patron/divine/valdala)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/valdala)
			ADD_TRAIT(spawned, TRAIT_DEADNOSE, TRAIT_GENERIC)
			ADD_TRAIT(spawned, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatGravekeeper.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Swift Journey (Flail)" = /obj/item/weapon/flail/sflail/valdalaflail,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Swift Journey (Flail)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
		if(/datum/patron/divine/erdl)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/erdl)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Plaguebearer Sickles (Knives)" = list(/obj/item/weapon/knife/dagger/steel/erdlsickle, /obj/item/weapon/knife/dagger/steel/erdlsickle),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Plaguebearer Sickles (Knives)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/pomette)
			ADD_TRAIT(spawned, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatEora.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Heartstring (Rapier)" = /obj/item/weapon/sword/rapier/pomette,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Heartstring (Rapier)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
		if(/datum/patron/divine/mordsol)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/mordsol)
			spawned.cmode_music = 'sound/music/cmode/church/CombatRavox.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Duel Settler (Longsword)" = /obj/item/weapon/sword/long/mordsol,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Duel Settler (Longsword)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
		if(/datum/patron/divine/golerkanh)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/golerkanh)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatOutlander2.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Forgefiend (Warhammer)" = /obj/item/weapon/hammer/sledgehammer/war/golerkanh,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Forgefiend (Warhammer)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
		if(/datum/patron/divine/mjallidhorn)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/mjallidhorn)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAbyssor.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Depthseeker (Spear)" = /obj/item/weapon/polearm/spear/mjallidhorn,
				"Frostcleaver (Axe)" = /obj/item/weapon/axe/steel/mjallidhorn,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Depthseeker (Spear)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Frostcleaver (Axe)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
		if(/datum/patron/divine/iliope)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/holyknight/patron/iliope)
			spawned.cmode_music = 'sound/music/cmode/church/CombatXylix.ogg'
			var/static/list/selectable = list(
				"Holy See Longsword" = list(/obj/item/weapon/sword/long/holysee, /obj/item/weapon/scabbard/sword/noble),
				"Holy See Spear" = /obj/item/weapon/polearm/spear/holysee,
				"Silver Axe" = /obj/item/weapon/axe/silver,
				"Silver Warhammer" = /obj/item/weapon/mace/warhammer/silver,
				"Silver Flail" = /obj/item/weapon/flail/silver,
				"Cackle Lash (Whip)" = /obj/item/weapon/whip/iliope,
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Holy See Longsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Holy See Spear")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 10, 40)
				if("Silver Axe")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Warhammer")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 10, 40)
				if("Silver Flail")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
				if("Cackle Lash (Whip)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)

/datum/outfit/templar/holyknight
	name = JOB_TEMPLAR
	head = /obj/item/clothing/head/helmet/heavy/necked
	neck = /obj/item/clothing/neck/chaincoif
	cloak = /obj/item/clothing/cloak/tabard/crusader/tief
	shirt = /obj/item/clothing/armor/chainmail
	pants = /obj/item/clothing/pants/chainlegs
	shoes = /obj/item/clothing/shoes/boots/armor/light
	gloves = /obj/item/clothing/gloves/chain
	l_hand = /obj/item/weapon/shield/tower/metal

/datum/outfit/templar/holyknight/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/visires)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/visires
			head = /obj/item/clothing/head/helmet/heavy/necked/visires
			armor = /obj/item/clothing/armor/brigandine/katholikos/fire
		if(/datum/patron/divine/akan)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/akan
			head = /obj/item/clothing/head/helmet/heavy/necked/akan
			armor = /obj/item/clothing/armor/brigandine/katholikos/air
			backpack_contents += /obj/item/chalk
		if(/datum/patron/divine/gani)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/gani
			head = /obj/item/clothing/head/helmet/heavy/necked/ganihelm
			armor = /obj/item/clothing/armor/brigandine/katholikos/earth
		if(/datum/patron/divine/valdala)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/valdala
			head = /obj/item/clothing/head/helmet/heavy/necked/valdala
			armor = /obj/item/clothing/armor/brigandine/katholikos/frost
		if(/datum/patron/divine/erdl)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/erdl
			head = /obj/item/clothing/head/helmet/heavy/necked/erdlhelm
			armor = /obj/item/clothing/armor/brigandine/katholikos/air
			backpack_contents += /obj/item/reagent_containers/glass/bottle/poison
		if(/datum/patron/divine/pomette)
			head = /obj/item/clothing/head/helmet/sallet/pomettic
			wrists = /obj/item/clothing/neck/psycross/silver/divine/pomette
			armor = /obj/item/clothing/armor/brigandine/katholikos/earth
		if(/datum/patron/divine/mordsol)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/mordsol
			head = /obj/item/clothing/head/helmet/heavy/necked/mordsol
			armor = /obj/item/clothing/armor/brigandine/katholikos/frost
		if(/datum/patron/divine/golerkanh)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/golerkanh
			head = /obj/item/clothing/head/helmet/heavy/necked/golerkanhhelm
			armor = /obj/item/clothing/armor/brigandine/katholikos/earth
		if(/datum/patron/divine/mjallidhorn)
			head = /obj/item/clothing/head/helmet/heavy/necked/mjallidhorn
			armor = /obj/item/clothing/armor/brigandine/mjallidhorn
			wrists = /obj/item/clothing/neck/psycross/silver/divine/mjallidhorn
		if(/datum/patron/divine/iliope)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/iliope
			head = /obj/item/clothing/head/helmet/heavy/necked/iliope
			armor = /obj/item/clothing/armor/brigandine/katholikos/air
