main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level.maxreward = 0;
	level thread moonroundhud_keeper();
}

moonroundhud_keeper()
{
	if ( getdvar( "moonroundhud" ) == "" )
	{
		setdvar( "moonroundhud", "1" );
	}

	fp_music = GetFunction( "maps/mp/zombies/_zm_audio", "change_zombie_music" );
	println( "MOONROUNDHUD >> armed v5" );

	shown = 0;
	last_pushed = -1;
	last_announced = -1;
	held = -1;
	br_prev = 0;
	for ( ;; )
	{
		if ( getdvar( "moonroundhud" ) == "0" )
		{
			println( "MOONROUNDHUD >> disarmed by dvar" );
			return;
		}

		n = 1;
		if ( isdefined( level.round_number ) )
		{
			n = level.round_number;
		}

		moonside = 0;
		players = getplayers();
		for ( i = 0; i < players.size; i++ )
		{
			p = players[ i ];
			if ( isdefined( p ) && isdefined( p.in_low_gravity ) && p.in_low_gravity )
			{
				moonside = 1;
			}
		}

		br = 0;
		if ( isdefined( level.flag ) && isdefined( level.flag[ "between_rounds" ] ) && level.flag[ "between_rounds" ] )
		{
			br = 1;
		}
		if ( br )
		{
			tele = 0;
			if ( isdefined( level.flag[ "teleporter_used" ] ) && level.flag[ "teleporter_used" ] )
			{
				tele = 1;
			}
			if ( !br_prev && !tele )
			{
				held = n + 1;
				if ( held > 255 )
				{
					held = 255;
				}
				println( "MOONROUNDHUD >> predict round " + held );
			}
			if ( tele )
			{
				held = -1;
			}
		}
		else
		{
			held = -1;
		}
		br_prev = br;
		disp = n;
		if ( held >= 0 )
		{
			disp = held;
		}

		if ( moonside )
		{
			level.maxreward = disp;
			if ( !shown )
			{
				setroundsplayed( disp );
				last_pushed = disp;
				println( "MOONROUNDHUD >> arrive round " + disp );
				if ( disp != last_announced )
				{
					last_announced = disp;
					if ( isdefined( fp_music ) )
					{
						level thread [[ fp_music ]]( "round_start" );
						println( "MOONROUNDHUD >> sting fired" );
					}
					else
					{
						println( "MOONROUNDHUD >> no audio pointer" );
					}
				}
				shown = 1;
			}
			else if ( disp != last_pushed )
			{
				setroundsplayed( disp );
				last_pushed = disp;
			}
		}
		else
		{
			level.maxreward = 0;
			if ( shown )
			{
				println( "MOONROUNDHUD >> hide (earth side)" );
				shown = 0;
			}
			setroundsplayed( 0 );
			last_pushed = 0;
		}

		wait 0.05;
	}
}
