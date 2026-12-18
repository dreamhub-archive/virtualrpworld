turf
	grass
		icon = 'grass.dmi'
	wall
		icon = 'wall.dmi'
		icon_state = "wall"
		density = 1

	walledge
		icon = 'turfs.dmi'
		icon_state = "walledge"
		density = 1
	floor
		icon = 'turfs.dmi'
		icon_state = "woodfloor"
		density = 0
	deskleft
		icon = 'turfs.dmi'
		icon_state = "deskl"
		density = 1
	deskmiddle
		icon = 'turfs.dmi'
		icon_state = "desk"
		density = 1
	deskright
		icon = 'turfs.dmi'
		icon_state = "deskr"
		density = 1
	RP1
		icon = 'RP Doors.dmi'
		icon_state = "RP1"
		density = 0
		Enter()
			usr.loc=locate(10,2,3)
			world << "[usr] has joined the school RP"
			usr <<sound('song.mid',1)
	RP2
		icon = 'RP Doors.dmi'
		icon_state = "RP2"
		density = 0
		Enter(mob/M in world)
			usr.loc=locate(6,2,7)
			world << "[usr] has joined the dating RP"
			M:verbs += /mob/Dating/verb/Kiss
	RP3
		icon = 'RP Doors.dmi'
		icon_state = "RP3"
		density = 0
	RP4
		icon = 'RP Doors.dmi'
		icon_state = "RP4"
		density = 0
		Enter(mob/M in world)
			usr.loc=locate(1,1,11)
			world << "[usr] has joined the build your own world RP"
			M:verbs += /mob/build/verb/Grass
			M:verbs += /mob/build/verb/Walls
			M:verbs += /mob/build/verb/Water
			M:verbs += /mob/build/verb/Flooring
			M:verbs += /mob/build/verb/Tile
			M:verbs += /mob/build/verb/Chairs
			M:verbs += /mob/build/verb/Beds
			M:verbs += /mob/build/verb/Funiture
			M:verbs += /mob/build/verb/Others
	BackDoor
		icon = 'GMdoors.dmi'
		density = 0
		Enter(mob/M in world)
			usr.loc=locate(3,8,2)
			world << "[usr] has left the RP they was in"
			M:verbs -= /mob/Dating/verb/Kiss
			M:verbs -= /mob/build/verb/Grass
			M:verbs -= /mob/build/verb/Walls
			M:verbs -= /mob/build/verb/Water
			M:verbs -= /mob/build/verb/Flooring
			M:verbs -= /mob/build/verb/Tile
			M:verbs -= /mob/build/verb/Chairs
			M:verbs -= /mob/build/verb/Beds
			M:verbs -= /mob/build/verb/Funiture
			M:verbs -= /mob/build/verb/Others
	Tile
		icon = 'grass.dmi'
		icon_state = "tile"
		density = 0
	Carpet
		icon = 'grass.dmi'
		icon_state = "carpet"
		density = 0
	deskupm
		icon = 'turfs.dmi'
		icon_state = "deskup"
		density = 1
	deskup2
		icon = 'turfs.dmi'
		icon_state = "deskup2"
		density = 1
	historyin
		icon = 'grass.dmi'
		icon_state = "history"
		density = 0
		Enter()
			usr.loc=locate(10,4,4)
	historyout
		icon = 'grass.dmi'
		icon_state = "history"
		density = 0
		Enter()
			usr.loc=locate(6,13,3)
	artin
		icon = 'grass.dmi'
		icon_state = "art"
		density = 0
		Enter()
			usr.loc=locate(10,4,5)
	artout
		icon = 'grass.dmi'
		icon_state = "art"
		density = 0
		Enter()
			usr.loc=locate(13,13,3)
	outer
		icon = 'grass.dmi'
		icon_state = "black"
		density = 1
	fightingin
		icon = 'grass.dmi'
		icon_state = "fighting"
		density = 0
		Enter()
			usr.loc=locate(10,4,6)
	fightingout
		icon = 'grass.dmi'
		icon_state = "fighting"
		density = 0
		Enter()
			usr.loc=locate(13,18,3)
	staffin
		icon = 'grass.dmi'
		icon_state = "staff"
		density = 0
		Enter()
			usr.loc=locate(27,21,3)
	staffout
		icon = 'grass.dmi'
		icon_state = "staff"
		density = 0
		Enter()
			usr.loc=locate(6,18,3)
	lunchin
		icon = 'grass.dmi'
		icon_state = "lunch"
		density = 0
		Enter()
			usr.loc=locate(22,17,4)
	lunchout
		icon = 'grass.dmi'
		icon_state = "lunch"
		density = 0
		Enter()
			usr.loc=locate(9,19,3)

	mattr
		icon = 'mat.dmi'
		icon_state = "tr"
		density = 0
	mattl
		icon = 'mat.dmi'
		icon_state = "tl"
		density = 0
	matt
		icon = 'mat.dmi'
		icon_state = "t"
		density = 0
	matml
		icon = 'mat.dmi'
		icon_state = "ml"
		density = 0
	matmr
		icon = 'mat.dmi'
		icon_state = "mr"
		density = 0
	matm
		icon = 'mat.dmi'
		icon_state = "m"
		density = 0
	matbl
		icon = 'mat.dmi'
		icon_state = "bl"
		density = 0
	matbr
		icon = 'mat.dmi'
		icon_state = "br"
		density = 0
	matb
		icon = 'mat.dmi'
		icon_state = "b"
		density = 0
	playground
		icon = 'mat.dmi'
		icon_state = "play"
		density = 0
	gymin
		icon = 'grass.dmi'
		icon_state = "gym"
		density = 0
		Enter()
			usr.loc=locate(10,16,1)
	gymout
		icon = 'grass.dmi'
		icon_state = "gym"
		density = 0
		Enter()
			usr.loc=locate(13,15,3)

	mattr2
		icon = 'mat.dmi'
		icon_state = "tr"
		density = 1
	mattl2
		icon = 'mat.dmi'
		icon_state = "tl"
		density = 1
	matt2
		icon = 'mat.dmi'
		icon_state = "t"
		density = 1
	matml2
		icon = 'mat.dmi'
		icon_state = "ml"
		density = 1
	matmr2
		icon = 'mat.dmi'
		icon_state = "mr"
		density = 1
	matm2
		icon = 'mat.dmi'
		icon_state = "m"
		density = 1
	matbl2
		icon = 'mat.dmi'
		icon_state = "bl"
		density = 1
	matbr2
		icon = 'mat.dmi'
		icon_state = "br"
		density = 1
	matb2
		icon = 'mat.dmi'
		icon_state = "b"
		density = 1
	headin
		icon = 'grass.dmi'
		icon_state = "head"
		density = 0
		Enter()
			usr.loc=locate(29,9,3)
	headout
		icon = 'grass.dmi'
		icon_state = "head"
		density = 0
		Enter()
			usr.loc=locate(6,15,3)
	headchair
		icon = 'grass.dmi'
		icon_state = "RayChair"
		density = 0
	deskup3
		icon = 'turfs.dmi'
		icon_state = "deskup3"
		density = 1
	skillzin
		icon = 'grass.dmi'
		icon_state = "skillz"
		density = 0
		Enter()
			usr.loc=locate(14,25,7)
	skillzout
		icon = 'grass.dmi'
		icon_state = "skillz"
		density = 0
		Enter()
			usr.loc=locate(5,14,8)
	computer
		icon = 'grass.dmi'
		icon_state = "cpu"
		density = 1
	window
		icon = 'turfs.dmi'
		icon_state = "window"
		density = 1
	upstairs
		icon = 'grass.dmi'
		icon_state = "stairs"
		density = 0
		Enter()
			usr.loc=locate(9,11,8)
	downstairs
		icon = 'grass.dmi'
		icon_state = "stairsd"
		density = 0
		Enter()
			usr.loc=locate(7,19,3)
	officein
		icon = 'grass.dmi'
		icon_state = "beyblade"
		density = 0
		Enter()
			usr.loc=locate(25,22,1)
	officeout
		icon = 'grass.dmi'
		icon_state = "beyblade"
		density = 0
		Enter()
			usr.loc=locate(5,16,8)
	dizzy
		icon = 'grass.dmi'
		icon_state = "dizzy"
		density = 1
	bedtop
		icon = 'bed.dmi'
		icon_state = "bedtop"
		density = 0
	beedmain
		icon = 'bed.dmi'
		icon_state = "bedmiddle"
		density = 0
	table
		icon = 'bed.dmi'
		icon_state = "table"
		density = 1
	boytoiletin
		icon = 'grass.dmi'
		icon_state = "boy"
		density = 0
		Enter()
			usr.loc=locate(7,9,9)
			world << "[usr] has entered the boys toilets"
	boytoiletout
		icon = 'grass.dmi'
		icon_state = "boy"
		density = 0
		Enter()
			usr.loc=locate(13,11,3)
			world << "[usr] has left the boys toilets"
	girltoiletin
		icon = 'grass.dmi'
		icon_state = "girl"
		density = 0
		Enter()
			usr.loc=locate(7,16,9)
			world << "[usr] has entered the girls toilets"
	girltoiletout
		icon = 'grass.dmi'
		icon_state = "girl"
		density = 0
		Enter()
			usr.loc=locate(6,11,3)
			world << "[usr] has left the girls toilets"
	dummy
		icon = 'grass.dmi'
		icon_state = "dummy"
		density = 1

	walledgec
		icon = 'wall.dmi'
		icon_state = "walledge1"
		density  = 1

obj
	chaircara1
		icon = 'grass.dmi'
		icon_state = "chaird"
		density = 0
		layer = MOB_LAYER+1
	chaircara
		icon = 'grass.dmi'
		icon_state = "chairu"
		density = 0
	chaircara2
		icon = 'grass.dmi'
		icon_state = "left"
		density = 0
	chaircara3
		icon = 'grass.dmi'
		icon_state = "right"
		density = 0
	chairxian2
		icon = 'grass.dmi'
		icon_state = "chairdx"
		density = 0
	chairxian
		icon = 'grass.dmi'
		icon_state = "chairux"
		density = 0
	toilet
		icon = 'grass.dmi'
		icon_state = "toilet"
		density = 0