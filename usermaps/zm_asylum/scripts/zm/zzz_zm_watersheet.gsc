main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_asylum" )
	{
		return;
	}
	level thread wshim_arm();
}

wshim_arm()
{
	trigs = getentarray( "waterfall", "targetname" );
	if ( !isdefined( trigs ) || trigs.size == 0 )
	{
		println( "WATERSHEET >> no waterfall triggers - inert" );
		return;
	}
	level.zzz_wshim_first = 0;
	for ( i = 0; i < trigs.size; i++ )
	{
		trigs[ i ] thread wshim_watch();
	}
	println( "WATERSHEET >> armed (" + trigs.size + " waterfall triggers)" );
}

wshim_watch()
{
	while ( 1 )
	{
		self waittill( "trigger", who );
		if ( isdefined( who ) && isdefined( who.sessionstate ) && who.sessionstate == "playing" )
		{
			who thread wshim_apply();
		}
		wait 0.1;
	}
}

wshim_apply()
{
	self notify( "zzz_wshim_refresh" );
	self endon( "zzz_wshim_refresh" );
	self endon( "disconnect" );
	self setwaterdrops( 1 );
	if ( level.zzz_wshim_first == 0 )
	{
		level.zzz_wshim_first = 1;
		println( "WATERSHEET >> first apply" );
	}
	wait 3;
	self setwaterdrops( 0 );
}
