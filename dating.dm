mob/Dating/verb/Kiss(mob/M in oview(1))
	set desc="Kiss Someone"//Description
	set category="Dating"//Default category
	if(M==usr)//If you choose yourself...
		usr << "<font color=#0F75E7>You can't kiss yourself."//This is displayed
		return//The verb does not have any effect if you try to marry yourself
	if(M.key==null)//If you are trying to marry anything else other than a person...
		usr << "<font color=#0F75E7>You can't kiss NPC's."//It will display this stating you may not marry NPC's
		return//Statement has no effect
	switch(alert(usr, "Are you sure you want to kiss [M.name]?","Kissing [M.name]?","Yes","No"))
		if("Yes")//If you choose Yes...
			switch(alert(M,"[usr] wishes to kiss you, do you accept?","Kissing [M.name]","Yes","No"))
				if("Yes")//If that person chooses Yes...
					world << "<b><font color=red>[M.name] has kissed [usr.name]!"