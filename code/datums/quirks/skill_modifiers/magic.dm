/datum/quirk/skill_adjuster/magic
	name = "Arcane Magic"
	desc = "Represents your character's ability to perform arcyne magic. The higher your skill in Arcyne Magic, the more powerful your arcyne magic will be and you'll have access to more spells."
	point_value = 3
	incompatible_quirks = list(
	/datum/quirk/skill_adjuster/magic/holy,
	/datum/quirk/skill_adjuster/magic/blood,
	/datum/quirk/skill_adjuster/magic/druidic
	)

/datum/quirk/skill_adjuster/magic/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/magic/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/magic)
	H.clamped_adjust_skill_level(/datum/attribute/skill/magic/arcane, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/magic/holy
	name = "Holy Magic"
	desc = "Represents your character's ability to perform divine magic. The higher your skill in Miracles, the more powerful your divine magic will be."
	incompatible_quirks = list(
	/datum/quirk/skill_adjuster/magic,
	/datum/quirk/skill_adjuster/magic/blood,
	/datum/quirk/skill_adjuster/magic/druidic
	)

/datum/quirk/skill_adjuster/magic/holy/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/magic/holy/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/magic/holy)
	H.clamped_adjust_skill_level(/datum/attribute/skill/magic/holy, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/magic/blood
	name = "Blood Magic"
	desc = "Represents your character's ability to perform HERETICAL blood magic. The higher your skill in Blood Sorcery, the more powerful your blood magic will be."
	incompatible_quirks = list(
	/datum/quirk/skill_adjuster/magic,
	/datum/quirk/skill_adjuster/magic/holy,
	/datum/quirk/skill_adjuster/magic/druidic
	)

/datum/quirk/skill_adjuster/magic/blood/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/magic/blood/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/magic/blood)
	H.clamped_adjust_skill_level(/datum/attribute/skill/magic/blood, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/magic/druidic
	name = "Druidic Magic"
	desc = "Represents your character's ability to perform druidic magic. The higher your skill in Druidic Trickery, the more powerful your druidic magic will be."
	incompatible_quirks = list(
	/datum/quirk/skill_adjuster/magic,
	/datum/quirk/skill_adjuster/magic/holy,
	/datum/quirk/skill_adjuster/magic/blood
	)

/datum/quirk/skill_adjuster/magic/druidic/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/magic/druidic/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/magic/druidic)
	H.clamped_adjust_skill_level(/datum/attribute/skill/magic/druidic, quirk.customization_value, 30, TRUE)
