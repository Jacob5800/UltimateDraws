local tbl = 
{
	[2] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "fd7f05ba-d9fc-3fbf-a216-2ed9efc4fb36",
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
							actionLua = "if not NecroAutoSimConfig then\n local C={enabled=true,killTime=600,uncertainty=10,buffEnabled=true,buffPct=10,casterDowntime=true,blacklistHands=true,autoTarget=true}\n local keys={'enabled','killTime','uncertainty','buffEnabled','buffPct','casterDowntime','blacklistHands','autoTarget'}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n C.path=folder..[[AA-Autosim-Necro.lua]]\n if FileExists(C.path) then\n  local s=FileLoad(C.path)\n  if type(s)=='table' then for _,k in ipairs(keys) do if type(s[k])==type(C[k]) then C[k]=s[k] end end end\n end\n C.killTime=math.max(420,math.min(658,math.floor(C.killTime)))\n C.uncertainty=math.max(0,math.min(30,math.floor(C.uncertainty)))\n C.buffPct=math.max(0,math.min(40,math.floor(C.buffPct)))\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local v={} for _,k in ipairs(keys) do v[k]=C[k] end\n  FileSave(C.path,v)\n end\n -- Forecast from 26 Necron EX pulls (5 reached P2, none cleared) + BossMod Ex5NecronStates.\n -- p2 = seconds since pull when Necron is targetable again after the jail intermission (logs: 297-311).\n function C.build(p2,known)\n  local A=TensorCore.API.TensorACR\n  A.setAutoSimKillTime(C.killTime)\n  A.clearAutoSimUncertainty()\n  A.addAutoSimUncertainty(0,1)\n  A.addAutoSimUncertainty(known and p2 or 240,known and C.uncertainty or math.max(7,C.uncertainty))\n  A.clearAutoSimPhases('FullDowntime');A.clearAutoSimPhases('CasterDowntime');A.clearAutoSimPhases('RaidBuff')\n  -- Hands adds 201-229 stay attackable (no downtime). Jail: boss gone 245, jail hands 259-272, boss back at p2.\n  A.addAutoSimPhase('FullDowntime',245,259)\n  A.addAutoSimPhase('FullDowntime',272,math.max(273,p2))\n  if C.casterDowntime then\n   -- consistent BLM cast gaps in 3/3 P2 pulls: Cold Grip lines, End's Embrace baits, Grand Cross towers\n   A.addAutoSimPhase('CasterDowntime',34,39);A.addAutoSimPhase('CasterDowntime',98,107);A.addAutoSimPhase('CasterDowntime',165,174)\n  end\n  if C.buffEnabled and C.buffPct>0 then\n   -- the 4-min party burst would land in adds/jail, so it is moved to P2 start and the cycle restarts there\n   local m=1+C.buffPct/100\n   for _,w in ipairs({{7,27},{127,147},{p2+3,p2+23},{p2+123,p2+143},{p2+243,p2+263}}) do\n    if w[1]<C.killTime then A.addAutoSimPhase('RaidBuff',w[1],math.min(w[2],C.killTime),m) end\n   end\n  end\n end\n NecroAutoSimConfig=C\nend\nlocal C=NecroAutoSimConfig\nlocal ch,any\nGUI:SetNextWindowSize(360,0,GUI.SetCond_FirstUseEver)\nif GUI:Begin('[AA] Autosim Necro',true) then\n C.enabled,ch=GUI:Checkbox('AutoSim forecast',C.enabled);any=any or ch\n C.killTime,ch=GUI:SliderInt('Kill time (s)',C.killTime,420,658);any=any or ch\n GUI:TextWrapped('Hard enrage is about 658 s (BossMod). Set this to your usual kill time.')\n C.uncertainty,ch=GUI:SliderInt('Kill time +/- (s)',C.uncertainty,0,30);any=any or ch\n C.buffEnabled,ch=GUI:Checkbox('Plan party burst windows',C.buffEnabled);any=any or ch\n C.buffPct,ch=GUI:SliderInt('Party burst strength (%)',C.buffPct,0,40);any=any or ch\n GUI:TextWrapped('Bursts at 0:07 and 2:07, then 4-min burst held for P2 start (not in adds/jail), then every 2 min.')\n C.casterDowntime,ch=GUI:Checkbox('Caster downtime (Cold Grip, baits, towers)',C.casterDowntime);any=any or ch\n C.blacklistHands,ch=GUI:Checkbox('No DoTs on hands (BRD/BLM/SAM/RPR)',C.blacklistHands);any=any or ch\n C.autoTarget,ch=GUI:Checkbox('Target Necron at pull',C.autoTarget);any=any or ch\nend\nGUI:End()\nif any then C.save() end",
							conditions = 
							{
								
								{
									"63669502-6168-e9b0-ab5a-92d8233d7f4e",
									true,
								},
							},
							name = "Settings window",
							uuid = "33464d3d-b10a-b19c-8564-ce36615099b0",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and not p.incombat",
							name = "Out of combat",
							uuid = "63669502-6168-e9b0-ab5a-92d8233d7f4e",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 13,
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Settings",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "f0138e63-fcef-4aef-82c9-ad93186ef64d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=AnyoneCore.Settings\nif s.DutyHelper then s.DutyHelper.enabled=false end\nif s.PrepullHelper then s.PrepullHelper.enabled=false end\nself.used=true",
							conditions = 
							{
								
								{
									"26462a4a-9859-e867-9564-63ea9d0ae58f",
									true,
								},
							},
							name = "Disable Duty and Prepull Helper",
							uuid = "cd38f9d3-43ed-c0ef-aac9-689a8fff265a",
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
							conditionLua = "local s=AnyoneCore and AnyoneCore.Settings\nreturn s~=nil and ((s.DutyHelper~=nil and s.DutyHelper.enabled==true) or (s.PrepullHelper~=nil and s.PrepullHelper.enabled==true))",
							dequeueIfLuaFalse = true,
							name = "Helpers still on",
							uuid = "26462a4a-9859-e867-9564-63ea9d0ae58f",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Helper setup",
				throttleTime = 2000,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "5f02e6fa-6d1a-2fcc-bac3-dfcccfc74d41",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\ndata.necroTarget=data.necroTarget or {}\nlocal st=data.necroTarget\nlocal cur=TensorCore.mGetTarget()\nif st.pending then\n if (cur and cur.id==st.pending) or Now()-st.at>=1500 then st.pending=nil end\n self.used=true return\nend\nif p.incombat or st.done then self.used=true return end\nlocal boss,best=nil,40*40\nfor _,e in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=14093}) or {}) do\n if e.alive and e.targetable and e.attackable and e.pos then\n  local dx,dz=e.pos.x-p.pos.x,e.pos.z-p.pos.z\n  if dx*dx+dz*dz<=best then boss,best=e,dx*dx+dz*dz end\n end\nend\nif not boss then self.used=true return end\nst.done=true\nif not (cur and cur.alive and cur.targetable and cur.attackable) then st.pending=boss.id;st.at=Now();Player:SetTarget(boss.id) end\nself.used=true",
							conditions = 
							{
								
								{
									"5021ddfc-df18-4073-91d6-e718d2527335",
									true,
								},
							},
							name = "Select Necron",
							uuid = "e7edb1aa-a27e-5246-9d85-077f9cb0d7ec",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not NecroAutoSimConfig or not NecroAutoSimConfig.autoTarget then return false end\nlocal st=data.necroTarget\nreturn (st~=nil and st.pending~=nil) or (not p.incombat and (st==nil or not st.done))",
							dequeueIfLuaFalse = true,
							name = "Targeting due",
							uuid = "5021ddfc-df18-4073-91d6-e718d2527335",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Target Necron at pull",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "6a262473-5a28-3de5-92d0-fbd92b2fa289",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "NecroAutoSimConfig.build(304,false)\nself.used=true",
							conditions = 
							{
								
								{
									"0cf43477-5f42-548f-bc2e-e9536111ea1e",
									true,
								},
							},
							name = "Build forecast",
							uuid = "48548d1e-6d3f-340f-af25-ac59a3483880",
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
							conditionLua = "local C=NecroAutoSimConfig\nif not C or not C.enabled then return false end\nlocal A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
							dequeueIfLuaFalse = true,
							name = "Enabled and ACR ready",
							uuid = "0cf43477-5f42-548f-bc2e-e9536111ea1e",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 16,
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Forecast on countdown",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "558dbffd-725e-ebab-a553-211c71c5f923",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.necroForecast=true\nNecroAutoSimConfig.build(304,false)\nself.used=true",
							conditions = 
							{
								
								{
									"035d31c3-43fe-57fc-a33a-a489812dce51",
									true,
								},
							},
							name = "Build forecast",
							uuid = "4e61f776-224f-3acb-b7ae-81174ae53341",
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
							conditionLua = "local C=NecroAutoSimConfig\nif not C or not C.enabled or data.necroForecast or eventArgs.entityContentID~=14093 then return false end\nlocal A=TensorCore.API.TensorACR\nif A.isAutoSimCapable()~=true or A.isAutoSimReady()~=true then return false end\nlocal ok,t=pcall(A.getAutoSimTime)\nreturn ok and type(t)=='number' and t>=0 and t<=60",
							dequeueIfLuaFalse = true,
							name = "First cast, not set",
							uuid = "035d31c3-43fe-57fc-a33a-a489812dce51",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 3,
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Forecast on first boss cast",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "c0411177-949e-f90e-9186-27f4bf683a0a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t=TensorCore.API.TensorACR.getAutoSimTime()\ndata.necroP2=t\nNecroAutoSimConfig.build(t,true)\nself.used=true",
							conditions = 
							{
								
								{
									"c3f8996e-5d66-96a7-88e0-7375fa4c1432",
									true,
								},
							},
							name = "Rebuild with real P2 start",
							uuid = "d61512d7-b4f9-2ed4-b685-0f69b9557103",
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
							conditionLua = "local C=NecroAutoSimConfig\nif not C or not C.enabled or data.necroP2 or eventArgs.entityContentID~=14093 then return false end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.targetable then return false end\nlocal A=TensorCore.API.TensorACR\nif A.isAutoSimCapable()~=true or A.isAutoSimReady()~=true then return false end\nlocal ok,t=pcall(A.getAutoSimTime)\nreturn ok and type(t)=='number' and t>=275 and t<=345",
							dequeueIfLuaFalse = true,
							name = "Necron back after jail",
							uuid = "c3f8996e-5d66-96a7-88e0-7375fa4c1432",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 26,
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Resync at P2 start",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "aa90fa0c-8e0e-a8c9-a85e-879dfd09ea74",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Icy Hands 14094 and Beckoning Hands 14096 live 4-13 s (adds phase and jail); BossMod ForbidDOTs.\nlocal p=TensorCore.mGetPlayer()\nlocal C=NecroAutoSimConfig\nif not p or not C then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal ids={14094,14096}\nlocal label='[AA] Autosim Necro hands'\nlocal eligible=C.blacklistHands and (p.job==23 or p.job==25 or p.job==34 or p.job==39)\nlocal st=NecroAutoSimDoT\nif st and (not eligible or st.job~=p.job) then\n for id,s in pairs(st.entries or {}) do\n  local e=s.entry\n  if e and e.enabled and e.allowIfTarget==false and e.allowSmartDoT==false then\n   if s.created then\n    e.enabled=false\n    if p.job==st.job and api.getBlacklistEntry(id) then\n     local cur=api.addBlacklistEntry(id)\n     if cur==e and cur.name==label then api.deleteBlacklistEntry(id) end\n    end\n   else e.enabled=s.enabled;e.allowIfTarget=s.allowIfTarget;e.allowSmartDoT=s.allowSmartDoT end\n  end\n end\n NecroAutoSimDoT=nil;st=nil\nend\nif eligible and not st then\n -- recorded before the attempt so an unsupported ACR is not retried every update\n NecroAutoSimDoT={job=p.job,entries={}}\n for _,id in ipairs(ids) do\n  local supported,exists=pcall(api.getBlacklistEntry,id)\n  if supported then\n   local ok,e=pcall(api.addBlacklistEntry,id,label)\n   if ok and e then\n    NecroAutoSimDoT.entries[id]={entry=e,created=not exists,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\n    e.enabled=true;e.allowIfTarget=false;e.allowSmartDoT=false\n   end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"8e6ac240-fe42-26e9-8830-c484d8c3abfd",
									true,
								},
							},
							name = "Apply or restore hands blacklist",
							uuid = "1af6bf78-718e-51e0-a120-bd1f7de79d97",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal C=NecroAutoSimConfig\nif not p or not C then return false end\nlocal eligible=C.blacklistHands and (p.job==23 or p.job==25 or p.job==34 or p.job==39)\nlocal st=NecroAutoSimDoT\nif st then return not eligible or st.job~=p.job end\nreturn eligible==true",
							dequeueIfLuaFalse = true,
							name = "Setup or cleanup due",
							uuid = "8e6ac240-fe42-26e9-8830-c484d8c3abfd",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Hands DoT blacklist",
				throttleTime = 2000,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "af091295-5662-cacc-8be0-ef1726d8710e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.necroCdCancelAt=Now()\nself.used=true",
							name = "Mark cancelled",
							uuid = "e2b71b78-509e-f6d6-af72-bcec28f7df43",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "AutoSim",
				eventType = 17,
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Countdown cancelled",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "a35cc738-25fd-2087-a346-81ace54b0a18",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 7546,
							conditions = 
							{
								
								{
									"8a7b05bf-5f9d-ce44-8ce9-bb8ab13308e4",
									true,
								},
								
								{
									"7986943b-143a-4712-b8e7-bc80b72ab2bf",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "True North",
							uuid = "742f13c4-6f3c-7ba9-9b3a-3b10d158a0ce",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							actionID = 34646,
							conditions = 
							{
								
								{
									"54709885-0cab-4293-8bd3-f1fa598f7c1c",
									true,
								},
								
								{
									"aaef4a96-13d6-b28c-a18c-5daf6be032ae",
									true,
								},
								
								{
									"65e380ac-47bc-7871-aaf7-38cc9a63f7f0",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Slither to Necron",
							targetType = "Current Target",
							uuid = "17daa470-416a-117c-9cb7-d1a1396e68fd",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							actionID = 7492,
							conditions = 
							{
								
								{
									"06e953b5-fcd5-dc02-9d30-e7c88bd6d2d5",
									true,
								},
								
								{
									"aaef4a96-13d6-b28c-a18c-5daf6be032ae",
									true,
								},
								
								{
									"65e380ac-47bc-7871-aaf7-38cc9a63f7f0",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Gyoten to Necron",
							targetType = "Current Target",
							uuid = "80117ab1-2b57-22f1-8180-8cd679b4857c",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t=TensorCore.mGetTarget()\nif t and t.pos then Player:SetFacing(t.pos.x,t.pos.y,t.pos.z) end\nself.used=true",
							conditions = 
							{
								
								{
									"19e3b028-da10-f832-83ae-62f8e10375a9",
									true,
								},
								
								{
									"aaef4a96-13d6-b28c-a18c-5daf6be032ae",
									true,
								},
								
								{
									"65e380ac-47bc-7871-aaf7-38cc9a63f7f0",
									true,
								},
							},
							name = "Face Necron",
							uuid = "2c68b221-1615-624b-ba27-51501c185ac3",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							actionID = 24401,
							conditions = 
							{
								
								{
									"19e3b028-da10-f832-83ae-62f8e10375a9",
									true,
								},
								
								{
									"aaef4a96-13d6-b28c-a18c-5daf6be032ae",
									true,
								},
								
								{
									"65e380ac-47bc-7871-aaf7-38cc9a63f7f0",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Hell's Ingress toward Necron",
							uuid = "b88430ed-ccff-0404-9969-40fe13fc2716",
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
							conditionLua = "local j=Player.job\nreturn j==20 or j==22 or j==30 or j==34 or j==39 or j==41",
							dequeueIfLuaFalse = true,
							name = "Melee DPS",
							uuid = "8a7b05bf-5f9d-ce44-8ce9-bb8ab13308e4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local c=data.necroCdCancelAt\nif c and c>=eventArgs.timeQueued then return false end\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn left<=2000 and left>1000",
							name = "Countdown 2s",
							uuid = "7986943b-143a-4712-b8e7-bc80b72ab2bf",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local c=data.necroCdCancelAt\nif c and c>=eventArgs.timeQueued then return false end\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn left<=500 and left>-100",
							name = "Countdown 0.5s",
							uuid = "aaef4a96-13d6-b28c-a18c-5daf6be032ae",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not not (t and t.contentid==14093 and t.targetable and t.attackable)",
							name = "Necron targeted",
							uuid = "65e380ac-47bc-7871-aaf7-38cc9a63f7f0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==41",
							name = "VPR",
							uuid = "54709885-0cab-4293-8bd3-f1fa598f7c1c",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==34",
							name = "SAM",
							uuid = "06e953b5-fcd5-dc02-9d30-e7c88bd6d2d5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==39",
							name = "RPR",
							uuid = "19e3b028-da10-f832-83ae-62f8e10375a9",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 16,
				mechanicTime = 14.8,
				name = "[Necro AutoSim] Prepull True North and gap closer",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "863ada19-20a1-9f15-87ee-1dffd29aa2e7",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "necron-ex",
	version = "1.0.1",
}



return tbl