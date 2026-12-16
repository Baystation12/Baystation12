/obj/cosmic_cult/rift
	name = "malign rift"
	desc = "A malign light pours forth from within."
	icon = 'icons/coscult/cosmic-rift.dmi'
	icon_state = "base"
	anchored = TRUE
	health_max = 300
	health_min_damage = 5

/obj/cosmic_cult/rift/Initialize()
	. = ..()
	update_icon()
	set_light(2, 2, "#42a4ae")
	set_extension(src, /datum/extension/cosmic_cult/corruptor)

/obj/cosmic_cult/rift/on_update_icon()
	ClearOverlays()
	AddOverlays(list(
		overlay_image(icon, "vfx"),
		emissive_appearance(icon, "vfx")
	))

/obj/cosmic_cult/rift/post_health_change(health_mod, prior_health, damage_type)
	if (health_mod > 0 || health_dead())
		return

	var/initial_damage_percentage = Percent(get_max_health() - prior_health, get_max_health(), 0)
	var/damage_percentage = get_damage_percentage()
	if (damage_percentage >= 75 && initial_damage_percentage < 75)
		cosmic_cult_shockwave_vfx_small(src)
		visible_message(SPAN_MALIGN("\The [src] looks like it's about to collapse in on itself!"))
	else if (damage_percentage >= 50 && initial_damage_percentage < 50)
		cosmic_cult_shockwave_vfx_small(src)
		visible_message(SPAN_MALIGN("\The [src] frays at the edges!" ))
	else if (damage_percentage >= 25 && initial_damage_percentage < 25)
		cosmic_cult_shockwave_vfx_small(src)
		visible_message(SPAN_MALIGN("\The [src] warps uneasily!" ))

/obj/cosmic_cult/rift/on_death()
	..()
	cosmic_cult_shockwave_vfx(src)
	cosmic_cult_generic_vfx(src)
	qdel(src)

/obj/cosmic_cult/rift/attack_hand(mob/living/user)
	set waitfor = FALSE

	if (!is_cosmic_cultist(user))
		to_chat(user, SPAN_CLASS("malign", "You reach out to [src]. You feel like you lost something."))
		return

	var/datum/cosmic_cultist/cultist = user.mind.cosmic_cultist
	if (cultist.has_been_empowered)
		to_chat(user, SPAN_CLASS("malign", "You've already sought empowerment."))
		return

	to_chat(user, SPAN_CLASS("malign", "You reach out to \the [src]..."))
	if (!do_after(user, 20 SECONDS, src, DO_PUBLIC_UNIQUE))
		return

	to_chat(user, SPAN_CLASS("malign", "Entropy flows through your body."))
	cosmic_cult_generic_vfx(user)
	cultist.empower()
	qdel(src)
