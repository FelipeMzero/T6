main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level._sumpffog_hold = 0;
	level thread sumpffog_arm();
	level thread sumpffog_start_watch();
	level thread sumpffog_stop_watch();
}

sumpffog_arm()
{
	wait 2;
	setworldfogactivebank( 0, 1 );
	println( "SUMPFFOG >> armed - world fog bank 1" );
}

sumpffog_start_watch()
{
	for ( ;; )
	{
		level waittill( "dog_start" );
		level._sumpffog_hold = 1;
		println( "SUMPFFOG >> dog_start - holding world fog bank 8" );
		level thread sumpffog_hold();
	}
}

sumpffog_hold()
{
	for ( ;; )
	{
		hold = 0;
		if ( isdefined( level._sumpffog_hold ) )
		{
			hold = level._sumpffog_hold;
		}
		if ( hold != 1 )
		{
			return;
		}
		setworldfogactivebank( 0, 8 );
		wait 0.5;
	}
}

sumpffog_stop_watch()
{
	for ( ;; )
	{
		level waittill( "dog_stop" );
		level._sumpffog_hold = 0;
		wait 0.05;
		setworldfogactivebank( 0, 1 );
		println( "SUMPFFOG >> dog_stop - world fog bank 1 restored" );
	}
}
