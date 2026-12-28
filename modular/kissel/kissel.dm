/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel
	name = "Кисель"
	desc = "Прессованный брикет сухого киселя в скромной бумажной обертке с красными узорами и рисунком ягод. Стандартный углеводный концентрат из боевого рациона Союзных Вооруженных Сил. По инструкции его полагается разводить в кипятке, но в окопах и десантных капсулах бойцы предпочитают грызть его всухомятку — отличный сладкий перекус."
	icon = 'modular/kissel/kissel.dmi'
	icon_state = "kissel_briquette"

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/Initialize(mapload)
	. = ..()
	reagents.add_reagent("kissel_concentrate", 6)

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/get_examine_text(mob/user)
	. = ..()
	. += SPAN_NOTICE("Используйте брикет на открытой ёмкости с чистой водой, чтобы развести кисель.")

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/afterattack(obj/target, mob/user, proximity)
	if(!proximity || QDELETED(src))
		return ..()

	var/obj/item/reagent_container/food/drinks/container = target
	if(!istype(container) || !container.reagents)
		return ..()
	if(!container.is_open_container())
		to_chat(user, SPAN_WARNING("Сначала откройте ёмкость."))
		return TRUE

	var/datum/reagents/liquid = container.reagents
	var/water_amount = liquid.get_reagent_amount("water")
	if(water_amount < 10 || water_amount < liquid.total_volume)
		to_chat(user, SPAN_WARNING("Чтобы развести кисель, нужно хотя бы 10 единиц чистой воды."))
		return TRUE

	var/concentrate_amount = reagents.get_reagent_amount("kissel_concentrate")
	if(concentrate_amount <= 0)
		return TRUE

	var/portion = min(water_amount, concentrate_amount * 5)
	liquid.remove_reagent("water", portion, safety = TRUE)
	liquid.add_reagent("berry_kissel", portion)
	to_chat(user, SPAN_NOTICE("Вы разводите кисель в воде."))
	qdel(src)
	return TRUE

/datum/reagent/nutriment/kissel_concentrate
	name = "Концентрат киселя"
	id = "kissel_concentrate"
	description = "Прессованный ягодно-сахарный концентрат."
	flavor = "сахар и ягоды"
	color = "#983e4b"
	properties = list(PROPERTY_NUTRITIOUS = 1)
	flags = REAGENT_SCANNABLE|REAGENT_NO_GENERATION

/datum/reagent/drink/berry_kissel
	name = "Ягодный кисель"
	id = "berry_kissel"
	description = "Сухой ягодный концентрат, разведённый водой."
	flavor = "сладкую воду и ягоды"
	color = "#a13750"
	nutriment_factor = 1.5 * REAGENTS_METABOLISM
	flags = REAGENT_SCANNABLE|REAGENT_NO_GENERATION
