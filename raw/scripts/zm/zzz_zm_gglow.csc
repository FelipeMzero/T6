main()
{
}

init()
{
	mapname = getdvar( "mapname" );
	if ( mapname != "zm_theater" && mapname != "zm_prototype" )
	{
		return;
	}
	fx = loadfx( "maps/zombie/fx_zmb_wall_buy_semtex" );
	if ( !isdefined( fx ) )
	{
		return;
	}
	level._effect[ "frag_grenade_zm_fx" ] = fx;
}
