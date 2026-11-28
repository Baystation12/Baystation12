/obj/cosmic_cult/vfx/colossus_attack
	icon = 'icons/coscult/ability-colossus-sunder.dmi'
	icon_state = "vfx"
	duration = 15
	pixel_w = -32
	pixel_z = -14
	plane = EFFECTS_ABOVE_LIGHTING_PLANE
	layer = ABOVE_LIGHTING_LAYER

/proc/cosmic_cult_colossus_attack(loc)
	new /obj/cosmic_cult/vfx/colossus_attack(loc)
