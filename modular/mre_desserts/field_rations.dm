/obj/item/reagent_container/food/drinks/field_water
	name = "water bottle"
	desc = "A lightweight bottle of purified drinking water."
	icon = 'icons/obj/items/food/mre_food/dog_war.dmi'
	icon_state = "water"
	item_state = "bottle"
	volume = 50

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
			if(bottle.reagents.get_reagent_amount("water") != (50))
				return Fail("Field water must start full", __FILE__, __LINE__)
		if(bottles != (pack_type == /obj/item/storage/box/mre ? 1 : 0))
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
