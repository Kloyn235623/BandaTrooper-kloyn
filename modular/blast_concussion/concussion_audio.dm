#define BLAST_MUFFLED_VOLUME 0.42

/client
	var/blast_concussion_audio = 0
	var/list/blast_sound_channels
	var/list/blast_sound_times
	var/sound/blast_deferred_environment

/proc/send_game_sound(target, audio)
	if(!target || isnull(audio))
		return
	if(isfile(audio))
		audio = sound(audio)
	if(!istype(audio, /sound))
		target << audio
		return
	if(istype(target, /client))
		var/client/recipient = target
		recipient.send_blast_filtered_sound(audio)
	else if(ismob(target))
		var/mob/listener = target
		listener.client?.send_blast_filtered_sound(audio)
	else if(islist(target))
		for(var/recipient in target)
			send_game_sound(recipient, audio)
	else if(target == world)
		for(var/client/recipient as anything in GLOB.clients)
			recipient.send_blast_filtered_sound(audio)
	else
		target << audio

/proc/filter_blast_sound(sound/audio, grade)
	var/sound/filtered = sound(audio)
	if(grade == BLAST_CONCUSSION_DIRECT)
		filtered.status |= SOUND_MUTE
	else if(grade == BLAST_CONCUSSION_NEARBY)
		filtered.volume = round(audio.volume * BLAST_MUFFLED_VOLUME)
		var/list/echo = audio.echo?.Copy() || list()
		if(length(echo) < ECHO_DIRECTHF)
			echo.len = ECHO_DIRECTHF
		echo[ECHO_DIRECTHF] = min(echo[ECHO_DIRECTHF] || 0, MUFFLE_MEDIUM)
		filtered.echo = echo
	return filtered

/client/proc/send_blast_filtered_sound(sound/audio)
	if(!audio.channel && !audio.file && blast_concussion_audio)
		if(audio.status & SOUND_UPDATE)
			refresh_blast_sound_channels()
			return
		if(blast_concussion_audio == BLAST_CONCUSSION_DIRECT)
			blast_deferred_environment = sound(audio)
			return

	if(!audio.channel && audio.file)
		audio = sound(audio)
		audio.channel = get_free_channel()

	if(audio.channel)
		var/channel_key = "[audio.channel]"
		if(audio.file)
			LAZYSET(blast_sound_channels, channel_key, sound(audio))
			LAZYSET(blast_sound_times, channel_key, world.time)
		else if(audio.status & SOUND_UPDATE)
			var/sound/previous = blast_sound_channels?[channel_key]
			if(previous)
				previous.volume = audio.volume
				previous.status = audio.status & ~SOUND_UPDATE
				if(length(audio.echo))
					var/list/echo = audio.echo
					previous.echo = echo.Copy()
		else
			LAZYREMOVE(blast_sound_channels, channel_key)
			LAZYREMOVE(blast_sound_times, channel_key)

	if(!blast_concussion_audio || (!audio.file && !(audio.status & SOUND_UPDATE)))
		src << audio
	else
		src << filter_blast_sound(audio, blast_concussion_audio)

/client/proc/refresh_blast_sound_channels()
	var/native_deafness = mob && (mob.ear_deaf || (mob.sdisabilities & DISABILITY_DEAF))
	for(var/channel_key in blast_sound_channels)
		var/sound/played = blast_sound_channels[channel_key]
		if(!played.repeat && played.channel <= FREE_CHAN_END && world.time - blast_sound_times[channel_key] > 10 SECONDS)
			blast_sound_channels -= channel_key
			blast_sound_times -= channel_key
			continue
		var/sound/update = filter_blast_sound(played, blast_concussion_audio)
		update.file = null
		update.status |= SOUND_UPDATE
		if(native_deafness)
			update.status |= SOUND_MUTE
		src << update

/client/proc/set_blast_concussion_audio(new_grade)
	if(blast_concussion_audio == new_grade)
		return
	blast_concussion_audio = new_grade
	if(new_grade != BLAST_CONCUSSION_DIRECT && blast_deferred_environment)
		src << blast_deferred_environment
		blast_deferred_environment = null
	refresh_blast_sound_channels()

#undef BLAST_MUFFLED_VOLUME
