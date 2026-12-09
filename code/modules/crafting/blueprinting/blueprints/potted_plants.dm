/datum/blueprint_recipe/potted_plant
	name = "wooden potted rosa"
	category = "Potted Plants"
	required_materials = list(/obj/item/grown/log/tree/small = 1,
				/obj/item/natural/thorn = 2,
				/obj/item/natural/fibers = 3,
				/obj/item/alch/herb/rosa = 4)
	result_type = /obj/structure/fluff/clutter/woodbucket_rosa

/datum/blueprint_recipe/potted_plant/small
	name = "small ceramic pot"
	required_materials = list(/obj/item/natural/clay = 2,
				/obj/item/natural/fibers = 1,)
	result_type = /obj/item/potted_plant

/datum/blueprint_recipe/potted_plant/small/pear
	name = "small ceramic pear shaped pot"
	result_type = /obj/item/potted_plant/pear

/datum/blueprint_recipe/potted_plant/small/cylinder
	name = "small ceramic cylinder shaped pot"
	result_type = /obj/item/potted_plant/cylinder

/datum/blueprint_recipe/potted_plant/small/silver
	name = "small silver pot"
	required_materials = list(/obj/item/ingot/silver= 1)
	result_type = /obj/item/potted_plant/silver

/datum/blueprint_recipe/potted_plant/small/silver/cylinder
	name = "small silver cylinder shaped pot"
	result_type = /obj/item/potted_plant/silver/cylinder

/datum/blueprint_recipe/potted_plant/small/silver/pear
	name = "small silver pear shaped pot"
	result_type = /obj/item/potted_plant/silver/pear

/datum/blueprint_recipe/potted_pine
	name = "potted pine tree"
	category = "Potted Plants"
	required_materials = list(/obj/item/grown/log/tree/small_pine = 1,
				/obj/item/natural/clay = 2,
				/obj/item/natural/fibers = 2,
				/obj/item/natural/clod = 3)
	result_type = /obj/structure/fluff/clutter/potted_pine

/datum/blueprint_recipe/potted_pine/festive
	name = "festive pine tree"
	required_materials = list(/obj/item/grown/log/tree/small_pine = 1,
				/obj/item/natural/clay = 2,
				/obj/item/natural/fibers = 2,
				/obj/item/natural/clod = 3,
				/obj/item/alch/earthdust = 2,
				/obj/item/ingot/copper = 1)
	result_type = /obj/structure/fluff/clutter/potted_pine/festive
