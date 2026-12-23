/datum/human_ai_brain/dima
	var/obj/item/weapon/gun/dropped_primary_weapon
	var/next_reload_line = 0

/datum/human_ai_brain/dima/on_item_drop(datum/source, obj/item/dropped)
	var/was_primary = dropped == primary_weapon
	. = ..()
	if(was_primary && isgun(dropped) && isturf(dropped.loc))
		dropped_primary_weapon = dropped

/datum/human_ai_brain/dima/on_item_pickup(datum/source, obj/item/picked_up)
	. = ..()
	if(picked_up == dropped_primary_weapon)
		dropped_primary_weapon = null

/datum/human_ai_brain/dima/say_reload_line(chance = reload_line_chance)
	if(world.time < next_reload_line)
		return
	next_reload_line = world.time + 30 SECONDS
	return ..()

/mob/living/carbon/human/dima_bot/movement_delay()
	. = ..()
	if(!client)
		. = max(1, . * 0.65)
		move_delay = .

/datum/ai_action/dima_weapon_recovery
	name = "Dima Bot Weapon Recovery"
	action_flags = ACTION_USING_HANDS|ACTION_USING_LEGS

/datum/ai_action/dima_weapon_recovery/get_weight(datum/human_ai_brain/brain)
	var/datum/human_ai_brain/dima/dima_brain = brain
	var/obj/item/weapon/gun/dropped = dima_brain?.dropped_primary_weapon
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller || controller.working || controller.bot.client || !dropped || QDELETED(dropped) || !isturf(dropped.loc) || dropped.z != controller.bot.z || get_dist(controller.bot, dropped) > 8)
		return 0
	if(controller.order == "hold" && get_dist(controller.bot, dropped) > 1)
		return 0
	return 17

/datum/ai_action/dima_weapon_recovery/trigger_action()
	var/datum/human_ai_brain/dima/dima_brain = brain
	var/obj/item/weapon/gun/dropped = dima_brain?.dropped_primary_weapon
	var/datum/dima_bot/controller = brain?.dima_controller
	if(!controller || !dropped || QDELETED(dropped) || !isturf(dropped.loc))
		return ONGOING_ACTION_COMPLETED
	if(get_dist(controller.bot, dropped) > 1)
		brain.move_to_next_turf(get_turf(dropped))
		return ONGOING_ACTION_UNFINISHED
	if(brain.primary_weapon && brain.primary_weapon != dropped)
		brain.holster_primary()
	if(controller.bot.put_in_hands(dropped, FALSE))
		brain.set_primary_weapon(dropped)
		dima_brain.dropped_primary_weapon = null
		brain.to_pickup -= dropped
		brain.tried_reload = FALSE
		brain.appraise_inventory()
	return ONGOING_ACTION_COMPLETED
