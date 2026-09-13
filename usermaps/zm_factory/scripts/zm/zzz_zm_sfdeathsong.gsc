main()
{
}

init()
{
	mapname = getdvar( "mapname" );
	if ( mapname == "zm_sumpf" )
	{
		level thread sf_deathsong_apply( "mus_sumpf_gameover" );
	}
	else if ( mapname == "zm_factory" )
	{
		level thread sf_deathsong_apply( "mus_factory_gameover" );
	}
	else if ( mapname == "zm_cosmodrome" )
	{
		level thread sf_deathsong_apply( "mus_cosmodrome_gameover" );
	}
	else if ( mapname == "zm_pentagon" )
	{
		level thread sf_deathsong_apply( "mus_pentagon_gameover" );
	}
	else if ( mapname == "zm_temple" )
	{
		level thread sf_deathsong_apply( "mus_temple_gameover" );
	}
	else if ( mapname == "zm_moon" )
	{
		level thread sf_deathsong_apply( "mus_moon_gameover" );
	}
}

sf_deathsong_apply( alias )
{
	wait 5;
	if ( soundexists( alias ) )
	{
		println( "DEATHSONG >> " + alias + " EXISTS" );
	}
	else
	{
		println( "DEATHSONG >> " + alias + " MISSING" );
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
	level.zmb_music_states[ "game_over" ].music = alias;
	println( "DEATHSONG >> game_over music " + was + " -> " + level.zmb_music_states[ "game_over" ].music );
}
