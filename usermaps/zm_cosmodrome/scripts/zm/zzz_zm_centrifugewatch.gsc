main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_cosmodrome" )
	{
		return;
	}
	level thread centrifugewatch();
}

centrifugewatch()
{
	fuge = undefined;
	trig = undefined;
	for ( t = 0; t < 1200; t++ )
	{
		fuge = getent( "rotating_trap_group1", "targetname" );
		trig = getent( "trigger_centrifuge_damage", "targetname" );
		if ( isdefined( fuge ) && isdefined( trig ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( fuge ) || !isdefined( trig ) )
	{
		println( "CENTRIFUGEWATCH >> centrifuge entities not found - inert" );
		return;
	}
	println( "CENTRIFUGEWATCH >> armed on the centrifuge at " + fuge.origin );
	last = fuge.angles;
	still = 0;
	spinning = false;
	spins = 0;
	for ( ;; )
	{
		wait 0.25;
		a = fuge.angles;
		if ( a != last )
		{
			still = 0;
			if ( !spinning )
			{
				spinning = true;
				spins++;
				println( "CENTRIFUGEWATCH >> spin " + spins + " started" );
			}
		}
		else
		{
			still += 0.25;
		}
		last = a;
		if ( spinning && still >= 1.0 )
		{
			spinning = false;
			println( "CENTRIFUGEWATCH >> spin " + spins + " still for 1 s - delivering rotatedone + trap_done" );
			fuge notify( "rotatedone" );
			wait 0.05;
			trig notify( "trap_done" );
		}
	}
}
