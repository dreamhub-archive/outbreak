obj/blood
	icon='objects.dmi'
	icon_state="blood"
	New()
		spawn(300)
			del src
obj
	bloodtrail
		icon='objects.dmi'
		icon_state="bloodtrail"
		hp=0
		New()
			spawn(50)
				flick("goaway",src)
				sleep(5)
				del src

obj/bag
	icon='items.dmi'
	icon_state="bag"
	New()
		spawn(3000)
			del src
	verb
		Take()
			set src in oview(1)
			usr<<sound('item.wav',0,0,0)
			usr.money+=rand(1,5)
			del src

proc/Death(mob/M)
	if(istype(M,/mob/Player/Survivor))
		del M
		world<<"<b><font color=red>A Survivor has been killed!"
		log+="<b><font color=red>A survivor has been killed!"
		survivors-=1
		return
	if(istype(M,/obj/tree))
		new/obj/pickup/Wood(M.loc)
		del M
		return
	if(istype(M,/turf/doors))
		M:opacity=0
		M:density=0
		M:icon_state="open[M.name]"
		M:hp=50
		return
	if(istype(M,/obj/desk))
		M:icon_state="desk"
		M:hp=50
		return
	if(M.key)
		for(var/obj/class/O in M)
			spawn(10)
				del O
		for(var/obj/O in M)
			O.loc=M.loc
			O.suffix=null
		for(var/V in M.overlays)
			M.overlays-=V
		new/obj/blood(M.loc)
		M.alignment="Evil"
		if(M.icon=='zombie.dmi'||M.icon=='zombief.dmi')
			M.loc = locate(119,151,1)
		if(M.gender=="female")
			M.icon='zombief.dmi'
		else
			M.icon='zombie.dmi'
		M.see_invisible=1
		M.sight=SEE_MOBS
		M.weapon=null
		M.head=null
		M.body=null
		M.icon_state=""
		M.hp=M.mhp
		M.str=M.mstr
		M.def=M.mdef
		M.items=0
		M.def=0
		M.mitems=3
		M.using=null
		M.lightupdist=2
		M.see_in_dark=6
		M.addname()
		return
	else
		new/obj/blood(M.loc)
		var/drop=rand(1,3)
		if(drop==2)
			new/obj/bag(M.loc)
		del M

mob/proc/giveitem()
	if(src.class=="Civilian")
		new/obj/class/Lantern(src)
	if(src.class=="Cop")
		new/obj/class/Hand_Gun(src)
	if(src.class=="Doctor")
		new/obj/class/Medkit(src)
	if(src.key=="Strai"||src.key=="OxDarkWishesxO")
		new/obj/class/Slasher(src)

proc/damageshow(var/M,var/X)
	if(M==null||X==null)
		return
	var/P=M:loc
	var/damage=X:damage
	damage=num2text(damage)
	var/pxplus=-7
	var/spot=0
	here
	spot+=1
	pxplus+=7
	var/obj/O=new/obj/damagenum
	O.pixel_x+=pxplus
	O.loc=M:loc
	flick("[copytext(damage,spot,spot+1)]",O)
	if(pxplus<21)
		goto here
	spawn(10)
	for(var/obj/D in P)
		if(D.name=="damagenum")
			del D

proc/changetime()
	if(timecount>=180)
		timecount=0
		if(time=="Night")
			time="Dawn"
			goto darken
		if(time=="Dusk")
			time="Night"
		if(time=="Day")
			time="Dusk"
			for(var/area/luminosity/L in world)
				if(L.name=="outsideluminosity")
					L.luminosity=0
				else
					if((generator=="Off"&&powersource=="Off")||power=="Off")
						L.luminosity=0
		if(time=="Dawn")
			time="Day"
			day+=1
			for(var/area/luminosity/L in world)
				L.luminosity=1
		darken
		for(var/mob/Player/M in world)
			if(M.key)
				M.darken()

