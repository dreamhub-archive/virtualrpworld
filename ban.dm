//* Donated By: TotallyGohan - Ban Code *//

proc/BanGuy(mob/M as mob)
	var/savefile/F = new("Bans.sav")
	F["[M.key]"] << M.key
proc/CheckBan(mob/M as mob)
	var/savefile/F = new("Bans.sav")
	var/checking
	F["[M.key]"] >> checking
	if(M.key == checking)
		M << "You have been banned!"
		del(M)
mob/Admin/verb/Ban(mob/M as mob in world)
	set name="Ban"
	set category="Majin Skills"
	BanGuy(M)
	alert("You banned [M]!","Ban")
	del(M)