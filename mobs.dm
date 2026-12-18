mob
	Mihoshi
		icon='girls.dmi'
		verb
			Talk()
				set src in oview(2)
				set category = "Communication"
				usr <<"<font color =blue><B>Mihoshi: <font color = red>Welcome To The RP Center Follow Me To The RP Room"
				usr.loc=locate(6,2,2)

mob
	School1mob
		icon ='#18.dmi'
		icon_state = "desk"
		verb
			Sign_In()
				set src in oview(2)
				set category = "Communication"
				usr <<"<font color =blue><B>Secretary: <font color = red>[usr] Welcome To The School"

mob
	Vegeta
		icon ='mobs.dmi'
		icon_state = "vegeta"
		verb
			Talk()
				set src in oview(2)
				set category = "Communication"
				usr <<"<font color =blue><B>Prince Vegeta: <font color = red>[usr] Welcome To The Head Teacher Ray's Room"


mob
	Oddish
		icon ='players.dmi'
		icon_state = "oddish"
		verb
			Talk()
				set src in oview(2)
				set category = "Communication"
				usr <<"<font color =blue><B>Oddish: <font color = red>[usr] Please Take A Seat With Your Partner"