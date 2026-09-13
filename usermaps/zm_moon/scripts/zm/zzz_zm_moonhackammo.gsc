main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread hackammo_bridge();
}

hackammo_mark( t )
{
	if ( !isdefined( t ) )
	{
		return 0;
	}
	if ( isdefined( t.hacked ) && t.hacked )
	{
		return 0;
	}
	t.hacked = true;
	return 1;
}

hackammo_bridge()
{
	bridged = 0;
	for ( ;; )
	{
		if ( isdefined( level._spawned_wallbuys ) )
		{
			for ( i = 0; i < level._spawned_wallbuys.size; i++ )
			{
				w = level._spawned_wallbuys[i];
				if ( !isdefined( w ) || !isdefined( w.hacked ) || !w.hacked || !isdefined( w.trigger_stub ) )
				{
					continue;
				}
				n = hackammo_mark( w.trigger_stub );
				n += hackammo_mark( w.trigger_stub.trigger );
				if ( isdefined( w.trigger_stub.playertrigger ) )
				{
					keys = getarraykeys( w.trigger_stub.playertrigger );
					for ( k = 0; k < keys.size; k++ )
					{
						n += hackammo_mark( w.trigger_stub.playertrigger[ keys[k] ] );
					}
				}
				if ( n > 0 )
				{
					bridged += n;
					println( "HACKAMMO >> bridged wallbuy " + i + " onto " + n + " object(s) (" + bridged + " total)" );
				}
			}
		}
		wait 0.25;
	}
}
