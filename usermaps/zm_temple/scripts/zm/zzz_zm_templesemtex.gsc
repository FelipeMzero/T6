main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_temple" )
	{
		return;
	}
	inc = getfunction( "maps/mp/zombies/_zm_utility", "include_weapon" );
	if ( isdefined( inc ) )
	{
		[[ inc ]]( "sticky_grenade_zm", false );
		println( "TEMPLESEMTEX >> include_weapon(sticky_grenade_zm, false) called" );
	}
	else
	{
		println( "TEMPLESEMTEX >> getfunction FAILED for _zm_utility::include_weapon" );
	}
	add = getfunction( "maps/mp/zombies/_zm_weapons", "add_zombie_weapon" );
	if ( isdefined( add ) )
	{
		[[ add ]]( "sticky_grenade_zm", undefined, &"ZOMBIE_WEAPON_STICKY_GRENADE", 250, "grenade", "", 250 );
		println( "TEMPLESEMTEX >> add_zombie_weapon(sticky_grenade_zm) 250" );
	}
	else
	{
		println( "TEMPLESEMTEX >> getfunction FAILED for _zm_weapons::add_zombie_weapon" );
	}
	level thread templesemtex_apply();
}

templesemtex_apply()
{
	for ( t = 0; t < 2400; t++ )
	{
		if ( isdefined( level.zombie_lethal_grenade_list ) && isdefined( level._spawned_wallbuys ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zombie_lethal_grenade_list ) || !isdefined( level._spawned_wallbuys ) )
	{
		println( "TEMPLESEMTEX >> lethal list / wallbuys never appeared - inert" );
		return;
	}
	reg = getfunction( "maps/mp/zombies/_zm_utility", "register_lethal_grenade_for_level" );
	if ( isdefined( reg ) )
	{
		[[ reg ]]( "sticky_grenade_zm" );
	}
	else
	{
		level.zombie_lethal_grenade_list[ "sticky_grenade_zm" ] = "sticky_grenade_zm";
	}
	println( "TEMPLESEMTEX >> sticky_grenade_zm registered as a level lethal (start grenade stays " + level.zombie_lethal_grenade_player_init + ")" );
	n = 0;
	for ( i = 0; i < level._spawned_wallbuys.size; i++ )
	{
		w = level._spawned_wallbuys[ i ];
		if ( isdefined( w.zombie_weapon_upgrade ) && w.zombie_weapon_upgrade == "sticky_grenade_zm" )
		{
			n++;
		}
	}
	println( "TEMPLESEMTEX >> sticky wall buys in the spawned list: " + n );
	rw = getfunction( "maps/mp/zombies/_zm_weapons", "reset_wallbuys" );
	if ( isdefined( rw ) )
	{
		[[ rw ]]();
		println( "TEMPLESEMTEX >> reset_wallbuys() re-derived every wall-buy hint/cost" );
	}
	else
	{
		println( "TEMPLESEMTEX >> getfunction FAILED for _zm_weapons::reset_wallbuys - hint may read the missing-name fallback" );
	}
	println( "TEMPLESEMTEX >> armed after " + ( t * 0.05 ) + "s" );
}
