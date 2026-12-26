#define COLONY_SMOKE_LIMIT 512

GLOBAL_VAR_INIT(active_colony_smoke, 0)

/turf/open
	var/obj/effect/colony_smoke/colony_smoke

/turf/open/proc/add_colony_smoke(amount)
	if(!colony_fire_floor() || amount <= 0)
		return FALSE
	if(!colony_smoke)
		if(GLOB.active_colony_smoke >= COLONY_SMOKE_LIMIT)
			return FALSE
		new /obj/effect/colony_smoke(src)
	if(!colony_smoke)
		return FALSE
	colony_smoke.smoke_density = min(90, colony_smoke.smoke_density + amount)
	colony_smoke.update_wisp_density()
	return TRUE

/particles/colony_smoke
	icon = 'modular/colony_fire/icons/wisp.dmi'
	icon_state = "wisp"
	width = 76
	height = 76
	count = 8
	spawning = 1
	lifespan = 18
	fade = 15
	position = generator(GEN_VECTOR, list(-8, -8), list(8, 0))
	velocity = generator(GEN_VECTOR, list(-0.2, 0.2), list(0.35, 0.7))
	scale = generator(GEN_NUM, 0.65, 1)
	grow = 0.018

/obj/effect/colony_smoke
	name = "wisps of fire smoke"
	plane = ABOVE_GAME_PLANE
	layer = ABOVE_LYING_MOB_LAYER
	anchored = TRUE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	var/smoke_density = 0
	var/is_active = FALSE

/obj/effect/colony_smoke/Initialize(mapload)
	. = ..()
	var/turf/open/ground = loc
	if(!istype(ground) || ground.colony_smoke)
		return INITIALIZE_HINT_QDEL
	ground.colony_smoke = src
	GLOB.active_colony_smoke++
	is_active = TRUE
	particles = new /particles/colony_smoke
	START_PROCESSING(SSobj, src)

/obj/effect/colony_smoke/Destroy()
	STOP_PROCESSING(SSobj, src)
	var/turf/open/ground = loc
	if(istype(ground) && ground.colony_smoke == src)
		ground.colony_smoke = null
	if(is_active)
		GLOB.active_colony_smoke--
	return ..()

/obj/effect/colony_smoke/proc/update_wisp_density()
	alpha = clamp(smoke_density * 1.4, 25, 115)
	particles.spawning = smoke_density >= 40 ? 2 : 1

/obj/effect/colony_smoke/process(delta_time)
	var/turf/open/ground = loc
	if(!istype(ground) || ground.colony_smoke != src || !ground.colony_fire_floor())
		qdel(src)
		return PROCESS_KILL

	var/area/location = get_area(ground)
	smoke_density -= location?.ceiling <= CEILING_NONE ? 14 : 6
	if(smoke_density <= 0)
		qdel(src)
		return PROCESS_KILL

	if(smoke_density >= 30)
		for(var/direction in shuffle(GLOB.cardinals))
			var/turf/open/nearby = get_step(ground, direction)
			if(!ground.can_carry_colony_fire(nearby))
				continue
			var/other_density = nearby.colony_smoke?.smoke_density || 0
			var/amount = min(14, floor((smoke_density - other_density) / 3))
			if(amount >= 5 && nearby.add_colony_smoke(amount))
				smoke_density -= amount
				break

	if(smoke_density >= 23)
		for(var/mob/living/carbon/human/person in ground)
			if(person.stat != DEAD)
				person.apply_status_effect(/datum/status_effect/colony_smoke)
	update_wisp_density()

/datum/status_effect/colony_smoke
	id = "colony_smoke"
	alert_type = null
	duration = 3 SECONDS
	tick_interval = 1 SECONDS
	status_type = STATUS_EFFECT_REFRESH
	remove_on_fullheal = TRUE
	on_remove_on_mob_delete = TRUE

/datum/status_effect/colony_smoke/tick(seconds_between_ticks)
	var/mob/living/carbon/human/person = owner
	var/turf/open/ground = get_turf(person)
	if(!istype(ground) || !ground.colony_smoke || ground.colony_smoke.smoke_density < 23 || person.stat == DEAD)
		qdel(src)
		return
	var/atom/movable/plane_master_controller/game_plane = person.hud_used?.plane_master_controllers?[PLANE_MASTERS_GAME]
	if(!game_plane?.get_filter("fire_smoke"))
		game_plane?.add_filter("fire_smoke", 3, gauss_blur_filter(0.65))
	if(person.internal || istype(person.wear_mask, /obj/item/clothing/mask/gas) || (person.species?.flags & (NO_BREATHE | IS_SYNTHETIC)))
		return
	if(person.getOxyLoss() < 18)
		person.apply_damage(1, OXY)
	if(prob(10))
		person.emote("cough")

/datum/status_effect/colony_smoke/on_remove()
	var/atom/movable/plane_master_controller/game_plane = owner?.hud_used?.plane_master_controllers?[PLANE_MASTERS_GAME]
	game_plane?.remove_filter("fire_smoke")

#undef COLONY_SMOKE_LIMIT
