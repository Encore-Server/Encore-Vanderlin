/datum/quirk/skill_adjuster/blacksmithing
	name = "Blacksmithing"
	desc = "Represents your character's ability to craft metal items. The higher your skill in Blacksmithing, the more complex items you can create, and the better the resulting quality, up to Masterwork."

/datum/quirk/skill_adjuster/blacksmithing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/blacksmithing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/blacksmithing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/blacksmithing, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/weaponsmithing
	name = "Weaponsmithing"
	desc = "Represents your character's ability to craft metal weapons. The higher your skill in Weaponsmithing, the more complex weapons you can create, and the better the resulting quality, up to Masterwork."

/datum/quirk/skill_adjuster/weaponsmithing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/weaponsmithing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/weaponsmithing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/weaponsmithing, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/armorsmithing
	name = "Armorsmithing"
	desc = "Represents your character's ability to craft metal armor. The higher your skill in Armorsmithing, the more complex armor you can create, and the better the resulting quality, up to Masterwork."

/datum/quirk/skill_adjuster/armorsmithing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/armorsmithing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/armorsmithing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/armorsmithing, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/smelting
	name = "Smelting"
	desc = "Represents your character's ability to smelt metal into ingots. The higher your skill in Smelting, the better the ingots you create, which affect the quality of the resulting item."

/datum/quirk/skill_adjuster/smelting/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/smelting/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/smelting)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/smelting, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/weapon_repair
	name = "Weapon Repair"
	desc = "Represents your character's ability to maintain and restore damaged weapons."

/datum/quirk/skill_adjuster/weapon_repair/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/weapon_repair/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/weapon_repair)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/weapon_repair, quirk.customization_value, 25, TRUE)

/datum/quirk/skill_adjuster/armor_repair
	name = "Armor Repair"
	desc = "Represents your character's ability to maintain and restore damaged armor."

/datum/quirk/skill_adjuster/armor_repair/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/armor_repair/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/armor_repair)
	H.clamped_adjust_skill_level(/datum/attribute/skill/craft/armor_repair, quirk.customization_value, 25, TRUE)
