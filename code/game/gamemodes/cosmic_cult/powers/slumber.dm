/datum/power/cosmic_cult/slumber
	name = "Slumber Shell"
	desc = " Slumber your body for a period of time to regenerate integrity. Must be done on stable ground."
	ability_icon_state = "slumber"
	tier = 67
	cooldown = 120 SECONDS

/datum/power/cosmic_cult/slumber/execute(datum/cosmic_cultist/cultist, datum/action/cosmic_cult/action)
	var/mob/living/simple_animal/colossus/colossus = cultist.owning_mind.current
	colossus.do_slumber()
	return TRUE
