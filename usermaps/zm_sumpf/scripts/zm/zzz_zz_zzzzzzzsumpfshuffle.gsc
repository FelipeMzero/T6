main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level.sumpfshuf_lit = [];
	level.sndperksacolajingleoverride = getfunction( "maps/mp/zm_sumpf_perks", "sumpf_play_jingle_or_stinger" );
	level thread sumpfshuf_lightlatch();
	level thread sumpfshuf_light( "specialty_quickrevive_unhide", "specialty_quickrevive", "revive_light" );
	level thread sumpfshuf_light( "specialty_armorvest_unhide", "specialty_armorvest", "jugger_light" );
	level thread sumpfshuf_light( "specialty_fastreload_unhide", "specialty_fastreload", "sleight_light" );
	level thread sumpfshuf_light( "specialty_rof_unhide", "specialty_rof", "doubletap_light" );
	level thread sumpfshuf_light( "specialty_additionalprimaryweapon_unhide", "specialty_additionalprimaryweapon", "additionalprimaryweapon_light" );
	level thread sumpfshuffle();
}

sumpfshuffle()
{
	count = 0;
	trigs = getentarray( "zombie_vending", "targetname" );
	while ( count < 1200 )
	{
		trigs = getentarray( "zombie_vending", "targetname" );
		if ( isdefined( level.randomize_perks ) && trigs.size == 5 && isdefined( level.flag ) && isdefined( level.flag[ "start_zombie_round_logic" ] ) && level.flag[ "start_zombie_round_logic" ] )
		{
			break;
		}
		wait 0.05;
		count++;
	}
	if ( count >= 1200 )
	{
		println( "SUMPFSHUF >> REFUSE: preconditions never met in 60s (rp_def=" + isdefined( level.randomize_perks ) + " trigs=" + trigs.size + ")" );
		return;
	}
	if ( level.randomize_perks != 0 )
	{
		println( "SUMPFSHUF >> map path already ran (rp=" + level.randomize_perks + ") - drive inert, pin bookkeeping only" );
		level thread sumpfshuf_pin_start();
		return;
	}
	count = 0;
	while ( count < 600 )
	{
		if ( sumpfshuf_all_on() )
		{
			break;
		}
		wait 0.05;
		count++;
	}
	if ( count >= 600 )
	{
		println( "SUMPFSHUF >> REFUSE: machine models never all _on within 30s" );
		return;
	}
	if ( level.randomize_perks != 0 )
	{
		println( "SUMPFSHUF >> map path ran during the model gate (rp=" + level.randomize_perks + ") - drive inert, pin bookkeeping only" );
		level thread sumpfshuf_pin_start();
		return;
	}
	println( "SUMPFSHUF >> armed (trigs=5, all models _on after " + count + " polls)" );
	f = getfunction( "maps/mp/zm_sumpf_perks", "randomize_vending_machines" );
	[[ f ]]();
	level.vending_model_info = [];
	level.vending_model_info[ 0 ] = "zombie_vending_jugg";
	level.vending_model_info[ 1 ] = "zombie_vending_doubletap2";
	level.vending_model_info[ 2 ] = "zombie_vending_revive_on";
	level.vending_model_info[ 3 ] = "zombie_vending_sleight";
	level.vending_model_info[ 4 ] = "zombie_vending_three_gun";
	level.randomize_perks = 1;
	level.sumpfshuf_done = [];
	if ( !isdefined( level.vending_effect_done ) )
	{
		level.vending_effect_done = [];
	}
	println( "SUMPFSHUF >> drove randomize (triggers=5)" );
	level thread sumpfshuf_pin_start();
	level thread sumpfshuf_watch( 0, "nw_magic_box", "northwest_building_unlocked" );
	level thread sumpfshuf_watch( 1, "ne_magic_box", "northeast_building_unlocked" );
	level thread sumpfshuf_watch( 2, "se_magic_box", "southeast_building_unlocked" );
	level thread sumpfshuf_watch( 3, "sw_magic_box", "southwest_building_unlocked" );
}

