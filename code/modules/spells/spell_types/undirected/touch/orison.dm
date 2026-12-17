/datum/action/cooldown/spell/undirected/touch/orison
	name = "Orison"
	desc = "The basic precept of holy magic orients around the power of prayer and soliciting a Divine Patron for a tiny sliver of Their might."
	button_icon_state = "thaumaturgy"
	can_cast_on_self = TRUE

	spell_type = SPELL_MIRACLE
	associated_skill = /datum/attribute/skill/magic/holy

	cooldown_time = 10 SECONDS

	hand_path = /obj/item/melee/touch_attack/orison
	draw_message = "I calm my mind and prepare to draw upon an orison."
	drop_message = "I return my mind to the now."
	charges = 6

	var/datum/orison_rite/current_rite
	var/static/list/datum/orison_rite/rites // subchildren should define a diff static list and override new/choose_rite/examine accordingly

	var/fragrance = /datum/pollutant/fragrance/rose // caster's selected fragrance. consider adjusting to an "alist" of rite_options if more selections needed

/datum/action/cooldown/spell/undirected/touch/orison/New(Target)
	. = ..()
	if(!rites)
		rites = list()
		for(var/datum/orison_rite/rite_type as anything in subtypesof(/datum/orison_rite))
			if(initial(rite_type.abstract_type) == rite_type)
				continue
			rites += new rite_type()
		sortTim(rites, GLOBAL_PROC_REF(cmp_orison_rite_order))
	current_rite = length(rites) ? rites[1] : null

/datum/action/cooldown/spell/undirected/touch/orison/Destroy(force)
	current_rite = null
	return ..()

/datum/action/cooldown/spell/undirected/touch/orison/proc/old_skill()
	return GET_MOB_SKILL_VALUE_OLD(owner, associated_skill)

/proc/cmp_orison_rite_order(datum/orison_rite/a, datum/orison_rite/b)
	return a.sort_order - b.sort_order

/datum/action/cooldown/spell/undirected/touch/orison/can_cast_spell(feedback)
	. = ..()
	if(!.)
		return FALSE

	if(!ishuman(owner))
		return FALSE

/// Casting creates the hand, then asks which rite to prepare.
/datum/action/cooldown/spell/undirected/touch/orison/cast(mob/living/carbon/human/cast_on)
	. = ..()
	if(!QDELETED(attached_hand))
		INVOKE_ASYNC(src, PROC_REF(choose_rite), cast_on)

/// Shows the rite radial menu. Closing it keeps the current rite.
/datum/action/cooldown/spell/undirected/touch/orison/proc/choose_rite(mob/living/carbon/human/user)
	if(QDELETED(user) || QDELETED(attached_hand))
		return

	var/list/choices = list()
	var/list/by_name = list()
	for(var/datum/orison_rite/rite as anything in rites)
		choices[rite.name] = rite.get_radial_image()
		by_name[rite.name] = rite
	choices["Release"] = image(icon = 'icons/hud/radial.dmi', icon_state = "radial_no")

	var/choice = show_radial_menu(user, user, choices, tooltips = TRUE, autopick_single_option = FALSE, custom_check = CALLBACK(src, PROC_REF(radial_still_valid), user))
	if(QDELETED(src) || QDELETED(user) || QDELETED(attached_hand))
		return
	if(!choice)
		if(current_rite)
			to_chat(user, span_notice("I keep my prayer on [current_rite.name]."))
		return
	if(choice == "Release")
		remove_hand(user, reset_cooldown_after = TRUE)
		return

	var/datum/orison_rite/picked = by_name[choice]
	if(!picked || !picked.on_selected(src, user))
		return
	if(QDELETED(attached_hand)) // on_selected may sleep
		return
	current_rite = picked
	attached_hand.name = "praying touch ([picked.name])"
	to_chat(user, span_notice("I prepare a prayer for [picked.name]. [picked.desc]"))

