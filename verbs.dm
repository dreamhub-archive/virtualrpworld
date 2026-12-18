//This is Black Raptor im puting this like this cause I want to tell u  I fixed all ur verbs but u have to change it to the color u like and i fixed the map u don't start near Yoshi cause if u stay there then u can't get out//
//Read IT!!!!!!//


mob/verb/Emote(txt as text)
	set category = "Communication"
	view()<< "<b><font color = white><i>*[usr] [txt]<font color = blue>*"

mob/verb/Say(T as text)
    set category="Communication"
    world << "<B>[usr] : [T]"

mob/verb/Who()
	var/mob/M
	set category = "Communication"
	for (M as mob in world)
		if(M.client)
			usr << "<font color = yellow>Name:[M:name]'s(KEY=[M.key])(Married To:[M.marrytext])(Dating:[M.datingtext])"

mob/verb/File_Transfer(F as file, M as mob)
	set name = "Send File"
	set category = "Communication"
	M << ftp(F)

mob/verb/World_Emote(txt as text)
	set category = "Communication"
	world<< "<b><font color = blue><i>*[usr] [txt]<font color = blue>*"

mob/verb/play_song_to_world(s as sound)
	set category = "Music"
	set name = "Play Song(To World)"
	world<<s
	world<<"<B><font color = red>[usr] played [s] to the world"

mob/verb/usrplay(s as sound)
	set category = "Music"
	set name = "Play Song(To Self)"
	usr<<s

mob/verb/usrtoplay(s as sound,M as mob in world)
	set category = "Music"
	set name = "Play Song(To Someone)"
	M<<s
	M<< "<B><font color = red>[usr] Plays [s] To You"

mob/verb/Change_Icon()
	set category = "Setup"
	var/Change_Icon = input (src, "Icon","Icon") as icon
	var/statename = input (src, "What do you want your icon state to be?","Icon State") as text
	src.icon_state = statename
	usr.icon = Change_Icon

mob/verb/Icon_State()
	set category = "Setup"
	var/statename = input (src, "What do you want your icon state to be?","Icon State") as text
	src.icon_state = statename

mob/verb/Change_Gender()
	set category = "Setup"
	switch(input("What Gender do you want?","Gender?",text) in list("Male","Female"))
		if("Male")
			icon = 'male.dmi'
		if("Female")
			icon = 'female.dmi'


mob/verb/Status()
	set category = "Communication"
	switch(input("choose your Status", "Status") in list ("Busy","On The Phone","Out To Lunch","AFK","Be Right Back","Away","Online","Busy Palying","Choose Your Own"))
		if("AFK")
			world <<"<font color=red><b>[usr] is AFK"
		if("Online")
			world <<"<font color=red><b>[usr] is Online"
		if("Busy Palying")
			world <<"<font color=red><b>[usr] is Busy Playing"
		if("Busy")
			world <<"<font color=red><b>[usr] is Busy"
		if("On The Phone")
			world <<"<font color=red><b>[usr] is On The Phone"
		if("Out To Lunch")
			world <<"<font color=red><b>[usr] is Out To Lunch"
		if("Be Right Back")
			world <<"<font color=red><b>[usr] is Be Right Back"
		if("Away")
			world <<"<font color=red><b>[usr] is Away"
		if("Choose Your Own")
			var/Status = input("Enter a desired Status.","Status") as text
			world <<"<font color=red><b>[usr] is [Status]"

mob/verb/Infomation()
	set category = "Communication"
	switch(input("What Would You Like To Know?", "Book Of Knowledge", text) in list ("What The Hell Is This","How Do I Change My Icon","How Do I Be A GM","FAQs","Rules"))
		if("What The Hell Is This")
			alert("What The Hell Is This?")
			alert("A Cheats And Tips Chat")
		if("How Do I Change My Icon")
			alert("How Do I Change My Icon?")
			alert("Click Custom Icon Then Change Icon Verb")
		if("How Do I Be A GM")
			alert("How Do I Become GM?")
			alert("You Don't")
		if("FAQs")
			alert("Currently being worked on.")
		if("Rules")
			alert("Rules:")
			alert("The GMs, at any time, can alter, change, or view your statistics/name.")
			alert("You must have a capital letter in your name, or else it will be punishable by an altering or changing of a name.")
			alert("You can not have any numbers in your name")
			alert("If you do abuse a bug, The GMs can alter, change, or ban you. Do not hide bugs from GMs, because we will find out sooner of later. And when we do, and you dont tell us about it, we might remove that feature.")
			alert("Do not ever use any racial slurs. That is automatically punishable by an IP BAN")
			alert("Do not ever complain about 'LAG. Keep it to yourself.")
			alert("Do not bug Gohan on his hotmail account/MSN messenger (unless he says otherwise). He is extremely busy.")
			alert("Do not bug Gohan 'CAN I BE A GM','CAN I HAVE A POWERBOOST/REBURSEMENT', etc. That is punishable by altering or changing of statistics, or a 'bitchslap'")
			alert("Respect all GMs and their decisions.")
			alert("If you do not like this game, dont complain about it. That just shows your ignorance.")
			alert("IGNORANCE IS NOT AN EXCUSE")

