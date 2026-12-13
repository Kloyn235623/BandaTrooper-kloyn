/obj/item/ammo_box/magazine/shotgun/upp
	name = "\improper Type 23 shotgun shell box (Slugs 8g x 100)"
	icon_state = "base_slug_upp"
	overlay_gun_type = "_type23"
	overlay_content = "_upp_slug"
	magazine_type = /obj/item/ammo_magazine/shotgun/slug/heavy


/obj/item/ammo_box/magazine/shotgun/upp/buckshot
	name = "\improper Type 23 shotgun shell box (Buckshot 8g x 100)"
	icon_state = "base_buck_upp"
	overlay_content = "_upp_buck"
	magazine_type = /obj/item/ammo_magazine/shotgun/buckshot/heavy


/obj/item/ammo_box/magazine/shotgun/upp
	icon = 'modular/smoking_port/icons/obj/items/weapons/guns/ammo_boxes/boxes_and_lids.dmi'
	handfuls_icon = 'modular/smoking_port/icons/obj/items/weapons/guns/ammo_boxes/handfuls.dmi'
/obj/item/book/manual/upphistory
	name = "The Raise And Steadying of the Union of Progressive Peoples, By Robert Mendes"
	desc = "A large, supposedly unbiased history book containing what's supposed to be the history of the so-called UPP."
	icon_state = "book_upp"
	item_state = "book_upp"
	author = "Historian Robert Mendes, United Americas"
	title = "The Raise And Steadying of the Union of Progressive Peoples, By Robert Mendes"

	dat = {"

		<html><head>
		</head><body class='Paper'

		<body>
		<iframe style="width:100%; height:85vh;" src="https://cm-ss13.com/wiki/UPP" frameborder="0" id="main_frame"></iframe>
		</body>

		</html>

		"}
