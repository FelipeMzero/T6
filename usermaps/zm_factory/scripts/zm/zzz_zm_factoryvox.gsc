main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_factory" )
	{
		return;
	}
	level thread fvox_apply();
}

fvox_set( cat, type, alias )
{
	sp = level.vox.speaker[ "player" ];
	if ( !isdefined( sp.alias[ cat ] ) )
	{
		sp.alias[ cat ] = [];
	}
	sp.alias[ cat ][ type ] = alias;
	level.fvox_rows++;
	if ( soundexists( "vox_plr_0_" + alias + "_0" ) )
	{
		level.fvox_ok++;
	}
	else
	{
		level.fvox_missing++;
		println( "FVOX >> MISSING vox_plr_0_" + alias + "_0 (" + cat + "/" + type + ")" );
	}
}

fvox_resp( cat, type, alias )
{
	sp = level.vox.speaker[ "player" ];
	if ( !isdefined( sp.response[ cat ] ) )
	{
		sp.response[ cat ] = [];
	}
	sp.response[ cat ][ type ] = alias;
	level.fvox_rows++;
	if ( soundexists( "vox_plr_0_hr_" + alias + "_0" ) && soundexists( "vox_plr_0_riv_" + alias + "_0" ) )
	{
		level.fvox_ok++;
	}
	else
	{
		level.fvox_missing++;
		println( "FVOX >> MISSING vox_plr_0_hr_" + alias + "_0 (" + cat + "/" + type + " response)" );
	}
}

fvox_apply()
{
	ready = 0;
	for ( t = 0; t < 1200; t++ )
	{
		if ( isdefined( level.vox ) && isdefined( level.vox.speaker ) && isdefined( level.vox.speaker[ "player" ] ) && isdefined( level.vox.speaker[ "player" ].alias ) && isdefined( level.vox.speaker[ "player" ].alias[ "level" ] ) && isdefined( level.vox.speaker[ "player" ].alias[ "level" ][ "perk_packa_see" ] ) )
		{
			ready = 1;
			break;
		}
		wait 0.05;
	}
	if ( ready == 0 )
	{
		println( "FVOX >> level.vox player table never appeared - inert" );
		return;
	}
	println( "FVOX >> ready after " + ( t * 0.05 ) + "s" );
	level.fvox_rows = 0;
	level.fvox_ok = 0;
	level.fvox_missing = 0;

	fvox_set( "level", "perk_packa_see", "perk_packa_see" );
	fvox_set( "general", "oh_shit", "ohshit" );
	fvox_resp( "general", "oh_shit", "resp_ohshit" );
	fvox_set( "general", "crawl_spawn", "spawn_crawl" );
	fvox_resp( "general", "crawl_spawn", "resp_spawn_crawl" );
	fvox_set( "general", "crawl_hit", "crawler_hit" );
	fvox_set( "general", "dog_spawn", "spawn_dog" );
	fvox_set( "general", "shoot_arm", "shoot_limb" );
	fvox_set( "kill", "crawler", "kill_crawler" );
	fvox_set( "eggs", "music_activate", "secret" );
	fvox_set( "weapon_pickup", "srm1216_zm", "wpck_shotgun" );
	fvox_set( "weapon_pickup", "m1911_zm", "wpck_crappy" );
	fvox_set( "weapon_pickup", "python_zm", "wpck_crappy" );
	fvox_set( "weapon_pickup", "mp44_zm", "wpck_smg" );
	fvox_set( "weapon_pickup", "mp5k_zm", "wpck_smg" );
	fvox_set( "weapon_pickup", "kard_zm", "wpck_crappy" );
	fvox_set( "weapon_pickup", "rottweil72_zm", "wpck_shotgun" );
	fvox_set( "weapon_pickup", "ballista_zm", "wpck_sniper" );
	fvox_set( "weapon_pickup", "saritch_zm", "wpck_sniper" );
	fvox_set( "weapon_pickup", "thompson_zm", "wpck_smg" );
	fvox_set( "weapon_pickup", "galil_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "fnfal_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "sa58_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "frag_grenade_zm", "wpck_grenade" );
	fvox_set( "weapon_pickup", "sticky_grenade_zm", "wpck_grenade" );
	fvox_set( "weapon_pickup", "claymore_zm", "wpck_grenade" );
	fvox_set( "weapon_pickup", "cymbal_monkey_zm", "wpck_monkey" );
	fvox_set( "weapon_pickup", "ray_gun_zm", "wpck_raygun" );
	fvox_set( "weapon_pickup", "fiveseven_zm", "wpck_crappy" );
	fvox_set( "weapon_pickup", "mp40_zm", "wpck_smg" );
	fvox_set( "weapon_pickup", "mpl_zm", "wpck_smg" );
	fvox_set( "weapon_pickup", "fivesevendw_zm", "wpck_dual" );
	fvox_set( "weapon_pickup", "870mcs_zm", "wpck_shotgun" );
	fvox_set( "weapon_pickup", "saiga12_zm", "wpck_shotgun" );
	fvox_set( "weapon_pickup", "xm8_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "type95_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "tar21_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "hk416_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "barretm82_zm", "wpck_sniper" );
	fvox_set( "weapon_pickup", "dsr50_zm", "wpck_sniper" );
	fvox_set( "weapon_pickup", "rpd_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "hamr_zm", "wpck_mg" );
	fvox_set( "weapon_pickup", "usrpg_zm", "wpck_launcher" );
	fvox_set( "weapon_pickup", "m32_zm", "wpck_launcher" );
	fvox_set( "weapon_pickup", "tesla_gun_zm", "wpck_tesla" );
	println( "FVOX >> rows=" + level.fvox_rows + " ok=" + level.fvox_ok + " missing=" + level.fvox_missing );
}
