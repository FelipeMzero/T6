main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread a51sun_keeper();
}

a51sun_keeper()
{
	base = getdvar( "r_lightTweakSunLight" );
	if ( base == "" )
	{
		base = "16";
	}
	println( "A51SUN >> armed base=" + base );
	armed = 0;
	stab = 0;
	for ( ;; )
	{
		x = getdvar( "a51sun" );
		if ( x == "" )
		{
			x = "5";
		}
		earth = 0;
		players = getplayers();
		if ( isdefined( players ) )
		{
			for ( i = 0; i < players.size; i++ )
			{
				p = players[ i ];
				if ( isdefined( p ) && isdefined( p.origin ) && p.origin[ 0 ] > 10000 )
				{
					earth = 1;
				}
			}
		}
		want = 0;
		if ( x != "0" && earth )
		{
			want = 1;
		}
		if ( want )
		{
			stab = stab + 1;
		}
		else
		{
			stab = 0;
		}
		if ( want && !armed && stab >= 4 )
		{
			setdvar( "r_lightTweakSunLight", x );
			println( "A51SUN >> ARM set=" + x + " readback=" + getdvar( "r_lightTweakSunLight" ) );
			armed = 1;
		}
		else if ( want && armed && getdvar( "r_lightTweakSunLight" ) != x )
		{
			setdvar( "r_lightTweakSunLight", x );
		}
		else if ( !want && armed )
		{
			setdvar( "r_lightTweakSunLight", base );
			println( "A51SUN >> RESTORE " + getdvar( "r_lightTweakSunLight" ) );
			armed = 0;
		}
		wait 0.25;
	}
}
