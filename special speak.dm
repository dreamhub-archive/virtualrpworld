mob/Admin/verb
	OOC3(T as text)
		set category = "Communication"
		set name = "WorldSay"
		world << "{\icon[usr.faceicon]}<B><font color =teal>{GM}<font color = red>[usr] Worldsays: [T]"
	OOC2(T as text)
		set category = "Communication"
		set name = "WorldSay"
		world << "{\icon[usr.faceicon]}<B><font color =teal>{MGM}<font color = red>[usr] Worldsays: [T]"
	OOC4(T as text)
		set category = "Communication"
		set name = "WorldSay"
		world << "{\icon[usr.faceicon]}<B><font color =teal>{Temp GM}<font color = red>[usr] Worldsays: [T]"

mob/host/verb
	OOC5(T as text)
		set category = "Communication"
		set name = "WorldSay"
		world << "{\icon[usr.faceicon]}<B><font color =teal>{Host}<font color = red>[usr] Worldsays: [T]"