mob/verb/Donate()
	set category = "Communication"
	switch(input("What type of Donation?", "Donate", text) in list ("Towards Game","GM Power"))
		if("GM Power")
			if(usr.client.PayDimes(10,"Gohanks_ssj2"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name].."

			else
				usr << "<b>You need 10 dimes."

		if("Towards Game")
			if(usr.client.PayDimes(5,"Gohanks_ssj2"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name].."

			else
				usr << "<b>You need 5 dimes."

mob/verb/Tell(mob/m as mob in world,t as text)
	set name = "Wisper"
	set category = "Communication"
	m << "<font color = red>[usr] wispers to you: [t]"

mob/verb/Flight()
	set category = "Communication"
	if(usr.density== 1)
		usr << "You start to float"
		usr.density= 0
		usr.underlays += 'flight.dmi'
		icon_state = "flight"
	else
		usr << "You float back down on the ground"
		usr.density= 1
		usr.underlays -= 'flight.dmi'
		icon_state = "normal"

mob/verb/Flick_icon(T as text)
	set category = "Setup"
	set name = "Flick Icon State"
	flick("[T]",usr)

mob/verb/Donate2()
	set category = "Communication"
	set name = "Donate To GM"
	switch(input("Who Are You Donating To?", "Donate", text) in list ("Gohan(Owner)","Goku7","Yoku","Cara","Soori"))
		if("Gohan(Owner)")
			if(usr.client.PayDimes(5,"Gohanks_ssj2"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name] and [usr.name] 5 dimes.."

			else
				usr << "<b>You need 5 dimes."

		if("Goku7")
			if(usr.client.PayDimes(5,"Goku7"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name] and [usr.name] 5 dimes.."

			else
				usr << "<b>You need 5 dimes."

		if("Yoku")
			if(usr.client.PayDimes(5,"Yoku"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name] and [usr.name] 5 dimes.."

			else
				usr << "<b>You need 5 dimes."

		if("Cara")
			if(usr.client.PayDimes(5,"Cara Lina"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name] and [usr.name] 5 dimes.."

			else
				usr << "<b>You need 5 dimes."

		if("Soori")
			if(usr.client.PayDimes(5,"Soori-99"))
				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name] and [usr.name] 5 dimes.."

			else
				usr << "<b>You need 5 dimes."

mob
	Stat()
		statpanel("Status")
		stat(usr)
		stat("Married To:",marrytext)
		stat("Dating:",datingtext)

		statpanel("Who's Playing")
		var/counter = 0
		for(var/mob/M in world)
			if(M.client)
				counter++
				stat(M)//this displays their icon, name
		stat("Total Players: [counter]")
		statpanel("Server Stats")
		stat("Host:",host)
		stat("System Type:",world.system_type)
		stat("Host BYOND version:",world.byond_version)
		stat("Lag Rate:",world.cpu)
		stat("Host Time:",converttime(world.time))

mob/verb/WorldSay2(T as text)
    set category = "Communication"
    set name = "WorldSay"
    world << "{\icon[usr.faceicon]}<B><font color = blue>[usr] Worldsays: [T]"

mob/verb/makeobj(arg as icon,objname as text, b as text)
	set category = "Communication"
	set name = "Make A Object"
	set desc = "Choose an icon,then a name,then an icon state."
	var/mob/T = new(usr.loc)
	T.icon = arg
	T.name = objname
	T.icon_state = b

mob/verb/help_on_makeobj()
	set category = "Communication"
	set name = "Help On Making A Object"
	usr<<"1st box: choose an icon. 2nd: choose a name for the obj. 3rd: choose the icon state."


mob/verb/School_Classes()
	set category = "Communication"
	switch(input("Which Class?", "Classes", text) in list ("Art","Magic","Staff Room","Fighting","Lunch","Gym","Head Teacher","Skillz","Office"))
		if("Art")
			alert("Door Color:Red")
			alert("Teacher:Saiyan X")
			alert("Floor:1")
		if("Magic")
			alert("Door Color:Blue")
			alert("Teacher:Cara(May Have Left)")
			alert("Floor:1")
		if("Staff Room")
			alert("Door Color:Yellow")
			alert("Teacher:None")
			alert("Floor:1")
		if("Fighting")
			alert("Door Color:Green")
			alert("Teacher:Vegeta")
			alert("Floor:1")
		if("Lunch")
			alert("Door Color:Brown")
			alert("Teacher:Stubby")
			alert("Floor:1")
		if("Gym")
			alert("Door Color:Navy")
			alert("Teacher:Kai")
			alert("Floor:1")
		if("Head Teacher")
			alert("Door Color:Black")
			alert("Teacher:Ray")
			alert("Floor:1")
		if("Skillz")
			alert("Door Color:Bluey Green")
			alert("Teacher:Xian")
			alert("Floor:2")
		if("Office")
			alert("Door Color:Purple")
			alert("Teacher:Max")
			alert("Floor:2")

mob/notyet/verb/Beyblade_Stuff()
	set category = "Communication"
	switch(input("What Do You Wanna No?", "Info", text) in list ("How Do I Get A Blade","How Do I Let My Blade RIP","How Do I Join A Team","Who Are The Blade Breaker Members"))
		if("How Do I Get A Blade")
			alert("Buy One From The Gyms Shop(Not Avaible Yet)")
		if("How Do I Let My Blade RIP")
			alert("RP It Duh")
		if("How Do I Join A Team")
			alert("Click Join In Team Tab(Not Avaible Yet)")
		if("Who Are The Blade Breaker Members")
			alert("Leader:Ray")
			alert("Co Leader:Max")
			alert("Team Member 1:Kai")
			alert("Team Member 2:Tyson")

mob/verb
	Stop_Music()
		set category = "Music"
		set name = "Stop All Music"
		world<<sound()
		usr<<sound()
		world<< "[usr] stops the music"

mob/verb/AFK()
	set category="Setup"
	switch(alert(usr, "Do You Wish To Turn AFK On Or Off?","AFK?","On","Off"))
		if("On")//If you choose Add...
			usr.overlays += 'afk.dmi'
			world << "<font color = blue>[usr] is now AFK"
		if("Off")//If you choose Remove...
			usr.overlays -= 'afk.dmi'
			world << "<font color = red>[usr] is no longer AFK"
