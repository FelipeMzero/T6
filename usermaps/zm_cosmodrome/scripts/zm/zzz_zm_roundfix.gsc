main() {}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_prototype" && m != "zm_asylum"
	     && m != "zm_sumpf" && m != "zm_factory" && m != "zm_coast"
	     && m != "zm_moon" && m != "zm_temple" && m != "zm_pentagon"
	     && m != "zm_cosmodrome" )
	{
		return;
	}
	level thread roundfix();
}

roundfix()
{
	for ( i = 0; i < 2400; i++ )
	{
		if ( isdefined( level._round_start_func ) )
		{
			level._round_start_func = ::roundfix_noop;
			println( "ROUNDFIX >> map-side round driver no-opped (gametype driver remains)" );
			return;
		}
		wait 0.05;
	}
	println( "ROUNDFIX >> field never appeared (retail-shaped map, nothing to do)" );
}

roundfix_noop()
{
}