/datum/action/cooldown/spell/undirected/touch/orison/proc/radial_still_valid(mob/living/user)
	return !QDELETED(user) && !QDELETED(attached_hand) && (attached_hand in user.held_items) && !user.incapacitated()

/datum/action/cooldown/spell/undirected/touch/orison/cast_on_hand_hit(obj/item/melee/touch_attack/hand, atom/victim, mob/living/carbon/human/caster, list/modifiers)
	if(!current_rite)
		return FALSE
	if(current_rite.perform(src, caster, victim))
		after_action(current_rite)
	return FALSE

/// Stamina cost and experience. Each rite scales this with its own values.
/datum/action/cooldown/spell/undirected/touch/orison/proc/after_action(datum/orison_rite/rite)
	// as skills/stats rise, fatigue drain drops, and so does the experience gained. This is a basic spell, not an endless xp fountain.
	var/fatigue_used = get_adjusted_cost() * rite.fatigue_mult
	owner.adjust_stamina(fatigue_used + rite.extra_fatigue) // extra fatigue is not counted for experience

	if(GET_MOB_SKILL_VALUE(owner, associated_skill) >= SKILL_LEVEL_EXPERT)
		return // experience from this cantrip is hard-capped at Expert
	if(fatigue_used > 0)
		adjust_experience(owner, associated_skill, fatigue_used)

/datum/action/cooldown/spell/undirected/touch/orison/cast_on_secondary_hand_hit(obj/item/melee/touch_attack/hand, atom/victim, mob/living/carbon/human/caster, list/modifiers)
	if(isliving(victim))
		var/mob/living/blessed_mob = victim
		var/datum/status_effect/light_buff/light = blessed_mob.has_status_effect(/datum/status_effect/light_buff)
		if(light)
			light.fade_out_light() // this should remove the light after it's done
			caster.visible_message(span_notice("[caster] issues a reserved gesture towards [victim], and the holy light leaves [victim.p_them()]."),\
			span_notice("I gesture towards [victim], and [victim.p_their()] blessing of light recedes."))

	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

// =====================================================================
// THE HAND
// =====================================================================

/obj/item/melee/touch_attack/orison
	name = "\improper lesser prayer"
	desc = "A minor prayer or rite to beseech a minor effect.\nUse it in hand to choose a different rite, or to release it.\nBlessings can be removed with RMB."
	possible_item_intents = list(/datum/intent/orison)

/obj/item/melee/touch_attack/orison/attack_self(mob/user, list/modifiers)
	var/datum/action/cooldown/spell/undirected/touch/orison/spell = spell_which_made_us?.resolve()
	if(!istype(spell))
		return ..()
	INVOKE_ASYNC(spell, TYPE_PROC_REF(/datum/action/cooldown/spell/undirected/touch/orison, choose_rite), user)

/obj/item/melee/touch_attack/orison/examine(mob/user)
	. = ..()
	var/datum/action/cooldown/spell/undirected/touch/orison/spell = spell_which_made_us?.resolve()
	if(!istype(spell))
		return
	. += span_info("Prepared rite: <b>[spell.current_rite?.name]</b>.")
	for(var/datum/orison_rite/rite as anything in spell.rites)
		. += span_info("<b>[rite.name]</b>: [rite.desc]")

/datum/intent/orison
	name = "use"
	icon_state = "inuse"
	reach = 3
	noaa = TRUE
	misscost = 0
	releasedrain = 0
	candodge = TRUE
	canparry = TRUE

// =====================================================================
// RITE DATUM
// To add a rite: make a subtype, set name/desc/icon, override perform().
// The spell picks up every non-abstract subtype automatically.
// =====================================================================

