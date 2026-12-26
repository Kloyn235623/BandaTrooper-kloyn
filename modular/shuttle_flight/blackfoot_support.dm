/obj/structure/bed/chair/comfy/vehicle/driver/proc/can_drive_vehicle(mob/driver)
	return skillcheck(driver, SKILL_VEHICLE, required_skill)

/obj/item/explosive/grenade/high_explosive/impact/proc/detonate_impact(direction)
	if(explosion_power)
		cell_explosion(get_turf(src), explosion_power, explosion_falloff, falloff_mode, direction, cause_data)
	if(shrapnel_count)
		create_shrapnel(loc, shrapnel_count, , ,shrapnel_type, cause_data)
	qdel(src)

/datum/ammo/grenade_container/doorgun
	flags_ammo_behavior = AMMO_EXPLOSIVE | AMMO_STRIKES_SURFACE

/datum/ammo/grenade_container/doorgun/on_hit_mob(mob/target, obj/projectile/projectile)
	detonate_shell(get_turf(target), projectile)

/datum/ammo/grenade_container/doorgun/on_hit_turf(turf/target, obj/projectile/projectile)
	detonate_shell(target, projectile)

/datum/ammo/grenade_container/doorgun/drop_nade(obj/projectile/projectile)
	detonate_shell(get_turf(projectile), projectile)

/datum/ammo/grenade_container/doorgun/proc/detonate_shell(turf/impact, obj/projectile/projectile)
	if(!impact)
		return
	var/obj/item/explosive/grenade/high_explosive/impact/grenade = new nade_type(impact)
	grenade.cause_data = projectile.weapon_cause_data
	grenade.detonate_impact(projectile.dir)

/obj/item/hardpoint/proc/resolve_blackfoot_surface(atom/target)
	var/turf/destination = get_turf(target)
	while(istype(destination, /turf/open_space))
		var/turf/below = SSmapping.get_turf_below(destination)
		if(!below || below.z >= destination.z)
			return
		destination = below
	return destination

/obj/item/hardpoint/secondary/doorgun/get_origin_turf()
	var/turf/origin = ..()
	if(istype(origin, /turf/open_space/colony_airspace))
		return resolve_blackfoot_surface(origin)
	return origin

/obj/structure/bed/chair/comfy/vehicle/driver/blackfoot/can_drive_vehicle(mob/driver)
	return skillcheck(driver, SKILL_PILOT, required_skill)

/datum/tacmap/blackfoot/ui_status(mob/user)
	return user.interactee == owner ? UI_INTERACTIVE : UI_CLOSE

/obj/vehicle/multitile/blackfoot/proc/get_takeoff_destination()
	var/turf/destination = get_turf(src)
	for(var/level in 1 to length(SSmapping.z_list))
		if(!fits_in_turf(destination))
			return
		if(SSmapping.level_trait(destination.z, ZTRAIT_AIRSPACE))
			return destination
		destination = SSmapping.get_turf_above(destination)

/turf/open_space/blackfoot
	var/target_x
	var/target_y
	var/target_z
	var/should_fall = FALSE

/turf/open_space/blackfoot/update_vis_contents()
	vis_contents.Cut()
	for(var/obj/vis_contents_holder/holder in src)
		qdel(holder)
	var/turf/below = locate(target_x, target_y, target_z)
	if(below)
		new /obj/vis_contents_holder(src, below, 0, FALSE)

/turf/open_space/blackfoot/Enter(atom/movable/mover, atom/forget)
	. = ..()
	if(!.)
		return
	var/turf/destination = locate(target_x, target_y, target_z)
	if(!destination || destination.density)
		return FALSE
	for(var/atom/movable/blocker in destination)
		if(blocker.density && !ismob(blocker))
			return FALSE

/turf/open_space/blackfoot/Entered(atom/movable/arriving, atom/old_loc)
	. = ..()
	if(arriving.loc != src || arriving.flags_atom & NO_ZFALL)
		return
	var/turf/destination = locate(target_x, target_y, target_z)
	var/height = should_fall
	for(var/level in 1 to length(SSmapping.z_list))
		if(!istype(destination, /turf/open_space))
			break
		destination = SSmapping.get_turf_below(destination)
		height++
	if(!destination || destination.density || istype(destination, /turf/open_space))
		return
	arriving.forceMove(destination)
	if(height && isliving(arriving))
		var/mob/living/falling = arriving
		falling.apply_damage(15 * height, BRUTE)
		falling.KnockDown(height)

/datum/equipment_preset/uscm_ship/op
	name = "USCM Operations Pilot (OP) (Cryo)"
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE

	idtype = /obj/item/card/id/silver
	access = list(ACCESS_MARINE_COMMAND, ACCESS_MARINE_DROPSHIP, ACCESS_MARINE_PILOT)
	assignment = JOB_OPERATIONS_PILOT
	paygrades = list(PAY_SHORT_MO1 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "OP"
	skills = /datum/skills/operations_pilot

	minimap_icon = "op"
	minimap_background = "background_command"

/datum/equipment_preset/uscm_ship/op/load_gear(mob/living/carbon/human/new_human)
	var/back_item = /obj/item/storage/backpack/satchel
	if(new_human.client && new_human.client.prefs && (new_human.client.prefs.backbag == 1))
		back_item = /obj/item/storage/backpack/marine

	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/mcom(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new back_item(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/officer/pilot(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/knife(new_human), WEAR_FEET)

/area/almayer/hallways/hangar/blackfoot_launch
	name = "\improper Blackfoot Launch Bay"
	ceiling = CEILING_NONE
