main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level.r9droporg = [];
	level.r9droporg[0] = ( 7909.6, -1963.8, -654.2 );
	level.r9droporg[1] = ( 11548.2, 1316, -591.5 );
	level.r9droporg[2] = ( 7905.94, -2012.64, -663 );
	level.r9droporg[3] = ( 8211.5, 1660.6, -703.9 );
	level.r9droporg[4] = ( 8115.9, 1613.7, -703.9 );
	level.r9droporg[5] = ( 8122.8, 1678.8, -703.5 );
	level.r9droporg[6] = ( 7960.4, -1963, -622 );
	level.r9droporg[7] = ( 8043.9, 1684.7, -705 );
	level.r9droporg[8] = ( 10361.2, 3142.4, -583.1 );
	level.r9droporg[9] = ( 8158.4, 828.5, -702.1 );
	level.r9droporg[10] = ( 13254.1, -382.3, -595 );
	level.r9droporg[11] = ( 13296.6, -381.8, -595 );
	level.r9droporg[12] = ( 12162.6, 2120.7, -579 );
	level.r9droporg[13] = ( 12111.1, 2216.2, -579 );
	level.r9droporg[14] = ( 12111.6, 2170.2, -579 );
	level.r9droporg[15] = ( 12163.1, 2170.2, -579 );
	level.r9droporg[16] = ( 12163.6, 2216.2, -579 );
	level.r9droporg[17] = ( 10361.7, 3073.8, -618.4 );
	level.r9droporg[18] = ( 10099.2, -856.6, -684 );
	level.r9droporg[19] = ( 13325.2, -278.3, -654.2 );
	level.r9droporg[20] = ( 13260.1, -278.4, -671 );
	level.r9droporg[21] = ( 13263.1, -327.4, -671 );
	level.r9droporg[22] = ( 10872, -1811.9, -671 );
	level thread r9_arm();
}

r9_arm()
{
	tries = 0;
	while ( !isdefined( level.zones ) && tries < 120 )
	{
		tries++;
		wait 1;
	}
	if ( isdefined( level.create_spawner_list_func ) )
	{
		level.r9retail = level.create_spawner_list_func;
	}
	else
	{
		level.r9retail = getfunction( "maps/mp/zombies/_zm_zonemgr", "create_spawner_list" );
	}
	if ( !isdefined( level.r9retail ) )
	{
		println( "R9FIX >> retail create_spawner_list UNRESOLVED - shim inert" );
		return;
	}
	level.create_spawner_list_func = ::r9_wrapper;
	println( "R9FIX >> riser-semantics hook armed (kill-switch r9fix 0)" );
}

r9_wrapper( zkeys )
{
	[[ level.r9retail ]]( zkeys );
	if ( getdvar( "r9fix" ) == "0" )
	{
		return;
	}
	src = level.zombie_spawn_locations;
	if ( !isdefined( src ) || src.size == 0 )
	{
		return;
	}
	walk = [];
	risezones = [];
	risecount = [];
	for ( i = 0; i < src.size; i++ )
	{
		s = src[ i ];
		if ( !isdefined( s ) )
		{
			continue;
		}
		nw = "";
		if ( isdefined( s.script_noteworthy ) )
		{
			nw = s.script_noteworthy;
		}
		if ( nw == "riser_location" )
		{
			zn = "unknown";
			if ( isdefined( s.zone_name ) )
			{
				zn = s.zone_name;
			}
			if ( !isdefined( risezones[ zn ] ) )
			{
				risezones[ zn ] = [];
			}
			risezones[ zn ][ risezones[ zn ].size ] = s;
			continue;
		}
		doomed = 0;
		for ( j = 0; j < level.r9droporg.size; j++ )
		{
			if ( distancesquared( s.origin, level.r9droporg[ j ] ) < 1 )
			{
				doomed = 1;
				break;
			}
		}
		if ( doomed )
		{
			continue;
		}
		walk[ walk.size ] = s;
	}
	out = walk;
	riseadds = 0;
	zkeysr = getarraykeys( risezones );
	for ( k = 0; k < zkeysr.size; k++ )
	{
		zn = zkeysr[ k ];
		pool = risezones[ zn ];
		quota = 0;
		if ( zn == "northeast_outside" )
		{
			quota = 7;
		}
		if ( zn == "northwest_outside" )
		{
			quota = 5;
		}
		if ( zn == "southeast_outside" )
		{
			quota = 6;
		}
		if ( zn == "southwest_outside" )
		{
			quota = 5;
		}
		if ( quota > pool.size )
		{
			quota = pool.size;
		}
		for ( n = 0; n < quota; n++ )
		{
			pick = n + randomint( pool.size - n );
			tmp = pool[ n ];
			pool[ n ] = pool[ pick ];
			pool[ pick ] = tmp;
			out[ out.size ] = pool[ n ];
			riseadds++;
		}
	}
	rad = 1750;
	rtext = getdvar( "r9dist" );
	if ( rtext != "" )
	{
		rad = int( rtext );
	}
	if ( !isdefined( level.r9lastrad ) || level.r9lastrad != rad )
	{
		level.r9lastrad = rad;
		println( "R9DIST >> radius " + rad );
	}
	dropped = 0;
	if ( rad > 0 )
	{
		players = getplayers();
		if ( players.size > 0 )
		{
			near = r9_within( out, players, rad * rad );
			if ( near.size < 6 )
			{
				near = r9_within( out, players, 4 * rad * rad );
			}
			if ( near.size >= 6 )
			{
				dropped = out.size - near.size;
				out = near;
				if ( dropped > 0 && !isdefined( level.r9distprinted ) )
				{
					level.r9distprinted = 1;
					println( "R9DIST >> engaged rad " + rad + " players " + players.size + " kept " + near.size + " dropped " + dropped );
				}
			}
		}
	}
	level.zombie_spawn_locations = out;
	if ( !isdefined( level.r9printed ) )
	{
		level.r9printed = 1;
		println( "R9FIX >> pool " + src.size + " -> " + out.size + " (walk " + walk.size + " + risers " + riseadds + " dist-dropped " + dropped + " rad " + rad + ")" );
	}
}

r9_within( pool, players, d2max )
{
	near = [];
	for ( i = 0; i < pool.size; i++ )
	{
		s = pool[ i ];
		if ( !isdefined( s ) )
		{
			continue;
		}
		keep = 0;
		for ( p = 0; p < players.size; p++ )
		{
			if ( !isdefined( players[ p ] ) )
			{
				continue;
			}
			if ( distancesquared( s.origin, players[ p ].origin ) < d2max )
			{
				keep = 1;
				break;
			}
		}
		if ( keep )
		{
			near[ near.size ] = s;
		}
	}
	return near;
}
