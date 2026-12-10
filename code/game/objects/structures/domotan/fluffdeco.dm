//Separate file to reduce conflicts
/obj/structure/fluff/celebration/canopy/verdant
	name = "verdant garland arch"
	desc = "Verdant green, winding tightly in joyous bounds round a pillar of timber. Wreathes of sacred glee!"
	icon = 'icons/roguetown/misc/domotan/festival.dmi'
	icon_state = "canopy_garland_l"
	uses_lord_coloring = FALSE
	layer = 9
	plane = -6

/obj/structure/fluff/celebration/canopy/verdant/right
	icon_state = "canopy_garland_r"

/obj/structure/fluff/celebration/canopy/flowers
	name = "verdant flowered arch"
	desc = "Verdant green, winding tightly in joyous bounds round a pillar of timber. Wreathes of sacred glee!"
	icon = 'icons/roguetown/misc/domotan/festival.dmi'
	icon_state = "canopy_flowers_l"
	uses_lord_coloring = FALSE
	layer = 9
	plane = -6

/obj/structure/fluff/celebration/canopy/flowers/right
	icon_state = "canopy_flowers_r"

/obj/structure/fluff/celebration/verdant
	name = "flowered twine decorum"
	desc = "Twine tightly bound with woven flowers and lace of vine and garland. Festive!"
	icon = 'icons/roguetown/misc/domotan/festival.dmi'
	icon_state  = "garland_flower"
	layer = 9
	plane = -6
	uses_lord_coloring = FALSE

/obj/structure/fluff/celebration/festive_lights
	name = "festive lights"
	desc = "Greatly festive lighting flickering with a joyous energy."
	icon = 'icons/roguetown/misc/domotan/holidays.dmi'
	icon_state  = "festive_lights"
	light_color = "#ff9100"
	light_outer_range = 3
	layer = 9
	plane = -6
	uses_lord_coloring = FALSE

/obj/structure/fluff/celebration/festive_banners
	name = "festive banners"
	desc = "Sanguine and verdant banners intertwined celebrating the return of Valdala to Gani this Yalmsmas."
	icon = 'icons/roguetown/misc/domotan/holidays.dmi'
	icon_state  = "banners_festive"
	layer = 9
	plane = -6
	uses_lord_coloring = FALSE

/obj/structure/fluff/clutter/woodbucket_rosa
	name = "wooden rosa tub"
	desc = "A wood pot with a flourishing display of rosa inside."
	icon = 'icons/roguetown/misc/domotan/plantpots.dmi'
	icon_state = "woodbucket_rosa"
	density = TRUE
	anchored = FALSE

/obj/structure/fluff/clutter/woodbucket_rosa/blue
	name = "wooden blue rosa tub"
	desc = "Artificial blue rosa, bound in meticulous way to display someone's outrageous wealth."
	icon_state = "woodbucket_bluerosa"

/obj/structure/fluff/clutter/potted_pine
	name = "potted pine tree"
	desc = "A wood pot with a flourishing display of rosa inside."
	icon = 'icons/roguetown/misc/domotan/flora32x64.dmi'
	icon_state = "potted"
	base_icon_state = "potted"
	density = TRUE
	anchored = FALSE

/obj/structure/fluff/clutter/potted_pine/Initialize()
	. = ..()
	icon_state = "[base_icon_state][rand(1, 3)]"

/obj/structure/fluff/clutter/potted_pine/festive
	name = "festive pine tree"
	desc = "A dazzling and very festive looking pine tree, ready to celebrate the joy of Valdala's return and Gani's embrace! Happy Yalmsmas!"
	icon_state = "festive"
	base_icon_state = "festive"

/obj/structure/fluff/statue/topiary/man
	icon = 'icons/roguetown/misc/domotan/topiary.dmi'
	icon_state = "topiary_man"

/obj/structure/fluff/statue/topiary/man/flowers
	icon_state = "topiary_man_flowers"