/datum/orison_rite
	abstract_type = /datum/orison_rite
	var/name = "rite"
	var/desc = ""
	/// If set, the radial button uses this atom type's icon and icon_state.
	var/atom/radial_atom
	/// Otherwise the radial button uses this icon and state.
	var/radial_icon = 'icons/mob/actions/roguespells.dmi'
	var/radial_icon_state = "orison"
	/// Optional tint for the radial button
	var/radial_color
	/// Position in the radial menu, lowest first
	var/sort_order = 100
	/// Multiplier on the spell's base fatigue (this also drives experience)
	var/fatigue_mult = 1
	/// Flat extra stamina on top, which gives no experience
	var/extra_fatigue = 0
	/// Cached radial image
	var/image/radial_image

/datum/orison_rite/Destroy(force)
	radial_image = null
	return ..()

/datum/orison_rite/proc/get_radial_image()
	if(radial_image)
		return radial_image
	if(radial_atom)
		radial_image = image(icon = initial(radial_atom.icon), icon_state = initial(radial_atom.icon_state))
	else
		radial_image = image(icon = radial_icon, icon_state = radial_icon_state)
	if(radial_color)
		radial_image.color = radial_color
	return radial_image

/// Called when picked from the radial. May sleep. Return FALSE to cancel the pick.
/datum/orison_rite/proc/on_selected(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/user)
	return TRUE

/// Do the rite. Return TRUE on success (costs stamina, gives experience).
/datum/orison_rite/proc/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
	return FALSE

/datum/orison_rite/create_water
	name = "Conjure Holy Water"
	desc = "Beseech your Divine to create a small quantity of holy water in a container that you touch using some devotion."
	radial_icon = 'icons/roguetown/items/cooking.dmi'
	radial_icon_state = "cup_steel"
	// radial_color = COLOR_BLUE_LIGHT
	fatigue_mult = 2
	sort_order = 1

/datum/orison_rite/create_water/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
	if(target.is_injectable())
		if(target.reagents.holder_full())
			to_chat(caster, span_warning("[target] is full."))
			return FALSE

		caster.visible_message(
			span_info("[caster] closes [caster.p_their()] eyes in prayer and extends a hand over [target] as water begins to stream from [caster.p_their()] fingertips..."),
			span_notice("I utter forth a plea to [caster.patron.name] for succour, and hold my hand out above [target]...")
		)

		var/holy_skill = spell.old_skill()
		var/drip_speed = 5.6 SECONDS - (holy_skill * 8)
		var/fatigue_used = max(3, holy_skill)
		while(do_after(caster, drip_speed, target))
			if(target.reagents.holder_full() || (caster.cleric.devotion - fatigue_used <= 0))
				break

			var/water_qty = max(1, holy_skill) + 1
			var/list/water_contents = list(/datum/reagent/water/blessed = water_qty)
			if(caster.patron.type == /datum/patron/inhumen/archdevils || caster.patron.type == /datum/patron/inhumen/envy)
				water_contents = list(/datum/reagent/water/cursed = water_qty)

			var/datum/reagents/reagents_to_add = new()
			reagents_to_add.add_reagent_list(water_contents)
			reagents_to_add.trans_to(target, reagents_to_add.total_volume, transfered_by = caster, method = INGEST)

			caster.cleric?.update_devotion(-(fatigue_used))

			if(prob(80))
				playsound(caster, 'sound/items/fillcup.ogg', 55, TRUE)

		return TRUE

/datum/orison_rite/create_wine
	name = "Conjure Wine"
	desc = "Beseech your Divine to create a small quantity of wine in a container that you touch using some devotion."
	radial_icon = 'icons/roguetown/items/cooking.dmi'
	radial_icon_state = "cup_church"
	// radial_color = COLOR_RED_GRAY
	fatigue_mult = 4 // twice the stamina to make wine instead of divine water
	sort_order = 2

