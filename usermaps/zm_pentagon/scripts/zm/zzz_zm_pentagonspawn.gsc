main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_pentagon" )
	{
		return;
	}
	level thread pentagonspawn_gate();
}

pentagonspawn_flag( name )
{
	if ( !isdefined( level.flag ) || !isdefined( level.flag[ name ] ) )
	{
		return false;
	}
	return level.flag[ name ];
}

pentagonspawn_wanted( spot )
{
	if ( !isdefined( spot.targetname ) )
	{
		return true;
	}
	if ( spot.targetname == "conference_level2_spawners" && pentagonspawn_flag( "no_pack_room_spawning" ) )
	{
		return false;
	}
	if ( spot.targetname == "war_room_zone_elevator_spawners" && pentagonspawn_flag( "no_warroom_elevator_spawning" ) )
	{
		return false;
	}
	if ( spot.targetname == "labs_elevator_spawners" && pentagonspawn_flag( "no_labs_elevator_spawning" ) )
	{
		return false;
	}
	return true;
}

pentagonspawn_gate()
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
		println( "PENTAGONSPAWN >> level.zones never appeared - inert" );
		return;
	}
	println( "PENTAGONSPAWN >> armed on " + level.zones.size + " zones" );
	state = [];
	flips = 0;
	for ( ;; )
	{
		keys = getarraykeys( level.zones );
		for ( i = 0; i < keys.size; i++ )
		{
			zone = level.zones[ keys[ i ] ];
			if ( !isdefined( zone.spawn_locations ) )
			{
				continue;
			}
			for ( j = 0; j < zone.spawn_locations.size; j++ )
			{
				spot = zone.spawn_locations[ j ];
				if ( !isdefined( spot.targetname ) || ( spot.targetname != "conference_level2_spawners" && spot.targetname != "war_room_zone_elevator_spawners" && spot.targetname != "labs_elevator_spawners" ) )
				{
					continue;
				}
				want = pentagonspawn_wanted( spot );
				key = keys[ i ] + "#" + j;
				if ( !isdefined( state[ key ] ) || state[ key ] != want )
				{
					state[ key ] = want;
					spot.is_enabled = want;
					flips++;
					if ( want )
					{
						println( "PENTAGONSPAWN >> spot " + key + " (" + spot.targetname + ") ENABLED (flip " + flips + ")" );
					}
					else
					{
						println( "PENTAGONSPAWN >> spot " + key + " (" + spot.targetname + ") disabled (flip " + flips + ")" );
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
