main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_temple" )
	{
		return;
	}
	level thread templefall_install();
}

templefall_install()
{
	reg = getfunction( "maps/mp/zombies/_zm", "register_player_damage_callback" );
	if ( !isdefined( reg ) )
	{
		println( "TEMPLEFALL >> register_player_damage_callback not found - inert" );
		return;
	}
	[[ reg ]]( ::templefall_damage );
	println( "TEMPLEFALL >> armed (fall damage on the slide and 1 s after it returns 0)" );
	for ( ;; )
	{
		players = getentarray( "player", "classname" );
		for ( i = 0; i < players.size; i++ )
		{
			if ( !isdefined( players[i].templefall_watched ) )
			{
				players[i].templefall_watched = 1;
				players[i] thread templefall_grace();
			}
		}
		wait 1;
	}
}

templefall_grace()
{
	self endon( "disconnect" );
	self.templefall_ticks = 0;
	for ( ;; )
	{
		wait 0.05;
		if ( isdefined( self.on_slide ) && self.on_slide )
		{
			self.templefall_ticks = 20;
		}
		else if ( self.templefall_ticks > 0 )
		{
			self.templefall_ticks = self.templefall_ticks - 1;
		}
	}
}

templefall_damage( einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, psoffsettime, boneindex, modelindex )
{
	if ( smeansofdeath == "MOD_FALLING" && isdefined( self.templefall_ticks ) && self.templefall_ticks > 0 )
	{
		println( "TEMPLEFALL >> slide fall damage " + idamage + " blocked" );
		return 0;
	}
	return idamage;
}
