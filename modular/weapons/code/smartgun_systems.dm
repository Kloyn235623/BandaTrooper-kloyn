/obj/item/weapon/gun/smartgun/proc/reset_autoshot_image()
	autoshot_image.loc = null
	autoshot_image.pixel_x = 0
	autoshot_image.pixel_y = 0

/obj/item/weapon/gun/smartgun/proc/set_autoshot_image(mob/living/target)
	autoshot_image.loc = target
	autoshot_image.pixel_x = -target.pixel_x // -16 is counted by -(-16)
	autoshot_image.pixel_y = -target.pixel_y

/obj/item/weapon/gun/smartgun/proc/get_assist_target(mob/living/user, target)
	if(!aim_assist)
		return target
	if(is_blind(user) || user.blinded || (user.sdisabilities & DISABILITY_BLIND))
		reset_autoshot_image()
		return target

	var/mob/living/carbon/human/shooter = user
	var/iff_group = ishuman(user) ? shooter.get_id_faction_group() : null
	if(!iff_group)
		iff_group = user.faction_group
	var/dist_unconscious = 9999
	var/dist_conscious = 9999

	var/mob/living/unconscious_target = null
	var/mob/living/conscious_target = null

	for(var/mob/living/targetted_mob in range(lock_range, target))
		if(targetted_mob == user || targetted_mob.stat == DEAD || targetted_mob.invisibility > user.see_invisible)
			continue

		if(HAS_TRAIT(targetted_mob, TRAIT_ABILITY_BURROWED) || targetted_mob.is_ventcrawling)
			continue

		if(iff_enabled && targetted_mob.get_target_lock(iff_group))
			continue

		var/target_obscured = FALSE
		var/list/turf/path = get_line(user, targetted_mob)

		for(var/turf/current_turf as anything in path)
			if(current_turf.opacity)
				target_obscured = TRUE
				break

			for(var/atom/movable/obstruction as anything in current_turf.contents)
				if(obstruction.opacity)
					target_obscured = TRUE
					break

			if(target_obscured)
				break

		if(target_obscured)
			continue

		var/dist = get_dist_sqrd(target, targetted_mob)

		if(targetted_mob.stat == UNCONSCIOUS)
			if(dist < dist_unconscious)
				dist_unconscious = dist
				unconscious_target = targetted_mob
		else if(dist < dist_conscious)
			dist_conscious = dist
			conscious_target = targetted_mob

	if(conscious_target)
		set_autoshot_image(conscious_target)
		return conscious_target

	if(unconscious_target)
		set_autoshot_image(unconscious_target)
		return unconscious_target

	reset_autoshot_image()

	return target


/obj/item/weapon/gun/smartgun/wield(mob/living/user)
	. = ..()
	if((flags_item & WIELDED) && user.client)
		user.client.images |= autoshot_image
		if(aim_assist || motion_detector)
			START_PROCESSING(SSobj, src)

/obj/item/weapon/gun/smartgun/unwield(mob/user)
	. = ..()
	if(user?.client)
		user.client.images -= autoshot_image
	reset_autoshot_image()
	STOP_PROCESSING(SSobj, src)

/obj/item/weapon/gun/smartgun/process()
	if(!(flags_item & WIELDED) || !ismob(loc) || (!motion_detector && !aim_assist))
		STOP_PROCESSING(SSobj, src)
		return
	if(last_fired + 1 SECONDS <= world.time)
		reset_autoshot_image()
	if(!motion_detector || (requires_battery && (!battery || (requires_power && !battery.power_cell.charge))))
		return
	if(!--recycletime)
		recycletime = initial(recycletime)
		MD.refresh_blip_pool()
	if(!--long_range_cooldown)
		long_range_cooldown = initial(long_range_cooldown)
		MD.scan()

/datum/action/item_action/smartgun/toggle_aim_assist
	name = "Toggle Aim Assist"
	action_icon_state = "aimassist"

/datum/action/item_action/smartgun/toggle_frontline_mode
	name = "Toggle Frontline Mode"
	action_icon_state = "frontline_toggle_off"

/datum/action/item_action/smartgun/toggle_motion_detector
	name = "Toggle Motion Detector"
	action_icon_state = "motion_detector"

