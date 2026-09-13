main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level thread sfbuoy_apply();
}

sfbuoy_apply()
{
	was = getdvar( "phys_buoyancy" );
	setdvar( "phys_buoyancy", "1" );
	setdvar( "sv_maxPhysExplosionSpheres", "15" );
	println( "BUOY >> phys_buoyancy [" + was + "] -> [" + getdvar( "phys_buoyancy" ) + "]  sv_maxPhysExplosionSpheres [" + getdvar( "sv_maxPhysExplosionSpheres" ) + "]" );
}
