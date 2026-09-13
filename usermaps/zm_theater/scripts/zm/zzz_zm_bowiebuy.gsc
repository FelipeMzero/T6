main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	setdvar( "bowiebuy_cue", "" );
	setdvar( "bowiebuy_vo", "" );
	level thread bowiebuy_watch();
}

bowiebuy_watch()
{
	if ( soundexists( "zmb_bowie_flourish_start" ) )
	{
		println( "BOWIEBUY >> zmb_bowie_flourish_start EXISTS (good)" );
	}
	else
	{
		println( "BOWIEBUY >> zmb_bowie_flourish_start MISSING - the graft did not land" );
		return;
	}
	println( "BOWIEBUY >> armed" );
	for ( ;; )
	{
		players = getentarray( "player", "classname" );
		for ( i = 0; i < players.size; i++ )
		{
			if ( !isdefined( players[ i ] ) )
			{
				continue;
			}
			if ( isdefined( players[ i ]._bowiebuy_seen ) )
			{
				continue;
			}
			if ( players[ i ] hasweapon( "bowie_knife_zm" ) )
			{
				players[ i ]._bowiebuy_seen = 1;
				println( "BOWIEBUY >> fired for player " + i );
				if ( !isdefined( level._bowiebuy_fired ) )
				{
					level._bowiebuy_fired = 1;
					cue = getdvar( "bowiebuy_cue" );
					if ( cue != "" )
					{
						players[ i ] playsound( cue );
					}
				}
				if ( getdvar( "bowiebuy_vo" ) != "0" )
				{
					players[ i ] thread [[ getfunction( "maps/mp/zombies/_zm_audio", "create_and_play_dialog" ) ]]( "weapon_pickup", "bowie" );
				}
			}
		}
		wait 0.25;
	}
}
