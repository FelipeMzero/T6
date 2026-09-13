main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level._moonsky_left_nml = 0;
	level thread moonsky_watch_mms();
	level thread moonsky_arm();
}

moonsky_watch_mms()
{
	level waittill( "MMS" );
	level._moonsky_left_nml = 1;
}

moonsky_arm()
{
	for ( i = 0; i < 6; i++ )
	{
		wait 2;
		left = 0;
		if ( isdefined( level._moonsky_left_nml ) )
		{
			left = level._moonsky_left_nml;
		}
		if ( left == 1 )
		{
			return;
		}
		level notify( "NMS", 0 );
	}
	println( "MOONSKY >> armed - NMS raised x6 (map csc sets r_skyTransition 1)" );
}
