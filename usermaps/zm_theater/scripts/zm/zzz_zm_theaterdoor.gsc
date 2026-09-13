main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	level thread door_sound_fix();
}

door_sound_fix()
{
	preflight( "wooden_door", "dead key - expect MISSING" );
	preflight( "fence_door", "dead key - expect MISSING" );
	preflight( "zmb_door_slide_open", "fallback alias - expect MISSING" );
	preflight( "zmb_small_wood_door", "wood donor - expect EXISTS" );
	preflight( "zmb_small_wood_door_close", "wood close - expect EXISTS" );
	preflight( "zmb_metal_single", "metal donor - expect EXISTS" );
	preflight( "zmb_metal_single_close", "metal close - expect EXISTS" );
	preflight( "zmb_theater_gate_open", "BO1 gate - MISSING until proto_load ships it" );
	preflight( "zmb_bank_door", "retired: measures metal, was on the wood doors" );
	preflight( "zmb_door_fence_open", "retired: measures wood, was on the chain gate" );
	preflight( "zmb_power_door", "alternate - expect EXISTS" );

	trigs = getentarray( "zombie_door", "targetname" );
	for ( i = 0; i < 120; i++ )
	{
		if ( trigs.size > 0 )
		{
			break;
		}
		wait 0.25;
		trigs = getentarray( "zombie_door", "targetname" );
	}
	println( "DOORSND >> " + trigs.size + " zombie_door trigger(s) found (expect 12)" );
	if ( trigs.size == 0 )
	{
		return;
	}

	level.doorsnd_count = 0;
	level.doorsnd_name = [];
	level.doorsnd_alias = [];
	level.doorsnd_open = [];
	for ( i = 0; i < trigs.size; i++ )
	{
		if ( !isdefined( trigs[ i ].target ) )
		{
			continue;
		}
		known = 0;
		for ( k = 0; k < level.doorsnd_count; k++ )
		{
			if ( level.doorsnd_name[ k ] == trigs[ i ].target )
			{
				known = 1;
			}
		}
		if ( known )
		{
			continue;
		}
		level.doorsnd_name[ level.doorsnd_count ] = trigs[ i ].target;
		level.doorsnd_alias[ level.doorsnd_count ] = "";
		level.doorsnd_open[ level.doorsnd_count ] = 0;
		level.doorsnd_count++;
	}
	println( "DOORSND >> " + level.doorsnd_count + " door group(s) (expect 9)" );

	total = 0;
	for ( k = 0; k < level.doorsnd_count; k++ )
	{
		total = total + apply_group( k, alias_for( level.doorsnd_name[ k ] ) );
	}
	println( "DOORSND >> script_sound set on " + total + " door body/bodies (expect 20 of 23)" );

	level thread doorsnd_watch();
	level thread door_open_watch();
}

preflight( alias, note )
{
	if ( soundexists( alias ) )
	{
		println( "DOORSND >> " + alias + " EXISTS (" + note + ")" );
	}
	else
	{
		println( "DOORSND >> " + alias + " MISSING (" + note + ")" );
	}
}

alias_for( groupname )
{
	if ( groupname == "alleyway_fencedoor" )
	{
		return "zmb_theater_gate_open";
	}
	if ( groupname == "alley_door2" || groupname == "backstage_door" || groupname == "dress_door" )
	{
		return "zmb_metal_single";
	}
	return "zmb_small_wood_door";
}

apply_group( k, alias )
{
	groupname = level.doorsnd_name[ k ];
	bodies = getentarray( groupname, "targetname" );
	firstonly = 0;
	if ( getdvar( "doorsnd_first" ) == "1" )
	{
		firstonly = 1;
	}
	n = 0;
	skipped = 0;
	for ( j = 0; j < bodies.size; j++ )
	{
		if ( isdefined( bodies[ j ].script_noteworthy ) && bodies[ j ].script_noteworthy == "clip" )
		{
			skipped++;
			continue;
		}
		if ( firstonly && n > 0 )
		{
			bodies[ j ].script_sound = undefined;
			continue;
		}
		bodies[ j ].script_sound = alias;
		n++;
	}
	level.doorsnd_alias[ k ] = alias;
	println( "DOORSND >> " + groupname + ": " + n + " body/bodies <- " + alias + " (" + skipped + " clip skipped)" );
	return n;
}

doorsnd_watch()
{
	println( "DOORSND >> armed (set doorsnd \"<group>:<alias>\" or \"all:<alias>\")" );
	for ( ;; )
	{
		want = getdvar( "doorsnd" );
		if ( isdefined( want ) && want != "" )
		{
			parts = strtok( want, ":" );
			if ( parts.size < 2 )
			{
				println( "DOORSND >> bad value \"" + want + "\" - want <group>:<alias>" );
			}
			else
			{
				grp = parts[ 0 ];
				alias = parts[ 1 ];
				if ( !soundexists( alias ) )
				{
					println( "DOORSND >> " + alias + " MISSING - not applied" );
				}
				else
				{
					hits = 0;
					for ( k = 0; k < level.doorsnd_count; k++ )
					{
						if ( grp == "all" || grp == level.doorsnd_name[ k ] )
						{
							apply_group( k, alias );
							hits++;
						}
					}
					if ( hits == 0 )
					{
						println( "DOORSND >> no group named \"" + grp + "\"" );
					}
				}
			}
			setdvar( "doorsnd", "" );
		}
		wait 0.25;
	}
}

door_open_watch()
{
	for ( ;; )
	{
		wait 0.5;
		for ( k = 0; k < level.doorsnd_count; k++ )
		{
			if ( level.doorsnd_open[ k ] )
			{
				continue;
			}
			bodies = getentarray( level.doorsnd_name[ k ], "targetname" );
			for ( j = 0; j < bodies.size; j++ )
			{
				if ( isdefined( bodies[ j ] ) && isdefined( bodies[ j ].door_moving ) )
				{
					level.doorsnd_open[ k ] = 1;
					println( "DOORSND >> OPENED " + level.doorsnd_name[ k ] + " script_sound=" + level.doorsnd_alias[ k ] );
					break;
				}
			}
		}
	}
}
