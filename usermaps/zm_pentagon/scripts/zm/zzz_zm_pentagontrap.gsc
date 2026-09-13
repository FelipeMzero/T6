main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_pentagon" )
	{
		return;
	}
	level thread pentagontrap_watch();
}

pentagontrap_watch()
{
	println( "PENTAGONTRAP >> armed (one electric zap per second per player)" );
	for ( ;; )
	{
		wait 0.05;
		players = getentarray( "player", "classname" );
		for ( i = 0; i < players.size; i++ )
		{
			p = players[i];
			if ( isdefined( p.is_burning ) && !isdefined( p.pentagontrap_hold ) )
			{
				p thread pentagontrap_hold();
			}
		}
	}
}

pentagontrap_hold()
{
	self endon( "disconnect" );
	self.pentagontrap_hold = 1;
	println( "PENTAGONTRAP >> zap, player health " + self.health );
	for ( t = 0; t < 20; t++ )
	{
		wait 0.05;
		self.is_burning = 1;
	}
	self.is_burning = undefined;
	self.pentagontrap_hold = undefined;
}
