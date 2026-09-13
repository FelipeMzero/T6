main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_temple" )
	{
		return;
	}
	level thread templemonkey_arm();
}

templemonkey_arm()
{
	count = 0;
	for ( ;; )
	{
		models = getentarray( "script_model", "classname" );
		for ( i = 0; i < models.size; i++ )
		{
			m = models[ i ];
			if ( !isdefined( m ) )
			{
				continue;
			}
			if ( !isdefined( m.animname ) || m.animname != "monkey" )
			{
				continue;
			}
			if ( isdefined( m.templemonkey_hulled ) )
			{
				continue;
			}
			m.templemonkey_hulled = 1;
			count++;
			m thread templemonkey_hull( count );
		}
		wait 0.5;
	}
}

templemonkey_hull( id )
{
	hull = spawn( "trigger_radius", self.origin, 0, 12, 36 );
	hull setcandamage( 1 );
	hull.health = 100000;
	println( "TEMPLEMONKEY >> hull " + id + " armed at " + self.origin );
	hull thread templemonkey_hull_watch( self, id );
}

templemonkey_hull_watch( monkey, id )
{
	self thread templemonkey_hull_reaper( monkey );
	self waittill( "damage", amount, attacker, dir, point, type );
	println( "TEMPLEMONKEY >> HIT hull " + id + " amount=" + amount );
	if ( isdefined( monkey ) )
	{
		monkey notify( "damage", amount, attacker, dir, point, type );
		println( "TEMPLEMONKEY >> forwarded damage to monkey " + id );
	}
	self delete();
}

templemonkey_hull_reaper( monkey )
{
	self endon( "death" );
	while ( isdefined( monkey ) )
	{
		wait 1;
	}
	println( "TEMPLEMONKEY >> reaping orphan hull" );
	self delete();
}
