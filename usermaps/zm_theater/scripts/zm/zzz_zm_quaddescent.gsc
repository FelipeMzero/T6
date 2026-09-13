main()
{
}

init()
{
	if ( getdvar( "mapname" ) != "zm_theater" )
	{
		return;
	}
	if ( getdvar( "qdesc_hug" ) == "" )
	{
		setdvar( "qdesc_hug", "0" );
	}
	if ( getdvar( "qdesc_reserve" ) == "" )
	{
		setdvar( "qdesc_reserve", "1" );
	}
	level thread quaddescent_install();
}

quaddescent_install()
{
	level.zzz_qdesc_dosimple = getfunction( "maps/mp/animscripts/traverse/zm_shared", "dosimpletraverse" );
	if ( !isdefined( level.zzz_qdesc_dosimple ) )
	{
		println( "QUADDESC >> zm_shared::dosimpletraverse NOT FOUND - inert, nothing replaced" );
		return;
	}
	level.zzz_qdesc_prints = 0;
	qdesc_build_floor_table();
	installed = 0;
	f = getfunction( "maps/mp/animscripts/traverse/zm_wall_crawl_drop", "main" );
	if ( isdefined( f ) )
	{
		replaceFunc( f, ::qdesc_drop, -1 );
		installed++;
	}
	f = getfunction( "maps/mp/animscripts/traverse/zm_wall_crawl_drop_quick", "main" );
	if ( isdefined( f ) )
	{
		replaceFunc( f, ::qdesc_quick, -1 );
		installed++;
	}
	println( "QUADDESC >> armed v2.5 - " + installed + "/2 wall-crawl mains replaced (pre-intro hug " + getdvar( "qdesc_hug" ) + " + reserve " + getdvar( "qdesc_reserve" ) + ")" );
}

qdesc_build_floor_table()
{
	level.zzz_qdesc_nodes = [];
	level.zzz_qdesc_nodes[ 0 ] = ( -595, 568, 864 );
	level.zzz_qdesc_nodes[ 1 ] = ( -595, 287, 864 );
	level.zzz_qdesc_nodes[ 2 ] = ( 593, -22.5, 864 );
	level.zzz_qdesc_nodes[ 3 ] = ( 592, 913, 864 );
	level.zzz_qdesc_nodes[ 4 ] = ( -595, 893, 864 );
	level.zzz_qdesc_nodes[ 5 ] = ( -164.3, -921.7, 918 );
	level.zzz_qdesc_nodes[ 6 ] = ( 234.6, -1140.9, 918 );
	level.zzz_qdesc_nodes[ 7 ] = ( 90.8, -1330.8, 918 );
	level.zzz_qdesc_nodes[ 8 ] = ( -125.1, 1738.6, 820 );
	level.zzz_qdesc_nodes[ 9 ] = ( 1726.6, 340.1, 835 );
	level.zzz_qdesc_nodes[ 10 ] = ( 1317.9, 600.6, 884 );
	level.zzz_qdesc_nodes[ 11 ] = ( -234.6, -985.1, 962 );
	level.zzz_qdesc_floors = [];
	level.zzz_qdesc_floors[ 0 ] = 65;
	level.zzz_qdesc_floors[ 1 ] = 125;
	level.zzz_qdesc_floors[ 2 ] = 204;
	level.zzz_qdesc_floors[ 3 ] = 188;
	level.zzz_qdesc_floors[ 4 ] = 211;
	level.zzz_qdesc_floors[ 5 ] = 142;
	level.zzz_qdesc_floors[ 6 ] = 142;
	level.zzz_qdesc_floors[ 7 ] = 142;
	level.zzz_qdesc_floors[ 8 ] = 44;
	level.zzz_qdesc_floors[ 9 ] = 59;
	level.zzz_qdesc_floors[ 10 ] = 91;
	level.zzz_qdesc_floors[ 11 ] = 186;
	level.zzz_qdesc_out = [];
	level.zzz_qdesc_out[ 0 ] = ( -1, 0, 0 );
	level.zzz_qdesc_out[ 1 ] = ( -1, 0, 0 );
	level.zzz_qdesc_out[ 2 ] = ( 1, 0, 0 );
	level.zzz_qdesc_out[ 3 ] = ( 1, 0, 0 );
	level.zzz_qdesc_out[ 4 ] = ( -1, 0, 0 );
	level.zzz_qdesc_out[ 5 ] = ( 0, 1, 0 );
	level.zzz_qdesc_out[ 6 ] = ( 1, 0, 0 );
	level.zzz_qdesc_out[ 7 ] = ( 0, -1, 0 );
	level.zzz_qdesc_out[ 8 ] = ( 0, 1, 0 );
	level.zzz_qdesc_out[ 9 ] = ( 0, 0, 0 );
	level.zzz_qdesc_out[ 10 ] = ( 0, 0, 0 );
	level.zzz_qdesc_out[ 11 ] = ( -1, 0, 0 );
}

