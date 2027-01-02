#define AIRSPACE_DOCK_WIDTH 17
#define AIRSPACE_DOCK_HEIGHT 24
#define AIRSPACE_DOCK_X_OFFSET 8
#define AIRSPACE_DOCK_Y_OFFSET 12

/datum/controller/subsystem/mapping/proc/add_map_airspace(first_map_z, map_name, map_id)
	var/top_map_z = length(z_list)
	if(top_map_z < first_map_z)
		return

	var/datum/space_level/surface = get_level(top_map_z)
	var/datum/space_level/air = add_new_zlevel("[map_name] Airspace", list(
		ZTRAIT_AIRSPACE = TRUE,
		ZTRAIT_DOWN = -1,
	), contain_turfs = FALSE)
	surface.traits[ZTRAIT_UP] = 1
	var/list/surface_bounds = surface.bounds
	var/list/air_bounds = surface_bounds.Copy()
	air.bounds = air_bounds
	air.bounds[MAP_MINZ] = air.z_value
	air.bounds[MAP_MAXZ] = air.z_value
	if(map_id == GROUND_MAP)
		for(var/turf/tile in block(air.bounds[MAP_MINX], air.bounds[MAP_MINY], air.z_value, air.bounds[MAP_MAXX], air.bounds[MAP_MAXY], air.z_value))
			new /turf/open_space/colony_airspace(tile)
			CHECK_TICK

	var/minimum_x = air.bounds[MAP_MINX] + AIRSPACE_DOCK_X_OFFSET
	var/maximum_x = air.bounds[MAP_MAXX] - (AIRSPACE_DOCK_WIDTH - AIRSPACE_DOCK_X_OFFSET - 1)
	var/minimum_y = air.bounds[MAP_MINY] + AIRSPACE_DOCK_Y_OFFSET
	var/maximum_y = air.bounds[MAP_MAXY] - (AIRSPACE_DOCK_HEIGHT - AIRSPACE_DOCK_Y_OFFSET - 1)
	if(minimum_x > maximum_x || minimum_y > maximum_y)
		return
	var/x = round((minimum_x + maximum_x) / 2)
	var/y = round((minimum_y + maximum_y) / 2)
	new /obj/docking_port/stationary/marine_dropship/airspace(locate(x, y, air.z_value), map_name, map_id)

/obj/docking_port/stationary/marine_dropship/airspace
	name = "airspace"
	auto_open = FALSE
	width = AIRSPACE_DOCK_WIDTH
	height = AIRSPACE_DOCK_HEIGHT
	dwidth = AIRSPACE_DOCK_X_OFFSET
	dheight = AIRSPACE_DOCK_Y_OFFSET

/obj/docking_port/stationary/marine_dropship/airspace/New(loc, map_name, map_id)
	name = "[map_name] airspace"
	id = "[map_id]_airspace"
	return ..()

/proc/land_airspace_movable(turf/origin, atom/movable/arriving)
	if(arriving.flags_atom & NO_ZFALL || arriving.anchored)
		return
	var/turf/destination = SSmapping.get_turf_below(origin)
	for(var/level in 1 to length(SSmapping.z_list))
		if(!istype(destination, /turf/open_space))
			break
		destination = SSmapping.get_turf_below(destination)
	if(destination && !destination.density && !istype(destination, /turf/open_space))
		arriving.forceMove(destination)

#undef AIRSPACE_DOCK_WIDTH
#undef AIRSPACE_DOCK_HEIGHT
#undef AIRSPACE_DOCK_X_OFFSET
#undef AIRSPACE_DOCK_Y_OFFSET

#if defined(UNIT_TESTS) && defined(FIELD_AIRSPACE_TESTS)
/datum/unit_test/field_airspace
	focus = TRUE

/datum/unit_test/field_airspace/Run()
	var/list/air_levels = SSmapping.levels_by_trait(ZTRAIT_AIRSPACE)
	if(length(air_levels) != (1))
		return Fail("Only the colony should have an air level", __FILE__, __LINE__)
	var/datum/space_level/air = SSmapping.get_level(air_levels[1])
	var/turf/sky = locate(air.bounds[MAP_MINX], air.bounds[MAP_MINY], air.z_value)
	if(!istype(sky, /turf/open_space/colony_airspace))
		return Fail("Invalid sky turf", __FILE__, __LINE__)
	var/turf/surface = SSmapping.get_turf_below(sky)
	if(isnull(surface))
		return Fail("No colony below sky", __FILE__, __LINE__)
	if(SSmapping.get_turf_above(surface) != (sky))
		return Fail("Broken vertical link", __FILE__, __LINE__)
#endif
