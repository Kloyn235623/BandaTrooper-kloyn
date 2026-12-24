#define ASTRA_BRIDGE_INBOX "data/astra_bridge/command.txt"
#define ASTRA_BRIDGE_STOP "data/astra_bridge/stop.txt"
#define ASTRA_BRIDGE_STATUS "data/astra_bridge/state.json"

SUBSYSTEM_DEF(astra_bridge)
	name = "Astra companion"
	wait = 1 SECONDS
	flags = SS_BACKGROUND
	runlevels = RUNLEVEL_GAME
	var/eva_ckey
	var/dima_ckey
	var/eva_address
	var/dima_address
	var/mob/living/carbon/human/approved_body
	var/client/approved_client
	var/client/approved_owner
	var/sequence = 0
	var/consent
	var/lease

/datum/controller/subsystem/astra_bridge/Initialize()
	eva_ckey = ckey(world.params["astra_ckey"])
	dima_ckey = ckey(world.params["astra_owner_ckey"])
	eva_address = world.params["astra_ip"]
	dima_address = world.params["astra_owner_ip"]
	if(!eva_ckey || !dima_ckey || eva_ckey == dima_ckey || !eva_address || !dima_address)
		can_fire = FALSE
		return SS_INIT_SUCCESS

	close_bridge()
	return SS_INIT_SUCCESS

/datum/controller/subsystem/astra_bridge/proc/eligible(client/eva, client/dima)
	if(!can_fire || SSticker.current_state != GAME_STATE_PLAYING || !eva || !dima)
		return FALSE
	if(eva.ckey != eva_ckey || dima.ckey != dima_ckey || eva.address != eva_address || dima.address != dima_address)
		return FALSE
	if(eva.admin_holder || !ishuman(eva.mob))
		return FALSE
	var/mob/living/carbon/human/human = eva.mob
	return human.client == eva && human.job == JOB_SQUAD_MARINE && human.stat == CONSCIOUS

/datum/controller/subsystem/astra_bridge/proc/close_bridge()
	approved_body = null
	approved_client = null
	approved_owner = null
	consent = null
	lease = null
	if(fexists(ASTRA_BRIDGE_INBOX))
		fdel(ASTRA_BRIDGE_INBOX)
	if(fexists(ASTRA_BRIDGE_STOP))
		fdel(ASTRA_BRIDGE_STOP)
	publish_state("awaiting_consent")

/datum/controller/subsystem/astra_bridge/proc/publish_state(status)
	var/list/state = list("status" = status)
	if(approved_body)
		state["consent"] = consent
		state["lease"] = lease
		state["x"] = approved_body.x
		state["y"] = approved_body.y
		state["z"] = approved_body.z
	rustg_file_write(json_encode(state), ASTRA_BRIDGE_STATUS)

/datum/controller/subsystem/astra_bridge/fire(resumed)
	if(!approved_body)
		return
	var/client/eva = GLOB.directory[eva_ckey]
	var/client/dima = GLOB.directory[dima_ckey]
	if(eva != approved_client || dima != approved_owner || !eligible(eva, dima) || eva.mob != approved_body)
		close_bridge()
		return
	if(fexists(ASTRA_BRIDGE_STOP))
		var/requested_consent = file2text(ASTRA_BRIDGE_STOP)
		if(fdel(ASTRA_BRIDGE_STOP) && requested_consent == consent)
			close_bridge()
			return
	if(!fexists(ASTRA_BRIDGE_INBOX))
		return

	var/request = file2text(ASTRA_BRIDGE_INBOX)
	if(!fdel(ASTRA_BRIDGE_INBOX))
		return
	if(!istext(request) || length(request) > 80)
		publish_state("invalid_command")
		return
	var/list/parts = splittext(request, " ")
	if(length(parts) != 2 || parts[1] != lease)
		publish_state("stale_command")
		return

	var/direction
	switch(parts[2])
		if("north")
			direction = NORTH
		if("south")
			direction = SOUTH
		if("east")
			direction = EAST
		if("west")
			direction = WEST
		else
			publish_state("invalid_command")
			return

	lease = "[consent]-[++sequence]"
	var/mob/living/carbon/human/human = approved_body
	var/turf/destination = get_step(human, direction)
	if(!isturf(human.loc) || !destination || human.noclip || human.control_object || human.buckled || human.pulledby || human.body_position != STANDING_UP)
		publish_state("blocked")
		return
	var/turf/origin = human.loc
	eva.Move(destination, direction)
	publish_state(human.loc == origin ? "blocked" : "moved")

/client/verb/toggle_astra_bridge()
	set name = "Разрешить или остановить управление Астры"
	set category = "OOC"

	var/datum/controller/subsystem/astra_bridge/bridge = SSastra_bridge
	if(!bridge.can_fire || ckey != bridge.eva_ckey)
		return
	if(bridge.approved_client == src)
		bridge.close_bridge()
		to_chat(src, SPAN_NOTICE("Управление Астры остановлено."))
		return
	var/client/owner = GLOB.directory[bridge.dima_ckey]
	if(!bridge.eligible(src, owner))
		to_chat(src, SPAN_WARNING("Управление Астры недоступно для этого сеанса."))
		return
	bridge.close_bridge()
	bridge.approved_client = src
	bridge.approved_owner = owner
	bridge.approved_body = mob
	bridge.consent = GUID()
	bridge.lease = bridge.consent
	bridge.publish_state("ready")
	to_chat(src, SPAN_NOTICE("Управление Астры разрешено для текущего персонажа."))

#undef ASTRA_BRIDGE_INBOX
#undef ASTRA_BRIDGE_STOP
#undef ASTRA_BRIDGE_STATUS
