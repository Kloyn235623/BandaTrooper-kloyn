#ifdef AIRCRAFT_TESTS
TEST_FOCUS(/datum/unit_test/aircraft_and_combat_skills)

/datum/unit_test/aircraft_and_combat_skills/Run()
	var/list/air_levels = SSmapping.levels_by_trait(ZTRAIT_AIRSPACE)
	var/datum/map_config/ground_map = SSmapping.configs[GROUND_MAP]
	var/obj/docking_port/stationary/air_dock = SSshuttle.getDock("[GROUND_MAP]_airspace")
	TEST_ASSERT(istype(air_dock, /obj/docking_port/stationary/marine_dropship/airspace), "Ground airspace should have a flight destination")
	TEST_ASSERT_EQUAL(length(air_levels), ground_map.disable_ship_map ? 1 : 2, "Each gameplay map stack should have one air level")
	for(var/z in air_levels)
		var/datum/space_level/air_level = SSmapping.get_level(z)
		var/turf/air = locate(air_level.bounds[MAP_MINX], air_level.bounds[MAP_MINY], z)
		var/turf/surface = SSmapping.get_turf_below(air)
		TEST_ASSERT_NOTNULL(surface, "Airspace should project to a map")
		TEST_ASSERT_EQUAL(SSmapping.get_turf_above(surface), air, "Vertical links should be reciprocal")
		if(z == air_dock.z)
			TEST_ASSERT(istype(air, /turf/open_space/colony_airspace), "Colony airspace should use transparent turfs")
		else
			TEST_ASSERT(istype(air, /turf/open/space), "Ship airspace should retain its original turf")
	for(var/obj/docking_port/stationary/marine_dropship/airspace/dock as anything in list(air_dock, SSshuttle.getDock("[SHIP_MAP]_airspace")))
		if(!dock)
			continue
		var/list/footprint = dock.return_coords()
		var/turf/dock_below = SSmapping.get_turf_below(get_turf(dock))
		var/datum/space_level/surface_level = SSmapping.get_level(dock_below.z)
		TEST_ASSERT(footprint[1] >= surface_level.bounds[MAP_MINX] && footprint[2] >= surface_level.bounds[MAP_MINY] && footprint[3] <= surface_level.bounds[MAP_MAXX] && footprint[4] <= surface_level.bounds[MAP_MAXY], "Air dock must fit the actual loaded map bounds")
	var/datum/map_template/shuttle/omaha_template = SSmapping.all_shuttle_templates[/datum/map_template/shuttle/omaha]
	TEST_ASSERT_NOTNULL(omaha_template, "Omaha template should load")
	TEST_ASSERT_NOTNULL(SSmapping.all_shuttle_templates[/datum/map_template/shuttle/mohawk_midway], "Midway template should load")
	var/obj/docking_port/mobile/marine_dropship/multiz/omaha = SSshuttle.action_load(omaha_template, air_dock)
	TEST_ASSERT_NOTNULL(omaha, "The Mohawk template should load at the airspace dock")
	TEST_ASSERT_EQUAL(omaha.get_docked(), air_dock, "The Mohawk should dock in the airspace")
	TEST_ASSERT(locate(/obj/structure/machinery/door_control/shuttle_ramp) in omaha.obj_shuttle_contents, "The installed ramp should remain discoverable")

	var/obj/vehicle/multitile/blackfoot/blackfoot = locate() in GLOB.all_multi_vehicles
	var/turf/launch_site
	if(blackfoot)
		launch_site = get_turf(blackfoot)
	else
		var/turf/ground_turf = get_turf(air_dock)
		for(var/level in 1 to length(SSmapping.z_list))
			var/turf/below = SSmapping.get_turf_below(ground_turf)
			if(!below)
				break
			ground_turf = below
		blackfoot = allocate(/obj/vehicle/multitile/blackfoot)
		for(var/turf/open/floor/site in block(locate(2, 1, ground_turf.z), locate(world.maxx - 1, world.maxy - 2, ground_turf.z)))
			var/turf/clearance = site
			for(var/level in 1 to length(SSmapping.z_list))
				if(!blackfoot.fits_in_turf(clearance))
					break
				if(SSmapping.level_trait(clearance.z, ZTRAIT_AIRSPACE))
					launch_site = site
					break
				clearance = SSmapping.get_turf_above(clearance)
			if(launch_site)
				break
	TEST_ASSERT_NOTNULL(launch_site, "A loaded map should have an open Blackfoot flight footprint")
	blackfoot.forceMove(launch_site)
	var/turf/flight_destination = blackfoot.get_takeoff_destination()
	TEST_ASSERT_NOTNULL(flight_destination, "The Blackfoot launch site should have clearance to reach the airspace")
	var/turf/open_space/colony_airspace/colony_air = flight_destination
	if(istype(colony_air))
		var/turf/surface = SSmapping.get_turf_below(colony_air)
		colony_air.set_colony_projection(TRUE)
		TEST_ASSERT(length(colony_air.projections), "The upper turf should have a multiz projection when visible")
		if(colony_air.can_look_up_from(surface))
			var/obj/vis_contents_holder/projection = colony_air.projections[1]
			TEST_ASSERT(surface in projection.vis_contents, "The airspace must render the actual colony turf below")
		colony_air.set_colony_projection(FALSE)
		TEST_ASSERT(!length(colony_air.projections), "Offscreen projections should be removed")
	TEST_ASSERT_EQUAL(blackfoot.fuel, 2400, "A full Blackfoot tank should last 40 minutes in cruise")
	TEST_ASSERT_EQUAL(blackfoot.max_fuel, blackfoot.fuel, "The Blackfoot should spawn with a full tank")
	blackfoot.add_hardpoint(new /obj/item/hardpoint/locomotion/blackfoot_thrusters)
	blackfoot.finish_takeoff()
	TEST_ASSERT_EQUAL(get_turf(blackfoot), flight_destination, "The Blackfoot should reach the airspace")
	blackfoot.finish_landing()
	TEST_ASSERT_EQUAL(get_turf(blackfoot), launch_site, "The Blackfoot should return to the launch site")

	var/obj/item/hardpoint/secondary/doorgun/grenade_launcher = allocate(/obj/item/hardpoint/secondary/doorgun)
	var/obj/item/hardpoint/primary/chimera_launchers/rocket_launcher = allocate(/obj/item/hardpoint/primary/chimera_launchers)
	TEST_ASSERT_EQUAL(grenade_launcher.ammo.current_rounds, 30, "The door launcher should start with a full HEAP drum")
	var/datum/ammo/grenade_container/he_ammo = new grenade_launcher.ammo.default_ammo
	var/type_of_grenade = he_ammo.nade_type
	qdel(he_ammo)
	TEST_ASSERT_EQUAL(type_of_grenade, /obj/item/explosive/grenade/high_explosive/impact/heap, "The door launcher should fire HEAP grenades")
	TEST_ASSERT_EQUAL(rocket_launcher.ammo.default_ammo, initial(/obj/item/ammo_magazine/rocket/upp::default_ammo), "The Chimera should use the existing RPG projectile")

	var/mob/living/carbon/human/marine = allocate(/mob/living/carbon/human)
	marine.set_skills(/datum/skills/pfc)
	marine.skills.set_skill(SKILL_ENDURANCE, 0)
	TEST_ASSERT_EQUAL(marine.maxHealth, 75, "Untrained human should have 75 health")
	marine.skills.set_skill(SKILL_ENDURANCE, 2)
	TEST_ASSERT_EQUAL(marine.maxHealth, 125, "Two Endurance levels should add 50 health")
	TEST_ASSERT_EQUAL(marine.endurance_crit_threshold(), -62.5, "Hard crit should be relative to maximum health")
	marine.skills.set_skill(SKILL_CQC, 1)
	TEST_ASSERT(locate(/datum/action/human_action/activable/cqc/punch) in marine.actions, "Level one should grant Power Punch")
	TEST_ASSERT(!(locate(/datum/action/human_action/activable/cqc/kick) in marine.actions), "Level one should not grant Heavy Kick")
	marine.skills.set_skill(SKILL_CQC, 4)
	TEST_ASSERT(locate(/datum/action/human_action/activable/cqc/kick) in marine.actions, "Level four should retain Heavy Kick")
	TEST_ASSERT(locate(/datum/action/human_action/activable/cqc/neck_snap) in marine.actions, "Level four should grant Neck Snap")
	marine.skills.set_skill(SKILL_CQC, 0)
	TEST_ASSERT(!(locate(/datum/action/human_action/activable/cqc/neck_snap) in marine.actions), "Downgrading should remove the action")
#endif
