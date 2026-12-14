/datum/quirk/skill_adjuster/knives
	name = "Knife-fighting"
	desc = "Represents your character's ability to fight with knives and short blades. The higher your skill in Knife-fighting, the more accurate you'll be with knives and the better you'll be at parrying with them."
	point_value = 1

/datum/quirk/skill_adjuster/knives/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/knives/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/knives)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/swords
	name = "Sword-fighting"
	desc = "Represents your character's ability to fight with swords and long blades. The higher your skill in Sword-fighting, the more accurate you'll be with swords and the better you'll be at parrying with them."
	point_value = 1

/datum/quirk/skill_adjuster/swords/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/swords/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/swords)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/polearms
	name = "Polearms"
	desc = "Represents your character's ability to fight with polearms and spears. The higher your skill in Polearms, the more accurate you'll be with polearms and the better you'll be at parrying with them."
	point_value = 1

/datum/quirk/skill_adjuster/polearms/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/polearms/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/polearms)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/axesmaces
	name = "Axes & Maces"
	desc = "Represents your character's ability to fight with axes and maces. The higher your skill in Axes & Maces, the more accurate you'll be with axes and maces and the better you'll be at parrying with them."
	point_value = 1

/datum/quirk/skill_adjuster/axesmaces/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/axesmaces/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/axesmaces)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/whipsflails
	name = "Whips & Flails"
	desc = "Represents your character's ability to fight with whips and flails. The higher your skill in Whips & Flails, the more accurate you'll be with whips and flails and the better you'll be at parrying with them."
	point_value = 1

/datum/quirk/skill_adjuster/whipsflails/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/whipsflails/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/whipsflails)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/bows
	name = "Archery"
	desc = "Represents your character's ability to fight with bows and arrows. The higher your skill in Archery, the more accurate you'll be with bows."
	point_value = 1

/datum/quirk/skill_adjuster/bows/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/bows/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/bows)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/bows, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/crossbows
	name = "Crossbows"
	desc = "Represents your character's ability to fight with crossbows. The higher your skill in Crossbows, the more accurate you'll be with crossbows."
	point_value = 1

/datum/quirk/skill_adjuster/crossbows/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/crossbows/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/crossbows)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/firearms
	name = "Firearms"
	desc = "Represents your character's ability to fight with firearms. The higher your skill in Firearms, the more accurate you'll be with firearms."
	point_value = 1

/datum/quirk/skill_adjuster/firearms/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/firearms/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/firearms)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/firearms, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/wrestling
	name = "Wrestling"
	desc = "Represents your character's ability to grab and wrestle people. The higher your skill in Wrestling, the harder it will be to escape your grabs."
	point_value = 1

/datum/quirk/skill_adjuster/wrestling/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/wrestling/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/wrestling)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/wrestling, quirk.customization_value, 10, TRUE)

/datum/quirk/skill_adjuster/unarmed
	name = "Fist-fighting"
	desc = "Represents your character's ability to fight unarmed. The higher your skill in Fist-fighting, the more accurate you'll be with your fists and the better you'll be at parrying."
	point_value = 1

/datum/quirk/skill_adjuster/unarmed/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/unarmed/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/unarmed)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/unarmed, quirk.customization_value, 10, TRUE)

/datum/quirk/skill_adjuster/shields
	name = "Shields"
	desc = "Represents your character's ability to defend yourself with shields. The higher your skill in Shields, the easier it will be to block with them."
	point_value = 1

/datum/quirk/skill_adjuster/shields/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/shields/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/shields)
	H.clamped_adjust_skill_level(/datum/attribute/skill/combat/shields, quirk.customization_value, 10, TRUE)
