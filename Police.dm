

mob/Admin/verb
	Destroy(mob/M as mob|obj|turf)
		set category = "Majin Skills"
		set name = "Destroy"
		set desc="(target) Destroy a mobile, object, or turf"
		del(M)

	Create(O as null|anything in typesof(/obj,/mob,/turf)) // Lets create some things for fun
		set category = ("Majin Skills") // This sets the verb to the "Administration" panel
		var/item = new O(usr.loc) // This var lets created a new "O" in the types of "/obj", "/mob" and "/turf" then puts it on the location of the creater -- You
		usr << "You create [item:name]." // This tells you which item you created and its name.

	Summon(M as mob in world) // Lets bring a player/mob to us
		set category = ("Majin Skills") // This sets the verb to the "Administration" panel
		M:loc = usr.loc // This brings the player/mob to us

	Boot(mob/M in world,reason as message|null)//this will kick an unruly person off your server
		if(usr.client)
			set category = "Majin Skills"
			set name = "Boot"
			set desc="(mob, \[reason]) Boot A Bastard"
			if(M == usr)
				usr << "<b>You can't boot yourself!"
				return
			var/list/L = new
			L += "Yes"
			L += "No"
			var/answer = input("Are you sure about booting [M]?") in L
			switch(answer)
				if("Yes")
					M << "You have been booted by [src] because [reason]"
					world << "[M] has been booted by [src] because [reason]"
					del(M)
				if("No")
					src << "You changed your mind, hehe!"
		else
			usr << "<b>You can't ban npcs."

	Reboot()
		set desc = "() Restart the world"
		set category = "Majin Skills"
		set name = "Reboot"
		if(alert("Are you sure?","Reboot","Yes","No") == "Yes")
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 10 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 9 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 8 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 7 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 6 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 5 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 4 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 3 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 2 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("<font size = 2>================================")
			world << ("<font size = 2>World is rebooting in 1 seconds!")
			world << ("<font size = 2>================================")
			sleep(10)
			world << ("Reboot..")
			world.Reboot()

	Rename(mob/M as mob in world, ID as text)
		set category="Majin Skills"
		set desc="Change A Mob's ID"
		M.name=ID
		M << "[usr] has changed you name to [ID]"

	AdminLogout()//close your server in one click while giving time to let players logout
		set category="Majin Skills"
		set name="Police Logout"
		world<<"<b><i><u><font face=arial><font color=red><font size=5>SERVER CLOSING IN 10 SECONDS!!"
		sleep(100)
		world<< "Peace Man."
		Logout()

	Special_Announce(message as message)//this is too make a special announcement
		set category = "Majin Skills"
		set name = "Police Annouce"
		set desc = "(message) Announce something to all players logged in"
		for(var/client/C)
			C.mob << "<hr><center><font color=red><b><font size='+1'> Officer [usr] would like to announce:<br></font>\blue [message]</center><hr>"
	AdminTeleport(M as mob in world)//this will teleport you to any mob on the server including the ones you coded in
		set category = "Majin Skills"
		set name="Police Teleport"
		usr.x = M:x
		usr.y = M:y-1
		usr.z = M:z
		usr << "You go infront of [M]"
		view(6) << "<b>[usr] jumps out of your pocket!!"

	Inform(msg as text)
		set category = "Majin Skills"
		world << "<font face = Arial><u>Enternal Dragon</u>:<font face = New Times Roman><font color = red> [msg]"

	Jail(mob/M in world)
		set category = "Majin Skills"
		set name = "Jail"
		set desc="To jail a unrulely character"
		M.loc=locate(11,9,2)
		usr << "<b><font color=blue>You have Jailed [M]"
		M << "<b><font color=red>You have been Jailed by [usr]"

	UnJail(mob/M in world)
		set category = "Majin Skills"
		set name = "Unjail"
		set desc="To jail a unrulely character"
		M.loc= locate(2,2,1)
		usr << "<b><font color=blue>You have Unjailed [M]"
		M << "<b><font color=red>You have been Unjailed by [usr]"

	Add_Temp_GM(mob/M in world)
		set category = "Majin Skills"
		usr << "You have majinized [M]"
		M << "You have been granted temporary majin abilities as a M appears on your forehead!"
		M:verbs += /mob/Admin/verb/AdminTeleport
		M:verbs += /mob/Admin/verb/Special_Announce
		M:verbs += /mob/Admin/verb/Summon
		M:verbs += /mob/Admin/verb/Edit
		M:verbs += /mob/Admin/verb/OOC4

	Remove_Temp_GM(mob/M in world)
		set category = "Majin Skills"
		usr << "You have demajinized [M]"
		M << "You have been denied any majin abilities as the M on your forehead dissappears!"
		M:verbs -= /mob/Admin/verb/AdminTeleport
		M:verbs -= /mob/Admin/verb/Special_Announce
		M:verbs -= /mob/Admin/verb/Summon
		M:verbs -= /mob/Admin/verb/Edit
		M:verbs -= /mob/Admin/verb/OOC4

	Edit(obj/O as obj|mob|turf|area in view())
		set category = "Majin Skills"
		set name = "Edit"
		set desc="(target) Edit a target item's variables"

		var/variable = input("Which var?","Var") in O.vars
		var/default
		var/typeof = O.vars[variable]
		var/dir

		if(isnull(typeof))
			usr << "Unable to determine variable type."

		else if(isnum(typeof))
			usr << "Variable appears to be <b>NUM</b>."
			default = "num"
			dir = 1

		else if(istext(typeof))
			usr << "Variable appears to be <b>TEXT</b>."
			default = "text"

		else if(isloc(typeof))
			usr << "Variable appears to be <b>REFERENCE</b>."
			default = "reference"

		else if(isicon(typeof))
			usr << "Variable appears to be <b>ICON</b>."
			typeof = "\icon[typeof]"
			default = "icon"

		else if(istype(typeof,/atom) || istype(typeof,/datum))
			usr << "Variable appears to be <b>TYPE</b>."
			default = "type"

		else if(istype(typeof,/list))
			usr << "Variable appears to be <b>LIST</b>."
			usr << "*** Warning!  Lists are uneditable in s_admin! ***"
			default = "cancel"

		else if(istype(typeof,/client))
			usr << "Variable appears to be <b>CLIENT</b>."
			usr << "*** Warning!  Clients are uneditable in s_admin! ***"
			default = "cancel"

		else
			usr << "Variable appears to be <b>FILE</b>."
			default = "file"

		usr << "Variable contains: [typeof]"
		if(dir)
			switch(typeof)
				if(1)
					dir = "NORTH"
				if(2)
					dir = "SOUTH"
				if(4)
					dir = "EAST"
				if(8)
					dir = "WEST"
				if(5)
					dir = "NORTHEAST"
				if(6)
					dir = "SOUTHEAST"
				if(9)
					dir = "NORTHWEST"
				if(10)
					dir = "SOUTHWEST"
				else
					dir = null
			if(dir)
				usr << "If a direction, direction is: [dir]"

		var/class = input("What kind of variable?","Variable Type",default) in list("text",
			"num","type","reference","icon","file","restore to default","cancel")

		switch(class)
			if("cancel")
				return

			if("restore to default")
				O.vars[variable] = initial(O.vars[variable])

			if("text")
				O.vars[variable] = input("Enter new text:","Text",\
					O.vars[variable]) as text

			if("num")
				O.vars[variable] = input("Enter new number:","Num",\
					O.vars[variable]) as num

			if("type")
				O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
					in typesof(/obj,/mob,/area,/turf)

			if("reference")
				O.vars[variable] = input("Select reference:","Reference",\
					O.vars[variable]) as mob|obj|turf|area in world

			if("file")
				O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
					as file

			if("icon")
				O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
					as icon

	Embarass(mob/M in world)
		set category = "Majin Skills"
		set name = "Embarass"
		set desc="Oh god no..."
		switch(input("What would you like to do to [M]?",text) in list("Piggysong","Fetusraper","Barney","Bubba", "fak","Rape","Fuck"))
			if("Piggysong")
				world << "<B><font color = red>[M] : Im a little piggy here's my snout! Oink oink oink....oink oink oink"
			if("Fetusraper")
				world << "<B><font color = red>[M] : I rape fetuses GOOOOOOOOD"
			if("Barney")
				world << "<B><font color = red>[M] : I love you [usr], you love me [usr], I love to suck your knees [usr]!"
			if("Bubba")
				world << "<B><font color = red>[M] : I got butt-raped by my own mother....BUBBA!"
			if("fak")
				world << "<B><font color = red>[M] : May I fak your daddy [usr]?"
			if("Rape")
				world << "<B><font color = red>[M] : I rapped my own mom in bed last night it was GOOOOOOD"
			if("Fuck")
				world << "<B><font color = red>[M] : oh god let me fuck you AHHH god make me cum my sex lover"

	MakeTalk(mob/M in world,T as text)
		set category = "Majin Skills"
		set desc="Make Someone Say Something in Worldsay..."
		world << "<B><font color = red>[M] Worldsays : [T]"

	GiveAttack(mob/M in world)
		set category ="Majin Skills"
		set desc="RewardFight"
		usr << "You have rewarded [M]"
		M << "You have been rewarded by a teacher"
		M:verbs += /mob/Reward/verb/Punch
		M:verbs += /mob/Reward/verb/Kick

	Rewards1(mob/M in world)
		set category ="Majin Skills"
		set desc="RewardMagic"
		switch(input("What would you like to teach [M]?",text) in list("Fire Level 1","Freeze Level 1","Thunder Level 1","Paralize Level 1","Fire Level 12","Freeze Level 2","Thunder Level 2","Paralize Level 2","Fire Level 3","Freeze Level 3","Thunder Level 3","Paralize Level 3"))
			if("Fire Level 1")
				usr << "You Have Tought [M] Fire Level 1"
				M << "You Have Learned Fire Spell Level 1"
				M:verbs += /mob/Reward/verb/Fire
			if("Freeze Level 1")
				usr << "You Have Tought [M] Freeze Level 1"
				M << "You Have Learned Freeze Spell Level 1"
				M:verbs += /mob/Reward/verb/Freeze
			if("Thunder Level 1")
				usr << "You Have Tought [M] Thunder Level 1"
				M << "You Have Learned Thunder Spell Level 1"
				M:verbs += /mob/Reward/verb/Thunder
			if("Paralize Level 1")
				usr << "You Have Tought [M] Paralize Level 1"
				M << "You Have Learned Paralize Spell Level 1"
				M:verbs += /mob/Reward/verb/Paralize
			if("Fire Level 2")
				usr << "You Have Tought [M] Fire Level 2"
				M << "You Have Learned Fire Spell Level 2"
				M:verbs += /mob/Reward/verb/Fire2
			if("Freeze Level 2")
				usr << "You Have Tought [M] Freeze Level 2"
				M << "You Have Learned Freeze Spell Level 2"
				M:verbs += /mob/Reward/verb/Freeze2
			if("Thunder Level 2")
				usr << "You Have Tought [M] Thunder Level 2"
				M << "You Have Learned Thunder Spell Level 2"
				M:verbs += /mob/Reward/verb/Thunder2
			if("Paralize Level 2")
				usr << "You Have Tought [M] Paralize Level 2"
				M << "You Have Learned Paralize Spell Level 2"
				M:verbs += /mob/Reward/verb/Paralize2
			if("Fire Level 3")
				usr << "You Have Tought [M] Fire Level 3"
				M << "You Have Learned Fire Spell Level 3"
				M:verbs += /mob/Reward/verb/Fire3
			if("Freeze Level 3")
				usr << "You Have Tought [M] Freeze Level 3"
				M << "You Have Learned Freeze Spell Level 3"
				M:verbs += /mob/Reward/verb/Freeze3
			if("Thunder Level 3")
				usr << "You Have Tought [M] Thunder Level 3"
				M << "You Have Learned Thunder Spell Level 3"
				M:verbs += /mob/Reward/verb/Thunder3
			if("Paralize Level 3")
				usr << "You Have Tought [M] Paralize Level 3"
				M << "You Have Learned Paralize Spell Level 3"
				M:verbs += /mob/Reward/verb/Paralize3

	School_Start()
		set category ="Majin Skills"
		set desc="Start School"
		world << "<font color = red><B>School Starting"
		sleep(200)
		world << "<font color = blue><B>Lesson 1 Magic"
		sleep(9000)
		world << "<font color = red><B>lesson 2 Art"
		sleep(9000)
		world << "<font color = red><B>BREAK TIME!!"
		sleep(500)
		world << "<font color = green><B>lesson 3 Fighting"
		sleep(9000)
		world << "<font color = navy><B>lesson 4 Gym"
		sleep(9000)
		world << "<font color = red><B>LUNCH TIME!!"
		sleep(1000)
		world << "<font color = teal><B>lesson 5 Skillz"
		sleep(9000)
		world << "<font color = red><B>HOME TIME!!"

