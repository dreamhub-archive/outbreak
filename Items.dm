obj
	Vender
		icon='objects.dmi'
		icon_state="vender"
		density=1
		verb
			Buy()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						switch(input("What would you like to buy?","You currently have $[usr.money]")in list("Apple | $10","Candy Bar | $5","Meat | $20","Cancel"))
							if("Apple | $10")
								if(src in oview(1,usr))
									if(usr.money>=10)
										usr<<sound('item.wav',0,0,0)
										new/obj/pickup/Apple(usr)
										usr.money-=10
										usr.items+=1
							if("Candy Bar | $5")
								if(src in oview(1,usr))
									if(usr.money>=5)
										usr<<sound('item.wav',0,0,0)
										new/obj/pickup/Candy_Bar(usr)
										usr.money-=5
										usr.items+=1
							if("Meat | $20")
								if(src in oview(1,usr))
									if(usr.money>=20)
										usr<<sound('item.wav',0,0,0)
										new/obj/pickup/Meat(usr)
										usr.money-=20
										usr.items+=1
	Gun_Case
		icon='objects.dmi'
		icon_state="guncase"
		density=1
		verb
			Take()
				set src in oview(0)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						switch(input("Which Gun will you Take??","Gun Case")in list("Hand Gun","Shot Gun","Cancel"))
							if("Hand Gun")
								usr.items+=1
								usr<<sound('item.wav',0,0,0)
								new/obj/pickup/Hand_Gun(usr)
							if("Shot Gun")
								usr.items+=1
								usr<<sound('item.wav',0,0,0)
								new/obj/pickup/Shot_Gun(usr)
	Tool_Box
		icon='objects.dmi'
		icon_state="toolbox"
		density=1
		verb
			Take()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						switch(input("Which Tool will you Take??","Tool Box")in list("Hammer","Lock Pick","Cancel"))
							if("Hammer")
								usr.items+=1
								usr<<sound('item.wav',0,0,0)
								new/obj/pickup/Hammer(usr)
							if("Lock Pick")
								usr.items+=1
								usr<<sound('item.wav',0,0,0)
								new/obj/pickup/Lock_Pick(usr)
	Emergency_Ax
		icon='objects.dmi'
		icon_state="breakglass"
		density=1
		verb
			Take()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						new/obj/pickup/Ax(usr)
						usr.items+=1
						usr<<sound('item.wav',0,0,0)
	Club_Bag
		icon='objects.dmi'
		icon_state="clubbag"
		density=1
		verb
			Take()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						new/obj/pickup/Golf_Club(usr)
						usr.items+=1
						usr<<sound('item.wav',0,0,0)
	Sword_Case
		icon='objects.dmi'
		icon_state="swordcase"
		density=1
		verb
			Take()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						new/obj/pickup/Sword(usr)
						usr.items+=1
						usr<<sound('item.wav',0,0,0)
	Gas_Canister
		icon='items.dmi'
		icon_state="gascan"
		density=1
		verb
			Take()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						new/obj/pickup/Gas_Canister(usr)
						usr.items+=1
						usr<<sound('item.wav',0,0,0)


