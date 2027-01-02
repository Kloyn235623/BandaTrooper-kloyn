#if defined(UNIT_TESTS) || defined(SPACEMAN_DMM)
#ifdef CAMPAIGN_HANGAR_TESTS
/datum/unit_test/shuttle_flight_airlock
	focus = TRUE
#endif

/datum/unit_test/shuttle_flight_airlock/Run()
	var/checked = 0
	for(var/obj/docking_port/stationary/marine_dropship/airlock/inner/inner_port in GLOB.dropship_airlock_docking_ports)
		if(!inner_port.linked_outer)
			return Fail("[inner_port] has no outer port", __FILE__, __LINE__)
		if(inner_port.linked_outer.linked_inner != inner_port)
			return Fail("[inner_port] has an incorrect outer link", __FILE__, __LINE__)
		if(inner_port.linked_outer.dropship_airlock_id != inner_port.dropship_airlock_id)
			return Fail("[inner_port] has mismatched identifiers", __FILE__, __LINE__)
		if(inner_port.roundstart_template && !inner_port.get_docked())
			return Fail("[inner_port] has no loaded dropship", __FILE__, __LINE__)
		if(inner_port.id == "dock" || inner_port.dropship_airlock_id == "generic")
			return Fail("[inner_port] lost its mapped identifiers", __FILE__, __LINE__)
		if(length(inner_port.floodlights) < 4)
			return Fail("[inner_port] has no paired side warning lights", __FILE__, __LINE__)
		for(var/obj/structure/machinery/floodlight/landing/dropship_airlock/light as anything in inner_port.floodlights)
			if(!(light.icon_state in icon_states(light.icon)))
				return Fail("[inner_port] has a warning light without a sprite", __FILE__, __LINE__)
		var/obj/docking_port/stationary/marine_dropship/airlock/outer/outer_port = inner_port.linked_outer
		var/turf/left_wall = locate(outer_port.x + outer_port.airlock_x_offset - 8, outer_port.y + outer_port.airlock_y_offset, outer_port.z)
		var/turf/right_wall = locate(outer_port.x + outer_port.airlock_x_offset + 8, outer_port.y + outer_port.airlock_y_offset, outer_port.z)
		if(!istype(left_wall, /turf/closed/wall) || !istype(right_wall, /turf/closed/wall))
			return Fail("[inner_port] lower chamber has open sides", __FILE__, __LINE__)
		for(var/turf/chamber_turf as anything in block(locate(outer_port.x + outer_port.airlock_x_offset - 7, outer_port.y + outer_port.airlock_y_offset - 12, outer_port.z), locate(outer_port.x + outer_port.airlock_x_offset + 7, outer_port.y + outer_port.airlock_y_offset + 12, outer_port.z)))
			if(istype(chamber_turf, /turf/open/space))
				return Fail("[inner_port] lower chamber has space beside its hatch", __FILE__, __LINE__)
		if(inner_port.get_docked())
			var/obj/docking_port/mobile/marine_dropship/dropship = inner_port.get_docked()
			var/obj/structure/machinery/computer/shuttle/dropship/flight/console = dropship.getControlConsole()
			if(!console || console.get_linked_airlock() != inner_port || !console.get_airlock_ui_data())
				return Fail("[inner_port] cannot be controlled from its dropship console", __FILE__, __LINE__)
			var/list/hull = list()
			for(var/turf/tile in dropship.return_turfs())
				if(istype(tile, /turf/closed/shuttle) || istype(tile, /turf/open/shuttle))
					hull[tile] = list(tile.icon, tile.icon_state, tile.plane, tile.layer)
			if(!length(hull))
				return Fail("Missing shuttle hull at [inner_port]", __FILE__, __LINE__)
			var/was_active = SSfz_transitions.airlock_active[inner_port.dropship_airlock_id]
			SSfz_transitions.toggle_selective_update(TRUE, inner_port.dropship_airlock_id)
			var/visible_copies = 0
			for(var/obj/effect/projector/airlock/projector in inner_port.tracked_airlock_projectors)
				if(projector.projected_floor && hull[get_turf(projector.projected_floor)])
					visible_copies++
			SSfz_transitions.toggle_selective_update(was_active, inner_port.dropship_airlock_id)
			if(!visible_copies)
				return Fail("Missing airlock projections under [dropship]", __FILE__, __LINE__)
			for(var/turf/tile as anything in hull)
				var/list/before = hull[tile]
				if(tile.icon != before[1] || tile.icon_state != before[2] || tile.plane != before[3] || tile.layer != before[4])
					return Fail("Projection overwrote [tile] at [COORD(tile)]", __FILE__, __LINE__)
		checked++
	if(SSmapping.configs[SHIP_MAP].map_name == "USS Golden Arrow (Campaign)")
		if(checked != 3)
			return Fail("Campaign needs three linked hangar airlocks", __FILE__, __LINE__)
		var/paired = 0
		for(var/obj/structure/machinery/treadmill/console/panel in world)
			if(istype(get_area(panel), /area/almayer/living/gym) && panel.second_half_ref?.resolve())
				paired++
		if(paired != 2)
			return Fail("Both campaign gym treadmills must have working consoles", __FILE__, __LINE__)
	if(SSmapping.configs[SHIP_MAP].map_name == "SSV Laituri" && checked != 1)
		return Fail("Laituri must have one linked hangar airlock", __FILE__, __LINE__)
	if(!("close" in icon_states('modular/shuttle_flight/icons/effects/airlock_inner.dmi')))
		return Fail("Inner airlock close sprite is missing", __FILE__, __LINE__)
	if(!("close" in icon_states('modular/shuttle_flight/icons/effects/airlock_outer.dmi')))
		return Fail("Outer airlock close sprite is missing", __FILE__, __LINE__)

