//There is a better way to do this by just having each quirk use a variable to link each skill
//that way would be much more easy to read and modify
//however, I am not a good coder
//Ideally this works by adjusting skill levels and preventing exceeding a certain level using the existing clamped_adjust_skill_level feature
//That should be the focal point of balance concerns here to prevent combat skills from being too blown up
/datum/quirk/skill_adjuster
	abstract_type = /datum/quirk/skill_adjuster
	quirk_category = QUIRK_SKILLADJUSTER
	customization_type = QUIRK_NUMBER
	customization_placeholder = "Enter number..."

/datum/quirk/skill_adjuster/athletics
	name = "Athletics"
	desc = "A general skill that represents your character's physical fitness. The higher your skill in Athletics, the higher your stamina and energy."

/datum/quirk/skill_adjuster/athletics/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/athletics/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/athletics)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/athletics, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/climbing
	name = "Climbing"
	desc = "Represents your character's ability to scale walls and trees. The higher your skill in Climbing, the faster you can climb and the less damage you'll take while falling."

/datum/quirk/skill_adjuster/climbing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/climbing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/climbing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/climbing, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/reading
	name = "Reading"
	desc = "Represents your character's ability to read and write. Without at least some skill in Reading, you'll be totally unable to read or write."

/datum/quirk/skill_adjuster/reading/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/reading/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/reading)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/reading, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/swimming
	name = "Swimming"
	desc = "Represents your character's ability to swim. The higher your skill in Swimming, the faster you can swim and the less energy you'll use."

/datum/quirk/skill_adjuster/swimming/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/swimming/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/swimming)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/swimming, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/stealing
	name = "Pickpocketing"
	desc = "Represents your character's ability to steal from others. The higher your skill in Pickpocketing, the more likely you are to succeed and the less likely you are to be caught."

/datum/quirk/skill_adjuster/stealing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/stealing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/stealing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/stealing, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/sneaking
	name = "Sneaking"
	desc = "Represents your character's ability to move quietly and unseen. The higher your skill in Sneaking, the better you can hide in shadows."

/datum/quirk/skill_adjuster/sneaking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/sneaking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/sneaking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/sneaking, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/lockpicking
	name = "Lockpicking"
	desc = "Represents your character's ability to pick locks. The higher your skill in Lockpicking, the more easily you can pick locks, and the less likely you are to break your tools."

/datum/quirk/skill_adjuster/lockpicking/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/lockpicking/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/lockpicking)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/lockpicking, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/riding
	name = "Riding"
	desc = "Represents your character's ability to ride animals. The higher your skill in Riding, the less likely you are to be thrown off your mount, and the faster your mounts go."

/datum/quirk/skill_adjuster/riding/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/riding/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/riding)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/riding, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/music
	name = "Music"
	desc = "Represents your character's ability to play musical instruments. The higher your skill in Music, the better you can play. Bards can use higher skills for better effects!"

/datum/quirk/skill_adjuster/music/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/music/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/music)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/music, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/medicine
	name = "Medicine"
	desc = "Represents your character's ability to perform medicine on others. The higher your skill in Medicine, the better you can treat your patients and the faster you can perform surgery."

/datum/quirk/skill_adjuster/medicine/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/medicine/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/medicine)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/medicine, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/sewing
	name = "Sewing"
	desc = "Represents your character's ability to sew. The higher your skill in Sewing, the more complex items you can create, and the faster you can sew."

/datum/quirk/skill_adjuster/sewing/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/sewing/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/sewing)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/sewing, quirk.customization_value, 30, TRUE)

/datum/quirk/skill_adjuster/mending
	name = "Mending"
	desc = "Represents your character's ability to repair damaged clothing and textiles. The higher your skill in Mending, the more severely damaged items you can restore, and the less visible your repairs will be."

/datum/quirk/skill_adjuster/mending/after_job_spawn(datum/job/job)
	. = ..()
	if(!owner || !ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/datum/quirk/skill_adjuster/mending/quirk = owner.get_quirk(/datum/quirk/skill_adjuster/mending)
	H.clamped_adjust_skill_level(/datum/attribute/skill/misc/mending, quirk.customization_value, 30, TRUE)
