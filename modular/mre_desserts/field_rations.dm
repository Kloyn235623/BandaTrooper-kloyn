/obj/item/reagent_container/food/drinks/field_water
	name = "water bottle"
	desc = "A lightweight bottle of purified drinking water."
	icon = 'icons/obj/items/food/mre_food/dog_war.dmi'
	icon_state = "water"
	item_state = "bottle"
	volume = 50

/obj/item/reagent_container/food/drinks/field_water/uscm
	name = "\improper USCM field water"
	desc = "A bottle of purified water from the Colonial Marine Corps supply depot. The label doubles as a mixing guide for powdered ration drinks."

/obj/item/reagent_container/food/drinks/field_water/upp
	name = "\improper People's Spring drinking water"
	desc = "Bottled by the Union Water Cooperative for the Allied Armed Forces. A red star frames the motto on the label. Every drop belongs to the people!"

/obj/item/reagent_container/food/drinks/field_water/pmc
	name = "\improper Weyland-Yutani Tactical water"
	desc = "Purified drinking water issued to Weyland-Yutani security contractors. The black label carries a contract number and a reminder that resale is prohibited."

/obj/item/reagent_container/food/drinks/field_water/twe
	name = "\improper Weyland-Yutani Crown Reserve"
	desc = "Drinking water bottled under contract for the Three World Empire. A small crown sits above the familiar Weyland-Yutani logo."

/obj/item/reagent_container/food/drinks/field_water/wy
	name = "\improper Weyland-Yutani Colony Pure"
	desc = "A bottle of filtered water from a Weyland-Yutani settlement. The label promises a better tomorrow and lists a payroll deduction code."

/obj/item/reagent_container/food/drinks/field_water/us_army
	name = "\improper US Army drinking water"
	desc = "A sealed bottle of potable water issued by the Army Quartermaster Corps. A blank strip on the label is reserved for a surname."

/obj/item/reagent_container/food/drinks/field_water/fsr
	name = "\improper First Strike patrol water"
	desc = "A lightweight water bottle packed for long-range patrols. Graduations along the side help ration each sip between resupply stops."

/obj/item/reagent_container/food/drinks/field_water/hdr
	name = "\improper humanitarian drinking water"
	desc = "Purified water packed for emergency relief. Pictograms show how to check the seal before drinking."

/obj/item/reagent_container/food/drinks/field_water/Initialize()
	. = ..()
	reagents.add_reagent("water", volume)

/obj/item/reagent_container/food/drinks/field_water/on_reagent_change()
	. = ..()
	if(reagents && reagents.total_volume < volume)
		icon_state = "water_open"

/obj/item/storage/pill_bottle/packet/partypoppers
	name = "\improper S-ration caffeine tablets"
	desc = "Caffeine tablets designed for troops in extended operations or heavy combat."
	icon = 'icons/obj/items/food/mre_food/dog_war.dmi'
	icon_state = "pills"
	bottle_lid = TRUE
	w_class = SIZE_TINY
	storage_slots = 4
	max_w_class = 0
	max_storage_space = 4
	storage_flags = STORAGE_FLAGS_BOX
	display_maptext = FALSE
	pill_type_to_fill = /obj/item/reagent_container/pill/partypopper

/obj/item/storage/pill_bottle/packet/partypoppers/gum
	pill_type_to_fill = /obj/item/reagent_container/pill/partypopper/gum

/obj/item/reagent_container/pill/partypopper
	name = "marching tablet"
	icon = 'icons/obj/items/food/mre_food/dog_war.dmi'
	desc = "Chocolate-flavored caffeine tablet, also known as a party-popper."
	icon_state = "chocolate_pill"
	reagent_desc_override = FALSE
	volume = 31
	pill_initial_reagents = list("sugar" = 5, "coco" = 10, "coffee" = 15)

/obj/item/reagent_container/pill/partypopper/gum
	desc = "Gum-flavored caffeine tablet, also known as a party-popper. It's disturbingly pink."
	icon_state = "gum_pill"
	pill_initial_reagents = list("sugar" = 5, "berryjuice" = 10, "coffee" = 15)

#if defined(UNIT_TESTS) && defined(FIELD_RATION_TESTS)
/datum/unit_test/field_rations
	focus = TRUE

/datum/unit_test/field_rations/Run()
	for(var/pack_type in typesof(/obj/item/storage/box/mre))
		var/obj/item/storage/box/mre/pack = allocate(pack_type)
		var/bottles = 0
		for(var/obj/item/reagent_container/food/drinks/field_water/bottle in pack)
			bottles++
			if(bottle.type != pack.field_water_type)
				return Fail("Wrong water label for [pack_type]", __FILE__, __LINE__)
			if(bottle.reagents.get_reagent_amount("water") != (50))
				return Fail("Field water must start full", __FILE__, __LINE__)
		if(bottles != 1 || (locate(/obj/item/reagent_container/food/drinks/cans/waterbottle) in pack))
			return Fail("Incorrect water issue for [pack_type]", __FILE__, __LINE__)
		if(pack_type == /obj/item/storage/box/mre)
			var/obj/item/storage/pill_bottle/packet/partypoppers/tablets = locate() in pack
			if(isnull(tablets))
				return Fail("Missing caffeine tablets", __FILE__, __LINE__)
			if(length(tablets.contents) != (4))
				return Fail("Expected four tablets", __FILE__, __LINE__)
			for(var/obj/item/reagent_container/pill/partypopper/tablet in tablets)
				if(tablet.reagents.get_reagent_amount("coffee") != (15))
					return Fail("Incorrect caffeine dose", __FILE__, __LINE__)
#endif
