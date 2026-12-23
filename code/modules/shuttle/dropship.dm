/obj/structure/shuttle/part
	opacity = TRUE
	density = TRUE
	unslashable = TRUE
	unacidable = TRUE
	breakable = FALSE
	indestructible = TRUE

	explo_proof = TRUE

/obj/structure/shuttle/part/decal // used for stuff to place on top of turfs which ideally should be just diff icon_states
	icon = 'icons/obj/structures/machinery/midway/misc.dmi'
	icon_state = "hardpoint_empty"
	opacity = FALSE
	density = FALSE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	can_block_movement = FALSE
	flags_atom = NO_ZFALL
	layer = ABOVE_TURF_LAYER
	anchored = TRUE

// USCM Dropship Alamo

/obj/structure/shuttle/part/dropship1
	name = "\improper Alamo"
	icon = 'icons/turf/dropship.dmi'
	icon_state = "1"

/obj/structure/shuttle/part/dropship1/ex_act(severity, direction)
	return FALSE

/obj/structure/shuttle/part/dropship1/transparent
	opacity = FALSE

/obj/structure/shuttle/part/dropship1/transparent/nose_top_right
	icon_state = "102"

/obj/structure/shuttle/part/dropship1/transparent/nose_center
	icon_state = "101"

/obj/structure/shuttle/part/dropship1/transparent/nose_top_left
	icon_state = "100"

/obj/structure/shuttle/part/dropship1/nose_front_left
	icon_state = "95"

/obj/structure/shuttle/part/dropship1/nose_front_right
	icon_state = "99"

/obj/structure/shuttle/part/dropship1/transparent/inner_right_weapons
	icon_state = "90"

/obj/structure/shuttle/part/dropship1/transparent/outer_right_weapons
	icon_state = "91"

/obj/structure/shuttle/part/dropship1/transparent/inner_left_weapons
	icon_state = "85"

/obj/structure/shuttle/part/dropship1/transparent/outer_left_weapons
	icon_state = "84"

/obj/structure/shuttle/part/dropship1/transparent/upper_right_wing
	icon_state = "74"

/obj/structure/shuttle/part/dropship1/transparent/middle_right_wing
	icon_state = "70"

/obj/structure/shuttle/part/dropship1/transparent/lower_right_wing
	icon_state = "65"

/obj/structure/shuttle/part/dropship1/transparent/upper_left_wing
	icon_state = "71"

/obj/structure/shuttle/part/dropship1/transparent/middle_left_wing
	icon_state = "66"

/obj/structure/shuttle/part/dropship1/transparent/lower_left_wing
	icon_state = "61"

/obj/structure/shuttle/part/dropship1/lower_left_wall
	icon_state = "46"

/obj/structure/shuttle/part/dropship1/lower_right_wall
	icon_state = "49"

/obj/structure/shuttle/part/dropship1/transparent/engine_left_cap
	icon_state = "40"

/obj/structure/shuttle/part/dropship1/transparent/engine_right_cap
	icon_state = "41"

/obj/structure/shuttle/part/dropship1/transparent/engine_left_exhaust
	icon_state = "16"

/obj/structure/shuttle/part/dropship1/transparent/engine_right_exhaust
	icon_state = "17"

/obj/structure/shuttle/part/dropship1/bottom_left_wall
	icon_state = "9"

/obj/structure/shuttle/part/dropship1/bottom_right_wall
	icon_state = "15"

/obj/structure/shuttle/part/dropship1/left_inner_wing_connector
	icon_state = "7"

/obj/structure/shuttle/part/dropship1/right_inner_wing_connector
	icon_state = "8"

/obj/structure/shuttle/part/dropship1/left_outer_wing_connector
	icon_state = "3"

/obj/structure/shuttle/part/dropship1/right_outer_wing_connector
	icon_state = "4"

/obj/structure/shuttle/part/dropship1/transparent/left_inner_bottom_wing
	icon_state = "1"

/obj/structure/shuttle/part/dropship1/transparent/left_outer_bottom_wing
	icon_state = "2"

/obj/structure/shuttle/part/dropship1/transparent/right_inner_bottom_wing
	icon_state = "5"

/obj/structure/shuttle/part/dropship1/transparent/right_outer_bottom_wing
	icon_state = "6"

/obj/structure/shuttle/part/dropship_omaha
	name = "\improper Omaha"
	icon = 'icons/turf/omaha/facade.dmi'
	icon_state = "15,16"
	dir = NORTH

/obj/structure/shuttle/part/dropship_omaha/ex_act(severity, direction)
	return FALSE

/obj/structure/shuttle/part/dropship_omaha/transparent
	opacity = FALSE
	density = TRUE
	var/turf/saved_turf

/obj/structure/shuttle/part/dropship_omaha/transparent/beforeShuttleMove(turf/newT, rotation, move_mode, obj/docking_port/mobile/moving_dock)
	. = ..()
	saved_turf = src.loc

/obj/structure/shuttle/part/dropship_omaha/transparent/onShuttleMove(turf/oldT, list/movement_force, shuttle_dir, shuttle_preferred_direction, move_dir, rotation)
	. = ..()
	saved_turf.update_vis_contents()

/obj/structure/shuttle/part/dropship_omaha/transparent/afterShuttleMove(turf/oldT, list/movement_force, shuttle_dir, shuttle_preferred_direction, move_dir, rotation)
	.=..()
	var/turf/our_turf = src.loc
	our_turf.update_vis_contents()
	if(!istransparentturf(our_turf))
		for(var/obj/vis_contents_holder/thing in our_turf.contents)
			QDEL_NULL(thing)

/obj/structure/shuttle/part/dropship_omaha/transparent/lower_left_wing
	icon = 'icons/obj/structures/machinery/omaha/misc_64x64.dmi'
	icon_state = "wingpoint_left"
	pixel_x = -32
	pixel_y = -16

