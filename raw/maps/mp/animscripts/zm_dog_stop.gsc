main()
{
	if ( !isdefined( level.r4stop_live ) )
	{
		level.r4stop_live = 1;
		println( "R4STOP >> raw override live (fix=" + getdvar( "r4fix" ) + ")" );
	}

	fn_print = getfunction( "maps/mp/animscripts/utility", "debug_anim_print" );
	fn_orient = getfunction( "maps/mp/animscripts/utility", "set_orient_mode" );
	fn_dnt = getfunction( "maps/mp/animscripts/zm_shared", "donotetracks" );
	fn_dntft = getfunction( "maps/mp/animscripts/zm_shared", "donotetracksfortime" );

	fixarmed = 0;
	if ( getdvar( "r4fix" ) != "0" )
	{
		m = getdvar( "mapname" );
		if ( m == "zm_sumpf" || m == "zm_factory" || m == "zm_moon" )
		{
			fixarmed = 1;
		}
	}

	if ( isdefined( fn_print ) )
	{
		[[ fn_print ]]( "dog_stop::main()" );
	}
	self endon( "killanimscript" );
	self setaimanimweights( 0, 0 );
	self thread lookattarget( "attackIdle" );

	while ( 1 )
	{
		if ( shouldattackidle() )
		{
			self randomattackidle();
			if ( fixarmed && isdefined( fn_dntft ) )
			{
				[[ fn_dntft ]]( 1.0, "attack_idle", ::dogidlenotetracks );
			}
			else if ( isdefined( fn_dnt ) )
			{
				[[ fn_dnt ]]( "attack_idle", ::dogidlenotetracks );
			}
			else
			{
				wait 0.2;
			}
		}
		else
		{
			if ( isdefined( fn_orient ) )
			{
				self [[ fn_orient ]]( "face current" );
			}
			if ( isdefined( fn_print ) )
			{
				[[ fn_print ]]( "dog_stop::main() - Setting stop_idle" );
			}
			self notify( "stop tracking" );
			self setaimanimweights( 0, 0 );
			self setanimstatefromasd( "zm_stop_idle" );
			if ( isdefined( fn_dntft ) )
			{
				[[ fn_dntft ]]( 0.2, "stop_idle", ::dogidlenotetracks );
			}
			else
			{
				wait 0.2;
			}
			self thread lookattarget( "attackIdle" );
		}

		if ( isdefined( fn_print ) )
		{
			[[ fn_print ]]( "dog_stop::main() - stop idle loop notify done." );
		}
	}
}

dogidlenotetracks( note )
{
	if ( note == "breathe_fire" )
	{
		if ( isdefined( level._effect[ "dog_breath" ] ) )
		{
			self.breath_fx = spawn( "script_model", self gettagorigin( "TAG_MOUTH_FX" ) );
			self.breath_fx.angles = self gettagangles( "TAG_MOUTH_FX" );
			self.breath_fx setmodel( "tag_origin" );
			self.breath_fx linkto( self, "TAG_MOUTH_FX" );
			playfxontag( level._effect[ "dog_breath" ], self.breath_fx, "tag_origin" );
		}
	}
}

isfacingenemy( tolerancecosangle )
{
	vectoenemy = self.enemy.origin - self.origin;
	disttoenemy = length( vectoenemy );

	if ( disttoenemy < 1 )
	{
		return 1;
	}

	forward = anglestoforward( self.angles );

	val1 = ( forward[ 0 ] * vectoenemy[ 0 ] ) + ( forward[ 1 ] * vectoenemy[ 1 ] );
	val2 = ( ( forward[ 0 ] * vectoenemy[ 0 ] ) + ( forward[ 1 ] * vectoenemy[ 1 ] ) ) / disttoenemy;

	return ( ( forward[ 0 ] * vectoenemy[ 0 ] ) + ( forward[ 1 ] * vectoenemy[ 1 ] ) ) / disttoenemy > tolerancecosangle;
}

