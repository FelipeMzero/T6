main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_temple" )
	{
		return;
	}
	level thread tspec_watch();
}

tspec_watch()
{
	println( "TSPEC >> armed (kill-switch templeburn 0, arms templeburn_arms 0)" );
	last_n = -1;
	last_s = -1;
	for ( ;; )
	{
		if ( getdvar( "templeburn" ) == "0" )
		{
			wait 2;
			continue;
		}
		nap = getentarray( "actor_zm_temple_napalm", "classname" );
		son = getentarray( "actor_zm_temple_sonic", "classname" );
		if ( nap.size != last_n || son.size != last_s )
		{
			last_n = nap.size;
			last_s = son.size;
			dead_n = getentarray( "actor_zombie_napalm", "classname" );
			dead_s = getentarray( "actor_zombie_sonic", "classname" );
			println( "TSPEC >> census temple-name " + last_n + "/" + last_s + " leak-name " + dead_n.size + "/" + dead_s.size );
		}
		for ( i = 0; i < nap.size; i++ )
		{
			e = nap[ i ];
			if ( !isdefined( e ) || isdefined( e.tspec_lit ) )
			{
				continue;
			}
			if ( !isdefined( e.animname ) || e.animname != "napalm_zombie" )
			{
				continue;
			}
			e.tspec_lit = 1;
			e thread tspec_napalm();
		}
		for ( i = 0; i < son.size; i++ )
		{
			e = son[ i ];
			if ( !isdefined( e ) || isdefined( e.tspec_lit ) )
			{
				continue;
			}
			if ( !isdefined( e.animname ) || e.animname != "sonic_zombie" )
			{
				continue;
			}
			e.tspec_lit = 1;
			e thread tspec_sonic();
		}
		wait 0.25;
	}
}

tspec_napalm()
{
	if ( isdefined( level._effect ) && isdefined( level._effect[ "napalm_spawn" ] ) )
	{
		playfx( level._effect[ "napalm_spawn" ], self.origin );
	}
	self playsound( "evt_napalm_zombie_spawn" );
	tspec_callout( "napalm_spawn" );

	if ( isdefined( level._effect ) )
	{
		if ( isdefined( level._effect[ "napalm_fire_torso" ] ) )
		{
			playfxontag( level._effect[ "napalm_fire_torso" ], self, "J_SpineLower" );
		}
		if ( isdefined( level._effect[ "napalm_distortion" ] ) )
		{
			playfxontag( level._effect[ "napalm_distortion" ], self, "tag_origin" );
		}
		if ( getdvar( "templeburn_arms" ) != "0" && isdefined( level._effect[ "napalm_fire_forearm" ] ) )
		{
			self thread tspec_limb( "J_Wrist_RI" );
			self thread tspec_limb( "J_Wrist_LE" );
			self thread tspec_limb( "J_Head" );
		}
	}
	self playsound( "evt_napalm_zombie_loop" );
	println( "TSPEC >> napalm lit" );
}

tspec_limb( tag )
{
	if ( !isdefined( self ) )
	{
		return;
	}
	playfxontag( level._effect[ "napalm_fire_forearm" ], self, tag );
}

tspec_sonic()
{
	self playsound( "evt_sonic_spawn" );
	tspec_callout( "sonic_spawn" );
	wait 0.3;
	if ( !isdefined( self ) || !isalive( self ) )
	{
		return;
	}
	self playsound( "zmb_vocals_sonic_scream" );
	if ( isdefined( level._effect ) && isdefined( level._effect[ "sonic_spawn" ] ) )
	{
		playfx( level._effect[ "sonic_spawn" ], self.origin );
	}
	self playsound( "evt_sonic_ambient_loop" );
	println( "TSPEC >> sonic lit" );
}

tspec_callout( key )
{
	fd = GetFunction( "maps/mp/zombies/_zm_audio", "create_and_play_dialog" );
	if ( !isdefined( fd ) )
	{
		println( "TSPEC >> create_and_play_dialog pointer UNDEFINED - callout inert" );
		return;
	}
	players = getplayers();
	if ( players.size < 1 )
	{
		return;
	}
	p = players[ randomint( players.size ) ];
	if ( !isdefined( p ) )
	{
		return;
	}
	p thread [[ fd ]]( "general", key );
}