/obj/structure/shuttle/part/dropship_omaha/transparent/lower_right_wing
	icon = 'icons/obj/structures/machinery/omaha/misc_64x64.dmi'
	icon_state = "wingpoint_right"
	pixel_y = -16

/// FLOOR DECALS ///
/obj/structure/shuttle/part/decal/dropship_omaha
	icon = 'icons/obj/structures/machinery/omaha/misc.dmi'
	icon_state = "hardpoint_empty"

/obj/structure/shuttle/part/decal/dropship_omaha/stairs_platform
	icon_state = "stairs_platform"

/obj/structure/shuttle/part/decal/dropship_omaha/platform
	icon_state = "platform"

/obj/structure/shuttle/part/decal/dropship_omaha/stairs_decal_top
	icon_state = "stairs_decal_top"

/obj/structure/shuttle/part/decal/dropship_omaha/stairs_decal_bot
	icon_state = "stairs_decal_bot"

/obj/structure/shuttle/part/decal/dropship_omaha/platform_decal
	icon_state = "platform_decal"

/obj/structure/shuttle/part/decal/dropship_omaha/decal
	icon_state = "decal"

// platform pieces //

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals
	name = "Platform"
	icon = 'icons/turf/omaha/ramp.dmi'
	icon_state = "0,0"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_00
	icon_state = "0,0"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_01
	icon_state = "1,0"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_02
	icon_state = "2,0"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_10
	icon_state = "0,1"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_11
	icon_state = "2,1"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_20
	icon_state = "0,2"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_21
	icon_state = "2,2"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_30
	icon_state = "0,3"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_31
	icon_state = "1,3"

/obj/structure/shuttle/part/decal/dropship_omaha/ramp_decals/border_32
	icon_state = "2,3"

//// BOTTOM STUFF////

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_00
	icon_state = "5,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_01
	icon_state = "6,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_02
	icon_state = "7,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_03
	icon_state = "8,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_04
	icon_state = "9,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_05
	icon_state = "10,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_06
	icon_state = "11,0"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_10
	icon_state = "5,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_11
	icon_state = "6,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_12
	icon_state = "7,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_13
	icon_state = "8,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_14
	icon_state = "9,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_15
	icon_state = "10,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_16
	icon_state = "11,1"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_30
	icon_state = "4,3"

/obj/structure/shuttle/part/dropship_omaha/transparent/bottom/bottom_36
	icon_state = "12,3"

/// body ///

/obj/structure/shuttle/part/dropship_omaha/transparent/body
	opacity = FALSE
	density = FALSE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	can_block_movement = FALSE
	flags_atom = NO_ZFALL

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_00
	icon_state = "3,8"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_01
	icon_state = "13,8"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_10
	icon_state = "3,9"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_11
	icon_state = "13,9"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_20
	icon_state = "3,10"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_21
	icon_state = "13,10"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_30
	icon_state = "3,11"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_31
	icon_state = "13,11"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_40
	icon_state = "3,12"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_41
	icon_state = "13,12"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_50
	icon_state = "3,13"

/obj/structure/shuttle/part/dropship_omaha/transparent/body/body_51
	icon_state = "13,13"

/// WINGS LEFT ////

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_00
	icon_state = "2,14"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_01
	icon_state = "3,14"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_03 // this goes over wall
	icon_state = "4,14"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_10
	icon_state = "0,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_11
	icon_state = "1,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_12
	icon_state = "2,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_13
	icon_state = "3,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_14
	icon_state = "4,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_20
	icon_state = "0,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_21
	icon_state = "1,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_22
	icon_state = "2,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_23
	icon_state = "3,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_30
	icon_state = "0,17"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_31
	icon_state = "1,17"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_32
	icon_state = "2,17"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/left_33
	icon_state = "3,17"

/// WINGS RIGHT ///

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_00
	icon_state = "12,14"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_01
	icon_state = "13,14"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_02
	icon_state = "14,14"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_10
	icon_state = "12,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_11
	icon_state = "13,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_12
	icon_state = "14,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_13
	icon_state = "15,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_14
	icon_state = "16,15"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_20
	icon_state = "13,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_21
	icon_state = "14,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_22
	icon_state = "15,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_23
	icon_state = "16,16"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_30
	icon_state = "13,17"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_31
	icon_state = "14,17"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_32
	icon_state = "15,17"

/obj/structure/shuttle/part/dropship_omaha/transparent/wings/right_33
	icon_state = "16,17"

/// NOSE LEFT ///
/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_01
	icon_state = "1,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_02
	icon_state = "2,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_03
	icon_state = "3,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_04
	icon_state = "4,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_11
	icon_state = "2,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_12
	icon_state = "3,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_13
	icon_state = "4,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_14
	icon_state = "5,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_21
	icon_state = "2,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_22
	icon_state = "3,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_23
	icon_state = "4,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/left_24
	icon_state = "5,20"

/// NOSE RIGHT ///

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_01
	icon_state = "12,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_02
	icon_state = "13,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_03
	icon_state = "14,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_04
	icon_state = "15,18"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_11
	icon_state = "11,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_12
	icon_state = "12,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_13
	icon_state = "13,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_14
	icon_state = "14,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_21
	icon_state = "11,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_22
	icon_state = "12,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_23
	icon_state = "13,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/nose/right_24
	icon_state = "14,20"

/// COCKPIT ////
/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit
	icon = 'icons/turf/omaha/walls.dmi'
	icon_state = "2,19"
	density = TRUE

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_00
	icon_state = "2,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_01
	icon_state = "3,19"
	density = FALSE
	layer = OBJ_LAYER - 0.05

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_02
	icon_state = "5,19"
	density = FALSE
	layer = OBJ_LAYER - 0.05

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_03
	icon_state = "6,19"

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_10
	icon_state = "2,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_11
	icon_state = "3,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_12
	icon_state = "4,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_13
	icon_state = "5,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/cockpit/nose_14
	icon_state = "6,20"

/obj/structure/shuttle/part/dropship_omaha/transparent/weapon_hardpoint_left
	icon = 'icons/obj/structures/machinery/omaha/misc.dmi'
	icon_state = "hardpoint_left"

