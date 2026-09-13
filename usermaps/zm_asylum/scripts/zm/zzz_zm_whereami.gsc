main()
{
}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_theater" && m != "zm_prototype" && m != "zm_asylum" && m != "zm_coast" && m != "zm_factory" && m != "zm_sumpf" )
	{
		return;
	}
	if ( getdvar( "whereami" ) == "" )
	{
		setdvar( "whereami", "0" );
	}
	level thread whereami_watch( m );
	level thread whereami_crouch( m );
}

whereami_crouch( m )
{
	held = 0;
	for ( ;; )
	{
		wait 0.5;
		players = getplayers();
		crouched = 0;
		for ( i = 0; i < players.size; i++ )
		{
			p = players[ i ];
			if ( distance( p.origin, ( 0, 0, 0 ) ) < 1 )
			{
				continue;
			}
			if ( p getstance() == "crouch" )
			{
				crouched = 1;
			}
		}
		if ( crouched )
		{
			held += 0.5;
			if ( held >= 3 )
			{
				for ( i = 0; i < players.size; i++ )
				{
					p = players[ i ];
					if ( distance( p.origin, ( 0, 0, 0 ) ) < 1 )
					{
						continue;
					}
					println( "WHEREAMI >> plr " + i + " origin " + p.origin + " angles " + p getplayerangles() + " (crouch-held)" );
				}
				held = 0 - 5;
			}
		}
		else if ( held > 0 )
		{
			held = 0;
		}
		else if ( held < 0 )
		{
			held += 0.5;
		}
	}
}

whereami_watch( m )
{
	println( "WHEREAMI >> armed (" + m + ") - set whereami 1 at the spot" );
	for ( ;; )
	{
		v = getdvar( "whereami" );
		if ( v != "0" && v != "" )
		{
			printed = 0;
			players = getplayers();
			for ( i = 0; i < players.size; i++ )
			{
				p = players[ i ];
				if ( distance( p.origin, ( 0, 0, 0 ) ) < 1 )
				{
					continue;
				}
				println( "WHEREAMI >> plr " + i + " origin " + p.origin + " angles " + p getplayerangles() );
				printed++;
			}
			if ( printed > 0 )
			{
				setdvar( "whereami", "0" );
			}
		}
		wait 0.25;
	}
}
