//DECORATIONS

/obj/structure/festivelights
	name = "festive holiday lights"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "festivelights"
	anchored = TRUE
	light_color = "#e58775"
	light_range = 2
	light_power = 3

/obj/structure/string_light/Initialize()
	. = ..()
	set_light(7, 7, "#e09d37")

/obj/structure/
	name = "l"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = ""
	anchored = TRUE
	layer = ABOVE_HUMAN_LAYER
	density = FALSE

/turf/simulated/floor/greycobble
	name = "gray cobblestone floor"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "graycobblestone"

/obj/structure/girder/snowyhedge
    name = "snowy hedge"
    icon = 'packs/winter2026/icons.dmi'
    icon_state = "hedge"
    opacity = TRUE

// FOOD
/obj/item/reagent_containers/food/snacks/platter/finger_sandwiches
	name = "a plate of finger sandwiches"
	desc = "A plate stacked high with little finger sandwiches."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "finger_sandwiches"
	nutriment_desc = list("creamy chicken salad" = 1)
	vendingobject = /obj/item/reagent_containers/food/snacks/platter/finger_sandwiches
	unitname = "finger sandwich"

/obj/item/reagent_containers/food/snacks/gingercookie
	name = "gingerbread cookie"
	desc = "A soft gingerbread cookie"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "gingercookie"

/obj/item/reagent_containers/food/snacks/fruitcake
	name = "fruitcake"
	desc = "A boozy cake made of dried fruit and nuts."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "fruitcake"

/obj/item/reagent_containers/food/snacks/glazedcarrots
	name = "honey glazed carrots"
	desc = "A serving of honey glazed carrots."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "glazedcarrot"

/obj/item/reagent_containers/food/snacks/captains_roast
	name = "captains roast dinner"
	desc = "A fancy beef roast served with potatoes and peppers."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "captains_roast"

/obj/item/reagent_containers/food/snacks/mayo
	name = "mayo"
	desc = "A creamy mayo sauce."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "mayo"



// FOOD RECIPES


/singleton/cooking_recipe/finger_sandwiches
	required_items = list(
		/obj/item/reagent_containers/food/snacks/sliceable/bread,
		/obj/item/reagent_containers/food/snacks/meat/chicken,
		/obj/item/reagent_containers/food/snacks/meat/chicken
	)
	required_reagents = list(
		/datum/reagent/nutriment/mayo = 5w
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
		/datum/reagent/cinnamon = 2,
		/datum/reagent/sugar = 2,
		/datum/reagent/ethanol/lunabrandy = 2
	)
	required_produce = list(
		"apple" = 1,
		"berry" = 1,
		"cherry" = 1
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


//MAYO

/datum/reagent/nutriment/mayo
	name = "mayo"
	description = "A creamy mayo sauce."
	taste_description = "mayo"
	reagent_state = LIQUID
	nutriment_factor = 3
	color = "#731008"

	condiment_icon_state = "mayo"
	condiment_name = "mayo"
	condiment_desc = "It's mayo."

/singleton/reaction/mayo
	name = "Mayo"
	result = /datum/reagent/nutriment/mayo
	required_reagents = list(/datum/reagent/nutriment/protein/egg = 3, /datum/reagent/nutriment/cornoil = 3, /datum/reagent/drink/juice/lemon = 3)
	result_amount = 9
	mix_message = "The solution thickens into a savory white sauce."

// FOOD OBJECT SNACKY THING

/obj/item/reagent_containers/food/snacks/glazedcarrots
	name = "glazed carrots"
	desc = "A bowl of honey glazed carrots."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "glazedcarrots"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 2
	nutriment_desc = list("honey" = 1)
	w_class = ITEM_SIZE_TINY
	bitesize = 2

/obj/item/reagent_containers/food/snacks/fruitcake
	name = "fruitcake"
	desc = "A dense, nutty cake soaked in Lunar brandy."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "fruitcake"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 2
	nutriment_desc = list("boozy cake" = 1)
	w_class = ITEM_SIZE_TINY
	bitesize = 2

/obj/item/reagent_containers/food/snacks/gingercookie
	name = "gingerbread cookie"
	desc = "A little man shaped ginger flavored cookie. Look at his little bowtie!"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "gingercookie"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 2
	nutriment_desc = list("gingersnaps" = 1)
	w_class = ITEM_SIZE_TINY
	bitesize = 2

/obj/item/reagent_containers/food/snacks/platter/finger_sandwiches
	name = "finger sandwiches"
	desc = "A platter of tiny little sandwiches. Tea, anyone?"
	icon_state = "finger_sandwiches"
	bitesize = 4
	nutriment_amt = 24
	vendingobject = /obj/item/reagent_containers/food/snacks/platter/finger_sandwiches
	unitname = "finger sandwich"

/obj/item/reagent_containers/food/fingersandwich
	name = "finger sandwich"
	desc = "A little chicken salad finger sandwich."
	icon_state = "finger_sandwich"

/obj/item/reagent_containers/food/snacks/sliceable/captains_roast
	name = "/improper Captains Roast"
	desc = "A savory beef roast with small potatoes. A feast fit for a Captain?"
	icon_state = "captains_roast"
	filling_color = "#9b5e2c"
	slice_path = /obj/item/reagent_containers/food/snacks/captains_roast_plate
	slices_num = 6
	trash = /obj/item/trash/plate
	nutriment_amt = 12
	nutriment_desc = list("beef" = 6, "potatoes" = 3, "herbs" = 3)
	bitesize = 3

/obj/item/reagent_containers/food/snacks/captains_roast_plate
	name = "plate of beef roast"
	desc = "A plate of beef roast with a side of small potatoes."
	icon_state = "captains_roast_plate"
	filling_color = "#9b5e2c"
	trash = /obj/item/trash/plate