sumpfshuf_pin_start()
{
	level.sumpfshuf_done[ 4 ] = 1;
	level.vending_effect_done[ 4 ] = 1;
	m = undefined;
	trigs = getentarray( "zombie_vending", "targetname" );
	for ( i = 0; i < trigs.size; i++ )
	{
		if ( isdefined( trigs[ i ].script_noteworthy ) && trigs[ i ].script_noteworthy == "specialty_quickrevive" )
		{
			if ( isdefined( trigs[ i ].machine ) )
			{
				m = trigs[ i ].machine;
			}
		}
	}
	if ( !isdefined( m ) )
	{
		println( "SUMPFSHUF >> PIN REFUSE: no quickrevive machine" );
		return;
	}
	level.quick_revive_default_origin = m.origin;
	level.quick_revive_default_angles = m.angles;
	level.quick_revive_final_pos = m.origin;
	level._dont_unhide_quickervive_on_hotjoin = 1;
	level.revive_machine_spawned = 0;
	level notify( "specialty_quickrevive_unhide" );
	println( "SUMPFSHUF >> start QR pinned instantly at " + m.origin + " (no reveal); qr cache + final_pos repointed; round-edge chain disarmed" );
}

sumpfshuf_lightlatch()
{
	while ( 1 )
	{
		lit = 0;
		trigs = getentarray( "zombie_vending", "targetname" );
		for ( i = 0; i < trigs.size; i++ )
		{
			if ( !isdefined( trigs[ i ].script_noteworthy ) || !isdefined( trigs[ i ].machine ) )
			{
				continue;
			}
			if ( isdefined( level.sumpfshuf_lit[ trigs[ i ].script_noteworthy ] ) )
			{
				lit++;
				continue;
			}
			m = trigs[ i ].machine;
			m.perk_fx = 1;
		}
		if ( lit >= 5 )
		{
			println( "SUMPFSHUF >> lightlatch retired (all five restored)" );
			return;
		}
		wait 0.05;
	}
}

sumpfshuf_light( notifystr, perk, lightfx )
{
	level waittill( notifystr );
	level.sumpfshuf_lit[ perk ] = 1;
	wait 0.1;
	f = getfunction( "maps/mp/zombies/_zm_perks", "perk_fx" );
	trigs = getentarray( "zombie_vending", "targetname" );
	for ( i = 0; i < trigs.size; i++ )
	{
		if ( isdefined( trigs[ i ].script_noteworthy ) && trigs[ i ].script_noteworthy == perk && isdefined( trigs[ i ].machine ) )
		{
			m = trigs[ i ].machine;
			m.perk_fx = 0;
			m thread [[ f ]]( lightfx );
		}
	}
	println( "SUMPFSHUF >> light restored for " + perk );
}

sumpfshuf_all_on()
{
	trigs = getentarray( "zombie_vending", "targetname" );
	n = 0;
	for ( i = 0; i < trigs.size; i++ )
	{
		if ( !isdefined( trigs[ i ].machine ) || !isdefined( trigs[ i ].machine.model ) )
		{
			continue;
		}
		m = trigs[ i ].machine.model;
		if ( m == "zombie_vending_jugg_on" || m == "zombie_vending_doubletap2_on" || m == "zombie_vending_revive_on" || m == "zombie_vending_sleight_on" || m == "zombie_vending_three_gun_on" )
		{
			n++;
		}
	}
	return n == 5;
}

sumpfshuf_watch( index, doorflag, hutflag )
{
	while ( 1 )
	{
		if ( isdefined( level.flag ) && isdefined( level.flag[ doorflag ] ) && level.flag[ doorflag ] && isdefined( level.flag[ hutflag ] ) && level.flag[ hutflag ] )
		{
			break;
		}
		wait 0.25;
	}
	println( "SUMPFSHUF >> " + doorflag + " + " + hutflag + " -> effect(" + index + ")" );
	level thread sumpfshuf_fire( index );
}

sumpfshuf_fire( index )
{
	if ( isdefined( level.sumpfshuf_done[ index ] ) )
	{
		println( "SUMPFSHUF >> effect(" + index + ") already fired - latch" );
		return;
	}
	level.sumpfshuf_done[ index ] = 1;
	g = getfunction( "maps/mp/zm_sumpf_perks", "vending_randomization_effect" );
	println( "SUMPFSHUF >> effect(" + index + ") START" );
	[[ g ]]( index );
	println( "SUMPFSHUF >> effect(" + index + ") fired" );
}
