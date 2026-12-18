var/tmp/host = null
/********
 Character saving example.

 This demo uses Deadron's CharacterHandling library,
 which automatically handles saving and loading player mobs.
 Player mobs are saved when the player logs out.

 This demo saves the player and their last location on the map.

 The library is a part of BaseCamp, Deadron's game infrastructure system.

 Full documentation for the library can be found by double-clicking
 on Lib/Deadron.CharacterHandling, then viewing the characterhandling.dm file.

 If you have questions or suggestions, please email ron@deadron.com.

 BaseCamp: From here you can reach Everest!
 ***********/
#include <deadron/characterhandling>



// How many characters is a player allowed to have?
client/base_num_characters_allowed = 10


/***
 Turning off automatic features
 ------------------------------
 By default, the CharacterHandling library automatically loads and saves characters
 for you. There are settings that will turn off the automatic behavior if you wish.

 client/base_autoload_character = 0
 ----------------------------------
 This turns off auto-loading when a player logs in.
 Whenever you do want the player to load a character, call that player's
 client.base_ChooseCharacter() function.

 client/base_autosave_character = 0
 ----------------------------------
 This turns off auto-saving when a player logs out.
 If you turn off auto-saving or also want to save at other times, use
 the player's client.base_SaveMob() function, as shown in the save_me()
 verb below.

 client/base_autodelete_mob = 0
 ------------------------------
 This stops the library from deleting the player's mob after they log out.
 Without this, the mob will stay in the game until you delete it yourself.

 mob/base_save_location = 0
 ------------------------------
 This turns off the location saving, which means you will need to manually
 place the mob after it is read in from the savefile.

 Uncomment one or more of the following lines to turn off a feature.
***/
// client/base_autoload_character = 0
// client/base_autosave_character = 0
// client/base_autodelete_mob = 0
// mob/base_save_location = 0


/***
 Specifying the mob type
 -----------------------
 When a new character needs to be created, the CharacterHandling library
 creates a mob of type world.mob and logs the player into it.

 You can choose any mob type and anything you want with this mob.

 This example sets the default mob to /mob/creating_character.
 When the player is logged into the creating_character class, they are asked
 questions about their character's attributes.  When they are done, a new
 mob is created with those attributes and the player is logged into it.

 This is just one possible way you could do things.  It's provided as an example.
 None of it is required for the library to work.
***/
world/mob = /mob/creating_character



/***********
 Example character creation
 --------------------------
 The code below gives an example of setting up a character.
 This is just to give you ideas for how you can do it yourself.
************/
world
	//name = "Yoshi's World (Player Server)"
	name = "Virtual RP World"

