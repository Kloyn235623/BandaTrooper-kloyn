#if defined(UNIT_TESTS) && defined(DIMA_DAYLIGHT_TESTS)
/datum/unit_test/dima_daylight
	focus = TRUE

/datum/unit_test/dima_daylight/Run()
	var/area/open_air
	var/area/roofed
	var/turf/closed/wall/facade
	for(var/area/candidate as anything in GLOB.all_areas)
		if(!is_ground_level(candidate.z))
			continue
		if(candidate.daytime_affected)
			open_air = candidate
		else
			roofed = candidate
			if(!facade)
				for(var/turf/closed/wall/wall in candidate)
					if(wall.is_daylight_facade())
						facade = wall
						break
		if(open_air && roofed && facade)
			break
	if(!open_air || !roofed)
		return Fail("Need outdoor and sheltered ground areas", __FILE__, __LINE__)
	var/roofed_color = roofed.base_lighting_color
	var/roofed_alpha = roofed.base_lighting_alpha
	if(SSdima_daylight.request_profile("unknown"))
		return Fail("Unrecognized profile was accepted", __FILE__, __LINE__)

	for(var/profile in list("day", "dawn", "sunset", "night"))
		if(!SSdima_daylight.apply_profile(profile))
			return Fail("Could not apply [profile]", __FILE__, __LINE__)
		var/datum/dima_light_profile/settings = SSdima_daylight.active_profile
		if(open_air.base_lighting_color != settings.color || open_air.base_lighting_alpha != settings.brightness)
			return Fail("Ambient lighting failed for [profile]", __FILE__, __LINE__)
		if(roofed.base_lighting_color != roofed_color || roofed.base_lighting_alpha != roofed_alpha)
			return Fail("An outdoor preset modified a roofed area", __FILE__, __LINE__)
		if(facade && (!facade.daylight_facade || !facade.luminosity || !facade.opacity))
			return Fail("The perimeter wall lost its daylight or stopped occluding the interior", __FILE__, __LINE__)

/datum/unit_test/dima_rail_light
	focus = TRUE

/datum/unit_test/dima_rail_light/Run()
	var/list/north_cursor = rail_light_cursor_offset("map:8:16,11:16", 7, 0, 0)
	if(length(north_cursor) != 2 || north_cursor[1] != 0 || north_cursor[2] != 96)
		return Fail("A cursor north of the holder did not resolve on the main map", __FILE__, __LINE__)
	var/mob/living/carbon/human/person = allocate(/mob/living/carbon/human, run_loc_floor_bottom_left)
	var/obj/item/weapon/gun/rifle/m41a/rifle = allocate(/obj/item/weapon/gun/rifle/m41a, run_loc_floor_bottom_left)
	var/obj/item/attachable/flashlight/attachment = allocate(/obj/item/attachable/flashlight)
	attachment.Attach(rifle)
	person.put_in_r_hand(rifle)
	person.setDir(EAST)
	var/underlays_before = length(person.underlays)
	attachment.turn_light(person, TRUE, forced = TRUE)
	var/datum/component/overlay_lighting/light = rifle.GetComponent(/datum/component/overlay_lighting)
	if(!rifle.light_on || !light?.rail_cone_active || length(person.underlays) != underlays_before + 1)
		return Fail("Activating a held rail attachment did not project its cone", __FILE__, __LINE__)
	var/list/emitter = light.rail_light_muzzle(rifle)
	var/matrix/forward = light.cone.transform
	if(emitter[1] != 13 || emitter[2] != 0 || forward.c != -35 || forward.f != -48 || forward.b <= 0)
		return Fail("The beam origin and direction should match the east-facing muzzle", __FILE__, __LINE__)
	rifle.set_light_power(rifle.light_power + 0.1)
	rifle.set_light_color(COLOR_WHITE)
	if(length(person.underlays) != underlays_before + 1)
		return Fail("Changing the beam intensity or color added a second light", __FILE__, __LINE__)
	var/facing = person.dir
	light.rail_aim_holder = person
	light.rail_aim_angle = 90 + dir2angle(facing)
	light.cast_rail_flashlight(TRUE)
	if(person.dir != facing || (forward ~= light.cone.transform))
		return Fail("Changing aim did not turn the cone independently from its holder", __FILE__, __LINE__)

	attachment.turn_light(person, FALSE, forced = TRUE)
	if(rifle.light_on || length(person.underlays) != underlays_before)
		return Fail("Switching the flashlight off did not remove the cone immediately", __FILE__, __LINE__)

/datum/unit_test/gun_muzzle_emission
	focus = TRUE

/datum/unit_test/gun_muzzle_emission/Run()
	var/turf/destination = run_loc_floor_bottom_left
	var/mob/living/carbon/human/person = allocate(/mob/living/carbon/human, destination)
	var/obj/item/weapon/gun/rifle/m41a/rifle = allocate(/obj/item/weapon/gun/rifle/m41a, destination)
	rifle.set_gun_user(person)
	var/original_range = rifle.light_range
	rifle.muzzle_flash(90)
	var/obj/effect/temp_visual/gun_muzzle_emission/emission = locate() in destination
	if(!emission?.particles || !emission.light_on || emission.pixel_x != 13 || emission.pixel_y != 0)
		return Fail("The shot did not create its own lit powder smoke at the muzzle", __FILE__, __LINE__)
	if(rifle.light_on || rifle.light_range != original_range || !(rifle.muzzle_flash in person.vis_contents))
		return Fail("The muzzle flash modified the gun light or did not attach to its holder", __FILE__, __LINE__)
	emission.stop_emission()
	if(emission.light_on || emission.particles.spawning || emission.density || emission.opacity)
		return Fail("The shot emitter did not stop cleanly as a cosmetic effect", __FILE__, __LINE__)

/datum/unit_test/dima_fence_junction
	focus = TRUE

/datum/unit_test/dima_fence_junction/Run()
	var/turf/origin = run_loc_floor_bottom_left
	var/obj/structure/fence/first = allocate(/obj/structure/fence, origin)
	var/obj/structure/fence/neighbor = allocate(/obj/structure/fence, get_step(origin, NORTH))
	if(!(first.junction & NORTH) || !(neighbor.junction & SOUTH))
		return Fail("Adjacent fence segments did not connect", __FILE__, __LINE__)
	neighbor.forceMove(get_step(origin, EAST))
	if((first.junction & NORTH) || !(first.junction & EAST))
		return Fail("Moving a fence retained its old junction", __FILE__, __LINE__)
	qdel(neighbor)
	if(first.junction & EAST)
		return Fail("Removing a fence retained its old junction", __FILE__, __LINE__)
#endif
