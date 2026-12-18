mob
	Login()
		src.faceicon= 'face.dmi'
		usr <<sound('OS Opening.mid')
		if(!host)
			var/list/hostqual = list("127.0.0.1",world.address)
			if(hostqual.Find(src.client.address) || isnull(src.client.address))
				host = src //make the client tha host
		if(src.key == "Gohanks_ssj2")
			src.faceicon= 'evilssjcrono.bmp'
			src<<"<font color = purple><B>You Are Gohan The Master GM"
			world<<"<font color =navy> <b><i><center><font size = 5>*</font><i>The Master Of Games [src]<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Boot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Add_Temp_GM
			usr.verbs += /mob/Admin/verb/Remove_Temp_GM
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC2
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/Ban
			usr.verbs += /mob/Admin/verb/School_Start
			usr.verbs += /mob/Admin/verb/SSJ_Crono
			usr.verbs += /mob/Admin/verb/Crono

		if(src.key == "Cara Lina")
			icon = 'marle2.dmi'
			src<<"<font color = blue><B>You Are Cara The Master GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><Here Comes The Beutaful Miss [src] To Save The School<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Boot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Add_Temp_GM
			usr.verbs += /mob/Admin/verb/Remove_Temp_GM
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC2
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start
			usr.verbs += /mob/Admin/verb/Ban

		if(src.key == "Yoku")
			icon = 'tien.dmi'
			usr.overlays += 'armor5.dmi'
			src<<"<font color = blue><B>You Are Yoku The GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><i>The Master Of Zeta Wars [src]<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Boot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC3
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start

		if(src.key == "Goku7")
			src<<"<font color = blue><B>You Are Goku The GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><i>The Master Of Genisis Games [src]<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Boot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC3
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start

		if(src.key == "Soori-99")
			src<<"<font color = blue><B>You Are Soori The Master GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><i>The Master Of Coding Games [src]<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC2
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start
			usr.verbs += /mob/Admin/verb/Boot

		if(src.key == "Aznhero")
			src<<"<font color = blue><B>You Are Xian The GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><i>Bow To The Master Of RPs Sir [src]<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC3
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start
			usr.verbs += /mob/Admin/verb/Boot

		if(src.key == "Kai The Master Beyblader")
			icon = 'Kai.dmi'
			src<<"<font color = blue><B>You Are Kai The GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><i>Here Comes SSJ Sir [src] To Save The Blade Breakers<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC3
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start
			usr.verbs += /mob/Admin/verb/Boot

		if(src.key == "VegetaSSJ5")
			src<<"<font color = blue><B>You Are Vegeta The GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><i>Here Comes SSJ5 [src] To Save Kakorotto From Evil<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC3
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start
			usr.verbs += /mob/Admin/verb/Boot

		if(src.key == "R.J.T")
			icon = 'max.dmi'
			src<<"<font color = blue><B>You Are Max The GM"
			world<<"<font color =silver> <b><i><center><font size = 5>*</font><Here Comes [src] To Let It Rip For The BladeBreakers<font size = 5>*</font>"//special log on saying
			usr.verbs += /mob/Admin/verb/Destroy // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Create // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Summon // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Boot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Reboot // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/Rename // Lets add this verb to the GM
			usr.verbs += /mob/Admin/verb/AdminLogout
			usr.verbs += /mob/Admin/verb/Special_Announce
			usr.verbs += /mob/Admin/verb/Inform
			usr.verbs += /mob/Admin/verb/AdminTeleport
			usr.verbs += /mob/Admin/verb/Add_Temp_GM
			usr.verbs += /mob/Admin/verb/Remove_Temp_GM
			usr.verbs += /mob/Admin/verb/Edit
			usr.verbs += /mob/Admin/verb/OOC3
			usr.verbs += /mob/Admin/verb/Embarass
			usr.verbs += /mob/Admin/verb/MakeTalk
			usr.verbs += /mob/Admin/verb/GiveAttack
			usr.verbs += /mob/Admin/verb/Rewards1
			usr.verbs += /mob/Admin/verb/School_Start

		..()


	Logout()
		world<<"<font color = blue>[usr] has logged out"
		del(src)