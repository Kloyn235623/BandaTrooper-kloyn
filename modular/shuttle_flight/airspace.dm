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

	var/x = round((air.bounds[MAP_MINX] + air.bounds[MAP_MAXX]) / 2)
	var/y = round((air.bounds[MAP_MINY] + air.bounds[MAP_MAXY]) / 2)
	if(x <= 8 || x + 8 > world.maxx || y <= 12 || y + 12 > world.maxy)
		return
	new /obj/docking_port/stationary/marine_dropship/airspace(locate(x, y, air.z_value), map_name, map_id)

/obj/docking_port/stationary/marine_dropship/airspace
	name = "airspace"
	auto_open = FALSE
	width = 17
	height = 24
	dwidth = 8
	dheight = 12

/obj/docking_port/stationary/marine_dropship/airspace/New(loc, map_name, map_id)
	name = "[map_name] airspace"
	id = "[map_id]_airspace"
	return ..()

/turf/open/space/proc/handle_airspace_entry(atom/movable/arriving)
	if(!SSmapping.level_trait(z, ZTRAIT_AIRSPACE))
		return FALSE
	if(arriving.flags_atom & NO_ZFALL || arriving.anchored)
		return TRUE
	var/turf/destination = SSmapping.get_turf_below(src)
	for(var/level in 1 to length(SSmapping.z_list))
		if(!istype(destination, /turf/open_space))
			break
		destination = SSmapping.get_turf_below(destination)
	if(destination && !destination.density && !istype(destination, /turf/open_space))
		arriving.forceMove(destination)
	return TRUE
