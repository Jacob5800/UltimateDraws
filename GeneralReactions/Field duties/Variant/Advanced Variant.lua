local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Fight Timer",
			uuid = "1053b546-d25e-b8da-6362-a28cc64a05d6",
		},
		inheritanceRoot = "Fight Timer",
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=AnyoneCore and AnyoneCore.Settings\nif s then\n    if s.DutyHelper then s.DutyHelper.enabled=false end\n    if s.PrepullHelper then s.PrepullHelper.enabled=false end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"6e2373b7-a22c-c28a-835a-8eb05d56905a",
								true,
							},
							
							{
								"ac1a1ab2-6572-efe2-a975-da2a8a5c2412",
								true,
							},
							
							{
								"d85869c2-c051-aef0-afb3-ba7c25948a5f",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "43630f13-a69d-4089-8db0-91ce24874a31",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "ac1a1ab2-6572-efe2-a975-da2a8a5c2412",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d85869c2-c051-aef0-afb3-ba7c25948a5f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "6e2373b7-a22c-c28a-835a-8eb05d56905a",
						version = 3,
					},
				},
			},
			eventType = 11,
			name = "AdvMT helper setup",
			timeout = 30,
			uuid = "794f3393-cd46-bc34-8a25-53a184452adb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\ndata.advTargeted=data.advTargeted or {}\nfor _,cid in ipairs({14274,14291,14323}) do\n    if not data.advTargeted[cid] then\n        for _,c in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.distance2d<=35 then\n                data.advTargeted[cid]=true\n                local t=TensorCore.mGetTarget()\n                if not (t and t.alive and t.targetable and t.attackable) then Player:SetTarget(c.id) end\n                break\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"e8ba4174-31c5-abac-851e-6d4eadf0a256",
								true,
							},
							
							{
								"520d4efb-15fe-a122-8762-477f3c87bfb0",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "e05a48a6-416c-8da4-a881-d0bc10485ba0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and not p.incombat",
						dequeueIfLuaFalse = true,
						name = "Duty and out of combat",
						uuid = "e8ba4174-31c5-abac-851e-6d4eadf0a256",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "520d4efb-15fe-a122-8762-477f3c87bfb0",
						version = 3,
					},
				},
			},
			name = "AdvMT select boss at encounter start",
			throttleTime = 500,
			uuid = "f37c56cb-bf3e-ded9-add0-28b91ffa7690",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- kill times from 1316 logs: Pari ~350 s, Darya ~420 s, Swordmaster ~360 s\ndata.advForecast=data.advForecast or {}\nlocal api=TensorCore.API.TensorACR\nfor cid,seconds in pairs({[14274]=350,[14291]=420,[14323]=360}) do\n    if not data.advForecast[cid] then\n        for _,c in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.incombat and c.distance2d<=40 then\n                local ok,elapsed=pcall(api.getAutoSimTime)\n                if ok and type(elapsed)==\"number\" and elapsed>=0 then\n                    api.setAutoSimKillTime(elapsed+seconds)\n                    api.clearAutoSimUncertainty()\n                    api.addAutoSimUncertainty(0,40)\n                    data.advForecast[cid]=true\n                end\n                break\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"8b2011e5-5ba7-70f0-900d-0c09009cd0dc",
								true,
							},
							
							{
								"0eef5f4e-adfb-5478-991d-c1fc9b817a68",
								true,
							},
						},
						name = "Set boss kill time",
						uuid = "108730fd-68eb-e228-853d-ee06700d47fb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and p.incombat==true",
						dequeueIfLuaFalse = true,
						name = "Duty and in combat",
						uuid = "8b2011e5-5ba7-70f0-900d-0c09009cd0dc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "0eef5f4e-adfb-5478-991d-c1fc9b817a68",
						version = 3,
					},
				},
			},
			name = "AdvMT boss AutoSim forecast",
			throttleTime = 1000,
			uuid = "b3eb25e9-9622-c653-9d3f-59adf89e75b4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal id=e.aoeID\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal x,y,z,h=e.x,e.y,e.z,e.heading\nlocal circles={[45487]=true,[45526]=true,[45835]=true,[46662]=true,[46664]=true,[46667]=true,[46747]=true,[46676]=true}\nlocal donuts={[45447]=8,[45832]=10,[46663]=8,[46665]=8}\nlocal crosses={[45043]=true,[45499]=true,[47397]=true,[46669]=true,[46671]=true}\nlocal rects={[45461]=true,[45462]=true,[46680]=true}\n-- half-room carpet rides: +1 is the left side of the caster's heading, -1 the right side\nlocal halves={[45429]=1,[45428]=-1,[46947]=1,[46946]=-1}\n-- second hit of a pair is only shown once the first has resolved (2 s later)\nlocal late={[46664]=true,[46665]=true}\nlocal delay=0\nif late[id] and ms>2000 then delay=ms-2000 ms=2000 end\nif circles[id] then\n    dr:addTimedCircle(ms,x,y,z,e.aoeLength,delay,false,true)\nelseif donuts[id] then\n    dr:addTimedDonut(ms,x,y,z,donuts[id],e.aoeLength,delay,false,true)\n    if id==45832 then\n        -- Encroaching tides: the middle goes off about 3.1 s after the outer ring\n        dr:addTimedCircle(3100,x,y,z,10,ms,false,true)\n    end\nelseif crosses[id] then\n    dr:addTimedCross(ms,x,y,z,e.aoeLength,e.aoeWidth,h,delay,false,true)\nelseif rects[id] then\n    dr:addTimedRect(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif halves[id] then\n    -- the carpet lands about 2.7 s after the cast bar ends (BossMod and 1316 logs)\n    local function half(ox,oz,sign,time,wait)\n        local side=h+sign*math.pi/2\n        local bx=ox+math.sin(side)*20-math.sin(h)*10\n        local bz=oz+math.cos(side)*20-math.cos(h)*10\n        dr:addTimedRect(time,bx,y,bz,65,40,h,wait,false,true)\n    end\n    half(x,z,halves[id],ms+2700,0)\n    if id==46946 or id==46947 then\n        -- double Fableflight: a mirrored ride from the opposite side 1.7 s later\n        half(-1520-x,-1610-z,-halves[id],1700,ms+2700)\n    end\nelseif id==45827 or id==46655 then\n    dr:addTimedCone(ms,x,y,z,e.aoeLength,math.pi/2,h,0,false,true)\nelseif id==45818 then\n    -- Aqua Spear tile stays as a puddle until about 38 s after the cast\n    dr:addTimedRect(38400,x-math.sin(h)*4,y,z-math.cos(h)*4,8,8,h,0,false,true)\nelseif id==45824 then\n    -- Ceaseless Current: first line, then it steps 8 y every 2.1 s\n    dr:addTimedRect(ms,x,y,z,8,40,h,0,false,true)\n    for i=1,4 do\n        dr:addTimedRect(2100,x+math.sin(h)*8*i,y,z+math.cos(h)*8*i,8,40,h,ms+(i-1)*2100,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"088534fb-4e52-1015-ae2f-75b5081b829e",
								true,
							},
							
							{
								"9e0ed2ea-b416-a69c-a032-e54ec0ee8787",
								true,
							},
						},
						name = "Draw cast AoE",
						uuid = "651891fc-5cbd-3879-be78-e6303b30de0e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and eventArgs.friendly~=true",
						dequeueIfLuaFalse = true,
						name = "Duty and hostile AoE",
						uuid = "9e0ed2ea-b416-a69c-a032-e54ec0ee8787",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "088534fb-4e52-1015-ae2f-75b5081b829e",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "AdvMT hazard draws",
			timeout = 1,
			uuid = "2bcc18bc-f367-f156-8b42-5f89a403465e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal m=e.markerID\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,2)\n-- marker = {duration ms, radius, stack}\nlocal spec={[23]={5000,15},[658]={6000,15},[318]={5800,6,true},[342]={5000,4},[499]={5000,8},[648]={7000,5}}\nlocal s=spec[m]\nif s then\n    local dr=s[3] and green or red\n    dr:addTimedCircleOnEnt(s[1],e.entityID,s[2],0,false,true)\nelseif m==624 or m==625 or m==644 or m==645 then\n    -- Four Long Nights: the first turn marker fixes all four half-room hits (BossMod)\n    if data.advWheelAt and Now()-data.advWheelAt<20000 then self.used=true return end\n    data.advWheelAt=Now()\n    local boss=TensorCore.mGetEntity(e.entityID)\n    if not boss then self.used=true return end\n    local order=(m==624 or m==645) and {math.pi,0,0,math.pi} or {0,math.pi,math.pi,0}\n    -- hits land 17.2, 21.7, 26.3 and 30.8 s after the first marker\n    local hits={17200,21700,26300,30850}\n    local from=0\n    for i=1,4 do\n        red:addTimedCone(hits[i]-from,boss.pos.x,boss.pos.y,boss.pos.z,40,math.pi,order[i],from,false,true)\n        from=hits[i]\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"48f6a1fb-596f-66b4-88eb-a42b848e2a8a",
								true,
							},
						},
						name = "Draw marker mechanic",
						uuid = "5043945a-7d34-0eca-a128-5a03bd108c42",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "48f6a1fb-596f-66b4-88eb-a42b848e2a8a",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "AdvMT player spreads, stacks and Four Long Nights",
			timeout = 1,
			uuid = "5f8ae6d2-5ac8-d5b0-ad3a-ec3be3bc593e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedRectOnEnt(math.floor(e.channelTimeMax*1000)+300,e.entityID,70,6,e.targetID,0,true,false,true)\nself.used=true",
						conditions = 
						{
							
							{
								"1b515162-4dc9-e0ba-9fa4-b742ba1e0f3f",
								true,
							},
							
							{
								"4329c9d4-3487-0efa-9c52-ccd1879bc0e3",
								true,
							},
						},
						name = "Draw tankbuster line",
						uuid = "7c53968d-8f63-5ba6-8f73-c8876d0a8a97",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and eventArgs.spellID==45836",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "1b515162-4dc9-e0ba-9fa4-b742ba1e0f3f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 45836,
						name = "Mechanic ID",
						uuid = "4329c9d4-3487-0efa-9c52-ccd1879bc0e3",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT Hydrocannon line",
			timeout = 1,
			uuid = "cdab7e82-ad77-6ded-bdf9-d97ff413928e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal id=e.spellID\nif id==45773 then\n    data.advSerenade={at=Now(),n=0}\nelseif id==45809 then\n    data.advSwimAt=Now()\nelseif id==45820 then\n    local c=TensorCore.mGetEntity(e.entityID)\n    if c then data.advWave={at=Now(),ends=Now()+math.floor(e.channelTimeMax*1000)+300,h=c.pos.h} end\nelse\n    local c=TensorCore.mGetEntity(e.entityID)\n    if c then\n        data.advFlight={at=Now(),left=(id==45427 or id==47026),n=0,x=c.pos.x,z=c.pos.z}\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"e85a4b97-d04c-5c6c-a90a-a9c301252ee6",
								true,
							},
							
							{
								"e083438e-9b49-668c-a696-835c1a47e4e7",
								true,
							},
						},
						name = "Store cast",
						uuid = "68117754-1092-5058-9213-5f2a88677459",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nreturn p~=nil and p.localmapid==1316 and (id==45773 or id==45809 or id==45820 or id==45426 or id==45427 or id==47025 or id==47026)",
						dequeueIfLuaFalse = true,
						name = "Duty and tracked cast",
						uuid = "e083438e-9b49-668c-a696-835c1a47e4e7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "e85a4b97-d04c-5c6c-a90a-a9c301252ee6",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT remember cast starts",
			timeout = 1,
			uuid = "52d7dcce-1269-3b9e-a09e-cb9d3315ffa1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.advSerenade\nif not s or Now()-s.at>8000 then self.used=true return end\ns.n=s.n+1\n-- VFX order on Darya gives the Watersong order (matched against 1316 logs)\nlocal cid=({[2741]=14292,[2742]=14293,[2743]=14294,[2744]=14295})[eventArgs.vfxID]\nlocal hit=s.at+12100+(s.n-1)*3100\nlocal from=s.n==1 and s.at+8200 or hit-3100\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nfor _,c in pairs(TensorCore.entityList(\"contentid=\"..cid) or {}) do\n    dr:addTimedRect(math.max(hit-from,500),c.pos.x,c.pos.y,c.pos.z,40,8,c.pos.h,math.max(from-Now(),0),false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ea2662d2-9935-21a2-b0ab-3bd4a99dc6b3",
								true,
							},
							
							{
								"1cdc1758-f928-7bcc-a2c4-51f7afcd5f2b",
								true,
							},
						},
						name = "Draw Watersong lines",
						uuid = "fcf71674-3438-8248-b402-a34ff4689345",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal v=eventArgs.vfxID\nreturn p~=nil and p.localmapid==1316 and eventArgs.primaryEntityContentID==14291 and v>=2741 and v<=2744",
						dequeueIfLuaFalse = true,
						name = "Duty and chorus VFX",
						uuid = "1cdc1758-f928-7bcc-a2c4-51f7afcd5f2b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "ea2662d2-9935-21a2-b0ab-3bd4a99dc6b3",
						version = 3,
					},
				},
			},
			eventType = 27,
			name = "AdvMT Echoed Serenade order",
			timeout = 1,
			uuid = "c4beeeb6-830c-aae8-be4c-5892d8e5454a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal o=TensorCore.mGetEntity(e.entityID)\nif not o then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal x,y,z=o.pos.x,o.pos.y,o.pos.z\nif e.entityContentID==2015004 then\n    dr:addTimedCircle(7150,x,y,z,18,0,false,true)\nelseif e.entityContentID==2015005 then\n    dr:addTimedDonut(7150,x,y,z,4,20,0,false,true)\nelse\n    -- Hydrofall: every orb bursts 17.6 s after Swimming in the Air starts\n    local left=data.advSwimAt and (data.advSwimAt+17600-Now()) or 2000\n    if left>0 and left<18000 then dr:addTimedCircle(left,x,y,z,12,0,false,true) end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"e3ef55bd-53a3-4728-9a97-6e6944765364",
								true,
							},
							
							{
								"1ba4dd79-93f4-8740-8de2-5876ceae0a8c",
								true,
							},
						},
						name = "Draw orb burst",
						uuid = "29fe0742-9b78-89e0-9231-908f5cb2f000",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=eventArgs.entityContentID\nreturn p~=nil and p.localmapid==1316 and (((c==2015004 or c==2015005) and eventArgs.a2==16) or (c==2015003 and eventArgs.a2==4))",
						dequeueIfLuaFalse = true,
						name = "Duty and water orb",
						uuid = "1ba4dd79-93f4-8740-8de2-5876ceae0a8c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "e3ef55bd-53a3-4728-9a97-6e6944765364",
						version = 3,
					},
				},
			},
			eventType = 19,
			name = "AdvMT Darya water orbs",
			timeout = 1,
			uuid = "3938e395-4a6d-c492-b13c-0cdb557fd5f2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local f=data.advFlight\nlocal src=TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal tgt=TensorCore.mGetEntity(eventArgs.newTargetID)\nif not src or not tgt or f.n>=3 then self.used=true return end\n-- only follow the chain that starts where the previous leg ended (ignores decoy carpets)\nlocal dx,dz=src.pos.x-f.x,src.pos.z-f.z\nif dx*dx+dz*dz>9 then self.used=true return end\nf.n=f.n+1\nlocal h=math.atan2(tgt.pos.x-f.x,tgt.pos.z-f.z)\nlocal side=h+(f.left and 1 or -1)*math.pi/2\n-- hits land 12.65 s after the cast starts, then every 2 s\nlocal hit=f.at+12650+(f.n-1)*2000\nlocal from=f.n==1 and Now() or hit-2000\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\ndr:addTimedCone(math.max(hit-from,500),f.x,src.pos.y,f.z,60,math.pi,side,math.max(from-Now(),0),false,true)\nf.x,f.z=tgt.pos.x,tgt.pos.z\nif f.n==3 then\n    -- Sun Circlet at the final landing spot\n    dr:addTimedDonut(3700,f.x,src.pos.y,f.z,8,60,math.max(hit-Now(),0),false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"0859272f-f01f-f2a3-8889-76d2c588e509",
								true,
							},
							
							{
								"de6de6c8-729e-1a0e-b386-68aa62f9989e",
								true,
							},
						},
						name = "Draw next carpet half",
						uuid = "7c9848c9-83a0-304d-8aeb-a892d046317e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and eventArgs.newTetherID==355 and data.advFlight~=nil and Now()-data.advFlight.at<16000",
						dequeueIfLuaFalse = true,
						name = "Duty and carpet tether",
						uuid = "de6de6c8-729e-1a0e-b386-68aa62f9989e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "0859272f-f01f-f2a3-8889-76d2c588e509",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "AdvMT Fireflight carpet path",
			timeout = 1,
			uuid = "e9a09c19-2af8-7870-b22a-518beee926c6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\n-- mask bits: 1 east, 2 west, 4 south, 8 north. A hit from a side travels the opposite way.\nlocal unsafe=mask==0\nfor bit,travel in pairs({[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}) do\n    if math.floor(mask/bit)%2==1 and math.abs(math.atan2(math.sin(e.heading-travel),math.cos(e.heading-travel)))<0.1 then unsafe=true end\nend\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif unsafe and ms>0 then\n    local dr=TensorCore.getStaticDrawer(0x803333FF,2)\n    if e.aoeID==46673 then\n        dr:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.pi/2,e.heading,0,false,true)\n    else\n        dr:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"76871369-1584-6bbf-9ce7-fdb0e7d47f3c",
								true,
							},
							
							{
								"2f718572-7746-d13c-8d82-bfb851d705e5",
								true,
							},
						},
						name = "Draw only what hurts you",
						uuid = "38c9a807-dfd1-a873-b340-0b039eae940f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.aoeID\nreturn p~=nil and p.localmapid==1316 and (id==46673 or id==46683 or id==47762)",
						dequeueIfLuaFalse = true,
						name = "Duty and debuff-dependent AoE",
						uuid = "2f718572-7746-d13c-8d82-bfb851d705e5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "76871369-1584-6bbf-9ce7-fdb0e7d47f3c",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "AdvMT Malefic cones and Will lines",
			timeout = 1,
			uuid = "4b48cbf8-a493-80bb-b8c9-0e81e1be6e82",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal watched={[9]=true,[84]=true,[163]=true,[357]=true,[358]=true,[359]=true,[360]=true,[371]=true,[376]=true,[377]=true}\ndata.advTethers=data.advTethers or {}\nif watched[e.newTetherID] then\n    data.advTethers[e.sourceEntityID]={id=e.newTetherID,target=e.newTargetID,at=Now()}\nelse\n    data.advTethers[e.sourceEntityID]=nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"095625f6-adc0-35be-a4cc-d70854ed1c0e",
								true,
							},
							
							{
								"ea8cfef6-6c8f-83a7-983a-215f4e73e89b",
								true,
							},
						},
						name = "Track tether",
						uuid = "3629b242-e7e6-3aad-8658-421e8914c32b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and eventArgs.newTetherID~=355",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "ea8cfef6-6c8f-83a7-983a-215f4e73e89b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "095625f6-adc0-35be-a4cc-d70854ed1c0e",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "AdvMT remember player and Will tethers",
			timeout = 1,
			uuid = "a1fe8327-995e-c96e-8334-a8f793a57532",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal red=TensorCore.getStaticDrawer(0x603333FF,3)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,3)\n-- chain break distances: Charmed Chains 22, Steelsbreath 20, Sea Shackles 25 (BossMod modules)\nlocal reach={[9]=22,[163]=20,[376]=25}\nfor source,t in pairs(data.advTethers or {}) do\n    if Now()-t.at<30000 then\n        local a,b=TensorCore.mGetEntity(source),TensorCore.mGetEntity(t.target)\n        if a and b then\n            if t.id==371 then\n                -- Unyielding Will charge path, 4 y wide\n                local dx,dz=b.pos.x-a.pos.x,b.pos.z-a.pos.z\n                red:addRect(a.pos.x,a.pos.y,a.pos.z,math.sqrt(dx*dx+dz*dz),4,math.atan2(dx,dz))\n            elseif a.id==p.id or b.id==p.id then\n                local dr=t.id==377 and green or red\n                dr:addLine(a.pos.x,a.pos.y,a.pos.z,b.pos.x,b.pos.y,b.pos.z,3)\n                if reach[t.id] then\n                    local other=a.id==p.id and b or a\n                    red:addCircle(other.pos.x,other.pos.y,other.pos.z,reach[t.id])\n                end\n            end\n        end\n    end\nend\n-- Pari curses: companionship must be stacked in, solitude spread out (15 y)\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    for _,b in pairs(m.buffs or {}) do\n        if (b.id==4615 or b.id==4616) and b.duration<8 then\n            local dr=b.id==4616 and green or red\n            dr:addCircle(m.pos.x,m.pos.y,m.pos.z,15)\n        end\n    end\nend\n-- lingering puddles: Echoing Hush 8 y, Pari sparks 10 y\nfor id,z in pairs(data.advPuddles or {}) do\n    local alive=TensorCore.mGetEntity(id)~=nil\n    if alive then z.seen=true end\n    if Now()>z.ends or (z.seen and not alive) then\n        data.advPuddles[id]=nil\n    else\n        red:addCircle(z.x,z.y,z.z,z.r)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"6f43aa98-525f-0864-ac9a-4c9543cb0aa1",
								true,
							},
							
							{
								"23ff9506-1af7-3d9b-937f-cb911ec83e29",
								true,
							},
						},
						name = "Draw",
						uuid = "13c3a8b9-c448-0dc1-a693-eea73a4d13fc",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and p.incombat==true",
						name = "Duty in combat",
						uuid = "23ff9506-1af7-3d9b-937f-cb911ec83e29",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "6f43aa98-525f-0864-ac9a-4c9543cb0aa1",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "AdvMT draw tethers and curse circles",
			uuid = "0ac20fcd-ef7a-aaf4-9152-97829b42d46a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 2500,
						alertText = "Pass your tether",
						conditions = 
						{
							
							{
								"e3c5371f-73ef-6444-bede-da4e1ef3228a",
								true,
							},
						},
						name = "Pass your tether",
						uuid = "57e50679-aaaf-f89e-b48d-6ee63a3289b9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1316 or not data.advTethers then return false end\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\nlocal bits={[357]=8,[358]=1,[359]=2,[360]=4}\nfor source,t in pairs(data.advTethers) do\n    local bit=bits[t.id]\n    if bit and Now()-t.at<15000 and (source==p.id or t.target==p.id) then\n        return math.floor(mask/bit)%2==1\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Your Malefic tether is unsafe",
						uuid = "e3c5371f-73ef-6444-bede-da4e1ef3228a",
						version = 3,
					},
				},
			},
			name = "AdvMT Malefic tether callout",
			throttleTime = 3000,
			uuid = "53a2a0a6-52e5-3a18-a804-fbbc447c65d3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal w=data.advWave\nif not (TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160)) then\n    TensorCore.getStaticDrawer(0xA000FFFF,2):addArrow(p.pos.x,p.pos.y,p.pos.z,w.h,22,0.6,3,1.8)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b7606d78-a9e2-8242-ba8a-84f67bfcb495",
								true,
							},
							
							{
								"63eb56b0-5f44-436e-846b-2c93167a6e73",
								true,
							},
						},
						name = "Landing arrow",
						uuid = "8c07ebe1-fc33-d2e7-9d48-46721c0319a6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and data.advWave~=nil and Now()<data.advWave.ends",
						name = "Wave incoming",
						uuid = "63eb56b0-5f44-436e-846b-2c93167a6e73",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "b7606d78-a9e2-8242-ba8a-84f67bfcb495",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "AdvMT Tidal Wave knockback",
			uuid = "9536894d-08af-cd2e-8ecc-f8453b083336",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal offsets={[2161]=0,[2162]=math.pi,[2163]=math.pi/2,[2164]=-math.pi/2}\nlocal DIST=18\nlocal function march(e)\n    for _,b in pairs(e.buffs or {}) do\n        if offsets[b.id] then return offsets[b.id],b.duration end\n    end\nend\nlocal off,remain=march(p)\nif not off then self.used=true return end\nlocal function ends(e,o,h)\n    return e.pos.x+math.sin(h+o)*DIST,e.pos.z+math.cos(h+o)*DIST\nend\nlocal ex,ez=ends(p,off,p.pos.h)\nlocal safe=math.abs(ex-375)<=19 and math.abs(ez-530)<=19\nlocal dr=TensorCore.getStaticDrawer(safe and 0xA033FF33 or 0xA03333FF,2)\ndr:addArrow(p.pos.x,p.pos.y,p.pos.z,p.pos.h+off,DIST-3,0.6,3,1.8)\ndr:addCircle(ex,p.pos.y,ez,1)\nif remain<=2.5 then\n    -- pick a facing once: stay in the arena, end as far from the others as possible\n    -- (your groups split to the corners and edges for the 15 y spreads that follow)\n    if not data.advMarch or Now()-data.advMarch.at>5000 then\n        local others={}\n        for _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n            if m.id~=p.id and m.alive then\n                local o=march(m)\n                local x,z=m.pos.x,m.pos.z\n                if o then x,z=ends(m,o,m.pos.h) end\n                others[#others+1]={x=x,z=z}\n            end\n        end\n        local best,bestScore\n        for i=0,35 do\n            local h=-math.pi+i*math.pi/18\n            local x,z=ends(p,off,h)\n            if math.abs(x-375)<=18.5 and math.abs(z-530)<=18.5 then\n                local nearest=40\n                for _,o in ipairs(others) do\n                    nearest=math.min(nearest,math.sqrt((x-o.x)^2+(z-o.z)^2))\n                end\n                local score=math.min(nearest,22)+0.15*(math.abs(x-375)+math.abs(z-530))\n                if not bestScore or score>bestScore then best,bestScore=h,score end\n            end\n        end\n        data.advMarch={at=Now(),h=best}\n        d(\"[AdvMT march] offset \"..tostring(off)..\" facing \"..tostring(best))\n    end\n    local h=data.advMarch.h\n    if h then\n        if p:IsMoving() then p:Stop() end\n        Player:SetFacing(p.pos.x+math.sin(h)*5,p.pos.y,p.pos.z+math.cos(h)*5)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"88c76c85-cfcd-ec46-8b4a-64bb6045529e",
								true,
							},
							
							{
								"632f8306-b4c0-7770-a6cb-cc43a27fecbd",
								true,
							},
						},
						name = "Show end point and face",
						uuid = "20f002dc-7335-50cb-bb92-78bed88c3a8f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1316 then return false end\nfor _,id in ipairs({2161,2162,2163,2164}) do\n    if TensorCore.hasBuff(p.id,id) then return true end\nend\nreturn false",
						name = "You have a march debuff",
						uuid = "632f8306-b4c0-7770-a6cb-cc43a27fecbd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "88c76c85-cfcd-ec46-8b4a-64bb6045529e",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "AdvMT Alluring Order forced march",
			uuid = "aeb5bcee-9704-d311-baa9-8ff02c5efaed",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Misc",
						conditions = 
						{
							
							{
								"04f87b78-334d-4c7c-a317-7e1c8564326b",
								true,
							},
						},
						name = "Stop actions",
						stopAllActions = true,
						stopCasting = true,
						uuid = "8fc0a0de-c7d5-def2-8297-8828ff0fc739",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.advHold=Now()\nself.used=true",
						conditions = 
						{
							
							{
								"04f87b78-334d-4c7c-a317-7e1c8564326b",
								true,
							},
						},
						name = "Remember hold",
						uuid = "3aca16be-f6c5-e2d9-80e3-3a0bec2c2464",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Misc",
						conditions = 
						{
							
							{
								"150803c6-e74f-9790-8554-f61a46949443",
								true,
							},
						},
						name = "Resume actions",
						resumeAllActions = true,
						uuid = "e12d23b2-1e8f-b64e-8653-4bbd4465737c",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.advHold=nil\nself.used=true",
						conditions = 
						{
							
							{
								"150803c6-e74f-9790-8554-f61a46949443",
								true,
							},
						},
						name = "Forget hold",
						uuid = "37d13758-cba4-b330-83bc-7b40c652a4f2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1316 or data.advHold then return false end\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=2161 and b.id<=2164 then return b.duration<=2.5 end\nend\nreturn false",
						name = "March about to start",
						uuid = "04f87b78-334d-4c7c-a317-7e1c8564326b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not data.advHold then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p then return false end\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=2161 and b.id<=2164 then return Now()-data.advHold>12000 end\nend\nreturn Now()-data.advHold>3000",
						name = "Held and march over",
						uuid = "150803c6-e74f-9790-8554-f61a46949443",
						version = 3,
					},
				},
			},
			name = "AdvMT march action hold",
			uuid = "540de6d8-7fd7-77dd-aff1-874ae3be9224",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\ndata.advPuddles=data.advPuddles or {}\nif not data.advPuddles[e.entityID] then\n    -- lifetime cap is an estimate; the draw also ends when the object disappears\n    data.advPuddles[e.entityID]={x=e.x,y=e.y,z=e.z,r=e.entityContentID==2015091 and 8 or 10,ends=Now()+30000}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"0a6bdb25-1a2f-d805-9d82-b08dffb57deb",
								true,
							},
							
							{
								"46af9f69-a5cf-47bd-a306-02860d11b0f8",
								true,
							},
						},
						name = "Store puddle",
						uuid = "685ba9dc-6b1b-76aa-abbe-5d91c26325dc",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=eventArgs.entityContentID\nreturn p~=nil and p.localmapid==1316 and (c==2015091 or c==2015008)",
						dequeueIfLuaFalse = true,
						name = "Duty and puddle",
						uuid = "46af9f69-a5cf-47bd-a306-02860d11b0f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "0a6bdb25-1a2f-d805-9d82-b08dffb57deb",
						version = 3,
					},
				},
			},
			eventType = 29,
			name = "AdvMT remember lingering puddles",
			timeout = 1,
			uuid = "39c11f2a-6194-3cc7-b579-5f97565fb6aa",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local y=TensorCore.mGetPlayer().pos.y\nlocal dr=TensorCore.getStaticDrawer(0x603333FF,2)\n-- 20 x 10 pinwheel around the arena centre (170,-815); removed about 53 s later in every log\nfor _,s in ipairs({{170,-830,math.pi/2},{185,-815,0},{170,-800,-math.pi/2},{155,-815,math.pi}}) do\n    dr:addTimedRect(53000,s[1],y,s[2],20,10,s[3],0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b93ded0c-b698-27a8-b54a-8300c6d4f97a",
								true,
							},
							
							{
								"50dcc816-7540-9dda-ae63-dfb789b3c47e",
								true,
							},
						},
						name = "Draw four edge puddles",
						uuid = "40bf4446-7869-9b12-8142-148a2ca0cb91",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1316 and eventArgs.entityContentID==2015090 and eventArgs.a2==1",
						dequeueIfLuaFalse = true,
						name = "Duty and edge puddles appear",
						uuid = "50dcc816-7540-9dda-ae63-dfb789b3c47e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "b93ded0c-b698-27a8-b54a-8300c6d4f97a",
						version = 3,
					},
				},
			},
			eventType = 19,
			name = "AdvMT Steelsbreath edge puddles",
			timeout = 1,
			uuid = "b202426e-bfa2-2be1-8366-af9d1b90b3c1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 1800,
						alertText = "Grab the tether",
						conditions = 
						{
							
							{
								"ab706621-6032-5755-9a6e-c1dca6cbcc5f",
								true,
							},
						},
						name = "Grab the tether",
						uuid = "b761b966-8875-5216-bbc5-434943a2d625",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 1800,
						alertText = "Pass the tether",
						conditions = 
						{
							
							{
								"bcbef969-531e-25ba-9651-5b717eb87608",
								true,
							},
						},
						name = "Pass the tether",
						uuid = "0bc762d4-0307-af5c-b982-41d85c400f2e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1316 or not p.alive or not data.advTethers then return false end\nif TensorCore.hasBuff(p.id,3619) then return false end\nfor _,t in pairs(data.advTethers) do\n    if t.id==84 and Now()-t.at<15000 then\n        return t.target~=p.id and not not TensorCore.hasBuff(t.target,3619)\n    end\nend\nreturn false",
						name = "Grab Fell Spark",
						uuid = "ab706621-6032-5755-9a6e-c1dca6cbcc5f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1316 or not data.advTethers then return false end\nif not TensorCore.hasBuff(p.id,3619) then return false end\nfor _,t in pairs(data.advTethers) do\n    if t.id==84 and Now()-t.at<15000 then return t.target==p.id end\nend\nreturn false",
						name = "Pass Fell Spark",
						uuid = "bcbef969-531e-25ba-9651-5b717eb87608",
						version = 3,
					},
				},
			},
			name = "AdvMT Fell Spark intercept callout",
			throttleTime = 2000,
			uuid = "d70c682f-ff03-7c36-8935-a159f958b169",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\nif mask==0 then self.used=true return end\n-- travel heading of a hit from each debuffed side: east, west, south, north\nlocal travel={[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}\nlocal green=TensorCore.getStaticDrawer(0x5033FF33,2)\nlocal red=TensorCore.getStaticDrawer(0x503333FF,2)\nfor source,t in pairs(data.advTethers) do\n    if t.id==371 and t.target==p.id then\n        local o=TensorCore.mGetEntity(source)\n        if o then\n            -- stand in a green wedge: the charge from that point then arrives from a side you can take\n            for bit,h in pairs(travel) do\n                local dr=math.floor(mask/bit)%2==1 and red or green\n                dr:addCone(o.pos.x,o.pos.y,o.pos.z,7,math.pi/2,h)\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"44c0d172-9058-2e6e-86c1-5ac4a6ecef92",
								true,
							},
							
							{
								"74dec07b-0ce9-dfb4-a618-147664ca0cb5",
								true,
							},
						},
						name = "Colour safe and unsafe sides",
						uuid = "4c6ba592-dc9a-bbcf-b8ce-88d9816cb19b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1316 or not data.advTethers then return false end\nfor _,t in pairs(data.advTethers) do\n    if t.id==371 and t.target==p.id and Now()-t.at<12000 then return true end\nend\nreturn false",
						name = "Your Will tether",
						uuid = "74dec07b-0ce9-dfb4-a618-147664ca0cb5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "44c0d172-9058-2e6e-86c1-5ac4a6ecef92",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "AdvMT Unyielding Will safe sides",
			uuid = "567dd17c-d721-9621-ba53-55609599e4c0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"24563a61-88ff-4a1d-aab6-9726d304b866",
								true,
							},
							
							{
								"2decb9b1-94c2-b01e-94dc-7e6b2a5770d7",
								true,
							},
						},
						gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
						name = "Troubadour",
						uuid = "8cec1d2b-6374-95ad-8bae-bf5dc59d01e0",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nreturn p~=nil and p.localmapid==1316 and p.job==23 and (id==45516 or id==45481 or id==45490 or id==45520 or id==45837 or id==48136 or id==46681)",
						dequeueIfLuaFalse = true,
						name = "Duty, raidwide, Bard",
						uuid = "2decb9b1-94c2-b01e-94dc-7e6b2a5770d7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "24563a61-88ff-4a1d-aab6-9726d304b866",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT raidwide mitigation - Bard",
			timeout = 3,
			uuid = "784bd20b-f265-a5f6-9183-b7c0ef7504ed",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"439dd127-42fc-1925-a419-84a946c0e1a3",
								true,
							},
							
							{
								"543f0f8c-eece-d2ff-9e31-4aa54edadabc",
								true,
							},
						},
						gVar = "ACR_TensorRequiem4_Hotbar_ArmsLength",
						name = "Arm's Length",
						uuid = "51bf63d8-4578-cfa6-9a00-519c0744a0bb",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal j=p and p.job\nreturn p~=nil and p.localmapid==1316 and eventArgs.spellID==45820 and (j==19 or j==20 or j==21 or j==22 or j==23 or j==30 or j==31 or j==32 or j==34 or j==37 or j==38 or j==39 or j==41)",
						dequeueIfLuaFalse = true,
						name = "Duty, Tidal Wave, physical job",
						uuid = "543f0f8c-eece-d2ff-9e31-4aa54edadabc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "439dd127-42fc-1925-a419-84a946c0e1a3",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT Tidal Wave immunity - Arm's Length",
			timeout = 3,
			uuid = "9af4bbde-5a42-3937-acd4-5fda28a2c503",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"f6ebef0e-69d3-69bc-8eeb-6309ae1cebfe",
								true,
							},
							
							{
								"eae7c895-4d32-263c-94cb-20ec44798b3e",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Addle",
						name = "Addle",
						uuid = "a5ea1222-8d1d-69b6-a691-0c514a564c64",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nlocal j=p and p.job\nreturn p~=nil and p.localmapid==1316 and (j==25 or j==27 or j==35 or j==42) and (id==45516 or id==45481 or id==45490 or id==45520 or id==45837 or id==48136 or id==46681)",
						dequeueIfLuaFalse = true,
						name = "Duty, raidwide, caster",
						uuid = "eae7c895-4d32-263c-94cb-20ec44798b3e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "f6ebef0e-69d3-69bc-8eeb-6309ae1cebfe",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT raidwide mitigation - Addle",
			timeout = 3,
			uuid = "ba6ed724-634b-edf3-89c6-d16203c1247e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"61289034-dc38-1fd2-9af7-2c2867b0226b",
								true,
							},
							
							{
								"4454eb1f-b424-9c4e-ba54-be6782d942c0",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						name = "Surecast",
						uuid = "e9cab492-7494-ad78-a30d-bb44a0259d5b",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal j=p and p.job\nreturn p~=nil and p.localmapid==1316 and eventArgs.spellID==45820 and (j==24 or j==25 or j==27 or j==28 or j==33 or j==35 or j==40 or j==42)",
						dequeueIfLuaFalse = true,
						name = "Duty, Tidal Wave, caster or healer",
						uuid = "4454eb1f-b424-9c4e-ba54-be6782d942c0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "61289034-dc38-1fd2-9af7-2c2867b0226b",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT Tidal Wave immunity - Surecast",
			timeout = 3,
			uuid = "ab4011c8-56ce-d1b7-9bfe-924821be3757",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"4f684f83-6f01-c3a0-880b-da436deb7e23",
								true,
							},
							
							{
								"7a72e4aa-3272-f716-8ae6-8463f1502f06",
								true,
							},
						},
						gVar = "ACR_TensorReaper4_Hotbar_Feint",
						name = "Feint",
						uuid = "1bb39ae4-48a5-bbed-98a5-4a484b1db32b",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nlocal j=p and p.job\nreturn p~=nil and p.localmapid==1316 and (j==20 or j==22 or j==30 or j==34 or j==39 or j==41) and (id==45516 or id==45481 or id==45490 or id==45520 or id==45837 or id==48136 or id==46681)",
						dequeueIfLuaFalse = true,
						name = "Duty, raidwide, melee",
						uuid = "7a72e4aa-3272-f716-8ae6-8463f1502f06",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1316,
						name = "Map 1316",
						uuid = "4f684f83-6f01-c3a0-880b-da436deb7e23",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "AdvMT raidwide mitigation - Feint",
			timeout = 3,
			uuid = "26aa4b1f-d9f1-8b38-b005-dd8ed8307777",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
		"Fight Timer",
	},
}



return tbl