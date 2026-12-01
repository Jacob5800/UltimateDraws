local tbl = 
{
	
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
								"4347332e-fe8f-3a5c-a089-ed22947c140b",
								true,
							},
							
							{
								"872acea7-1d08-8255-88b6-6447577e05c3",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "ec66fcd9-f0f0-1fb4-87bd-0ef71137c6f0",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "4347332e-fe8f-3a5c-a089-ed22947c140b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "872acea7-1d08-8255-88b6-6447577e05c3",
						version = 3,
					},
				},
			},
			eventType = 11,
			name = "CM helper setup",
			timeout = 30,
			uuid = "67c84602-a296-88a6-8d2d-719eb7a4cd49",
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
						actionLua = "data.cmTargeted=data.cmTargeted or {}\nfor _,cid in ipairs({14274,14291,14323}) do\n    if not data.cmTargeted[cid] then\n        for _,c in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.distance2d<=35 then\n                data.cmTargeted[cid]=true\n                local t=TensorCore.mGetTarget()\n                if not (t and t.alive and t.targetable and t.attackable) then Player:SetTarget(c.id) end\n                break\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"f91099dd-7bfc-b3c8-91d3-82034ab41c41",
								true,
							},
							
							{
								"3ef73d70-ffd8-7ed1-a451-faaa53369480",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "2440eebb-31f7-0592-8dd1-0eb215f3cf62",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and not p.incombat",
						dequeueIfLuaFalse = true,
						name = "Duty and out of combat",
						uuid = "f91099dd-7bfc-b3c8-91d3-82034ab41c41",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "3ef73d70-ffd8-7ed1-a451-faaa53369480",
						version = 3,
					},
				},
			},
			name = "CM select boss at encounter start",
			throttleTime = 500,
			uuid = "8e3107f3-2f84-9adf-83a9-6d3a3a3b3249",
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
						actionLua = "-- estimates from 1317 logs: Pari ~340 s, Darya ~295 s, Swordmaster ~320 s\ndata.cmForecast=data.cmForecast or {}\nlocal api=TensorCore.API.TensorACR\nfor cid,seconds in pairs({[14274]=340,[14291]=295,[14323]=320}) do\n    if not data.cmForecast[cid] then\n        for _,c in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.incombat and c.distance2d<=40 then\n                local ok,elapsed=pcall(api.getAutoSimTime)\n                if ok and type(elapsed)==\"number\" and elapsed>=0 then\n                    api.setAutoSimKillTime(elapsed+seconds)\n                    api.clearAutoSimUncertainty()\n                    api.addAutoSimUncertainty(0,40)\n                    data.cmForecast[cid]=true\n                end\n                break\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"5acb9243-59a4-467b-86e4-2eea95539fe5",
								true,
							},
							
							{
								"94167f1e-8dd5-8c61-8ec8-6a79397ea116",
								true,
							},
						},
						name = "Set boss kill time",
						uuid = "676e4589-1e08-5e4b-9858-e3c4a655c3a2",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and p.incombat==true",
						dequeueIfLuaFalse = true,
						name = "Duty and in combat",
						uuid = "5acb9243-59a4-467b-86e4-2eea95539fe5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "94167f1e-8dd5-8c61-8ec8-6a79397ea116",
						version = 3,
					},
				},
			},
			name = "CM boss AutoSim forecast",
			throttleTime = 1000,
			uuid = "766a9ff8-c7f0-5780-9b19-438ff68911aa",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal j=p.job\nlocal ok=p.localmapid==1317 and (j==23 or j==25 or j==34 or j==39) and api.isAutoSimCapable()==true and api.isAutoSimReady()==true\nlocal st=CriterionMerchantRockDoT\nlocal cid,label=14324,\"[Criterion-merchant] Fallen Rock\"\n-- restore on leaving the duty or changing job\nif st and (not ok or st.job~=j) then\n    local o=st.owned\n    if o then\n        local e=o.entry\n        if o.created then\n            e.enabled=false\n            if j==st.job and api.getBlacklistEntry(cid) then\n                local cur=api.addBlacklistEntry(cid)\n                if cur==e and cur.name==label then api.deleteBlacklistEntry(cid) end\n            end\n        else\n            e.enabled=o.enabled\n            e.allowIfTarget=o.allowIfTarget\n            e.allowSmartDoT=o.allowSmartDoT\n        end\n    end\n    CriterionMerchantRockDoT=nil\n    st=nil\nend\nif ok and not st then\n    -- recorded first so an unsupported ACR is not retried every update\n    st={job=j}\n    CriterionMerchantRockDoT=st\n    local supported,exists=pcall(api.getBlacklistEntry,cid)\n    if supported then\n        local added,e=pcall(api.addBlacklistEntry,cid,label)\n        if added and e then\n            st.owned={entry=e,created=not exists,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\n            e.enabled=true\n            e.allowIfTarget=false\n            e.allowSmartDoT=false\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b5d8c7bb-c93e-5c11-a893-29c62b0309c9",
								true,
							},
						},
						name = "Manage Fallen Rock blacklist",
						uuid = "a92e4376-c752-9527-9beb-ccbc12e33a72",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p then return false end\nlocal st=CriterionMerchantRockDoT\nlocal j=p.job\nlocal A=TensorCore.API.TensorACR\nlocal ok=p.localmapid==1317 and (j==23 or j==25 or j==34 or j==39) and A.isAutoSimCapable()==true and A.isAutoSimReady()==true\nif st then return not ok or j~=st.job end\nreturn not not ok",
						dequeueIfLuaFalse = true,
						name = "Apply or restore due",
						uuid = "b5d8c7bb-c93e-5c11-a893-29c62b0309c9",
						version = 3,
					},
				},
			},
			name = "CM Fallen Rock - DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "df71b5b8-02c4-b3c4-a0bb-075a64971e5f",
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
						actionLua = "local e=eventArgs\nlocal id=e.aoeID\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,2)\nlocal x,y,z,h=e.x,e.y,e.z,e.heading\nlocal circles={[45488]=true,[45527]=true,[45868]=true,[45519]=true,[46705]=true,[46714]=true,[46727]=true,[46728]=true,[46729]=true}\nlocal donuts={[45448]=8,[46706]=8}\nlocal crosses={[45548]=true,[46708]=true}\nlocal rects={[45467]=true,[45468]=true,[47031]=true,[47032]=true,[46716]=true,[45449]=true,[45450]=true,[45451]=true,[45452]=true,[45478]=true,[45479]=true}\nlocal cones={[45866]=math.pi/2,[46701]=math.pi/2,[45842]=math.pi,[45843]=math.pi/3,[46735]=math.pi/2}\nif circles[id] then\n    dr:addTimedCircle(ms,x,y,z,e.aoeLength,0,false,true)\nelseif donuts[id] then\n    dr:addTimedDonut(ms,x,y,z,donuts[id],e.aoeLength,0,false,true)\nelseif crosses[id] then\n    dr:addTimedCross(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif rects[id] then\n    dr:addTimedRect(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif cones[id] then\n    dr:addTimedCone(ms,x,y,z,e.aoeLength,cones[id],h,0,false,true)\nelseif id==45501 then\n    -- Chilling Gleam: players with Curse of Immolation must stand in it\n    local p=TensorCore.mGetPlayer()\n    local d=TensorCore.hasBuff(p.id,4617) and green or dr\n    d:addTimedCross(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif id==45532 then\n    -- Explosion towers: soak them, an empty tower wipes the party\n    green:addTimedCircle(ms,x,y,z,e.aoeLength,0,false,true)\nelseif id==46730 then\n    -- Plummet meteor: damage falls off with distance, get far (BossMod uses 30 y)\n    TensorCore.getStaticDrawer(0x500080FF,2):addTimedCircle(ms,x,y,z,30,0,false,true)\nelseif id==45438 or id==45439 then\n    -- very slow Fableflight: the half in front of the flame, lands 2 s after the cast\n    dr:addTimedRect(ms+2000,x,y,z,40,160,h,0,false,true)\nelseif id==45853 then\n    dr:addTimedRect(ms,x-math.sin(h)*4,y,z-math.cos(h)*4,8,8,h,0,false,true)\nelseif id==45863 then\n    -- Ceaseless Current: first line, then it steps 8 y every 2.1 s\n    dr:addTimedRect(ms,x,y,z,8,40,h,0,false,true)\n    for i=1,4 do\n        dr:addTimedRect(2100,x+math.sin(h)*8*i,y,z+math.cos(h)*8*i,8,40,h,ms+(i-1)*2100,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"bbec6a95-f310-8be4-ac6e-699ae6bebdfa",
								true,
							},
						},
						name = "Draw cast AoE",
						uuid = "e445b414-5281-4483-8e0f-8c1e0ca7fe1b",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.friendly~=true",
						dequeueIfLuaFalse = true,
						name = "Duty and hostile AoE",
						uuid = "bbec6a95-f310-8be4-ac6e-699ae6bebdfa",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM hazard draws",
			timeout = 1,
			uuid = "d672bf52-ce05-2863-a9d3-518a2edd75c4",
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
						actionLua = "local e=eventArgs\nlocal id=e.spellID\nlocal ends=Now()+math.floor(e.channelTimeMax*1000)+300\nif id==45773 then\n    data.cmSerenade={at=Now(),n=0}\nelseif id==45845 then\n    data.cmSwimAt=Now()\n    data.cmOrbs={at=Now(),list={}}\nelseif id==45848 then\n    -- Hydrobullet spread on the target\n    TensorCore.getStaticDrawer(0x603333FF,2):addTimedCircleOnEnt(ends-Now(),e.targetID,15,0,false,true)\nelseif id>=45434 and id<=45437 then\n    local c=TensorCore.mGetEntity(e.entityID)\n    if c then data.cmFlight={at=Now(),left=(id==45435 or id==45437),n=0,x=c.pos.x,z=c.pos.z} end\nelseif id==45478 or id==45479 then\n    local c=TensorCore.mGetEntity(e.entityID)\n    data.cmWheel=data.cmWheel or {}\n    if c then data.cmWheel[e.entityID]={x=c.pos.x,y=c.pos.y,z=c.pos.z,h=c.pos.h,ends=ends} end\nelse\n    -- Four Long Nights: first wheel 2.2 s after the cast, then every 3 s\n    data.cmNights={start=ends+2200,n=0}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"0d6b9a22-6e6d-f19f-b713-e3b22177c17c",
								true,
							},
						},
						name = "Store cast",
						uuid = "0c2ded4a-a4c8-3445-a102-cc971444f7d6",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nreturn p~=nil and p.localmapid==1317 and (id==45773 or id==45845 or id==45848 or (id>=45434 and id<=45437) or id==45467 or id==45468 or id==47031 or id==47032 or id==45478 or id==45479)",
						dequeueIfLuaFalse = true,
						name = "Duty and tracked cast",
						uuid = "0d6b9a22-6e6d-f19f-b713-e3b22177c17c",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM remember cast starts",
			timeout = 1,
			uuid = "0fa6287c-86c9-e6f5-bc92-d6ef35dce94f",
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
						actionLua = "local e=eventArgs\nlocal m=e.markerID\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,2)\n-- marker = {duration ms, radius, stack} (BossMod C01MerchantsTale)\nlocal spec={[138]={5200,10},[161]={5200,6,true},[342]={5000,4},[499]={5000,8},[332]={5200,5},[333]={5200,5,true}}\nlocal s=spec[m]\nif s then\n    local dr=s[3] and green or red\n    dr:addTimedCircleOnEnt(s[1],e.entityID,s[2],0,false,true)\nelseif m==20 then\n    -- Cross Current bait: 36 y cross on the player\n    red:addTimedCrossOnEnt(6100,e.entityID,36,8,nil,0,false,true)\nelseif m==572 then\n    -- Fangs of the Underworld: line stack from the boss through the marked player\n    local boss\n    for _,b in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=14323}) or {}) do boss=b end\n    if boss then green:addTimedRectOnEnt(5200,boss.id,60,10,e.entityID,0,true,false,true) end\nelseif m==628 or m==629 or m==646 or m==647 then\n    local w=data.cmWheel and data.cmWheel[e.entityID]\n    if w then\n        local rot=(m==628 or m==646) and -math.pi/2 or math.pi/2\n        local left=w.ends+10000-Now()\n        if left>0 then red:addTimedCone(left,w.x,w.y,w.z,40,math.pi,w.h+rot,0,false,true) end\n    end\nelseif m==624 or m==625 or m==644 or m==645 then\n    -- Four Long Nights sides (BossMod FourLongNightsSide)\n    local s4=data.cmNights\n    local boss=TensorCore.mGetEntity(e.entityID)\n    if s4 and boss then\n        local N,E,S,W=1,2,3,4\n        local rotR={E,S,W,N}\n        local rotL={W,N,E,S}\n        local inv={S,W,N,E}\n        local ang={math.pi,math.pi/2,0,-math.pi/2}\n        if s4.n==0 then s4.prev=(m==624 or m==625) and W or E end\n        local side=(m==624 or m==644) and rotR[s4.prev] or rotL[s4.prev]\n        local hit=s4.start+3000*s4.n\n        local from=s4.n==0 and Now() or hit-3000\n        red:addTimedCone(math.max(hit-from,300),boss.pos.x,boss.pos.y,boss.pos.z,40,math.pi,ang[side],math.max(from-Now(),0),false,true)\n        s4.n=s4.n+1\n        s4.prev=inv[s4.prev]\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"4aafa9c9-9d7f-5bc0-95c3-4491930af634",
								true,
							},
						},
						name = "Draw marker mechanic",
						uuid = "22b876ea-ae05-1a1e-96a6-2bde2fc658dc",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "4aafa9c9-9d7f-5bc0-95c3-4491930af634",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "CM player markers, wheels and Four Long Nights",
			timeout = 1,
			uuid = "17ab65f5-532a-cbee-aaec-a94efcb1ad2e",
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
						actionLua = "local s=data.cmSerenade\nif not s or Now()-s.at>9000 then self.used=true return end\ns.n=s.n+1\n-- VFX order on Darya = Watersong order; first hits about 12.1 s after Echoed Serenade starts, then every 3.15 s\nlocal cid=({[2741]=14292,[2743]=14294,[2744]=14295,[2745]=14296,[2746]=14297})[eventArgs.vfxID]\nif not cid then self.used=true return end\nlocal hit=s.at+12100+(s.n-1)*3150\nlocal from=s.n==1 and s.at+8500 or hit-3150\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal wait=math.max(from-Now(),0)\nlocal dur=math.max(hit-math.max(from,Now()),500)\nfor _,c in pairs(TensorCore.entityList(\"contentid=\"..cid) or {}) do\n    if cid==14296 then\n        dr:addTimedCone(dur,c.pos.x,c.pos.y,c.pos.z,20,math.pi,c.pos.h,wait,false,true)\n    elseif cid==14297 then\n        dr:addTimedCone(dur,c.pos.x,c.pos.y,c.pos.z,45,math.pi/3,c.pos.h,wait,false,true)\n    else\n        dr:addTimedRect(dur,c.pos.x,c.pos.y,c.pos.z,40,8,c.pos.h,wait,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"82c2bc96-4f44-4fe8-8c43-9f84edd7c8a5",
								true,
							},
						},
						name = "Draw Watersong in order",
						uuid = "0fb31584-d51d-3083-bdcb-92268fc9bf2c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal v=eventArgs.vfxID\nreturn p~=nil and p.localmapid==1317 and eventArgs.primaryEntityContentID==14291 and v>=2741 and v<=2746",
						dequeueIfLuaFalse = true,
						name = "Duty and chorus VFX",
						uuid = "82c2bc96-4f44-4fe8-8c43-9f84edd7c8a5",
						version = 3,
					},
				},
			},
			eventType = 27,
			name = "CM Watersong order",
			timeout = 1,
			uuid = "88dddfe0-0556-bf87-a42e-4227fc0ad52d",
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
						actionLua = "local e=eventArgs\nif data.cmOrbs then table.insert(data.cmOrbs.list,{x=e.x,z=e.z}) end\n-- every orb bursts 17.6 s after Swimming in the Air starts\nlocal left=data.cmSwimAt and (data.cmSwimAt+17600-Now()) or 0\nif left>0 and left<18000 then TensorCore.getStaticDrawer(0x803333FF,2):addTimedCircle(left,e.x,e.y,e.z,12,0,false,true) end\nself.used=true",
						conditions = 
						{
							
							{
								"199b8f64-f978-5ae7-a14b-f1de53f382aa",
								true,
							},
						},
						name = "Store and draw orb",
						uuid = "e3259dca-73ae-97dc-99f6-c04df8b90f41",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.entityContentID==2015003",
						dequeueIfLuaFalse = true,
						name = "Duty and Hydrofall orb",
						uuid = "199b8f64-f978-5ae7-a14b-f1de53f382aa",
						version = 3,
					},
				},
			},
			eventType = 29,
			name = "CM Darya water orbs",
			timeout = 1,
			uuid = "c194f3d1-2146-ddf4-930f-c3771837c83a",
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
						actionLua = "local e=eventArgs\nlocal o=TensorCore.mGetEntity(e.entityID)\nif not o then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nif e.entityContentID==2015004 then\n    dr:addTimedCircle(10100,o.pos.x,o.pos.y,o.pos.z,18,0,false,true)\n    -- the first circle of a set decides the safe donuts for the forced march\n    if not data.cmSunken or Now()-data.cmSunken.at>8000 then data.cmSunken={at=Now(),x=o.pos.x,z=o.pos.z} end\nelse\n    dr:addTimedDonut(10100,o.pos.x,o.pos.y,o.pos.z,4,20,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"26a243b5-f9b1-e534-a6b8-ce33b0d6c718",
								true,
							},
						},
						name = "Draw burst",
						uuid = "d773c743-9c1c-71e2-a138-50a50b6cfc1c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=eventArgs.entityContentID\nreturn p~=nil and p.localmapid==1317 and (c==2015004 or c==2015005) and eventArgs.a2==16",
						dequeueIfLuaFalse = true,
						name = "Duty and sphere primed",
						uuid = "26a243b5-f9b1-e534-a6b8-ce33b0d6c718",
						version = 3,
					},
				},
			},
			eventType = 19,
			name = "CM Sunken Treasure spheres",
			timeout = 1,
			uuid = "e62cc1d5-5871-ab50-a169-ac36a41b19d7",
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
						actionLua = "local f=data.cmFlight\nlocal src=TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal tgt=TensorCore.mGetEntity(eventArgs.newTargetID)\nif not src or not tgt or f.n>=3 then self.used=true return end\nlocal dx,dz=src.pos.x-f.x,src.pos.z-f.z\nif dx*dx+dz*dz>9 then self.used=true return end\nf.n=f.n+1\nlocal h=math.atan2(tgt.pos.x-f.x,tgt.pos.z-f.z)\nlocal side=h+(f.left and 1 or -1)*math.pi/2\n-- hits land 12.65 s after the cast starts, then every 2.1 s (BossMod)\nlocal hit=f.at+12650+(f.n-1)*2100\nlocal from=f.n==1 and Now() or hit-2100\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\ndr:addTimedCone(math.max(hit-from,500),f.x,src.pos.y,f.z,60,math.pi,side,math.max(from-Now(),0),false,true)\nf.x,f.z=tgt.pos.x,tgt.pos.z\nif f.n==3 then\n    dr:addTimedDonut(2100,f.x,src.pos.y,f.z,8,60,math.max(hit-Now(),0),false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"04484cc0-272e-cba0-96ff-2b8b029b1fc5",
								true,
							},
						},
						name = "Draw next carpet half",
						uuid = "7493b41e-6737-e95e-b209-bc10e6f17a10",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.newTetherID==355 and data.cmFlight~=nil and Now()-data.cmFlight.at<16000",
						dequeueIfLuaFalse = true,
						name = "Duty and carpet tether",
						uuid = "04484cc0-272e-cba0-96ff-2b8b029b1fc5",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "CM Fireflight carpet path",
			timeout = 1,
			uuid = "42bff686-869a-c871-8881-2c92d2bdb32f",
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
						actionLua = "local e=eventArgs\nlocal p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\n-- mask bits: 1 east, 2 west, 4 south, 8 north. A hit from a side travels the opposite way.\nlocal unsafe=mask==0\nfor bit,travel in pairs({[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}) do\n    if math.floor(mask/bit)%2==1 and math.abs(math.atan2(math.sin(e.heading-travel),math.cos(e.heading-travel)))<0.1 then unsafe=true end\nend\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif unsafe and ms>0 then\n    local dr=TensorCore.getStaticDrawer(0x803333FF,2)\n    if e.aoeID==46724 then\n        dr:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.pi/2,e.heading,0,false,true)\n    else\n        dr:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1775f91f-8f3a-68d6-b547-d136c00e4e9e",
								true,
							},
						},
						name = "Draw only what hurts you",
						uuid = "aeb3d05c-d74c-1c30-a487-7e1b9bfdb5d9",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.aoeID\nreturn p~=nil and p.localmapid==1317 and (id==46724 or id==46722 or id==46749 or id==47763)",
						dequeueIfLuaFalse = true,
						name = "Duty and debuff-dependent AoE",
						uuid = "1775f91f-8f3a-68d6-b547-d136c00e4e9e",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM Malefic cones and Will lines",
			timeout = 1,
			uuid = "ecc91285-8e96-8d4b-be45-0ff86a3f3691",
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
						actionLua = "local e=eventArgs\nlocal watched={[3]=true,[9]=true,[17]=true,[129]=true,[130]=true,[163]=true,[357]=true,[358]=true,[359]=true,[360]=true,[371]=true}\ndata.cmTethers=data.cmTethers or {}\nif watched[e.newTetherID] then\n    data.cmTethers[e.sourceEntityID]={id=e.newTetherID,target=e.newTargetID,at=Now()}\nelse\n    data.cmTethers[e.sourceEntityID]=nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"168f1671-3266-cc5f-887d-0e1e1a32021d",
								true,
							},
						},
						name = "Track tether",
						uuid = "b3e20b7a-8ecc-4227-b82b-73f9689db226",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.newTetherID~=355",
						dequeueIfLuaFalse = true,
						name = "Duty, not a carpet tether",
						uuid = "168f1671-3266-cc5f-887d-0e1e1a32021d",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "CM remember tethers",
			timeout = 1,
			uuid = "c9910e57-f3a7-f464-91d8-90002b03308a",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal red=TensorCore.getStaticDrawer(0x603333FF,3)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,3)\n-- chain break distances from BossMod: Chains of Passion 35, Steelsbreath 30\nlocal reach={[9]=35,[163]=30}\nfor source,t in pairs(data.cmTethers or {}) do\n    if Now()-t.at<30000 then\n        local a,b=TensorCore.mGetEntity(source),TensorCore.mGetEntity(t.target)\n        if a and b then\n            if t.id==371 then\n                local dx,dz=b.pos.x-a.pos.x,b.pos.z-a.pos.z\n                red:addRect(a.pos.x,a.pos.y,a.pos.z,math.sqrt(dx*dx+dz*dz),4,math.atan2(dx,dz))\n            elseif a.id==p.id or b.id==p.id then\n                local dr=(t.id==130 or t.id==3) and green or red\n                dr:addLine(a.pos.x,a.pos.y,a.pos.z,b.pos.x,b.pos.y,b.pos.z,3)\n                if reach[t.id] then\n                    local other=a.id==p.id and b or a\n                    red:addCircle(other.pos.x,other.pos.y,other.pos.z,reach[t.id])\n                end\n            end\n        end\n    end\nend\n-- stack and spread debuffs: green = share it, red = keep away\nlocal buffs={[4616]={15,true},[4615]={15},[4726]={6,true},[4968]={15,true}}\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    for _,b in pairs(m.buffs or {}) do\n        local s=buffs[b.id]\n        if s and b.duration<8 then\n            local dr=s[2] and green or red\n            dr:addCircle(m.pos.x,m.pos.y,m.pos.z,s[1])\n        end\n    end\nend\n-- lingering puddles\nfor id,z in pairs(data.cmPuddles or {}) do\n    local alive=TensorCore.mGetEntity(id)~=nil\n    if alive then z.seen=true end\n    if Now()>z.ends or (z.seen and not alive) then\n        data.cmPuddles[id]=nil\n    elseif z.sq then\n        red:addRect(z.x,z.y,z.z-4,8,8,0)\n    else\n        red:addCircle(z.x,z.y,z.z,z.r)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"e728d0b5-cd48-2116-a90f-c0506aaf4fbe",
								true,
							},
						},
						name = "Draw",
						uuid = "70e09ba7-b5f6-3b3f-9a15-857c47bd83a2",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and p.incombat==true",
						name = "Duty in combat",
						uuid = "e728d0b5-cd48-2116-a90f-c0506aaf4fbe",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "CM tethers, stacks and puddles",
			uuid = "6b20bac8-97f2-be90-bdfa-91dac997b9df",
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
						actionLua = "local e=eventArgs\nlocal c=e.entityContentID\ndata.cmPuddles=data.cmPuddles or {}\nif not data.cmPuddles[e.entityID] then\n    -- Echoing Hush 8, Pari sparks 10, rock 2.5, Aqua Spear tile 8x8; the cap is an estimate, the draw also ends when the object goes\n    data.cmPuddles[e.entityID]={x=e.x,y=e.y,z=e.z,r=(c==2015091 and 8) or (c==2015008 and 10) or 2.5,sq=c==2015006,ends=Now()+(c==2015006 and 40000 or 30000)}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"2b67f431-359b-1f09-ac2e-a8562fde9ced",
								true,
							},
						},
						name = "Store puddle",
						uuid = "658c7cc3-a771-5a2e-8c81-eca2dd2bf0c6",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=eventArgs.entityContentID\nreturn p~=nil and p.localmapid==1317 and (c==2015091 or c==2015008 or c==2015176 or c==2015006)",
						dequeueIfLuaFalse = true,
						name = "Duty and puddle",
						uuid = "2b67f431-359b-1f09-ac2e-a8562fde9ced",
						version = 3,
					},
				},
			},
			eventType = 29,
			name = "CM remember lingering puddles",
			timeout = 1,
			uuid = "7e19eaa2-da7d-c334-9d0d-ea1a371ee825",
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
								"1971dc68-056e-c6a3-bc27-42dc754c4fb8",
								true,
							},
						},
						name = "Pass your tether",
						uuid = "22c0b4e8-9d45-13d4-891e-55bacac72329",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 or not data.cmTethers then return false end\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\nlocal bits={[357]=8,[358]=1,[359]=2,[360]=4}\nfor source,t in pairs(data.cmTethers) do\n    local bit=bits[t.id]\n    if bit and Now()-t.at<15000 and (source==p.id or t.target==p.id) then\n        return math.floor(mask/bit)%2==1\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Your Malefic tether is unsafe",
						uuid = "1971dc68-056e-c6a3-bc27-42dc754c4fb8",
						version = 3,
					},
				},
			},
			name = "CM tether callouts",
			throttleTime = 3000,
			uuid = "50d422c3-edc9-05a3-98b0-51be0345be27",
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
						alertDuration = 3000,
						alertText = "Stay close to your partner",
						conditions = 
						{
							
							{
								"d4473357-8f2d-da7e-b98a-72b773b6a969",
								true,
							},
							
							{
								"8ca700aa-bd5f-52d3-bba0-c86b222cd671",
								true,
							},
						},
						name = "Stay close",
						uuid = "97eae2d9-d5a6-6d7b-b79f-db337a8a162f",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertText = "Stay away from your partner",
						conditions = 
						{
							
							{
								"d4473357-8f2d-da7e-b98a-72b773b6a969",
								true,
							},
							
							{
								"8ca700aa-bd5f-52d3-bba0-c86b222cd671",
								false,
							},
						},
						name = "Stay far",
						uuid = "80db7d06-64ba-552d-b663-f2474256a22d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=eventArgs\nreturn p~=nil and p.localmapid==1317 and (e.newTetherID==129 or e.newTetherID==130) and (e.sourceEntityID==p.id or e.newTargetID==p.id)",
						dequeueIfLuaFalse = true,
						name = "Your shackle tether",
						uuid = "d4473357-8f2d-da7e-b98a-72b773b6a969",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.newTetherID==130",
						name = "Near shackle",
						uuid = "8ca700aa-bd5f-52d3-bba0-c86b222cd671",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "CM Sea Shackles callout",
			timeout = 1,
			uuid = "313847e7-9ded-3eea-a2c7-0c9be4355a50",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\nif mask==0 then self.used=true return end\nlocal travel={[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}\nlocal green=TensorCore.getStaticDrawer(0x5033FF33,2)\nlocal red=TensorCore.getStaticDrawer(0x503333FF,2)\nfor source,t in pairs(data.cmTethers) do\n    if t.id==371 and t.target==p.id then\n        local o=TensorCore.mGetEntity(source)\n        if o then\n            for bit,h in pairs(travel) do\n                local dr=math.floor(mask/bit)%2==1 and red or green\n                dr:addCone(o.pos.x,o.pos.y,o.pos.z,7,math.pi/2,h)\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"bffc06b4-059b-8b1c-a2cb-560a32337632",
								true,
							},
						},
						name = "Colour safe and unsafe sides",
						uuid = "afa59595-e279-c23b-9c52-41845730578c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 or not data.cmTethers then return false end\nfor _,t in pairs(data.cmTethers) do\n    if t.id==371 and t.target==p.id and Now()-t.at<12000 then return true end\nend\nreturn false",
						name = "Your Will tether",
						uuid = "bffc06b4-059b-8b1c-a2cb-560a32337632",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "CM Unyielding Will safe sides",
			uuid = "7125d4e4-1f6d-adce-a0b1-d08e199ef997",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal offsets={[2161]=0,[2162]=math.pi,[2163]=math.pi/2,[2164]=-math.pi/2}\nlocal D=18\nlocal off,remain\nfor _,b in pairs(p.buffs or {}) do\n    if offsets[b.id] then off,remain=offsets[b.id],b.duration end\nend\nif not off then self.used=true return end\nlocal CX,CZ=375,530\nlocal now=Now()\n-- clockwise angle from north around the arena centre\nlocal function ang(x,z) return math.atan2(x-CX,-(z-CZ)) end\nlocal function wrap(a) return a%(2*math.pi) end\n-- your groups' pairs (1317 logs): tank + ranged DPS, healer + melee DPS; DPS swap when both stack markers are in one pair\nlocal function role(j)\n    if j==19 or j==21 or j==32 or j==37 then return 'T' end\n    if j==24 or j==28 or j==33 or j==40 then return 'H' end\n    if j==20 or j==22 or j==30 or j==34 or j==39 or j==41 then return 'M' end\n    return 'R'\nend\nlocal members,seen={},{}\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if not seen[m.id] then seen[m.id]=true members[#members+1]=m end\nend\nif not seen[p.id] then members[#members+1]=p end\nlocal dps={}\nlocal pair={}\nfor _,m in ipairs(members) do\n    local r=role(m.job)\n    if r=='T' then pair[m.id]=1 elseif r=='H' then pair[m.id]=2 else dps[#dps+1]=m end\nend\ntable.sort(dps,function(a,b)\n    local ra,rb=role(a.job),role(b.job)\n    if ra~=rb then return ra=='R' end\n    return a.id<b.id\nend)\nif dps[1] then pair[dps[1].id]=1 end\nif dps[2] then pair[dps[2].id]=2 end\nlocal stack={}\nfor _,m in ipairs(members) do\n    if TensorCore.hasBuff(m.id,4726) then stack[#stack+1]=pair[m.id] end\nend\nlocal mine=pair[p.id] or 1\nif #stack==2 and stack[1]==stack[2] and #dps==2 and (p.id==dps[1].id or p.id==dps[2].id) then mine=3-mine end\nlocal goal\nif data.cmSunken and now-data.cmSunken.at<12000 then\n    -- second march: the two donut centres away from the first circle sphere; tank pair takes the first one counterclockwise\n    local b=data.cmSunken\n    local c={}\n    for _,d in ipairs({{363,518},{387,518},{363,542},{387,542}}) do\n        if (d[1]-b.x)^2+(d[2]-b.z)^2>324 then c[#c+1]=d end\n    end\n    if #c==2 then\n        local ab=ang(b.x,b.z)\n        table.sort(c,function(u,v) return wrap(ab-ang(u[1],u[2]))<wrap(ab-ang(v[1],v[2])) end)\n        goal=c[mine]\n    end\nelseif data.cmOrbs and now-data.cmOrbs.at<25000 then\n    -- first march: the two corners without a water orb; tank pair takes the first one clockwise from the first outer orb\n    local start\n    for _,o in ipairs(data.cmOrbs.list) do\n        if (o.x-CX)^2+(o.z-CZ)^2>9 then start=o break end\n    end\n    local free={}\n    for _,d in ipairs({{390,515},{360,515},{360,545},{390,545}}) do\n        local taken=false\n        for _,o in ipairs(data.cmOrbs.list) do\n            if (o.x-d[1])^2+(o.z-d[2])^2<25 then taken=true end\n        end\n        if not taken then free[#free+1]=d end\n    end\n    if start and #free==2 then\n        local as=ang(start.x,start.z)\n        table.sort(free,function(u,v) return wrap(ang(u[1],u[2])-as)<wrap(ang(v[1],v[2])-as) end)\n        goal=free[mine]\n    end\nend\nlocal y=p.pos.y\nlocal ok=TensorCore.getStaticDrawer(0xA033FF33,2)\nlocal warn=TensorCore.getStaticDrawer(0xA03333FF,2)\nif goal then\n    local gx,gz=goal[1],goal[2]\n    ok:addCircle(gx,y,gz,1.5)\n    local dx,dz=gx-p.pos.x,gz-p.pos.z\n    local dist=math.sqrt(dx*dx+dz*dz)\n    if dist>0.1 then\n        -- where to stand so an 18 y march ends on the spot\n        TensorCore.getStaticDrawer(0xA000FFFF,2):addCircle(gx-dx/dist*D,y,gz-dz/dist*D,1)\n    end\n    local h=math.atan2(dx,dz)-off\n    ok:addArrow(p.pos.x,y,p.pos.z,h+off,D-3,0.6,3,1.8)\n    if remain<=3 then\n        if p:IsMoving() then p:Stop() end\n        Player:SetFacing(p.pos.x+math.sin(h)*5,y,p.pos.z+math.cos(h)*5)\n    end\nelse\n    -- spots not known yet: show where the march would take you now\n    local h=p.pos.h+off\n    local ex,ez=p.pos.x+math.sin(h)*D,p.pos.z+math.cos(h)*D\n    local inside=math.abs(ex-CX)<=19 and math.abs(ez-CZ)<=19\n    local dr=inside and ok or warn\n    dr:addArrow(p.pos.x,y,p.pos.z,h,D-3,0.6,3,1.8)\n    dr:addCircle(ex,y,ez,1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"96c85527-1bea-4b7b-8d10-85da76a0b250",
								true,
							},
						},
						name = "Show spot, end point and face",
						uuid = "232737d7-e013-40d7-96ea-4940691b1e1d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nfor _,id in ipairs({2161,2162,2163,2164}) do\n    if TensorCore.hasBuff(p.id,id) then return true end\nend\nreturn false",
						name = "You have a march debuff",
						uuid = "96c85527-1bea-4b7b-8d10-85da76a0b250",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "CM Alluring Order forced march",
			uuid = "2797eed8-b3a0-ad9b-b4b0-3dc245bec75e",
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
								"1128924f-fcdd-4dc0-b35e-56fe650fd25b",
								true,
							},
						},
						name = "Stop actions",
						stopAllActions = true,
						stopCasting = true,
						uuid = "9695a7a9-eb2c-8534-8d08-ec22eeaeebf0",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.cmHold=Now()\nself.used=true",
						conditions = 
						{
							
							{
								"1128924f-fcdd-4dc0-b35e-56fe650fd25b",
								true,
							},
						},
						name = "Remember hold",
						uuid = "bf4c93fe-e5e5-7680-9c6a-1364ef54e22b",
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
								"52b3c0eb-644f-d456-bca1-dcc587ef07d3",
								true,
							},
						},
						name = "Resume actions",
						resumeAllActions = true,
						uuid = "07e63667-4795-5ad7-bbed-279578c2f5a4",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.cmHold=nil\nself.used=true",
						conditions = 
						{
							
							{
								"52b3c0eb-644f-d456-bca1-dcc587ef07d3",
								true,
							},
						},
						name = "Forget hold",
						uuid = "760d0946-36ed-5b38-80e2-f0a1e54adcf7",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 or data.cmHold then return false end\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=2161 and b.id<=2164 then return b.duration<=3 end\nend\nreturn false",
						name = "March about to start",
						uuid = "1128924f-fcdd-4dc0-b35e-56fe650fd25b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not data.cmHold then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p then return false end\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=2161 and b.id<=2164 then return Now()-data.cmHold>12000 end\nend\nreturn Now()-data.cmHold>3500",
						name = "Held and march over",
						uuid = "52b3c0eb-644f-d456-bca1-dcc587ef07d3",
						version = 3,
					},
				},
			},
			name = "CM march action hold",
			uuid = "685eb135-560a-af36-80bf-30bf2cbeab9d",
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
								"bc64203b-9ed6-d892-abec-d9e8f846894f",
								true,
							},
						},
						gVar = "ACR_TensorReaper4_Hotbar_Feint",
						name = "Feint",
						uuid = "9031d3e2-8089-652c-9b84-185dc8201804",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nlocal j=p and p.job\nreturn p~=nil and p.localmapid==1317 and (j==20 or j==22 or j==30 or j==34 or j==39 or j==41) and (id==45517 or id==45482 or id==45491 or id==45551 or id==45870 or id==45861 or id==45844 or id==46686 or id==46720)",
						dequeueIfLuaFalse = true,
						name = "Duty, raidwide, melee",
						uuid = "bc64203b-9ed6-d892-abec-d9e8f846894f",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM raidwide mitigation - Feint",
			timeout = 3,
			uuid = "1d7c7baa-8efd-2076-9c36-9b0b8289ee69",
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
								"184f4f6c-2622-748a-8a02-b0bbc1baa22e",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Addle",
						name = "Addle",
						uuid = "b55daa63-e69b-bcac-8d11-362fd14689d0",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nlocal j=p and p.job\nreturn p~=nil and p.localmapid==1317 and (j==25 or j==27 or j==35 or j==42) and (id==45517 or id==45482 or id==45491 or id==45551 or id==45870 or id==45861 or id==45844 or id==46686 or id==46720)",
						dequeueIfLuaFalse = true,
						name = "Duty, raidwide, caster",
						uuid = "184f4f6c-2622-748a-8a02-b0bbc1baa22e",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM raidwide mitigation - Addle",
			timeout = 3,
			uuid = "d32e5721-3d26-40bc-b695-9901f999a19b",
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
								"08ef1e41-2eff-ecac-b05c-7343cb8350bc",
								true,
							},
						},
						gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
						name = "Troubadour",
						uuid = "dcf7294f-42fa-156d-836e-25812f935bbf",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nreturn p~=nil and p.localmapid==1317 and p.job==23 and (id==45517 or id==45482 or id==45491 or id==45551 or id==45870 or id==45861 or id==45844 or id==46686 or id==46720)",
						dequeueIfLuaFalse = true,
						name = "Duty, raidwide, Bard",
						uuid = "08ef1e41-2eff-ecac-b05c-7343cb8350bc",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM raidwide mitigation - Troubadour",
			timeout = 3,
			uuid = "0c8a6c7d-90a0-3b4a-8b35-5aeac6d1d96a",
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
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal h=e.heading\nif e.aoeID>=45839 and e.aoeID<=45841 then\n    dr:addTimedRect(ms,e.x,e.y,e.z,40,8,h,0,false,true)\nelse\n    -- carpet ride hits the right (type 16) or left (type 17) half of the room along its path\n    local sign=e.aoeCastType==17 and 1 or -1\n    local side=h+sign*math.pi/2\n    local bx=e.x+math.sin(side)*20-math.sin(h)*30\n    local bz=e.z+math.cos(side)*20-math.cos(h)*30\n    dr:addTimedRect(ms,bx,e.y,bz,60,40,h,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1db299e6-db4c-94d6-9b9f-3fa13388c8b7",
								true,
							},
						},
						name = "Draw",
						uuid = "a46f9e6c-0489-bc56-a788-85ea07c83515",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.aoeID\nreturn p~=nil and p.localmapid==1317 and (id==45442 or id==45443 or id==46573 or id==46574 or id==45839 or id==45840 or id==45841)",
						dequeueIfLuaFalse = true,
						name = "Duty and carpet or Watersong",
						uuid = "1db299e6-db4c-94d6-9b9f-3fa13388c8b7",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM carpet halves and Watersong lines",
			timeout = 1,
			uuid = "d7252f2a-ecf3-3b91-bf7a-be45e83ff0e5",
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
						actionLua = "local ms=math.floor(eventArgs.channelTimeMax*1000)+300\nlocal dr=TensorCore.getStaticDrawer(0x603333FF,2)\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    dr:addTimedCircleOnEnt(ms,m.id,6,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"4b268bd4-76d4-58c5-a9f8-68e3a2292027",
								true,
							},
						},
						name = "Spread circles on everyone",
						uuid = "d47b6e2a-5fb9-ff69-a0ce-199b2c6bf41e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.spellID==45536",
						dequeueIfLuaFalse = true,
						name = "Duty and Scattered Kindling",
						uuid = "4b268bd4-76d4-58c5-a9f8-68e3a2292027",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM Scattered Kindling spreads",
			timeout = 1,
			uuid = "05e391d2-83bb-8a8b-9a25-10f0e350bc69",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl