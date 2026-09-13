main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level thread door_sound_fix();
}

door_sound_fix()
{
	preflight( "zmb_theater_wood_open", "BO1 wood wave in the pack bank - expect EXISTS" );
	preflight( "zmb_sumpf_slide_open", "BO1 common slide wave in the pack bank - expect EXISTS after the pair batch" );
	preflight( "door_slide_open", "map's own WaW slide wave (the pre-pair interim) - expect EXISTS" );
	preflight( "zmb_door_slide_open", "retail per-map alias - expect MISSING on this bank" );
	preflight( "wooden_door", "the KEY the ents carry - expect MISSING (it is a key)" );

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
	println( "DOORSND >> " + trigs.size + " zombie_door trigger(s) found (expect 9)" );
	if ( trigs.size == 0 )
	{
		return;
	}
	level thread slide_key_assert();

	level.doorsnd_count = 0;
	level.doorsnd_name = [];
	level.doorsnd_alias = [];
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
		level.doorsnd_count++;
	}
	println( "DOORSND >> " + level.doorsnd_count + " door group(s)" );

	total = 0;
	for ( k = 0; k < level.doorsnd_count; k++ )
	{
		total = total + apply_group( k );
	}
	println( "DOORSND >> script_sound rewritten on " + total + " wooden_door body/bodies (expect 14)" );
	level thread doorsnd_watch();
}

slide_key_assert()
{
	for ( i = 0; i < 20; i++ )
	{
		level.zombie_sounds[ "door_slide_open" ] = "zmb_sumpf_slide_open";
		if ( i == 0 )
		{
			println( "DOORSND >> zombie_sounds[door_slide_open] -> zmb_sumpf_slide_open (BO1 common open_00, pair batch landed)" );
		}
		wait 3;
	}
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

apply_group( k )
{
	groupname = level.doorsnd_name[ k ];
	bodies = getentarray( groupname, "targetname" );
	n = 0;
	for ( j = 0; j < bodies.size; j++ )
	{
		if ( isdefined( bodies[ j ].script_noteworthy ) && bodies[ j ].script_noteworthy == "clip" )
		{
			continue;
		}
		if ( isdefined( bodies[ j ].script_sound ) && bodies[ j ].script_sound == "wooden_door" )
		{
			bodies[ j ].script_sound = "zmb_theater_wood_open";
			level.doorsnd_alias[ k ] = "zmb_theater_wood_open";
			n++;
		}
	}
	if ( n > 0 )
	{
		println( "DOORSND >> " + groupname + ": " + n + " body/bodies <- zmb_theater_wood_open" );
	}
	else
	{
		println( "DOORSND >> " + groupname + ": fallback path (door_slide_open)" );
	}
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
							bodies = getentarray( level.doorsnd_name[ k ], "targetname" );
							for ( j = 0; j < bodies.size; j++ )
							{
								if ( isdefined( bodies[ j ].script_noteworthy ) && bodies[ j ].script_noteworthy == "clip" )
								{
									continue;
								}
								bodies[ j ].script_sound = alias;
							}
							level.doorsnd_alias[ k ] = alias;
							hits++;
						}
					}
					if ( hits == 0 )
					{
						println( "DOORSND >> no group named \"" + grp + "\"" );
					}
					else
					{
						println( "DOORSND >> " + hits + " group(s) <- " + alias );
					}
				}
			}
			setdvar( "doorsnd", "" );
		}
		wait 0.25;
	}
}
