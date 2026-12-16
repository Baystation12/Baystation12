
/area/voxship
	icon = 'maps/away/voxship/voxship.dmi'
	apc_req_access = list()

/area/voxship/scavship
	name = "Vox Scavenger Ship"
	icon_state = "scavship"
	req_access = list(access_voxship)

/area/voxship/fore
	name = "Unknown Vessel Cockpit"
	icon_state = "fore"
	req_access = list(access_voxship)

/area/voxship/engineering
	name = "Vox Engineering"
	icon_state = "eng"
	req_access = list(access_voxship)

/area/voxship/thrusters
	name = "Vox Thrusters"
	icon_state = "thrust"
	req_access = list(access_voxship)

/area/voxship/shuttle
	name = "Vox Shuttle"
	icon_state = "shuttle"
	req_access = list(access_voxship)
	apc_req_access = list(access_voxship)