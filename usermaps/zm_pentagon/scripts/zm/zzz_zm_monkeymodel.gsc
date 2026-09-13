main()
{
}

init()
{
	m = getdvar( "mapname" );
	if ( m != "zm_prototype" && m != "zm_theater" && m != "zm_sumpf" && m != "zm_factory" && m != "zm_pentagon" && m != "zm_temple" )
	{
		return;
	}
	level thread monkey_model_fix();
}

monkey_model_fix()
{
	level.legacy_cymbal_monkey = 1;
	level.cymbal_monkey_model = "weapon_zombie_monkey_bomb";
	println( "MONKEYFIX >> armed: cymbal_monkey_model=weapon_zombie_monkey_bomb legacy=1" );
	for ( i = 0; i < 600; i++ )
	{
		level.cymbal_monkey_model = "weapon_zombie_monkey_bomb";
		wait 0.05;
	}
	println( "MONKEYFIX >> lock loop done, cymbal_monkey_model=" + level.cymbal_monkey_model );
}