/obj/structure/fluff/statue/topiary/bunny
	icon = 'icons/roguetown/misc/domotan/topiary.dmi'
	icon_state = "topiary_bunny"

/obj/structure/fluff/statue/topiary/bunny/flowers
	icon_state = "topiary_bunny_flowers"

GLOBAL_LIST_INIT(potted_plant_flowertypes, list(
	/obj/item/alch/herb/rosa,
	/obj/item/alch/herb/benedictus,
	/obj/item/alch/herb/valeriana,
	/obj/item/alch/herb/matricaria,
	/obj/item/alch/herb/symphitum,
	/obj/item/alch/herb/euphrasia,
	/obj/item/alch/herb/calendula,
	/obj/item/alch/herb/salvia,
	/obj/item/alch/herb/euphorbia,
))

/obj/item/potted_plant
	name = "small ceramic pot"
	desc = "A small ceramic pot for holding flowers and such."
	icon = 'icons/roguetown/misc/domotan/plantpots.dmi'
	icon_state = "square"
	var/obj/item
	var/spawn_contents
	var/flower_type = null

/obj/item/potted_plant/Initialize()
	. = ..()
	if(length(spawn_contents))
		for(var/atom/movable/spawning_atom as anything in spawn_contents)
			new spawning_atom(src)
	if(length(contents))
		item = contents
	if(item)
		add_overlay(mutable_appearance(src.icon, item.icon_state))//so it grabs the actual sprite from plantpots.dmi but the icon state is shared with the flower
		flower_type = "[item.icon_state]"
		name = "small ceramic potted [flower_type]"
		desc = "A ceramic container with a [flower_type] inside."
	update_appearance(UPDATE_ICON_STATE)

/obj/item/potted_plant/Destroy()
	if(item)
		QDEL_NULL(item)
	return ..()

/obj/item/potted_plant/get_save_vars()
	. = ..()
	spawn_contents = list()
	for(var/obj/item/item in contents)
		LAZYADD(spawn_contents, item.type)
	. += NAMEOF(src, spawn_contents)

/obj/item/potted_plant/attackby(obj/item/alch/herb/I, mob/user, list/modifiers)
	if(istype(I, /obj/item/alch/herb) && length(contents) < 3)
		var/obj/item/alch/herb/F = I
		var/valid_flower = FALSE
		for(var/whitelisted_type in GLOB.potted_plant_flowertypes)
			if(istype(F, whitelisted_type))
				valid_flower = TRUE
				break
		if(!valid_flower)
			return ..()
		if(!user.transferItemToLoc(F, src))
			return
		to_chat(user, span_warning("You insert the flower into the container."))
		add_overlay(mutable_appearance(src.icon, F.icon_state))
		flower_type = "[F.icon_state]"
		name = "small ceramic potted [flower_type]"
		desc = "A ceramic container with a [flower_type] inside."
		update_appearance(UPDATE_ICON_STATE)
		item = F
		return
	return ..()

/obj/item/potted_plant/attack_hand(mob/user)
	. = ..()
	if(.)
		return
	if(length(contents))
		for(var/obj/item/alch/herb/F in contents)
			if(!user.put_in_hands(F))
				F.forceMove(get_turf(src))
		to_chat(user, span_notice("I take the flowers from [src]."))
		item = null
		flower_type = null
		name = "small ceramic pot"
		desc = "A small ceramic pot for holding flowers and such."
		cut_overlays()
		src.add_fingerprint(user)
		update_appearance(UPDATE_ICON_STATE)
		return

/obj/item/potted_plant/cylinder
	icon_state = "cylinder"

/obj/item/potted_plant/pear
	icon_state = "pear"

/obj/item/potted_plant/silver
	icon_state = "square_silver"

/obj/item/potted_plant/silver/cylinder
	icon_state = "cylinder_silver"

/obj/item/potted_plant/silver/pear
	icon_state = "pear_silver"
