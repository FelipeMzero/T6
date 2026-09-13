main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread moonjump_keeper();
}

moonjump_keeper()
{
	base = getdvar( "jump_height" );
	if ( base == "" )
	{
		base = "39";
	}
	gbase = getdvar( "bg_gravity" );
	println( "MOONJUMP >> armed v2 base=" + base + " bg_base=" + gbase );
	armed = 0;
	armmode = 0;
	hold = 0;
	for ( ;; )
	{
		mode = getdvar( "moonjump_mode" );
		if ( mode == "" )
		{
			mode = "2";
		}
		g = getdvar( "moonjump_g" );
		if ( g == "" )
		{
			g = "136";
		}
		x = getdvar( "moonjump_x" );
		if ( x == "" )
		{
			x = "229.412";
		}
		alllow = 1;
		anyair = 0;
		players = getplayers();
		if ( isdefined( players ) && players.size > 0 )
		{
			for ( i = 0; i < players.size; i++ )
			{
				p = players[ i ];
				if ( !isdefined( p ) )
				{
					continue;
				}
				if ( !isdefined( p.in_low_gravity ) || !p.in_low_gravity )
				{
					alllow = 0;
				}
				if ( isdefined( p.gw_air ) && p.gw_air )
				{
					anyair = 1;
				}
			}
		}
		else
		{
			alllow = 0;
		}
		want = 0;
		if ( mode != "0" && alllow )
		{
			want = 1;
		}
		if ( alllow )
		{
			stab = 1;
			if ( isdefined( level.mj_stab ) )
			{
				stab = level.mj_stab + 1;
			}
			level.mj_stab = stab;
		}
		else
		{
			level.mj_stab = 0;
		}
		if ( want && ( !armed || armmode != mode ) && level.mj_stab >= 10 && !anyair )
		{
			if ( armed && armmode == "2" && gbase != "" )
			{
				setdvar( "bg_gravity", gbase );
			}
			if ( mode == "2" )
			{
				setdvar( "bg_gravity", g );
				setdvar( "jump_height", base );
				println( "MOONJUMP >> ARM mode=2 bg set=" + g + " readback=" + getdvar( "bg_gravity" ) + " jump_height=" + getdvar( "jump_height" ) );
			}
			else
			{
				setdvar( "jump_height", x );
				println( "MOONJUMP >> ARM mode=1 set=" + x + " readback=" + getdvar( "jump_height" ) );
			}
			armed = 1;
			armmode = mode;
			hold = 0;
		}
		else if ( armed && want )
		{
			if ( armmode == "2" )
			{
				if ( getdvar( "bg_gravity" ) != g )
				{
					setdvar( "bg_gravity", g );
				}
				if ( getdvar( "jump_height" ) != base )
				{
					setdvar( "jump_height", base );
				}
			}
			else if ( getdvar( "jump_height" ) != x )
			{
				setdvar( "jump_height", x );
			}
		}
		else if ( armed && !want )
		{
			if ( anyair )
			{
				hold = hold + 1;
			}
			else if ( level.mj_stab == 0 && hold < 10 )
			{
				hold = hold + 1;
			}
			else
			{
				setdvar( "jump_height", base );
				if ( armmode == "2" && gbase != "" )
				{
					setdvar( "bg_gravity", gbase );
				}
				println( "MOONJUMP >> RESTORE jump_height=" + getdvar( "jump_height" ) + " bg=" + getdvar( "bg_gravity" ) + " held=" + ( hold * 0.05 ) );
				armed = 0;
				armmode = 0;
				hold = 0;
			}
		}
		wait 0.05;
	}
}
