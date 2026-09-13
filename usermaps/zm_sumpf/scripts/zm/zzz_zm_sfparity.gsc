main()
{
}

init()
{
	mapname = getdvar( "mapname" );
	if ( mapname != "zm_sumpf" && mapname != "zm_factory" )
	{
		return;
	}
	level thread sf_parity_apply();
}

sf_parity_apply()
{
	for ( t = 0; t < 1200; t++ )
	{
		if ( isdefined( level.zmb_laugh_alias ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zmb_laugh_alias ) )
	{
		println( "SFPARITY >> level.zmb_laugh_alias never appeared - inert" );
		return;
	}
	was_laugh = level.zmb_laugh_alias;
	was_paths = "undef";
	if ( isdefined( level.calc_closest_player_using_paths ) )
	{
		was_paths = "" + level.calc_closest_player_using_paths;
	}
	for ( i = 0; i < 20; i++ )
	{
		level.calc_closest_player_using_paths = 1;
		if ( soundexists( "zmb_laugh_child" ) )
		{
			level.zmb_laugh_alias = "zmb_laugh_child";
		}
		if ( i == 0 )
		{
			println( "SFPARITY >> calc_closest_player_using_paths " + was_paths + " -> 1 (BO1 framework default)" );
			println( "SFPARITY >> zmb_laugh_alias " + was_laugh + " -> " + level.zmb_laugh_alias + " (zmb_laugh_child exists=" + soundexists( "zmb_laugh_child" ) + ")" );
		}
		wait 3;
	}
}
