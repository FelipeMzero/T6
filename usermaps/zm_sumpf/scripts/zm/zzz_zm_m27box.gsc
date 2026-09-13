main()
{
}

init()
{
	if ( isdefined( level.zombie_weapons ) && isdefined( level.zombie_weapons[ "hk416_zm" ] ) )
	{
		println( "M27BOX >> hk416_zm already registered - inert" );
		return;
	}
	inc = getfunction( "maps/mp/zombies/_zm_utility", "include_weapon" );
	add = getfunction( "maps/mp/zombies/_zm_weapons", "add_zombie_weapon" );
	if ( !isdefined( inc ) || !isdefined( add ) )
	{
		println( "M27BOX >> getfunction FAILED (include_weapon / add_zombie_weapon) - inert" );
		return;
	}
	[[ inc ]]( "hk416_zm", true );
	[[ inc ]]( "hk416_upgraded_zm", false );
	[[ add ]]( "hk416_zm", "hk416_upgraded_zm", &"ZOMBIE_WEAPON_HK416", 50, "assault", "", undefined );
	println( "M27BOX >> hk416_zm registered (box) and included" );
}
