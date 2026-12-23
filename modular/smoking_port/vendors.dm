/obj/structure/machinery/vending/cigarette/upp
	name = "Rising Sun brand cigarette vendor"
	desc = "A state-owned cigarette vendor. Its drab colour was chosen to discourage purchases, but its existence is an admittance to the necessity for such machines to exist in the first place."
	product_slogans = "Let the Red Star shine to you in the darkness!;We went to space first! Celebrate that with Laika!;A person from a technical junkyard becomes an active builder of socialism, chose Belomorkanal, build your future!"
	product_ads = "Let the Red Star shine to you in the darkness!;We went to space first! Celebrate that with Laika!;A person from a technical junkyard becomes an active builder of socialism, chose Belomorkanal, build your future!"
	icon_state = "chinacigvend"
	icon_deny = "chinacigvend_deny"
	icon_vend = "chinacigvend_vend"
	premium = list(/obj/item/cigar_packet = 5)
	products = list(
		/obj/item/storage/fancy/cigarettes/laika = 10,
		/obj/item/storage/fancy/cigarettes/red_star = 20,
		/obj/item/storage/fancy/cigarettes/belomor = 10,

		/obj/item/storage/box/matches = 15,
		/obj/item/tool/lighter/random = 10,
	)
	prices = list(
		/obj/item/storage/fancy/cigarettes/laika = 15,
		/obj/item/storage/fancy/cigarettes/red_star = 8,
		/obj/item/storage/fancy/cigarettes/belomor = 10,

		/obj/item/storage/box/matches = 1,
		/obj/item/tool/lighter/random = 3,
	)
	product_type = VENDOR_PRODUCT_TYPE_NICOTINE


/obj/structure/machinery/vending/uppcola
	name = "\improper CoolCola brand drinks machine"
	desc = "An old sweet water vending machine, how did this end up here?"
	icon_state = "colavend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/drinks/cans/boda = 30,
		/obj/item/reagent_container/food/drinks/cans/pepsi = 20,
	)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppsoda
	name = "\improper Fresh brand soda drinks machine"
	desc = "An old sweet water vending machine, how did this end up here?"
	icon_state = "sodavend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(/obj/item/reagent_container/food/drinks/cans/boda = 30)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppsnack
	name = "\improper RedPrice brand snack vendor"
	desc = "A Union snack machine stocked with crackers, dried fruit and preserved meat."
	icon_state = "upp_snackvend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/snacks/cracker = 10,
		/obj/item/reagent_container/food/snacks/no_raisin = 10,
		/obj/item/reagent_container/food/snacks/sosjerky = 10,
	)
	contraband = list()
	prices = list(
		/obj/item/reagent_container/food/snacks/cracker = 2,
		/obj/item/reagent_container/food/snacks/no_raisin = 3,
		/obj/item/reagent_container/food/snacks/sosjerky = 4,
	)
	product_type = VENDOR_PRODUCT_TYPE_FOOD
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppcoffee
	name = "\improper RedPrice brand snack vendor"
	desc = "An old sweet water vending machine, how did this end up here?"
	icon_state = "uppcoffee"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(/obj/item/reagent_container/food/drinks/cans/boda = 30)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.

/obj/item/reagent_container/food/drinks/cans/pepsi
	name = "Pepsi"
	desc = "A chilled can of sweet carbonated cola."
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_cola"
	item_state = "cola"
	crushed_icon = "upp_cola_crushed"
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_righthand.dmi',
	)

/obj/item/reagent_container/food/drinks/cans/pepsi/Initialize()
	. = ..()
	reagents.add_reagent("cola", 30)

/obj/structure/machinery/vending/cigarette/Initialize(mapload, ...)
	if(type == /obj/structure/machinery/vending/cigarette || type == /obj/structure/machinery/vending/cigarette/free || istype(src, /obj/structure/machinery/vending/cigarette/wy))
		products = products.Copy()
		prices = prices.Copy()
		products[/obj/item/storage/fancy/cigarettes/camel] = 20
		products[/obj/item/storage/fancy/cigarettes/air_force_one] = 20
		var/free_vendor = type == /obj/structure/machinery/vending/cigarette/free || istype(src, /obj/structure/machinery/vending/cigarette/wy/free)
		prices[/obj/item/storage/fancy/cigarettes/camel] = free_vendor ? 0 : 30
		prices[/obj/item/storage/fancy/cigarettes/air_force_one] = free_vendor ? 0 : 40
	return ..()