/datum/orison_rite/create_wine/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
	if(target.is_refillable())
		if(target.reagents.holder_full())
			to_chat(caster, span_warning("[target] is full."))
			return FALSE

		caster.visible_message(
			span_info("[caster] closes [caster.p_their()] eyes in prayer and extends a hand over [target] as wine begins to stream from [caster.p_their()] fingertips..."),
			span_notice("I tap into my divine connection for a sup of wine, and hold my hand out above [target]...")
		)

		var/holy_skill = spell.old_skill()
		var/drip_speed = 5.6 SECONDS - (holy_skill * 8)
		var/fatigue_used = max(3, holy_skill)
		while(do_after(caster, drip_speed, target))
			if(target.reagents.holder_full() || (caster.cleric.devotion - fatigue_used <= 0))
				break

			var/wine_qty = max(1, holy_skill) + 1
			var/list/wine_contents = list(/datum/reagent/consumable/ethanol/wine = wine_qty)

			var/datum/reagents/reagents_to_add = new()
			reagents_to_add.add_reagent_list(wine_contents)
			reagents_to_add.trans_to(target, reagents_to_add.total_volume, transfered_by = caster, method = INGEST)

			caster.cleric?.update_devotion(-(fatigue_used))

			if(prob(80))
				playsound(caster, 'sound/items/fillcup.ogg', 55, TRUE)

		return TRUE

/datum/orison_rite/vocal
	name = "Project Voice"
	desc = "Direct a sliver of divine thaumaturgy into your being, causing your voice to become LOUD when you next speak."
	radial_icon = 'icons/mob/actions/roguespells.dmi'
	radial_icon_state = "mimicry"
	// radial_color = COLOR_GRAY
	sort_order = 3

/datum/orison_rite/vocal/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
	var/holy_skill = spell.old_skill()
	if(target == caster)
		if(caster.has_status_effect(/datum/status_effect/thaumaturgy))
			caster.remove_status_effect((/datum/status_effect/thaumaturgy))
			to_chat(caster, span_notice("The feeling in my throat wanes, I will speak normally."))
			return FALSE
		// give us a buff that makes our next spoken target really loud and also cause any linked, un-muted scom to shriek out the phrase at a 15% chance
		var/cast_time = 50 - (holy_skill * 5)
		caster.visible_message(span_notice("[caster] lowers [caster.p_their()] head solemnly, whispered prayers spilling from [caster.p_their()] lips..."))
		caster.audible_message(span_silver("O holy [caster.patron.name], share unto me a sliver of your power..."), runechat_message = TRUE)

		if(!do_after(caster, cast_time, caster))
			return FALSE

		caster.apply_status_effect(/datum/status_effect/thaumaturgy)
		caster.visible_message(
			span_notice("[caster] throws open [caster.p_their()] eyes, suddenly emboldened!"),
			span_notice("A feeling of power wells up in my throat: speak, and many will hear!"),
		)
		return TRUE

/datum/orison_rite/thaumaturgy
	name = "Thaumaturgy"
	desc = "Direct a sliver of divine thaumaturgy onto the area, causing light sources at range to flicker."
	radial_icon = 'icons/mob/actions/roguespells.dmi'
	radial_icon_state = "thaumaturgy"
	radial_color = COLOR_GRAY
	sort_order = 4

/datum/orison_rite/thaumaturgy/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
	var/holy_skill = spell.old_skill()
	if(isturf(target) || istype(target, /obj/machinery/light))
		var/did_flicker = FALSE
		for(var/obj/machinery/light/other_lights in view(3 + holy_skill, get_turf(target)))
			other_lights.flicker(holy_skill * 5)
			did_flicker = TRUE

		return did_flicker

/datum/orison_rite/cast_light
	name = "Bestow Illumination"
	desc = "Issue a prayer for illumination, causing another living creature or an object to begin glowing with light for five minutes -tThis stacks each time you cast it, with no upper limit. \
	\nIf cast on yourself it will endure until manually removed.\
	\nBlessings can be removed with RMB."
	radial_icon = 'icons/mob/actions/roguespells.dmi'
	radial_icon_state = "create_campfire"
	radial_color = COLOR_YELLOW
	sort_order = 5

