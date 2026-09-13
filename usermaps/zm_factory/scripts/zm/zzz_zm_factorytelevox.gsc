main()
{
	if ( getdvar( "mapname" ) != "zm_factory" )
	{
		return;
	}
	fp = GetFunction( "maps/mp/zm_factory_teleporter", "teleporter_vo_play" );
	if ( isdefined( fp ) )
	{
		replaceFunc( fp, ::sf2_teleporter_vo_play, -1 );
		println( "TELEVOX >> teleporter_vo_play replaced (BO1 body)" );
	}
	else
	{
		println( "TELEVOX >> teleporter_vo_play NOT FOUND" );
	}
}

init()
{
}

sf2_teleporter_vo_play( vox_type, pre_wait )
{
	if ( !isdefined( pre_wait ) )
	{
		pre_wait = 0;
	}
	wait pre_wait;
	fd = GetFunction( "maps/mp/zombies/_zm_audio", "create_and_play_dialog" );
	if ( isdefined( fd ) )
	{
		self [[ fd ]]( "level", vox_type );
	}
}
