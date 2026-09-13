main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	level thread quadvo_install();
}

quadvo_install()
{
	if ( soundexists( "vox_plr_0_spawn_quad_0" ) )
	{
		println( "QUADVO >> vox_plr_0_spawn_quad_0 EXISTS (good)" );
	}
	else
	{
		println( "QUADVO >> vox_plr_0_spawn_quad_0 MISSING - PULL THIS SHIM" );
		return;
	}
	f = getfunction( "maps/mp/zm_theater_quad", "play_quad_start_vo" );
	if ( !isdefined( f ) )
	{
		println( "QUADVO >> getfunction failed - inert, nothing replaced" );
		return;
	}
	replaceFunc( f, ::quadvo_spawn_vo, -1 );
	println( "QUADVO >> replaced zm_theater_quad::play_quad_start_vo" );
}

quadvo_spawn_vo()
{
	players = getentarray( "player", "classname" );
	if ( players.size <= 0 )
	{
		return;
	}
	p = players[ randomint( players.size ) ];
	if ( !isdefined( p ) )
	{
		return;
	}
	ci = 0;
	if ( isdefined( p.characterindex ) )
	{
		ci = p.characterindex;
	}
	p playsound( "vox_plr_" + ci + "_spawn_quad_" + randomint( 5 ) );
	println( "QUADVO >> raw spawn callout fired (plr " + ci + ")" );
}
