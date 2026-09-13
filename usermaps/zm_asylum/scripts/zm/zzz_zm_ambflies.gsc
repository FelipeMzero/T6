main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_asylum" )
	{
		return;
	}
	level thread ambflies_arm();
}

ambflies_arm()
{
	level thread ambflies_emit( "amb_flies", ( -574, -843, 232 ), 0.0, 9 );
	level thread ambflies_emit( "amb_flies", ( -522, -759, 232 ), 0.7, 10 );
	level thread ambflies_emit( "amb_flies", ( -461, -839, 232 ), 1.4, 11 );
	level thread ambflies_emit( "amb_flies", ( -335, -832, 232 ), 2.1, 12 );
	level thread ambflies_emit( "amb_flies", ( -315, -725, 232 ), 2.8, 9 );
	level thread ambflies_emit( "amb_flies", ( -270, -854, 232 ), 3.5, 10 );
	level thread ambflies_emit( "amb_flies", ( -209, -849, 232 ), 4.2, 11 );
	level thread ambflies_emit( "amb_flies", ( -206, -786, 232 ), 4.9, 12 );
	level thread ambflies_emit( "amb_flies", ( -203, -789, 232 ), 5.6, 9 );
	level thread ambflies_emit( "amb_flies", ( -198, -724, 232 ), 6.3, 10 );
	level thread ambflies_emit( "amb_flies", ( -174, -713, 232 ), 7.0, 11 );
	level thread ambflies_emit( "amb_flies", ( -149, -743, 232 ), 7.7, 12 );
	level thread ambflies_emit( "amb_flies", ( -125, -812, 232 ), 8.4, 9 );
	level thread ambflies_emit( "amb_flies", ( -89, -735, 232 ), 9.1, 10 );
	level thread ambflies_emit( "amb_flies", ( -29, -713, 232 ), 9.8, 11 );
	level thread ambflies_emit( "amb_flies", ( -8, -812, 232 ), 10.5, 12 );
	level thread ambflies_emit( "amb_water_drips", ( -100, -898, 267 ), 3.0, 13 );
	level thread ambflies_emit( "amb_water_drips", ( 3, -897, 267 ), 8.0, 15 );
	level thread ambflies_emit( "amb_water_drips_rand", ( -820, 280, 246 ), 2.0, 17 );
	level thread ambflies_emit( "amb_water_drips_rand", ( -708, 280, 246 ), 6.0, 19 );
	level thread ambflies_emit( "amb_water_drips_rand", ( 580, 504, 94 ), 10.0, 21 );
	level thread ambflies_emit( "amb_water_drips_rand", ( 628, 504, 94 ), 14.0, 17 );
	level thread ambflies_emit( "amb_water_drips_rand", ( 676, 504, 94 ), 18.0, 19 );
	println( "AMBFLIES >> armed (16 flies + 2 drips + 5 drips_rand)" );
}

ambflies_emit( alias, org, stagger, period )
{
	wait 1 + stagger;
	while ( 1 )
	{
		playsoundatposition( alias, org );
		wait period;
	}
}