qdesc_node_index( x0, y0 )
{
	for ( i = 0; i < 12; i++ )
	{
		dx = level.zzz_qdesc_nodes[ i ][ 0 ] - x0;
		dy = level.zzz_qdesc_nodes[ i ][ 1 ] - y0;
		if ( ( dx * dx + dy * dy ) < 256 )
		{
			return i;
		}
	}
	return -1;
}

qdesc_drop()
{
	if ( self.type == "zombie" || self.type == "zombie_dog" )
	{
		if ( isdefined( self.animname ) && self.animname == "quad_zombie" )
		{
			self qdesc_sequence( "zombie_wall_crawl_drop" );
			return;
		}
		self [[ level.zzz_qdesc_dosimple ]]( "zombie_wall_crawl_drop" );
		return;
	}
	if ( isdefined( self.zombie_move_speed ) && self.zombie_move_speed == "walk" )
	{
		self [[ level.zzz_qdesc_dosimple ]]( "zombie_wall_crawl_drop_walk" );
		return;
	}
	self [[ level.zzz_qdesc_dosimple ]]( "zombie_wall_crawl_drop_run" );
}

qdesc_quick()
{
	if ( isdefined( self.animname ) && self.animname == "quad_zombie" )
	{
		self qdesc_sequence( "zombie_wall_crawl_drop_quick" );
		return;
	}
	self [[ level.zzz_qdesc_dosimple ]]( "zombie_wall_crawl_drop_quick" );
}

qdesc_clamp( fz )
{
	if ( !isdefined( self ) || !isdefined( self.origin ) )
	{
		return;
	}
	if ( isdefined( fz ) && self.origin[ 2 ] < fz )
	{
		self setorigin( ( self.origin[ 0 ], self.origin[ 1 ], fz ) );
	}
}

qdesc_cut( t )
{
	self endon( "death" );
	self endon( "zzz_qdesc_phase_done" );
	wait t;
	self notify( "traverse_anim" );
}

qdesc_sequence( introalias )
{
	nx = 0;
	ny = 0;
	nyaw = 0;
	if ( isdefined( self.traversestartnode ) )
	{
		nx = self.traversestartnode.origin[ 0 ];
		ny = self.traversestartnode.origin[ 1 ];
		nyaw = self.traversestartnode.angles[ 1 ];
	}
	x0 = self.origin[ 0 ];
	y0 = self.origin[ 1 ];
	z0 = self.origin[ 2 ];
	idx = qdesc_node_index( x0, y0 );
	fz = undefined;
	if ( idx >= 0 )
	{
		fz = level.zzz_qdesc_floors[ idx ];
	}
	if ( idx >= 0 )
	{
		hug = int( getdvar( "qdesc_hug" ) );
		if ( hug > 0 )
		{
			out = level.zzz_qdesc_out[ idx ];
			self setorigin( ( self.origin[ 0 ] - out[ 0 ] * hug, self.origin[ 1 ] - out[ 1 ] * hug, self.origin[ 2 ] ) );
			if ( level.zzz_qdesc_prints < 30 )
			{
				println( "QUADDESC >> hug " + hug + " read-back (" + self.origin[ 0 ] + "," + self.origin[ 1 ] + ") vs stand (" + x0 + "," + y0 + ")" );
			}
		}
	}
	self [[ level.zzz_qdesc_dosimple ]]( introalias );
	self qdesc_clamp( fz );
	x1 = self.origin[ 0 ];
	y1 = self.origin[ 1 ];
	z1 = self.origin[ 2 ];

	if ( isdefined( fz ) && ( self.origin[ 2 ] - fz ) > 90 )
	{
		reserve = int( getdvar( "qdesc_reserve" ) );
		frac = ( self.origin[ 2 ] - fz - reserve ) / 400.4;
		if ( frac < 0.97 )
		{
			if ( frac < 0.1 )
			{
				frac = 0.1;
			}
			self thread qdesc_cut( frac * 6.367 );
		}
		self [[ level.zzz_qdesc_dosimple ]]( "zombie_wall_crawl_loop" );
		self notify( "zzz_qdesc_phase_done" );
		self qdesc_clamp( fz );
	}
	x2 = self.origin[ 0 ];
	y2 = self.origin[ 1 ];
	z2 = self.origin[ 2 ];

	if ( !isdefined( fz ) || ( self.origin[ 2 ] - fz ) > 12 )
	{
		self [[ level.zzz_qdesc_dosimple ]]( "zombie_wall_crawl_jump_off" );
		self qdesc_clamp( fz );
		wait 0.05;
		self qdesc_clamp( fz );
	}

	fzs = "none";
	if ( isdefined( fz ) )
	{
		fzs = "" + fz;
	}
	if ( level.zzz_qdesc_prints < 30 )
	{
		level.zzz_qdesc_prints++;
		println( "QUADDESC >> " + introalias + " node(" + nx + "," + ny + " yaw " + nyaw + ") fz " + fzs
			+ " p0(" + x0 + "," + y0 + "," + z0 + ") p1(" + x1 + "," + y1 + "," + z1 + ") p2("
			+ x2 + "," + y2 + "," + z2 + ") end(" + self.origin[ 0 ] + "," + self.origin[ 1 ] + "," + self.origin[ 2 ] + ")" );
	}
}
