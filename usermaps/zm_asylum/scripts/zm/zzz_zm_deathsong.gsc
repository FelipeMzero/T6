main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_asylum" )
	{
		return;
	}
	level thread deathsong_apply();
	level thread eggguard_apply();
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

deathsong_apply()
{
	wait 5;
	if ( soundexists( "mus_asylum_gameover" ) )
	{
		println( "DEATHSONG >> mus_asylum_gameover EXISTS" );
	}
	else
	{
		println( "DEATHSONG >> mus_asylum_gameover MISSING" );
	}
	if ( soundexists( "mus_load_zm_asylum" ) )
	{
		println( "DEATHSONG >> mus_load_zm_asylum EXISTS" );
	}
	else
	{
		println( "DEATHSONG >> mus_load_zm_asylum MISSING" );
	}

	for ( t = 0; t < 600; t++ )
	{
		if ( isdefined( level.zmb_music_states ) && isdefined( level.zmb_music_states[ "game_over" ] ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zmb_music_states ) || !isdefined( level.zmb_music_states[ "game_over" ] ) )
	{
		println( "DEATHSONG >> zmb_music_states[game_over] never appeared - inert" );
		return;
	}
	was = level.zmb_music_states[ "game_over" ].music;
	level.zmb_music_states[ "game_over" ].music = "mus_asylum_gameover";
	println( "DEATHSONG >> game_over music " + was + " -> " + level.zmb_music_states[ "game_over" ].music );
}
