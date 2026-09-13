main()
{
}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_sumpf" && m != "zm_factory" )
	{
		return;
	}
	level thread dognudge_watch();
}

dognudge_watch()
{
	println( "R4NUDGE >> armed (kill-switch r4nudge 0)" );
	for ( ;; )
	{
		if ( getdvar( "r4nudge" ) == "0" )
		{
			wait 2;
			continue;
		}
		dogs = getentarray( "zombie_dog", "targetname" );
		players = getplayers();
		for ( i = 0; i < dogs.size; i++ )
		{
			d = dogs[ i ];
			if ( !isdefined( d ) || !isalive( d ) )
			{
				continue;
			}
			best = -1;
			for ( j = 0; j < players.size; j++ )
			{
				p = players[ j ];
				if ( !isdefined( p ) || !isalive( p ) )
				{
					continue;
				}
				d2 = distancesquared( d.origin, p.origin );
				if ( best < 0 || d2 < best )
				{
					best = d2;
				}
			}
			if ( best < 0 || best >= 10000 )
			{
				d.r4parkticks = 0;
				d.r4lastorg = d.origin;
				continue;
			}
			if ( isdefined( d.r4lastorg ) && distancesquared( d.origin, d.r4lastorg ) < 1 )
			{
				if ( !isdefined( d.r4parkticks ) )
				{
					d.r4parkticks = 0;
				}
				d.r4parkticks++;
			}
			else
			{
				d.r4parkticks = 0;
			}
			d.r4lastorg = d.origin;
			if ( d.r4parkticks >= 4 )
			{
				d.r4parkticks = 0;
				if ( !isdefined( d.r4nudges ) )
				{
					d.r4nudges = 0;
				}
				d.r4nudges++;
				if ( d.r4nudges <= 20 )
				{
					println( "R4NUDGE >> poke dog" + i + " (parked 2s at d2=" + best + ", nudge " + d.r4nudges + ")" );
				}
				d dodamage( 1, d.origin );
			}
		}
		wait 0.5;
	}
}