//pickups
obj
	class
		Slasher
			icon='slasher.dmi'
			icon_state="slasher"
			str=999
			firerate=5
			layer=MOB_LAYER+10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='slasher.dmi'
						usr.icon_state="weapon2"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='slasher.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Lantern
			icon='items.dmi'
			icon_state="lantern"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						usr.lightupdist=2
						usr.see_in_dark=4
						usr.darken()
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						return
					if(usr.using==src)
						src.suffix=null
						usr.darken()
						usr.lightupdist=0
						usr.see_in_dark=3
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						return
		Medkit
			icon='items.dmi'
			icon_state="medkit"
			verb
				Use(mob/Player/M in view(1,usr))
					set src in usr
					M.hp=M.mhp
					M.hpbarset()
					usr<<sound('item.wav',0,0,0)
					M<<sound('item.wav',0,0,0)
					M<<"[usr] has used a Medkit on you"
		Hand_Gun
			icon='handgun.dmi'
			icon_state="handgun"
			str=25
			firerate=6
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='handgun.dmi'
						usr.icon_state="weapon"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='handgun.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
	pickup
		verb
			Drop()
				set src in usr
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(src.suffix==null)
						src.loc=usr.loc
						usr.items-=1
						view()<<sound('item.wav',0,0,0)
			Take()
				set src in oview(1)
				if(usr.icon!='zombie.dmi'&&usr.icon!='zombief.dmi')
					if(usr.items<usr.mitems)
						src.loc=usr
						usr.items+=1
						usr<<sound('item.wav',0,0,0)
						return
		Candy_Bar
			icon='items.dmi'
			icon_state="candybar"
			verb
				Eat()
					set src in usr
					usr.items-=1
					usr.hp+=5
					usr.mhp+=1
					if(usr.hp>usr.mhp)
						usr.hp=usr.mhp
					usr<<sound('item.wav',0,0,0)
					del src
		Apple
			icon='items.dmi'
			icon_state="apple"
			verb
				Eat()
					set src in usr
					usr.items-=1
					usr.hp+=10
					usr.mhp+=2
					if(usr.hp>usr.mhp)
						usr.hp=usr.mhp
					usr<<sound('item.wav',0,0,0)
					del src
		Meat
			icon='items.dmi'
			icon_state="meat"
			verb
				Eat()
					set src in usr
					usr.items-=1
					usr.hp+=20
					usr.mhp+=4
					if(usr.hp>usr.mhp)
						usr.hp=usr.mhp
					usr<<sound('item.wav',0,0,0)
					del src
		Medkit
			icon='items.dmi'
			icon_state="medkit"
			verb
				Use()
					set src in usr
					usr.items-=1
					usr.hp=usr.mhp
					usr<<sound('item.wav',0,0,0)
					del src
		Vaccine
			icon='items.dmi'
			icon_state="vaccine"
			verb
				Use(mob/Player/M in view(1))
					set src in usr
					usr.items-=1
					M.cure()
					usr<<sound('item.wav',0,0,0)
					M<<sound('item.wav',0,0,0)
					M<<"[usr] has used a vaccine on you"
					del src
		Virus
			icon='items.dmi'
			icon_state="virus"
			verb
				Use(mob/Player/M in view(1))
					set src in usr
					usr.items-=1
					M.hp=0
					Death(M)
					usr<<sound('item.wav',0,0,0)
					M<<sound('item.wav',0,0,0)
					M<<"[usr] has infected you with the virus!"
					del src
		Wood
			icon='items.dmi'
			icon_state="wood"
			verb
				Build()
					set src in usr
					if(usr.using!=null)
						if(usr.using:name=="Hammer")
							usr.items-=1
							usr<<sound('item.wav',0,0,0)
							new/obj/desk(usr.loc)
							del src
		Back_Pack
			icon='items.dmi'
			icon_state="backpack"
			Click()
				if(src in usr)
					if(usr.body==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.body=src
						usr.mitems+=3
						return
					if(usr.body==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.body=null
						usr.mitems-=3
						return
		Body_Armor
			icon='items.dmi'
			icon_state="bodyarmor"
			Click()
				if(src in usr)
					if(usr.body==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.body=src
						usr.def+=5
						return
					if(usr.body==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.body=null
						usr.def-=5
						return
		Hammer
			icon='items.dmi'
			icon_state="hammer"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						return
					if(usr.using==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						return
		Lock_Pick
			icon='items.dmi'
			icon_state="lockpick"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						return
					if(usr.using==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						return
		Key_Card
			icon='items.dmi'
			icon_state="keycard"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						return
					if(usr.using==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						return
		Gas_Canister
			icon='items.dmi'
			icon_state="gascan"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						return
					if(usr.using==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						return
		Walkie_Talkie
			icon='items.dmi'
			icon_state="walkietalkie"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						return
					if(usr.using==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						return
		Lantern
			icon='items.dmi'
			icon_state="lantern"
			Click()
				if(src in usr)
					if(usr.using==null)
						src.suffix="Equipped"
						usr.lightupdist=2
						usr.see_in_dark=4
						view()<<sound('reload.wav',0,0,0)
						usr.using=src
						usr.darken()
						return
					if(usr.using==src)
						src.suffix=null
						usr.lightupdist=0
						usr.see_in_dark=3
						view()<<sound('reload.wav',0,0,0)
						usr.using=null
						usr.darken()
						return
		Night_Vision_Goggles
			icon='items.dmi'
			icon_state="nvg"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						usr.see_in_dark=7
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						usr.darken()
						return
					if(usr.head==src)
						src.suffix=null
						usr.see_in_dark=3
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						usr.darken()
						return
		Night_Vision_Helmet
			icon='items.dmi'
			icon_state="nvghelmet"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						usr.see_in_dark=7
						usr.def+=2
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						usr.darken()
						return
					if(usr.head==src)
						src.suffix=null
						usr.see_in_dark=3
						usr.def-=2
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						usr.darken()
						return
		Thermal_Goggles
			icon='items.dmi'
			icon_state="thermalgoggles"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						usr.sight=SEE_MOBS
						usr.see_invisible=1
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						return
					if(usr.head==src)
						src.suffix=null
						usr.sight=0
						if(usr.class!="Doctor")
							usr.see_invisible=0
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						return
		Thermal_Helmet
			icon='items.dmi'
			icon_state="thermalhelmet"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						usr.sight=SEE_MOBS
						usr.def+=2
						usr.see_invisible=1
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						return
					if(usr.head==src)
						src.suffix=null
						usr.sight=0
						usr.def-=2
						if(usr.class!="Doctor")
							usr.see_invisible=0
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						return
		Helmet
			icon='items.dmi'
			icon_state="helmet"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						usr.def+=2
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						return
					if(usr.head==src)
						src.suffix=null
						usr.def-=2
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						return
		Head_Gear
			icon='items.dmi'
			icon_state="headgear"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						return
					if(usr.head==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						return
		Radio_Helmet
			icon='items.dmi'
			icon_state="radiohelmet"
			Click()
				if(src in usr)
					if(usr.head==null)
						src.suffix="Equipped"
						view()<<sound('reload.wav',0,0,0)
						usr.head=src
						usr.def+=2
						return
					if(usr.head==src)
						src.suffix=null
						view()<<sound('reload.wav',0,0,0)
						usr.head=null
						usr.def-=2
						return
		Hand_Gun
			icon='handgun.dmi'
			icon_state="handgun"
			str=25
			firerate=6
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='handgun.dmi'
						usr.icon_state="weapon"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='handgun.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Shot_Gun
			icon='shotgun.dmi'
			icon_state="shotgun"
			str=25
			firerate=10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='shotgun.dmi'
						usr.icon_state="weapon"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='shotgun.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Pipe
			icon='pipe.dmi'
			icon_state="pipe"
			str=15
			firerate=6
			layer=MOB_LAYER+10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='pipe.dmi'
						usr.icon_state="weapon2"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='pipe.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Sword
			icon='sword.dmi'
			icon_state="sword"
			str=30
			firerate=5
			layer=MOB_LAYER+10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='sword.dmi'
						usr.icon_state="weapon2"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='sword.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Ax
			icon='ax.dmi'
			icon_state="ax"
			str=20
			firerate=6
			layer=MOB_LAYER+10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='ax.dmi'
						usr.icon_state="weapon2"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='ax.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Golf_Club
			icon='golfclub.dmi'
			icon_state="golfclub"
			str=25
			firerate=6
			layer=MOB_LAYER+10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='golfclub.dmi'
						usr.icon_state="weapon2"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='golfclub.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return
		Sword
			icon='sword.dmi'
			icon_state="sword"
			str=30
			firerate=6
			layer=MOB_LAYER+10
			Click()
				if(src in usr)
					if(usr.weapon==null)
						src.suffix="Equipped"
						usr.overlays+='sword.dmi'
						usr.icon_state="weapon2"
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=src
						return
					if(usr.weapon==src)
						src.suffix=null
						usr.icon_state=""
						usr.overlays-='sword.dmi'
						view()<<sound('reload.wav',0,0,0)
						usr.weapon=null
						return

obj
	bullet
		icon='objects.dmi'
		icon_state="bullet"
		density=1
		invisibility=0
		str=25
		Bump(var/M)
			if(istype(M,/obj/desk)||istype(M,/mob/Player))
				if(M:icon!='zombie.dmi'&&M:icon!='zombief.dmi')
					src.loc=M:loc
					return
			if(istype(M,/mob/Zombie)||istype(M,/mob/Player))
				src:damage=src.str-M:def
				M:damageshow(M,src)
				M:hp-=src.str
				if(M:hp<=0)
					M:Death(M)
				del src
			if(istype(M,/obj/window))
				src:damage=M:hp
				M:damageshow(M,src)
				M:hp-=src.damage
				if(M:hp<=0)
					view(6,src)<<sound('break.wav',0,0,0)
					new/obj/insideout/broken_window(M:loc)
					del M
				del src
			else
				del src

