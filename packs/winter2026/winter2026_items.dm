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
/obj/item/reagent_containers/food/snacks/platter/fingersandwiches
	name = "a plate of finger sandwiches"
	desc = "A plate stacked high with little finger sandwiches."
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "sandwichplatter"
	nutriment_desc = list("creamy chicken salad" = 1)
	vendingobject = /obj/item/reagent_containers/food/snacks/fingersand
	unitname = "finger sandwich"

/obj/item/reagent_containers/food/snacks/gingerbreadcookie
	name = "gingerbread cookie"
	desc = "A soft gingerbread cookie"
	icon = 'packs/winter2026/icons.dmi'
	icon_state = "gbcookie"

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


/singleton/cooking_recipe/fingersandwiches
	required_items = list(
		/obj/item/reagent_containers/food/snacks/sliceable/bread,
		/obj/item/reagent_containers/food/snacks/meat/chicken,
		/obj/item/reagent_containers/food/snacks/meat/chicken
	)
	required_reagents = list(
		/datum/reagent/mayo = 5
	)
	required_produce = list(
		"onion" = 1,
		"apple" = 1,
	)
	result_path = /obj/item/reagent_containers/food/snacks/platter/fingersandwiches

/singleton/cooking_recipe/gingerbreadcookie
	appliance = COOKING_APPLIANCE_OVEN
	required_items = list(
		/obj/item/reagent_containers/food/snacks/sliceable/dough
	)
	required_reagents = list(
		/datum/reagent/cinnamon = 2,
		/datum/reagent/sugar = 2
	)
	result_path = /obj/item/reagent_containers/food/snacks/gingerbreadcookie
	cooked_scent = /datum/extension/scent/food/sugar

/singleton/cooking_recipe/fruitcake
	appliance = COOKING_APPLIANCE_OVEN
	required_items = list(
		/obj/item/reagent_containers/food/snacks/sliceable/dough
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
		/datum/reagent/honey = 2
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
		/datum/reagent/garlicsauce = 2,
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
	required_reagents = list(/datum/reagent/nutriment/protein/egg = 3, /datum/reagent/cornoil = 3, /datum/reagent/drink/juice/lemon = 3)
	result_amount = 9
	mix_message = "The solution thickens into a savory white sauce."

// FOOD OBJECT SNACKY THING

/obj/item/reagent_containers/food/snacks/tortilla
	name = "tortilla"
	desc = "A soft tortilla."
	icon = 'packs/halloween2026/icons.dmi'
	icon_state = "tortilla"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 2
	nutriment_desc = list("warm and soft flatbread" = 1)
	w_class = ITEM_SIZE_TINY
	bitesize = 2

/obj/item/reagent_containers/food/snacks/dipchip
	name = "tortilla chip"
	desc = "A small bowl of tortilla chips"
	icon = 'packs/halloween2026/icons.dmi'
	icon_state = "dipchip"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 1
	nutriment_desc = list("cruncy salty chip" = 1)
	w_class = ITEM_SIZE_TINY
	bitesize = 1
	var/datum/reagents/dipped_reagents
	/// Descriptive string for currently loaded food object
	var/loaded

	var/loaded_icon = "chipdip"

/obj/item/reagent_containers/food/snacks/dip
	name = "dip"
	desc = "A bowl of savory dip for chips."
	icon = 'packs/halloween2026/icons.dmi'
	icon_state = "dip"
	center_of_mass = "x=17;y=18"
	nutriment_amt = 1
	nutriment_desc = list("savory and creamy dip" = 1)
	w_class = ITEM_SIZE_TINY
	bitesize = 1

/obj/item/reagent_containers/food/snacks/dip/use_tool(obj/item/W, mob/living/user, list/click_params)
	if(!is_open_container())
		to_chat(user, SPAN_WARNING("\The [src] isn't open!"))
		return TRUE
	// Eating with forks
	if(istype(W,/obj/item/reagent_containers/food/snacks/dipchip))
		var/obj/item/reagent_containers/food/snacks/dipchip/U = W
		if(!U.dipped_reagents)
			U.dipped_reagents = new/datum/reagents(5, GLOB.temp_reagents_holder)

		if (U.dipped_reagents.total_volume > 0)
			to_chat(user, SPAN_WARNING("You already have something on \the [U]."))
			return TRUE

		to_chat(user, SPAN_NOTICE("You scoop up some \the [src] with \the [U]!"))

		bitecount++
		U.ClearOverlays()
		U.loaded = "[src]"
		var/image/I = new(icon, U.loaded_icon)
		I.color = src.filling_color
		U.AddOverlays(I)
		U.nutriment_desc += list(src.nutriment_desc)

		if(!reagents)
			crash_with("A snack [type] failed to have a reagent holder when attacked with a [W.type]. It was [QDELETED(src) ? "" : "not"] being deleted.")
		else
			reagents.trans_to_obj(U, min(reagents.total_volume,5))
			if (reagents.total_volume <= 0)
				if (loc && trash)
					if (ispath(trash))
						trash = new trash
					trash.dropInto(loc)
					trash = null
				qdel(src)
		return TRUE
	return ..()

