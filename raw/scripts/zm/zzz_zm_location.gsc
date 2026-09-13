main()
{
	if ( getdvar( "mapname" ) == "zm_prototype" )
	{
		setdvar( "ui_zm_mapstartlocation", "default" );
		println( "ZMLOC >> zm_prototype start location asserted to 'default'" );
	}
}
