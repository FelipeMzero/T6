main()
{
	r4dbgprint( "dog_combat::main() " );
	self endon( "killanimscript" );
	self setaimanimweights( 0, 0 );

	if ( isdefined( level.hostmigrationtimer ) )
	{
		combatidle();
		return;
	}

	if ( !isalive( self.enemy ) )
	{
		combatidle();
		return;
	}

	if ( isplayer( self.enemy ) )
	{
		if ( r4armed() )
		{
			self.r4cbtsrc = 1;
		}
		self meleebiteattackplayer( self.enemy );
	}
}

combatidle()
{
	fn_orient = getfunction( "maps/mp/animscripts/utility", "set_orient_mode" );
	fn_dnt = getfunction( "maps/mp/animscripts/zm_shared", "donotetracks" );

	if ( isdefined( fn_orient ) )
	{
		self [[ fn_orient ]]( "face enemy" );
	}
	self animmode( "zonly_physics" );

	idleanim = "zm_combat_attackidle";
	r4dbgprint( "dog_combat::combatIdle() - Setting " + idleanim );
	self setanimstatefromasd( idleanim );

	if ( isdefined( fn_dnt ) )
	{
		[[ fn_dnt ]]( "attack_combat" );
	}
	else
	{
		wait 1.0;
	}

	r4dbgprint( "dog_combat::combatIdle() - " + idleanim + " notify done." );
}

shouldwaitincombatidle()
{
	if ( isdefined( level.hostmigrationtimer ) )
	{
		return 1;
	}

	return ( isdefined( self.enemy.dogattackallowtime ) && gettime() < self.enemy.dogattackallowtime );
}

setnextdogattackallowtime( time )
{
	self.dogattackallowtime = gettime() + time;
}

meleebiteattackplayer( player )
{
	fixarmed = r4armed();
	fn_dntft = getfunction( "maps/mp/animscripts/zm_shared", "donotetracksfortime" );
	passes = 0;
	waits = 0;

	src = 0;
	if ( isdefined( self.r4cbtsrc ) && self.r4cbtsrc == 1 )
	{
		src = 1;
		self.r4cbtsrc = 0;
	}

	for ( ;; )
	{
		passes = passes + 1;

		self animmode( "gravity", 0 );
		self.safetochangescript = 0;
		prepareattackplayer( player );
		attack_time = 1.2 + randomfloat( 0.4 );
		r4dbgprint( "dog_combat::meleeBiteAttackPlayer() - Setting  combat_run_attack" );
		self setanimstatefromasd( "zm_combat_attackidle" );
		if ( isdefined( fn_dntft ) )
		{
			[[ fn_dntft ]]( attack_time, "attack_combat", ::handlemeleebiteattacknotetracks, player );
		}
		else
		{
			if ( !isdefined( level.r4cbt_nodnt ) )
			{
				level.r4cbt_nodnt = 1;
				println( "R4CBT >> WARN zm_shared::donotetracksfortime unresolved - pacing floor only, no bite damage" );
			}
			wait( attack_time );
		}
		r4dbgprint( "dog_combat::meleeBiteAttackPlayer() - combat_attack_run notify done." );
		self.safetochangescript = 1;
		self animmode( "none", 0 );

		if ( !fixarmed )
		{
			return;
		}

		if ( !isalive( self ) )
		{
			return;
		}

		if ( !isdefined( self.r4id ) )
		{
			if ( !isdefined( level.r4nextid ) )
			{
				level.r4nextid = 0;
			}
			level.r4nextid = level.r4nextid + 1;
			self.r4id = level.r4nextid;
		}

		if ( !isdefined( self.enemy ) || !isplayer( self.enemy ) || !isalive( self.enemy ) )
		{
			println( "R4CBT >> SUMMARY id=" + self.r4id + " src=" + src + " passes=" + passes + " waits=" + waits + " reason=noenemy" );
			return;
		}

		d2 = distancesquared( self.origin, self.enemy.origin );
		if ( passes <= 12 )
		{
			println( "R4CBT >> id=" + self.r4id + " src=" + src + " pass=" + passes + " d2=" + d2 + " hp=" + self.enemy.health + " yaw=" + self.angles[ 1 ] + " dx=" + ( self.enemy.origin[ 0 ] - self.origin[ 0 ] ) + " dy=" + ( self.enemy.origin[ 1 ] - self.origin[ 1 ] ) + " dz=" + ( self.enemy.origin[ 2 ] - self.origin[ 2 ] ) );
		}
		if ( d2 >= 10000 )
		{
			println( "R4CBT >> SUMMARY id=" + self.r4id + " src=" + src + " passes=" + passes + " waits=" + waits + " reason=range" );
			return;
		}
		if ( passes >= 50 )
		{
			println( "R4CBT >> SUMMARY id=" + self.r4id + " src=" + src + " passes=" + passes + " waits=" + waits + " reason=cap" );
			return;
		}

		if ( getdvar( "r4bounce" ) == "1" )
		{
			self setanimstatefromasd( "zm_stop_attackidle" );
		}

		wait 0.05;

		turns = 0;
		while ( turns < 8 && isdefined( self.enemy ) && self shouldwaitincombatidle() )
		{
			turns = turns + 1;
			waits = waits + 1;
			wait 0.25;
		}

		if ( !isalive( self ) )
		{
			return;
		}
		if ( !isdefined( self.enemy ) || !isplayer( self.enemy ) || !isalive( self.enemy ) )
		{
			println( "R4CBT >> SUMMARY id=" + self.r4id + " src=" + src + " passes=" + passes + " waits=" + waits + " reason=noenemy" );
			return;
		}
		player = self.enemy;
		player setnextdogattackallowtime( 200 );

		if ( getdvar( "r4orient" ) != "0" )
		{
			self orientmode( "face enemy" );
		}

		self.r4pass = passes + 1;
		self.r4passtime = gettime();
	}
}

