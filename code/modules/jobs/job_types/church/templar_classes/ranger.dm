/datum/attribute_holder/sheet/job/templar/ranger
	raw_attribute_list = list(
		STAT_PERCEPTION = 2,
		STAT_INTELLIGENCE = 2,
		STAT_ENDURANCE = 2,
		STAT_CONSTITUTION = -1,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/knives = 30,
		/datum/attribute/skill/combat/whipsflails = 30,
		/datum/attribute/skill/combat/bows = 30,
		/datum/attribute/skill/combat/crossbows = 30,
		/datum/attribute/skill/combat/wrestling = 20,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/craft/tanning = 20,
		/datum/attribute/skill/craft/traps = 20,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/misc/climbing = 30,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/misc/reading = 20,
		/datum/attribute/skill/magic/holy = 30,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/misc/sneaking = 30,
		/datum/attribute/skill/magic/arcane = 30,
		/datum/attribute/skill/craft/alchemy = 10,
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/visires
	raw_attribute_list = list(
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/misc/athletics = 10,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/craft/bombs = 20
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/akan
	raw_attribute_list = list(
		/datum/attribute/skill/labor/mathematics = 20,
		/datum/attribute/skill/misc/reading = 20,
		/datum/attribute/skill/craft/alchemy = 20
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/gani
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/valdala
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/craft/alchemy = 20,
		/datum/attribute/skill/craft/masonry = 20
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/erdl
	raw_attribute_list = list(
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/craft/alchemy = 20
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/mordsol
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 30,
		/datum/attribute/skill/craft/cooking = 20
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/golerkanh
	raw_attribute_list = list(
		/datum/attribute/skill/craft/armorsmithing = 10,
		/datum/attribute/skill/craft/weaponsmithing = 10
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/iliope
	raw_attribute_list = list(
		/datum/attribute/skill/misc/sneaking = 30,
		/datum/attribute/skill/misc/stealing = 30,
		/datum/attribute/skill/misc/lockpicking = 30,
		/datum/attribute/skill/craft/alchemy = 20
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/pomette
	raw_attribute_list = list(
		/datum/attribute/skill/labor/farming = 20,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/craft/alchemy = 10
	)

/datum/attribute_holder/sheet/job/templar/ranger/patron/mjallidhorn
	raw_attribute_list = list(
		/datum/attribute/skill/labor/fishing = 20
	)

/datum/job/advclass/templar/ranger
	title = "Ranger-Zealot"
	tutorial = "You are a scout, skirmisher, or marksman of the Katholikos; trained in light or ranged equipment and warfare. \
	What you lack in armour and heavy weapons training, you make up for with guile and delivering your Aspect's will from afar, \
	your faith guiding your shots true."
	outfit = /datum/outfit/templar/ranger
	category_tags = list(CTAG_TEMPLAR)

	attribute_sheet = /datum/attribute_holder/sheet/job/templar/ranger

	traits = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_STEELHEARTED,
		TRAIT_VIRGIN,
	)
	mind_traits = list(TRAIT_KNOWBANDITS)

/datum/job/advclass/templar/ranger/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	switch(spawned.patron?.type)
		if(/datum/patron/divine/visires)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/visires)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAstrata.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/akan)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/akan)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatNoc.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)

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
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/gani)
			spawned.cmode_music = 'sound/music/cmode/church/CombatDendor.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/valdala)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/valdala)
			ADD_TRAIT(spawned, TRAIT_DEADNOSE, TRAIT_GENERIC)
			ADD_TRAIT(spawned, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatGravekeeper.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/erdl)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/erdl)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Plaguebearer Sickle (Knife)" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/erdlsickle, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Plaguebearer Sickle (Knife)" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/erdlsickle, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Plaguebearer Sickle (Knife)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Plaguebearer Sickle (Knife)")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/pomette)
			ADD_TRAIT(spawned, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatEora.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/mordsol)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/mordsol)
			spawned.cmode_music = 'sound/music/cmode/church/CombatRavox.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/golerkanh)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/golerkanh)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatOutlander2.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/mjallidhorn)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/mjallidhorn)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAbyssor.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
		if(/datum/patron/divine/iliope)
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/templar/ranger/patron/iliope)
			spawned.cmode_music = 'sound/music/cmode/church/CombatXylix.ogg'
			var/static/list/selectable = list(
				"Longbow & Shortsword" = list(/obj/item/gun/ballistic/bow/long, /obj/item/ammo_holder/quiver/arrows, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Crossbow & Shortsword" = list(/obj/item/gun/ballistic/bow/cross, /obj/item/ammo_holder/quiver/bolts, /obj/item/weapon/sword/short/silver, /obj/item/weapon/scabbard/sword/noble),
				"Silver Sword & Dagger" = list(/obj/item/weapon/sword/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/sword/noble, /obj/item/weapon/scabbard/knife/noble),
				"Silver Whip & Dagger" = list(/obj/item/weapon/whip/silver, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
				"Cackle Lash (Whip) & Dagger" = list(/obj/item/weapon/whip/iliope, /obj/item/weapon/knife/dagger/steel/holysee, /obj/item/weapon/scabbard/knife/noble),
			)
			var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "TEMPLAR")
			if(!choice)
				return
			switch(choice)
				if("Longbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Crossbow & Shortsword")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
				if("Silver Sword & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Silver Whip & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)
				if("Cackle Lash (Whip) & Dagger")
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 10, 40)
					spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 10, 40)