/obj/structure/shuttle/part/dropship_omaha/transparent/weapon_hardpoint_right
	icon = 'icons/obj/structures/machinery/omaha/misc.dmi'
	icon_state = "hardpoint_right"

/// structure ramp to put on floor when its lowered ///

/obj/structure/shuttle/part/dropship_omaha/structure_ramp
	name = "Ramp"
	icon = 'icons/turf/omaha/ramp.dmi'
	icon_state = "ramp-10-low"
	opacity = FALSE
	density = FALSE

/// fuel lines ///

/obj/structure/shuttle/part/fuel_lines
	icon = 'icons/turf/omaha/belly.dmi'
	icon_state = "belly"
	layer = FLY_LAYER
	density = FALSE
	opacity = FALSE
	alpha = 150
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/structure/shuttle/part/fuel_lines/omaha
	icon = 'icons/turf/omaha/belly.dmi'

/obj/structure/shuttle/part/fuel_lines/midway
	icon = 'icons/turf/midway/belly.dmi'

/// landing gears ///

/obj/structure/shuttle/part/dropship_mohawk/landing_gear_big
	name = "\improper Dropship landing gear"
	icon = 'icons/obj/structures/machinery/omaha/misc_96x96.dmi'
	icon_state = "landing_gear"
	density = TRUE
	opacity = FALSE
	bound_width = 64
	bound_height = 64
	layer = 4

	var/obj/structure/pipes/vents/dropship/entrance/linked_pipe
	var/vent_id // based off of directions, could use strings instead for better readability tho 4 sure...
	var/obj/docking_port/mobile/marine_dropship/linked_dropship
	var/list/allowed_castes = list(XENO_CASTE_RUNNER,
	XENO_CASTE_DRONE,
	XENO_CASTE_SENTINEL,
	XENO_CASTE_LURKER,
	XENO_CASTE_BURROWER,
	)

/obj/structure/shuttle/part/dropship_mohawk/landing_gear_big/omaha
	icon = 'icons/obj/structures/machinery/omaha/misc_96x96.dmi'

/obj/structure/shuttle/part/dropship_mohawk/landing_gear_big/midway
	icon = 'icons/obj/structures/machinery/midway/misc_96x96.dmi'

/obj/structure/shuttle/part/dropship_mohawk/landing_gear_big/New(loc, obj/docking_port/mobile/marine_dropship/dropship, ventura_id)
	linked_dropship = dropship
	vent_id = ventura_id
	return ..()

/obj/structure/shuttle/part/dropship_mohawk/landing_gear_big/Initialize()
	. = ..()
	if(linked_dropship)
		for(var/obj/structure/pipes/vents/dropship/entrance/pipoid in linked_dropship.obj_shuttle_contents)
			if(vent_id == pipoid.landing_gear_id)
				linked_pipe = pipoid
				linked_pipe.linked_gear = src

/obj/structure/shuttle/part/dropship_mohawk/landing_gear_big/attack_alien(mob/living/carbon/xenomorph/xeno)
	if(xeno.caste_type in allowed_castes)
		xeno.handle_ventcrawl(linked_pipe, FALSE)
	else
		to_chat(xeno, SPAN_NOTICE("We are too large to enter the maintenance access!"))
		return ..()


/obj/structure/shuttle/part/dropship_mohawk/landing_hatch_big
	name = "\improper Dropship landing gear hatch"
	icon = 'icons/obj/structures/machinery/omaha/misc_96x96.dmi'
	icon_state = "gear_hatch"
	density = FALSE
	opacity = FALSE
	alpha = 227
	layer = 4
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/structure/shuttle/part/dropship_mohawk/landing_hatch_big/omaha
	icon = 'icons/obj/structures/machinery/omaha/misc_96x96.dmi'

/obj/structure/shuttle/part/dropship_mohawk/landing_hatch_big/midway
	icon = 'icons/obj/structures/machinery/midway/misc_96x96.dmi'

// USCM Dropship Normandy

/obj/structure/shuttle/part/dropship2
	name = "\improper Normandy"
	icon = 'icons/turf/dropship2.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/dropship2/ex_act(severity, direction)
	return FALSE

/obj/structure/shuttle/part/dropship2/transparent
	opacity = FALSE

/obj/structure/shuttle/part/dropship2/transparent/nose_top_right
	icon_state = "102"

/obj/structure/shuttle/part/dropship2/transparent/nose_center
	icon_state = "101"

/obj/structure/shuttle/part/dropship2/transparent/nose_top_left
	icon_state = "100"

/obj/structure/shuttle/part/dropship2/nose_front_left
	icon_state = "95"

/obj/structure/shuttle/part/dropship2/nose_front_right
	icon_state = "99"

/obj/structure/shuttle/part/dropship2/transparent/inner_right_weapons
	icon_state = "90"

/obj/structure/shuttle/part/dropship2/transparent/outer_right_weapons
	icon_state = "91"

/obj/structure/shuttle/part/dropship2/transparent/inner_left_weapons
	icon_state = "85"

/obj/structure/shuttle/part/dropship2/transparent/outer_left_weapons
	icon_state = "84"

/obj/structure/shuttle/part/dropship2/transparent/upper_right_wing
	icon_state = "74"

/obj/structure/shuttle/part/dropship2/transparent/middle_right_wing
	icon_state = "70"

/obj/structure/shuttle/part/dropship2/transparent/lower_right_wing
	icon_state = "65"

/obj/structure/shuttle/part/dropship2/transparent/upper_left_wing
	icon_state = "71"

/obj/structure/shuttle/part/dropship2/transparent/middle_left_wing
	icon_state = "66"

/obj/structure/shuttle/part/dropship2/transparent/lower_left_wing
	icon_state = "61"

/obj/structure/shuttle/part/dropship2/lower_left_wall
	icon_state = "46"

/obj/structure/shuttle/part/dropship2/lower_right_wall
	icon_state = "49"

