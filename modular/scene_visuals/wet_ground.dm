#define WET_GROUND_RADIUS 7
#define WET_GROUND_DRY_TIME (18 SECONDS)

/turf/proc/is_outdoor_rain_surface()
	var/area/location = loc
	if(!location?.weather_enabled || location.ceiling > CEILING_NONE || !SSweather.weather_areas.Find(location))
		return FALSE
	var/turf/above = SSmapping.get_turf_above(src)
	return !above || istype(above, /turf/open/space) || istransparentturf(above)

/turf/proc/outdoor_rain_rate()
	var/rate = SSweather.weather_event_instance?.visor_rain_rate
	return SSweather.is_weather_event && rate && is_outdoor_rain_surface() ? rate : 0

/turf/open/proc/wet_ground_state(raining)
	if(istype(src, /turf/open/space) || density)
		return
	var/variant = (x + y * 3) % 5
	var/turf/open/gm/river/water = src
	if(istype(water) && !water.covered)
		return raining && variant < 2 ? "ripples[variant]" : "water"
	if(get_dirt_type() != NO_DIRT || istype(src, /turf/open/floor/wood))
		return "earth"
	if(istype(src, /turf/open/floor) || istype(src, /turf/open/asphalt))
		if(variant == 0)
			return raining ? "puddle_rain" : "puddle"
		return projectile_surface_material() == "stone" ? "earth" : "metal"

/image/wet_ground
	var/last_exposed_at

/client
	var/list/wet_ground_images

SUBSYSTEM_DEF(wet_ground)
	name = "Wet ground"
	flags = SS_NO_INIT
	priority = SS_PRIORITY_SOUNDSCAPE
	wait = 1 SECONDS
	var/wetness = 0
	var/was_wet = FALSE
	var/list/current_run

/datum/controller/subsystem/wet_ground/fire(resumed)
	if(!resumed)
		var/rate = SSweather.is_weather_event ? SSweather.weather_event_instance?.visor_rain_rate : 0
		wetness = next_ground_wetness(wetness, rate, wait)
		if(wetness <= 0 && !was_wet)
			return
		was_wet = wetness > 0
		current_run = GLOB.clients.Copy()
	while(length(current_run))
		var/client/viewer = current_run[length(current_run)]
		current_run.len--
		viewer?.refresh_wet_ground(wetness)
		if(MC_TICK_CHECK)
			return

/proc/next_ground_wetness(wetness, rain_rate, elapsed)
	if(rain_rate > 0)
		return min(1, wetness + rain_rate * elapsed / (1 SECONDS))
	return max(0, wetness - elapsed / WET_GROUND_DRY_TIME)

/client/proc/refresh_wet_ground(wetness)
	var/list/previous = wet_ground_images
	var/list/current
	var/turf/center = get_turf(eye || mob)
	if(wetness > 0 && center && is_ground_level(center.z))
		var/raining = SSweather.is_weather_event && SSweather.weather_event_instance?.visor_rain_rate
		for(var/turf/open/ground in view(WET_GROUND_RADIUS, center))
			var/image/wet_ground/patch = previous?[ground]
			var/exposed = ground.is_outdoor_rain_surface()
			if(!exposed && !patch)
				continue
			var/amount = exposed ? wetness : wetness * max(0, 1 - (world.time - patch.last_exposed_at) / WET_GROUND_DRY_TIME)
			var/state = ground.wet_ground_state(raining && exposed)
			var/opacity = round(amount * 255, 17)
			if(!state || opacity <= 0)
				continue
			if(!patch || patch.icon_state != state)
				if(patch)
					images -= patch
				var/last_exposed = patch?.last_exposed_at
				patch = new('modular/scene_visuals/icons/wet_ground.dmi', ground, state, ABOVE_TURF_LAYER + 0.005)
				patch.last_exposed_at = last_exposed
				patch.plane = FLOOR_PLANE
				patch.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
				images += patch
			if(exposed)
				patch.last_exposed_at = world.time
			if(patch.alpha != opacity)
				patch.alpha = opacity
			LAZYSET(current, ground, patch)
			LAZYREMOVE(previous, ground)
	for(var/turf/old as anything in previous)
		images -= previous[old]
	wet_ground_images = current

#undef WET_GROUND_RADIUS
#undef WET_GROUND_DRY_TIME