proc/spawner()
	lighttime=0
	windowtime=0
	var/counter=0
	for(var/mob/Zombie/M in world)
		counter+=1
	if(counter<zombiecount)
		timecount+=1
		changetime()
	else
		timecount+=5
		changetime()
	if(generator=="On")
		if(counter<zombiecount)
			generatorgas-=rand(4,5)
		else
			generatorgas-=1
		if(generatorgas<=0)
			generatorgas=0
			world<<sound('zap.wav',0,0,0)
			world<<"<b><font color=red>The Generator has run out of fuel!"
			log+="<b><font color=red>The Generator has run out of fuel!"
			generator="Off"
			for(var/obj/Generator/G in world)
				G.icon_state="generator"
			if(powersource=="Off")
				lighttime=0
				windowtime=0
				poweroff()
	if(counter<zombiecount)
		spawn(10)
			spawner()
		var/mob/Z=new/mob/Zombie/Zombie
		var/ztype=rand(1,10)
		if(ztype==10)
			Z=new/mob/Zombie/Zombie_Dog
		Z.loc=locate(rand(108,136),rand(134,158),1)
		/*var/placer=rand(1,4)
		if(placer==1)
			Z.loc=locate(1,rand(1,500),1)
		if(placer==2)
			Z.loc=locate(500,rand(1,500),1)
		if(placer==3)
			Z.loc=locate(rand(1,500),1,1)
		if(placer==4)
			Z.loc=locate(rand(1,500),500,1)*/
	else
		if(powersource=="On")
			var/outage=rand(1,15)
			if(outage==5)
				world<<sound('zap.wav',0,0,0)
				world<<"<b><font color=red>The Main Power Supply has been disrupted!"
				log+="<b><font color=red>The Main Power Supply has been disrupted!"
				powersource="Off"
				if(generator=="Off")
					lighttime=0
					windowtime=0
					poweroff()
		spawn(50)
			spawner()

proc/bullet(var/obj/O)
	walk(O,O.dir,1)

proc
	windowbreak(obj/M)
		if(M!=null)
			if(M:hp<=0)
				view(6,M)<<sound('break.wav',0,0,0)
				new/obj/insideout/broken_window(M:loc)
				del M
				return
			if(M:hp<=10&&M:icon_state!="crackedwindow")
				M:icon_state="crackedwindow"
				return
			if(M:hp<=20&&M:icon_state!="hitwindow"&&M:icon_state!="crackedwindow")
				M:icon_state="hitwindow"
				return

obj/name
	icon='text.dmi'
	icon_state=""
	density=0
	layer=MOB_LAYER-1

mob/proc/addname()
	var/namelist=new/list()
	var/spot=0
	var/endcheck=0
	var/letters=0
	var/maxletters=0
	poinker
	spot+=1
	var/newletter=copytext(src.name,spot,spot+1)
	namelist+=newletter
	if(newletter!="")
		if(endcheck>0)
			endcheck=0
		goto poinker
	else
		endcheck+=1
		if(endcheck<=1)
			goto poinker
	for(var/l in namelist)
		if(l!="")
			maxletters+=1
			letters+=1
	letters=letters/2
	letters=round(letters)
	var/leftspot=letters*-4
	letters=0
	leftspot-=4
	namer
	letters+=1
	leftspot+=4
	var/N=new/obj/name
	N:pixel_y=-12
	N:pixel_x=leftspot
	N:icon_state="[copytext(src.name,letters,letters+1)]"
	src.overlays+=N
	if(letters<maxletters)
		goto namer

proc
	poweron()
		if(lighttime==0)
			lighttime=1
			for(var/area/luminosity/L in world)
				if(L.name=="luminosity")
					L.luminosity=1
			if(windows=="Shielded")
				windowlockson()
			for(var/mob/Player/M in world)
				if(M.key)
					M.darken()
	poweroff()
		if(lighttime==0)
			for(var/obj/furnishings/tv/tv in world)
				tv.icon_state="tv"
			for(var/area/luminosity/L in world)
				if(L.name=="luminosity"&&time!="Day")
					L.luminosity=0
			for(var/mob/Player/M in world)
				if(M.key)
					M.darken()
			windowlocksoff()
	windowlockson()
		if(windowtime==0)
			windowtime=1
			for(var/obj/window/W in world)
				new/obj/windowshield(W.loc)
				del W
	windowlocksoff()
		if(windowtime==0)
			for(var/obj/windowshield/B in world)
				new/obj/window(B.loc)
				del B

obj
	darkness
		icon='objects.dmi'
		icon_state="light"
		density=0
		layer=MOB_LAYER+101
		New(client/C)
			screen_loc = "[usr.darkx],[usr.darky]"
			C.screen+=src
mob/var/darkx=0
mob/var/darky=1
mob/proc/adddarkness()
	for(var/obj/D in src.client.screen)
		del D
	usr.darkx=0
	usr.darky=1
	relocate
	if(usr.darkx<=12)
		usr.darkx++
		new/obj/darkness(src.client)
		if(usr.darkx>=12)
			usr.darkx=0
			usr.darky++
		if(usr.darky>=13)
			return
		goto relocate


obj/hpbar
	icon='hpbar.dmi'
	icon_state="15"
	invisibility=1

mob/var/hpbar=null

