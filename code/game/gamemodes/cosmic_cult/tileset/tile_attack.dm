/obj/cosmic_cult/tile_attack
	name = "cascading energy"
	desc = "A malign light pours forth from within."
	icon = 'icons/coscult/tile-attacks.dmi'
	icon_state = null
	anchored = TRUE

	var/obj/cosmic_cult/tile_attack_visual/visual
	var/obj/cosmic_cult/tile_attack_visual_emissive/emissive
	var/spawned_at
	var/damage_window_begins_at = 0.6 SECONDS
	var/damage_window_ends_at = 1.6 SECONDS

/obj/cosmic_cult/tile_attack/Initialize()
	. = ..()

	spawned_at = world.time

	playsound(src.loc, 'sound/coscult/cosmic-detonate.ogg', 75, FALSE)

	visual = new
	emissive = new

	animate(visual, icon_state = "vfx-1", time = 6)
	animate(icon_state = "vfx-2", time = 7)

	animate(emissive, icon_state = "vfx-1", time = 6)
	animate(icon_state = "vfx-2", time = 7)

	add_vis_contents(visual)
	add_vis_contents(emissive)

	addtimer(new Callback(src, PROC_REF(damage_targets_on_tile)), damage_window_begins_at)

	QDEL_IN(src, 3 SECONDS)

/obj/cosmic_cult/tile_attack/Destroy()
	. = ..()

	QDEL_NULL(visual)
	QDEL_NULL(emissive)

/obj/cosmic_cult/tile_attack/proc/deal_damage(mob/living/target)
	if (istype(target, /mob/living/simple_animal/colossus))
		return

	target.visible_message(
		SPAN_DANGER(SPAN_MALIGN("\The [target] gets caught by the wave of energy!")),
		SPAN_DANGER(SPAN_MALIGN("You get caught by the wave of energy!")),
	)
	target.apply_damage(20, DAMAGE_BURN)

/obj/cosmic_cult/tile_attack/proc/damage_targets_on_tile()
	for(var/mob/living/target in get_turf(src))
		deal_damage(target)

/obj/cosmic_cult/tile_attack/Crossed(O)
	. = ..()
	var/mob/living/target = O
	if (!istype(target))
		return

	if (!(spawned_at + damage_window_begins_at <= world.time && spawned_at + damage_window_ends_at >= world.time))
		return

	deal_damage(target)

/obj/cosmic_cult/tile_attack_visual
	icon = 'icons/coscult/tile-attacks.dmi'
	icon_state = null
	mouse_opacity = MOUSE_OPACITY_UNCLICKABLE
	vis_flags = VIS_INHERIT_PLANE | VIS_INHERIT_LAYER

/obj/cosmic_cult/tile_attack_visual_emissive
	icon = 'icons/coscult/tile-attacks.dmi'
	icon_state = null
	mouse_opacity = MOUSE_OPACITY_UNCLICKABLE
	vis_flags = VIS_INHERIT_LAYER
	appearance_flags = EMISSIVE_APPEARANCE_FLAGS
	plane = EMISSIVE_PLANE
	blend_mode = BLEND_OVERLAY

/obj/cosmic_cult/tile_attack_visual_emissive/Initialize()
	. = ..()
	color = GLOB.emissive_color
