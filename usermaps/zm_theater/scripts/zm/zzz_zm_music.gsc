main()
{
}

init()
{
	if ( getdvar( "mapname" ) == "zm_theater" )
	{
		level thread theater_deathsong();
		return;
	}
	if ( getdvar( "mapname" ) != "zm_prototype" )
	{
		return;
	}
	level thread deathsong_fix();
	level thread sound_probe();
}

theater_deathsong()
{
	if ( soundexists( "mus_theater_deathsong" ) )
	{
		println( "MUSPROBE >> theater deathsong EXISTS" );
	}
	else
	{
		println( "MUSPROBE >> theater deathsong MISSING - the proto_load row did not land" );
	}
	for ( i = 0; i < 120; i++ )
	{
		if ( isdefined( level.zmb_music_states ) && isdefined( level.zmb_music_states[ "game_over" ] ) )
		{
			level.zmb_music_states[ "game_over" ].music = "mus_theater_deathsong";
			println( "DEATHSONG >> theater game_over repointed to mus_theater_deathsong" );
			return;
		}
		wait 0.25;
	}
	println( "DEATHSONG >> zmb_music_states never appeared in 30s on theater" );
}

deathsong_fix()
{
	repoint_always = 1;
	for ( i = 0; i < 120; i++ )
	{
		if ( isdefined( level.zmb_music_states ) && isdefined( level.zmb_music_states[ "game_over" ] ) )
		{
			if ( !repoint_always && soundexists( "mus_zombie_game_over" ) )
			{
				println( "DEATHSONG >> game_over row resolves in-bank, latch left intact" );
				return;
			}
			level.zmb_music_states[ "game_over" ].music = "mus_nacht_deathsong";
			println( "DEATHSONG >> repointed to " + level.zmb_music_states[ "game_over" ].music );
			return;
		}
		wait 0.25;
	}
	println( "DEATHSONG >> zmb_music_states never appeared in 30s - the state table never built; the fallback row will NOT cover this" );
}

sound_probe()
{
	wait 5;
	if ( soundexists( "mus_load_zm_prototype" ) ) println( "PROTOLOAD >> resident in-match" );
	else                                          println( "PROTOLOAD >> NOT resident - the mod_load bank is not answering" );

	if ( soundexists( "mus_nacht_deathsong" ) )   println( "MUSPROBE >> deathsong EXISTS" );
	else                                          println( "MUSPROBE >> deathsong MISSING - the new row did not land" );
	if ( soundexists( "mus_zombie_game_over" ) )  println( "MUSPROBE >> game_over resolves" );
	if ( soundexists( "mus_zombie_round_over" ) ) println( "MUSPROBE >> round_over EXISTS" );
	else                                          println( "MUSPROBE >> round_over MISSING - bank diagnosis wrong, STOP" );
	if ( soundexists( "wpn_tommy_fire_plr" ) )    println( "MUSPROBE >> tommy_fire_plr EXISTS" );
	else                                          println( "MUSPROBE >> tommy_fire_plr MISSING - M1927 is a lookup failure" );
	if ( soundexists( "wpn_fnfal_fire_plr" ) )    println( "MUSPROBE >> fnfal_fire_plr EXISTS" );
	else                                          println( "MUSPROBE >> fnfal_fire_plr MISSING at t+5 - re-probe below decides (loaded bank may still be walking states)" );
	if ( soundexists( "fly_fnfal_mag_out" ) )     println( "MUSPROBE >> fnfal_mag_out EXISTS" );
	else                                          println( "MUSPROBE >> fnfal_mag_out MISSING at t+5" );
	if ( soundexists( "wpn_sa58_fire_plr" ) )     println( "MUSPROBE >> sa58_fire_plr EXISTS (control - map bank)" );
	if ( soundexists( "fly_evoskorpion_mag_out" ) ) println( "MUSPROBE >> evo_mag_out EXISTS (m1927 reload row landed)" );
	else                                            println( "MUSPROBE >> evo_mag_out MISSING at t+5 - t+60 re-probe decides" );
	if ( soundexists( "fly_evoskorpion_futz" ) )    println( "MUSPROBE >> evo_futz EXISTS (new payload row landed)" );
	else                                            println( "MUSPROBE >> evo_futz MISSING at t+5 - t+60 re-probe decides" );
	if ( soundexists( "fly_type95_futz" ) )         println( "MUSPROBE >> type95_futz EXISTS (row landed)" );
	else                                            println( "MUSPROBE >> type95_futz MISSING at t+5 - t+60 re-probe decides" );

	wait 55;
	if ( soundexists( "wpn_fnfal_fire_plr" ) )    println( "MUSPROBE >> fnfal_fire_plr EXISTS at t+60" );
	else                                          println( "MUSPROBE >> fnfal_fire_plr MISSING at t+60 - the .sabl did not mount; go to B8 streamed fallback" );
	if ( soundexists( "fly_evoskorpion_mag_out" ) ) println( "MUSPROBE >> evo_mag_out EXISTS at t+60" );
	else                                            println( "MUSPROBE >> evo_mag_out MISSING at t+60 - cycle B rows did NOT land" );
	if ( soundexists( "fly_evoskorpion_futz" ) )    println( "MUSPROBE >> evo_futz EXISTS at t+60" );
	else                                            println( "MUSPROBE >> evo_futz MISSING at t+60 - the new .sabl payload is not mounted" );
	if ( soundexists( "fly_type95_futz" ) )         println( "MUSPROBE >> type95_futz EXISTS at t+60" );
	else                                            println( "MUSPROBE >> type95_futz MISSING at t+60 - the row did not land" );

	for ( ;; )
	{
		level waittill( "end_of_round" );
		println( "MUSPROBE >> end_of_round fired" );
		if ( isdefined( level.music_override ) )       println( "MUSPROBE >> music_override=" + level.music_override );
		if ( isdefined( level.music_round_override ) ) println( "MUSPROBE >> music_round_override=" + level.music_round_override );
		if ( isdefined( level.zmb_music_states ) && isdefined( level.zmb_music_states[ "round_end" ] ) )
			println( "MUSPROBE >> state round_end music=" + level.zmb_music_states[ "round_end" ].music );
		else
			println( "MUSPROBE >> zmb_music_states MISSING -> init_music_states never ran" );
	}
}
