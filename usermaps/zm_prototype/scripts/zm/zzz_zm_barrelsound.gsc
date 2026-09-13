main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_prototype" )
	{
		return;
	}
	level.barrelexpsound = "wpn_grenade_explode";
	level.barrelingsound = "dst_spark_xlrg";

	level.barrelhealth = 500;
	level.barrelburn   = 499;

	level thread barrel_sound_fix();
}

barrel_sound_fix()
{
	if ( soundexists( "exp_redbarrel" ) )
	{
		println( "BARRELSND >> exp_redbarrel EXISTS - DIAGNOSIS WRONG, STOP" );
	}
	else
	{
		println( "BARRELSND >> exp_redbarrel MISSING (as predicted)" );
	}
	if ( soundexists( "exp_redbarrel_ignition" ) )
	{
		println( "BARRELSND >> exp_redbarrel_ignition EXISTS - DIAGNOSIS WRONG, STOP" );
	}
	else
	{
		println( "BARRELSND >> exp_redbarrel_ignition MISSING (as predicted)" );
	}
	if ( soundexists( "wpn_grenade_explode" ) )
	{
		println( "BARRELSND >> wpn_grenade_explode EXISTS (explosion donor good)" );
	}
	else
	{
		println( "BARRELSND >> wpn_grenade_explode MISSING (pick another donor)" );
	}
	if ( soundexists( "dst_spark_xlrg" ) )
	{
		println( "BARRELSND >> dst_spark_xlrg EXISTS (ignition donor good)" );
	}
	else
	{
		println( "BARRELSND >> dst_spark_xlrg MISSING (pick another donor)" );
	}

	barrels = getentarray( "explodable_barrel", "targetname" );
	for ( i = 0; i < 120; i++ )
	{
		if ( barrels.size > 0 )
		{
			break;
		}
		wait 0.25;
		barrels = getentarray( "explodable_barrel", "targetname" );
	}
	if ( barrels.size == 0 )
	{
		println( "BARRELSND >> no explodable_barrel entities found - map variant without them?" );
	}
	else
	{
		println( "BARRELSND >> " + barrels.size + " barrels found (expect 29)" );
	}

	if ( barrels.size > 0 )
	{
		if ( isdefined( barrels[0].health ) )
		{
			println( "BARRELFIRE >> pre-health = " + barrels[0].health + " (think() ran first)" );
		}
		else
		{
			println( "BARRELFIRE >> pre-health UNDEFINED (we won the race; think() will read 500)" );
		}
	}

	for ( i = 0; i < 60; i++ )
	{
		level.barrelexpsound = "wpn_grenade_explode";
		level.barrelingsound = "dst_spark_xlrg";
		level.barrelhealth = 500;
		level.barrelburn   = 499;
		for ( j = 0; j < barrels.size; j++ )
		{
			if ( !isdefined( barrels[j] ) )
			{
				continue;
			}
			if ( isdefined( barrels[j].damageowner ) )
			{
				continue;
			}
			if ( !isdefined( barrels[j].health ) )
			{
				continue;
			}
			if ( barrels[j].health >= 500 )
			{
				continue;
			}
			barrels[j].health = 500;
		}
		wait 0.5;
	}
	level.barrelexpsound = "wpn_grenade_explode";
	level.barrelingsound = "dst_spark_xlrg";
	level.barrelhealth   = 500;
	level.barrelburn     = 499;
	println( "BARRELSND >> fields locked: exp=" + level.barrelexpsound + " ing=" + level.barrelingsound );
	if ( barrels.size > 0 && isdefined( barrels[0].health ) )
	{
		println( "BARRELFIRE >> locked: barrelhealth=" + level.barrelhealth + " barrelburn=" + level.barrelburn + " ent0.health=" + barrels[0].health );
	}
	else
	{
		println( "BARRELFIRE >> locked: barrelhealth=" + level.barrelhealth + " barrelburn=" + level.barrelburn );
	}
}