/obj/structure/shuttle/part/dropship2/transparent/engine_left_cap
	icon_state = "40"

/obj/structure/shuttle/part/dropship2/transparent/engine_right_cap
	icon_state = "41"

/obj/structure/shuttle/part/dropship2/transparent/engine_left_exhaust
	icon_state = "16"

/obj/structure/shuttle/part/dropship2/transparent/engine_right_exhaust
	icon_state = "17"

/obj/structure/shuttle/part/dropship2/bottom_left_wall
	icon_state = "9"

/obj/structure/shuttle/part/dropship2/bottom_right_wall
	icon_state = "15"

/obj/structure/shuttle/part/dropship2/left_inner_wing_connector
	icon_state = "7"

/obj/structure/shuttle/part/dropship2/right_inner_wing_connector
	icon_state = "8"

/obj/structure/shuttle/part/dropship2/left_outer_wing_connector
	icon_state = "3"

/obj/structure/shuttle/part/dropship2/right_outer_wing_connector
	icon_state = "4"

/obj/structure/shuttle/part/dropship2/transparent/left_outer_bottom_wing
	icon_state = "1"

/obj/structure/shuttle/part/dropship2/transparent/left_outer_inner_wing
	icon_state = "2"

/obj/structure/shuttle/part/dropship2/transparent/right_inner_bottom_wing
	icon_state = "5"

/obj/structure/shuttle/part/dropship2/transparent/right_outer_bottom_wing
	icon_state = "6"

/obj/structure/shuttle/part/dropshippmc
	name = "\improper Cash Flow"
	icon = 'icons/turf/dropship_pmc.dmi'
	icon_state = "1"

/obj/structure/shuttle/part/dropshippmc/lower_left_corner
	icon_state = "82"

/obj/structure/shuttle/part/dropshippmc/lower_right_corner
	icon_state = "83"

/obj/structure/shuttle/part/dropshippmc/inner_left_corner
	icon_state = "52"

/obj/structure/shuttle/part/dropshippmc/inner_right_corner
	icon_state = "53"

/obj/structure/shuttle/part/dropshippmc/nose_front_left
	icon_state = "96"

/obj/structure/shuttle/part/dropshippmc/nose_front_right
	icon_state = "97"

/obj/structure/shuttle/part/dropshippmc/transparent
	opacity = FALSE

/obj/structure/shuttle/part/dropshippmc/transparent/left_outer_bottom_wing
	icon_state = "1"

/obj/structure/shuttle/part/dropshippmc/transparent/left_inner_bottom_wing
	icon_state = "2"

/obj/structure/shuttle/part/dropshippmc/transparent/left_outer_wing_connector
	icon_state = "3"

/obj/structure/shuttle/part/dropshippmc/transparent/right_outer_wing_connector
	icon_state = "4"

/obj/structure/shuttle/part/dropshippmc/transparent/right_inner_bottom_wing
	icon_state = "5"

/obj/structure/shuttle/part/dropshippmc/transparent/right_outer_bottom_wing
	icon_state = "6"

/obj/structure/shuttle/part/dropshippmc/transparent/left_inner_wing_connector
	icon_state = "7"

/obj/structure/shuttle/part/dropshippmc/transparent/right_inner_wing_connector
	icon_state = "8"

/obj/structure/shuttle/part/dropshippmc/transparent/engine_left_exhaust
	icon_state = "16"

/obj/structure/shuttle/part/dropshippmc/transparent/engine_right_exhaust
	icon_state = "17"

/obj/structure/shuttle/part/dropshippmc/transparent/lower_left_wing
	icon_state = "61"

/obj/structure/shuttle/part/dropshippmc/transparent/middle_left_wing
	icon_state = "65"

/obj/structure/shuttle/part/dropshippmc/transparent/upper_left_wing
	icon_state = "67"

/obj/structure/shuttle/part/dropshippmc/transparent/lower_right_wing
	icon_state = "64"

/obj/structure/shuttle/part/dropshippmc/transparent/middle_right_wing
	icon_state = "66"

/obj/structure/shuttle/part/dropshippmc/transparent/upper_right_wing
	icon_state = "68"

/obj/structure/shuttle/part/dropshippmc/transparent/outer_left_weapons
	icon_state = "91"

/obj/structure/shuttle/part/dropshippmc/transparent/outer_right_weapons
	icon_state = "92"

/obj/structure/shuttle/part/dropshippmc/transparent/nose_top_left
	icon_state = "42"

/obj/structure/shuttle/part/dropshippmc/transparent/nose_top_right
	icon_state = "43"

/obj/structure/shuttle/part/dropshippmc/transparent/nose_center
	icon_state = "44"

// USCM Dropship Midway

/obj/structure/shuttle/part/dropship_midway
	name = "\improper Midway"
	icon = 'icons/turf/midway/facade.dmi'
	icon_state = "15,16"
	dir = NORTH

/obj/structure/shuttle/part/dropship_midway/ex_act(severity, direction)
	return FALSE

/obj/structure/shuttle/part/dropship_midway/transparent
	opacity = FALSE
	density = FALSE
	var/turf/saved_turf

/obj/structure/shuttle/part/dropship_midway/transparent/beforeShuttleMove(turf/newT, rotation, move_mode, obj/docking_port/mobile/moving_dock)
	. = ..()
	saved_turf = src.loc

/obj/structure/shuttle/part/dropship_midway/transparent/onShuttleMove(turf/oldT, list/movement_force, shuttle_dir, shuttle_preferred_direction, move_dir, rotation)
	. = ..()
	saved_turf.update_vis_contents()

/obj/structure/shuttle/part/dropship_midway/transparent/afterShuttleMove(turf/oldT, list/movement_force, shuttle_dir, shuttle_preferred_direction, move_dir, rotation)
	.=..()
	var/turf/our_turf = src.loc
	our_turf.update_vis_contents()
	if(!istransparentturf(our_turf))
		for(var/obj/vis_contents_holder/thing in our_turf.contents)
			QDEL_NULL(thing)

