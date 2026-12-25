/datum/gear/uniform
	sort_category = "Uniforms and Casual Dress"
	slot = slot_w_uniform
	category = /datum/gear/uniform

/datum/gear/uniform/jumpsuit
	display_name = "jumpsuit, colour select"
	path = /obj/item/clothing/under/color
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/shortjumpskirt
	display_name = "short jumpskirt, colour select"
	path = /obj/item/clothing/under/shortjumpskirt
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/blackjumpshorts
	display_name = "black jumpsuit shorts"
	path = /obj/item/clothing/under/color/blackjumpshorts

/datum/gear/uniform/roboticist_skirt
	display_name = "skirt, roboticist"
	path = /obj/item/clothing/under/rank/roboticist/skirt

/datum/gear/uniform/suit
	display_name = "clothes selection"
	path = /obj/item/clothing/under

/datum/gear/uniform/suit/New()
	..()
	var/suits = list()
	suits += /obj/item/clothing/under/sl_suit
	suits += /obj/item/clothing/under/suit_jacket
	suits += /obj/item/clothing/under/lawyer/blue
	suits += /obj/item/clothing/under/suit_jacket/burgundy
	suits += /obj/item/clothing/under/suit_jacket/charcoal
	suits += /obj/item/clothing/under/suit_jacket/checkered
	suits += /obj/item/clothing/under/suit_jacket/really_black
	suits += /obj/item/clothing/under/suit_jacket/female
	suits += /obj/item/clothing/under/gentlesuit
	suits += /obj/item/clothing/under/suit_jacket/navy
	suits += /obj/item/clothing/under/lawyer/oldman
	suits += /obj/item/clothing/under/lawyer/purpsuit
	suits += /obj/item/clothing/under/suit_jacket/red
	suits += /obj/item/clothing/under/lawyer/red
	suits += /obj/item/clothing/under/lawyer/black
	suits += /obj/item/clothing/under/suit_jacket/tan
	suits += /obj/item/clothing/under/scratch
	suits += /obj/item/clothing/under/lawyer/bluesuit
	suits += /obj/item/clothing/under/rank/internalaffairs/plain
	suits += /obj/item/clothing/under/blazer
	suits += /obj/item/clothing/under/blackjumpskirt
	suits += /obj/item/clothing/under/kilt
	suits += /obj/item/clothing/under/dress/dress_hr
	suits += /obj/item/clothing/under/det
	suits += /obj/item/clothing/under/det/black
	suits += /obj/item/clothing/under/det/grey
	gear_tweaks += new/datum/gear_tweak/path/specified_types_list(suits)

/datum/gear/uniform/scrubs
	display_name = "standard medical scrubs"
	path = /obj/item/clothing/under/rank/medical/scrubs
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/scrubs/custom
	display_name = "scrubs, colour select"
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/dress
	display_name = "dress selection"
	path = /obj/item/clothing/under

/datum/gear/uniform/dress/New()
	..()
	var/dresses = list()
	dresses += /obj/item/clothing/under/sundress_white
	dresses += /obj/item/clothing/under/dress/dress_fire
	dresses += /obj/item/clothing/under/dress/dress_green
	dresses += /obj/item/clothing/under/dress/dress_orange
	dresses += /obj/item/clothing/under/dress/dress_pink
	dresses += /obj/item/clothing/under/dress/dress_purple
	dresses += /obj/item/clothing/under/sundress
	gear_tweaks += new/datum/gear_tweak/path/specified_types_list(dresses)

/datum/gear/uniform/dress_c
	display_name = "dresses, colour select"
	path = /obj/item/clothing/under
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/dress_c/New()
	..()
	var/dress_c = list()
	dress_c += /obj/item/clothing/under/cheongsam
	dress_c += /obj/item/clothing/under/skirt_c/dress
	dress_c += /obj/item/clothing/under/skirt_c/dress_long
	dress_c += /obj/item/clothing/under/skirt_c/dress_long/gown
	dress_c += /obj/item/clothing/under/skirt_c/dress_elegant
	dress_c += /obj/item/clothing/under/skirt_c/dress_stripes
	dress_c += /obj/item/clothing/under/skirt_c/dress_flowers
	dress_c += /obj/item/clothing/under/dress/colorable
	dress_c += /obj/item/clothing/under/dress/colorable/sleeveless
	dress_c += /obj/item/clothing/under/dress/colorable/longsleeve
	dress_c += /obj/item/clothing/under/dress/colorable/evening_gown
	dress_c += /obj/item/clothing/under/dress/colorable/tea_dress
	dress_c += /obj/item/clothing/under/dress/colorable/open_shoulder
	dress_c += /obj/item/clothing/under/dress/colorable/asymmetric
	gear_tweaks += new/datum/gear_tweak/path/specified_types_list(dress_c)