randomattackidle()
{
	fn_print = getfunction( "maps/mp/animscripts/utility", "debug_anim_print" );
	fn_orient = getfunction( "maps/mp/animscripts/utility", "set_orient_mode" );

	if ( isfacingenemy( -0.5 ) )
	{
		if ( isdefined( fn_orient ) )
		{
			self [[ fn_orient ]]( "face current" );
		}
	}
	else
	{
		if ( isdefined( fn_orient ) )
		{
			self [[ fn_orient ]]( "face enemy" );
		}
	}

	if ( getdvar( "r4fix" ) != "0" )
	{
		m = getdvar( "mapname" );
		if ( m == "zm_sumpf" || m == "zm_factory" || m == "zm_moon" )
		{
			if ( isdefined( self.enemy ) && isplayer( self.enemy ) && isalive( self.enemy ) && distancesquared( self.origin, self.enemy.origin ) < 10000 )
			{
				f = getfunction( "maps/mp/animscripts/zm_dog_combat", "meleebiteattackplayer" );
				if ( isdefined( f ) )
				{
					if ( !isdefined( level.r4nextid ) )
					{
						level.r4nextid = 0;
					}
					if ( !isdefined( self.r4id ) )
					{
						level.r4nextid = level.r4nextid + 1;
						self.r4id = level.r4nextid;
					}
					println( "R4ENTER >> id=" + self.r4id + " d2=" + distancesquared( self.origin, self.enemy.origin ) );
					self notify( "dog_combat" );
					passes = 0;
					while ( passes < 50 && isdefined( self.enemy ) && isplayer( self.enemy ) && isalive( self.enemy ) && distancesquared( self.origin, self.enemy.origin ) < 10000 )
					{
						passes = passes + 1;
						self [[ f ]]( self.enemy );
						if ( passes <= 12 )
						{
							println( "R4FIRE >> id=" + self.r4id + " pass=" + passes );
						}
						self setanimstatefromasd( "zm_stop_attackidle" );
						wait 0.1;
					}
					capped = 0;
					if ( passes >= 50 )
					{
						capped = 1;
					}
					println( "R4STATE >> SUMMARY id=" + self.r4id + " passes=" + passes + " capped=" + capped );
					return;
				}
			}
		}
	}

	if ( should_growl() )
	{
		if ( isdefined( fn_print ) )
		{
			[[ fn_print ]]( "dog_stop::main() - Setting stop_attackidle_growl" );
		}
		self setanimstatefromasd( "zm_stop_attackidle_growl" );
		return;
	}

	idlechance = 33;
	barkchance = 66;

	if ( isdefined( self.mode ) )
	{
		if ( self.mode == "growl" )
		{
			idlechance = 15;
			barkchance = 30;
		}
		else if ( self.mode == "bark" )
		{
			idlechance = 15;
			barkchance = 85;
		}
	}

	rand = randomint( 100 );

	if ( rand < idlechance )
	{
		if ( isdefined( fn_print ) )
		{
			[[ fn_print ]]( "dog_stop::main() - Setting stop_attackidle" );
		}
		self setanimstatefromasd( "zm_stop_attackidle" );
	}
	else if ( rand < barkchance )
	{
		if ( isdefined( fn_print ) )
		{
			[[ fn_print ]]( "dog_stop::main() - Setting stop_attackidle_bark " );
		}
		self setanimstatefromasd( "zm_stop_attackidle_bark" );
	}
	else
	{
		if ( isdefined( fn_print ) )
		{
			[[ fn_print ]]( "dog_stop::main() - Setting stop_attackidle_growl " );
		}
		self setanimstatefromasd( "zm_stop_attackidle_growl" );
	}
}

shouldattackidle()
{
	return ( isdefined( self.enemy ) && isalive( self.enemy ) && distancesquared( self.origin, self.enemy.origin ) < 1000000 );
}

should_growl()
{
	if ( isdefined( self.script_growl ) )
	{
		return 1;
	}

	if ( !isalive( self.enemy ) )
	{
		return 1;
	}

	return !( self cansee( self.enemy ) );
}

lookattarget( lookposeset )
{
	self endon( "killanimscript" );
	self endon( "stop tracking" );

	fn_print = getfunction( "maps/mp/animscripts/utility", "debug_anim_print" );
	fn_saw = getfunction( "maps/mp/animscripts/shared", "setanimaimweight" );
	fn_track = getfunction( "maps/mp/animscripts/shared", "trackloop" );

	if ( isdefined( fn_print ) )
	{
		[[ fn_print ]]( "dog_stop::lookAtTarget() - Starting look at " + lookposeset );
	}

	self.rightaimlimit = 90;
	self.leftaimlimit = -90;
	self.upaimlimit = 45;
	self.downaimlimit = -45;

	if ( isdefined( fn_saw ) )
	{
		self [[ fn_saw ]]( 1, 0.2 );
	}
	if ( isdefined( fn_track ) )
	{
		self [[ fn_track ]]();
	}
}