/datum/orison_rite/cast_light/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
	var/holy_skill = spell.old_skill()
	if(isliving(target))
		var/mob/living/blessed_mob = target
		var/cast_time = 35 - (holy_skill * 3)

		if (target != caster)
			caster.visible_message(span_notice("[caster] reaches gently towards [target], beads of light glimmering at [caster.p_their()] fingertips..."), span_silver("Blessed [caster.patron.name], I ask but for a light to guide the way..."))
		else
			caster.visible_message(span_notice("[caster] closes [caster.p_their()] eyes and places a glowing hand upon [caster.p_their()] chest..."), span_silver("Blessed [caster.patron.name], I ask but for a light to guide the way..."))

		if(do_after(caster, cast_time, target))
			var/light_power = clamp(4 + (holy_skill + 1), 4, 12)
			var/light_range = clamp(4 + (holy_skill), 4, 12)

			var/datum/status_effect/light_buff/light_buff_status = /datum/status_effect/light_buff
			var/light_dur = initial(light_buff_status.duration)
			if (target == caster)
				light_dur = STATUS_EFFECT_PERMANENT
			else
				if (blessed_mob.has_status_effect(light_buff_status))
					caster.visible_message(span_notice("The holy light emanating from [blessed_mob] becomes refreshed!"), span_notice("I feed further devotion into [blessed_mob]'s blessing of light to refresh it."))
				else
					caster.visible_message(span_notice("A gentle illumination suddenly blossoms into being around [blessed_mob]!"), span_notice("I grant [blessed_mob] a blessing of light."))

			blessed_mob.apply_status_effect(light_buff_status, light_dur, light_power, light_range)

		return TRUE

// /datum/orison_rite/unrot
// 	name = "Unrot Food"
// 	desc = "Usher purity into spoiled foods so it may be eaten once more."
// 	radial_icon = 'icons/mob/actions/roguespells.dmi'
// 	radial_icon_state = "bread"
// 	// radial_color = COLOR_GRAY
// 	sort_order = 6

// /datum/orison_rite/unrot/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/carbon/human/caster, atom/target)
// 	// TODO - unrot a food item
// 	// will need to handle either identifying what it is and just straightup replacing it with a new version, or undo the effects of /obj/item/reagent_containers/food/snacks/proc/become_rotten()
// 	// can potentially also do a check if it's a subtype of /obj/item/reagent_containers/food/snacks/rotten or /obj/item/reagent_containers/food/snacks/stale_bread for replacing it with it's pure version of the become_rot_type

/datum/orison_rite/clean
	name = "Purify"
	desc = "Utilize devotion to purify the surrounding area around you from filth and grime."
	radial_icon = 'icons/mob/actions/roguespells.dmi'
	radial_icon_state = "shieldsparkles"
	sort_order = 7

/datum/orison_rite/clean/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/caster, atom/target)
	// adjusted from /obj/item/soap, some duplication unfortunately (needed for flavor)
	var/cleanspeed = 3.5 SECONDS - (spell.old_skill() * 3) // from 35 down to 17 deciseconds

	caster.visible_message(
		span_notice("[caster] gestures at \the [target.name], tiny motes of arcyne power surging over [target.p_them()]..."),
		span_notice("I begin to clean \the [target.name] with my arcyne power..."),
	)
	caster.visible_message(
		span_notice("[caster] ushers a wave of purifying light around [caster.p_them()]..."),
		span_notice("I begin to purify the area around me..."),
	)
	if(do_after(caster, cleanspeed))
		to_chat(caster, span_notice("I render the area clean."))
		var/list/messes = range(2, caster)
		// you may not like it, but this is actually faster than a combined loop and avoids washing massive piles of items
		for(var/obj/effect/decal/cleanable/C in messes)
			C.wash(CLEAN_SCRUB)
		for(var/obj/effect/decal/presti_sigil/S in messes)
			qdel(S)
		for(var/mob/living/filthy_people in messes)
			filthy_people.wash(CLEAN_SCRUB)
		for(var/obj/item/clothing/filthy_clothes in messes)
			filthy_clothes.wash(CLEAN_SCRUB)
		caster.changeNext_move(CLICK_CD_RANGE * 2)
		playsound(caster, 'sound/magic/ahh2.ogg', 50, TRUE)
		return TRUE
	return FALSE

