local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Fight Timer",
			uuid = "d06463d7-4f70-a3f3-91de-f6cd86880047",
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
								"59876d32-7ff6-43e3-80a8-f4cf6ccdba8d",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "59876d32-7ff6-43e3-80a8-f4cf6ccdba8d",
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
						actionLua = "local e=eventArgs\nlocal id=e.aoeID\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,2,0,2)\nlocal x,y,z,h=e.x,e.y,e.z,e.heading\nif id==45478 or id==45479 then\n    -- Wheel of Fableflight: remember the rect's cast rotation for the rotation-marker cone\n    data.cmWheelH=data.cmWheelH or {}\n    data.cmWheelH[e.entityID]=h\n    data.cmWheelR=data.cmWheelR or {}\n    data.cmWheelR[e.entityID]={id=e.entityID,x=x,y=y,z=z,h=h,endAt=Now()+ms}\nend\nlocal circles={[45488]=true,[45527]=true,[45868]=true,[45519]=true,[46705]=true,[46714]=true,[46727]=true,[46728]=true,[46729]=true}\nlocal donuts={[45448]=8,[46706]=8}\nlocal crosses={[45548]=true,[46708]=true}\nlocal rects={[45467]=true,[45468]=true,[47031]=true,[47032]=true,[46716]=true,[45449]=true,[45450]=true,[45451]=true,[45452]=true,[45478]=true,[45479]=true}\nlocal cones={[46701]=math.pi/2,[45842]=math.pi,[45843]=math.pi/3,[46735]=math.pi/2}\nif circles[id] then\n    -- circles use the user's Moogle Telegraphs enemy style (gradient) instead of flat red\n    TensorCore.getMoogleDrawer():addTimedCircle(ms,x,y,z,e.aoeLength,0,false,true)\n    if id==46705 then\n        -- Echoing Hush after Echoing Orbit: the orbit donut goes off here right after; pre-draw it faintly (BossMod EchoPredict).\n        -- Echoing Eight is not pre-drawn (user preference).\n        local ec=data.cmEcho\n        if ec and ec.kind==\"orbit\" and Now()-ec.t<20000 then\n            TensorCore.getStaticDrawer(0x403399FF,2,0,2):addTimedDonut(ms,x,y,z,8,40,0,false,true)\n        end\n    end\nelseif donuts[id] then\n    dr:addTimedDonut(ms,x,y,z,donuts[id],e.aoeLength,0,false,true)\nelseif crosses[id] then\n    dr:addTimedCross(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif id==46716 then\n    -- Maw of the Wolf: one hit on this half (80 x 80 rect forward from the centre, BossMod rect 80/40) when the\n    -- cast ends; the boss cast 46715 is only the visual. This half red, the opposite half green (go there).\n    dr:addTimedRect(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\n    green:addTimedRect(ms,x,y,z,e.aoeLength,e.aoeWidth,h+math.pi,0,false,true)\nelseif rects[id] then\n    dr:addTimedRect(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif id==46701 then\n    -- Lash of Light side cleaves: two opposite 90-degree cones from the centre; a second pair (the other two\n    -- quadrants) is cast ~2 s later. Like BossMod, only the pair that hits next is shown: the first pair red;\n    -- once it has hit, the second pair red and the first pair's quadrants green (safe to step into).\n    local now=Now()\n    local endT=now+ms\n    local first=data.cmLashEnd\n    if first and first>now and first<endT-500 then\n        local wait=first-now\n        dr:addTimedCone(ms-wait,x,y,z,e.aoeLength,math.pi/2,h,wait,false,true)\n        green:addTimedCone(ms-wait,x,y,z,e.aoeLength,math.pi/2,h+math.pi/2,wait,false,true)\n    else\n        if not first or first<=now or math.abs(first-endT)<500 then data.cmLashEnd=endT end\n        dr:addTimedCone(ms,x,y,z,e.aoeLength,math.pi/2,h,0,false,true)\n    end\nelseif cones[id] then\n    dr:addTimedCone(ms,x,y,z,e.aoeLength,cones[id],h,0,false,true)\nelseif id==45848 and e.targetAttach and e.targetAttach~=0 then\n    -- Hydrobullet: 15 y spread on a player; drawn once on them (like the TEA/TOP spreads) so it follows them smoothly\n    dr:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\nelseif id==45866 then\n    -- Surging Current cones: the wave that hits first is red; a later wave is green (go there) until the earlier one hits, then red\n    local now=Now()\n    local endT=now+ms\n    local keep,prev={},nil\n    for _,w in ipairs(data.cmSurgeWaves or {}) do\n        if w>now then\n            keep[#keep+1]=w\n            if w<endT-500 and (not prev or w>prev) then prev=w end\n        end\n    end\n    keep[#keep+1]=endT\n    data.cmSurgeWaves=keep\n    if prev then\n        local wait=prev-now\n        TensorCore.getStaticDrawer(0x8633FF33,2,0,2):addTimedCone(wait,x,y,z,e.aoeLength,math.pi/2,h,0,false,true)\n        dr:addTimedCone(ms-wait,x,y,z,e.aoeLength,math.pi/2,h,wait,false,true)\n    else\n        dr:addTimedCone(ms,x,y,z,e.aoeLength,math.pi/2,h,0,false,true)\n    end\nelseif id==45501 then\n    -- Chilling Gleam: players with Curse of Immolation must stand in it\n    local p=TensorCore.mGetPlayer()\n    local d=TensorCore.hasBuff(p.id,4617) and green or dr\n    d:addTimedCross(ms,x,y,z,e.aoeLength,e.aoeWidth,h,0,false,true)\nelseif id==45532 then\n    -- Explosion towers: soak them, an empty tower wipes the party\n    green:addTimedCircle(ms,x,y,z,e.aoeLength,0,false,true)\nelseif id==46730 then\n    -- Plummet meteor: damage falls off with distance, get far (BossMod uses 30 y)\n    TensorCore.getStaticDrawer(0x500080FF,2,0,2):addTimedCircle(ms,x,y,z,30,0,false,true)\nelseif id==45438 or id==45439 then\n    -- very slow Fableflight: the half in front of the flame, lands 2 s after the cast\n    dr:addTimedRect(ms+2000,x,y,z,40,160,h,0,false,true)\nelseif id==45853 then\n    -- Aqua Spear tiles: a later wave cast before the earlier one lands waits until that wave hits\n    local now=Now()\n    local endT=now+ms\n    local waves=data.cmSpearWaves or {}\n    local keep,known,prev={},false,nil\n    for _,w in ipairs(waves) do\n        if w>now then\n            keep[#keep+1]=w\n            if math.abs(w-endT)<500 then known=true\n            elseif w<endT and (not prev or w>prev) then prev=w end\n        end\n    end\n    if not known then keep[#keep+1]=endT end\n    data.cmSpearWaves=keep\n    local wait=prev and (prev-now) or 0\n    -- the AoE position is already the tile's start edge (tile centre 546 -> AoE z 541.985, log 05-12-2026)\n    dr:addTimedRect(ms-wait,x,y,z,8,8,h,wait,false,true)\nelseif id==45863 then\n    -- Ceaseless Current: orange on the line about to hit, faint on the next one. Each lane moves on only when\n    -- its own hit lands (CM Ceaseless Current lane hit); the timeouts here are only a safety net if a hit is missed.\n    local lanes=data.cmCurrentLanes or {}\n    data.cmCurrentLanes=lanes\n    local dx,dz=math.sin(h)*8,math.cos(h)*8\n    local lane={x=x,y=y,z=z,h=h,dx=dx,dz=dz,step=0}\n    lane.cur=TensorCore.getStaticDrawer(0x800080FF,2,0,2):addTimedRect(ms+1000,x,y,z,8,40,h,0,false,true)\n    lane.nxt=TensorCore.getStaticDrawer(0x300080FF,2,0,2):addTimedRect(ms+1000,x+dx,y,z+dz,8,40,h,0,false,true)\n    lanes[math.floor(x+0.5)..\",\"..math.floor(z+0.5)]=lane\nend\nself.used=true",
						conditions = 
						{
							
							{
								"a661555b-ca0f-4f1b-aa2a-577785ab45ed",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "a661555b-ca0f-4f1b-aa2a-577785ab45ed",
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
						actionLua = "local e=eventArgs\nlocal id=e.spellID\nlocal ends=Now()+math.floor(e.channelTimeMax*1000)+300\nif id==45773 then\n    data.cmSerenade={at=Now(),n=0}\nelseif id==45844 then\n    -- Echoed Reprise: the familiars replay the last Serenade's order; first hit ~7.4 s after the cast starts, then every 3.1 s\n    local order=data.cmSerenOrder\n    if order and order[1] then\n        local keep={}\n        for _,w in ipairs(data.cmSerenWaves or {}) do if w.to>Now() then keep[#keep+1]=w end end\n        local prev=Now()\n        for i,cid in ipairs(order) do\n            local hit=Now()+7400+(i-1)*3100\n            local list={}\n            for _,c in pairs(TensorCore.entityList(\"contentid=\"..cid) or {}) do list[#list+1]={x=c.pos.x,y=c.pos.y,z=c.pos.z,h=c.pos.h} end\n            keep[#keep+1]={cid=cid,list=list,from=prev,to=hit}\n            prev=hit\n        end\n        data.cmSerenWaves=keep\n    end\nelseif id==45845 then\n    data.cmSwimAt=Now()\n    data.cmOrbs={at=Now(),list={}}\nelseif id>=45434 and id<=45437 then\n    local c=TensorCore.mGetEntity(e.entityID)\n    if c then data.cmFlight={at=Now(),left=(id==45435 or id==45437),n=0,x=c.pos.x,z=c.pos.z} end\nelseif id==45478 or id==45479 then\n    local c=TensorCore.mGetEntity(e.entityID)\n    data.cmWheel=data.cmWheel or {}\n    if c then data.cmWheel[e.entityID]={x=c.pos.x,y=c.pos.y,z=c.pos.z,h=c.pos.h,ends=ends} end\nelse\n    -- Four Long Nights: first wheel 2.2 s after the cast, then every 3 s\n    data.cmNights={start=ends+2200,n=0}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"6d7cdc27-d42b-4604-a0b4-9907ef4e7f7e",
								true,
							},
							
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal id=eventArgs.spellID\nreturn p~=nil and p.localmapid==1317 and (id==45773 or id==45844 or id==45845 or (id>=45434 and id<=45437) or id==45467 or id==45468 or id==47031 or id==47032 or id==45478 or id==45479)",
						dequeueIfLuaFalse = true,
						name = "Duty and tracked cast",
						uuid = "0d6b9a22-6e6d-f19f-b713-e3b22177c17c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "6d7cdc27-d42b-4604-a0b4-9907ef4e7f7e",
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
						actionLua = "local e=eventArgs\nlocal m=e.markerID\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2,0,2)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,2,0,2)\n-- marker = {duration ms, radius, stack} (BossMod C01MerchantsTale)\nlocal spec={[138]={5200,10},[161]={5200,6,true},[342]={5000,4},[499]={5000,8}}\nlocal s=spec[m]\nif s then\n    local dr=s[3] and green or red\n    dr:addTimedCircleOnEnt(s[1],e.entityID,s[2],0,false,true)\nelseif m==572 then\n    -- Fangs of the Underworld: the marker sits on the boss, the stack target is the second entity;\n    -- the line turns with the target and lasts through all 3 hits\n    local target=e.entityID2\n    if target and target~=0 and target~=e.entityID then\n        green:addTimedRectOnEnt(7500,e.entityID,60,10,target,0,true,false,true)\n    end\nelseif m==628 or m==629 or m==646 or m==647 then\n    local w=data.cmWheel and data.cmWheel[e.entityID]\n    if w then\n        -- BossMod WheelOfFireflight: cone centre = the rect cast's rotation (not the flame's facing) +-90 degrees\n        local ch=data.cmWheelH and data.cmWheelH[e.entityID] or w.h\n        local rot=(m==628 or m==646) and -math.pi/2 or math.pi/2\n        data.cmWheelRot=data.cmWheelRot or {}\n        data.cmWheelRot[e.entityID]=rot\n        local left=w.ends+10000-Now()\n        if left>0 then red:addTimedCone(left,w.x,w.y,w.z,40,math.pi,ch+rot,0,false,true) end\n    end\nelseif m==624 or m==625 or m==644 or m==645 then\n    -- Four Long Nights / Charmed Flight: Four Nights sides (BossMod FourLongNightsSide)\n    local s4=data.cmNights\n    local now=Now()\n    -- Charmed Flight's cast start is not delivered, so a sequence with no fresh start begins at its first marker:\n    -- the first side hits ~13.6 s after the first marker, then every 3 s (log 05-12-2026)\n    if not s4 or (s4.n>=4) or now>s4.start+3000*math.max(s4.n,1)+3000 then\n        s4={start=now+13650,n=0}\n        data.cmNights=s4\n    end\n    local boss=TensorCore.mGetEntity(e.entityID)\n    if boss then\n        local N,E,S,W=1,2,3,4\n        local rotR={E,S,W,N}\n        local rotL={W,N,E,S}\n        local inv={S,W,N,E}\n        local ang={math.pi,math.pi/2,0,-math.pi/2}\n        if s4.n==0 then s4.prev=(m==624 or m==625) and W or E end\n        local side=(m==624 or m==644) and rotR[s4.prev] or rotL[s4.prev]\n        local hit=s4.start+3000*s4.n\n        local from=s4.n==0 and now or hit-3000\n        red:addTimedCone(math.max(hit-from,300),boss.pos.x,boss.pos.y,boss.pos.z,40,math.pi,ang[side],math.max(from-now,0),false,true)\n        s4.n=s4.n+1\n        s4.prev=inv[s4.prev]\n    end\nend\nself.used=true",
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
						category = "Self",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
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
						actionLua = "local s=data.cmSerenade\nif not s or Now()-s.at>9000 then self.used=true return end\ns.n=s.n+1\n-- VFX order on Darya = Watersong order; first hits about 12.1 s after Echoed Serenade starts, then every 3.15 s\nlocal cid=({[2741]=14292,[2743]=14294,[2744]=14295,[2745]=14296,[2746]=14297})[eventArgs.vfxID]\nif not cid then self.used=true return end\n-- remembered for Echoed Reprise, which replays this order\ns.order=s.order or {}\ns.order[s.n]=cid\ndata.cmSerenOrder=s.order\nlocal hit=s.at+12100+(s.n-1)*3150\n-- first wave shows as soon as its VFX appears; later waves appear when the previous one hits\nlocal from=s.n==1 and Now() or hit-3150\nlocal wait=math.max(from-Now(),0)\nlocal dur=math.max(hit-math.max(from,Now()),500)\nlocal sources=TensorCore.entityList(\"contentid=\"..cid) or {}\nlocal list={}\nfor _,c in pairs(sources) do list[#list+1]={x=c.pos.x,y=c.pos.y,z=c.pos.z,h=c.pos.h} end\nlocal opener=data.cmFirstFamiliarAt and s.at>=data.cmFirstFamiliarAt and s.at-data.cmFirstFamiliarAt<15000\nif not opener then\n -- later Serenades: \"CM Serenade safe floor\" shows the arena in green minus the current wave\n local keep={}\n for _,w in ipairs(data.cmSerenWaves or {}) do if w.to>Now() then keep[#keep+1]=w end end\n keep[#keep+1]={cid=cid,list=list,from=Now()+wait,to=Now()+wait+dur}\n data.cmSerenWaves=keep\n self.used=true\n return\nend\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\nfor _,c in ipairs(list) do\n    if cid==14296 then\n        dr:addTimedCone(dur,c.x,c.y,c.z,20,math.pi,c.h,wait,false,true)\n    elseif cid==14297 then\n        dr:addTimedCone(dur,c.x,c.y,c.z,45,math.pi/3,c.h,wait,false,true)\n    else\n        dr:addTimedRect(dur,c.x,c.y,c.z,40,8,c.h,wait,false,true)\n    end\nend\nlocal function clearOf(wcid,list,x,z)\n for _,c in ipairs(list) do\n  local dx,dz=x-c.x,z-c.z\n  local h=c.h\n  local f=dx*math.sin(h)+dz*math.cos(h)\n  local side=math.abs(dx*math.cos(h)-dz*math.sin(h))\n  local radius=(dx*dx+dz*dz)^0.5\n  local ok\n  if wcid==14296 then ok=radius>21 or f < -1\n  elseif wcid==14297 then ok=radius>46 or side*math.cos(math.pi/6)-f*.5>1\n  else ok=f < -1 or f>41 or side>5 end\n  if not ok then return false end\n end\n return true\nend\nif not CM_RaidplanRoles then self.used=true return end\n-- every spot stays in your own quadrant (T NW, R NE, H SW, M SE): no crossing the middle\nlocal role=CM_RaidplanRoles.role(TensorCore.mGetPlayer())\nlocal sx=(role==\"T\" or role==\"H\") and -1 or 1\nlocal sz=(role==\"T\" or role==\"R\") and -1 or 1\nlocal required=(cid==14296 or cid==14297) and 2 or 4\nif #list==required then\n local best,cost=nil,math.huge\n for _,ax in ipairs({8,10,12,14,16,18}) do\n  for _,az in ipairs({8,10,12,14,16,18}) do\n   local x,z=375+sx*ax,530+sz*az\n   local prev=s.lastSafe or {x=375+sx*12,z=530+sz*12}\n   local score=(x-prev.x)^2+(z-prev.z)^2\n   if clearOf(cid,list,x,z) and score<cost then best={x=x,z=z};cost=score end\n  end\n end\n if best then\n  s.lastSafe=best\n  -- ring and arrow are drawn by CM Watersong safe-spot arrow, which keeps them steady between waves\n  data.cmSafeArrows=data.cmSafeArrows or {}\n  table.insert(data.cmSafeArrows,{x=best.x,z=best.z,from=Now()+wait,to=Now()+wait+dur,circle=true})\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"0d78e62b-73e7-4d5a-957b-bd8282a1ff4f",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "0d78e62b-73e7-4d5a-957b-bd8282a1ff4f",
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
						actionLua = "local e=eventArgs\nif data.cmOrbs then table.insert(data.cmOrbs.list,{x=e.x,z=e.z}) end\n-- every orb bursts 17.6 s after Swimming in the Air starts; \"CM water orbs nearest\" draws the 2 closest to you\nlocal burst=data.cmSwimAt and (data.cmSwimAt+17600) or 0\nif burst>Now() and burst-Now()<18000 then\n    local keep={}\n    for _,o in ipairs(data.cmHydroOrbs or {}) do if o.burst>Now() then keep[#keep+1]=o end end\n    keep[#keep+1]={x=e.x,y=e.y,z=e.z,burst=burst}\n    data.cmHydroOrbs=keep\nend\nself.used=true",
						conditions = 
						{
							
							{
								"199b8f64-f978-5ae7-a14b-f1de53f382aa",
								true,
							},
							
							{
								"897aa9f0-1f44-5374-b9d3-5f3480d6c337",
								true,
							},
						},
						name = "Store orb",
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
						category = "Self",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.entityContentID==2015003",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "199b8f64-f978-5ae7-a14b-f1de53f382aa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID == 2015003",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "897aa9f0-1f44-5374-b9d3-5f3480d6c337",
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
						actionLua = "local e=eventArgs\nlocal o=TensorCore.mGetEntity(e.entityID)\nif not o then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\n-- bursts land 10.1 s after priming; only show the last 4 s so the forced march is readable first\nlocal wait,show=6100,4000\nif e.entityContentID==2015004 then\n    dr:addTimedCircle(show,o.pos.x,o.pos.y,o.pos.z,18,wait,false,true)\n    -- the first circle of a set decides the safe donuts for the forced march\n    if not data.cmSunken or Now()-data.cmSunken.at>8000 then data.cmSunken={at=Now(),x=o.pos.x,z=o.pos.z} end\nelse\n    dr:addTimedDonut(show,o.pos.x,o.pos.y,o.pos.z,4,20,wait,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9fa90e57-4104-46af-9eed-be8536d52e5f",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "9fa90e57-4104-46af-9eed-be8536d52e5f",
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
						actionLua = "local f=data.cmFlight\nlocal src=TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal tgt=TensorCore.mGetEntity(eventArgs.newTargetID)\nif not src or not tgt or f.n>=3 then self.used=true return end\nlocal dx,dz=src.pos.x-f.x,src.pos.z-f.z\nif dx*dx+dz*dz>9 then self.used=true return end\nf.n=f.n+1\nlocal h=math.atan2(tgt.pos.x-f.x,tgt.pos.z-f.z)\nlocal side=h+(f.left and 1 or -1)*math.pi/2\n-- hits land 12.65 s after the cast starts, then every 2.1 s (BossMod)\nlocal hit=f.at+12650+(f.n-1)*2100\nlocal from=f.n==1 and Now() or hit-2100\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\ndr:addTimedCone(math.max(hit-from,500),f.x,src.pos.y,f.z,60,math.pi,side,math.max(from-Now(),0),false,true)\nf.x,f.z=tgt.pos.x,tgt.pos.z\nif f.n==3 then\n    dr:addTimedDonut(2100,f.x,src.pos.y,f.z,8,60,math.max(hit-Now(),0),false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"caea0367-d024-421c-b1ee-724a3b3d1e46",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "caea0367-d024-421c-b1ee-724a3b3d1e46",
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
						actionLua = "local e=eventArgs\nlocal p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\n-- mask bits: 1 east, 2 west, 4 south, 8 north. A hit from a side travels the opposite way.\nlocal unsafe=mask==0\nfor bit,travel in pairs({[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}) do\n    if math.floor(mask/bit)%2==1 and math.abs(math.atan2(math.sin(e.heading-travel),math.cos(e.heading-travel)))<0.1 then unsafe=true end\nend\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif unsafe and ms>0 then\n    local dr=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\n    if e.aoeID==46724 then\n        dr:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.pi/2,e.heading,0,false,true)\n    else\n        dr:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"41749bd3-9d50-4cde-a9a0-bbac696d6865",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "41749bd3-9d50-4cde-a9a0-bbac696d6865",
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
						actionLua = "local e=eventArgs\nlocal watched={[3]=true,[9]=true,[17]=true,[129]=true,[130]=true,[163]=true,[357]=true,[358]=true,[359]=true,[360]=true,[371]=true}\ndata.cmTethers=data.cmTethers or {}\nif watched[e.newTetherID] then\n    data.cmTethers[e.sourceEntityID]={id=e.newTetherID,target=e.newTargetID,at=Now()}\nelse\n    data.cmTethers[e.sourceEntityID]=nil\nend\n-- Portent tethers (357 N, 358 E, 359 W, 360 S; BossMod TetherID): each player gets two, so keep every side\n-- per holder; the last Malefic Quartering 3 spot needs the one on the player's debuff sides.\nif e.newTetherID>=357 and e.newTetherID<=360 then\n    local p=TensorCore.mGetPlayer()\n    if e.sourceEntityID==p.id then\n        local s=data.cmMQ3\n        if s then\n            s.sides=s.sides or {}\n            s.sides[e.newTetherID]=Now()\n            if s.step4 and CM_MQ3Step4 then CM_MQ3Step4(data,p) end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c66f9714-e3fe-4a3a-912c-fa8dcf4ebd07",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "c66f9714-e3fe-4a3a-912c-fa8dcf4ebd07",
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
						actionLua = "if not CM_Steady or CM_Steady.v~=6 then\n CM_Steady={v=6,d={},n={Circle=4,Rect=6,Cone=6,Arrow=8,Line=8}}\n -- plain per-frame draw (this reaction loops every frame, like the TEA/TOP draws); the key is kept only for readability\n function CM_Steady.draw(dr,key,kind,...)\n  local k=CM_Steady.n[kind]\n  local a={...}\n  a[k+1]=false\n  dr[\"add\"..kind](dr,unpack(a,1,k+1))\n end\n function CM_Steady.sweep() end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p.incombat then\n    -- boss dead or wipe: drop every tether shape and remembered tether at once\n    for k,id in pairs(CM_TetherDraw or {}) do Argus.deleteTimedShape(id) end\n    CM_TetherDraw={}\n    data.cmTethers={}\n    self.used=true\n    return\nend\nlocal red=TensorCore.getStaticDrawer(0x603333FF,3,0,2)\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,3,0,2)\n-- chain break distances from BossMod: Chains of Passion 35, Steelsbreath 30\nlocal reach={[9]=35,[163]=30}\n-- tethers: each shape is drawn once on the players and follows them by itself; removed when the tether ends\nCM_TetherDraw=CM_TetherDraw or {}\nlocal want={}\nlocal function once(k,make) want[k]=true if not CM_TetherDraw[k] then CM_TetherDraw[k]=make() end end\nfor source,t in pairs(data.cmTethers or {}) do\n    local age=Now()-t.at\n    if age<30000 then\n        local a,b=TensorCore.mGetEntity(source),TensorCore.mGetEntity(t.target)\n        if a and b then\n            local left=math.max(math.floor(30000-age),100)\n            local tag=source..\"_\"..b.id..\"_\"..t.id\n            if t.id==371 then\n                once(\"r\"..tag,function() return red:addTimedRectOnEnt(left,a.id,1,4,b.id,0,false,false,true) end)\n            elseif a.id==p.id or b.id==p.id then\n                local dr=(t.id==130 or t.id==3) and green or red\n                once(\"l\"..tag,function() return dr:addTimedRectOnEnt(left,a.id,1,0.4,b.id,0,false,false,true) end)\n                if reach[t.id] then\n                    local other=a.id==p.id and b or a\n                    once(\"c\"..tag,function() return red:addTimedCircleOnEnt(left,other.id,reach[t.id],0,false,true) end)\n                end\n            end\n        end\n    end\nend\nfor k,id in pairs(CM_TetherDraw) do\n    if not want[k] then Argus.deleteTimedShape(id) CM_TetherDraw[k]=nil end\nend\n-- stack and spread debuffs: green = share it, red = keep away\nlocal buffs={[4616]={15,true},[4615]={15},[4726]={6,true},[4968]={15,true}}\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    for _,b in pairs(m.buffs or {}) do\n        local s=buffs[b.id]\n        if s and b.duration<8 then\n            local dr=s[2] and green or red\n            -- drawn once on the player; it follows them by itself until the debuff resolves\n            data.cmBuffDrawn=data.cmBuffDrawn or {}\n            local key=m.id..\"_\"..b.id\n            if (data.cmBuffDrawn[key] or 0)<Now() then\n                local ms=math.max(math.floor(b.duration*1000),100)\n                data.cmBuffDrawn[key]=Now()+ms\n                dr:addTimedCircleOnEnt(ms,m.id,s[1],0,false,true)\n            end\n        end\n    end\nend\n-- lingering puddles\nfor id,z in pairs(data.cmPuddles or {}) do\n    local alive=TensorCore.mGetEntity(id)~=nil\n    if alive then z.seen=true end\n    if Now()>z.ends or (z.seen and not alive) then\n        data.cmPuddles[id]=nil\n    elseif z.sq then\n        CM_Steady.draw(red,\"CMpud_\"..id,\"Rect\",z.x,z.y,z.z-4,8,8,0)\n    else\n        CM_Steady.draw(red,\"CMpud_\"..id,\"Circle\",z.x,z.y,z.z,z.r)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d4b60b50-aa63-dfa9-896f-7071173af7cf",
								true,
							},
							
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nreturn p.incombat==true or next(CM_TetherDraw or {})~=nil",
						name = "Duty in combat or tether draws left",
						uuid = "e728d0b5-cd48-2116-a90f-c0506aaf4fbe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "d4b60b50-aa63-dfa9-896f-7071173af7cf",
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
								"8efe2b3f-e93f-400b-a48e-4ce8561e8ead",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "8efe2b3f-e93f-400b-a48e-4ce8561e8ead",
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
								"20509a45-05cb-45aa-a13c-d7c84eeb7c73",
								true,
							},
							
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
								"20509a45-05cb-45aa-a13c-d7c84eeb7c73",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "20509a45-05cb-45aa-a13c-d7c84eeb7c73",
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
						actionLua = "if not CM_Steady or CM_Steady.v~=6 then\n CM_Steady={v=6,d={},n={Circle=4,Rect=6,Cone=6,Arrow=8,Line=8}}\n -- plain per-frame draw (this reaction loops every frame, like the TEA/TOP draws); the key is kept only for readability\n function CM_Steady.draw(dr,key,kind,...)\n  local k=CM_Steady.n[kind]\n  local a={...}\n  a[k+1]=false\n  dr[\"add\"..kind](dr,unpack(a,1,k+1))\n end\n function CM_Steady.sweep() end\nend\nlocal _k=0\nlocal function K() _k=_k+1 return \"CMUnyielding0_\".._k end\nlocal p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\nif mask==0 then self.used=true return end\nlocal travel={[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}\nlocal green=TensorCore.getStaticDrawer(0x5033FF33,2,0,2)\nlocal red=TensorCore.getStaticDrawer(0x503333FF,2,0,2)\nfor source,t in pairs(data.cmTethers) do\n    if t.id==371 and t.target==p.id then\n        local o=TensorCore.mGetEntity(source)\n        if o then\n            for bit,h in pairs(travel) do\n                local dr=math.floor(mask/bit)%2==1 and red or green\n                CM_Steady.draw(dr,K(),\"Cone\",o.pos.x,o.pos.y,o.pos.z,7,math.pi/2,h)\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7b5d78c7-a435-3adc-a3d2-390cc91a6d92",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "7b5d78c7-a435-3adc-a3d2-390cc91a6d92",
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
						actionLua = "if not CM_Steady or CM_Steady.v~=6 then\n CM_Steady={v=6,d={},n={Circle=4,Rect=6,Cone=6,Arrow=8,Line=8}}\n -- plain per-frame draw (this reaction loops every frame, like the TEA/TOP draws); the key is kept only for readability\n function CM_Steady.draw(dr,key,kind,...)\n  local k=CM_Steady.n[kind]\n  local a={...}\n  a[k+1]=false\n  dr[\"add\"..kind](dr,unpack(a,1,k+1))\n end\n function CM_Steady.sweep() end\nend\nlocal _k=0\nlocal function K() _k=_k+1 return \"CMAlluringOr0_\".._k end\nlocal p=TensorCore.mGetPlayer()\nlocal offsets={[2161]=0,[2162]=math.pi,[2163]=math.pi/2,[2164]=-math.pi/2}\nlocal D=18\nlocal off,remain\nfor _,b in pairs(p.buffs or {}) do\n    if offsets[b.id] then off,remain=offsets[b.id],b.duration end\nend\nif not off then self.used=true return end\nlocal CX,CZ=375,530\nlocal now=Now()\n-- clockwise angle from north around the arena centre\nlocal function ang(x,z) return math.atan2(x-CX,-(z-CZ)) end\nlocal function wrap(a) return a%(2*math.pi) end\n-- your groups' pairs (1317 logs): tank + ranged DPS, healer + melee DPS; DPS swap when both stack markers are in one pair\nlocal folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. \"CriterionMerchantRoles.lua\"\nif not CM_RaidplanRoles then\n    local saved = FileExists(path) and FileLoad(path)\n    CM_RaidplanRoles = {values = type(saved) == \"table\" and saved or {}}\n    function CM_RaidplanRoles.role(member)\n        local job = member.job\n        local key = tostring(member.name) .. \"/\" .. tostring(job)\n        local manual = CM_RaidplanRoles.values[key]\n        if manual == \"T\" or manual == \"H\" or manual == \"M\" or manual == \"R\" then return manual end\n        if job==19 or job==21 or job==32 or job==37 then return \"T\" end\n        if job==24 or job==28 or job==33 or job==40 then return \"H\" end\n        if job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then return \"M\" end\n        return \"R\"\n    end\nend\nlocal role=CM_RaidplanRoles.role\nlocal members,seen={},{}\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if not seen[m.id] then seen[m.id]=true members[#members+1]=m end\nend\nif not seen[p.id] then members[#members+1]=p end\nlocal dps={}\nlocal pair={}\nfor _,m in ipairs(members) do\n    local r=role(m)\n    if r=='T' then pair[m.id]=1 elseif r=='H' then pair[m.id]=2 else dps[#dps+1]=m end\nend\ntable.sort(dps,function(a,b)\n    local ra,rb=role(a),role(b)\n    if ra~=rb then return ra=='R' end\n    return a.id<b.id\nend)\nif dps[1] then pair[dps[1].id]=1 end\nif dps[2] then pair[dps[2].id]=2 end\nlocal stack={}\nfor _,m in ipairs(members) do\n    if TensorCore.hasBuff(m.id,4726) then stack[#stack+1]=pair[m.id] end\nend\nlocal mine=pair[p.id] or 1\nif #stack==2 and stack[1]==stack[2] and #dps==2 and (p.id==dps[1].id or p.id==dps[2].id) then mine=3-mine end\nlocal goal\nif data.cmSunken and now-data.cmSunken.at<12000 then\n    -- second march: the two donut centres away from the first circle sphere; they flank the solid bubble on the other side\n    local b=data.cmSunken\n    local c={}\n    for _,d in ipairs({{363,518},{387,518},{363,542},{387,542}}) do\n        if (d[1]-b.x)^2+(d[2]-b.z)^2>324 then c[#c+1]=d end\n    end\n    if #c==2 then\n        -- stand in the middle looking at the solid bubble: tank + ranged right, healer + melee left\n        local fx,fz=CX-b.x,CZ-b.z\n        local function right(d) return fx*(d[2]-CZ)-fz*(d[1]-CX) end\n        table.sort(c,function(u,v) return right(u)>right(v) end)\n        goal=c[mine]\n    end\nelseif data.cmOrbs and now-data.cmOrbs.at<25000 then\n    -- first march: the two corners without a water orb; she starts at a cardinal and swims clockwise, tank pair takes the first corner she leaves open\n    local start\n    for _,o in ipairs(data.cmOrbs.list) do\n        if (o.x-CX)^2+(o.z-CZ)^2>9 then start=o break end\n    end\n    local free={}\n    for _,d in ipairs({{390,515},{360,515},{360,545},{390,545}}) do\n        local taken=false\n        for _,o in ipairs(data.cmOrbs.list) do\n            if (o.x-d[1])^2+(o.z-d[2])^2<25 then taken=true end\n        end\n        if not taken then free[#free+1]=d end\n    end\n    if start and #free==2 then\n        local as=ang(start.x,start.z)\n        table.sort(free,function(u,v) return wrap(ang(u[1],u[2])-as)<wrap(ang(v[1],v[2])-as) end)\n        goal=free[mine]\n    end\nend\nlocal y=p.pos.y\nlocal ok=TensorCore.getStaticDrawer(0xA033FF33,2,0,2)\nlocal warn=TensorCore.getStaticDrawer(0xA03333FF,2,0,2)\nif goal then\n    local gx,gz=goal[1],goal[2]\n    CM_Steady.draw(ok,\"cmMarchGoal\",\"Circle\",gx,y,gz,1.5)\n    local dx,dz=gx-p.pos.x,gz-p.pos.z\n    local dist=math.sqrt(dx*dx+dz*dz)\n    if dist>0.1 then\n        -- where to stand so an 18 y march ends on the spot\n        CM_Steady.draw(TensorCore.getStaticDrawer(0xA000FFFF,2,0,2),\"cmMarchStart\",\"Circle\",gx-dx/dist*D,y,gz-dz/dist*D,1)\n    end\n    local h=math.atan2(dx,dz)-off\n    CM_Steady.draw(ok,\"cmMarchArrow\",\"Arrow\",p.pos.x,y,p.pos.z,h+off,D-3,0.6,3,1.8)\n    if remain<=3 then\n        if p:IsMoving() then p:Stop() end\n        Player:SetFacing(p.pos.x+math.sin(h)*5,y,p.pos.z+math.cos(h)*5)\n    end\nelse\n    -- spots not known yet: show where the march would take you now\n    local h=p.pos.h+off\n    local ex,ez=p.pos.x+math.sin(h)*D,p.pos.z+math.cos(h)*D\n    local inside=math.abs(ex-CX)<=19 and math.abs(ez-CZ)<=19\n    local dr=inside and ok or warn\n    CM_Steady.draw(dr,\"cmMarchArrow\",\"Arrow\",p.pos.x,y,p.pos.z,h,D-3,0.6,3,1.8)\n    CM_Steady.draw(dr,\"cmMarchEnd\",\"Circle\",ex,y,ez,1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"87fb8b8b-bdfc-3acd-ad8f-0fca079a34b0",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "87fb8b8b-bdfc-3acd-ad8f-0fca079a34b0",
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
						dequeueIfLuaFalse = true,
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
						dequeueIfLuaFalse = true,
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
								"044327e7-1c04-454c-95e6-72303609bd1a",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "044327e7-1c04-454c-95e6-72303609bd1a",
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
								"d3c8396a-cb24-4886-bf45-22cd9574e0d0",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "d3c8396a-cb24-4886-bf45-22cd9574e0d0",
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
								"9f7f83f1-f788-4071-bdef-f591cb84404c",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "9f7f83f1-f788-4071-bdef-f591cb84404c",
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
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true return end\nlocal dr=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\nlocal h=e.heading\nif e.aoeID>=45839 and e.aoeID<=45841 then\n    dr:addTimedRect(ms,e.x,e.y,e.z,40,8,h,0,false,true)\nelse\n    -- carpet ride hits the right (type 16) or left (type 17) half of the room along its path\n    local sign=e.aoeCastType==17 and 1 or -1\n    local side=h+sign*math.pi/2\n    local bx=e.x+math.sin(side)*20-math.sin(h)*30\n    local bz=e.z+math.cos(side)*20-math.cos(h)*30\n    dr:addTimedRect(ms,bx,e.y,bz,60,40,h,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"801890f2-55d4-4cb6-a20e-4bd5d0aaa4b8",
								true,
							},
							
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
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "801890f2-55d4-4cb6-a20e-4bd5d0aaa4b8",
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
						actionLua = "local ms=math.floor(eventArgs.channelTimeMax*1000)+300\ndata.cmKindleEnd=Now()+ms\nlocal dr=TensorCore.getStaticDrawer(0x603333FF,2,0,2)\nfor _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    dr:addTimedCircleOnEnt(ms,m.id,6,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"4b268bd4-76d4-58c5-a9f8-68e3a2292027",
								true,
							},
							
							{
								"a76807b5-ae44-170f-b0aa-26cb7fe325ec",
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
						category = "Self",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.spellID==45536",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "4b268bd4-76d4-58c5-a9f8-68e3a2292027",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 45536,
						name = "Mechanic ID",
						uuid = "a76807b5-ae44-170f-b0aa-26cb7fe325ec",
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
	
	{
		data = 
		{
			displayPath = "",
			name = "Raidplan helpers",
			uuid = "090669f6-264a-9f7b-ac37-df08df6d6669",
		},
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
						actionLua = "local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. \"CriterionMerchantRoles.lua\"\nif not CM_RaidplanRoles then\n    local saved = FileExists(path) and FileLoad(path)\n    CM_RaidplanRoles = {values = type(saved) == \"table\" and saved or {}}\n    function CM_RaidplanRoles.role(member)\n        local job = member.job\n        local key = tostring(member.name) .. \"/\" .. tostring(job)\n        local manual = CM_RaidplanRoles.values[key]\n        if manual == \"T\" or manual == \"H\" or manual == \"M\" or manual == \"R\" then return manual end\n        if job==19 or job==21 or job==32 or job==37 then return \"T\" end\n        if job==24 or job==28 or job==33 or job==40 then return \"H\" end\n        if job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then return \"M\" end\n        return \"R\"\n    end\nend\nlocal p=TensorCore.mGetPlayer()\nlocal visible=GUI:Begin(\"Merchant raidplan roles\",true,GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n local choices={\"Auto\",\"T\",\"H\",\"M\",\"R\"}\n local seen={}\n local function row(e)\n  if seen[e.id] then return end\n  seen[e.id]=true\n  local key=tostring(e.name)..\"/\"..tostring(e.job)\n  local selected=1\n  for i=2,5 do if choices[i]==CM_RaidplanRoles.values[key] then selected=i end end\n  local index,changed=GUI:Combo(e.name..\" (\"..CM_RaidplanRoles.role(e)..\")##cm\"..e.id,selected,choices)\n  if changed then\n   CM_RaidplanRoles.values[key]=index>1 and choices[index] or nil\n   if not FolderExists(folder) then FolderCreate(folder) end\n   FileSave(path,CM_RaidplanRoles.values)\n  end\n end\n row(p)\n for _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do row(m) end\nend\nGUI:End()\nself.used=true",
						conditions = 
						{
							
							{
								"179327cc-7e97-b05c-87d4-066a34dff6b9",
								true,
							},
							
							{
								"f6cfc74c-7a95-b1d8-a72a-cf24abfb6cb4",
								true,
							},
						},
						name = "Party roles",
						uuid = "b909a871-e751-74c9-959e-b0f5b0149b6f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and (not p.incombat)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "f6cfc74c-7a95-b1d8-a72a-cf24abfb6cb4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "179327cc-7e97-b05c-87d4-066a34dff6b9",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 13,
			name = "CM raidplan - Party roles",
			timeout = 1,
			uuid = "355136c2-04d4-d4fb-a6b9-f7f8b0c07c99",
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
						actionLua = "local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. \"CriterionMerchantRoles.lua\"\nif not CM_RaidplanRoles then\n    local saved = FileExists(path) and FileLoad(path)\n    CM_RaidplanRoles = {values = type(saved) == \"table\" and saved or {}}\n    function CM_RaidplanRoles.role(member)\n        local job = member.job\n        local key = tostring(member.name) .. \"/\" .. tostring(job)\n        local manual = CM_RaidplanRoles.values[key]\n        if manual == \"T\" or manual == \"H\" or manual == \"M\" or manual == \"R\" then return manual end\n        if job==19 or job==21 or job==32 or job==37 then return \"T\" end\n        if job==24 or job==28 or job==33 or job==40 then return \"H\" end\n        if job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then return \"M\" end\n        return \"R\"\n    end\nend\nlocal p=TensorCore.mGetPlayer()\nlocal r=CM_RaidplanRoles.role(p)\nlocal id=eventArgs.spellID\nlocal x,z,label\nlocal dur,radius=5000,1\nif id==45771 then\n if data.cmRaidplanSpearAt and Now()-data.cmRaidplanSpearAt>=0 and Now()-data.cmRaidplanSpearAt<30000 then self.used=true; return end\n data.cmFirstFamiliarAt=Now()\n local west=r==\"T\" or r==\"H\"\n local north=r==\"T\" or r==\"R\"\n x,z=375+(west and -10 or 10),530+(north and -10 or 10)\n label=\"Start \"..(north and \"N\" or \"S\")..(west and \"W\" or \"E\")\nelseif id==45862 then\n local guidance={H=\"First in\",T=\"Second in\",M=\"Third in\",R=\"Fourth in\"}\n TensorCore.addAlertText(4000,\"Exa corner: \"..guidance[r],1,2,true,75)\n self.used=true\n return\nelseif id>=45434 and id<=45437 then\n data.cmRaidplanFlight={count=0,spread=id<=45435,ends=Now()+27000}\n TensorCore.addAlertText(3200,id<=45435 and \"After donut: spread\" or \"After donut: stack on boss\",1,2,true,75)\n self.used=true\n return\nelseif id==45852 then\n data.cmRaidplanSpearAt=Now()\n -- fixed wall tiles: tank left of A, ranged north of B, melee south of D, healer left of C; spears land about 9.3 s after the cast starts\n local offsets={T={-8,-16},R={16,-8},M={-16,8},H={-8,16}}\n x,z=375+offsets[r][1],530+offsets[r][2]\n label=r==\"H\" and \"Drop clockwise; dodge counterclockwise\" or \"Drop counterclockwise; dodge clockwise\"\n dur,radius=9500,2\n data.cmSafeArrows=data.cmSafeArrows or {}\n table.insert(data.cmSafeArrows,{x=x,z=z,from=Now(),to=Now()+dur})\nelse return end\nlocal pos={x=x,y=p.pos.y,z=z}\nlocal drawer=TensorCore.getStaticDrawer(0x8833FF33,2,0,2)\ndrawer:addTimedCircle(dur,x,pos.y,z,radius,0,false,true)\nAnyoneCore.addTimedWorldText(dur,label,pos,0xFFFFFFFF,true,1.1)\nself.used=true",
						conditions = 
						{
							
							{
								"95e87270-b2a0-40b7-b25c-3b077d1d2f14",
								true,
							},
							
							{
								"a0260526-74bd-24e8-a517-f38742cfc4e0",
								true,
							},
						},
						name = "Quadrant and spear drop",
						uuid = "8b1b9eba-a156-d91b-af04-b5643602a1bd",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nlocal id=eventArgs.spellID\nreturn (eventArgs.entityContentID==14291 and (id==45771 or id==45852 or id==45862)) or (eventArgs.entityContentID==14274 and id>=45434 and id<=45437)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "a0260526-74bd-24e8-a517-f38742cfc4e0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "95e87270-b2a0-40b7-b25c-3b077d1d2f14",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 3,
			name = "CM raidplan - Quadrant and spear drop",
			timeout = 1,
			uuid = "8715de71-4cf2-e4c1-8f23-daee6d95a9e6",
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
						actionLua = "local e=eventArgs\nlocal now=Now()\nlocal id=e.spellID\nif id>=47566 and id<=47569 then\n local s=data.cmHeavenMarkers\n if not s or now-s.at>1800 then s={at=now,marks={}};data.cmHeavenMarkers=s end\n s.cast=id\n s.ends=now+(e.channelTimeMax or 0)*1000+700\nelseif id==47041 then\n data.cmDoubling={ends=now+32000,clones={},waves={}}\nelse\n local s=data.cmDoubling\n if not s or now>=s.ends then return end\n local caster=TensorCore.mGetEntity(e.entityID)\n if not caster or not caster.pos then return end\n local p=caster.pos\n if id==45532 then\n  local w=s.waves[#s.waves]\n  if not w or now-w.start>1500 then w={start=now,ends=now+e.channelTimeMax*1000+400,towers={}};s.waves[#s.waves+1]=w end\n  w.towers[e.entityID]={x=p.x,y=p.y,z=p.z}\n else\n  -- tether cleave side (BossMod FableflightTether): -90 only for Fableflight Right Slow (45451), +90 for every other cast\n  s.clones[e.entityID]={x=p.x,z=p.z,fast=id<=45450,right=id==45451}\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d8c29409-5b94-4c0b-bce5-00451ab2c1bb",
								true,
							},
							
							{
								"00746e6c-d310-5542-a570-31287465d9ee",
								true,
							},
						},
						name = "Heaven assignments and tower capture",
						uuid = "78f6cb34-7ef5-ae76-9e87-f043d3e1f620",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and ((eventArgs.entityContentID==14323 and eventArgs.spellID>=47566 and eventArgs.spellID<=47569) or eventArgs.spellID==47041 or (data.cmDoubling~=nil and ((eventArgs.spellID>=45449 and eventArgs.spellID<=45452) or eventArgs.spellID==45532)))",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "00746e6c-d310-5542-a570-31287465d9ee",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "d8c29409-5b94-4c0b-bce5-00451ab2c1bb",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 3,
			name = "CM raidplan - Heaven assignments and tower capture",
			timeout = 1,
			uuid = "5109d2af-49ca-d319-89bb-28adf317955c",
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
						actionLua = "local now=Now()\nlocal s=data.cmHeavenMarkers\nif not s or now-s.at>1800 then s={at=now,marks={}};data.cmHeavenMarkers=s end\ns.marks[eventArgs.entityID]=eventArgs.markerID\nself.used=true",
						conditions = 
						{
							
							{
								"94da5503-f80e-c1a0-8341-11279501ee70",
								true,
							},
							
							{
								"2f6e5538-6208-a3e0-9502-eac43916bac3",
								true,
							},
						},
						name = "Heaven markers",
						uuid = "a2495f19-9aa6-3e56-9e61-e875f2d214ad",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and (eventArgs.markerID==332 or eventArgs.markerID==333 or eventArgs.markerID==652)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "94da5503-f80e-c1a0-8341-11279501ee70",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						markerIDList = 
						{
							332,
							333,
							652,
						},
						name = "Mechanic ID",
						uuid = "2f6e5538-6208-a3e0-9502-eac43916bac3",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 4,
			name = "CM raidplan - Heaven markers",
			timeout = 1,
			uuid = "94447362-8bbd-8d71-88e7-60dc757f624e",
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
						actionLua = "local s=data.cmDoubling\nif not s or Now()>=s.ends then return end\nlocal c=s.clones[eventArgs.sourceEntityID]\nif c then c.target=eventArgs.newTargetID end\nself.used=true",
						conditions = 
						{
							
							{
								"608a7ca5-c5b6-429a-8594-964c8d6a9080",
								true,
							},
							
							{
								"fc152d31-88b6-23e5-8a75-bce0f0dfe720",
								true,
							},
						},
						name = "Doubling tether owners",
						uuid = "61a26f1b-43d4-de97-a7c2-5fa5c673897c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and (data.cmDoubling~=nil and eventArgs.newTetherID==17)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "fc152d31-88b6-23e5-8a75-bce0f0dfe720",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "608a7ca5-c5b6-429a-8594-964c8d6a9080",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 15,
			name = "CM raidplan - Doubling tether owners",
			timeout = 1,
			uuid = "2e6df34c-ceaf-1fea-9cb7-38cade46705e",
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
						actionLua = "if not CM_Steady or CM_Steady.v~=6 then\n CM_Steady={v=6,d={},n={Circle=4,Rect=6,Cone=6,Arrow=8,Line=8}}\n -- plain per-frame draw (this reaction loops every frame, like the TEA/TOP draws); the key is kept only for readability\n function CM_Steady.draw(dr,key,kind,...)\n  local k=CM_Steady.n[kind]\n  local a={...}\n  a[k+1]=false\n  dr[\"add\"..kind](dr,unpack(a,1,k+1))\n end\n function CM_Steady.sweep() end\nend\nlocal _k=0\nlocal function K() _k=_k+1 return \"CMraidplanPe0_\".._k end\nlocal now=Now()\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then return end\nlocal function show(pos,label,state,key)\n local flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n local d=TensorCore.getStaticDrawer(0x8833FF33,2,0,2)\n CM_Steady.draw(d,\"cmDestRing\",\"Circle\",pos.x,pos.y,pos.z,1,false,flags)\n local len=TensorCore.getDistance2d(p.pos,pos)\n if len>1 then\n  local tip=math.min(1.5,len*.35)\n  CM_Steady.draw(d,\"cmDestArrow\",\"Arrow\",p.pos.x,pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,pos),len-tip,.55,tip,1.1,false,flags)\n end\n if state.lastLabel~=key then\n  TensorCore.addAlertText(2300,label,1,2,true,75)\n  state.lastLabel=key\n end\nend\nlocal h=data.cmHeavenMarkers\nif h and h.ends and now<h.ends then\n local m=h.marks[p.id]\n local count=0\n for _ in pairs(h.marks) do count=count+1 end\n if not m and count~=3 then return end\n local near=h.cast==47566 or h.cast==47568\n local one=h.cast==47566 or h.cast==47567\n -- fixed spots on the arena's north-south middle line, so any waymark layout works\n local spots={north={x=170,y=-16,z=-822},south={x=170,y=-16,z=-808},center={x=170,y=-16,z=-815}}\n local key,label\n if m==652 or (not m and not one) then key,label=\"north\",\"North middle - boss target\"\n elseif (m==332 and near) or (m==333 and not near) then key,label=\"south\",\"South middle - chariot\"\n else key,label=\"center\",\"Center\" end\n show(spots[key],label,h,key)\n return\nend\nlocal s=data.cmDoubling\nif not s or now>=s.ends then return end\nlocal waveIndex,w\nfor i,wave in ipairs(s.waves) do\n if now<wave.ends then waveIndex,w=i,wave;break end\nend\nif not w then return end\nif not w.locked then\n local danger=TensorCore.getStaticDrawer(0x443333FF,1,0,2)\n for _,clone in pairs(s.clones) do\n  if clone.target and clone.fast==(waveIndex==1) then\n   local target=TensorCore.mGetEntity(clone.target)\n   if target and target.pos then\n    local origin={x=clone.x,y=-54,z=clone.z}\n    local heading=TensorCore.getHeadingToTarget(origin,target.pos)\n    CM_Steady.draw(danger,K(),\"Cone\",origin.x,origin.y,origin.z,50,math.pi,heading+(clone.right and -math.pi/2 or math.pi/2),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n   end\n  end\n end\nend\nif not w.assignments then\n local towers={}\n for _,tower in pairs(w.towers) do towers[#towers+1]=tower end\n if #towers~=4 then return end\n local clones={}\n for _,c in pairs(s.clones) do\n  if not c.target then return end\n  clones[#clones+1]=c\n end\n if #clones~=4 then return end\n table.sort(clones,function(a,b)return a.target<b.target end)\n table.sort(towers,function(a,b)return a.x<b.x or (a.x==b.x and a.z<b.z) end)\n local best,bestScore=nil,-math.huge\n local function score(c,t)\n  local rx,rz=c.x+760,c.z+805\n  local dx,dz=t.x-c.x,t.z-c.z\n  local len=math.sqrt(dx*dx+dz*dz)\n  if len<.01 then return -10000 end\n  local sign=c.right and 1 or -1\n  if c.fast==(waveIndex==1) then\n   -- Keep the active cleave facing out and the tether on its clone's side.\n   return 100*sign*(-dz*rx+dx*rz)/len - len\n  end\n  -- Inactive players fill the remaining tower on their cleave's E/W side.\n  local side=math.abs(rx)>math.abs(rz) and rx or sign*rz\n  return ((t.x+760)*side>0 and 100 or 0)-len*.01\n end\n for a=1,4 do for b=1,4 do if b~=a then\n  for c=1,4 do if c~=a and c~=b then\n   local d=10-a-b-c\n   local order={a,b,c,d}\n   local total=0\n   for i,cl in ipairs(clones) do total=total+score(cl,towers[order[i]]) end\n   if total>bestScore then bestScore=total;best=order end\n  end end\n end end end\n w.assignments={}\n for i,c in ipairs(clones) do w.assignments[c.target]={pos=towers[best[i]],bait=c.fast==(waveIndex==1)} end\nend\nlocal mine=w.assignments[p.id]\nif mine then show(mine.pos,mine.bait and \"Tower - aim cleave out\" or \"Fill tower on your side\",s,waveIndex) end\nself.used=true",
						conditions = 
						{
							
							{
								"4c66fde0-7d14-2ce4-845f-581cb5935050",
								true,
							},
							
							{
								"3c657c1d-47c1-8377-8109-da4ab2112e09",
								true,
							},
						},
						name = "Show assigned destination",
						uuid = "c8bd0195-3fa8-d3ab-a4ac-1133e42abd57",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nlocal h,d=data.cmHeavenMarkers,data.cmDoubling\nreturn not not ((h and h.ends and Now()<h.ends) or (d and Now()<d.ends))",
						dequeueIfLuaFalse = true,
						name = "Active assignment on 1317",
						uuid = "3c657c1d-47c1-8377-8109-da4ab2112e09",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "4c66fde0-7d14-2ce4-845f-581cb5935050",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 12,
			name = "CM raidplan - Personal Heaven and Doubling destinations",
			timeout = 1,
			uuid = "7717d70d-3571-48f3-988b-e68d4b8f1fc6",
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
						actionLua = "local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. \"CriterionMerchantRoles.lua\"\nif not CM_RaidplanRoles then\n    local saved = FileExists(path) and FileLoad(path)\n    CM_RaidplanRoles = {values = type(saved) == \"table\" and saved or {}}\n    function CM_RaidplanRoles.role(member)\n        local job = member.job\n        local key = tostring(member.name) .. \"/\" .. tostring(job)\n        local manual = CM_RaidplanRoles.values[key]\n        if manual == \"T\" or manual == \"H\" or manual == \"M\" or manual == \"R\" then return manual end\n        if job==19 or job==21 or job==32 or job==37 then return \"T\" end\n        if job==24 or job==28 or job==33 or job==40 then return \"H\" end\n        if job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then return \"M\" end\n        return \"R\"\n    end\nend\nlocal s=data.cmRaidplanFlight\nif not s or Now()>=s.ends then data.cmRaidplanFlight=nil;return end\ns.count=s.count+1\nif s.count<3 then self.used=true;return end\ndata.cmRaidplanFlight=nil\nlocal r=CM_RaidplanRoles.role(TensorCore.mGetPlayer())\nlocal calls={T=\"Left, close\",H=\"Left, out after donut\",M=\"Right, close\",R=\"Right, out after donut\"}\nTensorCore.addAlertText(3200,s.spread and (\"Face boss: \"..calls[r]) or \"Stack on boss\",1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"82ca0b8f-d7b6-4bdb-b936-a1a12122c34a",
								true,
							},
							
							{
								"acc8e060-3b7f-5631-84e1-e0885944dfb6",
								true,
							},
						},
						name = "Call stack or role spread",
						uuid = "75a909b4-4a9c-6a3f-9704-f443f6899006",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and data.cmRaidplanFlight~=nil and (eventArgs.spellID==45442 or eventArgs.spellID==45443)",
						dequeueIfLuaFalse = true,
						name = "Third carpet sequence",
						uuid = "acc8e060-3b7f-5631-84e1-e0885944dfb6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "82ca0b8f-d7b6-4bdb-b936-a1a12122c34a",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 2,
			name = "CM raidplan - Fireflight final carpet",
			timeout = 1,
			uuid = "e7a870f0-c99c-a375-aca3-94ceb1d6ad91",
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
						actionLua = "local ms=math.floor(eventArgs.channelTimeMax*1000)\nif ms<=0 then self.used=true;return end\nlocal d=TensorCore.getStaticDrawer(0x653333FF,2,0,2)\nfor i=0,3 do\n local h=i*math.pi/2\n local x=170-10*math.cos(h)+10*math.sin(h)\n local z=-815+10*math.cos(h)+10*math.sin(h)\n d:addTimedRect(ms,x,-16,z,10,20,h,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"406d3f54-f5e1-45c5-8954-dd154031c5d8",
								true,
							},
							
							{
								"fabd11ab-041c-22ab-83dd-71f5ad0c7fdc",
								true,
							},
						},
						name = "Steelsbreath lava",
						uuid = "3ef92274-d686-5c6a-a25e-5596c1134cba",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317 and eventArgs.entityContentID==14323 and eventArgs.spellID==46720)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "fabd11ab-041c-22ab-83dd-71f5ad0c7fdc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "406d3f54-f5e1-45c5-8954-dd154031c5d8",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 3,
			name = "CM raidplan - Steelsbreath lava",
			timeout = 1,
			uuid = "7b7f4407-3d73-1e7e-9935-9e21388c1ae1",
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
						actionLua = "local ms=math.floor(eventArgs.channelTimeMax*1000)\nif ms<=0 then self.used=true;return end\nlocal rocks=TensorCore.getEntityGroupList(\"ContentID\",{contentid=14324})\nlocal d=TensorCore.getStaticDrawer(0x403333FF,1,0,2)\nlocal found=false\nfor _,rock in pairs(rocks or {}) do\n local p=rock.pos\n if p and math.abs(p.x-170)<=20 and math.abs(p.z+815)<=20 and rock.alive then\n  found=true\n  for i=0,3 do\n   local h=i*math.pi/4\n   d:addTimedRect(ms,p.x-40*math.sin(h),p.y,p.z-40*math.cos(h),80,11.6,h,0,false,true)\n  end\n end\nend\nif found then TensorCore.addAlertText(ms,\"Bait crosses away from rocks\",1,2,true,75) end\nself.used=true",
						conditions = 
						{
							
							{
								"cd07b156-244e-49a3-997d-44d676556a64",
								true,
							},
							
							{
								"5935e68e-2844-7dcd-84a1-92d353cb021c",
								true,
							},
						},
						name = "Echoing Eight rock clearance",
						uuid = "2b16b739-9a04-5399-90d6-81432f6b0b7c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317 and eventArgs.entityContentID==14323 and eventArgs.spellID==46707)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "5935e68e-2844-7dcd-84a1-92d353cb021c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "cd07b156-244e-49a3-997d-44d676556a64",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 3,
			name = "CM raidplan - Echoing Eight rock clearance",
			timeout = 1,
			uuid = "77a47ac4-16d7-555e-928c-f609fd67e6fb",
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
						actionLua = "local e=eventArgs\nif e.spellID==45504 then\n local carpet=TensorCore.mGetEntity(e.entityID)\n if carpet and carpet.pos then\n  for _,ice in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=14278}) or {}) do\n   if ice.pos and (ice.pos.x-carpet.pos.x)^2+(ice.pos.z-carpet.pos.z)^2<=1 then\n    data.cmIceCarpet={id=e.entityID,count=0,at=Now()}\n   end\n  end\n end\nelse\n local s=data.cmIceCarpet\n if s and s.id==e.entityID and Now()-s.at<16000 then\n  s.count=s.count+1\n  if s.count==3 then\n   data.cmIceCarpet=nil\n   local p=TensorCore.mGetPlayer()\n   if p and e.castPosX and e.castPosZ then\n    local green=TensorCore.hasBuff(p.id,4617)\n    local d=TensorCore.getStaticDrawer(green and 0x6033FF33 or 0x803333FF,2,0,2)\n    d:addTimedCross(7000,e.castPosX,-54,e.castPosZ,40,10,0,0,false,true)\n   end\n  end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"221db622-b045-4b96-9ecc-a683751ef4cf",
								true,
							},
							
							{
								"9f03c4e9-1411-3347-b055-f5fd32b2df9e",
								true,
							},
						},
						name = "Chilling Gleam carpet prediction",
						uuid = "a84314d8-7401-004a-b281-118f206b4603",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317 and eventArgs.entityContentID==14276 and (eventArgs.spellID==45504 or eventArgs.spellID==47153 and data.cmIceCarpet and data.cmIceCarpet.id==eventArgs.entityID))",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "9f03c4e9-1411-3347-b055-f5fd32b2df9e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "221db622-b045-4b96-9ecc-a683751ef4cf",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 2,
			name = "CM raidplan - Chilling Gleam carpet prediction",
			timeout = 1,
			uuid = "b5cf3f83-1c64-62bd-a106-8c0bcacbd666",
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
						actionLua = "local s=data.cmDoubling\nif s then\n local now=Now()\n for _,w in ipairs(s.waves) do\n  if now<w.ends then w.locked=true;break end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"723e8107-784c-4156-ad5d-0a350b527e11",
								true,
							},
							
							{
								"dc84c87a-0aa7-98ad-a5b0-a4a4c4f055a5",
								true,
							},
						},
						name = "Lock Fableflight baits",
						uuid = "51013c7e-cd73-1cc2-814b-c3267e63ff63",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317 and (eventArgs.spellID==46573 or eventArgs.spellID==46574) and data.cmDoubling and Now()<data.cmDoubling.ends)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "dc84c87a-0aa7-98ad-a5b0-a4a4c4f055a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "723e8107-784c-4156-ad5d-0a350b527e11",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 3,
			name = "CM raidplan - Lock Fableflight baits",
			timeout = 1,
			uuid = "4fee23a7-fd9d-8d40-8d77-827d8edc0610",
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
						actionLua = "local now=Now()\nlocal s=data.cmSpearTiles\nif not s or now>=s.ends then s={ends=now+6000,targets={}};data.cmSpearTiles=s end\ns.targets[eventArgs.entityID]=true\nself.used=true",
						conditions = 
						{
							
							{
								"886ac901-3cd2-48bc-8826-bc91e0559351",
								true,
							},
							
							{
								"a5b2718a-aa97-095c-856a-43ffe315d7aa",
								true,
							},
						},
						name = "Aqua Spear marked players",
						uuid = "cafad18f-28e8-b7a1-ae08-14754a32a0d8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317 and eventArgs.markerID==185 and data.cmRaidplanSpearAt and Now()-data.cmRaidplanSpearAt>=0 and Now()-data.cmRaidplanSpearAt<12000)",
						dequeueIfLuaFalse = true,
						name = "Merchant and mechanic",
						uuid = "a5b2718a-aa97-095c-856a-43ffe315d7aa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "886ac901-3cd2-48bc-8826-bc91e0559351",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 4,
			name = "CM raidplan - Aqua Spear marked players",
			timeout = 1,
			uuid = "761d38d9-a2ff-154f-a9af-c2779f70c79d",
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
						actionLua = "if not CM_Steady or CM_Steady.v~=6 then\n CM_Steady={v=6,d={},n={Circle=4,Rect=6,Cone=6,Arrow=8,Line=8}}\n -- plain per-frame draw (this reaction loops every frame, like the TEA/TOP draws); the key is kept only for readability\n function CM_Steady.draw(dr,key,kind,...)\n  local k=CM_Steady.n[kind]\n  local a={...}\n  a[k+1]=false\n  dr[\"add\"..kind](dr,unpack(a,1,k+1))\n end\n function CM_Steady.sweep() end\nend\nlocal _k=0\nlocal function K() _k=_k+1 return \"CMraidplanAq0_\".._k end\nlocal s=data.cmSpearTiles\nif not s or Now()>=s.ends then return end\nlocal d=TensorCore.getStaticDrawer(0x503333FF,1,0,2)\nfor id in pairs(s.targets) do\n local e=TensorCore.mGetEntity(id)\n if e and e.pos then\n  local x=375+8*math.floor((e.pos.x-375)/8+.5)\n  local z=530+8*math.floor((e.pos.z-530)/8+.5)\n  CM_Steady.draw(d,K(),\"Rect\",x,-29.5,z-4,8,8,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"632e3947-ab92-4919-9e3b-b609486b10ce",
								true,
							},
							
							{
								"04efe0b0-cb7f-4888-85ee-9d49f195732a",
								true,
							},
						},
						name = "Aqua Spear moving tiles",
						uuid = "84dad4ae-a955-05f5-8f53-aff547708d79",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317 and data.cmSpearTiles and Now()<data.cmSpearTiles.ends)",
						dequeueIfLuaFalse = true,
						name = "Active assignment on 1317",
						uuid = "04efe0b0-cb7f-4888-85ee-9d49f195732a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "632e3947-ab92-4919-9e3b-b609486b10ce",
						version = 3,
					},
				},
			},
			displayPath = "Raidplan helpers",
			eventType = 12,
			name = "CM raidplan - Aqua Spear moving tiles",
			timeout = 1,
			uuid = "65d3864f-4888-3ff7-800e-e1db087648d2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Darya",
			uuid = "93eee92c-76c6-b1e4-904b-39b12941c3a5",
		},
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return end\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not b then return end\nlocal names={[45870]=\"Piercing Plunge\",[45872]=\"Piercing Plunge\",[45873]=\"Piercing Plunge\",[45863]=\"Ceaseless Current\",[45864]=\"Ceaseless Current\",[45866]=\"Surging Current\",[45861]=\"Alluring Order\",[45773]=\"Echoed Serenade\",[45839]=\"Watersong\",[45840]=\"Watersong\",[45841]=\"Watersong\",[45842]=\"Watersong\",[45843]=\"Watersong\",[45853]=\"Aqua Spear\",[45848]=\"Hydrobullet\",[45847]=\"Hydrobullet\",[45811]=\"Hydrobullet\",[45815]=\"Hydrobullet\",[45816]=\"Hydrobullet\",[45821]=\"Sea Shackles\",[45856]=\"Sea Shackles\",[46632]=\"Steelsbreath Release\",[46638]=\"Steelsbreath Release\",[46681]=\"Steelsbreath Release\",[46686]=\"Steelsbreath Release\",[46720]=\"Steelsbreath Release\",[46716]=\"Maw of the Wolf\",[46708]=\"Echoing Eight\",[46614]=\"Lash of Light\",[46655]=\"Lash of Light\",[46701]=\"Lash of Light\",[46749]=\"Will of the Underworld\",[46722]=\"Will of the Underworld\",[47763]=\"Will of the Underworld\",[48653]=\"Unyielding Will\",[46704]=\"Echoing Orbit\",[46706]=\"Echoing Orbit\",[46705]=\"Echoing Hush\",[46713]=\"Waiting Wounds\",[46714]=\"Waiting Wounds\",[46727]=\"Plummet\",[46728]=\"Plummet\",[46729]=\"Plummet\",[46730]=\"Plummet\",[46735]=\"Mortal Fate\",[45515]=\"Heat Burst\",[45516]=\"Heat Burst\",[45517]=\"Heat Burst\",[45446]=\"Sun Circlet\",[45447]=\"Sun Circlet\",[45448]=\"Sun Circlet\",[45520]=\"Pari's Curse\",[45551]=\"Pari's Curse\",[45480]=\"Spurning Flames\",[45481]=\"Spurning Flames\",[45482]=\"Spurning Flames\",[45492]=\"Spurning Flames\",[45489]=\"Scouring Scorn\",[45490]=\"Scouring Scorn\",[45491]=\"Scouring Scorn\",[45493]=\"Scouring Scorn\",[45494]=\"Scouring Scorn\",[45043]=\"Burning Gleam\",[45498]=\"Burning Gleam\",[45499]=\"Burning Gleam\",[45500]=\"Burning Gleam\",[45547]=\"Burning Gleam\",[45548]=\"Burning Gleam\",[46809]=\"Burning Gleam\",[47397]=\"Burning Gleam\"}\nfor id,label in pairs(names) do\n if b[id]==nil then b[id]={label=label,source=\"Criterion-merchant\"} end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"458edcc8-eb04-8749-9758-de1a48532440",
								true,
							},
						},
						name = "Blacklist Darya casts we draw",
						uuid = "54e79771-b630-8e8b-8f18-af38595e94e5",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not b then return false end\nfor _,id in ipairs({45870,45872,45873,45863,45864,45866,45861,45773,45839,45840,45841,45842,45843,45853,45848,45847,45811,45815,45816,45821,45856,46632,46638,46681,46686,46720,46716,46708,46614,46655,46701,46749,46722,47763,48653,46704,46705,46706,46713,46714,46727,46728,46729,46730,46735,45515,45516,45517,45446,45447,45448,45520,45551,45480,45481,45482,45492,45489,45490,45491,45493,45494,45043,45498,45499,45500,45547,45548,46809,47397}) do\n if b[id]==nil then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Darya blacklist missing",
						uuid = "458edcc8-eb04-8749-9758-de1a48532440",
						version = 3,
					},
				},
			},
			displayPath = "Darya",
			name = "CM Darya - Moogle blacklist",
			timeout = 1,
			uuid = "ea9fb949-8b38-fcae-8b1e-7fa9d4e1c0ad",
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
						actionLua = "local list=data.cmSafeArrows\nlocal t=Now()\nlocal live=false\n-- the spot that is active now (the one ending first if two overlap)\nlocal cur\nfor _,a in ipairs(list) do\n if t<a.to then\n  live=true\n  if t>=a.from and (not cur or a.to<cur.to) then cur=a end\n end\nend\n-- draw a circle and arrow once; they stay while the spot stays the same (even across waves) and are only removed when the spot changes or the mechanic ends\nlocal s=data.cmSafeDraw or {}\ndata.cmSafeDraw=s\nlocal key=cur and (math.floor(cur.x*10)..\",\"..math.floor(cur.z*10)..\",\"..tostring(cur.circle)) or nil\nif key~=s.key then\n if s.arrow then Argus.deleteTimedShape(s.arrow) end\n if s.ring then Argus.deleteTimedShape(s.ring) end\n s.arrow,s.ring,s.key=nil,nil,key\n local p=TensorCore.mGetPlayer()\n if cur and p then\n  local dr=TensorCore.getStaticDrawer(0xCC33FF33,2,0,2)\n  local dx,dz=cur.x-p.pos.x,cur.z-p.pos.z\n  local d=(dx*dx+dz*dz)^0.5\n  -- long safety timeout; the deletes above end it\n  local ms=15000\n  if d>1.5 then\n   s.arrow=dr:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,math.atan2(dx,dz),d-1.2,0.3,0.8,1,0,false)\n  end\n  if cur.circle then\n   s.ring=dr:addTimedCircle(ms,cur.x,p.pos.y,cur.z,0.8,0,false,true)\n  end\n end\nend\nif not live then data.cmSafeArrows=nil end\nself.used=true",
						conditions = 
						{
							
							{
								"457b0e57-d19b-1f72-9c6b-423676050c7c",
								true,
							},
							
							{
								"9f9049db-4ff3-edbf-b043-3c3550c46760",
								true,
							},
						},
						name = "Arrow to green spot",
						uuid = "72c1246d-aeda-e9c1-aaff-095915fe4381",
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
						conditionLua = "if data.cmSafeArrows==nil then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						name = "Duty and safe spot pending",
						uuid = "9f9049db-4ff3-edbf-b043-3c3550c46760",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "457b0e57-d19b-1f72-9c6b-423676050c7c",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "CM Watersong safe-spot arrow",
			uuid = "13750fe6-d386-43de-828d-17a4b17e432e",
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
						actionLua = "self.used=true\nlocal orbs=data.cmHydroOrbs\nif not orbs then return end\nlocal now=Now()\nfor _,orb in ipairs(orbs) do\n    local remaining=orb.burst-now\n    if remaining>0 then\n        local drawer=remaining<=3000 and TensorCore.getStaticDrawer(0x803333FF,2,0,2) or TensorCore.getStaticDrawer(0x403333FF,1.5,0,2)\n        drawer:addCircle(orb.x,orb.y,orb.z,12,false)\n    end\nend",
						conditions = 
						{
							
							{
								"ab9908e2-c565-208c-9fba-d0b556522f1d",
								true,
							},
							
							{
								"4d157392-6639-1baa-adb1-9ec844a6c5d0",
								true,
							},
						},
						name = "Draw all pending orbs",
						uuid = "c6dfb404-9b5d-105b-903f-5ee6b7998ad5",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nlocal o=data.cmHydroOrbs\nreturn o~=nil and o[1]~=nil and o[#o].burst>Now()",
						dequeueIfLuaFalse = true,
						name = "Orbs pending",
						uuid = "4d157392-6639-1baa-adb1-9ec844a6c5d0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "ab9908e2-c565-208c-9fba-d0b556522f1d",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "CM water orb previews",
			timeout = 1,
			uuid = "934d593c-4b48-0711-9b22-5f5f6fa9c8f6",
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
						actionLua = "self.used=true\nlocal now=Now()\n-- the wave hitting next (from <= now < to, earliest first)\nlocal cur\nfor _,w in ipairs(data.cmSerenWaves) do\n    if now>=w.from and now<w.to and (not cur or w.to<cur.to) then cur=w end\nend\nif not cur then return end\nlocal channel=Argus2.getNextUnusedChannel(true)\nif channel==1 then channel=Argus2.getNextUnusedChannel(true) end\nif not channel or channel<=1 then return end\nlocal flags=Argus2.RenderFlags\nlocal baseFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUSION_BASE\nlocal maskFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUDE\nlocal y=TensorCore.mGetPlayer().pos.y\nlocal safe=TensorCore.getStaticDrawer(0x5000FF00,1,channel,baseFlags)\nlocal mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,channel,maskFlags)\n-- Darya's square: x 355..395, z 510..550\nsafe:addRect(375,y,510,40,40,0,false,baseFlags)\nfor _,c in ipairs(cur.list) do\n    if cur.cid==14296 then\n        mask:addCone(c.x,y,c.z,20,math.pi,c.h,false,maskFlags)\n    elseif cur.cid==14297 then\n        mask:addCone(c.x,y,c.z,45,math.pi/3,c.h,false,maskFlags)\n    else\n        mask:addRect(c.x,y,c.z,40,8,c.h,false,maskFlags)\n    end\nend\n-- water tiles left by Aqua Spear are unsafe too (tracked by CM remember lingering puddles, same 8x8 shape as their red draw)\nfor _,pd in pairs(data.cmPuddles or {}) do\n    if pd.sq and now<pd.ends then mask:addRect(pd.x,y,pd.z-4,8,8,0,false,maskFlags) end\nend",
						conditions = 
						{
							
							{
								"f83cda9c-df56-aeb0-b3b5-92646f769bbb",
								true,
							},
							
							{
								"c008460f-0a01-f6d9-b300-d228df72deb4",
								true,
							},
						},
						name = "Arena minus current wave",
						uuid = "696cca68-7d48-0744-9e61-638c735659cd",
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
						conditionLua = "local w=data.cmSerenWaves\nif not w or not w[1] or w[#w].to<=Now() then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Later Serenade wave pending",
						uuid = "c008460f-0a01-f6d9-b300-d228df72deb4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "f83cda9c-df56-aeb0-b3b5-92646f769bbb",
						version = 3,
					},
				},
			},
			eventType = 12,
			name = "CM Serenade safe floor",
			timeout = 1,
			uuid = "52f6dd57-8ffd-792b-98c7-0203187367e9",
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
						actionLua = "-- raidplan steps at cast start (Echoing Orbit/Eight, Waiting Wounds, Silent Eight, Maw of the Wolf)\nlocal id=eventArgs.spellID\ndata.cmEchoCall={id=id,at=Now()}\n-- Waiting Wounds: the destination depends on the spawn order; CM Waiting Wounds spawn order calls it\n-- 46707 is still tracked but not called (its \"Bait at 1\" callout was wrong)\nlocal text=({[46704]=\"Bait middle\",[46705]=\"Out\",[46706]=\"Back to center\",[46708]=\"Dodge the star\",[46713]=\"Watch the spawn order\",[46711]=\"Bait star on your number\",[46715]=\"Dodge the half-room cleave\"})[id]\nif id==46711 and CM_RaidplanRoles then\n    -- Silent Eight markers: 1 tank, 2 melee, 3 healer, 4 ranged\n    local n=({T=1,M=2,H=3,R=4})[CM_RaidplanRoles.role(TensorCore.mGetPlayer())]\n    if n then text=\"Bait star at \"..n end\nend\nif text then\n    local ms=math.max(math.floor(eventArgs.channelTimeMax*1000),1500)\n    if id==46713 then ms=1500 end\n    TensorCore.addAlertText(ms,text,1,2,true,75)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"4d0894ec-a7bd-42ef-9840-ca6123bcf7f2",
								true,
							},
							
							{
								"598e5a3b-f870-f829-a7f6-db6813824920",
								true,
							},
						},
						name = "Call the step",
						uuid = "f74f3efb-6d0a-ef8d-b36b-5f74ae15cf17",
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
						conditionLua = "local id=eventArgs.spellID\nif id~=46704 and id~=46705 and id~=46706 and id~=46707 and id~=46708 and id~=46713 and id~=46711 and id~=46715 then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nlocal last=data.cmEchoCall\nreturn not (last and last.id==id and Now()-last.at<2000)",
						dequeueIfLuaFalse = true,
						name = "Tracked step, not called yet",
						uuid = "598e5a3b-f870-f829-a7f6-db6813824920",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "4d0894ec-a7bd-42ef-9840-ca6123bcf7f2",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM Swordmaster - step callouts (cast start)",
			timeout = 1,
			uuid = "4bdc94af-504c-b3c5-a7f3-3861928c09e0",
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
						actionLua = "-- Waiting Wounds: first row hits now, step into it; Silent Eight: after the puddle spreads drop, go center for the stars\nlocal text=\"Center - dodge stars\"\nif eventArgs.spellID==46713 then\n    local w=data.cmWW\n    text=(w and w.first and Now()-w.at<15000) and (\"Into \"..w.first) or \"Into the first hit\"\nelse\n    data.cmStarsCalled=Now()\nend\nTensorCore.addAlertText(2500,text,1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"1a96ea96-5caf-43b6-af5c-e9fa88e7b11e",
								true,
							},
							
							{
								"09368f18-b7a4-b327-8fd6-7935962673ac",
								true,
							},
						},
						name = "Call next move",
						uuid = "f4af28ff-9274-cb2b-9ebf-b303b2a27bbb",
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
						conditionLua = "local id=eventArgs.spellID\nif id~=46713 and id~=46712 then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 then return false end\nif id==46713 then return true end\n-- Resounding Silence also ends Malefic Quartering 2: only after Silent Eight, once per drop\nlocal c=data.cmEchoCall\nif not (c and c.id==46711 and Now()-c.at<15000) then return false end\nreturn not (data.cmStarsCalled and Now()-data.cmStarsCalled<3000)",
						dequeueIfLuaFalse = true,
						name = "Waiting Wounds resolved or Silent Eight puddles dropped",
						uuid = "09368f18-b7a4-b327-8fd6-7935962673ac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "1a96ea96-5caf-43b6-af5c-e9fa88e7b11e",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "CM Swordmaster - step callouts (cast end)",
			timeout = 1,
			uuid = "b139d09a-e428-8bff-ae8c-f828254ce992",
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
						actionLua = "-- Malefic Quartering 3 (logic from Poneglyph's Splatoon script): each set of 4 slash Forces of Will\n-- gives a safe quadrant spot from your debuff's two sides (4777 N+W, 4778 N+E, 4781 S+W, 4782 S+E)\n-- Set 4 is the last hit during Malefic Portent: everyone holds tethers. Like the Splatoon script, the spot comes\n-- from your tether on one of your debuff's sides (357 N, 358 E, 359 W, 360 S) plus the slash slots. The tethers\n-- land ~0.1 s after the fourth slash spawns, so it is resolved again from CM remember tethers.\nif not CM_MQ3Step4 or CM_MQ3Step4V~=1 then\n CM_MQ3Step4V=1\n function CM_MQ3Step4(data,p)\n  local s=data.cmMQ3\n  local st=s and s.step4\n  if not st or st.done or Now()-st.at>8000 then return end\n  local deb=st.deb\n  local north=deb==4777 or deb==4778\n  local east=deb==4778 or deb==4782\n  local sides=s.sides or {}\n  local function has(id) return sides[id] and Now()-sides[id]<12000 end\n  local green\n  if north and has(357) then green=\"N\" elseif not north and has(360) then green=\"S\"\n  elseif east and has(358) then green=\"E\" elseif not east and has(359) then green=\"W\" end\n  if not green then return end\n  local dir\n  if green==\"N\" or green==\"S\" then dir=st.sSlot==2 and \"W\" or \"E\"\n  else dir=st.pSlot==2 and \"S\" or \"N\" end\n  local spots={N={x=164.5,z=-830},S={x=175,z=-800},E={x=185,z=-820},W={x=155,z=-810}}\n  local names={N=\"north\",S=\"south\",E=\"east\",W=\"west\"}\n  st.done=true\n  local spot=spots[dir]\n  data.cmSafeArrows=data.cmSafeArrows or {}\n  if st.arrow then st.arrow.to=Now() end\n  table.insert(data.cmSafeArrows,{x=spot.x,z=spot.z,from=Now(),to=st.at+6800,circle=true})\n  TensorCore.addAlertText(4000,\"Tether - go \"..names[dir],1,2,true,75)\n end\nend\nlocal p=TensorCore.mGetPlayer()\nlocal deb\nfor _,b in pairs(p.buffs or {}) do\n if b.id==4777 or b.id==4778 or b.id==4781 or b.id==4782 then deb=b.id end\nend\nif not deb then self.used=true return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or Argus.getEntityModel(e)~=19227 then self.used=true return end\nlocal s=data.cmMQ3\nif not s or Now()-s.last>15000 then s={step=1,list={}} data.cmMQ3=s end\ns.last=Now()\ns.list[#s.list+1]={x=e.pos.x,z=e.pos.z}\nif #s.list<4 then self.used=true return end\nlocal north=deb==4777 or deb==4778\nlocal east=deb==4778 or deb==4782\nlocal pz=north and -835 or -795\nlocal sx=east and 190 or 150\nlocal pSlot,sSlot\nfor _,f in ipairs(s.list) do\n if math.abs(f.z-pz)<3 then\n  if math.abs(f.x-165)<3 then pSlot=1 elseif math.abs(f.x-175)<3 then pSlot=2 end\n end\n if math.abs(f.x-sx)<3 then\n  if math.abs(f.z+820)<3 then sSlot=1 elseif math.abs(f.z+810)<3 then sSlot=2 end\n end\nend\ns.list={}\nlocal step=s.step\ns.step=step+1\nif not pSlot or not sSlot or step>4 then self.used=true return end\nlocal x=pSlot==1 and 165 or 175\nlocal z=sSlot==1 and -820 or -810\n-- drawn by CM Watersong safe-spot arrow (ring + arrow), until the next set spawns (set 4 lasts to its hit, ~6.6 s)\ndata.cmSafeArrows=data.cmSafeArrows or {}\nlocal arrow={x=x,z=z,from=Now(),to=Now()+(step==4 and 6800 or 5000),circle=true}\ntable.insert(data.cmSafeArrows,arrow)\nif step==4 then\n -- inner spot until the tether side is known, then CM_MQ3Step4 swaps it for the tether spot\n s.step4={deb=deb,pSlot=pSlot,sSlot=sSlot,at=Now(),arrow=arrow}\n CM_MQ3Step4(data,p)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"56628666-5aa3-4e78-9207-60ff70d1808b",
								true,
							},
							
							{
								"7b472b27-3f77-5af3-a542-b54ddaca1cde",
								true,
							},
						},
						name = "Green circle + arrow to safe spot",
						uuid = "3dc9416b-6715-16f5-a1ea-304656e1c89c",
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
						conditionLua = "if eventArgs.entityContentID~=14326 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317)",
						dequeueIfLuaFalse = true,
						name = "Force of Will in 1317",
						uuid = "7b472b27-3f77-5af3-a542-b54ddaca1cde",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "56628666-5aa3-4e78-9207-60ff70d1808b",
						version = 3,
					},
				},
			},
			eventType = 5,
			name = "CM Malefic Quartering 3 - safe spot",
			uuid = "fe3da7b9-e59e-336c-95b2-ebe08deb9f3b",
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
						actionLua = "-- hits land ~1 s after the 5.7 s cast\ndata.cmPortent={ends=Now()+math.floor(eventArgs.channelTimeMax*1000)+1200}\nself.used=true",
						conditions = 
						{
							
							{
								"715068f7-560b-476b-82d6-d0481ef481e4",
								true,
							},
							
							{
								"5a9876ea-3baf-1179-9caa-96062e8b8850",
								true,
							},
						},
						name = "Open tether window",
						uuid = "f2b29ac0-2fe8-e21f-ba68-7f3ab4cf479c",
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
						conditionLua = "if eventArgs.spellID~=46698 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Duty, Malefic Portent cast",
						uuid = "5a9876ea-3baf-1179-9caa-96062e8b8850",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "715068f7-560b-476b-82d6-d0481ef481e4",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM Malefic Portent start",
			timeout = 1,
			uuid = "23e41a1f-9772-df9c-bef8-0492c5c5224b",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal w=data.cmPortent\n-- wait 1 s after the Portent cast starts: the Unyielding Will lines attach ~0.35 s after it\nlocal active=w and Now()<w.ends and Now()>w.ends-5900\nlocal mine,best,bd=false,nil,nil\nif active then\n    -- boss tethers 357-360 run from the holder (source) to the boss; a player with an Unyielding Will line\n    -- (371, from a Force of Will to the player) hands their tether off and must not take one (log 04-12 08-10).\n    -- The line flickers off and on during the window, so remember it for the rest of this Portent.\n    for source,t in pairs(data.cmTethers or {}) do\n        if t.id==371 and t.target==p.id and Now()-t.at<12000 then w.lines=true end\n    end\n    if w.lines then mine=true end\n    for source,t in pairs(data.cmTethers or {}) do\n        if t.id>=357 and t.id<=360 and Now()-t.at<9000 then\n            if source==p.id then mine=true\n            else\n                local h=TensorCore.mGetEntity(source)\n                if h then\n                    local d=math.distance2d(p.pos,h.pos)\n                    if not bd or d<bd then best,bd=h,d end\n                end\n            end\n        end\n    end\nend\nlocal want=(active and not mine and best) and best.id or nil\nif CM_PortentLine and CM_PortentLine.to~=want then\n    Argus.deleteTimedShape(CM_PortentLine.shape)\n    CM_PortentLine=nil\nend\nif want then\n    if not w.alerted then\n        w.alerted=true\n        TensorCore.addAlertText(3000,\"Take a tether\",1,2,true,75)\n    end\n    if not CM_PortentLine then\n        local left=math.max(math.floor(w.ends-Now()),100)\n        local green=TensorCore.getStaticDrawer(0x8033FF33,3,0,2)\n        CM_PortentLine={to=want,shape=green:addTimedRectOnEnt(left,p.id,1,0.4,want,0,false,false,true)}\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"33accdd2-7af5-4424-97cf-e510690138ea",
								true,
							},
						},
						name = "Guide to a tether",
						uuid = "5eb1302c-63cb-a6aa-9b8c-11bfd6d8e2aa",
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
						conditionLua = "if not CM_PortentLine and not (data.cmPortent and Now()<data.cmPortent.ends) then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Portent window or guide line left",
						uuid = "33accdd2-7af5-4424-97cf-e510690138ea",
						version = 3,
					},
				},
			},
			name = "CM Malefic Portent take a tether",
			throttleTime = 250,
			timeout = 1,
			uuid = "25171d9c-85eb-6961-a31e-99a14cca1399",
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
						actionLua = "-- three rows of three circles spawn ~1 s apart; stand in the last row, then step into the first after it hits\nlocal e=eventArgs\nlocal w=data.cmWW\nif not w or Now()-w.at>6000 then w={at=Now(),waves={}} data.cmWW=w end\nlocal last=w.waves[#w.waves]\nif not last or Now()-last.t>400 then last={t=Now(),x=0,z=0,n=0} w.waves[#w.waves+1]=last end\nlast.x,last.z,last.n=last.x+e.x,last.z+e.z,last.n+1\nlocal function dir(v)\n    -- arena centre 169.97,-815.03; -z is north\n    local dx,dz=v.x/v.n-169.97,v.z/v.n+815.03\n    if math.abs(dx)<4 and math.abs(dz)<4 then return \"center\" end\n    if math.abs(dz)>=math.abs(dx) then return dz<0 and \"north\" or \"south\" end\n    return dx>0 and \"east\" or \"west\"\nend\nif #w.waves==3 and last.n==3 and not w.called then\n    w.called=true\n    w.first=dir(w.waves[1])\n    TensorCore.addAlertText(3000,\"Go \"..dir(last)..\", then into \"..w.first,1,2,true,75)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"16f219cb-479e-46b7-ba78-4ceaa66a3093",
								true,
							},
							
							{
								"80c1dc43-1ca2-a5bc-b9cd-bd8e563ce2cf",
								true,
							},
						},
						name = "Track rows, call last",
						uuid = "0c53ac16-6a3d-8c1e-a290-0bbd8f9fc62a",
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
						conditionLua = "if eventArgs.aoeID~=46714 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Duty, Waiting Wounds circle",
						uuid = "80c1dc43-1ca2-a5bc-b9cd-bd8e563ce2cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "16f219cb-479e-46b7-ba78-4ceaa66a3093",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM Waiting Wounds spawn order",
			timeout = 1,
			uuid = "25bd069a-9637-a22c-b5f3-f31cbbb52637",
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
						actionLua = "-- Malefic Quartering 2 (BossMod rule): a Will of the Underworld line (46722, 40 long, 10 wide from the wall) only\n-- hurts you when the side it comes from is one of your Malefic debuff sides (4773-4787, id-4772 = E1 W2 S4 N8).\n-- The four L bars (48653, 4 wide, from the wall back to the event point) hurt everyone.\n-- Each arm's spot is the middle of its safe area (centroid of the safe points, snapped to the nearest safe point),\n-- not its edge; the arrow goes to the arm whose safe area is closest. Other arms with a safe spot get a ring.\n-- Floor model: arms 16 y wide around the centre lines (kept 2 y inside the walls) reaching 19 y out.\nlocal e=eventArgs\nlocal cx,cz=169.97,-815.03\nlocal s=data.cmMQ2\nif not s or Now()-s.at>5000 then s={at=Now(),lines={},bars={}} data.cmMQ2=s end\nif e.aoeID==46722 then s.lines[#s.lines+1]={x=e.x,z=e.z,h=e.heading}\nelse s.bars[#s.bars+1]={x=e.x,z=e.z,h=e.heading,len=e.aoeLength,w=e.aoeWidth or 4} end\nif s.done or #s.lines<4 or #s.bars<4 then self.used=true return end\ns.done=true\nlocal p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do\n    if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end\nend\nlocal function sideBit(a)\n    local x,z=math.sin(a),math.cos(a)\n    if math.abs(z)>=math.abs(x) then return z>0 and 4 or 8 end\n    return x>0 and 1 or 2\nend\nlocal mine={}\nfor _,l in ipairs(s.lines) do\n    local bit=sideBit(l.h+math.pi)\n    if math.floor(mask/bit)%2==1 then mine[#mine+1]=l end\nend\nlocal function unsafe(x,z,m)\n    for _,l in ipairs(mine) do\n        local fx,fz=math.sin(l.h),math.cos(l.h)\n        local rx,rz=x-l.x,z-l.z\n        local a=rx*fx+rz*fz\n        if a>=-m and a<=40+m and math.abs(rx*fz-rz*fx)<=5+m then return true end\n    end\n    for _,b in ipairs(s.bars) do\n        local fx,fz=math.sin(b.h),math.cos(b.h)\n        local rx,rz=x-b.x,z-b.z\n        local a=rx*fx+rz*fz\n        if a>=-b.len-m and a<=m and math.abs(rx*fz-rz*fx)<=b.w/2+m then return true end\n    end\n    return false\nend\nlocal W=8\nlocal function armOf(x,z)\n    local dx,dz=x-170,z+815\n    if math.abs(dx)<=W and math.abs(dz)<=19 then\n        if dz<-10 then return \"north\" elseif dz>10 then return \"south\" end\n        if math.abs(dz)<=W then return \"centre\" end\n    end\n    if math.abs(dz)<=W and math.abs(dx)<=19 then\n        if dx>10 then return \"east\" elseif dx<-10 then return \"west\" end\n    end\nend\nlocal px,pz=p.pos.x,p.pos.z\nlocal best\nfor _,m in ipairs({3,1.5}) do\n    local pts={}\n    for x=151,189,0.5 do\n        for z=-834,-796,0.5 do\n            local arm=armOf(x,z)\n            if arm and not unsafe(x,z,m) then\n                local a=pts[arm]\n                if not a then a={sx=0,sz=0,n=0,list={}} pts[arm]=a end\n                a.sx=a.sx+x a.sz=a.sz+z a.n=a.n+1\n                a.list[#a.list+1]={x=x,z=z}\n            end\n        end\n    end\n    best={}\n    for arm,a in pairs(pts) do\n        local mx,mz=a.sx/a.n,a.sz/a.n\n        local snap,sd\n        for _,q in ipairs(a.list) do\n            local d=(q.x-mx)^2+(q.z-mz)^2\n            if not sd or d<sd then snap,sd=q,d end\n        end\n        best[arm]={x=snap.x,z=snap.z,d=(snap.x-px)^2+(snap.z-pz)^2}\n    end\n    if next(best) then break end\nend\nlocal arm,pick\nfor a,b in pairs(best) do\n    if not pick or b.d<pick.d then arm,pick=a,b end\nend\nif not pick then self.used=true return end\nlocal dx,dz=pick.x-cx,pick.z-cz\nlocal name\nif math.abs(dz)>=math.abs(dx) then name=dz<0 and \"north\" or \"south\" else name=dx>0 and \"east\" or \"west\" end\ndata.cmSafeArrows=data.cmSafeArrows or {}\ntable.insert(data.cmSafeArrows,{x=pick.x,z=pick.z,from=Now(),to=Now()+8500,circle=true})\nlocal ring=TensorCore.getStaticDrawer(0x6033FF33,2,0,2)\nfor a,b in pairs(best) do\n    if a~=arm and a~=\"centre\" then ring:addTimedCircle(8500,b.x,p.pos.y,b.z,1,0,false,true) end\nend\nTensorCore.addAlertText(4000,\"Safe - \"..name,1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"7ae1a90a-aa5d-4b73-b69b-7fab00bf09eb",
								true,
							},
							
							{
								"1ecaed9e-ba8e-1ccf-87fd-0512e690fe58",
								true,
							},
						},
						name = "Arrow to closest safe spot",
						uuid = "81d0515c-782b-862a-b4bd-a125fc0bae11",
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
						conditionLua = "local id=eventArgs.aoeID\nif id~=48653 and id~=46722 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317",
						dequeueIfLuaFalse = true,
						name = "Duty, L bar or wall shot",
						uuid = "1ecaed9e-ba8e-1ccf-87fd-0512e690fe58",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "7ae1a90a-aa5d-4b73-b69b-7fab00bf09eb",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM Malefic Quartering 2 - exit spot",
			timeout = 1,
			uuid = "70b92e6b-d525-8c5e-b167-132a6b9756b1",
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
						actionLua = "-- MQ4 chains (163): supports N, DPS S; supp<->supp: tank S / healer N; dps<->dps: melee N / ranged S.\n-- Corner = the N or S corner without a Fallen Rock (rocks are diagonal, stored by CM MQ4 rocks - go to D).\nlocal e=eventArgs\nlocal p=TensorCore.mGetPlayer()\nlocal cx,cz=169.97,-815.03\nlocal pid=e.sourceEntityID==p.id and e.newTargetID or e.sourceEntityID\nlocal o=TensorCore.mGetEntity(pid)\nif not o then self.used=true return end\nlocal function grp(j)\n if j==19 or j==21 or j==32 or j==37 then return 'S',1 end\n if j==24 or j==28 or j==33 or j==40 then return 'S',2 end\n if j==20 or j==22 or j==30 or j==34 or j==39 or j==41 then return 'D',1 end\n return 'D',2\nend\nlocal mg,mr=grp(p.job) local og,orr=grp(o.job)\nlocal north\nif mg~=og then north=(mg=='S')\nelseif mg=='S' then if mr~=orr then north=(mr==2) else north=(p.id<o.id) end\nelse if mr~=orr then north=(mr==1) else north=(p.id<o.id) end end\nlocal r=data.cmMQ4Rock\nlocal rockNWSE=true\nif r then rockNWSE=((r.x-cx)*(r.z-cz))>0 end\nlocal dz=north and -15 or 15\nlocal dx\nif north then dx=rockNWSE and 15 or -15 else dx=rockNWSE and -15 or 15 end\nlocal name=(north and 'N' or 'S')..(dx>0 and 'E' or 'W')\ndata.cmSafeArrows=data.cmSafeArrows or {}\ntable.insert(data.cmSafeArrows,{x=cx+dx,z=cz+dz,from=Now(),to=Now()+8000,circle=true})\nTensorCore.addAlertText(4000,\"Break chain - \"..name..\" corner\",1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"74c02a46-8580-4284-b021-079ca47de0f4",
								true,
							},
							
							{
								"9af8a3d9-7b91-5d41-b976-b16e9e93ac70",
								true,
							},
						},
						name = "Guide to N/S chain corner",
						uuid = "0aa7140e-09ca-0ae2-ae1e-be21d2deed55",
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
						conditionLua = "local e=eventArgs\nif e.newTetherID~=163 then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1317 or (e.sourceEntityID~=p.id and e.newTargetID~=p.id) then return false end\nif data.cmMQ4D and Now()-data.cmMQ4D<15000 then return true end\n-- fallback: Fallen Rocks on the field\nfor _ in pairs(TensorCore.entityList(\"contentid=14324\") or {}) do return true end\nreturn false",
						dequeueIfLuaFalse = true,
						name = "My chain 163 in MQ4",
						uuid = "9af8a3d9-7b91-5d41-b976-b16e9e93ac70",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "74c02a46-8580-4284-b021-079ca47de0f4",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "CM Malefic Quartering 4 - chain corner",
			uuid = "88ed3c74-0790-c891-8d4b-a82bc6cfbf12",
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
						actionLua = "-- MQ4 Plummet (46727) telegraph under the diagonal Fallen Rocks (~234 s; the finished cast never queues): remember one rock,\n-- then send each player once to their role spot around the middle (raidplan): supports north (tank NW, healer NE),\n-- DPS south (melee SW, ranged SE), so the chains can be seen and broken N/S.\ndata.cmMQ4Rock={x=eventArgs.x,z=eventArgs.z,t=Now()}\nif not data.cmMQ4D or Now()-data.cmMQ4D>20000 then\n data.cmMQ4D=Now()\n local p=TensorCore.mGetPlayer()\n local j=p.job\n local tank={[1]=true,[3]=true,[19]=true,[21]=true,[32]=true,[37]=true}\n local heal={[6]=true,[24]=true,[28]=true,[33]=true,[40]=true}\n local melee={[2]=true,[4]=true,[20]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true}\n local cx,cz,o=169.97,-815.03,3\n local dx,dz,label\n if tank[j] then dx,dz,label=-o,-o,\"Tank spot - north-west of middle\"\n elseif heal[j] then dx,dz,label=o,-o,\"Healer spot - north-east of middle\"\n elseif melee[j] then dx,dz,label=-o,o,\"Melee spot - south-west of middle\"\n else dx,dz,label=o,o,\"Ranged spot - south-east of middle\" end\n data.cmSafeArrows=data.cmSafeArrows or {}\n table.insert(data.cmSafeArrows,{x=cx+dx,z=cz+dz,from=Now(),to=Now()+6000,circle=true})\n TensorCore.addAlertText(3000,label,1,2,true,75)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"58d73933-b34c-4afa-a055-38897ff250ff",
								true,
							},
							
							{
								"038c75fa-d6bd-15eb-b81c-66b7be0bc87f",
								true,
							},
						},
						name = "Store rock, guide to role spot",
						uuid = "c7213195-0898-c147-b981-7d3d8a0aa430",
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
						conditionLua = "if eventArgs.aoeID~=46727 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317)",
						dequeueIfLuaFalse = true,
						name = "Plummet 46727 telegraph in 1317",
						uuid = "038c75fa-d6bd-15eb-b81c-66b7be0bc87f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "58d73933-b34c-4afa-a055-38897ff250ff",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM Malefic Quartering 4 - rocks, role spots mid",
			uuid = "74746086-55a2-8e8f-b7c9-fb919ec2a654",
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
						actionLua = "-- MQ4: 4 Will of the Underworld Large lines (47763, 40 long, 20 wide) per wave from the walls, 4 waves 5.6 s apart.\n-- Debuff 4773-4787: mask bits 1 E, 2 W, 4 S, 8 N = deadly sides (BossMod C012 Malefic).\n-- BossMod model: a Fallen Rock (radius 1.8) in the line shields only a 3.6-wide strip behind it; rocks can be destroyed; rock puddle radius 2.5.\n-- Pick the spot nearest you where every deadly line covering it is shielded; quadrant centres need no rock.\nlocal e=eventArgs\nlocal s=data.cmMQ4W\nif not s or Now()-s.t>1500 then s={t=Now(),l={}} data.cmMQ4W=s end\ns.l[#s.l+1]={x=e.x,z=e.z,h=e.heading,len=e.aoeLength,w=e.aoeWidth,ends=e.startTime+e.duration*1000}\nif #s.l~=4 then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal mask=0\nfor _,b in pairs(p.buffs or {}) do if b.id>=4773 and b.id<=4787 then mask=b.id-4772 end end\nif mask==0 then self.used=true return end\nlocal rocks={}\nfor _,r in pairs(TensorCore.entityList(\"contentid=14324\") or {}) do\n if r.alive~=false then rocks[#rocks+1]={x=r.pos.x,z=r.pos.z} end\nend\nlocal function unsafe(l)\n for bit,tr in pairs({[1]=-math.pi/2,[2]=math.pi/2,[4]=math.pi,[8]=0}) do\n  if math.floor(mask/bit)%2==1 and math.abs(math.atan2(math.sin(l.h-tr),math.cos(l.h-tr)))<0.1 then return true end\n end\n return false\nend\nlocal function ok(cx,cz)\n if cx<151 or cx>189 or cz<-834 or cz>-796 then return false end\n for _,l in ipairs(s.l) do\n  local sn,cs=math.sin(l.h),math.cos(l.h)\n  local rx,rz=cx-l.x,cz-l.z\n  local al=rx*sn+rz*cs local lat=rx*cs-rz*sn\n  if al>=0 and al<=l.len and math.abs(lat)<=l.w/2+0.5 and unsafe(l) then\n   local b=false\n   for _,r in ipairs(rocks) do\n    local qx,qz=r.x-l.x,r.z-l.z\n    local ra=qx*sn+qz*cs local rl=qx*cs-qz*sn\n    if ra>0 and ra<al-1 and math.abs(rl-lat)<1.5 then b=true end\n   end\n   if not b then return false end\n  end\n end\n return true\nend\nlocal C={{159.97,-825.03,false},{179.97,-825.03,false},{159.97,-805.03,false},{179.97,-805.03,false}}\nfor _,r in ipairs(rocks) do for _,d in ipairs({{0,-4},{0,4},{-4,0},{4,0}}) do C[#C+1]={r.x+d[1],r.z+d[2],true} end end\nlocal best,bd\nfor _,c in ipairs(C) do\n if ok(c[1],c[2]) then\n  local d=(c[1]-p.pos.x)^2+(c[2]-p.pos.z)^2\n  if not bd or d<bd then best,bd=c,d end\n end\nend\nlocal ends=s.l[1].ends\nfor _,l in ipairs(s.l) do if l.ends<ends then ends=l.ends end end\nif best and ends>Now() then\n data.cmSafeArrows=data.cmSafeArrows or {}\n table.insert(data.cmSafeArrows,{x=best[1],z=best[2],from=Now(),to=ends,circle=true})\n TensorCore.addAlertText(3000,best[3] and \"Hide behind rock\" or \"Safe quadrant\",1,2,true,75)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"389bc046-5dce-491b-b87e-1e93215a5aa4",
								true,
							},
							
							{
								"87563bcc-e43d-c51c-b0b9-0e0135259a9c",
								true,
							},
						},
						name = "Spot safe from own unsafe lines",
						uuid = "63da827d-b47c-8d8f-b1bf-43ea3650088c",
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
						conditionLua = "if eventArgs.aoeID~=47763 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1317)",
						dequeueIfLuaFalse = true,
						name = "Will line 47763 (MQ4 only)",
						uuid = "87563bcc-e43d-c51c-b0b9-0e0135259a9c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "389bc046-5dce-491b-b87e-1e93215a5aa4",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM Malefic Quartering 4 - hide behind Fallen Rock",
			uuid = "828d80bd-2de7-91e2-9080-3c1cb47f578a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
			},
			conditions = 
			{
			},
			eventType = 2,
			execute = "local id=eventArgs.spellID\nif id~=45863 and id~=45864 then return end\nlocal lanes=data.cmCurrentLanes\nif not lanes then return end\nlocal player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=1317 then return end\nlocal caster=TensorCore.mGetEntity(eventArgs.entityID)\nif not caster or not caster.pos then return end\nlocal p=caster.pos\nif not p.h then return end\nfor key,lane in pairs(lanes) do\n    if math.cos(p.h-lane.h)>0.99 then\n        local along=(p.x-lane.x)*lane.dx+(p.z-lane.z)*lane.dz\n        local step=math.floor(along/64+0.5)\n        if step>=lane.step and step<=4 and (id==45863)==(step==0)\n            and (lane.x+step*lane.dx-p.x)^2+(lane.z+step*lane.dz-p.z)^2<4 then\n            -- this lane hit: move its orange line one step on, and the faint next line with it\n            if lane.cur then Argus.deleteTimedShape(lane.cur) end\n            if lane.nxt then Argus.deleteTimedShape(lane.nxt) end\n            lane.cur,lane.nxt=nil,nil\n            lane.step=step+1\n            if lane.step<=4 then\n                local s=lane.step\n                lane.cur=TensorCore.getStaticDrawer(0x800080FF,2,0,2):addTimedRect(3100,lane.x+lane.dx*s,lane.y,lane.z+lane.dz*s,8,40,lane.h,0,false,true)\n                if s<4 then\n                    lane.nxt=TensorCore.getStaticDrawer(0x300080FF,2,0,2):addTimedRect(3100,lane.x+lane.dx*(s+1),lane.y,lane.z+lane.dz*(s+1),8,40,lane.h,0,false,true)\n                end\n            else\n                lanes[key]=nil\n            end\n            if not next(lanes) then data.cmCurrentLanes=nil end\n            break\n        end\n    end\nend",
			executeType = 2,
			name = "CM Ceaseless Current lane hit",
			uuid = "e533fb2e-753f-c0a1-8c6b-baebd23353eb",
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
						actionLua = "local s=eventArgs.spellID\nlocal now=Now()\nif s>=45434 and s<=45437 then\n    -- Emberlight ends in spreads, Pyrelight in a stack; the final hit lands ~21 s after this cast starts\n    local spread=(s==45434 or s==45435)\n    local txt=spread and \"Spread after carpets\" or \"Stack after carpets\"\n    TensorCore.addAlertText(4000,txt,1,2,true,75)\n    data.cmFireEnd={t=now+16000,text=spread and \"Spread now\" or \"Stack now\",spread=spread,hit=now+21000}\nelseif s==45538 then\n    -- Kindled Flame: two 6 y stacks on the supports (tank and healer), resolves ~8 s after cast start\n    local g=TensorCore.getStaticDrawer(0x6033FF33,2,0,2)\n    local seen={}\n    local list=TensorCore.getEntityGroupList(\"Party\") or {}\n    list[#list+1]=TensorCore.mGetPlayer()\n    for _,m in pairs(list) do\n        if m and not seen[m.id] and (TensorCore.isTank(m) or TensorCore.isHealer(m)) then\n            seen[m.id]=true\n            g:addTimedCircleOnEnt(8200,m.id,6,0,false,true)\n        end\n    end\n    TensorCore.addAlertText(4000,\"Stacks on tank and healer\",1,2,true,75)\nelseif s==45468 then\n    -- Four Long Nights: four close/far stack+spread baits start ~18 s after this cast and finish ~28 s\n    data.cmFLN={s=now+15000,e=now+29500}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"701f86c1-8cbc-404c-b306-36c75c8db978",
								true,
							},
							
							{
								"28284d54-e0c9-9b26-9939-db2d0bbbaea5",
								true,
							},
						},
						name = "Queue callouts and draws",
						uuid = "ead36ebe-51ce-5703-aee3-829ed532719f",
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
						conditionLua = "local s=eventArgs.spellID\nreturn Player.localmapid==1317 and (s==45434 or s==45435 or s==45436 or s==45437 or s==45538 or s==45468)",
						dequeueIfLuaFalse = true,
						name = "Duty and Pari casts",
						uuid = "28284d54-e0c9-9b26-9939-db2d0bbbaea5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "701f86c1-8cbc-404c-b306-36c75c8db978",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM Pari Fireflight end, Kindled Flame, Long Nights start",
			timeout = 1,
			uuid = "bd006496-24e7-8c2a-b074-57975a92395c",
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
						actionLua = "local now=Now()\nlocal fe=data.cmFireEnd\nif fe and now>=fe.t then\n    TensorCore.addAlertText(4000,fe.text,1,2,true,75)\n    if fe.spread and fe.hit and fe.hit>now then\n        -- Emberlight spread: small circle on every other party member (not on yourself) until the hit\n        local me=TensorCore.mGetPlayer()\n        local d=TensorCore.getStaticDrawer(0x503333FF,2,0,2)\n        local seen={}\n        for _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n            if m and m.id~=me.id and not seen[m.id] and m.alive~=false then\n                seen[m.id]=true\n                d:addTimedCircleOnEnt(fe.hit-now,m.id,5,0,false,true)\n            end\n        end\n    end\n    data.cmFireEnd=nil\nend\nlocal f=data.cmFLN\nif not f then self.used=true return end\nif now>f.e then data.cmFLN=nil self.used=true return end\nif now<f.s then self.used=true return end\nlocal boss\nfor _,e in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=14274}) or {}) do boss=e break end\nif not boss then self.used=true return end\nlocal b=TensorCore.getBuff(boss.id,2970)\nif not b then self.used=true return end\nif b.stacks~=1012 and b.stacks~=1013 then self.used=true return end\nlocal close=(b.stacks==1012)\n-- Witch Hunt: close = spread on the player nearest the boss and stack on the farthest; far = swapped (BossMod)\nlocal bp=boss.pos\nlocal list=TensorCore.getEntityGroupList(\"Party\") or {}\nlist[#list+1]=TensorCore.mGetPlayer()\nlocal near,far,dn,dfar,seen=nil,nil,math.huge,-1,{}\nfor _,m in pairs(list) do\n    if m and not seen[m.id] and m.alive~=false then\n        seen[m.id]=true\n        local d=math.sqrt((m.pos.x-bp.x)^2+(m.pos.z-bp.z)^2)\n        if d<dn then dn,near=d,m end\n        if d>dfar then dfar,far=d,m end\n    end\nend\nif not near or not far then self.used=true return end\nlocal spreadT,stackT=near,far\nif not close then spreadT,stackT=far,near end\nTensorCore.getStaticDrawer(0x803333FF,2,0,2):addTimedCircleOnEnt(260,spreadT.id,5,0,false,true)\nTensorCore.getStaticDrawer(0x6033FF33,2,0,2):addTimedCircleOnEnt(260,stackT.id,6,0,false,true)\n-- Role callout: bait n = Wheel of Fireflight casts since the first bait + 1 (CM Pari count Wheel of Fireflight).\n-- Far baits: healer then ranged; close baits: tank then melee; everyone else waits just outside the boss.\n-- Wait 800 ms after a hit so the boss status has switched to the next bait before reading it.\nif data.cmFFt and now-data.cmFFt<800 then self.used=true return end\nf.n0=f.n0 or (data.cmFFn or 0)\nlocal idx=(data.cmFFn or 0)-f.n0+1\nf.modes=f.modes or {}\nlocal mode=close and \"close\" or \"far\"\nif idx<=4 and f.modes[idx]==nil then\n    f.modes[idx]=mode\n    local k=0\n    for j=1,idx do if f.modes[j]==mode then k=k+1 end end\n    local me=TensorCore.mGetPlayer()\n    local mine\n    if close then\n        mine=(k==1 and TensorCore.isTank(me)) or (k==2 and TensorCore.isMelee(me,true))\n    else\n        mine=(k==1 and TensorCore.isHealer(me)) or (k==2 and TensorCore.isRanged(me,true))\n    end\n    TensorCore.addAlertText(2500,mine and (close and \"Bait close\" or \"Bait far\") or \"Stay just outside\",1,2,true,75)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1aa9cb17-94ee-5b79-adaf-01106ebf66d5",
								true,
							},
						},
						name = "Call and draw baits",
						uuid = "818cea05-34d8-ae39-913e-3f6222fbe43e",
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
						conditionLua = "return Player.localmapid==1317 and (data.cmFireEnd~=nil or data.cmFLN~=nil)",
						dequeueIfLuaFalse = true,
						name = "Pending Pari work",
						uuid = "1aa9cb17-94ee-5b79-adaf-01106ebf66d5",
						version = 3,
					},
				},
			},
			name = "CM Pari Long Nights baits + Fireflight end call",
			throttleTime = 200,
			timeout = 1,
			uuid = "9cf52916-fd97-c7ba-8031-1afcd4a303c8",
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
						actionLua = "local h=data.cmHeavenIcons\nif not h or Now()-(h.t or 0)>3000 then h={} data.cmHeavenIcons=h end\nh.t=Now()\nh[eventArgs.markerID]=eventArgs.entityID\nself.used=true",
						conditions = 
						{
							
							{
								"c8a0a783-ed61-46e9-8614-e5ac61da65cf",
								true,
							},
							
							{
								"c4cb09a3-50b1-4dc3-ab51-4c751a71145f",
								true,
							},
						},
						name = "Remember icon players",
						uuid = "49c19b1f-4094-74f9-9c2b-c25f5f4a36c2",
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
						conditionLua = "local m=eventArgs.markerID\nreturn Player.localmapid==1317 and (m==332 or m==333)",
						dequeueIfLuaFalse = true,
						name = "Duty and Heaven icon",
						uuid = "c4cb09a3-50b1-4dc3-ab51-4c751a71145f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "c8a0a783-ed61-46e9-8614-e5ac61da65cf",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "CM Heaven icons (332/333)",
			timeout = 1,
			uuid = "e8e75f9f-49f6-988f-8981-970366f74497",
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
						actionLua = "local s=eventArgs.spellID\nif s==46704 or s==46707 then\n    -- remember which echo the next Echoing Hush repeats (used by CM hazard draws)\n    data.cmEcho={kind=(s==46704) and \"orbit\" or \"eight\",t=Now()}\n    self.used=true return\nend\n-- BossMod HeavensConfluence: Near = 8 y circle on the icon-332 player first, then 8-60 y donut on the 333 player;\n-- Far = donut on 332 first, then circle on 333. Hits ~5.3 s and ~7.3 s after the cast starts.\nlocal h=data.cmHeavenIcons\nif not h or Now()-(h.t or 0)>5000 or not h[332] or not h[333] then self.used=true return end\nlocal near=(s==47566 or s==47568)\nlocal red=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\nlocal faint=TensorCore.getStaticDrawer(0x403399FF,2,0,2)\nlocal t1,t2=5300,7300\nlocal function shape(d,ms,id,circle,delay)\n    if circle then d:addTimedCircleOnEnt(ms,id,8,delay,false,true)\n    else d:addTimedDonutOnEnt(ms,id,8,40,delay,false,true) end\nend\nshape(red,t1,h[332],near,0)\nshape(faint,t1,h[333],not near,0)\nshape(red,t2-t1,h[333],not near,t1)\ndata.cmHeavenIcons=nil\nself.used=true",
						conditions = 
						{
							
							{
								"47b25fc6-1530-4cec-a2ad-c1281687da76",
								true,
							},
							
							{
								"45a27900-4f7d-b1a9-b91d-007c067ecd70",
								true,
							},
						},
						name = "Draw circle and donut baits",
						uuid = "8886bc33-a206-cfaa-9f67-9964b48b21f0",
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
						conditionLua = "local s=eventArgs.spellID\nreturn Player.localmapid==1317 and ((s>=47566 and s<=47569) or s==46704 or s==46707)",
						dequeueIfLuaFalse = true,
						name = "Duty and Heaven cast",
						uuid = "45a27900-4f7d-b1a9-b91d-007c067ecd70",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "47b25fc6-1530-4cec-a2ad-c1281687da76",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "CM Near/Far from Heaven pre-draw",
			timeout = 1,
			uuid = "0cf5052e-444b-af5e-b7ca-7018d7ebfc5f",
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
						actionLua = "-- each Wheel of Fireflight cast resolves one Witch Hunt bait\ndata.cmFFn=(data.cmFFn or 0)+1\ndata.cmFFt=Now()\nself.used=true",
						conditions = 
						{
							
							{
								"c6d76f9e-cc92-46a9-8499-d88d9dc97871",
								true,
							},
							
							{
								"116f6bcf-0012-1cc3-a401-ebb019fbb9b3",
								true,
							},
						},
						name = "Count bait",
						uuid = "b95d7bc8-f2d7-44a5-b12f-435b8aedc033",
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
						conditionLua = "local id=eventArgs.spellID\nreturn Player.localmapid==1317 and id~=nil and id>=45469 and id<=45472",
						dequeueIfLuaFalse = true,
						name = "Duty and Fireflight",
						uuid = "116f6bcf-0012-1cc3-a401-ebb019fbb9b3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "c6d76f9e-cc92-46a9-8499-d88d9dc97871",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "CM Pari count Wheel of Fireflight",
			uuid = "a535989d-a871-2217-ab0a-be2c4ad90b4b",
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
						actionLua = "-- Impassioned Sparks: 4 waves of 8 y puddles (45488) on the 10 y grid; Burning Pillar (45527, 2 AoEs) is baited once per wave.\n-- Bait k goes to the unused edge (N/S/E/W of the middle) whose two middle edge squares are not hit by wave k.\n-- Each spot is chosen once, when its wave is complete, and never changes afterwards.\nlocal e=eventArgs\nlocal now=Now()\nlocal cx,cz=-760,-805\nlocal st=data.cmSpk\nif e.aoeID==45488 then\n    if not st or now-st.last>15000 then\n        st={n=0,waves={},spots={},used={},baits=0,lastBait=0,last=now}\n        data.cmSpk=st\n    end\n    if st.n==0 or now-st.last>1500 then st.n=st.n+1 st.waves[st.n]={} end\n    st.last=now\n    local w=st.waves[st.n]\n    w[#w+1]={x=e.x,z=e.z}\n    local k=st.n\n    if #w==4 and not st.spots[k] and k<=4 then\n        local sides={\n            {n=\"north\",x=cx,z=cz-16,sq={{cx-5,cz-15},{cx+5,cz-15}}},\n            {n=\"east\",x=cx+16,z=cz,sq={{cx+15,cz-5},{cx+15,cz+5}}},\n            {n=\"south\",x=cx,z=cz+16,sq={{cx-5,cz+15},{cx+5,cz+15}}},\n            {n=\"west\",x=cx-16,z=cz,sq={{cx-15,cz-5},{cx-15,cz+5}}},\n        }\n        local function free(s)\n            for _,q in ipairs(s.sq) do\n                for _,p in ipairs(w) do\n                    if math.abs(p.x-q[1])<3 and math.abs(p.z-q[2])<3 then return false end\n                end\n            end\n            return true\n        end\n        local pick\n        for _,s in ipairs(sides) do if not st.used[s.n] and free(s) then pick=s break end end\n        if not pick then for _,s in ipairs(sides) do if not st.used[s.n] then pick=s break end end end\n        if pick then\n            st.used[pick.n]=true\n            local active=(k==1) or (st.baits>=k-1)\n            local entry={x=pick.x,z=pick.z,from=active and now or math.huge,to=now+60000,circle=true}\n            st.spots[k]={entry=entry,name=pick.n}\n            data.cmSafeArrows=data.cmSafeArrows or {}\n            table.insert(data.cmSafeArrows,entry)\n            if k==1 then TensorCore.addAlertText(3000,\"Bait puddle \"..pick.n,1,2,true,75) end\n        end\n    end\nelseif st and now-st.last<30000 then\n    -- Burning Pillar: two AoEs per bait; group them\n    if now-st.lastBait>1500 then\n        st.baits=st.baits+1\n        local k=st.baits\n        local endT=math.floor(e.startTime+e.duration*1000)\n        local cur=st.spots[k]\n        if cur then cur.entry.to=endT end\n        local nxt=st.spots[k+1]\n        if nxt then\n            nxt.entry.from=endT\n            TensorCore.addAlertText(3000,\"Next puddle \"..nxt.name,1,2,true,75)\n        end\n        if k==4 then\n            -- after the last puddle: stack tight in the middle, then spread to your true-north corner for the chains\n            local me=TensorCore.mGetPlayer()\n            local dx,dz,lab\n            if TensorCore.isTank(me) then dx,dz,lab=-14,-14,\"north-west\"\n            elseif TensorCore.isHealer(me) then dx,dz,lab=14,14,\"south-east\"\n            elseif TensorCore.isMelee(me,true) then dx,dz,lab=-14,14,\"south-west\"\n            else dx,dz,lab=14,-14,\"north-east\" end\n            data.cmSafeArrows=data.cmSafeArrows or {}\n            table.insert(data.cmSafeArrows,{x=cx,z=cz,from=endT,to=endT+4200,circle=true})\n            table.insert(data.cmSafeArrows,{x=cx+dx,z=cz+dz,from=endT+4200,to=endT+12000,circle=true})\n            st.corner=lab\n            TensorCore.addAlertText(3000,\"Then stack middle, then \"..lab..\" for chains\",1,2,true,75)\n            data.cmSpk=nil\n        end\n    end\n    st.lastBait=now\nend\nself.used=true",
						conditions = 
						{
							
							{
								"384b0785-742b-447f-ab96-ca674ea31d53",
								true,
							},
							
							{
								"088f20c2-afa0-8fe3-be71-00f2f14144b1",
								true,
							},
						},
						name = "Pick and lock bait spots",
						uuid = "096be7b4-aa05-7846-b790-11e4f4ec6a1f",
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
						conditionLua = "local id=eventArgs.aoeID\nreturn Player.localmapid==1317 and (id==45488 or (id==45527 and data.cmSpk~=nil))",
						dequeueIfLuaFalse = true,
						name = "Duty and spark/pillar AoE",
						uuid = "088f20c2-afa0-8fe3-be71-00f2f14144b1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "384b0785-742b-447f-ab96-ca674ea31d53",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "CM Pari Impassioned Sparks bait spots",
			uuid = "14af3993-8b91-6d0c-a1e5-bb531c37b14c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Pari",
			uuid = "f11fbfe6-0817-0bf5-9b6b-e8ab179a80ab",
		},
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
						actionLua = "-- Pari's Curse (BossMod ParisCurseStackSpread): Curse of Solitude 4615 = 15y spread, Companionship 4616 = 15y stack (2).\n-- The statuses are not delivered as buff events, so read them once when Charming Baubles finishes (~24.9 s before Fire Powder).\nlocal me=TensorCore.mGetPlayer()\nlocal red=TensorCore.getStaticDrawer(0x503333FF,2,0,2)\nlocal green=TensorCore.getStaticDrawer(0x5033FF33,2,0,2)\nlocal list={}\nlocal party=TensorCore.getEntityGroupList(\"Party\")\nif party then for _,e in pairs(party) do if type(e)==\"table\" and e.id then list[e.id]=e end end end\nlist[me.id]=me\nlocal mine\nfor id,e in pairs(list) do\n local b=TensorCore.getBuff(id,4615)\n local stack=false\n if not b then b=TensorCore.getBuff(id,4616);stack=b~=nil end\n if b then\n  local ms=(b.duration and b.duration>1) and b.duration*1000 or 24850\n  ;(stack and green or red):addTimedCircleOnEnt(ms,id,15,0,false,true)\n  if id==me.id then mine=stack and \"Stack with a partner\" or \"Spread\" end\n end\nend\nif TensorCore.hasBuff(me.id,4617) then mine=(mine and mine..\" - \" or \"\")..\"Fire curse: stand in the ice cross\" end\nif mine then TensorCore.addAlertText(4000,mine,1,2,true,75) end\nself.used=true",
						conditions = 
						{
							
							{
								"4d350d8f-ed6c-c6b5-be94-79edffe97575",
								true,
							},
							
							{
								"de9f94b0-b503-f003-8a6e-28c01bfc8e58",
								true,
							},
						},
						name = "Draw curse stack and spread",
						uuid = "01e2344b-6e5f-07fb-b596-11bde47c1701",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1317 and eventArgs.spellID==45503",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "4d350d8f-ed6c-c6b5-be94-79edffe97575",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 45503,
						name = "Mechanic ID",
						uuid = "de9f94b0-b503-f003-8a6e-28c01bfc8e58",
						version = 3,
					},
				},
			},
			displayPath = "Pari",
			eventType = 2,
			name = "CM Pari's Curse stack/spread",
			uuid = "49c39cdc-c7cf-480c-a7a8-a7633428b0d9",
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
						actionLua = "local R=data.cmWheelR\nif not R then self.used=true return end\nlocal now=Now()\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal live={}\nfor _,r in pairs(R) do\n if now<r.endAt+2600 then live[#live+1]=r end\nend\nif #live==0 then self.used=true return end\nlocal channel=Argus2.getNextUnusedChannel(true)\nif channel==1 then channel=Argus2.getNextUnusedChannel(true) end\nif not channel or channel<=1 then self.used=true return end\nlocal flags=Argus2.RenderFlags\nlocal baseFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUSION_BASE\nlocal maskFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUDE\nlocal y=p.pos.y\nlocal safe=TensorCore.getStaticDrawer(0x5000FF00,1,channel,baseFlags)\nlocal mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,channel,maskFlags)\n-- Pari's square: x -780..-740, z -825..-785 (corner flames sit at +-10 from the centre -760,-805)\nsafe:addRect(-760,y,-825,40,40,0,false,baseFlags)\nlocal rot=data.cmWheelRot or {}\nfor _,r in ipairs(live) do\n -- the 40 x 4 rect from each flame hits when its cast ends (the 180 degree cone follows about 2.2 s later)\n if now<r.endAt+300 then mask:addRect(r.x,y,r.z,40,4,r.h,false,maskFlags) end\n -- BossMod WheelOfFireflight: cone centre = the rect's cast rotation +-90 degrees, 40 long, 180 degrees wide\n local rt=rot[r.id]\n if rt then mask:addCone(r.x,y,r.z,40,math.pi,r.h+rt,false,maskFlags) end\nend\n-- Scattered Kindling: a 6 y spread circle on every party member (hits with the cones)\nlocal ke=data.cmKindleEnd\nif ke and now<ke then\n for _,m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if m.pos then mask:addCircle(m.pos.x,y,m.pos.z,6,false,maskFlags) end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"5e8a8db7-e2fe-3e66-a944-95347dfb6324",
								true,
							},
							
							{
								"06861666-17b6-d561-a289-881a91cc760c",
								true,
							},
						},
						name = "Carve Wheel of Fireflight rects, cones and spreads from the arena",
						uuid = "f03affbf-238d-f8e9-a280-470fb6007255",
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
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1317,
						name = "Map 1317",
						uuid = "5e8a8db7-e2fe-3e66-a944-95347dfb6324",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local R=data.cmWheelR\nif not R then return false end\nlocal now=Now()\nfor _,r in pairs(R) do\n if now<r.endAt+2600 then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Wheel of Fireflight active",
						uuid = "06861666-17b6-d561-a289-881a91cc760c",
						version = 3,
					},
				},
			},
			displayPath = "Pari",
			eventType = 12,
			name = "CM Pari Wheel of Fireflight safe area",
			timeout = 1,
			uuid = "dbb90035-fd34-04f7-8581-541cc714c0e7",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
		"Fight Timer",
	},
}



return tbl