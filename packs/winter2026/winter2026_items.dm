//DECORATIONS

/obj/structure/festivelights
	name = "festive holiday lights"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "festivelights"
	anchored = TRUE
	light_color = "#fff2cc"
	light_range = 2
	light_power = 1

/obj/structure/string_light/Initialize()
	. = ..()
	set_light(4, 4, "#fff2cc")

/obj/structure/central_lamp_post
	name = "lamp post"
	icon = 'packs/winter2026/lamppost.dmi'
	icon_state = "centerlamppost"
	anchored = TRUE
	light_color = "#fff2cc"
	light_range = 2
	light_power = 1

/obj/structure/central_lamp_post/Initialize()
	. = ..()
	set_light(4, 4, "#fff2cc")

/obj/structure/left_lamp_post
	name = "lamp post"
	icon = 'packs/winter2026/lamppost.dmi'
	icon_state = "leftlamppost"
	anchored = TRUE
	light_color = "#fff2cc"
	light_range = 2
	light_power = 3

/obj/structure/left_lamp_post/Initialize()
	. = ..()
	set_light(7, 7, "#fff2cc")

/obj/structure/right_lamp_post
	name = "lamp post"
	icon = 'packs/winter2026/lamppost.dmi'
	icon_state = "rightlamppost"
	anchored = TRUE
	light_color = "#fff2cc"
	light_range = 2
	light_power = 3

/obj/structure/right_lamp_post/Initialize()
	. = ..()
	set_light(7, 7, "#fff2cc")

/obj/structure/fireplace1
	name = "fireplace"
	icon = 'packs/winter2026/lamppost.dmi'
	icon_state = "fireplace1"
	anchored = TRUE
	light_color = "#fff2cc"
	light_range = 2
	light_power = 2

/obj/structure/fireplace1/Initialize()
	. = ..()
	set_light(2, 2,"#fff2cc")

/obj/structure/fireplace2
	name = "fireplace"
	icon = 'packs/winter2026/lamppost.dmi'
	icon_state = "fireplace2"
	anchored = TRUE
	light_color = "#fff2cc"
	light_range = 2
	light_power = 2

/obj/structure/fireplace2/Initialize()
	. = ..()
	set_light(2, 2,"#fff2cc")

/obj/structure/gbhouse
	name = "gingerbread house"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "gbhouse"
	anchored = FALSE
	layer = ABOVE_HUMAN_LAYER
	density = FALSE

/obj/structure/snowman
	name = "snowman"
	icon = 'packs/winter2026/lamppost.dmi'
	icon_state = "snowman"
	anchored = FALSE
	layer = ABOVE_HUMAN_LAYER
	density = FALSE

/obj/structure/wreath
	name = "wreath"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "wreath"
	anchored = TRUE
	density = FALSE

/obj/structure/girder/snowyhedge
    name = "snowy hedge"
    icon = 'packs/winter2026/icons.dmi'
    icon_state = "snowyhedge"
    opacity = TRUE

/obj/structure/girder/snowyhedge_corner
    name = "snowy hedge"
    icon = 'packs/winter2026/icons.dmi'
    icon_state = "snowyhedgecorner"
    opacity = TRUE

// TURFS


/turf/simulated/floor/snowbrick
	name = "snowy brick path"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "snowbrick"

/turf/simulated/floor/slatepath
	name = "snowy slate path"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "slatepath"


// SNOWBALLS


/obj/item/toy/snowball
    name = "snowball"
    desc = "You have a sudden urge to throw this at your superior."
    icon = 'packs/winter2026/icons.dmi'
    icon_state = "snowball"
    item_icons = list(
        slot_l_hand_str = 'packs/winter2026/icons.dmi',
        slot_r_hand_str = 'packs/winter2026/icons.dmi',
    )
    item_state_slots = list(
        slot_l_hand_str = "snow_lefthand",
        slot_r_hand_str = "snow_righthand",
    )

/obj/item/toy/snowball/throw_impact(atom/hit_atom)
    src.visible_message(SPAN_WARNING("\The [src] hits \the [hit_atom]!"), "You hear a soft impact.")
    var/obj/item/snow_splatter/snow = new(loc)
    var/mob/living/carbon/human/human = hit_atom
    playsound(hit_atom, 'packs/winter2026/snowballhit.ogg', 90, TRUE)
    if (istype(human) && prob(2))
        to_chat(human, SPAN_WARNING("That snowball hurt more than it should..."))
        human.apply_damage(5, DAMAGE_BRUTE)
    qdel(src)

/obj/item/snow_splatter
    name = "pile of snow"
    desc = "This used to be a snowball."
    icon = 'packs/winter2026/icons.dmi'
    icon_state = "splatsnowball"
    anchored = TRUE

// FOOD RECIPES

/singleton/cooking_recipe/bakedchicken
	appliance = COOKING_APPLIANCE_OVEN
	required_items = list(
		/obj/item/reagent_containers/food/snacks/meat/chicken
	)
	required_reagents = list(
		/datum/reagent/blackpepper = 1,
		/datum/reagent/sodiumchloride = 1
	)
	result_path = /obj/item/reagent_containers/food/snacks/bakedchicken
	cooked_scent = /datum/extension/scent/food/meat

