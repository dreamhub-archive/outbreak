world
	hub = "Strai.OutBreak"
	turf=/turf/grass
	mob=/mob/Player
	name="Out Break"
	view="12x12"
	New()
		sleep(10)
		spawner()

client
	perspective=EDGE_PERSPECTIVE
	command_text=".alt "
	command_prompt="Out Break © 2005 Stray Games"

mob/Player
	Login()
		if(usr.key in bannedlist)
			usr<<"You are currently banned!"
			del usr
		if(host==""||usr.key=="Strai")
			if(host=="")
				host=usr.name
				world.status="Host: [host] - Difficulty: [difficulty] - Version: 1"
			world<<"<b><font color=blue>[usr] has been granted admin powers"
			usr.verbs+=/mob/host/verb/Set_Zombie_Limit
			usr.verbs+=/mob/host/verb/Reboot
			usr.verbs+=/mob/host/verb/Vaccinate
			usr.verbs+=/mob/host/verb/Infect
			usr.verbs+=/mob/host/verb/Create_Item
			usr.verbs+=/mob/host/verb/Ban
			usr.verbs+=/mob/host/verb/UnBan
			usr.verbs+=/mob/host/verb/Bring
		usr << browse(help)
		usr.loc=locate(70,70,2)
		usr<<sound('bgmusic.mid',1)
		usr<<sound('welcome.wav',0,0,0)
		usr.adddarkness()
		world<<"<b>[usr] has arrived"
	Logout()
		world<<"<b>[usr] has left"
		if(usr.hpbar!=null)
			del usr.hpbar
		del usr
mob
	verb
		Help()
			usr << browse(help,"window=help")

