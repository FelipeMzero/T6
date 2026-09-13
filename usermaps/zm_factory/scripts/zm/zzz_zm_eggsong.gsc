main()
{
	mn = getdvar( "mapname" );
	if ( mn == "zm_factory" || mn == "zm_sumpf" )
	{
		fp = GetFunction( "maps/mp/" + mn, "play_music_easter_egg" );
		if ( isdefined( fp ) )
		{
			replaceFunc( fp, ::sf2_play_music_easter_egg, -1 );
			println( "EGGSONG >> " + mn + " play_music_easter_egg replaced (full-length window)" );
		}
		else
		{
			println( "EGGSONG >> " + mn + " play_music_easter_egg NOT FOUND" );
		}
	}
	else if ( mn == "zm_prototype" )
	{
		fp = GetFunction( "maps/mp/zm_prototype", "time_to_play" );
		if ( isdefined( fp ) )
		{
			replaceFunc( fp, ::sf2_proto_time_to_play, -1 );
			println( "EGGSONG >> zm_prototype time_to_play replaced (full-length window)" );
		}
		else
		{
			println( "EGGSONG >> zm_prototype time_to_play NOT FOUND" );
		}
	}
}

init()
{
	mn = getdvar( "mapname" );
	if ( mn == "zm_factory" || mn == "zm_sumpf" || mn == "zm_prototype" )
	{
		level thread eggguard_apply();
	}
}

eggguard_apply()
{
	for ( t = 0; t < 600; t++ )
	{
		if ( isdefined( level.zmb_music_states ) && isdefined( level.zmb_music_states[ "round_start" ] ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zmb_music_states ) || !isdefined( level.zmb_music_states[ "round_start" ] ) )
	{
		println( "EGGGUARD >> zmb_music_states[round_start] never appeared - inert" );
		return;
	}
	n = 0;
	if ( isdefined( level.zmb_music_states[ "round_start" ] ) )
	{
		level.zmb_music_states[ "round_start" ].override = 1;
		n++;
	}
	if ( isdefined( level.zmb_music_states[ "round_end" ] ) )
	{
		level.zmb_music_states[ "round_end" ].override = 1;
		n++;
	}
	if ( isdefined( level.zmb_music_states[ "dog_start" ] ) )
	{
		level.zmb_music_states[ "dog_start" ].override = 1;
		n++;
	}
	if ( isdefined( level.zmb_music_states[ "dog_end" ] ) )
	{
		level.zmb_music_states[ "dog_end" ].override = 1;
		n++;
	}
	println( "EGGGUARD >> round/dog suppress flags asserted (v2 = retail value) (" + n + ")" );
}

sf2_song_wait()
{
	mn = getdvar( "mapname" );
	if ( mn == "zm_sumpf" )
	{
		return 286;
	}
	if ( mn == "zm_prototype" )
	{
		return 228;
	}
	return 266;
}

sf2_play_music_easter_egg( player )
{
	level.music_override = 1;
	fp = GetFunction( "maps/mp/zombies/_zm_audio", "change_zombie_music" );
	if ( isdefined( fp ) )
	{
		level [[ fp ]]( "egg" );
	}
	wait 4;
	if ( isdefined( player ) )
	{
		fd = GetFunction( "maps/mp/zombies/_zm_audio", "create_and_play_dialog" );
		if ( isdefined( fd ) )
		{
			player [[ fd ]]( "eggs", "music_activate" );
		}
	}
	println( "EGGSONG >> song window " + sf2_song_wait() + " s" );
	wait sf2_song_wait();
	level.music_override = 0;
	if ( isdefined( fp ) )
	{
		level [[ fp ]]( "wave_loop" );
	}
}

sf2_proto_time_to_play()
{
	if ( !isdefined( level.egg_damage_counter ) )
	{
		level.egg_damage_counter = 0;
	}
	while ( level.egg_damage_counter < 3 )
	{
		wait 0.5;
	}
	level.music_override = 1;
	fp = GetFunction( "maps/mp/zombies/_zm_audio", "change_zombie_music" );
	if ( isdefined( fp ) )
	{
		level [[ fp ]]( "egg" );
	}
	wait 4;
	println( "EGGSONG >> song window " + sf2_song_wait() + " s" );
	wait sf2_song_wait();
	level.music_override = 0;
	if ( isdefined( fp ) )
	{
		level [[ fp ]]( "wave_loop" );
	}
}
