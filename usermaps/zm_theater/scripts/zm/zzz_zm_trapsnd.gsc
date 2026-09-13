main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	if ( getdvar( "trapsnd_arc" ) == "" )
	{
		setdvar( "trapsnd_arc", "amb_sparks" );
	}
	if ( getdvar( "trapsnd_rate" ) == "" )
	{
		setdvar( "trapsnd_rate", "26" );
	}
	level thread trapsnd_main();
}

trapsnd_main()
{
	trapsnd_expect_present( "zmb_elec_start" );
	trapsnd_expect_present( "zmb_elec_loop" );
	trapsnd_expect_present( "zmb_elec_arc" );
	trapsnd_expect_present( "zmb_zombie_arc" );
	trapsnd_expect_present( "zmb_exp_jib_zombie" );
	trapsnd_expect_present( "zmb_elec_jib_zombie" );
	trapsnd_expect_present( "zmb_firetrap_start" );
	trapsnd_expect_present( "zmb_firetrap_loop" );
	trapsnd_expect_present( "zmb_firetrap_end" );
	trapsnd_expect_present( "ignite" );
	trapsnd_expect_present( "fire_manager_0" );
	trapsnd_expect_present( "zmb_sizzle" );

	trapsnd_expect_present( "amb_sparks" );
	trapsnd_expect_present( "evt_flip_sparks_left" );
	trapsnd_expect_present( "wpn_grenade_explode_flux_l" );
	trapsnd_expect_present( "wpn_grenade_explode_flux_r" );
	trapsnd_expect_present( "wpn_grenade_explode_close" );

	traps = getentarray( "zombie_trap", "targetname" );
	for ( i = 0; i < 120; i++ )
	{
		if ( traps.size > 0 )
		{
			break;
		}
		wait 0.25;
		traps = getentarray( "zombie_trap", "targetname" );
	}

	println( "TRAPSND >> " + traps.size + " zombie_trap trigger(s) found (expect 5)" );
	if ( traps.size == 0 )
	{
		return;
	}

	for ( i = 0; i < traps.size; i++ )
	{
		kind = "electric";
		if ( isdefined( traps[ i ].script_noteworthy ) )
		{
			kind = traps[ i ].script_noteworthy;
		}
		tag = "?";
		if ( isdefined( traps[ i ].script_string ) )
		{
			tag = traps[ i ].script_string;
		}
		println( "TRAPSND >> armed " + tag + " kind=" + kind + " at " + traps[ i ].origin[ 0 ] + " " + traps[ i ].origin[ 1 ] + " " + traps[ i ].origin[ 2 ] );
		traps[ i ] thread trapsnd_watch();
	}
	println( "TRAPSND >> all watchers armed" );
}

trapsnd_expect_missing( alias )
{
	if ( soundexists( alias ) )
	{
		println( "TRAPSND >> " + alias + " EXISTS - CENSUS WRONG, PULL THIS SHIM" );
	}
	else
	{
		println( "TRAPSND >> " + alias + " MISSING (as predicted)" );
	}
}

trapsnd_expect_present( alias )
{
	if ( soundexists( alias ) )
	{
		println( "TRAPSND >> donor " + alias + " EXISTS (good)" );
	}
	else
	{
		println( "TRAPSND >> donor " + alias + " MISSING (pick another donor)" );
	}
}

trapsnd_watch()
{
	for ( ;; )
	{
		self waittill( "trap_activate" );
		tag = "?";
		if ( isdefined( self.script_string ) )
		{
			tag = self.script_string;
		}
		println( "TRAPSND >> trap_activate " + tag );
		self thread trapsnd_run();
		self waittill( "trap_done" );
		if ( isdefined( self.script_noteworthy ) && self.script_noteworthy == "fire" )
		{
			self playsound( "zmb_firetrap_end" );
		}
	}
}

trapsnd_run()
{
	self endon( "trap_done" );

	kind = "electric";
	if ( isdefined( self.script_noteworthy ) )
	{
		kind = self.script_noteworthy;
	}

	if ( kind == "fire" )
	{
		self playsound( "zmb_firetrap_start" );
		for ( ;; )
		{
			self playsound( "zmb_firetrap_loop" );
			wait( randomfloatrange( 0.30, 0.70 ) );
			self playsound( "zmb_firetrap_loop" );
			wait( randomfloatrange( 0.30, 0.70 ) );
		}
	}

	self playsound( "zmb_elec_start" );
	for ( ;; )
	{
		arc = getdvar( "trapsnd_arc" );
		if ( arc == "" )
		{
			arc = "zmb_elec_arc";
		}
		self playsound( arc );

		hundredths = 26;
		want = getdvar( "trapsnd_rate" );
		if ( want != "" )
		{
			hundredths = int( want );
		}
		if ( hundredths < 5 )
		{
			hundredths = 5;
		}
		rate = hundredths * 0.01;
		wait( randomfloatrange( rate * 0.5, rate * 1.5 ) );
	}
}
