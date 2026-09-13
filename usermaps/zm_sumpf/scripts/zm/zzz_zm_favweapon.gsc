main()
{
}

init()
{
	mapname = getdvar( "mapname" );
	if ( mapname != "zm_sumpf" && mapname != "zm_factory" )
	{
		return;
	}
	level thread favwpn_watch();
}

favwpn_watch()
{
	wait 5;
	for ( i = 0; i < 4; i++ )
	{
		if ( soundexists( "vox_plr_" + i + "_wpck_favorite_0" ) )
		{
			println( "FAVWPN >> vox_plr_" + i + "_wpck_favorite_0 EXISTS" );
		}
		else
		{
			println( "FAVWPN >> vox_plr_" + i + "_wpck_favorite_0 MISSING" );
		}
	}
	for ( ;; )
	{
		players = getentarray( "player", "classname" );
		for ( i = 0; i < players.size; i++ )
		{
			p = players[ i ];
			if ( !isdefined( p ) || isdefined( p.favwpn_done ) || !isdefined( p.characterindex ) )
			{
				continue;
			}
			ci = p.characterindex;
			p.favorite_wall_weapons_list = [];
			if ( ci == 1 )
			{
				p.favorite_wall_weapons_list[ 0 ] = "fnfal_zm";
				p.favorite_wall_weapons_list[ 1 ] = "sa58_zm";
			}
			else if ( ci == 3 )
			{
				p.favorite_wall_weapons_list[ 0 ] = "mp40_zm";
			}
			p.favwpn_done = 1;
			println( "FAVWPN >> plr characterindex " + ci + " <- " + p.favorite_wall_weapons_list.size + " favourite(s)" );
		}
		wait 1;
	}
}
