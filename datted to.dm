mob//For the mobs
	verb//A verb
		Marry2(mob/M in world)//Defining the marry verb
			set name="Date"//The name as "Marry"
			set desc="Date someone."//Description
			set category="Communication"//Default category
			if(M==usr)//If you choose yourself...
				usr << "<font color=#0F75E7>You can't date yourself."//This is displayed
				return//The verb does not have any effect if you try to marry yourself
			if(usr.date==1)//If you are already married...
				usr << "<font color=#0F75E7>You are already dating."//This is displayed stating that you cannot marry someone if you are already married
				return//Verb has no effect
			if(M.key==null)//If you are trying to marry anything else other than a person...
				usr << "<font color=#0F75E7>You can't date NPC's."//It will display this stating you may not marry NPC's
				return//Statement has no effect
			switch(alert(usr, "Are you sure you want to date [M.name]?","Dating [M.name]?","Yes","No"))//If none of the above applies, ask a question if you really want to marry the person
				if("Yes")//If you choose Yes...
					switch(alert(M,"[usr] wishes to date you, do you accept?","Dating [M.name]","Yes","No"))//It asks the person if they'd like to accept
						if("Yes")//If that person chooses Yes...
							world << "<b><font color=red>[M.name] has started dating [usr.name]!"//Then it announces it to the world
							usr.datingtext=M.name//The user's marrytext variable will show who you have just married
							M.datingtext = usr.name//The person that married you will have his/her variable of marrytext changed to your name
							usr.date=1//You are now married stopping you from marrying again
							M.date=1//The person who married you will now be stopped from marrying someone else
						if("No")//If the person chooses No...
							world << "<font color=red><b>[M.name] has rejected [usr.name] to a date!"//It tells the world who has rejected who
							..()//Nothing else will happen
		Divorce2(mob/M)//Divorce verb
			set name="Stop Dating"//The name set as "Divorce"
			set desc="Stop Dating Someone."//Description of divorce
			set category="Communication"//The tab it will be in
			if(usr.date==0)//If you are not married...
				usr << "<font color=#0F75E7>You can't stop dating if you are not dating."//You will see this, stating you have not married anyone and cannot divorce from no one
				return//Nothing has happened with this verb
			switch(alert(usr, "Are you sure you want to stop dating with [usr.marrytext]?","Divorcing with [usr.marrytext]","Yes","No"))//Asks if you'd like to divorce from this person
				if("Yes")//If you choose Yes...
					world << "<b><font color=red>[usr.name] has stopped dating with [usr.marrytext]."//Tells the world you have divorced
					usr.datingtext="No One"//You are now not married
					M.datingtext="No One"//The person who you divorced with is now not married
					usr.date=0//You are not married
					M.date=0//The person you divorced with is not married
				if("No")//If you choose No...
					..()//Nothing happens

mob//For mobs only
	var//A variable
		date=0//Marry variable
		datingtext="No One"//Define this into a stat in a stat panel if you want the person to see who he/she is married to