/atom/proc/projectile_surface_material()
	return

/turf/closed/wall/projectile_surface_material()
	return "metal"

/turf/closed/wall/wood/projectile_surface_material()
	return "wood"

/turf/closed/wall/rock/projectile_surface_material()
	return "stone"

/turf/closed/wall/mineral/sandstone/projectile_surface_material()
	return "stone"

/turf/open/asphalt/projectile_surface_material()
	return "stone"

/turf/open/floor/hybrisa/tile/cementflat/projectile_surface_material()
	return "stone"

/turf/open/hybrisa/street/projectile_surface_material()
	return "stone"

/turf/open/floor/plating/projectile_surface_material()
	return "metal"

/turf/open/floor/wood/projectile_surface_material()
	return "wood"

/obj/structure/barricade/wooden/projectile_surface_material()
	return "wood"

/obj/structure/barricade/metal/projectile_surface_material()
	return "metal"

/obj/structure/fence/projectile_surface_material()
	return "metal"

/obj/structure/machinery/door/projectile_surface_material()
	return glass ? null : "metal"

/proc/show_surface_impact(atom/target, obj/projectile/projectile, offset_x = 0, offset_y = 0)
	if(!projectile?.ammo || !((projectile.ammo.flags_ammo_behavior | projectile.projectile_override_flags) & AMMO_BALLISTIC))
		return FALSE
	var/material = target.projectile_surface_material()
	var/turf/impact = get_turf(target)
	if(!material || !impact)
		return FALSE
	var/size_x = clamp(projectile.pixel_x + offset_x, -12, 12)
	var/size_y = clamp(projectile.pixel_y + offset_y, -12, 12)
	var/angle = projectile.angle + 180
	new /obj/effect/temp_visual/scene_particles(impact, material, angle, size_x, size_y)
	return TRUE

/particles/scene_visuals
	icon = 'modular/scene_visuals/icons/particles.dmi'
	width = 128
	height = 128
	count = 8
	spawning = 4
	lifespan = 5
	fade = 4
	scale = generator(GEN_NUM, 0.75, 1)
	friction = 0.13
	spin = generator(GEN_NUM, -18, 18)

/particles/scene_visuals/rotor
	count = 18
	spawning = 6
	lifespan = 11
	fade = 8
	scale = generator(GEN_NUM, 0.65, 1.15)
	grow = 0.035
	friction = 0.10

/obj/effect/temp_visual/scene_particles
	name = "surface particles"
	randomdir = FALSE
	duration = 0.6 SECONDS
	plane = GAME_PLANE

/obj/effect/temp_visual/scene_particles/Initialize(mapload, particle_kind, angle, origin_x = 0, origin_y = 0)
	pixel_x = origin_x
	pixel_y = origin_y
	var/rotor_wash = particle_kind == "rotor_dust" || particle_kind == "rotor_mist"
	if(rotor_wash)
		duration = 1.7 SECONDS
		layer = ABOVE_LYING_MOB_LAYER
	. = ..()
	particles = rotor_wash ? new /particles/scene_visuals/rotor : new /particles/scene_visuals
	particles.icon_state = particle_kind
	var/speed = rotor_wash ? 4.5 : (particle_kind == "metal" ? 3.2 : 1.7)
	var/spread = rotor_wash ? 1.8 : 1.15
	var/dx = sin(angle) * speed
	var/dy = cos(angle) * speed
	particles.velocity = generator(GEN_VECTOR, list(dx - spread, dy - spread), list(dx + spread, dy + spread))
	addtimer(CALLBACK(src, PROC_REF(stop_scene_particles)), rotor_wash ? 0.5 SECONDS : 0.1 SECONDS)

/obj/effect/temp_visual/scene_particles/proc/stop_scene_particles()
	particles.spawning = 0

/obj/docking_port/stationary/marine_dropship
	COOLDOWN_DECLARE(last_rotor_wash)

/obj/docking_port/stationary/marine_dropship/proc/show_mohawk_rotor_wash(obj/docking_port/mobile/arriving)
	if(!istype(arriving, /obj/docking_port/mobile/marine_dropship/multiz) || !is_ground_level(z) || !COOLDOWN_FINISHED(src, last_rotor_wash))
		return 0
	var/turf/center = return_center_turf()
	if(!center || !daylight_exposed(get_area(center)))
		return 0
	COOLDOWN_START(src, last_rotor_wash, 6 SECONDS)
	var/list/footprint = return_coords()
	var/low_x = min(footprint[1], footprint[3]) - 1
	var/high_x = max(footprint[1], footprint[3]) + 1
	var/low_y = min(footprint[2], footprint[4]) - 1
	var/high_y = max(footprint[2], footprint[4]) + 1
	var/emitted = 0
	for(var/side in GLOB.alldirs)
		var/sample_x = side & EAST ? high_x : (side & WEST ? low_x : center.x)
		var/sample_y = side & NORTH ? high_y : (side & SOUTH ? low_y : center.y)
		var/turf/open/surface = locate(sample_x, sample_y, center.z)
		if(!istype(surface) || surface.density || istype(surface, /turf/open/space) || !daylight_exposed(get_area(surface)))
			continue
		var/kind = surface.rotor_wash_kind()
		if(kind)
			new /obj/effect/temp_visual/scene_particles(surface, kind, delta_to_angle(sample_x - center.x, sample_y - center.y))
			emitted++
	return emitted

/turf/open/proc/rotor_wash_kind()
	if(outdoor_rain_rate() || istype(src, /turf/open/gm/river))
		return "rotor_mist"
	if(get_dirt_type() != NO_DIRT)
		return "rotor_dust"
