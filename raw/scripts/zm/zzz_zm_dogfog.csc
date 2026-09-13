main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	level._dogfog_hold = 0;
	level thread dogfog_start_watch();
	level thread dogfog_stop_watch();
}

dogfog_start_watch()
{
	for ( ;; )
	{
		level waittill( "dog_start" );
		level._dogfog_hold = 1;
		println( "DOGFOG >> dog_start - holding world fog bank 8" );
		level thread dogfog_hold();
	}
}

dogfog_hold()
{
	for ( ;; )
	{
		hold = 0;
		if ( isdefined( level._dogfog_hold ) )
		{
			hold = level._dogfog_hold;
		}
		if ( hold != 1 )
		{
			return;
		}
		setworldfogactivebank( 0, 8 );
		wait 0.5;
	}
}

dogfog_stop_watch()
{
	for ( ;; )
	{
		level waittill( "dog_stop" );
		level._dogfog_hold = 0;
		wait 0.05;
		setworldfogactivebank( 0, 1 );
		println( "DOGFOG >> dog_stop - world fog bank 1 restored" );
	}
}
