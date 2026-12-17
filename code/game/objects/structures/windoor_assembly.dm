/obj/structure/windoor_assembly
	parent_type = /obj/structure/door_assembly
	name = "windoor assembly"
	icon = 'icons/obj/doors/windoor.dmi'
	icon_state = "l_windoor_assembly01"
	anchored = FALSE
	density = FALSE
	dir = NORTH
	w_class = ITEM_SIZE_NORMAL
	airlock_type = /obj/machinery/door/window

	//Vars to help with the icon's name
	var/facing = "l"	//Does the windoor open to the left or right?
	var/secure = FALSE		//Whether or not this creates a secure windoor

/obj/structure/windoor_assembly/New(newloc, obj/machinery/door/window/windoor)
	..()

	if (windoor && istype(windoor))
		set_dir(windoor.dir)
		facing = windoor.facing
		if (istype(windoor, /obj/machinery/door/window/brigdoor))
			secure = TRUE

/obj/structure/windoor_assembly/CanPass(atom/movable/mover, turf/target, height=0, air_group=0)
	if(istype(mover) && mover.checkpass(PASS_FLAG_GLASS))
		return 1
	if(get_dir(loc, target) == dir) //Make sure looking at appropriate border
		if(air_group) return 0
		return !density
	else
		return 1

/obj/structure/windoor_assembly/CheckExit(atom/movable/mover as mob|obj, turf/target as turf)
	if(istype(mover) && mover.checkpass(PASS_FLAG_GLASS))
		return 1
	if(get_dir(loc, target) == dir)
		return !density
	else
		return 1

/obj/structure/windoor_assembly/use_tool(obj/item/tool, mob/user, list/click_params)
	// Rods - Make assembly secure
	if (istype(tool, /obj/item/stack/material/rods))
		if (state != ASSEMBLY_STATE_FRAME)
			USE_FEEDBACK_FAILURE("\The [src]'s wiring must be removed before you can reinforce it.")
			return TRUE
		if (secure)
			USE_FEEDBACK_FAILURE("\The [src] already has reinforcements installed.")
			return TRUE
		var/obj/item/stack/material/rods/rods = tool
		if (!rods.can_use(4))
			USE_FEEDBACK_STACK_NOT_ENOUGH(rods, 4, "to reinforce \the [src].")
			return TRUE
		user.visible_message(
			SPAN_NOTICE("\The [user] starts reinforcing \the [src] with some [tool.name]."),
			SPAN_NOTICE("You start reinforcing \the [src] with some [tool.name].")
		)
		if (!user.do_skilled(4 SECONDS, SKILL_CONSTRUCTION, src, do_flags = DO_REPAIR_CONSTRUCT) || !user.use_sanity_check(src, tool))
			return TRUE
		if (state != ASSEMBLY_STATE_FRAME)
			USE_FEEDBACK_FAILURE("\The [src]'s wiring must be removed before you can reinforce it.")
			return TRUE
		if (secure)
			USE_FEEDBACK_FAILURE("\The [src] already has reinforcements installed.")
			return TRUE
		if (!rods.use(4))
			USE_FEEDBACK_STACK_NOT_ENOUGH(rods, 4, "to reinforce \the [src].")
			return TRUE
		airlock_type = /obj/machinery/door/window/brigdoor
		secure = TRUE
		update_state()
		user.visible_message(
			SPAN_NOTICE("\The [user] reinforces \the [src] with some [tool.name]."),
			SPAN_NOTICE("You reinforce \the [src] with some [tool.name].")
		)
		return TRUE

	if (istype(tool, /obj/item/stack/material))
		return FALSE

	return ..()


//Rotates the windoor assembly clockwise
/obj/structure/windoor_assembly/verb/revrotate()
	set name = "Rotate Windoor Assembly"
	set category = "Object"
	set src in oview(1)

	if (src.anchored)
		to_chat(usr, "It is fastened to the floor; therefore, you can't rotate it!")
		return 0
	if(src.state != ASSEMBLY_STATE_FRAME)
		update_nearby_tiles(need_rebuild=1) //Compel updates before

	src.set_dir(turn(src.dir, 270))

	if(src.state != ASSEMBLY_STATE_FRAME)
		update_nearby_tiles(need_rebuild=1)

	update_state()
	return

//Flips the windoor assembly, determines whather the door opens to the left or the right
/obj/structure/windoor_assembly/verb/flip()
	set name = "Flip Windoor Assembly"
	set category = "Object"
	set src in oview(1)

	if(src.facing == "l")
		to_chat(usr, "The windoor will now slide to the right.")
		src.facing = "r"
	else
		src.facing = "l"
		to_chat(usr, "The windoor will now slide to the left.")

	update_state()
	return

/obj/structure/windoor_assembly/update_state()
	ClearOverlays()
	switch (state)
		if (ASSEMBLY_STATE_FRAME, ASSEMBLY_STATE_WIRED)
			density = FALSE
			icon_state = "[facing]_[secure ? "secure_" : ""]windoor_assembly0[state+1]"
		if (ASSEMBLY_STATE_CIRCUIT)
			density = TRUE
			if (facing == "l")
				icon_state = "left[secure ? "secure" : ""]closed"
			else
				icon_state = "right[secure ? "secure" : ""]closed"

	var/final_name = ""
	switch (state)
		if(0)
			if (anchored)
				final_name = "secured "
		if(1)
			final_name = "wired "
		if(2)
			final_name = "near finished "
	if (secure)
		final_name += "reinforced windoor assembly"
	else
		final_name += "windoor assembly"
	SetName(final_name)
