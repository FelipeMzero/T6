main() {}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
		return;

	level thread moonsplash_watch();
}

moonsplash_watch()
{
	for ( i = 0; i < 2400; i++ )
	{
		if ( isdefined( level.round_think_func ) )
		{
			level.moonsplash_orig = level.round_think_func;
			level.round_think_func = ::moonsplash_round_think;
			println( "MOONSPLASH >> moon round driver wrapped at " + ( i * 0.05 ) + "s - round 1 now waits for the blackscreen" );
			return;
		}

		wait 0.05;
	}

	println( "MOONSPLASH >> round_think_func never appeared - nothing to wrap" );
}

moonsplash_round_think()
{
	t = 0;

	while ( t < 30 )
	{
		if ( isdefined( level.flag ) && isdefined( level.flag[ "initial_blackscreen_passed" ] )
		     && level.flag[ "initial_blackscreen_passed" ] )
			break;

		wait 0.05;
		t += 0.05;
	}

	println( "MOONSPLASH >> blackscreen passed at " + t + "s - releasing moon's round driver" );

	if ( isdefined( level.moonsplash_orig ) )
		[[ level.moonsplash_orig ]]();
	else
		println( "MOONSPLASH >> original driver missing - round loop NOT started" );
}