/datum/action/item_action/smartgun/proc/refresh_module(enabled)
	button.name = name
	button.icon_state = enabled ? "template_on" : "template"
	button.overlays.Cut()
	button.overlays += image('modular/weapons/icons/smartguns/actions.dmi', button, action_icon_state)

/datum/action/item_action/smartgun/toggle_aim_assist/New(Target, obj/item/holder)
	. = ..()
	var/obj/item/weapon/gun/smartgun/gun = holder_item
	refresh_module(gun.aim_assist)

/datum/action/item_action/smartgun/toggle_motion_detector/New(Target, obj/item/holder)
	. = ..()
	refresh_module(FALSE)

/datum/action/item_action/smartgun/toggle_frontline_mode/New(Target, obj/item/holder)
	. = ..()
	refresh_module(FALSE)

/datum/action/item_action/smartgun/toggle_aim_assist/action_activate()
	if(!..())
		return
	var/obj/item/weapon/gun/smartgun/gun = holder_item
	gun.toggle_aim_assist(owner)

/datum/action/item_action/smartgun/toggle_motion_detector/action_activate()
	if(!..())
		return
	var/obj/item/weapon/gun/smartgun/gun = holder_item
	gun.toggle_motion_detector(owner)

/datum/action/item_action/smartgun/toggle_frontline_mode/action_activate()
	if(!..())
		return
	var/obj/item/weapon/gun/smartgun/gun = holder_item
	gun.toggle_frontline_mode(owner)

/obj/item/weapon/gun/smartgun/proc/toggle_aim_assist(mob/user)
	aim_assist = !aim_assist
	if(aim_assist && (flags_item & WIELDED))
		START_PROCESSING(SSobj, src)
	else
		reset_autoshot_image()
	var/datum/action/item_action/smartgun/toggle_aim_assist/control = locate() in actions
	control?.refresh_module(aim_assist)
	balloon_alert(user, aim_assist ? "aim assist on, increased drain" : "aim assist off")
	playsound(loc, 'sound/machines/click.ogg', 25, TRUE)

/obj/item/weapon/gun/smartgun/proc/toggle_motion_detector(mob/user)
	motion_detector = !motion_detector
	if(motion_detector && (flags_item & WIELDED))
		START_PROCESSING(SSobj, src)
	var/datum/action/item_action/smartgun/toggle_motion_detector/control = locate() in actions
	control?.refresh_module(motion_detector)
	balloon_alert(user, motion_detector ? "motion detector on" : "motion detector off")
	playsound(loc, 'sound/machines/click.ogg', 25, TRUE)

/obj/item/weapon/gun/smartgun/proc/toggle_frontline_mode(mob/user)
	frontline_enabled = !frontline_enabled
	if(iff_enabled)
		SEND_SIGNAL(src, COMSIG_GUN_IFF_TOGGLED, frontline_enabled)
	var/datum/action/item_action/smartgun/toggle_frontline_mode/control = locate() in actions
	if(control)
		control.action_icon_state = frontline_enabled ? "frontline_toggle_on" : "frontline_toggle_off"
		control.refresh_module(frontline_enabled)
	balloon_alert(user, frontline_enabled ? "frontline on" : "frontline off")
	playsound(loc, 'sound/machines/click.ogg', 25, TRUE)

/obj/item/weapon/gun/smartgun/autoaim
	advanced_tracking = TRUE
	aim_assist = TRUE

/obj/item/weapon/gun/smartgun/terminator
	name = "\improper M57R 'Terminator' smartgun"
	desc = "An experimental M57R with advanced target tracking and a dedicated HEAP feed."
	icon_state = "m50r"
	item_state = "m50r"
	advanced_tracking = TRUE
	aim_assist = TRUE
	current_mag = /obj/item/ammo_magazine/smartgun/heap
	ammo_primary = /datum/ammo/bullet/rifle/heavy/heap/tracer
	actions_types = list(
		/datum/action/item_action/smartgun/toggle_lethal_mode,
		/datum/action/item_action/smartgun/toggle_frontline_mode,
		/datum/action/item_action/smartgun/toggle_aim_assist,
		/datum/action/item_action/smartgun/toggle_motion_detector,
	)

/obj/item/weapon/gun/smartgun/terminator/unique_action(mob/user)
	balloon_alert(user, "single ammunition type")

