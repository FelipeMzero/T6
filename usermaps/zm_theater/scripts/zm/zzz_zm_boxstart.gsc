main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	level.random_pandora_box_start = 1;
	level thread boxstart_reroll();
}

boxstart_reroll()
{
	for ( t = 0; t < 600; t++ )
	{
		if ( isdefined( level.chests ) && isdefined( level.chest_index ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.chests ) )
	{
		println( "BOXSTART >> level.chests never appeared - inert" );
		return;
	}
	n = 0;
	for ( i = 0; i < level.chests.size; i++ )
	{
		if ( distance( level.chests[ i ].origin, ( 927, -618, 334 ) ) < 64 )
		{
			level.chests[ i ].start_exclude = 1;
			n++;
		}
	}
	f = getfunction( "maps/mp/zombies/_zm_magicbox", "init_starting_chest_location" );
	if ( !isdefined( f ) )
	{
		println( "BOXSTART >> no init_starting_chest_location fp - inert" );
		return;
	}
	[[ f ]]( "start_chest" );
	c = level.chests[ level.chest_index ];
	tag = "?";
	if ( isdefined( c.script_noteworthy ) )
	{
		tag = c.script_noteworthy;
	}
	println( "BOXSTART >> excluded " + n + ", re-rolled: '" + tag + "' at " + c.origin[ 0 ] + " " + c.origin[ 1 ] + " " + c.origin[ 2 ] );
}
