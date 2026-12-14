/datum/quirk/skill_adjuster/engineering
	name = "Engineering"
	desc = "Represents your character's ability to craft mechanical items. The higher your skill in Engineering, the more complex items you can create without failure."

/datum/quirk/skill_adjuster/engineering/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/engineering/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/engineering)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/engineering, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/locksmithing
	name = "Locksmithing"
	desc = "Represents your character's ability to craft, repair, and work with locks and their mechanisms."

/datum/quirk/skill_adjuster/locksmithing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/locksmithing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/locksmithing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/locksmithing, quirk.customization_value, 25, TRUE)
