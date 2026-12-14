/datum/quirk/skill_adjuster/mining
	name = "Mining"
	desc = "Represents your character's ability to mine. The higher your skill in Mining, the faster you can mine and the more materials you can get from veins."

/datum/quirk/skill_adjuster/mining/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/mining/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/mining)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/mining, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/farming
	name = "Farming"
	desc = "Represents your character's ability to farm. The higher your skill in Farming, the more you know about a seed, fertilizer, etc. by examining them."

/datum/quirk/skill_adjuster/farming/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/farming/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/farming)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/farming, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/taming
	name = "Taming"
	desc = "Represents your character's ability to tame animals. The higher your skill in Taming, the more dangerous animals you can tame and the more effective you will be at taming them."

/datum/quirk/skill_adjuster/taming/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/taming/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/taming)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/taming, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/fishing
	name = "Fishing"
	desc = "Represents your character's ability to fish. The higher your skill in Fishing, the better the fish you can catch and the faster you can catch them."

/datum/quirk/skill_adjuster/fishing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/fishing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/fishing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/fishing, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/butchering
	name = "Butchering"
	desc = "Represents your character's ability to butcher animals. The higher your skill in Butchering, the more meat and materials you can get from animals."

/datum/quirk/skill_adjuster/butchering/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/butchering/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/butchering)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/butchering, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/lumberjacking
	name = "Lumberjacking"
	desc = "Represents your character's ability to chop down trees and split logs. The higher your skill in Lumberjacking, the more efficient you are at splitting logs."

/datum/quirk/skill_adjuster/lumberjacking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/lumberjacking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/lumberjacking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/lumberjacking, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/mathematics
	name = "Mathematics"
	desc = "Represents your character's ability to do math. The higher your skill in Mathematics, the more complex math you can do and the faster you can do it."

/datum/quirk/skill_adjuster/mathematics/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/mathematics/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/mathematics)
	H.clamped_adjust_skill_level(/datum/attribute/skill/labor/mathematics, quirk.customization_value, 25, TRUE)