/obj/structure/shuttle/part/dropship_midway/transparent/lower_left_wing
	icon = 'icons/obj/structures/machinery/midway/misc_64x64.dmi'
	icon_state = "wingpoint_left"
	pixel_x = -32
	pixel_y = -16

/obj/structure/shuttle/part/dropship_midway/transparent/lower_right_wing
	icon = 'icons/obj/structures/machinery/midway/misc_64x64.dmi'
	icon_state = "wingpoint_right"
	pixel_y = -16

/obj/structure/shuttle/part/dropship_midway/transparent/weapon_hardpoint_left
	icon = 'icons/obj/structures/machinery/midway/misc.dmi'
	icon_state = "hardpoint_left"

/obj/structure/shuttle/part/dropship_midway/transparent/weapon_hardpoint_right
	icon = 'icons/obj/structures/machinery/midway/misc.dmi'
	icon_state = "hardpoint_right"

/// FLOOR DECALS ///
/obj/structure/shuttle/part/decal/dropship_midway
	icon = 'icons/obj/structures/machinery/midway/misc.dmi'
	icon_state = "hardpoint_empty"

/obj/structure/shuttle/part/decal/dropship_midway/stairs_platform
	icon_state = "stairs_platform"

/obj/structure/shuttle/part/decal/dropship_midway/platform
	icon_state = "platform"

/obj/structure/shuttle/part/decal/dropship_midway/stairs_decal_top
	icon_state = "stairs_decal_top"

/obj/structure/shuttle/part/decal/dropship_midway/stairs_decal_bot
	icon_state = "stairs_decal_bot"

/obj/structure/shuttle/part/decal/dropship_midway/platform_decal
	icon_state = "platform_decal"

/obj/structure/shuttle/part/decal/dropship_midway/decal
	icon_state = "decal"

//// BOTTOM STUFF////

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_00
	icon_state = "5,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_01
	icon_state = "6,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_02
	icon_state = "7,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_03
	icon_state = "8,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_04
	icon_state = "9,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_05
	icon_state = "10,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_06
	icon_state = "11,0"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_10
	icon_state = "5,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_11
	icon_state = "6,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_12
	icon_state = "7,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_13
	icon_state = "8,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_14
	icon_state = "9,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_15
	icon_state = "10,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_16
	icon_state = "11,1"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_30
	icon_state = "4,3"

/obj/structure/shuttle/part/dropship_midway/transparent/bottom/bottom_36
	icon_state = "12,3"

/// body ///

/obj/structure/shuttle/part/dropship_midway/transparent/body
	opacity = FALSE
	density = FALSE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	can_block_movement = FALSE
	flags_atom = NO_ZFALL

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_00
	icon_state = "3,8"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_01
	icon_state = "13,8"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_10
	icon_state = "3,9"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_11
	icon_state = "13,9"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_20
	icon_state = "3,10"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_21
	icon_state = "13,10"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_30
	icon_state = "3,11"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_31
	icon_state = "13,11"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_40
	icon_state = "3,12"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_41
	icon_state = "13,12"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_50
	icon_state = "3,13"

/obj/structure/shuttle/part/dropship_midway/transparent/body/body_51
	icon_state = "13,13"

/// WINGS LEFT ////

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_00
	icon_state = "2,14"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_01
	icon_state = "3,14"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_03 // this goes over wall
	icon_state = "4,14"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_10
	icon_state = "0,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_11
	icon_state = "1,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_12
	icon_state = "2,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_13
	icon_state = "3,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_14
	icon_state = "4,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_20
	icon_state = "0,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_21
	icon_state = "1,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_22
	icon_state = "2,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_23
	icon_state = "3,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_30
	icon_state = "0,17"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_31
	icon_state = "1,17"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_32
	icon_state = "2,17"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/left_33
	icon_state = "3,17"

/// WINGS RIGHT ///

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_00
	icon_state = "12,14"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_01
	icon_state = "13,14"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_02
	icon_state = "14,14"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_10
	icon_state = "12,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_11
	icon_state = "13,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_12
	icon_state = "14,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_13
	icon_state = "15,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_14
	icon_state = "16,15"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_20
	icon_state = "13,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_21
	icon_state = "14,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_22
	icon_state = "15,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_23
	icon_state = "16,16"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_30
	icon_state = "13,17"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_31
	icon_state = "14,17"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_32
	icon_state = "15,17"

/obj/structure/shuttle/part/dropship_midway/transparent/wings/right_33
	icon_state = "16,17"

/// NOSE LEFT ///
/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_01
	icon_state = "1,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_02
	icon_state = "2,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_03
	icon_state = "3,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_04
	icon_state = "4,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_11
	icon_state = "2,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_12
	icon_state = "3,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_13
	icon_state = "4,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_14
	icon_state = "5,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_21
	icon_state = "2,20"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_22
	icon_state = "3,20"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_23
	icon_state = "4,20"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/left_24
	icon_state = "5,20"

/// NOSE RIGHT ///

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_01
	icon_state = "12,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_02
	icon_state = "13,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_03
	icon_state = "14,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_04
	icon_state = "15,18"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_11
	icon_state = "11,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_12
	icon_state = "12,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_13
	icon_state = "13,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_14
	icon_state = "14,19"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_21
	icon_state = "11,20"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_22
	icon_state = "12,20"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_23
	icon_state = "13,20"

/obj/structure/shuttle/part/dropship_midway/transparent/nose/right_24
	icon_state = "14,20"

/// COCKPIT ////
/obj/structure/shuttle/part/dropship_midway/transparent/cockpit
	icon = 'icons/turf/midway/walls.dmi'
	icon_state = "2,19"
	density = TRUE

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_00
	icon_state = "2,19"

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_01
	icon_state = "3,19"
	density = FALSE
	layer = OBJ_LAYER - 0.05

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_02
	icon_state = "5,19"
	density = FALSE
	layer = OBJ_LAYER - 0.05

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_03
	icon_state = "6,19"

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_10
	icon_state = "2,20"

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_11
	icon_state = "3,20"

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_12
	icon_state = "4,20"

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_13
	icon_state = "5,20"

