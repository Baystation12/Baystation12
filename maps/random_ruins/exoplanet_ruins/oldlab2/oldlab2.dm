
/datum/map_template/ruin/exoplanet/oldlab2
	name = "Old Lab 2"
	id = "exoplanet_oldlab2"
	description = "another abandoned lab"
	suffixes = list("oldlab2/oldlab2.dmm")
	spawn_cost = 1
	template_flags = TEMPLATE_FLAG_CLEAR_CONTENTS | TEMPLATE_FLAG_NO_RUINS
	ruin_tags = RUIN_HUMAN
	ban_ruins = list(/datum/map_template/ruin/exoplanet/oldlab)

	// Areas //

/area/map_template/oldlab2

/area/map_template/oldlab2/powerandatmos
	name = "\improper Power and Atmos"
	icon_state = "solar"

/area/map_template/oldlab2/hall
	name = "\improper Main Hall and Storage"
	icon_state = "processing"

/area/map_template/oldlab2/recandlockers
	name = "\improper Recreational Hall"
	icon_state = "processing"
	apc_req_access = list(list(access_engine_equip, access_atmospherics))

/area/map_template/oldlab2/chem
	name = "\improper Chemistry"
	icon_state = "chemistry"

/area/map_template/oldlab2/medical
	name = "\improper Medical"
	icon_state = "surgery"

/area/map_template/oldlab2/Engineering
	name = "\improper Engineering"
	icon_state = "airlock"

/area/map_template/oldlab2/Airlock
	name = "\improper Airlock"
	icon_state = "airlock"

/area/map_template/oldlab2/living
	name = "\improper Living Quarters"
	icon_state = "surgery"

/area/map_template/oldlab2/living2
	name = "\improper Living Quarters"
	icon_state = "surgery"

/area/map_template/oldlab2/living3
	name = "\improper Living Quarters"
	icon_state = "surgery"

/area/map_template/oldlab2/living4
	name = "\improper Living Quarters"
	icon_state = "surgery"

/area/map_template/oldlab2/living5
	name = "\improper Living Quarters"
	icon_state = "surgery"

/area/map_template/oldlab2/living6
	name = "\improper Living Quarters"
	icon_state = "surgery"

/area/map_template/oldlab2/cso
	name = "\improper CSO Office"
	icon_state = "surgery"

/area/map_template/oldlab2/office
	name = "\improper Office"
	icon_state = "surgery"

/area/map_template/oldlab2/mess
	name = "\improper Mess Hall"
	icon_state = "surgery"

/area/map_template/oldlab2/bathroom
	name = "\improper Bathroom"
	icon_state = "surgery"
	apc_req_access = list(list(access_engine_equip, access_atmospherics))

/area/map_template/oldlab2/server
	name = "\improper Archives"
	icon_state = "surgery"

/area/map_template/oldlab2/fixedsecurity
	name = "\improper Security Office"
	icon_state = "surgery"

/area/map_template/oldlab2/test1
	name = "\improper Testing Lab"
	icon_state = "surgery"

/area/map_template/oldlab2/test2
	name = "\improper Special Testing Lab"
	icon_state = "surgery"

/area/map_template/oldlab2/mess
	name = "\improper Mess Hall"
	icon_state = "surgery"

/area/map_template/oldlab2/engineerhall
	name = "\improper Engineering Hall"
	icon_state = "surgery"
	apc_req_access = list(list(access_engine_equip, access_atmospherics))

/area/map_template/oldlab2/lab
	name = "\improper Materials Lab"
	icon_state = "surgery"
