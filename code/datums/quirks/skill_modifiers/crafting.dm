/datum/quirk/skill_adjuster/crafting
	name = "Crafting"
	desc = "A general skill that represents your character's ability to craft items. The higher your skill in Crafting, the more complex items you can craft."

/datum/quirk/skill_adjuster/crafting/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/crafting/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/crafting)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/crafting, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/carpentry
	name = "Carpentry"
	desc = "Represents your character's ability to craft wooden items. The higher your skill in Carpentry, the faster you can create wooden items and buildings."

/datum/quirk/skill_adjuster/carpentry/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/carpentry/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/carpentry)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/carpentry, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/masonry
	name = "Masonry"
	desc = "Represents your character's ability to craft stone items. The higher your skill in Masonry, the faster you can make stone items and buildings."

/datum/quirk/skill_adjuster/masonry/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/masonry/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/masonry)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/masonry, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/traps
	name = "Trapping"
	desc = "Represents your character's ability to lay traps. The higher your skill in Trapping, the more effective your traps will be and the less likely you are to set them off accidentally."

/datum/quirk/skill_adjuster/traps/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/traps/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/traps)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/traps, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/alchemy
	name = "Alchemy"
	desc = "Represents your character's ability to craft potions. The higher your skill in Alchemy, the better you can identify potions and ingredients."

/datum/quirk/skill_adjuster/alchemy/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/alchemy/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/alchemy)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/alchemy, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/bombs
	name = "Bombcrafting"
	desc = "Represents your character's ability to craft bombs. The higher your skill in Bombcrafting, the better the bombs you can create and the more you can make with your materials."

/datum/quirk/skill_adjuster/bombs/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/bombs/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/bombs)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/bombs, quirk.customization_value, 25, TRUE)
