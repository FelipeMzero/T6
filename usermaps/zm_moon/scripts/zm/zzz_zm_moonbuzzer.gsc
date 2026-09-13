main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread moonbuzzer_watch();
}

moonbuzzer_ent( field, tname )
{
	if ( isdefined( field ) )
	{
		return field;
	}
	return getent( tname, "targetname" );
}

moonbuzzer_watch()
{
	wait 0.05;

	a51_1 = undefined;
	a51_2 = undefined;
	a51_last1 = undefined;
	a51_last2 = undefined;
	a51_cool = 0;
	audible = 0;
	armticks = 0;

	println( "MOONBUZZER >> armed v8" );

	for ( ;; )
	{
		if ( !isdefined( a51_1 ) )
		{
			a51_1 = moonbuzzer_ent( level.teleporter_exit_nml_gate_ent, "bunker_gate" );
		}
		if ( !isdefined( a51_2 ) )
		{
			a51_2 = moonbuzzer_ent( level.teleporter_exit_nml_gate2_ent, "bunker_gate_2" );
		}

		if ( !audible )
		{
			armticks++;
			if ( isdefined( level.flag ) && isdefined( level.flag[ "initial_blackscreen_passed" ] ) && level.flag[ "initial_blackscreen_passed" ] )
			{
				audible = 1;
				println( "MOONBUZZER >> audible (blackscreen passed)" );
			}
			else if ( armticks >= 600 )
			{
				audible = 1;
				println( "MOONBUZZER >> audible (arm timeout)" );
			}
		}

		a51_moved = 0;
		a51_dz = 0;
		if ( isdefined( a51_1 ) )
		{
			org = a51_1.origin;
			if ( isdefined( a51_last1 ) && org != a51_last1 )
			{
				a51_moved = 1;
				a51_dz = org[ 2 ] - a51_last1[ 2 ];
			}
			a51_last1 = org;
		}
		if ( isdefined( a51_2 ) )
		{
			org = a51_2.origin;
			if ( isdefined( a51_last2 ) && org != a51_last2 )
			{
				if ( !a51_moved )
				{
					a51_dz = org[ 2 ] - a51_last2[ 2 ];
				}
				a51_moved = 1;
			}
			a51_last2 = org;
		}

		if ( audible && a51_moved && a51_cool <= 0 )
		{
			if ( a51_dz > 0 )
			{
				players = getplayers();
				if ( players.size > 0 )
				{
					for ( i = 0; i < players.size; i++ )
					{
						if ( isdefined( players[ i ] ) )
						{
							players[ i ] playsound( "amb_teleporter_gate_buzzer" );
						}
					}
					println( "MOONBUZZER >> buzz v8 a51 rise on " + players.size + " players" );
					a51_cool = 160;
				}
			}
			else
			{
				println( "MOONBUZZER >> fall suppressed (dz=" + a51_dz + ")" );
				a51_cool = 160;
			}
		}

		if ( a51_cool > 0 )
		{
			a51_cool--;
		}

		wait 0.05;
	}
}