/datum/orison_rite/perfume
	name = "Perfume"
	desc = "Evoke a waft of perfume fragrances for yourself or upon another."
	radial_icon = 'icons/mob/actions/roguespells.dmi'
	radial_icon_state = "perfume"
	sort_order = 8
	var/static/list/fragrances = list(
		"rosa" = /datum/pollutant/fragrance/rose,
		"jasmine" = /datum/pollutant/fragrance/jasmine,
		"lavender" = /datum/pollutant/fragrance/lavender,
		"mint" = /datum/pollutant/fragrance/mint,
		"cherry" = /datum/pollutant/fragrance/cherry,
		"pear" = /datum/pollutant/fragrance/pear,
		"strawberry" = /datum/pollutant/fragrance/strawberry,
		"vanilla" = /datum/pollutant/fragrance/vanilla,
	)

/datum/orison_rite/perfume/on_selected(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/user)
	var/picked = tgui_input_list(user, "Which fragrance will you waft?", "Fragrance", fragrances, spell.fragrance)
	if(picked)
		spell.fragrance = fragrances[picked]
	return TRUE

/datum/orison_rite/perfume/perform(datum/action/cooldown/spell/undirected/touch/orison/spell, mob/living/caster, atom/target)

	var/datum/pollutant/fragrance/fragrance_type = spell.fragrance

	if(!ismovable(target))
		return FALSE

	if(target == caster)
		caster.visible_message(span_notice("[caster] wafts divine fragrance over [caster.p_them()]self."), span_notice("You waft divine fragrance over yourself."))
	else
		caster?.visible_message(span_notice("[caster] wafts divine fragrance over [target]."), span_notice("You waft divine fragrance over [target]."))

	var/turf/my_turf = get_turf(target)
	my_turf.pollute_turf(fragrance_type, 20)

	if(ismob(target))
		var/mob/living/hygiene_target = target
		hygiene_target.adjust_hygiene(10)
	target.AddComponent(/datum/component/temporary_pollution_emission, fragrance_type, 5, 10 MINUTES)

	caster.changeNext_move(CLICK_CD_RANGE * 2)
	playsound(caster, 'sound/items/perfume.ogg', 100, TRUE)
	return TRUE

/datum/reagent/water/blessed
	name = "blessed water"
	description = "A gift of Devotion. Very slightly heals wounds."

/datum/reagent/water/blessed/on_mob_life(mob/living/carbon/M, efficiency)
	. = ..()
	if (M.mob_biotypes & MOB_UNDEAD)
		M.adjustFireLoss(0.5*REM * efficiency)
	else
		M.adjustBruteLoss(-0.1*REM * efficiency)
		M.adjustFireLoss(-0.1*REM * efficiency)
		M.adjustOxyLoss(-0.1 * efficiency, 0)
		var/list/our_wounds = M.get_wounds()
		if (LAZYLEN(our_wounds))
			var/upd = M.heal_wounds(1 * efficiency)
			if (upd)
				M.update_damage_overlays()

/datum/reagent/water/blessed/expose_mob(mob/living/exposed_mob, methods = TOUCH, reac_volume)
	if (!istype(exposed_mob))
		return ..()

	if (methods & TOUCH)
		if (exposed_mob.mob_biotypes & MOB_UNDEAD)
			exposed_mob.adjustFireLoss(2*reac_volume, 0)
			exposed_mob.visible_message(span_warning("[exposed_mob] erupts into angry fizzling and hissing!"), span_warning("BLESSED WATER!!! IT BURNS!!!"))
			exposed_mob.emote("scream")

	return ..()

