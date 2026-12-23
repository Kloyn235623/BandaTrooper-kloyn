#ifdef AIRCRAFT_TESTS
TEST_FOCUS(/datum/unit_test/aircraft_and_combat_skills)

/datum/unit_test/aircraft_and_combat_skills/Run()
	var/list/air_levels = SSmapping.levels_by_trait(ZTRAIT_AIRSPACE)
	var/datum/map_config/ground_map = SSmapping.configs[GROUND_MAP]
	TEST_ASSERT_EQUAL(length(air_levels), ground_map.disable_ship_map ? 1 : 2, "Each gameplay map stack should have one air level")
	for(var/z in air_levels)
		var/turf/air = locate(30, 30, z)
		var/turf/surface = SSmapping.get_turf_below(air)
		TEST_ASSERT_NOTNULL(surface, "Airspace should project to a map")
		TEST_ASSERT_EQUAL(SSmapping.get_turf_above(surface), air, "Vertical links should be reciprocal")
	var/obj/docking_port/stationary/air_dock = SSshuttle.getDock("[GROUND_MAP]_airspace")
	TEST_ASSERT(istype(air_dock, /obj/docking_port/stationary/marine_dropship/airspace), "Ground airspace should have a flight destination")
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
	TEST_ASSERT_EQUAL(blackfoot.fuel, 2400, "A full Blackfoot tank should last 40 minutes in cruise")
	TEST_ASSERT_EQUAL(blackfoot.max_fuel, blackfoot.fuel, "The Blackfoot should spawn with a full tank")
	blackfoot.add_hardpoint(new /obj/item/hardpoint/locomotion/blackfoot_thrusters)
	blackfoot.finish_takeoff()
	TEST_ASSERT_EQUAL(get_turf(blackfoot), flight_destination, "The Blackfoot should reach the airspace")
	blackfoot.finish_landing()
	TEST_ASSERT_EQUAL(get_turf(blackfoot), launch_site, "The Blackfoot should return to the launch site")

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
