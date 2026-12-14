/datum/customizer/vampire_colors
	name = "Vampire Features"
	customizer_choices = list(/datum/customizer_choice/vampire_colors)
	allows_disabling = FALSE
	default_disabled = FALSE

/datum/customizer_entry/vampire_colors
	var/vampire_skin = "#c9d3de"
	var/vampire_hair = "#181a1d"
	var/vampire_eyes = "#ff0000"
	var/vampire_ears = "#c9d3de"
	var/vampire_ears_inner = "#c9d3de"

/datum/customizer_choice/vampire_colors
	name = "Vampire Features"
	customizer_entry_type = /datum/customizer_entry/vampire_colors
	var/static/list/color_names = list(
		"vampire_skin" = "Skin",
		"vampire_hair" = "Hair",
		"vampire_eyes" = "Eyes",
		"vampire_ears" = "Ears",
		"vampire_ears_inner" = "Inner Ears",
	)

/datum/customizer_choice/vampire_colors/apply_customizer_to_character(mob/living/carbon/human/human, datum/preferences/prefs, datum/customizer_entry/entry)
	var/datum/customizer_entry/vampire_colors/colors = entry
	human.vampire_skin = colors.vampire_skin
	human.vampire_hair = colors.vampire_hair
	human.vampire_eyes = colors.vampire_eyes
	human.vampire_ears = colors.vampire_ears
	human.vampire_ears_inner = colors.vampire_ears_inner

/datum/customizer_choice/vampire_colors/validate_entry(datum/preferences/prefs, datum/customizer_entry/entry)
	..()
	var/datum/customizer_entry/vampire_colors/colors = entry
	colors.vampire_skin = sanitize_hexcolor(colors.vampire_skin, default = initial(colors.vampire_skin))
	colors.vampire_hair = sanitize_hexcolor(colors.vampire_hair, default = initial(colors.vampire_hair))
	colors.vampire_eyes = sanitize_hexcolor(colors.vampire_eyes, default = initial(colors.vampire_eyes))
	colors.vampire_ears = sanitize_hexcolor(colors.vampire_ears, default = initial(colors.vampire_ears))
	colors.vampire_ears_inner = sanitize_hexcolor(colors.vampire_ears_inner, default = initial(colors.vampire_ears_inner))

/datum/customizer_choice/vampire_colors/generate_pref_choices(list/dat, datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	..()
	for(var/color_field in color_names)
		dat += "<br>[color_names[color_field]] Color: <a href='byond://?_src_=prefs;task=change_customizer;customizer=[customizer_type];customizer_task=vampire_color;color_field=[color_field]'><span class='color_holder_box' style='background-color:[entry.vars[color_field]]'></span></a>"

/datum/customizer_choice/vampire_colors/handle_topic(mob/user, list/href_list, datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	..()
	if(href_list["customizer_task"] != "vampire_color")
		return
	var/color_field = href_list["color_field"]
	if(!(color_field in color_names))
		return
	var/new_color = input(user, "Choose the natural color of your [LOWER_TEXT(color_names[color_field])] if you become a vampire:", "Character Preference", entry.vars[color_field]) as color|null
	if(!new_color)
		return
	entry.vars[color_field] = sanitize_hexcolor(new_color)