/datum/reagent/water/cursed
	name = "cursed water"
	description = "A gift of Devotion. Very slightly heals wounds of the dead and the enlightened."

/datum/reagent/water/cursed/on_mob_life(mob/living/carbon/M, efficiency)
	. = ..()
	if((M.mob_biotypes & MOB_UNDEAD))
		M.adjustBruteLoss(-0.1*REM * efficiency)
		M.adjustFireLoss(-0.1*REM * efficiency)
		M.adjustOxyLoss(-0.1 * efficiency, 0)
		var/list/our_wounds = M.get_wounds()
		if (LAZYLEN(our_wounds))
			var/upd = M.heal_wounds(1 * efficiency)
			if (upd)
				M.update_damage_overlays()
	else
		M.adjustBruteLoss(-0.1*REM * efficiency)
		M.adjustFireLoss(-0.1*REM * efficiency)
		M.adjustOxyLoss(-0.1 * efficiency, 0)
		var/list/our_wounds = M.get_wounds()
		if (LAZYLEN(our_wounds))
			var/upd = M.heal_wounds(1 * efficiency)
			if (upd)
				M.update_damage_overlays()
		M.adjust_stamina(0.5*REM * efficiency)
		M.adjust_energy(-0.5*REM * efficiency)

/atom/movable/screen/alert/status_effect/thaumaturgy
	name = "Thaumaturgical Voice"
	desc = "The power of my god will make the next thing I say much louder!"
	icon_state = "stressvg"

/datum/status_effect/thaumaturgy
	id = "thaumaturgy"
	alert_type = /atom/movable/screen/alert/status_effect/thaumaturgy
	duration = 30 SECONDS

/datum/status_effect/thaumaturgy/on_creation(mob/living/new_owner, duration_override, ...)
	. = ..()
	RegisterSignal(new_owner, COMSIG_MOB_SAY, PROC_REF(handle_speech))

/datum/status_effect/thaumaturgy/on_remove(mob/living/new_owner)
	. = ..()
	UnregisterSignal(new_owner, COMSIG_MOB_SAY)

/datum/status_effect/thaumaturgy/proc/handle_speech(datum/source, list/speech_args)
	SIGNAL_HANDLER
	speech_args[SPEECH_SPANS] |= list(SPAN_REALLYBIG)
	UnregisterSignal(owner, COMSIG_MOB_SAY)
	owner.remove_status_effect(/datum/status_effect/thaumaturgy)
	playsound(owner, 'sound/magic/invoke_general.ogg', 33, TRUE)

/atom/movable/screen/alert/status_effect/light_buff
	name = "Miraculous Light"
	desc = "A blessing of light wards off the darkness surrounding me."
	icon_state = "stressvg"

/datum/status_effect/light_buff
	id = "orison_light_buff"
	alert_type = /atom/movable/screen/alert/status_effect/light_buff
	duration = 5 MINUTES
	status_type = STATUS_EFFECT_REFRESH
	processing_speed = STATUS_EFFECT_NORMAL_PROCESS
	var/potency = 1
	var/range = 4
	var/outline_colour = "#f5edda"
	var/fade_duration = 3 SECONDS
	var/fade_steps = 6
	var/fading_out = FALSE
	var/obj/effect/dummy/lighting_obj/moblight/mob_light_obj

/datum/status_effect/light_buff/on_creation(mob/living/new_owner, duration_override, light_power, light_range)
	potency = light_power
	range = light_range
	if (duration_override == STATUS_EFFECT_PERMANENT)
		processing_speed = STATUS_EFFECT_NO_TICK
	return ..()

/datum/status_effect/light_buff/on_apply()
	. = ..()
	to_chat(owner, span_notice("Light blossoms into being around me!"))
	add_light(owner)
	fade_in_light()
	return TRUE