mob/creating_character
	base_save_allowed = 0	// If player quits before choosing, don't want to save this mob.

	Login()
		// Spawn here to avoid problems with calling prompts during login.
		spawn()
			src.CreateCharacter()

	proc/CreateCharacter()
		// In this case, the code creates a /mob/human or /mob/ogre with the specified attributes.

		// Get the character information from them.  (You would probably want to do with this a browser page.)
		var/prompt_title = "New Character"
		var/help_text = "What do you want to name the character?"
		var/default_value = key
		var/char_name = input(src, help_text, prompt_title, default_value) as null|text

		if (!char_name)
			// Guess they don't want to create a new character after all, so send them to choose a character.
			client.base_ChooseCharacter()
			return

		// Make sure there isn't already a character named that.
		// Character names are stored as ckey, so get the ckey version of the name.
		var/ckey_name = ckey(char_name)
		var/list/characters = client.base_CharacterNames()
		if (characters.Find(ckey_name))
			alert("You already have a character named that! Please choose another name.")
			src.CreateCharacter()
			return


		var/list/classes = list("Gender")
		help_text = "Which class would you like to be?"
		var/char_class = input(src, help_text, prompt_title) in classes

		var/mob/new_mob
		switch(char_class)
			if("Gender")
				switch(input("Wich Gender Would You Like?","Character Creation")in list("(Human)Male","(Human)Female","(Android)#17","(Android)#18","(Saiyan)Brolly","Namek","None"))
					if("(Human)Male")
						icon = 'male.dmi'
						new_mob = new /mob/male()
						alert("Males Are The Opposite Sex To Females Some Are Strong Some Are Weak")
					if("(Human)Female")
						new_mob = new /mob/female()
						alert("Females Are The Opposite Sex To Males Some Are Hot Some Are Ugly")
					if("(Android)#17")
						icon = '#17.dmi'
						new_mob = new /mob/MA()
						alert("Male Androids Are The Main Type Of Android They Are Very Strong")
					if("(Android)#18")
						icon = '#18.dmi'
						new_mob = new /mob/FA()
						alert("Female Androids Are The Female Version Of A Android They Are Always HOT")
					if("(Saiyan)Brolly")
						icon = 'brolly.dmi'
						new_mob = new /mob/brolly()
						alert("Brolly Is The Ledgendary Super Saiyan Was Killed By Goku")
					if("Namek")
						icon = 'namek.dmi'
						new_mob = new /mob/namek()
						alert("Nameks Are The Weakest There Planet Was Destroyed By Goku And Frieza")
					if("None") //This checks whether or not there is a gender chosen, if no gender is chosen the character gets logged out of the game.
						return

		new_mob.name = char_name

		// Now switch the player client over to the new mob and delete myself since I'm no longer needed.
		src.client.mob = new_mob
		if(!host)
			var/list/hostqual = list("127.0.0.1",world.address)
			if(hostqual.Find(src.client.address) || isnull(src.client.address))
				src.verbs += /mob/host/verb/Boot //then add tha verbs
				src.verbs += /mob/host/verb/Reboot
				src.verbs += /mob/host/verb/Punishment
				src.verbs += /mob/host/verb/OOC5
				host = src //make the client tha host
		var/turf/first_location = locate(1,1,1)
		new_mob.Move(first_location)
		del(src)
mob
	Login()
		..()


mob/male
	icon='male.dmi'

mob/female
	icon='female.dmi'

mob/MA
	icon ='#17.dmi'

mob/FA
	icon='#18.dmi'

mob/brolly
	icon='brolly.dmi'

mob/namek
	icon='namek.dmi'

mob/host/verb/Boot(mob/M in world,reason as message)
	if(M.client)
		set category = "Host"
		set name = "Boot"
		set desc="(mob, \[reason]) Boot an unruly player"
		usr << "Can't boot NPC's"
		return
	if(reason)
		usr << "Don't Boot ppl for no reason"
		return
	if(alert(usr,"Are You sure you want to boot [M]?","Boot [M]?","Yes","No")=="Yes")
		world.log << "[M] has been booted by [usr] for [reason]"
		world << "[M] has been booted by [usr] for [reason]"
		M.Logout()
mob/host/verb/Reboot()
	set desc = "() Restart the world"
	set category = "Host"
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
mob/host/verb/Punishment(M as mob in world)
	set category = "Host"
	switch(input("Which Type Of Punishment.","Character Creation")in list("BitchSlap","Man Slaughter"))
		if("Man Slaughter")
			world << "<font size = 1><font color = silver>A hand decends from the heavens and starts to man slaughter [M]!!!!"
			sleep(300)
			M << "<b>Learned ye lesson?"
		if("BitchSlap")
			world << "<font size = 1><font color = silver>A hand decends from the heavens and starts bitchslapping [M]!!!!"
			sleep(300)
			M << "<b>Learned ye lesson?"




mob
	Login()
		src <<"<font color =red><B>Note: <font color = blue>This Is A New Game So Please Tell Me What You Think So Far"
		src <<"<font color =red><B>Note: <font color = blue>Please Tell Me If You Find Any Bugs"
		world<<"<font color = blue>[usr] has joined us"


		..()


	Logout()
		world<<"<font color = blue>[usr] has logged out"
		usr.overlays -= 'afk.dmi'
		del(src)

proc/converttime(time)
	time = round(world.time/10, 1)
	var/hours = round(time / 3600)
	time %= 3600
	var/minutes = round(time / 60)
	time %= 60
	if(minutes < 10) minutes = "0[minutes]"
	if(time < 10) time = "0[time]"
	return "[hours]:[minutes]:[time]"