#define COLOSSUS_STATE_NORMAL "normal"
#define COLOSSUS_STATE_SUNDER "sunder"
#define COLOSSUS_STATE_DEAD "dead"
#define COLOSSUS_STATE_HIBERNATING "hibernating"

/mob/living/simple_animal/colossus
	name = "entropic colossus"
	desc = "A colossal monstrosity wrought of malign plating."
	icon = 'icons/coscult/cosmic-colossus.dmi'
	icon_state = null
	pixel_z = -16
	pixel_w = -16
	mob_size = MOB_LARGE
	mob_push_flags = ALLMOBS
	mob_flags = MOB_FLAG_UNPINNABLE
	a_intent = I_HURT
	hud_type = /datum/hud

	min_gas = null
	max_gas = null
	minbodytemp = 0
	meat_type = null
	meat_amount = 0
	bone_material = null
	bone_amount = 0
	skin_material = null
	skin_amount = 0

	pass_flags = PASS_FLAG_TABLE

	var/datum/sound_token/colossus_ambience = null
	natural_weapon = /obj/item/natural_weapon/colossus

	var/appearance_state = COLOSSUS_STATE_NORMAL
	var/sunder_radius = 5
	var/sunder_wait = 0.5 SECONDS
	var/slumber_duration = 30 SECONDS
	var/slumber_timer

/mob/living/simple_animal/colossus/Initialize()
	. = ..()
	update_icon()
	colossus_ambience = GLOB.sound_player.PlayLoopingSound(src, "[type]-ambience", 'sound/coscult/colossus-ambience.ogg', volume = 100, range = 18, falloff = 2)

	mind_initialize()
	var/datum/cosmic_cultist/cultist = new(src.mind, FALSE)
	cultist.grant_power(/datum/power/cosmic_cult/ingress/colossus)
	cultist.grant_power(/datum/power/cosmic_cult/sunder)
	cultist.grant_power(/datum/power/cosmic_cult/slumber)

/mob/living/simple_animal/colossus/Destroy()
	QDEL_NULL(colossus_ambience)
	return ..()

/mob/living/simple_animal/colossus/on_update_icon()
	ClearOverlays()

	switch (appearance_state)
		if (COLOSSUS_STATE_NORMAL)
			set_light(4, 2, "#42a4ae")
			AddOverlays(list(
				overlay_image(icon, "vfx-bg"),
				emissive_appearance(icon, "vfx-bg"),
				overlay_image(icon, "colossus"),
				emissive_blocker(icon, "colossus"),
				overlay_image(icon, "vfx-fg"),
				emissive_appearance(icon, "vfx-fg")
			))
		if (COLOSSUS_STATE_SUNDER)
			set_light(4, 2, "#42a4ae")
			AddOverlays(list(
				overlay_image(icon, "attacking"),
			))
		if (COLOSSUS_STATE_DEAD)
			set_light(0)
			AddOverlays(list(
				overlay_image(icon, "dead"),
			))
		if (COLOSSUS_STATE_HIBERNATING)
			set_light(2, 4, "#42a4ae")
			AddOverlays(list(
				overlay_image(icon, "hibernate"),
				emissive_appearance(icon, "hibernate"),
			))

/mob/living/simple_animal/colossus/can_fall(anchor_bypass = FALSE, turf/location_override = loc)
	return !HAS_FLAGS(pass_flags, PASS_FLAG_TABLE)

/mob/living/simple_animal/colossus/can_overcome_gravity()
	return HAS_FLAGS(pass_flags, PASS_FLAG_TABLE)

/mob/living/simple_animal/colossus/death(gibbed, deathmessage, show_dead_message)
	appearance_state = COLOSSUS_STATE_DEAD
	if (slumber_timer)
		anchored = FALSE
		deltimer(slumber_timer)
	. = ..()

/mob/living/simple_animal/colossus/rejuvenate()
	appearance_state = COLOSSUS_STATE_NORMAL
	. = ..()

/mob/living/simple_animal/colossus/proc/switch_appearance_state(state)
	appearance_state = state
	update_icon()

