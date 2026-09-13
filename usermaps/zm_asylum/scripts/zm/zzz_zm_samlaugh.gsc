main()
{
}

init()
{
	level thread samlaugh_assert();
}

samlaugh_assert()
{
	for ( t = 0; t < 1200; t++ )
	{
		if ( isdefined( level.zmb_laugh_alias ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zmb_laugh_alias ) )
	{
		println( "SAMLAUGH >> level.zmb_laugh_alias never appeared - inert" );
		return;
	}
	alias = "zmb_laugh_child";
	if ( soundexists( "zmb_laugh_child_box" ) )
	{
		alias = "zmb_laugh_child_box";
	}
	else if ( !soundexists( "zmb_laugh_child" ) )
	{
		println( "SAMLAUGH >> zmb_laugh_child not in any mounted bank - inert" );
		return;
	}
	was = level.zmb_laugh_alias;
	for ( i = 0; i < 20; i++ )
	{
		level.zmb_laugh_alias = alias;
		if ( i == 0 )
		{
			println( "SAMLAUGH >> zmb_laugh_alias " + was + " -> " + alias );
		}
		wait 3;
	}
}
