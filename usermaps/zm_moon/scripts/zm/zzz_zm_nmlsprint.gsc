main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread nml_sprint_keeper();
}

nml_sprint_keeper()
{
	fp = GetFunction( "maps/mp/zombies/_zm_utility", "get_round_enemy_array" );
	if ( !isdefined( fp ) )
	{
		println( "NMLSPRINT >> get_round_enemy_array NOT FOUND - shim inert, fix not applied" );
		return;
	}
	fp_set = GetFunction( "maps/mp/zombies/_zm_utility", "set_zombie_run_cycle" );
	if ( isdefined( fp_set ) )
	{
		println( "NMLSPRINT >> armed (set_zombie_run_cycle pointer live)" );
	}
	else
	{
		println( "NMLSPRINT >> armed (field-write path)" );
	}

	rearmed = 0;
	pulses = 0;
	ticks = 0;
	for ( ;; )
	{
		active = 0;
		if ( isdefined( level.flag ) && isdefined( level.flag[ "start_supersprint" ] ) && level.flag[ "start_supersprint" ] )
		{
			if ( !isdefined( level.on_the_moon ) || !level.on_the_moon )
			{
				active = 1;
			}
		}
		if ( active )
		{
			zombies = [[ fp ]]();
			if ( isdefined( zombies ) )
			{
				for ( i = 0; i < zombies.size; i++ )
				{
					z = zombies[ i ];
					if ( !isdefined( z ) || !isdefined( z.animname ) || z.animname != "zombie" )
					{
						continue;
					}
					if ( !isdefined( z.has_legs ) || !z.has_legs )
					{
						continue;
					}
					if ( isdefined( z.zombie_move_speed ) && z.zombie_move_speed != "super_sprint" )
					{
						if ( isdefined( fp_set ) )
						{
							z [[ fp_set ]]( "super_sprint" );
						}
						else
						{
							z.zombie_move_speed = "super_sprint";
							z.needs_run_update = 1;
							z notify( "needs_run_update" );
						}
						z.zombie_move_speed_original = "super_sprint";
						z.nmls_left = 4;
						z.nmls_hold = 4;
						rearmed++;
						continue;
					}
					if ( !isdefined( z.nmls_left ) || z.nmls_left <= 0 )
					{
						continue;
					}
					if ( isdefined( z.nmls_hold ) && z.nmls_hold > 0 )
					{
						z.nmls_hold = z.nmls_hold - 1;
						continue;
					}
					z.needs_run_update = 1;
					z notify( "needs_run_update" );
					z.nmls_left = z.nmls_left - 1;
					z.nmls_hold = 4;
					pulses++;
				}
			}
		}
		ticks++;
		if ( ticks == 600 )
		{
			f = "undef";
			if ( isdefined( level.flag ) && isdefined( level.flag[ "start_supersprint" ] ) )
			{
				f = level.flag[ "start_supersprint" ];
			}
			m = "undef";
			if ( isdefined( level.on_the_moon ) )
			{
				m = level.on_the_moon;
			}
			println( "NMLSPRINT >> re-armed " + rearmed + " gaits, " + pulses + " confirm pulses (flag=" + f + " moon=" + m + ")" );
			ticks = 0;
		}
		wait 0.05;
	}
}
