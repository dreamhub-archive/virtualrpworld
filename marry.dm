mob//For the mobs
	verb//A verb
		Marry(mob/M in world)//Defining the marry verb
			set name="Marry"//The name as "Marry"
			set desc="Marry someone."//Description
			set category="Communication"//Default category
			if(M==usr)//If you choose yourself...
				usr << "<font color=#0F75E7>You can't marry yourself."//This is displayed
				return//The verb does not have any effect if you try to marry yourself
			if(usr.marry==1)//If you are already married...
				usr << "<font color=#0F75E7>You are already married."//This is displayed stating that you cannot marry someone if you are already married
				return//Verb has no effect
			if(M.key==null)//If you are trying to marry anything else other than a person...
				usr << "<font color=#0F75E7>You can't marry NPC's."//It will display this stating you may not marry NPC's
				return//Statement has no effect
			switch(alert(usr, "Are you sure you want to marry [M.name]?","Marrying [M.name]?","Yes","No"))//If none of the above applies, ask a question if you really want to marry the person
				if("Yes")//If you choose Yes...
					switch(alert(M,"[usr] wishes to marry you, do you accept?","Marrying [M.name]","Yes","No"))//It asks the person if they'd like to accept
						if("Yes")//If that person chooses Yes...
							world << "<b><font color=red>[M.name] has married [usr.name]!"//Then it announces it to the world
							usr.marrytext=M.name//The user's marrytext variable will show who you have just married
							M.marrytext = usr.name//The person that married you will have his/her variable of marrytext changed to your name
							usr.marry=1//You are now married stopping you from marrying again
							M.marry=1//The person who married you will now be stopped from marrying someone else
						if("No")//If the person chooses No...
							world << "<font color=red><b>[M.name] has rejected [usr.name]!"//It tells the world who has rejected who
							..()//Nothing else will happen
		Divorce(mob/M)//Divorce verb
			set name="Divorce"//The name set as "Divorce"
			set desc="Divorce from the person you married."//Description of divorce
			set category="Communication"//The tab it will be in
			if(usr.marry==0)//If you are not married...
				usr << "<font color=#0F75E7>You can't divorce if you are not married."//You will see this, stating you have not married anyone and cannot divorce from no one
				return//Nothing has happened with this verb
			switch(alert(usr, "Are you sure you want to divorce with [usr.marrytext]?","Divorcing with [usr.marrytext]","Yes","No"))//Asks if you'd like to divorce from this person
				if("Yes")//If you choose Yes...
					world << "<b><font color=red>[usr.name] has divorced with [usr.marrytext]."//Tells the world you have divorced
					usr.marrytext="No One"//You are now not married
					M.marrytext="No One"//The person who you divorced with is now not married
					usr.marry=0//You are not married
					M.marry=0//The person you divorced with is not married
				if("No")//If you choose No...
					..()//Nothing happens

mob//For mobs only
	var//A variable
		marry=0//Marry variable
		marrytext="No One"//Define this into a stat in a stat panel if you want the person to see who he/she is married to