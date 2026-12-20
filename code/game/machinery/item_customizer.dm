/obj/machinery/item_customizer
	name = "item customizer"
	desc = "Renames and redescribes whatever is placed inside. Can also dispense blank stock to work on."
	icon = 'icons/obj/machines/biogenerator.dmi'
	icon_state = "biogen"
	anchored = TRUE
	density = TRUE
	var/obj/item/held
	var/static/list/next_spawn_time = list()
	var/static/list/spawn_counts = list()

/obj/machinery/item_customizer/Destroy()
	if(held)
		held.dropInto(loc)
	return ..()

/obj/machinery/item_customizer/Exited(atom/movable/am, atom/new_loc)
	..()
	if(am == held)
		held = null
		SSnano.update_uis(src)

/obj/machinery/item_customizer/use_tool(obj/item/O, mob/living/user, list/click_params)
	if((. = ..()))
		return
	if(held)
		to_chat(user, SPAN_WARNING("\The [src] is already holding \the [held]."))
	else if(user.unEquip(O, src))
		held = O
		to_chat(user, SPAN_NOTICE("You put \the [O] in \the [src]."))
		SSnano.update_uis(src)
	return TRUE

/obj/machinery/item_customizer/interface_interact(mob/user)
	ui_interact(user)
	return TRUE

/obj/machinery/item_customizer/ui_interact(mob/user, ui_key = "main", datum/nanoui/ui = null, force_open = 1)
	user.set_machine(src)
	var/list/data = list()
	data["loaded"] = !!held
	data["src"] = "\ref[src]"
	if(held)
		data["name"] = form_text(held.name)
		data["desc"] = form_text(held.desc)

	ui = SSnano.try_update_ui(user, src, ui_key, ui, data, force_open)
	if(!ui)
		ui = new(user, src, ui_key, "item_customizer.tmpl", "Item Customizer", 440, 320)
		ui.set_initial_data(data)
		ui.open()

/obj/machinery/item_customizer/OnTopic(mob/user, href_list)
	switch(href_list["action"])
		if("apply")
			if(!held)
				return TOPIC_REFRESH
			// unchanged fields are skipped so long stock text is not truncated
			if(href_list["newname"] != form_text(held.name))
				var/new_name = sanitizeSafe(href_list["newname"], MAX_LNAME_LEN)
				if(new_name)
					to_chat(user, SPAN_NOTICE("You rename \the [held] to '[new_name]'."))
					held.SetName(new_name)
			if(href_list["newdesc"] != form_text(held.desc))
				var/new_desc = sanitize(href_list["newdesc"], MAX_DESC_LEN)
				if(new_desc)
					held.desc = new_desc
		if("eject")
			if(held)
				held.dropInto(loc)
		if("spawn")
			spawn_item(user)
	return TOPIC_REFRESH

/obj/machinery/item_customizer/proc/form_text(text)
	return html_decode(strip_improper(text || ""))

// input() sleeps: the user may have left, or an item been inserted
/obj/machinery/item_customizer/proc/can_still_spawn(mob/user)
	return !QDELETED(src) && !held && CanUseTopic(user) == STATUS_INTERACTIVE

/obj/machinery/item_customizer/proc/spawn_item(mob/user)
	if(held || is_on_cooldown(user))
		return
	var/search = input(user, "Search for an item by name or type:", name) as null|text
	if(!search || !can_still_spawn(user))
		return
	var/list/matches = list()
	var/list/spawnable = get_spawnable_items()
	for(var/label in spawnable)
		if(findtext(label, search))
			matches[label] = spawnable[label]
	if(!length(matches))
		to_chat(user, SPAN_WARNING("No matching items."))
		return
	var/choice = input(user, "Spawn which item?", name) as null|anything in matches
	// rechecked: several prompts can be open at once
	if(!choice || !can_still_spawn(user) || is_on_cooldown(user))
		return
	// set before new(), so discarded spawns are throttled too
	next_spawn_time[user.ckey] = world.time + 30 SECONDS
	var/path = matches[choice]
	var/obj/item/spawned = new path(src)
	if(QDELETED(spawned) || spawned.loc != src)
		return
	// kits, holsters and PDAs can arrive preloaded with blocked items
	for(var/atom/part as anything in spawned.GetAllContents())
		if(is_path_in_list(part.type, get_blocked_roots()))
			to_chat(user, SPAN_WARNING("\The [spawned] contains a restricted item and was discarded."))
			qdel(spawned)
			return
	held = spawned
	spawn_counts[user.ckey] += 1
	if(spawn_counts[user.ckey] == 11)
		log_and_message_admins("has spawned more than 10 items from item customizers this round.", user)

/obj/machinery/item_customizer/proc/is_on_cooldown(mob/user)
	var/wait = next_spawn_time[user.ckey] - world.time
	if(wait <= 0)
		return FALSE
	to_chat(user, SPAN_WARNING("You can spawn another item in [ceil(wait / (1 SECOND))] second\s."))
	return TRUE

/obj/machinery/item_customizer/proc/get_blocked_roots()
	var/static/list/roots = list(
		// ranged and thrown weapons
		/obj/item/gun,
		/obj/item/projectile,
		/obj/item/grenade,
		/obj/item/plastique,
		/obj/item/flamethrower,
		/obj/item/material/star,
		/obj/item/material/harpoon,
		/obj/item/mech_equipment/mounted_system/taser,
		/obj/item/mech_equipment/mounted_system/flamethrower,
		/obj/item/rig_module/mounted,
		/obj/item/rig_module/grenade_launcher,
		// knives and melee weapons
		/obj/item/melee,
		/obj/item/natural_weapon,
		/obj/item/nullrod,
		/obj/item/material/knife,
		/obj/item/material/sword,
		/obj/item/material/twohanded,
		/obj/item/material/hatchet,
		/obj/item/material/scythe,
		/obj/item/material/armblade,
		/obj/item/mech_equipment/mounted_system/melee,
		// antag gear, access and the nuke disk
		/obj/item/card/emag,
		/obj/item/card/id,
		/obj/item/device/uplink,
		/obj/item/device/uplink_service,
		/obj/item/device/radio/headset/uplink,
		/obj/item/implant/uplink,
		/obj/item/implanter/uplink,
		/obj/item/disk/nuclear,
		/obj/item/storage/secure/briefcase/nukedisk,
		// abstract
		/obj/item/grab,
		/obj/item/holder,
		/obj/item/organ
	)
	return roots

/obj/machinery/item_customizer/proc/get_spawnable_items()
	var/static/list/spawnable
	if(spawnable)
		return spawnable
	var/list/blocked = list()
	for(var/root in get_blocked_roots())
		blocked += typesof(root)

	spawnable = list()
	for(var/obj/item/path as anything in subtypesof(/obj/item) - blocked)
		if(initial(path.abstract_type) == path || !initial(path.name))
			continue
		spawnable["[initial(path.name)] ([path])"] = path
	return spawnable
