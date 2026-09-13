main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_prototype" )
	{
		return;
	}
	level thread door_creak_fix();
}

door_creak_fix()
{
	if ( soundexists( "zmb_door_slide_open" ) )
	{
		println( "DOORCREAK >> zmb_door_slide_open EXISTS - DIAGNOSIS WRONG, STOP" );
	}
	else
	{
		println( "DOORCREAK >> zmb_door_slide_open MISSING (as predicted)" );
	}
	if ( soundexists( "zmb_small_wood_door" ) )
	{
		println( "DOORCREAK >> zmb_small_wood_door EXISTS (donor good)" );
	}
	else
	{
		println( "DOORCREAK >> zmb_small_wood_door MISSING (pick another donor)" );
	}
	if ( soundexists( "zmb_small_wood_door_close" ) )
	{
		println( "DOORCREAK >> zmb_small_wood_door_close EXISTS (close half good)" );
	}
	else
	{
		println( "DOORCREAK >> zmb_small_wood_door_close MISSING (open half still fine)" );
	}

	trigs = getentarray( "zombie_door", "targetname" );
	for ( i = 0; i < 120; i++ )
	{
		if ( trigs.size > 0 )
		{
			break;
		}
		wait 0.25;
		trigs = getentarray( "zombie_door", "targetname" );
	}
	if ( trigs.size == 0 )
	{
		println( "DOORCREAK >> no zombie_door triggers found - map variant without one?" );
	}
	else
	{
		println( "DOORCREAK >> " + trigs.size + " zombie_door trigger(s) found (expect 1)" );
	}

	bodies = 0;
	for ( i = 0; i < trigs.size; i++ )
	{
		if ( !isdefined( trigs[ i ].target ) )
		{
			continue;
		}
		doors = getentarray( trigs[ i ].target, "targetname" );
		for ( j = 0; j < doors.size; j++ )
		{
			doors[ j ].script_sound = "zmb_small_wood_door";
			bodies++;
		}
	}
	println( "DOORCREAK >> script_sound set on " + bodies + " door body/bodies (expect 1)" );

	for ( i = 0; i < 60; i++ )
	{
		if ( !isdefined( level.zombie_sounds ) )
		{
			level.zombie_sounds = [];
		}
		level.zombie_sounds[ "door_slide_open" ] = "zmb_small_wood_door";
		level.zombie_sounds[ "door_rotate_open" ] = "zmb_small_wood_door";
		wait 0.5;
	}
	println( "DOORCREAK >> zombie_sounds locked: door_slide_open=" + level.zombie_sounds[ "door_slide_open" ] );
}
