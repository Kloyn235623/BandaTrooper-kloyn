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
		/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor = 30,
		/obj/item/reagent_container/food/drinks/cans/union_cola = 15,
		/obj/item/reagent_container/food/drinks/cans/pepsi = 20,
		/obj/item/reagent_container/food/drinks/tea/upp/vending = 12,
		/obj/item/reagent_container/food/drinks/cans/union_orange = 10,
	)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppsoda
	name = "\improper Fresh brand soda drinks machine"
	desc = "An old sweet water vending machine, how did this end up here?"
	icon_state = "sodavend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor = 30,
		/obj/item/reagent_container/food/drinks/cans/union_cola = 15,
		/obj/item/reagent_container/food/drinks/cans/pepsi = 20,
		/obj/item/reagent_container/food/drinks/tea/upp/vending = 12,
		/obj/item/reagent_container/food/drinks/cans/union_orange = 10,
	)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor = 20)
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
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/pizzy = 12,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/perli = 12,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/hit = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/alenka = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda = 10,
	)
	contraband = list()
	prices = list(
		/obj/item/reagent_container/food/snacks/cracker = 2,
		/obj/item/reagent_container/food/snacks/no_raisin = 3,
		/obj/item/reagent_container/food/snacks/sosjerky = 4,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/pizzy = 4,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/perli = 4,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/hit = 5,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel = 4,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate = 5,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/alenka = 5,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda = 5,
	)
	product_type = VENDOR_PRODUCT_TYPE_FOOD
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppcoffee
	name = "\improper RedPrice hot drinks machine"
	desc = "A Union vending machine carrying hot drinks and reusable mugs."
	icon_state = "uppcoffee"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/drinks/tea/upp/vending = 20,
		/obj/item/reagent_container/food/drinks/coffee = 12,
		/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor = 12,
		/obj/item/reagent_container/food/drinks/upp_mug = 6,
		/obj/item/reagent_container/food/drinks/upp_mug/multistar = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/darkstar = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/star = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/red = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/dark = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/grey = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/metal = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/holder = 4,
	)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.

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