meleebiteattackplayer2( player )
{
	fn_orient = getfunction( "maps/mp/animscripts/utility", "set_orient_mode" );
	fn_dntft = getfunction( "maps/mp/animscripts/zm_shared", "donotetracksfortime" );
	fn_dntshared = getfunction( "maps/mp/animscripts/shared", "donotetracks" );

	attackrangebuffer = 30;
	while ( 1 )
	{
		if ( !isalive( self.enemy ) )
		{
			break;
		}

		meleerange = self.meleeattackdist + attackrangebuffer;

		if ( isdefined( player.syncedmeleetarget ) && player.syncedmeleetarget != self )
		{
			if ( checkendcombat( meleerange ) )
			{
				break;
			}
			else
			{
				combatidle();
				continue;
			}
		}

		if ( self shouldwaitincombatidle() )
		{
			combatidle();
			continue;
		}

		if ( isdefined( fn_orient ) )
		{
			self [[ fn_orient ]]( "face enemy" );
		}
		self animmode( "gravity" );
		self.safetochangescript = 0;

		player setnextdogattackallowtime( 200 );

		if ( dog_cant_kill_in_one_hit( player ) )
		{
			level.lastdogmeleeplayertime = gettime();
			level.dogmeleeplayercounter++;

			if ( use_low_attack() )
			{
				self animmode( "angle deltas" );
				self setanimstatefromasd( "zm_combat_attack_player_close_range" );
				domeleeafterwait( 0.1 );
				if ( isdefined( fn_dntft ) )
				{
					[[ fn_dntft ]]( 1.4, "attack_combat" );
				}
				self animmode( "gravity" );
			}
			else
			{
				attack_time = 1.2 + randomfloat( 0.4 );
				r4dbgprint( "dog_combat::meleeBiteAttackPlayer() - Setting  combat_run_attack" );
				self setanimstatefromasd( "zm_combat_attackidle" );
				domeleeafterwait( 0.1 );
				if ( isdefined( fn_dntft ) )
				{
					[[ fn_dntft ]]( attack_time, "attack_combat", ::handlemeleebiteattacknotetracks, player );
				}
				r4dbgprint( "dog_combat::meleeBiteAttackPlayer() - combat_attack_run notify done." );
			}
		}
		else
		{
			self thread dog_melee_death( player );
			player.attacked_by_dog = 1;
			self thread clear_player_attacked_by_dog_on_death( player );
			r4dbgprint( "dog_combat::meleeBiteAttackPlayer() - Setting  combat_attack_player" );
			self setanimstate( "combat_attack_player" );
			if ( isdefined( fn_dntshared ) )
			{
				self [[ fn_dntshared ]]( "done", ::handlemeleefinishattacknotetracks, player );
			}
			r4dbgprint( "dog_combat::meleeBiteAttackPlayer() - combat_attack_player notify done." );
			self notify( "dog_no_longer_melee_able" );
			self setcandamage( 1 );
			self unlink();
		}

		self.safetochangescript = 1;
		if ( checkendcombat( meleerange ) )
		{
			break;
		}
	}

	self.safetochangescript = 1;
	self animmode( "none" );
}

domeleeafterwait( time )
{
	self endon( "death" );
	wait( time );

	hitent = self melee();
	if ( isdefined( hitent ) )
	{
		if ( isplayer( hitent ) )
		{
			hitent shellshock( "dog_bite", 1 );
		}
	}
}

handlemeleebiteattacknotetracks2( note, player )
{
	if ( note == "dog_melee" )
	{
		self melee( anglestoforward( self.angles ) );
	}
}

handlemeleebiteattacknotetracks( note, player )
{
	switch ( note )
	{
		case "dog_melee":
			if ( !isdefined( level.dogmeleebiteattacktime ) )
			{
				level.dogmeleebiteattacktime = gettime() - level.dogmeleebiteattacktimestart;
				level.dogmeleebiteattacktime = level.dogmeleebiteattacktime + 50;
			}

			hp0 = 0;
			if ( r4armed() && isdefined( player ) && isplayer( player ) )
			{
				hp0 = player.health;
			}

			hitent = self melee( anglestoforward( self.angles ) );

			if ( !isdefined( level.r4melee_n ) )
			{
				level.r4melee_n = 0;
			}
			if ( r4armed() && level.r4melee_n < 40 )
			{
				level.r4melee_n = level.r4melee_n + 1;
				hit = 0;
				plr = 0;
				if ( isdefined( hitent ) )
				{
					hit = 1;
					if ( isplayer( hitent ) )
					{
						plr = 1;
					}
				}
				hp1 = hp0;
				if ( isdefined( hitent ) && isplayer( hitent ) )
				{
					hp1 = hitent.health;
				}
				p = 1;
				if ( isdefined( self.r4pass ) && isdefined( self.r4passtime ) && gettime() - self.r4passtime < 3000 )
				{
					p = self.r4pass;
				}
				println( "R4CBT >> MELEE p=" + p + " hit=" + hit + " isplayer=" + plr + " hp0=" + hp0 + " hp1=" + hp1 + " dmd=" + getdvar( "dog_MeleeDamage" ) + " yaw=" + self.angles[ 1 ] );
			}

			if ( isdefined( hitent ) )
			{
				if ( isplayer( hitent ) )
				{
					hitent shellshock( "dog_bite", 1 );
				}
			}
			else
			{
				if ( isdefined( level.dog_melee_miss ) )
				{
					self [[ level.dog_melee_miss ]]( player );
				}
			}
			break;

		case "stop_tracking":
			melee_time = 200;
			if ( !isdefined( level.dogmeleebiteattacktime ) )
			{
				level.dogmeleebiteattacktimestart = gettime();
			}
			else
			{
				melee_time = level.dogmeleebiteattacktime;
			}
			self thread orienttoplayerdeadreckoning( player, melee_time );
			break;
	}
}

handlemeleefinishattacknotetracks( note, player )
{
	switch ( note )
	{
		case "dog_melee":
			if ( !isdefined( level.dogmeleefinishattacktime ) )
			{
				level.dogmeleefinishattacktime = gettime() - level.dogmeleefinishattacktimestart;
				level.dogmeleefinishattacktime = level.dogmeleefinishattacktime + 50;
			}

			hitent = self melee( anglestoforward( self.angles ) );

			if ( isdefined( hitent ) && isalive( player ) )
			{
				if ( hitent == player )
				{
					break;
				}
			}
			else
			{
				attackmiss();
				return 1;
			}
			break;

		case "dog_early":
			self notify( "dog_early_notetrack" );
			r4dbgprint( "dog_combat::handleMeleeFinishAttackNoteTracks() - Setting  combat_attack_player_early" );
			self setanimstate( "combat_attack_player_early" );
			break;

		case "dog_lunge":
			thread set_melee_timer( player );
			r4dbgprint( "dog_combat::handleMeleeFinishAttackNoteTracks() - Setting  combat_attack_player_lunge" );
			self setanimstate( "combat_attack_player_lunge" );
			break;

		case "dogbite_damage":
			self thread killplayer( player );
			break;

		case "stop_tracking":
			melee_time = 200;
			if ( !isdefined( level.dogmeleefinishattacktime ) )
			{
				level.dogmeleefinishattacktimestart = gettime();
			}
			else
			{
				melee_time = level.dogmeleefinishattacktime;
			}
			self thread orienttoplayerdeadreckoning( player, melee_time );
			break;
	}
}

