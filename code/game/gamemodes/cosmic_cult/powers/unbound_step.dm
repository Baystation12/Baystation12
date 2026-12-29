/datum/power/cosmic_cult/unbound_step
	name = "Unbound Step"
	desc = "You move relative only to the starless black - your movement is no longer affected by gravity.."
	ability_icon_state = "step"
	tier = 2
	passive = TRUE

/datum/power/cosmic_cult/unbound_step/apply_to_body(mob/living/body)
	body.gravity_affected = FALSE

/datum/power/cosmic_cult/unbound_step/remove_from_body(mob/living/body)
	body.gravity_affected = TRUE