/obj/item/ammo_magazine/smartgun/heap
	name = "M57R smartgun HEAP drum"
	ammo_band_icon = "+m56_drum_strip"
	ammo_band_icon_empty = "+m56_drum_strip_e"
	ammo_band_color = AMMO_BAND_COLOR_HEAP
	default_ammo = /datum/ammo/bullet/rifle/heavy/heap/tracer
	gun_type = /obj/item/weapon/gun/smartgun/terminator

/obj/item/weapon/gun/smartgun/terminator/low_threat
	desc = "A standard-drum M57R fitted with advanced target tracking."
	current_mag = /obj/item/ammo_magazine/smartgun
	ammo_primary = /datum/ammo/bullet/rifle/heavy/tracer

/obj/item/weapon/gun/smartgun/clf/plain
	name = "\improper scavenged M56 smartgun"

/obj/item/weapon/gun/smartgun/clf/flag
	decoration = "flag"

/obj/item/weapon/gun/smartgun/clf/no_flag
	decoration = "rags"

/obj/item/weapon/gun/smartgun/clf/update_icon()
	. = ..()
	if(decoration)
		overlays += "m56f_[decoration]"

/obj/item/weapon/gun/smartgun/clf/Fire(atom/target, mob/living/user, params, reflex = FALSE, dual_wield)
	if(jammed)
		balloon_alert(user, "jammed! use unique action")
		return NONE
	if(!target || !user || !(flags_item & WIELDED) || cover_open || !current_mag?.current_rounds || !battery?.power_cell?.charge)
		return ..()
	if(prob(0.6))
		jammed = TRUE
		playsound(src, 'sound/weapons/handling/gun_jam_initial_click.ogg', 50, TRUE)
		balloon_alert(user, "jammed! use unique action")
		return NONE
	if(prob(0.8))
		switch(rand(1,5))
			if(1)
				toggle_aim_assist(user)
			if(2)
				toggle_frontline_mode(user)
			if(3)
				toggle_motion_detector(user)
			if(4)
				toggle_ammo_type(user)
			if(5)
				toggle_lethal_mode(user)
		to_chat(user, SPAN_WARNING("The electronics in [src] malfunction!"))
		var/datum/effect_system/spark_spread/sparks = new
		sparks.set_up(5, 3, src)
		sparks.start()
		return NONE
	return ..()

/obj/item/weapon/gun/smartgun/clf/unique_action(mob/user)
	if(!jammed)
		return ..()
	jammed = !prob(20)
	playsound(src, "gun_jam_rack", 50, TRUE)
	balloon_alert(user, jammed ? "rack again" : "unjammed")

/obj/item/weapon/gun/smartgun/terminator/reload(mob/user, obj/item/ammo_magazine/magazine)
	if(!istype(src, /obj/item/weapon/gun/smartgun/terminator/low_threat) && !istype(magazine, /obj/item/ammo_magazine/smartgun/heap))
		balloon_alert(user, "HEAP drum required")
		return
	return ..()

/obj/item/weapon/gun/smartgun/terminator/low_threat/reload(mob/user, obj/item/ammo_magazine/magazine)
	if(magazine?.type != /obj/item/ammo_magazine/smartgun && !istype(magazine, /obj/item/ammo_magazine/smartgun/empty))
		balloon_alert(user, "standard drum required")
		return
	return ..()

/obj/item/ammo_magazine/smartgun/rusty
	name = "salvaged smartgun drum"
	icon_state = "m56f_drum"

/obj/item/ammo_magazine/smartgun/rusty/Initialize(mapload, spawn_empty)
	. = ..()
	if(!spawn_empty)
		current_rounds = rand(round(max_rounds * 0.56), max_rounds)
		update_icon()

/obj/item/weapon/gun/smartgun/get_icon_state(mob/user_mob, slot)
	if(slot == WEAR_BACK || slot == WEAR_J_STORE)
		return initial(item_state)
	return ..()

/obj/item/weapon/gun/smartgun/pve
	name = "\improper M56A2 Solar Devils smartgun"
	desc = "A Solar Devils M56A2. Its IFF controller locks the weapon into frontline mode while identification is enabled."
	frontline_enabled = TRUE
	actions_types = list(
		/datum/action/item_action/smartgun/toggle_lethal_mode,
		/datum/action/item_action/smartgun/toggle_ammo_type,
		/datum/action/item_action/smartgun/toggle_aim_assist,
		/datum/action/item_action/smartgun/toggle_motion_detector,
	)