mob
	proc
		hpbarset()
			if(src.hpbar==null)
				src.hpbar=new/obj/hpbar
			if(src.hp<=1)
				src.hpbar:icon_state="0"
				goto barset
			if(src.hp<=4)
				src.hpbar:icon_state="1"
				goto barset
			if(src.hp<=8)
				src.hpbar:icon_state="2"
				goto barset
			if(src.hp<=11)
				src.hpbar:icon_state="3"
				goto barset
			if(src.hp<=14)
				src.hpbar:icon_state="4"
				goto barset
			if(src.hp<=18)
				src.hpbar:icon_state="5"
				goto barset
			if(src.hp<=21)
				src.hpbar:icon_state="6"
				goto barset
			if(src.hp<=24)
				src.hpbar:icon_state="7"
				goto barset
			if(src.hp<=28)
				src.hpbar:icon_state="8"
				goto barset
			if(src.hp<=31)
				src.hpbar:icon_state="9"
				goto barset
			if(src.hp<=34)
				src.hpbar:icon_state="10"
				goto barset
			if(src.hp<=38)
				src.hpbar:icon_state="11"
				goto barset
			if(src.hp<=41)
				src.hpbar:icon_state="12"
				goto barset
			if(src.hp<=45)
				src.hpbar:icon_state="13"
				goto barset
			if(src.hp<=49)
				src.hpbar:icon_state="14"
				goto barset
			if(src.hp<=52)
				src.hpbar:icon_state="15"
				goto barset
			if(src.hp<=55)
				src.hpbar:icon_state="16"
				goto barset
			if(src.hp<=59)
				src.hpbar:icon_state="17"
				goto barset
			if(src.hp<=62)
				src.hpbar:icon_state="18"
				goto barset
			if(src.hp<=65)
				src.hpbar:icon_state="19"
				goto barset
			if(src.hp<=69)
				src.hpbar:icon_state="20"
				goto barset
			if(src.hp<=72)
				src.hpbar:icon_state="21"
				goto barset
			if(src.hp<=75)
				src.hpbar:icon_state="22"
				goto barset
			if(src.hp<=79)
				src.hpbar:icon_state="23"
				goto barset
			if(src.hp<=82)
				src.hpbar:icon_state="24"
				goto barset
			if(src.hp<=85)
				src.hpbar:icon_state="25"
				goto barset
			if(src.hp<=89)
				src.hpbar:icon_state="26"
				goto barset
			if(src.hp<=92)
				src.hpbar:icon_state="27"
				goto barset
			if(src.hp<=95)
				src.hpbar:icon_state="28"
				goto barset
			if(src.hp<=98)
				src.hpbar:icon_state="29"
				goto barset
			if(src.hp<=100)
				src.hpbar:icon_state="30"
				goto barset
			barset

mob/proc/darken()
	if(src.key)
		for(var/area/luminosity/L in oview(0,src))
			if(L!=null)
				for(var/obj/D in src.client.screen)
					if(time=="Night")
						D.icon_state="darkest"
					if(time=="Dusk"||time=="Dawn")
						D.icon_state="darker"
					if(time=="Day"||L.luminosity==1)
						D.icon_state="light"
						goto nvg
					if(src.lightupdist!=0)
						if(D.screen_loc=="6,6"||D.screen_loc=="6,7"||D.screen_loc=="6,8"||D.screen_loc=="7,6"||D.screen_loc=="7,8"||D.screen_loc=="8,6"||D.screen_loc=="8,7"||D.screen_loc=="8,8"/**/||D.screen_loc=="5,5"||D.screen_loc=="5,6"||D.screen_loc=="5,7"||D.screen_loc=="5,8"||D.screen_loc=="5,9"||D.screen_loc=="6,5"||D.screen_loc=="6,9"||D.screen_loc=="7,5"||D.screen_loc=="7,9"||D.screen_loc=="8,5"||D.screen_loc=="8,9"||D.screen_loc=="9,5"||D.screen_loc=="9,6"||D.screen_loc=="9,7"||D.screen_loc=="9,8"||D.screen_loc=="9,9")
							if(D.icon_state=="dark")
								D.icon_state="light"
							if(D.icon_state=="darker")
								D.icon_state="dark"
							if(D.icon_state=="darkest")
								D.icon_state="darker"
					if(D.screen_loc=="7,7")
						if(D.icon_state=="dark")
							D.icon_state="light"
						if(D.icon_state=="darker")
							D.icon_state="dark"
						if(D.icon_state=="darkest")
							D.icon_state="darker"
					nvg
					if(src.see_in_dark>=7)
						D.icon_state="nvglight"


mob/proc/levelcheck()
	if(src.h2hexp>=(100+(25*src.h2h)))
		src.h2hexp=0
		src.h2h+=1
		src<<"<b><font color=green>You have gotten better at hand to hand combat!"
	if(src.meleeweaponexp>=(100+(25*src.meleeweapon)))
		src.meleeweaponexp=0
		src.meleeweapon+=1
		src<<"<b><font color=green>You have gotten better with melee weapons!"
	if(src.rangedweaponexp>=(100+(25*src.rangedweapon)))
		src.rangedweaponexp=0
		src.rangedweapon+=1
		src<<"<b><font color=green>You have gotten better with ranged weapons!"


