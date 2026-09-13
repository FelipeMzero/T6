main()
{
}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_asylum" && m != "zm_pentagon" )
	{
		return;
	}
	level thread howlparity_apply();
	level thread howlfreeze_install();
}

howlfreeze_install()
{
	f = getfunction( "maps/mp/zombies/_zm_weap_freezegun", "enemy_percent_damaged_by_freezegun" );
	if ( !isdefined( f ) )
	{
		println( "HOWLFREEZE >> percent getter NOT FOUND - inert" );
		return;
	}
	replaceFunc( f, ::howlfreeze_percent_x3, -1 );
	println( "HOWLFREEZE >> freeze tiers x3 armed (percent getter replaced)" );
}

howlfreeze_percent_x3()
{
	if ( !isdefined( self.freezegun_damage ) || !isdefined( self.maxhealth ) )
	{
		return 0;
	}
	if ( self.maxhealth <= 0 )
	{
		return 0;
	}
	return ( self.freezegun_damage * 3 ) / self.maxhealth;
}

howlparity_apply()
{
	for ( t = 0; t < 600; t++ )
	{
		if ( isdefined( level.zombie_vars ) && isdefined( level.zombie_vars[ "freezegun_outer_damage" ] ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zombie_vars ) || !isdefined( level.zombie_vars[ "freezegun_outer_damage" ] ) )
	{
		println( "HOWLPARITY >> freezegun vars never appeared - inert" );
		return;
	}
	f = getfunction( "maps/mp/zombies/_zm_utility", "set_zombie_var" );
	if ( !isdefined( f ) )
	{
		println( "HOWLPARITY >> set_zombie_var fp missing - inert" );
		return;
	}
	was = level.zombie_vars[ "freezegun_outer_damage" ];
	[[ f ]]( "freezegun_outer_damage", 500 );
	println( "HOWLPARITY >> freezegun_outer_damage " + was + " -> " + level.zombie_vars[ "freezegun_outer_damage" ] + " (BO1 parity)" );
}
