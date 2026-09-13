main()
{
}

init()
{
	level thread exertvoice_wire();
	level thread exertvoice_five_killmap();
	level thread exertvoice_killvox_remap();
}

exertvoice_wire()
{
	m = getdvar( "mapname" );
	if ( m != "zm_theater" && m != "zm_prototype" && m != "zm_asylum" && m != "zm_factory" && m != "zm_sumpf" && m != "zm_temple" && m != "zm_cosmodrome" && m != "zm_moon" )
	{
		return;
	}
	level thread exertvoice_census( m );
	for ( ;; )
	{
		players = getplayers();
		for ( i = 0; i < players.size; i++ )
		{
			p = players[i];
			if ( !isdefined( p.zzz_exert_wired ) && isdefined( p.characterindex ) && p.characterindex <= 3 )
			{
				p.zzz_exert_wired = 1;
				p maps\mp\zombies\_zm_audio::setexertvoice( p.characterindex + 1 );
				p.player_exert_id = undefined;
				println( "EXERTVOICE >> wired charindex " + p.characterindex + " -> table " + ( p.characterindex + 1 ) + " (server id cleared)" );
			}
		}
		wait 1;
	}
}

exertvoice_five_killmap()
{
	if ( getdvar( "mapname" ) != "zm_pentagon" )
	{
		return;
	}
	while ( !isdefined( level.vox ) || !isdefined( level.vox.speaker ) || !isdefined( level.vox.speaker[ "player" ] ) )
	{
		wait 0.05;
	}
	level.vox.speaker[ "player" ].alias[ "kill" ][ "melee" ] = "kill_close";
	println( "EXERTVOICE >> five killmap melee -> kill_close" );
}

exertvoice_census( m )
{
	for ( i = 0; i < 4; i++ )
	{
		n = 0;
		while ( n < 8 && soundexists( "vox_plr_" + i + "_exert_knife_swipe_" + n ) )
		{
			n++;
		}
		println( "EXERTVOICE >> " + m + " plr" + i + " knife_swipe variants = " + n );
	}
	println( "EXERTVOICE >> grunt plr0 = " + soundexists( "vox_plr_0_exert_grunt_0" ) + " pain_low plr3 = " + soundexists( "vox_plr_3_exert_pain_low_0" ) );
}

exertvoice_killvox_remap()
{
	m = getdvar( "mapname" );
	if ( m != "zm_prototype" && m != "zm_theater" && m != "zm_asylum" && m != "zm_sumpf" && m != "zm_factory" && m != "zm_temple" && m != "zm_cosmodrome" && m != "zm_pentagon" && m != "zm_moon" )
	{
		return;
	}
	if ( getdvarint( "killvox" ) == 0 && getdvar( "killvox" ) != "" )
	{
		return;
	}
	while ( !isdefined( level.vox ) || !isdefined( level.vox.speaker ) || !isdefined( level.vox.speaker[ "player" ] ) )
	{
		wait 0.05;
	}
	level.vox.speaker[ "player" ].alias[ "kill" ][ "crawler" ] = "kill_crawler";
	println( "KILLVOX >> " + m + " crawler -> kill_crawler" );
	if ( m == "zm_temple" )
	{
		level.vox.speaker[ "player" ].alias[ "kill" ][ "explosive" ] = "kill_explosive";
		println( "KILLVOX >> " + m + " explosive -> kill_explosive" );
		level.vox.speaker[ "player" ].alias[ "kill" ][ "raygun" ] = "kill_raygun";
		println( "KILLVOX >> " + m + " raygun -> kill_raygun" );
		level.vox.speaker[ "player" ].alias[ "kill" ][ "flame" ] = "napalm_kill";
		println( "KILLVOX >> " + m + " flame -> napalm_kill" );
	}
	if ( m == "zm_moon" )
	{
		level.vox.speaker[ "player" ].alias[ "kill" ][ "explosive" ] = "kill_explosive";
		println( "KILLVOX >> " + m + " explosive -> kill_explosive" );
		level.vox.speaker[ "player" ].alias[ "kill" ][ "raygun" ] = "kill_raygun";
		println( "KILLVOX >> " + m + " raygun -> kill_raygun" );
	}
}
