main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	level thread theaternova_gate();
}

theaternova_flag( name )
{
	if ( !isdefined( level.flag ) || !isdefined( level.flag[ name ] ) )
	{
		return false;
	}
	return level.flag[ name ];
}

theaternova_wanted( spot )
{
	if ( !theaternova_flag( "curtains_done" ) )
	{
		return false;
	}
	if ( isdefined( spot.targetname ) && spot.targetname == "foyer_zone_spawners" && !theaternova_flag( "lobby_occupied" ) )
	{
		return false;
	}
	if ( isdefined( spot.targetname ) && spot.targetname == "zombie_spawner_dining" && !theaternova_flag( "dining_occupied" ) )
	{
		return false;
	}
	return true;
}

theaternova_gate()
{
	for ( t = 0; t < 2400; t++ )
	{
		if ( isdefined( level.zones ) && level.zones.size > 0 )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zones ) )
	{
		println( "THEATERNOVA >> level.zones never appeared - inert" );
		return;
	}
	println( "THEATERNOVA >> armed on " + level.zones.size + " zones" );
	state = [];
	flips = 0;
	for ( ;; )
	{
		keys = getarraykeys( level.zones );
		for ( i = 0; i < keys.size; i++ )
		{
			zone = level.zones[ keys[ i ] ];
			if ( !isdefined( zone.quad_locations ) )
			{
				continue;
			}
			for ( j = 0; j < zone.quad_locations.size; j++ )
			{
				spot = zone.quad_locations[ j ];
				want = theaternova_wanted( spot );
				key = keys[ i ] + "#" + j;
				if ( !isdefined( state[ key ] ) || state[ key ] != want )
				{
					state[ key ] = want;
					spot.is_enabled = want;
					flips++;
					if ( want )
					{
						println( "THEATERNOVA >> quad spot " + key + " (" + spot.targetname + ") ENABLED (flip " + flips + ")" );
					}
					else
					{
						println( "THEATERNOVA >> quad spot " + key + " (" + spot.targetname + ") disabled (flip " + flips + ")" );
					}
				}
				else if ( !want && ( !isdefined( spot.is_enabled ) || spot.is_enabled ) )
				{
					spot.is_enabled = false;
				}
			}
		}
		wait 0.25;
	}
}
