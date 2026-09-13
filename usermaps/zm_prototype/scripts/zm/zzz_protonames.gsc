main()
{
	mn = getdvar( "mapname" );
	if ( mn != "zm_prototype" && mn != "zm_factory" )
		return;

	replaceFunc( GetFunction( "maps/mp/zombies/_zm_weapons", "get_weapon_hint" ), ::proto_get_weapon_hint, -1 );
	println( "PROTONAMES >> get_weapon_hint replaced" );
}

proto_get_weapon_hint( weapon_name )
{
	if ( weapon_name == "saritch_zm" || weapon_name == "saritch_upgraded_zm" )
		return &"ZM_PROTO_WB_SMR";

	if ( weapon_name == "judge_zm" || weapon_name == "judge_upgraded_zm" )
		return &"ZM_PROTO_WB_EXEC";

	return level.zombie_weapons[ weapon_name ].hint;
}
