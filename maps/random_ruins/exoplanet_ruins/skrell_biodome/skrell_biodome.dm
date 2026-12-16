/datum/map_template/ruin/exoplanet/skrell_biodome
	name = "Skrellian Biodome"
	id = "skrell_biodome"
	description = "Strange round structure."
	suffixes = list("skrell_biodome/skrell_biodome.dmm")
	spawn_cost = 0.5
	apc_test_exempt_areas = list(/area/map_template/biodome/atmos = NO_SCRUBBER|NO_VENT)
	ruin_tags = RUIN_HUMAN
	template_flags = TEMPLATE_FLAG_CLEAR_CONTENTS | TEMPLATE_FLAG_NO_RUINS

/area/map_template/biodome/living
	name = "\improper Life support area"
	icon_state = "bridge"
	apc_req_access = list(access_skrellscoutship)

/area/map_template/biodome/medbay
	name = "\improper Medical Bay"
	icon_state = "medbay"
	apc_req_access = list(access_skrellscoutship)

/area/map_template/biodome/engineering
	name = "\improper Power supply area"
	icon_state = "engineering_supply"
	apc_req_access = list(access_skrellscoutship)

/area/map_template/biodome/atmos
	name = "\improper Gas compartment"
	icon_state = "atmos"
	apc_req_access = list(access_skrellscoutship)
