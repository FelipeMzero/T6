main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_asylum" )
	{
		return;
	}
	level thread boxthunder_apply();
}

boxthunder_apply()
{
	for ( t = 0; t < 600; t++ )
	{
		if ( isdefined( level.zombie_weapons ) && isdefined( level.zombie_weapons[ "thundergun_zm" ] ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zombie_weapons ) || !isdefined( level.zombie_weapons[ "thundergun_zm" ] ) )
	{
		println( "BOXTHUNDER >> thundergun_zm never registered - inert" );
		return;
	}
	was = "undefined";
	if ( isdefined( level.zombie_weapons[ "thundergun_zm" ].is_in_box ) )
	{
		was = "" + level.zombie_weapons[ "thundergun_zm" ].is_in_box;
	}
	level.zombie_weapons[ "thundergun_zm" ].is_in_box = 0;
	println( "BOXTHUNDER >> thundergun_zm is_in_box " + was + " -> 0" );
}
