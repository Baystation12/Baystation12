#include "../winter2026/winter2026_items.dm"
#include "ski_resort.dmm"
#include "winter2026_areas.dm"


/datum/map_template/ruin/ski_resort
	name = "ski resort"
	id = "awaysite_ski_resort"
	description = "A snowy ski resort."
	suffixes = list("packs/winter2026/ski_resort.dmm")
	area_usage_test_exempted_root_areas = list(/area/hotel)

// Area shenanigans

	apc_test_exempt_areas = list(
		/area/beach = NO_SCRUBBER|NO_VENT,
	)

/area/cabin
	name = "cozy cabin"
	icon_state = "cabin"
	requires_power = FALSE
	lighting_tone = AREA_LIGHTING_WARM
	forced_ambience = list('sound/ambience/maintambience.ogg')
	req_access = list()
	dynamic_lighting = 1

/area/snowfield
	name = "snow field"
	icon_state = "snowyfield"
	requires_power = FALSE
	lighting_tone = AREA_LIGHTING_WARM
	forced_ambience = list('sound/ambience/maintambience.ogg')
	req_access = list()
	dynamic_lighting = 1