/datum/outfit/templar/ranger
	name = JOB_TEMPLAR
	head = /obj/item/clothing/head/helmet/heavy/necked
	neck = /obj/item/clothing/neck/coif
	shirt = /obj/item/clothing/armor/gambeson/heavy
	pants = /obj/item/clothing/pants/chainlegs/splint
	shoes = /obj/item/clothing/shoes/boots/leather/advanced
	gloves = /obj/item/clothing/gloves/leather/advanced
	l_hand = /obj/item/weapon/shield/tower/metal

/datum/outfit/templar/ranger/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/visires)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/visires
			head = /obj/item/clothing/head/helmet/heavy/necked/visires
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/fire
		if(/datum/patron/divine/akan)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/akan
			head = /obj/item/clothing/head/helmet/heavy/necked/akan
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/air
			backpack_contents += /obj/item/chalk
		if(/datum/patron/divine/gani)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/gani
			head = /obj/item/clothing/head/helmet/heavy/necked/ganihelm
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/earth
		if(/datum/patron/divine/valdala)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/valdala
			head = /obj/item/clothing/head/helmet/heavy/necked/valdala
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/frost
		if(/datum/patron/divine/erdl)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/erdl
			head = /obj/item/clothing/head/helmet/heavy/necked/erdlhelm
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/air
			backpack_contents += /obj/item/reagent_containers/glass/bottle/poison
		if(/datum/patron/divine/pomette)
			head = /obj/item/clothing/head/helmet/sallet/pomettic
			wrists = /obj/item/clothing/neck/psycross/silver/divine/pomette
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/earth
		if(/datum/patron/divine/mordsol)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/mordsol
			head = /obj/item/clothing/head/helmet/heavy/necked/mordsol
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/frost
		if(/datum/patron/divine/golerkanh)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/golerkanh
			head = /obj/item/clothing/head/helmet/heavy/necked/golerkanhhelm
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/earth
		if(/datum/patron/divine/mjallidhorn)
			head = /obj/item/clothing/head/helmet/heavy/necked/mjallidhorn
			armor = /obj/item/clothing/armor/brigandine/mjallidhorn
			wrists = /obj/item/clothing/neck/psycross/silver/divine/mjallidhorn
		if(/datum/patron/divine/iliope)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/iliope
			head = /obj/item/clothing/head/helmet/heavy/necked/iliope
			armor = /obj/item/clothing/armor/brigandine/light/katholikos/air
