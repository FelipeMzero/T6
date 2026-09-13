main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_moon" )
	{
		return;
	}
	setdvar( "bg_fixframeratedependentphysics", "1" );
	println( "MOONGRAVFIX >> bg_fixframeratedependentphysics='" + getdvar( "bg_fixframeratedependentphysics" ) + "'" );
}
