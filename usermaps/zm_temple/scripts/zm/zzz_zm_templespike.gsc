main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_temple" )
	{
		return;
	}
	level thread templespike_players();
}

templespike_players()
{
	fire = getfunction( "maps/mp/zombies/_zm_weap_spikemore", "_spikemore_smallspearactivate" );
	if ( !isdefined( fire ) )
	{
		println( "TEMPLESPIKE >> _spikemore_smallspearactivate not found - inert" );
		return;
	}
	level.templespike_fire = fire;
	println( "TEMPLESPIKE >> armed (poll 96 u around each planted spikemore)" );
	for ( ;; )
	{
		players = getentarray( "player", "classname" );
		for ( i = 0; i < players.size; i++ )
		{
			if ( !isdefined( players[i].templespike_watched ) )
			{
				players[i].templespike_watched = 1;
				players[i] thread templespike_watch();
			}
		}
		wait 1;
	}
}

templespike_watch()
{
	self endon( "disconnect" );
	for ( ;; )
	{
		self waittill( "grenade_fire", mine, weapname );
		if ( isdefined( mine ) && weapname == "spikemore_zm" )
		{
			mine thread templespike_mine( self );
		}
	}
}

templespike_mine( owner )
{
	self endon( "death" );
	wait 1.5;
	if ( !isdefined( self ) )
	{
		return;
	}
	println( "TEMPLESPIKE >> planted at " + self.origin );
	for ( ;; )
	{
		wait 0.1;
		if ( !isdefined( self ) )
		{
			return;
		}
		actors = getentarray( "actor", "classname" );
		for ( i = 0; i < actors.size; i++ )
		{
			a = actors[i];
			if ( !isdefined( a ) || !isalive( a ) )
			{
				continue;
			}
			if ( distance( a.origin, self.origin ) < 96 )
			{
				println( "TEMPLESPIKE >> firing at " + self.origin );
				self.owner = owner;
				self [[ level.templespike_fire ]]();
				return;
			}
		}
	}
}
