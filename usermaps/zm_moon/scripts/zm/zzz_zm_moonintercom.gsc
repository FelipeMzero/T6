main() {}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
		return;

	fp = GetFunction( "maps/mp/zm_moon_amb", "do_player_playvox_custom" );

	if ( !isdefined( fp ) )
	{
		println( "MOONINTERCOM >> do_player_playvox_custom not found - suit radio stays off" );
		return;
	}

	level._audio_custom_player_playvox = fp;
	println( "MOONINTERCOM >> suit radio armed" );
}
