
/datum/dima_light_profile
	var/color
	var/brightness

/datum/dima_light_profile/New(color, brightness)
	src.color = color
	src.brightness = brightness

SUBSYSTEM_DEF(dima_daylight)
	name = "Outdoor daylight"
	flags = SS_NO_INIT
	wait = 0.7 SECONDS
	priority = SS_PRIORITY_SOUNDSCAPE
	can_fire = FALSE
	var/selected_profile
	var/pending_profile
	var/datum/dima_light_profile/active_profile
	var/static/list/profiles = list(
		"day" = new /datum/dima_light_profile("#FFF4DC", 200),
		"dawn" = new /datum/dima_light_profile("#F3BA8C", 116),
		"sunset" = new /datum/dima_light_profile("#EC965E", 91),
		"night" = new /datum/dima_light_profile("#778FC5", 26),
	)

/datum/controller/subsystem/dima_daylight/proc/request_profile(profile)
	if(!istext(profile) || !profiles[profile] || profile == (pending_profile || selected_profile))
		return FALSE
	pending_profile = profile
	can_fire = TRUE
	return TRUE

/datum/controller/subsystem/dima_daylight/fire(resumed = FALSE)
	can_fire = FALSE
	var/profile = pending_profile
	pending_profile = null
	if(profile)
		apply_profile(profile)

/datum/controller/subsystem/dima_daylight/proc/apply_profile(profile)
	var/datum/dima_light_profile/settings = profiles[profile]
	if(!settings)
		return FALSE
	var/list/ground_levels = SSmapping.levels_by_trait(ZTRAIT_GROUND)
	var/mutable_appearance/facade_light = mutable_appearance('icons/effects/alphacolors.dmi', "white")
	facade_light.plane = LIGHTING_PLANE
	facade_light.layer = LIGHTING_PRIMARY_LAYER
	facade_light.blend_mode = BLEND_ADD
	facade_light.alpha = round(settings.brightness * 0.8)
	facade_light.color = settings.color
	for(var/area/location as anything in GLOB.all_areas)
		if(!(location.z in ground_levels))
			continue
		if(daylight_exposed(location))
			location.set_base_lighting(settings.color, settings.brightness)
		else
			for(var/turf/closed/wall/wall in location)
				wall.apply_daylight_facade(facade_light)
				CHECK_TICK
		CHECK_TICK
	selected_profile = profile
	active_profile = settings
	active_facade_light = facade_light
	update_doorway_lights(settings)
	return TRUE

/datum/controller/subsystem/dima_daylight
	var/mutable_appearance/active_facade_light

/proc/daylight_exposed(area/location)
	return location?.daytime_affected && location.ceiling <= CEILING_GLASS

/turf
	var/mutable_appearance/daylight_facade

/turf/closed/wall/proc/is_daylight_facade()
	if(!opacity || daylight_exposed(get_area(src)))
		return FALSE
	for(var/direction in GLOB.cardinals)
		var/turf/open/outside = get_step(src, direction)
		if(istype(outside) && !istype(outside, /turf/open/space) && daylight_exposed(get_area(outside)))
			return TRUE
	return FALSE

/turf/closed/wall/proc/apply_daylight_facade(mutable_appearance/daylight)
	var/mutable_appearance/next_facade = is_daylight_facade() ? daylight : null
	if(next_facade == daylight_facade)
		return
	if(daylight_facade)
		overlays -= daylight_facade
	daylight_facade = next_facade
	if(daylight_facade)
		overlays += daylight_facade
		luminosity = max(luminosity, 1)
	else
		static_lighting_object?.update()

/datum/controller/subsystem/dima_daylight/proc/refresh_facade_at(turf/changed)
	if(!active_facade_light || !is_ground_level(changed.z))
		return
	if(istype(changed, /turf/closed/wall))
		var/turf/closed/wall/wall = changed
		wall.apply_daylight_facade(active_facade_light)
	for(var/direction in GLOB.cardinals)
		var/turf/closed/wall/neighbor = get_step(changed, direction)
		if(istype(neighbor))
			neighbor.apply_daylight_facade(active_facade_light)
	for(var/obj/structure/machinery/door/door in range(3, changed))
		if(door in GLOB.doorway_light_sources)
			door.refresh_doorway_daylight()
