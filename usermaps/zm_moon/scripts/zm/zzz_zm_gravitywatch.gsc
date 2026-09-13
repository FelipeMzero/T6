main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread gravitywatch();
}

gravitywatch_flag( name )
{
	if ( !isdefined( level.flag ) || !isdefined( level.flag[ name ] ) )
	{
		return "undef";
	}
	return level.flag[ name ];
}

gravitywatch()
{
	volumes = [];
	for ( t = 0; t < 1200; t++ )
	{
		volumes = getentarray( "player_volume", "script_noteworthy" );
		if ( volumes.size > 0 )
		{
			break;
		}
		wait 0.05;
	}
	println( "GRAVITYWATCH >> armed on " + volumes.size + " player volumes" );
	for ( ;; )
	{
		wait 1;
		players = getplayers();
		for ( i = 0; i < players.size; i++ )
		{
			p = players[ i ];
			if ( !isdefined( p ) )
			{
				continue;
			}
			zones = "";
			for ( j = 0; j < volumes.size; j++ )
			{
				if ( isdefined( volumes[ j ].targetname ) && p istouching( volumes[ j ] ) )
				{
					zones = zones + volumes[ j ].targetname + " ";
				}
			}
			if ( zones == "" )
			{
				zones = "NONE ";
			}
			lowg = "undef";
			if ( isdefined( p.in_low_gravity ) )
			{
				lowg = p.in_low_gravity;
			}
			moon = "undef";
			if ( isdefined( level.on_the_moon ) )
			{
				moon = level.on_the_moon;
			}
			println( "GRAVITYWATCH >> player " + i + " lowg " + lowg + " zones " + zones + "power_on " + gravitywatch_flag( "power_on" ) + " on_the_moon " + moon + " ground " + p isonground() + " at " + p.origin );
		}
	}
}
