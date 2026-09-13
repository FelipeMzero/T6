main()
{
}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_prototype" && m != "zm_asylum" && m != "zm_coast" && m != "zm_sumpf" && m != "zm_factory"
	     && m != "zm_moon" && m != "zm_cosmodrome" && m != "zm_pentagon" && m != "zm_temple" )
	{
		return;
	}
	level thread h2_preserve_substates();
}

h2_preserve_substates()
{
	fp = GetFunction( "maps/mp/zombies/_zm_utility", "get_round_enemy_array" );
	if ( !isdefined( fp ) )
	{
		println( "H2PRESERVE >> get_round_enemy_array NOT FOUND - shim inert, fix not applied" );
		return;
	}
	println( "H2PRESERVE >> armed" );

	flagged = 0;
	ticks = 0;
	for ( ;; )
	{
		zombies = [[ fp ]]();
		if ( isdefined( zombies ) )
		{
			for ( i = 0; i < zombies.size; i++ )
			{
				z = zombies[ i ];
				if ( isdefined( z ) && !isdefined( z.preserve_asd_substates ) )
				{
					z.preserve_asd_substates = 1;
					flagged++;
				}
			}
		}
		ticks++;
		if ( ticks == 600 )
		{
			println( "H2PRESERVE >> flagged " + flagged + " zombies so far" );
			ticks = 0;
		}
		wait 0.05;
	}
}
