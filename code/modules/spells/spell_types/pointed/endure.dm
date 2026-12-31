
/obj/effect/temp_visual/psyheal_rogue //color is white by default, set to whatever is needed
	name = "enduring glow"
	icon = 'icons/effects/miracle-healing.dmi'
	icon_state = "heal_psycross"
	duration = 15
	plane = GAME_PLANE_UPPER
	layer = ABOVE_ALL_MOB_LAYER

/obj/effect/temp_visual/psyheal_rogue/Initialize(mapload, set_color)
	if(set_color)
		add_atom_colour(set_color, FIXED_COLOUR_PRIORITY)
	. = ..()
	alpha = 180
	pixel_x = rand(-12, 12)
	pixel_y = rand(-9, 0)

/datum/action/cooldown/spell/angrosendure
	name = "ENDURE"
	spell_type = SPELL_ANGROSIC_MIRACLE
	spell_flags = SPELL_ANGROS

	spell_cost = 40
	charge_time = 1
	cast_range = 2
	sound = 'sound/magic/ENDVRE.ogg'
	invocation = "Shed your pain!" // holy larp yelling for healing is silly
	invocation_type = "none"
	associated_skill = /datum/attribute/skill/magic/holy
	cooldown_time = 30 SECONDS

/datum/action/cooldown/spell/angrosendure/cast(atom/cast_on)
	. = ..()
	if(!isliving(cast_on))
		to_chat(owner, span_warning("That is not a valid target!"))
		return FALSE
	var/mob/living/target = cast_on
	target.apply_status_effect(/datum/status_effect/buff/psyhealing)
	return TRUE

/atom/movable/screen/alert/status_effect/buff/psyhealing
	name = "Enduring"
	desc = "Something wants me to carry on."
	icon_state = "buff"

#define ANGROS_HEALING_FILTER "angros_heal_glow"

/datum/status_effect/buff/psyhealing
	id = "psyhealing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/psyhealing
	duration = 30 SECONDS
	var/outline_colour = "#d3d3d3"

/datum/status_effect/buff/psyhealing/on_creation(mob/living/new_owner, new_healing_on_tick)

	return ..()

/datum/status_effect/buff/psyhealing/on_apply()
	. = ..()
	owner.SetUnconscious(0)
	owner.SetStun(0)
	owner.adjust_stamina(-10, internal_regen=FALSE)
	owner.fully_heal(HEAL_PAIN_SHOCK|HEAL_OXY)
	ADD_TRAIT(owner, TRAIT_NOHARDCRIT, TRAIT_STATUS_EFFECT(id))
	ADD_TRAIT(owner, TRAIT_NOSOFTCRIT, TRAIT_STATUS_EFFECT(id))
	var/filter = owner.get_filter(ANGROS_HEALING_FILTER)
	if (!filter)
		owner.add_filter(ANGROS_HEALING_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/psyhealing/get_examine_text()
	return "They stir with a stubborn endurance."

/datum/status_effect/buff/psyhealing/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_NOHARDCRIT, TRAIT_STATUS_EFFECT(id))
	REMOVE_TRAIT(owner, TRAIT_NOSOFTCRIT, TRAIT_STATUS_EFFECT(id))
	owner.remove_filter(ANGROS_HEALING_FILTER)
	owner.update_damage_hud()


/atom/movable/screen/alert/status_effect/buff/psyvived
	name = "Absolved"
	desc = "I feel a strange sense of peace."
	icon_state = "buff"

#define ANGROS_REVIVED_FILTER "angros_revival_glow"

/datum/status_effect/buff/psyvived
	id = "psyvived"
	alert_type = /atom/movable/screen/alert/status_effect/buff/psyvived
	duration = 30 SECONDS
	var/outline_colour = "#aa1717"

/datum/status_effect/buff/psyvived/on_creation(mob/living/new_owner)
	return ..()

/datum/status_effect/buff/psyvived/on_apply()
	. = ..()
	var/filter = owner.get_filter(ANGROS_REVIVED_FILTER)
	if (!filter)
		owner.add_filter(ANGROS_REVIVED_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/psyvived/get_examine_text()
	return "They move with an air of ABSOLUTION!"

/datum/status_effect/buff/psyvived/tick()
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/psyheal_rogue(get_turf(owner))
	H.color = "#aa1717"

/datum/status_effect/buff/psyvived/on_remove()
	. = ..()
	owner.remove_filter(ANGROS_REVIVED_FILTER)
	owner.update_damage_hud()

#undef ANGROS_HEALING_FILTER
#undef ANGROS_REVIVED_FILTER
