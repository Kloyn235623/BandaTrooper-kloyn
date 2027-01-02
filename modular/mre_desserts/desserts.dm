/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees
	name = "pack of chocolate dragees"
	desc = "A battered cardboard tube of multicolored chocolate dragees."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "chocolate_dragees"
	package = TRUE

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 3)
	reagents.add_reagent("sugar", 3)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	name = "chocolate dragees"
	desc = "A handful of chocolates in crisp sugar shells."
	icon = 'modular/smoking_port/icons/obj/items/food/junkfood.dmi'
	icon_state = "smarties4"
	var/obj/item/trash/dessert_wrapper/wrapper = new(get_turf(user))
	wrapper.icon_state = "chocolate_dragees_wrapper"
	to_chat(user, SPAN_NOTICE("Вы открываете пачку. Внутри — разноцветные драже."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/On_Consume(mob/eater)
	if(reagents.total_volume > 0)
		var/pieces_remaining = clamp(CEILING(reagents.total_volume * 4 / 6, 1), 1, 4)
		icon_state = "smarties[pieces_remaining]"
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE("На вкус — какао и сахар."))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral
	name = "Tootfiral candy"
	desc = "A cocoa chew in a twisted wrapper. Marines joke that it can plug a hull breach."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "tutfiral"
	package = TRUE
	bitesize = 2

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 3)
	reagents.add_reagent("sugar", 5)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	icon_state = "tutfiral_open"
	desc = "A dark brown chew that sticks to your teeth."
	new /obj/item/trash/tutfiral_wrapper(get_turf(user))
	to_chat(user, SPAN_NOTICE("Вы разворачиваете конфету."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/trash/tutfiral_wrapper
	name = "Tootfiral wrapper"
	desc = "A twisted scrap of waxed paper."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "tutfiral_wrapper"
	w_class = SIZE_TINY

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/On_Consume(mob/eater)
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE("На вкус — шоколад, какао и сахар."))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate
	name = "Mishutka chocolate bar"
	desc = "A milk chocolate bar with a bear on its blue wrapper. Union troops often save it for luck."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "mishutka"
	package = TRUE
	var/tasting_note = "На вкус — сахар, какао и детство."

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 4)
	reagents.add_reagent("milk", 2)
	reagents.add_reagent("sugar", 3)

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	var/obj/item/trash/dessert_wrapper/wrapper = new(get_turf(user))
	wrapper.name = "[name] wrapper"
	wrapper.icon_state = "[icon_state]_wrapper"
	name = "chocolate bar"
	desc = "A slab of milk chocolate scored into squares."
	icon = /obj/item/reagent_container/food/snacks/chocolatebar::icon
	icon_state = /obj/item/reagent_container/food/snacks/chocolatebar::icon_state
	to_chat(user, SPAN_NOTICE("Вы снимаете обёртку с шоколадки."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/trash/dessert_wrapper
	name = "dragee wrapper"
	desc = "An empty chocolate wrapper."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "chocolate_dragees_wrapper"
	w_class = SIZE_TINY

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/On_Consume(mob/eater)
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE(tasting_note))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/alenka
	name = "Alyonka chocolate bar"
	desc = "A familiar face peers out from a field-green kerchief on this bar of milk chocolate."
	icon_state = "alenka"
	tasting_note = "На вкус — сахар и какао."

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda
	name = "Zvezda chocolate bar"
	desc = "A gold star marks the red wrapper. The chocolate has a faint honey aftertaste."
	icon_state = "zvezda"
	tasting_note = "На вкус — какао, сахар и мёд."

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda/Initialize(mapload)
	. = ..()
	reagents.add_reagent("honey", 2)
