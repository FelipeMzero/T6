main()
{
}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_cosmodrome" && m != "zm_temple" )
	{
		return;
	}
	level.crawlerwatch_limit = 30;
	level thread crawlerwatch();
}

crawlerwatch_zone( ai )
{
	if ( !isdefined( level.zones ) )
	{
		return "NOZONES";
	}
	keys = getarraykeys( level.zones );
	for ( i = 0; i < keys.size; i++ )
	{
		zone = level.zones[ keys[ i ] ];
		if ( !isdefined( zone.volumes ) )
		{
			continue;
		}
		for ( j = 0; j < zone.volumes.size; j++ )
		{
			if ( ai istouching( zone.volumes[ j ] ) )
			{
				return keys[ i ];
			}
		}
	}
	return "NONE";
}

crawlerwatch()
{
	for ( t = 0; t < 2400; t++ )
	{
		if ( isdefined( level.zones ) && level.zones.size > 0 )
		{
			break;
		}
		wait 0.05;
	}
	println( "CRAWLERWATCH >> armed (limit " + level.crawlerwatch_limit + " s outside every zone)" );
	requeued = 0;
	for ( ;; )
	{
		wait 5;
		ais = getaiarray( level.zombie_team );
		total = "?";
		sub = "?";
		if ( isdefined( level.zombie_total ) )
		{
			total = level.zombie_total;
		}
		if ( isdefined( level.zombie_total_subtract ) )
		{
			sub = level.zombie_total_subtract;
		}
		for ( i = 0; i < ais.size; i++ )
		{
			ai = ais[ i ];
			if ( !isdefined( ai ) || !isalive( ai ) )
			{
				continue;
			}
			legs = "?";
			if ( isdefined( ai.has_legs ) )
			{
				legs = ai.has_legs;
			}
			zone = crawlerwatch_zone( ai );
			if ( zone == "NONE" )
			{
				if ( !isdefined( ai.crawlerwatch_outside ) )
				{
					ai.crawlerwatch_outside = 0;
				}
				ai.crawlerwatch_outside += 5;
			}
			else
			{
				ai.crawlerwatch_outside = 0;
			}
			println( "CRAWLERWATCH >> ai " + ai getentitynumber() + " legs " + legs + " at " + ai.origin + " zone " + zone + " outside " + ai.crawlerwatch_outside + " s | total " + total + " sub " + sub );
			if ( ai.crawlerwatch_outside >= level.crawlerwatch_limit )
			{
				requeued++;
				println( "CRAWLERWATCH >> ai " + ai getentitynumber() + " outside every zone for " + ai.crawlerwatch_outside + " s - killed and re-queued (" + requeued + ")" );
				if ( isdefined( level.zombie_total ) )
				{
					level.zombie_total++;
				}
				if ( isdefined( level.zombie_total_subtract ) )
				{
					level.zombie_total_subtract++;
				}
				ai dodamage( ai.health + 100, ai.origin );
			}
		}
	}
}