/obj/structure/shuttle/part/dropship_midway/transparent/cockpit/nose_14
	icon_state = "6,20"

// platform pieces //

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals
	name = "Platform"
	icon = 'icons/turf/midway/ramp.dmi'
	icon_state = "0,0"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_00
	icon_state = "0,0"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_01
	icon_state = "1,0"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_02
	icon_state = "2,0"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_10
	icon_state = "0,1"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_11
	icon_state = "2,1"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_20
	icon_state = "0,2"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_21
	icon_state = "2,2"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_30
	icon_state = "0,3"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_30
	icon_state = "0,3"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_31
	icon_state = "1,3"

/obj/structure/shuttle/part/decal/dropship_midway/ramp_decals/border_32
	icon_state = "2,3"

/// structure ramp to put on floor when its lowered ///

/obj/structure/shuttle/part/dropship_midway/structure_ramp
	name = "Ramp"
	icon = 'icons/turf/midway/ramp.dmi'
	icon_state = "ramp-10-low"
	opacity = FALSE
	density = FALSE

/// fuel lines on the bottom of the ship ///

/obj/structure/shuttle/part/dropship_midway/fuel_lines
	icon = 'icons/turf/midway/belly.dmi'
	icon_state = "belly"
	layer = FLY_LAYER
	density = FALSE
	opacity = FALSE
	alpha = 150
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/// landing gears ///

/obj/structure/shuttle/part/dropship_midway/landing_gear_big
	icon = 'icons/obj/structures/machinery/midway/misc_96x96.dmi'
	icon_state = "landing_gear"
	density = TRUE
	opacity = FALSE
	bound_width = 64
	bound_height = 64
	layer = 4

/obj/structure/shuttle/part/dropship_midway/landing_hatch_big
	icon = 'icons/obj/structures/machinery/midway/misc_96x96.dmi'
	icon_state = "gear_hatch"
	density = FALSE
	opacity = FALSE
	alpha = 227
	layer = 4

// USCM Dropship Saipan

/obj/structure/shuttle/part/dropship3
	name = "\improper Saipan"
	icon = 'icons/turf/dropship3.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/dropship3/ex_act(severity, direction)
	return FALSE

/obj/structure/shuttle/part/dropship3/transparent
	opacity = FALSE

/obj/structure/shuttle/part/dropship3/transparent/nose_top_right
	icon_state = "102"

/obj/structure/shuttle/part/dropship3/transparent/nose_center
	icon_state = "101"

/obj/structure/shuttle/part/dropship3/transparent/nose_top_left
	icon_state = "100"

/obj/structure/shuttle/part/dropship3/nose_front_left
	icon_state = "95"

/obj/structure/shuttle/part/dropship3/nose_front_right
	icon_state = "99"

/obj/structure/shuttle/part/dropship3/transparent/inner_right_weapons
	icon_state = "90"

/obj/structure/shuttle/part/dropship3/transparent/outer_right_weapons
	icon_state = "91"

/obj/structure/shuttle/part/dropship3/transparent/inner_left_weapons
	icon_state = "85"

/obj/structure/shuttle/part/dropship3/transparent/outer_left_weapons
	icon_state = "84"

/obj/structure/shuttle/part/dropship3/transparent/upper_right_wing
	icon_state = "74"

/obj/structure/shuttle/part/dropship3/transparent/middle_right_wing
	icon_state = "70"

/obj/structure/shuttle/part/dropship3/transparent/lower_right_wing
	icon_state = "65"

/obj/structure/shuttle/part/dropship3/transparent/upper_left_wing
	icon_state = "71"

/obj/structure/shuttle/part/dropship3/transparent/middle_left_wing
	icon_state = "66"

/obj/structure/shuttle/part/dropship3/transparent/lower_left_wing
	icon_state = "61"

/obj/structure/shuttle/part/dropship3/lower_left_wall
	icon_state = "46"

/obj/structure/shuttle/part/dropship3/lower_right_wall
	icon_state = "49"

/obj/structure/shuttle/part/dropship3/transparent/engine_left_cap
	icon_state = "40"

/obj/structure/shuttle/part/dropship3/transparent/engine_right_cap
	icon_state = "41"

/obj/structure/shuttle/part/dropship3/transparent/engine_left_exhaust
	icon_state = "16"

/obj/structure/shuttle/part/dropship3/transparent/engine_right_exhaust
	icon_state = "17"

/obj/structure/shuttle/part/dropship3/bottom_left_wall
	icon_state = "9"

/obj/structure/shuttle/part/dropship3/bottom_right_wall
	icon_state = "15"

/obj/structure/shuttle/part/dropship3/left_inner_wing_connector
	icon_state = "7"

/obj/structure/shuttle/part/dropship3/right_inner_wing_connector
	icon_state = "8"

/obj/structure/shuttle/part/dropship3/left_outer_wing_connector
	icon_state = "3"

/obj/structure/shuttle/part/dropship3/right_outer_wing_connector
	icon_state = "4"

/obj/structure/shuttle/part/dropship3/transparent/left_outer_bottom_wing
	icon_state = "1"

/obj/structure/shuttle/part/dropship3/transparent/left_outer_inner_wing
	icon_state = "2"

/obj/structure/shuttle/part/dropship3/transparent/right_inner_bottom_wing
	icon_state = "5"

/obj/structure/shuttle/part/dropship3/transparent/right_outer_bottom_wing
	icon_state = "6"
/obj/structure/shuttle/part/midway
	name = "\improper Midway"
	icon = 'icons/turf/dropship4.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/midway/transparent
	desc = "The cockpit canopy transparency of a UD-4 gunship. Composed of a composite material that matches the hull's radar absorbency while providing protection against glare and sniping lasers."
	opacity = FALSE

