/datum/quirk/skill_adjuster
	abstract_type = /datum/quirk/skill_adjuster
	quirk_category = QUIRK_SKILLADJUSTER

/datum/quirk/skill_adjuster/athletics
	name = "Athletics"
	desc = "A general skill that represents your character's physical fitness. The higher your skill in Athletics, the higher your stamina and energy."
	customization_type = QUIRK_NUMBER

/datum/quirk/skill_adjuster/athletics/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/athletics/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/athletics)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/athletics, quirk.customization_value, 60, TRUE)
