#if defined(UNIT_TESTS) && defined(DIMA_DAYLIGHT_TESTS)
/datum/unit_test/dima_daylight
	focus = TRUE

/datum/unit_test/dima_daylight/Run()
	var/area/open_air
	var/area/roofed
	for(var/area/candidate as anything in GLOB.all_areas)
		if(!is_ground_level(candidate.z))
			continue
		if(candidate.daytime_affected)
			open_air = candidate
		else
			roofed = candidate
		if(open_air && roofed)
			break
	if(!open_air || !roofed)
		return Fail("Need outdoor and sheltered ground areas", __FILE__, __LINE__)
	var/roofed_color = roofed.base_lighting_color
	var/roofed_alpha = roofed.base_lighting_alpha
	if(SSdima_daylight.request_profile("unknown"))
		return Fail("Unrecognized profile was accepted", __FILE__, __LINE__)

	var/mob/living/carbon/human/person = allocate(/mob/living/carbon/human)
	var/obj/structure/surface/table/table = allocate(/obj/structure/surface/table)
	var/list/transforms = list()
	for(var/profile in list("day", "dawn", "sunset", "night"))
		if(!SSdima_daylight.apply_profile(profile))
			return Fail("Could not apply [profile]", __FILE__, __LINE__)
		var/datum/dima_light_profile/settings = SSdima_daylight.active_profile
		if(open_air.base_lighting_color != settings.color || open_air.base_lighting_alpha != settings.brightness)
			return Fail("Ambient lighting failed for [profile]", __FILE__, __LINE__)
		if(roofed.base_lighting_color != roofed_color || roofed.base_lighting_alpha != roofed_alpha)
			return Fail("An outdoor preset modified a roofed area", __FILE__, __LINE__)
		for(var/atom/movable/caster in list(person, table))
			var/image/projection = SSdima_daylight.create_shadow(caster, settings)
			if(projection.loc != caster || projection.plane != FLOOR_PLANE || projection.alpha <= 0)
				return Fail("Invalid [profile] shadow for [caster]", __FILE__, __LINE__)
		var/image/ground_shadow = SSdima_daylight.create_shadow(table, settings)
		var/matrix/projection = ground_shadow.transform
		transforms |= "[projection.a],[projection.b],[projection.c],[projection.d],[projection.e],[projection.f]"
	if(length(transforms) != 4)
		return Fail("The four profiles need distinct shadow projections", __FILE__, __LINE__)

/datum/unit_test/dima_shadow_and_rail_light
	focus = TRUE

/datum/unit_test/dima_shadow_and_rail_light/Run()
	var/mob/living/carbon/human/person = allocate(/mob/living/carbon/human, run_loc_floor_bottom_left)
	var/mob/living/carbon/xenomorph/runner/runner = allocate(/mob/living/carbon/xenomorph/runner, run_loc_floor_top_right)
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

	var/datum/dima_light_profile/profile = SSdima_daylight.profiles["day"]
	runner.underlays += light.cone
	for(var/mob/living/caster in list(person, runner))
		var/image/projected = SSdima_daylight.create_shadow(caster, profile)
		if(!projected || length(projected.underlays) || projected.dir != caster.dir)
			return Fail("A [caster] shadow copied a functional light or lost its orientation", __FILE__, __LINE__)
	runner.underlays -= light.cone
	attachment.turn_light(person, FALSE, forced = TRUE)
	if(rifle.light_on || length(person.underlays) != underlays_before)
		return Fail("Switching the flashlight off did not remove the cone immediately", __FILE__, __LINE__)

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
