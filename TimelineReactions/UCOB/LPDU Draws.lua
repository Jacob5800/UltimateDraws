local tbl = 
{
	[2] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5beca012-20ed-f9b0-a059-f8ee9d4fedee",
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
							actionLua = "local now=Now()\nlocal s=data.ucobOpeningPlummet\nif not s or now-s.started>20000 then s={started=now,nextSearch=0} data.ucobOpeningPlummet=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==1482 then s.boss=e.id boss=e break end\n end\nend\nif boss and boss.targetid and boss.targetid~=0 and boss.targetid~=boss.id then\n local target=TensorCore.mGetEntity(boss.targetid)\n if not target then self.used=true return end\n local drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\n drawer:addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							name = "Opening Plummet actual target cone",
							uuid = "af1dbe83-2b8d-37e2-a35a-b3fcfc60bd98",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] P1 Opening Plummet - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1,
				timerStartOffset = -7,
				uuid = "03689d3f-e68d-64db-9311-7e8c069e27fd",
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
							actionLua = "local s=data.ucobOpeningPlummet\nif not s then s={started=Now()} data.ucobOpeningPlummet=s end\ns.hit=true\nself.used=true",
							conditions = 
							{
								
								{
									"c52acbde-5c49-3560-b1cf-b240e4cb2ae9",
									true,
								},
							},
							name = "Opening Plummet cone hit cleanup",
							uuid = "b14af867-12f0-7b1d-ac99-02361728ec4f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9896,
							},
							uuid = "c52acbde-5c49-3560-b1cf-b240e4cb2ae9",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "Opening Plummet cone hit cleanup",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 2,
				timerStartOffset = -7,
				uuid = "0dffd3de-2f70-a38f-a54a-ec70e9ec1e43",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif p and eventArgs.entityID==p.id then\n if eventArgs.markerID==117 then data.ucobOwnFireball={started=Now(),expires=Now()+9500}\n elseif eventArgs.markerID==118 then data.ucobOwnHatchPending=Now()+15000 end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"fdc3f9e7-e611-17b2-a223-8c1e49b5c4e5",
									true,
								},
							},
							name = "P1 Fireball - Personal marker tracking",
							uuid = "0ccdb5a0-e6b5-97f7-b15b-42f2ed7b8055",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							markerIDList = 
							{
								117,
								118,
							},
							name = "Fireball or Hatch",
							uuid = "fdc3f9e7-e611-17b2-a223-8c1e49b5c4e5",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] P1 Fireball - Personal marker tracking",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 205,
				timerStartOffset = -7,
				uuid = "e1684d87-7da0-f725-acef-c33fd356ed29",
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
							actionLua = "if eventArgs.entityContentID==1482 then data.ucobLHActualTwin=eventArgs.entityID end\nlocal p=TensorCore.mGetPlayer()\nif p then\n for _,id in ipairs(eventArgs.hitTargets or {}) do\n  if id==p.id then\n   if eventArgs.spellID==9903 then data.ucobOwnHatchPending=nil\n   elseif eventArgs.spellID==9900 then data.ucobOwnFireball=nil end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"53cc9a2a-8c07-ca7c-9bd6-74957fd45bee",
									true,
								},
							},
							name = "P1 Fireball - Hatch and stack resolution",
							uuid = "b4926a61-4732-07fc-8c21-aa3163fb288d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9900,
								9903,
							},
							uuid = "53cc9a2a-8c07-ca7c-9bd6-74957fd45bee",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] P1 Fireball - Hatch and stack resolution",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 205,
				timerStartOffset = -7,
				uuid = "da177695-a468-0ca7-85e8-73a30aea47db",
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
							actionLua = "data.ucobLHActualTwin=eventArgs.entityID\nif eventArgs.castPosX==nil or eventArgs.castPosZ==nil then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobLiquidAlert\nif not s or now-s.last>2500 then s={count=0,last=now,puddles={},own=false,bait=false};data.ucobLiquidAlert=s end\nif now-s.last<150 and s.count>0 then self.used=true return end\ns.count=s.count+1;s.last=now\ns.puddles[#s.puddles+1]={x=eventArgs.castPosX,z=eventArgs.castPosZ,expires=now+30000}\nlocal p=TensorCore.mGetPlayer()\nlocal d2=p and ((p.pos.x-eventArgs.castPosX)^2+(p.pos.z-eventArgs.castPosZ)^2) or 1e9\nif d2<36 then s.own=true end\nif s.count==1 and d2<9 then s.bait=true end\nif s.bait then\n if s.count==1 then TensorCore.addAlertText(4000, 'Liquid Hell, keep moving', 1, 2, true, 75)\n elseif s.count==5 then TensorCore.addAlertText(3000, 'Last puddle, move clear', 1, 2, true, 75) end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"c94dea24-611a-b610-a902-f381ecc6192f",
									true,
								},
							},
							name = "Liquid Hell - L4 volley alerts and tracking",
							uuid = "2530d4d0-a643-5819-ac3a-7897c594803f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9901,
							},
							uuid = "c94dea24-611a-b610-a902-f381ecc6192f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] Liquid Hell - L4 volley alerts and tracking",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1230,
				timerStartOffset = -7,
				uuid = "c9970f64-34db-2a0a-86a3-fac208cada2c",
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
							actionLua = "local transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal s=data.ucobOwnFireball\nlocal p=TensorCore.mGetPlayer()\nif not s or not p or Now()>=s.expires or Now()-s.started<2000 then self.used=true return end\nif data.ucobOwnHatchPending and Now()<data.ucobOwnHatchPending then self.used=true return end\nfor _,index in ipairs({22,27,31,36}) do\n local hatch=data['ucobMultiHatch'..index]\n local pair=hatch and hatch.assignments and hatch.assignments[p.id]\n if hatch and Now()-hatch.started<25000 and pair and pair.target==p.id and pair.phase==0 then self.used=true return end\nend\nlocal lh=data.ucobLiquidAlert\nif lh and lh.own and Now()-lh.last<6500 and lh.count<5 then self.used=true return end\nlocal b=TensorCore.mGetEntity(p.targetid)\nif not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then self.used=true return end\nlocal dest={x=b.pos.x-math.sin(b.pos.h)*4,y=b.pos.y,z=b.pos.z-math.cos(b.pos.h)*4}\nif lh then\n for _,q in ipairs(lh.puddles) do\n  if Now()<q.expires and (dest.x-q.x)^2+(dest.z-q.z)^2<36 then self.used=true return end\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 Fireball - Delayed personal regroup arrow",
							uuid = "4fb877f7-5e51-90a4-b310-b115cc4d5d28",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] P1 Fireball - Delayed personal regroup arrow",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 205,
				timerStartOffset = -7,
				uuid = "c2d98204-bde2-5ad4-835c-5852f02d1afc",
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
							actionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nlocal dive=false\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then seq={9916,9915}\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) then seq={9916,9917}\nelseif t:find(\"Take fire, O hallowed moon\",1,true) then seq={9917,9916}\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) then seq={9917,9915}\nelseif t:find(\"From on high I descend, the hallowed moon to call\",1,true) then seq={9918,9916}\nelseif t:find(\"From on high I descend, the iron path to walk\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the iron path to call\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916,9920}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918,9920}\nelseif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918}\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nend\nif t:find(\"Fleeting light! 'Neath the red moon, scorch you the earth\",1,true) then seq={9921,9917};dive=true\nelseif t:find(\"Fleeting light! Amid a rain of stars, exalt you the red moon\",1,true) then seq={9920,9921};dive=true end\nif seq then\n data.ucobP1LHEnded=true\n local previous=data.ucobBeamTiming\n if not previous or previous.text~=t or Now()>=previous.expires then\n  data.ucobBeamTiming={seq=seq,step=1,text=t,dive=dive,nextAt=Now()+(dive and 14300 or 5100),expires=Now()+20000}\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"06017892-8f7d-525f-9b57-fc9925869ced",
									true,
								},
							},
							name = "Thermionic Beam - Quote timer capture",
							uuid = "afe96595-8a72-a5cc-af91-70858145767b",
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
							conditionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nreturn t:find(\"O hallowed moon\",1,true)~=nil or t:find(\"Take fire\",1,true)~=nil or t:find(\"Blazing path\",1,true)~=nil or t:find(\"From on high\",1,true)~=nil or t:find(\"From hallowed moon\",1,true)~=nil or t:find(\"Unbending iron\",1,true)~=nil or t:find(\"Fleeting light!\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Relevant Nael quote",
							uuid = "06017892-8f7d-525f-9b57-fc9925869ced",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] Thermionic Beam - Quote timer capture",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = 190,
				uuid = "d47f8702-dc12-5e1b-89c6-f50d313cc944",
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
							actionLua = "local s=data.ucobBeamTiming\nif s and Now()<s.expires and s.seq[s.step]==eventArgs.spellID then\n s.step=s.step+1;s.nextAt=Now()+(s.dive and 2300 or 3100);s.timerStep=nil\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0f3671b8-472b-2f3f-bf06-bdc046f9846d",
									true,
								},
							},
							name = "Thermionic Beam - Damage resolution",
							uuid = "14b12733-1279-f12a-b211-548e6ddff2df",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
								9920,
								9921,
							},
							uuid = "0f3671b8-472b-2f3f-bf06-bdc046f9846d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] Thermionic Beam - Damage resolution",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1230,
				timerStartOffset = -7,
				uuid = "ae4ede69-3c69-6104-81ab-bdb70f7063dc",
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
							actionLua = "local pending=data.ucobBeamTiming\nif not pending or Now()>=pending.expires or pending.seq[pending.step]~=9917 or pending.timerStep==pending.step or Now()>=pending.nextAt then self.used=true return end\nif Now()<(pending.nextTimerCheck or 0) then self.used=true return end\npending.nextTimerCheck=Now()+100\nlocal s=data.ucobBeamTiming\nlocal p=TensorCore.mGetPlayer()\nlocal dives=data.ucobLPDUDives\nlocal order=p and dives and dives.order[p.id]\nif s and s.dive and dives and Now()<dives.expires and order and order>dives.locked then self.used=true return end\nif s and p and Now()<s.expires and s.seq[s.step]==9917 and s.timerStep~=s.step and Now()<s.nextAt then\n local id=p.id\n AnyoneCore.addWorldTextCountdown(s.nextAt-Now(),setmetatable({entityID=id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9)\n AnyoneCore.addTimedWorldTextOnEnt(s.nextAt-Now(),'Stack',id,0xFFFFFFFF,true,.8,2.5)\n if s.dive then TensorCore.addAlertText(3000, 'Stack now', 1, 2, true, 75) end\n s.timerStep=s.step\nend\nself.used=true",
							name = "Thermionic Beam - Personal continuous stack timer",
							uuid = "25885782-4aff-8811-8b76-8f81b14fb1e7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] Thermionic Beam - Personal continuous stack timer",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = 190,
				uuid = "81bc8b92-d6d3-d71c-87ad-f12f9847f156",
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
							actionLua = "local pending=data.ucobBeamTiming\nif not pending or Now()>=pending.expires or pending.seq[pending.step]~=9917 then self.used=true return end\nlocal s=data.ucobBeamTiming\nlocal p=TensorCore.mGetPlayer()\nlocal dives=data.ucobLPDUDives\nlocal order=p and dives and dives.order[p.id]\nif s and s.dive and dives and Now()<dives.expires and order and order>dives.locked then self.used=true return end\nif s and p and Now()<s.expires and s.seq[s.step]==9917 then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.6),2)\n d:addCircle(p.pos.x,p.pos.y,p.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							name = "Thermionic Beam - Green stack circle until hit",
							uuid = "b7142af0-7f13-ef63-a6b5-caa94462b93d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] Thermionic Beam - Green stack circle until hit",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = 190,
				uuid = "56278f1d-f2ae-2d6a-b466-74c36e7b79e2",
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
							actionLua = "local s=data.ucobPersonalTwister\nif not s then self.used=true return end\nlocal now=Now()\nif now>=s.deadline then data.ucobPersonalTwister=nil self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then data.ucobPersonalTwister=nil self.used=true return end\nlocal x,y=RenderManager:WorldToScreen({x=p.pos.x,y=p.pos.y+2.3,z=p.pos.z},true)\nif not x or not y then self.used=true return end\nlocal width,height=GUI:GetScreenSize()\nGUI:SetNextWindowPos(0,0,GUI.SetCond_Always)\nGUI:SetNextWindowSize(width,height,GUI.SetCond_Always)\nGUI:PushStyleColor(GUI.Col_WindowBg,0,0,0,0)\nlocal flags=GUI.WindowFlags_NoTitleBar+GUI.WindowFlags_NoResize+GUI.WindowFlags_NoMove+GUI.WindowFlags_NoScrollbar+GUI.WindowFlags_NoSavedSettings+GUI.WindowFlags_NoInputs+GUI.WindowFlags_NoFocusOnAppearing\nif GUI:Begin('##UCOBPersonalTwisterTimer',true,flags) then\n GUI:SetWindowFontScale(1.8)\n local text=string.format('Twister %.1f',math.max(0,(s.deadline-now)/1000))\n local w,h=GUI:CalcTextSize(text)\n GUI:AddRectFilled(x-w/2-4,y-h/2-2,x+w/2+4,y+h/2+2,0xA0000000,4)\n GUI:AddText(x-w/2,y-h/2,0xFFFFFFFF,text)\n GUI:SetWindowFontScale(1)\nend\nGUI:End();GUI:PopStyleColor();self.used=true",
							name = "Personal moving Twister countdown",
							uuid = "407874ae-76b2-876d-8124-3aa2e821c2f0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 13,
				loop = true,
				mechanicTime = 7,
				name = "Personal moving Twister countdown",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = -7,
				uuid = "a94f9d16-f251-17ce-b1c2-c2ccf5b6b28f",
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
							actionLua = "local timer = data.ucobPersonalTwister\nif timer and timer.uuid then AnyoneCore.removeTimedWorldText(timer.uuid) end\ndata.ucobPersonalTwister = nil\ndata.ucobDoomCWSpoken=nil\nself.used=true",
							name = "Personal Twister and first clockwise reset",
							uuid = "1ed0772c-a9eb-ece7-9ed2-453e31c405bc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 9,
				loop = true,
				mechanicTime = 7,
				name = "Personal Twister and first clockwise reset",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1500,
				timerStartOffset = -7,
				uuid = "92c42a57-5b14-38cc-8f34-4d0b09b7c9c8",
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
							actionLua = "local timer = data.ucobPersonalTwister\nif timer and timer.uuid then AnyoneCore.removeTimedWorldText(timer.uuid) end\ndata.ucobPersonalTwister = nil\nself.used=true",
							name = "Personal Twister death cleanup",
							uuid = "8fb34261-80c3-019e-8805-1d4022e0aab6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 10,
				loop = true,
				mechanicTime = 7,
				name = "Personal Twister death cleanup",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = -7,
				uuid = "aa35adcf-e817-9771-a62b-ef174abe85f3",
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
							actionLua = "local timer = data.ucobPersonalTwister\nif timer and timer.uuid then AnyoneCore.removeTimedWorldText(timer.uuid) end\ndata.ucobPersonalTwister = nil\nself.used=true",
							conditions = 
							{
								
								{
									"4e1978f4-558e-e167-bc57-3d4c8ccc3efe",
									true,
								},
							},
							name = "Personal Twister - Clear on resolution",
							uuid = "a3392426-973c-11a4-a653-f16b883f29c5",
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
							conditionLua = "local timer=data.ucobPersonalTwister\nreturn timer ~= nil and timer.source == eventArgs.entityID and (eventArgs.spellID == 9898 or eventArgs.spellID == 9906)",
							dequeueIfLuaFalse = true,
							name = "Personal Twister - Clear on resolution",
							uuid = "4e1978f4-558e-e167-bc57-3d4c8ccc3efe",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "Personal Twister - Clear on resolution",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = -7,
				uuid = "f4f7978b-7bd4-a6b8-8835-29f001c268fb",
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
							actionLua = "local s=data.ucobLiquidAlert\nlocal list=s and s.puddles\nif not list or #list==0 then self.used=true return end\nlocal now=Now()\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.45,.1,.35),2)\nfor i=1,#list do\n local q=list[i]\n if now<q.expires-16000 then d:addCircle(q.x,p.pos.y,q.z,6,false,f) end\nend\nif s.count<5 and now-s.last<1300 then\n local R=AnyoneCore and AnyoneCore.Roster\n local b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n if R and R.current() and R.isReady() and b then\n  local best,bd\n  for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n   local e=R.entOf(slot)\n   if e and e.hp.current>0 then\n    local dd=(e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2\n    if not bd or dd>bd then best,bd=e,dd end\n   end\n  end\n  if best then\n   local pd=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.9,.1,.3),2)\n   pd:addCircle(best.pos.x,best.pos.y,best.pos.z,6,false,f)\n   if s.previewStep~=s.count then\n    s.previewStep=s.count\n    AnyoneCore.addTimedWorldTextOnEnt(math.max(200,s.last+1150-now),'Next puddle',best.id,0xFFFFFFFF,true,.8,2.5)\n   end\n  end\n end\nend\nself.used=true",
							name = "Liquid Hell - Puddles and preview",
							uuid = "8f00ea03-fc07-f78a-a8f5-bb3540a1c592",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] P1 Liquid Hell - Puddle outlines and next puddle preview",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 893,
				timerStartOffset = -7,
				uuid = "f224df3d-61ce-2294-9569-a642de672b87",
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
							actionLua = "-- Twintania left the arena (P1 over): the Liquid Hell puddle outlines must not outlive the phase.\nlocal s=data.ucobLiquidAlert\nif s then s.puddles={} s.count=5 s.last=0 end\nself.used=true",
							conditions = 
							{
								
								{
									"edb0edc9-8d1b-4094-9733-dfae34d3a94e",
									true,
								},
							},
							name = "Clear Liquid Hell puddles",
							uuid = "c9d76858-df9b-43e1-ae02-aed37bfdefd3",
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
							conditionLua = "return not not (eventArgs.entityContentID==1482 and eventArgs.wasTargetable==true and eventArgs.isTargetable==false)",
							dequeueIfLuaFalse = true,
							name = "Twintania became untargetable",
							uuid = "edb0edc9-8d1b-4094-9733-dfae34d3a94e",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 7,
				name = "[LPDU] P1 Liquid Hell - Clear puddles when Twintania leaves",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 323,
				timerStartOffset = 23,
				uuid = "99dbd632-1637-4106-90ad-f3f88f20beb1",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R then TensorCore.timelineLogToFile('[LPDU Roster] AnyoneCore.Roster unavailable\\n');self.used=true;return end\nlocal cur=R.current()\nlocal n=0\nlocal list={}\nif cur and cur.members then for id,slot in pairs(cur.members) do n=n+1;list[#list+1]=tostring(slot)..'='..tostring(cur.names and cur.names[id] or '?')..'('..tostring(cur.jobs and cur.jobs[id] or '?')..')' end end\ntable.sort(list)\nTensorCore.timelineLogToFile(string.format('[LPDU Roster] current=%s confirmed=%s members=%d mySlot=%s ready=%s | %s\\n',tostring(not not cur),tostring(cur and cur.confirmed),n,tostring(R.mySlot()),tostring(R.isReady()),table.concat(list,' ')))\nlocal acr='unknown'\nlocal ok,qt=pcall(TensorCore.API.TensorACR.getQuickToggles)\nif ok and qt then for _,q in ipairs(qt) do local m=q.var and tostring(q.var):match('^ACR_([^_]+)_') if m then acr=m break end end end\nTensorCore.timelineLogToFile('[LPDU ACR] name='..acr..' version='..tostring(acr:match('%d+$') or '?')..'\\n')\nlocal function lst(f) local ok2,r=pcall(f) if ok2 and type(r)=='table' then return #r..': '..table.concat(r,' | ') end return 'nil' end\nTensorCore.timelineLogToFile('[LPDU Profiles] timeline='..lst(TensorCore.API.TensorReactions.getTimelineReactionProfileInheritedProfiles)..' general='..lst(TensorCore.API.TensorReactions.getGeneralReactionProfileInheritedProfiles)..'\\n')\nself.used=true\n",
							name = "Log roster state once",
							uuid = "384c49ed-7644-dd39-a8ee-15a181e7a4f7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 7,
				name = "[LPDU UCOB] Log Party Roster state",
				throttleTime = 1000,
				timelineIndex = 2,
				timerEndOffset = 23,
				timerOffset = -7,
				timerStartOffset = -7,
				uuid = "7b954d79-e1af-9ae8-8fca-134627fcf4a8",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Draws",
				uuid = "e57ea1b6-f6f6-bc54-b91d-ad9767e2725d",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.pos then return end\nlocal store=AnyoneCore.Data\nif not store then self.used=true return end\nif store.ucobLetterUuids then for _,u in ipairs(store.ucobLetterUuids) do AnyoneCore.removeTimedWorldText(u) end end\nlocal ids={}\nlocal y=p.pos.y\nlocal r=24\nlocal L={{'N',0,-r},{'E',r,0},{'S',0,r},{'W',-r,0}}\nfor _,v in ipairs(L) do\n local u=AnyoneCore.addTimedWorldText(1500000,v[1],{x=v[2],y=y,z=v[3]},0xFFFFFFFF,false,3)\n if u then ids[#ids+1]=u end\nend\nstore.ucobLetterUuids=ids\nself.used=true",
							name = "Cardinal letters",
							uuid = "39447ee7-e6b5-8d19-a2b7-b888febe6926",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				mechanicTime = 7,
				name = "[LPDU Draw] N E S W arena letters",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 60,
				timerStartOffset = -7,
				uuid = "f3ad0a81-1f58-1d1b-9b9e-6046886332b7",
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
							actionLua = "local store=AnyoneCore.Data\nif store and store.ucobLetterUuids then\n for _,u in ipairs(store.ucobLetterUuids) do AnyoneCore.removeTimedWorldText(u) end\n store.ucobLetterUuids=nil\nend\nself.used=true",
							name = "Remove letters",
							uuid = "b1e955bb-ac15-c7b2-8652-8dbbcd7702fb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				eventType = 9,
				mechanicTime = 7,
				name = "[LPDU Draw] N E S W arena letters - Remove on wipe",
				timelineIndex = 2,
				uuid = "30deee9b-6d0a-76d6-aac0-052cbffb75bd",
				version = 2,
			},
		},
	},
	[3] = 
	{
		
		{
			data = 
			{
				name = "Draw Twister",
				uuid = "4e57691c-ef54-0d83-a12e-603e8fefc082",
				version = 2,
			},
			inheritedObjectUUID = "aed503d9-8dd9-f590-8042-6285dfbbd4bc",
			inheritedOverwrites = 
			{
				timerStartOffset = 5,
			},
		},
		
		{
			data = 
			{
				name = "Snapshot Twisters",
				uuid = "b9439da6-63db-b08a-89a8-6cd9cbd97219",
				version = 2,
			},
			inheritedObjectUUID = "cfe47b0c-5a09-7580-a603-c5e248ecdc5c",
			inheritedOverwrites = 
			{
				timerStartOffset = 5,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "cfecc2f6-322c-c4b3-b179-14f075328017",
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
							actionLua = "local duration = (eventArgs.channelTimeMax or 0) * 1000\nlocal player = TensorCore.mGetPlayer()\nif duration <= 0 or not player or not player.alive then return end\nlocal deadline = Now() + duration\nlocal old = data.ucobPersonalTwister\nif old and old.source == eventArgs.entityID and math.abs(old.deadline - deadline) <= 500 then\n self.used = true\n return\nend\nif old and old.uuid then AnyoneCore.removeTimedWorldText(old.uuid) end\nlocal uuid = AnyoneCore.addWorldTextCountdownOnEnt(duration, player.id, 0xFFFFFFFF, true, 1.8, 2.3, 0, \"Twister \")\nif uuid then data.ucobPersonalTwister = {source=eventArgs.entityID, deadline=deadline, uuid=uuid} end\nself.used = true",
							conditions = 
							{
								
								{
									"061da81f-c3ce-b8fc-8062-43f427472f9f",
									true,
								},
							},
							name = "[LPDU] P1 Twister countdown capture",
							uuid = "93ab18dc-7ddc-5904-ae67-4ea39ab18f53",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Twister or Twisting Dive",
							spellIDList = 
							{
								9898,
								9906,
							},
							uuid = "061da81f-c3ce-b8fc-8062-43f427472f9f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU] P1 Twister countdown capture",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 187,
				timerStartOffset = -13.10000038147,
				uuid = "dffcc928-6672-446f-8f15-1b7c0ed97075",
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
							actionLua = "local s=data.ucobTwisterAll\nif not s or s.called then return end\nif Now()>=s.endAt-2000 then\n s.called=true\n TensorCore.addAlertText(3000, 'Move for Twister', 1, 2, true, 75)\nend",
							name = "Move for Twister callout",
							uuid = "ee3a4b32-dd6f-26fa-91fb-1f1dc20e6be8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU] P1 Opening Twister - Move callout",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "6caae931-7934-70d3-a1bd-0fa9d062ef7c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Testing",
				uuid = "98178bec-c4fc-cd32-ba80-fdd1fb96ef5b",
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
							actionLua = "local duration=(eventArgs.channelTimeMax or 0)*1000\nif duration<=0 then return end\nlocal now=Now()\ndata.ucobOpeningTwisterDraw={previewUntil=eventArgs.spellID == 9898 and (now+duration+1000) or nil,acceptUntil=now+duration+3000,spots={}}\nself.used=true",
							conditions = 
							{
								
								{
									"e7b4191a-3715-3476-9deb-b1ef571d2a33",
									true,
								},
							},
							name = "[LPDU] Opening Twister - Start bait preview",
							uuid = "2f8233f5-2952-4cf9-9a24-40031f8a520a",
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
							conditionLua = "if eventArgs.entityContentID ~= 1482 then return false end\nif eventArgs.spellID == 9898 then return true end\nreturn eventArgs.spellID == 9906 and TensorReactions_CurrentTimer >= 532 and TensorReactions_CurrentTimer <= 541",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Opening Twister - Start bait preview",
							uuid = "e7b4191a-3715-3476-9deb-b1ef571d2a33",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Testing",
				eventType = 3,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU] Twister (all windows) - Start bait preview",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1100,
				timerStartOffset = -4,
				uuid = "0cb8b195-838c-8a27-bcd4-16cf7bedc0b2",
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
							actionLua = "local s=data.ucobOpeningTwisterDraw\nlocal e=eventArgs\nif not s or not s.acceptUntil or Now()>=s.acceptUntil or not e.entityID or type(e.x)~=\"number\" or type(e.y)~=\"number\" or type(e.z)~=\"number\" then return end\ns.previewUntil=nil\ns.spots[e.entityID]={x=e.x,y=e.y,z=e.z,expires=Now()+4500}\nself.used=true",
							conditions = 
							{
								
								{
									"f0303c6a-9489-81b9-acf0-85c8a52a0b0d",
									true,
								},
							},
							name = "[LPDU] Opening Twister - Actual ground positions",
							uuid = "173e22a7-47d9-72c9-93c8-472d25be2fea",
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
							conditionLua = "local e=eventArgs\nreturn e.entityContentID==2001168 and e.keyID==2001168 and e.type==7 and e.flags==5 and e.state==4",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Opening Twister - Actual ground positions",
							uuid = "f0303c6a-9489-81b9-acf0-85c8a52a0b0d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Testing",
				eventType = 29,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU] Twister (all windows) - Actual ground positions",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1100,
				timerStartOffset = -2,
				uuid = "95293fb4-8b64-0ef2-9f81-b644583c5513",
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
							actionLua = "local s=data.ucobOpeningTwisterDraw\nif not s then return end\nlocal now=Now()\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nlocal active=false\nif s.previewUntil and now<s.previewUntil then\n active=true\n -- This is the current bait position, before the server confirms a spawn.\n local player=TensorCore.mGetPlayer()\n if player and player.alive and player.pos then\n  local p=player.pos\n  TensorCore.getStaticDrawer(0x507080FF,2):addCircle(p.x,p.y,p.z,1.25,false,flags)\n end\nend\nif next(s.spots) then\n local drawer=TensorCore.getStaticDrawer(0x750000FF,2)\n for id,spot in pairs(s.spots) do\n  if now<spot.expires then\n   active=true\n   drawer:addCircle(spot.x,spot.y,spot.z,1.25,false,flags)\n  else\n   s.spots[id]=nil\n  end\n end\nend\nif not active and (not s.acceptUntil or now>=s.acceptUntil) then data.ucobOpeningTwisterDraw=nil end\nself.used=true",
							name = "[LPDU] Opening Twister - Bait and locked circles",
							uuid = "377b04d6-8378-72a4-8297-e32114daa699",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Testing",
				eventType = 12,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU] Twister (all windows) - Bait and locked circles",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1100,
				timerStartOffset = -4,
				uuid = "ba7db753-59e1-e4eb-af37-bdff39417414",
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
							actionLua = "local s=data.ucobOpeningTwisterDraw\nlocal entity=TensorCore.mGetEntity(eventArgs.entityID)\nlocal pos=entity and entity.pos\nif not s or not pos then return end\nfor id,spot in pairs(s.spots) do\n if (spot.x-pos.x)^2+(spot.z-pos.z)^2<=0.25^2 then s.spots[id]=nil; break end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"240c48ac-2c9c-a133-ace0-bbc559ea3844",
									true,
								},
							},
							name = "[LPDU] Opening Twister - Remove triggered circle",
							uuid = "b0cf86b4-e6a0-f288-b782-494d11385e60",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9899",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Opening Twister - Remove triggered circle",
							uuid = "240c48ac-2c9c-a133-ace0-bbc559ea3844",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Testing",
				eventType = 2,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU] Twister (all windows) - Remove triggered circle",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1100,
				timerStartOffset = -2,
				uuid = "2f7e0a1d-09a4-9fa1-82ec-bbe97f1bdd7f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Draws",
				uuid = "0f5c3127-e565-f5a3-85dd-8b3146bebac6",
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
							actionLua = "local ms=math.max(500,math.floor((eventArgs.channelTimeMax or 3)*1000))\ndata.ucobTwisterAll={endAt=Now()+ms,pos={}}\nself.used=true",
							conditions = 
							{
								
								{
									"c8b9e328-2d5c-37d4-870f-9b414b6fa005",
									true,
								},
							},
							name = "Start Twister draw",
							uuid = "2110443c-5126-eeac-8a6b-ca4040c3c475",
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
							conditionLua = "return eventArgs.spellID == 9898",
							dequeueIfLuaFalse = true,
							name = "Twister channel",
							uuid = "c8b9e328-2d5c-37d4-870f-9b414b6fa005",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU Draw] Twister - Capture cast (all windows)",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1100,
				timerStartOffset = -13,
				uuid = "04a6f8f3-81c0-5401-ad7a-80b6d52ba54f",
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
							actionLua = "local s=data.ucobTwisterAll\nif not s then return end\nlocal now=Now()\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n-- Preview: yellow under everyone until the cast ends\nif now<s.endAt then\n local R=AnyoneCore and AnyoneCore.Roster\n if not R or not R.current() or not R.isReady() then return end\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.9,.8,.1,.4),2)\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,flag) end\n end\n return\nend\n-- Dropped: red on the real twister objects (they spawn ~0.2s after the cast, where players actually stood)\ns.dropAt=s.dropAt or now\nif now>=s.dropAt+6000 then data.ucobTwisterAll=nil return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.15,.15,.55),2)\nfor _,e in pairs(TensorCore.entityList('contentid=2001168') or {}) do\n if e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,flag) end\nend",
							name = "Draw Twister circles",
							uuid = "988f113f-4d02-e97f-bfce-69b9dd1b978f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				eventType = 12,
				loop = true,
				mechanicTime = 13.1,
				name = "[LPDU Draw] Twister - Pre-draw and dropped location",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1100,
				timerStartOffset = -13,
				uuid = "a94d8274-8c85-d23c-bf54-64cacb1f6174",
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
							actionLua = "local b=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nb[9942]={label='Gigaflare', source='UCOB Reactions (EU Ultimate)'}\nself.used=true",
							conditions = 
							{
								
								{
									"5f5f4ae6-07bc-1880-a188-f21411b35264",
									true,
								},
							},
							name = "Blacklist Gigaflare",
							uuid = "b771a761-740d-061d-a868-634cb5b7eaba",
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
							conditionLua = "local S=MoogleTelegraphs and MoogleTelegraphs.Settings\nlocal b=S and S.aoeIDUserBlacklist\nif type(b)~='table' then return false end\nlocal e=b[9942]\nreturn not (type(e)=='table' and e.label=='Gigaflare' and e.source=='UCOB Reactions (EU Ultimate)')",
							name = "Gigaflare entry missing",
							uuid = "5f5f4ae6-07bc-1880-a188-f21411b35264",
							version = 3,
						},
					},
				},
				mechanicTime = 13.1,
				name = "[Utility] UCOB Moogle Telegraphs blacklist",
				throttleTime = 5000,
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 20,
				timerStartOffset = -12,
				uuid = "774214ea-226a-7624-a309-889e2a16413a",
				version = 2,
			},
		},
	},
	[4] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "4ce66016-66cc-a110-8875-0728f405360a",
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
							actionLua = "data.ucobFirstFireball={target=eventArgs.entityID,expires=Now()+9000}\nself.used=true",
							conditions = 
							{
								
								{
									"9f10bb18-12cc-5429-aec5-a359eeab499d",
									true,
								},
							},
							uuid = "d8f2e911-5a1a-7b02-bfc2-3bb8884382bb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 117,
							uuid = "9f10bb18-12cc-5429-aec5-a359eeab499d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 16.3,
				name = "First Fireball marked player capture",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "8207049f-0e17-df86-a18f-a477b55bbc39",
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
							actionLua = "data.ucobFirstFireball=nil\nself.used=true",
							conditions = 
							{
								
								{
									"7a30a48f-4eed-0aed-9d64-d8564b1d3f0b",
									true,
								},
							},
							uuid = "6df82007-0b0f-a697-a7dd-b4cb7d5dba59",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9900,
							},
							uuid = "7a30a48f-4eed-0aed-9d64-d8564b1d3f0b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 16.3,
				name = "First Fireball guidance hit cleanup",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 2,
				timerStartOffset = -8,
				uuid = "9500d17f-6445-5397-a6df-959e5e00c842",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not R.isReady() or not s or Now()>=s.expires then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" and slot~=\"R1\" and slot~=\"R2\" then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest=target.pos\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							uuid = "60c69efe-92bb-87be-9b5a-d2421c26efb7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 16.3,
				name = "First Fireball DPS personal stack arrow",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 0.2,
				timerStartOffset = -4,
				uuid = "1fcc4b39-c6fb-8f7e-b74b-edc83378833c",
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
							alertPriority = 2,
							alertText = "1 healer in, 1 healer out",
							conditions = 
							{
								
								{
									"bb84d004-e7a2-0e85-b112-9b97cfcf38b4",
									true,
								},
							},
							uuid = "154db764-4146-0763-8dec-9ca74dc9a7bd",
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
							conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return false end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() then return false end\nlocal slot=R.mySlot()\nlocal choice=ucobSettings.LPDU_UCOB_FirstFireballHealer or \"Unassigned\"\nif choice~=\"Unassigned\" then return false end\nreturn slot==\"H1\" or slot==\"H2\"",
							name = "healer roster slots",
							uuid = "bb84d004-e7a2-0e85-b112-9b97cfcf38b4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 16.3,
				name = "[LPDU] First Fireball - Unassigned Healer Reminder",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1,
				timerStartOffset = -5,
				uuid = "f4e66e82-5712-6671-8ee7-c53e4720dd5e",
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
							alertPriority = 2,
							alertText = "Fireball: tanks stay out",
							conditions = 
							{
								
								{
									"adff3a99-a0a0-9349-9c31-c5561db91bcc",
									true,
								},
							},
							uuid = "0241b908-a0bc-6167-a1e4-defe1cd80a07",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() then return false end\nlocal slot=R.mySlot()\nreturn slot==\"T1\" or slot==\"T2\"",
							name = "tank roster slots",
							uuid = "adff3a99-a0a0-9349-9c31-c5561db91bcc",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 16.3,
				name = "First Fireball tank reminder",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1,
				timerStartOffset = -5,
				uuid = "b5166513-64cf-d60a-ae24-28d3b77b54bf",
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
							actionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif profileStore.values.LPDU_UCOB_GoldenExaflares ~= \"Subtractive\" then\n profileStore.values.LPDU_UCOB_GoldenExaflares = \"Exaflares\"\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal settings=rootSettings and rootSettings.values\nif not settings then return end\nif not data.ucobAssignmentGuiOptions then\n data.ucobAssignmentGuiOptions={healer={\"Unassigned\",\"In\",\"Out\"},tower={\"Unassigned\",\"Close\",\"Far\"}}\nend\nlocal options=data.ucobAssignmentGuiOptions\nlocal healer=settings.LPDU_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal slot=R and R.current() and R.mySlot() or nil\nlocal defaultTower=(slot==\"M1\" or slot==\"M2\") and \"Close\" or (slot==\"R1\" or slot==\"R2\") and \"Far\" or nil\noptions.tower[1]=defaultTower and (\"Auto: \"..defaultTower) or \"Auto (role)\"\nlocal tower=settings.LPDU_UCOB_BlackfireTower or \"Unassigned\"\nlocal hi=healer==\"In\" and 2 or healer==\"Out\" and 3 or 1\nlocal ti=tower==\"Close\" and 2 or tower==\"Far\" and 3 or 1\nlocal visible=GUI:Begin(\"[LPDU] UCOB - Assignments\",true,GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n if not data.ucobGoldenDrawModes then data.ucobGoldenDrawModes={\"Exaflares\",\"Subtractive\"} end\n local modes=data.ucobGoldenDrawModes\n local current=settings.LPDU_UCOB_GoldenExaflares==\"Subtractive\" and 2 or 1\n local mode=GUI:Combo(\"Golden exaflare draws\",current,modes)\n if modes[mode] then settings.LPDU_UCOB_GoldenExaflares=modes[mode] end\n if GUI:IsItemHovered() then\n  GUI:SetTooltip(\"Exaflares shows three upcoming blasts per lane. Subtractive shades the arena around imminent blasts.\")\n end\n settings.LPDU_UCOB_AutoTarget=GUI:Checkbox(\"Automatic targeting##UCOBAutoTarget\",settings.LPDU_UCOB_AutoTarget~=false)\n if GUI:IsItemHovered()then GUI:SetTooltip(\"Target attackable enemies at the existing phase/return windows. Automatically yields when the UCOB AutoSim profile owns targeting. This does not disable draws, assignments, potions or mitigation.\")end\n if (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then GUI:Text(\"Targeting managed by AutoSim\")end\n GUI:PushItemWidth(150)\n GUI:Text(\"P1 Healer Fireball - DPS targeted\")\n if GUI:IsItemHovered() then\n  GUI:SetTooltip(\"First Fireball only.\\nDPS targeted: use your chosen In/Out assignment.\\nHealer targeted: that healer goes in; the other stays out automatically.\\nUnassigned: agree which healer stays out.\\nBoth tanks stay out.\")\n end\n GUI:SameLine(255)\n local newH,changedH=GUI:Combo(\"##LPDUFirstFireballHealer\",hi,options.healer)\n if newH~=hi and options.healer[newH] then settings.LPDU_UCOB_FirstFireballHealer=options.healer[newH] end\n GUI:Text(\"P3 Blackfire DPS Tower\")\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Default: melee Close to Nael; ranged Far from Nael.\\nChoose Close/Far to override, or Auto to follow your roster role.\") end\n GUI:SameLine(255)\n local newT,changedT=GUI:Combo(\"##LPDUBlackfireTower\",ti,options.tower)\n if newT~=ti and options.tower[newT] then settings.LPDU_UCOB_BlackfireTower=newT==1 and \"Unassigned\" or options.tower[newT] end\n if GUI:CollapsingHeader(\"Potions##UCOBPotionsSection\") then\n settings.LPDU_UCOB_PotionsEnabled=GUI:Checkbox(\"Enable LPDU potion schedule##UCOBPots\",settings.LPDU_UCOB_PotionsEnabled~=false)\n if GUI:IsItemHovered() then local route=settings.LPDU_UCOB_PotionSecond or \"Late Nael\"\n local secondTimes={['Late Nael']='5:40.3 (340.3s)', ['Delayed Nael']='6:08.9 (368.9s)', ['Bahamut opener']='8:32.0 (512.0s)', ['After Blackfire']='9:51.3 (591.3s)'}\n local opener=settings.LPDU_UCOB_PotionOpener~=false and \"Opener: 0:03.3 (3.3s)\" or \"Opener: disabled\"\n local secondText=secondTimes[route] and (\"Second: \"..route..\" - \"..secondTimes[route]) or \"Second: disabled / manual\"\n GUI:SetTooltip(opener..\"\\n\"..secondText..\"\\nAdds opener: 14:05.8 (845.8s)\\nLate Golden: 22:46.6 (1366.6s)\\nSynced timeline times, not elapsed pull/replay time.\\nEach window lasts 3 seconds; normal weave rules apply.\\nUnavailable items or potion cooldown can skip a window.\\nDisable duplicate potion automation in your job profile.\") end\n settings.LPDU_UCOB_PotionOpener=GUI:Checkbox(\"Opener potion##UCOBPotOpener\",settings.LPDU_UCOB_PotionOpener~=false)\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Disable for a three-potion route. Default opener: timeline 3.3s.\") end\n if not data.ucobPotionSecondOptions then data.ucobPotionSecondOptions={\"Late Nael\",\"Delayed Nael\",\"Bahamut opener\",\"After Blackfire\",\"Disabled / manual\"} end\n local potOptions=data.ucobPotionSecondOptions\n local second=settings.LPDU_UCOB_PotionSecond or \"Late Nael\"\n local secondIndex=1\n for i=1,#potOptions do if potOptions[i]==second then secondIndex=i break end end\n GUI:Text(\"Second potion window\")\n GUI:SameLine(255)\n local newSecond=GUI:Combo(\"##UCOBSecondPotion\",secondIndex,potOptions)\n if newSecond~=secondIndex and potOptions[newSecond] then settings.LPDU_UCOB_PotionSecond=potOptions[newSecond] end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Alternatives, not extra potions.\\nLate Nael 340.3 / Delayed Nael 368.9 / Bahamut opener 512.0 / After Blackfire 591.3.\\nAdds opener 845.8 and Late Golden 1366.6 remain enabled.\\nTimes are synced timeline coordinates, not seconds since pull.\\nReal cooldown or missing items can cause a window to be skipped.\") end\n end\n GUI:PopItemWidth()\nend\nif profileStore.error then\n GUI:Text('Could not save preferences: '..profileStore.error)\n if GUI:Button('Retry saving preferences')then profileStore.failedContent=nil;profileStore.save()end\nend\nGUI:End();profileStore.save()\nself.used=true",
							name = "Assignment and potion settings",
							uuid = "a7689b1f-29f6-541f-a839-c69ff7957246",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 13,
				loop = true,
				mechanicTime = 16.3,
				name = "[LPDU] UCOB - Personal Assignment Settings",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1.2999999523163,
				timerStartOffset = -17,
				uuid = "2d4a308e-6ea4-77d9-9d6c-934086d7a583",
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
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Fireball: stack in",
							conditions = 
							{
								
								{
									"56c3e3d1-f56b-9e68-80e6-717940280ad8",
									true,
								},
							},
							uuid = "bb5c9efd-a0cc-38ec-b6d3-f17a22585d8f",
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
							conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return false end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not s or Now()>=s.expires then return false end\nlocal slot=R.mySlot()\nif slot~=\"H1\" and slot~=\"H2\" then return false end\nlocal choice=ucobSettings.LPDU_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal targetSlot=R.slotOf(s.target)\nlocal goIn=choice==\"In\"\nif targetSlot==\"H1\" or targetSlot==\"H2\" then goIn=targetSlot==slot end\nif choice==\"Unassigned\" and targetSlot~=\"H1\" and targetSlot~=\"H2\" then return false end\nreturn goIn==true",
							name = "Resolved Healer Assignment",
							uuid = "56c3e3d1-f56b-9e68-80e6-717940280ad8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 16.3,
				name = "[LPDU] First Fireball - Healer In Guidance",
				timeRange = true,
				timelineIndex = 4,
				timerStartOffset = -8,
				uuid = "383b86e3-8264-a48b-8fa9-1596916a8d54",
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
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Fireball: stay out",
							conditions = 
							{
								
								{
									"f42143cc-6f7b-c045-8913-020744b18d15",
									true,
								},
							},
							uuid = "197fa10a-a200-4e26-a87e-9e241322da80",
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
							conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return false end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not s or Now()>=s.expires then return false end\nlocal slot=R.mySlot()\nif slot~=\"H1\" and slot~=\"H2\" then return false end\nlocal choice=ucobSettings.LPDU_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal targetSlot=R.slotOf(s.target)\nlocal goIn=choice==\"In\"\nif targetSlot==\"H1\" or targetSlot==\"H2\" then goIn=targetSlot==slot end\nif choice==\"Unassigned\" and targetSlot~=\"H1\" and targetSlot~=\"H2\" then return false end\nreturn goIn==false",
							name = "Resolved Healer Assignment",
							uuid = "f42143cc-6f7b-c045-8913-020744b18d15",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 16.3,
				name = "[LPDU] First Fireball - Healer Out Guidance",
				timeRange = true,
				timelineIndex = 4,
				timerStartOffset = -8,
				uuid = "d76b3ce4-5b0d-392a-8865-62e8f09d4926",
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
							actionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not s or Now()>=s.expires then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"H1\" and slot~=\"H2\" then self.used=true return end\nlocal choice=ucobSettings.LPDU_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal targetSlot=R.slotOf(s.target)\nlocal goIn=choice==\"In\"\nif targetSlot==\"H1\" or targetSlot==\"H2\" then goIn=targetSlot==slot end\nif not goIn or not R.isReady() then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest=target.pos\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Healer Stack Arrow",
							uuid = "4b005849-f8c8-a4d5-a8bc-30e8406cf7ac",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 16.3,
				name = "[LPDU] First Fireball - Healer Stack Arrow",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 0.2,
				timerStartOffset = -8,
				uuid = "abb7fde8-e429-61e6-b355-671dcfde5ea5",
				version = 2,
			},
		},
	},
	[6] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "e37071e6-ae96-7cf1-ac57-3ec901e4bdc7",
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
							actionLua = "local key='ucobP1Plummet6'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "3cff94ba-a3d3-37d5-8479-125857b09380",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 27.6,
				name = "[LPDU] P1 Plummet 27.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 6,
				timerStartOffset = -3,
				uuid = "8610cde2-41d2-124e-84ea-4e705631c5bc",
				version = 2,
			},
		},
	},
	[7] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "cd1a3897-c0b0-a474-9272-1a754d230304",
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
							aType = "Alert",
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Liquid Hell, bait edge",
							conditions = 
							{
								
								{
									"d9bc3ec5-5a89-b3b1-a711-3c046917c2f4",
									true,
								},
							},
							uuid = "933c73c2-8ab4-535b-b2ee-a9b6d7e7a52e",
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
							conditionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nreturn isFarthest()",
							name = "Furthest living player only",
							uuid = "d9bc3ec5-5a89-b3b1-a711-3c046917c2f4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				mechanicTime = 32.8,
				name = "[LPDU] P1 Liquid Hell - L4 Edge Bait",
				timeRange = true,
				timelineIndex = 7,
				timerEndOffset = -1.7999999523163,
				timerStartOffset = -2.7999999523163,
				uuid = "a9f33fdf-bb56-6f11-aef5-2a1e049d1852",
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
							actionLua = "data.ucobTwisterPrev={endAt=Now()+(eventArgs.channelTimeMax or 1.7)*1000+250}\nself.used=true",
							conditions = 
							{
								
								{
									"9bfd9e55-57a5-bd5b-b3e0-32fb17643edb",
									true,
								},
							},
							name = "Start Twister preview",
							uuid = "1abeace4-6b6f-20aa-8c73-91f7d82067a7",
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
							conditionLua = "return eventArgs.spellID == 9898",
							dequeueIfLuaFalse = true,
							name = "Twister channel",
							uuid = "9bfd9e55-57a5-bd5b-b3e0-32fb17643edb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 32.8,
				name = "P1 Twister 32.8 - Capture channel",
				timeRange = true,
				timelineIndex = 7,
				timerEndOffset = 6,
				timerStartOffset = -3,
				uuid = "c8ffc6fa-02b0-3ee2-ad85-343ac491d2a7",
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
							actionLua = "local s=data.ucobTwisterPrev\nif not s then self.used=true return end\nif Now()>=s.endAt then data.ucobTwisterPrev=nil self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.9,.8,.1,.4),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw Twister circles under party",
							uuid = "444f577d-8c5b-39f2-bc07-4eb7d13c3e38",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 32.8,
				name = "P1 Twister 32.8 - Party circles",
				timeRange = true,
				timelineIndex = 7,
				timerEndOffset = 6,
				timerStartOffset = -3,
				uuid = "4feea258-d153-8f0a-9794-8acaac3457c2",
				version = 2,
			},
		},
	},
	[8] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "436bcd0e-2f3c-098d-98f0-f01ee81a908a",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn8 and isFarthest() then TensorCore.addAlertText(3000, 'Liquid Hell, bait edge', 1, 2, true, 75);data.ucobLHBaitWarn8=true end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "L4 first post-Fireball Liquid Hell edge bait",
							uuid = "ecfccc92-48f8-8ea9-b8c2-b5af1119d7d4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 36,
				name = "L4 first post-Fireball Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 8,
				timerEndOffset = -0.1,
				timerStartOffset = -5,
				uuid = "4ea4e63d-63ae-0993-8358-4bb83e866622",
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
							actionLua = "data.ucobFireballRadius = {target=eventArgs.entityID, expires=Now()+7500}\nself.used=true",
							conditions = 
							{
								
								{
									"bd168e11-a180-0c93-9514-dd27d1997bad",
									true,
								},
							},
							name = "Capture Fireball target",
							uuid = "b0c3aac2-947d-284c-9f7e-f056a0c2ef2c",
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
							conditionLua = "return eventArgs.markerID == 117",
							dequeueIfLuaFalse = true,
							name = "Fireball marker",
							uuid = "bd168e11-a180-0c93-9514-dd27d1997bad",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 36,
				name = "Fireball 36 - Capture stack target",
				timeRange = true,
				timelineIndex = 8,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "1c4a0b96-afbf-2820-be7a-1c6da9834086",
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
							actionLua = "local stack=data.ucobFireballRadius\nif not stack or Now()>=stack.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(stack.target)\nif not t or not t.alive or not t.pos then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.45),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nif not stack.called then\n stack.called=true\n local p=TensorCore.mGetPlayer()\n if p and p.id~=stack.target then TensorCore.addAlertText(3000, 'Stack', 1, 2, true, 75) end\nend\nself.used=true",
							name = "Green stack circle and Stack call",
							uuid = "29fb3f74-fdfc-cbfa-a45c-508f87069897",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 36,
				name = "Fireball 36 - Stack radius circle and callout",
				timeRange = true,
				timelineIndex = 8,
				timerEndOffset = 3,
				timerStartOffset = -9,
				uuid = "e85956ab-7886-3930-9eab-551d63c44d2d",
				version = 2,
			},
		},
	},
	[10] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "ed8b18a1-6b56-db89-9f3d-fa03c055978f",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn10 and isFarthest() then TensorCore.addAlertText(3000, 'Liquid Hell, bait edge', 1, 2, true, 75);data.ucobLHBaitWarn10=true end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "ac0cb3f0-15bf-f712-9212-a5efa2f16405",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 47.5,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 10,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "3c23edb3-a022-2d74-82bd-897b8bd9b1d7",
				version = 2,
			},
		},
	},
	[12] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c25ca508-d6a3-fdcf-82df-e5c9b4c9254a",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\ndata.ucobFirstIntercept=nil\nif not R or not R.current() or eventArgs.entityID~=R.idOf(\"R1\") then self.used=true return end\nlocal dest=nil\nlocal count=0\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 dest={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobFirstIntercept={dest=dest,expires=Now()+12000} end\nself.used=true",
							conditions = 
							{
								
								{
									"408611d3-e757-fefd-a421-30f1e5768443",
									true,
								},
							},
							name = "First Hatch ranged intercept capture",
							uuid = "377367d3-f55f-ceba-ae6d-45d0248ace7d",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertPriority = 2,
							alertTTS = true,
							alertText = "Ranged targeted, intercept",
							conditions = 
							{
								
								{
									"408611d3-e757-fefd-a421-30f1e5768443",
									true,
								},
								
								{
									"666e65b8-e98b-636b-9dfe-cc57a7ffd318",
									true,
								},
							},
							uuid = "5f65bfea-528e-ce91-b41c-16bc9b4bbb3b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "408611d3-e757-fefd-a421-30f1e5768443",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nreturn R and R.current() and R.mySlot()==\"R2\" and eventArgs.entityID==R.idOf(\"R1\")",
							dequeueIfLuaFalse = true,
							name = "Caster intercepts marked physical ranged",
							uuid = "666e65b8-e98b-636b-9dfe-cc57a7ffd318",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 56,
				name = "First Hatch ranged intercept capture",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "2d99be48-38b8-3339-98c9-f09bb4cc7153",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobFirstIntercept\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R2\" or not s or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "First Hatch caster personal intercept arrow",
							uuid = "9b737e08-f94b-97aa-abe2-d28647b99728",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 56,
				name = "First Hatch caster personal intercept arrow",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "7b871597-f702-60c6-9a6b-702fb32b2355",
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
							actionLua = "data.ucobFirstIntercept=nil\nself.used=true",
							conditions = 
							{
								
								{
									"a315ddeb-ba28-f5a2-b8ca-1da1a47629ca",
									true,
								},
							},
							name = "First Hatch intercept hit cleanup",
							uuid = "0ce4eb71-b38e-99fe-9e77-51fd349be762",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9903,
							},
							uuid = "a315ddeb-ba28-f5a2-b8ca-1da1a47629ca",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 56,
				name = "First Hatch intercept hit cleanup",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "e44d9a6d-d2fb-98d2-a8b5-8055d92d2ca9",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p or eventArgs.entityID~=p.id then self.used=true return end\ndata.ucobSingleHatch12=nil\n-- Keep the existing physical-ranged/caster interception assignment.\nif p.id==R.idOf(\"R1\") then self.used=true return end\nlocal count,link=0,nil\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 link={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobSingleHatch12={target=p.id,dest=link,ready=true,expires=Now()+12000} end\nself.used=true",
							conditions = 
							{
								
								{
									"0542b8c9-f9ec-c11f-812b-dc7583fc925e",
									true,
								},
							},
							name = "P1 First Hatch - Marked Player Neurolink Capture",
							uuid = "6685607b-10f1-89b9-b3ed-d56e37cd876e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "0542b8c9-f9ec-c11f-812b-dc7583fc925e",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 56,
				name = "[LPDU] P1 First Hatch - Marked Player Neurolink Capture",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "10078b64-17eb-ca07-b304-11a62a2834c6",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobSingleHatch12\nif not R or not R.current() or not R.isReady() or not p or not s or s.target~=p.id or not s.ready or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n d:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\nd:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 First Hatch - Marked Player Neurolink Arrow",
							uuid = "07dbc5e6-781e-cb0f-9cde-b0b3e6654148",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 56,
				name = "[LPDU] P1 First Hatch - Marked Player Neurolink Arrow",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "5d0d0484-efc7-16a8-bdb3-87c26ae172e6",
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
							actionLua = "for _,id in ipairs(eventArgs.hitTargets) do\n local first=data.ucobSingleHatch12\n local second=data.ucobSingleHatch15\n if first and first.target==id then data.ucobSingleHatch12=nil end\n if second and second.target==id then data.ucobSingleHatch15=nil end\n for _,index in ipairs({22,27,31,36,142,172,182}) do\n  local s=data[\"ucobMultiHatch\"..index]\n  if s and s.assignments then\n   local pair=s.assignments[id]\n   if pair then\n    if id==pair.target and pair.phase==0 then pair.phase=1\n    elseif id==pair.backup then pair.phase=2 end\n   end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"edfed3b4-899d-2fe1-ad8f-2bedcfdb4570",
									true,
								},
							},
							name = "Hatch - Native Player Hit Cleanup",
							uuid = "d5643e5f-fa20-a32e-ae5c-c662df85d35d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9903,
							},
							uuid = "edfed3b4-899d-2fe1-ad8f-2bedcfdb4570",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 56,
				name = "[LPDU] Hatch - Native Player Hit Cleanup",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 900,
				timerStartOffset = -16,
				uuid = "06826f43-d9de-3dfc-acce-13bbb0ac12b3",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"e39e479a-e6ef-eecf-ae3e-7ac6c3637cfa",
									true,
								},
							},
							uuid = "2d76ce46-87f2-514b-9f40-37309365aa58",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobSingleHatch12\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"e39e479a-e6ef-eecf-ae3e-7ac6c3637cfa",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "57163963-8304-1d03-be8b-8df989d66d6c",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobSingleHatch12\nif not s or not s.ready or s.soakAlert then return false end\nreturn s.target==p.id and Now()<s.expires",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "e39e479a-e6ef-eecf-ae3e-7ac6c3637cfa",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 56,
				name = "[LPDU] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "328271dc-9fde-84cc-a1d4-a5541b8f83cc",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"ee648df3-6ab3-0103-969a-da959ac3bebc",
									true,
								},
							},
							uuid = "0675e5a9-5c1a-7e5a-90a9-889d30b31794",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobFirstIntercept\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"ee648df3-6ab3-0103-969a-da959ac3bebc",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "4cd3253b-c4a6-8add-9a0c-f618d9668b7c",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobFirstIntercept\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nreturn R.mySlot()==\"R2\" and Now()<s.expires",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "ee648df3-6ab3-0103-969a-da959ac3bebc",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 56,
				name = "[LPDU] P1 Caster Intercept - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "859830c4-a26b-5003-a71c-9425ef53e38c",
				version = 2,
			},
		},
	},
	[13] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "f6455f2a-7cdf-95b7-88df-0d5bb7bf689c",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn13 and isFarthest() then TensorCore.addAlertText(3000, 'Liquid Hell, bait edge', 1, 2, true, 75);data.ucobLHBaitWarn13=true end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "475f5ccc-8ab2-fa0f-a16b-a6ba34f048e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 59.1,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 13,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "710900db-149a-44e2-a5d2-aa100213200d",
				version = 2,
			},
		},
	},
	[15] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "835efe65-e949-f9e6-b87b-28b30be7581c",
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
							actionLua = "data.ucobSecondIntercept=nil\nself.used=true",
							conditions = 
							{
								
								{
									"73e22196-fcb8-44e8-ade9-141a117ff265",
									true,
								},
							},
							name = "Second Hatch intercept hit cleanup",
							uuid = "f23a5ebb-b5d3-4dfb-853c-bf90a1ec622d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9903,
							},
							uuid = "73e22196-fcb8-44e8-ade9-141a117ff265",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch intercept hit cleanup",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "ad3ec5f9-dbf0-531c-b566-f495571408ce",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobSecondIntercept\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R2\" or not s or not s.ready or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Second Hatch caster personal intercept arrow",
							uuid = "98da4e38-5a7b-2f49-8009-6fc907c80cf0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch caster personal intercept arrow",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "f56bbfbe-bf9c-3a88-a5c0-bdaf10fe22ef",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\ndata.ucobSecondIntercept=nil\nif not R or not R.current() or eventArgs.entityID~=R.idOf(\"R1\") then self.used=true return end\nlocal dest=nil\nlocal count=0\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 dest={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobSecondIntercept={dest=dest,expires=Now()+12000,ready=false} end\nself.used=true",
							conditions = 
							{
								
								{
									"16a6d603-88f6-73a9-94e6-6b433b1a88c3",
									true,
								},
							},
							name = "Second Hatch ranged intercept capture",
							uuid = "60d3fa2e-ab68-1f53-b61f-9f39ee2fec54",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertPriority = 2,
							alertTTS = true,
							alertText = "Ranged targeted, intercept",
							conditions = 
							{
								
								{
									"16a6d603-88f6-73a9-94e6-6b433b1a88c3",
									true,
								},
								
								{
									"aea31b40-9edc-637a-901a-0f9b0760c6a7",
									true,
								},
							},
							uuid = "c8aa97d9-64b5-d95d-b7d2-2e2bf73b225d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "16a6d603-88f6-73a9-94e6-6b433b1a88c3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nreturn R and R.current() and R.mySlot()==\"R2\" and eventArgs.entityID==R.idOf(\"R1\")",
							dequeueIfLuaFalse = true,
							name = "Caster intercepts marked physical ranged",
							uuid = "aea31b40-9edc-637a-901a-0f9b0760c6a7",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch ranged intercept capture",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "362a426c-4fd7-f060-a055-47cd16cb7d3b",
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
							actionLua = "local s=data.ucobSecondIntercept\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"e54239d4-b3d5-ffcf-8d89-6c1f8b9df30d",
									true,
								},
							},
							uuid = "b7cefd92-dca2-704d-ab97-d3375fc24d0a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "e54239d4-b3d5-ffcf-8d89-6c1f8b9df30d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch intercept wait for Twister",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "92a0b3ea-9df1-3710-9877-851f00632ac6",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p or eventArgs.entityID~=p.id then self.used=true return end\ndata.ucobSingleHatch15=nil\n-- Keep the existing physical-ranged/caster interception assignment.\nif p.id==R.idOf(\"R1\") then self.used=true return end\nlocal count,link=0,nil\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 link={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobSingleHatch15={target=p.id,dest=link,ready=false,expires=Now()+12000} end\nself.used=true",
							conditions = 
							{
								
								{
									"586e969b-5f94-7db3-847f-eb2c80b6d8b1",
									true,
								},
							},
							name = "P1 Second Hatch - Marked Player Neurolink Capture",
							uuid = "7689c352-77f0-7ed5-a7cc-bffb0d5d0577",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "586e969b-5f94-7db3-847f-eb2c80b6d8b1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 77.6,
				name = "[LPDU] P1 Second Hatch - Marked Player Neurolink Capture",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "fbf4a3fd-b3c7-a443-90af-71217bb2e8ac",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobSingleHatch15\nif not R or not R.current() or not R.isReady() or not p or not s or s.target~=p.id or not s.ready or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n d:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\nd:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 Second Hatch - Marked Player Neurolink Arrow",
							uuid = "6dc81c06-d96c-5c0b-9c80-50ffa595405c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 77.6,
				name = "[LPDU] P1 Second Hatch - Marked Player Neurolink Arrow",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "400c6942-0e74-16dc-ab6e-fecc86e46058",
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
							actionLua = "local s=data.ucobSingleHatch15\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"9e802bbd-e74b-99ed-995b-0635b7aac1be",
									true,
								},
							},
							name = "P1 Second Hatch - Neurolink Entry after Twister",
							uuid = "0700d9bd-8b9f-406c-bdba-0ebf4163994d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "9e802bbd-e74b-99ed-995b-0635b7aac1be",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 77.6,
				name = "[LPDU] P1 Second Hatch - Neurolink Entry after Twister",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "4b67eb6b-a2f0-e3f6-a2c4-f22f4e7e5563",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"465f03a9-0c2f-7d6e-9ad4-f9e7a33c553b",
									true,
								},
							},
							uuid = "5080bc36-1493-81c1-b53f-ec97910ff726",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobSingleHatch15\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"465f03a9-0c2f-7d6e-9ad4-f9e7a33c553b",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "9e43ea66-34a6-cfe7-a6f4-f1bdf124cd27",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobSingleHatch15\nif not s or not s.ready or s.soakAlert then return false end\nreturn s.target==p.id and Now()<s.expires",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "465f03a9-0c2f-7d6e-9ad4-f9e7a33c553b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 77.6,
				name = "[LPDU] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "9f57e17f-a15f-460b-aad1-e740f370177e",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"a46bebc0-3dc1-84d6-ab9a-92297d026e95",
									true,
								},
							},
							uuid = "51d7315c-d609-03a6-b53c-94748bf8bde9",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobSecondIntercept\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"a46bebc0-3dc1-84d6-ab9a-92297d026e95",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "c1547ff7-3244-bf30-af1e-fa27e2d16f6d",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobSecondIntercept\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nreturn R.mySlot()==\"R2\" and Now()<s.expires and s.ready",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "a46bebc0-3dc1-84d6-ab9a-92297d026e95",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 77.6,
				name = "[LPDU] P1 Caster Intercept - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "528003ad-6876-91af-a5d9-39225f884e74",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Draws",
				uuid = "30c0405e-1244-9ea9-8c2f-21c8d5036e3b",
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
							actionLua = "local s=data.ucobSingleHatch15\nlocal i=data.ucobSecondIntercept\nif (not s or s.ready) and (not i or i.ready) then return end\nlocal st=data.ucobHatch15Gen\nif not st or Now()-st.created>30000 then st={created=Now()};data.ucobHatch15Gen=st end\nfor _,e in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=1482}) or {}) do\n local ci=e.castinginfo\n local id=ci and ((ci.channelingid~=0 and ci.channelingid) or ci.castingid) or 0\n if id==9902 then st.casting=true elseif st.casting and not st.doneAt then st.doneAt=Now() end\n if id==9898 then st.twister=true end\nend\nif st.doneAt and not st.twister and Now()-st.doneAt>=1600 then\n if s then s.ready=true end\n if i then i.ready=true end\nend",
							name = "Release entry if no Twister",
							uuid = "75e94bd1-4dcf-d7bd-bab7-6efe5e853a34",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				eventType = 12,
				loop = true,
				mechanicTime = 77.6,
				name = "[LPDU] P1 Second Hatch - Go in without Twister",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "fefa52eb-ff6a-f289-9aab-f0c397eb59eb",
				version = 2,
			},
		},
	},
	[16] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "fe5ba16f-10ff-0882-a577-7946c2a72e90",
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
							actionLua = "data.ucobTwisterPrev={endAt=Now()+(eventArgs.channelTimeMax or 1.7)*1000+250}\nself.used=true",
							conditions = 
							{
								
								{
									"d7d4b4ae-b30b-2b9d-a0c7-0971da787be8",
									true,
								},
							},
							name = "Start Twister preview",
							uuid = "04905b51-d199-4b2b-8843-15e569c887bc",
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
							conditionLua = "return eventArgs.spellID == 9898",
							dequeueIfLuaFalse = true,
							name = "Twister channel",
							uuid = "d7d4b4ae-b30b-2b9d-a0c7-0971da787be8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 80.6,
				name = "P1 Twister 80.6 - Capture channel",
				timeRange = true,
				timelineIndex = 16,
				timerEndOffset = 6,
				timerStartOffset = -3,
				uuid = "f951e3ad-7d81-1c4b-a6b4-184e03a7598b",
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
							actionLua = "local s=data.ucobTwisterPrev\nif not s then self.used=true return end\nif Now()>=s.endAt then data.ucobTwisterPrev=nil self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.9,.8,.1,.4),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw Twister circles under party",
							uuid = "27de1108-e0aa-1548-83c7-535bed1bcf69",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 80.6,
				name = "P1 Twister 80.6 - Party circles",
				timeRange = true,
				timelineIndex = 16,
				timerEndOffset = 6,
				timerStartOffset = -3,
				uuid = "16ad3779-e242-f200-963d-25b3dcc869c1",
				version = 2,
			},
		},
	},
	[17] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "9362dedd-75de-a8c3-ba81-c89a8bb533af",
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
							actionLua = "local key='ucobP1Plummet17'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "92fb96a4-a137-a8fb-a4d9-38515b3c09bf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 86.6,
				name = "[LPDU] P1 Plummet 86.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 17,
				timerStartOffset = -3,
				uuid = "fd83eb0c-a808-6c0e-9cbe-ade6baf11b67",
				version = 2,
			},
		},
	},
	[18] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "b4a85fc7-8bc6-fbf0-91fb-0f07b9147a4a",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn18 and isFarthest() then TensorCore.addAlertText(3000, 'Liquid Hell, bait edge', 1, 2, true, 75);data.ucobLHBaitWarn18=true end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "b40e522c-85f7-8550-93dd-291aa812bf4e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 91.7,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 18,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "988ed957-e053-f5ae-8999-6d7bd316ab2e",
				version = 2,
			},
		},
	},
	[20] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "d56aa158-2031-40a1-b30e-cc21b596b756",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn20 and isFarthest() then TensorCore.addAlertText(3000, 'Liquid Hell, bait edge', 1, 2, true, 75);data.ucobLHBaitWarn20=true end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "5f76c91e-5795-bfef-8a10-0efee6cd43d0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 106.4,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 20,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "e31aeba1-d190-94ef-a5c8-3c14932ded8e",
				version = 2,
			},
		},
	},
	[22] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5b1eb7f3-3d9e-a645-886c-1236b7396f12",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch22\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=true}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch22=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"fc48dd36-eca6-7f7b-a41f-b64148ba8156",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "656bbb62-35a7-ee26-838f-326e5d6830c8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "fc48dd36-eca6-7f7b-a41f-b64148ba8156",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 114.9,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -35,
				uuid = "ada3c083-ff54-6d5f-bfb8-7b0792c9d001",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch22\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n if Now()-s.lastMarker<450 then self.used=true return end\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "8819e831-9795-bb30-8b67-fdb6bfb79411",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 114.9,
				name = "[LPDU] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -35,
				uuid = "76b973b7-48b2-d1b7-8084-5b8aa0e1368f",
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
							actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal s=data.ucobMultiHatch22\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7f779f3c-3c13-1555-8fb8-66ee10e4b5ad",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "65d3b4f9-3a6b-b14c-b670-7a214b99689b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "7f779f3c-3c13-1555-8fb8-66ee10e4b5ad",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 114.9,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "fe5966a7-bf0c-90f4-aa94-d6bb5144708b",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"a513899a-7c5e-6d94-8f16-5adc57a7a8e4",
									true,
								},
							},
							uuid = "da2c260a-accf-9505-bfde-955bf739c509",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch22\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"a513899a-7c5e-6d94-8f16-5adc57a7a8e4",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "2e0c7a61-3382-15bf-9f86-a8f076c38e3a",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch22\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "a513899a-7c5e-6d94-8f16-5adc57a7a8e4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 114.9,
				name = "[LPDU] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -35,
				uuid = "1651b65c-fd74-a7aa-9d57-c66f8eca0fc1",
				version = 2,
			},
		},
	},
	[24] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "44ab8bb5-606d-aada-bf00-9e9a8cafb143",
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
							actionLua = "data.ucobFireball124 = {target=eventArgs.entityID, expires=Now()+9000}\n-- Marker to Fireball hit is ~6.6s in logs; stack timer on the marked player.\nlocal left=math.max(500,(124.6-(TensorReactions_CurrentTimer or 118))*1000)\nAnyoneCore.addWorldTextCountdownOnEnt(math.min(left,9000),eventArgs.entityID,0xFFFFFFFF,true,1.35,2.1,0,\"Stack \")\nself.used=true",
							conditions = 
							{
								
								{
									"283acdb2-ac38-5af7-9832-4bdff5623189",
									true,
								},
							},
							name = "Fireball 124.6 - Capture stack target",
							uuid = "d4e86696-4ec6-b42f-bd15-e68dfea18fbc",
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
							conditionLua = "return eventArgs.markerID == 117",
							dequeueIfLuaFalse = true,
							name = "Fireball 124.6 - Capture stack target",
							uuid = "283acdb2-ac38-5af7-9832-4bdff5623189",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				mechanicTime = 124.6,
				name = "Fireball 124.6 - Capture stack target",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "e6a83664-fc29-4a83-a427-88283e2c57d0",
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
							actionLua = "local stack = data.ucobFireball124\nlocal now = Now()\nif not stack or now >= stack.expires then return end\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.alive or player.id == stack.target then return end\nlocal transition = data.ucobP1Transition\nif transition and now < transition.expires then return end\nif data.ucobOwnHatchPending and now < data.ucobOwnHatchPending then return end\nfor _, index in ipairs({22, 27, 31, 36}) do\n local hatch = data[\"ucobMultiHatch\" .. index]\n local pair = hatch and hatch.assignments and hatch.assignments[player.id]\n if pair and pair.phase == 0 and pair.target == player.id and now - hatch.started < 25000 then return end\nend\nlocal volley = data.ucobLiquidAlert\nif volley and volley.own and volley.count < 5 and now - volley.last < 6500 then return end\nlocal boss = data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\nif boss and boss.targetid == player.id then return end\nlocal target = TensorCore.mGetEntity(stack.target)\nif not target or not target.alive or not target.pos then return end\nlocal dest = target.pos\nif volley then\n for _, puddle in ipairs(volley.puddles or {}) do\n  if now < puddle.expires and (dest.x-puddle.x)^2+(dest.z-puddle.z)^2 < 36 then return end\n end\nend\nlocal p = player\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Fireball 124.6 - Stack player arrow",
							uuid = "c8caf3f0-1977-57a8-adb9-8a3a8b38ab8d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 124.6,
				name = "Fireball 124.6 - Stack player arrow",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 2,
				timerStartOffset = -4,
				uuid = "ef04129d-9c95-abfc-b626-99b6e1ad9ebc",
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
							actionLua = "data.ucobFireball124 = nil\nself.used=true",
							conditions = 
							{
								
								{
									"9fdb9cdd-f5b1-681d-b157-6ad9a265458a",
									true,
								},
							},
							name = "Fireball 124.6 - Clear stack arrow",
							uuid = "9cfdd6a6-4fc4-5272-85ae-224f6688b819",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9900",
							dequeueIfLuaFalse = true,
							name = "Fireball 124.6 - Clear stack arrow",
							uuid = "9fdb9cdd-f5b1-681d-b157-6ad9a265458a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				mechanicTime = 124.6,
				name = "Fireball 124.6 - Clear stack arrow",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 3,
				timerStartOffset = -4,
				uuid = "53b004bd-bd94-6f4d-9e22-89795bbee4e1",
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
							actionLua = "local stack=data.ucobFireball124\nif not stack or Now()>=stack.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(stack.target)\nif not t or not t.alive or not t.pos then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.45),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nif not stack.called then\n stack.called=true\n local p=TensorCore.mGetPlayer()\n if p and p.id~=stack.target then TensorCore.addAlertText(3000, 'Stack', 1, 2, true, 75) end\nend\nself.used=true",
							name = "Fireball 124.6 - Green stack circle and Stack call",
							uuid = "a2c0a4cd-916f-704c-a7bc-cfd476417fae",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 124.6,
				name = "Fireball 124.6 - Stack radius circle and callout",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 2,
				timerStartOffset = -4,
				uuid = "b3e16c61-6c40-7dc1-82cf-1465102de096",
				version = 2,
			},
		},
	},
	[26] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "41d169a5-37d2-4e7a-af09-bc2eb5acd5a6",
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
							actionLua = "local key='ucobP1Plummet26'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "793d6598-2bcb-99b1-bb70-9716c0d426ad",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 136.6,
				name = "[LPDU] P1 Plummet 136.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 26,
				timerStartOffset = -3,
				uuid = "eae0a105-6925-b6cc-9df4-dfe87c682621",
				version = 2,
			},
		},
	},
	[27] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "62ce4921-e804-781c-b336-a18024fbbe74",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch27\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch27=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"effa5914-9155-94c7-9786-8e9f93b70e3d",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "3925ffa9-e14e-ef37-8ebc-49854de0a8a6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "effa5914-9155-94c7-9786-8e9f93b70e3d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 143.6,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "a575c0e2-8c1f-9380-879e-b5bb23b161bf",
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
							actionLua = "local transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch27\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n if Now()-s.lastMarker<450 then self.used=true return end\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "6ad57068-f624-7f48-93d3-f5f87f6a1732",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 143.6,
				name = "[LPDU] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "b188aed3-6fa6-2814-ae4f-75437821367e",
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
							actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal s=data.ucobMultiHatch27\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"fb85c93b-49a8-f309-9ab5-81f15a89549d",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "798e2d27-c1b5-f3aa-9f20-4f8098c3ee1f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "fb85c93b-49a8-f309-9ab5-81f15a89549d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 143.6,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "7255dea6-140f-6ea1-acd6-bedb7db37ec8",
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
							actionLua = "local s=data.ucobMultiHatch27\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"54c2ba59-d137-b636-ad07-14e970d8cc5c",
									true,
								},
							},
							name = "P1 double Hatch wait for Twister",
							uuid = "8e384172-0801-291f-bd6a-76e2b9df5fdf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "54c2ba59-d137-b636-ad07-14e970d8cc5c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 143.6,
				name = "P1 double Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "2624d721-be1f-e21c-aebf-4536e8c927f9",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"549c38b3-7af9-04e9-8337-4f383d232ad0",
									true,
								},
							},
							uuid = "09aa0d21-403b-ce57-85a9-2efa4181d1d4",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch27\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"549c38b3-7af9-04e9-8337-4f383d232ad0",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "46b34f43-f48b-bdbe-bfaf-e108057d4d01",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch27\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "549c38b3-7af9-04e9-8337-4f383d232ad0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 143.6,
				name = "[LPDU] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "e3353512-68d7-d055-90e3-39ea3bc9b49d",
				version = 2,
			},
		},
	},
	[28] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "070e7688-56f3-2e45-9f7b-15164763f8d7",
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
							actionLua = "data.ucobTwisterPrev={endAt=Now()+(eventArgs.channelTimeMax or 1.7)*1000+250}\nself.used=true",
							conditions = 
							{
								
								{
									"c49d803d-a789-8542-9e62-00f934ecef00",
									true,
								},
							},
							name = "Start Twister preview",
							uuid = "cd1b23ed-141c-252a-9b40-459cf69decd5",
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
							conditionLua = "return eventArgs.spellID == 9898",
							dequeueIfLuaFalse = true,
							name = "Twister channel",
							uuid = "c49d803d-a789-8542-9e62-00f934ecef00",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 146.6,
				name = "P1 Twister 146.6 - Capture channel",
				timeRange = true,
				timelineIndex = 28,
				timerEndOffset = 6,
				timerStartOffset = -3,
				uuid = "9a4bed48-c7eb-ec37-b536-41bfd1abeab3",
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
							actionLua = "local s=data.ucobTwisterPrev\nif not s then self.used=true return end\nif Now()>=s.endAt then data.ucobTwisterPrev=nil self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.9,.8,.1,.4),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw Twister circles under party",
							uuid = "cab9649b-dbcf-0103-972a-0a8d62c26bdc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 146.6,
				name = "P1 Twister 146.6 - Party circles",
				timeRange = true,
				timelineIndex = 28,
				timerEndOffset = 6,
				timerStartOffset = -3,
				uuid = "331fce00-7c8b-1338-90f2-06e57de03d66",
				version = 2,
			},
		},
	},
	[29] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "8ccacaf2-0f38-8dfd-a0bf-5aa516bde0a7",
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
							actionLua = "local key='ucobP1Plummet29'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "f79e02ac-2464-81bc-87c2-02b69ee9a0c9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 151.6,
				name = "[LPDU] P1 Plummet 151.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 29,
				timerStartOffset = -3,
				uuid = "d8fc914a-2f54-ebea-a947-1d9f5076a240",
				version = 2,
			},
		},
	},
	[30] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c202e058-0641-f0e3-9bc8-3a7a96f68097",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and AnyoneCore.Roster\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn30 and isFarthest() then TensorCore.addAlertText(3000, 'Liquid Hell, bait edge', 1, 2, true, 75);data.ucobLHBaitWarn30=true end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "a0637816-c94d-c0ca-ba92-9e4975738293",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 153.8,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 30,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "08eb9118-fd5d-d3f0-885d-a2c7f74d09dd",
				version = 2,
			},
		},
	},
	[31] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "41b21015-4599-a312-8bc5-b4de68ec19b8",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch31\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=true}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch31=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"af6e534e-a9ee-499d-b2cb-e241732561db",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "879042f5-983b-c1d8-973c-c0c9f32583aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "af6e534e-a9ee-499d-b2cb-e241732561db",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 162.3,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "059e2d99-5ad1-c689-91c8-045ceb7fab81",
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
							actionLua = "local transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch31\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n if Now()-s.lastMarker<450 then self.used=true return end\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "8953f140-edfe-c654-a144-4dbcb6ab50a0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 162.3,
				name = "[LPDU] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "2b4094f0-90e3-d162-a0a4-ef211eb6a701",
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
							actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal s=data.ucobMultiHatch31\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"e94c511c-a97a-c8a3-83d3-f7cfbad0ba17",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "df21e17d-8bfe-3dbd-a116-ca41c5b283a9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "e94c511c-a97a-c8a3-83d3-f7cfbad0ba17",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 162.3,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "84f395cf-aae0-8f86-81b3-b10b22545a7b",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"232bc068-0f7e-6c3e-b9ad-189135bd73cf",
									true,
								},
							},
							uuid = "2f5d29ab-fe2a-a150-a5ae-ae3e125f491f",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch31\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"232bc068-0f7e-6c3e-b9ad-189135bd73cf",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "5818776f-106c-8dc9-a107-7ffed78bd36e",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch31\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "232bc068-0f7e-6c3e-b9ad-189135bd73cf",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 162.3,
				name = "[LPDU] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "881ba199-bc85-12ac-971a-e88611f1bf2e",
				version = 2,
			},
		},
	},
	[33] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "52ab792d-2a2e-f5fe-bbd2-a71ded4c306d",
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
							actionLua = "data.ucobFireballRadius = {target=eventArgs.entityID, expires=Now()+7500}\nself.used=true",
							conditions = 
							{
								
								{
									"acd5947c-eab3-a576-bfa8-fc4758be1649",
									true,
								},
							},
							name = "Capture Fireball target",
							uuid = "a81718ec-7e3d-db43-b4c9-35779e318fce",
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
							conditionLua = "return eventArgs.markerID == 117",
							dequeueIfLuaFalse = true,
							name = "Fireball marker",
							uuid = "acd5947c-eab3-a576-bfa8-fc4758be1649",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 172,
				name = "Fireball 172 - Capture stack target",
				timeRange = true,
				timelineIndex = 33,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "8ca259d3-78b4-4685-851d-62b53af76a80",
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
							actionLua = "local stack=data.ucobFireballRadius\nif not stack or Now()>=stack.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(stack.target)\nif not t or not t.alive or not t.pos then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.45),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nif not stack.called then\n stack.called=true\n local p=TensorCore.mGetPlayer()\n if p and p.id~=stack.target then TensorCore.addAlertText(3000, 'Stack', 1, 2, true, 75) end\nend\nself.used=true",
							name = "Green stack circle and Stack call",
							uuid = "f2500d66-aa63-f56d-b4dd-dec21e3e128f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 172,
				name = "Fireball 172 - Stack radius circle and callout",
				timeRange = true,
				timelineIndex = 33,
				timerEndOffset = 3,
				timerStartOffset = -9,
				uuid = "3bfc12f9-f40f-c7dc-9edc-8b256cb467c2",
				version = 2,
			},
		},
	},
	[35] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "73e1d467-8086-6060-b455-bbdd4e0e9e57",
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
							actionLua = "local key='ucobP1Plummet35'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "907826c4-d4f7-2700-a09b-4f4d20b351e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 184,
				name = "[LPDU] P1 Plummet 184 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 35,
				timerStartOffset = -3,
				uuid = "3f0ef9ca-f817-16c5-8825-e6ac52fc015b",
				version = 2,
			},
		},
	},
	[36] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "bef20874-7ca1-4662-8c68-300be7b2cd71",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch36\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch36=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"5e94cb05-82c4-ba48-8324-b3c2a7f3fbd8",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "2ac71cc5-97cd-eec3-9819-1c3bd32fb206",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "5e94cb05-82c4-ba48-8324-b3c2a7f3fbd8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 191,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "6f700bad-3d77-ced9-af70-cb424052b0c1",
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
							actionLua = "local transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch36\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n if Now()-s.lastMarker<450 then self.used=true return end\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "ae70a37f-e694-51c2-bd07-329718633346",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 191,
				name = "[LPDU] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "9a727dcd-18a7-175e-b499-126e99aea49f",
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
							actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal s=data.ucobMultiHatch36\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"b7f9c093-3280-1365-a353-9190cf78ed4a",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "7a0d8b78-d694-0854-83a2-bc3c2d649038",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "b7f9c093-3280-1365-a353-9190cf78ed4a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 191,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "61c11299-78fe-f6a8-a42d-e0b6211a52ed",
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
							actionLua = "local s=data.ucobMultiHatch36\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"77466b4b-571f-4c11-b52d-847ebcb74ea5",
									true,
								},
							},
							name = "P1 double Hatch wait for Twister",
							uuid = "7a173f18-8427-8280-be20-f557503b3cbc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "77466b4b-571f-4c11-b52d-847ebcb74ea5",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 191,
				name = "P1 double Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "b0095f6f-d305-bc03-a099-be14ea85bc4c",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"a00a48d5-9cf8-0834-8eb0-23247462ab14",
									true,
								},
							},
							uuid = "aed11611-f511-da01-a23d-4710af8e1e36",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch36\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"a00a48d5-9cf8-0834-8eb0-23247462ab14",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "c0ed93dd-d0e4-8bac-9d8d-4072cbe724b4",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch36\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "a00a48d5-9cf8-0834-8eb0-23247462ab14",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 191,
				name = "[LPDU] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "89074660-5713-91ef-b852-c525aefe7a96",
				version = 2,
			},
		},
	},
	[38] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "f39210c1-50b1-afc2-9b90-b7ace3f837f8",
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
							actionLua = "local key='ucobP1Plummet38'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "275472c0-1108-e366-a8be-92bf3494d18d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 199,
				name = "[LPDU] P1 Plummet 199 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 38,
				timerStartOffset = -3,
				uuid = "49ef9898-99c9-7b46-b940-708ec6805aff",
				version = 2,
			},
		},
	},
	[39] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "d91e4427-f44c-681b-9279-c96513c845e3",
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
							actionLua = "if eventArgs.entityContentID==1482 and not eventArgs.isTargetable then data.ucobP1Transition={expires=Now()+15000} end\nself.used=true",
							name = "P1 transition regroup capture",
							uuid = "f6bd2085-2ee6-8d6f-bf4c-8989fd33140a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 200,
				name = "P1 transition regroup capture",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -90,
				uuid = "26e1b8f4-b58e-4e9e-aa81-41024a1380a7",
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
							actionLua = "local s=data.ucobP1Transition\nif not s or Now()>=s.expires then self.used=true return end\nlocal x,y,z,active=Argus.getWaymarkInfo(3)\nif not active then self.used=true return end\nlocal dest={x=x,y=y,z=z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P1 transition C marker arrow",
							uuid = "b29e4918-c647-c932-977e-112eb7dbbb92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P1 transition regroup at C",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -90,
				uuid = "069c6fee-f73f-4ee3-a628-15bc99c3bed8",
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
							actionLua = "data.ucobP1Transition=nil\nself.used=true",
							conditions = 
							{
								
								{
									"1ea1802d-30be-7373-a7eb-2025f4ab430b",
									true,
								},
							},
							name = "P1 transition regroup knockback cleanup",
							uuid = "7f923260-0937-b4e4-9293-24a691518eae",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9912,
							},
							uuid = "1ea1802d-30be-7373-a7eb-2025f4ab430b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P1 transition regroup knockback cleanup",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -90,
				uuid = "fcb82150-a776-c4d6-8fea-c8d82ac88c08",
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
							actionLua = "data.ucobTransitionSlices={phase=0,lastBurst=0,expires=Now()+20000}\nself.used=true",
							conditions = 
							{
								
								{
									"a5e88552-7b6f-176d-964e-2400d2faa3cb",
									true,
								},
							},
							name = "P2 transition spread after knockback",
							uuid = "bca4a411-a66c-e8b7-8025-c25b7a85c64d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9912,
							},
							uuid = "a5e88552-7b6f-176d-964e-2400d2faa3cb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 transition spread after knockback",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -90,
				uuid = "0e50ffc0-2f76-6a1f-bd96-bbc1c4038177",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobTransitionSlices\nif not R or not R.current() or not R.isReady() or not s or Now()>=s.expires then self.used=true return end\nlocal angles={T1=-22.5,H1=-67.5,M1=-112.5,R1=-157.5,T2=22.5,H2=67.5,M2=112.5,R2=157.5}\nlocal angle=angles[R.mySlot()]\nif not angle then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal now=Now()\nlocal phase=math.rad(s.phase*22.5)\nangle=(s.localAngle or math.rad(angle))+phase\nlocal function wrap(a) return (a+math.pi)%(2*math.pi)-math.pi end\nlocal px,pz=p.pos.x,p.pos.z\nlocal pr=math.sqrt(px*px+pz*pz)\nlocal pa=math.atan2(px,-pz)\nlocal cones=s.cones\nlocal threshold=math.cos(math.rad(12.25))\nlocal function safeRoute(x,z)\n for step=1,12 do\n  local t=step/12\n  local sx,sz=px+(x-px)*t,pz+(z-pz)*t\n  local radius=math.sqrt(sx*sx+sz*sz)\n  if radius<5 then return false end\n  if cones then\n   for _,c in pairs(cones) do\n    if now<c.expires then\n     local dot=(sx*c.x+sz*c.z)/radius\n     local initial=pr>0 and (px*c.x+pz*c.z)/pr or 1\n     if dot>threshold and (initial<=threshold or dot>initial+0.0001) then return false end\n    end\n   end\n  end\n end\n return true\nend\nlocal function waypoint(a)\n local delta=wrap(a-pa)\n if math.abs(delta)>math.rad(10) and pr>5 then a=pa+(delta>0 and 1 or -1)*math.rad(10) end\n return {x=math.sin(a)*18,y=0,z=-math.cos(a)*18}\nend\nlocal dest=waypoint(angle)\nif cones and not safeRoute(dest.x,dest.z) then\n local best,cost=nil,math.huge\n local ph=math.atan2(px,pz)\n for _,c in pairs(cones) do\n  if now<c.expires then\n   local h=c.heading-math.pi/8\n   local delta=wrap(h-ph)\n   local score=math.abs(delta)+(delta>0 and 0.00001 or 0)\n   if score<cost then best=h;cost=score end\n  end\n end\n if best then\n  angle=math.atan2(math.sin(best),-math.cos(best))\n  s.localAngle=angle-phase\n  dest=waypoint(angle)\n end\nend\nlocal showArrow=safeRoute(dest.x,dest.z)\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif showArrow and distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P2 transition personal spread then clockwise arrow",
							uuid = "8b18142c-bd56-bc94-a6d7-fa5492ef2cda",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P2 transition personal spread then clockwise arrow",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -90,
				uuid = "50739a65-2a97-c759-8ef6-3c03bd38a16a",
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
							actionLua = "local s=data.ucobTransitionSlices\nif s and s.cones then s.cones[eventArgs.entityID]=nil end\nlocal now=Now()\nif s and now-s.lastBurst>1500 then\n s.lastBurst=now\n s.phase=s.phase+1\n if s.phase>=2 then data.ucobTransitionSlices=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"accac1a5-d4a0-47bd-98bb-efb1bd98e67c",
									true,
								},
							},
							name = "P2 transition rotate once per cone volley",
							uuid = "dd82e61c-01d8-17b1-9a9c-b64f5470ce00",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "accac1a5-d4a0-47bd-98bb-efb1bd98e67c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 transition rotate once per cone volley",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -90,
				uuid = "0254f835-9199-8632-b357-c0fb2bccddfe",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif R and R.current() and eventArgs.entityContentID==1482 and R.slotOf(eventArgs.targetID) then data.ucobLastTwinAggro=eventArgs.targetID end\nself.used=true",
							conditions = 
							{
								
								{
									"efcb6605-c4b8-d270-ac7d-e0dfcdbbaa6d",
									true,
								},
							},
							name = "P1 last Twintania aggro capture",
							uuid = "1dbc7920-bbcc-cc38-8fd6-7e3c95ca7e44",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9895,
							},
							uuid = "efcb6605-c4b8-d270-ac7d-e0dfcdbbaa6d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P1 last Twintania aggro capture",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -200,
				uuid = "2ec3292b-a053-977e-a893-a7014e1e24a3",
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
							actionLua = "if eventArgs.entityContentID==1482 and not eventArgs.isTargetable then\n local R=AnyoneCore and AnyoneCore.Roster\n local e=TensorCore.mGetEntity(eventArgs.entityID)\n local id=data.ucobLastTwinAggro\n if R and R.current() and e and R.slotOf(e.targetid) then id=e.targetid end\n data.ucobLandingMark={id=id,volley=0,last=0,active=false}\nend\nself.used=true",
							name = "P2 freeze last Twintania aggro",
							uuid = "594636f6-b860-2f9f-98f7-bd4d8fdc662a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 200,
				name = "P2 freeze last Twintania aggro",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "13e6936f-2bf4-2744-b674-d7f106acae35",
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
							actionLua = "local s=data.ucobLandingMark\nif s and Now()-s.last>1500 then\n s.last=Now();s.volley=s.volley+1\n if s.volley==2 then s.active=true end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"27b133d9-22fa-cf43-8d16-908cb8e486a8",
									true,
								},
							},
							name = "P2 landing target after transition cones",
							uuid = "de39b209-927d-a8cb-bbe0-bda00837b9e6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "27b133d9-22fa-cf43-8d16-908cb8e486a8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 landing target after transition cones",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "aed2c200-03fb-9449-87c1-a480f7aa4813",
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
							actionLua = "local s=data.ucobLandingMark\nif s and s.active and s.id then\n local e=TensorCore.mGetEntity(s.id)\n if e then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.15,0.65),2)\n d:addCircle(e.pos.x,e.pos.y,e.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "P2 last aggro landing target circle",
							uuid = "8160c5fe-cfcb-3314-a339-3ba43c0447ff",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P2 last aggro landing target circle",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "dce8e4f2-f439-aabe-9efc-625c99baf6ed",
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
							actionLua = "data.ucobLandingMark=nil\ndata.ucobLastTwinAggro=nil\nself.used=true",
							conditions = 
							{
								
								{
									"e3b3828a-23f7-7db5-bde9-d0591f3e86c4",
									true,
								},
							},
							name = "P2 landing target first hit cleanup",
							uuid = "fe352ab3-6039-abcc-b023-987b8c6e2eb0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9921,
							},
							uuid = "e3b3828a-23f7-7db5-bde9-d0591f3e86c4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 landing target first hit cleanup",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "05b1c338-bf84-f9c5-b019-532d5295ff09",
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
							actionLua = "local s=data.ucobTransitionSlices\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif s and e then\n s.cones=s.cones or {}\n s.cones[eventArgs.entityID]={heading=e.pos.h,x=math.sin(e.pos.h),z=math.cos(e.pos.h),expires=Now()+eventArgs.channelTimeMax*1000+350}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"5c9e4c0e-24fd-3d54-9a59-32bb3ed911ca",
									true,
								},
							},
							name = "Capture active cone geometry",
							uuid = "6c72f970-d6cd-2bac-a4d5-8d11c9fdefc2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "5c9e4c0e-24fd-3d54-9a59-32bb3ed911ca",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 200,
				name = "[LPDU] P2 Opener - Active Cone Directions",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -4,
				uuid = "cc588df0-2620-fd2a-a9e0-72250af44235",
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
							actionLua = "data.ucobP1LHEnded=true\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobOpeningMeteorTimers\nif not s or now-s.started>20000 then s={started=now,last=0,hit={},count=0,volley=0};data.ucobOpeningMeteorTimers=s end\nif now-s.last<1500 then self.used=true return end\ns.last=now;s.volley=s.volley+1\nif s.volley>2 then self.used=true return end\nlocal remaining=s.volley==1 and 1600 or 600\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.hp.current>0 and not s.hit[e.id] then\n  local id=e.id\n  AnyoneCore.addWorldTextCountdown(remaining,setmetatable({entityID=id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.85)\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"a67bad36-4470-e695-b69d-8c88e9471af6",
									true,
								},
							},
							name = "P2 Opener - Meteor Stream countdowns on party",
							uuid = "ff6709cc-1f67-d36d-bb57-c9174dc488a1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9913,
							},
							uuid = "a67bad36-4470-e695-b69d-8c88e9471af6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 200,
				name = "[LPDU] P2 Opener - Meteor Stream countdowns on party",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 30,
				timerStartOffset = -15,
				uuid = "e4582766-06bc-9d67-96f3-5520b6381007",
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
							actionLua = "local s=data.ucobOpeningMeteorTimers\nif s and Now()-s.started<20000 then\n for _,id in ipairs(eventArgs.hitTargets or {}) do s.hit[id]=true end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7fda7401-8185-c8a0-9989-08ccff944abb",
									true,
								},
							},
							name = "P2 Opener - Meteor Stream target cleanup",
							uuid = "dfb1bd93-1205-aac5-bc4f-122e76da7c90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9920,
							},
							uuid = "7fda7401-8185-c8a0-9989-08ccff944abb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "[LPDU] P2 Opener - Meteor Stream target cleanup",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 30,
				timerStartOffset = -15,
				uuid = "0cb438f6-9b1c-faef-bfcf-b6a8d4323e2d",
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
							actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then self.used=true return end\nlocal s=data.ucobBurst\nlocal now=Now()\nif not s or now>s.last+6000 then s={cones={},last=now};data.ucobBurst=s end\ns.last=now\ns.cones[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z,h=e.pos.h,expires=now+(eventArgs.channelTimeMax or 2.7)*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"4e7184f3-bb60-abd0-b8a3-b9bf232c6940",
									true,
								},
							},
							name = "Store Burst cone",
							uuid = "48a4011f-135c-272d-86d4-1c394665a07d",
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
							conditionLua = "return eventArgs.spellID == 9913",
							dequeueIfLuaFalse = true,
							name = "Thermionic Burst channel",
							uuid = "4e7184f3-bb60-abd0-b8a3-b9bf232c6940",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 200,
				name = "P2 Thermionic Burst - Capture cones",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -2,
				uuid = "01d8c270-9fb1-3ab8-b7d1-00210e5952b0",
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
							actionLua = "local s=data.ucobBurst\nif not s then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.35),2)\nlocal any=false\nfor id,c in pairs(s.cones) do\n if now>=c.expires then s.cones[id]=nil else any=true d:addCone(c.x,c.y,c.z,24.5,math.rad(22.5),c.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nif not any then data.ucobBurst=nil end\nself.used=true",
							name = "Draw Burst cones",
							uuid = "15e2ba67-4ac9-7b94-bc92-f16f263b28aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P2 Thermionic Burst - Draw cones",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -2,
				uuid = "04ac32ca-4476-39b9-b905-5b57959da243",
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
							actionLua = "-- Heavensfall knocks back ~10y from arena center (log 03-12: 7.3->14.7, 10.3->19.9).\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.pos then return end\nlocal x,z=p.pos.x,p.pos.z\nlocal d=math.sqrt(x*x+z*z)\nlocal dx,dz\nif d<0.1 then dx,dz=0,1 else dx,dz=x/d,z/d end\nlocal kb=10\nlocal dest={x=x+dx*kb,y=p.pos.y,z=z+dz*kb}\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal col=(d+kb)>21 and GUI:ColorConvertFloat4ToU32(1,.2,.2,.7) or GUI:ColorConvertFloat4ToU32(1,.85,.1,.7)\nlocal drawer=TensorCore.getStaticDrawer(col,2)\ndrawer:addArrow(x,p.pos.y,z,TensorCore.getHeadingToTarget(p.pos,dest),kb-1,0.35,1,0.9,false,flags)\ndrawer:addCircle(dest.x,dest.y,dest.z,0.6,false,flags)",
							name = "Draw knockback landing",
							uuid = "646d53f2-669e-a8d8-8a50-e39795002670",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "[LPDU] P1 end Heavensfall - Knockback landing helper",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 0.3,
				timerStartOffset = -6,
				uuid = "aaf53d5e-7de0-e6e3-8e3e-d2ec6fd01a7d",
				version = 2,
			},
		},
	},
	[40] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "3bcdee53-a356-18cc-a677-e6713ed05252",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobOpeningSpreads\nif not s or now-s.started>20000 then s={started=now,resolved={},shapes={}} data.ucobOpeningSpreads=s end\nlocal slots={\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}\nfor _,slot in ipairs(slots) do\n local e=R.entOf(slot)\n if e and not s.resolved[e.id] then\n  if s.shapes[e.id] then Argus.deleteTimedShape(s.shapes[e.id]) end\n  local safe=true\n  for _,otherSlot in ipairs(slots) do\n   local other=R.entOf(otherSlot)\n   if other and other.id~=e.id then\n    local dx,dz=e.pos.x-other.pos.x,e.pos.z-other.pos.z\n    if dx*dx+dz*dz<16 then safe=false break end\n   end\n  end\n  local color=safe and GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65) or GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65)\n  local drawer=TensorCore.getStaticDrawer(color,2)\n  s.shapes[e.id]=drawer:addTimedCircleOnEnt(350,e.id,4,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "P2 opener Meteor Stream spacing circles",
							uuid = "4d1c93d4-0595-d9ed-887d-fadf80334c31",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 205.5,
				name = "P2 opener Meteor Stream spacing circles",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 40,
				timerEndOffset = 3.0999999046326,
				timerStartOffset = -5.5999999046326,
				uuid = "0806959d-1cbe-624b-9de6-ecce5f382c5e",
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
							actionLua = "local s=data.ucobOpeningSpreads\nif s then\n s.resolved[eventArgs.targetID]=true\n if s.shapes[eventArgs.targetID] then Argus.deleteTimedShape(s.shapes[eventArgs.targetID]) s.shapes[eventArgs.targetID]=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"691cb2f2-8052-79be-9e4b-ac3a9cf87355",
									true,
								},
							},
							name = "P2 opener Meteor Stream circle hit cleanup",
							uuid = "7703eb4f-6e35-f8eb-bd57-89f64688a4f1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9920,
							},
							uuid = "691cb2f2-8052-79be-9e4b-ac3a9cf87355",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 205.5,
				name = "P2 opener Meteor Stream circle hit cleanup",
				timeRange = true,
				timelineIndex = 40,
				timerEndOffset = 4,
				timerStartOffset = -6,
				uuid = "97a387d9-0aad-9300-90c2-2979dd2ff00b",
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
							actionLua = "TensorCore.addAlertText(4000, 'Spread', 1, 2, true, 75)\nself.used=true",
							name = "Spread callout",
							uuid = "dabd4155-6278-fbba-8887-d7923ec52feb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 205.5,
				name = "[LPDU] Meteor Stream - spread callout",
				timelineIndex = 40,
				timerOffset = -3,
				uuid = "c8ee6c35-232e-9065-b28b-a78a765f745e",
				version = 2,
			},
		},
	},
	[44] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "7de50f15-08ee-d0be-b96a-ed2f352faee4",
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
							actionLua = "data.ucobP2LandingRegroup={boss=eventArgs.entityID,expires=Now()+9000}\nself.used=true",
							conditions = 
							{
								
								{
									"29f8327c-e118-f47f-ab62-5595f22c8882",
									true,
								},
							},
							name = "Landing Resolved Capture",
							uuid = "267f5ddb-2213-99f3-b1ba-9478da54a1c4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9921,
							},
							uuid = "29f8327c-e118-f47f-ab62-5595f22c8882",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 211.5,
				name = "[LPDU] P2 Opener - Landing Resolved Capture",
				timeRange = true,
				timelineIndex = 44,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "c123987e-743c-ce7e-bd0b-ee277fbb70b8",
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
							actionLua = "local nael\nfor _,e in pairs(TensorCore.entityList('contentid=2612') or {}) do\n if e.pos then nael=e break end\nend\nif not nael then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.35),2)\nd:addCircle(nael.pos.x,nael.pos.y,nael.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Draw Dalamud Dive circle at Nael",
							uuid = "32644dcd-bca8-2647-99ff-81a5fc4d4f95",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 211.5,
				name = "[LPDU] P2 Dalamud Dive - Tank circle",
				timeRange = true,
				timelineIndex = 44,
				timerEndOffset = 1.5,
				timerStartOffset = -5,
				uuid = "ee1acc27-8aca-7c5b-8a45-f14b11b792a1",
				version = 2,
			},
		},
	},
	[45] = 
	{
		
		{
			data = 
			{
				name = "[MCH] Precast Potion",
				uuid = "62417090-c38b-837f-8991-9b6c422c5d7b",
				version = 2,
			},
			inheritedObjectUUID = "c443b543-f7e6-e221-a19b-d1026b0ee158",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "b90758c2-c24e-3d73-9f5f-fbc398d2f1ab",
				version = 2,
			},
			inheritedObjectUUID = "c4b01397-183e-c938-8e5e-6aece58a26ef",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "8b4dab66-41b2-4668-8f2d-19ba9af27896",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"b846c20a-319d-cb2a-98a2-8e9ac808d0fa",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "b846c20a-319d-cb2a-98a2-8e9ac808d0fa",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "4ae11575-ae15-fe2c-b61e-09dc71ae9e24",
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
							actionLua = "local cones=data.ucobTransitionSlices\nif cones and Now()<cones.expires then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobP2LandingRegroup\nif not R or not R.current() or not R.isReady() or not p or not s or Now()>=s.expires then self.used=true return end\nlocal slot=R.mySlot()\nif not slot or slot==\"T1\" or slot==\"T2\" then self.used=true return end\nlocal b=TensorCore.mGetEntity(s.boss)\nif not b or b.contentid~=2612 then self.used=true return end\nlocal dest={x=b.pos.x-math.sin(b.pos.h)*3,y=b.pos.y,z=b.pos.z-math.cos(b.pos.h)*3}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Regroup Behind Boss - Non Tanks",
							uuid = "b5621ea9-a979-4ece-bdda-652698e4bd09",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 213.5,
				name = "[LPDU] P2 Opener - Regroup Behind Boss - Non Tanks",
				timeRange = true,
				timelineIndex = 45,
				timerEndOffset = 6.5,
				uuid = "0389878e-ad5d-bc2c-aac0-15e4b87140fb",
				version = 2,
			},
		},
	},
	[47] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "6710c34b-27d3-47ee-8aef-6e586e57e0aa",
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
							actionLua = "local t=eventArgs.line.line\nlocal mode=nil\nlocal nextMode=nil\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then mode=\"in\";nextMode=\"out\"\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) or t:find(\"Take fire, O hallowed moon\",1,true) or t:find(\"From on high I descend, the hallowed moon to call\",1,true) then mode=\"in\"\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) or t:find(\"From on high I descend, the iron path to walk\",1,true) then mode=\"out\" end\nif mode then\n data.ucobThunderMode={mode=mode,nextMode=nextMode}\n for id,e in pairs(EntityList(\"\")) do if e.contentid==2612 then data.ucobThunderNael=id;break end end\nend\nself.used=true",
							name = "P2 Thunder in out quote capture",
							uuid = "ad8304a3-b311-0268-9799-2428c3904769",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder in out quote capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "d9128fa6-fb6b-618d-a23f-39cdca0204b6",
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
							actionLua = "local s=data.ucobThunderMode\nif s and s.nextMode then s.mode=s.nextMode;s.nextMode=nil end\nself.used=true",
							conditions = 
							{
								
								{
									"b0dc52b5-2826-07fc-8492-9bb2195e9636",
									true,
								},
							},
							name = "P2 Thunder update after Dynamo",
							uuid = "5e7e0dda-fbf6-d156-af19-b2ea5c26aa38",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9916,
							},
							uuid = "b0dc52b5-2826-07fc-8492-9bb2195e9636",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder update after Dynamo",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "08a2ab7e-e97f-4003-8bee-8b2652f485ad",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif R and R.current() then\n local targets={}\n for _,id in ipairs(eventArgs.hitTargets) do if R.slotOf(id) then targets[#targets+1]=id end end\n local order={T1=1,H1=2,M1=3,R1=4,T2=5,H2=6,M2=7,R2=8}\n table.sort(targets,function(a,b) return order[R.slotOf(a)]<order[R.slotOf(b)] end)\n data.ucobThunderTargets=targets\nend\nself.used=true",
							conditions = 
							{
								
								{
									"5a4c2701-ffbf-5297-9cfd-1079e8dba9ed",
									true,
								},
							},
							name = "P2 Thunder both targets capture",
							uuid = "2682927b-f603-484b-ac2e-29102c2dc628",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9927,
							},
							uuid = "5a4c2701-ffbf-5297-9cfd-1079e8dba9ed",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder both targets capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "17d2de97-5b51-f73b-ae9c-961160f28cf0",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal targets=data.ucobThunderTargets\nif not R or not R.current() or not targets then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.15,0.5),2)\nfor _,id in ipairs(targets) do\n local e=TensorCore.mGetEntity(id)\n if e and id~=R.idOf(R.mySlot()) then d:addCircle(e.pos.x,e.pos.y,e.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nif not R.isReady() then self.used=true return end\nlocal rank=nil\nfor i,id in ipairs(targets) do if id==R.idOf(R.mySlot()) then rank=i end end\nlocal s=data.ucobThunderMode\nlocal n=data.ucobThunderNael and TensorCore.mGetEntity(data.ucobThunderNael)\nif not rank or not s or not n then self.used=true return end\nlocal radius=s.mode==\"out\" and 11 or 5\nlocal side=rank==1 and -1 or 1\nlocal dest={x=n.pos.x+side*radius*0.70710678,y=n.pos.y,z=n.pos.z-radius*0.70710678}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P2 Thunder circles and north personal arrows",
							uuid = "8895186c-bacf-e694-89bf-e2f46419f059",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder circles and north personal arrows",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "2a4e18a4-8585-9258-9982-dd7e0ffb21e5",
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
							actionLua = "data.ucobThunderTargets=nil\nself.used=true",
							conditions = 
							{
								
								{
									"9554450f-faa3-81e6-af93-be557b72475d",
									true,
								},
							},
							name = "P2 Thunder explosion cleanup",
							uuid = "06c060f8-fda9-2e97-8e23-3b06a78d88e5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9928,
							},
							uuid = "9554450f-faa3-81e6-af93-be557b72475d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder explosion cleanup",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "faf42297-696b-a37c-8d8c-9d7f4a651503",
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
							actionLua = "data.ucobDoomWave={started=Now(),seen=false,first=nil,warned=false}\nself.used=true",
							conditions = 
							{
								
								{
									"1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
									true,
								},
							},
							name = "Doom priority tracking",
							uuid = "6190aa6e-b85d-a3d1-97ba-a6c499281782",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t=data.ucobDoomCWLast\nif t==nil or Now()-t>5000 then\n data.ucobDoomCWLast=Now()\n local tts=data.ucobDoomCWSpoken~=true\n data.ucobDoomCWSpoken=true\n TensorCore.addAlertText(4000, 'Dodge clockwise around boss', 1, 2, tts, 75)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
									true,
								},
							},
							name = "Clockwise call (once per wave)",
							uuid = "149fc2ce-93d7-d9ed-a945-f1559f618da8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9929,
							},
							uuid = "1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom clockwise dodge alert",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "c63b7751-9a4d-ec76-a40d-25c3927ccc41",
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
							actionLua = "local s=data.ucobDoomWave\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not s or not R or not R.current() then self.used=true return end\nlocal slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\nlocal first=nil\nlocal remaining=math.huge\nfor _,slot in ipairs(slots) do\n local id=R.idOf(slot)\n if id then\n local b=TensorCore.getBuff(id,210)\n if b and b.duration>0 and b.duration<remaining then first=id;remaining=b.duration end\n end\nend\ns.first=first;s.remaining=remaining\nif first then s.seen=true\nelseif s.seen or Now()-s.started>2500 then data.ucobDoomWave=nil end\nself.used=true",
							name = "Doom priority tracking",
							uuid = "f126103b-6394-bbb6-9836-b500ec2a3d0c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom shortest remaining duration tracking",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "ed7e2970-05e1-7f2b-a3c7-9f5e5f25cfaa",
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
							actionLua = "local s=data.ucobDoomWave\nif s and s.first then\n local e=TensorCore.mGetEntity(s.first)\n if e and TensorCore.getBuff(e,210) then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.7,0.15,1,0.8),2)\n d:addCircle(e.pos.x,e.pos.y,e.pos.z,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Doom priority tracking",
							uuid = "7605d3d6-2b75-69a5-89d7-6c94324296eb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom purple circle shortest player only",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "dbf1d1d5-544c-93dc-b874-18f756231f8c",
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
							alertPriority = 2,
							alertTTS = true,
							alertText = "Cleanse doom",
							conditions = 
							{
								
								{
									"3079025d-870a-13e0-8352-44365c2a0d32",
									true,
								},
							},
							uuid = "b0cf00b8-4183-f74b-9ac2-5d74644e8d5a",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local wave=data.ucobDoomWave\nif wave then wave.warned=true end\nself.used=true",
							conditions = 
							{
								
								{
									"3079025d-870a-13e0-8352-44365c2a0d32",
									true,
								},
							},
							name = "Remember personal cleanse prompt",
							uuid = "a04bd133-4948-1ce7-bfec-ce6baa37df1a",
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
							conditionLua = "local wave=data.ucobDoomWave\nlocal s=data.ucobCleansePatches\nif not wave or wave.warned or not s then return false end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or wave.first~=p.id or s.owner~=p.id or not TensorCore.getBuff(p,210) then return false end\nlocal q=s.patches[1]\nreturn q~=nil and Now()<q.expires",
							dequeueIfLuaFalse = true,
							name = "Own turn and blue cleanse patch",
							uuid = "3079025d-870a-13e0-8352-44365c2a0d32",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom personal cleanse alert",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "1b07af74-6e37-a911-a489-f0b7bf1eba1b",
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
							actionLua = "data.ucobCleansePatches={patches={},owner=nil}\nself.used=true",
							conditions = 
							{
								
								{
									"b02d25a8-b5dd-63c6-bf9c-95bfd87e77c1",
									true,
								},
							},
							name = "P2 Doom Cleanse - New Wave",
							uuid = "24d97619-8594-b0e6-9b1f-281d6313a65f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9929,
							},
							uuid = "b02d25a8-b5dd-63c6-bf9c-95bfd87e77c1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "[LPDU] P2 Doom Cleanse - New Wave",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "5b97623a-9c4f-a91a-bcec-030f8c670ac0",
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
							actionLua = "if eventArgs.entityContentID==2003412 and eventArgs.radius>0 and eventArgs.radius<=1.1 then\n local s=data.ucobCleansePatches\n if s then\n  local duplicate=false\n  for _,q in ipairs(s.patches) do if q.id==eventArgs.entityID then duplicate=true break end end\n  if not duplicate then s.patches[#s.patches+1]={id=eventArgs.entityID,x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,expires=Now()+12000} end\n end\nend\nself.used=true",
							name = "P2 Doom Cleanse - Actual Patch Capture",
							uuid = "454f5e5d-5c1a-b6d3-98ea-d315eae7b807",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 29,
				loop = true,
				mechanicTime = 222.1,
				name = "[LPDU] P2 Doom Cleanse - Actual Patch Capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "d1303b50-7091-ea0e-b202-98f7c2d1284d",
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
							actionLua = "local s=data.ucobCleansePatches\nlocal wave=data.ucobDoomWave\nif not s then self.used=true return end\nlocal first=wave and wave.first or nil\nif s.owner and s.owner~=first then table.remove(s.patches,1) end\ns.owner=first\nwhile s.patches[1] and Now()>=s.patches[1].expires do table.remove(s.patches,1) end\nself.used=true",
							name = "P2 Doom Cleanse - Priority Handoff",
							uuid = "6f0be4ab-c063-32fe-9437-21522b43f65a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "[LPDU] P2 Doom Cleanse - Priority Handoff",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "92f1da41-7029-a89a-b78a-0c8c984b3446",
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
							actionLua = "local s=data.ucobCleansePatches\nlocal wave=data.ucobDoomWave\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or not wave or not p or not R or not R.current() or not R.isReady() or wave.first~=p.id or s.owner~=p.id or not TensorCore.getBuff(p,210) then self.used=true return end\nlocal q=s.patches[1]\nif q and Now()<q.expires then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.1,0.85,1,0.7),2)\n d:addCircle(q.x,q.y,q.z,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n local dest={x=q.x,y=q.y,z=q.z}\n local dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\n local distance=math.sqrt(dx*dx+dz*dz)\n if distance>0.8 then\n  local tip=math.min(1.5,distance*0.35)\n  local arrow=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\n  arrow:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "P2 Doom Cleanse - Shortest Doom Personal Patch",
							uuid = "0bbb9009-6544-b9d9-b1a0-bd5caaf95c29",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "[LPDU] P2 Doom Cleanse - Shortest Doom Personal Patch",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "52d84831-072a-ce13-b05d-e5d09a711614",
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
							actionLua = "data.ucobLPDUDragons={slots={},count=0}\ndata.ucobLPDUDives=nil\nself.used=true",
							conditions = 
							{
								
								{
									"78d9b514-16e5-3a18-b2c1-df71d71626c7",
									true,
								},
							},
							name = "Dragon Pattern Reset",
							uuid = "3713e044-ba06-05b5-9ea6-72f4217e2c73",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9922,
							},
							uuid = "78d9b514-16e5-3a18-b2c1-df71d71626c7",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 222.1,
				name = "[LPDU] P2 Dragon Dives - Dragon Pattern Reset",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 10,
				timerStartOffset = -25,
				uuid = "a9d5d8be-be36-cf8b-89b7-c73bafe35658",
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
							actionLua = "local cid=eventArgs.entityContentID\nif cid==2630 or cid==2631 or cid==2632 or cid==6957 or cid==6958 then\n local e=TensorCore.mGetEntity(eventArgs.entityID)\n local s=data.ucobLPDUDragons\n if e and s then\n  local x,z=e.pos.x,e.pos.z\n  if x*x+z*z>400 then\n   local angle=math.atan2(x,-z)\n   local slot=math.floor(angle/(math.pi/4)+0.5)%8\n   if not s.slots[slot] then s.slots[slot]=true s.count=s.count+1 end\n  end\n end\nend\nself.used=true",
							name = "Dragon Position Capture",
							uuid = "f5cf169c-08bb-a14b-ba6a-1f91356ce05a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 5,
				loop = true,
				mechanicTime = 222.1,
				name = "[LPDU] P2 Dragon Dives - Dragon Position Capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 20,
				timerStartOffset = -25,
				uuid = "104c7a66-2a20-26d3-9f4a-c79f9e02f58a",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif p then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.15,.15,.5),2)\n d:addCircle(p.pos.x,p.pos.y,p.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9e636904-7e8d-22c4-b80b-96b3de0e5358",
									true,
								},
							},
							name = "Own lightning spread circle",
							uuid = "4c2ae9a7-4854-8506-b482-b09c6ac54c11",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffID = 466,
							category = "Self",
							name = "Own Thunderstruck",
							uuid = "9e636904-7e8d-22c4-b80b-96b3de0e5358",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 own Thunderstruck debuff circle",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "8fc1262d-a085-cf40-ab7e-d584c0ba3f1f",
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
							alertDuration = 4000,
							alertTTS = true,
							alertText = "Lightning on you, spread!",
							conditions = 
							{
								
								{
									"5e517670-d02f-97f6-9764-31761c211658",
									true,
								},
								
								{
									"efb90db0-6413-054d-8d13-8288c76c0d94",
									true,
								},
							},
							uuid = "5a3e7695-65d0-5a05-8811-7398c6682ce0",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if data.ucobThunderBuffCalled~=true then\n local p=TensorCore.mGetPlayer()\n local b=p and TensorCore.getBuff(p,466)\n local ms=b and b.duration and b.duration*1000 or 0\n -- Skip if the 9927 cast cue already drew a countdown for this debuff.\n if p and ms>300 and not (data.ucobOwnThunderCall and Now()-data.ucobOwnThunderCall<3000) then\n  data.ucobOwnThunderCall=Now()\n  AnyoneCore.addWorldTextCountdownOnEnt(ms,p.id,0xFFFFFFFF,true,1.35,2.1,0,\"Spread \")\n end\nend\ndata.ucobThunderBuffCalled=true\nself.used=true",
							conditions = 
							{
								
								{
									"5e517670-d02f-97f6-9764-31761c211658",
									true,
								},
							},
							name = "Remember own lightning call",
							uuid = "1f5d45bc-3762-d72c-af92-75a1aa21e2a1",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.ucobThunderBuffCalled=nil\nself.used=true",
							conditions = 
							{
								
								{
									"5e517670-d02f-97f6-9764-31761c211658",
									false,
								},
							},
							name = "Rearm after lightning clears",
							uuid = "e973158b-3276-b1b0-aa7a-67fb81da1e7d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffID = 466,
							category = "Self",
							dequeueIfLuaFalse = true,
							name = "Own Thunderstruck",
							uuid = "5e517670-d02f-97f6-9764-31761c211658",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return data.ucobThunderBuffCalled~=true",
							dequeueIfLuaFalse = true,
							name = "Not called this debuff",
							uuid = "efb90db0-6413-054d-8d13-8288c76c0d94",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "P2 own Thunderstruck spread alert",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "8065baef-0720-efba-8cb9-06024b8747e0",
				version = 2,
			},
		},
	},
	[48] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "cb1889f4-1356-ce5f-bdd9-3b7307f13baf",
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
							actionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then seq={9916,9915}\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) then seq={9916,9917}\nelseif t:find(\"Take fire, O hallowed moon\",1,true) then seq={9917,9916}\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) then seq={9917,9915}\nelseif t:find(\"From on high I descend, the hallowed moon to call\",1,true) then seq={9918,9916}\nelseif t:find(\"From on high I descend, the iron path to walk\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the iron path to call\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916,9920}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918,9920}\nelseif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918}\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nend\nif seq then\n local now=Now()\n local previous=data.ucobNaelPersonalCallouts\n if not previous or previous.text~=t or now>=previous.expires then\n  data.ucobNaelPersonalCallouts={seq=seq,step=1,text=t,started=now,expires=now+20000,initialCalled=false}\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"cc02b125-cc1c-3f6d-8e20-4eef58ca07c5",
									true,
								},
							},
							name = "Capture quote state",
							uuid = "478a33b1-349f-dc77-9203-cd4cd7475f75",
							version = 2.1,
						},
						inheritedIndex = 1,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobNaelPersonalCallouts\nif s and s.step==1 and not s.positionCountdown and s.firstTimerFor~=s.started and Now()<s.expires and not data.ucobAddsQuote174 then\n local first=s.seq[1]\n local label=first==9915 and \"Out \" or first==9916 and \"In \"\n local remaining=s.started+5700-Now()\n local p=TensorCore.mGetPlayer()\n if label and remaining>0 and p and p.alive then\n  s.firstTimerFor=s.started\n  s.positionCountdown=AnyoneCore.addWorldTextCountdownOnEnt(remaining,p.id,0xFFFFFFFF,true,1.35,2.1,0,label)\n end\nend\nself.used=true",
							name = "First In/Out countdown",
							uuid = "3bbc0d84-1a06-e1c1-ada6-b7e5a766cfb4",
							version = 2.1,
						},
						inheritedIndex = 2,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobNaelPersonalCallouts\nif s and Now()<s.expires and s.seq[s.step] and s.calledStep~=s.step then\n s.calledStep=s.step\n self.used=true\nend",
							conditions = 
							{
								
								{
									"23dc5c1f-d4c3-41a8-ab1f-6f3d7668a109",
									true,
								},
								
								{
									"78c2f6bf-73a2-6518-9538-995fca8104de",
									true,
								},
							},
							name = "Claim one callout per step",
							uuid = "23b46a17-988b-ea90-ad99-fa58df435116",
							version = 2.1,
						},
						inheritedIndex = 3,
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "In",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"6b59f28b-fe0b-6260-83c5-11b4a5829ca8",
									true,
								},
							},
							endIfUsed = true,
							uuid = "3da996ff-773a-d6dd-a634-35d93f96e155",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "Out",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"ed3fa211-5aa5-ac89-b623-4776e091802c",
									true,
								},
							},
							endIfUsed = true,
							uuid = "a8aace30-169f-c100-906d-3d05e7acb272",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "Stack",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"7ef5e16d-56b2-6fbb-8286-9b76291ed970",
									true,
								},
							},
							endIfUsed = true,
							uuid = "f70caacd-127a-0a42-b3ff-069adced5720",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"87326fb6-dfd1-993d-a707-58d52355dc6d",
									true,
								},
							},
							endIfUsed = true,
							uuid = "7182fe6f-26a2-38a3-97be-8bc8987d2a58",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"abc2f3d5-861e-db3e-85f0-bb9c32047863",
									true,
								},
							},
							endIfUsed = true,
							uuid = "992d71c5-0a00-d6b9-81cc-d0fb028fc078",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true",
							endIfUsed = true,
							name = "Finish duplicate callout queue",
							uuid = "b4655a46-45a8-0610-a002-52800a5e7f09",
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
							conditionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then seq={9916,9915}\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) then seq={9916,9917}\nelseif t:find(\"Take fire, O hallowed moon\",1,true) then seq={9917,9916}\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) then seq={9917,9915}\nelseif t:find(\"From on high I descend, the hallowed moon to call\",1,true) then seq={9918,9916}\nelseif t:find(\"From on high I descend, the iron path to walk\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the iron path to call\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916,9920}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918,9920}\nelseif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918}\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nend\nlocal previous=data.ucobNaelPersonalCallouts\nreturn seq~=nil and (previous==nil or previous.text~=t or Now()>=previous.expires)",
							dequeueIfLuaFalse = true,
							name = "Recognized quote",
							uuid = "cc02b125-cc1c-3f6d-8e20-4eef58ca07c5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9916",
							name = "In",
							uuid = "6b59f28b-fe0b-6260-83c5-11b4a5829ca8",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9915",
							name = "Out",
							uuid = "ed3fa211-5aa5-ac89-b623-4776e091802c",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9917",
							name = "Stack",
							uuid = "7ef5e16d-56b2-6fbb-8286-9b76291ed970",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9918",
							name = "Spread",
							uuid = "87326fb6-dfd1-993d-a707-58d52355dc6d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9920",
							name = "Spread",
							uuid = "abc2f3d5-861e-db3e-85f0-bb9c32047863",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "478a33b1-349f-dc77-9203-cd4cd7475f75",
							category = "Action",
							name = "Quote step updated",
							uuid = "23dc5c1f-d4c3-41a8-ab1f-6f3d7668a109",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]~=nil and s.calledStep~=s.step",
							name = "Current step not announced",
							uuid = "78c2f6bf-73a2-6518-9538-995fca8104de",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "23b46a17-988b-ea90-ad99-fa58df435116",
							category = "Action",
							name = "Callout claimed in this queue",
							uuid = "9417c312-e372-0705-910b-b64ce6197822",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 230.6,
				name = "[LPDU] Nael Quotes - First Step",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 755,
				timerStartOffset = -15,
				uuid = "12c277ac-2691-9559-8ba1-ba24f45e015f",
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
							actionLua = "local quote=data.ucobNaelPersonalCallouts\nif not quote or Now()>=quote.expires or quote.seq[quote.step]~=eventArgs.spellID then\n self.used=true\n return\nend\nif quote.positionCountdown then\n AnyoneCore.removeTimedWorldText(quote.positionCountdown)\n quote.positionCountdown=nil\nend\nquote.step=quote.step+1\nlocal nextSpell=quote.seq[quote.step]\nlocal label=nextSpell==9915 and \"Out \" or nextSpell==9916 and \"In \" or nil\n-- The adds-phase quote reaction draws its own countdowns.\nif label and not data.ucobAddsQuote174 then\n local player=TensorCore.mGetPlayer()\n if player and player.alive then\n  quote.positionCountdown=AnyoneCore.addWorldTextCountdownOnEnt(3050,player.id,0xFFFFFFFF,true,1.35,2.1,0,label)\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"55f63b8c-501e-20a9-b157-8bd2ba5a9427",
									true,
								},
								
								{
									"42055d24-56da-9cd2-982b-eb518a9fad74",
									true,
								},
							},
							name = "Advance resolved step",
							uuid = "7ef9748f-7cfb-e83a-a317-85f955862208",
							version = 2.1,
						},
						inheritedIndex = 1,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobNaelPersonalCallouts\nif s and Now()<s.expires and s.seq[s.step] and s.calledStep~=s.step then\n s.calledStep=s.step\n self.used=true\nend",
							conditions = 
							{
								
								{
									"a391dc47-e7a0-cee8-91e3-163473e65324",
									true,
								},
								
								{
									"6d6910ba-177b-8174-8195-802cfaae09e1",
									true,
								},
							},
							name = "Claim one callout per step",
							uuid = "c09c56e5-decc-658c-98f5-da248092b36e",
							version = 2.1,
						},
						inheritedIndex = 2,
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertTTS = true,
							alertText = "In",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"c9fdfc4b-bdde-1a01-9aca-8fbf8d6b337d",
									true,
								},
							},
							endIfUsed = true,
							uuid = "ed0bec36-c340-bb82-9516-7cfa740c70ff",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertTTS = true,
							alertText = "Out",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"551fc9fc-4600-2a28-9bfc-cec1e7417cc6",
									true,
								},
							},
							endIfUsed = true,
							uuid = "9764fe1c-25a7-95ad-a15e-9cd9e6ee3063",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertTTS = true,
							alertText = "Stack",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"53b8e121-a2bb-7542-be73-cb81b1806f8c",
									true,
								},
							},
							endIfUsed = true,
							uuid = "653cfc6a-4a23-2d75-b039-b87f754bb9cb",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertTTS = true,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"33bcd0bd-8818-5f75-a469-af89e04dd1ef",
									true,
								},
							},
							endIfUsed = true,
							uuid = "3316661d-aecc-0c3e-9b06-9b01d20b67a2",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertTTS = true,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"166373eb-3312-42f2-be4b-1f0d85508745",
									true,
								},
							},
							endIfUsed = true,
							uuid = "be9c2739-94b4-8a94-968b-559abbdd270b",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true",
							conditions = 
							{
								
								{
									"a391dc47-e7a0-cee8-91e3-163473e65324",
									true,
								},
								
								{
									"3b8be373-e09f-c19b-bff3-3e0ec14d169f",
									true,
								},
							},
							endIfUsed = true,
							name = "Finish completed sequence",
							uuid = "6ac096bf-39f6-e5cd-ba11-749750aaf737",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true",
							endIfUsed = true,
							name = "Finish duplicate callout queue",
							uuid = "886ec4cd-c772-c3f3-8103-ce52d8261d6f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
								9920,
							},
							uuid = "55f63b8c-501e-20a9-b157-8bd2ba5a9427",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==eventArgs.spellID",
							dequeueIfLuaFalse = true,
							name = "Resolve current quote step",
							uuid = "42055d24-56da-9cd2-982b-eb518a9fad74",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9916",
							name = "In",
							uuid = "c9fdfc4b-bdde-1a01-9aca-8fbf8d6b337d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9915",
							name = "Out",
							uuid = "551fc9fc-4600-2a28-9bfc-cec1e7417cc6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9917",
							name = "Stack",
							uuid = "53b8e121-a2bb-7542-be73-cb81b1806f8c",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9918",
							name = "Spread",
							uuid = "33bcd0bd-8818-5f75-a469-af89e04dd1ef",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9920",
							name = "Spread",
							uuid = "166373eb-3312-42f2-be4b-1f0d85508745",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "7ef9748f-7cfb-e83a-a317-85f955862208",
							category = "Action",
							name = "Quote step updated",
							uuid = "a391dc47-e7a0-cee8-91e3-163473e65324",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and s.seq[s.step]==nil",
							name = "Sequence complete",
							uuid = "3b8be373-e09f-c19b-bff3-3e0ec14d169f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]~=nil and s.calledStep~=s.step",
							name = "Current step not announced",
							uuid = "6d6910ba-177b-8174-8195-802cfaae09e1",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "c09c56e5-decc-658c-98f5-da248092b36e",
							category = "Action",
							name = "Callout claimed in this queue",
							uuid = "a7888a14-2ded-f255-9eb0-dfa05bc9728e",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 230.6,
				name = "[LPDU] Nael Quotes - Next Step",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 755,
				timerStartOffset = -15,
				uuid = "4d1c8790-fced-9181-aa8a-f9df06a75dea",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal targeted=false\nfor _,id in ipairs(eventArgs.hitTargets or {}) do if id==p.id then targeted=true;break end end\nif not targeted or (data.ucobOwnThunderCall and Now()-data.ucobOwnThunderCall<1000) then self.used=true return end\ndata.ucobOwnThunderCall=Now()\nAnyoneCore.addWorldTextCountdown(6000,setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+.3 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.85)\nself.used=true",
							conditions = 
							{
								
								{
									"a9a0b0ff-e980-43b0-8cc4-8a31a9face61",
									true,
								},
							},
							name = "Own Thunder spread cue",
							uuid = "f6fb6d1b-0188-8845-ab58-653fa5258eb5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Thunder application",
							spellIDList = 
							{
								9927,
							},
							uuid = "a9a0b0ff-e980-43b0-8cc4-8a31a9face61",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 230.6,
				name = "[LPDU] P2 Thunderstruck - Personal spread call and countdown",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 180,
				timerStartOffset = -40,
				uuid = "0efbaafa-1114-7005-b772-2a4402c91f20",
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
							actionLua = "local s=data.ucobBeamTiming\nlocal now=Now()\nif not s or now>=s.expires or s.dive then self.used=true return end\nlocal id=s.seq[s.step]\nif id~=9915 and id~=9916 then self.used=true return end\nif now>s.nextAt+600 then self.used=true return end\nlocal nael\nfor _,e in pairs(TensorCore.entityList('contentid=2612') or {}) do\n if e.targetable then nael=e break end\n nael=nael or e\nend\nif not nael or not nael.pos then self.used=true return end\nlocal danger = TensorCore.getStaticDrawer(0x600000FF, 2)\nlocal p = nael.pos\nif id == 9915 then\n danger:addCircle(p.x, p.y, p.z, 8.55, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nelse\n danger:addDonut(p.x, p.y, p.z, 6, 22, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nlocal channel = Argus2.getNextUnusedChannel(true)\nif type(channel) ~= \"number\" or channel < 0 or channel > 31 then return end\nlocal flags = Argus2.RenderFlags\nlocal base = flags.FLAG_WARP_TERRAIN + flags.FLAG_OCCLUSION_BASE\nlocal blocker = flags.FLAG_WARP_TERRAIN + flags.FLAG_OCCLUDE\nlocal safe = TensorCore.getStaticDrawer(0x5000FF00, 1, channel, base)\nlocal mask = TensorCore.getStaticDrawer(0xFFFFFFFF, 0, channel, blocker)\nsafe:addCircle(0, p.y, 0, 21, false, base)\nif id == 9915 then\n mask:addCircle(p.x, p.y, p.z, 8.55, false, blocker)\nelse\n mask:addDonut(p.x, p.y, p.z, 6, 22, false, blocker)\nend\n-- In/Out callout comes from [LPDU] Nael Quotes - First/Next Step\nself.used=true",
							name = "Draw current In/Out AoE",
							uuid = "8cae45cb-fbf3-d43c-b992-59cd919201f9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 230.6,
				name = "[LPDU] P2 Nael Quote - Iron Chariot circle and Lunar Dynamo donut",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 88,
				timerStartOffset = -3,
				uuid = "8f459173-6d5b-7dab-91ef-e2a8845e3d16",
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
							actionLua = "if eventArgs.spellID==9927 then\n local t={}\n for _,id in ipairs(eventArgs.hitTargets or {}) do t[#t+1]=id end\n if #t>0 then data.ucobThunder={targets=t,expires=Now()+9000} end\nelse\n data.ucobThunder=nil\nend\nself.used=true",
							conditions = 
							{
								
								{
									"6871baca-0b7a-c9ae-af85-e2b58c9d485b",
									true,
								},
							},
							name = "Store or clear Thunderstruck spread",
							uuid = "7bfaeeac-0fb0-41c8-97bf-a3b0fd71b03c",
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
							conditionLua = "return eventArgs.spellID == 9927 or eventArgs.spellID == 9928",
							dequeueIfLuaFalse = true,
							name = "Chain Lightning cast",
							uuid = "6871baca-0b7a-c9ae-af85-e2b58c9d485b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 230.6,
				name = "P2 Chain Lightning - Capture Thunderstruck targets",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 82,
				timerStartOffset = -3,
				uuid = "c4254b23-56be-f06d-b672-6f5356f53af3",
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
							actionLua = "local s=data.ucobThunder\nif not s then self.used=true return end\nif Now()>=s.expires then data.ucobThunder=nil self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.6,.4,1,.35),2)\nlocal mine=false\nfor _,id in ipairs(s.targets) do\n local e=TensorCore.mGetEntity(id)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\n if p and p.id==id then mine=true end\nend\nif mine and not s.called then s.called=true TensorCore.addAlertText(3000, 'Spread', 1, 2, true, 75) end\nself.used=true",
							name = "Draw Thunderstruck spread r5",
							uuid = "e4eb2e31-9d5b-1ed2-8521-2a3e553a5c41",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 230.6,
				name = "P2 Chain Lightning - Spread circles and callout",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 82,
				timerStartOffset = -3,
				uuid = "9ad2aec6-81c6-e4ed-a69a-84e68c78af09",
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
							actionLua = "local s=data.ucobBeamTiming\nlocal now=Now()\nif not s or now>=s.expires or s.dive then self.used=true return end\nlocal id=s.seq[s.step]\nif id~=9918 and id~=9920 then self.used=true return end\nif now>s.nextAt+600 then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal r=(id==9918) and 3 or 4\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.6,.4,1,.3),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,r,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\n-- Spread callout comes from [LPDU] Nael Quotes - First/Next Step\nself.used=true",
							name = "Draw spread circles around every player",
							uuid = "810d6f48-e628-53e7-aeed-c8b30ea1db1f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 230.6,
				name = "[LPDU] P2 Nael Quote - Raven Dive and Meteor Stream spread circles",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 88,
				timerStartOffset = -3,
				uuid = "bfeecdaa-ad72-5bc0-8e97-b1eae0db7642",
				version = 2,
			},
		},
	},
	[50] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "e137c0da-cb05-2773-b139-4f8489ec4015",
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
							actionLua = "local s=data.ucobWings\nif not s then s={};data.ucobWings=s end\ns[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,r=eventArgs.aoeLength or 4,expires=Now()+(eventArgs.duration or 2.7)*1000}\nself.used=true",
							conditions = 
							{
								
								{
									"2631ff54-1d63-23e9-a526-bfb2f3c7155a",
									true,
								},
							},
							name = "Store Wings circle",
							uuid = "e35542a8-0efd-c3f7-abdb-a570a01c4150",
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
							conditionLua = "return eventArgs.aoeID == 9930",
							dequeueIfLuaFalse = true,
							name = "Wings of Salvation AOE",
							uuid = "2631ff54-1d63-23e9-a526-bfb2f3c7155a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 239.1,
				name = "P2 Wings of Salvation - Capture circles",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 45,
				timerStartOffset = -3,
				uuid = "18d62b16-e847-ac59-9e2f-5d7a9d11532c",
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
							actionLua = "local s=data.ucobWings\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.45,.1,.35),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else d:addCircle(c.x,c.y,c.z,c.r,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw Wings circles",
							uuid = "a3969d94-c2e9-0a7c-a388-a53368a83dec",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 239.1,
				name = "P2 Wings of Salvation - Draw circles",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 45,
				timerStartOffset = -3,
				uuid = "01874400-e850-02c6-afdb-3dd605038aec",
				version = 2,
			},
		},
	},
	[51] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5ce3cbf7-125c-36a9-8f15-92b3b51d0567",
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
							actionLua = "data.ucobFireGuide51={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"3304c236-49cc-23d5-8358-a98e961f98ba",
									true,
								},
							},
							name = "Nael Fire Tether 1 - Target capture",
							uuid = "ee9fd96a-a4be-99e8-a67c-7d4aed90b314",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "3304c236-49cc-23d5-8358-a98e961f98ba",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 241.1,
				name = "[LPDU] Nael Fire Tether 1 - Target capture",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "fc39a95f-ba0a-ba80-a08b-6012ab813077",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"32d4555f-68eb-7855-bd57-a978295415a9",
									true,
								},
							},
							uuid = "87d184be-2e40-c155-b2cd-3e48919ad8c8",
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
							conditionLua = "local s=data.ucobFireGuide51\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=1==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "32d4555f-68eb-7855-bd57-a978295415a9",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[LPDU] Nael Fire Tether 1 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "74ac2185-1057-d117-8774-baa6e8220e09",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"40270b26-04a2-6e75-8ab3-a80d068901e0",
									true,
								},
							},
							uuid = "a44a6cfd-e927-baac-a96c-b6d83f2db558",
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
							conditionLua = "local s=data.ucobFireGuide51\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=1==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "40270b26-04a2-6e75-8ab3-a80d068901e0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[LPDU] Nael Fire Tether 1 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "77f89d04-38f2-fd3b-8379-c2de703ab272",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"6d9738cf-361a-aa85-839a-b4ff36c007f3",
									true,
								},
							},
							uuid = "a413b1c4-d285-1ce1-b2dc-d4a6bcd89730",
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
							conditionLua = "local s=data.ucobFireGuide51\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=1==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "6d9738cf-361a-aa85-839a-b4ff36c007f3",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[LPDU] Nael Fire Tether 1 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "0572d0ac-874a-4fc3-bcc2-8c2d94002b97",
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
							actionLua = "data.ucobFireGuide51=nil\nself.used=true",
							conditions = 
							{
								
								{
									"04929fe2-5a84-76c7-ab0a-c3dacb2bae24",
									true,
								},
							},
							name = "Nael Fire Tether 1 - Resolution",
							uuid = "845c9600-deb4-0a9d-ba7a-23a62da408a4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "04929fe2-5a84-76c7-ab0a-c3dacb2bae24",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 241.1,
				name = "[LPDU] Nael Fire Tether 1 - Resolution",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "3f65dddd-2ff9-53a3-871a-b7075e33f877",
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
							actionLua = "if eventArgs.newTetherID==5 and eventArgs.newTargetID and eventArgs.newTargetID~=0 then\n data.ucobFavorFireball={target=eventArgs.newTargetID,expires=Now()+9000}\nelse\n data.ucobFavorFireball=nil\nend\nself.used=true",
							conditions = 
							{
								
								{
									"e6d997ca-d4a7-ae5e-bf3b-bb36881ea486",
									true,
								},
							},
							name = "Store or clear Fireball tether target",
							uuid = "c65f4c0c-a10a-795e-bd1c-06609b21d803",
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
							conditionLua = "return eventArgs.sourceEntityContentID == 2630 and (eventArgs.newTetherID == 5 or eventArgs.oldTetherID == 5)",
							dequeueIfLuaFalse = true,
							name = "Firehorn tether",
							uuid = "e6d997ca-d4a7-ae5e-bf3b-bb36881ea486",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 241.1,
				name = "P2 Bahamut's Favor Fireball - Capture tether stack target",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 66,
				timerStartOffset = -8,
				uuid = "3a6f07bc-74fd-4269-82af-0c1109eae58b",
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
							actionLua = "local s=data.ucobFavorFireball\nif not s then self.used=true return end\nif Now()>=s.expires then data.ucobFavorFireball=nil self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t or not t.alive or not t.pos then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.45),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Green stack circle",
							uuid = "56f5d544-7a44-a2af-8b36-8be4eca57daa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 241.1,
				name = "P2 Bahamut's Favor Fireball - Stack circle",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 66,
				timerStartOffset = -8,
				uuid = "2704cbcd-d161-cd80-900b-d1af7976f965",
				version = 2,
			},
		},
	},
	[54] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "80e5bec6-49b9-a47f-b52c-7b3757326d94",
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
							actionLua = "data.ucobFireGuide54={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"b1aaab11-db4f-9422-a97c-2e4ca764d862",
									true,
								},
							},
							name = "Nael Fire Tether 2 - Target capture",
							uuid = "4825e7e9-cff3-1ab1-85f6-fbb1377199fa",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "b1aaab11-db4f-9422-a97c-2e4ca764d862",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 256,
				name = "[LPDU] Nael Fire Tether 2 - Target capture",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "4b114a16-88a7-18a4-a599-6f5b6b4b7ecb",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"3079816a-91d7-c471-a767-1a5f16c829cd",
									true,
								},
							},
							uuid = "c2bef4ff-6a0d-fee8-8177-365c017bb215",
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
							conditionLua = "local s=data.ucobFireGuide54\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=2==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "3079816a-91d7-c471-a767-1a5f16c829cd",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[LPDU] Nael Fire Tether 2 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "dff4fdc3-7904-eb0e-9eda-a3338e4efe02",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"60e427b5-a876-4f22-9fc5-db1a6c4a95ba",
									true,
								},
							},
							uuid = "5609af10-8bf2-8f2f-9538-4fba43dc2c0d",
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
							conditionLua = "local s=data.ucobFireGuide54\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=2==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "60e427b5-a876-4f22-9fc5-db1a6c4a95ba",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[LPDU] Nael Fire Tether 2 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "6ecdc4f3-7b0e-89aa-9b02-f7e3e52bab70",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"7844947b-7f6e-8758-9dc3-ffdf69d8552b",
									true,
								},
							},
							uuid = "54347f85-5b46-ca44-906b-f407c783f742",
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
							conditionLua = "local s=data.ucobFireGuide54\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=2==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "7844947b-7f6e-8758-9dc3-ffdf69d8552b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[LPDU] Nael Fire Tether 2 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "c56a3ad3-2d62-3613-95f8-a0b1c90a07f9",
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
							actionLua = "data.ucobFireGuide54=nil\nself.used=true",
							conditions = 
							{
								
								{
									"7ec4fe99-47c0-1c4a-ad76-3022d5f9e7ac",
									true,
								},
							},
							name = "Nael Fire Tether 2 - Resolution",
							uuid = "80759936-6491-e6d7-b923-ec60c2007503",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "7ec4fe99-47c0-1c4a-ad76-3022d5f9e7ac",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 256,
				name = "[LPDU] Nael Fire Tether 2 - Resolution",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "3aa2a042-e474-24f4-82fc-9f5de7925502",
				version = 2,
			},
		},
	},
	[60] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "fb46e884-654f-ff35-8714-6f48297ba0bc",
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
							actionLua = "data.ucobFireGuide60={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"c464d3f2-b7e7-bff2-8ba8-d27c104143bd",
									true,
								},
							},
							name = "Nael Fire Tether 3 - Target capture",
							uuid = "dcf1414b-9550-1c87-a9e3-7c467895712a",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "c464d3f2-b7e7-bff2-8ba8-d27c104143bd",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 281.9,
				name = "[LPDU] Nael Fire Tether 3 - Target capture",
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "35e75626-33e6-412b-aec4-a98a2654ce35",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"a57b7dd7-84f3-2306-b7f9-a659243d6dcb",
									true,
								},
							},
							uuid = "b99fc2a9-c603-bbb4-981b-e6e10493758d",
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
							conditionLua = "local s=data.ucobFireGuide60\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=3==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "a57b7dd7-84f3-2306-b7f9-a659243d6dcb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[LPDU] Nael Fire Tether 3 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "56bae871-bf1d-2e9e-a83a-9a57043e43e0",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"949ca82d-422e-2ac6-b0ef-ac78d2ad1470",
									true,
								},
							},
							uuid = "92a7e775-3c2f-2b1c-9ae0-3dfc1f733dc1",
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
							conditionLua = "local s=data.ucobFireGuide60\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=3==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "949ca82d-422e-2ac6-b0ef-ac78d2ad1470",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[LPDU] Nael Fire Tether 3 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "d85e7aa3-aad8-277e-b9cd-36eaf3687e25",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"cd3dd76f-19f8-4d9b-b010-3f0cfb7b23e8",
									true,
								},
							},
							uuid = "15cf1249-cf4e-cc54-b686-b5aebd8ff936",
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
							conditionLua = "local s=data.ucobFireGuide60\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=3==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "cd3dd76f-19f8-4d9b-b010-3f0cfb7b23e8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[LPDU] Nael Fire Tether 3 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "5dfa2273-5756-d6b9-b3ce-414c1a50acab",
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
							actionLua = "data.ucobFireGuide60=nil\nself.used=true",
							conditions = 
							{
								
								{
									"1bf7b0ad-1fc9-8cfb-9624-8a9f7fe062d4",
									true,
								},
							},
							name = "Nael Fire Tether 3 - Resolution",
							uuid = "e682fa30-fe5c-0c0e-81d6-909104aceb42",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "1bf7b0ad-1fc9-8cfb-9624-8a9f7fe062d4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 281.9,
				name = "[LPDU] Nael Fire Tether 3 - Resolution",
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "455e1f93-ce5e-3904-96e6-cec3a97fb128",
				version = 2,
			},
		},
	},
	[61] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "525e39ea-d8d3-48d8-bc08-3005b187ddb1",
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
							actionLua = "data.ucobP2DiveCallout={mode=\"In\",expires=Now()+15000}\nself.used=true",
							conditions = 
							{
								
								{
									"87ce4fdc-3a90-0f4d-a550-c1e283e937b9",
									true,
								},
							},
							name = "P2 Dive Quote - In",
							uuid = "82277b1a-08b3-d104-b12b-fe4b5883942b",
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
							conditionLua = "return eventArgs.line.line:find(\"From on high I descend, the hallowed moon to call\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Dive quote In",
							uuid = "87ce4fdc-3a90-0f4d-a550-c1e283e937b9",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 290.4,
				name = "[LPDU] P2 Dive Quote - In",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "d34570eb-3198-8b4e-b943-2d7e65c4ac51",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "In",
							conditions = 
							{
								
								{
									"82c674eb-8521-73b7-9ed9-ce0eae2f7fb2",
									true,
								},
								
								{
									"35f838a9-eab0-bbc9-a563-1812d4afa9ce",
									true,
								},
							},
							uuid = "f5f93062-da39-e045-8aa2-f6bcf76c08f3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9918,
							},
							uuid = "82c674eb-8521-73b7-9ed9-ce0eae2f7fb2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobP2DiveCallout\nreturn s and Now()<s.expires and s.mode==\"In\"",
							dequeueIfLuaFalse = true,
							name = "Next In",
							uuid = "35f838a9-eab0-bbc9-a563-1812d4afa9ce",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 2,
				loop = true,
				mechanicTime = 290.4,
				name = "[LPDU] P2 Dive Quote - In Callout",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "df0d365e-cf65-06bd-b15f-3cf4fae75fb5",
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
							actionLua = "data.ucobP2DiveCallout={mode=\"Out\",expires=Now()+15000}\nself.used=true",
							conditions = 
							{
								
								{
									"a23b3551-3366-f046-bdb0-d9d7df2f59c6",
									true,
								},
							},
							name = "P2 Dive Quote - Out",
							uuid = "34f92c0b-0dc8-c63d-9022-f37304828a87",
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
							conditionLua = "return eventArgs.line.line:find(\"From on high I descend, the iron path to walk\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Dive quote Out",
							uuid = "a23b3551-3366-f046-bdb0-d9d7df2f59c6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 290.4,
				name = "[LPDU] P2 Dive Quote - Out",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "fedf0a3e-f1b5-d5fb-b4a5-37e5829c53bf",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Out",
							conditions = 
							{
								
								{
									"be8c620d-0480-2bbd-af27-71e2c7e0fc1d",
									true,
								},
								
								{
									"1998079f-d4b0-9a07-9003-dda3fb993f53",
									true,
								},
							},
							uuid = "88f0e9d8-b087-1ee9-a363-d39d3e5875e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9918,
							},
							uuid = "be8c620d-0480-2bbd-af27-71e2c7e0fc1d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobP2DiveCallout\nreturn s and Now()<s.expires and s.mode==\"Out\"",
							dequeueIfLuaFalse = true,
							name = "Next Out",
							uuid = "1998079f-d4b0-9a07-9003-dda3fb993f53",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 2,
				loop = true,
				mechanicTime = 290.4,
				name = "[LPDU] P2 Dive Quote - Out Callout",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "7e6a096a-5e01-9b64-9172-f78d5b024714",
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
							actionLua = "local s=data.ucobNaelPersonalCallouts\nlocal p=TensorCore.mGetPlayer()\nif s and p then\n local remaining=s.started+5700-Now()\n if remaining>0 then AnyoneCore.addWorldTextCountdown(remaining,setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9);data.ucobOwnDiveTimerStarted=s.started end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0d9f85c7-da90-a993-876e-0aa568732672",
									true,
								},
							},
							uuid = "d06b5f0b-137e-b0c1-9715-a61d24700e46",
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
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and s.step==1 and s.seq[1]==9918 and s.started~=data.ucobOwnDiveTimerStarted and Now()<s.started+5700",
							name = "Own initial Dive countdown pending",
							uuid = "0d9f85c7-da90-a993-876e-0aa568732672",
							version = 3,
						},
					},
				},
				loop = true,
				mechanicTime = 290.4,
				name = "[LPDU] Nael Raven Dive - Personal Countdown",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -8,
				uuid = "6cbbab2c-aac9-2cef-9c9c-4acaabace9d2",
				version = 2,
			},
		},
	},
	[63] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "1512858c-65d2-6c21-b989-8fdfbded4f4f",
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
							actionLua = "data.ucobFireGuide63={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"57c1639f-b6ba-5f91-9740-e928498a965a",
									true,
								},
							},
							name = "Nael Fire Tether 4 - Target capture",
							uuid = "d8116779-5ad2-0065-8c9e-d3977f8f7133",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "57c1639f-b6ba-5f91-9740-e928498a965a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 302.9,
				name = "[LPDU] Nael Fire Tether 4 - Target capture",
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "76438063-75cc-1e24-ad6c-30db083c09cb",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"8ec258b0-99f6-3fdd-87cf-de765ee5b10d",
									true,
								},
							},
							uuid = "5ff715ae-9ccc-7c32-a6f3-cf7e6729f69b",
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
							conditionLua = "local s=data.ucobFireGuide63\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=4==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "8ec258b0-99f6-3fdd-87cf-de765ee5b10d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[LPDU] Nael Fire Tether 4 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "6048d5f9-8494-c84f-94f2-9324d6426b9f",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"2d5193c7-aefc-1da7-bf1b-5c5211cb26c7",
									true,
								},
							},
							uuid = "3945a9b8-1c3b-8be7-a33c-e4facb708691",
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
							conditionLua = "local s=data.ucobFireGuide63\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=4==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "2d5193c7-aefc-1da7-bf1b-5c5211cb26c7",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[LPDU] Nael Fire Tether 4 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "b8db75de-0aab-9895-a2dc-5d81445111cd",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"272f2721-6f8f-cb32-aceb-0a35a67b2806",
									true,
								},
							},
							uuid = "a9a32b33-b0f3-0b96-94ae-5637a3ef41cd",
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
							conditionLua = "local s=data.ucobFireGuide63\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=4==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "272f2721-6f8f-cb32-aceb-0a35a67b2806",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[LPDU] Nael Fire Tether 4 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "75af360e-c1b6-b1bf-a035-709d67cd76c4",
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
							actionLua = "data.ucobFireGuide63=nil\nself.used=true",
							conditions = 
							{
								
								{
									"3459ad0e-5baa-aec2-bcf4-22e3921e181c",
									true,
								},
							},
							name = "Nael Fire Tether 4 - Resolution",
							uuid = "5b8ccc21-369f-5ebe-93f4-4ee131acc761",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "3459ad0e-5baa-aec2-bcf4-22e3921e181c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 302.9,
				name = "[LPDU] Nael Fire Tether 4 - Resolution",
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "1159ce22-676f-4cef-b34c-c8e03077a39d",
				version = 2,
			},
		},
	},
	[68] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "30f93d8e-a8a5-47eb-800e-3932342b5a84",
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
							actionLua = "local now=Now()\nlocal s=data.ucobNaelDiveBaits\nif not s or now-s.started>30000 then s={started=now,count=0} data.ucobNaelDiveBaits=s end\ns.count=s.count+1\nif s.count==1 then s.target=eventArgs.entityID s.expires=now+7000 end\nself.used=true",
							conditions = 
							{
								
								{
									"c0301b0c-d42d-340c-a6d8-20c7a6e09d6e",
									true,
								},
							},
							name = "Nael first dive overhead capture",
							uuid = "ac95b7fd-6341-338e-bb41-8982437c5ede",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 20,
							uuid = "c0301b0c-d42d-340c-a6d8-20c7a6e09d6e",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 4,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Legacy First Bait (Disabled) Capture",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "a7709c35-bffa-9bff-9f89-e3e818383b19",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobNaelDiveBaits\nif not R or not R.current() or not R.isReady() or not s or not p or s.target~=p.id or Now()>=s.expires then self.used=true return end\nlocal dest={x=18.149,y=0,z=-9.531}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Nael first overhead personal dive bait arrow",
							uuid = "7ad64196-674f-32d5-8e91-e10ebbd4d90c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Legacy First Bait (Disabled) Arrow",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 4,
				timerStartOffset = -8,
				uuid = "d9d250b3-41f2-7e07-be23-aba91289f90d",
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
							actionLua = "local s=data.ucobLPDUDives\nif not s or Now()>=s.expires then\n local dragons=data.ucobLPDUDragons\n local complete=dragons and dragons.count==5\n local adjusted=complete and dragons.slots[4] and dragons.slots[5] and dragons.slots[6] and dragons.slots[7] or false\n s={count=0,targets={},order={},nova=0,locked=0,casters={},expires=Now()+26000,adjusted=adjusted,patternComplete=complete}\n data.ucobLPDUDives=s\nend\nif not s.order[eventArgs.entityID] and s.count<3 then\n s.count=s.count+1\n s.order[eventArgs.entityID]=s.count\n s.targets[s.count]=eventArgs.entityID\nend\nself.used=true",
							conditions = 
							{
								
								{
									"542b843a-e669-071a-84a0-576ad83ce157",
									true,
								},
							},
							name = "Three Personal Bait Assignments",
							uuid = "a39e05f8-1a67-6303-b5f3-dbf0fbb146dc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 20,
							uuid = "542b843a-e669-071a-84a0-576ad83ce157",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Three Personal Bait Assignments",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "ec9df766-895c-5c56-bf60-eac5f3f9738d",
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
							actionLua = "local s=data.ucobLPDUDives\nif s and Now()<s.expires then s.nova=math.min(4,s.nova+1) end\nself.used=true",
							conditions = 
							{
								
								{
									"98b7576b-b51f-945b-a9a2-deafe06e9a69",
									true,
								},
							},
							name = "Hypernova Route Steps",
							uuid = "5aa033ca-5b72-10a6-b95d-231056a45a91",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9919,
							},
							uuid = "98b7576b-b51f-945b-a9a2-deafe06e9a69",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Hypernova Route Steps",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "153894af-fbb3-7941-9aad-17e9d5df5dac",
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
							actionLua = "local s=data.ucobLPDUDives\nif s and Now()<s.expires and not s.casters[eventArgs.entityID] then\n s.casters[eventArgs.entityID]=true\n local n=0\n for _ in pairs(s.casters) do n=n+1 end\n s.locked=n<=2 and 1 or n==3 and 2 or 3\nend\nself.used=true",
							conditions = 
							{
								
								{
									"dddb7793-d163-de4b-9a1f-2e5c0c7d5aca",
									true,
								},
							},
							name = "Native Dive Lock Cleanup",
							uuid = "29b1c8c5-7c55-cd2c-8741-ed034d4fe65c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9931,
								9932,
								9933,
								9934,
								9935,
							},
							uuid = "dddb7793-d163-de4b-9a1f-2e5c0c7d5aca",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Native Dive Lock Cleanup",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "2a832c8c-49ce-b62d-b7b5-c126ef300587",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobLPDUDives\nif not R or not R.current() or not R.isReady() or not p or not s or Now()>=s.expires then self.used=true return end\nlocal order=s.order[p.id]\nif not order then self.used=true return end\nlocal returning=order<=s.locked\nif returning then\n local untilTime=s.returnUntil and s.returnUntil[order]\n if not untilTime or Now()>=untilTime or s.returnSpread or s.returnDone then self.used=true return end\n local slot=R.mySlot()\n if s.returnBuster and (slot==\"T1\" or slot==\"T2\") then self.used=true return end\nend\n-- Estimated LPDU coordinates, independent of replay waymarks.\nlocal dest\nif returning then\n dest={x=0,y=0,z=0}\nelseif order==1 then\n dest={x=18.149,y=0,z=-9.531}\n if s.nova>=1 then\n  local a=math.atan2(dest.x,-dest.z)+math.pi/12\n  dest={x=math.sin(a)*20.5,y=0,z=-math.cos(a)*20.5}\n end\nelseif order==2 then\n -- Suppress the second arrow if the full dragon pattern was not captured.\n if not s.patternComplete then self.used=true return end\n dest={x=s.adjusted and -8 or 8,y=0,z=18.874}\n if s.nova<3 then\n  local a=math.atan2(dest.x,-dest.z)-math.pi/12\n  dest={x=math.sin(a)*20.5,y=0,z=-math.cos(a)*20.5}\n end\nelse\n dest={x=-17.667,y=0,z=10.398}\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Personal PF Route Arrow",
							uuid = "28e48c5a-839c-6b87-bf63-e72115a24e83",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Personal PF Route Arrow",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "6a421288-8149-fdee-948b-540dfef22171",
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
							actionLua = "local s=data.ucobLPDUDives\nif s and Now()<s.expires then\n local spell=eventArgs.spellID\n if spell>=9931 and spell<=9935 then\n  s.returnCasters=s.returnCasters or {}\n  if not s.returnCasters[eventArgs.entityID] then\n   s.returnCasters[eventArgs.entityID]=true\n   local n=0\n   for _ in pairs(s.returnCasters) do n=n+1 end\n   local order=n==2 and 1 or n==3 and 2 or n==5 and 3 or nil\n   if order then s.returnUntil=s.returnUntil or {};s.returnUntil[order]=Now()+4000 end\n  end\n elseif spell==9920 then\n  s.returnSpreadHits=s.returnSpreadHits or {}\n  for _,id in ipairs(eventArgs.hitTargets) do s.returnSpreadHits[id]=true end\n  local n=0\n  for _ in pairs(s.returnSpreadHits) do n=n+1 end\n  if n>=4 then s.returnSpread=false end\n elseif spell==9921 then s.returnBuster=false\n elseif spell==9917 then s.returnDone=true end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"f85cedfc-dd72-98c5-9815-1339a44b01fe",
									true,
								},
							},
							name = "Return to Middle after Bait Damage",
							uuid = "ff6b9fe2-9f41-b414-8f66-a27effeea0c7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9931,
								9932,
								9933,
								9934,
								9935,
								9920,
								9921,
								9917,
							},
							uuid = "f85cedfc-dd72-98c5-9815-1339a44b01fe",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Return to Middle after Bait Damage",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "15654521-f9b7-c885-89c8-26c130c42922",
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
							actionLua = "local s=data.ucobLPDUDives\nlocal t=eventArgs.line.line\nif s and Now()<s.expires and t:find(\"Fleeting light!\",1,true) then\n s.returnSpread=t:find(\"rain of stars\",1,true)~=nil\n s.returnBuster=t:find(\"red moon\",1,true)~=nil\n s.returnSpreadHits={}\nend\nself.used=true",
							name = "Regroup Quote Safety",
							uuid = "eced3039-5756-2446-9f34-4ac90460b333",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Regroup Quote Safety",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "6f28614e-ab1e-f715-9070-d8e13ec06b4c",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Spread — stay clear of the main tank",
							conditions = 
							{
								
								{
									"7cdcd6cd-f753-fc8e-b268-37cd693a07bf",
									true,
								},
							},
							uuid = "fdfef0e4-95e6-e535-bebe-b39a611e07bb",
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
							conditionLua = "local t=eventArgs.line.line\nreturn t:find(\"Fleeting light!\",1,true)~=nil and t:find(\"rain of stars\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Meteor Stream quote",
							uuid = "7cdcd6cd-f753-fc8e-b268-37cd693a07bf",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 333.5,
				name = "[LPDU] P2 Dragon Dives - Meteor Stream Spread Alert",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "cb59ba6f-c776-486c-af2b-07f56d515c03",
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
							actionLua = "local s=data.ucobHyper\nif not s then s={};data.ucobHyper=s end\ns[#s+1]={x=eventArgs.castPosX,y=eventArgs.castPosY or 0,z=eventArgs.castPosZ,expires=Now()+12000}\nself.used=true",
							conditions = 
							{
								
								{
									"ce875de1-5a72-2011-863f-0e866e77ebaf",
									true,
								},
							},
							name = "Store Hypernova puddle",
							uuid = "708dd5e1-08fe-f67b-b87a-e6e9c7c9554e",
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
							conditionLua = "return eventArgs.spellID == 9919 and eventArgs.castPosX ~= nil",
							dequeueIfLuaFalse = true,
							name = "Hypernova cast",
							uuid = "ce875de1-5a72-2011-863f-0e866e77ebaf",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 333.5,
				name = "Hypernova 333 - Capture puddles",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 20,
				timerStartOffset = -3,
				uuid = "04b1ab42-da39-2e6d-83b5-abc7eec9c9a3",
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
							actionLua = "local s=data.ucobHyper\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.45,.1,.35),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else d:addCircle(c.x,c.y,c.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw Hypernova puddles r5",
							uuid = "bf327245-8db6-53d3-a84e-8ee747493aec",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 333.5,
				name = "Hypernova 333 - Draw puddles",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 20,
				timerStartOffset = -3,
				uuid = "cffbe4f6-7a85-cccb-b9b0-30ab3aef5f81",
				version = 2,
			},
		},
	},
	[74] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "a7dbbb41-4085-bbd4-9390-a8ce8a5294ad",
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
							actionLua = "local nael\nfor _,e in pairs(TensorCore.entityList('contentid=2612') or {}) do\n if e.pos then nael=e break end\nend\nif not nael then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.35),2)\nd:addCircle(nael.pos.x,nael.pos.y,nael.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Draw Dalamud Dive circle at Nael",
							uuid = "6939d0b2-9df5-c7c1-bc42-60a60984aa16",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 341,
				name = "[LPDU] P2 Quote Dalamud Dive - Tank circle",
				timeRange = true,
				timelineIndex = 74,
				timerEndOffset = 3.5,
				timerStartOffset = -1.5,
				uuid = "39196814-b21c-6066-a468-beb12cc784be",
				version = 2,
			},
		},
	},
	[77] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "5cd1c24a-791c-738e-923c-a5e3a42b61e2",
				version = 2,
			},
			inheritedObjectUUID = "b172ccd3-9a42-f2a0-b17f-b83924f08504",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "45aa5b8d-7859-f9cb-81bf-b6f56f823671",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"0505c93f-79e5-0561-afe4-6f1087db4f31",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "0505c93f-79e5-0561-afe4-6f1087db4f31",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[82] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "f9593bde-14f3-d4ff-a5b4-49bbf6d507ad",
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
							actionLua = "if eventArgs.entityContentID==2612 then\n if eventArgs.isTargetable then data.ucobEraTransition=nil\n else\n  local dives=data.ucobLPDUDives\n  local quote=data.ucobBeamTiming\n  if dives and Now()<dives.expires and (dives.locked<3 or dives.returnSpread or dives.returnBuster) then self.used=true return end\n  if quote and quote.dive and Now()<quote.expires and quote.seq[quote.step] then self.used=true return end\n  if not data.ucobEraTransition or Now()>=data.ucobEraTransition.expires then data.ucobEraTransition={start=Now(),expires=Now()+9000} end\n end\nend\nself.used=true",
							name = "Transition Capture",
							uuid = "42feded1-9fc9-4a7e-b800-409bc139b5c4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 403.2,
				name = "[LPDU] P2-P3 Seventh Umbral Era - Transition Capture",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "a4604485-b05b-c93c-85b0-bd157e89931f",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobEraTransition\nif not p or not s or s.knockbackAt or Now()>=s.expires then self.used=true return end\nlocal marks={}\nfor i=1,3 do\n local x,y,z,active=Argus.getWaymarkInfo(i)\n if active then marks[i]={x=x,y=y,z=z} end\nend\nlocal now=Now()\nif not s.stackScanAt or now>=s.stackScanAt then\n s.stackScanAt=now+100\n local winner=nil\n if R and R.current() and R.isReady() then\n  local counts={0,0,0}\n  for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n   local e=R.entOf(slot)\n   if e then\n    local nearest,best=nil,36\n    for i=1,3 do\n     local m=marks[i]\n     if m then\n      local dx,dz=e.pos.x-m.x,e.pos.z-m.z\n      local dist=dx*dx+dz*dz\n      if dist<best then nearest,best=i,dist end\n     end\n    end\n    if nearest then counts[nearest]=counts[nearest]+1 end\n   end\n  end\n  for i=1,3 do if counts[i]>=5 then winner=i end end\n end\n if winner and winner~=s.stackMarker then\n  if s.stackCandidate~=winner then s.stackCandidate=winner;s.stackCandidateAt=now\n  elseif now-s.stackCandidateAt>=500 then s.stackMarker=winner;s.stackCandidate=nil end\n else s.stackCandidate=nil end\nend\nlocal dest=marks[s.stackMarker or 1]\nif not dest then dest=marks[1] end\nif not dest then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Party Knockback Position Arrow",
							uuid = "e2a5a8ea-19d9-f502-bb68-b29ff1f40d56",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 403.2,
				name = "[LPDU] P2-P3 Seventh Umbral Era - Party Knockback Position Arrow",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "83ff047f-7b4f-fc9d-bd51-3d34ade80387",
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
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Tank LB now - Seventh Umbral Era",
							conditions = 
							{
								
								{
									"e2146de3-b716-f994-a86d-201e1fdb5f7a",
									true,
								},
							},
							uuid = "bd7910d4-1456-2d18-b389-3401654d0be4",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobEraTransition\nif not R or not R.current() or not s or s.alerted or Now()>=s.expires or not s.knockbackAt or Now()<s.knockbackAt+1000 then return false end\nlocal slot=R.mySlot()\nif slot~=\"T1\" and slot~=\"T2\" then return false end\ns.alerted=true\nreturn true",
							name = "Tank transition once",
							uuid = "e2146de3-b716-f994-a86d-201e1fdb5f7a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 403.2,
				name = "[LPDU] P2-P3 Seventh Umbral Era - Tank LB Alert",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "cdd61806-2704-f961-8062-214bfb1f5c8a",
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
							actionLua = "local s=data.ucobEraTransition\nif s then s.knockbackAt=Now();s.expires=Now()+12000 end\nself.used=true",
							conditions = 
							{
								
								{
									"d8bd5de2-6dbc-fb1b-baaf-bd9aa2f744b0",
									true,
								},
							},
							name = "Knockback Cleanup",
							uuid = "b21aaa19-c872-004c-9a84-02b12e85dc90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9937,
							},
							uuid = "d8bd5de2-6dbc-fb1b-baaf-bd9aa2f744b0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 403.2,
				name = "[LPDU] P2-P3 Seventh Umbral Era - Knockback Cleanup",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "3a4b817b-dc7c-58f3-aa29-ac272b67b63e",
				version = 2,
			},
		},
	},
	[84] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "1af0cffb-f271-d775-a7f3-5131490efb1f",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nlocal dest={x=0,y=p.pos.y,z=9}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.8 then\n local tip=math.min(1.5,dist*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,p.pos.x and dest),math.max(0.1,dist-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nlocal r=math.sqrt(p.pos.x^2+p.pos.z^2)\nlocal ux,uz\nif r<0.05 then ux,uz=0,1 else ux,uz=p.pos.x/r,p.pos.z/r end\nlocal land={x=p.pos.x+ux*11,y=p.pos.y,z=p.pos.z+uz*11}\nlocal kb=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.5,0.1,0.6),2)\nkb:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,land),9.5,0.35,1.5,0.9,false,flags)\nkb:addCircle(land.x,land.y,land.z,0.8,false,flags)\nself.used=true",
							name = "Draw arrow to Seventh Umbral Era stack spot",
							uuid = "f1c911ad-6c91-7a28-8e06-6af9d541fe25",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 500,
				name = "[LPDU] P3 Start - Arrow to knockback stack spot and landing marker",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = 0.4,
				timerStartOffset = -7,
				uuid = "9960b5e0-1663-7fe7-a463-d6484459efad",
				version = 2,
			},
		},
	},
	[87] = 
	{
		
		{
			data = 
			{
				name = "[MCH] Precast Potion",
				uuid = "751531aa-3328-b61d-8884-b0cdd6497bca",
				version = 2,
			},
			inheritedObjectUUID = "7a776270-406c-36e4-9740-e6f405e82288",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "e1a4fd91-b3ea-8835-99d2-d47856b8140f",
				version = 2,
			},
			inheritedObjectUUID = "d78624dd-6720-cb87-b49c-6e3a466bc5ff",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "7b5adf1c-0d6d-30f6-a24f-ba78b588e1d7",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"f0edbbcc-85cc-e087-9a9c-782c56f955b4",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "f0edbbcc-85cc-e087-9a9c-782c56f955b4",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[88] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "414df4a6-dd06-d407-98bd-db99bccb77aa",
				version = 2,
			},
			inheritedObjectUUID = "e96b8ee0-2a83-37cc-b2ee-95334cb12487",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "13c83d8b-e16e-93ce-a2d2-7b903ee89208",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath88\nif not s then s={nextSearch=0} data.ucobFlareBreath88=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss then self.used=true return end\nlocal target=boss.targetid and boss.targetid~=0 and boss.targetid~=boss.id and TensorCore.mGetEntity(boss.targetid)\nlocal heading=target and boss.pos.h or boss.pos.h\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),heading,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "3e14fad3-e0ee-0b57-8958-0c96a392ec32",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 517,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 1,
				timerStartOffset = -2.5,
				uuid = "ab0c4d88-3d67-dfdc-9c5d-b64686dc865a",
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
							actionLua = "local s=data.ucobFlareBreath88\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"16e2366b-70f4-98f1-85f1-eb2971cd7079",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "dcdae39b-95f8-8b4c-95bc-ba55b4875678",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "16e2366b-70f4-98f1-85f1-eb2971cd7079",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 517,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "185827df-3138-f53c-ade7-0ad30e505f86",
				version = 2,
			},
		},
	},
	[89] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "2c1aecf2-7a02-43c5-833a-f1c81f8b1ee2",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"5098708d-dfa2-1def-84ec-8e9c71da82d1",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "576c5938-40d1-07d4-875a-68f7d28a19ce",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "5098708d-dfa2-1def-84ec-8e9c71da82d1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				mechanicTime = 525,
				name = "[LPDU] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 89,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "7374bc4d-6d11-6990-a707-a8326ce2688d",
				version = 2,
			},
		},
	},
	[90] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "66d60d42-7b0f-24aa-a82b-a2e0b5ca169e",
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
							actionLua = "data.ucobQuickmarch={boss=eventArgs.entityID,started=Now(),shakers={}}\nself.used=true",
							conditions = 
							{
								
								{
									"0477888d-68a4-6a4f-b8dd-dcfe277596b1",
									true,
								},
							},
							name = "Quickmarch capture dive reference",
							uuid = "a471f558-690c-fa0a-94a5-42d252ebcf3a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9954,
							},
							uuid = "0477888d-68a4-6a4f-b8dd-dcfe277596b1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 532,
				name = "Quickmarch capture dive reference",
				timeRange = true,
				timelineIndex = 90,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "9045bfb4-bb06-f023-a68b-b74439f6c201",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dest={x=0,y=p.pos.y,z=0}\nif not data.ucobQuickmarchMiddleCalled then TensorCore.addAlertText(3000, 'Stack middle', 1, 2, true, 75);data.ucobQuickmarchMiddleCalled=true end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P3 Quickmarch - Regroup middle before dive",
							uuid = "d22a883a-9b79-fff1-87ff-6e2eda0852ea",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 532,
				name = "[LPDU] P3 Quickmarch - Regroup middle before dive",
				timeRange = true,
				timelineIndex = 90,
				timerEndOffset = 3.4,
				timerStartOffset = -2,
				uuid = "b72f8c8c-4a2f-ea7c-af0f-a9fda28331d1",
				version = 2,
			},
		},
	},
	[92] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "a2ae935b-1cff-3803-a0a6-fa51c2a262ed",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal angle=math.rad(60+order[slot]*20)\nlocal side=left and -1 or 1\nlocal dest={x=20*(n.x*math.cos(angle)+side*rx*math.sin(angle)),y=0,z=20*(n.z*math.cos(angle)+side*rz*math.sin(angle))}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Quickmarch personal dive and Twister bait",
							uuid = "6e33f7c5-3808-be16-bd68-bdf4dedbcc50",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 540,
				name = "Quickmarch personal dive and Twister bait",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = -0.1,
				timerStartOffset = -4.5,
				uuid = "443c7a7d-7725-c23a-881e-a362de3817d8",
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
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "Move for Twister",
							endIfUsed = true,
							uuid = "ab1f58e0-1d42-95b9-b324-1efaa06e5529",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 540,
				name = "[LPDU] P3 Quickmarch - Twister Move",
				timelineIndex = 92,
				timerOffset = -2,
				uuid = "b22422b3-4eef-b0eb-9886-938c43685ff6",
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
							actionLua = "local duration = (eventArgs.channelTimeMax or 0) * 1000\nlocal player = TensorCore.mGetPlayer()\nif duration <= 0 or not player or not player.alive then return end\nlocal deadline = Now() + duration\nlocal old = data.ucobPersonalTwister\nif old and old.source == eventArgs.entityID and math.abs(old.deadline - deadline) <= 500 then\n self.used = true\n return\nend\nif old and old.uuid then AnyoneCore.removeTimedWorldText(old.uuid) end\nlocal uuid = AnyoneCore.addWorldTextCountdownOnEnt(duration, player.id, 0xFFFFFFFF, true, 1.8, 2.3, 0, \"Twister \")\nif uuid then data.ucobPersonalTwister = {source=eventArgs.entityID, deadline=deadline, uuid=uuid} end\nself.used = true",
							conditions = 
							{
								
								{
									"1fb123a0-2b38-bd99-8b86-6646ad8b36f0",
									true,
								},
							},
							name = "[LPDU] P3 Twister countdown capture",
							uuid = "9549b802-f73f-b184-bef1-e09c7da6cdf7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Twister or Twisting Dive",
							spellIDList = 
							{
								9898,
								9906,
							},
							uuid = "1fb123a0-2b38-bd99-8b86-6646ad8b36f0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 540,
				name = "[LPDU] P3 Twister countdown capture",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 300,
				timerStartOffset = -15,
				uuid = "ed6f2dd2-7903-554d-b718-3272c8d6b4e1",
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
							actionLua = "local s=data.ucobDiveLanes\nif not s then s={};data.ucobDiveLanes=s end\ns[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=Now()+(eventArgs.duration or 3.7)*1000}\nself.used=true",
							conditions = 
							{
								
								{
									"2ebbac29-9bb4-4cd1-9e47-abc579f249fa",
									true,
								},
							},
							name = "Store dive lane",
							uuid = "ce9bf7b9-ae0d-7b4a-8db7-8f14fac821cb",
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
							conditionLua = "return eventArgs.aoeID == 9906 or eventArgs.aoeID == 9923 or eventArgs.aoeID == 9953",
							dequeueIfLuaFalse = true,
							name = "Dive AOE",
							uuid = "2ebbac29-9bb4-4cd1-9e47-abc579f249fa",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 540,
				name = "P3 Dive lanes - Capture AOE",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 10,
				timerStartOffset = -3,
				uuid = "0fe5be1b-1497-076c-9d96-c0ddf64932fa",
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
							actionLua = "local s=data.ucobDiveLanes\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw dive lanes",
							uuid = "3c328be9-3ec2-4bf8-a338-a40ff43b00cc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 540,
				name = "P3 Dive lanes - Draw lanes",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 10,
				timerStartOffset = -3,
				uuid = "e4213a2a-c4d4-1f5e-bb1e-0e2d81133fe7",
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
							actionLua = "-- Twisting Dive channel 9906 (3.7s); twisters drop where players stand at cast end.\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.9,.8,.1,.4),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend",
							name = "Draw Twister circles under party",
							uuid = "a30508a1-aaf8-e412-85d7-ba34b41a0e90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 540,
				name = "[LPDU] P3 Quickmarch - Twister preview circles",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 0.4,
				timerStartOffset = -3.7,
				uuid = "2d3230b6-2300-6692-9a60-b9bb08d6f448",
				version = 2,
			},
		},
	},
	[93] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "76dc18ce-2069-3f54-b586-560bb6a126a6",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal angle=math.rad(22.5+order[slot]*45)\nlocal side=left and -1 or 1\nlocal dest={x=12*(n.x*math.cos(angle)+side*rx*math.sin(angle)),y=0,z=12*(n.z*math.cos(angle)+side*rz*math.sin(angle))}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Quickmarch personal spread positions",
							uuid = "297b6429-8f37-3670-afc9-778fd9a11983",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 544,
				name = "Quickmarch personal spread positions",
				timeRange = true,
				timelineIndex = 93,
				timerEndOffset = -0.1,
				timerStartOffset = -3,
				uuid = "091e5ae3-5df8-4a8e-b46e-83d31da6a83e",
				version = 2,
			},
		},
	},
	[94] = 
	{
		
		{
			data = 
			{
				name = "[MCH] Precast Potion",
				uuid = "c56294fa-1dc2-9439-8342-5effe6f426a1",
				version = 2,
			},
			inheritedObjectUUID = "5d604ee3-dade-86b6-a3a1-c3ed67778973",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "1c595662-a68f-9486-a67a-a66f1d98412a",
				version = 2,
			},
			inheritedObjectUUID = "26a0a302-7661-24cf-9df7-04027f187e06",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "a1b0382a-28d6-dfaf-8c63-ad3ef8290a31",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"31502bb7-d0b7-a854-be61-f1462c496ec4",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "31502bb7-d0b7-a854-be61-f1462c496ec4",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[96] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "8be97c62-ef09-e7a5-bf7d-209663700f9d",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or s.stackDone or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal p=TensorCore.mGetPlayer()\nif not p or string.sub(slot,1,1)==\"T\" or string.sub(slot,1,1)==\"H\" or s.shakers[p.id] then self.used=true return end\nlocal dest={x=-n.x*8,y=0,z=-n.z*8}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n-- Keep the spot visible; use a wider exit threshold before restoring the arrow.\nif distance <= 0.8 then s.stackArrived = true\nelseif distance >= 1.5 then s.stackArrived = nil end\nif not s.stackArrived then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Quickmarch DPS south stack arrow",
							uuid = "af32b593-a170-fb12-bc47-2cf15e32b7da",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 548,
				name = "Quickmarch DPS south stack arrow",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 1.5,
				timerStartOffset = -3,
				uuid = "d670a8df-b85b-174e-a782-088390421662",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.stackDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"5fe50871-5630-3263-9677-6c9b332a1531",
									true,
								},
							},
							name = "Quickmarch - Stack Resolved",
							uuid = "d8314ed4-447b-3001-b1cf-4cb0cbf86cc9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9950,
							},
							uuid = "5fe50871-5630-3263-9677-6c9b332a1531",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 548,
				name = "[LPDU] P3 Quickmarch - Stack Resolved",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "f274c598-678a-59e3-8be4-1eb63a815d7d",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Pick up Tempest tethers, then stand in front of your healer",
							conditions = 
							{
								
								{
									"715f48cc-66d6-bc03-b8e8-bb7ae18d71dd",
									true,
								},
								
								{
									"d0e78f1a-fcb5-b3b0-8665-0bad64b6a851",
									true,
								},
							},
							uuid = "deb336d6-1cdd-f23e-9108-1fb40a206854",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9950,
							},
							uuid = "715f48cc-66d6-bc03-b8e8-bb7ae18d71dd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() then return false end\nlocal s=R.mySlot()\nreturn s==\"T1\" or s==\"T2\"",
							dequeueIfLuaFalse = true,
							name = "Tank only",
							uuid = "d0e78f1a-fcb5-b3b0-8665-0bad64b6a851",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 548,
				name = "[LPDU] P3 Quickmarch - Tank Pick Up Tethers",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "87b9a88d-0b22-5bee-b3e1-8e95f0723a02",
				version = 2,
			},
		},
	},
	[97] = 
	{
		
		{
			data = 
			{
				name = "Draw Earth Shakers",
				uuid = "eba79dd8-483d-df96-bd3d-58d503576f8b",
				version = 2,
			},
			inheritedObjectUUID = "8c99bca0-cb0d-70de-b2e4-4d978aa25ca0",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "35ebc967-99b0-66aa-9b61-58603a1ee89e",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.shakers[eventArgs.entityID]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"c64b576e-1da6-5904-98ca-9c1c9aa3bfc9",
									true,
								},
							},
							name = "Quickmarch Earthshaker assignments",
							uuid = "ceca4aac-c8d5-4784-b002-7faa76f27e9b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 40,
							uuid = "c64b576e-1da6-5904-98ca-9c1c9aa3bfc9",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 550,
				name = "Quickmarch Earthshaker assignments",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "cc43f7b7-85e1-dfe1-8a41-5ccd261b2a22",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or s.shakersDone or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal p=TensorCore.mGetPlayer()\nif not p or not s.shakers[p.id] then self.used=true return end\nlocal dest\nif slot==\"H1\" then dest={x=-rx*8,y=0,z=-rz*8}\nelseif slot==\"H2\" then dest={x=rx*8,y=0,z=rz*8}\nelse dest={x=n.x*8,y=0,z=n.z*8} end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n-- Keep the spot visible; use a wider exit threshold before restoring the arrow.\nif distance <= 0.8 then s.shakerArrived = true\nelseif distance >= 1.5 then s.shakerArrived = nil end\nif not s.shakerArrived then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Quickmarch personal Earthshaker arrow",
							uuid = "eb391bc5-5ddd-e165-889a-8dd4f3dc1ab4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 550,
				name = "Quickmarch personal Earthshaker arrow",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1.5,
				timerStartOffset = -5,
				uuid = "48e8dd46-7cb2-839a-8767-4a07f490fe86",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.shakersDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"2a6e312a-ebdb-2e01-9ae8-306917225a47",
									true,
								},
							},
							name = "Clear Earthshaker arrow",
							uuid = "8efed585-dcef-ecb8-90a2-3f8d6d934648",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9945",
							dequeueIfLuaFalse = true,
							name = "Quickmarch Earthshaker execution",
							uuid = "2a6e312a-ebdb-2e01-9ae8-306917225a47",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				mechanicTime = 550,
				name = "[LPDU] Quickmarch Earthshaker - Hit cleanup",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1.5,
				timerStartOffset = -2,
				uuid = "e049ddb6-a208-d2ec-b307-8d31e2b05cdc",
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
							actionLua = "local player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos then return end\nlocal state=data.ucobQuickmarch\nif not state or state.shakersDone or not next(state.shakers) then return end\nlocal now=Now()\nlocal source=state.coneSource and TensorCore.mGetEntity(state.coneSource)\nif not source and now>=(state.nextConeSourceCheck or 0) then\n state.nextConeSourceCheck=now+150\n for _,entity in pairs(TensorCore.entityList('contentid=3210') or {}) do\n  if entity.pos and Argus.getEntityModel(entity)==8168 then\n   source=entity\n   state.coneSource=entity.id\n   break\n  end\n end\nend\nif not source or not source.pos then return end\nlocal origin=source.pos\nlocal targets=state.shakers\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal danger=TensorCore.getStaticDrawer(0x660000FF,2)\nfor id in pairs(targets) do\n if id~=player.id then\n  local target=TensorCore.mGetEntity(id)\n  if target and target.alive and target.pos and TensorCore.getDistance2d(origin,target.pos)>=0.1 then\n   danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,target.pos),false,flags)\n  end\n end\nend\nif not targets[player.id] then self.used=true return end\nlocal roster=AnyoneCore and AnyoneCore.Roster\nif not roster or not roster.current() or not roster.isReady() then\n danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\n self.used=true\n return\nend\nlocal dx,dz=player.pos.x-origin.x,player.pos.z-origin.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance<0.1 then return end\nlocal fx,fz=dx/distance,dz/distance\nlocal clips=false\nfor _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local member=roster.entOf(slot)\n if member and member.id~=player.id and member.alive and member.pos then\n  local x,z=member.pos.x-origin.x,member.pos.z-origin.z\n  local lengthSquared=x*x+z*z\n  local forward=x*fx+z*fz\n  if lengthSquared<=60^2 and forward>=0 and forward*forward>=lengthSquared*0.5 then\n   clips=true\n   break\n  end\n end\nend\nlocal color=clips and 0x660000FF or 0x6600FF00\nlocal drawer=TensorCore.getStaticDrawer(color,2)\ndrawer:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\nself.used=true",
							name = "Color own cone by party overlap",
							uuid = "7c2aac0d-0833-3a66-b82a-64cc572a177b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 550,
				name = "[LPDU] Quickmarch - Personal Earthshaker cone",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1.5,
				timerStartOffset = -6,
				uuid = "43acc10e-b6a5-def4-bb3c-8df22b69a997",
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
							actionLua = "local s=data.ucobEShake\nif not s then s={};data.ucobEShake=s end\ns[#s+1]={target=eventArgs.entityID,expires=Now()+5300}\nself.used=true",
							conditions = 
							{
								
								{
									"8da48558-508c-107a-86d7-48dee368aaab",
									true,
								},
							},
							name = "Store Earth Shaker target",
							uuid = "aa4d4625-6425-0cf4-9a7b-c0f776ee80f7",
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
							conditionLua = "return eventArgs.markerID == 40",
							dequeueIfLuaFalse = true,
							name = "Earthshaker marker",
							uuid = "8da48558-508c-107a-86d7-48dee368aaab",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 550,
				name = "P3 Earth Shaker 550 - Capture marked players",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 12,
				timerStartOffset = -9,
				uuid = "7c7a6050-93bb-4674-b967-993fe724a2e7",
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
							actionLua = "local s=data.ucobEShake\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal boss\nfor _,e in pairs(TensorCore.entityList('contentid=3210') or {}) do\n if Argus.getEntityModel(e)==8168 then boss=e break end\nend\nif not boss or not boss.pos then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal red=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.15,.1,.3),2)\nlocal green=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.35),2)\nlocal white=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,1,1,.9),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else\n  local t=TensorCore.mGetEntity(c.target)\n  if t and t.pos then\n   local h=TensorCore.getHeadingToTarget(boss.pos,t.pos)\n   if p and c.target==p.id then\n    green:addCone(boss.pos.x,boss.pos.y,boss.pos.z,60,math.rad(90),h,false,f)\n    white:addLine(boss.pos.x,boss.pos.y,boss.pos.z,boss.pos.x+math.sin(h)*60,boss.pos.y,boss.pos.z+math.cos(h)*60,3)\n   else\n    red:addCone(boss.pos.x,boss.pos.y,boss.pos.z,60,math.rad(90),h,false,f)\n   end\n  end\n end\nend\nself.used=true",
							name = "Draw Earth Shaker cones",
							uuid = "c6ce1f37-64e4-9a48-a382-a1e6e8bad31e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 550,
				name = "P3 Earth Shaker 550 - Draw cones",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 12,
				timerStartOffset = -9,
				uuid = "872074ae-faf4-20c8-b30e-189680b29cff",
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
							actionLua = "local id=eventArgs.aoeID\nlocal now=Now()\nlocal dur=(eventArgs.duration or 3.7)*1000\nif id==9949 then\n local s=data.ucobFlares\n if not s then s={};data.ucobFlares=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,r=eventArgs.aoeLength or 6,expires=now+dur}\nelse\n local s=data.ucobDiveLanes\n if not s then s={};data.ucobDiveLanes=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=now+dur}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2b055f75-147a-c615-95f0-b18a058a4264",
									true,
								},
							},
							name = "Store AOE shape",
							uuid = "e5c4d86e-2df2-e5b0-8c85-9c3863ca0626",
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
							conditionLua = "return eventArgs.aoeID==9906 or eventArgs.aoeID==9923 or eventArgs.aoeID==9953 or eventArgs.aoeID==9931 or eventArgs.aoeID==9932 or eventArgs.aoeID==9933 or eventArgs.aoeID==9934 or eventArgs.aoeID==9935 or eventArgs.aoeID==9949",
							dequeueIfLuaFalse = true,
							name = "Ground AOE",
							uuid = "2b055f75-147a-c615-95f0-b18a058a4264",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 550,
				name = "P3 543 ground AOEs - Capture",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 3,
				timerStartOffset = -9,
				uuid = "f6208fb9-1609-d1b5-a2dd-49a18f6aab29",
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
							actionLua = "local now=Now()\nlocal L=data.ucobDiveLanes\nlocal F=data.ucobFlares\nif (not L or #L==0) and (not F or #F==0) then self.used=true return end\nlocal fl=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nif L then for i=#L,1,-1 do local c=L[i]; if now>=c.expires then table.remove(L,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,fl) end end end\nif F then for i=#F,1,-1 do local c=F[i]; if now>=c.expires then table.remove(F,i) else d:addCircle(c.x,c.y,c.z,c.r,false,fl) end end end\nself.used=true",
							name = "Draw AOE shapes",
							uuid = "93143bbb-6193-82b7-b061-3bda3eac2cb2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 550,
				name = "P3 543 ground AOEs - Draw",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 3,
				timerStartOffset = -9,
				uuid = "6e4df503-f69c-e646-a8db-0e9851828f53",
				version = 2,
			},
		},
	},
	[98] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "d1b9038b-0199-cdc1-b00c-fd2de236c30a",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif (slot~=\"T1\" and slot~=\"T2\") or not s or not s.stackDone or not s.north or s.wingsDone then self.used=true return end\nlocal n=s.north\nlocal side=slot==\"T1\" and -1 or 1\nlocal dest={x=-n.z*side*6,y=0,z=n.x*side*6}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n-- Keep the spot visible; use a wider exit threshold before restoring the arrow.\nif distance <= 0.8 then s.tetherArrived = true\nelseif distance >= 1.5 then s.tetherArrived = nil end\nif not s.tetherArrived then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Quickmarch - Tank Tether Position",
							uuid = "65a45039-02a2-b1cb-a9bb-377686b685c3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 552,
				name = "[LPDU] P3 Quickmarch - Tank Tether Position",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "28a8c268-d28a-6599-8fc8-e0b40f0d3497",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.wingsDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"14bb4610-d57f-4179-bd3a-7b21b4cf3e17",
									true,
								},
							},
							name = "Quickmarch - Tether Hit Cleanup",
							uuid = "59dc6fbe-1ed6-6905-a796-c0d73dc692f5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9943,
							},
							uuid = "14bb4610-d57f-4179-bd3a-7b21b4cf3e17",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 552,
				name = "[LPDU] P3 Quickmarch - Tether Hit Cleanup",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "07ece250-9d67-1968-bc73-afdf68f70ed8",
				version = 2,
			},
		},
	},
	[99] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "495f5558-ed7b-24d8-b143-5d4bd78151ae",
				version = 2,
			},
			inheritedObjectUUID = "69f8189c-fb29-296c-a1f1-c56a5fa5721d",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "3da66a53-0914-7367-b660-f2c2479f73ca",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath99\nif not s then s={nextSearch=0} data.ucobFlareBreath99=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "afff50e8-9749-6f56-b759-83e6ca6eecd8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 555.9,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "c5e473c7-f290-742f-849f-09eb40bf0917",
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
							actionLua = "local s=data.ucobFlareBreath99\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"f3299529-2212-3b33-b290-3bd5a58733f6",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "f91d430c-ef25-0793-a53b-1331864fcd13",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "f3299529-2212-3b33-b290-3bd5a58733f6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 555.9,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "da788e6d-db29-f080-985e-4f150be63b5f",
				version = 2,
			},
		},
	},
	[100] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "3f52e398-7bce-bfc4-bf58-21a891f5b9e4",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"644cf992-75da-2dcb-a3f8-afbcdc2ef0e7",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "2010c145-f03b-7d9d-a765-85139bf9e537",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "644cf992-75da-2dcb-a3f8-afbcdc2ef0e7",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				mechanicTime = 563.9,
				name = "[LPDU] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "d8055acd-7d45-350c-b9df-d9cf04e01dd6",
				version = 2,
			},
		},
	},
	[101] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "754f33df-1777-fd9f-86ef-81ec277bec8a",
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
							actionLua = "data.ucobBlackfireGuide={hits=0,expires=Now()+20000}\nself.used=true",
							conditions = 
							{
								
								{
									"60d3b8b7-1ae0-7b5c-bfd8-a76f1c5cf0ec",
									true,
								},
							},
							name = "Blackfire Trio - Bait capture",
							uuid = "93d650a1-0b15-4b11-9607-7a9554cab8a0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9955,
							},
							uuid = "60d3b8b7-1ae0-7b5c-bfd8-a76f1c5cf0ec",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 572,
				name = "[LPDU] Blackfire Trio - Bait capture",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 2,
				timerStartOffset = -5,
				uuid = "90dd9f5a-6d7b-92b7-a9e4-dc3386d13eb7",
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
							actionLua = "local s=data.ucobBlackfireGuide\nif not s or Now()>=s.expires then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nif s.hits>0 then\n if not s.dest then self.used=true return end\n dest=s.dest\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Blackfire Trio - Center then Nael",
							uuid = "09ae2e79-ebbc-d480-9e7a-42f93bcab335",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 572,
				name = "[LPDU] Blackfire Trio - Center then Nael",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 10,
				timerStartOffset = -3,
				uuid = "a8e71612-ef03-de75-b5d6-05e77b8a407c",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Stack middle",
							conditions = 
							{
								
								{
									"73702a4b-1126-39ce-8e87-96c865d73fe2",
									true,
								},
							},
							uuid = "280485d3-e775-e78c-a99c-7f52ba2bc723",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9955,
							},
							uuid = "73702a4b-1126-39ce-8e87-96c865d73fe2",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 572,
				name = "[LPDU] P3 Blackfire Trio - Stack Middle",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "5f8730b6-807b-449d-8798-bc82b1a03349",
				version = 2,
			},
		},
	},
	[103] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "d7727552-d05e-2048-aed9-0eca85084e17",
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
							actionLua = "local s=data.ucobBlackfireGuide\nif s then\n s.hits=s.hits+1\n if not s.dest then\n  for _,e in pairs(EntityList(\"\")) do\n   if e.contentid==2612 then\n    local r=math.sqrt(e.pos.x*e.pos.x+e.pos.z*e.pos.z)\n    if r>20 then s.dest={x=e.pos.x/r*16,y=0,z=e.pos.z/r*16} end\n    break\n   end\n  end\n end\n if s.hits>=5 then data.ucobBlackfireGuide=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"a9da9bf6-660e-f1d8-b5b4-186a20cf0fb1",
									true,
								},
							},
							name = "Blackfire Trio - Move toward Nael capture",
							uuid = "3fb87d52-57f9-48dd-954b-6b742f891d5c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9901,
							},
							uuid = "a9da9bf6-660e-f1d8-b5b4-186a20cf0fb1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 576,
				name = "[LPDU] Blackfire Trio - Move toward Nael capture",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 7,
				timerStartOffset = -3,
				uuid = "aa3bf50f-3ca7-1758-b3be-95edea3ca862",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nlocal nael\nfor _,e in pairs(TensorCore.entityList('contentid=2612') or {}) do\n if e.targetable then nael=e break end\nend\nif not nael or not nael.pos then self.used=true return end\nlocal now=Now()\nlocal lh=data.ucobLiquidAlert\nlocal function bad(x,z)\n if lh and lh.puddles then\n  for _,q in ipairs(lh.puddles) do\n   if now<q.expires-16000 and (x-q.x)^2+(z-q.z)^2<42 then return true end\n  end\n end\n return false\nend\nlocal base=math.atan2(p.pos.x-nael.pos.x,p.pos.z-nael.pos.z)\nlocal dest\nfor _,off in ipairs({0,0.35,-0.35,0.7,-0.7,1.05,-1.05,1.4,-1.4,1.75,-1.75,2.1,-2.1,2.45,-2.45,2.8,-2.8,3.14}) do\n local a=base+off\n local x,z=nael.pos.x+math.sin(a)*2.5,nael.pos.z+math.cos(a)*2.5\n if not bad(x,z) then dest={x=x,y=p.pos.y,z=z} break end\nend\nif not dest then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal travel=math.sqrt(dx*dx+dz*dz)\nif travel<=1 then self.used=true return end\nlocal tip=math.min(1.5,travel*0.35)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\ndrawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,travel-tip),0.55,tip,1.1,false,flags)\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Draw arrow to Nael",
							uuid = "bd2e2c28-7995-960c-9788-fd44a075fd9b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 576,
				name = "[LPDU] P3 Start - Arrow to Nael for Thermionic Beam",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 4.5,
				timerStartOffset = -1,
				uuid = "d1927804-ff13-1c9b-b098-049a42659212",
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
							actionLua = "local id=eventArgs.aoeID\nlocal now=Now()\nlocal dur=(eventArgs.duration or 3.7)*1000\nif id==9949 then\n local s=data.ucobFlares\n if not s then s={};data.ucobFlares=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,r=eventArgs.aoeLength or 6,expires=now+dur}\nelse\n local s=data.ucobDiveLanes\n if not s then s={};data.ucobDiveLanes=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=now+dur}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"ec3a195f-6e3e-e176-a8fa-cc818c6570e5",
									true,
								},
							},
							name = "Store AOE shape",
							uuid = "a6c9bf29-1739-8e20-b66e-91d252e0a039",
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
							conditionLua = "return eventArgs.aoeID==9906 or eventArgs.aoeID==9923 or eventArgs.aoeID==9953 or eventArgs.aoeID==9931 or eventArgs.aoeID==9932 or eventArgs.aoeID==9933 or eventArgs.aoeID==9934 or eventArgs.aoeID==9935 or eventArgs.aoeID==9949",
							dequeueIfLuaFalse = true,
							name = "Ground AOE",
							uuid = "ec3a195f-6e3e-e176-a8fa-cc818c6570e5",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 576,
				name = "P3 576 ground AOEs - Capture",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 8,
				timerStartOffset = -4,
				uuid = "53cebcbf-46cf-ff6d-ab65-5edd4b095779",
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
							actionLua = "local now=Now()\nlocal L=data.ucobDiveLanes\nlocal F=data.ucobFlares\nif (not L or #L==0) and (not F or #F==0) then self.used=true return end\nlocal fl=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nif L then for i=#L,1,-1 do local c=L[i]; if now>=c.expires then table.remove(L,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,fl) end end end\nif F then for i=#F,1,-1 do local c=F[i]; if now>=c.expires then table.remove(F,i) else d:addCircle(c.x,c.y,c.z,c.r,false,fl) end end end\nself.used=true",
							name = "Draw AOE shapes",
							uuid = "88c7daab-081d-eca3-89bd-2b7fb42d7f45",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 576,
				name = "P3 576 ground AOEs - Draw",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 8,
				timerStartOffset = -4,
				uuid = "595fb5f6-cb72-7654-abfc-1ecf5d280136",
				version = 2,
			},
		},
	},
	[105] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Draws",
				uuid = "53972898-c784-4b93-b638-817d896691e6",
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
							actionLua = "data.ucobMFDive={id=eventArgs.entityID,expires=Now()+math.max(500,math.floor((eventArgs.channelTimeMax or 3.7)*1000))+200}\nself.used=true",
							conditions = 
							{
								
								{
									"444f4cc2-586f-c258-8ad3-a92a37642455",
									true,
								},
							},
							name = "Store Megaflare Dive caster",
							uuid = "7a6aefac-48ee-5480-9315-084d0eae6193",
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
							conditionLua = "return eventArgs.spellID == 9953",
							dequeueIfLuaFalse = true,
							name = "Megaflare Dive cast",
							uuid = "444f4cc2-586f-c258-8ad3-a92a37642455",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 580,
				name = "[LPDU Draw] Bahamut Megaflare Dive line",
				timeRange = true,
				timelineIndex = 105,
				timerEndOffset = 260,
				timerStartOffset = -20,
				uuid = "3b34020b-bad2-9a7b-ade2-75f695f168e6",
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
							actionLua = "local s=data.ucobMFDive\nif not s then self.used=true return end\nif Now()>=s.expires then data.ucobMFDive=nil self.used=true return end\nlocal b=TensorCore.mGetEntity(s.id)\nif not b or not b.pos then self.used=true return end\nTensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.35),2):addRect(b.pos.x,b.pos.y,b.pos.z,60,12,b.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Draw Megaflare Dive line from Bahamut's current facing",
							uuid = "0178e64d-06f9-43eb-b2a6-b43cb3600ac7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				eventType = 12,
				loop = true,
				mechanicTime = 580,
				name = "[LPDU Draw] Bahamut Megaflare Dive line - Live facing",
				timeRange = true,
				timelineIndex = 105,
				timerEndOffset = 260,
				timerStartOffset = -20,
				uuid = "d9a02759-f188-522d-bd1c-96e8faaa00fb",
				version = 2,
			},
		},
	},
	[106] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "80f5b945-af26-7798-aed4-15e635d2c07a",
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
							actionLua = "local event = eventArgs\nif not event.x or not event.y or not event.z then return end\nlocal puddles = data.ucobBlackfirePuddles or {}\ndata.ucobBlackfirePuddles = puddles\npuddles[event.entityID] = {x=event.x, y=event.y, z=event.z}\nself.used = true",
							conditions = 
							{
								
								{
									"112ad7f1-9a34-1b47-abaa-12a533df9926",
									true,
								},
							},
							name = "[LPDU] Blackfire - Capture Hypernova puddles",
							uuid = "3904e7e6-763c-3a3d-8027-3ae3e91f0563",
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
							conditionLua = "local e = eventArgs\nreturn e.entityContentID == 2003393 and e.keyID == 2003393 and e.type == 7 and e.flags == 5 and e.state == 0",
							dequeueIfLuaFalse = true,
							name = "Actual Hypernova ground effect",
							uuid = "112ad7f1-9a34-1b47-abaa-12a533df9926",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 29,
				loop = true,
				mechanicTime = 586.1,
				name = "[LPDU] Blackfire - Capture Hypernova puddles",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 9,
				timerStartOffset = -2,
				uuid = "f62ffdd6-f2e7-2b9d-be4d-ada2bae6de69",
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
							actionLua = "local puddles = data.ucobBlackfirePuddles\nif not puddles then return end\nlocal drawer = TensorCore.getStaticDrawer(0x604040FF, 2)\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nfor _, puddle in pairs(puddles) do\n drawer:addCircle(puddle.x, puddle.y, puddle.z, 5, false, flags)\nend\nself.used = true",
							name = "[LPDU] Blackfire - Hypernova puddle hazards",
							uuid = "8e86c18d-057c-9ec9-b8c3-b500b1b51726",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 586.1,
				name = "[LPDU] Blackfire - Hypernova puddle hazards",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 16,
				timerStartOffset = -2,
				uuid = "64533cb8-a2e6-885f-891a-0bc0d0543fbe",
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
							actionLua = "local s=data.ucobHyper\nif not s then s={};data.ucobHyper=s end\ns[#s+1]={x=eventArgs.castPosX,y=eventArgs.castPosY or 0,z=eventArgs.castPosZ,expires=Now()+12000}\nself.used=true",
							conditions = 
							{
								
								{
									"7abe377d-ec82-bac6-b49f-46793daa89b0",
									true,
								},
							},
							name = "Store Hypernova puddle",
							uuid = "da456514-dc97-36ec-ba22-085f1b431a0d",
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
							conditionLua = "return eventArgs.spellID == 9919 and eventArgs.castPosX ~= nil",
							dequeueIfLuaFalse = true,
							name = "Hypernova cast",
							uuid = "7abe377d-ec82-bac6-b49f-46793daa89b0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 586.1,
				name = "Hypernova 586 - Capture puddles",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 20,
				timerStartOffset = -3,
				uuid = "6a2b12d6-1985-638c-8d03-01ad6f4186e0",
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
							actionLua = "local s=data.ucobHyper\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.45,.1,.35),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else d:addCircle(c.x,c.y,c.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw Hypernova puddles r5",
							uuid = "729a26ea-879b-9499-bafb-bfc86a39779d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 586.1,
				name = "Hypernova 586 - Draw puddles",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 20,
				timerStartOffset = -3,
				uuid = "b9da0c42-2db0-a76c-b3d8-0f5391940595",
				version = 2,
			},
		},
	},
	[108] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c36bc7e0-b9cc-36e8-ad43-dcdc22f9897b",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif not s then\n s={towers={},marked={},markerCount=0,hyper=0,expires=Now()+11000}\n for _,e in pairs(TensorCore.entityList(\"\")) do\n  if e.contentid==2612 and Argus.getEntityModel(e)==8161 then\n   local r=math.sqrt(e.pos.x^2+e.pos.z^2)\n   if r>20 then s.nx=e.pos.x/r s.nz=e.pos.z/r end\n   break\n  end\n end\n data.ucobBlackfireTowerChoice=s\nend\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and not s.towers[eventArgs.entityID] then\n s.towers[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z}\n AnyoneCore.addWorldTextCountdown(eventArgs.channelTimeMax*1000,{x=e.pos.x,y=e.pos.y+1,z=e.pos.z},0xFFFFFFFF,true,1.4)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"ea235b53-a140-b4c8-8274-231aee739cdd",
									true,
								},
							},
							name = "Tower Capture",
							uuid = "9e3e54dc-1803-3a6b-a77f-e01eccb51047",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "ea235b53-a140-b4c8-8274-231aee739cdd",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] Blackfire DPS Towers - Tower Capture",
				timeRange = true,
				timelineIndex = 108,
				timerStartOffset = -10,
				uuid = "6ac908db-a7fc-9505-a1d7-b09785585a10",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif s and not s.marked[eventArgs.entityID] then\n s.marked[eventArgs.entityID]=true s.markerCount=s.markerCount+1\nend\nself.used=true",
							conditions = 
							{
								
								{
									"3b8b0210-45e3-e67d-9042-e5bf5ddc5c11",
									true,
								},
							},
							name = "Stack Marker Capture",
							uuid = "1e0bc32d-ae5c-443e-bf8b-136d7fd61213",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 39,
							uuid = "3b8b0210-45e3-e67d-9042-e5bf5ddc5c11",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] Blackfire DPS Towers - Stack Marker Capture",
				timeRange = true,
				timelineIndex = 108,
				timerStartOffset = -10,
				uuid = "fcb05295-6ce1-26aa-a99f-5dbeb1d40326",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif s then\n s.hyper=s.hyper+1\n if s.nx and s.marked[eventArgs.targetID] then\n  local r=math.min(21,8+s.hyper*4)\n  s.stackDest={x=-s.nx*r,y=0,z=-s.nz*r}\n  s.stackRetreat=true\n  local p=TensorCore.mGetPlayer()\n  if p and s.marked[p.id] then TensorCore.addAlertText(3000, 'Back to wall', 1, 2, true, 75) end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2dfe25b3-49b2-e8df-854c-05e364118d5a",
									true,
								},
							},
							name = "Hypernova Entry",
							uuid = "2288931e-0a39-b69b-baa7-4271b99ce0e7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9919,
							},
							uuid = "2dfe25b3-49b2-e8df-854c-05e364118d5a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] Blackfire DPS Towers - Hypernova Entry",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -7,
				uuid = "8525db0a-2dd4-2dff-9e2f-6f4f82d5404a",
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
							actionLua = "data.ucobBlackfireTowerChoice=nil\nself.used=true",
							conditions = 
							{
								
								{
									"86fb15ad-4a88-3f21-b263-42fbfff5cebd",
									true,
								},
							},
							name = "Resolution Cleanup",
							uuid = "e90085a3-e6fa-4f3a-a41b-4498b7e304ac",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "86fb15ad-4a88-3f21-b263-42fbfff5cebd",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] Blackfire DPS Towers - Resolution Cleanup",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "b98b8298-c0b2-6126-9c90-33548dd68f4a",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif s then s.stackDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"b865ada2-1345-b86e-af25-891cef912cd6",
									true,
								},
							},
							name = "Stack Resolution",
							uuid = "62eca1a3-4b05-bfbb-b478-107c803f76b9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9950,
							},
							uuid = "b865ada2-1345-b86e-af25-891cef912cd6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] Blackfire DPS Towers - Stack Resolution",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -4,
				uuid = "299985f2-0855-8388-8a6f-2397f2857019",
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
							actionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return end\nlocal s=data.ucobBlackfireTowerChoice\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not s or Now()>=s.expires or not s.nx or s.markerCount~=4 or not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" and slot~=\"R1\" and slot~=\"R2\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal choice=ucobSettings.LPDU_UCOB_BlackfireTower\nif choice~=\"Close\" and choice~=\"Far\" then\n choice=(slot==\"M1\" or slot==\"M2\") and \"Close\" or \"Far\"\nend\nlocal dest=nil\nif s.marked[p.id] then\n if s.stackDone and not s.stackRetreat then self.used=true return end\n s.stackDest=s.stackDest or {x=-s.nx*8,y=0,z=-s.nz*8}\n dest=s.stackDest\nelse\n if choice~=\"Close\" and choice~=\"Far\" then self.used=true return end\n if s.choice~=choice then\n  local selected=nil local score=nil local count=0\n  -- Facing Nael: LPDU DPS left, supports right.\n  for _,t in pairs(s.towers) do\n   if t.x*s.nz-t.z*s.nx>0 then\n    count=count+1\n    local n=t.x*s.nx+t.z*s.nz\n    if not score or (choice==\"Close\" and n>score) or (choice==\"Far\" and n<score) then selected=t score=n end\n   end\n  end\n  if count~=2 or not selected then self.used=true return end\n  s.choice=choice s.selected=selected\n  local r=math.sqrt(selected.x^2+selected.z^2)\n  s.stage={x=selected.x/r*(r+4),y=selected.y,z=selected.z/r*(r+4)}\n end\n dest=s.hyper>=2 and s.selected or s.stage\n local phase=s.hyper>=2 and 'Soak tower' or 'Wait outside'\n if s.stageLabel~=phase then\n  AnyoneCore.addTimedWorldText(math.max(1,s.expires-Now()),phase,{x=dest.x,y=dest.y+1,z=dest.z},0xFFFFFFFF,true,1)\n  TensorCore.addAlertText(2000, phase, 1, 2, true, 75)\n  s.stageLabel=phase\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Close-Far Personal Arrow",
							uuid = "6d1dfcec-1baa-eedf-97ef-c38a75752e92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] Blackfire DPS Towers - Close-Far Personal Arrow",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "5aeed29c-6eea-d9ac-a953-6395bdcd19ef",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobBlackfireTowerChoice\nif not s or Now()>=s.expires or not s.nx or s.markerCount~=4 or (slot~=\"T1\" and slot~=\"T2\" and slot~=\"H1\" and slot~=\"H2\") then self.used=true return end\nlocal dest\nif s.marked[p.id] then\n if s.stackDone and not s.stackRetreat then self.used=true return end\n dest=s.stackDest or {x=-s.nx*8,y=0,z=-s.nz*8}\nelse\n local count=0\n local score=nil\n local selected=nil\n local close=slot==\"T1\" or slot==\"T2\"\n for _,t in pairs(s.towers) do\n  if t.x*s.nz-t.z*s.nx<0 then\n   count=count+1\n   local n=t.x*s.nx+t.z*s.nz\n   if not score or (close and n>score) or (not close and n<score) then selected=t;score=n end\n  end\n end\n if count~=2 or not selected then self.used=true return end\n dest=selected\n if s.hyper<2 then\n  local r=math.sqrt(dest.x^2+dest.z^2)\n  if r<1 then self.used=true return end\n  dest={x=dest.x/r*(r+4),y=dest.y,z=dest.z/r*(r+4)}\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Blackfire - Support Tower and Stack Arrow",
							uuid = "c29ce067-c5f1-2921-915a-209aa5146193",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 590,
				name = "[LPDU] P3 Blackfire - Support Tower and Stack Arrow",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "ef827278-2966-5e26-91ea-099f02521e1a",
				version = 2,
			},
		},
	},
	[109] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "49fd5678-0868-e77a-a348-68aedff2d24b",
				version = 2,
			},
			inheritedObjectUUID = "56c70533-9ff8-f87c-b0b8-0d9f9a4ebc46",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "45796b21-2f7d-bab1-8068-98df7b56bbe8",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"4dda8b40-2be5-2657-ba1f-16e2ee0eebde",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "4dda8b40-2be5-2657-ba1f-16e2ee0eebde",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[111] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "f60dee36-ab4f-e451-b5c0-d48382fe798e",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath111\nif not s then s={nextSearch=0} data.ucobFlareBreath111=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "95c4c3b4-c9a2-f466-bd3a-3081f85afccb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 605,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "90aaabb5-4bcb-11f0-9a9f-f05c4f6a2169",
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
							actionLua = "local s=data.ucobFlareBreath111\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"c862616c-6262-bde7-8df6-b529cb5b8223",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "29cebbaa-a5c2-e01e-8e77-cd288cdd9b9b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "c862616c-6262-bde7-8df6-b529cb5b8223",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 605,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "e4e938b1-0c35-b352-a746-77fb2b8900a9",
				version = 2,
			},
		},
	},
	[112] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c6eb4652-5655-6d43-9a78-0e2d57284256",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath112\nif not s then s={nextSearch=0} data.ucobFlareBreath112=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "7523e84b-2598-e45a-8103-956f30945c65",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 607,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 112,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "466402f8-dcec-c9ae-a43f-739e07179807",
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
							actionLua = "local s=data.ucobFlareBreath112\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"4f563028-9d08-fd3a-ad06-cdeae84a1c4b",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "e6e476fe-edfc-f850-9830-a182de9ca24a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "4f563028-9d08-fd3a-ad06-cdeae84a1c4b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 607,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 112,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "2229c10e-5df6-bd47-968a-69355898aa6a",
				version = 2,
			},
		},
	},
	[113] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "72c76680-d807-08d9-a39d-75772cfe3bee",
				version = 2,
			},
			inheritedObjectUUID = "d68ae422-6216-396b-8246-416424a43dda",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "4af54728-0bbf-7c62-8133-91f0e76a9fd8",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath113\nif not s then s={nextSearch=0} data.ucobFlareBreath113=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "b3472b9e-f48f-3e53-85a9-5a222e5c5a77",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 609,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 113,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "dbc5d069-7053-787f-99ee-b0335217d7bd",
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
							actionLua = "local s=data.ucobFlareBreath113\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"1ccd9724-221a-7709-a58b-7cc74ae457a1",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "314da43c-08f8-8e2d-a83f-89024c47643f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "1ccd9724-221a-7709-a58b-7cc74ae457a1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 609,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 113,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "acc44013-c3ac-e9e7-9ff8-7d158c290bb6",
				version = 2,
			},
		},
	},
	[116] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "8e6bb59a-f9df-3f35-aa1c-41d4a567603c",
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
							actionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918} end\nif seq then\n local nael=nil\n for _,e in pairs(EntityList(\"\")) do if e.contentid==2612 and Argus.getEntityModel(e)==8161 then nael=e.id;break end end\n data.ucobFellruinGuide={seq=seq,step=1,nael=nael,expires=Now()+18000,nextAt=Now()+5100}\nend\nself.used=true",
							name = "Fellruin - Quote Sequence",
							uuid = "7341ecf2-f502-43e2-b298-b09474db661d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 626.6,
				name = "[LPDU] P3 Fellruin - Quote Sequence",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "db98b70e-143a-45b2-abf4-6c8ea4de50ae",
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
							actionLua = "local s=data.ucobFellruinGuide\nif not s or Now()>=s.expires then self.used=true return end\nif s.seq[s.step]==eventArgs.spellID then s.step=s.step+1;s.nextAt=Now()+3100;s.timerStep=nil end\nif eventArgs.spellID==9905 and not s.profDone then\n s.profDone=true;s.nextAt=Now()+3100;s.timerStep=nil\n data.ucobFellruinLinks=nil\n TensorCore.addAlertText(3000, 'Out of link, spread!', 1, 2, true, 75)\n s.lastCall='Out of link, spread!'\nend\nif eventArgs.spellID==9920 then data.ucobFellruinGuide=nil end\nself.used=true",
							conditions = 
							{
								
								{
									"7b73a266-7f53-4c39-a695-b4fd1d1bdb8d",
									true,
								},
							},
							name = "Fellruin - Quote Damage Steps",
							uuid = "fdea0223-1fb3-ef3c-aafb-3a8bd873aa78",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9918,
								9916,
								9905,
								9920,
							},
							uuid = "7b73a266-7f53-4c39-a695-b4fd1d1bdb8d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 626.6,
				name = "[LPDU] P3 Fellruin - Quote Damage Steps",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 17,
				timerStartOffset = -6,
				uuid = "7fcb2b91-21cc-92b5-9e06-13ca66c8b848",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobFellruinGuide\nif not R or not R.current() or not R.isReady() or not p or not s or Now()>=s.expires or not s.nael then self.used=true return end\nlocal slot=R.mySlot()\nlocal nael=TensorCore.mGetEntity(s.nael)\nif not slot or (not nael and not s.profDone) then self.used=true return end\nlocal nextSpell=s.seq[s.step]\nlocal spread=nextSpell==9918 or s.profDone\nlocal links=data.ucobFellruinLinks\nif links and Now()<links.expires and not (nextSpell==9918 and not s.profDone) then self.used=true return end\nif spread then\n local radius=s.profDone and 4 or 3\n local danger=TensorCore.getStaticDrawer(0x600000FF,2)\n local clear=true\n for _,other in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(other)\n  if e and e.id~=p.id and e.pos and e.hp and e.hp.current>0 then\n   danger:addCircle(e.pos.x,e.pos.y,e.pos.z,radius,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n   if (p.pos.x-e.pos.x)^2+(p.pos.z-e.pos.z)^2<radius^2 then clear=false end\n  end\n end\n local color=clear and GUI:ColorConvertFloat4ToU32(.15,1,.2,.7) or GUI:ColorConvertFloat4ToU32(1,.15,.15,.7)\n local d=TensorCore.getStaticDrawer(color,2)\n d:addCircle(p.pos.x,p.pos.y,p.pos.z,radius,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n if s.nextAt and Now()<s.nextAt and s.timerStep~=s.step then\n  AnyoneCore.addWorldTextCountdown(s.nextAt-Now(),setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9)\n  s.timerStep=s.step\n end\n local call=s.profDone and 'Out of link, spread!' or 'Spread for dive'\n if s.lastCall~=call then TensorCore.addAlertText(3000, call, 1, 2, true, 75);s.lastCall=call end\n self.used=true return\nend\nif nextSpell~=9916 then self.used=true return end\nlocal np=nael.pos\nlocal dest=nil\nif slot=='T1' or slot=='T2' then\n local b=nil\n for _,e in pairs(TensorCore.entityList('')) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then b=e.pos;break end end\n if not b then self.used=true return end\n local dx,dz=b.x-np.x,b.z-np.z;local r=math.sqrt(dx*dx+dz*dz)\n if r<1 then self.used=true return end\n dest={x=np.x+dx/r*2,y=np.y,z=np.z+dz/r*2}\nelse\n local best,score=nil,math.huge\n for _,e in pairs(TensorCore.entityList('')) do\n  if e.contentid==2001151 then\n   local r=(e.pos.x-np.x)^2+(e.pos.z-np.z)^2\n   if r<score then best=e.pos;score=r end\n  end\n end\n if not best or score>36 then self.used=true return end\n dest={x=best.x,y=best.y,z=best.z}\nend\nif s.lastCall~='Under Nael' then TensorCore.addAlertText(3000, 'Under Nael', 1, 2, true, 75);s.lastCall='Under Nael' end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Fellruin - Quickmarch Spread and Dynamo",
							uuid = "c5660c77-9c28-4d54-b0a1-5e1a54686e7f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 626.6,
				name = "[LPDU] P3 Fellruin - Quickmarch Spread and Dynamo",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 17,
				timerStartOffset = -6,
				uuid = "aca9d950-a390-9b72-9077-ab1cb908396d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Draws",
				uuid = "52b4abc7-f565-6f25-970d-5a9ba09408f2",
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
							actionLua = "local state = data.ucobFellruinGuide\nif not state or Now() >= state.expires or state.seq[state.step] ~= 9916 or not state.nael then return end\nlocal nael = TensorCore.mGetEntity(state.nael)\nif not nael or not nael.pos then return end\nlocal p = nael.pos\nlocal danger = TensorCore.getStaticDrawer(0x600000FF, 2)\ndanger:addDonut(p.x, p.y, p.z, 6, 22, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nlocal channel = Argus2.getNextUnusedChannel(true)\nif type(channel) ~= \"number\" or channel < 0 or channel > 31 then return end\nlocal flags = Argus2.RenderFlags\nlocal base = flags.FLAG_WARP_TERRAIN + flags.FLAG_OCCLUSION_BASE\nlocal blocker = flags.FLAG_WARP_TERRAIN + flags.FLAG_OCCLUDE\nlocal safe = TensorCore.getStaticDrawer(0x5000FF00, 1, channel, base)\nlocal mask = TensorCore.getStaticDrawer(0xFFFFFFFF, 0, channel, blocker)\nsafe:addCircle(0, p.y, 0, 21, false, base)\nmask:addDonut(p.x, p.y, p.z, 6, 22, false, blocker)",
							name = "Carve Lunar Dynamo from the arena",
							uuid = "b352fa96-9711-9b1d-9f7c-f6735d2b6626",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				eventType = 12,
				loop = true,
				mechanicTime = 626.6,
				name = "[LPDU] P3 Fellruin - Lunar Dynamo donut",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "d06a1b1f-fa47-a000-8eba-26615101e751",
				version = 2,
			},
		},
	},
	[118] = 
	{
		
		{
			data = 
			{
				name = "TTS Spread",
				uuid = "8069138f-a197-2f04-af42-c46dddcfd00d",
				version = 2,
			},
			inheritedObjectUUID = "137c2f40-2945-b383-af4d-33a613fa1cb3",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "2ce49414-307b-0d3c-b07a-064075d7f348",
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
							actionLua = "local links={}\nlocal nael=nil\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2612 then nael=e.pos end\n if e.contentid==2001151 then links[#links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif nael and #links==3 then\n table.sort(links,function(a,b) return (a.x-nael.x)^2+(a.z-nael.z)^2<(b.x-nael.x)^2+(b.z-nael.z)^2 end)\n local r=math.sqrt(nael.x*nael.x+nael.z*nael.z)\n if r>1 then\n  local lx,lz=-nael.z/r,nael.x/r\n  if links[2].x*lx+links[2].z*lz<links[3].x*lx+links[3].z*lz then links[2],links[3]=links[3],links[2] end\n  data.ucobFellruinLinks={party=links[1],T1=links[2],T2=links[3],expires=Now()+eventArgs.channelTimeMax*1000+1000}\n local R=AnyoneCore and AnyoneCore.Roster\n if R and R.current() then\n  local slot=R.mySlot()\n  local guide=data.ucobFellruinGuide\n  if slot=='T1' or slot=='T2' then\n   TensorCore.addAlertText(4000, slot=='T1' and 'Left dragon, Neurolink' or 'Right dragon, Neurolink', 1, 2, true, 75)\n  elseif not guide or guide.seq[guide.step]~=9918 then\n   if not guide or guide.lastCall~='Under Nael' then TensorCore.addAlertText(3000, 'Under Nael', 1, 2, true, 75) end\n   if guide then guide.lastCall='Under Nael' end\n  end\n end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0715f608-bb2d-dd04-8024-2dc9a430b40b",
									true,
								},
							},
							name = "Fellruin Aetheric Profusion - Links capture",
							uuid = "fee5b6b7-5eac-013d-86bd-ff3945ccc726",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9905,
							},
							uuid = "0715f608-bb2d-dd04-8024-2dc9a430b40b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 638.1,
				name = "[LPDU] Fellruin Aetheric Profusion - Links capture",
				timeRange = true,
				timelineIndex = 118,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "5452d5ec-422e-ea85-82fa-7bd4f386fd40",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal guide=data.ucobFellruinGuide\nif guide and (guide.profDone or guide.seq[guide.step]==9918) then self.used=true return end\nlocal s=data.ucobFellruinLinks\nif not s or Now()>s.expires then self.used=true return end\nlocal dest=s[slot] or s.party\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nif guide and not guide.profDone then\n local nextSpell=guide.seq[guide.step]\n local call=nil\n if nextSpell==9916 and slot~='T1' and slot~='T2' then call='Under Nael'\n elseif not nextSpell then call='Stay in your link' end\n if call and guide.lastCall~=call then TensorCore.addAlertText(3000, call, 1, 2, true, 75);guide.lastCall=call end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Fellruin Aetheric Profusion - Assigned Neurolink",
							uuid = "fb3b20b0-c8e6-f7e1-a67d-d0e59699e9ad",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 638.1,
				name = "[LPDU] Fellruin Aetheric Profusion - Assigned Neurolink",
				timeRange = true,
				timelineIndex = 118,
				timerEndOffset = 3,
				timerStartOffset = -5,
				uuid = "8894aeff-7a57-aeb4-9201-12f7e770f916",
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
							actionLua = "data.ucobFellruinLinks=nil\nself.used=true",
							conditions = 
							{
								
								{
									"a3d676a0-eac3-5dc5-8e8d-46d2b69cafec",
									true,
								},
							},
							name = "Fellruin Aetheric Profusion - Resolution",
							uuid = "7a1c9191-de02-8d7a-ba11-0a35c7f82e7f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9905,
							},
							uuid = "a3d676a0-eac3-5dc5-8e8d-46d2b69cafec",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 638.1,
				name = "[LPDU] Fellruin Aetheric Profusion - Resolution",
				timeRange = true,
				timelineIndex = 118,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "0f90bf79-2ede-42bd-a788-1b654d347abf",
				version = 2,
			},
		},
	},
	[119] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "dc41270d-227f-92ad-811f-605e630912f2",
				version = 2,
			},
			inheritedObjectUUID = "ff90a052-b497-2513-a77d-0cedb1ebd6c5",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "80611a27-37c8-a609-a731-a41911035d7c",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"7e2b5853-277a-dd09-bd64-0a22414d857a",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "7e2b5853-277a-dd09-bd64-0a22414d857a",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[122] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "d15a45ee-4305-5499-ab98-69ffe5cf3e31",
				version = 2,
			},
			inheritedObjectUUID = "fb839f4c-3829-c315-ba02-dc7547b618d0",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "f22c480c-f1da-9c4d-85d5-b22259ddaacc",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath122\nif not s then s={nextSearch=0} data.ucobFlareBreath122=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "7ff75d2f-dbc0-3324-89f0-cf6a93b1ae7b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 651.4,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 122,
				timerEndOffset = 0.5,
				timerStartOffset = -1.7999999523163,
				uuid = "eec4a1ed-0fdd-abe5-a8e8-f5da668a379c",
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
							actionLua = "local s=data.ucobFlareBreath122\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"e4d2d51b-a99e-7e52-b34e-c3217bff7ba7",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "4f929ffd-6dfe-b031-8148-4df92771cc34",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "e4d2d51b-a99e-7e52-b34e-c3217bff7ba7",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 651.4,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 122,
				timerEndOffset = 1,
				timerStartOffset = -0.40000000596046,
				uuid = "4a1d68cd-770a-fcd9-82a4-567a801c50f1",
				version = 2,
			},
		},
	},
	[123] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "2a5d617e-e45b-2815-88da-ed1124b87390",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"dcc75f4f-cf9a-53e4-879f-c515c1da9880",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "99c6849f-a81f-4f37-8f7c-147787b187b7",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "dcc75f4f-cf9a-53e4-879f-c515c1da9880",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				mechanicTime = 660.4,
				name = "[LPDU] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 123,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "63320d45-b7ef-614f-96ca-a040aefb94f2",
				version = 2,
			},
		},
	},
	[124] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "7ba031bf-1a15-1a7e-815e-4f26a3db55ce",
				version = 2,
			},
			inheritedObjectUUID = "a61cff86-6b0f-72a2-9dc7-fe0a3a904dfe",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "61d4e187-46aa-bda6-9889-a3392047b52e",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath124\nif not s then s={nextSearch=0} data.ucobFlareBreath124=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "087edfd6-d783-da54-8bed-42b0098d035f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 665.4,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "219acdf0-d62b-728e-a720-0d74f47e90ec",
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
							actionLua = "local s=data.ucobFlareBreath124\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"87d276e8-a05b-a7d9-b532-7534e4f98ec0",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "87e3e3d8-a063-5862-a84e-79eed06f5f68",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "87d276e8-a05b-a7d9-b532-7534e4f98ec0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 665.4,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "c45658c1-b79b-eb49-a12c-82dc55997a65",
				version = 2,
			},
		},
	},
	[125] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c19f177c-ceb2-3242-94ef-f3f2f03dff5b",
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
							actionLua = "local now=Now()\nlocal s=data.ucobHeavensfallTowers\nif not s or now-s.started>25000 then s={started=now,towers={},kb=false} data.ucobHeavensfallTowers=s end\nlocal reference=data.ucobHFNaelReference\nif reference and now-reference.time<20000 then s.reference=reference.angle end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and not s.towers[e.id] then s.towers[e.id]={id=e.id,x=e.pos.x,y=e.pos.y,z=e.pos.z,expires=now+eventArgs.channelTimeMax*1000} end\nif s.reference and not s.labelsDrawn then\n local towers={}\n for _,tower in pairs(s.towers) do if tower.expires>now then towers[#towers+1]=tower end end\n if #towers==8 then\n  local function angle(t) return math.atan2(t.x,-t.z) end\n  local function clockwise(tower)\n   local d=(angle(tower)-s.reference)%(2*math.pi)\n   if d>2*math.pi-math.rad(1) then d=0 end\n   return d\n  end\n  table.sort(towers,function(a,b) return clockwise(a)<clockwise(b) end)\n  s.ordered=towers\n  local names={'R1','R2','R3','R4','L4','L3','L2','L1'}\n  for i,tower in ipairs(towers) do\n   local remaining=math.max(1,tower.expires-Now())\n   AnyoneCore.addTimedWorldText(remaining,names[i],{x=tower.x,y=tower.y+2,z=tower.z},0xFFFFFFFF,true,1.3)\n   AnyoneCore.addWorldTextCountdown(remaining,{x=tower.x,y=tower.y+.8,z=tower.z},0xFFFFFFFF,true,1.2)\n  end\n  s.labelsDrawn=true\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"e70b1e05-df90-9158-8e26-88f08447cc7a",
									true,
								},
							},
							name = "Heavensfall eight tower position capture",
							uuid = "43cfe947-d274-ace1-834d-9b8177526412",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "e70b1e05-df90-9158-8e26-88f08447cc7a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 673.4,
				name = "Heavensfall eight tower position capture",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 18,
				timerStartOffset = 5,
				uuid = "32a25ba0-b8bd-47e1-bbf8-39f52acf36da",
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
							actionLua = "data.ucobHFGuide={expires=Now()+40000,hits=0}\nself.used=true",
							conditions = 
							{
								
								{
									"00cbd419-91cf-9916-92f1-6bf700ceef75",
									true,
								},
							},
							name = "Heavensfall - Center Bait Capture",
							uuid = "c5fbb840-a670-f43a-991b-e95a45b852ae",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9957,
							},
							uuid = "00cbd419-91cf-9916-92f1-6bf700ceef75",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 673.4,
				name = "[LPDU] P3 Heavensfall - Center Bait Capture",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "de4c1562-4de8-899e-b5d9-50b170ec3927",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nif not s or s.divesLocked or Now()>=s.expires then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Heavensfall - Center Bait Arrow",
							uuid = "d9724d57-3c47-4340-afe8-16ef4cf8c947",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 673.4,
				name = "[LPDU] P3 Heavensfall - Center Bait Arrow",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 9,
				timerStartOffset = -4,
				uuid = "b6d2d5c4-45a3-dc52-958c-89b8a9365c2f",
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
							actionLua = "local s=data.ucobHeavensfallTowers\nif not s or not s.reference or not s.ordered or #s.ordered~=8 or Now()-s.started>25000 then self.used=true return end\nlocal R=AnyoneCore.Roster\nif not R.current() or not R.isReady() then self.used=true return end\nlocal rank={T2=1,H2=2,M2=3,R2=4,R1=5,M1=6,H1=7,T1=8}\nlocal index=rank[R.mySlot()]\nlocal t=index and s.ordered[index]\nif not t or Now()>=t.expires then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nd:addCircle(t.x,t.y,t.z,3,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Heavensfall assigned tower green circle",
							uuid = "0343b067-787c-6012-819b-d7cb2e5ecf92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 673.4,
				name = "Heavensfall assigned tower green circle",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 22,
				timerStartOffset = 5,
				uuid = "9497102c-5bd4-98f9-bec7-6e6ee5a198ff",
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
							actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and Argus.getEntityModel(e)==8161 and e.pos.x^2+e.pos.z^2>400 then\n data.ucobHFNaelReference={angle=math.atan2(e.pos.x,-e.pos.z),time=Now()}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"41ae1056-1043-024b-98b1-4c5db946495f",
									true,
								},
							},
							uuid = "543302eb-b67d-69ae-aa68-47134bbd4e63",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 2,
							eventEntityContentID = 2612,
							uuid = "41ae1056-1043-024b-98b1-4c5db946495f",
							version = 3,
						},
					},
				},
				eventType = 23,
				loop = true,
				mechanicTime = 673.4,
				name = "[LPDU] Heavensfall - Actual Nael North Capture",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 18,
				uuid = "df92ba31-c4e4-1e8a-9b3c-563ffe61a436",
				version = 2,
			},
		},
	},
	[127] = 
	{
		
		{
			data = 
			{
				name = "Draw Tower",
				uuid = "8acc4b2a-ce7a-b23d-bbdd-5e4b0393da5c",
				version = 2,
			},
			inheritedObjectUUID = "8809dde0-bf27-b929-93c5-bedb48d987d2",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "14b55a78-d595-c233-b576-feb178df9e40",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.divesLocked=true end\nself.used=true",
							conditions = 
							{
								
								{
									"92cb2fc3-c45a-767b-a220-ae523b862db8",
									true,
								},
							},
							name = "Heavensfall - Dive Marker Lock",
							uuid = "f728022d-27cf-584a-ac9b-93b4e6770a88",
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
							conditionLua = "local id=eventArgs.markerID\nreturn id==41 or id==42",
							dequeueIfLuaFalse = true,
							name = "Relevant overhead",
							uuid = "92cb2fc3-c45a-767b-a220-ae523b862db8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 681.4,
				name = "[LPDU] P3 Heavensfall - Dive Marker Lock",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "616f2c02-41d9-d5d0-9ca8-26b23d1abaae",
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
							actionLua = "local s=data.ucobHFGuide\nif not s or s.geometry then self.used=true return end\nlocal nael,twin,baha=nil,nil,nil\nfor _,e in pairs(EntityList(\"\")) do\n local pos=e.pos\n if pos.x^2+pos.z^2>400 then\n  if e.contentid==2612 then nael=pos elseif e.contentid==1482 then twin=pos elseif e.contentid==3210 then baha=pos end\n end\nend\nif nael and twin and baha then\n local function angle(p) return math.atan2(p.x,-p.z) end\n local function wrap(a) return (a+math.pi)%(2*math.pi)-math.pi end\n local n=angle(nael)\n local t=wrap(angle(twin)-n);local b=wrap(angle(baha)-n)\n local center=t*b<0\n s.geometry={axis=n+(center and 0 or (t+b)/2),angles=center and {10,80,100,170} or {60,80,100,120}}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"f88129c7-5e4b-6482-92e5-96a4bd47fcb2",
									true,
								},
							},
							name = "Heavensfall - Dive Geometry Capture",
							uuid = "184404f4-2a6b-dcb3-8bac-a238a8cd939e",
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
							conditionLua = "local id=eventArgs.markerID\nreturn id==41 or id==42",
							dequeueIfLuaFalse = true,
							name = "Relevant overhead",
							uuid = "f88129c7-5e4b-6482-92e5-96a4bd47fcb2",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 681.4,
				name = "[LPDU] P3 Heavensfall - Dive Geometry Capture",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "632db3be-2e05-1167-83f7-8dfca4a68293",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nif not s or not s.divesLocked or not s.geometry or s.diveDone or Now()>=s.expires then self.used=true return end\nlocal rank={T1=1,H1=2,M1=3,R1=4,T2=1,H2=2,M2=3,R2=4}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=s.geometry.axis+(left and -1 or 1)*math.rad(s.geometry.angles[rank[slot]])\nlocal dest={x=math.sin(a)*20,y=0,z=-math.cos(a)*20}\n-- Draw only after both lanes lock and the straight route clears them.\nlocal lanes=s.diveLanes\nif not lanes or not lanes[9906] or not lanes[9953] then return end\nlocal function crosses(lane)\n local function project(pos)\n  local x,z=pos.x-lane.x,pos.z-lane.z\n  return x*lane.fx+z*lane.fz,x*lane.fz-z*lane.fx\n end\n local ax,ay=project(p.pos)\n local bx,by=project(dest)\n local first,last=0,1\n local function clip(a,b,lo,hi)\n  local delta=b-a\n  if math.abs(delta)<0.001 then return a>=lo and a<=hi end\n  local enter,leave=(lo-a)/delta,(hi-a)/delta\n  first=math.max(first,math.min(enter,leave))\n  last=math.min(last,math.max(enter,leave))\n  return first<=last\n end\n return clip(ax,bx,-1,65) and clip(ay,by,-lane.width,lane.width)\nend\nfor _,lane in pairs(lanes) do\n if crosses(lane) then return end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Heavensfall - Quickmarch Dive Safespot",
							uuid = "daa2032a-181e-9752-a1b4-7de53e46f9be",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 681.4,
				name = "[LPDU] P3 Heavensfall - Quickmarch Dive Safespot",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "0a44bc6a-7e5c-9139-9c30-3df5266d9b9e",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.diveDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"d40a04e8-391b-9d79-80ab-4e902c43d9f0",
									true,
								},
							},
							name = "Heavensfall - Dive Resolution",
							uuid = "d106f21b-0876-9991-9cc1-97fd787ba914",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9906,
							},
							uuid = "d40a04e8-391b-9d79-80ab-4e902c43d9f0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 681.4,
				name = "[LPDU] P3 Heavensfall - Dive Resolution",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "2acd26d7-d58d-2e0e-bb31-facaa0c656c3",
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
							alertPriority = 2,
							alertScale = 1.2,
							alertTTS = true,
							alertText = "Move for Twister",
							endIfUsed = true,
							uuid = "b119e4f8-040d-9e81-be68-e37bf9bc06b6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 681.4,
				name = "[LPDU] P3 Heavensfall - Twister Move",
				timelineIndex = 127,
				timerOffset = -2,
				uuid = "b1d6da2d-d0fb-905c-9f7e-2718abebe6df",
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
							actionLua = "local s=data.ucobHFGuide\nlocal e=eventArgs\nif not s or s.diveDone then return end\nlocal caster=TensorCore.mGetEntity(e.entityID)\nlocal p=caster and caster.pos\nif not p or type(p.h)~=\"number\" then return end\ns.diveLanes=s.diveLanes or {}\ns.diveLanes[e.spellID]={x=p.x,z=p.z,fx=math.sin(p.h),fz=math.cos(p.h),width=e.spellID==9906 and 4.8 or 6.8}\nself.used=true",
							conditions = 
							{
								
								{
									"dcaef74b-08fc-3154-a69c-d9eb7975eca5",
									true,
								},
							},
							name = "Record fixed dive heading",
							uuid = "5501b92e-5d9e-9ddd-a302-67d3889d94e7",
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
							conditionLua = "return (eventArgs.entityContentID==1482 and eventArgs.spellID==9906) or (eventArgs.entityContentID==3210 and eventArgs.spellID==9953)",
							dequeueIfLuaFalse = true,
							name = "Bahamut or Twintania dive",
							uuid = "dcaef74b-08fc-3154-a69c-d9eb7975eca5",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 681.4,
				name = "[LPDU] Heavensfall - Capture live dive lanes",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "26cef942-e18c-1ca6-87ef-16524ddd30af",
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
							actionLua = "local s=data.ucobDiveLanes\nif not s then s={};data.ucobDiveLanes=s end\ns[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=Now()+(eventArgs.duration or 3.7)*1000}\nself.used=true",
							conditions = 
							{
								
								{
									"985b9acf-a851-4012-b7ad-0059c01cfa34",
									true,
								},
							},
							name = "Store dive lane",
							uuid = "f65185a2-756b-f877-9b5e-84e2e1f8c904",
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
							conditionLua = "return eventArgs.aoeID == 9906 or eventArgs.aoeID == 9923 or eventArgs.aoeID == 9953",
							dequeueIfLuaFalse = true,
							name = "Dive AOE",
							uuid = "985b9acf-a851-4012-b7ad-0059c01cfa34",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 681.4,
				name = "P3 Dive lanes 681 - Capture AOE",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 10,
				timerStartOffset = -3,
				uuid = "f14404fd-e01e-25e8-83c6-eb08403a0661",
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
							actionLua = "local s=data.ucobDiveLanes\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw dive lanes",
							uuid = "bd3fa1ef-a01d-58a6-a568-88231fe0ddda",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 681.4,
				name = "P3 Dive lanes 681 - Draw lanes",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 10,
				timerStartOffset = -3,
				uuid = "1d315a11-f812-1700-b0f8-e1c12588ad6f",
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
							actionLua = "-- Twisting Dive channel 9906 (3.7s, log 677.8 -> 681.8); twisters drop where players stand at cast end.\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.9,.8,.1,.4),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.25,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend",
							name = "Draw Twister circles under party",
							uuid = "59040a9e-6f6a-6e36-80b0-8b18b14f41ab",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 681.4,
				name = "[LPDU] P3 Heavensfall - Twister preview circles",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 0.8,
				timerStartOffset = -3.7,
				uuid = "c897dc52-78ad-73ec-b17b-2adf5fee12e7",
				version = 2,
			},
		},
	},
	[128] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "d6774ce6-76ff-d7e8-838f-b4520235ce9b",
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
							actionLua = "local s=data.ucobHeavensfallTowers\nif s then s.kb=true end\nself.used=true",
							conditions = 
							{
								
								{
									"9d30515e-c1de-075f-8412-2ae076477118",
									true,
								},
							},
							name = "Heavensfall tower arrows after knockback",
							uuid = "0fdcd952-44d1-942a-8b43-3cbdaade9f8a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9912,
							},
							uuid = "9d30515e-c1de-075f-8412-2ae076477118",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 686.9,
				name = "Heavensfall tower arrows after knockback",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 5,
				timerStartOffset = -2,
				uuid = "4fe0e4f3-6a35-07a3-a2ad-0fdeb7dfb231",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHeavensfallTowers\nif not s or not s.reference or Now()-s.started>15000 then self.used=true return end\nlocal towers=s.ordered\nif not towers or #towers~=8 then self.used=true return end\nlocal rank={T2=1,H2=2,M2=3,R2=4,R1=5,M1=6,H1=7,T1=8}\nlocal tower=towers[rank[slot]]\nlocal dest=tower\nif tower and not s.kb then\n local radius=math.sqrt(tower.x^2+tower.z^2)\n if radius<1 then self.used=true return end\n -- Stage along the assigned tower's radial line for the outward knockback.\n dest={x=tower.x/radius*8,y=tower.y,z=tower.z/radius*8,expires=tower.expires}\nend\nif not dest or Now()>=dest.expires then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nif not s.kb and not s.towerKnockbackCalled then\n s.towerKnockbackCalled = true\n TensorCore.addAlertText(3000, \"Move to tower knockback\", 1, 2, true, 75)\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\nif not s.kb then drawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags) end\nself.used=true",
							name = "Heavensfall personal assigned tower arrow",
							uuid = "739699fe-2510-c477-b5c4-7049749b1967",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 686.9,
				name = "Heavensfall personal assigned tower arrow",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 5,
				timerStartOffset = -1,
				uuid = "f762d7f7-c7c9-0d5e-9c24-00c56c4ddf24",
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
							actionLua = "local id=eventArgs.aoeID\nlocal now=Now()\nlocal dur=(eventArgs.duration or 3.7)*1000\nif id==9949 then\n local s=data.ucobFlares\n if not s then s={};data.ucobFlares=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,r=eventArgs.aoeLength or 6,expires=now+dur}\nelse\n local s=data.ucobDiveLanes\n if not s then s={};data.ucobDiveLanes=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=now+dur}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9cd9f8e3-5b44-f4de-b84d-12f27879560a",
									true,
								},
							},
							name = "Store AOE shape",
							uuid = "2c49b264-052f-b505-a8cf-5dbda826dc26",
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
							conditionLua = "return eventArgs.aoeID==9906 or eventArgs.aoeID==9923 or eventArgs.aoeID==9953 or eventArgs.aoeID==9931 or eventArgs.aoeID==9932 or eventArgs.aoeID==9933 or eventArgs.aoeID==9934 or eventArgs.aoeID==9935 or eventArgs.aoeID==9949",
							dequeueIfLuaFalse = true,
							name = "Ground AOE",
							uuid = "9cd9f8e3-5b44-f4de-b84d-12f27879560a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 686.9,
				name = "P3 684 ground AOEs - Capture",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 4,
				timerStartOffset = -5,
				uuid = "698f71c6-2592-f7a9-8dc0-70d0656c2500",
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
							actionLua = "local now=Now()\nlocal L=data.ucobDiveLanes\nlocal F=data.ucobFlares\nif (not L or #L==0) and (not F or #F==0) then self.used=true return end\nlocal fl=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nif L then for i=#L,1,-1 do local c=L[i]; if now>=c.expires then table.remove(L,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,fl) end end end\nif F then for i=#F,1,-1 do local c=F[i]; if now>=c.expires then table.remove(F,i) else d:addCircle(c.x,c.y,c.z,c.r,false,fl) end end end\nself.used=true",
							name = "Draw AOE shapes",
							uuid = "1a01d581-f81c-8b92-a995-efc61fd7626b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 686.9,
				name = "P3 684 ground AOEs - Draw",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 4,
				timerStartOffset = -5,
				uuid = "e88527b7-d380-d60d-8c3d-310ecc7f2582",
				version = 2,
			},
		},
	},
	[133] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "6a72dd03-f4c7-cb92-97fb-7d4e375d1138",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.hits=s.hits+1;if s.hits>=16 then s.conesDone=true end end\nself.used=true",
							conditions = 
							{
								
								{
									"f4ed27c7-2562-9c96-9e3b-eb6694448630",
									true,
								},
							},
							name = "Heavensfall - Final Cone Resolution",
							uuid = "733c831b-60ad-40fb-8885-14920e8a934a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "f4ed27c7-2562-9c96-9e3b-eb6694448630",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 696,
				name = "[LPDU] P3 Heavensfall - Final Cone Resolution",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "e951c2cd-5e56-633a-9c5a-0062faa5119b",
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
							actionLua = "local s=data.ucobHFGuide\nif not s or s.conesDone then self.used=true return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true return end\nlocal r=s.rotation\nlocal phi=math.pi-e.pos.h\nif not r then\n r={first=phi,active={},puddles={},resolved=-1,expires=Now()+12000}\n s.rotation=r\nelse\n local delta=(phi-r.first+math.pi/2)%math.pi-math.pi/2\n if not r.direction and math.abs(math.abs(delta)-math.pi/8)<0.03 then\n  r.direction=delta>0 and 1 or -1\n  TensorCore.addAlertText(3000, r.direction==1 and \"Clockwise\" or \"Counterclockwise\", 1, 2, true, 75)\n end\nend\nr.active[eventArgs.entityID]={phi=phi,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"e877a3a6-f414-466e-b6b8-ad04c5597350",
									true,
								},
							},
							name = "Heavensfall - Cone Rotation Capture",
							uuid = "18b9d0ff-27e7-f607-b53b-3ba6eb6b5b90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "e877a3a6-f414-466e-b6b8-ad04c5597350",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 696,
				name = "[LPDU] P3 Heavensfall - Cone Rotation Capture",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 5,
				timerStartOffset = -6,
				uuid = "5a83ea89-b71a-73f1-9606-7a804ee94385",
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
							actionLua = "local s=data.ucobHFGuide\nlocal r=s and s.rotation\nif r then\n if eventArgs.spellID==9913 then\n  local cone=r.active[eventArgs.entityID]\n  if cone and r.direction then\n   local delta=((cone.phi-r.first)*r.direction)%math.pi\n   local index=math.floor(delta/(math.pi/8)+0.5)%8\n   r.resolved=math.max(r.resolved,index)\n  end\n  r.active[eventArgs.entityID]=nil\n elseif eventArgs.spellID==9919 and eventArgs.castPosX and eventArgs.castPosZ then\n  r.puddles[#r.puddles+1]={x=eventArgs.castPosX,z=eventArgs.castPosZ}\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"d4aee2f1-697c-4543-8a2a-2620b90bca8c",
									true,
								},
							},
							name = "Heavensfall - Resolved Cone and Puddle Capture",
							uuid = "b5ca4951-7788-cd7d-a5cd-d32a5bdc687d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
								9919,
							},
							uuid = "d4aee2f1-697c-4543-8a2a-2620b90bca8c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 696,
				name = "[LPDU] P3 Heavensfall - Resolved Cone and Puddle Capture",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "ecf29c6e-ae73-64a9-ba8f-73124b30b32d",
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
							actionLua = "local s=data.ucobHFGuide\nif s and not s.rotation and eventArgs.castPosX and eventArgs.castPosZ then\n s.earlyPuddles=s.earlyPuddles or {}\n s.earlyPuddles[#s.earlyPuddles+1]={x=eventArgs.castPosX,z=eventArgs.castPosZ}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"63bcc9b5-a203-21eb-81da-574657cf93ff",
									true,
								},
							},
							name = "Heavensfall - Early Hypernova Capture",
							uuid = "98eef9ef-6cc7-1f1d-bb6a-18c83a5b5901",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9919,
							},
							uuid = "63bcc9b5-a203-21eb-81da-574657cf93ff",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 696,
				name = "[LPDU] P3 Heavensfall - Early Hypernova Capture",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 5,
				timerStartOffset = -6,
				uuid = "9555c19a-e01c-e46d-b4c8-fdb73f28d6a3",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nlocal r=s and s.rotation\nif not r or not r.direction or s.conesDone or Now()>=r.expires then self.used=true return end\nlocal function wrap(a) return (a+math.pi)%(2*math.pi)-math.pi end\nlocal pa=math.atan2(p.pos.x,-p.pos.z)\nif not r.gap then\n local a,b=r.first+math.pi/2,r.first-math.pi/2\n r.gap=math.abs(wrap(a-pa))<math.abs(wrap(b-pa)) and a or b\nend\nlocal desired=r.gap\nlocal radius=20\nif r.direction then\n local lead=r.gap+r.direction*math.pi/2\n if r.resolved<0 then desired=lead-r.direction*math.rad(16)\n else\n  desired=lead+r.direction*(r.resolved*math.pi/8+math.rad(5))\n  radius=20-4.5*math.min(1,(r.resolved+1)/8)\n end\nend\nlocal progress=wrap(desired-pa)*r.direction\n-- Never reverse against the observed cone rotation to catch an old waypoint.\nif progress<=0 then self.used=true return end\nlocal step=r.direction*math.min(math.pi/15,progress)\nlocal angle=pa+step\nlocal function safe(x,z)\n local dx,dz=x-p.pos.x,z-p.pos.z\n local len=dx*dx+dz*dz\n local function circleClear(cx,cz,rad)\n  local px,pz=p.pos.x-cx,p.pos.z-cz\n  if px*px+pz*pz<rad*rad then return (px*dx+pz*dz)>=0 and (x-cx)^2+(z-cz)^2>px*px+pz*pz end\n  local t=len>0 and math.max(0,math.min(1,-(px*dx+pz*dz)/len)) or 0\n  return (px+t*dx)^2+(pz+t*dz)^2>=rad*rad\n end\n if not circleClear(0,0,14.5) then return false end\n for _,list in ipairs({s.earlyPuddles or {},r.puddles}) do\n  for _,v in ipairs(list) do if not circleClear(v.x,v.z,5.4) then return false end end\n end\n -- Don't point into telegraphed cones, even before their deadlines.\n for _,v in pairs(r.active) do\n  if Now()<v.expires then\n   local startBad=math.abs(wrap(pa-v.phi))<math.rad(13.25)\n   if not startBad then\n    for i=1,4 do\n     local t=i/4\n     local a=math.atan2(p.pos.x+dx*t,-(p.pos.z+dz*t))\n     if math.abs(wrap(a-v.phi))<math.rad(13.25) then return false end\n    end\n   elseif math.abs(wrap(angle-v.phi))<=math.abs(wrap(pa-v.phi)) then return false end\n  end\n end\n return true\nend\nlocal dest=nil\nfor _,rad in ipairs({radius,20,18,16,15.5}) do\n local x,z=math.sin(angle)*rad,-math.cos(angle)*rad\n if safe(x,z) then dest={x=x,y=0,z=z};break end\nend\nif not dest then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Heavensfall - Follow Cones Inward Arrow",
							uuid = "9dff9337-cfc4-388e-9282-928bec37e8c9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 696,
				name = "[LPDU] P3 Heavensfall - Follow Cones Inward Arrow",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "fb95fc3a-27b3-663d-a460-3fb6bbd58cb4",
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
							actionLua = "local guide=data.ucobHFGuide\nlocal rotation=guide and guide.rotation\nif not rotation or not rotation.direction or guide.conesDone or Now()>=rotation.expires then return end\n\n-- Preview the first pair beyond the live telegraphs, where it is visible.\nlocal latest=rotation.resolved\nfor _,cone in pairs(rotation.active) do\n local delta=((cone.phi-rotation.first)*rotation.direction)%math.pi\n local pair=math.floor(delta/(math.pi/8)+0.5)%8\n latest=math.max(latest,pair)\nend\nlocal nextPair=latest+1\nif nextPair>=8 then return end\nlocal angle=rotation.first+rotation.direction*nextPair*math.pi/8\nlocal heading=math.pi-angle\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal preview=TensorCore.getStaticDrawer(0x8870B8FF,3)\npreview:addCone(0,0,0,24.5,math.pi/8,heading,false,flags)\npreview:addCone(0,0,0,24.5,math.pi/8,heading+math.pi,false,flags)\nself.used=true",
							name = "Preview one cone pair ahead",
							uuid = "daf29fc6-862d-09d7-b8a4-d689750e7edf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 696,
				name = "[LPDU] Heavensfall - Preview next cone pair",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -5,
				uuid = "16216963-8c57-3b82-b3e8-5069c8a2cd2c",
				version = 2,
			},
		},
	},
	[134] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "841df22b-e3f7-41d3-ba53-68c3416fe310",
				version = 2,
			},
			inheritedObjectUUID = "8d217235-1bd9-8e17-94b4-50534c8acb37",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "cad35291-df1a-7346-8670-9c5eca33a453",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"7f44f7e3-efe8-2637-9660-cb1d3f27fa90",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "7f44f7e3-efe8-2637-9660-cb1d3f27fa90",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[135] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "ec2b0e4c-e604-201a-aa84-de010488db2c",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nif not s or not s.conesDone or s.done or Now()>=s.expires then self.used=true return end\nlocal boss=nil\nfor _,e in pairs(TensorCore.entityList('')) do\n if e.contentid==3210 and Argus.getEntityModel(e)==8168 and Argus.isEntityVisible(e) then boss=e;break end\nend\nif not boss then self.used=true return end\nlocal dest={x=boss.pos.x-math.sin(boss.pos.h)*3,y=boss.pos.y,z=boss.pos.z-math.cos(boss.pos.h)*3}\nif not s.fireballCall then TensorCore.addAlertText(4000, 'Stack behind Bahamut', 1, 2, true, 75);s.fireballCall=true end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Heavensfall - Middle Fireball Regroup",
							uuid = "7b41c570-91f4-79ee-b0ff-9793b2265418",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 703.5,
				name = "[LPDU] P3 Heavensfall - Bahamut Rear Fireball Regroup",
				timeRange = true,
				timelineIndex = 135,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "66aeeb63-420e-1549-9466-f40d54dee4f4",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.done=true end\nself.used=true",
							conditions = 
							{
								
								{
									"6aa027f1-a5cc-cd01-a19e-45d7838c8ca1",
									true,
								},
							},
							name = "Heavensfall - Fireball Cleanup",
							uuid = "413be48f-0f8d-b904-bc11-72a6cf4e74c6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9900,
							},
							uuid = "6aa027f1-a5cc-cd01-a19e-45d7838c8ca1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 703.5,
				name = "[LPDU] P3 Heavensfall - Fireball Cleanup",
				timeRange = true,
				timelineIndex = 135,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "e651d1a8-8363-b190-924f-59735d255ba2",
				version = 2,
			},
		},
	},
	[137] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "1eb40244-1963-903a-8eb8-acef5bb534f5",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath137\nif not s then s={nextSearch=0} data.ucobFlareBreath137=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "78b87032-de09-a7ac-bae8-20a2eda5f560",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 717.5,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 137,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "8dcb4f56-3678-0616-9b27-5a1938b4549c",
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
							actionLua = "local s=data.ucobFlareBreath137\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"7554c211-77c1-e616-9436-a010d71659c1",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "8301f8ce-9345-869f-be23-02ba4c3478c0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "7554c211-77c1-e616-9436-a010d71659c1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 717.5,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 137,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "a2a32433-bb55-3a14-8aa1-389d3a12e4e1",
				version = 2,
			},
		},
	},
	[138] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "dc56acc6-bb0d-2ae6-bf01-7ad4a86ec935",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath138\nif not s then s={nextSearch=0} data.ucobFlareBreath138=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "345e37ec-9aeb-327e-8986-aefc1e9596a6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 719.5,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 138,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "2330e930-2485-10db-ac8a-1e2f24ee1818",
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
							actionLua = "local s=data.ucobFlareBreath138\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"fe695afd-522b-a3d9-9f49-cf7c5ebfe3a6",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "758d2231-7886-d483-ac03-226ac7912ac5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "fe695afd-522b-a3d9-9f49-cf7c5ebfe3a6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 719.5,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 138,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "1a71468b-d292-e227-ac57-57a0c7fbaec2",
				version = 2,
			},
		},
	},
	[139] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "e97939fc-cd5b-2f0c-9b40-fb8ec79bb900",
				version = 2,
			},
			inheritedObjectUUID = "4e6f366f-931f-3657-8f4b-2b2997afcd4b",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "f4154289-5286-fbfa-a2a2-4f1ec1ffbf1a",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath139\nif not s then s={nextSearch=0} data.ucobFlareBreath139=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "b95ed710-6575-7a9d-af72-7dbbc366d324",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 721.5,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "fb261195-31ec-e80c-80ee-da8cb11d483c",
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
							actionLua = "local s=data.ucobFlareBreath139\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"48ca91fa-451d-7307-93f1-1d7898ce6d9c",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "2916b34c-8363-402b-bde1-f816abdaf1b5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "48ca91fa-451d-7307-93f1-1d7898ce6d9c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 721.5,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "0c059fd6-b970-b292-bdcd-b93e08458323",
				version = 2,
			},
		},
	},
	[142] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "b80f70d3-3c4d-68ec-828a-09bc136667da",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nif data.ucobTenstrikeSpreadHit and now-data.ucobTenstrikeSpreadHit<20000 then self.used=true return end\nlocal s=data.ucobMultiHatch142\nlocal p=TensorCore.mGetPlayer()\nif s and now-s.started<25000 and s.ready and s.assignments and p and s.assignments[p.id] then self.used=true return end\nlocal slot=R.mySlot()\nif not slot or slot==\"T1\" or slot==\"T2\" or slot==\"H1\" or slot==\"H2\" then self.used=true return end\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal angle=math.rad(22.5+order[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(angle)*12,y=0,z=-math.cos(angle)*12}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Tenstrike initial Quickmarch position arrows",
							uuid = "37069428-cc4f-91b2-b4fb-5ab51c72af4a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike DPS initial spread arrow",
				timeRange = true,
				timelineIndex = 142,
				timerStartOffset = -5,
				uuid = "9bf39d4e-102f-4eac-ad60-9a1b5e2a0cbb",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch142\nif not s or now-s.started>25000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=true}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) return a.z<b.z or (a.z==b.z and a.x<b.x) end)\n data.ucobMultiHatch142=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"dc539cc6-9a58-16a8-adba-02811f283987",
									true,
								},
							},
							name = "Tenstrike Hatch target and link capture",
							uuid = "a4641027-aaee-dfc9-b658-48b04237e3aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "dc539cc6-9a58-16a8-adba-02811f283987",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Hatch target and link capture",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "7137648e-e743-e3d0-81ee-f79b707478c6",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch142\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\nlocal U=data.ucobHatch142Util\nif not U then\n U={}\n data.ucobHatch142Util=U\n U.posOf=function(s,id)\n  local e=TensorCore.mGetEntity(id)\n  return (e and e.pos) or s.positions[id] or {x=0,z=0}\n end\n U.dist=function(a,l) return math.sqrt((a.x-l.x)^2+(a.z-l.z)^2) end\n -- Least total walking distance over every player/link assignment (<=60 combinations),\n -- so one player's near link never sends another across the arena. Uses where people stand now.\n U.match=function(s,ids,links)\n  local best,bestCost={},math.huge\n  local cur,used={},{}\n  local function rec(i,cost)\n   if cost>=bestCost then return end\n   if i>#links then bestCost=cost for k=1,#links do best[k]=cur[k] end return end\n   for _,id in ipairs(ids) do\n    if not used[id] then\n     used[id]=true cur[i]=id\n     rec(i+1,cost+U.dist(U.posOf(s,id),links[i]))\n     used[id]=nil cur[i]=nil\n    end\n   end\n  end\n  rec(1,0)\n  return best\n end\n U.repair=function(s,field,ids,force)\n  if #ids<3 then return end\n  local links={}\n  for i,pr in ipairs(s.pairsByLink) do links[i]=pr.link end\n  local best=U.match(s,ids,links)\n  local curCost,newCost=0,0\n  for i,pr in ipairs(s.pairsByLink) do\n   local cur=pr[field]\n   if not best[i] or (not cur and not force) then return end\n   if cur then curCost=curCost+U.dist(U.posOf(s,cur),links[i]) end\n   newCost=newCost+U.dist(U.posOf(s,best[i]),links[i])\n  end\n  if not force and newCost+2>=curCost then return end\n  for _,pr in ipairs(s.pairsByLink) do if pr[field] and s.assignments[pr[field]]==pr then s.assignments[pr[field]]=nil end end\n  for i,pr in ipairs(s.pairsByLink) do pr[field]=best[i] s.assignments[best[i]]=pr end\n end\nend\nlocal function match(ids,links) return U.match(s,ids,links) end\nif s.assignments and s.pairsByLink and Now()-(s.repairAt or 0)>=250 then\n -- Re-pair from where people stand now (they are still walking into their links when the marks go out: 7-18y in the\n -- logs): the marked players until the first Hatch is soaked, the backups (unmarked players) until the first backup soaks.\n -- The ~741.6s markers go to the same three players again, so there is no separate second set to read.\n s.repairAt=Now()\n if not s.personalEntry then\n  local started,done2=false,false\n  for _,pr in ipairs(s.pairsByLink) do\n   if pr.phase>0 then started=true end\n   if pr.phase>=2 then done2=true end\n  end\n  if not started then\n   local marked={}\n   for id in pairs(s.targets) do marked[#marked+1]=id end\n   table.sort(marked)\n   U.repair(s,'target',marked,false)\n  end\n  if not done2 and s.unmarkedIDs then U.repair(s,'backup',s.unmarkedIDs,false) end\n end\nend\nif not s.assignments then\n if Now()-s.lastMarker<450 then self.used=true return end\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #s.links<3 then\n  -- Link orbs can spawn after the first marker: rescan (throttled) instead of giving up for the whole pull.\n  local scanNow=Now()\n  if s.linkScan and scanNow-s.linkScan<250 then self.used=true return end\n  s.linkScan=scanNow\n  local found={}\n  for _,e in pairs(EntityList(\"\")) do\n   if e.contentid==2001151 then found[#found+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n  end\n  table.sort(found,function(a,b) return a.z<b.z or (a.z==b.z and a.x<b.x) end)\n  s.links=found\n end\n if #marked~=3 or #unmarked~=5 or #s.links~=3 then self.used=true return end\n -- Each target chooses its nearest unclaimed link in Quickmarch priority.\n -- IDs are already ordered L1,L2,L3,L4,R1,R2,R3,R4.\n\n local links={}\n for i=1,3 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.pairsByLink={}\n local backups=match(unmarked,links)\n s.unmarkedIDs=unmarked\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  pair.backup=backups[i]\n  s.pairsByLink[i]=pair\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.pos or not s.ready then return end\nlocal now=Now()\nlocal wave=data.ucobTenShakerAlert\nif wave and now<wave.expires and #wave.waves>0 then return end\nlocal allDone=true\nfor _,candidate in ipairs(s.pairsByLink) do\n if candidate.phase<2 then allDone=false;break end\nend\nif allDone then return end\nlocal pair=s.assignments[p.id]\nif not pair then return end\nlocal actual=s.actualSoaks and s.actualSoaks[p.id]\nlocal field=s.targets[p.id] and \"target\" or \"backup\"\nlocal requiredPhase=field==\"target\" and 0 or 1\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal green=TensorCore.getStaticDrawer(0x8800FF40,2)\nlocal other=TensorCore.getStaticDrawer(0x5070B8FF,1)\nlocal dest\nif actual and (field==\"target\" or actual.phase==2) then\n -- The move-out destination is radial to the confirmed soak, even after a swap.\n local link=actual.link\n local radius=math.sqrt(link.x^2+link.z^2)\n if radius<1 then return end\n dest={x=link.x/radius*20.5,y=link.y,z=link.z/radius*20.5}\nelseif pair.phase<2 and pair.phase<=requiredPhase then\n local nearest,nearestDistance,entered\n for _,candidate in ipairs(s.pairsByLink) do\n  local link=candidate.link\n  local distance=(p.pos.x-link.x)^2+(p.pos.z-link.z)^2\n  if distance<=2.5^2 then entered=candidate end\n  if candidate.phase==requiredPhase then\n   local holderID=candidate[field]\n   local holder=holderID and TensorCore.mGetEntity(holderID)\n   local occupied=holder and holder.id~=p.id and holder.alive and holder.pos\n    and (holder.pos.x-link.x)^2+(holder.pos.z-link.z)^2<=2.5^2\n   if not occupied and (not nearestDistance or distance<nearestDistance) then\n    nearest,nearestDistance=candidate,distance\n   end\n  end\n end\n if entered and entered.phase==requiredPhase then\n  s.personalEntry={pair=entered,at=now,playerID=p.id}\n  if entered~=pair and entered==nearest then\n   local previous=entered[field]\n   entered[field],pair[field]=p.id,previous\n   s.assignments[p.id]=entered\n   if previous then s.assignments[previous]=pair end\n   pair=entered\n   s.personalHatchCall=nil\n  end\n end\n local chosen=pair.phase==requiredPhase and nearest or pair\n for _,candidate in ipairs(s.pairsByLink) do\n  local link=candidate.link\n  local drawer=candidate==chosen and green or other\n  drawer:addCircle(link.x,link.y,link.z,2.5,false,flags)\n end\n if not chosen then return end\n dest=chosen.link\n if pair.phase<requiredPhase then\n  local radius=math.sqrt(dest.x^2+dest.z^2)\n  if radius<1 then return end\n  local distance=math.min(20.5,radius+8.5)\n  dest={x=dest.x/radius*distance,y=dest.y,z=dest.z/radius*distance}\n end\nelse\n return\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Tenstrike Hatch deterministic personal arrows",
							uuid = "8e7fa717-e534-7225-8187-9cdfdbf751b3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Hatch deterministic personal arrows",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "cf69c05b-ae05-4a84-ab1d-e0a5fdd4d1f1",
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
							actionLua = "local state = data.ucobMultiHatch142\nlocal event = eventArgs\nif event.kind ~= \"Gain\" or not state or not state.pairsByLink or not event.ownerID or event.ownerID == 0\n or event.ownerContentID ~= 2210 or state.hit[event.ownerID] then\n self.used = true\n return\nend\n\n-- Use the link where the orb was actually soaked, even if a substitute took it.\nlocal soaker = TensorCore.mGetEntity(event.entityID)\nif not soaker or not soaker.pos then return end\nlocal resolved\nfor _, pair in ipairs(state.pairsByLink) do\n local dx = soaker.pos.x - pair.link.x\n local dz = soaker.pos.z - pair.link.z\n if dx*dx + dz*dz <= 2.5*2.5 then\n  if resolved then self.used = true; return end\n  resolved = pair\n end\nend\nlocal entry=state.personalEntry\nif not resolved and entry and entry.playerID==event.entityID and Now()-entry.at<=750 then\n resolved=entry.pair\nend\nif resolved then\n state.hit[event.ownerID] = true\n resolved.phase = math.min(2, resolved.phase + 1)\n state.actualSoaks=state.actualSoaks or {}\n state.actualSoaks[event.entityID]={link=resolved.link,phase=resolved.phase}\nend\nself.used = true",
							conditions = 
							{
								
								{
									"d87efcdc-f5d5-2546-b499-6d60818a112c",
									true,
								},
							},
							name = "Tenstrike Hatch individual soak resolution",
							uuid = "110ce25e-d6fa-9aa6-b8e5-b0d985e7be7c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "d87efcdc-f5d5-2546-b499-6d60818a112c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "0512ca7e-a556-d60d-bcac-4ada2982a249",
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
							alertPriority = 2,
							alertTTS = true,
							alertText = "Hatch on you - into your link",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
								
								{
									"b87ad6c1-30c2-9646-92bd-ef6846fcabe4",
									true,
								},
							},
							uuid = "f2da3249-6a96-6c6c-806b-9e5b7733f89c",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertTTS = true,
							alertText = "First soaked—move out",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
								
								{
									"b057cbd3-b950-4090-953d-59a7d309eddb",
									true,
								},
							},
							uuid = "fbee907d-8a7d-91c8-ad0c-2c2e000a6e6d",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3000,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Your turn - soak your link",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
								
								{
									"4a72e8e4-2000-723e-861a-754274f514da",
									true,
								},
							},
							uuid = "5c855b60-be9a-aa1b-b225-3b6f95370389",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch142\nlocal p=TensorCore.mGetPlayer()\nlocal a=p and s and s.assignments and s.assignments[p.id]\nif a then s.personalHatchCall=(a.target==p.id and 'first' or 'backup')..a.phase end\nself.used=true",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
							},
							name = "Remember announced Hatch stage",
							uuid = "1c5816f1-3415-8f72-b2b8-445169002fee",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch142\nif not s or not s.ready or Now()-s.started>25000 or not R or not R.current() or not R.isReady() then return false end\nlocal wave=data.ucobTenShakerAlert\nif wave and Now()<wave.expires and #wave.waves>0 then return false end\nlocal p=TensorCore.mGetPlayer()\nlocal a=p and s.assignments and s.assignments[p.id]\nif not a or a.phase>=2 then return false end\nlocal key=(a.target==p.id and 'first' or 'backup')..a.phase\nreturn s.personalHatchCall~=key",
							dequeueIfLuaFalse = true,
							name = "Personal Hatch stage changed",
							uuid = "55300f01-46ce-6973-a737-60805c660a41",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==true and a.phase==0",
							name = "first Hatch stage",
							uuid = "b87ad6c1-30c2-9646-92bd-ef6846fcabe4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==false and a.phase==0",
							name = "wait Hatch stage",
							uuid = "7414c1c8-0b39-0913-b456-ae2b341a7b7a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==true and a.phase==1",
							name = "out Hatch stage",
							uuid = "b057cbd3-b950-4090-953d-59a7d309eddb",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==false and a.phase==1",
							name = "second Hatch stage",
							uuid = "4a72e8e4-2000-723e-861a-754274f514da",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "[LPDU] P3 Tenstrike Hatch - Personal Neurolink Entry",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "d1578e43-ad84-bdaa-bf5b-44d7c2dadfe2",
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
							actionLua = "data.ucobTenstrikeSpreadHit=Now()\nself.used=true",
							conditions = 
							{
								
								{
									"e551eacc-e431-bd06-8135-25eaa772a08f",
									true,
								},
								
								{
									"f1e8812b-e599-a885-83b5-dcf2cc5afff6",
									true,
								},
							},
							name = "End personal spread arrow",
							uuid = "e37c742c-2dbc-43e6-aa78-6c2d5b92a888",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Meteor Stream hit",
							spellIDList = 
							{
								9920,
							},
							uuid = "e551eacc-e431-bd06-8135-25eaa772a08f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and eventArgs.targetID==p.id",
							dequeueIfLuaFalse = true,
							name = "Own spread hit",
							uuid = "f1e8812b-e599-a885-83b5-dcf2cc5afff6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike own Meteor Stream spread resolved",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "0c4950d4-a962-9152-a88f-7a2bb8da6a16",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nif data.ucobTenstrikeSpreadHit and now-data.ucobTenstrikeSpreadHit<20000 then self.used=true return end\nlocal s=data.ucobMultiHatch142\nlocal p=TensorCore.mGetPlayer()\nif s and now-s.started<25000 and s.ready and s.assignments and p and s.assignments[p.id] then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"T1\" and slot~=\"T2\" and slot~=\"H1\" and slot~=\"H2\" then self.used=true return end\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal angle=math.rad(22.5+order[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(angle)*12,y=0,z=-math.cos(angle)*12}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Tank healer spread until one second before hit window",
							uuid = "2b79418f-d268-85f6-af74-8783884a201a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike tank healer initial spread arrow",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 4,
				timerStartOffset = -5,
				uuid = "12f518dd-5315-615d-9201-8a6efea94f80",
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
							alertTTS = true,
							alertText = "No Hatch - stay spread",
							conditions = 
							{
								
								{
									"d3e5554e-24c5-929d-80f9-67a6b8cb9ddd",
									true,
								},
							},
							uuid = "0f9e717e-0094-2b9e-935e-cbad11e5e651",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch142\nif s then s.nonHatchSpreadCalled=true end\nself.used=true",
							conditions = 
							{
								
								{
									"d3e5554e-24c5-929d-80f9-67a6b8cb9ddd",
									true,
								},
							},
							name = "Remember non Hatch spread call",
							uuid = "a36ec449-8fce-0ee7-b492-f43c1a4157ac",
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
							conditionLua = "local s=data.ucobMultiHatch142\nif not s or not s.ready or Now()-s.started>15000 or s.nonHatchSpreadCalled then return false end\nlocal count=0\nfor _ in pairs(s.targets)do count=count+1 end\nif count~=3 or Now()-s.lastMarker<450 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and not s.targets[p.id]",
							dequeueIfLuaFalse = true,
							name = "Three Hatch targets confirmed; own unmarked",
							uuid = "d3e5554e-24c5-929d-80f9-67a6b8cb9ddd",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike non Hatch personal spread call",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 8,
				uuid = "4f345304-4066-b830-91fe-d19d2be4be5d",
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
							alertDuration = 3500,
							alertTTS = true,
							alertText = "Spread - wait for Hatch markers",
							conditions = 
							{
								
								{
									"6cd1f8c3-8afe-2de3-999c-1683c44c7725",
									true,
								},
							},
							uuid = "bc5e8583-7888-c8d0-9df1-1e0e4cd437ec",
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
							conditionLua = "local s=data.ucobMultiHatch142\nreturn not s or Now()-s.started>25000 or next(s.targets)==nil",
							dequeueIfLuaFalse = true,
							name = "Hatch markers not established",
							uuid = "6cd1f8c3-8afe-2de3-999c-1683c44c7725",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 740.5,
				name = "Tenstrike spread while awaiting Hatch markers",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = -1,
				timerStartOffset = -5,
				uuid = "1d524c19-0121-6ccc-92b8-53416964fb4d",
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
							actionLua = "local s=data.ucobMSParty\nif not s or Now()>s.expires then data.ucobMSParty={expires=Now()+14000,casts=0} end\nself.used=true",
							conditions = 
							{
								
								{
									"abaf5d09-ad49-db27-abb8-fb3cfcb623ab",
									true,
								},
							},
							name = "Start Meteor Stream party spread",
							uuid = "ea13b9b0-7ee9-0023-a724-dbe4ff5ae0b9",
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
							conditionLua = "return eventArgs.entityContentID == 2628",
							dequeueIfLuaFalse = true,
							name = "Nael Geminus added",
							uuid = "abaf5d09-ad49-db27-abb8-fb3cfcb623ab",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 5,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Meteor Stream - Start party spread",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 4,
				timerStartOffset = -4,
				uuid = "f8d3cb17-c363-cba4-a696-be4f0eed8b4e",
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
							actionLua = "-- Two waves of 4 (DPS ~741.5, T/H ~745.5); log 03-12: 8 casts 741.4-748.4.\nlocal s=data.ucobMSParty\nif s then s.casts=s.casts+1 if s.casts>=8 then data.ucobMSParty=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"94b8b3c0-1177-62e2-976b-d3b7e243d02f",
									true,
								},
							},
							name = "Count Meteor Stream casts",
							uuid = "9b88c5f3-5f67-3a4b-be8e-de35a32d0c7e",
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
							conditionLua = "return eventArgs.spellID == 9920",
							dequeueIfLuaFalse = true,
							name = "Meteor Stream cast",
							uuid = "94b8b3c0-1177-62e2-976b-d3b7e243d02f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Meteor Stream - Count casts",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 16,
				timerStartOffset = -4,
				uuid = "ff5fb0a5-d613-16d7-be62-d848b880e168",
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
							actionLua = "local s=data.ucobMSParty\nif not s then self.used=true return end\nif Now()>s.expires then data.ucobMSParty=nil self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.6,.4,1,.3),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw r4 around every player",
							uuid = "51a9a773-db14-0618-886a-e06b52f53c03",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Meteor Stream - Draw party spread",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 16,
				timerStartOffset = -4,
				uuid = "57071e5b-b8d3-dcee-8eae-af7ba51e8fd6",
				version = 2,
			},
		},
	},
	[146] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "2f7ae31a-ef7d-4190-ad06-0fee66f65a69",
				version = 2,
			},
			inheritedObjectUUID = "9577098a-fcae-23dd-b90e-f051028212a3",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "dddd2b88-3177-1cf7-850d-de3c6150f4d2",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"fe855d60-292c-5bd9-be06-eddf6bbfedbd",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "fe855d60-292c-5bd9-be06-eddf6bbfedbd",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "9dc89f4b-33fa-67fe-b5f7-c74048c856f5",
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
							actionLua = "local wave=data.ucobTenShakerAlert\nif wave and Now()<wave.expires and #wave.waves>0 then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal s=data.ucobMultiHatch142\nif not s or not s.assignments then self.used=true return end\nlocal done=0\nfor id,pair in pairs(s.assignments) do\n if id==pair.target and pair.phase>=2 then done=done+1 end\nend\nif done~=3 then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Tenstrike - Regroup after Hatches",
							uuid = "7007d13e-da4d-9e9d-9a02-932558162c7a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "[LPDU] Tenstrike - Regroup after Hatches",
				timeRange = true,
				timelineIndex = 146,
				timerStartOffset = -8,
				uuid = "c8ce377e-4818-0ed3-b3c0-971eca2afb0c",
				version = 2,
			},
		},
	},
	[147] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "afacb488-521b-8cb0-9ca3-f9d8a98263ea",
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
							actionLua = "local s=data.ucobTenShakerAlert\nif not s or Now()>=s.expires then s={waves={},current=1,expires=Now()+18000,hits={},hitCount=0,lastMarker=0} data.ucobTenShakerAlert=s end\nif Now()-s.lastMarker>1000 then s.waves[#s.waves+1]={targets={},count=0} end\ns.lastMarker=Now()\nlocal w=s.waves[#s.waves]\nif not w.targets[eventArgs.entityID] then w.targets[eventArgs.entityID]=true w.count=w.count+1 end\nself.used=true",
							conditions = 
							{
								
								{
									"315318c8-aa11-ea4d-997f-251e88acd140",
									true,
								},
							},
							name = "Tenstrike Earthshaker - Wave Targets",
							uuid = "ffe0ae20-2d25-4cb3-935b-7bb2b5e2469b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 40,
							uuid = "315318c8-aa11-ea4d-997f-251e88acd140",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 754.4,
				name = "[LPDU] Tenstrike Earthshaker - Wave Targets",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 6,
				timerStartOffset = -8,
				uuid = "8e9f3feb-9733-b7d8-a998-e9df97c8807a",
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
							actionLua = "local s=data.ucobTenShakerAlert\nif s and not s.finished and not s.hits[eventArgs.entityID] then\n s.hits[eventArgs.entityID]=true;s.hitCount=s.hitCount+1\n if s.hitCount>=4 then\n  s.current=s.current+1;s.hits={};s.hitCount=0\n  if s.current>2 then s.finished=true;s.regroupUntil=Now()+6000 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"38848b96-48a8-a608-a574-ed271847914d",
									true,
								},
							},
							name = "Tenstrike Earthshaker - Wave Resolution",
							uuid = "821fc406-ac24-299c-894d-0faaa30f52ab",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 3500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Middle—stack",
							conditions = 
							{
								
								{
									"38848b96-48a8-a608-a574-ed271847914d",
									true,
								},
								
								{
									"fc531b2b-4239-81a4-a9c0-e697b9279ee8",
									true,
								},
							},
							uuid = "903e8e2c-f1b4-cbbc-bfcc-6da888ff8168",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobTenShakerAlert\nif s then s.regroupAnnounced=true end\nself.used=true",
							conditions = 
							{
								
								{
									"38848b96-48a8-a608-a574-ed271847914d",
									true,
								},
								
								{
									"fc531b2b-4239-81a4-a9c0-e697b9279ee8",
									true,
								},
							},
							name = "Remember final regroup call",
							uuid = "240b5ab9-f04e-210d-bad8-ecdecab04cf5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9946,
							},
							uuid = "38848b96-48a8-a608-a574-ed271847914d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobTenShakerAlert\nreturn s~=nil and s.finished==true and not s.regroupAnnounced",
							name = "Both shaker waves resolved once",
							uuid = "fc531b2b-4239-81a4-a9c0-e697b9279ee8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 754.4,
				name = "[LPDU] Tenstrike Earthshaker - Wave Resolution",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -2,
				uuid = "155e1e2e-eaa8-9a7f-95c3-b45b1ea868b1",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Spread away from 4",
							conditions = 
							{
								
								{
									"7d49c4c8-1506-424f-b289-301234e8ced8",
									true,
								},
							},
							uuid = "44022bc3-195e-925e-84c2-51ec02fb99eb",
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
							conditionLua = "local s=data.ucobTenShakerAlert\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or Now()>=s.expires or not p or not R or not R.current() then return false end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 or w.alerted then return false end\nlocal targeted=w.targets[p.id]==true\nif targeted~=true then return false end\nw.alerted=true\nreturn true",
							name = "Personal wave once",
							uuid = "7d49c4c8-1506-424f-b289-301234e8ced8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 754.4,
				name = "[LPDU] Tenstrike Earthshaker - Targeted Player Alert",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -8,
				uuid = "6ccbd5cf-bdb4-ae59-8705-6e6142de9bfb",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "No Earthshaker—wait at 4",
							conditions = 
							{
								
								{
									"9e4bd0ec-da62-4d02-89be-cd6047ea330d",
									true,
								},
							},
							uuid = "2e1337e6-58de-776f-8ac1-9e3981768308",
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
							conditionLua = "local s=data.ucobTenShakerAlert\nlocal R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not s or Now()>=s.expires or not p or not R or not R.current() then return false end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 or w.alerted then return false end\nlocal targeted=w.targets[p.id]==true\nif targeted~=false then return false end\nw.alerted=true\nreturn true",
							name = "Personal wave once",
							uuid = "9e4bd0ec-da62-4d02-89be-cd6047ea330d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 754.4,
				name = "[LPDU] Tenstrike Earthshaker - North Waiting Alert",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -8,
				uuid = "b04c30c7-52fe-08a5-82c8-15a850e5d8af",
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
							actionLua = "local s=data.ucobTenShakerAlert\nif not s or Now()>=s.expires then self.used=true return end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or w.targets[p.id] then self.used=true return end\nlocal x,y,z,active=Argus.getWaymarkInfo(8)\nif not active then x,y,z=0,0,-8 end\nlocal dest={x=x,y=y,z=z}\nlocal dx,dz=x-p.pos.x,z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>.8 then\n local tip=math.min(1.5,distance*.35)\n d:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(.1,distance-tip),.55,tip,1.1,false,flags)\nend\nd:addCircle(x,y,z,.8,false,flags)\nself.used=true",
							name = "Personal wait at actual waymark 4",
							uuid = "ef3d83ed-da92-05f5-9ea7-3b065919f2c4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "Tenstrike unmarked wait at waymark 4 arrow",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -8,
				uuid = "abe04ff3-4024-1773-b50f-2963b358d306",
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
							actionLua = "local s=data.ucobTenShakerAlert\nif not s or not s.finished or not s.regroupUntil or Now()>=s.regroupUntil then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>.8 then local tip=math.min(1.5,distance*.35);d:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(.1,distance-tip),.55,tip,1.1,false,flags)end\nd:addCircle(0,0,0,.8,false,flags)\nself.used=true",
							name = "Final hit center regroup arrow",
							uuid = "5de24cab-eee0-1a4a-831b-28d41b2e7330",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "Tenstrike final Earthshaker regroup middle",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 17,
				timerStartOffset = -2,
				uuid = "93f48b0b-3fcd-c0a4-a333-b5e3a78e62b8",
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
							actionLua = "local player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos then return end\nlocal state=data.ucobTenShakerAlert\nlocal wave=state and state.waves[state.current]\nif not wave or state.finished or Now()>=state.expires or not next(wave.targets) then return end\nlocal now=Now()\nlocal source=state.coneSource and TensorCore.mGetEntity(state.coneSource)\nif not source and now>=(state.nextConeSourceCheck or 0) then\n state.nextConeSourceCheck=now+150\n for _,entity in pairs(TensorCore.entityList('contentid=3210') or {}) do\n  if entity.pos and Argus.getEntityModel(entity)==8168 then\n   source=entity\n   state.coneSource=entity.id\n   break\n  end\n end\nend\nif not source or not source.pos then return end\nlocal origin=source.pos\nlocal targets=wave.targets\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal danger=TensorCore.getStaticDrawer(0x660000FF,2)\nfor id in pairs(targets) do\n if id~=player.id then\n  local target=TensorCore.mGetEntity(id)\n  if target and target.alive and target.pos and TensorCore.getDistance2d(origin,target.pos)>=0.1 then\n   danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,target.pos),false,flags)\n  end\n end\nend\nif not targets[player.id] then self.used=true return end\nlocal roster=AnyoneCore and AnyoneCore.Roster\nif not roster or not roster.current() or not roster.isReady() then\n danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\n self.used=true\n return\nend\nlocal dx,dz=player.pos.x-origin.x,player.pos.z-origin.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance<0.1 then return end\nlocal fx,fz=dx/distance,dz/distance\nlocal clips=false\nfor _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local member=roster.entOf(slot)\n if member and member.id~=player.id and member.alive and member.pos then\n  local x,z=member.pos.x-origin.x,member.pos.z-origin.z\n  local lengthSquared=x*x+z*z\n  local forward=x*fx+z*fz\n  if lengthSquared<=60^2 and forward>=0 and forward*forward>=lengthSquared*0.5 then\n   clips=true\n   break\n  end\n end\nend\nlocal color=clips and 0x660000FF or 0x6600FF00\nlocal drawer=TensorCore.getStaticDrawer(color,2)\ndrawer:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\nself.used=true",
							name = "Color own cone by party overlap",
							uuid = "f3dc9dbc-5a04-3559-8516-e83b4375c180",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "[LPDU] Tenstrike - Personal Earthshaker cone",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -7,
				uuid = "11f13fc7-5f0d-4c96-bd41-73789918c9cb",
				version = 2,
			},
		},
	},
	[148] = 
	{
		
		{
			data = 
			{
				name = "Draw Earth Shakers",
				uuid = "99df006f-a758-8415-a896-894a1fb0e2f1",
				version = 2,
			},
			inheritedObjectUUID = "638abeca-3557-dfd9-aaa7-c840755828c1",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "24b42788-5892-0c3c-8493-757a26712aa3",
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
							actionLua = "local s=data.ucobEShake\nif not s then s={};data.ucobEShake=s end\ns[#s+1]={target=eventArgs.entityID,expires=Now()+5300}\nself.used=true",
							conditions = 
							{
								
								{
									"b0359d72-d013-b747-b22f-7c108d5e0274",
									true,
								},
							},
							name = "Store Earth Shaker target",
							uuid = "aa2cb0a7-9a25-d3ee-a0ea-cb6d7ad0cfb2",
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
							conditionLua = "return eventArgs.markerID == 40",
							dequeueIfLuaFalse = true,
							name = "Earthshaker marker",
							uuid = "b0359d72-d013-b747-b22f-7c108d5e0274",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 759.4,
				name = "P3 Earth Shaker 759 - Capture marked players",
				timeRange = true,
				timelineIndex = 148,
				timerEndOffset = 12,
				timerStartOffset = -12,
				uuid = "b391b8fb-bec1-68af-b8e3-4e18172468cf",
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
							actionLua = "local s=data.ucobEShake\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal boss\nfor _,e in pairs(TensorCore.entityList('contentid=3210') or {}) do\n if Argus.getEntityModel(e)==8168 then boss=e break end\nend\nif not boss or not boss.pos then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal red=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.15,.1,.3),2)\nlocal green=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.35),2)\nlocal white=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,1,1,.9),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else\n  local t=TensorCore.mGetEntity(c.target)\n  if t and t.pos then\n   local h=TensorCore.getHeadingToTarget(boss.pos,t.pos)\n   if p and c.target==p.id then\n    green:addCone(boss.pos.x,boss.pos.y,boss.pos.z,60,math.rad(90),h,false,f)\n    white:addLine(boss.pos.x,boss.pos.y,boss.pos.z,boss.pos.x+math.sin(h)*60,boss.pos.y,boss.pos.z+math.cos(h)*60,3)\n   else\n    red:addCone(boss.pos.x,boss.pos.y,boss.pos.z,60,math.rad(90),h,false,f)\n   end\n  end\n end\nend\nself.used=true",
							name = "Draw Earth Shaker cones",
							uuid = "e8c0f21e-6bfa-8654-824d-fbbb8fb776f7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 759.4,
				name = "P3 Earth Shaker 759 - Draw cones",
				timeRange = true,
				timelineIndex = 148,
				timerEndOffset = 12,
				timerStartOffset = -12,
				uuid = "49e66404-4a7c-13e7-b15a-1bbd89cc14c7",
				version = 2,
			},
		},
	},
	[150] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c55d2302-e728-e31d-b50d-0b35164f6907",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"ab6da28b-a011-b2f9-8005-aa5b2340bfd6",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "be772d59-aaf0-191a-87cd-e3d3da422129",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "ab6da28b-a011-b2f9-8005-aa5b2340bfd6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				mechanicTime = 778.4,
				name = "[LPDU] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 150,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "661c7977-eeed-6015-941f-7d0db68cdc19",
				version = 2,
			},
		},
	},
	[151] = 
	{
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "7812deeb-0b4d-3277-af83-2014fca38ece",
				version = 2,
			},
			inheritedObjectUUID = "84dff798-890a-f3d0-adb3-1d4c30195899",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5603a9b2-2813-be13-9cc7-8e1944798f47",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath151\nif not s then s={nextSearch=0} data.ucobFlareBreath151=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "9715d4b2-622b-7cf8-b155-b53d161846c7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 781.4,
				name = "[LPDU] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "d6153977-021c-a800-b1ba-9a1d947eda59",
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
							actionLua = "local s=data.ucobFlareBreath151\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"fdfc768a-ecfb-e6fc-bcc2-42101b516b9a",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "939017fe-52e8-74cf-a27f-c51a56a77773",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "fdfc768a-ecfb-e6fc-bcc2-42101b516b9a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 781.4,
				name = "[LPDU] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "9e7b4cde-dde5-44e3-b986-358354751ed2",
				version = 2,
			},
		},
	},
	[152] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "e1d990fc-676d-fd4d-82c3-50e3bbf3b624",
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
							actionLua = "data.ucobOctetGuide={marked={},count=0,towers={},expires=Now()+45000}\nself.used=true",
							conditions = 
							{
								
								{
									"e4ceb9e5-8c28-914d-aaae-8b284005c4fd",
									true,
								},
							},
							name = "Grand Octet - Reset",
							uuid = "76402f54-5c7a-24e5-b24b-5f428566d78f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9959,
							},
							uuid = "e4ceb9e5-8c28-914d-aaae-8b284005c4fd",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 789.4,
				name = "[LPDU] P3 Grand Octet - Reset",
				timeRange = true,
				timelineIndex = 152,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "19d4074c-62b9-7b47-b49c-da47fab44aac",
				version = 2,
			},
		},
	},
	[154] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "cce5c163-e4a8-4d08-8191-14884eb39058",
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
							actionLua = "local s=data.ucobOctetGuide\nif not s or Now()>=s.expires then self.used=true return end\nlocal id=eventArgs.markerID\nif id==20 then\n s.dragonTargets=s.dragonTargets or {}\n if not s.marked[eventArgs.entityID] then\n  s.dragonTargets[#s.dragonTargets+1]=eventArgs.entityID\n end\nelseif id==119 then s.naelTarget=eventArgs.entityID\nelseif id==41 then s.bahamutTarget=eventArgs.entityID end\nif id==39 then\n s.nonTower=s.nonTower or {};s.nonTower[eventArgs.entityID]=true\n self.used=true return\nend\nif not s.marked[eventArgs.entityID] then s.marked[eventArgs.entityID]=true;s.count=s.count+1 end\nif id==119 then\n s.naelMarkedAt=Now()\n local baha,nael=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.pos.x*e.pos.x+e.pos.z*e.pos.z>400 then\n   if e.contentid==3210 and Argus.getEntityModel(e)==8168 then baha=e.pos elseif e.contentid==2612 and Argus.getEntityModel(e)==8161 then nael=e.pos elseif e.contentid==1482 and Argus.getEntityModel(e)==8159 then s.twin={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  end\n end\n if baha and nael then\n  local r=math.sqrt(baha.x^2+baha.z^2)\n  if r>20 then\n   local a=math.atan2(baha.x,-baha.z)\n   local oct=math.floor(a/(math.pi/4)+0.5)%8\n   s.cw=oct%2==1\n   local opposite=a+math.pi\n   local nr=math.sqrt(nael.x^2+nael.z^2)\n   if nr>20 and (-baha.x*nael.x-baha.z*nael.z)/(r*nr)>0.9 then opposite=opposite+(s.cw and 1 or -1)*math.pi/4 end\n   s.start={x=math.sin(opposite)*20,y=0,z=-math.cos(opposite)*20}\n   s.startReached=nil;s.routeAngle=nil\n  end\n end\nelseif id==41 then s.center=true\nelseif id==42 then s.baiter=eventArgs.entityID;s.twinLocked=true end\nif s.count==7 and not s.baiter then\n local R=AnyoneCore and AnyoneCore.Roster\n if R and R.current() and R.isReady() then\n  for _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do local e=R.entOf(slot);if e and not s.marked[e.id] then s.baiter=e.id end end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"45879947-7fa7-0b61-99ba-5c992a5f99b9",
									true,
								},
							},
							name = "Grand Octet - Dive Recipients and Directions",
							uuid = "391bb065-4423-4e43-838c-f667daca56b5",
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
							conditionLua = "local id=eventArgs.markerID\nreturn id==119 or id==20 or id==41 or id==42 or id==39",
							dequeueIfLuaFalse = true,
							name = "Relevant overhead",
							uuid = "45879947-7fa7-0b61-99ba-5c992a5f99b9",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 797.4,
				name = "[LPDU] P3 Grand Octet - Dive Recipients and Directions",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 30,
				timerStartOffset = -3,
				uuid = "3be50c73-75d2-eaff-8d68-196f080fc657",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobOctetGuide\nif not s or Now()>=s.expires or s.finished then self.used=true return end\n-- Resolve the LPDU starting side as soon as all three bosses reach the rim.\nif not s.start and Now()>=(s.nextSpawnCheck or 0) then\n s.nextSpawnCheck=Now()+200\n local baha,nael,twin=nil,nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.pos.x*e.pos.x+e.pos.z*e.pos.z>400 then\n   local model=Argus.getEntityModel(e)\n   if e.contentid==3210 and model==8168 then baha=e.pos\n   elseif e.contentid==2612 and model==8161 then nael=e.pos\n   elseif e.contentid==1482 and model==8159 then twin=e.pos end\n  end\n end\n if baha and nael and twin then\n  local a=math.atan2(baha.x,-baha.z)\n  local oct=math.floor(a/(math.pi/4)+0.5)%8\n  local cw=oct%2==1\n  local opposite=a+math.pi\n  local br=math.sqrt(baha.x^2+baha.z^2)\n  local nr=math.sqrt(nael.x^2+nael.z^2)\n  if (-baha.x*nael.x-baha.z*nael.z)/(br*nr)>0.9 then opposite=opposite+(cw and 1 or -1)*math.pi/4 end\n  local start={x=math.sin(opposite)*20,y=0,z=-math.cos(opposite)*20}\n  if not s.start or (s.start.x-start.x)^2+(s.start.z-start.z)^2>0.01 then s.startReached=nil end\n  s.cw=cw;s.start=start;s.twin={x=twin.x,y=twin.y,z=twin.z}\n end\nend\n-- Start the rim route immediately when Nael locks the cast.\nif not s.running and (s.naelDiveLocked or (s.naelMarkedAt and Now()-s.naelMarkedAt>=3600)) then\n s.running=true;s.startReached=nil\n if s.start and s.cw~=nil then s.routeAngle=math.atan2(s.start.x,-s.start.z)+(s.cw and 1 or -1)*math.pi/12 end\nend\nlocal dest=nil\nif s.baiter==p.id and not s.twinLocked and not s.center and s.twin then\n local t=s.twin;local r=math.sqrt(t.x^2+t.z^2)\n if r>20 then local a=math.atan2(t.x,-t.z)-math.pi/8;dest={x=math.sin(a)*20,y=0,z=-math.cos(a)*20} end\nelseif not s.towersSpawned and (\n (s.baitLocked and s.baitLocked[p.id] and s.naelTarget~=p.id and s.bahamutTarget~=p.id)\n or (s.center and (s.bahamutTarget~=p.id or (s.baitLocked and s.baitLocked[p.id])))\n) then\n if p.pos.x*p.pos.x+p.pos.z*p.pos.z<=4 then self.used=true return end\n dest={x=0,y=0,z=0}\nelseif not s.running then\n if s.startReached then self.used=true return end\n dest=s.start\n if dest and (p.pos.x-dest.x)^2+(p.pos.z-dest.z)^2<=2.25 then\n  s.startReached=true;self.used=true return\n end\nelseif s.cw~=nil and not s.center and not s.towersSpawned then\n if not s.routeAngle then\n  if not s.start then self.used=true return end\n  s.routeAngle=math.atan2(s.start.x,-s.start.z)+(s.cw and 1 or -1)*math.pi/12\n end\n dest={x=math.sin(s.routeAngle)*20,y=0,z=-math.cos(s.routeAngle)*20}\n local direction=s.cw and 1 or -1\n local playerAngle=math.atan2(p.pos.x,-p.pos.z)\n local onRim=p.pos.x*p.pos.x+p.pos.z*p.pos.z>=16*16\n -- Skip waypoints already passed, including a delayed first handoff.\n for step=1,24 do\n  local delta=(playerAngle-s.routeAngle)*direction\n  delta=(delta+math.pi)%(2*math.pi)-math.pi\n  local close=(p.pos.x-dest.x)^2+(p.pos.z-dest.z)^2<=4\n  if not close and (not onRim or delta<0 or delta>math.pi/4) then break end\n  s.routeAngle=s.routeAngle+direction*math.pi/12\n  dest={x=math.sin(s.routeAngle)*20,y=0,z=-math.cos(s.routeAngle)*20}\n end\nend\nif not dest then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Grand Octet - Start Middle and Twin Bait Arrows",
							uuid = "2d4602dd-c0a0-5f89-8d75-2ac9b16a7a14",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 797.4,
				name = "[LPDU] P3 Grand Octet - Start Middle and Twin Bait Arrows",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 26,
				timerStartOffset = -3,
				uuid = "b6495281-1eb3-f602-9e1e-ec817d0aa919",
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
							actionLua = "local s=data.ucobOctetGuide\nif not s then return end\nlocal event=eventArgs\ns.baitLocked=s.baitLocked or {}\ns.seenDiveSources=s.seenDiveSources or {}\nif s.seenDiveSources[event.entityID] then self.used=true;return end\ns.seenDiveSources[event.entityID]=true\nlocal target\nif event.spellID==9923 then s.naelDiveLocked=true\nelseif event.spellID==9953 then target=s.bahamutTarget\nelse\n s.dragonLocks=(s.dragonLocks or 0)+1\n target=s.dragonTargets and s.dragonTargets[s.dragonLocks]\nend\nif target then s.baitLocked[target]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"c265ee54-e473-7571-973b-380fff2c38b5",
									true,
								},
							},
							name = "Record the player whose bait locked",
							uuid = "e0d45e7b-3e70-7503-8afe-2651abb43f1d",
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
							conditionLua = "local e=eventArgs\nreturn e.spellID==9923 or e.spellID==9953 or (e.spellID>=9931 and e.spellID<=9935)",
							dequeueIfLuaFalse = true,
							name = "Grand Octet bait cast",
							uuid = "c265ee54-e473-7571-973b-380fff2c38b5",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 797.4,
				name = "[LPDU] Grand Octet - Capture dive snapshots",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 22,
				timerStartOffset = -3,
				uuid = "b68f184a-b68e-eced-9af6-ce9a5082c1af",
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
							actionLua = "local id=eventArgs.aoeID\nlocal now=Now()\nlocal dur=(eventArgs.duration or 3.7)*1000\nif id==9949 then\n local s=data.ucobFlares\n if not s then s={};data.ucobFlares=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,r=eventArgs.aoeLength or 6,expires=now+dur}\nelse\n local s=data.ucobDiveLanes\n if not s then s={};data.ucobDiveLanes=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=now+dur}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"681f6a68-e0dc-7619-a46a-adf75675a438",
									true,
								},
							},
							name = "Store AOE shape",
							uuid = "277f4e2f-6838-d36a-b09b-e65150ff040a",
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
							conditionLua = "return eventArgs.aoeID==9906 or eventArgs.aoeID==9923 or eventArgs.aoeID==9953 or eventArgs.aoeID==9931 or eventArgs.aoeID==9932 or eventArgs.aoeID==9933 or eventArgs.aoeID==9934 or eventArgs.aoeID==9935 or eventArgs.aoeID==9949",
							dequeueIfLuaFalse = true,
							name = "Ground AOE",
							uuid = "681f6a68-e0dc-7619-a46a-adf75675a438",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 797.4,
				name = "P3 Cauterize ground AOEs - Capture",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 22,
				timerStartOffset = 4,
				uuid = "978adb0b-2496-e17f-b83b-44dafdc1386f",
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
							actionLua = "local now=Now()\nlocal L=data.ucobDiveLanes\nlocal F=data.ucobFlares\nif (not L or #L==0) and (not F or #F==0) then self.used=true return end\nlocal fl=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nif L then for i=#L,1,-1 do local c=L[i]; if now>=c.expires then table.remove(L,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,fl) end end end\nif F then for i=#F,1,-1 do local c=F[i]; if now>=c.expires then table.remove(F,i) else d:addCircle(c.x,c.y,c.z,c.r,false,fl) end end end\nself.used=true",
							name = "Draw AOE shapes",
							uuid = "a2f9e79b-085b-f2ea-ac39-a3ff6da0d782",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 797.4,
				name = "P3 Cauterize ground AOEs - Draw",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 22,
				timerStartOffset = 4,
				uuid = "704eacf0-62cf-3bb7-a194-e2b79f1e71ee",
				version = 2,
			},
		},
	},
	[155] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "89904067-56f6-937b-ba05-d08533f3bb5a",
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
							actionLua = "local s=data.ucobOctetGuide\nif s and not s.running then\n s.running=true\n s.startReached=nil\n if s.start and s.cw~=nil then\n  s.routeAngle=math.atan2(s.start.x,-s.start.z)+(s.cw and 1 or -1)*math.pi/12\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"85b69f0d-2364-1335-b113-28a5f12d5af6",
									true,
								},
							},
							name = "Grand Octet - Nael Dive Start Cleanup",
							uuid = "d0a8c971-c7cf-75c4-a44c-51b20467021b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9923,
							},
							uuid = "85b69f0d-2364-1335-b113-28a5f12d5af6",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 801.4,
				name = "[LPDU] P3 Grand Octet - Nael Dive Start Cleanup",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "ee54af67-94f5-38ee-bb27-0c8680626452",
				version = 2,
			},
		},
	},
	[159] = 
	{
		
		{
			data = 
			{
				name = "Call Twintania Baiter",
				uuid = "72874c48-fb9e-2a04-9138-001232be33ee",
				version = 2,
			},
			inheritedObjectUUID = "6677ed59-7b71-9350-bff0-8c0be899ecce",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "9d3780b8-e229-e76f-adc4-961190ed6659",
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
							actionLua = "local id=eventArgs.aoeID\nlocal now=Now()\nlocal dur=(eventArgs.duration or 3.7)*1000\nif id==9949 then\n local s=data.ucobFlares\n if not s then s={};data.ucobFlares=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,r=eventArgs.aoeLength or 6,expires=now+dur}\nelse\n local s=data.ucobDiveLanes\n if not s then s={};data.ucobDiveLanes=s end\n s[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=now+dur}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"59c7e448-3a31-0c00-b610-fb799270bf40",
									true,
								},
							},
							name = "Store AOE shape",
							uuid = "682df539-b1e6-6357-aa74-68101f04513c",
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
							conditionLua = "-- Megaflare Dive (9953) is drawn from Bahamut's cast by [LPDU] P3 Megaflare Dive - Line from Bahamut\nreturn eventArgs.aoeID==9906 or eventArgs.aoeID==9923 or eventArgs.aoeID==9931 or eventArgs.aoeID==9932 or eventArgs.aoeID==9933 or eventArgs.aoeID==9934 or eventArgs.aoeID==9935 or eventArgs.aoeID==9949",
							dequeueIfLuaFalse = true,
							name = "Ground AOE",
							uuid = "59c7e448-3a31-0c00-b610-fb799270bf40",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 814.4,
				name = "P3 814 ground AOEs - Capture",
				timeRange = true,
				timelineIndex = 159,
				timerEndOffset = 8,
				timerStartOffset = -3,
				uuid = "c42e1ca0-a680-fc66-8ed8-7cf2d0c94c50",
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
							actionLua = "local now=Now()\nlocal L=data.ucobDiveLanes\nlocal F=data.ucobFlares\nif (not L or #L==0) and (not F or #F==0) then self.used=true return end\nlocal fl=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nif L then for i=#L,1,-1 do local c=L[i]; if now>=c.expires then table.remove(L,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,fl) end end end\nif F then for i=#F,1,-1 do local c=F[i]; if now>=c.expires then table.remove(F,i) else d:addCircle(c.x,c.y,c.z,c.r,false,fl) end end end\nself.used=true",
							name = "Draw AOE shapes",
							uuid = "500bd2d5-027a-ad2c-92f9-80cf5a5cb562",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 814.4,
				name = "P3 814 ground AOEs - Draw",
				timeRange = true,
				timelineIndex = 159,
				timerEndOffset = 8,
				timerStartOffset = -3,
				uuid = "46a9cab8-bd5e-c665-94d4-a479e4265525",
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
							actionLua = "local b=TensorCore.mGetEntity(eventArgs.entityID)\nif not b or not b.pos then self.used=true return end\nlocal ms=math.max(500,math.floor((eventArgs.channelTimeMax or 4)*1000))\nlocal d=TensorCore.getCachedDrawer(0x140000FF,0x280000FF,0x550000FF,0x880000FF,1.5)\nd:addTimedRect(ms,b.pos.x,b.pos.y,b.pos.z,60,12,b.pos.h,0,nil,true)\nself.used=true",
							conditions = 
							{
								
								{
									"7bf4dd1d-e6d6-dcbc-840f-2f3c74fdbcdf",
									true,
								},
							},
							name = "60y x 12y line ahead of Bahamut (BossMod shape)",
							uuid = "9d8a774a-aaae-1915-a632-2def139ac694",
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
							conditionLua = "return eventArgs.spellID == 9953",
							dequeueIfLuaFalse = true,
							name = "Megaflare Dive cast",
							uuid = "7bf4dd1d-e6d6-dcbc-840f-2f3c74fdbcdf",
							version = 3,
						},
					},
				},
				enabled = false,
				eventType = 3,
				loop = true,
				mechanicTime = 814.4,
				name = "[LPDU] P3 Megaflare Dive - Line from Bahamut",
				timeRange = true,
				timelineIndex = 159,
				timerEndOffset = 8,
				timerStartOffset = -3,
				uuid = "ddc8323d-72fc-e84a-9f6c-05469140fb0a",
				version = 2,
			},
		},
	},
	[165] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5eb8a3be-a848-2dff-b74b-12ea0db8669e",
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
							actionLua = "local duration=(eventArgs.channelTimeMax or 0)*1000\nif duration<=0 then return end\ndata.ucobOctetTwisterDraw={previewUntil=Now()+duration+2200,spots={}}\nself.used=true",
							conditions = 
							{
								
								{
									"1ea18abb-b337-6dbf-b903-1b562db4bc9b",
									true,
								},
							},
							name = "[LPDU] Grand Octet Twister - Start bait preview",
							uuid = "c1604860-60f8-9df4-b50e-2c2fda40956d",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9906",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Grand Octet Twister - Start bait preview",
							uuid = "1ea18abb-b337-6dbf-b903-1b562db4bc9b",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				mechanicTime = 827.6,
				name = "[LPDU] Grand Octet Twister - Start bait preview",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "22ac94ef-204c-9896-a451-84f6f89c20d8",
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
							actionLua = "local s=data.ucobOctetTwisterDraw\nlocal e=eventArgs\nif not s or not e.entityID or type(e.x)~=\"number\" or type(e.y)~=\"number\" or type(e.z)~=\"number\" then return end\ns.previewUntil=nil\ns.spots[e.entityID]={x=e.x,y=e.y,z=e.z,expires=Now()+4500}\nself.used=true",
							conditions = 
							{
								
								{
									"91e6f2eb-22ee-0241-84f1-79bcb218f8c3",
									true,
								},
							},
							name = "[LPDU] Grand Octet Twister - Actual ground positions",
							uuid = "b0b0cf7b-360a-d6d6-a497-d8ce8d322b6d",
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
							conditionLua = "local e=eventArgs\nreturn e.entityContentID==2001168 and e.keyID==2001168 and e.type==7 and e.flags==5 and e.state==4",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Grand Octet Twister - Actual ground positions",
							uuid = "91e6f2eb-22ee-0241-84f1-79bcb218f8c3",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 29,
				loop = true,
				mechanicTime = 827.6,
				name = "[LPDU] Grand Octet Twister - Actual ground positions",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "6ecc006c-4a7d-7044-b519-04d60d818bdd",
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
							actionLua = "local s=data.ucobOctetTwisterDraw\nif not s then return end\nlocal now=Now()\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nif s.previewUntil and now<s.previewUntil then\n -- This is the current bait position, before the server confirms a spawn.\n local player=TensorCore.mGetPlayer()\n if player and player.alive and player.pos then\n  local p=player.pos\n  TensorCore.getStaticDrawer(0x507080FF,2):addCircle(p.x,p.y,p.z,1.25,false,flags)\n end\nend\nif next(s.spots) then\n local drawer=TensorCore.getStaticDrawer(0x750000FF,2)\n for id,spot in pairs(s.spots) do\n  if now<spot.expires then\n   drawer:addCircle(spot.x,spot.y,spot.z,1.25,false,flags)\n  else\n   s.spots[id]=nil\n  end\n end\nend\nself.used=true",
							name = "[LPDU] Grand Octet Twister - Bait and locked circles",
							uuid = "2edd13f6-8570-1304-bd48-1082fe464508",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 827.6,
				name = "[LPDU] Grand Octet Twister - Bait and locked circles",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 7,
				timerStartOffset = -6,
				uuid = "d5b64991-5648-ad84-adcb-a590042cc2f4",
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
							actionLua = "local s=data.ucobOctetTwisterDraw\nlocal entity=TensorCore.mGetEntity(eventArgs.entityID)\nlocal pos=entity and entity.pos\nif not s or not pos then return end\nfor id,spot in pairs(s.spots) do\n if (spot.x-pos.x)^2+(spot.z-pos.z)^2<=0.25^2 then s.spots[id]=nil; break end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"c62a447d-c349-e03b-84f5-e541267830ec",
									true,
								},
							},
							name = "[LPDU] Grand Octet Twister - Remove triggered circle",
							uuid = "3587d0a0-7cb8-cebb-97c4-65e75e257433",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9899",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Grand Octet Twister - Remove triggered circle",
							uuid = "c62a447d-c349-e03b-84f5-e541267830ec",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 827.6,
				name = "[LPDU] Grand Octet Twister - Remove triggered circle",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 7,
				timerStartOffset = -1,
				uuid = "1c7a2a02-cbbc-bde7-994f-579e35ffafab",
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
							actionLua = "local s=data.ucobDiveLanes\nif not s then s={};data.ucobDiveLanes=s end\ns[#s+1]={x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,len=eventArgs.aoeLength,w=eventArgs.aoeWidth,h=eventArgs.heading,expires=Now()+(eventArgs.duration or 3.7)*1000}\nself.used=true",
							conditions = 
							{
								
								{
									"9ebf91bb-8792-65ad-ab3c-dc173e2d8e10",
									true,
								},
							},
							name = "Store dive lane",
							uuid = "90d6b2d9-0a2f-5488-b83e-9ec6fde27fac",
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
							conditionLua = "return eventArgs.aoeID == 9906 or eventArgs.aoeID == 9923 or eventArgs.aoeID == 9953",
							dequeueIfLuaFalse = true,
							name = "Dive AOE",
							uuid = "9ebf91bb-8792-65ad-ab3c-dc173e2d8e10",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 827.6,
				name = "P3 Dive lanes 827 - Capture AOE",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "932a82e5-e3a2-de59-8c0a-a7239e02d6de",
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
							actionLua = "local s=data.ucobDiveLanes\nif not s or #s==0 then self.used=true return end\nlocal now=Now()\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.2,.1,.3),2)\nfor i=#s,1,-1 do\n local c=s[i]\n if now>=c.expires then table.remove(s,i) else d:addRect(c.x,c.y,c.z,c.len,c.w,c.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw dive lanes",
							uuid = "642a0106-5f52-1288-bf90-044d97e15f60",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 827.6,
				name = "P3 Dive lanes 827 - Draw lanes",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "db1ef4ed-d412-8ecd-8d35-548bca953ec3",
				version = 2,
			},
		},
	},
	[166] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "2952cb21-03ba-eded-968c-162cee3f5fca",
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
							actionLua = "local s=data.ucobOctetGuide\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif s and e and not s.towers[eventArgs.entityID] then\n local duration=eventArgs.channelTimeMax*1000\n s.towersSpawned=true\n s.towers[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z,expires=Now()+duration+400}\n if duration>0 then AnyoneCore.addWorldTextCountdown(duration,{x=e.pos.x,y=e.pos.y+1,z=e.pos.z},0xFFFFFFFF,true,1.2) end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2b713ac2-2bbc-b6e6-8662-56c89d76d056",
									true,
								},
							},
							name = "Grand Octet - Available Tower Draws",
							uuid = "b9b96052-1f50-1231-bb10-48bd9166c540",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "2b713ac2-2bbc-b6e6-8662-56c89d76d056",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 828.4,
				name = "[LPDU] P3 Grand Octet - Available Tower Draws",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "3a0d5f82-4f10-815a-9c88-ba67cfc8fc54",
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
							actionLua = "local state=data.ucobOctetGuide\nlocal now=Now()\nif not state or state.finished or now>=state.expires or not next(state.towers) then return end\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos then return end\nlocal excluded=state.nonTower or {}\nif excluded[player.id] then return end\n\n-- The four stack markers establish who can soak towers.\nlocal stackCount=0\nfor _ in pairs(excluded) do stackCount=stackCount+1 end\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal assignmentsReady=stackCount==4 and roster and roster.current() and roster.isReady()\nlocal function distanceSquared(pos,tower)\n return (pos.x-tower.x)^2+(pos.z-tower.z)^2\nend\nlocal function closestTower(pos,limit,claimed)\n local best,bestDistance\n for id,tower in pairs(state.towers) do\n  if now<tower.expires and not (claimed and claimed[id]) then\n   local distance=distanceSquared(pos,tower)\n   if distance<=limit and (not best or distance<bestDistance or (distance==bestDistance and id<best)) then\n    best,bestDistance=id,distance\n   end\n  end\n end\n return best,bestDistance\nend\n\nif assignmentsReady and now>=(state.nextOccupancyCheck or 0) then\n state.nextOccupancyCheck=now+150\n state.towerClaims={}\n for _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n  local other=roster.entOf(slot)\n  if other and other.id~=player.id and other.alive and other.pos and not excluded[other.id] then\n   local id=closestTower(other.pos,9)\n   if id then state.towerClaims[id]=true end\n  end\n end\nend\nlocal claims=assignmentsReady and state.towerClaims or nil\nlocal nearest,distance\nif assignmentsReady and not state.personalTower then\n nearest,distance=closestTower(player.pos,math.huge,claims)\n if nearest and distance<=9 then state.personalTower=nearest end\nend\n\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nfor id,tower in pairs(state.towers) do\n if now<tower.expires and (id==state.personalTower or not (claims and claims[id])) then\n  drawer:addCircle(tower.x,tower.y,tower.z,3,false,flags)\n end\nend\nif nearest and not state.personalTower then\n local tower=state.towers[nearest]\n local length=math.sqrt(distance)\n local tip=math.min(1.5,length*0.35)\n drawer:addArrow(player.pos.x,player.pos.y,player.pos.z,TensorCore.getHeadingToTarget(player.pos,tower),math.max(0.1,length-tip),0.55,tip,1.1,false,flags)\nend\nself.used=true",
							name = "Grand Octet - Green Tower Circles",
							uuid = "0c64a571-81d9-1fa9-b970-3b134314688a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 828.4,
				name = "[LPDU] P3 Grand Octet - Green Tower Circles",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "23fd8675-1121-8761-bbc4-33395061eef3",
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
							actionLua = "local s=data.ucobOctetGuide\nif s then s.towers[eventArgs.entityID]=nil\n if next(s.towers)==nil then s.finished=true end end\nself.used=true",
							conditions = 
							{
								
								{
									"73a092e2-1216-899e-8b29-658466ab5de9",
									true,
								},
							},
							name = "Grand Octet - Tower Hit Cleanup",
							uuid = "d7ba182b-30c2-a378-948d-5009ea0dc5e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "73a092e2-1216-899e-8b29-658466ab5de9",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 828.4,
				name = "[LPDU] P3 Grand Octet - Tower Hit Cleanup",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "512d1362-4275-fd36-8f9b-2e0069ed91bf",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Tank LB3 now; fill towers, then move for Twisters",
							conditions = 
							{
								
								{
									"26281ec4-9d8f-1456-b42b-67dc8847748e",
									true,
								},
								
								{
									"49c76196-7540-5352-99c6-f644c8ea08f5",
									true,
								},
							},
							uuid = "6d2a2474-f74c-8554-9366-b00225aa3582",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "26281ec4-9d8f-1456-b42b-67dc8847748e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer();local s=data.ucobOctetGuide\nif not R or not R.current() or not p or not s or not s.baiter or s.lbAlert then return false end\nlocal slot=R.mySlot()\nif (slot==\"T1\" or slot==\"T2\") and p.id~=s.baiter then s.lbAlert=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Nonbaiting tank once",
							uuid = "49c76196-7540-5352-99c6-f644c8ea08f5",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 828.4,
				name = "[LPDU] P3 Grand Octet - Nonbaiting Tank LB",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "b2a5cc80-ffca-903f-9274-5dbcddaa716b",
				version = 2,
			},
		},
	},
	[168] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "84180838-c2b8-ace1-8b97-3b33b961e807",
				version = 2,
			},
			inheritedObjectUUID = "33e8393e-adc7-ce56-9a9d-7d6e36869a96",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "717ed79c-a6a7-5aab-9127-b31cd84d0081",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"2746059d-664a-a06b-b320-c0d88f59cfbd",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "2746059d-664a-a06b-b320-c0d88f59cfbd",
								version = 3,
							},
						},
					},
				},
			},
		},
	},
	[170] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "e1ee8a86-a908-4702-b470-d9c8ab36fbd8",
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
							actionLua = "local now=Now()\nlocal s=data.ucobAddsPlummet170\nif not s then s={nextSearch=0};data.ucobAddsPlummet170=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Plummet - Actual Aggro Cone",
							uuid = "d37a7716-284a-cb40-bde6-d283736d760b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 852.9,
				name = "[LPDU] P4 Plummet - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 170,
				timerEndOffset = 0.5,
				timerStartOffset = -2.5,
				uuid = "46b7bbc7-85cd-f021-b688-540829ededed",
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
							actionLua = "local s=data.ucobAddsPlummet170\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"5557724b-f0c8-019f-9c76-4164c6d80f63",
									true,
								},
							},
							name = "P4 Plummet - Hit Cleanup",
							uuid = "089b8ae4-d182-4590-9ce3-1605fa0e9c30",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9896,
							},
							uuid = "5557724b-f0c8-019f-9c76-4164c6d80f63",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 852.9,
				name = "[LPDU] P4 Plummet - Hit Cleanup",
				timeRange = true,
				timelineIndex = 170,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "ff21bc71-50d0-9835-9613-a8bb8a47e391",
				version = 2,
			},
		},
	},
	[171] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5e7c2ee9-09b7-7cc2-8d24-6683fe1d246a",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"R1\" then self.used=true return end\nlocal s=data.ucobAddsLiquidRoute171\nif not s or Now()>=s.expires then self.used=true return end\nlocal dest={x=math.sin(math.rad(165))*21,y=0,z=-math.cos(math.rad(165))*21}\nif s.hits>0 then\n -- Keep moving along the southern/back edge through each puddle.\n -- CW here is a profile route, corroborated by the logged south-to-west volleys.\n local a=math.atan2(p.pos.x,-p.pos.z)+math.rad(10)\n dest={x=math.sin(a)*21,y=p.pos.y,z=-math.cos(a)*21}\n if s.hits>=5 then\n  local q=s.last\n  if not q then self.used=true return end\n  if (p.pos.x-q.x)^2+(p.pos.z-q.z)^2>=49 then\n   data.ucobAddsLiquidRoute171=nil;self.used=true return\n  end\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "[LPDU] P4 Liquid Hell - L4 South Edge Volley Route",
							uuid = "e3ee299a-fa64-0789-a994-69e48e0e24ec",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 856,
				name = "[LPDU] P4 Liquid Hell - L4 South Edge Volley Route",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 9,
				timerStartOffset = -4,
				uuid = "053fb878-4016-35db-a16b-98a9c7b7e6c4",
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
							actionLua = "data.ucobAddsLiquidRoute171={hits=0,expires=Now()+16000}\nself.used=true",
							name = "P4 Liquid Hell - South Route Reset",
							uuid = "40e717fc-8e57-336b-8f7e-aae8ed35a12f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 856,
				name = "[LPDU] P4 Liquid Hell - South Route Reset",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = -2,
				timerStartOffset = -4,
				uuid = "a19f471d-3291-1ab5-bd2f-b7ad586b03b5",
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
							actionLua = "local s=data.ucobAddsLiquidRoute171\nif not s or Now()>=s.expires or s.hits>=5 then self.used=true return end\nif eventArgs.castPosX==nil or eventArgs.castPosZ==nil then self.used=true return end\ns.hits=s.hits+1\ns.last={x=eventArgs.castPosX,z=eventArgs.castPosZ}\nif s.hits==5 then s.expires=Now()+2500 end\nself.used=true",
							conditions = 
							{
								
								{
									"01cb024f-9e97-9a3e-a596-ec3c7206bfa1",
									true,
								},
							},
							name = "P4 Liquid Hell - Five Puddle Progress",
							uuid = "59c14010-d14f-892a-81ec-54aba5fb538f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9901,
							},
							uuid = "01cb024f-9e97-9a3e-a596-ec3c7206bfa1",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 856,
				name = "[LPDU] P4 Liquid Hell - Five Puddle Progress",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 7,
				timerStartOffset = -1,
				uuid = "ed467cb9-aa8d-f8c8-9513-5c663120e875",
				version = 2,
			},
		},
	},
	[172] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "22a3f01e-5957-9180-a273-564179338670",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch172\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch172=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"e83147bc-1977-34fb-a59b-a3c5bfb9085a",
									true,
								},
							},
							name = "Adds triple Hatch target and link capture",
							uuid = "47419652-fba3-1172-b436-92425b1be9c7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "e83147bc-1977-34fb-a59b-a3c5bfb9085a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 864.5,
				name = "Adds triple Hatch target and link capture",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "e26bf3ea-9783-2e2a-af16-a09e38158a54",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch172\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\nif not s.assignments then\n if Now()-s.lastMarker<150 then self.used=true return end\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=3 or #s.links<3 then self.used=true return end\n -- Preserve melee slots and use the remaining marked players to fill any gaps.\n local assigned,used={},{}\n for index,slot in ipairs({\"M1\",\"M2\"}) do\n  local id=R.idOf(slot)\n  if id and s.targets[id] then assigned[index],used[id]=id,true end\n end\n for _,id in ipairs(marked) do\n  if not used[id] then\n   local index=not assigned[3] and 3 or not assigned[1] and 1 or 2\n   assigned[index],used[id]=id,true\n  end\n end\n s.assignments={}\n for index=1,3 do\n  local id=assigned[index]\n  s.assignments[id]={target=id,link=s.links[index],linkIndex=index,phase=0}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\nif not pair or pair.phase>=1 then self.used=true return end\n-- Stage outside the south link until Twister resolves.\nlocal link=pair.link\nlocal dest=link\nif pair.linkIndex==3 and not s.ready then\n local radius=math.sqrt(link.x*link.x+link.z*link.z)\n if radius<1 then return end\n local offset=math.min(20.5,radius+4)\n dest={x=link.x/radius*offset,y=link.y,z=link.z/radius*offset}\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "[LPDU] P4 Hatch - Assigned Link and South Twister Staging",
							uuid = "e2e9802a-036d-a5fb-b4bd-0b2f6cf70e41",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 864.5,
				name = "[LPDU] P4 Hatch - Assigned Neurolink Entry",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "643cd1aa-9169-680c-b41f-df5d9417f593",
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
							actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal s=data.ucobMultiHatch172\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"36fa756d-8798-f972-8be2-dbfa93054835",
									true,
								},
							},
							name = "Adds triple Hatch individual soak resolution",
							uuid = "974a0cde-1f94-dfa2-a264-5bc710665edb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "36fa756d-8798-f972-8be2-dbfa93054835",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 864.5,
				name = "Adds triple Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "297f018c-6b13-89c7-b831-5c764a356c6b",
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
							actionLua = "local s=data.ucobMultiHatch172\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"f8123a2d-2c9e-1b5f-935c-810b5738f487",
									true,
								},
							},
							name = "Adds triple Hatch wait for Twister",
							uuid = "c2d9d7b0-9e72-d09a-9a32-c3476685138d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "f8123a2d-2c9e-1b5f-935c-810b5738f487",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 864.5,
				name = "Adds triple Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "99c3cf81-76d6-ced0-8970-abc01fae2994",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"ba9fe7ae-4fc6-1c0a-91e8-a0686b4bcaba",
									true,
								},
							},
							uuid = "3fc99449-1dad-de79-b36b-2b1c51002f70",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch172\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"ba9fe7ae-4fc6-1c0a-91e8-a0686b4bcaba",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "114b5e81-18cb-11e5-b192-4ae258342420",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch172\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nif Now()-s.started>25000 then return false end\nlocal a=s.assignments and s.assignments[p.id]\nif not a then return false end\nreturn a.target==p.id and a.phase==0 and (a.linkIndex~=3 or s.ready)",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "ba9fe7ae-4fc6-1c0a-91e8-a0686b4bcaba",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 864.5,
				name = "[LPDU] P4 Hatch - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "65b0b83d-b353-f025-b296-88b603cb05bf",
				version = 2,
			},
		},
	},
	[173] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "fcaf4a57-e0d8-55ed-b590-4663ca96c886",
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
							actionLua = "data.ucobAddsTwister173={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"ca6012ed-27d5-17fb-8529-926e8898db75",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "61cb6a15-b685-d362-acad-c362e63f8cb4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "ca6012ed-27d5-17fb-8529-926e8898db75",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 868.6,
				name = "[LPDU] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 173,
				timerStartOffset = -5,
				uuid = "e00406fd-4425-848a-8f12-bd930dd7a385",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister173\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch172\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=math.rad(22.5+rank[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(a)*9,y=0,z=-math.cos(a)*9}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "ae5335b8-70e1-51eb-b054-482a8ea5c970",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 868.6,
				name = "[LPDU] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 173,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "28d87515-34f5-ceda-8f18-bf57d8aa1f0a",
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
							actionLua = "data.ucobAddsTwister173=nil\nself.used=true",
							conditions = 
							{
								
								{
									"7ed35663-2a01-1e45-aa94-ab5c74d02ceb",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "dbcfb6df-cd8f-2530-ad7d-984e8ad0d8f0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "7ed35663-2a01-1e45-aa94-ab5c74d02ceb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 868.6,
				name = "[LPDU] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 173,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "6977a1fa-2ccb-19b2-b0c0-76c9ad5eb990",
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
							actionLua = "local duration = (eventArgs.channelTimeMax or 0) * 1000\nlocal player = TensorCore.mGetPlayer()\nif duration <= 0 or not player or not player.alive then return end\nlocal deadline = Now() + duration\nlocal old = data.ucobPersonalTwister\nif old and old.source == eventArgs.entityID and math.abs(old.deadline - deadline) <= 500 then\n self.used = true\n return\nend\nif old and old.uuid then AnyoneCore.removeTimedWorldText(old.uuid) end\nlocal uuid = AnyoneCore.addWorldTextCountdownOnEnt(duration, player.id, 0xFFFFFFFF, true, 1.8, 2.3, 0, \"Twister \")\nif uuid then data.ucobPersonalTwister = {source=eventArgs.entityID, deadline=deadline, uuid=uuid} end\nself.used = true",
							conditions = 
							{
								
								{
									"3ad5dbda-b68e-89e2-a145-778ab98ecf7d",
									true,
								},
							},
							name = "[LPDU] P4 Twister countdown capture",
							uuid = "56af4d84-678c-19ca-8b71-0d60f4d53451",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Twister or Twisting Dive",
							spellIDList = 
							{
								9898,
								9906,
							},
							uuid = "3ad5dbda-b68e-89e2-a145-778ab98ecf7d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 868.6,
				name = "[LPDU] P4 Twister countdown capture",
				timeRange = true,
				timelineIndex = 173,
				timerEndOffset = 116,
				timerStartOffset = -12,
				uuid = "acdf83e3-5fc7-6675-990d-e27b4f142d97",
				version = 2,
			},
		},
	},
	[174] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "2319802b-6f2b-e1cb-83dc-9792010493d0",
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
							actionLua = "local t=eventArgs.line.line\nlocal seq=nil\nlocal north=false\nif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917};north=true\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918};north=true end\nif seq and not data.ucobAddsQuote174 and not data.ucobAddsQuote174Hits then\n local state={seq=seq,step=1,north=north,expires=Now()+16000}\n data.ucobAddsQuote174=state\n local label=seq[1]==9916 and \"In \" or seq[1]==9915 and \"Out \"\n local player=TensorCore.mGetPlayer()\n local duration=math.floor((876.5-TensorReactions_CurrentTimer)*1000)\n if label and player and player.alive and duration>0 then\n  state.openingCountdown=AnyoneCore.addWorldTextCountdownOnEnt(duration,player.id,0xFFFFFFFF,true,1.35,2.1,0,label)\n end\nend\nself.used=true",
							name = "Adds Nael Quote - Sequence capture",
							uuid = "bec45670-6447-b349-b311-c6cb84ee6f82",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 871.6,
				name = "[LPDU] Adds Nael Quote - Sequence capture",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 14,
				timerStartOffset = -3,
				uuid = "08fff582-8a86-1317-812d-78e6dfa26506",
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
							actionLua = "local cast=eventArgs\nif cast.entityContentID~=2612 then return end\nlocal hit=cast.spellID\nlocal s=data.ucobAddsQuote174\nlocal progress=data.ucobAddsQuote174Hits\nif not progress then\n progress={count=0}\n data.ucobAddsQuote174Hits=progress\nend\nif progress.count>=3 then self.used=true return end\nprogress.count=progress.count+1\nif hit==progress.countdownSpell and progress.countdown then\n AnyoneCore.removeTimedWorldText(progress.countdown)\n progress.countdown=nil\n progress.countdownSpell=nil\nend\nlocal previous=progress.lastHit\nprogress.lastHit=hit\nlocal nextSpell\nif s and s.seq[s.step]==hit then\n if s.openingCountdown then\n  AnyoneCore.removeTimedWorldText(s.openingCountdown)\n  s.openingCountdown=nil\n end\n s.step=s.step+1\n nextSpell=s.seq[s.step]\n if not nextSpell then data.ucobAddsQuote174=nil end\nend\n-- Across the supported quotes, these two observed pairs always lead to spread.\nlocal observedSpread=progress.count==2 and ((previous==9916 and hit==9915) or (previous==9915 and hit==9917))\nlocal countdownSpell=observedSpread and 9918 or nextSpell\nlocal label=countdownSpell==9918 and \"Spread \" or countdownSpell==9916 and \"In \" or countdownSpell==9915 and \"Out \"\nif label and not progress.countdown then\n local player=TensorCore.mGetPlayer()\n if player and player.alive then\n  progress.countdownSpell=countdownSpell\n  progress.countdown=AnyoneCore.addWorldTextCountdownOnEnt(3100,player.id,0xFFFFFFFF,true,1.35,2.1,0,label)\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7b85870a-5fe7-ff71-9cdf-b1d06f8d3b65",
									true,
								},
							},
							name = "Adds Nael Quote - Advance on hit",
							uuid = "0b4f3371-94ec-44bf-ad6e-901b4f193fab",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
							},
							uuid = "7b85870a-5fe7-ff71-9cdf-b1d06f8d3b65",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 871.6,
				name = "[LPDU] Adds Nael Quote - Advance on hit",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "23ed8c16-373d-045c-b83d-c680c8bd7164",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote174\nif not s or Now()>=s.expires or s.seq[s.step]~=9917 then self.used=true return end\nlocal x,y,z,active=Argus.getWaymarkInfo(s.north and 8 or 5)\nif not active then self.used=true return end\nlocal dest={x=x,y=y,z=z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Adds Thermionic Beam - Quote stack",
							uuid = "74855a5c-92a6-38b7-b306-10860659b1d7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 871.6,
				name = "[LPDU] Adds Thermionic Beam - Quote stack",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "d737fb21-2029-7a46-9c11-37ce0af6c875",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote174\nif not s or Now()>=s.expires then self.used=true return end\nlocal next=s.seq[s.step]\nif next~=9918 and next~=9915 and next~=9916 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=math.rad(22.5+rank[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(a)*9,y=0,z=-math.cos(a)*9}\nif next~=9918 then\n local n=nil\n for _,e in pairs(EntityList(\"\")) do if e.contentid==2612 then n=e.pos;break end end\n if not n then self.used=true return end\n local dx,dz=dest.x-n.x,dest.z-n.z;local length=math.sqrt(dx*dx+dz*dz)\n if next==9916 then\n  local r=math.sqrt(n.x*n.x+n.z*n.z)\n  if r<1 then self.used=true return end\n  dest={x=n.x-n.x/r*2,y=n.y,z=n.z-n.z/r*2}\n elseif length<10 then\n  if length<0.1 then self.used=true return end\n  dest={x=n.x+dx/length*10,y=n.y,z=n.z+dz/length*10}\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P4 Adds Quote - Quickmarch Spread and In/Out",
							uuid = "9aaff82c-0546-6c0f-8234-b5595284a248",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 871.6,
				name = "[LPDU] P4 Adds Quote - Quickmarch Spread and In/Out",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "a31234c6-8e98-7d34-97cb-a209b471e2f5",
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
							actionLua = "local s=data.ucobAddsQuote174\nif not s or Now()>=s.expires then self.used=true return end\nif s.seq[s.step]~=9918 then self.used=true return end\nlocal R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.6,.4,1,.3),2)\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.alive and e.pos then d:addCircle(e.pos.x,e.pos.y,e.pos.z,3,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
							name = "Draw spread circles around every player",
							uuid = "215b096e-84b2-4a5e-a7d1-bc06ee1a240e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 871.6,
				name = "[LPDU] P4 Adds Quote - Raven Dive spread circles",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "222bc3bc-775c-4f8e-b673-b33f6447a31c",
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
							actionLua = "local s=data.ucobAddsQuote174\nif not s or Now()>=s.expires then self.used=true return end\nlocal id=s.seq[s.step]\nif id~=9915 and id~=9916 then self.used=true return end\nlocal nael\nfor _,e in pairs(TensorCore.entityList('contentid=2612') or {}) do\n if e.targetable then nael=e break end\n nael=nael or e\nend\nif not nael or not nael.pos then self.used=true return end\nlocal p=nael.pos\nlocal flags=Argus2.RenderFlags\nlocal danger=TensorCore.getStaticDrawer(0x600000FF,2)\nif id==9915 then\n danger:addCircle(p.x,p.y,p.z,8.55,false,flags.FLAG_RENDER_OVERLAY)\nelse\n danger:addDonut(p.x,p.y,p.z,6,22,false,flags.FLAG_RENDER_OVERLAY)\nend\nlocal channel=Argus2.getNextUnusedChannel(true)\nif type(channel)~='number' or channel<0 or channel>31 then self.used=true return end\nlocal base=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUSION_BASE\nlocal blocker=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUDE\nlocal safe=TensorCore.getStaticDrawer(0x5000FF00,1,channel,base)\nlocal mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,channel,blocker)\nsafe:addCircle(0,p.y,0,21,false,base)\nif id==9915 then\n mask:addCircle(p.x,p.y,p.z,8.55,false,blocker)\nelse\n mask:addDonut(p.x,p.y,p.z,6,22,false,blocker)\nend\nself.used=true",
							name = "Draw current In/Out AoE",
							uuid = "9bbc8dd4-29e1-4a7d-b408-dd0fad0c684d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 871.6,
				name = "[LPDU] P4 Adds Quote - Iron Chariot circle and Lunar Dynamo donut",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "c3e2fe63-77c3-4821-b1db-d8ebccb89522",
				version = 2,
			},
		},	},
	[175] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "9da34152-6618-09ce-b20b-37d3679f1914",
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
							actionLua = "data.ucobAddsTwister175={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"394f006c-5bfb-f092-a098-8fcb55cd5c81",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "1b470504-5dcf-a2dc-b1e4-dcddc25b1ddf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "394f006c-5bfb-f092-a098-8fcb55cd5c81",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 885.5,
				name = "[LPDU] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 175,
				timerStartOffset = -5,
				uuid = "6b43010a-3bd3-3250-9756-3cdc4c27ea45",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister175\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch172\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=math.rad(22.5+rank[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(a)*9,y=0,z=-math.cos(a)*9}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "db6ff1da-2ef0-c39b-943e-42d4f8bc500d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 885.5,
				name = "[LPDU] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 175,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "dec89eb0-e714-1da1-9838-8c2657d8c6d7",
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
							actionLua = "data.ucobAddsTwister175=nil\nself.used=true",
							conditions = 
							{
								
								{
									"b7949879-9cf0-32d5-8a17-7b9b298fa1e4",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "e21ee859-5d3c-f8a8-b669-edbc854c1a1b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "b7949879-9cf0-32d5-8a17-7b9b298fa1e4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 885.5,
				name = "[LPDU] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 175,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "31bc2674-4fa9-fe99-a29e-ed236ddffb93",
				version = 2,
			},
		},
	},
	[179] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "ae32c5a4-440b-da0a-9fff-62fe0565f88b",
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
							actionLua = "local now=Now()\nlocal s=data.ucobAddsPlummet179\nif not s then s={nextSearch=0};data.ucobAddsPlummet179=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Plummet - Actual Aggro Cone",
							uuid = "72e95be6-b7e9-799c-8527-dce2d53e4c0a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 908.6,
				name = "[LPDU] P4 Plummet - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 0.5,
				timerStartOffset = -2.5,
				uuid = "958461ff-58e9-7d4e-b675-9de51d5e6d8f",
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
							actionLua = "local s=data.ucobAddsPlummet179\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"bde67b42-386c-8df2-b0ca-d8318d4e98a8",
									true,
								},
							},
							name = "P4 Plummet - Hit Cleanup",
							uuid = "5688ebec-bca7-d1ba-9620-f0585f99a621",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9896,
							},
							uuid = "bde67b42-386c-8df2-b0ca-d8318d4e98a8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 908.6,
				name = "[LPDU] P4 Plummet - Hit Cleanup",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "d8959d31-ad47-930d-8cde-30ff512dc0cb",
				version = 2,
			},
		},
	},
	[181] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "dbd61267-9de7-5078-896c-f44c0a74dd42",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"R1\" then self.used=true return end\nlocal s=data.ucobAddsLiquidRoute181\nif not s or Now()>=s.expires then self.used=true return end\nlocal dest={x=math.sin(math.rad(165))*21,y=0,z=-math.cos(math.rad(165))*21}\nif s.hits>0 then\n -- Keep moving along the southern/back edge through each puddle.\n -- CW here is a profile route, corroborated by the logged south-to-west volleys.\n local a=math.atan2(p.pos.x,-p.pos.z)+math.rad(10)\n dest={x=math.sin(a)*21,y=p.pos.y,z=-math.cos(a)*21}\n if s.hits>=5 then\n  local q=s.last\n  if not q then self.used=true return end\n  if (p.pos.x-q.x)^2+(p.pos.z-q.z)^2>=49 then\n   data.ucobAddsLiquidRoute181=nil;self.used=true return\n  end\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "[LPDU] P4 Liquid Hell - L4 South Edge Volley Route",
							uuid = "65c098df-00e3-7835-a881-25f1545ea11e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 917.7,
				name = "[LPDU] P4 Liquid Hell - L4 South Edge Volley Route",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = 9,
				timerStartOffset = -4,
				uuid = "6c63934c-b5ca-0703-a80b-33e42c46697e",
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
							actionLua = "data.ucobAddsLiquidRoute181={hits=0,expires=Now()+16000}\nself.used=true",
							name = "P4 Liquid Hell - South Route Reset",
							uuid = "39c9ca27-fe09-4726-883a-a943dbb4769e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				mechanicTime = 917.7,
				name = "[LPDU] P4 Liquid Hell - South Route Reset",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = -2,
				timerStartOffset = -4,
				uuid = "b14268fe-c0bb-bbe6-a340-dface80cfe1b",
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
							actionLua = "local s=data.ucobAddsLiquidRoute181\nif not s or Now()>=s.expires or s.hits>=5 then self.used=true return end\nif eventArgs.castPosX==nil or eventArgs.castPosZ==nil then self.used=true return end\ns.hits=s.hits+1\ns.last={x=eventArgs.castPosX,z=eventArgs.castPosZ}\nif s.hits==5 then s.expires=Now()+2500 end\nself.used=true",
							conditions = 
							{
								
								{
									"af98829b-ae81-5a1d-b1b2-c63f3f3cb594",
									true,
								},
							},
							name = "P4 Liquid Hell - Five Puddle Progress",
							uuid = "f275129c-0186-ac0b-af88-07659d9e3cf2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9901,
							},
							uuid = "af98829b-ae81-5a1d-b1b2-c63f3f3cb594",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 917.7,
				name = "[LPDU] P4 Liquid Hell - Five Puddle Progress",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = 7,
				timerStartOffset = -1,
				uuid = "976a2b32-7cee-13bd-8002-7211014a7c2e",
				version = 2,
			},
		},
	},
	[182] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "7bb30f53-3286-e2ac-83f6-1b760ef87d8b",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch182\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch182=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"e025b971-9f7a-e069-887a-e673130ba926",
									true,
								},
							},
							name = "Adds triple Hatch target and link capture",
							uuid = "0ea5148f-ae28-d7e4-9e22-a76d50375f93",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "e025b971-9f7a-e069-887a-e673130ba926",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 926.5,
				name = "Adds triple Hatch target and link capture",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "379f7954-6a97-6a06-b7fc-2df057776cf7",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal s=data.ucobMultiHatch182\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\nif not s.assignments then\n if Now()-s.lastMarker<150 then self.used=true return end\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=3 or #s.links<3 then self.used=true return end\n -- Fixed roster priority: L1,L2,L3,L4,right R1,right R2,right R3,right R4.\n -- Marked players and unmarked backups are each ranked independently.\n local function match(ids,links)\n  local result={}\n  for i=1,#links do result[i]=ids[i] end\n  return result\n end\n local links={}\n for i=1,3 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n assigned={}\n local used={}\n local function take(slot,index)\n  local id=R.idOf(slot)\n  if s.targets[id] then assigned[index]=id used[id]=true end\n end\n take(\"M1\",1) take(\"M2\",2)\n for _,slot in ipairs({\"R1\",\"R2\",\"M1\",\"M2\"}) do\n  local id=R.idOf(slot)\n  if s.targets[id] and not used[id] then\n   local index=not assigned[3] and 3 or not assigned[1] and 1 or 2\n   assigned[index]=id used[id]=true\n  end\n end\n s.assignments={}\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,linkIndex=i,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\nif not pair or pair.phase>=1 then self.used=true return end\n-- North links soak first. South receives only its entry arrow after Twister.\nlocal link=pair.link\nlocal dest=link\nif pair.linkIndex==3 and not s.ready then self.used=true return end\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "[LPDU] P4 Hatch - Assigned Link and South Twister Staging",
							uuid = "0d5f2986-227a-04dd-b403-c5f24610270a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 926.5,
				name = "[LPDU] P4 Hatch - Assigned Neurolink Entry",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "ffd1fc69-f96c-8884-943b-93b5b1438a65",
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
							actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal s=data.ucobMultiHatch182\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"1ece7599-9b7b-6512-a500-7e5d6a896a09",
									true,
								},
							},
							name = "Adds triple Hatch individual soak resolution",
							uuid = "af95f55c-fed0-cb31-9138-5245dc89bdab",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "1ece7599-9b7b-6512-a500-7e5d6a896a09",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 926.5,
				name = "Adds triple Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "6962ff5e-5ff0-864e-aed3-43ab0972347a",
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
							actionLua = "local s=data.ucobMultiHatch182\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"914f91a5-09e6-d1f8-a1e9-38c741d0cc01",
									true,
								},
							},
							name = "Adds triple Hatch wait for Twister",
							uuid = "89893ce1-f53e-3c07-827e-5b48f147a099",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "914f91a5-09e6-d1f8-a1e9-38c741d0cc01",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 926.5,
				name = "Adds triple Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "35b899ef-c4a1-53af-bbed-2a525ac8c683",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertTTS = true,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"626006ba-1748-f199-8dc4-2e15642573cb",
									true,
								},
							},
							uuid = "72a9f84b-dc24-8ae5-b729-4fd9e94674ee",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch182\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"626006ba-1748-f199-8dc4-2e15642573cb",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "aa08bdf2-e229-50b4-bf55-3368944412fd",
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
							conditionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch182\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nif Now()-s.started>25000 then return false end\nlocal a=s.assignments and s.assignments[p.id]\nif not a then return false end\nreturn a.target==p.id and a.phase==0 and (a.linkIndex~=3 or s.ready)",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "626006ba-1748-f199-8dc4-2e15642573cb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				loop = true,
				mechanicTime = 926.5,
				name = "[LPDU] P4 Hatch - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "d389699a-19bc-c665-9594-faf8f9ed81a2",
				version = 2,
			},
		},
	},
	[183] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "ba50188a-9f7d-38e6-9659-757e2c6c8330",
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
							actionLua = "data.ucobAddsTwister183={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"3ea09589-3796-be8e-a429-14ac328bd9da",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "4ddc968d-af0c-66c3-b8c0-8461d3ae4623",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "3ea09589-3796-be8e-a429-14ac328bd9da",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 930.7,
				name = "[LPDU] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 183,
				timerStartOffset = -5,
				uuid = "f96fba9d-0041-bfc5-8624-68336fc9c96d",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister183\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch182\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=math.rad(22.5+rank[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(a)*9,y=0,z=-math.cos(a)*9}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "6fa83164-5d21-9dde-8703-0ee627e28597",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 930.7,
				name = "[LPDU] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 183,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "bb928723-b265-002a-ae98-ff3404dfcc8a",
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
							actionLua = "data.ucobAddsTwister183=nil\nself.used=true",
							conditions = 
							{
								
								{
									"8d4eddd3-ad9b-9d2e-8b74-c4db101b8577",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "0b855606-bc0c-ac8a-818b-cee4c327cee3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "8d4eddd3-ad9b-9d2e-8b74-c4db101b8577",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 930.7,
				name = "[LPDU] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 183,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "5eea61e9-23cc-faf9-b1dd-43bb01750733",
				version = 2,
			},
		},
	},
	[184] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "9457149c-9567-4b7a-a93f-6a6a6a60fda6",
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
							actionLua = "local t=eventArgs.line.line\nlocal seq=nil\nlocal north=false\nif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917};north=true\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918};north=true end\nif seq then data.ucobAddsQuote184={seq=seq,step=1,north=north,expires=Now()+16000} end\nself.used=true",
							name = "Adds Nael Quote - Sequence capture",
							uuid = "889c64d4-ff2b-0761-b3e0-bf65570f503c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 934.7,
				name = "[LPDU] Adds Nael Quote - Sequence capture",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 14,
				timerStartOffset = -3,
				uuid = "0d716a8e-2680-ceaa-aadc-f3fc8851283f",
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
							actionLua = "local cast=eventArgs\nif cast.entityContentID~=2612 then return end\nlocal hit=cast.spellID\nlocal s=data.ucobAddsQuote184\nlocal progress=data.ucobAddsQuote184Hits\nif not progress then\n progress={count=0}\n data.ucobAddsQuote184Hits=progress\nend\nif progress.count>=3 then self.used=true return end\nprogress.count=progress.count+1\nif hit==9918 and progress.countdown then\n AnyoneCore.removeTimedWorldText(progress.countdown)\n progress.countdown=nil\nend\nlocal previous=progress.lastHit\nprogress.lastHit=hit\nlocal nextSpell\nif s and s.seq[s.step]==hit then\n s.step=s.step+1\n nextSpell=s.seq[s.step]\n if not nextSpell then data.ucobAddsQuote184=nil end\nend\n-- Across the supported quotes, these two observed pairs always lead to spread.\nlocal observedSpread=progress.count==2 and ((previous==9916 and hit==9915) or (previous==9915 and hit==9917))\nif (nextSpell==9918 or observedSpread) and not progress.countdown then\n local player=TensorCore.mGetPlayer()\n if player and player.alive then\n  progress.countdown=AnyoneCore.addWorldTextCountdownOnEnt(3100,player.id,0xFFFFFFFF,true,1.2,1.8,0,\"Spread \")\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"63968660-c2dd-935a-8f12-ed1383ea519a",
									true,
								},
							},
							name = "Adds Nael Quote - Advance on hit",
							uuid = "17a56d71-8f09-3e6b-8412-5adbf4750969",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
							},
							uuid = "63968660-c2dd-935a-8f12-ed1383ea519a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 934.7,
				name = "[LPDU] Adds Nael Quote - Advance on hit",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "c02555ea-6385-0311-88ec-4733aa24b4ca",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote184\nif not s or Now()>=s.expires or s.seq[s.step]~=9917 then self.used=true return end\nlocal x,y,z,active=Argus.getWaymarkInfo(s.north and 8 or 5)\nif not active then self.used=true return end\nlocal dest={x=x,y=y,z=z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Adds Thermionic Beam - Quote stack",
							uuid = "f975fe42-5ae8-206c-9b66-137e0ac119b0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 934.7,
				name = "[LPDU] Adds Thermionic Beam - Quote stack",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "831a13de-04cf-fa9f-93a8-a8a9d60b1fcc",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote184\nif not s or Now()>=s.expires then self.used=true return end\nlocal next=s.seq[s.step]\nif next~=9918 and next~=9915 and next~=9916 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=math.rad(22.5+rank[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(a)*9,y=0,z=-math.cos(a)*9}\nif next~=9918 then\n local n=nil\n for _,e in pairs(EntityList(\"\")) do if e.contentid==2612 then n=e.pos;break end end\n if not n then self.used=true return end\n local dx,dz=dest.x-n.x,dest.z-n.z;local length=math.sqrt(dx*dx+dz*dz)\n if next==9916 then\n  local r=math.sqrt(n.x*n.x+n.z*n.z)\n  if r<1 then self.used=true return end\n  dest={x=n.x-n.x/r*2,y=n.y,z=n.z-n.z/r*2}\n elseif length<10 then\n  if length<0.1 then self.used=true return end\n  dest={x=n.x+dx/length*10,y=n.y,z=n.z+dz/length*10}\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P4 Adds Quote - Quickmarch Spread and In/Out",
							uuid = "32054e3f-e379-a0d1-b97d-05f92d0420f7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 934.7,
				name = "[LPDU] P4 Adds Quote - Quickmarch Spread and In/Out",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "c7c9d6a8-a68b-b5aa-adcf-137b638a2247",
				version = 2,
			},
		},
	},
	[185] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "9fe18642-d200-f630-a29a-eb5d52a55782",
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
							actionLua = "data.ucobAddsTwister185={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"bb2369f4-1dc2-3a9f-9a13-deefe50768ab",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "d6b8f79d-6a02-ff82-8781-6c09a930b6fa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "bb2369f4-1dc2-3a9f-9a13-deefe50768ab",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 947.9,
				name = "[LPDU] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 185,
				timerStartOffset = -5,
				uuid = "6a7cffff-f64c-f4fe-815b-aa6f46311f18",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister185\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch182\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal a=math.rad(22.5+rank[slot]*45)\nlocal dest={x=(left and -1 or 1)*math.sin(a)*9,y=0,z=-math.cos(a)*9}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "610602c8-e40c-7ef5-96fe-54575218f064",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 947.9,
				name = "[LPDU] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 185,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "35b89789-d33a-d277-b64a-c32039f52f2f",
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
							actionLua = "data.ucobAddsTwister185=nil\nself.used=true",
							conditions = 
							{
								
								{
									"e58aecab-98d0-83ea-a459-c6a1cae65252",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "f1657030-55cb-85f8-993e-0f64603aec15",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "e58aecab-98d0-83ea-a459-c6a1cae65252",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 947.9,
				name = "[LPDU] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 185,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "19746a2d-d07a-47ee-ac21-674c69e8db2e",
				version = 2,
			},
		},
	},
	[193] = 
	{
		
		{
			data = 
			{
				name = "Find Target",
				uuid = "1681c877-d92e-b38a-8a6d-eae5f41afd6a",
				version = 2,
			},
			inheritedObjectUUID = "7820619a-34c4-888f-8f5a-f5e95e1da9d7",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "3ea2bb4b-0f07-3972-88ad-81cb06f4bdd0",
								version = 2.1,
							},
							inheritedObjectUUID = "f81c3671-7e28-feaf-b18a-c93a8a609852",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"e38605e6-db29-e44f-a6b0-f9883be0bfe5",
											true,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"635bfcd1-217c-260a-87c9-64c06cbddb4e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then return false end\nlocal root=profileStore or (_G and profileStore)\nlocal settings=root and root.values\nreturn settings~=nil and settings.LPDU_UCOB_AutoTarget~=false",
								dequeueIfLuaFalse = true,
								name = "LPDU targeting enabled; no AutoSim owner",
								uuid = "e38605e6-db29-e44f-a6b0-f9883be0bfe5",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Draw Exaflares",
				uuid = "b157ced2-ce8f-cfba-958b-da31f3aafa52",
				version = 2,
			},
			inheritedObjectUUID = "3301ef44-bece-80b8-862f-e2c351c2f32a",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[194] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "b2dc58e0-3592-4471-9883-a39e33cfc831",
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
							actionLua = "local cast=eventArgs\nlocal duration=cast.channelTimeMax*1000\nlocal state={target=cast.targetID,boss=cast.entityID,expires=Now()+duration+500}\nlocal previous=data.ucobAfah194\nif previous and previous.countdown then AnyoneCore.removeTimedWorldText(previous.countdown) end\ndata.ucobAfah194=state\nlocal target=TensorCore.mGetEntity(cast.targetID)\nif duration>0 and target and target.alive then\n state.countdown=AnyoneCore.addWorldTextCountdownOnEnt(duration,target.id,0xFFFFFFFF,true,1.35,2.3,0,\"Morn Afah \")\nend\nif duration>0 and (not previous or Now()>=previous.expires) then\n TensorCore.addAlertText(3000, \"Stack\", 1, 2, true, 75)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"c3f6acbd-1820-ad4e-bfc6-dce5736c8ff0",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "0a79dbdb-2fdc-c8a0-a019-a92b331f675f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "c3f6acbd-1820-ad4e-bfc6-dce5736c8ff0",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1251.1,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 194,
				timerStartOffset = -8,
				uuid = "303fa719-e1df-520e-a07d-0cf559379292",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah194\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.boss)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden dps Morn Afah personal stack arrow",
							uuid = "11d9c061-6107-5869-a1a0-b3628b506a75",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1251.1,
				name = "[LPDU] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 194,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "e1b2d8cd-b685-35a6-9e74-aac71a0e1a3f",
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
							actionLua = "local state=data.ucobAfah194\nif state and state.countdown then AnyoneCore.removeTimedWorldText(state.countdown) end\ndata.ucobAfah194=nil\nself.used=true",
							conditions = 
							{
								
								{
									"ebbbfa0f-260d-bd2b-ba7b-a145b1a80343",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "b68242a8-6af6-93db-9345-f96196b9bb26",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "ebbbfa0f-260d-bd2b-ba7b-a145b1a80343",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1251.1,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 194,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "8ba84e48-e8ba-44dc-8477-37d8208043f7",
				version = 2,
			},
		},
	},
	[195] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "777abdc7-f54a-84c3-9206-3038b1dd0a0c",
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
							actionLua = "data.ucobMorn195={target=eventArgs.targetID,started=Now(),hits=0}\nself.used=true",
							conditions = 
							{
								
								{
									"23c21a82-2006-50dc-aaca-5001fa89a89f",
									true,
								},
							},
							name = "Golden shared Akh Morn capture",
							uuid = "3cf77f06-ad8e-e482-81ea-da44ad20f4b1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "23c21a82-2006-50dc-aaca-5001fa89a89f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1257.5,
				name = "Golden shared Akh Morn capture",
				timeRange = true,
				timelineIndex = 195,
				timerStartOffset = -5,
				uuid = "586386c9-de9b-c1fc-ad92-22c787061e7d",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"T1\" and slot~=\"T2\" then self.used=true return end\nlocal s=data.ucobMorn195\nif not s or Now()-s.started>14000 then self.used=true return end\nlocal dest={x=0,y=0,z=-9}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden shared Akh Morn tank arrow",
							uuid = "97872b1a-b966-3113-82d6-4a8aa2034ea3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1257.5,
				name = "[LPDU] P5 Shared Akh Morn - Tank Arrow",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 8,
				timerStartOffset = -3,
				uuid = "98e5ac9e-1c45-5453-9224-d5d17f0b4ff0",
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
							actionLua = "local s=data.ucobMorn195\nif s then s.hits=s.hits+1 if s.hits>=3 then data.ucobMorn195=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"611a3dd3-1b7b-d689-a440-dc7aa5511a51",
									true,
								},
							},
							name = "Golden shared Akh Morn final hit cleanup",
							uuid = "5a2cac0b-f0d8-ce6c-88e3-ee379ee38da1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "611a3dd3-1b7b-d689-a440-dc7aa5511a51",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1257.5,
				name = "Golden shared Akh Morn final hit cleanup",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "b16425f6-c560-8fed-8fbe-aaa8b7088f1d",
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
							actionLua = "data.ucobGoldenAkhDanger195={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"36e31511-4a5d-2f4f-94fe-41055cdd1056",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "fbff14e8-7683-003f-9080-71308927f4b7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "36e31511-4a5d-2f4f-94fe-41055cdd1056",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1257.5,
				name = "[LPDU] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 195,
				timerStartOffset = -6,
				uuid = "04a2f2d0-b08a-295e-a803-3dee41acbe83",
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
							actionLua = "local s=data.ucobGoldenAkhDanger195\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "164716b9-ca92-0143-8c1f-02583eee5032",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1257.5,
				name = "[LPDU] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "a9ead667-c610-c40b-8c27-4422e9b18cb2",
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
							actionLua = "local s=data.ucobGoldenAkhDanger195\nif s then s.hits=s.hits+1;if s.hits>=3 then data.ucobGoldenAkhDanger195=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"a6cd269f-0873-62f9-83e0-081e8f94f62c",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "f5b6d32c-c5b6-f8bd-b73a-cb80afbc44a6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "a6cd269f-0873-62f9-83e0-081e8f94f62c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1257.5,
				name = "[LPDU] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "8977de63-72d9-07cb-b7f1-29dbe016097d",
				version = 2,
			},
		},
	},
	[196] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Draws",
				uuid = "8b7bcc2a-1d39-4698-902f-200251a2307b",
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
							actionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.LPDU_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-LPDU.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.LPDU_UCOB_SettingsStore=profileStore\nend\n\nif profileStore.values.LPDU_UCOB_GoldenExaflares ~= \"Subtractive\" then\n profileStore.values.LPDU_UCOB_GoldenExaflares = \"Exaflares\"\nend\n\ndata.ucobLPDUExaflares={lines={},captured=0}\nself.used=true",
							conditions = 
							{
								
								{
									"257d4417-ac9e-8a60-b1b3-2bc6089efbeb",
									true,
								},
							},
							name = "Native Wave Reset",
							uuid = "0884530c-aff8-0974-9afc-e55c5b7a84b4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9967,
							},
							uuid = "257d4417-ac9e-8a60-b1b3-2bc6089efbeb",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 1270,
				name = "[LPDU] P5 Exaflares - Native Wave Reset",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "7249c458-4685-39bd-b39d-874b32532a0f",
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
							actionLua = "local cast=eventArgs\nlocal entity=TensorCore.mGetEntity(cast.entityID)\nlocal pos=entity and entity.pos\nif not pos or type(pos.h)~=\"number\" or not cast.channelTimeMax then return end\nlocal state=data.ucobLPDUExaflares\nif not state then\n state={lines={},captured=0}\n data.ucobLPDUExaflares=state\nend\nif not state.lines[entity.id] then\n local now=Now()\n state.lines[entity.id]={\n  x=pos.x,y=pos.y,z=pos.z,dx=math.sin(pos.h)*8,dz=math.cos(pos.h)*8,\n  nextAt=now+cast.channelTimeMax*1000+300,expires=now+20000\n }\n state.captured=state.captured+1\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9802f05f-6b7a-5765-b880-36153eafb619",
									true,
								},
							},
							name = "Lj style rolling three circles",
							uuid = "7c7ef08f-6ae4-50e8-9a4c-e3a8ba506321",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9968,
							},
							uuid = "9802f05f-6b7a-5765-b880-36153eafb619",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 1270,
				name = "[LPDU] P5 Exaflares - Lj Style Three Blast Preview",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "4fabd904-c2cd-f62c-b752-4b6ff98ea8f8",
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
							actionLua = "local state=data.ucobLPDUExaflares\nlocal line=state and state.lines[eventArgs.entityID]\nif not line then return end\nlocal now=Now()\n-- Only a real blast moves a lane on. A cast event that arrives well before the expected blast (the one that comes with the lane's first telegraph) is ignored, so the stored position never runs a step ahead of the lane's timer.\nif now<line.nextAt-900 then self.used=true return end\nline.x,line.z=line.x+line.dx,line.z+line.dz\nline.nextAt=now+1500\n-- A lane that is still moving inward can start outside the arena.\nif line.x^2+line.z^2>27^2 and line.x*line.dx+line.z*line.dz>=0 then\n state.lines[eventArgs.entityID]=nil\nend\nself.used=true",
							conditions = 
							{
								
								{
									"d2beb6a6-dc7a-b6ac-abe9-21b2f8595c46",
									true,
								},
							},
							name = "Native Blast Advance and Cleanup",
							uuid = "005ea072-74e9-2032-9356-3b75e3512d55",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9968,
								9969,
							},
							uuid = "d2beb6a6-dc7a-b6ac-abe9-21b2f8595c46",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 1270,
				name = "[LPDU] P5 Exaflares - Native Blast Advance and Cleanup",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "2ab0328e-0499-b626-9736-d1c4c13dda33",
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
							actionLua = "local s=data.ucobLPDUExaflares\nif not s then self.used=true return end\nlocal now=Now()\nif not s.colors then\n s.colors={outline=GUI:ColorConvertFloat4ToU32(1,0.25,0.05,0.9),base=GUI:ColorConvertFloat4ToU32(1,0.25,0.05,0.07),fill=GUI:ColorConvertFloat4ToU32(1,0.25,0.05,0.4)}\nend\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nfor id,q in pairs(s.lines) do\n if now>=q.expires or now>q.nextAt+500 then\n  s.lines[id]=nil\n else\n  for j=0,2 do\n   local x,z=q.x+j*q.dx,q.z+j*q.dz\n   local due=q.nextAt+j*1500\n   local remaining=due-now\n   if remaining<=4000 and x*x+z*z<=27*27 then\n    Argus.addCircleFilled(x,q.y,z,6,50,s.colors.base,s.colors.outline,1.5,0,1,0,false,flags)\n    local progress=math.max(0,math.min(1,1-remaining/4000))\n    if progress>0 then\n     Argus.addCircleFilled(x,q.y,z,6*math.sqrt(progress),50,s.colors.fill,nil,0,0,1,0,false,flags)\n    end\n   end\n  end\n end\nend\nself.used=true",
							name = "Early Circles with Progressive Fill",
							uuid = "81eda5e7-707e-559d-b871-02d8dd4d2d4c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Draws",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 1270,
				name = "[LPDU] P5 Exaflares - Early Circles with Progressive Fill",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "8c5b6981-fee6-6003-9b5f-be36dcc9ce7b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "76710157-7d5b-ab6b-99fc-bf62427b6477",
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
							actionLua = "local state=data.ucobLPDUExaflares\nif not state or not next(state.lines) then return end\nlocal store=_G.LPDU_UCOB_SettingsStore\nlocal subtractive=store and store.values.LPDU_UCOB_GoldenExaflares==\"Subtractive\"\nlocal now=Now()\n-- Both modes carve out each lane's next three blasts (the pending one plus two ahead).\nlocal lastStep=2\n-- A lane whose blast event is late keeps moving on its own timer (one step per 1.55 s) instead of vanishing, so the draw never goes blank while a lane is still live.\nlocal function lateSteps(line)\n local late=now-line.nextAt-300\n if late<=0 then return 0 end\n return math.floor(late/1550)+1\nend\nlocal hasBlast=false\nfor _,line in pairs(state.lines) do\n if now<line.expires then\n  local first=lateSteps(line)\n  for step=first,first+lastStep do\n   local x,z=line.x+line.dx*step,line.z+line.dz*step\n   if x*x+z*z<=27*27 then\n    hasBlast=true\n    break\n   end\n  end\n end\nend\nif not hasBlast then return end\nlocal flags=Argus2.RenderFlags\nlocal channel=Argus2.getNextUnusedChannel(true)\nif not channel or channel==0 then return end\nlocal baseFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUSION_BASE\nlocal maskFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUDE\nlocal mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,channel,maskFlags)\nlocal preview\nif subtractive then\n local safe=TensorCore.getStaticDrawer(0x5000FF00,1,channel,baseFlags)\n safe:addCircle(0,0,0,21,false,baseFlags)\nelse\n preview=TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2,channel,baseFlags)\n preview.gradientDistance=1.5\n preview.gradientIntensity=2\n preview.gradientMinOpacity=0.15\n mask:addDonut(0,0,0,21,60,false,maskFlags)\nend\nfor _,line in pairs(state.lines) do\n if now<line.expires then\n  local first=lateSteps(line)\n  for step=first,first+lastStep do\n   local x,z=line.x+line.dx*step,line.z+line.dz*step\n   if x*x+z*z<=27*27 then\n    if subtractive then\n     mask:addCircle(x,line.y,z,6,false,maskFlags)\n    else\n     preview:addCircle3D(x,line.y,z,6,0,0,false,baseFlags)\n    end\n   end\n  end\n end\nend\nself.used=true",
							name = "P5 Exaflares - Arena Edge Occluder",
							uuid = "7ffe25ae-547a-bdbd-a980-9958cfce1b58",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1270,
				name = "[LPDU] P5 Exaflares - Render selected draw mode",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "98466503-6775-1cf3-8eb5-1756bdd9b7a9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Testing",
				uuid = "3a84c2b7-8faf-7045-bbf8-451e321a4661",
			},
			objectType = "folder",
		},
	},
	[197] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "977de805-b0e5-70b4-9805-972c5372ac6b",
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
							actionLua = "data.ucobGoldenAkhDanger197={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"252588e2-1ea4-f016-a101-eaaee1ecd653",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "755a567e-f1cb-760a-845f-b7cb343a8b55",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "252588e2-1ea4-f016-a101-eaaee1ecd653",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1289.3,
				name = "[LPDU] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 197,
				timerStartOffset = -6,
				uuid = "f67bb3c3-c842-952e-bcb8-4f3364540348",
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
							actionLua = "local s=data.ucobGoldenAkhDanger197\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "2e8d4f85-7689-d79f-9d6b-48f17e560b21",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1289.3,
				name = "[LPDU] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 197,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "727f31da-b594-12b4-a9cf-61a3de28bda0",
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
							actionLua = "local s=data.ucobGoldenAkhDanger197\nif s then s.hits=s.hits+1;if s.hits>=4 then data.ucobGoldenAkhDanger197=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"28ea2445-1dbf-5d8b-bc27-66f18f6aae4d",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "3c804977-e4a5-5e3b-a14e-b8a1b8350258",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "28ea2445-1dbf-5d8b-bc27-66f18f6aae4d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1289.3,
				name = "[LPDU] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 197,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "8c230662-28e2-60ef-a00a-79e79b03b317",
				version = 2,
			},
		},
	},
	[198] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "8efcc061-900e-30e1-9f76-48a007dc6d53",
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
							actionLua = "local cast=eventArgs\nlocal duration=cast.channelTimeMax*1000\nlocal state={target=cast.targetID,boss=cast.entityID,expires=Now()+duration+500}\nlocal previous=data.ucobAfah198\nif previous and previous.countdown then AnyoneCore.removeTimedWorldText(previous.countdown) end\ndata.ucobAfah198=state\nlocal target=TensorCore.mGetEntity(cast.targetID)\nif duration>0 and target and target.alive then\n state.countdown=AnyoneCore.addWorldTextCountdownOnEnt(duration,target.id,0xFFFFFFFF,true,1.35,2.3,0,\"Morn Afah \")\nend\nif duration>0 and (not previous or Now()>=previous.expires) then\n TensorCore.addAlertText(3000, \"Stack\", 1, 2, true, 75)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2b65931a-9c84-92d3-8f11-2bc4648c195d",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "ce95297c-b719-86dd-9ffb-8353354a3c45",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "2b65931a-9c84-92d3-8f11-2bc4648c195d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1306.9,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 198,
				timerStartOffset = -8,
				uuid = "d64b4085-3c1e-1fd8-aaac-e927401690a4",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah198\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden support Morn Afah personal stack arrow",
							uuid = "91069956-8542-79cd-a436-db16280bf5df",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1306.9,
				name = "[LPDU] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 198,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "9b5157f3-5e76-6e74-a567-7e29e35e8eaf",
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
							actionLua = "local state=data.ucobAfah198\nif state and state.countdown then AnyoneCore.removeTimedWorldText(state.countdown) end\ndata.ucobAfah198=nil\nself.used=true",
							conditions = 
							{
								
								{
									"d0499529-1679-ca3b-b94e-7810843550ab",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "844412d2-62de-2a3b-925a-49c94e694a20",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "d0499529-1679-ca3b-b94e-7810843550ab",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1306.9,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 198,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "21d27e48-c8ad-55e4-bdd3-91ae9141ce64",
				version = 2,
			},
		},
	},
	[200] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "cdeea8f3-810b-b110-988f-c6da4234a115",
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
							actionLua = "local cast=eventArgs\nlocal duration=cast.channelTimeMax*1000\nlocal state={target=cast.targetID,boss=cast.entityID,expires=Now()+duration+500}\nlocal previous=data.ucobAfah200\nif previous and previous.countdown then AnyoneCore.removeTimedWorldText(previous.countdown) end\ndata.ucobAfah200=state\nlocal target=TensorCore.mGetEntity(cast.targetID)\nif duration>0 and target and target.alive then\n state.countdown=AnyoneCore.addWorldTextCountdownOnEnt(duration,target.id,0xFFFFFFFF,true,1.35,2.3,0,\"Morn Afah \")\nend\nif duration>0 and (not previous or Now()>=previous.expires) then\n TensorCore.addAlertText(3000, \"Stack\", 1, 2, true, 75)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"642bf278-889a-968d-a2d7-776596645f83",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "06ea3df1-f734-9c91-a994-79b1e02ea012",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "642bf278-889a-968d-a2d7-776596645f83",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1340.5,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 200,
				timerStartOffset = -8,
				uuid = "93e449e8-b55a-a1c4-a322-e9abb5e2e2b9",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah200\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden all Morn Afah personal stack arrow",
							uuid = "f2c11886-bbd6-add0-a314-acd99053ff95",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1340.5,
				name = "[LPDU] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 200,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "f1d41633-bad2-0f82-8088-68625afe836d",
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
							actionLua = "local state=data.ucobAfah200\nif state and state.countdown then AnyoneCore.removeTimedWorldText(state.countdown) end\ndata.ucobAfah200=nil\nself.used=true",
							conditions = 
							{
								
								{
									"72da2362-31e1-4f65-9888-bd586d857cfc",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "794e9e77-0bad-9d02-bd91-b2106b88cd93",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "72da2362-31e1-4f65-9888-bd586d857cfc",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1340.5,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 200,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "93fea73d-8d2a-4013-906a-00214c611339",
				version = 2,
			},
		},
	},
	[201] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "06e9f13c-af55-5950-8a4f-18aa82454c8f",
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
							actionLua = "data.ucobGoldenAkhDanger201={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"b6000bc6-6618-7cab-8d56-3b3b6cbc824f",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "ead4cd59-3b51-e3d3-818f-1fd4f24cbe29",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "b6000bc6-6618-7cab-8d56-3b3b6cbc824f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1352.7,
				name = "[LPDU] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 201,
				timerStartOffset = -6,
				uuid = "35fc1dad-24de-eebc-913a-ba857fb40d31",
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
							actionLua = "local s=data.ucobGoldenAkhDanger201\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "b1cac681-f51d-bca3-a768-20d3aa84f33b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1352.7,
				name = "[LPDU] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 201,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "90f15e16-f612-4b05-ab98-9ec5319ad4c8",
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
							actionLua = "local s=data.ucobGoldenAkhDanger201\nif s then s.hits=s.hits+1;if s.hits>=5 then data.ucobGoldenAkhDanger201=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"5b2f90e0-448f-2fc3-8e4c-551bfb2a67f3",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "b138143a-6bcd-d4f0-a408-2daada357704",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "5b2f90e0-448f-2fc3-8e4c-551bfb2a67f3",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1352.7,
				name = "[LPDU] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 201,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "8eca8271-c748-e3b0-99f5-6014581c9eb5",
				version = 2,
			},
		},
	},
	[203] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "5c3e459d-c049-2cb1-a770-8ae7ab0509c7",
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
							actionLua = "local cast=eventArgs\nlocal duration=cast.channelTimeMax*1000\nlocal state={target=cast.targetID,boss=cast.entityID,expires=Now()+duration+500}\nlocal previous=data.ucobAfah203\nif previous and previous.countdown then AnyoneCore.removeTimedWorldText(previous.countdown) end\ndata.ucobAfah203=state\nlocal target=TensorCore.mGetEntity(cast.targetID)\nif duration>0 and target and target.alive then\n state.countdown=AnyoneCore.addWorldTextCountdownOnEnt(duration,target.id,0xFFFFFFFF,true,1.35,2.3,0,\"Morn Afah \")\nend\nif duration>0 and (not previous or Now()>=previous.expires) then\n TensorCore.addAlertText(3000, \"Stack\", 1, 2, true, 75)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"ee38028e-9870-93ba-8ed7-456f5960226c",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "28d76725-400f-6770-a2ab-5441e01c13b9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "ee38028e-9870-93ba-8ed7-456f5960226c",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1390.6,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 203,
				timerStartOffset = -8,
				uuid = "5d92c3e2-b141-2388-a068-f3bf0cea449b",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah203\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden dps Morn Afah personal stack arrow",
							uuid = "ef550c88-3a31-6642-8962-51acaccf6d25",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1390.6,
				name = "[LPDU] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "8750562c-7dce-7a38-8b34-72df05ab529f",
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
							actionLua = "local state=data.ucobAfah203\nif state and state.countdown then AnyoneCore.removeTimedWorldText(state.countdown) end\ndata.ucobAfah203=nil\nself.used=true",
							conditions = 
							{
								
								{
									"911cddff-4a48-1432-b1d9-85f9b0da4b79",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "2a68fafb-0546-1927-bff9-bea2a7c41ec0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "911cddff-4a48-1432-b1d9-85f9b0da4b79",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1390.6,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "5d0a5521-0870-19a5-a248-69ea1d2d3b2b",
				version = 2,
			},
		},
	},
	[204] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "c3a6c10d-de87-d939-8a0c-93a6604da50e",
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
							actionLua = "data.ucobMorn204={target=eventArgs.targetID,started=Now(),hits=0}\nself.used=true",
							conditions = 
							{
								
								{
									"25efa7de-5890-c9e8-8f13-f4f93a9c0025",
									true,
								},
							},
							name = "Golden shared Akh Morn capture",
							uuid = "58602ec1-5985-17a3-8551-fb1b2a49911a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "25efa7de-5890-c9e8-8f13-f4f93a9c0025",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1402.7,
				name = "Golden shared Akh Morn capture",
				timeRange = true,
				timelineIndex = 204,
				timerStartOffset = -5,
				uuid = "856fe1bd-59ef-9d53-9cef-2f95e1560c52",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"T1\" and slot~=\"T2\" then self.used=true return end\nlocal s=data.ucobMorn204\nif not s or Now()-s.started>14000 then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden shared Akh Morn tank arrow",
							uuid = "99671d90-bdb3-7b5a-93a1-8375b93af153",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1402.7,
				name = "[LPDU] P5 Shared Akh Morn - Tank Arrow",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "8078bda5-dc83-c8e0-9df5-802d5598bd2f",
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
							actionLua = "local s=data.ucobMorn204\nif s then s.hits=s.hits+1 if s.hits>=6 then data.ucobMorn204=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"8bce3027-b029-3282-9f42-6f2fbde73a6f",
									true,
								},
							},
							name = "Golden shared Akh Morn final hit cleanup",
							uuid = "0687ec7c-ebee-8778-96ee-4b12ab74c3a2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "8bce3027-b029-3282-9f42-6f2fbde73a6f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1402.7,
				name = "Golden shared Akh Morn final hit cleanup",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "459de03d-5206-cece-b395-e38c7931d4f3",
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
							actionLua = "data.ucobGoldenAkhDanger204={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"768b0a9d-56ef-02de-89bb-c74747411b9e",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "38189bd3-f778-8a25-a37b-b5fc16a9bb5d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "768b0a9d-56ef-02de-89bb-c74747411b9e",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1402.7,
				name = "[LPDU] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 204,
				timerStartOffset = -6,
				uuid = "ca1d78ec-fd19-96a3-bd96-f9be7148983d",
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
							actionLua = "local s=data.ucobGoldenAkhDanger204\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "7b6556d7-feb7-af7b-9d6e-81b3b8eec8ed",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1402.7,
				name = "[LPDU] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "6b5e409e-9790-152b-8e20-90c0fa4726a9",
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
							actionLua = "local s=data.ucobGoldenAkhDanger204\nif s then s.hits=s.hits+1;if s.hits>=6 then data.ucobGoldenAkhDanger204=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"8fc1e759-d84f-28b8-a7c0-6f5482052b0f",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "2034a414-1a39-265c-8459-ef30355f7ce0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "8fc1e759-d84f-28b8-a7c0-6f5482052b0f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1402.7,
				name = "[LPDU] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "c01b9e66-9d27-9fab-9967-f7d94dd95c14",
				version = 2,
			},
		},
	},
	[206] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Personal Guidance",
				uuid = "586518e4-1520-66c3-aef2-ccceb2662121",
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
							actionLua = "local cast=eventArgs\nlocal duration=cast.channelTimeMax*1000\nlocal state={target=cast.targetID,boss=cast.entityID,expires=Now()+duration+500}\nlocal previous=data.ucobAfah206\nif previous and previous.countdown then AnyoneCore.removeTimedWorldText(previous.countdown) end\ndata.ucobAfah206=state\nlocal target=TensorCore.mGetEntity(cast.targetID)\nif duration>0 and target and target.alive then\n state.countdown=AnyoneCore.addWorldTextCountdownOnEnt(duration,target.id,0xFFFFFFFF,true,1.35,2.3,0,\"Morn Afah \")\nend\nif duration>0 and (not previous or Now()>=previous.expires) then\n TensorCore.addAlertText(3000, \"Stack\", 1, 2, true, 75)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"ec3b8c4a-2910-af91-8874-bba75902cf00",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "39cd8966-1cca-4733-b0d7-ba460950c052",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "ec3b8c4a-2910-af91-8874-bba75902cf00",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1441.6,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 206,
				timerStartOffset = -8,
				uuid = "6b7d04b8-8279-95a6-80dc-43b5a7b7ab33",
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
							actionLua = "local R=AnyoneCore and AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah206\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Golden all Morn Afah personal stack arrow",
							uuid = "36f36e96-36ea-31f7-a6c9-6b3f71fdd32d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1441.6,
				name = "[LPDU] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 206,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "b06d239a-09cd-7bae-96be-269a16cef127",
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
							actionLua = "local state=data.ucobAfah206\nif state and state.countdown then AnyoneCore.removeTimedWorldText(state.countdown) end\ndata.ucobAfah206=nil\nself.used=true",
							conditions = 
							{
								
								{
									"52341375-b8ca-c617-8b6a-bfe98e377e43",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "7c70454b-666b-1666-a0aa-7bc3575639a0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "52341375-b8ca-c617-8b6a-bfe98e377e43",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1441.6,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 206,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "dee47bc7-485d-b55c-b234-ac3debf6ba06",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "ucob",
	version = "1.0.3",
}



return tbl