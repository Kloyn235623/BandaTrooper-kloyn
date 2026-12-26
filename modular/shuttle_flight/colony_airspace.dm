/turf/open_space/colony_airspace
	name = "airspace over the colony"
	baseturfs = /turf/open_space/colony_airspace
	luminosity = 1
	var/is_projecting = FALSE
	var/list/projections

/turf/open_space/colony_airspace/Initialize()
	..()
	return INITIALIZE_HINT_NORMAL

/turf/open_space/colony_airspace/Destroy(force)
	clear_colony_projection()
	return ..()

/turf/open_space/colony_airspace/handle_open_space_entry(atom/movable/moving)
	land_airspace_movable(src, moving)

/turf/open_space/colony_airspace/on_throw_end(atom/movable/thrown_atom)
	. = ..()
	land_airspace_movable(src, thrown_atom)

/turf/open_space/colony_airspace/can_look_up_from(turf/below)
	var/area/location = get_area(below)
	return istype(below, /turf/open) && !istype(below, /turf/open/space) && location?.ceiling <= CEILING_GLASS

/turf/open_space/colony_airspace/proc/set_colony_projection(enabled)
	if(is_projecting == enabled)
		return
	is_projecting = enabled
	update_vis_contents()

/turf/open_space/colony_airspace/proc/clear_colony_projection()
	QDEL_LIST(projections)

/turf/open_space/colony_airspace/update_vis_contents()
	clear_colony_projection()
	if(!is_projecting)
		return
	var/turf/below = SSmapping.get_turf_below(src)
	var/maximum_depth = OPEN_SPACE_PLANE_START - OPEN_SPACE_PLANE_END
	for(var/depth in 0 to maximum_depth)
		if(!below)
			break
		var/area/location = get_area(below)
		if(istype(below, /turf/open) && !istype(below, /turf/open/space) && location?.ceiling > CEILING_GLASS)
			var/roof_type = /obj/vis_contents_holder/colony_roof
			switch(location.ceiling)
				if(CEILING_UNDERGROUND_ALLOW_CAS, CEILING_UNDERGROUND_BLOCK_CAS, CEILING_DEEP_UNDERGROUND, CEILING_UNDERGROUND_METAL_ALLOW_CAS, CEILING_UNDERGROUND_METAL_BLOCK_CAS, CEILING_DEEP_UNDERGROUND_METAL)
					roof_type = /obj/vis_contents_holder/colony_roof/rock
				if(CEILING_SANDSTONE_ALLOW_CAS)
					roof_type = /obj/vis_contents_holder/colony_roof/sandstone
			LAZYADD(projections, new roof_type(src, null, depth, FALSE))
			break
		LAZYADD(projections, new /obj/vis_contents_holder(src, below, depth, FALSE))
		if(!istransparentturf(below))
			break
		below = SSmapping.get_turf_below(below)

/obj/vis_contents_holder/colony_roof
	icon = 'icons/turf/floors/floors.dmi'
	icon_state = "plating"
	color = "#606c73"

/obj/vis_contents_holder/colony_roof/rock
	icon = 'icons/turf/walls/jungle_soro_rock_walls.dmi'
	icon_state = "strata_jungle"
	color = "#b2ada3"

/obj/vis_contents_holder/colony_roof/sandstone
	icon = 'icons/turf/walls/kutjevo/kutjevo.dmi'
	icon_state = "rock_border"
	color = "#c8ac89"

SUBSYSTEM_DEF(colony_airview)
	name = "Colony airspace view"
	flags = SS_NO_INIT
	wait = 0.3 SECONDS
	priority = SS_PRIORITY_SOUNDSCAPE
	var/list/previous_tiles = list()
	var/list/visible_tiles
	var/list/viewers

/datum/controller/subsystem/colony_airview/fire(resumed)
	if(!resumed)
		viewers = GLOB.clients.Copy()
		visible_tiles = list()
	while(length(viewers))
		var/client/viewer = viewers[length(viewers)]
		viewers.len--
		var/turf/open_space/colony_airspace/eye_turf = get_turf(viewer?.eye ? viewer.eye : viewer?.mob)
		if(istype(eye_turf))
			var/list/dimensions = getviewsize(viewer.view)
			var/horizontal = ceil(dimensions[1] / 2) + 2
			var/vertical = ceil(dimensions[2] / 2) + 2
			for(var/turf/open_space/colony_airspace/tile in block(max(1, eye_turf.x - horizontal), max(1, eye_turf.y - vertical), eye_turf.z, min(world.maxx, eye_turf.x + horizontal), min(world.maxy, eye_turf.y + vertical), eye_turf.z))
				if(visible_tiles[tile])
					continue
				visible_tiles[tile] = TRUE
				tile.set_colony_projection(TRUE)
		if(MC_TICK_CHECK)
			return
	while(length(previous_tiles))
		var/turf/open_space/colony_airspace/old = previous_tiles[length(previous_tiles)]
		previous_tiles.len--
		if(istype(old) && !visible_tiles[old])
			old.set_colony_projection(FALSE)
		if(MC_TICK_CHECK)
			return
	previous_tiles = visible_tiles
