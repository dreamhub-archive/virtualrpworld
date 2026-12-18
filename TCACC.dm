

world
	view = 6
	tick_lag = 2
	loop_checks = 0

client
	script = "<STYLE>BODY {background: black; color: white}  IMG.icon{width:60;height:60}</STYLE>"


client
	verb
		Save()
			set category = "Communication"
			usr << "Saving Character..."
			sleep(10)
			usr << "Save Complete"
			usr <<sound('saved.wav')
