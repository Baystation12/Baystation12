/datum/power/cosmic_cult/sunder
	name = "Entropic Sunder"
	desc = " Warp to the target location and unleash a cascading detonation of malign energy."
	ability_icon_state = "sunder"
	tier = 67
	cooldown = 18 SECONDS

/datum/power/cosmic_cult/sunder/can_target(atom/A)
	return TRUE

/datum/power/cosmic_cult/sunder/could_target(atom/A)
	return TRUE

/datum/power/cosmic_cult/sunder/can_reach(mob/M, atom/A)
	return has_clear_path(M, A)

/datum/power/cosmic_cult/sunder/execute(datum/cosmic_cultist/cultist, datum/action/cosmic_cult/action)
	var/mob/living/simple_animal/colossus/colossus = cultist.owning_mind.current

	var/atom/target = get_target(cultist)
	if (!istype(target))
		return FALSE

	colossus.sunder_to(target)

	return TRUE
