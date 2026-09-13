main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	level thread a51_perks_refire();
}

a51_perks_refire()
{
	wait 1;
	machine = getentarray( "vending_sleight", "targetname" );
	for ( i = 0; i < machine.size; i++ )
	{
		machine[i] setmodel( "zombie_vending_sleight_on" );
	}
	level notify( "specialty_fastreload_power_on" );
	machine2 = getentarray( "vending_jugg", "targetname" );
	for ( i = 0; i < machine2.size; i++ )
	{
		machine2[i] setmodel( "zombie_vending_jugg_on" );
	}
	level notify( "specialty_armorvest_power_on" );
	println( "MOONA51PERKS >> refired sleight " + machine.size + " jugg " + machine2.size );
}
