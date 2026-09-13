main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	precacheitem( "equip_hacker_zm_hack" );
	level thread hackfix_keeper();
}

hackfix_keeper()
{
	println( "HACKFIX >> armed" );
	for ( ;; )
	{
		players = getplayers();
		if ( isdefined( players ) )
		{
			for ( i = 0; i < players.size; i++ )
			{
				p = players[ i ];
				if ( !isdefined( p ) )
				{
					continue;
				}
				cur = p getcurrentweapon();
				on = 0;
				if ( cur == "equip_hacker_zm" || cur == "equip_hacker_zm_hack" )
				{
					on = 1;
				}
				if ( on )
				{
					p notify( "kill_equipment_slot_watcher" );
					if ( isdefined( p.current_equipment_active ) )
					{
						if ( !isdefined( p.hackfix_on ) || !p.hackfix_on )
						{
							println( "HACKFIX >> T3 own p" + i + " on=1" );
						}
						p.current_equipment_active[ "equip_hacker_zm" ] = 1;
						p.hackfix_on = 1;
					}
				}
				else if ( isdefined( p.current_equipment_active ) && isdefined( p.current_equipment_active[ "equip_hacker_zm" ] ) && p.current_equipment_active[ "equip_hacker_zm" ] )
				{
					println( "HACKFIX >> T3 own p" + i + " on=0" );
					p.current_equipment_active[ "equip_hacker_zm" ] = 0;
					p.hackfix_on = 0;
				}
				hacking = isdefined( p.hackerProgressBar );
				if ( hacking && cur == "equip_hacker_zm" )
				{
					p giveweapon( "equip_hacker_zm_hack" );
					p switchtoweapon( "equip_hacker_zm_hack" );
					println( "HACKANIM >> ON p" + i );
				}
				else if ( !hacking && cur == "equip_hacker_zm_hack" )
				{
					p switchtoweapon( "equip_hacker_zm" );
					p thread hackfix_take_later();
					println( "HACKANIM >> OFF p" + i );
				}
			}
		}
		wait 0.05;
	}
}

hackfix_take_later()
{
	self notify( "hackfix_take_pending" );
	self endon( "hackfix_take_pending" );
	self endon( "disconnect" );
	wait 3;
	if ( self getcurrentweapon() != "equip_hacker_zm_hack" )
	{
		self takeweapon( "equip_hacker_zm_hack" );
	}
}
