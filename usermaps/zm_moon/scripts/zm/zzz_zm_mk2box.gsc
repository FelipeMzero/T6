main()
{
}

init()
{
	if ( isdefined( level.zombie_weapons ) && isdefined( level.zombie_weapons[ "raygun_mark2_zm" ] ) )
	{
		println( "MK2BOX >> raygun_mark2_zm already registered - inert" );
		return;
	}
	inc = getfunction( "maps/mp/zombies/_zm_utility", "include_weapon" );
	add = getfunction( "maps/mp/zombies/_zm_weapons", "add_zombie_weapon" );
	if ( !isdefined( inc ) || !isdefined( add ) )
	{
		println( "MK2BOX >> getfunction FAILED (include_weapon / add_zombie_weapon) - inert" );
		return;
	}
	[[ inc ]]( "raygun_mark2_zm", true );
	[[ inc ]]( "raygun_mark2_upgraded_zm", false );
	[[ add ]]( "raygun_mark2_zm", "raygun_mark2_upgraded_zm", &"ZOMBIE_WEAPON_RAYGUN_MARK2", 10000, "raygun", "", undefined );
	println( "MK2BOX >> raygun_mark2_zm registered (box, 10000) and included" );
}
