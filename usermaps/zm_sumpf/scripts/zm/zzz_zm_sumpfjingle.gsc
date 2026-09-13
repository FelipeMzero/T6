main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_sumpf" )
	{
		return;
	}
	level thread sumpfjingle_install();
}

sumpfjingle_install()
{
	for ( t = 0; t < 1200; t++ )
	{
		if ( isdefined( level.sndperksacolajingleoverride ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.sndperksacolajingleoverride ) )
	{
		println( "SUMPFJINGLE >> level.sndPerksacolaJingleOverride never appeared - inert" );
		return;
	}
	level.sndperksacolajingleoverride = ::sumpfjingle_play;
	println( "SUMPFJINGLE >> jingle override replaced: purchases play the sting" );
	level thread sumpfjingle_hold();
}

sumpfjingle_hold()
{
	println( "SUMPFJINGLE >> hold armed (re-asserted every 0.5 s)" );
	for ( ;; )
	{
		wait 0.5;
		level.sndperksacolajingleoverride = ::sumpfjingle_play;
	}
}

sumpfjingle_play()
{
	label = "undefined";
	if ( isdefined( self.script_label ) )
	{
		label = self.script_label;
	}
	println( "SUMPFJINGLE >> called label=" + label );
	if ( isdefined( self.perk_is_hidden ) && self.perk_is_hidden )
	{
		return;
	}
	perksacola = self.script_label;
	if ( !isdefined( perksacola ) )
	{
		perksacola = "mus_perks_packa_sting";
	}
	playsoundatposition( "evt_electrical_surge", self.origin );
	if ( !isdefined( self.jingle_is_playing ) )
	{
		self.jingle_is_playing = 0;
	}
	if ( self.jingle_is_playing == 0 && level.music_override == false )
	{
		self.jingle_is_playing = 1;
		println( "SUMPFJINGLE >> playing " + perksacola );
		self playsoundontag( perksacola, "tag_origin", "sound_done" );
		if ( issubstr( perksacola, "sting" ) )
		{
			wait 10;
		}
		else if ( isdefined( self.longjinglewait ) )
		{
			wait 60;
		}
		else
		{
			wait 30;
		}
		self.jingle_is_playing = 0;
	}
}