/datum/unit_test/shuttle_flight_outer_hatch/Run()
	var/obj/docking_port/stationary/marine_dropship/airlock/inner/inner_port
	for(var/obj/docking_port/stationary/marine_dropship/airlock/inner/candidate in GLOB.dropship_airlock_docking_ports)
		if(candidate.get_docked())
			inner_port = candidate
			break
	if(!inner_port)
		return
	inner_port.linked_outer.get_outer_airlock_turf_lists()
	inner_port.update_outer_airlock(TRUE, forced = TRUE)
	var/start_time = world.time
	while(inner_port.processing && world.time - start_time < 100)
		sleep(1)
	if(inner_port.processing)
		return Fail("Outer hatch did not finish opening", __FILE__, __LINE__)
	var/checked = 0
	for(var/turf/hatch_turf as anything in inner_port.outer_airlock_turf_lists)
		if(!istype(hatch_turf, /turf/open/floor/hangar_airlock/outer))
			continue
		checked++
		if(hatch_turf.icon != 'icons/turf/floors/space.dmi')
			return Fail("Open outer hatch still displays a floor", __FILE__, __LINE__)
	inner_port.update_outer_airlock(FALSE, forced = TRUE)
	start_time = world.time
	while(inner_port.processing && world.time - start_time < 100)
		sleep(1)
	if(inner_port.processing)
		return Fail("Outer hatch did not finish closing", __FILE__, __LINE__)
	if(!checked)
		return Fail("Outer hatch contains no mapped floor turfs", __FILE__, __LINE__)
	for(var/turf/hatch_turf as anything in inner_port.outer_airlock_turf_lists)
		if(istype(hatch_turf, /turf/open/floor/hangar_airlock/outer) && hatch_turf.icon != 'icons/turf/almayer.dmi')
			return Fail("Closed outer hatch still displays space", __FILE__, __LINE__)
#endif

#if defined(UNIT_TESTS) && defined(CAMPAIGN_HANGAR_TESTS)
/datum/unit_test/blackfoot_rear_switch
	focus = TRUE

/datum/unit_test/blackfoot_rear_switch/Run()
	var/obj/vehicle/multitile/blackfoot/craft = allocate(/obj/vehicle/multitile/blackfoot)
	var/deadline = world.time + 15 SECONDS
	while(!craft.back_door && world.time < deadline)
		sleep(1)
	if(!craft.back_door)
		return Fail("Blackfoot has no rear door", __FILE__, __LINE__)
	var/obj/structure/machinery/door_control/blackfoot_rear_door/panel
	for(var/obj/structure/machinery/door_control/blackfoot_rear_door/candidate in range(8, craft.back_door))
		if(candidate.linked_blackfoot == craft)
			panel = candidate
			break
	if(!panel || !panel.alpha || !panel.mouse_opacity || !(panel.icon_state in icon_states(panel.icon)))
		return Fail("Blackfoot rear switch missing or invisible", __FILE__, __LINE__)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human, get_turf(panel))
	panel.attack_hand(user)
	if(!craft.back_door.open)
		return Fail("Blackfoot rear switch did not open door", __FILE__, __LINE__)
	var/turf/open_space/blackfoot/ramp = get_step(craft.back_door, NORTH)
	if(!istype(ramp) || !locate(ramp.target_x, ramp.target_y, ramp.target_z))
		return Fail("Blackfoot ramp has no exterior destination", __FILE__, __LINE__)
	panel.attack_hand(user)
	if(craft.back_door.open)
		return Fail("Blackfoot rear switch did not close door", __FILE__, __LINE__)
	sleep(1 SECONDS)
#endif
