main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_factory" )
	{
		return;
	}
	level thread fpwr_watch();
}

fpwr_watch()
{
	println( "FPWR >> armed, watching ZPO" );
	for ( ;; )
	{
		level waittill( "ZPO" );
		if ( getdvar( "fpwr" ) == "0" )
		{
			println( "FPWR >> ZPO caught - raises disabled by dvar" );
		}
		else
		{
			level notify( "power_controlled_light" );
			level notify( "pl1" );
			println( "FPWR >> ZPO caught - power_controlled_light + pl1 raised" );
		}
	}
}
