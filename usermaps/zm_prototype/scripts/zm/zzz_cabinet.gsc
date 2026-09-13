main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_prototype" )
	{
		return;
	}
	level thread cabinet_setup_when_ready();
}

cabinet_setup_when_ready()
{
	for ( i = 0; i < 120; i++ )
	{
		trigs = getentarray( "weapon_cabinet_use", "targetname" );
		if ( trigs.size > 0 )
		{
			break;
		}
		wait 0.25;
	}
	if ( trigs.size == 0 )
	{
		println( "CABINET >> no weapon_cabinet_use trigger found - map variant without one?" );
		return;
	}
	println( "CABINET >> wiring " + trigs.size + " cabinet trigger(s)" );

	for ( i = 0; i < trigs.size; i++ )
	{
		trigs[ i ] sethintstring( &"ZOMBIE_CABINET_OPEN_1500" );
		trigs[ i ] setcursorhint( "HINT_NOICON" );
		trigs[ i ] usetriggerrequirelookat();
		trigs[ i ] thread cabinet_think();
	}
}

cabinet_think()
{
	if ( isdefined( self.target ) )
	{
		doors = getentarray( self.target, "targetname" );
		for ( i = 0; i < doors.size; i++ )
		{
			doors[ i ] notsolid();
		}
	}

	weapon = "dsr50_zm";
	if ( isdefined( self.zombie_weapon_upgrade ) )
	{
		weapon = self.zombie_weapon_upgrade;
	}

	cost = 1500;
	if ( isdefined( self.zombie_cost ) )
	{
		cost = self.zombie_cost;
	}

	minus_score = GetFunction( "maps/mp/zombies/_zm_score", "minus_to_player_score" );
	weapon_give = GetFunction( "maps/mp/zombies/_zm_weapons", "weapon_give" );
	ammo_give = GetFunction( "maps/mp/zombies/_zm_weapons", "ammo_give" );
	has_weapon = GetFunction( "maps/mp/zombies/_zm_weapons", "has_weapon_or_upgrade" );
	get_ammo_cost = GetFunction( "maps/mp/zombies/_zm_weapons", "get_ammo_cost" );

	self.has_been_used_once = false;

	while ( 1 )
	{
		self waittill( "trigger", player );

		if ( !isalive( player ) )
		{
			wait 0.1;
			continue;
		}

		if ( !self.has_been_used_once )
		{
			if ( player.score < cost )
			{
				continue;
			}
			self.has_been_used_once = true;
			player [[ minus_score ]]( cost );
			self playsound( "zmb_cha_ching" );
			self playsound( "zmb_small_wood_door" );

			if ( isdefined( self.target ) )
			{
				doors = getentarray( self.target, "targetname" );
				for ( i = 0; i < doors.size; i++ )
				{
					if ( isdefined( doors[ i ].script_noteworthy ) && doors[ i ].script_noteworthy == "right" )
					{
						doors[ i ] rotateyaw( -120, 0.3, 0.2, 0.1 );
					}
					else
					{
						doors[ i ] rotateyaw( 120, 0.3, 0.2, 0.1 );
					}
				}
			}

			player [[ weapon_give ]]( weapon );

			ammo_cost = 750;
			self sethintstring( &"ZOMBIE_WEAPONCOSTAMMO", cost, ammo_cost );
			continue;
		}

		ammo_cost = 750;

		if ( !( player [[ has_weapon ]]( weapon ) ) )
		{
			if ( player.score >= cost )
			{
				player [[ minus_score ]]( cost );
				self playsound( "zmb_cha_ching" );
				player [[ weapon_give ]]( weapon );
			}
		}
		else if ( player.score >= ammo_cost )
		{
			gave = player [[ ammo_give ]]( weapon );
			if ( isdefined( gave ) && gave )
			{
				player [[ minus_score ]]( ammo_cost );
				self playsound( "zmb_cha_ching" );
			}
		}
	}
}
