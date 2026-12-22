/obj/machinery/door/window
	parent_type = /obj/machinery/door/airlock
	name = "interior door"
	desc = "A strong door."
	icon = 'icons/obj/doors/windoor.dmi'
	icon_state = "left"
	health_min_damage = 4
	health_max = 150 //If you change this, consiter changing ../door/window/brigdoor/ health at the bottom of this .dm file
	atom_flags = ATOM_FLAG_NO_TEMP_CHANGE | ATOM_FLAG_CHECKS_BORDER
	pry_mod = 0.5
	open_sound_powered = 'sound/machines/windowdoor.ogg'
	close_sound_powered = 'sound/machines/windowdoor.ogg'
	base_state = "left"
	var/facing = "l"
	open_layer = CLOSED_DOOR_LAYER
	opacity = FALSE
	fill_file = null
	glass_file = null
	animate_panel = FALSE
	autoclose_suppress_on_manual_open = TRUE
	normal_speed_duration = 5 SECONDS

/obj/machinery/door/window/New(newloc, obj/structure/windoor_assembly/assembly)
	..()

	if (assembly && istype(assembly))
		facing = assembly.facing
		switch (assembly.facing)
			if ("l")
				base_state = "left"
			if ("r")
				base_state = "right"

/obj/machinery/door/window/Initialize()
	. = ..()
	glass = TRUE // set after init to avoid sprite issues

/obj/machinery/door/window/update_dir()
	return

/obj/machinery/door/window/proc/shatter(display_message = 1)
	new /obj/item/material/shard(src.loc)
	var/obj/item/stack/cable_coil/CC = new /obj/item/stack/cable_coil(src.loc)
	CC.amount = 2
	var/obj/item/airlock_electronics/ae
	if(!electronics)
		create_electronics()
	ae = electronics
	electronics = null
	ae.dropInto(loc)
	if (operating == DOOR_OPERATING_BROKEN)
		ae.icon_state = "door_electronics_smoked"
		operating = DOOR_OPERATING_NO
	set_density(0)
	playsound(src, "shatter", 70, 1)
	if(display_message)
		visible_message("[src] shatters!")
	qdel(src)

/obj/machinery/door/window/deconstruct(mob/user, moved = FALSE)
	shatter()

/obj/machinery/door/window/CanPass(atom/movable/mover, turf/target, height=0, air_group=0)
	if(istype(mover) && mover.checkpass(PASS_FLAG_GLASS))
		return 1
	if(get_dir(loc, target) & dir) //Make sure looking at appropriate border
		if(air_group) return 0
		return !density
	else
		return 1

/obj/machinery/door/window/CheckExit(atom/movable/mover as mob|obj, turf/target as turf)
	if(istype(mover) && mover.checkpass(PASS_FLAG_GLASS))
		return 1
	if(get_dir(loc, target) == dir)
		return !density
	else
		return 1

/obj/machinery/door/window/on_death()
	shatter()

/obj/machinery/door/window/CanFluidPass(coming_from)
	return !density || ((dir in GLOB.cardinal) && coming_from != dir)

/obj/machinery/door/window/brigdoor
	name = "secure door"
	icon = 'icons/obj/doors/windoor.dmi'
	icon_state = "leftsecure"
	base_state = "leftsecure"
	var/id = null
	health_max = 300
	pry_mod = 0.65
	normal_speed_duration = 2 SECONDS

/obj/machinery/door/window/brigdoor/New(newloc, obj/structure/windoor_assembly/assembly)
	..()

	if (assembly && istype(assembly))
		switch (assembly.facing)
			if ("l")
				base_state = "leftsecure"
			if ("r")
				base_state = "rightsecure"

/obj/machinery/door/window/northleft
	dir = NORTH

/obj/machinery/door/window/eastleft
	dir = EAST

/obj/machinery/door/window/westleft
	dir = WEST

/obj/machinery/door/window/southleft
	dir = SOUTH

/obj/machinery/door/window/northright
	dir = NORTH
	icon_state = "right"
	base_state = "right"
	facing = "r"

/obj/machinery/door/window/eastright
	dir = EAST
	icon_state = "right"
	base_state = "right"
	facing = "r"

/obj/machinery/door/window/westright
	dir = WEST
	icon_state = "right"
	base_state = "right"
	facing = "r"

/obj/machinery/door/window/southright
	dir = SOUTH
	icon_state = "right"
	base_state = "right"
	facing = "r"

/obj/machinery/door/window/brigdoor/northleft
	dir = NORTH

/obj/machinery/door/window/brigdoor/eastleft
	dir = EAST

/obj/machinery/door/window/brigdoor/westleft
	dir = WEST

/obj/machinery/door/window/brigdoor/southleft
	dir = SOUTH

/obj/machinery/door/window/brigdoor/northright
	dir = NORTH
	icon_state = "rightsecure"
	base_state = "rightsecure"
	facing = "r"

/obj/machinery/door/window/brigdoor/eastright
	dir = EAST
	icon_state = "rightsecure"
	base_state = "rightsecure"
	facing = "r"

/obj/machinery/door/window/brigdoor/westright
	dir = WEST
	icon_state = "rightsecure"
	base_state = "rightsecure"
	facing = "r"

/obj/machinery/door/window/brigdoor/southright
	dir = SOUTH
	icon_state = "rightsecure"
	base_state = "rightsecure"
	facing = "r"
