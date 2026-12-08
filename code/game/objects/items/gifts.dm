/obj/item/paper/gift_tag
	name = "gift note"
	icon = 'icons/roguetown/items/domotan/holidays.dmi'
	icon_state = "paper"

/obj/item/storage/gift
	name = "wrapped gift box"
	desc = "A little box with a neatly tied bow securing it firmly. Very festive. A little note on the ribbon sits blank, ready to receive writ of a recipient."
	icon_state = "green-empty"
	icon = 'icons/roguetown/items/domotan/holidays.dmi'
	w_class = WEIGHT_CLASS_NORMAL
	max_integrity = 100
	component_type = /datum/component/storage/concrete/grid/sack
	item_weight = 150 GRAMS
	var/wrotenote
	var/empty_icon = "green-empty"
	var/full_icon = "green"

/obj/item/storage/gift/Initialize(mapload, ...)
	. = ..()
	update_icon_state()

/obj/item/storage/gift/examine(mob/user)
	. = ..()
	if(length(contents))
		. += span_notice("[length(contents)] thing[length(contents) > 1 ? "s" : ""] in [src].")
	if(wrotenote)
		if(!user.is_literate())
			user.adjust_experience(/datum/attribute/skill/misc/reading, 2, FALSE)
			. += "I have no idea what it says."
		else
			. += "It says \"[wrotenote]\"."

/obj/item/storage/gift/update_icon_state()
	. = ..()
	if(length(contents))
		icon_state = full_icon
	else
		icon_state = empty_icon

/obj/item/storage/gift/attackby(obj/item/W, mob/user, list/modifiers)
	if(!user.cmode)
		if(!user.is_literate())
			to_chat(user, "<span class='warning'>I don't know how to write.</span>")
			return
		if(istype(W, /obj/item/natural/feather))
			if(wrotenote)
				to_chat(user, "<span class='warning'>Something is already written here.</span>")
			else
				var/inputty = stripped_input(user, "What would you like to write on the ribbon?", "", null, 200)
				if(inputty && !wrotenote)
					wrotenote = inputty
					desc = "A gift box! A note is written into the ribbon reading: [wrotenote]"
			return
	..()

/obj/item/storage/gift/blue
	icon_state = "blue"
	empty_icon = "blue-empty"
	full_icon = "blue"

/obj/item/storage/gift/teal
	icon_state = "teal"
	empty_icon = "teal-empty"
	full_icon = "teal"

/obj/item/storage/gift/brown
	icon_state = "brown"
	empty_icon = "brown-empty"
	full_icon = "brown"

/obj/item/storage/gift/red
	icon_state = "red"
	empty_icon = "red-empty"
	full_icon = "red"

/obj/item/storage/gift/small
	icon_state = "smallgreen"
	empty_icon = "smallgreen-empty"
	full_icon = "smallgreen"
	w_class = WEIGHT_CLASS_SMALL
	max_integrity = 50
	component_type = /datum/component/storage/concrete/grid/handbasket
	item_weight = 50 GRAMS

/obj/item/storage/gift/small/blue
	icon_state = "smallblue"
	empty_icon = "smallblue-empty"
	full_icon = "smallblue"

/obj/item/storage/gift/small/teal
	icon_state = "smallteal"
	empty_icon = "smallteal-empty"
	full_icon = "smallteal"

/obj/item/storage/gift/small/brown
	icon_state = "smallbrown"
	empty_icon = "smallbrown-empty"
	full_icon = "smallbrown"

/obj/item/storage/gift/small/red
	icon_state = "smallred"
	empty_icon = "smallred-empty"
	full_icon = "smallred"
