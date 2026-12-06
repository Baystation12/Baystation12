/obj/item/storage/fancy/pokerchipbox
	name = "poker chips box"
	icon = 'icons/obj/pokerchipbox.dmi'
	desc = "This box has 20 of each common poker chip."
	w_class = ITEM_SIZE_SMALL
	max_w_class = ITEM_SIZE_TINY
	max_storage_space = 5
	icon_state = "pokerboxclose"
	key_type = list(/obj/item/stack/pokerchip)
	startswith = list(
		/obj/item/stack/pokerchip = 1,
		/obj/item/stack/pokerchip/five = 1,
		/obj/item/stack/pokerchip/ten = 1,
		/obj/item/stack/pokerchip/twentyfive =1,
		/obj/item/stack/pokerchip/fifty = 1,
	)

/obj/item/storage/fancy/pokerchipbox/on_update_icon()
	if (!opened)
		icon_state = "pokerboxclose"
	else if (total_keys > 0)
		icon_state = "pokeropenfull"
	else
		icon_state = "pokeremptyopen"