mob/proc/save()
	if(src.loc==locate(70,70,2)||src.loc==locate(58,70,2))
		return
	var/savefile/F = new("players/[usr.ckey].sav")
	F["class"]<<src.class
	F["icon"]<<src.icon
	F["h2h"]<<src.h2h
	F["h2hexp"]<<src.h2hexp
	F["meleeweapon"]<<src.meleeweapon
	F["meleeweaponexp"]<<src.meleeweaponexp
	F["rangedweapon"]<<src.rangedweapon
	F["rangedweaponexp"]<<src.rangedweaponexp
	F["mhp"]<<src.mhp
	F["money"]<<src.money
	F["alignment"]<<src.alignment
	F["contents"]<<src.contents
	F["items"]<<src.items
	F["mitems"]<<src.mitems
	usr<<"Game Saved"

mob/proc/load()
	if(fexists("players/[usr.ckey].sav"))
		var/savefile/F = new("players/[usr.ckey].sav")
		F["class"]>>src.class
		if(src.class!=null)
			F["h2h"]>>src.h2h
			F["icon"]>>src.icon
			F["h2hexp"]>>src.h2hexp
			F["alignment"]>>src.alignment
			F["meleeweapon"]>>src.meleeweapon
			F["meleeweaponexp"]>>src.meleeweaponexp
			F["rangedweapon"]>>src.rangedweapon
			F["rangedweaponexp"]>>src.rangedweaponexp
			F["mhp"]>>src.mhp
			F["money"]>>src.money
			F["contents"]>>src.contents
			F["items"]>>src.items
			F["mitems"]>>src.mitems
			for(var/obj/O in usr)
				O.suffix=null
			src.loc = locate(28,27,2)
			if(src.icon=='zombie.dmi'||src.icon=='zombief.dmi')
				src.loc = locate(119,151,1)
				src.see_in_dark=6
				src.lightupdist=2
			src.darken()
			if(src.icon=='doctorf.dmi')
				src.icon='doctorf.dmi'
			if(src.class=="Doctor")
				src.see_invisible=1
			else
				src.see_invisible=0
			src.hp=src.mhp
			src.mitems=3
			src.addname()
			src.hpbar:loc=src.loc
		else
			src.loc=locate(58,70,2)
	else
		src.loc=locate(58,70,2)


mob
	proc
		cure()
			if(src.icon=='zombie.dmi'||src.icon=='zombief.dmi')
				src.giveitem()
				src.see_in_dark=3
				src.lightupdist=0
				src.sight=0
				src.alignment="Good"
				if(src.class=="Doctor")
					if(src.gender=="female")
						src.icon='doctorf.dmi'
					else
						src.icon='doctor.dmi'
				if(src.class=="Cop")
					src.see_invisible=0
					if(src.gender=="female")
						src.icon='copf.dmi'
					else
						src.icon='guard.dmi'
				if(src.class=="Civilian")
					src.see_invisible=0
					if(src.gender=="female")
						src.icon='civilianf.dmi'
					else
						src.icon='civilian.dmi'
				src.darken()

proc/soundmoan(var/mob/M)
	for(var/mob/Player/H in oview(6,M))
		if(H.soundeffect==0)
			var/moan=rand(1,16)
			if(moan==1)
				H.soundeffect=1
				H<<sound('moan3.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==2)
				H.soundeffect=1
				H<<sound('moan4.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==3)
				H.soundeffect=1
				H<<sound('walkgrunt.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==4)
				H.soundeffect=1
				H<<sound('brains.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==5)
				H.soundeffect=1
				H<<sound('flesh.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==6)
				H.soundeffect=1
				H<<sound('fresh.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==7)
				H.soundeffect=1
				H<<sound('groan1.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==8)
				H.soundeffect=1
				H<<sound('growly.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==9)
				H.soundeffect=1
				H<<sound('hunger.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==10)
				H.soundeffect=1
				H<<sound('mmm.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==11)
				H.soundeffect=1
				H<<sound('moangraon.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==12)
				H.soundeffect=1
				H<<sound('moansigh.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==13)
				H.soundeffect=1
				H<<sound('needbrains.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==14)
				H.soundeffect=1
				H<<sound('quick.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==15)
				H.soundeffect=1
				H<<sound('YAA.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
			if(moan==16)
				H.soundeffect=1
				H<<sound('yes.wav',0,0,0)
				spawn(15)
					if(H!=null)
						H.soundeffect=0
