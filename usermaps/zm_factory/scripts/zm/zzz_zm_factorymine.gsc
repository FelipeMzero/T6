main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_factory" )
	{
		return;
	}
	level thread factorymine_register();
}

factorymine_register()
{
	for ( t = 0; t < 1200; t++ )
	{
		if ( isdefined( level.zombie_placeable_mine_list ) )
		{
			break;
		}
		wait 0.05;
	}
	if ( !isdefined( level.zombie_placeable_mine_list ) )
	{
		println( "FACTORYMINE >> level.zombie_placeable_mine_list never appeared - inert" );
		return;
	}
	if ( isdefined( level.zombie_placeable_mine_list[ "claymore_zm" ] ) )
	{
		println( "FACTORYMINE >> claymore_zm already registered - inert" );
		return;
	}
	reg = getfunction( "maps/mp/zombies/_zm_utility", "register_placeable_mine_for_level" );
	if ( isdefined( reg ) )
	{
		[[ reg ]]( "claymore_zm" );
	}
	else
	{
		level.zombie_placeable_mine_list[ "claymore_zm" ] = "claymore_zm";
	}
	println( "FACTORYMINE >> claymore_zm registered as a placeable mine (was mine_bouncing_betty only)" );
}
