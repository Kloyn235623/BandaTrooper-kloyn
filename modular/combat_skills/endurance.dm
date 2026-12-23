/mob/living/carbon/human/proc/endurance_level()
	return clamp(skills?.get_skill_level(SKILL_ENDURANCE) || 0, SKILL_ENDURANCE_NONE, SKILL_ENDURANCE_MAX)

/mob/living/carbon/human/proc/endurance_health()
	var/base_health = species?.total_health || 200
	if(species?.type != /datum/species/human)
		return base_health
	return base_health * (0.75 + 0.25 * endurance_level())

/mob/living/carbon/human/proc/endurance_crit_threshold()
	if(species?.type != /datum/species/human)
		return HEALTH_THRESHOLD_CRIT
	return -0.5 * endurance_health()

/datum/skill/endurance/set_skill(new_level, mob/living/owner)
	. = ..()
	var/mob/living/carbon/human/human = owner
	if(istype(human) && human.skills?.get_skill(SKILL_ENDURANCE) == src)
		human.updatehealth()
		human.pain?.update_pain_level()

/mob/living/carbon/human/set_skills(skills_path)
	. = ..()
	updatehealth()
	pain?.update_pain_level()
	update_cqc_actions()
