/datum/quirk/skill_adjuster/cooking
	name = "Cooking"
	desc = "Represents your character's ability to cook food. The higher your skill in Cooking, the better the food you can cook and the more you can make with your ingredients."

/datum/quirk/skill_adjuster/cooking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/cooking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/cooking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/preparation
	name = "Preparation"
	desc = "Represents your character's ability to prepare raw ingredients for cooking, trimming, peeling, chopping, portioning."

/datum/quirk/skill_adjuster/preparation/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/preparation/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/preparation)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/preparation, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/baking
	name = "Baking"
	desc = "Represents your character's ability to bake breads, pastries, and other oven-cooked goods."

/datum/quirk/skill_adjuster/baking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/baking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/baking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/baking, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/confectionery
	name = "Confectionery"
	desc = "Represents your character's ability to work with sugar, chocolate, and other sweet ingredients."

/datum/quirk/skill_adjuster/confectionery/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/confectionery/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/confectionery)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/confectionery, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/grilling
	name = "Grilling"
	desc = "Represents your character's ability to cook over open flame."

/datum/quirk/skill_adjuster/grilling/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/grilling/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/grilling)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/grilling, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/fine_cuisine
	name = "Fine Cuisine"
	desc = "Represents your character's mastery of elevated cookery, precise technique, rare ingredients, and dishes fit for noble tables."

/datum/quirk/skill_adjuster/fine_cuisine/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/fine_cuisine/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/fine_cuisine)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/fine_cuisine, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/preservation
	name = "Preservation"
	desc = "Represents your character's knowledge of curing, salting, smoking, and pickling."

/datum/quirk/skill_adjuster/preservation/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/preservation/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/preservation)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/preservation, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/brewing
	name = "Brewing"
	desc = "Represents your character's ability to ferment grains and honey into ales, meads, and simple beers."

/datum/quirk/skill_adjuster/brewing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/brewing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/brewing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/brewing, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/winemaking
	name = "Winemaking"
	desc = "Represents your character's ability to produce wine from fruit and grape."

/datum/quirk/skill_adjuster/winemaking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/winemaking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/winemaking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/winemaking, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/distilling
	name = "Distilling"
	desc = "Represents your character's ability to distill fermented liquids into spirits and liquors."

/datum/quirk/skill_adjuster/distilling/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/distilling/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/distilling)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/distilling, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/cheesemaking
	name = "Cheesemaking"
	desc = "Represents your character's ability to produce cheese from milk and curds."

/datum/quirk/skill_adjuster/cheesemaking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/cheesemaking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/cheesemaking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/cooking/cheesemaking, quirk.customization_value, 25, TRUE)

