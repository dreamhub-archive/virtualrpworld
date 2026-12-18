obj
	chair
		name="chair"
		icon='turfs.dmi'
		left
			icon_state="chairL"
		right
			icon_state="chairR"
		up
			icon_state="chairU"
			layer=MOB_LAYER+1
		down
			icon_state="chairD"
	stool
		icon='turfs.dmi'
		icon_state="stool"

	bed
		name="bed"
		icon='turfs.dmi'
		left
			icon_state="bedL"
		right
			icon_state="bedR"

	funiture
		icon='turfs.dmi'
		book
			icon_state="bookshelf"
			density = 1
		draw
			icon_state="droor"
			density = 1
		tabler
			icon_state="tableR"
			density = 1
		tablem
			icon_state="tableM"
			density = 1
		tablel
			icon_state="tableL"
			density = 1

	Mchair
		name="Master Chair"
		icon='turfs.dmi'
		icon_state = "MChair"

obj // marks this section as a turf part
	counterup// The name of the turf
		icon = 'counter.dmi' // Which icon file to open
		icon_state = "countertop"  // Which icon state to call
		density = 1

obj // marks this section as a turf part
	counterdown// The name of the turf
		icon = 'counter.dmi' // Which icon file to open
		icon_state = "counterb"  // Which icon state to call
		density = 1

obj // marks this section as a turf part
	counterudm// The name of the turf
		icon = 'counter.dmi' // Which icon file to open
		icon_state = "counterubm"  // Which icon state to call
		density = 1

obj // marks this section as a turf part
	counterleft// The name of the turf
		icon = 'counter.dmi' // Which icon file to open
		icon_state = "counterl"  // Which icon state to call
		density = 1

obj // marks this section as a turf part
	counterright// The name of the turf
		icon = 'counter.dmi' // Which icon file to open
		icon_state = "counterr"  // Which icon state to call
		density = 1

obj // marks this section as a turf part
	counterlrm// The name of the turf
		icon = 'counter.dmi' // Which icon file to open
		icon_state = "counterlrm"  // Which icon state to call
		density = 1