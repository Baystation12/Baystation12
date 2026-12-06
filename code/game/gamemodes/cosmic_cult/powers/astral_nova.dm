/datum/power/cosmic_cult/nova
	name = "Astral Nova"
	desc = " Hurl a large and disruptive blast of astral energy that damages, paralyzes, and draws in everything in its path."
	ability_icon_state = "nova"
	tier = 3
	cooldown = 30 SECONDS

/datum/power/cosmic_cult/nova/can_target(atom/A)
	return TRUE

/datum/power/cosmic_cult/nova/could_target(atom/A)
	return TRUE

/datum/power/cosmic_cult/nova/can_reach(mob/M, atom/A)
	return TRUE

/datum/power/cosmic_cult/nova/execute(datum/cosmic_cultist/cultist, datum/action/cosmic_cult/action)
	var/atom/target = get_target(cultist)
	if (!istype(target))
		return FALSE

	var/true_target = get_edge_target_turf(target, get_dir(usr, target))

	var/obj/cosmic_cult/astral_nova/P = new(get_turf(usr))
	P.firer = usr
	P.target = true_target

	usr.visible_message(
		SPAN_DANGER(SPAN_MALIGN("\The [usr] hurls a blast of astral energy!")),
		SPAN_DANGER(SPAN_MALIGN("You hurl a blast of astral energy!")),
		SPAN_DANGER(SPAN_MALIGN("You hear a large amount of energy collapse into a single point."))
	)

	return TRUE

/obj/cosmic_cult/astral_nova
	name = "astral nova"
	desc = "Oh no."
	icon = 'icons/coscult/ability-nova.dmi'
	icon_state = "vfx"
	pixel_w = -16
	pixel_z = -16
	density = TRUE

	var/mob/firer
	var/atom/target
	var/gravity_pull_range = 4
	var/damage = 20

	var/impacting = FALSE

	plane = EFFECTS_ABOVE_LIGHTING_PLANE
	layer = ABOVE_LIGHTING_LAYER

	var/datum/sound_token/nova_ambience = null

/obj/cosmic_cult/astral_nova/Initialize()
	. = ..()

	set_extension(src, /datum/extension/cosmic_cult/corruptor, TRUE, 1 SECONDS)
	playsound(src.loc, 'sound/coscult/ability-nova-cast.ogg', 75, FALSE, 4, falloff = 4)
	update_icon()
	START_PROCESSING(SSobj, src)
	nova_ambience = GLOB.sound_player.PlayLoopingSound(src, "[type]-ambience", 'sound/coscult/ability-nova-ambient.ogg', volume = 75, range = 10, falloff = 4)

/obj/cosmic_cult/astral_nova/Destroy()
	STOP_PROCESSING(SSobj, src)
	QDEL_NULL(nova_ambience)
	. = ..()

/obj/cosmic_cult/astral_nova/Process()
	step_towards(src, target)
	if (impacting || QDELETED(src))
		return

	for(var/atom/affected in orange(gravity_pull_range, src))
		if (affected == firer)
			continue

		affected.singularity_pull(src, 0)
		if (QDELETED(src))
			return

/obj/cosmic_cult/astral_nova/Bump(atom/atom)
	collided_with(atom)

/obj/cosmic_cult/astral_nova/Bumped(atom/atom)
	collided_with(atom)

/obj/cosmic_cult/astral_nova/proc/collided_with(atom/atom)
	if (firer == atom || impacting || QDELETED(src))
		return

	if (!atom.density)
		return

	impacting = TRUE
	var/turf/impact = get_turf(atom)
	var/glide_time = world.icon_size / glide_size * world.tick_lag
	animate(src, pixel_x = (impact.x - x) * world.icon_size, pixel_y = (impact.y - y) * world.icon_size, time = glide_time)
	addtimer(new Callback(src, PROC_REF(detonate), atom), glide_time)

/obj/cosmic_cult/astral_nova/proc/detonate(atom/atom)
	if (QDELETED(src) || QDELETED(atom))
		return

	impacting = FALSE
	playsound(get_turf(src), 'sound/coscult/ability-nova-impact.ogg', 75, FALSE, 4, falloff = 4)
	cosmic_cult_glare_vfx(atom)

	visible_message(
		SPAN_DANGER(SPAN_MALIGN("\The [src] crashes into \the [atom]!")),
		SPAN_DANGER(SPAN_MALIGN("You hear a large amount of energy crash into something."))
	)

	if (isliving(atom))
		var/mob/living/living = atom
		living.apply_damage(damage, DAMAGE_BURN)
		do_individual_flash(atom, 15)

	qdel(src)

/obj/cosmic_cult/astral_nova/on_update_icon()
	. = ..()

	var/image/positive = overlay_image('icons/coscult/nova.dmi', "pos", plane = NOVA_POSITIVE_PLANE)
	positive.blend_mode = BLEND_ADD
	positive.pixel_x = -96
	positive.pixel_y = -96

	var/image/negative = overlay_image('icons/coscult/nova.dmi', "neg", plane = NOVA_NEGATIVE_PLANE)
	negative.blend_mode = BLEND_ADD
	negative.pixel_x = -96
	negative.pixel_y = -96

	ClearOverlays()
	AddOverlays(list(
		positive,
		negative,
	))
