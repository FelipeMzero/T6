main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_temple" )
	{
		return;
	}
	println( "TEMPLESLIDE >> pre wishspeed='" + getdvar( "player_sliding_wishspeed" ) + "' friction='" + getdvar( "player_sliding_friction" ) + "' velocity_cap='" + getdvar( "player_sliding_velocity_cap" ) + "'" );
	println( "TEMPLESLIDE >> pre bg_fallDamageMinHeight='" + getdvar( "bg_fallDamageMinHeight" ) + "' bg_fallDamageMaxHeight='" + getdvar( "bg_fallDamageMaxHeight" ) + "'" );
	setdvar( "player_sliding_wishspeed", "563" );
	setdvar( "player_sliding_friction", "1.5" );
	println( "TEMPLESLIDE >> post wishspeed='" + getdvar( "player_sliding_wishspeed" ) + "' friction='" + getdvar( "player_sliding_friction" ) + "'" );
}
