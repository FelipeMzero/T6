main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_factory" )
	{
		return;
	}
	level._factoryfog_hold = 0;
	level thread factoryfog_arm();
	level thread factoryfog_start_watch();
	level thread factoryfog_stop_watch();
}

factoryfog_arm()
{
	wait 2;
	setworldfogactivebank( 0, 1 );
	println( "FACTORYFOG >> armed - world fog bank 1" );
}

factoryfog_start_watch()
{
	for ( ;; )
	{
		level waittill( "dog_start" );
		level._factoryfog_hold = 1;
		println( "FACTORYFOG >> dog_start - holding world fog bank 8" );
		level thread factoryfog_hold();
	}
}

factoryfog_hold()
{
	for ( ;; )
	{
		hold = 0;
		if ( isdefined( level._factoryfog_hold ) )
		{
			hold = level._factoryfog_hold;
		}
		if ( hold != 1 )
		{
			return;
		}
		setworldfogactivebank( 0, 8 );
		wait 0.5;
	}
}

factoryfog_stop_watch()
{
	for ( ;; )
	{
		level waittill( "dog_stop" );
		level._factoryfog_hold = 0;
		wait 0.05;
		setworldfogactivebank( 0, 1 );
		println( "FACTORYFOG >> dog_stop - world fog bank 1 restored" );
	}
}
