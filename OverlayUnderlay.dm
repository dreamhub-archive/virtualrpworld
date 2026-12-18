mob/verb/Overlay(s as icon)
	set category="Setup"
	switch(alert(usr, "Do You Want To Add Or Remove Overlay?","Overlay?","Add","Remove"))
		if("Add")//If you choose Add...
			usr.overlays += s
		if("Remove")//If you choose Remove...
			usr.overlays -= s

mob/verb/Underlay(s as icon)
	set category="Setup"
	switch(alert(usr, "Do You Want To Add Or Remove Underlay?","Underlay?","Add","Remove"))
		if("Add")//If you choose Add...
			usr.underlays += s
		if("Remove")//If you choose Remove...
			usr.underlays -= s