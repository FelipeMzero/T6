main() {}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_prototype" && m != "zm_asylum" && m != "zm_sumpf" && m != "zm_factory" && m != "zm_theater"
	     && m != "zm_cosmodrome" && m != "zm_pentagon" && m != "zm_temple" && m != "zm_moon" )
		return;

	level.initial_round_wait_func = ::proto_initial_round_wait;
	println( "PROTOROUND >> initial_round_wait_func installed" );
}

proto_initial_round_wait()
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

	println( "PROTOROUND >> blackscreen passed at " + t + "s - releasing round 1" );
}
