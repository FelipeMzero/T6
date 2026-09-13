main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level thread sf2_perkvo_watch( "specialty_armorvest_unhide", "jugga" );
	level thread sf2_perkvo_watch( "specialty_fastreload_unhide", "speed" );
	level thread sf2_perkvo_watch( "specialty_rof_unhide", "doubletap" );
	println( "PERKVO >> armed (jugga/speed/doubletap reveal lines on the _unhide notifies)" );
}

sf2_perkvo_watch( note, key )
{
	level waittill( note );
	wait 0.1;
	perk = "";
	if ( key == "jugga" )
	{
		perk = "specialty_armorvest";
	}
	else if ( key == "speed" )
	{
		perk = "specialty_fastreload";
	}
	else
	{
		perk = "specialty_rof";
	}
	org = undefined;
	trigs = getentarray( "zombie_vending", "targetname" );
	for ( i = 0; i < trigs.size; i++ )
	{
		if ( isdefined( trigs[ i ].script_noteworthy ) && trigs[ i ].script_noteworthy == perk )
		{
			if ( isdefined( trigs[ i ].machine ) && isdefined( trigs[ i ].machine.origin ) )
			{
				org = trigs[ i ].machine.origin;
			}
			else if ( isdefined( trigs[ i ].origin ) )
			{
				org = trigs[ i ].origin;
			}
		}
	}
	players = getentarray( "player", "classname" );
	best = undefined;
	bestd = 999999;
	for ( i = 0; i < players.size; i++ )
	{
		if ( !isdefined( players[ i ] ) )
		{
			continue;
		}
		if ( isdefined( org ) )
		{
			d = distance( players[ i ].origin, org );
		}
		else
		{
			d = 0;
		}
		if ( d < bestd )
		{
			bestd = d;
			best = players[ i ];
		}
	}
	if ( !isdefined( best ) )
	{
		println( "PERKVO >> " + key + ": no player" );
		return;
	}
	fd = GetFunction( "maps/mp/zombies/_zm_audio", "create_and_play_dialog" );
	if ( isdefined( fd ) )
	{
		best [[ fd ]]( "level", key );
		println( "PERKVO >> " + key + " reveal line played (dist " + int( bestd ) + ")" );
	}
	else
	{
		println( "PERKVO >> create_and_play_dialog pointer UNDEFINED" );
	}
}
