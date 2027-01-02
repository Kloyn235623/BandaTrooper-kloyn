/obj/item/reagent_container/food/snacks/wrapped/imported_snack
	icon = 'modular/smoking_port/icons/obj/items/food/junkfood.dmi'
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_righthand.dmi',
	)
	var/list/snack_reagents
	var/show_remaining_pieces = FALSE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/Initialize(mapload)
	. = ..()
	for(var/reagent_id in snack_reagents)
		reagents.add_reagent(reagent_id, snack_reagents[reagent_id])

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	icon_state = "[initial(icon_state)]_open"
	to_chat(user, SPAN_NOTICE("Вы открываете упаковку."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/On_Consume(mob/eater)
	if(show_remaining_pieces && reagents.total_volume > 0)
		var/pieces_remaining = clamp(CEILING(reagents.total_volume / bitesize, 1), 1, 4)
		icon_state = "[initial(icon_state)][pieces_remaining]"
	return ..()

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/kinder
	name = "Kinder"
	desc = "A milk chocolate bar with a creamy milk filling."
	icon_state = "kinder"
	item_state = "kinder"
	snack_reagents = list("coco" = 4, "milk" = 3, "sugar" = 2)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/smarties
	name = "Smarties"
	desc = "Chocolate buttons in colorful candy shells."
	icon_state = "smarties"
	item_state = "smarties"
	snack_reagents = list("coco" = 6, "sugar" = 6)
	show_remaining_pieces = TRUE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/chocolong
	name = "Chocolong"
	desc = "A long chocolate bar in a green Union wrapper."
	icon_state = "chocolong"
	item_state = "chocolong"
	snack_reagents = list("coco" = 6, "milk" = 2, "sugar" = 3)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/pizzy
	name = "Pizzy"
	desc = "Crunchy tomato crackers from the Union."
	icon_state = "pizzy"
	item_state = "pizzy"
	snack_reagents = list("bread" = 8, "tomatojuice" = 2, "cheese" = 1, "sodiumchloride" = 1)
	show_remaining_pieces = TRUE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/perli
	name = "Perli"
	desc = "A bag of salted corn puffs."
	icon_state = "perli"
	item_state = "perli"
	snack_reagents = list("bread" = 7, "sodiumchloride" = 2)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/waffeletten
	name = "Waffeletten"
	desc = "Thin wafer rolls dipped in chocolate."
	icon_state = "waffeletten"
	item_state = "waffeletten"
	snack_reagents = list("bread" = 6, "coco" = 3, "sugar" = 3)
	show_remaining_pieces = TRUE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/hit
	name = "HIT"
	desc = "Union Armed Forces biscuits with a thick filling."
	icon_state = "hit"
	item_state = "hit"
	snack_reagents = list("bread" = 6, "coco" = 3, "sugar" = 3)
	show_remaining_pieces = TRUE

/obj/item/storage/gum/wridleys/spearmint/wrigleys
	name = "Wrigley's Spearmint"
	desc = "Three sticks of sweet mint gum."
	icon = 'modular/smoking_port/icons/obj/items/food/junkfood.dmi'
	icon_state = "wrigleys"
	item_state = "wrigleys"
	storage_slots = 3
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_righthand.dmi',
	)

/obj/item/storage/gum/wridleys/spearmint/wrigleys/update_icon()
	. = ..()
	if(!packaging_opened)
		return

	var/sticks = 0
	for(var/obj/item/reagent_container/food/gum/stick in contents)
		sticks++
	icon_state = sticks ? "wrigleys[sticks]" : "wrigleys_open"

/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_sodawater"
	crushed_icon = "upp_sodawater_crushed"
	item_state = "boda"

/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_darkcola"
	crushed_icon = "upp_darkcola_crushed"
	item_state = "cola"

/obj/item/reagent_container/food/drinks/cans/union_cola
	name = "Druzhba No. 7 cola"
	desc = "A red tin stamped with the seal of the Union Food Combine. Beet sugar from the Volga and Vietnamese lime peel give this UPP canteen staple its bittersweet finish."
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_cola"
	crushed_icon = "upp_cola_crushed"
	item_state = "cola"

/obj/item/reagent_container/food/drinks/cans/union_cola/Initialize(mapload)
	. = ..()
	reagents.add_reagent("cola", 30)

/obj/item/reagent_container/food/drinks/cans/union_orange
	name = "Union orange soda"
	desc = "Orange soda in a red and gold can."
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_chinadrink"
	crushed_icon = "upp_chinadrink_crushed"
	item_state = "cola"

/obj/item/reagent_container/food/drinks/cans/union_orange/Initialize(mapload)
	. = ..()
	reagents.add_reagent("sodawater", 20)
	reagents.add_reagent("orangejuice", 10)

/obj/item/reagent_container/food/drinks/tea/upp/vending
	parent_type = /obj/item/reagent_container/food/drinks/cup
	name = "UPP tea"
	desc = "Hot tea served in a disposable plastic cup."

/obj/item/reagent_container/food/drinks/tea/upp/vending/Initialize(mapload)
	. = ..()
	reagents.add_reagent("tea", 30)

/obj/item/reagent_container/food/drinks/upp_mug
	name = "UPP mug"
	desc = "A reusable mug from a UPP mess hall."
	icon = 'modular/smoking_port/icons/obj/items/food/drinks.dmi'
	icon_state = "uppcup"
	item_state = "coffee"
	volume = 30
	center_of_mass = "x=16;y=8"

/obj/item/reagent_container/food/drinks/upp_mug/multistar
	name = "patterned mug"
	icon_state = "multistarcup"

/obj/item/reagent_container/food/drinks/upp_mug/darkstar
	name = "dark star mug"
	icon_state = "darkstarcup"

/obj/item/reagent_container/food/drinks/upp_mug/star
	name = "red star mug"
	icon_state = "starcup"

/obj/item/reagent_container/food/drinks/upp_mug/red
	name = "red mug"
	icon_state = "redcup"

/obj/item/reagent_container/food/drinks/upp_mug/dark
	name = "dark mug"
	icon_state = "darkcup"

/obj/item/reagent_container/food/drinks/upp_mug/grey
	name = "grey mug"
	icon_state = "greycup"

/obj/item/reagent_container/food/drinks/upp_mug/metal
	name = "metal mug"
	icon_state = "metalcup"

/obj/item/reagent_container/food/drinks/upp_mug/holder
	name = "tea glass with holder"
	icon_state = "premiummugs"
	desc = "A glass nested in a gold-colored metal tea holder."