orienttoplayerdeadreckoning( player, time_till_bite )
{
	fn_orient = getfunction( "maps/mp/animscripts/utility", "set_orient_mode" );

	enemy_attack_current_origin = player.origin;
	enemy_attack_current_time = gettime();
	enemy_motion_time_delta = enemy_attack_current_time - self.enemy_attack_start_time;
	enemy_motion_direction = enemy_attack_current_origin - self.enemy_attack_start_origin;

	if ( enemy_motion_time_delta == 0 )
	{
		enemy_predicted_position = player.origin;
	}
	else
	{
		enemy_velocity = enemy_motion_direction / enemy_motion_time_delta;
		enemy_predicted_position = player.origin + ( enemy_velocity * time_till_bite );
	}

	if ( isdefined( fn_orient ) )
	{
		self [[ fn_orient ]]( "face point", enemy_predicted_position );
	}
}

checkendcombat( meleerange )
{
	if ( !isdefined( self.enemy ) )
	{
		return 0;
	}

	disttotargetsq = distancesquared( self.origin, self.enemy.origin );
	return ( disttotargetsq > meleerange * meleerange );
}

use_low_attack( player )
{
	height_diff = self.enemy_attack_start_origin[ 2 ] - self.origin[ 2 ];
	low_enough = 30.0;

	if ( height_diff < low_enough && self.enemy_attack_start_stance == "prone" )
	{
		return 1;
	}

	melee_origin = ( self.origin[ 0 ], self.origin[ 1 ], self.origin[ 2 ] + 65 );
	enemy_origin = ( self.enemy.origin[ 0 ], self.enemy.origin[ 1 ], self.enemy.origin[ 2 ] + 32 );

	if ( !bullettracepassed( melee_origin, enemy_origin, 0, self ) )
	{
		return 1;
	}

	return 0;
}

prepareattackplayer( player )
{
	level.dog_death_quote = &"SCRIPT_PLATFORM_DOG_DEATH_DO_NOTHING";
	distancetotarget = distance( self.origin, self.enemy.origin );
	targetheight = abs( self.enemy.origin[ 2 ] - self.origin[ 2 ] );

	self.enemy_attack_start_distance = distancetotarget;
	self.enemy_attack_start_origin = player.origin;
	self.enemy_attack_start_time = gettime();
	self.enemy_attack_start_stance = player getstance();
}

attackteleportthread( offset )
{
	self endon( "death" );
	self endon( "killanimscript" );

	reps = 5;
	increment = ( offset[ 0 ] / reps, offset[ 1 ] / reps, offset[ 2 ] / reps );

	for ( i = 0; i < reps; i++ )
	{
		self teleport( self.origin + increment );
		wait 0.05;
	}
}

player_attacked()
{
	return ( isalive( self ) && self meleebuttonpressed() );
}

set_melee_timer( player )
{
	wait 0.15;
	self.melee_able_timer = gettime();
}

clear_player_attacked_by_dog_on_death( player )
{
	self waittill( "death" );
	player.attacked_by_dog = undefined;
}

dog_cant_kill_in_one_hit( player )
{
	return 1;

	if ( isdefined( player.dogs_dont_instant_kill ) )
	{
		return 1;
	}

	if ( gettime() - level.lastdogmeleeplayertime > 8000 )
	{
		level.dogmeleeplayercounter = 0;
	}

	return ( level.dogmeleeplayercounter < level.dog_hits_before_kill && player.health > 25 );
}

