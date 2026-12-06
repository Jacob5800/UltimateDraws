local tbl = 
{
	[2] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "b5c3c197-8627-8573-ad40-f7693d6f0fe7",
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
							actionLua = "if not DoomtrainAutoSimConfig then\n local C={enabled=true,killTime=530,uncertainty=10,buffEnabled=true,buffPct=10,casterDowntime=true,meleeDowntime=true,autoTarget=true}\n local keys={'enabled','killTime','uncertainty','buffEnabled','buffPct','casterDowntime','meleeDowntime','autoTarget'}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n C.path=folder..[[AA-Autosim-Doomtrain.lua]]\n if FileExists(C.path) then\n  local s=FileLoad(C.path)\n  if type(s)=='table' then for _,k in ipairs(keys) do if type(s[k])==type(C[k]) then C[k]=s[k] end end end\n end\n C.killTime=math.max(450,math.min(655,math.floor(C.killTime)))\n C.uncertainty=math.max(0,math.min(30,math.floor(C.uncertainty)))\n C.buffPct=math.max(0,math.min(40,math.floor(C.buffPct)))\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local v={} for _,k in ipairs(keys) do v[k]=C[k] end\n  FileSave(C.path,v)\n end\n -- Forecast from the Hell on Rails EX pulls (kills at 514 and 534 s) + BossMod Ex7DoomtrainStates.\n -- A = seconds since pull when the Aether orb (14287) dies; P2 timings follow A. back = Doomtrain targetable again.\n function C.build(A0,known,back)\n  local A=TensorCore.API.TensorACR\n  A.setAutoSimKillTime(C.killTime)\n  A.clearAutoSimUncertainty()\n  A.addAutoSimUncertainty(0,1)\n  A.addAutoSimUncertainty(known and A0 or 150,known and C.uncertainty or math.max(7,C.uncertainty))\n  A.clearAutoSimPhases('FullDowntime');A.clearAutoSimPhases('MeleeDowntime');A.clearAutoSimPhases('CasterDowntime');A.clearAutoSimPhases('RaidBuff')\n  -- consistent all-player gaps in every logged pull\n  A.addAutoSimPhase('FullDowntime',52,58);A.addAutoSimPhase('FullDowntime',120,127);A.addAutoSimPhase('FullDowntime',152,160)\n  -- after the orb dies: boss away, targetable ~21 s later, reachable ~6 s after that\n  local ret=back and math.max(A0+1,back+6) or A0+28\n  A.addAutoSimPhase('FullDowntime',A0,ret)\n  A.addAutoSimPhase('FullDowntime',A0+63,A0+72);A.addAutoSimPhase('FullDowntime',A0+184,A0+197);A.addAutoSimPhase('FullDowntime',A0+262,A0+274)\n  if C.meleeDowntime then\n   -- melee ranged fillers (Piercing Talon, Throwing Dagger, Enpi) at 92-98 in 3/4 pulls (Electray car section)\n   A.addAutoSimPhase('MeleeDowntime',92,98)\n  end\n  if C.casterDowntime then\n   A.addAutoSimPhase('CasterDowntime',A0+149,A0+156);A.addAutoSimPhase('CasterDowntime',A0+294,A0+304)\n  end\n  if C.buffEnabled and C.buffPct>0 then\n   -- the 4-min party burst would land in the orb intermission, so it waits until the boss is back\n   local m=1+C.buffPct/100\n   local b3=math.max(247,ret+3)\n   for _,w in ipairs({{7,27},{127,147},{b3,b3+20},{b3+120,b3+140},{b3+240,b3+260}}) do\n    if w[1]<C.killTime then A.addAutoSimPhase('RaidBuff',w[1],math.min(w[2],C.killTime),m) end\n   end\n  end\n end\n DoomtrainAutoSimConfig=C\nend\nlocal C=DoomtrainAutoSimConfig\nlocal ch,any\nGUI:SetNextWindowSize(360,0,GUI.SetCond_FirstUseEver)\nif GUI:Begin('[AA] Autosim Doomtrain',true) then\n C.enabled,ch=GUI:Checkbox('AutoSim forecast',C.enabled);any=any or ch\n C.killTime,ch=GUI:SliderInt('Kill time (s)',C.killTime,450,655);any=any or ch\n GUI:TextWrapped('Hard enrage is about 655 s (BossMod). Logged kills: 514 and 534 s.')\n C.uncertainty,ch=GUI:SliderInt('Kill time +/- (s)',C.uncertainty,0,30);any=any or ch\n C.buffEnabled,ch=GUI:Checkbox('Plan party burst windows',C.buffEnabled);any=any or ch\n C.buffPct,ch=GUI:SliderInt('Party burst strength (%)',C.buffPct,0,40);any=any or ch\n GUI:TextWrapped('Bursts at 0:07 and 2:07, then the 4-min burst waits for Doomtrain to return after the orb, then every 2 min.')\n C.meleeDowntime,ch=GUI:Checkbox('Melee downtime (Electray car, 1:32)',C.meleeDowntime);any=any or ch\n C.casterDowntime,ch=GUI:Checkbox('Caster downtime (P2 movement)',C.casterDowntime);any=any or ch\n C.autoTarget,ch=GUI:Checkbox('Target Doomtrain at pull',C.autoTarget);any=any or ch\nend\nGUI:End()\nif any then C.save() end",
							conditions = 
							{
								
								{
									"ca41d76e-cea2-0bf7-91b1-173dee6a9261",
									true,
								},
							},
							name = "Settings window",
							uuid = "7750877d-2c0e-ea05-bafa-e4547c334918",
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
							uuid = "ca41d76e-cea2-0bf7-91b1-173dee6a9261",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 13,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Settings",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "877884a2-3f3d-f742-a16a-750bde7a07bb",
				version = 2,
			},
		},
		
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
									"bff42a74-eacb-a105-a256-2bb3df1e500f",
									true,
								},
							},
							name = "Disable Duty and Prepull Helper",
							uuid = "ea04d4ea-5323-3a56-b1ce-01200f9462cf",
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
							uuid = "bff42a74-eacb-a105-a256-2bb3df1e500f",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Helper setup",
				throttleTime = 2000,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "c7399dae-f85e-50fa-8fbb-1835f2726c1b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\ndata.doomTarget=data.doomTarget or {}\nlocal st=data.doomTarget\nlocal cur=TensorCore.mGetTarget()\nif st.pending then\n if (cur and cur.id==st.pending) or Now()-st.at>=1500 then st.pending=nil end\n self.used=true return\nend\nif p.incombat or st.done then self.used=true return end\nlocal boss,best=nil,40*40\nfor _,e in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=14284}) or {}) do\n if e.alive and e.targetable and e.attackable and e.pos then\n  local dx,dz=e.pos.x-p.pos.x,e.pos.z-p.pos.z\n  if dx*dx+dz*dz<=best then boss,best=e,dx*dx+dz*dz end\n end\nend\nif not boss then self.used=true return end\nst.done=true\nif not (cur and cur.alive and cur.targetable and cur.attackable) then st.pending=boss.id;st.at=Now();Player:SetTarget(boss.id) end\nself.used=true",
							conditions = 
							{
								
								{
									"93852ee1-f1ec-8430-84f1-5b91eeca2d42",
									true,
								},
							},
							name = "Select Doomtrain",
							uuid = "30c1df81-260d-6d84-8904-18636547d72e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not DoomtrainAutoSimConfig or not DoomtrainAutoSimConfig.autoTarget then return false end\nlocal st=data.doomTarget\nreturn (st~=nil and st.pending~=nil) or (not p.incombat and (st==nil or not st.done))",
							dequeueIfLuaFalse = true,
							name = "Targeting due",
							uuid = "93852ee1-f1ec-8430-84f1-5b91eeca2d42",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Target Doomtrain at pull",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "12f4e155-4763-41c8-b959-53deda14059d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "DoomtrainAutoSimConfig.build(209,false)\nself.used=true",
							conditions = 
							{
								
								{
									"c4275ece-7f50-3aec-b06e-943c74bee2b9",
									true,
								},
							},
							name = "Build forecast",
							uuid = "ff96846d-e0ac-c95d-82d8-ebe26297d54a",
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
							conditionLua = "local C=DoomtrainAutoSimConfig\nif not C or not C.enabled then return false end\nlocal A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
							dequeueIfLuaFalse = true,
							name = "Enabled and ACR ready",
							uuid = "c4275ece-7f50-3aec-b06e-943c74bee2b9",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 16,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Forecast on countdown",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "fc292b3f-1480-148a-836c-4a1ed7bca657",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.doomForecast=true\nDoomtrainAutoSimConfig.build(209,false)\nself.used=true",
							conditions = 
							{
								
								{
									"4936d42f-35ae-68b2-8903-de454712584d",
									true,
								},
							},
							name = "Build forecast",
							uuid = "3ed8882e-be89-9318-96ed-c24f4ce38fee",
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
							conditionLua = "local C=DoomtrainAutoSimConfig\nif not C or not C.enabled or data.doomForecast or eventArgs.entityContentID~=14284 then return false end\nlocal A=TensorCore.API.TensorACR\nif A.isAutoSimCapable()~=true or A.isAutoSimReady()~=true then return false end\nlocal ok,t=pcall(A.getAutoSimTime)\nreturn ok and type(t)=='number' and t>=0 and t<=60",
							dequeueIfLuaFalse = true,
							name = "First cast, not set",
							uuid = "4936d42f-35ae-68b2-8903-de454712584d",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 3,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Forecast on first boss cast",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "169136b5-a926-a7c4-afc8-2651bd4c0c50",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t=TensorCore.API.TensorACR.getAutoSimTime()\ndata.doomA=t\nDoomtrainAutoSimConfig.build(t,true)\nself.used=true",
							conditions = 
							{
								
								{
									"12399821-dc8c-872d-9e48-9115e76a7a0b",
									true,
								},
							},
							name = "Rebuild from orb death",
							uuid = "d27ab769-8af5-c8e3-89c9-d75e06900fda",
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
							conditionLua = "local C=DoomtrainAutoSimConfig\nif not C or not C.enabled or data.doomA or eventArgs.entityContentID~=14287 then return false end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and e.targetable and e.alive then return false end\nlocal A=TensorCore.API.TensorACR\nif A.isAutoSimCapable()~=true or A.isAutoSimReady()~=true then return false end\nlocal ok,t=pcall(A.getAutoSimTime)\nreturn ok and type(t)=='number' and t>=170 and t<=260",
							dequeueIfLuaFalse = true,
							name = "Aether orb gone",
							uuid = "12399821-dc8c-872d-9e48-9115e76a7a0b",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 26,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Resync at orb death",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "428831ee-229c-c787-999c-f64bde8e1514",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t=TensorCore.API.TensorACR.getAutoSimTime()\ndata.doomBack=t\nlocal a=data.doomA or (t-21)\ndata.doomA=a\nDoomtrainAutoSimConfig.build(a,true,t)\nself.used=true",
							conditions = 
							{
								
								{
									"f8ef8f16-493e-3866-b1cd-49e45285937f",
									true,
								},
							},
							name = "Rebuild with boss return",
							uuid = "a0b211e1-382c-5f95-b25b-29e88fc8a737",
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
							conditionLua = "local C=DoomtrainAutoSimConfig\nif not C or not C.enabled or data.doomBack or eventArgs.entityContentID~=14284 then return false end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.targetable then return false end\nlocal A=TensorCore.API.TensorACR\nif A.isAutoSimCapable()~=true or A.isAutoSimReady()~=true then return false end\nlocal ok,t=pcall(A.getAutoSimTime)\nreturn ok and type(t)=='number' and t>=190 and t<=290",
							dequeueIfLuaFalse = true,
							name = "Doomtrain back after orb",
							uuid = "f8ef8f16-493e-3866-b1cd-49e45285937f",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 26,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Resync at boss return",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "26b81585-9654-d52f-a780-11a7221c5902",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.doomCdCancelAt=Now()\nself.used=true",
							name = "Mark cancelled",
							uuid = "3c3e5038-892e-63b2-8701-a08756f621f4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "AutoSim",
				eventType = 17,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Countdown cancelled",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "b673cf7f-8faf-af1b-acf3-5081ce6a7c9f",
				version = 2,
			},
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
									"63f3a18e-7517-216f-9f03-bb8cef07c6fc",
									true,
								},
								
								{
									"742b3ffc-cbe4-ea76-9d47-a4f34b79000a",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "True North",
							uuid = "5bda2d35-9975-36f5-9fea-bed3473d018d",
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
									"a44615f2-99b0-4721-9d77-6a6feebfb916",
									true,
								},
								
								{
									"5bb87377-ce28-9c05-a2cb-7d1957f3d27d",
									true,
								},
								
								{
									"37d0684d-6113-e73a-996e-f3ff0d52014f",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Slither to Doomtrain",
							targetType = "Current Target",
							uuid = "7a5a5755-d91e-9a8f-8510-b6096f3eb360",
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
									"cd851d21-6abb-a43b-8802-e705a2bbb13e",
									true,
								},
								
								{
									"5bb87377-ce28-9c05-a2cb-7d1957f3d27d",
									true,
								},
								
								{
									"37d0684d-6113-e73a-996e-f3ff0d52014f",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Gyoten to Doomtrain",
							targetType = "Current Target",
							uuid = "67e6755e-3b33-4e04-842b-cbd911d9c950",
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
									"a4d245b4-7be3-c8fa-bfb4-fcdb801273ee",
									true,
								},
								
								{
									"5bb87377-ce28-9c05-a2cb-7d1957f3d27d",
									true,
								},
								
								{
									"37d0684d-6113-e73a-996e-f3ff0d52014f",
									true,
								},
							},
							name = "Face Doomtrain",
							uuid = "bd26bf9f-b3a4-6924-b58c-848087292886",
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
									"a4d245b4-7be3-c8fa-bfb4-fcdb801273ee",
									true,
								},
								
								{
									"5bb87377-ce28-9c05-a2cb-7d1957f3d27d",
									true,
								},
								
								{
									"37d0684d-6113-e73a-996e-f3ff0d52014f",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Hell's Ingress toward Doomtrain",
							uuid = "d68868e3-cec0-68bd-8958-424a80204823",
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
							uuid = "63f3a18e-7517-216f-9f03-bb8cef07c6fc",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local c=data.doomCdCancelAt\nif c and c>=eventArgs.timeQueued then return false end\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn left<=2000 and left>1000",
							name = "Countdown 2s",
							uuid = "742b3ffc-cbe4-ea76-9d47-a4f34b79000a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local c=data.doomCdCancelAt\nif c and c>=eventArgs.timeQueued then return false end\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn left<=500 and left>-100",
							name = "Countdown 0.5s",
							uuid = "5bb87377-ce28-9c05-a2cb-7d1957f3d27d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- only dash when not already in melee range (logs: melee start 2-8 y outside the train's hitbox)\nlocal t=TensorCore.mGetTarget()\nif not (t and t.contentid==14284 and t.targetable and t.attackable) then return false end\nreturn not not (t.distance2d and t.hitradius and t.distance2d-t.hitradius>3)",
							name = "Doomtrain targeted, out of melee",
							uuid = "37d0684d-6113-e73a-996e-f3ff0d52014f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==41",
							name = "VPR",
							uuid = "a44615f2-99b0-4721-9d77-6a6feebfb916",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==34",
							name = "SAM",
							uuid = "cd851d21-6abb-a43b-8802-e705a2bbb13e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==39",
							name = "RPR",
							uuid = "a4d245b4-7be3-c8fa-bfb4-fcdb801273ee",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 16,
				mechanicTime = 20.4,
				name = "[Doomtrain AutoSim] Prepull True North and gap closer",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 700,
				timerStartOffset = -45,
				uuid = "a7a8695b-bef4-6f91-82dc-bbcf7a007a38",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "doomtrain-ex",
	version = "1.0.1",
}



return tbl