/obj/structure/shuttle/part/midway/transparent/nosecone
	desc = "Part of the nose assembly of the UD-4 Cheyenne. Contains the forward sensor complex."

/obj/structure/shuttle/part/midway/gunpod_prop
	name = "\improper Midway"
	desc = "The nose of a UD-4 Cheyenne dropship. Contains the AESA radar system and the chin-mounted powered gunpod containing the GAU-113/B 25mm rotary autocannon with a 900 round drum."
	icon = 'icons/turf/dropship4.dmi'
	icon_state = "101a"
	opacity = FALSE

/obj/structure/shuttle/part/cyclone
	name = "\improper Cyclone"
	icon = 'icons/turf/dropship2.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/cyclone/transparent
	desc = "The cockpit canopy transparency of a UD-4 gunship. Composed of a composite material that matches the hull's radar absorbency while providing protection against glare and sniping lasers."
	opacity = FALSE

/obj/structure/shuttle/part/cyclone/transparent/nosecone
	desc = "Part of the nose assembly of the UD-4 Cheyenne. Contains the forward sensor complex."

/obj/structure/shuttle/part/cyclone/gunpod_prop
	name = "\improper Cyclone"
	desc = "The nose of a UD-4 Cheyenne dropship. Contains the AESA radar system and the chin-mounted powered gunpod containing the GAU-113/B 25mm rotary autocannon with a 900 round drum."
	icon = 'icons/turf/dropship2.dmi'
	icon_state = "101a"
	opacity = FALSE

/obj/structure/shuttle/part/tornado
	name = "\improper Tornado"
	icon = 'icons/turf/dropship3.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/tornado/transparent
	desc = "The cockpit canopy transparency of a UD-4 gunship. Composed of a composite material that matches the hull's radar absorbency while providing protection against glare and sniping lasers."
	opacity = FALSE

/obj/structure/shuttle/part/tornado/transparent/nosecone
	desc = "Part of the nose assembly of the UD-4 Cheyenne. Contains the forward sensor complex."

/obj/structure/shuttle/part/tornado/gunpod_prop
	name = "\improper Tornado"
	desc = "The nose of a UD-4 Cheyenne dropship. Contains the AESA radar system and the chin-mounted powered gunpod containing the GAU-113/B 25mm rotary autocannon with a 900 round drum."
	icon = 'icons/turf/dropship3.dmi'
	icon_state = "101a"
	opacity = FALSE

/obj/structure/shuttle/part/typhoon
	name = "\improper Typhoon"
	icon = 'icons/turf/dropship3.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/typhoon/transparent
	desc = "The cockpit canopy transparency of a UD-4 gunship. Composed of a composite material that matches the hull's radar absorbency while providing protection against glare and sniping lasers."
	opacity = FALSE

/obj/structure/shuttle/part/typhoon/transparent/nosecone
	desc = "Part of the nose assembly of the UD-4 Cheyenne. Contains the forward sensor complex."

/obj/structure/shuttle/part/typhoon/gunpod_prop
	name = "\improper Typhoon"
	desc = "The nose of a UD-4 Cheyenne dropship. Contains the AESA radar system and the chin-mounted powered gunpod containing the GAU-113/B 25mm rotary autocannon with a 900 round drum."
	icon = 'icons/turf/dropship3.dmi'
	icon_state = "101a"
	opacity = FALSE

/obj/structure/shuttle/part/tripoli
	name = "\improper Tripoli"
	icon = 'icons/turf/dropship.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/tripoli/transparent
	desc = "The cockpit canopy transparency of a UD-4 gunship. Composed of a composite material that matches the hull's radar absorbency while providing protection against glare and sniping lasers."
	opacity = FALSE

/obj/structure/shuttle/part/tripoli/transparent/nosecone
	desc = "Part of the nose assembly of the UD-4 Cheyenne. Contains the forward sensor complex."

/obj/structure/shuttle/part/tripoli/gunpod_prop
	name = "\improper Tripoli"
	desc = "The nose of a UD-4 Cheyenne dropship. Contains the AESA radar system and the chin-mounted powered gunpod containing the GAU-113/B 25mm rotary autocannon with a 900 round drum."
	icon = 'icons/turf/dropship.dmi'
	icon_state = "101a"
	opacity = FALSE

// TWE Ship Cosmetic

/obj/structure/shuttle/part/twe_cosmetic1
	name = "\improper UD4-UK"
	icon = 'icons/turf/twedropship.dmi'
	icon_state = "0,0"
	opacity = TRUE

/obj/structure/shuttle/part/twe_cosmetic1/ex_act(severity, direction)
	return FALSE

/obj/structure/shuttle/part/twe_cosmetic1/transparent
	opacity = FALSE

/obj/structure/shuttle/part/gibraltar
	name = "\improper Gibraltar"
	icon = 'icons/turf/dropship_rmc.dmi'
	icon_state = "1"
	opacity = TRUE

/obj/structure/shuttle/part/gibraltar/lefttailfin
	icon_state = "2"

/obj/structure/shuttle/part/gibraltar/lefttailfin2
	icon_state = "3"

/obj/structure/shuttle/part/gibraltar/righttailfin
	icon_state = "4"

/obj/structure/shuttle/part/gibraltar/righttailfin2
	icon_state = "5"

/obj/structure/shuttle/part/gibraltar/righttailfin3
	icon_state = "6"

/obj/structure/shuttle/part/gibraltar/lefttailboom
	icon_state = "7"

/obj/structure/shuttle/part/gibraltar/righttailboom
	icon_state = "8"

/obj/structure/shuttle/part/gibraltar/leftenginerear
	icon_state = "0,3"

/obj/structure/shuttle/part/gibraltar/rightenginerear
	icon_state = "8,3"

/obj/structure/shuttle/part/gibraltar/leftenginefore
	icon_state = "0,8"

/obj/structure/shuttle/part/gibraltar/rightenginefore
	icon_state = "8,8"