/mob/living/simple_animal/colossus/proc/sunder_to(target)
	var/location = get_turf(target)

	forceMove(location)
	do_cascade(location)
	anchored = TRUE
	facedir(SOUTH)
	switch_appearance_state(COLOSSUS_STATE_SUNDER)
	cosmic_cult_colossus_attack(location)
	sleep(14)
	switch_appearance_state(COLOSSUS_STATE_NORMAL)
	anchored = FALSE

/mob/living/simple_animal/colossus/proc/do_cascade(turf/location)
	set waitfor = FALSE

	sleep(sunder_wait)

	new /obj/cosmic_cult/tile_attack(location)
	visible_message(
		SPAN_DANGER(SPAN_MALIGN("\the [src] unleashes a cascade of malign energy!")),
		SPAN_DANGER(SPAN_MALIGN("You unleash a cascade of malign energy!")),
		SPAN_DANGER(SPAN_MALIGN("You hear a wave of detonations approaching you.")),
	)

	sleep(sunder_wait)

	for (var/radius in 1 to sunder_radius)
		for (var/turf/turf as anything in RANGE_TURFS(location, radius) - RANGE_TURFS(location, radius-1))
			new /obj/cosmic_cult/tile_attack(turf)

		sleep(sunder_wait)

/mob/living/simple_animal/colossus/proc/do_slumber()
	visible_message(
		SPAN_DANGER(SPAN_MALIGN("\the [src] slumps to the ground in deep slumber.")),
		SPAN_DANGER(SPAN_MALIGN("You slump to the ground in deep slumber.")),
		SPAN_DANGER(SPAN_MALIGN("You hear massive, hollow stone laying against the ground.")),
	)

	switch_appearance_state(COLOSSUS_STATE_HIBERNATING)
	slumber_timer = addtimer(new Callback(src, PROC_REF(exit_slumber)), slumber_duration, TIMER_STOPPABLE | TIMER_UNIQUE)
	anchored = TRUE

/mob/living/simple_animal/colossus/proc/exit_slumber()
	switch_appearance_state(COLOSSUS_STATE_NORMAL)
	anchored = FALSE
	cosmic_cult_glare_vfx(get_turf(src))

/mob/living/simple_animal/colossus/get_overhead_text_x_offset()
	return 16

/mob/living/simple_animal/colossus/get_overhead_text_y_offset()
	return 32

/obj/item/natural_weapon/colossus
	name = "malign fists"
	attack_verb = list("smashed", "crushed", "pummeled")
	force = 20

	hitsound = 'sound/coscult/cosmic-sword-hit.ogg'
	hit_miss_sound = 'sound/coscult/cosmic-weapon-swing.ogg'
	hit_glance_sound = 'sound/coscult/cosmic-sword-glance.ogg'
	hit_sounds_override_target = TRUE

	var/knockback_strength = 8
	var/knockback_speed = 1
	var/structural_bonus = 2

/obj/item/natural_weapon/colossus/before_apply_hit_effect(atom/target, user)
	cosmic_cult_hit_vfx(target)

/obj/item/natural_weapon/colossus/apply_hit_effect(mob/living/target, mob/living/user, hit_zone)
	. = ..()
	if (!. || target.anchored)
		return
	if (target.mob_size > MOB_MEDIUM)
		return
	target.throw_at(get_edge_target_turf(target, get_dir(user, target)), knockback_strength, knockback_speed, user)

/obj/item/natural_weapon/colossus/use_before(atom/target, mob/living/user, click_params) // copied from the entropic blade because incompatible parent types. woe is me
	if (ismob(target) || (user.a_intent != I_HURT))
		return ..()
	if (!istype(target, /obj/structure) && !istype(target, /obj/machinery) && !istype(target, /turf/simulated/wall))
		return ..()
	var/old_force = force
	force *= structural_bonus
	. = target.use_weapon(src, user, click_params)
	force = old_force
	if (!.)
		return ..()

#undef COLOSSUS_STATE_NORMAL
#undef COLOSSUS_STATE_SUNDER
#undef COLOSSUS_STATE_DEAD
#undef COLOSSUS_STATE_HIBERNATING