/datum/gear/uniform/abaya
	display_name = "abaya, colour select"
	path = /obj/item/clothing/under/abaya
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/skirt
	display_name = "skirt selection"
	path = /obj/item/clothing/under/skirt
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/office_skirt
	display_name = "skirt selection, colourable"
	path = /obj/item/clothing/under/skirt_c
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/office_skirt/New()
	..()
	var/skirts_new = list()
	skirts_new += /obj/item/clothing/under/skirt_c/long
	skirts_new += /obj/item/clothing/under/skirt_c/casual
	skirts_new += /obj/item/clothing/under/skirt_c/puffy
	skirts_new += /obj/item/clothing/under/skirt_c/swept
	skirts_new += /obj/item/clothing/under/skirt_c/plaid
	skirts_new += /obj/item/clothing/under/skirt_c/pleated
	skirts_new += /obj/item/clothing/under/skirt_c/high
	skirts_new += /obj/item/clothing/under/skirt_c/skater
	skirts_new += /obj/item/clothing/under/skirt_c/tube
	skirts_new += /obj/item/clothing/under/skirt_c/straightlong
	gear_tweaks +=  new/datum/gear_tweak/path/specified_types_list(skirts_new)

/datum/gear/uniform/casual_pants
	display_name = "casual pants selection"
	path = /obj/item/clothing/under/casual_pants
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/formal_pants
	display_name = "formal pants selection"
	path = /obj/item/clothing/under/formal_pants
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/formal_pants/custom
	display_name = "suit pants, colour select"
	path = /obj/item/clothing/under/formal_pants
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/formal_pants/baggycustom
	display_name = "baggy suit pants, colour select"
	path = /obj/item/clothing/under/formal_pants/baggy
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/shorts
	display_name = "shorts selection"
	path = /obj/item/clothing/under/shorts/jeans
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/shorts/custom
	display_name = "athletic shorts, colour select"
	path = /obj/item/clothing/under/shorts
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/turtleneck
	display_name = "sweater, colour select"
	path = /obj/item/clothing/under/rank/psych/turtleneck/sweater
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/kimono
	display_name = "kimono, colour select"
	path = /obj/item/clothing/under/kimono
	flags = GEAR_HAS_COLOR_SELECTION

/datum/gear/uniform/corporate
	display_name = "corporate uniform selection"
	path = /obj/item/clothing/under

/datum/gear/uniform/corporate/New()
	..()
	var/corps = list()
	corps += /obj/item/clothing/under/rank/scientist/nanotrasen
	corps += /obj/item/clothing/under/rank/scientist/heph
	corps += /obj/item/clothing/under/rank/scientist/zeng
	corps += /obj/item/clothing/under/mbill
	corps += /obj/item/clothing/under/saare
	corps += /obj/item/clothing/under/aether
	corps += /obj/item/clothing/under/hephaestus
	corps += /obj/item/clothing/under/pcrc
	corps += /obj/item/clothing/under/pcrcsuit
	corps += /obj/item/clothing/under/wardt
	corps += /obj/item/clothing/under/grayson
	corps += /obj/item/clothing/under/focal
	corps += /obj/item/clothing/under/rank/ntwork
	corps += /obj/item/clothing/under/morpheus
	corps += /obj/item/clothing/under/skinner
	corps += /obj/item/clothing/under/dais
	corps += /obj/item/clothing/under/rank/roboticist/bishop
	corps += /obj/item/clothing/under/slate
	gear_tweaks += new/datum/gear_tweak/path/specified_types_list(corps)

/datum/gear/uniform/corp_exec
	display_name = "corporate colours, senior researcher"
	path = /obj/item/clothing/under/rank/scientist/executive
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/corp_overalls
	display_name = "corporate colours, coveralls"
	path = /obj/item/clothing/under/rank/ntwork
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/corp_flight
	display_name = "corporate colours, flight suit"
	path = /obj/item/clothing/under/rank/ntpilot
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/corp_exec_jacket
	display_name = "corporate colours, liason suit"
	path = /obj/item/clothing/under/suit_jacket/corp
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/sterile
	display_name = "sterile jumpsuit"
	path = /obj/item/clothing/under/sterile
	flags = GEAR_HAS_TYPE_SELECTION

/datum/gear/uniform/hazard
	display_name = "hazard jumpsuit"
	path = /obj/item/clothing/under/hazard

/datum/gear/uniform/frontier
	display_name = "frontier clothes"
	path = /obj/item/clothing/under/frontier

/datum/gear/uniform/pj_red
	display_name = "red pajamas"
	path = /obj/item/clothing/under/redpyjamas

/datum/gear/uniform/pj_blue
	display_name = "blue pajamas"
	path = /obj/item/clothing/under/bluepyjamas