/obj/structure/shuttle/part/gibraltar/leftaftdivot
	icon_state = "46"

/obj/structure/shuttle/part/gibraltar/rightaftdivot
	icon_state = "49"

/obj/structure/shuttle/part/gibraltar/transparent
	desc = "The cockpit canopy transparency of a DAA.4 Nimrod dropship. Composed of a composite material that matches the hull's radar absorbency while providing protection against glare and sniping lasers."
	opacity = FALSE

/obj/structure/shuttle/part/gibraltar/transparent/nosecone
	desc = "Part of the nose assembly of the DAA.4 Nimrod. Contains the forward sensor complex."

/obj/structure/shuttle/part/gibraltar/gunpod_prop
	name = "\improper Gibraltar"
	desc = "The nose of a TWE produced DAA.4 Nimrod dropship. Contains the AESA radar system and the chin-mounted powered gunpod."
	icon_state = "101a"
	opacity = FALSE
// UPP-SOF Ship Cosmetic
/obj/structure/shuttle/part/upp_sof
	name = "\improper UPP-DS-3 'Voron'"
	icon = 'icons/turf/upp_sof_dropship.dmi'
	icon_state = "0,0"
	opacity = TRUE
/obj/structure/shuttle/part/upp_sof/ex_act(severity, direction)
	return FALSE
/obj/structure/shuttle/part/upp_sof/transparent
	opacity = FALSE
/obj/structure/shuttle/part/upp_sof_alt
	name = "\improper UPP-DS-3 'Volk'"
	icon = 'icons/turf/upp_sof_alt_dropship.dmi'
/obj/structure/shuttle/part/upp_sof_alt/ex_act(severity, direction)
/obj/structure/shuttle/part/upp_sof_alt/transparent
// CLF Ship
/obj/structure/shuttle/part/dropship_clf
	name = "\improper UD-9M 'Dogbite'"
	desc = "The UD-9M 'Dogbite' is a repurposed utility dropship, originally designed for short-haul cargo operations across colonial systems. Stolen and heavily modified by the Colonial Liberation Front, it's now a rugged smuggler and strike craft, capable of dropping a full fireteam through tight patrol nets. Its hull is scarred with gunfire, rust, and graffiti — a patchwork of rebellion held together by grit and stolen parts."
	icon = 'icons/turf/dropship_clf.dmi'
	icon_state = "1"
/obj/structure/shuttle/part/dropship_clf/ex_act(severity, direction)
/obj/structure/shuttle/part/dropship_clf/transparent
/obj/structure/shuttle/part/dropship_clf/transparent/nose_top_right
	icon_state = "102"
/obj/structure/shuttle/part/dropship_clf/transparent/nose_center
	icon_state = "101"
/obj/structure/shuttle/part/dropship_clf/transparent/nose_top_left
	icon_state = "100"
/obj/structure/shuttle/part/dropship_clf/nose_front_left
	icon_state = "95"
/obj/structure/shuttle/part/dropship_clf/nose_front_right
	icon_state = "99"
/obj/structure/shuttle/part/dropship_clf/transparent/inner_right_weapons
	icon_state = "90"
/obj/structure/shuttle/part/dropship_clf/transparent/outer_right_weapons
	icon_state = "91"
/obj/structure/shuttle/part/dropship_clf/transparent/inner_left_weapons
	icon_state = "85"
/obj/structure/shuttle/part/dropship_clf/transparent/outer_left_weapons
	icon_state = "84"
/obj/structure/shuttle/part/dropship_clf/transparent/upper_right_wing
	icon_state = "74"
/obj/structure/shuttle/part/dropship_clf/transparent/middle_right_wing
	icon_state = "70"
/obj/structure/shuttle/part/dropship_clf/transparent/lower_right_wing
	icon_state = "65"
/obj/structure/shuttle/part/dropship_clf/transparent/upper_left_wing
	icon_state = "71"
/obj/structure/shuttle/part/dropship_clf/transparent/middle_left_wing
	icon_state = "66"
/obj/structure/shuttle/part/dropship_clf/transparent/lower_left_wing
	icon_state = "61"
/obj/structure/shuttle/part/dropship_clf/lower_left_wall
	icon_state = "46"
/obj/structure/shuttle/part/dropship_clf/lower_right_wall
	icon_state = "49"
/obj/structure/shuttle/part/dropship_clf/transparent/engine_left_cap
	icon_state = "40"
/obj/structure/shuttle/part/dropship_clf/transparent/engine_right_cap
	icon_state = "41"
/obj/structure/shuttle/part/dropship_clf/transparent/engine_left_exhaust
	icon_state = "16"
/obj/structure/shuttle/part/dropship_clf/transparent/engine_right_exhaust
	icon_state = "17"
/obj/structure/shuttle/part/dropship_clf/bottom_left_wall
	icon_state = "9"
/obj/structure/shuttle/part/dropship_clf/bottom_right_wall
	icon_state = "15"
/obj/structure/shuttle/part/dropship_clf/left_inner_wing_connector
	icon_state = "7"
/obj/structure/shuttle/part/dropship_clf/right_inner_wing_connector
	icon_state = "8"
/obj/structure/shuttle/part/dropship_clf/left_outer_wing_connector
	icon_state = "3"
/obj/structure/shuttle/part/dropship_clf/right_outer_wing_connector
	icon_state = "4"
/obj/structure/shuttle/part/dropship_clf/transparent/left_outer_bottom_wing
/obj/structure/shuttle/part/dropship_clf/transparent/left_outer_inner_wing
	icon_state = "2"
/obj/structure/shuttle/part/dropship_clf/transparent/right_inner_bottom_wing
	icon_state = "5"
/obj/structure/shuttle/part/dropship_clf/transparent/right_outer_bottom_wing
	icon_state = "6"
/obj/structure/shuttle/part/dropship_clf/transparent/left_engine
	icon_state = "leftengine_1"
/obj/structure/shuttle/part/dropship_clf/transparent/right_engine
	icon_state = "rightengine_1"