/singleton/cooking_recipe/finger_sandwiches
	required_items = list(
		/obj/item/reagent_containers/food/snacks/sliceable/bread,
		/obj/item/reagent_containers/food/snacks/bakedchicken,
		/obj/item/reagent_containers/food/snacks/bakedchicken
	)
	required_reagents = list(
		/datum/reagent/nutriment/mayo = 5
	)
	required_produce = list(
		"onion" = 1,
		"apple" = 1,
	)
	result_path = /obj/item/reagent_containers/food/snacks/platter/finger_sandwiches

/singleton/cooking_recipe/gingercookie
	appliance = COOKING_APPLIANCE_OVEN
	required_items = list(
		/obj/item/reagent_containers/food/snacks/dough
	)
	required_reagents = list(
		/datum/reagent/cinnamon = 2,
		/datum/reagent/sugar = 2
	)
	result_path = /obj/item/reagent_containers/food/snacks/gingercookie
	cooked_scent = /datum/extension/scent/food/sugar

/singleton/cooking_recipe/fruitcake
	appliance = COOKING_APPLIANCE_OVEN
	required_items = list(
		/obj/item/reagent_containers/food/snacks/dough
	)
	required_reagents = list(
		/datum/reagent/sugar = 5
	)
	required_produce = list(
		"apple" = 1,
		"cherries" = 1
	)
	result_path = /obj/item/reagent_containers/food/snacks/fruitcake
	cooked_scent = /datum/extension/scent/food/sugar

/singleton/cooking_recipe/glazedcarrots
	appliance = COOKING_APPLIANCE_OVEN
	required_reagents = list(
		/datum/reagent/cinnamon = 2,
		/datum/reagent/sugar = 2
	)
	required_produce = list(
		"carrot" = 1
	)
	result_path = /obj/item/reagent_containers/food/snacks/glazedcarrots

/singleton/cooking_recipe/captains_roast
	appliance = COOKING_APPLIANCE_OVEN
	required_items = list(
		/obj/item/reagent_containers/food/snacks/meat,
		/obj/item/reagent_containers/food/snacks/meat,
		/obj/item/reagent_containers/food/snacks/meat
	)
	required_reagents = list(
		/datum/reagent/nutriment/garlicsauce = 2,
		/datum/reagent/blackpepper = 1,
		/datum/reagent/sodiumchloride = 1
	)
	required_produce = list(
		"potato" = 2,
		"onion" = 1,
		"chili" = 1
	)
	result_path = /obj/item/reagent_containers/food/snacks/sliceable/captains_roast
	cooked_scent = /datum/extension/scent/food/meat


// FOOD OBJECT SNACKY THING

/obj/item/reagent_containers/food/snacks/bakedchicken
	name = "baked chicken"
	desc = "A simply seasoned baked chicken fillet."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "bakedchick"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 2
	w_class = ITEM_SIZE_TINY

/obj/item/reagent_containers/food/snacks/glazedcarrots
	name = "glazed carrots"
	desc = "A bowl of honey glazed carrots."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "glazedcarrots"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 3
	nutriment_desc = list("honey" = 1)
	w_class = ITEM_SIZE_TINY

/obj/item/reagent_containers/food/snacks/fruitcake
	name = "fruitcake"
	desc = "A dense, nutty cake soaked in Lunar brandy."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "fruitcake"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 10
	nutriment_desc = list("boozy cake" = 1)
	w_class = ITEM_SIZE_TINY

/obj/item/reagent_containers/food/snacks/gingercookie
	name = "gingerbread cookie"
	desc = "A little man shaped ginger flavored cookie. Look at his little bowtie!"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "gingercookie"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 5
	nutriment_desc = list("gingersnaps" = 1)
	w_class = ITEM_SIZE_TINY

/obj/item/reagent_containers/food/snacks/platter/finger_sandwiches
	name = "a plate of finger sandwiches"
	desc = "A plate stacked high with little finger sandwiches."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "finger_sandwiches"
	nutriment_desc = list("creamy chicken salad" = 1)
	nutriment_amt = 24
	vendingobject = /obj/item/reagent_containers/food/snacks/fingersandwich
	unitname = "finger sandwich"

/obj/item/reagent_containers/food/snacks/fingersandwich
	name = "finger sandwich"
	desc = "A little chicken salad finger sandwich."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "finger_sandwich"
	bitesize = 2

/obj/item/reagent_containers/food/snacks/sliceable/captains_roast
	name = "Captains Roast"
	desc = "A savory beef roast with small potatoes. A feast fit for a Captain?"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "captains_roast"
	filling_color = "#9b5e2c"
	slice_path = /obj/item/reagent_containers/food/snacks/captains_roast_plate
	slices_num = 6
	trash = /obj/item/trash/plate
	nutriment_amt = 36
	nutriment_desc = list("beef" = 6, "potatoes" = 3, "herbs" = 3)

/obj/item/reagent_containers/food/snacks/captains_roast_plate
	name = "plate of beef roast"
	desc = "A plate of beef roast with a side of small potatoes."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "captains_roast_plate"
	filling_color = "#9b5e2c"
	trash = /obj/item/trash/plate