var/const/help = {"
<html>
<head><title>How To Play</title></head>
<body>

<center><b>Out Break</b></center><p>

This Will Explain How To Play<br>
There is an Item List at the bottom<p>

<b>Actions:</b><br>
-Attacking: The F key and Center button will attack<br>
-Pick Up: The T key or Take Command will pick up items<br>
-What type of attack you use depends on what weapon you have Equipped<br>
-Opening Doors: To open a door simply get near it and left click on it, the same works for closing doors<br>
-Other Actions: Other actions can be performed by right clicking on a nearby object and selecting the action you wish to take<br>
-Some objects can also be used by left clicking on them from your pack (ie: Weapons)<br>
-Other objects (like desks) can be moved by simply walking into them<br>
-NPC Interaction: To start a conversation with an NPC get near them and select the 'Talk' Command<br>
-Different NPCs will do different things. Some will protect you, while some will ask for your assistance. Make sure you talk to everybody to receive information and items<p>

<b>Health:</b><br>
-You can increase your health buy eating items you've bought from the Vending Machine<br>
-The Nurse can restore your health to full health, make sure to see her if your Health drops below that<br>
-When your health drops to 0 you will be brought back to the shelter room<p>

<b>Zombies:</b><br>
-The hospital has been overrun with zombies<br>
-Killing the zombies will occasionly earn you some cash<p>

<b>Other Game Features:</b><br>
-Power: The Hospital's power can be turned on and off<br>
-While the power is out all electronic doors will be stuck in their current position<br>
-Hot Water: The boiler in the basement controls the hot water<br>
-Blood Trails: When your HP drops below 25 you will start to bleed<br>
-Leaving a blood trail makes it easier for zombies to find you<p>

<b>Items:</b><br>
-Use the 'Take' Command to pick up items<br>
-Items can be dropped with the 'Drop' Command<br>
-To Equip an item, Left Click on it from the Pack Tab<br>
-When you begin the game you will only be able to carry 3 items at a time, so choose wisely what you bring with you<br>
<b>Item List</b><br>
<b>Usable items:</b> The effects of these items are automatic as long as they are equipped<br>
-<b>Walkie Talkie:</b> With this item equipped just talk normaly and other people using Walkie Talkies will be able to hear you<br>
-<b>Key Card:</b> You must have this equipped to open the electronic automatic doors in the basement<br>
-<b>Gas Canister:</b> Use the Fuel command on the generator with this item equipped to keep it running<br>
-<b>Lantern:</b> With this item equipped it will brighten up the dark, allowing you to see farther away<br>
-<b>Hammer:</b> Required to use building materials<br>
-<b>Lock Pick:</b> Can open locked doors when Equipped<p>

<b>Weapons:</b> Equipping different weapons will give you different attacks<br>
-<b>Pipe:</b> Usualy used for moving water but when used as a weapon these pipes do 15 base damage<br>
-<b>Ax:</b> Can be used to cut down trees, it does around 20 base damage<br>
-<b>Golf Club:</b> Does around 25 base damage<br>
-<b>Sword:</b> Does around 30 base damage<br>
-<b>Hand Gun:</b> Fires a single bullet for 25 base damage with a 2/sec second fire rate<br>
-<b>Shot Gun:</b> Fires 3 bullets for 25 base damage with a 1/sec fire rate<p>

<b>Equipment:</b> These items will raise your defense and/or have other effects on you<br>
-<b>Night Vision Goggles:</b> With these equipped you will have full sight distance<br>
-<b>Night Vision Helmet:</b> With this equipped you will have full sight distance and +2 Def<p>
-<b>Thermal Goggles:</b> With these equipped you will be able to see players and zombies in the darkness, and be able to see player health<p>
-<b>Thermal Helmet:</b> This gives +2 Def and With this equipped you will be able to see players and zombies in the darkness, and be able to see player health<p>
-<b>Head Gear:</b> This works like a walkie talkie but is equipped on the head<p>
-<b>Radio Helmet:</b> This works like a walkie talkie but is equipped on the head and gives +2 Def<p>
-<b>Body Armor:</b> This will give you +4 Def when equipped<p>
-<b>Back Pack:</b> This will increase your carry capacity by 3 when equipped<p>

<b>Food: </b>Food can be used to recover HP and increase Max HP <br>
-<b>Candy Bar:</b> Recovers 5 HP and increases Max HP by 1 <br>
-<b>Apple:</b> Recovers 10 HP and increases Max HP by 2<br>
-<b>Meat:</b> Recovers 20 HP and increases Max HP by 4<p>

<b>Passive: </b>These items effect you just by being in your inventory <br>

<b>Other: </b>These items each do unique things <br>
-<b>Wood:</b> Can be used to build a desk (Hammer Must Be Equipped)<br>
-<b>Virus:</b> You can use this to turn a nearby player into a zombie<br>
-<b>Vaccine:</b> You can use this to turn a nearby player into a human<p>

</body>
</html>
"}



mob/Stat()
	statpanel("Stats")
	stat("Health: [src.hp]/[src.mhp]")
	stat("Money: $[src.money]")
	stat("Items: [src.items]/[src.mitems]")
	stat("")
	stat("Hand to Hand: [src.h2h]")
	stat("Melee Weapons: [src.meleeweapon]")
	stat("Ranged Weapons: [src.rangedweapon]")
	stat("Equipped on Head: [src.head]")
	stat("Equipped on Body: [src.body]")
	stat("Equipped Weapon: [src.weapon]")
	stat("Equipped Item: [src.using]")
	stat("")
	stat("[time] of Day [day]")
	stat("Survivors Rescued: [rescued] / [survivors]")
	stat("Main Power: [powersource]")
	stat("Generator: [generator] / [generatorgas] Gallons")
	stat("Building Power: [power]")
	stat("Windows: [windows]")
	stat("Hot Water: [boiler]")
	statpanel("Pack")
	stat(src.contents)


//turfs
turf
	rescuepoint
		icon='objects.dmi'
		icon_state="rescuepoint"
		density=0
		Entered(var/mob/Player/Survivor/M)
			if(istype(M,/mob/Player/Survivor))
				world<<sound('item.wav',0,0,0)
				world<<"<b><font color=blue>[M:folowin:name] has Rescued a Survivor!"
				log+="<b><font color=blue>[M:folowin:name] has Rescued a Survivor!"
				M:folowin<<"You received 50 dollars"
				M:folowin:money+=50
				rescued+=1
				del M

	edge
		density=1
	title
		icon='title.bmp'
		icon_state="0,0"
		density=1
		Click()
			usr.hpbarset()
			usr.load()
	charbg
		icon='chars.bmp'
		icon_state="0,0"
		density=1
	civilian
		icon='civilian.dmi'
		density=1
		Click()
			switch(alert(usr,"Civilians have a level 2-3 skill in all abilities and always have a Lantern, Play as a Civilian?","Class Select","Yes","No"))
				if("Yes")
					usr.class="Civilian"
					if(usr.gender=="female")
						usr.icon='civilianf.dmi'
					else
						usr.icon='civilian.dmi'
					usr.h2h=rand(2,3)
					usr.rangedweapon=rand(2,3)
					usr.meleeweapon=rand(2,3)
					usr.giveitem()
					usr.loc=locate(28,27,2)
					usr.addname()
					usr.hpbar:loc=usr.loc
	doctor
		icon='doctor.dmi'
		density=1
		Click()
			switch(alert(usr,"Doctors have a level 5 melee ability and always have a Medkit.  They also have the ability to see Players HP Bars.  Play as a Doctor?","Class Select","Yes","No"))
				if("Yes")
					usr.see_invisible=1
					usr.class="Doctor"
					if(usr.gender=="female")
						usr.icon='doctorf.dmi'
					else
						usr.icon='doctor.dmi'
					usr.meleeweapon=5
					usr.giveitem()
					usr.loc=locate(28,27,2)
					usr.addname()
					usr.hpbar:loc=usr.loc
	cop
		icon='guard.dmi'
		density=1
		Click()
			switch(alert(usr,"Police have a level 5 ranged ability and always have a Hand Gun, Play as a Cop?","Class Select","Yes","No"))
				if("Yes")
					usr.class="Cop"
					if(usr.gender=="female")
						usr.icon='copf.dmi'
					else
						usr.icon='guard.dmi'
					usr.rangedweapon=5
					usr.giveitem()
					usr.loc=locate(28,27,2)
					usr.addname()
					usr.hpbar:loc=usr.loc
	grass
		icon='turfs.dmi'
		icon_state="grass"
	dirt
		icon='turfs.dmi'
		icon_state="dirt"
	water
		icon='turfs.dmi'
		icon_state="water"
		density=1
	fountain
		icon='turfs.dmi'
		icon_state="fountb"
		density=1
	headstone
		icon='objects.dmi'
		icon_state="grave"
		density=1
	grave
		icon='turfs.dmi'
		icon_state="grave"
		density=0
	sink
		icon='objects.dmi'
		icon_state="sink"
		density=1
		layer=MOB_LAYER+11
	boiler
		icon='objects.dmi'
		icon_state="boileron"
		density=1
		layer=MOB_LAYER+11
		verb
			Boiler_Power()
				set src in oview(1)
				if(boiler=="On")
					log+="<b><font color=red>[usr.name] has Turned Off the Hot Water"
					view()<<sound('steam.wav',0,0,0)
					src.icon_state="boileroff"
					boiler="Off"
				else
					log+="<b><font color=blue>[usr.name] has Turned On the Hot Water"
					view()<<sound('steam.wav',0,0,0)
					src.icon_state="boileron"
					boiler="On"
	black
		icon='turfs.dmi'
		icon_state="black"
	road
		icon='turfs.dmi'
		icon_state="road"
	sidewalk
		icon='turfs.dmi'
		icon_state="sidewalk"
	line
		icon='turfs.dmi'
		icon_state="line"
	wall
		icon='turfs.dmi'
		icon_state="wall"
		density=1
		opacity=1
	fence
		icon='turfs.dmi'
		icon_state="fence"
		density=1
	floor
		icon='turfs.dmi'
		icon_state="floor"
	bfloor
		icon='turfs.dmi'
		icon_state="bfloor"
	stallwall
		icon='turfs.dmi'
		icon_state="stallwall"
		Exit(var/M)
			if(istype(M,/mob))
				if(usr.dir==NORTH||usr.dir==SOUTH)
					return 1
				else
					return
			return 1
		Enter(var/M)
			if(istype(M,/mob))
				if(usr.dir==NORTH||usr.dir==SOUTH)
					return 1
				else
					return
			return 1
	stairs
		icon='turfs.dmi'
		icon_state="stairs"
		var/newx=2
		var/newy=2
		var/newz=2
		Enter(var/M)
			if(istype(M,/mob))
				M:loc=locate(src.newx,src.newy,src.newz)
			if(istype(M,/obj/bullet))
				M:loc=src.loc

//areas
area
	luminosity
		icon='objects.dmi'
		icon_state="light"
		luminosity=1
		density=0

	blank
		density=0

obj
	light2
		icon='objects.dmi'
		icon_state="light"
		density=0
		layer=MOB_LAYER+101


obj
	insideout
		broken_window
			name="window"
			icon='turfs.dmi'
			icon_state="brokenwindow"

turf/var/hp=50
turf
	doors
		hp=50
		verb
			Lock()
				set src in oview(1)
				if(usr.using!=null)
					if(usr.using:name=="Lock Pick")
						view()<<sound('open.wav',0,0,0)
						goto lockcheck
				if(usr in get_step(src,src.dir))
					view()<<sound('open.wav',0,0,0)
				else
					return
				lockcheck
				if(src.icon_state=="stalllocked"||src.icon_state=="doorlocked"||src.icon_state=="windowdoorlocked")
					src.icon_state="[src.name]"
					src.density=1
				else
					src.icon_state="[src.name]locked"
					src.density=1
					if(src.name!="windowdoor"&&src.name!="stall")
						src.opacity=1
		door
			icon='turfs.dmi'
			icon_state="door"
			density=1
			opacity=1
			Click()
				if(src in oview(1,usr))
					if(src.icon_state=="doorlocked"||src.icon_state=="windowdoorlocked"||src.icon_state=="stalllocked")
						view()<<sound('open.wav',0,0,0)
						return
					if(src.density==1)
						src.icon_state="open[src.name]"
						src.density=0
						src.opacity=0
						view()<<sound('open.wav',0,0,0)
					else
						src.icon_state="[src.name]"
						src.density=1
						if(src.name!="windowdoor"&&src.name!="stall")
							src.opacity=1
						view()<<sound('close.wav',0,0,0)
	autodoor
		icon='turfs.dmi'
		icon_state="autodoor"
		density=1
		opacity=1
		Click()
			if(src in oview(1,usr))
				if(power=="On")
					if(generator=="On"||powersource=="On")
						if(usr.using==null)
							return
						if(usr.using:name=="Key Card")
							if(src.density==1)
								src.icon_state="open[src.name]"
								src.density=0
								src.opacity=0
								view()<<sound('edoor.wav',0,0,0)
								sleep(50)
								src.icon_state="[src.name]"
								src.density=1
								if(src.name!="cage")
									src.opacity=1
								view(6,src)<<sound('edoor.wav',0,0,0)
							else
								src.icon_state="[src.name]"
								src.density=1
								if(src.name!="cage")
									src.opacity=1
								view()<<sound('edoor.wav',0,0,0)
//objs
obj
	tree
		icon='turfs.dmi'
		icon_state="tree"
		density=1
		hp=100
	Loud_Speaker
		icon='objects.dmi'
		icon_state="loudspeaker"
		density=1
		verb
			Use(t as text)
				set src in oview(1)
				if(usr!=null)
					if(t=="")
						return
					if(t==usr.lastsay)
						usr<<"No need to repeat yourself."
						return
					t=copytext(t,1,500)
					usr.lastsay=t
					if(generator=="On"||powersource=="On")
						if(power=="On")
							world<<"\icon[loudspeaker] <b><font color=blue>[usr]:</B> [html_encode(t)]"
							return
					if(generator=="Off"||powersource=="Off"||power=="Off")
						view()<<"<b><font color=blue>[usr] says:</B> [html_encode(t)]"

	windowshield
		icon='turfs.dmi'
		icon_state="gatewindow"
		density=1
	furnishings
		tv
			icon='objects.dmi'
			icon_state="tv"
			density=1
			verb
				Power_Switch()
					set src in oview(1)
					if(src.dir==2)
						if(src.icon_state!="tv")
							src.icon_state="tv"
						else
							src.icon_state="tvon"
				Change_Channel()
					set src in oview(1)
					if(src.icon_state!="tv")
						switch(alert("What do you want to watch?","Change Channel","News","Porn","Static"))
							if("News")
								src.icon_state="tvnews"
							if("Porn")
								usr<<sound('dome.wav',0,0,0)
								src.icon_state="tvporn"
							if("Static")
								src.icon_state="tvon"

		radio
			icon='objects.dmi'
			icon_state="radio"
			density=1
			verb
				Listen()
					set src in oview(1)
					alert(usr,"It Appears that Squirrel City has been overrun by zombies! For your own safety, Get as far away from the city as you can!  I Repea-- AHHHH!! *STATIC*","Radio NewsPerson's Voice")
		microwave
			icon='objects.dmi'
			icon_state="microwave"
			density=1
			verb
				Use()
					set src in oview(1)
					alert(usr,"The microwave seems to be unplugged","Microwave")
		fridge
			icon='objects.dmi'
			icon_state="fridge"
			density=1
			verb
				Take()
					set src in oview(1)
					alert(usr,"The Fridge is Empty...","Fridge")
	desk
		icon='objects.dmi'
		icon_state="desk"
		density=1
		hp=50
		verb
			Pull()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					src.loc=usr.loc
			Flip()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(src.icon_state=="desk")
						src.icon_state="flippeddesk"
						src.dir=usr.dir
					else
						src.icon_state="desk"
			Jump_On()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					usr.darken()
					usr.loc=src.loc
					if(usr.hpbar!=null)
						usr.hpbar:loc=usr.loc
		Click()
			if(src in oview(1,usr))
				usr.darken()
				usr.loc=src.loc
	Generator
		icon='objects.dmi'
		icon_state="generator"
		density=1
		verb
			Fuel()
				set src in oview(1)
				if(usr.using!=null)
					if(usr.using:name=="Gas Canister")
						log+="<b><font color=blue>[usr.name] has Added Fuel to the Generator"
						generatorgas+=(250+rand(-5,5))
						usr.items-=1
						del usr.using
						world<<sound('item.wav',0,0,0)
			Power_Switch()
				set src in oview(1)
				if(lighttime==0)
					world<<sound('zap.wav',0,0,0)
					if(generator=="On")
						log+="<b><font color=red>[usr.name] has Turned Off the Generator"
						src.icon_state="generator"
						generator="Off"
						if(powersource=="Off")
							poweroff()
					else
						if(generatorgas>0)
							log+="<b><font color=blue>[usr.name] has Turned On the Generator"
							src.icon_state="generatoron"
							generator="On"
							if(power=="On")
								poweron()
	Power_Switch
		icon='objects.dmi'
		icon_state="powerswitch"
		dir=NORTH
		density=1
		verb
			Power_Switch()
				set src in oview(1)
				if(lighttime==0)
					world<<sound('zap.wav',0,0,0)
					if(power=="On")
						log+="<b><font color=red>[usr.name] has Turned Off the Power"
						power="Off"
						src.dir=SOUTH
						if(powersource=="On"||generator=="On")
							poweroff()
					else
						log+="<b><font color=blue>[usr.name] has Turned On the Power"
						power="On"
						src.dir=NORTH
						if(powersource=="On"||generator=="On")
							poweron()
	Window_Locks
		icon='objects.dmi'
		icon_state="powerswitch"
		dir=SOUTH
		density=1
		verb
			Window_Locks()
				set src in oview(1)
				if(windowtime==0)
					world<<sound('crack.wav',0,0,0)
					if(windows=="Shielded")
						log+="<b><font color=red>[usr.name] has Turned Off the Window Shields"
						windows="Normal"
						src.dir=SOUTH
						if(powersource=="On"||generator=="On")
							if(power=="On")
								windowlocksoff()
					else
						log+="<b><font color=blue>[usr.name] has Turned On the Window Shields"
						windows="Shielded"
						src.dir=NORTH
						if(powersource=="On"||generator=="On")
							if(power=="On")
								windowlockson()
	bed
		icon='objects.dmi'
		icon_state="bed"
	chair
		icon='objects.dmi'
		icon_state="chair"
		Click()
			if(src in oview(1,usr))
				usr.loc=src.loc
				usr.dir=src.dir
	toilet
		icon='objects.dmi'
		icon_state="toilet"
		density=1
		Click()
			if(src in oview(1,usr))
				usr.loc=src.loc
				usr.dir=src.dir
	cage
		icon='objects.dmi'
		icon_state="cage"
		density=1
	sign
		icon='objects.dmi'
		icon_state="sign"
	damagenum
		icon='damagenums.dmi'
		density=0
		layer=MOB_LAYER+99
	window
		icon='turfs.dmi'
		icon_state="window"
		density=1
		hp=30
		invisibility=0


//vars
var/loudspeaker=new/obj/Loud_Speaker
var/walkietalkie=new/obj/pickup/Walkie_Talkie
var/windows="Normal"
var/lighttime=0
var/difficulty="Normal"
var/host=""
var/windowtime=0
var/generator="Off"
var/power="On"
var/boiler="On"
var/powersource="On"
var/generatorgas=250
var/survivors=0
var/dead=0
var/rescued=0
var/time="Night"
var/day=1
var/timecount=0
var/list/bannedlist=new/list()
var/list/log=new/list()
turf/var/def=0
obj/var/ammo=100
obj/var/mammo=100
obj/var/firerate=8
obj/var/str=5
obj/var/damage=666
obj/var/hp=100
obj/var/def=0
mob/var/soundeffect=0
mob/var/lightupdist=0
mob/var/items=0
mob/var/folowin=null
mob/var/lastsay=0
mob/var/speed=10
mob/var/mitems=3
mob/var/using=null
mob/var/weapon=null
mob/var/head=null
mob/var/body=null
mob/var/class=null
mob/var/waittime=0
mob/var/money=0
mob/var/hp=100
mob/var/mhp=100
mob/var/alignment="Good"
mob/var/def=0
mob/var/mdef=0
mob/var/str=5
mob/var/mstr=5
mob/var/damage=666
mob/var/h2h=1
mob/var/h2hexp=0
mob/var/meleeweapon=1
mob/var/meleeweaponexp=0
mob/var/rangedweapon=1
mob/var/rangedweaponexp=0
