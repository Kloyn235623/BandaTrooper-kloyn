/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees
	name = "Пачка дроже"
	desc = "Компактный картонный тубус коричневого цвета. На потертой упаковке едва различим принт с разноцветными шоколадными драже. Внутри — заветная порция сладкого, способная скрасить даже самую паршивую высадку. Настоящая классика для пайков морпехов."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "chocolate_dragees"

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 3)
	reagents.add_reagent("sugar", 3)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/On_Consume(mob/eater)
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE("На вкус — какао и сахар."))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral
	name = "Конфета Тутфирал"
	desc = "Темно-коричневая жевательная конфета с легким привкусом какао в закрученной на концах бумажке. В корпусе морской пехоты шутят, что этими батончиками можно заделывать пробоины в обшивке, но как сладость для MRE они просто незаменимы. Жевать придется долго — зато сахара хватит на весь патруль."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "tutfiral"
	bitesize = 2

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 3)
	reagents.add_reagent("sugar", 5)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/On_Consume(mob/eater)
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE("На вкус — шоколад, какао и сахар."))
	return ..()
