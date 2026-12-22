/proc/tile_blocked(turf/T, atom/target)
	if(T.density)
		return TRUE
	for(var/obj/O in T)
		if(O == target || !O.density)
			continue
		if(!(O.atom_flags & ATOM_FLAG_CHECKS_BORDER))
			return TRUE
		var/obj/structure/window/W = O
		if(istype(W) && W.is_fulltile())
			return TRUE
	return FALSE

/proc/has_clear_path(atom/source, atom/target)
	var/turf/current = get_turf(source)
	var/turf/end = get_turf(target)
	if(!current || !end || current.z != end.z)
		return FALSE

	for(var/turf/next as anything in getline(current, end))
		if(next == current)
			continue
		if(!next.Adjacent(current, target))
			return FALSE
		if(next != end && tile_blocked(next, target))
			return FALSE
		current = next
	return TRUE
