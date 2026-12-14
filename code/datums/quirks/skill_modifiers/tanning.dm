/datum/quirk/skill_adjuster/tanning
	name = "Skincrafting"
	desc = "Represents your character's ability to process and use animal hide. The higher your skill in Skincrafting, the more leather you can create and the more you can make with it."

/datum/quirk/skill_adjuster/tanning/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/tanning/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/tanning)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/tanning, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/patching
	name = "Hide Patching"
	desc = "Represents your character's ability to repair damaged leather and hide goods. The higher your skill in Hide Patching, the more heavily damaged leatherwork you can restore, and the cleaner your patches will blend."

/datum/quirk/skill_adjuster/patching/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/patching/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/patching)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/patching, quirk.customization_value, 25, TRUE)