dog_melee_death( player )
{
	self endon( "killanimscript" );
	self endon( "dog_no_longer_melee_able" );

	pressed = 0;
	press_time = anim.dog_presstime;

	self waittill( "dog_early_notetrack" );

	while ( player player_attacked() )
	{
		wait 0.05;
	}

	for ( ;; )
	{
		if ( !pressed )
		{
			if ( player player_attacked() )
			{
				pressed = 1;

				if ( isdefined( self.melee_able_timer ) && isalive( player ) )
				{
					if ( gettime() - self.melee_able_timer <= press_time )
					{
						player.player_view.custom_dog_save = "neck_snap";
						self notify( "melee_stop" );
						r4dbgprint( "dog_combat::dog_melee_death() - Setting  combat_player_neck_snap" );
						self setanimstate( "combat_player_neck_snap" );
						self waittillmatch( "dog_death", "done" );
						r4dbgprint( "dog_combat::dog_melee_death() - combat_player_neck_snap notify done." );
						self playsound( "aml_dog_neckbreak" );
						self setcandamage( 1 );
						self.a.nodeath = 1;
						dif = player.origin - self.origin;
						dif = ( dif[ 0 ], dif[ 1 ], 0 );
						self dodamage( self.health + 503, self geteye() - dif, player );
						self notify( "killanimscript" );
						return;
					}
					else
					{
						r4dbgprint( "dog_combat::dog_melee_death() - Setting  combat_player_neck_snap" );
						self setanimstate( "combat_attack_player" );
						level.dog_death_quote = &"SCRIPT_PLATFORM_DOG_DEATH_TOO_LATE";
						return;
					}
				}
				else
				{
					level.dog_death_quote = &"SCRIPT_PLATFORM_DOG_DEATH_TOO_SOON";
					r4dbgprint( "dog_combat::dog_melee_death() - Setting  combat_player_neck_miss" );
					self setanimstate( "combat_player_neck_miss" );
					return;
				}
			}
		}
		else
		{
			if ( !player player_attacked() )
			{
				pressed = 0;
			}
		}

		wait 0.05;
	}
}

attackmiss()
{
	fn_dntshared = getfunction( "maps/mp/animscripts/shared", "donotetracks" );
	fn_look = getfunction( "maps/mp/animscripts/dog_stop", "lookattarget" );

	if ( isdefined( self.enemy ) )
	{
		forward = anglestoforward( self.angles );
		dirtoenemy = self.enemy.origin - ( self.origin + vectorscale( forward, 50 ) );

		if ( vectordot( dirtoenemy, forward ) > 0 )
		{
			r4dbgprint( "dog_combat::attackMiss() - Setting  combat_attack_miss" );
			self setanimstate( "combat_attack_miss" );
			if ( isdefined( fn_look ) )
			{
				self thread [[ fn_look ]]( "normal" );
			}
		}
		else
		{
			self.skipstartmove = 1;
			self thread attackmisstracktargetthread();

			if ( ( dirtoenemy[ 0 ] * forward[ 1 ] ) - ( dirtoenemy[ 1 ] * forward[ 0 ] ) > 0 )
			{
				r4dbgprint( "dog_combat::attackMiss() - Setting  combat_attack_miss_right" );
				self setanimstate( "combat_attack_miss_right" );
			}
			else
			{
				r4dbgprint( "dog_combat::attackMiss() - Setting  combat_attack_miss_left" );
				self setanimstate( "combat_attack_miss_left" );
			}
		}
	}
	else
	{
		r4dbgprint( "dog_combat::attackMiss() - Setting  combat_attack_miss" );
		self setanimstate( "combat_attack_miss" );
	}

	if ( isdefined( fn_dntshared ) )
	{
		self [[ fn_dntshared ]]( "done" );
	}
	r4dbgprint( "dog_combat::attackMiss() - attackMiss notify done." );
	self notify( "stop tracking" );
	r4dbgprint( "dog_combat::attackMiss() - Stopped tracking" );
}

attackmisstracktargetthread()
{
	fn_orient = getfunction( "maps/mp/animscripts/utility", "set_orient_mode" );

	self endon( "killanimscript" );
	wait 0.6;
	if ( isdefined( fn_orient ) )
	{
		self [[ fn_orient ]]( "face enemy" );
	}
}

killplayer( player )
{
	self endon( "pvd_melee_interrupted" );

	player.specialdeath = 1;
	player setcandamage( 1 );
	wait 1;
	damage = player.health + 1;

	if ( !isalive( player ) )
	{
		return;
	}
}

r4dbgprint( msg )
{
	f = getfunction( "maps/mp/animscripts/utility", "debug_anim_print" );
	if ( isdefined( f ) )
	{
		[[ f ]]( msg );
	}
}

r4armed()
{
	if ( !isdefined( level.r4cbt_live ) )
	{
		level.r4cbt_live = 1;
		println( "R4CBT >> raw zm_dog_combat live (fix=" + getdvar( "r4fix" ) + " map=" + getdvar( "mapname" ) + ")" );
	}

	if ( getdvar( "r4fix" ) == "0" )
	{
		return 0;
	}

	m = getdvar( "mapname" );
	if ( m == "zm_sumpf" || m == "zm_factory" || m == "zm_moon" )
	{
		return 1;
	}

	return 0;
}