// potentially new light values if someone else refreshes it
/datum/status_effect/light_buff/refresh(mob/living/new_owner, duration_override, light_power, light_range)
	. = ..()
	potency = light_power
	range = light_range
	if (duration_override == STATUS_EFFECT_PERMANENT)
		duration = STATUS_EFFECT_PERMANENT
	fading_out = FALSE
	fade_in_light()

/datum/status_effect/light_buff/tick(seconds_between_ticks)
	. = ..()
	// Begin fading out right before the status effect expires
	if(!fading_out && duration != STATUS_EFFECT_PERMANENT && duration <= fade_duration)
		fade_out_light()

/datum/status_effect/light_buff/get_examine_text()
	return "SUBJECTPRONOUN is surrounded by an aura of gentle light."

/datum/status_effect/light_buff/proc/fade_in_light()
	if(!owner)
		return
	var/filter = owner.get_filter("blessing_of_light")
	if (!filter)
		owner.add_filter("blessing_of_light", 2, outline_filter(1, "[outline_colour]00"))
		filter = owner.get_filter("blessing_of_light")

	animate(filter, color = outline_colour, fade_duration)
	step_light(1, TRUE)

/datum/status_effect/light_buff/proc/fade_out_light()
	if(!owner || fading_out)
		return
	fading_out = TRUE

	if(duration != STATUS_EFFECT_PERMANENT)
		// if called from tick, helps ensure we don't get deleted before we're done doing this animation
		duration = max(duration, fade_duration + 0.5 SECONDS)

	var/filter = owner.get_filter("blessing_of_light")
	if (filter)
		animate(filter, color = "[outline_colour]00", fade_duration)

	step_light(1, FALSE)

// recursive call across the fade for light power and range
/datum/status_effect/light_buff/proc/step_light(current_step, fading_in)
	// Abort the recursion chain if deleted already or if a refresh flipped the fade direction
	if(QDELETED(src) || QDELETED(owner) || QDELETED(mob_light_obj) || (fading_in == fading_out))
		return

	var/progress = current_step / fade_steps

	if(!fading_in)
		progress = 1 - progress
	var/power_to_set = round(potency * progress, 0.1)
	var/range_to_set = round(range * progress, 0.1)

	if(fading_in && mob_light_obj.light_outer_range <= range_to_set)
		// if we're making light bigger, only update moblight when our update would make it biggerer
		mob_light_obj.set_light(range_to_set, power_to_set, 0.1)
	else if(!fading_in && mob_light_obj.light_outer_range >= range_to_set)
		// if we're making light smaller, only update moblight when our update would reduce it
		mob_light_obj.set_light(range_to_set, power_to_set, 0.1)

	if(current_step < fade_steps)
		addtimer(CALLBACK(src, PROC_REF(step_light), current_step + 1, fading_in), fade_duration / fade_steps)
	else if(!fading_in)
		// since we're fading out, proggers is done so go ahead and krill ourselves
		qdel(src)

/datum/status_effect/light_buff/proc/add_light(mob/living/source)
	if(mob_light_obj)
		return
	mob_light_obj = source.mob_light(_range = 0, _power = 0)
	// LAZYSET(mobs_affected, source, mob_light_obj)
	RegisterSignal(source, COMSIG_QDELETING, PROC_REF(on_living_holder_deletion))

/datum/status_effect/light_buff/proc/remove_light(mob/living/source)
	if(source)
		UnregisterSignal(source, COMSIG_QDELETING)
	QDEL_NULL(mob_light_obj)

	// var/obj/effect/dummy/lighting_obj/moblight/mob_light_obj = LAZYACCESS(mobs_affected, source)
	// LAZYREMOVE(mobs_affected, source)
	// if(mob_light_obj)
	// 	qdel(mob_light_obj)

/datum/status_effect/light_buff/proc/on_living_holder_deletion(mob/living/M)
	remove_light(M)

/datum/status_effect/light_buff/on_remove()
	. = ..()
	to_chat(owner, span_notice("The miraculous light surrounding me has fled..."))
	owner?.remove_filter("blessing_of_light")
	remove_light(owner)

