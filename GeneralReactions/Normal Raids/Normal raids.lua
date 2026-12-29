local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Heavensward",
			uuid = "6e4d5623-65b3-453b-8752-6ef910c4311c",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Fist of the Father",
			uuid = "07fcc1a2-63e1-21eb-99fc-fded03d07965",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Father",
			name = "Draws",
			uuid = "883fed30-3df0-4d8b-b72c-bbfeecdcda3f",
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
						actionLua = "local e = eventArgs\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if e.aoeID == 4376 then\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    else\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"6d6a20ac-eca9-7b2e-8d8d-beb552cf15e0",
								true,
							},
							
							{
								"30ee7c4e-0a96-b7e9-a2d3-dd986a18e588",
								true,
							},
						},
						name = "Photon Spaser line and Resin Bomb circles",
						uuid = "b5ec962e-5c2d-e1a1-a82d-ef7a97d209af",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 442 and (eventArgs.aoeID == 4376 or eventArgs.aoeID == 4381)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 442,
						name = "Map 442",
						uuid = "6d6a20ac-eca9-7b2e-8d8d-beb552cf15e0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 4376 or eventArgs.aoeID == 4381",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "30ee7c4e-0a96-b7e9-a2d3-dd986a18e588",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Father/Draws",
			eventType = 18,
			name = "A1N hazard draws",
			timeout = 1,
			uuid = "d2499285-5b84-fb7a-80b5-e19534b6c53d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Father",
			name = "AutoSim",
			uuid = "41f9a96d-ec04-7c17-8a9e-a2d36f171bdc",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"3b1089be-c311-4445-85ff-8ca20feee214",
								true,
							},
							
							{
								"278c4942-6875-f860-9843-f8f955b7b83b",
								true,
							},
							
							{
								"50e396f5-7efe-9c3c-913e-1f590105eae0",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "56449f6f-3f43-274f-b3cc-ee22bfc19ec3",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 442",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "50e396f5-7efe-9c3c-913e-1f590105eae0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "278c4942-6875-f860-9843-f8f955b7b83b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 442,
						name = "Map 442",
						uuid = "3b1089be-c311-4445-85ff-8ca20feee214",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Father/AutoSim",
			eventType = 11,
			name = "A1N helper setup",
			timeout = 30,
			uuid = "18e1a0c0-87d5-9e3f-83d8-a56a2e71b4be",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 442 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"442_3745\"] or {}\nstates[\"442_3745\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Faust\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) .. \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=3745}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then boss, nearest = candidate, distance end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" .. tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) .. \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) .. \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"17f807db-4d9d-6895-a9e7-d2ee7485cfe4",
								true,
							},
							
							{
								"b73e4096-d105-7b68-bcdd-90367691c90e",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "dcc076ee-91a3-9d7f-9721-a422e0862c46",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 442 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"442_3745\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "b73e4096-d105-7b68-bcdd-90367691c90e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "17f807db-4d9d-6895-a9e7-d2ee7485cfe4",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Father/AutoSim",
			name = "A1N select Faust at encounter start",
			throttleTime = 500,
			uuid = "1c528a72-85fc-e977-aac5-24083849a09a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- four clears (25-11-2026): last enemy gone at 145-175 s, no meaningful downtime\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(155)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 20)\n    data.normalRaidForecastSet = true\nend\nself.used = true",
						conditions = 
						{
							
							{
								"1adb402d-56d6-e8a8-b991-5e71df3be260",
								true,
							},
							
							{
								"2089d075-36dc-3085-87a2-01d626f374c8",
								true,
							},
						},
						name = "Set kill time",
						uuid = "8b4f07bf-5feb-8e7e-8cc0-6b389e9a0c91",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 442 and p.incombat == true and not data.normalRaidForecastSet",
						dequeueIfLuaFalse = true,
						name = "Duty and pull start",
						uuid = "2089d075-36dc-3085-87a2-01d626f374c8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1adb402d-56d6-e8a8-b991-5e71df3be260",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Father/AutoSim",
			name = "A1N AutoSim baseline",
			throttleTime = 1000,
			uuid = "7afce82a-f78c-a1c7-a9ec-6c257122426e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Cuff of the Father",
			uuid = "11a8df0e-973c-0e44-a4c2-e60828a18492",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Cuff of the Father",
			name = "Draws",
			uuid = "2b1554ae-37b0-d3bf-9366-17cda9e42298",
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
						actionLua = "local e = eventArgs\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"83f40a54-6166-6ac1-a542-7febfa6267aa",
								true,
							},
							
							{
								"850740e8-1cba-1768-8172-4d5a1fcc75ba",
								true,
							},
						},
						name = "Blitzstrahl circle",
						uuid = "e2e999ce-8148-c6a4-b5b3-077a733f322f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 443 and eventArgs.aoeID == 4911",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 443,
						name = "Map 443",
						uuid = "83f40a54-6166-6ac1-a542-7febfa6267aa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 4911",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "850740e8-1cba-1768-8172-4d5a1fcc75ba",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Cuff of the Father/Draws",
			eventType = 18,
			name = "A2N hazard draws",
			timeout = 1,
			uuid = "d0e7e53f-1e71-5fd2-9065-28e4391bb985",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Cuff of the Father",
			name = "AutoSim",
			uuid = "0b1c10c6-6284-d7d3-b28a-43341c98433d",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"62652c3a-3f3f-48c9-b658-6588deeff88a",
								true,
							},
							
							{
								"c1d5c119-f835-4daa-a30a-224cd2949f47",
								true,
							},
							
							{
								"05728ef1-3532-da44-8570-a7d8bc6def77",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "30b2e7c5-9e53-e74b-a1aa-ef06a7daec1d",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 443",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "05728ef1-3532-da44-8570-a7d8bc6def77",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c1d5c119-f835-4daa-a30a-224cd2949f47",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 443,
						name = "Map 443",
						uuid = "62652c3a-3f3f-48c9-b658-6588deeff88a",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Cuff of the Father/AutoSim",
			eventType = 11,
			name = "A2N helper setup",
			timeout = 30,
			uuid = "d0ee42c1-2fca-1e2c-855c-bdb4e06bff2a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- one clear (25-11-2026): last enemy gone at about 258 s\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(258)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 25)\n    data.normalRaidForecastSet = true\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ae5ef2c2-7b5f-4a08-ae73-4fe37f1778ed",
								true,
							},
							
							{
								"daffde75-b1de-4646-973d-aa1be4999d86",
								true,
							},
							
							{
								"bac87927-12e8-e710-a72c-9dab5782064e",
								true,
							},
						},
						name = "Set kill time",
						uuid = "104d9308-cfe4-32ca-a7eb-799b53fc0dac",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 443 and eventArgs.spellID == 4046 and not data.normalRaidForecastSet",
						dequeueIfLuaFalse = true,
						name = "Duty and first wave",
						uuid = "bac87927-12e8-e710-a72c-9dab5782064e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "daffde75-b1de-4646-973d-aa1be4999d86",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 443,
						name = "Map 443",
						uuid = "ae5ef2c2-7b5f-4a08-ae73-4fe37f1778ed",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Cuff of the Father/AutoSim",
			eventType = 3,
			name = "A2N AutoSim baseline",
			timeout = 1,
			uuid = "bd38ba18-bce2-a347-9544-48a2b54bba6c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Arm of the Father",
			uuid = "6a7f0ac6-5a73-6198-aecc-55a1dfff9909",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Arm of the Father",
			name = "Living Liquid",
			uuid = "408ae8d4-1f38-53ad-b9f7-cc26b2ecaf52",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Arm of the Father/Living Liquid",
			name = "AutoSim",
			uuid = "0a0f88d6-0b05-24ed-908d-592c23b801b9",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Arm of the Father/Living Liquid/AutoSim",
			execute = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=444 then return end\nif not p.incombat then data.a3nSetup=nil;return end\nif data.a3nSetup then return end\nlocal api=TensorCore.API.TensorACR\nif not api.isAutoSimCapable() or not api.isAutoSimReady() then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(191.1)\napi.addAutoSimPhase(\"FullDowntime\",56.5,63.6,1)\napi.addAutoSimPhase(\"FullDowntime\",115.7,123.9,1)\ndata.a3nSetup=true",
			executeType = 2,
			name = "A3N Living Liquid AutoSim",
			uuid = "d2a36b2b-3fd3-a365-8319-561c3943cc52",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Arm of the Father/Living Liquid",
			name = "Draws",
			uuid = "e29fa0cf-27d1-cc64-854f-ebd06328db3e",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Arm of the Father/Living Liquid/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nif id~=4848 and id~=4849 and id~=4852 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=444 then return end\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\nif id==4852 then\n    drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nelse\n    drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(30),e.heading,0,false,true)\nend",
			executeType = 2,
			name = "A3N Protean Wave and Sluice puddles",
			uuid = "c08220ca-fef4-fcda-b8ed-548690d1e3d2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Burden of the Father",
			uuid = "d5e657b4-bb23-2f14-a31d-01d9cbe8b27a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Father",
			name = "The Manipulator",
			uuid = "37d2ae97-6871-4a01-9bb7-188bba0f8154",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator",
			name = "AutoSim",
			uuid = "70924857-165e-bb84-b442-f0b08d71eb54",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"cd41db7b-5b92-43c7-9dc4-473e582f6c29",
								true,
							},
							
							{
								"64f308fe-b814-467d-959e-4a9bc93c0bb4",
								true,
							},
							
							{
								"2183b5e3-d676-349e-84da-d842bd4f516c",
								true,
							},
						},
						name = "A4N helper setup",
						uuid = "eec09534-dc23-fb0b-af2a-09e4a78f5add",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==445 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "2183b5e3-d676-349e-84da-d842bd4f516c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "64f308fe-b814-467d-959e-4a9bc93c0bb4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 445,
						name = "Map 445",
						uuid = "cd41db7b-5b92-43c7-9dc4-473e582f6c29",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator/AutoSim",
			eventType = 11,
			name = "A4N helper setup",
			timeout = 30,
			uuid = "fbb5f1cc-2ea3-91f9-ba5e-d52cfae46229",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "gStartCombat=false\nlocal s=AnyoneCore and AnyoneCore.Settings\nif s then\n if s.DutyHelper then s.DutyHelper.enabled=false end\n if s.PrepullHelper then s.PrepullHelper.enabled=false end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ac84b0b9-d93e-49ba-9281-764e6e43c4c1",
								true,
							},
							
							{
								"252212e4-458c-4063-9978-51a2d8d7a704",
								true,
							},
						},
						name = "Disable Start Combat before targeting",
						uuid = "d2cdb5f2-ff13-f717-b7d1-fac257137590",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 445 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"445_4346\"] or {}\nstates[\"445_4346\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Right Foreleg\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=4346}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ac84b0b9-d93e-49ba-9281-764e6e43c4c1",
								true,
							},
							
							{
								"252212e4-458c-4063-9978-51a2d8d7a704",
								true,
							},
						},
						name = "Initial foreleg target and diagnostics",
						uuid = "3d484f14-591d-fbe4-adde-afc330f1122e",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 445 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"445_4346\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "252212e4-458c-4063-9978-51a2d8d7a704",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ac84b0b9-d93e-49ba-9281-764e6e43c4c1",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator/AutoSim",
			name = "A4N select foreleg at encounter start",
			throttleTime = 500,
			uuid = "68327c2c-eb10-7d55-8dd3-18035c158871",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local api=TensorCore.API.TensorACR\nlocal ok,elapsed=pcall(api.getAutoSimTime)\nif not ok or type(elapsed)~=\"number\" or elapsed<=0 then self.used=true;return end\nlocal s={gaps={{55.766,63.907},{120.251,128.391}},departures=0,moves={}}\nfunction s.publish()\n api.clearAutoSimPhases(\"FullDowntime\")\n for _,w in ipairs(s.gaps) do if w[2]>w[1] then api.addAutoSimPhase(\"FullDowntime\",w[1],w[2]) end end\nend\napi.setAutoSimKillTime(175)\napi.clearAutoSimUncertainty()\napi.addAutoSimUncertainty(0,20)\ns.publish()\ndata.normalRaidsA4N=s\nd(\"[A4N AutoSim] forecast loaded: 175s kill, 20s timing uncertainty; one local clear\")\nself.used=true",
						conditions = 
						{
							
							{
								"d40ec0bf-e400-48ca-9810-86353d9c01e3",
								true,
							},
							
							{
								"7deb4281-16d4-0bd8-af9b-1d202f163c48",
								true,
							},
						},
						name = "A4N AutoSim forecast",
						uuid = "4ab1d8f6-c4f9-c487-a38d-28c5ee89a6fc",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=445 or not p.incombat or data.normalRaidsA4N~=nil then return false end\nlocal ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t>0",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "7deb4281-16d4-0bd8-af9b-1d202f163c48",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d40ec0bf-e400-48ca-9810-86353d9c01e3",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator/AutoSim",
			name = "A4N AutoSim forecast",
			throttleTime = 500,
			uuid = "aaea2269-eaea-bc3c-b1ae-d821322f1d12",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.normalRaidsA4N\nlocal e=eventArgs\nlocal entity=TensorCore.mGetEntity(e.entityID)\nif not entity then self.used=true;return end\nlocal model=Argus.getEntityModel(entity)\nif e.entityContentID==3772 and model~=3902 then self.used=true;return end\nlocal api=TensorCore.API.TensorACR\nlocal ok,now=pcall(api.getAutoSimTime)\nif not ok or type(now)~=\"number\" or now<=0 then self.used=true;return end\nif e.entityContentID==3772 and not e.isTargetable then\n if s.departures>=2 or s.active then self.used=true;return end\n s.departures=s.departures+1\n s.active=s.departures\n s.gaps[s.active]={now,now+8.14}\nelseif e.isTargetable and s.active then\n s.gaps[s.active][2]=now\n s.active=nil\n if s.departures==1 then s.gaps[2]={now+56.34,now+64.48}\n else api.setAutoSimKillTime(now+46.4) end\nelseif e.entityContentID==3772 and e.isTargetable and s.departures<2 then\n local k=s.departures+1\n s.gaps[k]={now+20.09,now+28.23}\nelse self.used=true;return end\ns.publish()\nd(\"[A4N AutoSim] targetability resync at \"..string.format(\"%.2f\",now)..\" phase=\"..s.departures)\nself.used=true",
						conditions = 
						{
							
							{
								"b1eb37db-36a7-48bb-91e0-18774663a725",
								true,
							},
							
							{
								"3ef7e1cc-7742-41af-a477-f08d4314bb54",
								true,
							},
							
							{
								"1f8e9514-86f9-e5a1-94d9-9bb573ce9f6c",
								true,
							},
						},
						name = "A4N resync phase transitions",
						uuid = "f952bb88-a039-95fb-bfbc-b6873143b9bb",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==445 and (data.normalRaidsA4N~=nil and (eventArgs.entityContentID==3772 or eventArgs.entityContentID==4346 or eventArgs.entityContentID==4347))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "1f8e9514-86f9-e5a1-94d9-9bb573ce9f6c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "3ef7e1cc-7742-41af-a477-f08d4314bb54",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 445,
						name = "Map 445",
						uuid = "b1eb37db-36a7-48bb-91e0-18774663a725",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator/AutoSim",
			eventType = 26,
			name = "A4N resync phase transitions",
			uuid = "93ce0335-0d5c-b33b-a42b-41fa620aba4f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.normalRaidsA4N\nlocal player=TensorCore.mGetPlayer()\nlocal e=eventArgs\nlocal dx,dz=player.pos.x-e.x,player.pos.z-e.z\nif dx*dx+dz*dz>(e.aoeLength+.5)^2 then self.used=true;return end\nlocal api=TensorCore.API.TensorACR\nlocal ok,now=pcall(api.getAutoSimTime)\nlocal remaining=(e.startTime+e.duration*1000-Now())/1000\nif not ok or type(now)~=\"number\" or now<=0 or remaining<=.5 then self.used=true;return end\nlocal window={now+.15,now+math.min(1.3,remaining-.25)}\nlocal last=s.moves[#s.moves]\nif last and window[1]<=last[2] then last[2]=math.max(last[2],window[2]) else s.moves[#s.moves+1]=window end\napi.clearAutoSimPhases(\"CasterDowntime\")\nfor _,w in ipairs(s.moves) do api.addAutoSimPhase(\"CasterDowntime\",w[1],w[2]) end\nself.used=true",
						conditions = 
						{
							
							{
								"c3767a36-2a45-4202-b1a3-59d6804484aa",
								true,
							},
							
							{
								"beb29b64-c0af-4ef5-8a67-83d71f8fce69",
								true,
							},
							
							{
								"25e6b696-106e-b439-8ae7-134c8e4da9bd",
								true,
							},
						},
						name = "A4N forecast personal Seed dodge",
						uuid = "54f6e91d-3163-222d-8e90-ab7b50b144a8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==445 and (data.normalRaidsA4N~=nil and eventArgs.aoeID==5072 and eventArgs.contentID==3772)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "25e6b696-106e-b439-8ae7-134c8e4da9bd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "beb29b64-c0af-4ef5-8a67-83d71f8fce69",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 445,
						name = "Map 445",
						uuid = "c3767a36-2a45-4202-b1a3-59d6804484aa",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator/AutoSim",
			eventType = 18,
			name = "A4N forecast personal Seed dodge",
			uuid = "c127a678-1b98-60b5-82e6-e066f03a622e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator",
			name = "Draws",
			uuid = "6b0e28ba-3683-4334-b555-da95092f5dc9",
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
						actionLua = "local e=eventArgs\nlocal ms=math.ceil(e.startTime+e.duration*1000-Now())\nif ms>0 then\n TensorCore.getStaticDrawer(0x803333FF,2):addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"3328aab7-4316-4c09-8a88-3b8faaa34f15",
								true,
							},
							
							{
								"720905cc-5405-1084-908b-b390ba954d7e",
								true,
							},
						},
						name = "A4N Seed of the Sky circles and countdowns",
						uuid = "3038fde0-a59d-cdec-939b-41fcb37ac005",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==445 and (eventArgs.aoeID==5072 and eventArgs.contentID==3772)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "720905cc-5405-1084-908b-b390ba954d7e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 445,
						name = "Map 445",
						uuid = "3328aab7-4316-4c09-8a88-3b8faaa34f15",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Father/The Manipulator/Draws",
			eventType = 18,
			name = "A4N Seed of the Sky circles and countdowns",
			uuid = "328e6f96-5c6f-562c-abe6-9c0ad4695a06",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Fist of the Son",
			uuid = "51642bc7-7656-d132-970d-30dd93540ef0",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Son",
			name = "Ratfinx Twinkledinks",
			uuid = "6ca2d568-f131-60d9-9a03-62951ef0b222",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks",
			name = "Draws",
			uuid = "f0d9a6f5-fd8d-a73e-b091-e2c2dab78146",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[5534]=\"circle\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"0f51d153-77ff-06e3-a4ca-f8f3c916bf1c",
								true,
							},
							
							{
								"f8474c77-8045-1d99-a1ba-f68f59420f8a",
								true,
							},
						},
						name = "A5N hazard draws",
						uuid = "6d72712b-f3a5-66e3-b20e-8ff1474c51d5",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 520 and (eventArgs.aoeID == 5534)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 520,
						name = "Map 520",
						uuid = "0f51d153-77ff-06e3-a4ca-f8f3c916bf1c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 5534",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "f8474c77-8045-1d99-a1ba-f68f59420f8a",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/Draws",
			eventType = 18,
			name = "A5N hazard draws",
			uuid = "82b55ba8-7534-c5aa-ab78-e1745634ee75",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local state = A5NPoolLabelState\nlocal player = TensorCore.mGetPlayer()\nif not state or not player then self.used = true; return end\nif state.uuids then\n    for _, uuid in ipairs(state.uuids) do\n        AnyoneCore.removeTimedWorldText(uuid)\n    end\n    state.uuids = nil\nelseif state.active and player.localmapid == 520 then\n    -- Added once; the long lifetime is only a fallback, removal happens when the encounter ends.\n    state.uuids = {\n        AnyoneCore.addTimedWorldText(1200000, \"bird(AOE)\", { x = -16, y = -9, z = -190 }, 0xFFFFFFFF, true, 1.5),\n        AnyoneCore.addTimedWorldText(1200000, \"monkey(Bomb)\", { x = 16, y = -9, z = -190 }, 0xFFFFFFFF, true, 1.5),\n    }\nend\nself.used = true",
						conditions = 
						{
							
							{
								"a552a3a8-0d4f-0519-9e4b-65fffe9829f6",
								true,
							},
						},
						name = "Add or remove pool labels",
						uuid = "834f8987-53a4-6553-9c90-061138c02e69",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\n-- Kept outside pull data so the labels can still be removed after a wipe resets data.\nlocal state = A5NPoolLabelState\nif player.localmapid ~= 520 then return state ~= nil and state.uuids ~= nil end\nif not state then\n    state = { checkAt = 0, active = false }\n    A5NPoolLabelState = state\nend\nif Now() >= state.checkAt then\n    state.checkAt = Now() + 500\n    local bossUp = false\n    for _, boss in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=4687}) or {}) do\n        if boss.alive and boss.attackable then bossUp = true; break end\n    end\n    -- A dead player may drop out of combat while the encounter continues.\n    state.active = bossUp and (player.incombat == true or (state.uuids ~= nil and not player.alive))\nend\nreturn state.active ~= (state.uuids ~= nil)",
						dequeueIfLuaFalse = true,
						name = "Labels need adding or removing",
						uuid = "a552a3a8-0d4f-0519-9e4b-65fffe9829f6",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/Draws",
			eventType = 13,
			name = "A5N pool labels",
			uuid = "f7372ab8-5c9b-2ba3-8018-0c15914fe3b4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif p then\n    -- 5.7 s Boost cast, last Gobswing about 15.5 s after cast start.\n    data.a5nPurpleGuide = {\n        untilAt = Now() + 15500,\n        text = AnyoneCore.addTimedWorldTextOnEnt(6000, \"Gobswing: go purple pool (bird)\", p.id, 0xFFFFFFFF, true, 1.4),\n    }\nend\nself.used = true",
						conditions = 
						{
							
							{
								"db6ccd86-a97f-6623-a837-43e3c369b5ac",
								true,
							},
							
							{
								"0dba5a28-b1f2-5f49-9498-1c23008668c6",
								true,
							},
						},
						name = "Start purple pool guide",
						uuid = "e6652b98-978b-6337-b635-1c0346a51f5d",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 520 and eventArgs.spellID == 5522",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 520,
						name = "Map 520",
						uuid = "db6ccd86-a97f-6623-a837-43e3c369b5ac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 5522,
						name = "Mechanic ID",
						uuid = "0dba5a28-b1f2-5f49-9498-1c23008668c6",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/Draws",
			eventType = 3,
			name = "A5N Boost - go to purple pool",
			uuid = "9902fe77-adc0-2eff-aba5-b394b7590c78",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif p and data.a5nPurpleGuide then\n    local pool = { x = -16, y = -10, z = -190 }\n    local drawer = TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.7, 0.1, 1, 0.5), 2)\n    drawer:addCircle(pool.x, pool.y, pool.z, 3)\n    local dx, dz = pool.x - p.pos.x, pool.z - p.pos.z\n    local distance = math.sqrt(dx * dx + dz * dz)\n    if distance > 4 then\n        local tip = 1.5\n        drawer:addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, pool),\n            math.max(0.5, distance - 3 - tip), 0.5, tip, 1.5)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"4afff7bc-0f9c-c679-af2b-8c9e6857db92",
								true,
							},
							
							{
								"acdb7b32-b4c0-28e9-ac91-5e3c4fc91158",
								true,
							},
						},
						name = "Draw arrow and pool",
						uuid = "91221766-fffc-802c-be66-5d4f57df4f78",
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
						conditionLua = "local guide = data.a5nPurpleGuide\nif not guide or Now() >= guide.untilAt then return false end\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 520 and p.alive == true",
						dequeueIfLuaFalse = true,
						name = "Guide active",
						uuid = "acdb7b32-b4c0-28e9-ac91-5e3c4fc91158",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 520,
						name = "Map 520",
						uuid = "4afff7bc-0f9c-c679-af2b-8c9e6857db92",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/Draws",
			eventType = 12,
			name = "A5N purple pool guide draw",
			uuid = "98e3502d-1c55-4c9f-8ce5-8f3e893bb975",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local guide = data.a5nPurpleGuide\nif guide and guide.text then AnyoneCore.removeTimedWorldText(guide.text) end\ndata.a5nPurpleGuide = nil\nself.used = true",
						conditions = 
						{
							
							{
								"114b656b-5c75-42a5-b558-47db14e0e141",
								true,
							},
							
							{
								"0f8cebfd-7c38-bd43-904e-7dd0238c1133",
								true,
							},
						},
						name = "Clear guide",
						uuid = "39fa6f5b-9f6b-b747-b1c6-8f9712427ccc",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 520 and data.a5nPurpleGuide ~= nil and eventArgs.entityID == p.id and eventArgs.newTransformID ~= 0",
						dequeueIfLuaFalse = true,
						name = "Player transformed during guide",
						uuid = "0f8cebfd-7c38-bd43-904e-7dd0238c1133",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 520,
						name = "Map 520",
						uuid = "114b656b-5c75-42a5-b558-47db14e0e141",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/Draws",
			eventType = 24,
			name = "A5N purple pool guide stop on transform",
			uuid = "5a159387-3377-b953-aab9-126892460586",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks",
			name = "AutoSim",
			uuid = "33f23201-07eb-ec47-8c64-d1f6d90f0201",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"d6078af8-608f-48b4-841e-d6a41567eccf",
								true,
							},
							
							{
								"71e13305-7af0-442d-b218-d3ba7ef10657",
								true,
							},
							
							{
								"ebd9b89c-94a4-eb67-8f22-8c2d9e396dc3",
								true,
							},
						},
						name = "A5N helper setup",
						uuid = "3c508b34-3f80-11a2-b24c-5b18f1c38abc",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 520 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "ebd9b89c-94a4-eb67-8f22-8c2d9e396dc3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "71e13305-7af0-442d-b218-d3ba7ef10657",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 520,
						name = "Map 520",
						uuid = "d6078af8-608f-48b4-841e-d6a41567eccf",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/AutoSim",
			eventType = 11,
			name = "A5N helper setup",
			timeout = 30,
			uuid = "7a0d5603-b2a5-57dd-94ea-8061b0c925cd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 520 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"520_4687\"] or {}\nstates[\"520_4687\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Ratfinx Twinkledinks\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=4687}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"d0a7a481-ad72-4064-a2c3-9072d5f441e2",
								true,
							},
							
							{
								"0f087177-1361-3da9-a6ac-ba901244014c",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "b2f676a0-156c-7d5f-a467-6fcaf5c41e25",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 520 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"520_4687\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "0f087177-1361-3da9-a6ac-ba901244014c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d0a7a481-ad72-4064-a2c3-9072d5f441e2",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/AutoSim",
			name = "A5N select boss at encounter start",
			throttleTime = 500,
			uuid = "93ba1075-9f2f-a1b2-a752-5db79fba861f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(153)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 15)\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"44d50d7f-134d-485e-ad52-a6dbd3ea45ba",
								true,
							},
							
							{
								"b5e3994a-0dc6-4a7c-b280-fc3033c42f2a",
								true,
							},
							
							{
								"8e98d4c3-8c10-2b79-a3b7-af680e4a8595",
								true,
							},
						},
						name = "A5N AutoSim baseline",
						uuid = "6b2d7d7e-2f00-068f-9d36-fac05ac9c4b8",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 520 and (eventArgs.spellID == 5534 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "8e98d4c3-8c10-2b79-a3b7-af680e4a8595",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "b5e3994a-0dc6-4a7c-b280-fc3033c42f2a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 520,
						name = "Map 520",
						uuid = "44d50d7f-134d-485e-ad52-a6dbd3ea45ba",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/AutoSim",
			eventType = 3,
			name = "A5N AutoSim baseline",
			uuid = "facf99bc-8f86-4ba6-9edf-8c1be6732378",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 3646\nlocal label = \"[Normal raids] Smartbomb\"\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 520 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = NormalA5NSmartbombDoT\n\n-- Restore the previous entry on leaving the raid or changing jobs.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= j) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if j == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    NormalA5NSmartbombDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    NormalA5NSmartbombDoT = { job = j }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            NormalA5NSmartbombDoT = {\n                job = j, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"79d7ca4f-2065-b6de-8273-9b7cab643c64",
								true,
							},
						},
						name = "Manage Smartbomb blacklist",
						uuid = "dbfdca0d-1913-428f-9a40-70dd6f8cf4e8",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = NormalA5NSmartbombDoT\nlocal j = player.job\nlocal eligible = player.localmapid == 520 and (j == 23 or j == 25 or j == 34 or j == 39)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or j ~= state.job end\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "A5N job or owned cleanup",
						uuid = "79d7ca4f-2065-b6de-8273-9b7cab643c64",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Ratfinx Twinkledinks/AutoSim",
			name = "A5N Smartbomb - DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "22200dd4-52e5-4c88-bfdb-ecbc08fda7ab",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Son",
			name = "Hummelfaust",
			uuid = "e23f5f3d-7c09-3766-98f5-17b1d3a1790c",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Fist of the Son/Hummelfaust",
			name = "AutoSim",
			uuid = "2b71084f-b250-5a68-99be-3fe9204ee3aa",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 520 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"520_4709\"] or {}\nstates[\"520_4709\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Hummelfaust\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=4709}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ae92aa97-5b31-499a-a0ca-33907491d2b1",
								true,
							},
							
							{
								"9ad7d7a2-b9ff-da41-b702-38bb29143e6a",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "2c9e1779-d399-fc1a-b6e5-4dbb071e2296",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 520 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"520_4709\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "9ad7d7a2-b9ff-da41-b702-38bb29143e6a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ae92aa97-5b31-499a-a0ca-33907491d2b1",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Fist of the Son/Hummelfaust/AutoSim",
			name = "A5N select Hummelfaust at encounter start",
			throttleTime = 500,
			uuid = "ebbd3ab8-40a8-bed6-98eb-d353ddb83cd7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Arm of the Son",
			uuid = "b8055bf6-bee1-0193-a0f2-422729117065",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Arm of the Son",
			name = "Quickthinx Allthoughts",
			uuid = "3ded83df-bbd5-320d-88b9-c6b7f1ce9682",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Arm of the Son/Quickthinx Allthoughts",
			name = "AutoSim",
			uuid = "e3d963dc-0338-e7b3-8533-7446fe7f4c47",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Arm of the Son/Quickthinx Allthoughts/AutoSim",
			execute = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=522 then return end\nif not p.incombat then data.a7nForecast=nil;return end\nif data.a7nForecast then return end\nlocal api=TensorCore.API.TensorACR\nif api.isAutoSimCapable()~=true or api.isAutoSimReady()~=true then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(240.8)\napi.addAutoSimPhase(\"FullDowntime\",25.5,33.3,1)\napi.addAutoSimPhase(\"FullDowntime\",138.2,141.4,1)\napi.addAutoSimPhase(\"FullDowntime\",200.6,207.3,1)\ndata.a7nForecast=true",
			executeType = 2,
			name = "A7N AutoSim baseline",
			uuid = "4b287635-3e17-9fe0-854e-8687530b1104",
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
			displayPath = "Heavensward/Alexander - The Arm of the Son/Quickthinx Allthoughts/AutoSim",
			execute = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=522 then return end\nlocal api=TensorCore.API.TensorACR\nif api.isAutoSimCapable()~=true or api.isAutoSimReady()~=true then return end\nlocal state=data.a7nTargeting\nif not state then state={};data.a7nTargeting=state end\nif not p.incombat and not state.setup then\n    gStartCombat=false\n    local settings=AnyoneCore and AnyoneCore.Settings\n    if settings and settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings and settings.PrepullHelper then settings.PrepullHelper.enabled=false end\n    state.setup=true\nend\nlocal current=p.targetid or 0\nlocal function report(reason,wanted)\n    local key=reason..\":\"..current..\":\"..wanted\n    if key~=state.last then\n        d(\"[A7N targeting] \"..reason..\" current=\"..current..\" intended=\"..wanted)\n        state.last=key\n    end\nend\nif state.pending and current==state.pending then report(\"confirmed\",current);state.pending=nil end\nlocal target=current~=0 and TensorCore.mGetEntity(current)\nif target and target.targetable and target.attackable and target.alive then return end\nlocal function find(contentID)\n    for _,e in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=contentID}) or {}) do\n        if e.alive and e.targetable and e.attackable and e.pos then\n            local dx,dy,dz=e.pos.x-p.pos.x,e.pos.y-p.pos.y,e.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then return e end\n        end\n    end\nend\nlocal wanted=find(3376)\nif p.incombat and not wanted then wanted=find(4695) or find(3746) or find(3774) or find(4692) end\nif not wanted then report(\"waiting for encounter target in range\",0);return end\nif p.castinginfo and (p.castinginfo.channelingid or 0)>0 then report(\"waiting for active cast\",wanted.id);return end\nlocal now=Now()\nif state.pending==wanted.id and now-state.requestedAt<1000 then return end\nif not p.incombat then gStartCombat=false end\nPlayer:SetTarget(wanted.id)\nstate.pending=wanted.id\nstate.requestedAt=now\nreport(\"requested target\",wanted.id)",
			executeType = 2,
			name = "A7N helper setup and encounter targeting",
			throttleTime = 350,
			uuid = "ee26cb7c-39f4-5f98-8942-163f360ec08a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Arm of the Son/Quickthinx Allthoughts",
			name = "Draws",
			uuid = "870bb94b-e0ac-c98c-a945-cf8de7efd3cf",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Arm of the Son/Quickthinx Allthoughts/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nif id~=5614 and id~=5566 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=522 then return end\nlocal remaining=math.floor(e.startTime+e.duration*1000-Now())\nif remaining<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\nif id==5614 then\n    drawer:addTimedRect(remaining,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n    drawer:addTimedCircle(remaining,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
			executeType = 2,
			name = "A7N Sizzlebeam and Zoomdoom",
			uuid = "21fe62e3-0efa-b0e4-8779-12809f527924",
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
			displayPath = "Heavensward/Alexander - The Arm of the Son/Quickthinx Allthoughts",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then return end\n\nlocal ids = { [3774] = \"Panzer Doll\", [3746] = \"Sturm Doll\" }\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 522 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = NormalA7NDollDoT\n\n-- Restore previous entries on leaving the raid or changing jobs.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= j) then\n    for contentID, s in pairs(state.entries or {}) do\n        local label = \"[Normal raids] \" .. ids[contentID]\n        local entry = s.entry\n        if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n            if s.created then\n                entry.enabled = false\n                if j == state.job and api.getBlacklistEntry(contentID) then\n                    local current = api.addBlacklistEntry(contentID)\n                    if current == entry and current.name == label then\n                        api.deleteBlacklistEntry(contentID)\n                    end\n                end\n            else\n                entry.enabled = s.enabled\n                entry.allowIfTarget = s.allowIfTarget\n                entry.allowSmartDoT = s.allowSmartDoT\n            end\n        end\n    end\n    NormalA7NDollDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    NormalA7NDollDoT = { job = j, entries = {} }\n    for contentID, name in pairs(ids) do\n        local supported, exists = pcall(api.getBlacklistEntry, contentID)\n        if supported then\n            local ok, entry = pcall(api.addBlacklistEntry, contentID, \"[Normal raids] \" .. name)\n            if ok and entry then\n                NormalA7NDollDoT.entries[contentID] = {\n                    entry = entry, created = not exists,\n                    enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                    allowSmartDoT = entry.allowSmartDoT,\n                }\n                entry.enabled = true\n                entry.allowIfTarget = false\n                entry.allowSmartDoT = false\n            end\n        end\n    end\nend\n",
			executeType = 2,
			name = "[Utility] A7N doll DoT blacklist (BLM/BRD/SAM/RPR)",
			throttleTime = 500,
			uuid = "e569d72c-e316-68bd-851c-8ec69ed6d15e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Burden of the Son",
			uuid = "861fafdf-f772-bd9a-9dc0-e2c6f635553e",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Son",
			name = "Brute Justice",
			uuid = "8f6a9280-9140-d309-8066-476b70f76d32",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice",
			name = "AutoSim",
			uuid = "6975bad3-af3a-6940-86c3-e9d5d9547ada",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"2fee3d31-181c-4f9f-b619-bb83b5a2e9f1",
								true,
							},
							
							{
								"6d1256d0-ae92-4299-be47-b410647f2a34",
								true,
							},
							
							{
								"4af7d92b-a0d5-9828-9434-943ac662524d",
								true,
							},
						},
						name = "A8N helper setup",
						uuid = "b4b15dab-7959-9f1d-8cfa-f3a3237333c4",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 523",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "4af7d92b-a0d5-9828-9434-943ac662524d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6d1256d0-ae92-4299-be47-b410647f2a34",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 523,
						name = "Map 523",
						uuid = "2fee3d31-181c-4f9f-b619-bb83b5a2e9f1",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/AutoSim",
			eventType = 11,
			name = "A8N helper setup",
			timeout = 30,
			uuid = "8fbe1cbe-6257-7c69-b8b6-3a358e5d0158",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 523 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"523_4707\"] or {}\nstates[\"523_4707\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Onslaughter\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) .. \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=4707}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then boss, nearest = candidate, distance end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" .. tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) .. \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) .. \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"5f40bfc7-2076-4665-ba20-96d723496e54",
								true,
							},
							
							{
								"e2c0b3e0-c814-43d2-bba8-0a1dc060e972",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "c4b61ed2-b39b-ecdd-be3d-06eb322a21b7",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 523 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"523_4707\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "e2c0b3e0-c814-43d2-bba8-0a1dc060e972",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5f40bfc7-2076-4665-ba20-96d723496e54",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/AutoSim",
			name = "A8N select Onslaughter at encounter start",
			throttleTime = 500,
			uuid = "0daab6fa-58e0-bbea-a691-f1e43261bb8f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- one clear (30-11-2026): kill 338 s, no attackable boss 68.1-74.2, 127.3-130.3, 180.1-200.1, 285.6-333.9\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif not ok or type(elapsed) ~= \"number\" or elapsed <= 0 then self.used = true; return end\nlocal s = {gaps = {{68.1, 74.2}, {127.3, 130.3}, {180.1, 200.1}, {285.6, 333.9}}, kill = 338, left = {1, 2, 2, 1}, phase = 1}\nfunction s.publish()\n    api.clearAutoSimPhases(\"FullDowntime\")\n    for _, w in ipairs(s.gaps) do\n        if w[2] > w[1] then api.addAutoSimPhase(\"FullDowntime\", w[1], w[2]) end\n    end\n    api.setAutoSimKillTime(s.kill)\nend\nfunction s.shift(first, delta)\n    for k = first, #s.gaps do\n        s.gaps[k][1] = s.gaps[k][1] + delta\n        s.gaps[k][2] = s.gaps[k][2] + delta\n    end\n    s.kill = s.kill + delta\nend\napi.clearAutoSimUncertainty()\napi.addAutoSimUncertainty(0, 25)\ns.publish()\ndata.normalRaidsA8N = s\nd(\"[A8N AutoSim] forecast loaded: 338s kill, 25s timing uncertainty; one local clear\")\nself.used = true",
						conditions = 
						{
							
							{
								"31aae87f-e24a-4112-8051-582e35a32e86",
								true,
							},
							
							{
								"3094f4e2-dfa5-32ec-a73a-3d305a51f3b1",
								true,
							},
						},
						name = "A8N AutoSim forecast",
						uuid = "dbf8d1e1-2709-8218-ac88-435ae8b64015",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 523 or not p.incombat or data.normalRaidsA8N ~= nil then return false end\nlocal ok, t = pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t) == \"number\" and t > 0 and t <= 60",
						dequeueIfLuaFalse = true,
						name = "Duty and pull start",
						uuid = "3094f4e2-dfa5-32ec-a73a-3d305a51f3b1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "31aae87f-e24a-4112-8051-582e35a32e86",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/AutoSim",
			name = "A8N AutoSim forecast",
			throttleTime = 500,
			uuid = "8af269f3-cada-6462-9d4b-05606a6d0f30",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s = data.normalRaidsA8N\nlocal e = eventArgs\nself.used = true\nif not s then return end\nlocal ok, now = pcall(TensorCore.API.TensorACR.getAutoSimTime)\nif not ok or type(now) ~= \"number\" or now <= 0 then return end\nlocal phaseOf = {[4707] = 1, [4703] = 2, [4706] = 2, [4699] = 3, [4705] = 3, [4708] = 4}\nlocal phase = phaseOf[e.entityContentID]\nif not e.isTargetable then\n    if s.active or phase ~= s.phase then return end\n    s.left[phase] = s.left[phase] - 1\n    if s.left[phase] > 0 then return end\n    s.shift(phase, now - s.gaps[phase][1])\n    s.active = phase\nelse\n    local nextPhase = s.active and (s.active == 4 and 4 or s.active + 1)\n    if phase ~= nextPhase then return end\n    local gap = s.gaps[s.active]\n    local delta = now - gap[2]\n    gap[2] = now\n    if s.active < 4 then s.shift(s.active + 1, delta) else s.kill = now + 4 end\n    s.phase = s.active + 1\n    s.active = nil\nend\ns.publish()\nd(\"[A8N AutoSim] targetability resync at \" .. string.format(\"%.2f\", now) .. \" phase=\" .. tostring(s.phase) .. \" gap=\" .. tostring(s.active))",
						conditions = 
						{
							
							{
								"37cce17b-f715-4691-aa32-255f71df89c7",
								true,
							},
							
							{
								"d678f454-40f7-4ae3-b34c-3c821b8a9f6f",
								true,
							},
							
							{
								"e7d55f1c-3ae8-85ff-98e6-9cef1478b72a",
								true,
							},
						},
						name = "A8N resync phase transitions",
						uuid = "a1a6541a-dee8-345e-8a47-d2e56ddca2e5",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 523 or data.normalRaidsA8N == nil then return false end\nlocal c = eventArgs.entityContentID\nreturn c == 4707 or c == 4703 or c == 4706 or c == 4699 or c == 4705 or c == 4708",
						dequeueIfLuaFalse = true,
						name = "Duty and boss",
						uuid = "e7d55f1c-3ae8-85ff-98e6-9cef1478b72a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d678f454-40f7-4ae3-b34c-3c821b8a9f6f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 523,
						name = "Map 523",
						uuid = "37cce17b-f715-4691-aa32-255f71df89c7",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/AutoSim",
			eventType = 26,
			name = "A8N resync phase transitions",
			uuid = "786b6ab2-f5f6-4894-8ea2-945ebbea31be",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal targets = {[3776] = \"[Normal raids] Steam Regulator A\", [3777] = \"[Normal raids] Steam Regulator B\"}\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 523 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = NormalA8NRegulatorDoT\n\n-- Restore the previous entries on leaving the raid or changing jobs.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= j) then\n    for contentID, owned in pairs(state.owned) do\n        local entry = owned.entry\n        if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n            if owned.created then\n                entry.enabled = false\n                if j == state.job and api.getBlacklistEntry(contentID) then\n                    local current = api.addBlacklistEntry(contentID)\n                    if current == entry and current.name == targets[contentID] then\n                        api.deleteBlacklistEntry(contentID)\n                    end\n                end\n            else\n                entry.enabled = owned.enabled\n                entry.allowIfTarget = owned.allowIfTarget\n                entry.allowSmartDoT = owned.allowSmartDoT\n            end\n        end\n    end\n    NormalA8NRegulatorDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    state = {job = j, owned = {}}\n    NormalA8NRegulatorDoT = state\n    for contentID, label in pairs(targets) do\n        local supported, exists = pcall(api.getBlacklistEntry, contentID)\n        if supported then\n            local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n            if ok and entry then\n                state.owned[contentID] = {\n                    entry = entry, created = not exists, enabled = entry.enabled,\n                    allowIfTarget = entry.allowIfTarget, allowSmartDoT = entry.allowSmartDoT,\n                }\n                entry.enabled = true\n                entry.allowIfTarget = false\n                entry.allowSmartDoT = false\n            end\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"13781e6e-4870-f4c7-8b3e-956eddb6d673",
								true,
							},
						},
						name = "Manage Steam Regulator blacklist",
						uuid = "7d8bd79d-d723-79e4-a004-912116169a64",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = NormalA8NRegulatorDoT\nlocal j = player.job\nlocal eligible = player.localmapid == 523 and (j == 23 or j == 25 or j == 34 or j == 39)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or j ~= state.job end\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "A8N job or owned cleanup",
						uuid = "13781e6e-4870-f4c7-8b3e-956eddb6d673",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/AutoSim",
			name = "A8N Steam Regulator - DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "e7f74761-3677-df74-9c8a-d7a141954abe",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice",
			name = "Draws",
			uuid = "ffe85dd7-43ea-405c-a7ab-221332a4c99b",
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
						actionLua = "local e = eventArgs\nlocal rects = {[5938] = true, [5961] = true, [5967] = true}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if rects[e.aoeID] then\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    else\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x = e.x, y = e.y + 1, z = e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"b8565c62-2911-4b09-9fd8-458b4a7106d1",
								true,
							},
							
							{
								"394d530f-cfe9-c286-a5b8-65bc0fe1d11e",
								true,
							},
						},
						name = "A8N hazard draws",
						uuid = "cef44a16-67b6-8824-9ff3-c5a77ec9e13e",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 523 then return false end\nlocal id = eventArgs.aoeID\nreturn id == 5937 or id == 5938 or id == 5957 or id == 5961 or id == 5962 or id == 5967 or id == 5968 or id == 5972",
						dequeueIfLuaFalse = true,
						name = "Duty and hazard",
						uuid = "394d530f-cfe9-c286-a5b8-65bc0fe1d11e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 523,
						name = "Map 523",
						uuid = "b8565c62-2911-4b09-9fd8-458b4a7106d1",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/Draws",
			eventType = 18,
			name = "A8N hazard draws",
			uuid = "505af9cf-e64b-5cab-a869-eac997d345ab",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice",
			name = "Mitigations",
			uuid = "b4448495-a44b-0dfe-94fb-27a9d488b086",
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
						actionLua = "data.normalRaidsA8NArrival = data.normalRaidsA8NArrival or Now()\nself.used = true",
						conditions = 
						{
							
							{
								"97e9d608-ab45-4aa4-9907-54c8ab3a8c02",
								true,
							},
							
							{
								"0e4f96ee-9aa8-1671-93e1-5320e9af1755",
								true,
							},
						},
						name = "Remember arrival time",
						uuid = "d547350f-f465-f232-8fbd-6c61393cbd78",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 523 and eventArgs.entityContentID == 4708 and eventArgs.isVisible == true and data.normalRaidsA8NArrival == nil",
						dequeueIfLuaFalse = true,
						name = "Brute Justice appears",
						uuid = "0e4f96ee-9aa8-1671-93e1-5320e9af1755",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 523,
						name = "Map 523",
						uuid = "97e9d608-ab45-4aa4-9907-54c8ab3a8c02",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/Mitigations",
			eventType = 22,
			name = "A8N Brute Justice arrival",
			uuid = "1e461b3f-155e-2077-9364-b5a8875bdc40",
			version = 2,
		},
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
								"65741202-9e14-4228-b14e-d2c5337c9f46",
								true,
							},
						},
						gVar = "ACR_TensorWeeb4_Hotbar_ArmsLength",
						uuid = "5624ecc1-0290-de4e-add6-612b1da2cd72",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 523 or not p.alive or data.normalRaidsA8NArrival == nil then return false end\nlocal elapsed = Now() - data.normalRaidsA8NArrival\nif elapsed < 6500 or elapsed > 9300 or TensorCore.hasBuff(p.id, 1209) then return false end\nlocal j = p.job\nreturn j == 1 or j == 2 or j == 3 or j == 4 or j == 5 or j == 19 or j == 20 or j == 21 or j == 22 or j == 23\n    or j == 29 or j == 30 or j == 31 or j == 32 or j == 34 or j == 37 or j == 38 or j == 39 or j == 41",
						dequeueIfLuaFalse = true,
						name = "6.5-9.3 s after arrival",
						uuid = "65741202-9e14-4228-b14e-d2c5337c9f46",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Alexander - The Burden of the Son/Brute Justice/Mitigations",
			name = "A8N Transform - Arm's Length (physical jobs)",
			throttleTime = 250,
			uuid = "f36e3b82-54ae-191e-9107-1618e0a68d08",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Eyes of the Creator",
			uuid = "9b0dd40f-7500-730f-855c-f079a6ad8ed9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Eyes of the Creator",
			name = "Refurbisher 0",
			uuid = "8f212380-8b91-3763-ae15-1e4d762f5202",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Eyes of the Creator/Refurbisher 0",
			execute = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=580 then return end\nlocal settings=MoogleTelegraphs and MoogleTelegraphs.Settings\nlocal blacklist=settings and settings.aoeIDUserBlacklist\nif blacklist and not blacklist[6924] then\n    blacklist[6924]={label=\"Stockpile\",source=\"Normal Raids Reactions\"}\nend",
			executeType = 2,
			name = "[Utility] A9N Moogle Telegraphs - Stockpile",
			throttleTime = 1000,
			uuid = "82a365d2-5295-cfe0-a937-328d9d08fa72",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Eyes of the Creator/Refurbisher 0",
			name = "AutoSim",
			uuid = "03eb5e0b-a321-2ee5-a586-a658a0d3332d",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Eyes of the Creator/Refurbisher 0/AutoSim",
			execute = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=580 then return end\nlocal api=TensorCore.API.TensorACR\nif api.isAutoSimCapable()~=true or api.isAutoSimReady()~=true then return end\nif player.incombat or data.a9nTargeted then return end\ngStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings and settings.DutyHelper then settings.DutyHelper.enabled=false end\nif settings and settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nlocal current=TensorCore.mGetEntity(player.targetid or 0)\nif current and current.alive and current.targetable and current.attackable then\n    data.a9nTargeted=true\n    return\nend\nfor _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=5170}) or {}) do\n    if boss.alive and boss.targetable and boss.attackable and boss.pos then\n        local dx=player.pos.x-boss.pos.x\n        local dy=player.pos.y-boss.pos.y\n        local dz=player.pos.z-boss.pos.z\n        if dx*dx+dy*dy+dz*dz<=35*35 then\n            Player:SetTarget(boss.id)\n            data.a9nTargeted=true\n            return\n        end\n    end\nend",
			executeType = 2,
			name = "A9N helper setup and initial boss target",
			throttleTime = 400,
			uuid = "dcd9786d-3a05-bd26-847e-9fd4b22f8e79",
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
			displayPath = "Heavensward/Alexander - The Eyes of the Creator/Refurbisher 0/AutoSim",
			eventType = 3,
			execute = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=580 then return end\nlocal api=TensorCore.API.TensorACR\nif api.isAutoSimCapable()~=true or api.isAutoSimReady()~=true then return end\nif eventArgs.entityContentID~=5170 or eventArgs.spellID~=6924 or data.a9nForecastSet then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.clearAutoSimPhases(\"CasterDowntime\")\napi.addAutoSimPhase(\"CasterDowntime\",141.1,144.2,1)\napi.setAutoSimKillTime(274.3)\ndata.a9nForecastSet=true",
			executeType = 2,
			name = "A9N AutoSim baseline",
			throttleTime = 400,
			uuid = "3d6ebc43-c96d-fac9-b8fa-099b3c985ef8",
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
			displayPath = "Heavensward/Alexander - The Eyes of the Creator/Refurbisher 0",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then return end\n\nlocal ids = { [5171] = \"Panzer Doll Scrap\", [5172] = \"Gobtank Scrap\" }\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 580 and (j == 23 or j == 25 or j == 34)\nlocal state = NormalA9NScrapDoT\n\n-- Restore previous entries on leaving the raid or changing jobs.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= j) then\n    for contentID, s in pairs(state.entries or {}) do\n        local label = \"[Normal raids] \" .. ids[contentID]\n        local entry = s.entry\n        if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n            if s.created then\n                entry.enabled = false\n                if j == state.job and api.getBlacklistEntry(contentID) then\n                    local current = api.addBlacklistEntry(contentID)\n                    if current == entry and current.name == label then\n                        api.deleteBlacklistEntry(contentID)\n                    end\n                end\n            else\n                entry.enabled = s.enabled\n                entry.allowIfTarget = s.allowIfTarget\n                entry.allowSmartDoT = s.allowSmartDoT\n            end\n        end\n    end\n    NormalA9NScrapDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    NormalA9NScrapDoT = { job = j, entries = {} }\n    for contentID, name in pairs(ids) do\n        local supported, exists = pcall(api.getBlacklistEntry, contentID)\n        if supported then\n            local ok, entry = pcall(api.addBlacklistEntry, contentID, \"[Normal raids] \" .. name)\n            if ok and entry then\n                NormalA9NScrapDoT.entries[contentID] = {\n                    entry = entry, created = not exists,\n                    enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                    allowSmartDoT = entry.allowSmartDoT,\n                }\n                entry.enabled = true\n                entry.allowIfTarget = false\n                entry.allowSmartDoT = false\n            end\n        end\n    end\nend\n",
			executeType = 2,
			name = "[Utility] A9N scrap DoT blacklist (BLM/BRD/SAM)",
			throttleTime = 500,
			uuid = "27d6a5e3-b451-c453-bb67-d880e1357344",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Alexander - The Breath of the Creator",
			uuid = "3923e1be-decc-e9c1-8a51-7806be40a769",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Breath of the Creator",
			name = "Lamebrix Strikebocks",
			uuid = "c70da973-6a8a-c0a7-b631-3ae695ac7bc0",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Breath of the Creator/Lamebrix Strikebocks",
			name = "AutoSim",
			uuid = "839c7235-0957-677b-b752-128d3d25e1af",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Breath of the Creator/Lamebrix Strikebocks/AutoSim",
			execute = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=581 then return end\nif not player.incombat then data.a10nForecast=nil;return end\nif data.a10nForecast then return end\nlocal api=TensorCore.API.TensorACR\nif api.isAutoSimCapable()~=true or api.isAutoSimReady()~=true then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(186.3)\napi.addAutoSimPhase(\"FullDowntime\",52.8,58.3,1)\napi.addAutoSimPhase(\"FullDowntime\",91.3,92.0,1)\ndata.a10nForecast=true",
			executeType = 2,
			name = "A10N AutoSim baseline",
			throttleTime = 250,
			uuid = "f6cd45a7-6de2-a400-829f-a6de11e23d49",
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
			displayPath = "Heavensward/Alexander - The Breath of the Creator/Lamebrix Strikebocks/AutoSim",
			execute = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=581 then return end\nlocal state=data.a10nTargeting\nif not state then state={};data.a10nTargeting=state end\nlocal api=TensorCore.API.TensorACR\nlocal autoSimReady=api.isAutoSimCapable()==true and api.isAutoSimReady()==true\nif autoSimReady and not state.setup then\n    gStartCombat=false\n    local settings=AnyoneCore and AnyoneCore.Settings\n    if settings and settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings and settings.PrepullHelper then settings.PrepullHelper.enabled=false end\n    state.setup=true\nend\nlocal function find(contentID)\n    for _,entity in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=contentID}) or {}) do\n        if entity.alive and entity.targetable and entity.attackable and entity.pos then return entity end\n    end\nend\nlocal current=player.targetid or 0\nlocal function report(reason,wanted)\n    local key=reason..\":\"..current..\":\"..wanted\n    if key~=state.last then\n        d(\"[A10N targeting] \"..reason..\" current=\"..current..\" intended=\"..wanted)\n        state.last=key\n    end\nend\nif state.pending and current==state.pending then\n    report(\"confirmed\",current)\n    state.pending=nil\nend\nlocal press=player.incombat and find(5182)\nif press then state.returnToBoss=true end\nlocal returning=player.incombat and state.returnToBoss\nif not player.incombat then state.returnToBoss=nil end\nif not press and not returning and (player.incombat or not autoSimReady or state.openerDone) then return end\nlocal wanted=press or find(5180)\nif not wanted then report(\"waiting for targetable encounter actor\",0);return end\nif current==wanted.id then\n    if not press then state.returnToBoss=nil;state.openerDone=true end\n    return\nend\nif not player.incombat and current~=0 then return end\nlocal dx,dy,dz=wanted.pos.x-player.pos.x,wanted.pos.y-player.pos.y,wanted.pos.z-player.pos.z\nif dx*dx+dy*dy+dz*dz>35*35 then report(\"waiting for range\",wanted.id);return end\nif player.castinginfo and (player.castinginfo.channelingid or 0)>0 then report(\"waiting for cast\",wanted.id);return end\nlocal now=Now()\nif state.pending==wanted.id and now-state.requestedAt<1000 then return end\nif not player.incombat then gStartCombat=false end\nPlayer:SetTarget(wanted.id)\nstate.pending=wanted.id\nstate.requestedAt=now\nreport(\"requested target\",wanted.id)",
			executeType = 2,
			name = "A10N helper setup and Gobpress targeting",
			throttleTime = 250,
			uuid = "3237ab3a-27ff-af4f-a30a-fa3ce818a09f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Alexander - The Breath of the Creator/Lamebrix Strikebocks",
			name = "Draws",
			uuid = "67a5b9e6-d34d-637e-a50a-7eb98b8c3be9",
		},
		objectType = "folder",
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
			displayPath = "Heavensward/Alexander - The Breath of the Creator/Lamebrix Strikebocks/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nif id~=6866 and id~=6836 then return end\nlocal player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=581 then return end\nlocal remaining=math.floor(e.startTime+e.duration*1000-Now())\nif remaining<=0 then return end\nlocal delay=id==6836 and math.max(0,remaining-5000) or 0\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2,0,2)\ndrawer:addTimedRect(remaining-delay,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,delay,false,true)",
			executeType = 2,
			name = "A10N Hand Cannon and Steam Roller lanes",
			uuid = "c8add9d1-5ef6-4a34-908b-dedd6b43eb2f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Stormblood",
			uuid = "4e25fd6a-210a-a303-98b7-ae3692efc10a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood",
			name = "Deltascape V1.0",
			uuid = "cfa14311-2701-9eed-8265-2353e86f49fa",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Deltascape V1.0",
			name = "Alte Roite",
			uuid = "d9808854-6486-0713-95e2-286aa3bc987f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Deltascape V1.0/Alte Roite",
			name = "Draws",
			uuid = "280f7641-13d6-03b3-868f-adb7ab214a0a",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[9173]=\"circle\",[9186]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"3c1253dc-b52e-8c32-8f17-40911da4ee28",
								true,
							},
							
							{
								"0608fc88-7abc-39a3-825a-973ed9224847",
								true,
							},
						},
						name = "O1N hazard draws",
						uuid = "4e4c5f04-46ee-44b9-babd-940502dfd3f0",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 691 and (eventArgs.aoeID == 9173 or eventArgs.aoeID == 9186)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 691,
						name = "Map 691",
						uuid = "3c1253dc-b52e-8c32-8f17-40911da4ee28",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 9173 or eventArgs.aoeID == 9186",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "0608fc88-7abc-39a3-825a-973ed9224847",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V1.0/Alte Roite/Draws",
			eventType = 18,
			name = "O1N hazard draws",
			uuid = "9ff7baa2-9099-530d-9956-9733ccf32d16",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Deltascape V1.0/Alte Roite",
			name = "AutoSim",
			uuid = "3887b338-b3bd-0d77-ad00-19ee666c0315",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"cf69218b-99eb-4933-b4eb-fd6ac646a289",
								true,
							},
							
							{
								"2d60d925-82b8-4e71-8107-8cb956239a6c",
								true,
							},
							
							{
								"39ed941c-e4b5-b037-b477-d730a89461ed",
								true,
							},
						},
						name = "O1N helper setup",
						uuid = "25418a31-9b96-e571-a7ae-214a9de47810",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 691 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "39ed941c-e4b5-b037-b477-d730a89461ed",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2d60d925-82b8-4e71-8107-8cb956239a6c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 691,
						name = "Map 691",
						uuid = "cf69218b-99eb-4933-b4eb-fd6ac646a289",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V1.0/Alte Roite/AutoSim",
			eventType = 11,
			name = "O1N helper setup",
			timeout = 30,
			uuid = "b0d1e928-9b4f-be6b-a336-bb4992e0edc6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 691 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"691_5629\"] or {}\nstates[\"691_5629\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Alte Roite\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=5629}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"70201d25-86e3-41ad-8727-4dfeac520ee3",
								true,
							},
							
							{
								"423ef382-da62-7466-81fd-37ddb0bd5f49",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "3196686b-d0a0-50d4-b50c-0332f6f2f51e",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 691 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"691_5629\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "423ef382-da62-7466-81fd-37ddb0bd5f49",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "70201d25-86e3-41ad-8727-4dfeac520ee3",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V1.0/Alte Roite/AutoSim",
			name = "O1N select boss at encounter start",
			throttleTime = 500,
			uuid = "79834792-e177-9ff6-835e-8f709d4bbbee",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(231)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 15)\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"768a51f5-8b0b-4361-9b99-d2bcf79cffc7",
								true,
							},
							
							{
								"afe157af-1820-4f2e-aea9-25a50a5336d9",
								true,
							},
							
							{
								"8e081443-fa87-278a-8f2a-4779d6e9b8d8",
								true,
							},
						},
						name = "O1N AutoSim baseline",
						uuid = "12282c28-ea13-44f1-b64e-d790a9059b45",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 691 and (eventArgs.spellID == 9180 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "8e081443-fa87-278a-8f2a-4779d6e9b8d8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "afe157af-1820-4f2e-aea9-25a50a5336d9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 691,
						name = "Map 691",
						uuid = "768a51f5-8b0b-4361-9b99-d2bcf79cffc7",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V1.0/Alte Roite/AutoSim",
			eventType = 3,
			name = "O1N AutoSim baseline",
			uuid = "b7fc0e6b-e0aa-db31-987f-49abc7ab1333",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood",
			name = "Deltascape V2.0",
			uuid = "fa565562-b4cb-0217-ad4d-9636d4912f7d",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Deltascape V2.0",
			name = "Catastrophe",
			uuid = "37cf31bb-c322-e94c-8eff-a11f6a1ce52f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Deltascape V2.0/Catastrophe",
			name = "Draws",
			uuid = "3f0b85e3-2257-94c0-8671-a55af4ae7bb5",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[9616]=\"circle\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"00f3fe6e-d35e-fec4-8700-7ab50090f976",
								true,
							},
							
							{
								"26903c40-e640-575d-bd53-53180b16f825",
								true,
							},
						},
						name = "O2N hazard draws",
						uuid = "8bb791fd-3751-eb5d-a772-d711b3591407",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 692 and (eventArgs.aoeID == 9616)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 692,
						name = "Map 692",
						uuid = "00f3fe6e-d35e-fec4-8700-7ab50090f976",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 9616",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "26903c40-e640-575d-bd53-53180b16f825",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V2.0/Catastrophe/Draws",
			eventType = 18,
			name = "O2N hazard draws",
			uuid = "62def814-718b-b612-ace7-99a50eeb8339",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Deltascape V2.0/Catastrophe",
			name = "AutoSim",
			uuid = "e64102be-a060-6840-9e93-f9a7a156ad52",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"05061157-9598-4de4-80c8-88aeebf2a5a6",
								true,
							},
							
							{
								"e6aad4f4-1d2a-4618-aedf-58bcbc17697a",
								true,
							},
							
							{
								"bc137dad-2160-6244-b6b1-fb53d2b6fa90",
								true,
							},
						},
						name = "O2N helper setup",
						uuid = "4749947a-3170-df41-a735-f49bda38d657",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 692 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "bc137dad-2160-6244-b6b1-fb53d2b6fa90",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e6aad4f4-1d2a-4618-aedf-58bcbc17697a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 692,
						name = "Map 692",
						uuid = "05061157-9598-4de4-80c8-88aeebf2a5a6",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V2.0/Catastrophe/AutoSim",
			eventType = 11,
			name = "O2N helper setup",
			timeout = 30,
			uuid = "cd53ad38-20c9-5ea8-882d-378880a67d59",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 692 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"692_5631\"] or {}\nstates[\"692_5631\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Catastrophe\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=5631}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"2570c360-9c46-44e0-8a70-9d025803b0a6",
								true,
							},
							
							{
								"f2965cd0-68e5-0649-8093-14c360337f70",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "dc2c4f7e-d9d5-c47a-a04c-3a566dde63b5",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 692 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"692_5631\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "f2965cd0-68e5-0649-8093-14c360337f70",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2570c360-9c46-44e0-8a70-9d025803b0a6",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V2.0/Catastrophe/AutoSim",
			name = "O2N select boss at encounter start",
			throttleTime = 500,
			uuid = "ed1ccb04-6930-3ebc-8c59-f913fd76f25b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(281)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 15)\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"480a877c-f9ad-4c0e-8e22-aa7cd1196ddd",
								true,
							},
							
							{
								"f20219d1-11c2-4b60-82c1-2f7d39dea57f",
								true,
							},
							
							{
								"7f1497d0-2236-2fd7-8812-806ec8705b49",
								true,
							},
						},
						name = "O2N AutoSim baseline",
						uuid = "799f441f-d228-b98b-bcd4-b040db6e5489",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 692 and (eventArgs.spellID == 9490 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "7f1497d0-2236-2fd7-8812-806ec8705b49",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "f20219d1-11c2-4b60-82c1-2f7d39dea57f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 692,
						name = "Map 692",
						uuid = "480a877c-f9ad-4c0e-8e22-aa7cd1196ddd",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Deltascape V2.0/Catastrophe/AutoSim",
			eventType = 3,
			name = "O2N AutoSim baseline",
			uuid = "19bc44a0-d845-a063-83a5-190b052effd6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood",
			name = "Sigmascape V3.0",
			uuid = "1882a41c-fd98-f4ba-afd9-baea9705b464",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Sigmascape V3.0",
			name = "Guardian",
			uuid = "5054cd24-c072-2339-bc3f-f0a1784bd0a2",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Sigmascape V3.0/Guardian",
			name = "AutoSim",
			uuid = "06dedf0a-0018-e068-b895-3840b9902620",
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
						actionLua = "gStartCombat = false\nlocal settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"872f6d0a-30dc-4c9c-9ad7-0fa20f9b4e7c",
								true,
							},
							
							{
								"d64efe99-0e82-4f0b-bf95-91c98e76bbc3",
								true,
							},
							
							{
								"f8262d0a-f647-dd4b-8ede-6220160f2c2f",
								true,
							},
						},
						name = "O7N helper setup",
						uuid = "0f7b09e7-41db-7acd-b516-ff94ba2a823d",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 750 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "f8262d0a-f647-dd4b-8ede-6220160f2c2f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d64efe99-0e82-4f0b-bf95-91c98e76bbc3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 750,
						name = "Map 750",
						uuid = "872f6d0a-30dc-4c9c-9ad7-0fa20f9b4e7c",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/AutoSim",
			eventType = 11,
			name = "O7N helper setup",
			timeout = 30,
			uuid = "355c898a-3cdb-7320-8730-dbc56398e53d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 750 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"750_7107\"] or {}\nstates[\"750_7107\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Guardian\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=7107}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    gStartCombat = false\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"3135d73c-9874-497e-8abd-53e3f3f91005",
								true,
							},
							
							{
								"7a1d1851-fec8-2888-8ee8-d7f7f6372fa5",
								true,
							},
						},
						name = "O7N select boss at encounter start",
						uuid = "9d29dc6a-28ec-b923-9612-e9e463e7a68a",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 750 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"750_7107\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "7a1d1851-fec8-2888-8ee8-d7f7f6372fa5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "3135d73c-9874-497e-8abd-53e3f3f91005",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/AutoSim",
			name = "O7N select boss at encounter start",
			throttleTime = 500,
			uuid = "f50e7822-0a35-2769-8dda-4a09683e984c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.o7nForecastSet then\n    api.setAutoSimKillTime(332)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 20)\n    data.o7nForecastSet = true\nend\nself.used = true",
						conditions = 
						{
							
							{
								"5a830cf2-4d57-460b-b697-ab2a9ddc6023",
								true,
							},
							
							{
								"f843e508-2348-4b82-a736-0720469a7ff7",
								true,
							},
							
							{
								"66242d97-b339-4feb-9e74-b17fb2695404",
								true,
							},
						},
						name = "O7N AutoSim baseline",
						uuid = "59d5306a-a504-156a-a50d-db74dcb252ac",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 750 and (eventArgs.entityContentID == 7107 and eventArgs.spellID == 10091 and not data.o7nForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "66242d97-b339-4feb-9e74-b17fb2695404",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "f843e508-2348-4b82-a736-0720469a7ff7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 750,
						name = "Map 750",
						uuid = "5a830cf2-4d57-460b-b697-ab2a9ddc6023",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/AutoSim",
			eventType = 3,
			name = "O7N AutoSim baseline",
			uuid = "873f1558-52e7-d4d1-90b4-ff8feca843cc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Sigmascape V3.0/Guardian",
			name = "Draws",
			uuid = "e1384832-9e71-0a51-8be1-e7672a4a390a",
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
						actionLua = "local e = eventArgs\nlocal ms = math.floor(e.channelTimeMax * 1000)\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if e.spellID == 10091 then\n        drawer:addTimedRectOnEnt(ms, e.entityID, 40, 6, nil, 0, false, false, true)\n    elseif e.spellID == 10087 then\n        drawer:addTimedRectOnEnt(ms, e.entityID, 60, 10, nil, 0, false, false, true)\n    elseif e.spellID == 10080 then\n        drawer:addTimedRectOnEnt(ms, e.entityID, 50, 10, nil, 0, false, false, true)\n    elseif e.spellID == 10081 then\n        drawer:addTimedCircleOnEnt(ms, e.entityID, 10, 0, false, true)\n    elseif e.spellID == 10688 then\n        drawer:addTimedCircleOnEnt(ms, e.entityID, 15, 0, false, true)\n    else\n        drawer:addTimedCircleOnEnt(ms, e.entityID, 8, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdownOnEnt(ms, e.entityID, 0xFFFFFFFF, true, 1.1, 1, 0, \"\")\nend\nself.used = true",
						conditions = 
						{
							
							{
								"3d80f026-fd7b-4b6e-bae7-065674de146b",
								true,
							},
							
							{
								"1717766a-b2dc-40f1-8cb4-f9861108acac",
								true,
							},
						},
						name = "O7N cast hazard draws",
						uuid = "3f9ba3c7-2bd7-434b-a1aa-0c3fe4a4fa51",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 750 and (eventArgs.spellID == 10091 or eventArgs.spellID == 10087 or eventArgs.spellID == 10080 or eventArgs.spellID == 10081 or eventArgs.spellID == 10688 or eventArgs.spellID == 10079)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 750,
						name = "Map 750",
						uuid = "3d80f026-fd7b-4b6e-bae7-065674de146b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mechanic ID",
						spellIDList = 
						{
							10091,
							10087,
							10080,
							10081,
							10688,
							10079,
						},
						uuid = "1717766a-b2dc-40f1-8cb4-f9861108acac",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/Draws",
			eventType = 3,
			name = "O7N cast hazard draws",
			uuid = "667b72b3-f3d1-e595-a9ac-21c2896a3960",
			version = 2,
		},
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
						alertDuration = 2200,
						alertPriority = 2,
						alertTTS = true,
						alertText = "Knockback - immunity or stay near centre",
						conditions = 
						{
							
							{
								"246d18fb-101b-4c90-9670-28cd70fa4646",
								true,
							},
							
							{
								"f3b28959-79a1-1efc-b1c0-8576ad18a16f",
								true,
							},
						},
						uuid = "68fc3b94-6168-dab2-92d3-e63bf7a4c16e",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 750 and (eventArgs.entityContentID == 7107 and eventArgs.spellID == 10086)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "f3b28959-79a1-1efc-b1c0-8576ad18a16f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 750,
						name = "Map 750",
						uuid = "246d18fb-101b-4c90-9670-28cd70fa4646",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/Draws",
			eventType = 3,
			name = "O7N Shockwave warning",
			uuid = "d6e04f3e-d075-a076-a185-5fe14e41d61c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Sigmascape V3.0/Guardian",
			name = "Mitigations",
			uuid = "af111e5e-3a35-8105-9819-288b9d477383",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"0cadb34b-cc1b-48be-b127-6eac1791fe89",
								true,
							},
							
							{
								"562934a3-8de0-3cf4-970e-387d7c2f14f8",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "7f5a0fb8-afbd-32d4-a70d-0cc95eae6928",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 750 and (eventArgs.entityContentID == 7107 and eventArgs.spellID == 10086 and (p.job == 6 or p.job == 7 or p.job == 24 or p.job == 25 or p.job == 26 or p.job == 27 or p.job == 28 or p.job == 33 or p.job == 35 or p.job == 40 or p.job == 42))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "562934a3-8de0-3cf4-970e-387d7c2f14f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 750,
						name = "Map 750",
						uuid = "0cadb34b-cc1b-48be-b127-6eac1791fe89",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/Mitigations",
			eventType = 3,
			name = "O7N Shockwave - Surecast (casters and healers)",
			timeout = 1.5,
			uuid = "bca5cc2b-2409-c8b2-94d4-4d22dd77ccaf",
			version = 2,
		},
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
								"1cd3fc7f-28fa-4b05-a5dd-7f1d6e778ba4",
								true,
							},
							
							{
								"9c8e0b8d-76de-078a-9cee-31d5a0f66b97",
								true,
							},
						},
						gVar = "ACR_TensorRequiem4_Hotbar_ArmsLength",
						uuid = "43353c84-4ca0-8de1-854d-34dfb2228b3d",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 750 and eventArgs.entityContentID == 7107\n    and eventArgs.spellID == 10086\n    and (p.job == 1 or p.job == 2 or p.job == 3 or p.job == 4 or p.job == 5\n        or p.job == 19 or p.job == 20 or p.job == 21 or p.job == 22 or p.job == 23\n        or p.job == 29 or p.job == 30 or p.job == 31 or p.job == 32 or p.job == 34\n        or p.job == 37 or p.job == 38 or p.job == 39 or p.job == 41)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "9c8e0b8d-76de-078a-9cee-31d5a0f66b97",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 750,
						name = "Map 750",
						uuid = "1cd3fc7f-28fa-4b05-a5dd-7f1d6e778ba4",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Sigmascape V3.0/Guardian/Mitigations",
			eventType = 3,
			name = "O7N Shockwave - Arm's Length (physical jobs)",
			timeout = 1.5,
			uuid = "68d6cb39-5c71-b644-a6c5-3a8e0034ca97",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood",
			name = "Alphascape V4.0",
			uuid = "0a4ea72b-a92d-d60a-97c1-be3a43c5667a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Alphascape V4.0",
			name = "Omega-M and Omega-F",
			uuid = "86e9d00d-7f3a-4a3c-9859-67bf74516c39",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Alphascape V4.0/Omega-M and Omega-F",
			name = "AutoSim",
			uuid = "dcf42e2d-f0d9-b70d-8a42-a5d38a9fb679",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n if settings.DutyHelper then settings.DutyHelper.enabled = false end\n if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"c6aa3e78-2510-4bce-83cd-a1ba98333288",
								true,
							},
							
							{
								"c3b35843-629a-4ac2-be89-98a029da01cf",
								true,
							},
							
							{
								"e9785684-4383-43d5-92fc-3992b14a2775",
								true,
							},
							
							{
								"4726f703-ad26-e46d-b7ce-38d71afc3e81",
								true,
							},
						},
						name = "helper setup",
						uuid = "3ebffe34-01f4-75a6-8f56-467985291566",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 801",
						name = "Alphascape V4.0 and mechanic",
						uuid = "4726f703-ad26-e46d-b7ce-38d71afc3e81",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[801]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "e9785684-4383-43d5-92fc-3992b14a2775",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c3b35843-629a-4ac2-be89-98a029da01cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 801,
						name = "Map 801",
						uuid = "c6aa3e78-2510-4bce-83cd-a1ba98333288",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V4.0/Omega-M and Omega-F/AutoSim",
			eventType = 11,
			name = "O12N helper setup",
			timeout = 30,
			uuid = "60c80a25-19a4-4a02-84d4-673cac117307",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nlocal current = TensorCore.mGetTarget()\nlocal state = data.normalRaidsO12N or {}\ndata.normalRaidsO12N = state\nlocal male, female = 9339, 9340\nlocal filterMale = TensorCore.hasBuff(player, 1660)\nlocal filterFemale = TensorCore.hasBuff(player, 1661)\nlocal required = filterMale and female or filterFemale and male or nil\nlocal function usable(entity)\n return entity and entity.alive and entity.targetable and entity.attackable\nend\n-- Content IDs change as Omega swaps forms; the model identifies each body.\nlocal function findBoss(model, maxDistance)\n for _, contentID in ipairs({7633, 7634, 7635}) do\n  for _, entity in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=contentID}) or {}) do\n   local actualModel = usable(entity) and Argus.getEntityModel(entity)\n   if (actualModel == 9339 or actualModel == 9340) and (not model or actualModel == model)\n    and (not maxDistance or (entity.pos and TensorCore.getDistance2d(player.pos, entity.pos) <= maxDistance)) then\n    return entity\n   end\n  end\n end\nend\nlocal function log(reason, desired)\n local message = string.format(\"[O12N Target] %s current=%s desired=%s assignedModel=%s filterM=%s filterF=%s\",\n  reason, tostring(current and current.id), tostring(desired), tostring(required),\n  tostring(filterMale), tostring(filterFemale))\n if state.lastMessage ~= message then\n  state.lastMessage = message\n  TensorCore.timelineLogToFile(message .. \"\\n\")\n end\nend\n-- Forecast only observed periods when neither permitted Omega can be hit.\nif player.incombat and not (filterMale and filterFemale) then\n local api = TensorCore.API.TensorACR if not (api.isAutoSimCapable() and api.isAutoSimReady()) then api=setmetatable({getAutoSimTime=function() return 0 end},{__index=function() return function() end end}) end\n local elapsed = api.getAutoSimTime()\n if type(elapsed) == \"number\" and elapsed > 0 then\n  if not state.forecastSet then\n   api.setAutoSimKillTime(math.max(348.375, elapsed + 5))\n   state.forecastSet = true\n  elseif elapsed >= (state.killAt or 348.375) - 2 then\n   state.killAt = elapsed + 10\n   api.setAutoSimKillTime(state.killAt)\n  end\n  local available = findBoss(required) ~= nil\n  if available and state.downtime then\n   api.clearAutoSimPhases(\"FullDowntime\")\n   state.downtime = nil\n  elseif not available and (not state.downtime or elapsed >= state.downtime - 0.5) then\n   api.clearAutoSimPhases(\"FullDowntime\")\n   state.downtime = elapsed + 1.5\n   api.addAutoSimPhase(\"FullDowntime\", elapsed, state.downtime, 1)\n  end\n end\nend\nif state.pending and current and current.id == state.pending then\n log(\"confirmed target\", state.pending)\n state.pending = nil\nend\nif filterMale and filterFemale then self.used = true; return end\nlocal wantsInitial = not player.incombat and not state.initial\nif not required and not wantsInitial then self.used = true; return end\nif usable(current) and Argus.getEntityModel(current) == (required or male) then\n state.initial = true\nelse\n local boss = findBoss(required or male, 35)\n if not boss then\n  log(\"waiting for eligible boss in range\", nil)\n elseif player.castinginfo and (player.castinginfo.castingid > 0 or player.castinginfo.channelingid > 0) then\n  log(\"waiting for cast to finish\", boss.id)\n elseif not state.requestedAt or Now() - state.requestedAt >= 1500 then\n  log(\"target request\", boss.id)\n  state.pending = boss.id\n  state.requestedAt = Now()\n  Player:SetTarget(boss.id)\n end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"889bee70-5658-c594-b2fb-adbc83cde644",
								true,
							},
						},
						name = "target Omega using Packet Filter",
						uuid = "d7f6fdaa-4d20-fb40-9587-e515243425d4",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=801 then return false end\nlocal state=data.normalRaidsO12N\nif not state then return true end\nlocal current=TensorCore.mGetTarget()\nif state.pending and current and current.id==state.pending then return true end\nlocal filterMale,filterFemale=TensorCore.hasBuff(p,1660),TensorCore.hasBuff(p,1661)\nlocal required=filterMale and 9340 or filterFemale and 9339 or nil\nlocal function usable(e) return e and e.alive and e.targetable and e.attackable end\nlocal function findBoss(model,maxDistance)\n for _,cid in ipairs({7633,7634,7635}) do\n  for _,e in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n   local actual=usable(e) and Argus.getEntityModel(e)\n   if (actual==9339 or actual==9340) and (not model or actual==model)\n    and (not maxDistance or (e.pos and TensorCore.getDistance2d(p.pos,e.pos)<=maxDistance)) then return e end\n  end\n end\nend\n-- forecast upkeep while at least one Omega can be forbidden\nif p.incombat and not (filterMale and filterFemale) then\n local elapsed=pcall(TensorCore.API.TensorACR.getAutoSimTime) and TensorCore.API.TensorACR.getAutoSimTime()\n if type(elapsed)==\"number\" and elapsed>0 then\n  if not state.forecastSet or elapsed>=(state.killAt or 348.375)-2 then return true end\n  local available=findBoss(required)~=nil\n  if (available and state.downtime) or (not available and (not state.downtime or elapsed>=state.downtime-0.5)) then return true end\n end\nend\nif filterMale and filterFemale then return false end\nlocal wantsInitial=not p.incombat and not state.initial\nif not required and not wantsInitial then return false end\nif usable(current) and Argus.getEntityModel(current)==(required or 9339) then\n return not state.initial\nend\nif not findBoss(required or 9339,35) then return false end\nif p.castinginfo and (p.castinginfo.castingid>0 or p.castinginfo.channelingid>0) then return false end\nreturn not state.requestedAt or Now()-state.requestedAt>=1500",
						dequeueIfLuaFalse = true,
						name = "Alphascape V4.0 and mechanic",
						uuid = "889bee70-5658-c594-b2fb-adbc83cde644",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V4.0/Omega-M and Omega-F/AutoSim",
			name = "O12N target Omega using Packet Filter",
			throttleTime = 300,
			uuid = "8bd9f318-338b-aa83-9bc8-44e7a11db419",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Alphascape V4.0/Omega-M and Omega-F",
			name = "Draws",
			uuid = "20ab6417-96df-0c51-ad91-734d42b4443f",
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
						actionLua = "local e = eventArgs\nlocal remaining = math.floor(e.startTime + e.duration * 1000 - Now())\nif remaining <= 0 then return end\nlocal drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\nif e.aoeID == 13065 or e.aoeID == 13055 then\n drawer:addTimedCircle(remaining, e.x, e.y, e.z, e.aoeLength, 0, false, true)\nelse\n drawer:addTimedRect(remaining, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\nend\nAnyoneCore.addWorldTextCountdown(remaining, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nself.used = true",
						conditions = 
						{
							
							{
								"cfe31ecf-f37b-4e1b-b60d-3158b64afcbd",
								true,
							},
							
							{
								"24ab7467-0f20-45e7-8682-48646c601cb8",
								true,
							},
							
							{
								"8c96e220-5ffc-aede-904b-a11fde8dc1c6",
								true,
							},
						},
						name = "cast hazard draws",
						uuid = "f8feb126-dbf0-60f8-8df6-9a21fda47d44",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 801 and (eventArgs.aoeID == 13065 or eventArgs.aoeID == 13055 or eventArgs.aoeID == 13088 or eventArgs.aoeID == 13091)",
						name = "Alphascape V4.0 and mechanic",
						uuid = "8c96e220-5ffc-aede-904b-a11fde8dc1c6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[801]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "24ab7467-0f20-45e7-8682-48646c601cb8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 801,
						name = "Map 801",
						uuid = "cfe31ecf-f37b-4e1b-b60d-3158b64afcbd",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V4.0/Omega-M and Omega-F/Draws",
			eventType = 18,
			name = "O12N cast hazard draws",
			uuid = "ceee5e1d-77c0-9a17-ac0e-a7b38f564fae",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood",
			name = "Alphascape V2.0",
			uuid = "95a8e2c3-da58-432a-adea-844feedf1ede",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Alphascape V2.0",
			name = "Midgardsormr",
			uuid = "cd6ab120-570a-f4b5-a5cd-17c33d0c199a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr",
			name = "AutoSim",
			uuid = "5964fc08-2d50-bfc1-b929-424686b4339d",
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
						actionLua = "gStartCombat=false\nlocal s=AnyoneCore and AnyoneCore.Settings\nif s then\n if s.DutyHelper then s.DutyHelper.enabled=false end\n if s.PrepullHelper then s.PrepullHelper.enabled=false end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7c7c92b7-bf29-9cba-8b56-91e95900e57e",
								true,
							},
							
							{
								"872421d2-f892-4156-a1f8-a0dfe6ab053f",
								true,
							},
						},
						name = "O10N helper setup",
						uuid = "77a5e58c-541a-71f5-9b51-4f7b4d733a98",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "7c7c92b7-bf29-9cba-8b56-91e95900e57e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "872421d2-f892-4156-a1f8-a0dfe6ab053f",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/AutoSim",
			eventType = 11,
			name = "O10N helper setup",
			timeout = 30,
			uuid = "ecccc5b7-c422-8956-8bb0-15f430b1b234",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nif not data.o10nPick then return end\nif not TensorCore.mGetPlayer().incombat then gStartCombat=false end\nPlayer:SetTarget(data.o10nPick)",
						conditions = 
						{
							
							{
								"c62a9034-7a72-e68a-b7e9-81716a4db624",
								true,
							},
							
							{
								"5cf0175d-f135-7bbe-a645-dd379f294482",
								true,
							},
							
							{
								"b35e3e88-6f5e-db1a-8943-604354502c80",
								true,
							},
						},
						name = "Select Midgardsormr",
						uuid = "d68267e0-3707-36cc-ae5d-47e387ff0a07",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "c62a9034-7a72-e68a-b7e9-81716a4db624",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						dequeueIfLuaFalse = true,
						name = "AutoSim ACR ready",
						uuid = "5cf0175d-f135-7bbe-a645-dd379f294482",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.pos then return false end\nlocal t=TensorCore.mGetTarget()\nif t and t.alive and t.targetable and t.attackable then return false end\nfor _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=7641}) or {}) do\n if b.alive and b.targetable and b.attackable and b.pos and TensorCore.getDistance2d(p.pos,b.pos)<=45 then data.o10nPick=b.id return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "No usable target, Midgardsormr targetable",
						uuid = "b35e3e88-6f5e-db1a-8943-604354502c80",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/AutoSim",
			name = "O10N select Midgardsormr before the pull and after the dragon phase",
			throttleTime = 500,
			uuid = "6ff1218d-b4bc-e333-b31a-5fd97a29bf5f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal api=TensorCore.API.TensorACR\nlocal ok,t=pcall(api.getAutoSimTime)\nif not ok or type(t)~='number' or t<0 or t>60 or data.o10nForecast then return end\napi.setAutoSimKillTime(319.5)\napi.clearAutoSimUncertainty()\napi.addAutoSimUncertainty(0,15)\napi.clearAutoSimPhases('FullDowntime')\ndata.o10nDown=api.addAutoSimPhase('FullDowntime',155.5,172.8,1)\ndata.o10nForecast=true",
						conditions = 
						{
							
							{
								"5f632598-0e6e-52ff-abe9-62ca9e18a4ec",
								true,
							},
							
							{
								"5f1c2b1e-9e04-5724-9240-1416a206b093",
								true,
							},
							
							{
								"df8efaf8-98cb-2c88-be55-b258c48dcbc9",
								true,
							},
						},
						name = "Set kill time and the dragon phase downtime",
						uuid = "9f06e920-d573-0941-9fdc-3659cea1f53e",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "5f632598-0e6e-52ff-abe9-62ca9e18a4ec",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==7641 and (eventArgs.spellID==12743 or eventArgs.spellID==12744) and not data.o10nForecast",
						dequeueIfLuaFalse = true,
						name = "First Coil",
						uuid = "5f1c2b1e-9e04-5724-9240-1416a206b093",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "df8efaf8-98cb-2c88-be55-b258c48dcbc9",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/AutoSim",
			eventType = 2,
			name = "O10N AutoSim baseline",
			uuid = "173101c4-5adb-b1f7-8d62-0d11b8dccd27",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal api=TensorCore.API.TensorACR\nlocal ok,now=pcall(api.getAutoSimTime)\nif not ok or type(now)~='number' or now<100 or now>220 then return end\ndata.o10nLeft=now\nif data.o10nDown then pcall(api.removeAutoSimPhase,data.o10nDown) data.o10nDown=nil end\ndata.o10nDown=api.addAutoSimPhase('FullDowntime',now,now+17.3,1)",
						conditions = 
						{
							
							{
								"8f38c365-b0ed-1606-a621-da59eb0819fe",
								true,
							},
							
							{
								"57585e36-7abd-1ef7-8a5b-d51da9deb1a8",
								true,
							},
							
							{
								"24109d50-0ca9-ef28-8e49-f03c0643f562",
								true,
							},
						},
						name = "Move the downtime to the real time",
						uuid = "7961d89a-3004-56bf-beac-41bc23e7f5d4",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "8f38c365-b0ed-1606-a621-da59eb0819fe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not not (eventArgs.entityContentID==7641 and not eventArgs.isTargetable and data.o10nForecast)",
						dequeueIfLuaFalse = true,
						name = "Midgardsormr became untargetable",
						uuid = "57585e36-7abd-1ef7-8a5b-d51da9deb1a8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						dequeueIfLuaFalse = true,
						name = "AutoSim ACR ready",
						uuid = "24109d50-0ca9-ef28-8e49-f03c0643f562",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/AutoSim",
			eventType = 26,
			name = "O10N AutoSim downtime sync - Midgardsormr leaves",
			uuid = "c6df9b69-f547-e233-8d8c-a0ea3eb845e9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal api=TensorCore.API.TensorACR\nlocal ok,now=pcall(api.getAutoSimTime)\nlocal left=data.o10nLeft\ndata.o10nLeft=nil\nif not ok or type(now)~='number' or not left then return end\nif data.o10nDown then pcall(api.removeAutoSimPhase,data.o10nDown) data.o10nDown=nil end\nif now>left then data.o10nDown=api.addAutoSimPhase('FullDowntime',left,now,1) end\napi.setAutoSimKillTime(319.5+(now-172.8))",
						conditions = 
						{
							
							{
								"0c8f3dd6-1f08-5024-af68-9b6fce729e88",
								true,
							},
							
							{
								"c23bb790-b7d3-3380-9d1b-a1f712c6087a",
								true,
							},
							
							{
								"642c4bfc-43d1-5b20-941b-bb96ab6e6187",
								true,
							},
						},
						name = "End the downtime and shift the kill time",
						uuid = "ae1f947c-39d9-d741-a4c1-147927d64652",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "0c8f3dd6-1f08-5024-af68-9b6fce729e88",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not data.o10nLeft then return false end\nfor _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=7641}) or {}) do\n if b.alive and b.targetable then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Left earlier and targetable again",
						uuid = "c23bb790-b7d3-3380-9d1b-a1f712c6087a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						dequeueIfLuaFalse = true,
						name = "AutoSim ACR ready",
						uuid = "642c4bfc-43d1-5b20-941b-bb96ab6e6187",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/AutoSim",
			name = "O10N AutoSim downtime sync - Midgardsormr returns",
			throttleTime = 500,
			uuid = "8885faa3-5534-946d-9354-2c260be14744",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr",
			name = "Draws",
			uuid = "c7f9c1d7-5ac1-57db-9cf8-869cc6d5bb4b",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal id=e.spellID\nif id==12743 then data.o10nSpin='H' return end\nif id==12744 then data.o10nSpin='V' return end\nlocal first=data.o10nSpin\ndata.o10nSpin=nil\nif not first then return end\nlocal boss=TensorCore.mGetEntity(e.entityID)\nlocal y=(boss and boss.pos and boss.pos.y) or 0\nlocal red=TensorCore.getMoogleFlatDrawer()\ndata.o10nSpinAt=Now()\nif id==12745 then\n if first=='H' then red:addTimedCircle(3500,100,y,100,14) end\nelseif id==12747 then\n if first=='H' then\n  red:addTimedDonut(3500,100,y,100,10,40)\n else\n  for k=0,3 do red:addTimedRect(4000,100,y,100,30,18,e.heading+k*math.pi/2) end\n end\nend",
						conditions = 
						{
							
							{
								"dd76c45e-38d0-2c7b-94bd-734b986e944e",
								true,
							},
							
							{
								"cf7a7771-9a61-5e58-a967-371892201dc4",
								true,
							},
						},
						name = "Draw the second spin result",
						uuid = "822e3ed1-92dd-6143-abc8-12965e50b7bc",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "dd76c45e-38d0-2c7b-94bd-734b986e944e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.entityContentID~=7641 then return false end\nlocal id=eventArgs.spellID\nreturn id==12743 or id==12744 or id==12745 or id==12747",
						dequeueIfLuaFalse = true,
						name = "Boss spin",
						uuid = "cf7a7771-9a61-5e58-a967-371892201dc4",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/Draws",
			eventType = 2,
			name = "O10N spin combos - show the result early",
			uuid = "af17550a-d366-fc90-b456-b6bf578f6398",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal id=e.aoeID\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal red=TensorCore.getMoogleFlatDrawer()\nlocal green=TensorCore.getStaticDrawer(0x5033FF33)\nif id==12749 or id==12751 or id==12752 then\n -- the spin preview normally covers these; draw only when it did not\n if data.o10nSpinAt and Now()-data.o10nSpinAt<6000 then return end\n if id==12749 then\n  red:addTimedCircle(ms,e.x,e.y,e.z,14)\n elseif id==12751 then\n  red:addTimedDonut(ms,e.x,e.y,e.z,10,40)\n else\n  for k=0,3 do red:addTimedRect(ms,e.x,e.y,e.z,30,18,e.heading+k*math.pi/2) end\n end\nelseif id==12742 then\n -- Akh Morn: four stack hits on the marked player\n green:addTimedCircleOnEnt(ms+4500,e.targetAttach,6)\nelseif id==12754 then\n red:addTimedCircleOnEnt(ms,e.targetAttach,5)\nelseif id==12755 then\n red:addTimedCircle(ms,e.x,e.y,e.z,6)\nelseif id==12865 or id==13867 then\n red:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading)\nelseif id==13755 then\n -- Dry Ice puddle grows to 9 and stays until it grows again\n red:addTimedCircle(ms+8000,e.x,e.y,e.z,9)\nelseif id==13756 then\n -- the large puddle stays until Rime Wreath\n red:addTimedCircle(ms+29500,e.x,e.y,e.z,12)\nelseif id==13871 then\n -- Exaflare: first circle, then four more 8 yalms further every 1.5 s\n local dx,dz=math.sin(e.heading),math.cos(e.heading)\n for k=0,4 do red:addTimedCircle(ms+1500*k,e.x+dx*8*k,e.y,e.z+dz*8*k,6) end\nend",
						conditions = 
						{
							
							{
								"8a09b82a-d0e9-ec78-8610-0b453d95cc14",
								true,
							},
							
							{
								"39189bb4-82cb-166c-9d03-815035869717",
								true,
							},
						},
						name = "Draw attack",
						uuid = "df4fccbe-ce57-20ce-9a82-f9b23f752c65",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "8a09b82a-d0e9-ec78-8610-0b453d95cc14",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[12742]=1,[12749]=1,[12751]=1,[12752]=1,[12754]=1,[12755]=1,[12865]=1,[13867]=1,[13755]=1,[13756]=1,[13871]=1}\nreturn ids[eventArgs.aoeID]==1",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "39189bb4-82cb-166c-9d03-815035869717",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/Draws",
			eventType = 18,
			name = "O10N cast hazard draws",
			uuid = "95bb16ac-c72c-adb1-b83f-89158011f0ec",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal x,y,z=e.castPosX,e.castPosY,e.castPosZ\nif not x then\n local ent=TensorCore.mGetEntity(e.entityID)\n if not ent or not ent.pos then return end\n x,y,z=ent.pos.x,ent.pos.y,ent.pos.z\nend\nlocal red=TensorCore.getMoogleFlatDrawer()\nif e.spellID==13874 then\n -- starts at 6, grows to 9 about 8.7 s later\n red:addTimedCircle(8700,x,y,z,6)\nelse\n red:addTimedCircle(5200,x,y,z,4)\nend",
						conditions = 
						{
							
							{
								"046731a6-d005-751b-aab3-c5d63967e4e5",
								true,
							},
							
							{
								"2c1b6689-4a88-aeb5-b469-72ae9a87c866",
								true,
							},
						},
						name = "Draw circle at the drop",
						uuid = "19d5cdfc-01b5-13bd-8170-f954d63c516f",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "046731a6-d005-751b-aab3-c5d63967e4e5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==7641 and (eventArgs.spellID==13874 or eventArgs.spellID==13872)",
						dequeueIfLuaFalse = true,
						name = "Dry Ice or Akh Rhai",
						uuid = "2c1b6689-4a88-aeb5-b469-72ae9a87c866",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/Draws",
			eventType = 2,
			name = "O10N Dry Ice drop and Akh Rhai circles",
			uuid = "8b3b0c8a-f83f-964d-ad17-4d62625da829",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal me=TensorCore.mGetPlayer()\nif e.markerID==40 then\n local boss\n for _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=7641}) or {}) do\n  if b.targetable then boss=b break end\n end\n if boss then TensorCore.getMoogleFlatDrawer():addTimedConeOnEnt(4100,boss.id,60,math.pi/6,e.entityID) end\n if me and e.entityID==me.id then TensorCore.addAlertText(4000,'Earth Shaker on you - move away from the group',1,2,true,75) end\nelseif me and e.entityID==me.id then\n TensorCore.addAlertText(5000,'Dry Ice on you - drop it at the edge',1,2,true,75)\nend",
						conditions = 
						{
							
							{
								"10a8f16b-c5be-4696-b5f4-1a7a4cb30251",
								true,
							},
							
							{
								"d1c2f5c6-2038-d65a-a4dd-7b8c9eeb494e",
								true,
							},
						},
						name = "Cone and callout",
						uuid = "61d1af43-baab-63a7-80e8-d0a1da0fce79",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "10a8f16b-c5be-4696-b5f4-1a7a4cb30251",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==40 or eventArgs.markerID==67",
						dequeueIfLuaFalse = true,
						name = "Earth Shaker or Dry Ice marker",
						uuid = "d1c2f5c6-2038-d65a-a4dd-7b8c9eeb494e",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/Draws",
			eventType = 4,
			name = "O10N Earth Shaker cones and Dry Ice callout",
			uuid = "781da6a7-bd1a-038b-903b-f5045fa9f242",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "TensorCore.addAlertText(5000,'Thin Ice - stand still, every step slides you 15y',1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"fb4dff84-603d-fb9d-ae10-cdfa81367ae0",
								true,
							},
							
							{
								"46ae9735-0eda-089c-8167-fef464efda32",
								true,
							},
							
							{
								"e280537e-c034-9571-ae1f-7680b2f05d3f",
								true,
							},
						},
						name = "Callout",
						uuid = "9c3c8d6c-0f17-c8fb-9e62-d9c48004ba90",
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
						localmapid = 799,
						name = "Alphascape V2.0",
						uuid = "fb4dff84-603d-fb9d-ae10-cdfa81367ae0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventBuffID = 911,
						name = "Thin Ice applied",
						uuid = "46ae9735-0eda-089c-8167-fef464efda32",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn eventArgs.kind=='Gain' and p~=nil and eventArgs.entityID==p.id",
						dequeueIfLuaFalse = true,
						name = "Applied to me",
						uuid = "e280537e-c034-9571-ae1f-7680b2f05d3f",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr/Draws",
			eventType = 8,
			name = "O10N Thin Ice callout",
			uuid = "b7edaa04-2341-bf2b-b5db-58180e67ddf4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[12742]='Akh Morn',[12749]='Azure Wings',[12751]='Stygian Maw',[12752]='Bloodied Maw',[12753]='Earth Shaker',[12754]='Thunderstorm',[12755]='Horrid Roar',[12865]='Cauterize',[13867]='Scarlet Thread',[13755]='Dry Ice',[13756]='Dry Ice',[13871]='Exaflare',[13295]='Rime Wreath',[13865]='Northern Cross'}) do\n bl[id]={label=label,source='Normal Raids Reactions'}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"e034486d-cfaa-8167-a117-4b1169888e4f",
								true,
							},
							
							{
								"2cef92db-debf-b5a2-884e-0a7a3f1979ec",
								true,
							},
						},
						name = "Apply O10N blacklist",
						uuid = "7548d5b6-bf65-9799-a394-f645ba11b7f5",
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
						localmapid = 799,
						name = "O10N map",
						uuid = "e034486d-cfaa-8167-a117-4b1169888e4f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[12742]='Akh Morn',[12749]='Azure Wings',[12751]='Stygian Maw',[12752]='Bloodied Maw',[12753]='Earth Shaker',[12754]='Thunderstorm',[12755]='Horrid Roar',[12865]='Cauterize',[13867]='Scarlet Thread',[13755]='Dry Ice',[13756]='Dry Ice',[13871]='Exaflare',[13295]='Rime Wreath',[13865]='Northern Cross'}) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Normal Raids Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "2cef92db-debf-b5a2-884e-0a7a3f1979ec",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/Alphascape V2.0/Midgardsormr",
			name = "[Utility] O10N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "632109c5-2dec-ff3c-b9d6-ffd54f5d4dba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Shadowbringers",
			uuid = "50a311cd-7c56-9e78-80d2-94b823903e5a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "Eden's Gate Resurrection",
			uuid = "d9e2a7dc-0ffc-2a25-8b78-e3364af124a6",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Gate Resurrection",
			name = "AutoSim",
			uuid = "101fd57c-1ed6-7196-9c86-2d4154171f01",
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
						actionLua = "if not data.e1nHelpers then\n gStartCombat=false\n local s=AnyoneCore and AnyoneCore.Settings\n if s then\n  if s.DutyHelper then s.DutyHelper.enabled=false end\n  if s.PrepullHelper then s.PrepullHelper.enabled=false end\n end\n data.e1nHelpers=true\nend\nlocal p=TensorCore.mGetPlayer()\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then\n data.e1nInitialTarget=true\nelse\n for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=8345}) or {}) do\n  if boss.alive and boss.targetable and boss.attackable and boss.pos and\n     TensorCore.getDistance2d(p.pos,boss.pos)<=35 then\n   gStartCombat=false\n   Player:SetTarget(boss.id)\n   break\n  end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"46b215f9-b3be-477f-b17e-3807f0e23d52",
								true,
							},
							
							{
								"9b5b71be-84e3-a556-af2a-852a789dc1ce",
								true,
							},
						},
						name = "E1N helpers and initial Eden Prime target",
						uuid = "337c86d3-2e6e-e7a2-9aa1-53a55ea5817a",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nreturn not p.incombat and p.alive and not data.e1nInitialTarget",
						dequeueIfLuaFalse = true,
						name = "Resurrection and mechanic",
						uuid = "9b5b71be-84e3-a556-af2a-852a789dc1ce",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "46b215f9-b3be-477f-b17e-3807f0e23d52",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/AutoSim",
			name = "E1N helpers and initial Eden Prime target",
			throttleTime = 1000,
			uuid = "66eaa799-36a6-3b96-ae2a-cd6563a737fa",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal elapsed=api.getAutoSimTime()\nif type(elapsed)~=\"number\" or elapsed<=0 or elapsed>20 then self.used=true;return end\nlocal offset=elapsed-6.157\nlocal function publish(firstDown,addsUp,addsDown,stasis,breath,returnAt)\n api.setAutoSimKillTime(returnAt+74.687)\n api.clearAutoSimPhases(\"FullDowntime\")\n api.clearAutoSimPhases(\"Stun\")\n -- Observed events can arrive out of the forecast order; only publish windows that end after they start.\n if addsUp>firstDown then api.addAutoSimPhase(\"FullDowntime\",firstDown,addsUp,1) end\n if returnAt>addsDown then api.addAutoSimPhase(\"FullDowntime\",addsDown,returnAt,1) end\n if breath>stasis then api.addAutoSimPhase(\"Stun\",stasis,breath,1) end\nend\napi.clearAutoSimUncertainty()\napi.addAutoSimUncertainty(0,25)\ndata.e1nForecast={publish=publish,down=167.25+offset,adds=183.09+offset,last=211.959+offset,stasis=217.147+offset,breath=343.546+offset,resume=353.788+offset}\nlocal s=data.e1nForecast\npublish(s.down,s.adds,s.last,s.stasis,s.breath,s.resume)\nself.used=true",
						conditions = 
						{
							
							{
								"cbcc9d9a-557b-4f71-b170-8377dfd6f5a4",
								true,
							},
							
							{
								"049b4b12-71c4-41d7-b279-a488a824a1e7",
								true,
							},
							
							{
								"10da698e-9908-4381-a211-ef5baeaaab81",
								true,
							},
							
							{
								"1ea448e9-d7a9-4103-a170-85a93df2aed5",
								true,
							},
						},
						name = "E1N AutoSim forecast",
						uuid = "79d3cee0-0f09-eb5a-8786-7963fddcf9d8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nreturn not data.e1nForecast and eventArgs.entityContentID==8345 and eventArgs.spellID==15777",
						name = "Resurrection and mechanic",
						uuid = "1ea448e9-d7a9-4103-a170-85a93df2aed5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[849]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "10da698e-9908-4381-a211-ef5baeaaab81",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "049b4b12-71c4-41d7-b279-a488a824a1e7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 849,
						name = "Map 849",
						uuid = "cbcc9d9a-557b-4f71-b170-8377dfd6f5a4",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/AutoSim",
			eventType = 3,
			name = "E1N AutoSim forecast",
			uuid = "a81ca38b-e0b2-05e7-a445-86cf31f41736",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal s=data.e1nForecast\nif not s then self.used=true;return end\nlocal elapsed=TensorCore.API.TensorACR.getAutoSimTime()\nif type(elapsed)~=\"number\" or elapsed<=s.adds then self.used=true;return end\nif eventArgs.spellID==15930 then\n s.stasisSeen=true\n s.stasis=elapsed\n s.last=elapsed-5.188\n s.breath=elapsed+126.399\nelse\n s.breathSeen=true\n s.breath=elapsed\nend\ns.resume=s.breath+10.242\ns.publish(s.down,s.adds,s.last,s.stasis,s.breath,s.resume)\nself.used=true",
						conditions = 
						{
							
							{
								"2d9ca9b9-a243-4a99-89c2-d9d0c7a81088",
								true,
							},
							
							{
								"71d7dd64-69a6-4225-aa3e-dd80d8b59f22",
								true,
							},
							
							{
								"d21c13f9-81e7-4457-bd6c-df9d6d993a41",
								true,
							},
							
							{
								"5b16c36d-6810-8da6-9e08-c7eb8ad5eb13",
								true,
							},
						},
						name = "E1N AutoSim sync to Stasis and Eternal Breath",
						uuid = "d32ebaf0-87be-9b3c-bcf4-b2fe7ba3c662",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nlocal s=data.e1nForecast\nlocal e=eventArgs\nreturn s~=nil and ((e.entityContentID==8341 and e.spellID==15930 and not s.stasisSeen) or\n (e.entityContentID==8345 and e.spellID==15781 and not s.breathSeen))",
						name = "Resurrection and mechanic",
						uuid = "5b16c36d-6810-8da6-9e08-c7eb8ad5eb13",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[849]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "d21c13f9-81e7-4457-bd6c-df9d6d993a41",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "71d7dd64-69a6-4225-aa3e-dd80d8b59f22",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 849,
						name = "Map 849",
						uuid = "2d9ca9b9-a243-4a99-89c2-d9d0c7a81088",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/AutoSim",
			eventType = 2,
			name = "E1N AutoSim sync to Stasis and Eternal Breath",
			uuid = "b15d3f66-13fd-ac4e-8000-e4805a72e9d9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal s=data.e1nForecast\nif not s then self.used=true;return end\nlocal elapsed=TensorCore.API.TensorACR.getAutoSimTime()\nif type(elapsed)~=\"number\" or elapsed<=s.stasis then self.used=true;return end\ns.returnSeen=true\ns.publish(s.down,s.adds,s.last,s.stasis,math.min(s.breath,elapsed),elapsed)\nself.used=true",
						conditions = 
						{
							
							{
								"42d37ed5-c593-4e7c-94b1-199fb60c62d3",
								true,
							},
							
							{
								"cb4699b8-505a-4527-98da-3c763821a163",
								true,
							},
							
							{
								"fbff3adf-e228-474e-bede-1d65f637cec0",
								true,
							},
							
							{
								"e104835e-3659-b347-8557-039268de09d4",
								true,
							},
						},
						name = "E1N AutoSim sync to boss return",
						uuid = "a7dacd6d-f2fe-e84f-b9e4-63d18df5ee7c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nlocal s=data.e1nForecast\nreturn s~=nil and not s.returnSeen and s.stasisSeen and eventArgs.entityContentID==8345 and eventArgs.isTargetable",
						name = "Resurrection and mechanic",
						uuid = "e104835e-3659-b347-8557-039268de09d4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[849]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "fbff3adf-e228-474e-bede-1d65f637cec0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "cb4699b8-505a-4527-98da-3c763821a163",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 849,
						name = "Map 849",
						uuid = "42d37ed5-c593-4e7c-94b1-199fb60c62d3",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/AutoSim",
			eventType = 26,
			name = "E1N AutoSim sync to boss return",
			uuid = "5ae5850d-4f49-28ee-8b9f-22c9918a7c33",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Gate Resurrection",
			name = "Draws",
			uuid = "d9be3488-20fd-72fc-8a6d-32ce20694e49",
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
						actionLua = "local e=eventArgs\nlocal deadline=e.startTime+e.duration*1000\nlocal ms=math.floor(deadline-Now())\nif ms<=0 then self.used=true;return end\nlocal dx,dz=e.x-100,e.z-100\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance<12 then self.used=true;return end\nlocal x,z=e.x+5*dx/distance,e.z+5*dz/distance\n-- The safe spot must remain inside the square and behind the actual cast plane.\nif math.abs(x-100)>18.5 or math.abs(z-100)>18.5 or\n   ((x-e.x)*math.sin(e.heading)+(z-e.z)*math.cos(e.heading))>=-2 then\n self.used=true;return\nend\nlocal safe={x=x,y=.05,z=z}\nTensorCore.getStaticDrawer(0xB033FF33,2):addTimedCircle(ms,x,safe.y,z,1.2,0,false,true)\ndata.e1nPureLight={pos=safe,deadline=deadline}\nself.used=true",
						conditions = 
						{
							
							{
								"7a592f90-b3c3-4cbc-a7dd-f308422e83cb",
								true,
							},
							
							{
								"01fcd627-f760-412d-b61d-595461ea816a",
								true,
							},
							
							{
								"ea85c93e-e638-cfa4-8c7f-02d60c41092b",
								true,
							},
						},
						name = "E1N Pure Light safe spot",
						uuid = "88da02b0-0c67-6cf4-b186-144fa4d1ee1b",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nreturn eventArgs.aoeID==15779 and eventArgs.contentID==8345",
						name = "Resurrection and mechanic",
						uuid = "ea85c93e-e638-cfa4-8c7f-02d60c41092b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[849]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "01fcd627-f760-412d-b61d-595461ea816a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 849,
						name = "Map 849",
						uuid = "7a592f90-b3c3-4cbc-a7dd-f308422e83cb",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/Draws",
			eventType = 18,
			name = "E1N Pure Light safe spot",
			uuid = "0fcd31cc-b004-069f-94c3-5f1334bed900",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local draw=data.e1nPureLight\nlocal p=TensorCore.mGetPlayer()\nif not draw or not p or not p.alive then self.used=true;return end\nlocal pos=draw.pos\nlocal ms=math.min(400,math.floor(draw.deadline-Now()))\nlocal distance=TensorCore.getDistance2d(p.pos,pos)\nif ms<=0 or distance<=1.2 then\n if draw.arrow then Argus.deleteTimedShape(draw.arrow);draw.arrow=nil end\n if ms<=0 then data.e1nPureLight=nil end\nelse\n local drawer=TensorCore.getStaticDrawer(0xB033FF33,2)\n local heading=TensorCore.getHeadingToTarget(p.pos,pos)\n local length=math.max(.1,distance-.9)\n if not draw.arrow or not drawer:updateTimedArrow(draw.arrow,ms,p.pos.x,pos.y,p.pos.z,heading,length,.4,.8,1,0,false) then\n  draw.arrow=drawer:addTimedArrow(ms,p.pos.x,pos.y,p.pos.z,heading,length,.4,.8,1,0,false)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"257bd8a8-d32a-ae3e-b2b0-da30cdd8c7ac",
								true,
							},
						},
						name = "E1N Pure Light personal arrow",
						uuid = "a55f0ba5-e2ee-b245-9e57-929a15b91900",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nlocal draw=data.e1nPureLight\nreturn p.alive and draw~=nil and (draw.arrow~=nil or draw.deadline>Now())",
						dequeueIfLuaFalse = true,
						name = "Resurrection and mechanic",
						uuid = "257bd8a8-d32a-ae3e-b2b0-da30cdd8c7ac",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/Draws",
			name = "E1N Pure Light personal arrow",
			throttleTime = 100,
			uuid = "01c0fc0e-12a5-5a00-8c96-1c49c0ae08d8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true;return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal id=e.aoeID\nif id==15767 then\n drawer:addTimedDonut(ms,e.x,e.y,e.z,5,60,0)\nelseif id==15774 or id==17645 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif id==17643 then\n if e.targetAttach and e.targetAttach > 0 then\n  drawer:addTimedCircleOnEnt(ms,e.targetAttach,5,0,false,true)\n end\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"379cc88b-0bba-4cbb-9a76-d3f6c095b58a",
								true,
							},
							
							{
								"ed8f2e2e-1d1d-47e6-8c8c-dc4f15699583",
								true,
							},
							
							{
								"ccb66a22-5780-b1df-afcc-b4f858e5d938",
								true,
							},
						},
						name = "E1N Eden Prime hazard draws",
						uuid = "08f815c4-2039-8cb5-95b5-0ec535983ebb",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=849 then return false end\nlocal id=eventArgs.aoeID\nreturn id==15767 or id==15774 or id==15776 or id==17643 or id==17644 or id==17645",
						name = "Resurrection and mechanic",
						uuid = "ccb66a22-5780-b1df-afcc-b4f858e5d938",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[849]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "ed8f2e2e-1d1d-47e6-8c8c-dc4f15699583",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 849,
						name = "Map 849",
						uuid = "379cc88b-0bba-4cbb-9a76-d3f6c095b58a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Gate Resurrection/Draws",
			eventType = 18,
			name = "E1N Eden Prime hazard draws",
			uuid = "2a7b615a-815e-64cb-b4ee-0c725c50938f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "Eden's Verse Furor",
			uuid = "9a4faed4-7a32-97bf-b83b-7bd999337740",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse Furor",
			name = "AutoSim",
			uuid = "54a51421-edfc-2d0a-b627-63d4e344afa8",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return end\nif not data.e6nSetup then\n    local config=AnyoneCore and AnyoneCore.Settings\n    if config then\n        if config.DutyHelper then config.DutyHelper.enabled=false end\n        if config.PrepullHelper then config.PrepullHelper.enabled=false end\n    end\n    gStartCombat=false\n    data.e6nSetup=true\nend\nif not p.incombat and not data.e6nTargeted and not ActionList:IsCasting() then\n    local current=TensorCore.mGetTarget()\n    if current and current.alive and current.targetable and current.attackable then\n        data.e6nTargeted=true\n    else\n        for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=9287}) or {}) do\n            if boss.alive and boss.targetable and boss.attackable then\n                gStartCombat=false\n                TensorCore.timelineLogToFile(\"[E6N] Garuda target request=\"..boss.id)\n                Player:SetTarget(boss.id)\n                data.e6nTargeted=true\n                break\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"da57f5fc-4dab-4c12-a80b-e5cdc12be927",
								true,
							},
							
							{
								"19230771-60f0-ab23-a87e-24cf7bf905da",
								true,
							},
						},
						name = "[E6N] Initial target and helper setup",
						uuid = "afd89943-787d-7fe1-b5cd-01e76969507d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nreturn data.e6nSetup~=true or (not p.incombat and data.e6nTargeted~=true)",
						dequeueIfLuaFalse = true,
						name = "[E6N] Initial target and helper setup gate",
						uuid = "19230771-60f0-ab23-a87e-24cf7bf905da",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "da57f5fc-4dab-4c12-a80b-e5cdc12be927",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/AutoSim",
			name = "[E6N] Initial target and helper setup",
			throttleTime = 750,
			uuid = "efd6d015-2d68-3074-9248-4c26b1612fe5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal t=api.getAutoSimTime()\nif type(t)~=\"number\" or t<0 or t>20 then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(423)\napi.addAutoSimUncertainty(0,35)\nfor _,gap in ipairs({{111.515,115.015},{196.765,201.109},{251.266,272.516},{325.844,330.063}}) do\n    local start,finish=math.max(t,gap[1]),gap[2]\n    if finish>start then api.addAutoSimPhase(\"FullDowntime\",start,finish,1) end\nend\ndata.e6nForecast=true\nself.used=true",
						conditions = 
						{
							
							{
								"68f89440-9cf2-49e9-af77-f13a44412000",
								true,
							},
							
							{
								"85becdbf-76a4-0d84-8248-edf7991b1320",
								true,
							},
						},
						name = "[E6N] AutoSim forecast",
						uuid = "a80a8a97-8de3-1582-9b8d-382fcd15b823",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nif p.incombat~=true or data.e6nForecast==true then return false end\n-- a late join can never load this forecast\nlocal ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn not not (ok and type(t)==\"number\" and t>=0 and t<=20)",
						dequeueIfLuaFalse = true,
						name = "[E6N] AutoSim forecast gate",
						uuid = "85becdbf-76a4-0d84-8248-edf7991b1320",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "68f89440-9cf2-49e9-af77-f13a44412000",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/AutoSim",
			name = "[E6N] AutoSim forecast",
			throttleTime = 500,
			uuid = "3b47d98c-2513-c6d7-a129-dcd023fdabb6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse Furor",
			name = "Draws",
			uuid = "aa733b75-52df-cca1-96f1-544e1b1752c1",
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
						actionLua = "local e=eventArgs\nlocal remaining=math.floor(e.startTime+e.duration*1000-Now())\nif remaining<=0 then self.used=true;return end\nlocal id=e.aoeID\nlocal color=id==19417 and 0x8055FF55 or 0x803333FF\nlocal drawer=TensorCore.getStaticDrawer(color,2)\nif id==19438 then\n    data.e6nConflag={x=e.x,y=e.y,z=e.z,heading=e.heading,finish=e.startTime+e.duration*1000}\nelseif id==19413 then\n    drawer:addTimedCenteredRect(remaining,e.x,e.y,e.z,84,8,e.heading,0,false,true)\nelseif id==19436 then\n    drawer:addTimedRect(remaining,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif id==19417 or id==19437 then\n    if e.targetAttach and e.targetAttach>0 then\n        drawer:addTimedCircleOnEnt(remaining,e.targetAttach,4,0,false,true)\n    end\nelse\n    drawer:addTimedCircle(remaining,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d5d5a141-a435-40ca-8fba-44e5476106a5",
								true,
							},
							
							{
								"db45fff6-81d6-49b8-b518-d9b52099bc81",
								true,
							},
							
							{
								"19571965-14ae-bcf0-ba85-ecc688ed4515",
								true,
							},
						},
						name = "[E6N] Packet telegraphs and final-five Conflag Strike",
						uuid = "e8b38c0f-13b1-217a-849e-390738adf107",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nlocal id=eventArgs.aoeID\nreturn id==19413 or id==19417 or id==19418 or id==19419 or id==19420 or id==19424 or id==19426\n    or id==19430 or id==19436 or id==19437 or id==19438 or id==19440 or id==19442 or id==19444",
						name = "[E6N] Packet telegraphs and final-five Conflag Strike gate",
						uuid = "19571965-14ae-bcf0-ba85-ecc688ed4515",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "db45fff6-81d6-49b8-b518-d9b52099bc81",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "d5d5a141-a435-40ca-8fba-44e5476106a5",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Draws",
			eventType = 18,
			name = "[E6N] Packet telegraphs and final-five Conflag Strike",
			uuid = "b335b09d-1749-6cb2-8cc3-d32c6caa8bb7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal caster=TensorCore.mGetEntity(e.entityID)\nif not caster or not caster.pos then return end\nlocal ms=math.floor(e.channelTimeMax*1000)\nif ms<=0 then return end\nlocal pos=caster.pos\nlocal rotated=e.spellID==19423 or e.spellID==19428\nlocal first=pos.h+(rotated and math.pi/4 or -math.pi/4)\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\ndrawer:addTimedCone(ms,pos.x,pos.y,pos.z,40,math.pi/2,first,0,false,true)\ndrawer:addTimedCone(ms,pos.x,pos.y,pos.z,40,math.pi/2,first+math.pi,0,false,true)\nself.used=true",
						conditions = 
						{
							
							{
								"aef7302d-eb55-4714-b6a7-47693f8a42a3",
								true,
							},
							
							{
								"f1bab566-5640-4725-b14d-f495bcc3dc8c",
								true,
							},
							
							{
								"2251b245-0944-91b1-a3be-c8d52efa0df4",
								true,
							},
						},
						name = "[E6N] Ferostorm paired cones",
						uuid = "7218560c-8028-197c-b6b4-5d809235433e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nlocal id=eventArgs.spellID\nreturn id==19422 or id==19423 or id==19427 or id==19428",
						name = "[E6N] Ferostorm paired cones gate",
						uuid = "2251b245-0944-91b1-a3be-c8d52efa0df4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "f1bab566-5640-4725-b14d-f495bcc3dc8c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "aef7302d-eb55-4714-b6a7-47693f8a42a3",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Draws",
			eventType = 3,
			name = "[E6N] Ferostorm paired cones",
			uuid = "f0f9dd4b-48f2-9f6e-b9a8-23198a82a97f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local cast=data.e6nConflag\nif not cast then return end\nlocal remaining=cast.finish-Now()\nif remaining<=0 or remaining>5000 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\ndrawer:addCone(cast.x,cast.y,cast.z,40,math.rad(270),cast.heading,false)\nself.used=true",
						conditions = 
						{
							
							{
								"d85589f8-3c2b-0455-89a3-f91ff0b5cda7",
								true,
							},
							
							{
								"3090bc0a-7e45-486b-8dcf-bff5689346fc",
								true,
							},
						},
						name = "[E6N] Conflag Strike final-five draw",
						uuid = "5aaf661b-2520-09a5-9d33-d12eb733e38c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nlocal cast=data.e6nConflag\nif not cast or not p.incombat then return false end\nlocal remaining=cast.finish-Now()\nreturn remaining>0 and remaining<=5000",
						name = "[E6N] Conflag Strike final-five draw gate",
						uuid = "3090bc0a-7e45-486b-8dcf-bff5689346fc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "d85589f8-3c2b-0455-89a3-f91ff0b5cda7",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Draws",
			eventType = 12,
			name = "[E6N] Conflag Strike final-five draw",
			uuid = "46075197-7475-75cc-b75a-1676fc65123e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.e6nConflag=nil\nself.used=true",
						conditions = 
						{
							
							{
								"bda8ba87-1702-4547-a155-2dbcd2f33bb9",
								true,
							},
							
							{
								"0fa7db19-6bf2-41cc-8274-7ad014f9875f",
								true,
							},
							
							{
								"ad81796c-8ecf-5e11-9c47-3b27616064c1",
								true,
							},
						},
						name = "[E6N] Conflag Strike resolution cleanup",
						uuid = "358e788c-e9a4-3515-9e44-c5fce53e12d3",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nreturn eventArgs.spellID==19438 and data.e6nConflag~=nil",
						name = "[E6N] Conflag Strike resolution cleanup gate",
						uuid = "ad81796c-8ecf-5e11-9c47-3b27616064c1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "0fa7db19-6bf2-41cc-8274-7ad014f9875f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "bda8ba87-1702-4547-a155-2dbcd2f33bb9",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Draws",
			eventType = 2,
			name = "[E6N] Conflag Strike resolution cleanup",
			uuid = "b3b6d493-507b-d13d-a743-7d307f128011",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal remaining=math.floor(e.startTime+e.duration*1000-Now())\nif remaining<=0 then self.used=true;return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\nif e.aoeID==19432 then\n    -- Touchdown: 15 m radius is unverified (packet reports 40 as an area target)\n    drawer:addTimedCircle(remaining,e.x,e.y,e.z,15,0,false,true)\n    self.used=true\n    return\nend\ndrawer:addTimedRect(remaining,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n-- Nexus orbs are pulled 5 m toward the centre line, then explode about 3.1 s after the pull resolves.\nif data.e6nNexusStart~=e.startTime then\n    data.e6nNexusStart=e.startTime\n    local list=TensorCore.getEntityGroupList(\"ContentID\",{contentid=9290})\n    if list then\n        local alongX=math.abs(math.sin(e.heading))>0.5\n        for _,n in pairs(list) do\n            if n and n.pos then\n                local x,z=n.pos.x,n.pos.z\n                if alongX then\n                    local d=100-x\n                    x=x+((math.abs(d)<5) and d or (d>0 and 5 or -5))\n                else\n                    local d=100-z\n                    z=z+((math.abs(d)<5) and d or (d>0 and 5 or -5))\n                end\n                drawer:addTimedCircle(remaining+3100,x,n.pos.y,z,8,0,false,true)\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"55af0159-5993-42ce-9ee9-1e0b950f0c32",
								true,
							},
							
							{
								"734aff58-9e97-4465-b7a7-af0267a3e8b6",
								true,
							},
							
							{
								"53991be3-f013-0690-816c-16692f0c3179",
								true,
							},
						},
						name = "[E6N] Pull, Nexus Explosion and Touchdown",
						uuid = "75380eb8-de54-4fbb-b1ea-0d604a03cda8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nlocal id=eventArgs.aoeID\nreturn id==20025 or id==19432",
						name = "[E6N] Pull, Nexus Explosion and Touchdown gate",
						uuid = "53991be3-f013-0690-816c-16692f0c3179",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "734aff58-9e97-4465-b7a7-af0267a3e8b6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "55af0159-5993-42ce-9ee9-1e0b950f0c32",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Draws",
			eventType = 18,
			name = "[E6N] Pull, Nexus Explosion and Touchdown",
			uuid = "0ca1402c-487d-d661-9f1b-4e9f31337a8b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal ifrit=TensorCore.mGetEntity(e.entityID)\nif not ifrit or not ifrit.pos then return end\nlocal ms=math.floor(e.channelTimeMax*1000)+1500\nlocal list=TensorCore.getEntityGroupList(\"ContentID\",{contentid=9291})\nif not list then return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\nlocal best,bd\nfor _,o in pairs(list) do\n    if o and o.pos then\n        local d=(o.pos.x-ifrit.pos.x)^2+(o.pos.z-ifrit.pos.z)^2\n        if not bd or d<bd then bd=d;best=o end\n    end\nend\nfor _,o in pairs(list) do\n    if o and o.pos then\n        if o==best then\n            -- nearest orb is kicked to the arena centre\n            drawer:addTimedCircle(ms,100,o.pos.y,100,10,0,false,true)\n        else\n            drawer:addTimedCircle(ms,o.pos.x,o.pos.y,o.pos.z,10,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c12a7ffc-ac4a-4596-89a1-83278d26e78e",
								true,
							},
							
							{
								"50ef55e8-bae2-4930-a536-bf6fb91b1a98",
								true,
							},
							
							{
								"876e647a-9a95-1afb-b69f-55a25ce96df5",
								true,
							},
						},
						name = "[E6N] Hot Foot orb prediction",
						uuid = "2945226e-0574-81d5-94a8-385a509d005d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nreturn eventArgs.spellID==19439",
						name = "[E6N] Hot Foot orb prediction gate",
						uuid = "876e647a-9a95-1afb-b69f-55a25ce96df5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "50ef55e8-bae2-4930-a536-bf6fb91b1a98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "c12a7ffc-ac4a-4596-89a1-83278d26e78e",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Draws",
			eventType = 3,
			name = "[E6N] Hot Foot orb prediction",
			uuid = "9c9708f3-aa87-aff7-acb1-901f5af7e739",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse Furor",
			name = "Mitigations",
			uuid = "6cb2f740-baaa-ea69-9ab3-e19bcceab509",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"9d3f1e57-d1fd-4b6d-ad50-6430e407d8ca",
								true,
							},
							
							{
								"40090558-258e-4c34-bffa-4cca3c0be85a",
								true,
							},
							
							{
								"dacb9476-4dbb-2f10-8563-f531c5846f89",
								true,
							},
						},
						gVar = "ACR_TensorWeeb4_Hotbar_ArmsLength",
						name = "[E6N] Downburst Arm’s Length",
						uuid = "cda86a69-0f97-90e4-ab92-662e0fed3bce",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nreturn eventArgs.spellID==19488 and (eventArgs.entityContentID==9287 or eventArgs.entityContentID==9289)",
						name = "[E6N] Downburst Arm’s Length gate",
						uuid = "dacb9476-4dbb-2f10-8563-f531c5846f89",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "40090558-258e-4c34-bffa-4cca3c0be85a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "9d3f1e57-d1fd-4b6d-ad50-6430e407d8ca",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Mitigations",
			eventType = 3,
			name = "[E6N] Downburst Arm’s Length",
			throttleTime = 10000,
			uuid = "56008aef-b045-8da4-9c0b-8003497ce13c",
			version = 2,
		},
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
								"4f543def-31e6-45cd-996d-c7cd7d2b9385",
								true,
							},
							
							{
								"f874fa49-3c16-4532-8fe4-dfb8987b3875",
								true,
							},
							
							{
								"bdf89132-6048-fd81-8b81-d1c5f98b6650",
								true,
							},
							
							{
								"c00bc511-1f82-c8e5-b9f6-9e299a5ed42c",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "85410844-ffd7-d023-9893-7ab9427b7e9f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=903 then return false end\nreturn eventArgs.spellID==19488 and (eventArgs.entityContentID==9287 or eventArgs.entityContentID==9289)",
						name = "[E6N] Downburst Arm’s Length gate",
						uuid = "bdf89132-6048-fd81-8b81-d1c5f98b6650",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and (TensorCore.isCaster(p) or TensorCore.isHealer(p)))",
						dequeueIfLuaFalse = true,
						name = "Caster or healer",
						uuid = "c00bc511-1f82-c8e5-b9f6-9e299a5ed42c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal maps={[903]=true}\nreturn not not (p and maps[p.localmapid])",
						dequeueIfLuaFalse = true,
						name = "Duty map",
						uuid = "f874fa49-3c16-4532-8fe4-dfb8987b3875",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 903,
						name = "Map 903",
						uuid = "4f543def-31e6-45cd-996d-c7cd7d2b9385",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse Furor/Mitigations",
			eventType = 3,
			name = "[E6N] Downburst Surecast",
			throttleTime = 10000,
			uuid = "0bf2f58b-dd93-f3f8-a67c-6a190ee698ca",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "Eden's Verse: Iconoclasm",
			uuid = "c42aba85-9098-02b9-b114-03fa5472fb00",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm",
			name = "Draws",
			uuid = "7e5a1c20-e7a0-4d2b-9c11-3f04e7d1a901",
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
						actionLua = "-- Records the AoEs the safe-area draw uses.\n-- Bird cloud lanes (Light's/Dark's Course): 10y wide rects from the cloud, 50y long (25y when it ends in the centre portal).\n-- Each lane remembers its colour, so the draw can keep the lane your aspect needs.\n-- Portal exits: the side rows the clouds come back out on. An exit has the SAME colour as the lane that went in\n-- (light 19518 -> light exits 19520, dark 19521 -> dark exits 19523), so it swaps your aspect like that lane.\n-- Stygian Sword (the ground circle) is left to Moogle's normal draw, not the subtractive one.\nlocal a = eventArgs\nif not (a.contentID == 9299 and (a.aoeWidth or 0) > 0) then self.used = true return end\nlocal p = TensorCore.mGetPlayer()\nlocal now = Now()\ndata.e7nHz = data.e7nHz or {}\nlocal list = data.e7nHz\nfor i = #list, 1, -1 do\n    if list[i].t < now then table.remove(list, i) end\nend\nlocal function add(hz, dur)\n    hz.s = now + dur * 1000\n    hz.t = hz.s + 300\n    list[#list + 1] = hz\nend\nlocal id = a.aoeID\nlocal dark = id == 19517 or id == 19521 or id == 19491\nadd({ rect = true, dark = dark, x = a.x, z = a.z, h = a.heading or 0, L = a.aoeLength or 50, W = a.aoeWidth }, a.duration or 6.7)\nlocal st = data.e7nPortal\nif st and p then\n    local west = st.fx[6] or st.fx[7]\n    local east = st.fx[8] or st.fx[9]\n    if west or east then\n        local wx, wh = 75, 1.5708\n        if east then wx, wh = 125, -1.5708 end\n        local night = TensorCore.hasBuff(p, 2238) or TensorCore.hasBuff(p, 2239)\n        local lx = math.floor(a.x + 0.5)\n        local rows, delay\n        if st.fx[13] and id == 20067 then\n            -- Centre portals (Words of Motion): lane 95 comes out first, lane 105 second\n            if west then rows = { lx == 95 and 115 or 105 } else rows = { lx == 95 and 105 or 115 } end\n            delay = 13\n        elseif st.fx[11] and (id == 19518 or id == 19521) then\n            -- South portals: the lanes that enter the portal are 19518 (light) and, in Words of Night, also 19521 (dark).\n            -- Rows 115+95 when it is the inner lane nearer the exit side (105 for east, 95 for west), else rows 105+85.\n            -- Matches every south-portal round in your logs (Motion and Night, both colours).\n            local near = (east and lx == 105) or (west and lx == 95)\n            rows = near and { 115, 95 } or { 105, 85 }\n            delay = night and 10.1 or 13\n        end\n        if rows then\n            for _, z in ipairs(rows) do\n                add({ rect = true, exit = true, dark = dark, x = wx, z = z, h = wh, L = 50, W = 10 }, delay)\n            end\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"c378d158-9d99-d2d5-9ff7-161add7d7f54",
								true,
							},
						},
						name = "Record lanes and portal exits",
						uuid = "c2b9b787-0bc9-5045-940d-399d90c4a671",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "c378d158-9d99-d2d5-9ff7-161add7d7f54",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm/Draws",
			eventType = 18,
			execute = "-- Eden's Verse: Iconoclasm (map 904). Records the AoEs the safe-area draw uses.\n-- Bird cloud lanes (Light's/Dark's Course): 10y wide rects from the cloud, 50y long (25y when it ends in the centre portal).\n-- Each lane remembers its colour, so the draw can keep the lane your aspect needs.\n-- Stygian Sword: 6y circle at its target spot.\n-- Portal exits: the side rows the clouds come back out on. They count as light (they swap your aspect like a light hit).\nlocal a = eventArgs\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 904 then return end\nlocal now = Now()\ndata.e7nHz = data.e7nHz or {}\nlocal list = data.e7nHz\nfor i = #list, 1, -1 do\n    if list[i].t < now then table.remove(list, i) end\nend\nlocal function add(hz, dur)\n    hz.s = now + dur * 1000\n    hz.t = hz.s + 300\n    list[#list + 1] = hz\nend\nif a.contentID == 9299 and (a.aoeWidth or 0) > 0 then\n    local id = a.aoeID\n    local dark = id == 19517 or id == 19521 or id == 19491\n    add({ rect = true, dark = dark, x = a.x, z = a.z, h = a.heading or 0, L = a.aoeLength or 50, W = a.aoeWidth }, a.duration or 6.7)\n    local st = data.e7nPortal\n    if st then\n        local west = st.fx[6] or st.fx[7]\n        local east = st.fx[8] or st.fx[9]\n        if west or east then\n            local wx, wh = 75, 1.5708\n            if east then wx, wh = 125, -1.5708 end\n            local night = TensorCore.hasBuff(p, 2238) or TensorCore.hasBuff(p, 2239)\n            local lx = math.floor(a.x + 0.5)\n            local rows, delay\n            if st.fx[13] and id == 20067 then\n                -- Centre portals (Words of Motion): lane 95 comes out first, lane 105 second\n                if west then rows = { lx == 95 and 115 or 105 } else rows = { lx == 95 and 105 or 115 } end\n                delay = 13\n            elseif st.fx[11] and id == 19518 and not night then\n                -- South portals in Words of Motion, two waves: both lanes of a wave come out together\n                st.waves = st.waves + 1\n                local first = st.waves == 1\n                if east then rows = first and { 115, 95 } or { 105, 85 }\n                else rows = first and { 105, 85 } or { 115, 95 } end\n                delay = 13\n            elseif st.fx[11] and id == 19518 and night then\n                -- South portals in Words of Night: rows 115+95 when the light portal lane (this one) is\n                -- the inner lane nearer the exit side (105 for east, 95 for west), else rows 105+85.\n                local near = (east and lx == 105) or (west and lx == 95)\n                rows = near and { 115, 95 } or { 105, 85 }\n                delay = 10.1\n            end\n            if rows then\n                for _, z in ipairs(rows) do\n                    add({ rect = true, exit = true, x = wx, z = z, h = wh, L = 50, W = 10 }, delay)\n                end\n            end\n        end\n    end\n    self.used = true\nelseif a.aoeID == 19541 then\n    add({ x = a.x, z = a.z, r = a.aoeLength or 6 }, a.duration or 3.7)\n    self.used = true\nend\n",
			name = "Record AoEs",
			uuid = "f2900363-a863-e531-9399-2ab0fc36ab77",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Green = where to stand.\n-- No aspect: the 40x40 arena minus the NEXT wave of cloud lanes / portal exits.\n--   Only the next wave, because all waves together can cover the whole arena (e.g. the first portal set).\n-- With Astral Effect (2238) you must be hit by dark, with Umbral Effect (2239) by light:\n-- then green is only the next lane (or portal exit) of your colour to go off, minus everything else.\n-- With ArgusDraws+ enabled this is a subtractive green area (subtractive draws only work there).\n-- Without it, the same green area is built from full 10x10 tiles instead.\nlocal list = data.e7nHz\nif not list or #list == 0 then self.used = true return end\nlocal now = Now()\nlocal any = false\nfor i = 1, #list do\n    if list[i].t >= now then any = true break end\nend\nif not any then data.e7nHz = nil self.used = true return end\nlocal p = TensorCore.mGetPlayer()\nif not p then self.used = true return end\nlocal need\nif TensorCore.hasBuff(p, 2238) then need = \"dark\" elseif TensorCore.hasBuff(p, 2239) then need = \"light\" end\n-- first = the next lanes of your colour still to go off (the aspect swaps after each hit)\n-- nextS = the next wave of any lanes still to go off\nlocal first, nextS\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.rect and hz.s >= now - 150 then\n        if not nextS or hz.s < nextS then nextS = hz.s end\n        if need and (hz.dark and \"dark\" or \"light\") == need and (not first or hz.s < first) then first = hz.s end\n    end\nend\n-- Sort into green (safe) and blocked (mask) shapes.\nlocal safeL, maskL = {}, {}\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.t >= now then\n        if not hz.rect then\n            maskL[#maskL + 1] = hz\n        elseif first and (hz.dark and \"dark\" or \"light\") == need then\n            if math.abs(hz.s - first) < 500 then safeL[#safeL + 1] = hz end\n        elseif first or (nextS and math.abs(hz.s - nextS) < 500) or hz.s < now then\n            maskL[#maskL + 1] = hz\n        end\n    end\nend\nlocal y = p.pos.y\nlocal ADP = rawget(_G, \"ArgusDrawsPlus\")\nif ADP ~= nil and ADP.getEnabled() == true then\n    -- Lanes hit about 1.2y past their drawn edge (your hitbox), so the subtractive green stays P yalms back from them.\n    local P = 1.5\n    local ch = Argus2.getNextUnusedChannel(true)\n    if ch == 1 then ch = Argus2.getNextUnusedChannel(true) end\n    if not ch or ch <= 1 then self.used = true return end\n    local f = Argus2.RenderFlags\n    local bF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUSION_BASE\n    local mF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUDE\n    local safe = TensorCore.getStaticDrawer(0x5000FF00, 1, ch, bF)\n    local mask = TensorCore.getStaticDrawer(0xFFFFFFFF, 0, ch, mF)\n    if not first then\n        safe:addRect(100, y, 80, 40, 40, 0, false, bF)\n    end\n    for _, hz in ipairs(safeL) do safe:addRect(hz.x, y, hz.z, hz.L, hz.W - 2 * P, hz.h, false, bF) end\n    for _, hz in ipairs(maskL) do\n        if hz.rect then\n            mask:addRect(hz.x, y, hz.z, hz.L, hz.W + 2 * P, hz.h, false, mF)\n        else\n            mask:addCircle(hz.x, y, hz.z, hz.r + P, false, mF)\n        end\n    end\n    self.used = true\n    return\nend\n-- No ArgusDraws+ (no subtractive draws): build the same green area out of full 10x10 tiles.\n-- Every lane and portal exit sits on the arena's 10y grid, so a tile is green when no blocked\n-- lane touches it (and, with an aspect, when it lies inside the lane of your colour going off next).\n-- Lanes still hit about 1.2y past a tile's edge, so keep off the edge next to a lane.\nlocal function inside(hz, px, pz)\n    if not hz.rect then\n        local dx, dz = px - hz.x, pz - hz.z\n        return dx * dx + dz * dz <= hz.r * hz.r\n    end\n    local sh, chh = math.sin(hz.h), math.cos(hz.h)\n    local dx, dz = px - hz.x, pz - hz.z\n    local along = dx * sh + dz * chh\n    local across = dx * chh - dz * sh\n    return along >= 0 and along <= hz.L and math.abs(across) <= hz.W / 2\nend\nlocal dr = TensorCore.getStaticDrawer(0x5000FF00, 0)\nfor c = 80, 110, 10 do\n    for r = 80, 110, 10 do\n        local ok = true\n        if first then\n            ok = false\n            for _, hz in ipairs(safeL) do\n                if inside(hz, c + 5, r + 5) then ok = true break end\n            end\n        end\n        if ok then\n            for sx = c + 1, c + 9, 2 do\n                for sz = r + 1, r + 9, 2 do\n                    for _, hz in ipairs(maskL) do\n                        if inside(hz, sx, sz) then ok = false break end\n                    end\n                    if not ok then break end\n                end\n                if not ok then break end\n            end\n        end\n        if ok then dr:addRect(c + 5, y, r, 10, 10, 0, false) end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"72397ae6-9d38-bfc9-87be-14a7ef724c24",
								true,
							},
						},
						name = "Draw the safe area",
						uuid = "eb7150a4-444a-8152-88e3-6ac0c9b67af8",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "72397ae6-9d38-bfc9-87be-14a7ef724c24",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm/Draws",
			eventType = 13,
			execute = "-- Green = where to stand.\n-- No aspect: the 40x40 arena minus the NEXT wave of cloud lanes / portal exits (and Stygian Sword).\n--   Only the next wave, because all waves together can cover the whole arena (e.g. the first portal set).\n-- With Astral Effect (2238) you must be hit by dark, with Umbral Effect (2239) by light:\n-- then green is only the next lane of your colour to go off, minus the other colour and Stygian Sword.\nlocal list = data.e7nHz\nif not list or #list == 0 then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 904 then data.e7nHz = nil return end\nlocal now = Now()\nlocal any = false\nfor i = 1, #list do\n    if list[i].t >= now then any = true break end\nend\nif not any then data.e7nHz = nil return end\nlocal need\nif TensorCore.hasBuff(p, 2238) then need = \"dark\" elseif TensorCore.hasBuff(p, 2239) then need = \"light\" end\n-- first = the next lanes of your colour still to go off (the aspect swaps after each hit)\n-- nextS = the next wave of any lanes still to go off\nlocal first, nextS\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.rect and hz.s >= now - 150 then\n        if not nextS or hz.s < nextS then nextS = hz.s end\n        if need and (hz.dark and \"dark\" or \"light\") == need and (not first or hz.s < first) then first = hz.s end\n    end\nend\nlocal ch = Argus2.getNextUnusedChannel(true)\nif ch == 1 then ch = Argus2.getNextUnusedChannel(true) end\nif not ch or ch <= 1 then return end\nlocal f = Argus2.RenderFlags\nlocal bF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUSION_BASE\nlocal mF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUDE\nlocal safe = TensorCore.getStaticDrawer(0x5000FF00, 1, ch, bF)\nlocal mask = TensorCore.getStaticDrawer(0xFFFFFFFF, 0, ch, mF)\nlocal y = p.pos.y\nif not first then\n    safe:addRect(100, y, 80, 40, 40, 0, false, bF)\nend\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.t >= now then\n        if not hz.rect then\n            mask:addCircle(hz.x, y, hz.z, hz.r, false, mF)\n        elseif first and (hz.dark and \"dark\" or \"light\") == need then\n            if math.abs(hz.s - first) < 500 then\n                safe:addRect(hz.x, y, hz.z, hz.L, hz.W, hz.h, false, bF)\n            end\n        elseif first or (nextS and math.abs(hz.s - nextS) < 500) or hz.s < now then\n            mask:addRect(hz.x, y, hz.z, hz.L, hz.W, hz.h, false, mF)\n        end\n    end\nend\n",
			name = "Safe area",
			uuid = "1bd40033-9fc4-177c-8a80-bca98a1396b7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Betwixt Worlds portals, from map effects (read from your logs):\n-- 13 = centre portals (lanes 95/105), 11 = portals at the south end of the lanes,\n-- 6/7 = west side exits, 8/9 = east side exits. a2 = 1 when they appear, 4 when they go.\nlocal a = eventArgs\nlocal i = a.a1\nif i == 6 or i == 7 or i == 8 or i == 9 or i == 11 or i == 13 then\n    if a.a2 == 1 then\n        local now = Now()\n        local st = data.e7nPortal\n        if not st or now - st.t > 3000 then\n            st = { t = now, fx = {}, waves = 0 }\n            data.e7nPortal = st\n        end\n        st.fx[i] = true\n    elseif a.a2 == 4 then\n        data.e7nPortal = nil\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"7e924085-8bfd-0381-8999-72c28b103369",
								true,
							},
							
							{
								"ae2d48f7-54c0-2ac4-8402-f6e30caea55c",
								true,
							},
							
							{
								"435273cb-535f-da91-af44-b3ca5f6313f9",
								true,
							},
						},
						name = "Remember which portals lit up",
						uuid = "3e9006f7-350e-701b-8b38-cdc2e2cb11b8",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "7e924085-8bfd-0381-8999-72c28b103369",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventIntValue = 6,
						name = "Map effect index >= 6",
						uuid = "ae2d48f7-54c0-2ac4-8402-f6e30caea55c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 2,
						eventIntValue = 13,
						name = "Map effect index <= 13",
						uuid = "435273cb-535f-da91-af44-b3ca5f6313f9",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm/Draws",
			eventType = 14,
			execute = "-- Betwixt Worlds portals, from map effects (read from your logs):\n-- 13 = centre portals (lanes 95/105), 11 = portals at the south end of the lanes,\n-- 6/7 = west side exits, 8/9 = east side exits. a2 = 1 when they appear, 4 when they go.\nlocal a = eventArgs\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 904 then return end\nlocal i = a.a1\nif i ~= 6 and i ~= 7 and i ~= 8 and i ~= 9 and i ~= 11 and i ~= 13 then return end\nlocal now = Now()\nif a.a2 == 1 then\n    local st = data.e7nPortal\n    if not st or now - st.t > 3000 then\n        st = { t = now, fx = {}, waves = 0 }\n        data.e7nPortal = st\n    end\n    st.fx[i] = true\nelseif a.a2 == 4 then\n    data.e7nPortal = nil\nend\nself.used = true\n",
			name = "Track portals",
			uuid = "28378fdd-b433-b46b-b77c-45632a289106",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Silver Sledge (19540, 4.7s) and Silver Shot (20093, 7.7s): 6y circle on the targeted tank.\n-- Size and timing come from the game's own AoE data (aoeLength = radius).\nlocal a = eventArgs\nif (a.aoeID == 19540 or a.aoeID == 20093) and a.targetAttach and a.targetAttach > 0 then\n    local d = TensorCore.getStaticDrawer(0x400000FF, 2)\n    d:addTimedCircleOnEnt((a.duration or 4.7) * 1000, a.targetAttach, a.aoeLength or 6)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"9bb92ef0-7d73-b6dd-af9e-e0441635fc58",
								true,
							},
						},
						name = "Draw Silver Sledge / Silver Shot",
						uuid = "63d7932c-567f-2dd2-9640-ef02e536f1fa",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "9bb92ef0-7d73-b6dd-af9e-e0441635fc58",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm/Draws",
			eventType = 18,
			name = "Tankbuster circles",
			uuid = "985b9171-e29e-b9e4-8f82-27faa1fdd4fc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Unshadowed Stake: the boss tethers a tank (tether 37), then Stygian Stake (19507) hits\n-- a 6y-wide line from the boss through that tank about 5.2s later.\n-- The line follows the tank while it moves (length kept, heading updated).\nlocal a = eventArgs\nif a.newTargetID and a.newTargetID > 0 then\n    local d = TensorCore.getStaticDrawer(0x400000FF, 2)\n    d:addTimedRectOnEnt(5200, a.sourceEntityID, 100, 6, a.newTargetID, 0, true)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"eb300588-c138-81f4-bd31-65051aaec1de",
								true,
							},
							
							{
								"92c8758f-eefd-3764-8c06-493802eccadb",
								true,
							},
						},
						name = "Draw the line to the tethered tank",
						uuid = "ede80e43-2236-6c96-b5e8-11f39749d0d3",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "eb300588-c138-81f4-bd31-65051aaec1de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						eventArgType = 5,
						eventIntValue = 37,
						name = "Tankbuster tether (37)",
						uuid = "92c8758f-eefd-3764-8c06-493802eccadb",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm/Draws",
			eventType = 15,
			name = "Stygian Stake line",
			uuid = "d8cdf251-1c70-5c63-9f5f-1486de03a39b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Hides Moogle's own draws of the Iconoclasm cloud lanes while you are in map 904.\n-- Skipped while ArgusDraws+ is enabled.\n-- Each entry is tagged source = \"Iconoclasm\" so leaving only removes what this added.\nlocal ADP = rawget(_G, \"ArgusDrawsPlus\")\nif ADP ~= nil and ADP.getEnabled() == true then\n    self.used = true\n    return\nend\nlocal M = rawget(_G, \"MoogleTelegraphs\")\nif type(M) == \"table\" and type(M.Settings) == \"table\" then\n    local bl = M.Settings.aoeIDUserBlacklist\n    if type(bl) ~= \"table\" then\n        bl = {}\n        M.Settings.aoeIDUserBlacklist = bl\n    end\n    local ids = {\n        [19516] = \"Light's Course\", [20067] = \"Light's Course (to portal)\", [19518] = \"Light's Course (into portal)\",\n        [19490] = \"Light's Course fast\", [19517] = \"Dark's Course\", [19521] = \"Dark's Course (into portal)\",\n        [19491] = \"Dark's Course fast\",\n    }\n    for id, label in pairs(ids) do\n        if bl[id] == nil then\n            bl[id] = { label = label .. \" (Iconoclasm)\", source = \"Iconoclasm\" }\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"8c706cc1-7dcf-8aef-b30b-968a9318af76",
								true,
							},
						},
						name = "Blacklist the lanes in Moogle",
						uuid = "7d4c8b5f-2d8e-ae6f-bd63-b1aa6820176f",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Leaving map 904: remove only the entries tagged source = \"Iconoclasm\".\nlocal M = rawget(_G, \"MoogleTelegraphs\")\nif type(M) == \"table\" and type(M.Settings) == \"table\" then\n    local bl = M.Settings.aoeIDUserBlacklist\n    if type(bl) == \"table\" then\n        for _, id in ipairs({ 19516, 20067, 19518, 19490, 19517, 19521, 19491 }) do\n            local e = bl[id]\n            if type(e) == \"table\" and e.source == \"Iconoclasm\" then bl[id] = nil end\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"cf5a220c-05ea-77b6-9efa-03150d41b27b",
								true,
							},
						},
						name = "Give the lanes back to Moogle",
						uuid = "3c2285f4-0d97-e4be-b527-ed70c69d5450",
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
						comparator = 3,
						eventArgType = 2,
						eventIntValue = 904,
						name = "Entering Iconoclasm",
						uuid = "8c706cc1-7dcf-8aef-b30b-968a9318af76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						eventIntValue = 904,
						name = "Leaving Iconoclasm",
						uuid = "cf5a220c-05ea-77b6-9efa-03150d41b27b",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Iconoclasm",
			eventType = 11,
			name = "Moogle blacklist",
			uuid = "9b67966e-5ae9-207e-9241-12bb98547383",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "Eden's Verse: Refulgence",
			uuid = "095e0cc3-54bc-2924-bfe7-66525a48f9a8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse: Refulgence",
			name = "Shiva",
			uuid = "9b8b3b05-3087-0afb-9b28-92edc63183f3",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva",
			name = "Draws",
			uuid = "200e5204-ab9c-e13c-a592-7de163f3c204",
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
						actionLua = "local e = eventArgs\n-- cone angles in degrees; the AoE event heading is already the cone direction (Driving Frost points behind Shiva)\nlocal cones = {[19932]=90, [19931]=270, [19966]=270}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if cones[e.aoeID] then\n        drawer:addTimedCone(ms, e.x, e.y, e.z, e.aoeLength, math.rad(cones[e.aoeID]), e.heading, 0, false, true)\n    elseif e.aoeID == 19939 then\n        drawer:addTimedDonut(ms, e.x, e.y, e.z, 4, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"530dc290-9355-47cb-a4d6-98606c3d1a0a",
								true,
							},
							
							{
								"3d97e404-b26a-e4e2-829c-ce51dc81a684",
								true,
							},
						},
						name = "E8N hazard draws",
						uuid = "784518a3-826b-dd04-997c-8c59bb0d9edc",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nlocal id = eventArgs.aoeID\nreturn not not (p and p.localmapid == 905 and (id == 19977 or id == 19978 or id == 19938 or id == 19939 or id == 19932 or id == 19931 or id == 19966))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "3d97e404-b26a-e4e2-829c-ce51dc81a684",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "530dc290-9355-47cb-a4d6-98606c3d1a0a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/Draws",
			eventType = 18,
			name = "E8N hazard draws",
			uuid = "790de76b-5d88-d9c0-862c-88e9a8aa27ba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.e8nGaze={id=eventArgs.entityID,at=Now()+5050}\nself.used=true",
						conditions = 
						{
							
							{
								"b952cf25-321a-4cf2-9540-1771ad9859ad",
								true,
							},
							
							{
								"3cb99cf2-d2b6-da21-9348-68ac28bb1c7e",
								true,
							},
						},
						name = "track gaze",
						uuid = "64f1a9b5-1d98-bbd7-b696-bc42ba94142e",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 905 and eventArgs.entityContentID == 9353 and eventArgs.markerID == 214",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "3cb99cf2-d2b6-da21-9348-68ac28bb1c7e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "b952cf25-321a-4cf2-9540-1771ad9859ad",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/Draws",
			eventType = 4,
			name = "E8N capture Shining Armor gaze marker",
			uuid = "12c120c7-c96e-d5e6-8df7-f63a3b79e09b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local api=TensorCore.API.TensorACR\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nlocal g=data.e8nGaze\nlocal heading\nif g and p and p.alive and p.localmapid==905 then\n if now>g.at+400 then\n  data.e8nGaze=nil\n elseif now>=g.at-3500 then\n  local e=TensorCore.mGetEntity(g.id)\n  if e and e.pos then\n   local toward=TensorCore.getHeadingToTarget(p.pos,e.pos)\n   heading=math.atan2(-math.sin(toward),-math.cos(toward))\n  end\n end\nelse\n data.e8nGaze=nil\nend\nif heading then\n api.setLockFaceHeading(heading)\n if not data.e8nLocked then\n  api.setHardLockFace(true)\n  api.toggleLockFace(true)\n  data.e8nLocked=true\n end\nelseif data.e8nLocked then\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n data.e8nLocked=false\nend\nself.used=true",
						conditions = 
						{
							
							{
								"28e3866a-ff9a-bf6d-939f-2884c6628d8d",
								true,
							},
						},
						name = "Lock Face away from Shiva",
						uuid = "e9dca0be-bde0-0729-a11d-b4ae54eef214",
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
						conditionLua = "return data~=nil and (data.e8nGaze~=nil or data.e8nLocked==true)",
						dequeueIfLuaFalse = true,
						name = "Gaze tracked or lock held",
						uuid = "28e3866a-ff9a-bf6d-939f-2884c6628d8d",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/Draws",
			name = "E8N face away from Shining Armor gaze",
			throttleTime = 50,
			uuid = "1b61196d-7dbf-c454-94b9-bda98988e826",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x803333FF,2)\n    if e.aoeID==19948 then\n        -- centre meteor, radius 15 (BossMod)\n        drawer:addTimedCircle(ms,100,e.y,100,15,0,false,true)\n    else\n        -- eight outer meteors, radius 12 at 16 yalms from the arena centre (BossMod)\n        for k=0,7 do\n            local a=math.rad(k*45)\n            drawer:addTimedCircle(ms,100+16*math.sin(a),e.y,100+16*math.cos(a),12,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d43c6826-153d-ee4e-847e-e4019422b505",
								true,
							},
							
							{
								"4e57ae00-f95b-4911-a975-368db7f03d92",
								true,
							},
						},
						name = "Draw Holy meteors",
						uuid = "c6a1c8a1-5a2a-29af-85ca-c26846df5dfd",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 905 and (eventArgs.aoeID == 19948 or eventArgs.aoeID == 19949)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "d43c6826-153d-ee4e-847e-e4019422b505",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 19948 or eventArgs.aoeID == 19949",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "4e57ae00-f95b-4911-a975-368db7f03d92",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/Draws",
			eventType = 18,
			name = "E8N Holy meteor draws",
			uuid = "955b5c9a-8105-8436-8d3f-27c82d00cfe1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva",
			name = "AutoSim",
			uuid = "fd6dc84d-d828-7a94-9f59-acfad73f29a2",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings and settings.DutyHelper then settings.DutyHelper.enabled = false end\nif settings and settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nself.used = true",
						conditions = 
						{
							
							{
								"6b9436a0-92b5-4233-9b64-ba121c8bb73e",
								true,
							},
							
							{
								"ebce017b-c14d-45f0-b782-432f397b546e",
								true,
							},
							
							{
								"7303327d-9ea4-4350-96af-a3d489918a51",
								true,
							},
						},
						name = "E8N disable Duty and Prepull Helper",
						uuid = "f509d93d-b418-1f5d-8a9d-943b9ff76c95",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 905 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "7303327d-9ea4-4350-96af-a3d489918a51",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ebce017b-c14d-45f0-b782-432f397b546e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "6b9436a0-92b5-4233-9b64-ba121c8bb73e",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			eventType = 11,
			name = "E8N disable Duty and Prepull Helper",
			timeout = 30,
			uuid = "1822dca3-aa32-723a-8549-94c742f0d9e0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 905 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"905_9353\"] or {}\nstates[\"905_9353\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Shiva\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=9353}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"fa144dc5-1301-4420-a31a-9092583b01c7",
								true,
							},
							
							{
								"7aea50e7-1c5f-e90f-8275-a9109f70c98e",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "d8125c05-11a5-ada2-8f71-8bc088fc1170",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 905 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"905_9353\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "7aea50e7-1c5f-e90f-8275-a9109f70c98e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "fa144dc5-1301-4420-a31a-9092583b01c7",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			name = "E8N select boss at encounter start",
			throttleTime = 500,
			uuid = "ae6f047f-c797-4b57-b5e2-e0a285804339",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    -- three clears: Shiva untargetable 182.2 to 288.1 (adds phase), cutscene about 359-366 to +72.5 s, kill 452-459 s\n    api.setAutoSimKillTime(455)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 25)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {{182.2,210.8},{219.4,224.8},{234.5,238.9},{246.8,252.9},{266.3,288.1}}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    -- stun phases (two clears, no player casts): after Shiva jumps away (182.3 to ~188), after Shattered World ends (~193.6 to ~207),\n    -- and the cutscene at the end; its exact start is replaced when Shiva goes untargetable\n    api.clearAutoSimPhases(\"Stun\")\n    local stuns = {{182.3,188.5},{193.6,207.0},{362,434.5}}\n    for _, window in ipairs(stuns) do\n        api.addAutoSimPhase(\"Stun\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"44b832d2-f580-4c61-ac87-3a669f50b3c7",
								true,
							},
							
							{
								"d2e448c0-aa6b-404e-960d-1c716471b1f4",
								true,
							},
							
							{
								"561082c1-ddde-09d3-a9ff-0d7555c25c58",
								true,
							},
						},
						name = "E8N AutoSim baseline",
						uuid = "9bcd5692-a381-6f99-85e7-361d9f32ede6",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 905 and (eventArgs.spellID == 19927 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "561082c1-ddde-09d3-a9ff-0d7555c25c58",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d2e448c0-aa6b-404e-960d-1c716471b1f4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "44b832d2-f580-4c61-ac87-3a669f50b3c7",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			eventType = 3,
			name = "E8N AutoSim baseline",
			uuid = "ad3b9b77-c845-7230-9550-9cb7163fe126",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p or not p.alive then self.used = true; return end\nlocal c = eventArgs.entityContentID\nlocal ent = TensorCore.mGetEntity(eventArgs.entityID)\nif not ent or not ent.alive or not ent.targetable or not ent.attackable then self.used = true; return end\nif c == 9353 then\n    data.e8nAddPhase = false\nelse\n    data.e8nAddPhase = true\nend\nlocal cur = TensorCore.mGetTarget()\nlocal curAdd = cur and (cur.contentid == 9319 or cur.contentid == 9320 or cur.contentid == 9321)\nif cur and cur.alive and cur.targetable and cur.attackable and not (c == 9353 and curAdd) then self.used = true; return end\nPlayer:SetTarget(ent.id)\nself.used = true",
						conditions = 
						{
							
							{
								"feb80102-0ffd-42b3-8ca9-3fc8d55ac32a",
								true,
							},
							
							{
								"853dae24-d6c4-6212-93af-f8b4717236d8",
								true,
							},
							
							{
								"7df5eccb-6c53-cb95-a63d-409061ab1716",
								true,
							},
						},
						name = "Target when no target",
						uuid = "3e313371-2c3a-5f96-a1e6-06894247b283",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nlocal c = eventArgs.entityContentID\nreturn p ~= nil and p.localmapid == 905 and eventArgs.isTargetable == true and (c == 9353 or c == 9319 or c == 9320 or c == 9321)",
						dequeueIfLuaFalse = true,
						name = "Add or Shiva became targetable",
						uuid = "7df5eccb-6c53-cb95-a63d-409061ab1716",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "853dae24-d6c4-6212-93af-f8b4717236d8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "feb80102-0ffd-42b3-8ca9-3fc8d55ac32a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			eventType = 26,
			name = "E8N target adds or Shiva when it becomes targetable",
			uuid = "22e937cf-3ad5-bda5-98bc-a29e98e0117b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p or not p.pos then self.used = true; return end\nlocal best, nearest = nil, math.huge\nfor _, cid in ipairs({9319, 9320, 9321}) do\n    for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=cid}) or {}) do\n        if e.alive and e.targetable and e.attackable and e.pos then\n            local dx, dz = e.pos.x - p.pos.x, e.pos.z - p.pos.z\n            local d2 = dx*dx + dz*dz\n            if d2 < nearest then best, nearest = e, d2 end\n        end\n    end\nend\nif not best then\n    -- no add left: back to Shiva once she is targetable again\n    for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=9353}) or {}) do\n        if e.alive and e.targetable and e.attackable then best = e; data.e8nAddPhase = false; break end\n    end\nend\nif best then Player:SetTarget(best.id) end\nself.used = true",
						conditions = 
						{
							
							{
								"a120c624-a361-0084-ba50-a0f06661bb3d",
								true,
							},
							
							{
								"446126b7-ff9c-70d6-ad2b-1c734c892c77",
								true,
							},
						},
						name = "Target nearest add or Shiva",
						uuid = "215ba733-7218-0bbb-b5be-60f3b4d3fa5f",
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
						conditionLua = "if not data or data.e8nAddPhase ~= true then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 905 or not p.alive or not p.incombat then return false end\nlocal cur = TensorCore.mGetTarget()\nreturn not (cur and cur.alive and cur.targetable and cur.attackable)",
						dequeueIfLuaFalse = true,
						name = "Add phase and no valid target",
						uuid = "446126b7-ff9c-70d6-ad2b-1c734c892c77",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a120c624-a361-0084-ba50-a0f06661bb3d",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			name = "E8N add phase - target the next add",
			throttleTime = 300,
			uuid = "822b87dc-8ff5-631e-a5f3-67f346109be3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- two clears (02-12-2026): Shiva untargetable at 358.9 / 366.5, players cannot act for 72-73 s, Ice Veil dies about 20 s after the cutscene\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == 'number' and elapsed > 300 then\n    api.clearAutoSimPhases('Stun')\n    api.addAutoSimPhase('Stun', elapsed, elapsed + 72.5, 1)\n    api.setAutoSimKillTime(elapsed + 92.5)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"edcd5484-dcfd-4f85-b774-20e112a5858a",
								true,
							},
							
							{
								"05cad586-26af-f808-bfcb-cd2284af7f81",
								true,
							},
							
							{
								"8a74c98e-f7f9-eb13-96ab-bb481d090eab",
								true,
							},
						},
						name = "Stun for the cutscene",
						uuid = "4e06c3ec-a25a-03c8-ac45-57c93829b14c",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not (p ~= nil and p.localmapid == 905 and eventArgs.entityContentID == 9353 and eventArgs.isTargetable == false) then return false end\nlocal ok, elapsed = pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(elapsed) == 'number' and elapsed > 300",
						dequeueIfLuaFalse = true,
						name = "Shiva untargetable late in the fight",
						uuid = "8a74c98e-f7f9-eb13-96ab-bb481d090eab",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "05cad586-26af-f808-bfcb-cd2284af7f81",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "edcd5484-dcfd-4f85-b774-20e112a5858a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			eventType = 26,
			name = "E8N cutscene stun phase",
			uuid = "2e6ed3b7-ebb7-7511-9919-6830bf78c9a8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal ids = { [9319] = \"Electric Aether\", [9320] = \"Aqueous Aether\", [9321] = \"Earthen Aether\" }\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 905 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = NormalE8NAetherDoT\n\n-- Restore previous entries on leaving the raid or changing jobs.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= j) then\n    for contentID, s in pairs(state.entries or {}) do\n        local label = \"[Normal raids] \" .. ids[contentID]\n        local entry = s.entry\n        if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n            if s.created then\n                entry.enabled = false\n                if j == state.job and api.getBlacklistEntry(contentID) then\n                    local current = api.addBlacklistEntry(contentID)\n                    if current == entry and current.name == label then\n                        api.deleteBlacklistEntry(contentID)\n                    end\n                end\n            else\n                entry.enabled = s.enabled\n                entry.allowIfTarget = s.allowIfTarget\n                entry.allowSmartDoT = s.allowSmartDoT\n            end\n        end\n    end\n    NormalE8NAetherDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    NormalE8NAetherDoT = { job = j, entries = {} }\n    for contentID, name in pairs(ids) do\n        local supported, exists = pcall(api.getBlacklistEntry, contentID)\n        if supported then\n            local ok, entry = pcall(api.addBlacklistEntry, contentID, \"[Normal raids] \" .. name)\n            if ok and entry then\n                NormalE8NAetherDoT.entries[contentID] = {\n                    entry = entry, created = not exists,\n                    enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                    allowSmartDoT = entry.allowSmartDoT,\n                }\n                entry.enabled = true\n                entry.allowIfTarget = false\n                entry.allowSmartDoT = false\n            end\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"5cf04b59-010f-8e47-9c6e-ae014b1d0231",
								true,
							},
						},
						name = "Manage Aether blacklist",
						uuid = "06d87200-e0d4-294e-9c49-c14a9296b2cd",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = NormalE8NAetherDoT\nlocal j = player.job\nlocal eligible = player.localmapid == 905 and (j == 23 or j == 25 or j == 34 or j == 39)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or j ~= state.job end\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "E8N job or owned cleanup",
						uuid = "5cf04b59-010f-8e47-9c6e-ae014b1d0231",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/AutoSim",
			name = "E8N Aether adds - DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "85c622c6-96e2-dfc9-9379-269d4368d728",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nbl[19927]={label='Absolute Zero',source='Normal Raids Reactions'}\nbl[19937]={label='Diamond Frost',source='Normal Raids Reactions'}\nself.used=true",
						conditions = 
						{
							
							{
								"0037db4a-7d3a-293f-b31b-e93c944593b6",
								true,
							},
							
							{
								"a5706674-b9fa-e7af-9530-e719ee763bf9",
								true,
							},
						},
						name = "Apply E8N blacklist",
						uuid = "62d9e705-e17c-5654-bfdc-e34266ad3134",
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
						localmapid = 905,
						name = "E8N map",
						uuid = "0037db4a-7d3a-293f-b31b-e93c944593b6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal want={[19927]='Absolute Zero',[19937]='Diamond Frost'}\nfor id,label in pairs(want) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Normal Raids Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "a5706674-b9fa-e7af-9530-e719ee763bf9",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva",
			name = "[Utility] E8N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "5e736c6a-43df-5db5-bce6-d759b1ca7604",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva",
			name = "Mitigations",
			uuid = "81e6cc15-9b67-2008-9f41-0939904df201",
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
						actionID = 7548,
						conditions = 
						{
							
							{
								"bb9ab4dd-34f1-4f23-be95-3f2717186a65",
								true,
							},
							
							{
								"7b4ba7b2-6271-df4d-8e0e-43479479ea46",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Arm's Length",
						uuid = "2bec3279-84cc-8d79-b1bb-8b710bf7124f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 905 and eventArgs.entityContentID == 9353 and eventArgs.spellID == 19928\n    and (p.job == 1 or p.job == 2 or p.job == 3 or p.job == 4 or p.job == 5\n        or p.job == 19 or p.job == 20 or p.job == 21 or p.job == 22 or p.job == 23\n        or p.job == 29 or p.job == 30 or p.job == 31 or p.job == 32 or p.job == 34\n        or p.job == 37 or p.job == 38 or p.job == 39 or p.job == 41)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "7b4ba7b2-6271-df4d-8e0e-43479479ea46",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "bb9ab4dd-34f1-4f23-be95-3f2717186a65",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/Mitigations",
			eventType = 3,
			name = "E8N Heavenly Strike - Arm's Length (physical jobs)",
			uuid = "1c5a6890-9a1d-8997-95b8-6c315c4179bf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7559,
						conditions = 
						{
							
							{
								"1601b0a7-58a3-4aa0-b71e-8fb700d821e6",
								true,
							},
							
							{
								"c8656fcd-80ba-849d-bc87-f9ba5a35bb2c",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Surecast",
						uuid = "2ece4f4f-2f55-c449-ab6e-87f41646e091",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 905 and eventArgs.entityContentID == 9353 and eventArgs.spellID == 19928 and (p.job == 6 or p.job == 7 or p.job == 24 or p.job == 25 or p.job == 26 or p.job == 27 or p.job == 28 or p.job == 33 or p.job == 35 or p.job == 40 or p.job == 42)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "c8656fcd-80ba-849d-bc87-f9ba5a35bb2c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 905,
						name = "Map 905",
						uuid = "1601b0a7-58a3-4aa0-b71e-8fb700d821e6",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Verse: Refulgence/Shiva/Mitigations",
			eventType = 3,
			name = "E8N Heavenly Strike - Surecast (casters and healers)",
			uuid = "4eb873cf-14e6-2dff-931a-a632fb8d1c05",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "Eden's Promise: Umbra",
			uuid = "8862fadf-cc8a-fb55-9a87-eeb25c0ea349",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Promise: Umbra",
			name = "AutoSim",
			uuid = "727be70f-2fb7-2ab1-88c1-169f73fd8ad8",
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
						actionLua = "gStartCombat = false\nlocal settings = AnyoneCore and AnyoneCore.Settings\nif settings and settings.DutyHelper then settings.DutyHelper.enabled = false end\nif settings and settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nself.used = true",
						conditions = 
						{
							
							{
								"bfc5122c-a366-41d1-9691-7b76527de30a",
								true,
							},
							
							{
								"c768a0f2-7227-4691-a5fa-c3332a031fbe",
								true,
							},
							
							{
								"004c38a1-21bb-9da0-b565-18507cbbc8ff",
								true,
							},
						},
						endIfUsed = true,
						name = "Configure Eden's Promise: Umbra",
						uuid = "040aea5e-655e-8fd7-bffd-ccf0e2729392",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 942 and (true))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "004c38a1-21bb-9da0-b565-18507cbbc8ff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c768a0f2-7227-4691-a5fa-c3332a031fbe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 942,
						name = "Map 942",
						uuid = "bfc5122c-a366-41d1-9691-7b76527de30a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/AutoSim",
			eventType = 11,
			name = "Configure Eden's Promise: Umbra",
			timeout = 30,
			uuid = "c168c071-b357-2b1c-b639-ddc74b783d70",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p or p.incombat or p.localmapid ~= 942 then self.used = true; return end\nfor _, boss in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=9764}) or {}) do\n    if boss.targetable and boss.attackable and boss.pos and TensorCore.getDistance2d(p.pos,boss.pos) <= 30 then\n        data.localBossTarget942 = true\n        gStartCombat = false\n        if p.targetid ~= boss.id then\n            local accepted = Player:SetTarget(boss.id)\n            TensorCore.timelineLogToFile(string.format(\"[Duty opener] map=942 intended=%s current=%s request=%s\\n\", boss.id, p.targetid, tostring(accepted)))\n        end\n        break\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"8b053965-a05d-45eb-9244-6bd7afed2fad",
								true,
							},
							
							{
								"9b6cb3de-2896-644f-9b7f-09fd429e0328",
								true,
							},
						},
						endIfUsed = true,
						name = "Target Eden's Promise: Umbra boss",
						uuid = "8e3a0cf9-bfa2-5efb-ab4d-380a4533da36",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 942 and (not p.incombat and not data.localBossTarget942))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "9b6cb3de-2896-644f-9b7f-09fd429e0328",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "8b053965-a05d-45eb-9244-6bd7afed2fad",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/AutoSim",
			name = "Target Eden's Promise: Umbra boss",
			throttleTime = 500,
			uuid = "e88053d7-f61d-0af9-b25c-f977cc611d27",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal A = TensorCore.API.TensorACR\nlocal t = A.getAutoSimTime()\nif type(t) ~= \"number\" or t < 0 or t > 8 then self.used = true; return end\ndata.localForecast942 = true\nA.clearAutoSimUncertainty()\nA.clearAutoSimPhases(\"FullDowntime\")\nA.setAutoSimKillTime(422)\nA.addAutoSimUncertainty(0, 60)\n\nself.used = true",
						conditions = 
						{
							
							{
								"629b6aab-5f0a-4ace-957a-d357d60436b6",
								true,
							},
							
							{
								"2eaeb364-628e-e297-8348-ffe8c14558bb",
								true,
							},
						},
						endIfUsed = true,
						name = "Forecast Eden's Promise: Umbra",
						uuid = "e980d38c-1580-c095-8a77-fe135d156c0a",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=942 then return false end\nif p.incombat~=true or data.localForecast942 then return false end\n-- a late join can never load this forecast\nlocal ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn not not (ok and type(t)==\"number\" and t>=0 and t<=8)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "2eaeb364-628e-e297-8348-ffe8c14558bb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "629b6aab-5f0a-4ace-957a-d357d60436b6",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/AutoSim",
			name = "Forecast Eden's Promise: Umbra",
			throttleTime = 250,
			uuid = "a06cc653-8aba-2569-a11c-72e1887edaf8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Promise: Umbra",
			name = "Draws",
			uuid = "29765c46-c4e5-4064-a918-cfd8ae65d23e",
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
						actionLua = "local e = eventArgs\nlocal shapes = {[21991]={\"circle\",4,0},[21980]={\"circle\",13,0},[21027]={\"cone\",60,90},[21028]={\"cone\",60,90},[23295]={\"cone\",45,65},[21985]={\"cone\",45,65},[21990]={\"cone\",22,90},[21995]={\"rect\",60,4},[21979]={\"rect\",60,4},[21029]={\"rect\",8,4},[23303]={\"rect\",8,4}}\nlocal shape = shapes[e.aoeID]\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shape[1] == \"circle\" then\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,shape[2],0,false,true)\n    elseif shape[1] == \"cone\" then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,shape[2],math.rad(shape[3]),e.heading,0,false,true)\n    elseif shape[1] == \"donut\" then\n        drawer:addTimedDonut(ms,e.x,e.y,e.z,shape[2],shape[3],0,false,true)\n    else\n        drawer:addTimedRect(ms,e.x,e.y,e.z,shape[2],shape[3],e.heading,0,false,true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ff3f44ce-2bac-daa4-a906-7c1302397cae",
								true,
							},
							
							{
								"3060d2b1-73be-407f-aa97-f7cc870f5d44",
								true,
							},
						},
						endIfUsed = true,
						name = "Eden's Promise: Umbra hazard draws",
						uuid = "dafe9e95-2e75-45b7-b812-5ff9e954298f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 942 and (eventArgs.aoeID == 21991 or eventArgs.aoeID == 21980 or eventArgs.aoeID == 21027 or eventArgs.aoeID == 21028 or eventArgs.aoeID == 23295 or eventArgs.aoeID == 21985 or eventArgs.aoeID == 21990 or eventArgs.aoeID == 21995 or eventArgs.aoeID == 21979 or eventArgs.aoeID == 21029 or eventArgs.aoeID == 23303))",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 942,
						name = "Map 942",
						uuid = "ff3f44ce-2bac-daa4-a906-7c1302397cae",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 21991 or eventArgs.aoeID == 21980 or eventArgs.aoeID == 21027 or eventArgs.aoeID == 21028 or eventArgs.aoeID == 23295 or eventArgs.aoeID == 21985 or eventArgs.aoeID == 21990 or eventArgs.aoeID == 21995 or eventArgs.aoeID == 21979 or eventArgs.aoeID == 21029 or eventArgs.aoeID == 23303",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "3060d2b1-73be-407f-aa97-f7cc870f5d44",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/Draws",
			eventType = 18,
			name = "Eden's Promise: Umbra hazard draws",
			timeout = 1,
			uuid = "6bd71bbc-c81b-f36c-8bdf-f855945312d1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local cues = {[21997]=\"Raidwide\",[20422]=\"Spread across the tiles\",[20386]=\"Woods phase\",[21982]=\"Knockback\",[20821]=\"Raidwide\",[21992]=\"Soak towers\",[21294]=\"Kill the clouds\",[21296]=\"Watch the clones\",[21986]=\"Watch the wall\"}\nAnyoneCore.Shotcall(cues[eventArgs.spellID],true,3,false)\nself.used = true",
						conditions = 
						{
							
							{
								"8e0a01ea-79b8-8472-943a-468729535efb",
								true,
							},
							
							{
								"3c231bc2-3022-0d61-802e-221abb6e24e2",
								true,
							},
						},
						endIfUsed = true,
						name = "Eden's Promise: Umbra mechanic cues",
						uuid = "d79903ae-bb0b-25d8-a3b9-5dbd2434cf97",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 942 and (eventArgs.spellID == 21997 or eventArgs.spellID == 20422 or eventArgs.spellID == 20386 or eventArgs.spellID == 21982 or eventArgs.spellID == 20821 or eventArgs.spellID == 21992 or eventArgs.spellID == 21294 or eventArgs.spellID == 21296 or eventArgs.spellID == 21986))",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 942,
						name = "Map 942",
						uuid = "8e0a01ea-79b8-8472-943a-468729535efb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mechanic ID",
						spellIDList = 
						{
							21997,
							20422,
							20386,
							21982,
							20821,
							21992,
							21294,
							21296,
							21986,
						},
						uuid = "3c231bc2-3022-0d61-802e-221abb6e24e2",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/Draws",
			eventType = 3,
			name = "Eden's Promise: Umbra mechanic cues",
			timeout = 1,
			uuid = "314909df-9add-5f25-bde6-748863246930",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Eden's Promise: Umbra",
			name = "Mitigations",
			uuid = "4052cc26-fff2-d03f-a837-82f3b9921bb2",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"4eaf900a-8b34-43fa-89db-8732192fc510",
								true,
							},
							
							{
								"fa5a7a29-5fe7-df6d-a15d-7d3acbf4e289",
								true,
							},
						},
						gVar = "ACR_TensorViper4_Hotbar_ArmsLength",
						uuid = "3d88e3de-4325-e40d-bc45-267ee55219f0",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 942 and eventArgs.spellID == 21982 and eventArgs.entityContentID == 9764 and not (TensorCore.isCaster(p) or TensorCore.isHealer(p)))",
						dequeueIfLuaFalse = true,
						name = "Duty, mechanic and role",
						uuid = "fa5a7a29-5fe7-df6d-a15d-7d3acbf4e289",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 942,
						name = "Map 942",
						uuid = "4eaf900a-8b34-43fa-89db-8732192fc510",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/Mitigations",
			eventType = 3,
			name = "Waste Away - Arms Length",
			timeout = 1.5,
			uuid = "2258bdaf-173b-cc24-9ff7-34957cf943f5",
			version = 2,
		},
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
								"9b5e3135-92d5-471e-82df-ff59102f4984",
								true,
							},
							
							{
								"3a764865-fccc-c043-bde6-95e3243d8dd8",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "6a20d1ac-c31e-78e8-b3c7-46fb92194a77",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 942 and eventArgs.spellID == 21982 and eventArgs.entityContentID == 9764 and (TensorCore.isCaster(p) or TensorCore.isHealer(p)))",
						dequeueIfLuaFalse = true,
						name = "Duty, mechanic and role",
						uuid = "3a764865-fccc-c043-bde6-95e3243d8dd8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 942,
						name = "Map 942",
						uuid = "9b5e3135-92d5-471e-82df-ff59102f4984",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Eden's Promise: Umbra/Mitigations",
			eventType = 3,
			name = "Waste Away - Surecast",
			timeout = 1.5,
			uuid = "d81fbc64-274d-a3a2-8858-cb3dd00bb728",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Endwalker",
			uuid = "440c8d9a-6184-989c-a009-8b261a4b5727",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker",
			name = "Abyssos: The Sixth Circle",
			uuid = "2df51afc-7a53-3bc0-939d-5cc4a47b5bc9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Sixth Circle",
			name = "Hegemone",
			uuid = "2988449c-5dc9-01c2-b329-670da5e58a19",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone",
			name = "AutoSim",
			uuid = "f41c9062-3a3c-833e-8911-10eda68dcaa9",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1083 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1083_11381\"] or {}\nstates[\"1083_11381\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Hegemone\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=11381}) or {}) do\n    if Argus.getEntityModel(candidate) == 14901 and candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"5a434560-a6b4-4324-8c10-e169d521d9da",
								true,
							},
							
							{
								"5e81d60c-dcd0-d353-8b5c-5793316cac51",
								true,
							},
						},
						name = "select Hegemone at encounter start",
						uuid = "d75a2a54-3151-868f-bfee-0ad40d399bfa",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1083 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1083_11381\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "5e81d60c-dcd0-d353-8b5c-5793316cac51",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5a434560-a6b4-4324-8c10-e169d521d9da",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/AutoSim",
			name = "P6N select Hegemone at encounter start",
			throttleTime = 500,
			uuid = "84b8cac5-b3ab-ad61-893b-fcc119a0dac7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(257)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 30)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"9d68c18d-94f5-40bf-82bd-dc011886ee64",
								true,
							},
							
							{
								"a846ec2d-35c7-4b61-8d7a-fe75efd32c63",
								true,
							},
							
							{
								"b1915422-9612-7caf-8c85-a9274af5c329",
								true,
							},
						},
						name = "AutoSim baseline",
						uuid = "be92d72b-451c-139c-a799-04f2c01f7746",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and eventArgs.entityContentID == 11381 and eventArgs.spellID == 30803 and not data.normalRaidForecastSet",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "b1915422-9612-7caf-8c85-a9274af5c329",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a846ec2d-35c7-4b61-8d7a-fe75efd32c63",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "9d68c18d-94f5-40bf-82bd-dc011886ee64",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/AutoSim",
			eventType = 3,
			name = "P6N AutoSim baseline",
			uuid = "83a31bba-bcac-8cd9-aa84-a565a294d40b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"f5c6a724-86ea-43ae-85c7-7cdae8ae825c",
								true,
							},
							
							{
								"fe5732f5-9011-4493-ba96-d0f1d9467d65",
								true,
							},
							
							{
								"b2e7f7b0-175f-e6e5-813a-367558abfe3f",
								true,
							},
						},
						name = "helper setup",
						uuid = "8a62b645-18bd-28bc-ac36-35d40920dd59",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "b2e7f7b0-175f-e6e5-813a-367558abfe3f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "fe5732f5-9011-4493-ba96-d0f1d9467d65",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "f5c6a724-86ea-43ae-85c7-7cdae8ae825c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/AutoSim",
			eventType = 11,
			name = "P6N helper setup",
			timeout = 30,
			uuid = "09b47fba-d676-be4e-bffb-e9602561b3c3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone",
			name = "Draws",
			uuid = "ee14e343-4472-0fcb-a200-e293d9b5665c",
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
						actionLua = "local e = eventArgs\nlocal remaining = math.floor(e.startTime + e.duration * 1000 - Now())\nif remaining > 0 then\n    local offset = e.aoeID == 31213 and 3 or 8\n    local pos = {x=e.x + math.sin(e.heading)*offset, y=e.y+1, z=e.z + math.cos(e.heading)*offset}\n    AnyoneCore.addWorldTextCountdown(remaining, pos, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"8c2991fa-0e19-4d53-86ba-0b6bf58ee272",
								true,
							},
							
							{
								"2bc4f494-14e5-73c9-a737-a377f1bce2c3",
								true,
							},
						},
						name = "hazard countdowns",
						uuid = "cf90da52-9a0c-587d-890a-b808a418cf5f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and ((eventArgs.contentID == 11381 and\n (eventArgs.aoeID == 30809 or eventArgs.aoeID == 30810 or eventArgs.aoeID == 31252 or eventArgs.aoeID == 31253))\n or (eventArgs.contentID == 11462 and eventArgs.aoeID == 31213))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "2bc4f494-14e5-73c9-a737-a377f1bce2c3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "8c2991fa-0e19-4d53-86ba-0b6bf58ee272",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 18,
			name = "P6N hazard countdowns",
			uuid = "4381deab-51ed-5136-b6b4-ed6c6e98f77b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.p6nTransmissionUntil = Now() + 35000\nself.used = true",
						conditions = 
						{
							
							{
								"beb8ec55-5f62-4384-bd3e-c4127bb96f60",
								true,
							},
							
							{
								"efb3b2fe-7f2d-551c-a957-64cbda241dea",
								true,
							},
						},
						name = "track Transmission",
						uuid = "856c51cf-9581-f65c-95c5-5575d44c2fcf",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and eventArgs.entityContentID == 11381 and eventArgs.spellID == 30799",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "efb3b2fe-7f2d-551c-a957-64cbda241dea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "beb8ec55-5f62-4384-bd3e-c4127bb96f60",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 3,
			name = "P6N track Transmission",
			uuid = "30999fd6-96af-eb96-9a41-ef070dc38ddc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nlocal buff\nif player and player.localmapid == 1083 and player.alive and player.incombat then\n    buff = TensorCore.getBuff(player, 3314) or TensorCore.getBuff(player, 3322)\nend\nlocal heading\nif buff and buff.duration > 0 and buff.duration <= 3 then\n    local pos = player.pos\n    if (pos.x-100)^2 + (pos.z-100)^2 > 0.25 then\n        local toward = TensorCore.getHeadingToTarget(pos, {x=100,y=pos.y,z=100})\n        heading = math.atan2(-math.sin(toward), -math.cos(toward))\n        local drawer = TensorCore.getStaticDrawer(0xB033FF33, 2)\n        local ms = math.min(250, math.max(1, math.floor(buff.duration * 1000)))\n        local arrow = data.p6nGlossomorphArrow\n        if not arrow or not drawer:updateTimedArrow(arrow, ms, pos.x, pos.y+.05, pos.z, heading, 2.5, .35, .8, .85, 0, false) then\n            data.p6nGlossomorphArrow = drawer:addTimedArrow(ms, pos.x, pos.y+.05, pos.z, heading, 2.5, .35, .8, .85, 0, false)\n        end\n    end\nend\nif not heading and data.p6nGlossomorphArrow then\n    Argus.deleteTimedShape(data.p6nGlossomorphArrow)\n    data.p6nGlossomorphArrow = nil\nend\nif not heading or buff.duration > 1.05 then\n    if _G.NormalRaidsP6NGlossomorphLock then\n    local api = TensorCore.API.TensorACR\n    api.toggleLockFace(false)\n    api.setHardLockFace(false)\n    _G.NormalRaidsP6NGlossomorphLock = nil\nend\nelse\n    local api = TensorCore.API.TensorACR\n    api.setLockFaceHeading(heading)\n    if not _G.NormalRaidsP6NGlossomorphLock then\n        api.setHardLockFace(true)\n        api.toggleLockFace(true)\n        _G.NormalRaidsP6NGlossomorphLock = true\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"76362bec-b11c-95d5-ad1f-c928eb7e2d2d",
								true,
							},
						},
						name = "face outward for Glossomorph",
						uuid = "f1f478fa-18fc-e6a8-bd70-970f3df67c5c",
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
						conditionLua = "return _G.NormalRaidsP6NGlossomorphLock ~= nil or\n    (data.p6nTransmissionUntil ~= nil and Now() < data.p6nTransmissionUntil)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "76362bec-b11c-95d5-ad1f-c928eb7e2d2d",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			name = "P6N face outward for Glossomorph",
			throttleTime = 100,
			uuid = "ada0ca0a-dfa0-97c4-9803-3de1258ea7ce",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if _G.NormalRaidsP6NGlossomorphLock then\n    local api = TensorCore.API.TensorACR\n    api.toggleLockFace(false)\n    api.setHardLockFace(false)\n    _G.NormalRaidsP6NGlossomorphLock = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"77fb72fc-bed4-08ec-bf4f-0d02501d2f74",
								true,
							},
						},
						name = "release Glossomorph lock on Death",
						uuid = "8aaec5d8-9b16-c7df-9186-222ee1233069",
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
						conditionLua = "return _G.NormalRaidsP6NGlossomorphLock ~= nil",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "77fb72fc-bed4-08ec-bf4f-0d02501d2f74",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 10,
			name = "P6N release Glossomorph lock on Death",
			uuid = "b5bd611a-6a0a-fb41-85d3-83ff030f14ea",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if _G.NormalRaidsP6NGlossomorphLock then\n    local api = TensorCore.API.TensorACR\n    api.toggleLockFace(false)\n    api.setHardLockFace(false)\n    _G.NormalRaidsP6NGlossomorphLock = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"a3156b3e-fea7-b81a-8554-11fa560109bc",
								true,
							},
						},
						name = "release Glossomorph lock on Wipe",
						uuid = "31fb7c46-d2cf-8a15-bb5f-0474de3b14c8",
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
						conditionLua = "return _G.NormalRaidsP6NGlossomorphLock ~= nil",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "a3156b3e-fea7-b81a-8554-11fa560109bc",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 9,
			name = "P6N release Glossomorph lock on Wipe",
			uuid = "12d4fb90-afdd-a4a0-b99f-b5b84592393d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if _G.NormalRaidsP6NGlossomorphLock then\n    local api = TensorCore.API.TensorACR\n    api.toggleLockFace(false)\n    api.setHardLockFace(false)\n    _G.NormalRaidsP6NGlossomorphLock = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"5957aebd-e09e-4143-bd58-123e01246f81",
								true,
							},
						},
						name = "release Glossomorph lock on MapChange",
						uuid = "0e75dadf-db64-3906-8042-8a9cec0b4da0",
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
						conditionLua = "return _G.NormalRaidsP6NGlossomorphLock ~= nil",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "5957aebd-e09e-4143-bd58-123e01246f81",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 11,
			name = "P6N release Glossomorph lock on MapChange",
			uuid = "98ff122b-3efe-4270-a0b1-7ddfb8c625c2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.p6nTiles = {marks={}, swaps={}, sigma=eventArgs.spellID == 30806, expires=Now()+19000}\nself.used = true",
						conditions = 
						{
							
							{
								"1cc02382-e9a7-4fce-beec-823cc12f905a",
								true,
							},
							
							{
								"a8b0d6d1-f431-fdce-a2d0-9a778cdeddad",
								true,
							},
						},
						name = "Track Polyominoid wave",
						uuid = "e5685e08-f66d-41af-bdad-308a1b602de3",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and p.incombat == true and eventArgs.entityContentID == 11381 and (eventArgs.spellID == 30803 or eventArgs.spellID == 30806)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "a8b0d6d1-f431-fdce-a2d0-9a778cdeddad",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "1cc02382-e9a7-4fce-beec-823cc12f905a",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 3,
			name = "P6N Track Polyominoid wave",
			uuid = "b7ccd8cd-5aae-efc0-bceb-d0560973962c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if eventArgs.a1 == 0 then\n    data.p6nTiles = nil\nelse\n    data.p6nTiles.marks[eventArgs.a1] = eventArgs.a2\nend\nself.used = true",
						conditions = 
						{
							
							{
								"61db5058-1d13-4f95-895b-a9d265623250",
								true,
							},
							
							{
								"15613996-dbf6-f627-97db-6264320d9867",
								true,
							},
						},
						name = "Read Polyominoid tiles",
						uuid = "c479cbef-eee9-e58b-9863-9ff747adfe01",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and p.incombat == true and data.p6nTiles ~= nil and\n ((eventArgs.a1 >= 1 and eventArgs.a1 <= 4 and ((eventArgs.a2 == 1 and eventArgs.a3 == 2)\n or (eventArgs.a2 == 32 and eventArgs.a3 == 64)))\n or (eventArgs.a1 == 0 and eventArgs.a2 == 4 and eventArgs.a3 == 8))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "15613996-dbf6-f627-97db-6264320d9867",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "61db5058-1d13-4f95-895b-a9d265623250",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 14,
			name = "P6N Read Polyominoid tiles",
			uuid = "9ae993cb-97ac-a398-866f-e4e7c63136d5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local a = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal b = TensorCore.mGetEntity(eventArgs.newTargetID)\nlocal function quadrant(e)\n    if not e or math.abs(math.abs(e.pos.x-100)-10) > .25 or math.abs(math.abs(e.pos.z-100)-10) > .25 then return end\n    return 1 + (e.pos.x > 100 and 1 or 0) + (e.pos.z > 100 and 2 or 0)\nend\nlocal i,j = quadrant(a),quadrant(b)\nif i and j and i ~= j then\n    local swaps = data.p6nTiles.swaps\n    swaps[i],swaps[j] = j,i\nend\nself.used = true",
						conditions = 
						{
							
							{
								"9bfd8b8e-56e0-48a3-8953-c5fbfd275540",
								true,
							},
							
							{
								"38cd80ca-b731-5141-ab5b-bcf840d635bb",
								true,
							},
						},
						name = "Read Sigma swap tethers",
						uuid = "538a1d78-b603-6beb-bd89-68fa5b05f915",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and p.incombat == true and data.p6nTiles ~= nil and data.p6nTiles.sigma\n and eventArgs.newTetherID == 207 and eventArgs.sourceEntityContentID == 108 and eventArgs.newTargetContentID == 108",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "38cd80ca-b731-5141-ab5b-bcf840d635bb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "9bfd8b8e-56e0-48a3-8953-c5fbfd275540",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 15,
			name = "P6N Read Sigma swap tethers",
			uuid = "ef5e6795-f743-82d0-a530-9eacca0571f6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e = eventArgs\ndata.p6nChoros = {x=e.x,z=e.z,h=e.heading,expires=e.startTime+e.duration*1000+250}\nself.used = true",
						conditions = 
						{
							
							{
								"b44ce3f1-9aef-44b2-98de-aa00eebdb93c",
								true,
							},
							
							{
								"9f1de05b-e300-bac0-9eea-860c777fa136",
								true,
							},
						},
						name = "Read Choros cleave axis",
						uuid = "e25fa5f3-185f-cb6f-a9a7-4348488aff39",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1083 and p.incombat == true and eventArgs.contentID == 11381 and (eventArgs.aoeID == 30809 or eventArgs.aoeID == 30810)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "9f1de05b-e300-bac0-9eea-860c777fa136",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1083,
						name = "Map 1083",
						uuid = "b44ce3f1-9aef-44b2-98de-aa00eebdb93c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			eventType = 18,
			name = "P6N Read Choros cleave axis",
			uuid = "792ad332-aff3-e361-b3ad-36b52ec643b3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now = Now()\nlocal p = TensorCore.mGetPlayer()\nlocal tiles = data.p6nTiles\nlocal cleave = data.p6nChoros\nif tiles and tiles.expires <= now then tiles = nil; data.p6nTiles = nil end\nif cleave and cleave.expires <= now then cleave = nil; data.p6nChoros = nil end\n\nlocal x,z,best\nlocal function consider(cx,cz)\n    if cleave then\n        local dx,dz = cx-cleave.x,cz-cleave.z\n        local dot = dx*math.sin(cleave.h) + dz*math.cos(cleave.h)\n        if dot*dot >= .36*(dx*dx+dz*dz) then return end\n    end\n    local distance = (p.pos.x-cx)^2 + (p.pos.z-cz)^2\n    if not best or distance < best then x,z,best = cx,cz,distance end\nend\nif p and p.localmapid == 1083 and p.alive and p.incombat then\n    if tiles then\n        local ready = true\n        for i=1,4 do\n            if not tiles.marks[i] or (tiles.sigma and not tiles.swaps[i]) then ready = false; break end\n        end\n        if ready then\n            for i=1,4 do\n                local mark = tiles.marks[tiles.swaps[i] or i]\n                local west = i == 1 or i == 3\n                local qx,qz = west and 90 or 110, i <= 2 and 90 or 110\n                -- The normal-mode patterns cover two diagonally opposite tiles per quadrant.\n                local offset = mark == 1 and 5 or -5\n                consider(qx-5,qz+offset)\n                consider(qx+5,qz-offset)\n            end\n        end\n    elseif cleave then\n        local dx,dz = 7*math.cos(cleave.h),-7*math.sin(cleave.h)\n        consider(cleave.x+dx,cleave.z+dz)\n        consider(cleave.x-dx,cleave.z-dz)\n    end\nend\n\nlocal draw = data.p6nSafeDraw\nif not x then\n    if draw then\n        if draw.circle then Argus.deleteTimedShape(draw.circle) end\n        if draw.arrow then Argus.deleteTimedShape(draw.arrow) end\n        data.p6nSafeDraw = nil\n    end\nelse\n    draw = draw or {}\n    data.p6nSafeDraw = draw\n    local drawer = TensorCore.getStaticDrawer(0xB033FF33, 2)\n    local y = p.pos.y + .05\n    if not draw.circle or not drawer:updateTimedCircle(draw.circle,350,x,y,z,1.35,0,false,true) then\n        draw.circle = drawer:addTimedCircle(350,x,y,z,1.35,0,false,true)\n    end\n    if best > 2.25 then\n        local h = TensorCore.getHeadingToTarget(p.pos,{x=x,y=y,z=z})\n        local length = math.max(.1,math.sqrt(best)-.8)\n        if not draw.arrow or not drawer:updateTimedArrow(draw.arrow,350,p.pos.x,y,p.pos.z,h,length,.4,.8,1,0,false) then\n            draw.arrow = drawer:addTimedArrow(350,p.pos.x,y,p.pos.z,h,length,.4,.8,1,0,false)\n        end\n    elseif draw.arrow then\n        Argus.deleteTimedShape(draw.arrow)\n        draw.arrow = nil\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"28d8e80b-98c5-7000-923e-4e5d6b728cca",
								true,
							},
						},
						name = "Guide to a safe tile or side",
						uuid = "bf8a1106-3bbd-4338-a5d2-269f2e27d486",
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
						conditionLua = "local now = Now()\nreturn data.p6nSafeDraw ~= nil or (data.p6nTiles ~= nil and data.p6nTiles.expires > now)\n    or (data.p6nChoros ~= nil and data.p6nChoros.expires > now)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "28d8e80b-98c5-7000-923e-4e5d6b728cca",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Sixth Circle/Hegemone/Draws",
			name = "P6N Guide to a safe tile or side",
			throttleTime = 150,
			uuid = "62a5a238-fdbd-d06d-acfc-edc76ad9005b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker",
			name = "Abyssos: The Eighth Circle",
			uuid = "e4528486-517c-49a0-99d9-a1e84a63c371",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Eighth Circle",
			name = "Hephaistos",
			uuid = "b393c25c-3086-967d-83dd-2ee1968d739f",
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
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nbl[30981]={label='Genesis of Flame',source='Normal Raids Reactions'}\nbl[30973]={label='Gorgoneion',source='Normal Raids Reactions'}\nbl[30974]={label='Ektothermos',source='Normal Raids Reactions'}\nself.used=true",
						conditions = 
						{
							
							{
								"43eb320d-7c72-c102-9a5e-994fd8b7afde",
								true,
							},
							
							{
								"0702e163-307d-c0c5-9abd-6dcb553ff6ea",
								true,
							},
						},
						name = "Apply P8N blacklist",
						uuid = "6f339103-f01c-37dc-a034-573fdb0c9f6b",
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
						localmapid = 1087,
						name = "P8N map",
						uuid = "43eb320d-7c72-c102-9a5e-994fd8b7afde",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal want={[30981]='Genesis of Flame',[30973]='Gorgoneion',[30974]='Ektothermos'}\nfor id,label in pairs(want) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Normal Raids Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "0702e163-307d-c0c5-9abd-6dcb553ff6ea",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos",
			name = "[Utility] P8N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "3af83e7f-97fd-7416-8e64-684776121f0e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos",
			name = "Draws",
			uuid = "066550c0-1ed8-250a-992f-7bd7d6f3fd56",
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
						actionLua = "data.p8nGaze=data.p8nGaze or {}\ntable.insert(data.p8nGaze,{id=eventArgs.entityID,at=Now()+6100})\nself.used=true",
						conditions = 
						{
							
							{
								"2fb2ac06-cbdf-3976-9c43-a4d181b87102",
								true,
							},
							
							{
								"87f37cc3-89d8-a680-bbc8-e1d12ee92e5a",
								true,
							},
						},
						name = "track gaze",
						uuid = "b8f7ffba-f2ba-8e71-81ad-0cd939f6a30f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1087 and eventArgs.spellID==30972",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "2fb2ac06-cbdf-3976-9c43-a4d181b87102",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 30972,
						name = "Mechanic ID",
						uuid = "87f37cc3-89d8-a680-bbc8-e1d12ee92e5a",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/Draws",
			eventType = 3,
			name = "P8N capture Gorgon Petrifaction",
			uuid = "3ff34d17-298c-57e7-b45d-2b7f568eaf41",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local api=TensorCore.API.TensorACR\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nlocal list=data.p8nGaze\nlocal angles={}\nif p and p.alive and p.localmapid==1087 and list then\n for i=#list,1,-1 do\n  local g=list[i]\n  if now>g.at+400 then\n   table.remove(list,i)\n  elseif now>=g.at-3500 then\n   local e=TensorCore.mGetEntity(g.id)\n   if e and e.alive and e.pos then angles[#angles+1]=TensorCore.getHeadingToTarget(p.pos,e.pos) end\n  end\n end\n if #list==0 then data.p8nGaze=nil end\nelse\n data.p8nGaze=nil\nend\nif #angles>0 then\n local best,bestMin=nil,-1\n for k=0,15 do\n  local c=k*math.pi/8-math.pi\n  local m=math.pi\n  for _,t in ipairs(angles) do\n   local d=math.abs(math.atan2(math.sin(c-t),math.cos(c-t)))\n   if d<m then m=d end\n  end\n  if m>bestMin then best,bestMin=c,m end\n end\n api.setLockFaceHeading(best)\n if not data.p8nLocked then\n  api.setHardLockFace(true)\n  api.toggleLockFace(true)\n  data.p8nLocked=true\n end\nelseif data.p8nLocked then\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n data.p8nLocked=false\nend\nself.used=true",
						conditions = 
						{
							
							{
								"64d9e8b1-fc55-c45a-9ba3-41cfe6bb9382",
								true,
							},
						},
						name = "Lock Face away from gorgons",
						uuid = "84ba91cb-42e7-90da-b8bc-fb5a3ab455f2",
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
						conditionLua = "return data~=nil and (data.p8nGaze~=nil or data.p8nLocked==true)",
						dequeueIfLuaFalse = true,
						name = "Gaze tracked or lock held",
						uuid = "64d9e8b1-fc55-c45a-9ba3-41cfe6bb9382",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/Draws",
			name = "P8N face away from Gorgon gaze",
			throttleTime = 50,
			uuid = "c57d339f-4d44-469e-95a1-1a513d83a94c",
			version = 2,
		},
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
						alertText = "Kill the gorgons!",
						conditions = 
						{
							
							{
								"c7508508-c536-bc22-95d5-766d18c9626c",
								true,
							},
							
							{
								"49119356-5425-6dd0-a46d-1e99b71a381d",
								true,
							},
						},
						name = "Kill the gorgons",
						uuid = "ff4c9221-5ca8-4a2f-8c34-eb6e8b5be7dc",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1087 and eventArgs.spellID==30973",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "c7508508-c536-bc22-95d5-766d18c9626c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 30973,
						name = "Mechanic ID",
						uuid = "49119356-5425-6dd0-a46d-1e99b71a381d",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/Draws",
			eventType = 3,
			name = "P8N Gorgoneion - kill the gorgons",
			uuid = "92d4596d-f165-b1cb-8b26-1458d1e21e3e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    elseif e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"03bf3008-a080-4a11-8e36-fb2b6610d667",
								true,
							},
							
							{
								"e4eda105-4728-8326-bf7e-81e9f8d5e24f",
								true,
							},
						},
						name = "Draw attack",
						uuid = "7e9a33b5-3fcb-5462-99f0-555fbfe670ab",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1087 or eventArgs.friendly then return false end\nlocal ids={[30958]=true,[30959]=true,[30968]=true,[30965]=true,[30966]=true,[31053]=true,[30975]=true,[28631]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "e4eda105-4728-8326-bf7e-81e9f8d5e24f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "03bf3008-a080-4a11-8e36-fb2b6610d667",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/Draws",
			eventType = 18,
			name = "P8N boss AOE draws",
			uuid = "1f7d1531-da9d-4eb5-816a-993ecfe48d3b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos",
			name = "AutoSim",
			uuid = "46532b3a-f763-3dfd-82ad-62061d24f9d6",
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
						actionLua = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=1087 then self.used=true return end\ndata.normalRaidsInitialTargets=data.normalRaidsInitialTargets or {}\nlocal states=data.normalRaidsInitialTargets\nlocal state=states['1087_11399'] or {}\nstates['1087_11399']=state\nlocal current=TensorCore.mGetTarget()\nif state.pending then\n if (current and current.id==state.pending) or Now()-state.requestedAt>=1500 then state.pending=nil end\n self.used=true\n return\nend\nif player.incombat or state.done then self.used=true return end\nlocal boss,nearest=nil,35*35\nfor _,c in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=11399}) or {}) do\n if c.alive and c.targetable and c.attackable and c.pos then\n  local dx,dy,dz=c.pos.x-player.pos.x,c.pos.y-player.pos.y,c.pos.z-player.pos.z\n  local dist=dx*dx+dy*dy+dz*dz\n  if dist<=nearest then boss,nearest=c,dist end\n end\nend\nif not boss then self.used=true return end\nstate.done=true\nif not (current and current.alive and current.targetable and current.attackable) then\n state.pending=boss.id\n state.requestedAt=Now()\n Player:SetTarget(boss.id)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7edfee73-da9d-3733-8b34-7534e8f204c3",
								true,
							},
							
							{
								"d4fa9009-aaa1-ad2f-809c-9794f07562a3",
								true,
							},
						},
						name = "select Hephaistos at encounter start",
						uuid = "1d6e55f4-dde3-a31d-81ff-28ac21553f9a",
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
						conditionLua = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=1087 then return false end\nlocal states=data.normalRaidsInitialTargets\nlocal state=states and states['1087_11399']\nreturn (state~=nil and state.pending~=nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "d4fa9009-aaa1-ad2f-809c-9794f07562a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "7edfee73-da9d-3733-8b34-7534e8f204c3",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/AutoSim",
			name = "P8N select Hephaistos at encounter start",
			throttleTime = 500,
			uuid = "7f68d8b9-32c3-cd48-aa4a-3b0b5dacf07f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b5746887-3755-4fa2-a616-d8cb3068cdfb",
								true,
							},
							
							{
								"2e3c1978-b661-f1a1-96ab-959a9207452c",
								true,
							},
							
							{
								"e10eb644-d7e2-4059-ba59-7ba50c795f0e",
								true,
							},
						},
						name = "helper setup",
						uuid = "61bcad73-0347-9b5b-84eb-a9166f441511",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1087",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "e10eb644-d7e2-4059-ba59-7ba50c795f0e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2e3c1978-b661-f1a1-96ab-959a9207452c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "b5746887-3755-4fa2-a616-d8cb3068cdfb",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/AutoSim",
			eventType = 11,
			name = "P8N helper setup",
			timeout = 30,
			uuid = "1d7917ab-d196-7bf2-8e29-d43156991ddd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local api=TensorCore.API.TensorACR\nlocal ok,elapsed=pcall(api.getAutoSimTime)\nif ok and type(elapsed)=='number' and elapsed>=0 and elapsed<=60 then\n api.setAutoSimKillTime(319)\n api.clearAutoSimUncertainty()\n api.addAutoSimUncertainty(0,30)\n api.clearAutoSimPhases('FullDowntime')\n api.addAutoSimPhase('FullDowntime',208.1,215.5,1)\n data.p8nForecastSet=true\nend\nself.used=true",
						conditions = 
						{
							
							{
								"6c8851f8-8b7f-4c49-995d-b2e0b071f0c2",
								true,
							},
							
							{
								"6b292cee-1849-d748-be4f-c6ea04854f64",
								true,
							},
							
							{
								"b2f8e3d1-0b16-aec4-8edc-abbe7eff7dab",
								true,
							},
						},
						name = "AutoSim baseline",
						uuid = "2bd2cf3d-ae6e-fead-995e-5ed6cf54c247",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1087 and eventArgs.entityContentID==11399 and eventArgs.spellID==30981 and not data.p8nForecastSet",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "b2f8e3d1-0b16-aec4-8edc-abbe7eff7dab",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6b292cee-1849-d748-be4f-c6ea04854f64",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "6c8851f8-8b7f-4c49-995d-b2e0b071f0c2",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/AutoSim",
			eventType = 3,
			name = "P8N AutoSim baseline",
			uuid = "332ff68b-e04f-e18d-82f0-4b872ed3e30e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 11517\nlocal label = \"[Normal raids] Gorgon\"\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 1087 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = NormalP8NGorgonDoT\n\n-- Restore the previous entry on leaving the raid or changing jobs.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= j) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if j == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    NormalP8NGorgonDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    NormalP8NGorgonDoT = { job = j }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            NormalP8NGorgonDoT = {\n                job = j, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"9b05b2e5-1401-8774-8083-5b33a6e999f9",
								true,
							},
						},
						name = "Manage Gorgon blacklist",
						uuid = "8875cd5e-bb09-d55e-8a87-16a7e1d1dfb7",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = NormalP8NGorgonDoT\nlocal j = player.job\nlocal eligible = player.localmapid == 1087 and (j == 23 or j == 25 or j == 34 or j == 39)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or j ~= state.job end\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "P8N job or owned cleanup",
						uuid = "9b05b2e5-1401-8774-8083-5b33a6e999f9",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/AutoSim",
			name = "P8N Gorgon - DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "8054c647-bde3-76df-8ffb-ddf245841ca4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos",
			name = "Mitigations",
			uuid = "091487d2-5a9e-88b8-98f1-1f76eefddcde",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"12474bfd-f063-49b3-ba22-4b067c4843a9",
								true,
							},
							
							{
								"fdc3504f-be84-49e7-ad71-9c571941f61a",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "c170ed2a-a02e-316c-8c6b-9c564ad13ba7",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7559,
						conditions = 
						{
							
							{
								"12474bfd-f063-49b3-ba22-4b067c4843a9",
								true,
							},
							
							{
								"fdc3504f-be84-49e7-ad71-9c571941f61a",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Surecast (ignore weave rules)",
						uuid = "ec07ef8e-1c6d-3f68-b2bd-0742301d158b",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1087 and eventArgs.entityContentID == 11399 and eventArgs.spellID == 30976 and (p.job == 6 or p.job == 7 or p.job == 24 or p.job == 25 or p.job == 26 or p.job == 27 or p.job == 28 or p.job == 33 or p.job == 35 or p.job == 40 or p.job == 42)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "fdc3504f-be84-49e7-ad71-9c571941f61a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "12474bfd-f063-49b3-ba22-4b067c4843a9",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/Mitigations",
			eventType = 2,
			name = "P8N Blazing Footfalls - Surecast (casters and healers)",
			timeout = 1.5,
			uuid = "59e6e485-2631-198c-9b01-cddf9b1168a6",
			version = 2,
		},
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
								"c8a6e112-7c14-4c9b-818f-5d13d53d969c",
								true,
							},
							
							{
								"48048838-2e04-16b0-9ad3-1a2dae8fd0a7",
								true,
							},
						},
						gVar = "ACR_TensorRequiem4_Hotbar_ArmsLength",
						uuid = "e41610a6-6e20-7f65-9152-bd18bdc8f0b4",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7548,
						conditions = 
						{
							
							{
								"c8a6e112-7c14-4c9b-818f-5d13d53d969c",
								true,
							},
							
							{
								"48048838-2e04-16b0-9ad3-1a2dae8fd0a7",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Arm's Length (ignore weave rules)",
						uuid = "e36a6e19-daba-181e-88cc-b7b9a43aee95",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1087 and eventArgs.entityContentID == 11399 and eventArgs.spellID == 30976\n    and (p.job == 1 or p.job == 2 or p.job == 3 or p.job == 4 or p.job == 5\n        or p.job == 19 or p.job == 20 or p.job == 21 or p.job == 22 or p.job == 23\n        or p.job == 29 or p.job == 30 or p.job == 31 or p.job == 32 or p.job == 34\n        or p.job == 37 or p.job == 38 or p.job == 39 or p.job == 41)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "48048838-2e04-16b0-9ad3-1a2dae8fd0a7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1087,
						name = "Map 1087",
						uuid = "c8a6e112-7c14-4c9b-818f-5d13d53d969c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Abyssos: The Eighth Circle/Hephaistos/Mitigations",
			eventType = 2,
			name = "P8N Blazing Footfalls - Arm's Length (physical jobs)",
			timeout = 1.5,
			uuid = "92cf52f9-6079-d9d4-b796-8e0e2e829b0b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker",
			name = "Anabaseios: The Ninth Circle",
			uuid = "2c37a0d9-18e5-2f13-9516-308122473954",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Anabaseios: The Ninth Circle",
			name = "Kokytos",
			uuid = "1930a1db-03b8-9bc3-9e2e-a918cc5cdf01",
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
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[33077]='Comet Impact',[33160]='Ecliptic Meteor',[33094]='Touchdown',[33080]='Beastly Roar'}) do\n bl[id]={label=label,source='Normal Raids Reactions'}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9adc6004-baf4-77e8-92f0-5ede5cbcbba8",
								true,
							},
							
							{
								"084b8b4a-cd6b-0e69-ac4f-f35654235ba9",
								true,
							},
						},
						name = "Apply P9N blacklist",
						uuid = "753b2865-b73f-506a-a7af-79cbdbaa864c",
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
						localmapid = 1147,
						name = "P9N map",
						uuid = "9adc6004-baf4-77e8-92f0-5ede5cbcbba8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal want={[33077]='Comet Impact',[33160]='Ecliptic Meteor',[33094]='Touchdown',[33080]='Beastly Roar'}\nfor id,label in pairs(want) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Normal Raids Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "084b8b4a-cd6b-0e69-ac4f-f35654235ba9",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos",
			name = "[Utility] P9N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "692232b4-0b52-2b9e-a88d-60f28f9c2157",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos",
			name = "AutoSim",
			uuid = "82841a0e-1b4e-e1d5-850f-f39b9b90fb51",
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
						actionLua = "local settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"930f6aec-69e3-4c78-b290-ba6e7109b64d",
								true,
							},
							
							{
								"c8a4bcf8-47ba-4aa1-b492-7ff9b9bee7e7",
								true,
							},
							
							{
								"4ea6a5c7-56cb-64cb-97f2-3e4d1965060b",
								true,
							},
						},
						name = "helper setup",
						uuid = "c67533f0-ae03-3a71-9ef8-7d8f58779a9c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1147",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "4ea6a5c7-56cb-64cb-97f2-3e4d1965060b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c8a4bcf8-47ba-4aa1-b492-7ff9b9bee7e7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1147,
						name = "Map 1147",
						uuid = "930f6aec-69e3-4c78-b290-ba6e7109b64d",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/AutoSim",
			eventType = 11,
			name = "P9N helper setup",
			timeout = 30,
			uuid = "8edefdf0-aad9-f099-8ea1-9358c728383f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=1147 then self.used=true return end\ndata.normalRaidsInitialTargets=data.normalRaidsInitialTargets or {}\nlocal states=data.normalRaidsInitialTargets\nlocal state=states['1147_12369'] or {}\nstates['1147_12369']=state\nlocal current=TensorCore.mGetTarget()\nif state.pending then\n if (current and current.id==state.pending) or Now()-state.requestedAt>=1500 then state.pending=nil end\n self.used=true\n return\nend\nif player.incombat or state.done then self.used=true return end\nlocal boss,nearest=nil,35*35\nfor _,c in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=12369}) or {}) do\n if c.alive and c.targetable and c.attackable and c.pos then\n  local dx,dy,dz=c.pos.x-player.pos.x,c.pos.y-player.pos.y,c.pos.z-player.pos.z\n  local dist=dx*dx+dy*dy+dz*dz\n  if dist<=nearest then boss,nearest=c,dist end\n end\nend\nif not boss then self.used=true return end\nstate.done=true\nif not (current and current.alive and current.targetable and current.attackable) then\n state.pending=boss.id\n state.requestedAt=Now()\n Player:SetTarget(boss.id)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b39fc0f4-ba16-19a2-bdf8-87fbe647d474",
								true,
							},
							
							{
								"8ffb19a3-d0ae-bbd6-93bd-116bbd2c576c",
								true,
							},
						},
						name = "select Kokytos at encounter start",
						uuid = "b301e144-864a-66eb-a714-4522f3cbdc1a",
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
						conditionLua = "local player=TensorCore.mGetPlayer()\nif not player or player.localmapid~=1147 then return false end\nlocal states=data.normalRaidsInitialTargets\nlocal state=states and states['1147_12369']\nreturn (state~=nil and state.pending~=nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "8ffb19a3-d0ae-bbd6-93bd-116bbd2c576c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "b39fc0f4-ba16-19a2-bdf8-87fbe647d474",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/AutoSim",
			name = "P9N select Kokytos at encounter start",
			throttleTime = 500,
			uuid = "0c91480c-036c-3914-9ff2-4ada2aac0cc1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local api=TensorCore.API.TensorACR\nlocal ok,elapsed=pcall(api.getAutoSimTime)\nif ok and type(elapsed)=='number' and elapsed>=0 and elapsed<=60 then\n api.setAutoSimKillTime(343)\n api.clearAutoSimUncertainty()\n api.addAutoSimUncertainty(0,30)\n api.clearAutoSimPhases('FullDowntime')\n data.p9nForecastSet=true\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1441c72f-e390-46b3-ae32-0eb467ab72e5",
								true,
							},
							
							{
								"7008c965-a833-31e0-8ca3-a9864142901d",
								true,
							},
							
							{
								"17df1bd9-1ed0-d7d7-aa65-0bdd994d24d9",
								true,
							},
						},
						name = "AutoSim baseline",
						uuid = "ffd932b6-07e2-3f98-a279-09f06a5ae09c",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1147 and eventArgs.entityContentID==12369 and eventArgs.spellID==33046 and not data.p9nForecastSet",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "7008c965-a833-31e0-8ca3-a9864142901d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "17df1bd9-1ed0-d7d7-aa65-0bdd994d24d9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1147,
						name = "Map 1147",
						uuid = "1441c72f-e390-46b3-ae32-0eb467ab72e5",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/AutoSim",
			eventType = 3,
			name = "P9N AutoSim baseline",
			uuid = "cb3508cd-f96d-bb7b-8429-e517d21b0a31",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos",
			name = "Draws",
			uuid = "5a66db8e-0c87-7f85-92ea-cf07637835e9",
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
						actionLua = "local e=eventArgs\nlocal id=e.spellID\nlocal ms=(e.channelTimeMax or 0)*1000\nlocal src=TensorCore.mGetEntity(e.entityID)\nif not src or not src.pos then self.used=true return end\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal x,y,z=src.pos.x,src.pos.y,src.pos.z\ndata.p9n=data.p9n or {comets={},broken={}}\nlocal s=data.p9n\nif id>=33095 and id<=33098 then\n -- Swinging Kick follows the in/out 2.8 s later (BossMod Combination); front for 33095/33096, rear for 33097/33098\n local h=src.pos.h+((id>=33097) and math.pi or 0)\n red:addTimedCone(ms+2800,x,y,z,40,math.pi,h,0,false,true)\nelseif id==33077 then\n -- Comet Impact: proximity damage, BossMod 15y falloff\n s.comets[e.entityID]=true;s.broken[e.entityID]=nil\n red:addTimedCircle(ms,x,y,z,15,0,false,true)\nelseif id==33094 then\n -- Touchdown: proximity from the centre, BossMod shows it in the last 5 s\n red:addTimedCircle(5000,100,y,100,15,math.max(0,ms-5000),false,true)\nelseif id==33083 then\n -- Ecliptic Meteor: hide behind the comet that did not break\n local safe=TensorCore.getStaticDrawer(0x8033FF33,2)\n local n=0\n for cid in pairs(s.comets) do\n  local c=TensorCore.mGetEntity(cid)\n  if c and c.pos and not s.broken[cid] then\n   local h=TensorCore.getHeadingToTarget({x=100,y=c.pos.y,z=100},c.pos)\n   safe:addTimedRect(ms+2000,c.pos.x+math.sin(h)*2.4,c.pos.y,c.pos.z+math.cos(h)*2.4,8,4,h,0,false,true)\n   n=n+1\n  end\n end\n if n>0 then TensorCore.addAlertText(4000,'HIDE BEHIND THE COMET',1,2,true,75) end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1ea93f41-d754-4d08-9099-56646f8d05af",
								true,
							},
							
							{
								"6425ada7-2175-8be3-b2a8-77d0d11692f2",
								true,
							},
						},
						name = "Draw",
						uuid = "e7235572-a2bb-5f09-b981-ca0dea53e1cd",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1147 then return false end\nlocal id=eventArgs.spellID\nreturn (id>=33095 and id<=33098) or id==33077 or id==33094 or id==33083",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "6425ada7-2175-8be3-b2a8-77d0d11692f2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1147,
						name = "Map 1147",
						uuid = "1ea93f41-d754-4d08-9099-56646f8d05af",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/Draws",
			eventType = 3,
			name = "P9N cast draws (kick, comets, touchdown, meteor)",
			uuid = "24e0fbbe-eecd-14c8-81c9-936cacdcde33",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.p9n=data.p9n or {comets={},broken={}}\ndata.p9n.broken[eventArgs.entityID]=true\nself.used=true",
						conditions = 
						{
							
							{
								"2841a551-a84d-6ba1-b9c1-14388a530985",
								true,
							},
							
							{
								"5278ec18-19a9-9006-b08c-bf4e5bfb256c",
								true,
							},
						},
						name = "Mark comet broken",
						uuid = "8e9db79a-c79d-a403-97ba-816bb09a7671",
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
						localmapid = 1147,
						name = "P9N map",
						uuid = "2841a551-a84d-6ba1-b9c1-14388a530985",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==12372 and eventArgs.index==14 and eventArgs.newAnimID==116",
						dequeueIfLuaFalse = true,
						name = "Comet overlay change",
						uuid = "5278ec18-19a9-9006-b08c-bf4e5bfb256c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/Draws",
			eventType = 23,
			name = "P9N capture breaking comets",
			uuid = "1e6d4858-25a2-84be-ba40-e0cb15dcdc7f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "TensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(20000,eventArgs.x,eventArgs.y,eventArgs.z,6,0,false,true)\nself.used=true",
						conditions = 
						{
							
							{
								"de2b4d7d-3150-7d08-b881-9dbc94f7effd",
								true,
							},
							
							{
								"dc2fe91e-524b-9100-955d-1c784c787c80",
								true,
							},
						},
						name = "Draw puddle",
						uuid = "58925674-b9ef-da75-9ad9-5bdf5fd5c25e",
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
						localmapid = 1147,
						name = "P9N map",
						uuid = "de2b4d7d-3150-7d08-b881-9dbc94f7effd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==2013313",
						dequeueIfLuaFalse = true,
						name = "Charybdis puddle",
						uuid = "dc2fe91e-524b-9100-955d-1c784c787c80",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/Draws",
			eventType = 29,
			name = "P9N Charybdis puddles",
			uuid = "bf13b81a-79a6-f608-b054-642304dc99b0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "TensorCore.getStaticDrawer(0x603333FF,2):addTimedCircleOnEnt(7000,eventArgs.newTargetID,15,0,false,true)\nTensorCore.addAlertText(4000,'STRETCH TETHER - OUT OF RED',1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"6573f937-ef04-73b1-9f00-5aa54aad463c",
								true,
							},
							
							{
								"0317c73a-f171-9491-8dc2-0f8793773924",
								true,
							},
						},
						name = "Stretch hint",
						uuid = "7d66282c-f693-2202-bd84-fe59c7fe4ea4",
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
						localmapid = 1147,
						name = "P9N map",
						uuid = "6573f937-ef04-73b1-9f00-5aa54aad463c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and eventArgs.sourceEntityID==p.id and eventArgs.newTetherID==57 and eventArgs.newTargetContentID==12369",
						dequeueIfLuaFalse = true,
						name = "My tether too close",
						uuid = "0317c73a-f171-9491-8dc2-0f8793773924",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/Draws",
			eventType = 15,
			name = "P9N Gluttonous Rampage - stretch tether",
			uuid = "e825de12-52db-6e86-8954-b16a1afdbf1b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos",
			name = "Mitigations",
			uuid = "1d5639ab-25a5-e744-93ed-0988a4251718",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"55a0a9d7-c351-4d2b-9644-51053845d034",
								true,
							},
							
							{
								"0431bb70-7ff9-56c8-b759-f71af29e9c35",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "c08a5562-c8df-ae96-8834-3c0465d154b7",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7559,
						conditions = 
						{
							
							{
								"55a0a9d7-c351-4d2b-9644-51053845d034",
								true,
							},
							
							{
								"0431bb70-7ff9-56c8-b759-f71af29e9c35",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Surecast (ignore weave rules)",
						uuid = "1c93fe30-2e13-ccff-a6e4-c7dd3fa3c356",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1147 and eventArgs.entityContentID==12369 and eventArgs.spellID==33064 and (p.job==6 or p.job==7 or p.job==24 or p.job==25 or p.job==26 or p.job==27 or p.job==28 or p.job==33 or p.job==35 or p.job==40 or p.job==42)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "0431bb70-7ff9-56c8-b759-f71af29e9c35",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1147,
						name = "Map 1147",
						uuid = "55a0a9d7-c351-4d2b-9644-51053845d034",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/Mitigations",
			eventType = 2,
			name = "P9N Archaic Rockbreaker - Surecast (casters and healers)",
			timeout = 1.5,
			uuid = "6cb9db09-5283-973f-89b6-9bfdc7448270",
			version = 2,
		},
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
								"5bae2558-6643-45a2-8bcb-24afde25b996",
								true,
							},
							
							{
								"a383e551-72c5-c7f3-828b-47da3eaf6320",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "dcc44e3d-e0a8-af9e-bd78-2789084a2858",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7559,
						conditions = 
						{
							
							{
								"5bae2558-6643-45a2-8bcb-24afde25b996",
								true,
							},
							
							{
								"a383e551-72c5-c7f3-828b-47da3eaf6320",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Surecast (ignore weave rules)",
						uuid = "9a27562a-c0ac-942a-acf0-ed2648e7f0fd",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1147 and eventArgs.entityContentID==12369 and eventArgs.spellID==33080 and (p.job==6 or p.job==7 or p.job==24 or p.job==25 or p.job==26 or p.job==27 or p.job==28 or p.job==33 or p.job==35 or p.job==40 or p.job==42)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "a383e551-72c5-c7f3-828b-47da3eaf6320",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1147,
						name = "Map 1147",
						uuid = "5bae2558-6643-45a2-8bcb-24afde25b996",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Anabaseios: The Ninth Circle/Kokytos/Mitigations",
			eventType = 3,
			name = "P9N Beastly Roar - Surecast (casters and healers)",
			timeout = 3,
			uuid = "c36fcad8-c084-1009-aab4-7698f422c352",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker",
			name = "Asphodelos: The Second Circle",
			uuid = "a02870cb-ee34-b055-bbee-20596adcae6a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Asphodelos: The Second Circle",
			name = "Hippokampos",
			uuid = "e4ed1565-86b1-bdc8-a29b-9595190fbdcb",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos",
			name = "AutoSim",
			uuid = "a84aa34d-398b-54ef-b262-030921a01b0e",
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
						actionLua = "gStartCombat=false\nlocal s=AnyoneCore and AnyoneCore.Settings\nif s then\n if s.DutyHelper then s.DutyHelper.enabled=false end\n if s.PrepullHelper then s.PrepullHelper.enabled=false end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"a3cec1be-8534-4a7b-a275-02df2f4be4f3",
								true,
							},
							
							{
								"dc18dbd6-7c2c-77c3-a417-f63a0a1c74b7",
								true,
							},
							
							{
								"bd4d2b1e-3a25-9ed1-a3c6-d56aa9f3be61",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "b27db62a-78d8-40fa-b3f1-59025b1c6c28",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1004",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "bd4d2b1e-3a25-9ed1-a3c6-d56aa9f3be61",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "dc18dbd6-7c2c-77c3-a417-f63a0a1c74b7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1004,
						name = "Map 1004",
						uuid = "a3cec1be-8534-4a7b-a275-02df2f4be4f3",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos/AutoSim",
			eventType = 11,
			name = "P2N helper setup",
			timeout = 30,
			uuid = "67092028-d8e3-82ef-81a7-91ca6863b2fb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nif not data.p2nPick then return end\ngStartCombat=false\nPlayer:SetTarget(data.p2nPick)\ndata.p2nTargeted=true",
						conditions = 
						{
							
							{
								"235f6ca8-1298-2927-b115-e02fa38ba7eb",
								true,
							},
							
							{
								"844956d1-18e9-6307-afc4-199836ef4d10",
								true,
							},
						},
						name = "Select boss once",
						uuid = "642ac078-4f84-e1c9-a021-90cf30b2fb42",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1004 or not p.alive or p.incombat or data.p2nTargeted then return false end\nlocal t=TensorCore.mGetTarget()\nif t and t.alive and t.targetable and t.attackable then return false end\nfor _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=10348}) or {}) do\n if b.alive and b.targetable and b.attackable and b.pos and TensorCore.getDistance2d(p.pos,b.pos)<=45 then data.p2nPick=b.id return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Boss not yet selected",
						uuid = "844956d1-18e9-6307-afc4-199836ef4d10",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "235f6ca8-1298-2927-b115-e02fa38ba7eb",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos/AutoSim",
			name = "P2N select Hippokampos at encounter start",
			throttleTime = 500,
			uuid = "68bfd45e-72f1-a811-ad95-8868ef6f9fd3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal api=TensorCore.API.TensorACR\nlocal ok,t=pcall(api.getAutoSimTime)\nif ok and type(t)=='number' and t>=0 and t<=60 and not data.normalRaidForecastSet then\n api.setAutoSimKillTime(254)\n api.clearAutoSimUncertainty()\n api.addAutoSimUncertainty(0,30)\n api.clearAutoSimPhases('FullDowntime')\n data.normalRaidForecastSet=true\nend",
						conditions = 
						{
							
							{
								"3b116a00-de2a-465e-a275-17d6ad2c8f97",
								true,
							},
							
							{
								"5a568fb6-c7b0-e569-9004-f462b3bdf564",
								true,
							},
							
							{
								"d989847b-e03c-2fd7-8df8-d0864d1ba3a5",
								true,
							},
						},
						name = "Set kill time",
						uuid = "24312a6f-f84e-4b56-8e9d-e65ecb59b32d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.localmapid==1004 and eventArgs.spellID==26639 and not data.normalRaidForecastSet",
						dequeueIfLuaFalse = true,
						name = "Opening Murky Depths",
						uuid = "d989847b-e03c-2fd7-8df8-d0864d1ba3a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5a568fb6-c7b0-e569-9004-f462b3bdf564",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1004,
						name = "Map 1004",
						uuid = "3b116a00-de2a-465e-a275-17d6ad2c8f97",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos/AutoSim",
			eventType = 3,
			name = "P2N AutoSim baseline",
			uuid = "7f86e355-13df-af0a-a8e4-bcfa169ecac7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos",
			name = "Draws",
			uuid = "2fb166da-40e3-15b8-8be5-7cfff3bd86a9",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal id=e.aoeID\nlocal red=TensorCore.getMoogleFlatDrawer()\nif id==26615 or id==26616 or id==26617 then\n -- Spoken/Winged Cataract: the half the head faces\n red:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.pi,e.heading)\nelseif id==26621 or id==26630 then\n red:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading)\nelseif id==26638 then\n TensorCore.getStaticDrawer(0x5033FF33):addTimedCircleOnEnt(ms,e.targetAttach,6)\nelseif id==26633 then\n red:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength)\nelse\n red:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength)\nend",
						conditions = 
						{
							
							{
								"99758640-b65d-4af3-8290-9a2804471ab6",
								true,
							},
							
							{
								"ec1b6daf-e8ae-2f10-aa02-cf37b5c7a415",
								true,
							},
						},
						name = "Draw attack",
						uuid = "fe0f55bb-2911-8554-b32d-2b6490ddc9cb",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1004 then return false end\nlocal ids={[26615]=1,[26616]=1,[26617]=1,[26621]=1,[26630]=1,[26637]=1,[26633]=1,[26638]=1}\nreturn ids[eventArgs.aoeID]==1",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "ec1b6daf-e8ae-2f10-aa02-cf37b5c7a415",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1004,
						name = "Map 1004",
						uuid = "99758640-b65d-4af3-8290-9a2804471ab6",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos/Draws",
			eventType = 18,
			name = "P2N hazard draws",
			uuid = "8a9d8b15-998c-90b3-aa47-f517e3393cd8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal id=eventArgs.spellID\nlocal text=id==26614 and 'Get on a raised platform' or (id==26634 and 'Stack up' or 'Coherence: tank takes tether, others stack in front')\nTensorCore.addAlertText(4000,text,1,2,true,75)",
						conditions = 
						{
							
							{
								"8092dd7d-3fa0-41c2-b7ed-d763e05d5d56",
								true,
							},
							
							{
								"4292ea88-648b-db58-ae08-dc8545b3ac0e",
								true,
							},
						},
						name = "Callout",
						uuid = "19a4a66c-6094-752f-b45b-069ede55f68d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1004 then return false end\nlocal id=eventArgs.spellID\nreturn id==26614 or id==26634 or id==26625",
						dequeueIfLuaFalse = true,
						name = "Called cast",
						uuid = "4292ea88-648b-db58-ae08-dc8545b3ac0e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1004,
						name = "Map 1004",
						uuid = "8092dd7d-3fa0-41c2-b7ed-d763e05d5d56",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos/Draws",
			eventType = 3,
			name = "P2N mechanic callouts",
			uuid = "98ea9670-9419-6925-b0b0-e729eee4ac21",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos",
			name = "Mitigations",
			uuid = "09d2132f-851f-5ad4-912c-255b719b72bd",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"59368626-a75c-4ce8-9445-a2f216d64144",
								true,
							},
							
							{
								"2b61679a-dff6-4449-a851-bf5cf470825c",
								true,
							},
							
							{
								"425a9362-a208-5734-b06c-6af9dde960e1",
								true,
							},
							
							{
								"659865c0-18d5-383b-9b49-da8e4995895b",
								true,
							},
						},
						gVar = "ACR_TensorViper4_Hotbar_ArmsLength",
						uuid = "8995ba89-afba-555b-9923-b3e0dc316429",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1004 and eventArgs.spellID==26631)",
						dequeueIfLuaFalse = true,
						name = "Shockwave cast",
						uuid = "2b61679a-dff6-4449-a851-bf5cf470825c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and not (TensorCore.isCaster(p) or TensorCore.isHealer(p)))",
						dequeueIfLuaFalse = true,
						name = "Physical job",
						uuid = "425a9362-a208-5734-b06c-6af9dde960e1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive then return false end\n-- Time left comes from the caster's own cast bar.\nlocal caster=TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast=caster and caster.castinginfo\nif not cast or cast.channelingid~=eventArgs.spellID then return false end\nlocal left=(eventArgs.channelTimeMax-cast.channeltime)*1000\nreturn left<=3500 and left>=500\n",
						name = "About to hit",
						uuid = "659865c0-18d5-383b-9b49-da8e4995895b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1004,
						name = "Map 1004",
						uuid = "59368626-a75c-4ce8-9445-a2f216d64144",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos/Mitigations",
			eventType = 3,
			name = "P2N Shockwave - Arm's Length (physical jobs)",
			timeout = 8,
			uuid = "a588d38a-94cf-1ee9-8849-71653098b079",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[26639]='Murky Depths',[26614]='Sewage Deluge',[26631]='Shockwave'}) do\n bl[id]={label=label,source='Normal Raids Reactions'}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ec7971d9-1bd8-a3ca-93ee-63f3ce697800",
								true,
							},
							
							{
								"17fcaf6d-d2ea-d065-b90e-5c89670dc175",
								true,
							},
						},
						name = "Apply P2N blacklist",
						uuid = "f645d765-3273-87f2-aef0-e68c563097e8",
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
						localmapid = 1004,
						name = "P2N map",
						uuid = "ec7971d9-1bd8-a3ca-93ee-63f3ce697800",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[26639]='Murky Depths',[26614]='Sewage Deluge',[26631]='Shockwave'}) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Normal Raids Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "17fcaf6d-d2ea-d065-b90e-5c89670dc175",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Asphodelos: The Second Circle/Hippokampos",
			name = "[Utility] P2N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "f2707129-4d78-ff15-b787-a9eec28e36c2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Dawntrail",
			uuid = "c8612280-10f4-3998-9158-9a59ff0e79d9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Light-heavyweight M1",
			uuid = "0866f7a7-567d-d9ba-8b9e-e45ae459c156",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M1",
			name = "Black Cat",
			uuid = "caa44684-b056-2629-a2d4-02890789541d",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M1/Black Cat",
			name = "Draws",
			uuid = "a7128b5d-cf77-a946-9970-4b250f21e38e",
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
						actionLua = "\nlocal labels = {[37651]=\"Watch the floor tiles\", [37655]=\"Stay clear of the landing tile\", [37696]=\"Raidwide\", [37706]=\"Tankbuster\"}\nlocal actor = TensorCore.mGetEntity(eventArgs.entityID)\nlocal pos = actor and actor.pos\nlocal ms = math.floor(eventArgs.channelTimeMax * 1000)\nif pos and ms > 0 then\n    AnyoneCore.addTimedWorldText(ms, labels[eventArgs.spellID], {x=pos.x,y=pos.y+3,z=pos.z}, 0xFFFFFFFF, true, 1.15)\n    AnyoneCore.addWorldTextCountdown(ms, {x=pos.x,y=pos.y+2,z=pos.z}, 0xFFFFFFFF, true, 1.2)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"b5f11bce-d7ae-d6e6-9b2b-9debc19e2591",
								true,
							},
							
							{
								"a8c0d56c-c74a-8fbc-b803-0eb5b4146bf4",
								true,
							},
						},
						name = "M1N mechanic countdowns",
						uuid = "d51ce7ae-ec27-b5f1-b55a-6e8cd910e5a3",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1225 and (eventArgs.spellID == 37651 or eventArgs.spellID == 37655 or eventArgs.spellID == 37696 or eventArgs.spellID == 37706)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1225,
						name = "Map 1225",
						uuid = "b5f11bce-d7ae-d6e6-9b2b-9debc19e2591",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mechanic ID",
						spellIDList = 
						{
							37651,
							37655,
							37696,
							37706,
						},
						uuid = "a8c0d56c-c74a-8fbc-b803-0eb5b4146bf4",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M1/Black Cat/Draws",
			eventType = 3,
			name = "M1N mechanic countdowns",
			uuid = "333d1486-4ecc-a666-9e57-315b47e68550",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M1/Black Cat",
			name = "AutoSim",
			uuid = "779f5a12-9139-006f-bbd1-0bcabeca47b2",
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
						actionLua = "local helper = AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.DutyHelper\nif helper then helper.enabled = false end\nself.used = true",
						conditions = 
						{
							
							{
								"04610baf-1127-4111-b4eb-0dec6e234242",
								true,
							},
							
							{
								"cd793f05-fd3f-4914-842a-ea08844e7993",
								true,
							},
							
							{
								"a0690372-0f48-e0dc-9f04-be45bb856aec",
								true,
							},
						},
						name = "M1N disable Duty Helper",
						uuid = "ef9b9985-de96-ac61-8d50-72eaad1a4df2",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1225 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "a0690372-0f48-e0dc-9f04-be45bb856aec",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "cd793f05-fd3f-4914-842a-ea08844e7993",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1225,
						name = "Map 1225",
						uuid = "04610baf-1127-4111-b4eb-0dec6e234242",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M1/Black Cat/AutoSim",
			eventType = 11,
			name = "M1N disable Duty Helper",
			timeout = 30,
			uuid = "e5ac72ab-2eca-52ea-a5fd-09d80f323e24",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1225 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1225_12686\"] or {}\nstates[\"1225_12686\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Black Cat\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=12686}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"2b949145-548d-4985-bac1-f784a092388a",
								true,
							},
							
							{
								"58f4da96-9ec2-d314-8c08-33897ed2b818",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "8e514bfd-3702-431c-b7a3-c26e69ffb3b5",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1225 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1225_12686\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "58f4da96-9ec2-d314-8c08-33897ed2b818",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2b949145-548d-4985-bac1-f784a092388a",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M1/Black Cat/AutoSim",
			name = "M1N select boss at encounter start",
			throttleTime = 500,
			uuid = "d77ef117-5d1c-fe96-afeb-0d114af8f14e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(225)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 15)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"21b78dbe-b0c7-4dec-afa6-cc07eb02e0a1",
								true,
							},
							
							{
								"21890f57-017f-4b04-b6f6-d8c1dd893685",
								true,
							},
							
							{
								"d93a364d-b87b-7bd7-a692-047ee65276ae",
								true,
							},
						},
						name = "M1N AutoSim baseline",
						uuid = "0c466d5d-54d4-4e80-a912-47cc5ff2e38e",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1225 and (eventArgs.spellID == 37696 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "d93a364d-b87b-7bd7-a692-047ee65276ae",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "21890f57-017f-4b04-b6f6-d8c1dd893685",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1225,
						name = "Map 1225",
						uuid = "21b78dbe-b0c7-4dec-afa6-cc07eb02e0a1",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M1/Black Cat/AutoSim",
			eventType = 3,
			name = "M1N AutoSim baseline",
			uuid = "0e6a239d-2c2f-c66b-9d82-8f4b484fb63d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Light-heavyweight M2",
			uuid = "9a86fe60-5cb7-ac16-a7c3-9552e880e772",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M2",
			name = "Honey B. Lovely",
			uuid = "a9c808c0-7648-2443-936b-c7e1df5258ec",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely",
			name = "Draws",
			uuid = "56bbeb52-b8cd-d053-b3f4-400ea50a2eac",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[39737]=\"rect\",[39739]=\"rect\",[37230]=\"circle\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"8084f9c1-70f1-ebdd-8caf-61eb3da0216b",
								true,
							},
							
							{
								"ea95204d-4e95-30c9-8c35-fb1249fbc588",
								true,
							},
						},
						name = "M2N hazard draws",
						uuid = "ae4d3e0a-8b9a-d0ac-85e0-33b3ad10742a",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1227 and (eventArgs.aoeID == 39737 or eventArgs.aoeID == 39739 or eventArgs.aoeID == 37230)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1227,
						name = "Map 1227",
						uuid = "8084f9c1-70f1-ebdd-8caf-61eb3da0216b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 39737 or eventArgs.aoeID == 39739 or eventArgs.aoeID == 37230",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "ea95204d-4e95-30c9-8c35-fb1249fbc588",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely/Draws",
			eventType = 18,
			name = "M2N hazard draws",
			uuid = "9b37625f-5be6-6757-beed-bcdb9d0addde",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely",
			name = "AutoSim",
			uuid = "5120e378-5e5e-4960-b04f-16e2f720d316",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"f62c1b37-f656-4ef3-bcd1-205712e6d4ac",
								true,
							},
							
							{
								"cbdd0f1a-0ddf-4c02-959e-96b4d554a960",
								true,
							},
							
							{
								"39513d6e-7c3b-98d8-b04a-506fa2a0c1e2",
								true,
							},
						},
						name = "M2N helper setup",
						uuid = "f4d30ca1-a25d-a5c3-85a6-6d52baf6a056",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1227 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "39513d6e-7c3b-98d8-b04a-506fa2a0c1e2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "cbdd0f1a-0ddf-4c02-959e-96b4d554a960",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1227,
						name = "Map 1227",
						uuid = "f62c1b37-f656-4ef3-bcd1-205712e6d4ac",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely/AutoSim",
			eventType = 11,
			name = "M2N helper setup",
			timeout = 30,
			uuid = "0d417eb1-afde-7628-ac82-4a1379d0a7cb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1227 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1227_12685\"] or {}\nstates[\"1227_12685\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Honey B. Lovely\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=12685}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ab39a371-48cf-4fd8-9232-45bfbca1d8d3",
								true,
							},
							
							{
								"b6cb5f4f-b95a-9b89-9415-c8fe063d6354",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "f3de899f-572d-b546-99bc-3d36ca91334f",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1227 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1227_12685\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "b6cb5f4f-b95a-9b89-9415-c8fe063d6354",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ab39a371-48cf-4fd8-9232-45bfbca1d8d3",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely/AutoSim",
			name = "M2N select boss at encounter start",
			throttleTime = 500,
			uuid = "0f987ce7-183d-f331-a5a6-8c27efc1c0ee",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(245)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 32)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"a6ecb571-9841-4e4f-acbb-78d0507af892",
								true,
							},
							
							{
								"6076d285-65d8-4875-813b-83623036732d",
								true,
							},
							
							{
								"99f1e45d-dd31-1c39-a30f-584eeb85cd52",
								true,
							},
						},
						name = "M2N AutoSim baseline",
						uuid = "0b10c7bd-7781-e943-aebb-b2840530b41d",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1227 and (eventArgs.spellID == 37220 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "99f1e45d-dd31-1c39-a30f-584eeb85cd52",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6076d285-65d8-4875-813b-83623036732d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1227,
						name = "Map 1227",
						uuid = "a6ecb571-9841-4e4f-acbb-78d0507af892",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely/AutoSim",
			eventType = 3,
			name = "M2N AutoSim baseline",
			uuid = "d0dbbad9-2431-6e2c-a5bd-28bca81cadba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "MoogleTelegraphs.Settings.aoeIDUserBlacklist[37220]={label='Call Me Honey',source='Normal Raids Reactions'}\nself.used=true",
						conditions = 
						{
							
							{
								"678699b7-c226-7ff1-a2cf-766cf3a7569a",
								true,
							},
							
							{
								"d63a58dd-deac-86a3-8a77-1542927307cd",
								true,
							},
						},
						name = "Apply M2N blacklist",
						uuid = "e5792f3b-135b-98c2-9e33-299de6c31328",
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
						localmapid = 1227,
						name = "M2N map",
						uuid = "678699b7-c226-7ff1-a2cf-766cf3a7569a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal e=MoogleTelegraphs.Settings.aoeIDUserBlacklist[37220]\nreturn type(e)~='table' or e.label~='Call Me Honey' or e.source~='Normal Raids Reactions'",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "d63a58dd-deac-86a3-8a77-1542927307cd",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M2/Honey B. Lovely",
			name = "[Utility] M2N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "c1e45dc6-22be-9639-a46d-70c49b53eae5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Light-heavyweight M3",
			uuid = "8da230ec-fc78-b914-b9d0-1e02a94ef2af",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M3",
			name = "Brute Bomber",
			uuid = "4ff29d06-297d-c056-95c1-0088fb229179",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M3/Brute Bomber",
			name = "Draws",
			uuid = "67b56a94-42db-d55c-82fe-904a5efb1e3e",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[39638]=\"rect\",[39639]=\"rect\",[37816]=\"circle\",[37817]=\"circle\",[39653]=\"rect\",[39655]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"3b3b06d4-9315-a888-b5a1-12f442315692",
								true,
							},
							
							{
								"b76d54e5-aa43-f74d-9560-3d8d4d4cc249",
								true,
							},
						},
						name = "M3N hazard draws",
						uuid = "818eafd1-d038-d762-90f8-6b99bdc7a467",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1229 and (eventArgs.aoeID == 39638 or eventArgs.aoeID == 39639 or eventArgs.aoeID == 37816 or eventArgs.aoeID == 37817 or eventArgs.aoeID == 39653 or eventArgs.aoeID == 39655)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1229,
						name = "Map 1229",
						uuid = "3b3b06d4-9315-a888-b5a1-12f442315692",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 39638 or eventArgs.aoeID == 39639 or eventArgs.aoeID == 37816 or eventArgs.aoeID == 37817 or eventArgs.aoeID == 39653 or eventArgs.aoeID == 39655",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "b76d54e5-aa43-f74d-9560-3d8d4d4cc249",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M3/Brute Bomber/Draws",
			eventType = 18,
			name = "M3N hazard draws",
			uuid = "22649749-e4cd-22d9-92d7-bb88e6ae5e51",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M3/Brute Bomber",
			name = "AutoSim",
			uuid = "b6cff6f6-cc12-86e5-8374-480caffcac43",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"5eea9ba7-d74e-4915-8bed-401fb92622c5",
								true,
							},
							
							{
								"5f8d5e76-7bd0-4653-bbfa-259c53bf5957",
								true,
							},
							
							{
								"c35a1f3d-4fb4-db7d-9cc7-b4707b4f5e7e",
								true,
							},
						},
						name = "M3N helper setup",
						uuid = "7e1b1034-b22e-54be-92f8-f58b89e1ce99",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1229 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "c35a1f3d-4fb4-db7d-9cc7-b4707b4f5e7e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5f8d5e76-7bd0-4653-bbfa-259c53bf5957",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1229,
						name = "Map 1229",
						uuid = "5eea9ba7-d74e-4915-8bed-401fb92622c5",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M3/Brute Bomber/AutoSim",
			eventType = 11,
			name = "M3N helper setup",
			timeout = 30,
			uuid = "36bbbaec-68c7-4b00-9beb-18aab723229a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1229 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1229_13356\"] or {}\nstates[\"1229_13356\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Brute Bomber\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13356}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"bf5d451d-d3b0-4a53-98bf-2a4030f5fbe7",
								true,
							},
							
							{
								"7d7058ff-c34e-e0a9-95ac-f59550818ab0",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "41018478-c443-c2fa-8344-cc45c17c739c",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1229 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1229_13356\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "7d7058ff-c34e-e0a9-95ac-f59550818ab0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "bf5d451d-d3b0-4a53-98bf-2a4030f5fbe7",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M3/Brute Bomber/AutoSim",
			name = "M3N select boss at encounter start",
			throttleTime = 500,
			uuid = "0cceead6-7e1d-5a18-9a00-a477f0700278",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(217)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 10)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"faddb490-2098-432a-8827-bd682c604cb5",
								true,
							},
							
							{
								"74240187-9cbb-4260-9b67-5d0fd8aa56f6",
								true,
							},
							
							{
								"d197c69d-db91-8d64-9cd5-9ce49892f274",
								true,
							},
						},
						name = "M3N AutoSim baseline",
						uuid = "6e902eeb-32ba-f010-b681-263b03ee763d",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1229 and (eventArgs.spellID == 37846 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "d197c69d-db91-8d64-9cd5-9ce49892f274",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "74240187-9cbb-4260-9b67-5d0fd8aa56f6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1229,
						name = "Map 1229",
						uuid = "faddb490-2098-432a-8827-bd682c604cb5",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M3/Brute Bomber/AutoSim",
			eventType = 3,
			name = "M3N AutoSim baseline",
			uuid = "8ec11585-02a9-effc-8733-d8a34377e050",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Light-heavyweight M4",
			uuid = "28a88079-a0a1-4e67-bfe4-2221531439aa",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M4",
			name = "Wicked Thunder",
			uuid = "4628f2c6-4a10-4b0d-a5ee-9cd23bd313d2",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder",
			name = "Draws",
			uuid = "4b5ddad1-42fb-ea79-a8a1-e6dd58547122",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[36150]=\"rect\",[37574]=\"circle\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"10d1aeb4-a6f5-84c5-81f7-97c61d795409",
								true,
							},
							
							{
								"70123c48-3136-cb09-ba31-3abc0ba378da",
								true,
							},
						},
						name = "M4N hazard draws",
						uuid = "d33f646a-4212-7e80-9498-4bbf97238175",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and (eventArgs.aoeID == 36150 or eventArgs.aoeID == 37574)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "10d1aeb4-a6f5-84c5-81f7-97c61d795409",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 36150 or eventArgs.aoeID == 37574",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "70123c48-3136-cb09-ba31-3abc0ba378da",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 18,
			name = "M4N hazard draws",
			uuid = "73081ee2-adce-3264-ae26-4d5137b7ecd0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\nMoogleTelegraphs.Settings.aoeIDUserBlacklist[37575] = {label=\"Wrath of Zeus\", source=\"Normal Raids Reactions\"}",
						conditions = 
						{
							
							{
								"9c08be9f-84bf-0c2a-803a-b976341d9f42",
								true,
							},
						},
						name = "M4N Wrath of Zeus AoE blacklist",
						uuid = "6e60bb7d-1833-c2e9-b05c-e9b8f1043a3f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and not not (MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist and not MoogleTelegraphs.Settings.aoeIDUserBlacklist[37575])",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "9c08be9f-84bf-0c2a-803a-b976341d9f42",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			name = "M4N Wrath of Zeus AoE blacklist",
			throttleTime = 5000,
			timeout = 1,
			uuid = "93a7689f-2fe7-3d8e-8df1-b14f7089d454",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nif e and e.pos and (math.abs(e.pos.x - 85) < 1 or math.abs(e.pos.x - 115) < 1) then\n    local id = eventArgs.spellID\n    local steps = (id == 37549 or id == 37552) and {9500,8300,7700} or {12000,10900,10200,9500}\n    data.m4nBlast = {x=e.pos.x < 100 and 85 or 115, y=e.pos.y, boss=eventArgs.entityID,\n        steps=steps, queued={}, captured=0, hit=0, expires=Now()+18000}\nend",
						conditions = 
						{
							
							{
								"e76cd07b-8313-c44a-9f02-76529341ebca",
								true,
							},
							
							{
								"d224a637-8e01-296c-9674-da739a9e72c7",
								true,
							},
						},
						name = "M4N blast sequence start",
						uuid = "ec68a52b-6915-4518-9066-d0760f575757",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and (eventArgs.spellID == 37549 or eventArgs.spellID == 37552 or eventArgs.spellID == 39759 or eventArgs.spellID == 39765)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "e76cd07b-8313-c44a-9f02-76529341ebca",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mechanic ID",
						spellIDList = 
						{
							37549,
							37552,
							39759,
							39765,
						},
						uuid = "d224a637-8e01-296c-9674-da739a9e72c7",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 3,
			name = "M4N blast sequence start",
			timeout = 1,
			uuid = "016b3433-7cd3-d037-9c34-bc9d66d20c0f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\nlocal s = data.m4nBlast\nif s and Now() < s.expires and s.captured < #s.steps then\n    s.captured = s.captured + 1\n    s.queued[s.captured] = {north=eventArgs.vfxName == \"m0888_stlp05_c0t1\", deadline=Now()+s.steps[s.captured]+500}\nend",
						conditions = 
						{
							
							{
								"e41096f2-efa2-41bb-b962-eda3ea38f484",
								true,
							},
							
							{
								"a9f4119a-1755-96f9-9b25-eff7ddae6dd2",
								true,
							},
						},
						name = "M4N blast side capture",
						uuid = "161d6b0b-489f-25c2-b87a-f5d263eb8f16",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and not not (data.m4nBlast and eventArgs.primaryEntityID == data.m4nBlast.boss and (eventArgs.vfxName == \"m0888_stlp05_c0t1\" or eventArgs.vfxName == \"m0888_stlp06_c0t1\"))",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "a9f4119a-1755-96f9-9b25-eff7ddae6dd2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "e41096f2-efa2-41bb-b962-eda3ea38f484",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 27,
			name = "M4N blast side capture",
			timeout = 1,
			uuid = "bca71abe-a260-ad19-ae2b-f977ca110f4a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\nlocal id = eventArgs.spellID\nif id == 37547 or id == 37548 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    drawer:addTimedRect(2180, id == 37547 and 95 or 105, 0, 80, 40, 30, 0, 0, false, true)\nelse\n    local s = data.m4nBlast\n    if s and Now() < s.expires then\n        s.hit = s.hit + 1\n        if s.hit >= #s.steps then data.m4nBlast = nil end\n    end\nend",
						conditions = 
						{
							
							{
								"8ebdb35b-109f-424b-8a88-c2ff9054d73b",
								true,
							},
							
							{
								"884e31a0-de84-3d54-a082-28907ca1936f",
								true,
							},
						},
						name = "M4N blast resolution and Stampeding Thunder preview",
						uuid = "c1390d66-d0af-159e-bff7-3a5f2a8d273f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and eventArgs.entityContentID == 13057 and (eventArgs.spellID == 37547 or eventArgs.spellID == 37548 or eventArgs.spellID == 20032 or eventArgs.spellID == 37550 or eventArgs.spellID == 37551 or eventArgs.spellID == 39852 or eventArgs.spellID == 39870)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "884e31a0-de84-3d54-a082-28907ca1936f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "8ebdb35b-109f-424b-8a88-c2ff9054d73b",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 2,
			name = "M4N blast resolution and Stampeding Thunder preview",
			timeout = 1,
			uuid = "93c8a229-d89b-7581-9f34-c16027aac339",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\nlocal s = data.m4nBlast\nlocal now = Now()\nif not s or now >= s.expires or not Argus2 then return end\nlocal hit = s.queued[s.hit + 1]\nif not hit or now >= hit.deadline then return end\nlocal channel = Argus2.getNextUnusedChannel(true)\nif channel == nil then return end\nlocal f = Argus2.RenderFlags\nlocal terrain = f.FLAG_WARP_TERRAIN\nlocal color = 0x5500FF00\nArgus.addRectFilled(s.x,s.y,80,40,10,0,color,nil,nil,nil,nil,nil,nil,false,terrain+f.FLAG_OCCLUSION_BASE,channel)\nArgus.addRectFilled(s.x,s.y,100,40,10,hit.north and math.pi or 0,0,nil,nil,nil,nil,nil,nil,false,terrain+f.FLAG_OCCLUDE,channel)",
						conditions = 
						{
							
							{
								"e3eaed46-58b3-191a-afcd-b530987ed249",
								true,
							},
							
							{
								"60c6a332-2c65-001c-adf8-2e13947f4f88",
								true,
							},
						},
						name = "M4N blast subtractive safe floor",
						uuid = "37d7bb04-be9f-7382-b05a-9e82d17c9f53",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and not not data.m4nBlast",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "60c6a332-2c65-001c-adf8-2e13947f4f88",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "e3eaed46-58b3-191a-afcd-b530987ed249",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 12,
			name = "M4N blast subtractive safe floor",
			timeout = 1,
			uuid = "d2513faa-06d1-39d8-bbd2-e5a4e3d35028",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\ndata.m4nBlast = nil",
						conditions = 
						{
							
							{
								"8fc3d198-e877-01dc-b4a6-8b2c65568fe2",
								true,
							},
						},
						name = "M4N blast reset on wipe",
						uuid = "aa88982f-1b73-a78c-8461-ae783ef1fe6f",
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
						conditionLua = "return not not (data and data.m4nBlast)",
						dequeueIfLuaFalse = true,
						name = "M4N blast active",
						uuid = "8fc3d198-e877-01dc-b4a6-8b2c65568fe2",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 9,
			name = "M4N blast reset on wipe",
			timeout = 1,
			uuid = "10b93ee5-980c-1a72-9311-c80522bb20e3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used = true\ndata.m4nBlast = nil",
						conditions = 
						{
							
							{
								"9b018cb7-77b6-bd85-a66d-c8a6b1671329",
								true,
							},
						},
						name = "M4N blast reset on map change",
						uuid = "009ad894-db4f-1f36-93ff-8f2e6fbee8f1",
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
						conditionLua = "return not not (data and data.m4nBlast)",
						dequeueIfLuaFalse = true,
						name = "M4N blast active",
						uuid = "9b018cb7-77b6-bd85-a66d-c8a6b1671329",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/Draws",
			eventType = 11,
			name = "M4N blast reset on map change",
			timeout = 1,
			uuid = "0e0af518-19a3-db8f-852c-22e323b4083d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder",
			name = "AutoSim",
			uuid = "9500ad32-897f-4e64-a78a-3f131b2fe9b9",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"f4389506-6cb8-47c5-ae60-2231a2a86928",
								true,
							},
							
							{
								"961c12ca-a7fe-48dd-b04b-af4961bb248c",
								true,
							},
							
							{
								"09c5241a-3939-263b-a116-647e7605f3e4",
								true,
							},
						},
						name = "M4N helper setup",
						uuid = "afc3b9af-f759-03d8-ba6e-6523af92a542",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "09c5241a-3939-263b-a116-647e7605f3e4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "961c12ca-a7fe-48dd-b04b-af4961bb248c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "f4389506-6cb8-47c5-ae60-2231a2a86928",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/AutoSim",
			eventType = 11,
			name = "M4N helper setup",
			timeout = 30,
			uuid = "1a5965db-f090-8992-a5ab-05f66d6d477c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1231 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1231_13057\"] or {}\nstates[\"1231_13057\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Wicked Thunder\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13057}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"765f6a40-6c7e-4bf3-b115-6b1f63604036",
								true,
							},
							
							{
								"8381e75e-6bee-71f4-ba98-d7fe8f9514b8",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "88fc249e-5770-1e24-a1f8-700fa597e8a5",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1231 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1231_13057\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "8381e75e-6bee-71f4-ba98-d7fe8f9514b8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "765f6a40-6c7e-4bf3-b115-6b1f63604036",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/AutoSim",
			name = "M4N select boss at encounter start",
			throttleTime = 500,
			uuid = "899ece07-f294-73f2-9cb6-90a6382be9fd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(246)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 12)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"06219062-caab-4e1b-8355-451f0a735b76",
								true,
							},
							
							{
								"e7d05b92-a394-457c-b6a0-52b198796119",
								true,
							},
							
							{
								"eff66c21-0050-b93a-ae31-48532d3d2c30",
								true,
							},
						},
						name = "M4N AutoSim baseline",
						uuid = "8b0b712a-19e7-ec33-a2f4-17d59d5ee88c",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1231 and (eventArgs.spellID == 37575 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "eff66c21-0050-b93a-ae31-48532d3d2c30",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e7d05b92-a394-457c-b6a0-52b198796119",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1231,
						name = "Map 1231",
						uuid = "06219062-caab-4e1b-8355-451f0a735b76",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Light-heavyweight M4/Wicked Thunder/AutoSim",
			eventType = 3,
			name = "M4N AutoSim baseline",
			uuid = "eb0d91c5-5996-df63-a5ab-17529fd4d13a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Cruiserweight M1",
			uuid = "6469e0f9-25fa-ede9-8701-8d4ed56a1d51",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M1",
			name = "Dancing Green",
			uuid = "f678fe73-53df-8472-8cc0-eea9341e024f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M1/Dancing Green",
			name = "Draws",
			uuid = "f81e96eb-fddb-4953-8c6f-0c5cdd62081d",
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
						actionLua = "\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nlocal p = e and e.pos\nlocal ms = math.floor(eventArgs.channelTimeMax * 1000)\nif p and ms > 0 then\n    AnyoneCore.addWorldTextCountdown(ms, {x=p.x,y=p.y+2,z=p.z}, 0xFFFFFFFF, true, 1.2)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"78dd4213-ee33-0361-bb99-4c5992dc98c9",
								true,
							},
							
							{
								"6daa6549-ccaf-4079-a441-ddae69313cf6",
								true,
							},
						},
						name = "M5N Twist countdown",
						uuid = "33edc814-c214-1752-a7eb-fe441a83c706",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1256 and (eventArgs.spellID == 42701 or eventArgs.spellID == 42706)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1256,
						name = "Map 1256",
						uuid = "78dd4213-ee33-0361-bb99-4c5992dc98c9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mechanic ID",
						spellIDList = 
						{
							42701,
							42706,
						},
						uuid = "6daa6549-ccaf-4079-a441-ddae69313cf6",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M1/Dancing Green/Draws",
			eventType = 3,
			name = "M5N Twist countdown",
			uuid = "01247a18-12b3-533a-b575-45cab3ec4395",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M1/Dancing Green",
			name = "AutoSim",
			uuid = "e199d761-070f-d3c2-b7d5-3302afe67e53",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"831909ae-a537-4acb-991a-01b804dae13a",
								true,
							},
							
							{
								"9c2facef-e610-467c-a8ed-83b88de5b2b9",
								true,
							},
							
							{
								"e59172c3-4cee-f7fd-be05-5a6e4ddc9355",
								true,
							},
						},
						name = "M5N helper setup",
						uuid = "63ac26fd-b98d-5b27-869b-feb596973775",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1256 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "e59172c3-4cee-f7fd-be05-5a6e4ddc9355",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9c2facef-e610-467c-a8ed-83b88de5b2b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1256,
						name = "Map 1256",
						uuid = "831909ae-a537-4acb-991a-01b804dae13a",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M1/Dancing Green/AutoSim",
			eventType = 11,
			name = "M5N helper setup",
			timeout = 30,
			uuid = "00f1f154-4507-fbae-aa6c-fe93fd91fa67",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1256 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1256_13778\"] or {}\nstates[\"1256_13778\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Dancing Green\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13778}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"e32605b6-7e32-46b7-ad7c-9df57222d852",
								true,
							},
							
							{
								"df70ae46-0ac7-3ebf-aaab-58b8499a4131",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "ceda27ed-c4ad-467f-af17-46d551d41089",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1256 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1256_13778\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "df70ae46-0ac7-3ebf-aaab-58b8499a4131",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e32605b6-7e32-46b7-ad7c-9df57222d852",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M1/Dancing Green/AutoSim",
			name = "M5N select boss at encounter start",
			throttleTime = 500,
			uuid = "2c31db8f-a81f-5ec6-bb22-9f70d67763a5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(330)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 12)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"b272584b-5634-4a56-ae8d-6d63cd198ebb",
								true,
							},
							
							{
								"5adce60c-9de7-47e8-8f89-23ba6ca9a349",
								true,
							},
							
							{
								"4bec75cf-e704-53c1-9efa-5751e5c528e9",
								true,
							},
						},
						name = "M5N AutoSim baseline",
						uuid = "1f85f8ae-4cdb-b417-8a0d-77075d7ae835",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1256 and (eventArgs.spellID == 42701 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "4bec75cf-e704-53c1-9efa-5751e5c528e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5adce60c-9de7-47e8-8f89-23ba6ca9a349",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1256,
						name = "Map 1256",
						uuid = "b272584b-5634-4a56-ae8d-6d63cd198ebb",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M1/Dancing Green/AutoSim",
			eventType = 3,
			name = "M5N AutoSim baseline",
			uuid = "fbeafa5b-b887-f23d-b731-db311f0a0519",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Cruiserweight M2",
			uuid = "f6b5c993-81e5-b9d0-8355-7ba17a20285b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M2",
			name = "Sugar Riot",
			uuid = "70cf553e-b2d6-ffa6-95e5-ee82224b4511",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M2/Sugar Riot",
			name = "Draws",
			uuid = "a682730d-7c3a-9780-a3a9-64d8f17b3cfd",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[42581]=\"circle\",[42583]=\"circle\",[42585]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"fb61f943-8469-52e8-93e6-c47031e66b9c",
								true,
							},
							
							{
								"4b6c6273-6688-a0af-8465-d8c04ecbdef8",
								true,
							},
						},
						name = "M6N hazard draws",
						uuid = "bbbaf530-63d9-d861-a0c3-a46b1f09cf49",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1258 and (eventArgs.aoeID == 42581 or eventArgs.aoeID == 42583 or eventArgs.aoeID == 42585)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1258,
						name = "Map 1258",
						uuid = "fb61f943-8469-52e8-93e6-c47031e66b9c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 42581 or eventArgs.aoeID == 42583 or eventArgs.aoeID == 42585",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "4b6c6273-6688-a0af-8465-d8c04ecbdef8",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M2/Sugar Riot/Draws",
			eventType = 18,
			name = "M6N hazard draws",
			uuid = "8265debd-0ef5-a290-bd82-67dd239212c5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M2/Sugar Riot",
			name = "AutoSim",
			uuid = "18fac517-5f57-e9a1-b560-ef743ae3c411",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"28bbf871-beb3-40eb-b53c-5eff9d0b3097",
								true,
							},
							
							{
								"2586d74f-9dbc-4bf3-b760-514709209851",
								true,
							},
							
							{
								"19e55fa0-1fd5-d051-ba1f-dde967da4977",
								true,
							},
						},
						name = "M6N helper setup",
						uuid = "4a23f256-a619-aa85-98c6-76d3061ea50c",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1258 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "19e55fa0-1fd5-d051-ba1f-dde967da4977",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2586d74f-9dbc-4bf3-b760-514709209851",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1258,
						name = "Map 1258",
						uuid = "28bbf871-beb3-40eb-b53c-5eff9d0b3097",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M2/Sugar Riot/AutoSim",
			eventType = 11,
			name = "M6N helper setup",
			timeout = 30,
			uuid = "514080bc-d642-4de3-a6ef-dbcfc0d1badc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1258 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1258_13822\"] or {}\nstates[\"1258_13822\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Sugar Riot\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13822}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"fd7afa45-5991-47d3-971e-46dde84e6099",
								true,
							},
							
							{
								"64804af1-fd90-ee04-a25c-72acec7b2a39",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "a7156cfb-c5af-c53a-8b1c-2399c4da1cca",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1258 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1258_13822\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "64804af1-fd90-ee04-a25c-72acec7b2a39",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "fd7afa45-5991-47d3-971e-46dde84e6099",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M2/Sugar Riot/AutoSim",
			name = "M6N select boss at encounter start",
			throttleTime = 500,
			uuid = "4cc158b4-244b-cab3-9ad2-71db1a6fe969",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(324)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 12)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"f085c124-9495-4d8a-9ec1-9d390aa40453",
								true,
							},
							
							{
								"59944afa-2c5a-4306-8612-363e5352ca9d",
								true,
							},
							
							{
								"f54e3c3d-c28a-6dfe-bdff-c2cfb20e1819",
								true,
							},
						},
						name = "M6N AutoSim baseline",
						uuid = "7745d2be-4c8e-cd81-ba25-88198ab88005",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1258 and (eventArgs.spellID == 42607 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "f54e3c3d-c28a-6dfe-bdff-c2cfb20e1819",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "59944afa-2c5a-4306-8612-363e5352ca9d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1258,
						name = "Map 1258",
						uuid = "f085c124-9495-4d8a-9ec1-9d390aa40453",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M2/Sugar Riot/AutoSim",
			eventType = 3,
			name = "M6N AutoSim baseline",
			uuid = "59955718-a538-bb14-92bf-18b8419928e8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Cruiserweight M3",
			uuid = "f830d6a5-d719-de07-ac60-5233a37bc710",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M3",
			name = "Brute Abombinator",
			uuid = "5afc0b16-99d6-1d9f-a934-5ca4cf6c1dee",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M3/Brute Abombinator",
			name = "Draws",
			uuid = "5bfd0e35-b8c9-43be-80ba-31f48ec458f2",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[42282]=\"circle\",[42283]=\"circle\",[42285]=\"circle\",[43339]=\"rect\",[42309]=\"circle\",[42324]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"c7c8fe14-921b-eb84-abc9-b8b8a8a71aa0",
								true,
							},
							
							{
								"724cacf5-95bb-5a5a-aa99-99c0f9d4d888",
								true,
							},
						},
						name = "M7N hazard draws",
						uuid = "4aa5efee-4eb8-d62e-99d1-8d481f2af4be",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1260 and (eventArgs.aoeID == 42282 or eventArgs.aoeID == 42283 or eventArgs.aoeID == 42285 or eventArgs.aoeID == 43339 or eventArgs.aoeID == 42309 or eventArgs.aoeID == 42324)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1260,
						name = "Map 1260",
						uuid = "c7c8fe14-921b-eb84-abc9-b8b8a8a71aa0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 42282 or eventArgs.aoeID == 42283 or eventArgs.aoeID == 42285 or eventArgs.aoeID == 43339 or eventArgs.aoeID == 42309 or eventArgs.aoeID == 42324",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "724cacf5-95bb-5a5a-aa99-99c0f9d4d888",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M3/Brute Abombinator/Draws",
			eventType = 18,
			name = "M7N hazard draws",
			uuid = "1eb441f3-6493-0754-87ac-cf7c0ce2e802",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M3/Brute Abombinator",
			name = "AutoSim",
			uuid = "8619d27d-52e6-7695-946c-5b97f559a742",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"d3fd5478-f33c-4477-a89f-ffab2ccb09b2",
								true,
							},
							
							{
								"82a46c0b-742f-41d5-a875-c73dc60fb395",
								true,
							},
							
							{
								"dc7b355d-b14c-34de-827c-974540adb86c",
								true,
							},
						},
						name = "M7N helper setup",
						uuid = "00306631-7ee3-8852-8ebc-fa6bb2ca1d3f",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1260 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "dc7b355d-b14c-34de-827c-974540adb86c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "82a46c0b-742f-41d5-a875-c73dc60fb395",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1260,
						name = "Map 1260",
						uuid = "d3fd5478-f33c-4477-a89f-ffab2ccb09b2",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M3/Brute Abombinator/AutoSim",
			eventType = 11,
			name = "M7N helper setup",
			timeout = 30,
			uuid = "22b49193-8aa6-0e5f-86f9-5d910574ff12",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1260 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1260_13756\"] or {}\nstates[\"1260_13756\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Brute Abombinator\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13756}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"163bb7e9-bf30-40a6-bf9f-224cadd56e2e",
								true,
							},
							
							{
								"ff1c9bfd-f07e-72aa-87f3-fb5e66898c20",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "bcee9b7b-f86d-9f4c-b6fe-2ee52986f3af",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1260 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1260_13756\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "ff1c9bfd-f07e-72aa-87f3-fb5e66898c20",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "163bb7e9-bf30-40a6-bf9f-224cadd56e2e",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M3/Brute Abombinator/AutoSim",
			name = "M7N select boss at encounter start",
			throttleTime = 500,
			uuid = "587d8afe-f1e6-1800-ad87-1f76fe0448d9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(355)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 25)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {{125.1,140.5},{249.2,264.6}}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    -- The boss stays untargetable after landing. Only the forced flight and\n    -- landing portions lock the player's actions.\n    api.clearAutoSimPhases(\"Stun\")\n    local transitionLocks = {\n        {126.1, 130.8}, -- Neo Bombarian Special\n        {250.3, 259.4}, -- Powerslam\n    }\n    for _, window in ipairs(transitionLocks) do\n        api.addAutoSimPhase(\"Stun\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"852e489c-5f97-4771-a5ca-22c576dc3421",
								true,
							},
							
							{
								"d3afb02b-d46c-439d-99da-99b8d0466f11",
								true,
							},
							
							{
								"00a648dd-7176-7869-b7b6-75475698ca4a",
								true,
							},
						},
						name = "M7N AutoSim baseline",
						uuid = "6d1fd9c6-fe56-1af1-92cc-4c22173bd3c6",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1260 and (eventArgs.spellID == 42264 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "00a648dd-7176-7869-b7b6-75475698ca4a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d3afb02b-d46c-439d-99da-99b8d0466f11",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1260,
						name = "Map 1260",
						uuid = "852e489c-5f97-4771-a5ca-22c576dc3421",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M3/Brute Abombinator/AutoSim",
			eventType = 3,
			name = "M7N AutoSim baseline",
			uuid = "fe4e9256-07f1-1fe4-99b3-0c21222a5d2e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Cruiserweight M4",
			uuid = "5a4d744c-6e52-ee19-86ad-584b0a6fa611",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M4",
			name = "Howling Blade",
			uuid = "721b0851-3407-7fcd-a41e-df66fbb3f5de",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M4/Howling Blade",
			name = "Draws",
			uuid = "cdb09d2c-279a-6b49-8b80-a6823faa8347",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[43393]=\"rect\",[41893]=\"rect\",[41895]=\"rect\",[41844]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"5741234d-31a6-decd-ac78-12fabfd120a3",
								true,
							},
							
							{
								"aa808216-5aa3-85cb-ba44-5bf5b9ed5065",
								true,
							},
						},
						name = "M8N hazard draws",
						uuid = "8d81d840-5de1-1507-aaaf-fde643723517",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1262 and (eventArgs.aoeID == 43393 or eventArgs.aoeID == 41893 or eventArgs.aoeID == 41895 or eventArgs.aoeID == 41844)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1262,
						name = "Map 1262",
						uuid = "5741234d-31a6-decd-ac78-12fabfd120a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 43393 or eventArgs.aoeID == 41893 or eventArgs.aoeID == 41895 or eventArgs.aoeID == 41844",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "aa808216-5aa3-85cb-ba44-5bf5b9ed5065",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M4/Howling Blade/Draws",
			eventType = 18,
			name = "M8N hazard draws",
			uuid = "8844e335-4dd3-c192-b48a-213296802083",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Cruiserweight M4/Howling Blade",
			name = "AutoSim",
			uuid = "9238e03d-a59a-7a22-81e2-18deb459fdde",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ab13db5a-a0e2-4260-86ab-430e71ff7edc",
								true,
							},
							
							{
								"4bdf1d16-cc3e-49fa-b8fd-5c16ee587c1d",
								true,
							},
							
							{
								"bb3b4d40-c42e-4649-ba2f-099ce7336b5c",
								true,
							},
						},
						name = "M8N helper setup",
						uuid = "9fc5a4eb-dd92-be94-9fc0-88868fd35022",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1262 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "bb3b4d40-c42e-4649-ba2f-099ce7336b5c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "4bdf1d16-cc3e-49fa-b8fd-5c16ee587c1d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1262,
						name = "Map 1262",
						uuid = "ab13db5a-a0e2-4260-86ab-430e71ff7edc",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M4/Howling Blade/AutoSim",
			eventType = 11,
			name = "M8N helper setup",
			timeout = 30,
			uuid = "3a46770f-3db7-bbab-a76a-2bd03b84d7ad",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1262 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1262_13843\"] or {}\nstates[\"1262_13843\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Howling Blade\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13843}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"53aab2ca-0192-4698-99c4-7a9ee404edd3",
								true,
							},
							
							{
								"67a26f44-58e7-1890-bd89-2767416b9e75",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "23396b4f-505b-bd0f-98ab-b9f94f3f8d53",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1262 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1262_13843\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "67a26f44-58e7-1890-bd89-2767416b9e75",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "53aab2ca-0192-4698-99c4-7a9ee404edd3",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M4/Howling Blade/AutoSim",
			name = "M8N select boss at encounter start",
			throttleTime = 500,
			uuid = "0390bd8e-c700-ed08-9ddc-1d08861a53b2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(348)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 13)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {{108.5,115.8},{190,213.5},{329.8,336.7}}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"3cf8cc60-9f58-41a7-8428-52a66fbcb7f3",
								true,
							},
							
							{
								"d9c5d9f8-4aaf-4882-8a0f-5ebba0fc4195",
								true,
							},
							
							{
								"6bdfa5fa-8d33-1eaf-a36c-596cc800eaaa",
								true,
							},
						},
						name = "M8N AutoSim baseline",
						uuid = "4179a759-ae8e-bb24-b22f-195c42f56c38",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1262 and (eventArgs.spellID == 41870 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "6bdfa5fa-8d33-1eaf-a36c-596cc800eaaa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d9c5d9f8-4aaf-4882-8a0f-5ebba0fc4195",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1262,
						name = "Map 1262",
						uuid = "3cf8cc60-9f58-41a7-8428-52a66fbcb7f3",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Cruiserweight M4/Howling Blade/AutoSim",
			eventType = 3,
			name = "M8N AutoSim baseline",
			uuid = "83cef189-1ddc-5aee-bf17-a5dc221f67da",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Heavyweight M1",
			uuid = "65d1ac9b-12dd-8841-a1b4-af10ec710969",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M1",
			name = "Vamp Fatale",
			uuid = "38eb593a-39a1-f3ee-a47e-fe4e3dd67a88",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale",
			name = "Draws",
			uuid = "b1789ce4-a5e6-b943-898c-8631557a020c",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[45899]=\"circle\",[45901]=\"circle\",[45877]=\"rect\",[45878]=\"rect\",[45879]=\"rect\",[45880]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"35222737-b68c-aedc-a494-617443696b66",
								true,
							},
							
							{
								"57a9b3ef-a596-fd89-baad-762e7fc3fb5c",
								true,
							},
						},
						name = "M9N hazard draws",
						uuid = "e526b426-9ce0-5dee-8009-a39e42d98828",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1320 and (eventArgs.aoeID == 45899 or eventArgs.aoeID == 45901 or eventArgs.aoeID == 45877 or eventArgs.aoeID == 45878 or eventArgs.aoeID == 45879 or eventArgs.aoeID == 45880)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1320,
						name = "Map 1320",
						uuid = "35222737-b68c-aedc-a494-617443696b66",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 45899 or eventArgs.aoeID == 45901 or eventArgs.aoeID == 45877 or eventArgs.aoeID == 45878 or eventArgs.aoeID == 45879 or eventArgs.aoeID == 45880",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "57a9b3ef-a596-fd89-baad-762e7fc3fb5c",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/Draws",
			eventType = 18,
			name = "M9N hazard draws",
			uuid = "37d33128-3ff6-f166-9c29-0cbc0d4f03e6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale",
			name = "AutoSim",
			uuid = "3a1a5787-8f4f-8580-a6c6-6406e81419eb",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"239d7a13-d2fa-47ec-aca6-31141d54bbb5",
								true,
							},
							
							{
								"067616f8-494e-4dfd-97da-fe1f6c1503df",
								true,
							},
							
							{
								"31a21662-ad2d-9f06-be41-4c60637f38d1",
								true,
							},
						},
						name = "M9N helper setup",
						uuid = "787a53f5-b07e-2d78-8d30-669275e1a3dd",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1320 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "31a21662-ad2d-9f06-be41-4c60637f38d1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "067616f8-494e-4dfd-97da-fe1f6c1503df",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1320,
						name = "Map 1320",
						uuid = "239d7a13-d2fa-47ec-aca6-31141d54bbb5",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/AutoSim",
			eventType = 11,
			name = "M9N helper setup",
			timeout = 30,
			uuid = "e89dcf48-a39c-196a-ba27-cc80b9e72d19",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1320 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1320_14300\"] or {}\nstates[\"1320_14300\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Vamp Fatale\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=14300}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"2ff57b98-3e39-4fec-b1cb-a84c5f0b339c",
								true,
							},
							
							{
								"d98ba5cf-e25f-8b27-9a3c-52c577a8183a",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "8ad72d95-2562-5116-958c-e916993bea02",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1320 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1320_14300\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "d98ba5cf-e25f-8b27-9a3c-52c577a8183a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2ff57b98-3e39-4fec-b1cb-a84c5f0b339c",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/AutoSim",
			name = "M9N select boss at encounter start",
			throttleTime = 500,
			uuid = "4f4426fc-ac22-9702-b466-6929dcb96437",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(384)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 12)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"a4dd176c-58e9-4925-b2dc-0f0e907caa4d",
								true,
							},
							
							{
								"11f84204-83a4-4590-a6b4-0ce2e0d78235",
								true,
							},
							
							{
								"6d7da67a-8a4b-e15a-870a-aa29394f0620",
								true,
							},
						},
						name = "M9N AutoSim baseline",
						uuid = "450e20cf-d91c-0884-8693-d7ef3cbb9a3b",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1320 and (eventArgs.spellID == 45921 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "6d7da67a-8a4b-e15a-870a-aa29394f0620",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "11f84204-83a4-4590-a6b4-0ce2e0d78235",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1320,
						name = "Map 1320",
						uuid = "a4dd176c-58e9-4925-b2dc-0f0e907caa4d",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/AutoSim",
			eventType = 3,
			name = "M9N AutoSim baseline",
			uuid = "05799e76-671c-9256-82ff-3d647c51b418",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p then self.used = true; return end\nlocal s = NormalRaidsM9NDotState\nlocal eligible = p.localmapid == 1320 and (p.job == 23 or p.job == 39) and (not s or s.job == p.job)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif s and not eligible then\n    -- left the duty or changed job: put the previous entry settings back\n    if s.entry then\n        s.entry.enabled = s.existed and s.enabled or false\n        s.entry.allowIfTarget = s.allowIfTarget\n        s.entry.allowSmartDoT = s.allowSmartDoT\n    end\n    NormalRaidsM9NDotState = nil\n    d(\"[M9N DoTs] Restored prior Flail blacklist settings\")\nelseif eligible and not s then\n    -- recorded before the attempt so an unsupported ACR is not retried every update\n    NormalRaidsM9NDotState = {job=p.job}\n    local api = TensorCore.API.TensorACR\n    local supported, found = pcall(api.getBlacklistEntry, 14302)\n    if supported then\n        local ok, e = pcall(api.addBlacklistEntry, 14302, \"Fatal Flail\")\n        if ok and e then\n            NormalRaidsM9NDotState = {job=p.job, entry=e, existed=found==true, enabled=e.enabled, allowIfTarget=e.allowIfTarget, allowSmartDoT=e.allowSmartDoT}\n            e.enabled = true\n            e.allowIfTarget = false\n            e.allowSmartDoT = false\n            d(\"[M9N DoTs] Fatal Flail blacklisted for BRD/RPR including current target and Smart DoT\")\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"b28227d2-cc26-44a4-8013-31d8fe443061",
								true,
							},
						},
						uuid = "41a026fd-7bac-48f7-af62-effbf9992624",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal s = NormalRaidsM9NDotState\nlocal eligible = p.localmapid == 1320 and (p.job == 23 or p.job == 39) and (not s or s.job == p.job)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif NormalRaidsM9NDotState then return not eligible end\nreturn eligible",
						dequeueIfLuaFalse = true,
						uuid = "b28227d2-cc26-44a4-8013-31d8fe443061",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/AutoSim",
			execute = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1320 or (p.job~=23 and p.job~=39) or NormalRaidsM9NDotState then return end\nlocal api=TensorCore.API.TensorACR\nlocal existed=api.getBlacklistEntry(14302)==true\nlocal e=api.addBlacklistEntry(14302,\"Fatal Flail\")\nNormalRaidsM9NDotState={job=p.job,entry=e,existed=existed,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\ne.enabled=true; e.allowIfTarget=false; e.allowSmartDoT=false\nd(\"[M9N DoTs] Fatal Flail blacklisted for BRD/RPR including current target and Smart DoT\")\nself.used=true",
			name = "M9N BRD/RPR - blacklist Fatal Flail DoTs",
			throttleTime = 1000,
			uuid = "a9b9e0b0-2095-45d9-887c-4b8730d113a8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\nlocal s=NormalRaidsM9NDotState\nif not s then return end\nlocal p=TensorCore.mGetPlayer()\nif p and p.localmapid==1320 then return end\nif s.entry then\n    s.entry.enabled=s.existed and s.enabled or false\n    s.entry.allowIfTarget=s.allowIfTarget; s.entry.allowSmartDoT=s.allowSmartDoT\n    d(\"[M9N DoTs] Restored prior Flail blacklist settings\")\nend\nNormalRaidsM9NDotState=nil\nself.used=true\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"99cee1ac-ba6d-41e8-a760-dc9e829094af",
								true,
							},
						},
						name = "M9N BRD/RPR - restore Flail blacklist on leaving",
						uuid = "d45af4f0-04b6-4210-a8bc-463fda86e25d",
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
						conditionLua = "return NormalRaidsM9NDotState~=nil",
						dequeueIfLuaFalse = true,
						name = "Owned Flail blacklist",
						uuid = "99cee1ac-ba6d-41e8-a760-dc9e829094af",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/AutoSim",
			eventType = 11,
			execute = "local s=NormalRaidsM9NDotState\nif not s then return end\nlocal p=TensorCore.mGetPlayer()\nif p and p.localmapid==1320 then return end\nif s.entry then\n    s.entry.enabled=s.existed and s.enabled or false\n    s.entry.allowIfTarget=s.allowIfTarget; s.entry.allowSmartDoT=s.allowSmartDoT\n    d(\"[M9N DoTs] Restored prior Flail blacklist settings\")\nend\nNormalRaidsM9NDotState=nil\nself.used=true",
			name = "M9N BRD/RPR - restore Flail blacklist on leaving",
			uuid = "79f5ee25-51f8-b679-9530-01e051a8f5bd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\nlocal cid=eventArgs.entityContentID\nif cid~=14301 and cid~=14300 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1320 then return end\nif cid==14301 and not eventArgs.isTargetable then data.m9nCoffinReturnPending=true; return end\nif not eventArgs.isTargetable or (cid==14300 and not data.m9nCoffinReturnPending) then return end\nlocal intended=TensorCore.mGetEntity(eventArgs.entityID)\nlocal current=TensorCore.mGetTarget()\nlocal prefix=\"[M9N targeting] \"\nif not intended or not intended.alive or not intended.targetable or not intended.attackable then\n d(prefix..\"blocked: unavailable; intended=\"..tostring(eventArgs.entityID)..\" current=\"..tostring(current and current.id)..\" contentID=\"..tostring(cid)); return\nend\nif cid==14301 then data.m9nCoffinReturnPending=true end\nif current and current.id==intended.id then\n d(prefix..\"already selected=\"..tostring(intended.id))\nelse\n d(prefix..\"request intended=\"..tostring(intended.id)..\" current=\"..tostring(current and current.id)..\" contentID=\"..tostring(cid)..\" inCombat=\"..tostring(p.incombat))\n Player:SetTarget(intended.id)\n local after=TensorCore.mGetTarget()\n d(prefix..\"after request intended=\"..tostring(intended.id)..\" current=\"..tostring(after and after.id)..\" confirmed=\"..tostring(after~=nil and after.id==intended.id))\nend\nif cid==14300 then data.m9nCoffinReturnPending=nil end\nself.used=true\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"eff02323-5980-4296-b66c-2ca855a295e0",
								true,
							},
							
							{
								"3a611def-7916-4f92-af90-32f61041b0c7",
								true,
							},
							
							{
								"fa5a212b-cd69-416e-8a5b-1da0d96004c1",
								true,
							},
						},
						name = "M9N target Coffinmaker and returning boss",
						uuid = "ca8daa66-dc4e-49fb-b7b3-3f02cf2165cd",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1320 then return false end\nreturn eventArgs.entityContentID==14301 or eventArgs.entityContentID==14300",
						dequeueIfLuaFalse = true,
						name = "Coffinmaker or boss",
						uuid = "fa5a212b-cd69-416e-8a5b-1da0d96004c1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "3a611def-7916-4f92-af90-32f61041b0c7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1320,
						name = "Map 1320",
						uuid = "eff02323-5980-4296-b66c-2ca855a295e0",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M1/Vamp Fatale/AutoSim",
			eventType = 26,
			execute = "local cid=eventArgs.entityContentID\nif cid~=14301 and cid~=14300 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1320 then return end\nif cid==14301 and not eventArgs.isTargetable then data.m9nCoffinReturnPending=true; return end\nif not eventArgs.isTargetable or (cid==14300 and not data.m9nCoffinReturnPending) then return end\nlocal intended=TensorCore.mGetEntity(eventArgs.entityID)\nlocal current=TensorCore.mGetTarget()\nlocal prefix=\"[M9N targeting] \"\nif not intended or not intended.alive or not intended.targetable or not intended.attackable then\n d(prefix..\"blocked: unavailable; intended=\"..tostring(eventArgs.entityID)..\" current=\"..tostring(current and current.id)..\" contentID=\"..tostring(cid)); return\nend\nif cid==14301 then data.m9nCoffinReturnPending=true end\nif current and current.id==intended.id then\n d(prefix..\"already selected=\"..tostring(intended.id))\nelse\n d(prefix..\"request intended=\"..tostring(intended.id)..\" current=\"..tostring(current and current.id)..\" contentID=\"..tostring(cid)..\" inCombat=\"..tostring(p.incombat))\n Player:SetTarget(intended.id)\n local after=TensorCore.mGetTarget()\n d(prefix..\"after request intended=\"..tostring(intended.id)..\" current=\"..tostring(after and after.id)..\" confirmed=\"..tostring(after~=nil and after.id==intended.id))\nend\nif cid==14300 then data.m9nCoffinReturnPending=nil end\nself.used=true",
			name = "M9N target Coffinmaker and returning boss",
			uuid = "38cff9bd-a613-fcf2-b94b-2944c35c945e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Heavyweight M2",
			uuid = "75a45647-4e98-fc0d-bf49-ee9bd1bc9016",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M2",
			name = "Red Hot & Deep Blue",
			uuid = "d7ff911a-522a-6d4d-be05-a9e087bdf87a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue",
			name = "Draws",
			uuid = "76f54ab6-cf8e-c525-bd49-c14904605b82",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[46483]=\"rect\",[46507]=\"circle\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"19cad8b9-3718-6693-ae36-a53acb795f1f",
								true,
							},
							
							{
								"7d050218-6771-a886-8b46-84cf4aee0115",
								true,
							},
						},
						name = "M10N hazard draws",
						uuid = "a5539779-6691-f0e8-b47c-63379b860b02",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1322 and (eventArgs.aoeID == 46483 or eventArgs.aoeID == 46507)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1322,
						name = "Map 1322",
						uuid = "19cad8b9-3718-6693-ae36-a53acb795f1f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 46483 or eventArgs.aoeID == 46507",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "7d050218-6771-a886-8b46-84cf4aee0115",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/Draws",
			eventType = 18,
			name = "M10N hazard draws",
			uuid = "38e4e636-1137-2f93-9c4f-7f64c58f1bc0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue",
			name = "AutoSim",
			uuid = "19d111d1-85b9-437b-b20a-74f743ff74b3",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"e23472ae-de22-4f9c-be51-83ade5b031ac",
								true,
							},
							
							{
								"ed6a5ad5-0f24-4373-94ec-a89cffea316e",
								true,
							},
							
							{
								"bbf87082-7a7b-7f1f-87fb-8671c59f5162",
								true,
							},
						},
						name = "M10N helper setup",
						uuid = "6e98cff0-da4e-4f62-ab50-3402e23d61d7",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1322 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "bbf87082-7a7b-7f1f-87fb-8671c59f5162",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ed6a5ad5-0f24-4373-94ec-a89cffea316e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1322,
						name = "Map 1322",
						uuid = "e23472ae-de22-4f9c-be51-83ade5b031ac",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/AutoSim",
			eventType = 11,
			name = "M10N helper setup",
			timeout = 30,
			uuid = "45a061f3-b731-2f59-a7c3-574e8f967470",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1322 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1322_14369\"] or {}\nstates[\"1322_14369\"] = state\nlocal current = TensorCore.mGetTarget()\nif state.pending then\n    if (current and current.id == state.pending) or Now() - state.requestedAt >= 1500 then\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\n-- Red Hot (14370) is the attackable boss at the start; Deep Blue (14369) takes over later.\nlocal boss, nearest = nil, 35 * 35\nfor _, contentID in ipairs({14370, 14369}) do\n    for _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=contentID}) or {}) do\n        if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n            local dx = candidate.pos.x - player.pos.x\n            local dy = candidate.pos.y - player.pos.y\n            local dz = candidate.pos.z - player.pos.z\n            local distance = dx*dx + dy*dy + dz*dz\n            if distance <= nearest then\n                boss, nearest = candidate, distance\n            end\n        end\n    end\nend\nif not boss then self.used = true; return end\nstate.done = true\nif not (current and current.alive and current.targetable and current.attackable) then\n    state.pending = boss.id\n    state.requestedAt = Now()\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"144d8527-966b-4406-9b95-fe1be22eb9db",
								true,
							},
							
							{
								"940a961a-abd6-8b55-88a3-bfca295efaf5",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "6cba8f55-d375-e244-8ee0-be0428326f0f",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1322 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1322_14369\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "940a961a-abd6-8b55-88a3-bfca295efaf5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "144d8527-966b-4406-9b95-fe1be22eb9db",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/AutoSim",
			name = "M10N select boss at encounter start",
			throttleTime = 500,
			uuid = "f29df667-d527-e047-8a42-0a3cc4013b5d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(397)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 26)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {{95.5,106.6},{157.3,172.9},{197.7,208.8}}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"32e924ad-9a40-4df8-83c2-853a4121247e",
								true,
							},
							
							{
								"0a6b160f-3802-448e-bb06-a01a7c4288b5",
								true,
							},
							
							{
								"a6400033-dc0a-6b5d-b967-01fe6d8f57dc",
								true,
							},
						},
						name = "M10N AutoSim baseline",
						uuid = "69dc5bc6-155f-8c9f-a6b2-0eadfee710c7",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1322 and (eventArgs.spellID == 46480 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "a6400033-dc0a-6b5d-b967-01fe6d8f57dc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "0a6b160f-3802-448e-bb06-a01a7c4288b5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1322,
						name = "Map 1322",
						uuid = "32e924ad-9a40-4df8-83c2-853a4121247e",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/AutoSim",
			eventType = 3,
			name = "M10N AutoSim baseline",
			uuid = "04096360-c1f1-5c26-931c-f1e69291a36f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p or not p.alive then self.used = true; return end\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nif not boss or not boss.alive or not boss.targetable or not boss.attackable then self.used = true; return end\nlocal cur = TensorCore.mGetTarget()\nif cur and cur.alive and cur.targetable and cur.attackable then self.used = true; return end\nPlayer:SetTarget(boss.id)\nself.used = true",
						conditions = 
						{
							
							{
								"00a6a8a4-a595-4f65-8d07-6bc86f4d0a3b",
								true,
							},
							
							{
								"bfd03cce-3ebf-2082-b46d-7407003be972",
								true,
							},
							
							{
								"dd5eeaec-a247-882e-bd3c-914af668894c",
								true,
							},
						},
						name = "Target the returning boss",
						uuid = "f3c0987b-285d-3d28-825e-e8ffd5d24f86",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1322 and eventArgs.isTargetable == true and (eventArgs.entityContentID == 14369 or eventArgs.entityContentID == 14370)",
						dequeueIfLuaFalse = true,
						name = "Boss became targetable",
						uuid = "dd5eeaec-a247-882e-bd3c-914af668894c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "bfd03cce-3ebf-2082-b46d-7407003be972",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1322,
						name = "Map 1322",
						uuid = "00a6a8a4-a595-4f65-8d07-6bc86f4d0a3b",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/AutoSim",
			eventType = 26,
			name = "M10N re-target boss when it returns",
			uuid = "66b27f76-f492-5f12-9b82-9b860439ebe5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nbl[46466]={label=\"Diver's Dare\",source='Normal Raids Reactions'}\nbl[46467]={label=\"Diver's Dare\",source='Normal Raids Reactions'}\nbl[46462]={label='Firesnaking',source='Normal Raids Reactions'}\nself.used=true",
						conditions = 
						{
							
							{
								"162dce40-f7fc-15e0-9030-2b5632c9f081",
								true,
							},
							
							{
								"11907c4a-36f9-795e-8034-d3003e9d7b19",
								true,
							},
						},
						name = "Apply M10N blacklist",
						uuid = "d5fe9193-1217-acc6-9a3f-3feeef343a83",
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
						localmapid = 1322,
						name = "M10N map",
						uuid = "162dce40-f7fc-15e0-9030-2b5632c9f081",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal want={[46466]=\"Diver's Dare\",[46467]=\"Diver's Dare\",[46462]='Firesnaking'}\nfor id,label in pairs(want) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Normal Raids Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "11907c4a-36f9-795e-8034-d3003e9d7b19",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue",
			name = "[Utility] M10N Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "780ddae7-a944-9b0b-afc9-ecb0c1c9904b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue",
			name = "Mitigations",
			uuid = "3b67b383-b966-a972-97a6-86e86d9ff5da",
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
						actionLua = "data.m10nKB={at=Now()+7000}\nself.used=true",
						conditions = 
						{
							
							{
								"3281b2c4-5cc5-1812-a993-e223b3393643",
								true,
							},
							
							{
								"fec552ed-84d0-6804-8920-51a42d3ce257",
								true,
							},
						},
						name = "track knockback",
						uuid = "cea74979-1c01-e93a-adc5-0ba7ad334879",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1322 and eventArgs.spellID == 46481",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1322,
						name = "Map 1322",
						uuid = "3281b2c4-5cc5-1812-a993-e223b3393643",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 46481,
						name = "Mechanic ID",
						uuid = "fec552ed-84d0-6804-8920-51a42d3ce257",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/Mitigations",
			eventType = 3,
			name = "M10N capture Sick Swell knockback",
			uuid = "198ff32f-274e-78a7-ae81-f1971712b56f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7548,
						conditions = 
						{
							
							{
								"d1ee5ff7-3bdd-7957-a450-be946a04cb7f",
								true,
							},
							
							{
								"67b12447-738f-4bd4-99b9-045b41730948",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Arm's Length",
						uuid = "232cffe7-a77c-5b1e-b0a0-a7d5f759591e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						actionCDValue = 0.5,
						actionID = 7548,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Arm's Length ready",
						uuid = "d1ee5ff7-3bdd-7957-a450-be946a04cb7f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k=data.m10nKB\nif not k then return false end\nlocal left=k.at-Now()\nif left<-500 then data.m10nKB=nil return false end\nlocal p=TensorCore.mGetPlayer()\nif not (p and p.localmapid==1322 and p.alive and left>200 and left<=3000) then return false end\nlocal j=p.job\nreturn j==1 or j==2 or j==3 or j==4 or j==5 or j==19 or j==20 or j==21 or j==22 or j==23 or j==29 or j==30 or j==31 or j==32 or j==34 or j==37 or j==38 or j==39 or j==41",
						dequeueIfLuaFalse = true,
						name = "Knockback within 3 s (physical jobs)",
						uuid = "67b12447-738f-4bd4-99b9-045b41730948",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/Mitigations",
			name = "M10N Sick Swell - Arm's Length (physical jobs)",
			throttleTime = 100,
			uuid = "08533b24-7886-4bcf-a584-04eeca89c106",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7559,
						conditions = 
						{
							
							{
								"2e46f19a-14c2-3ae8-a8ce-fd9e3f9a0fea",
								true,
							},
							
							{
								"8e20f4b2-6f69-cc31-b6d5-44698fd69c8e",
								true,
							},
						},
						ignoreWeaveRules = true,
						name = "Surecast",
						uuid = "454af2e9-efd3-0da2-9142-8c27f41450ca",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						actionCDValue = 0.5,
						actionID = 7559,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Surecast ready",
						uuid = "2e46f19a-14c2-3ae8-a8ce-fd9e3f9a0fea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k=data.m10nKB\nif not k then return false end\nlocal left=k.at-Now()\nif left<-500 then data.m10nKB=nil return false end\nlocal p=TensorCore.mGetPlayer()\nif not (p and p.localmapid==1322 and p.alive and left>200 and left<=3000) then return false end\nlocal j=p.job\nreturn j==6 or j==7 or j==24 or j==25 or j==26 or j==27 or j==28 or j==33 or j==35 or j==40 or j==42",
						dequeueIfLuaFalse = true,
						name = "Knockback within 3 s (casters and healers)",
						uuid = "8e20f4b2-6f69-cc31-b6d5-44698fd69c8e",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M2/Red Hot & Deep Blue/Mitigations",
			name = "M10N Sick Swell - Surecast (casters and healers)",
			throttleTime = 100,
			uuid = "e56bdeea-8755-de82-9935-46ebe971e409",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Heavyweight M3",
			uuid = "b38da771-d8f0-9520-913c-1528cf6c85ce",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M3",
			name = "The Tyrant",
			uuid = "f962e8d8-6a8a-c388-9030-f5be6c5a5e59",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M3/The Tyrant",
			name = "Draws",
			uuid = "b0de460d-ba5f-92eb-bde8-774c4c4deb20",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[46011]=\"circle\",[46026]=\"circle\",[46058]=\"circle\",[46059]=\"rect\",[46064]=\"rect\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"2f1e0c12-6348-d332-95ac-a66dcfa5a08e",
								true,
							},
							
							{
								"1878db1d-5023-e92e-a878-9bd0af1fa066",
								true,
							},
						},
						name = "M11N hazard draws",
						uuid = "83598d33-1bf7-4929-bbf9-0661e0639df3",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1324 and (eventArgs.aoeID == 46011 or eventArgs.aoeID == 46026 or eventArgs.aoeID == 46058 or eventArgs.aoeID == 46059 or eventArgs.aoeID == 46064)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1324,
						name = "Map 1324",
						uuid = "2f1e0c12-6348-d332-95ac-a66dcfa5a08e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 46011 or eventArgs.aoeID == 46026 or eventArgs.aoeID == 46058 or eventArgs.aoeID == 46059 or eventArgs.aoeID == 46064",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "1878db1d-5023-e92e-a878-9bd0af1fa066",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M3/The Tyrant/Draws",
			eventType = 18,
			name = "M11N hazard draws",
			uuid = "8f3598a2-5a74-c70d-a39e-fc7934981968",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M3/The Tyrant",
			name = "AutoSim",
			uuid = "c367b56e-94a1-8e9e-aef3-7091fcf2b9a9",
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
						actionLua = "local settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"9e1e9a3a-b70b-4ae6-85b7-2dd8526c0df4",
								true,
							},
							
							{
								"90326cc9-f4ec-4e16-aae4-0b721d963f62",
								true,
							},
							
							{
								"d5bbcabc-ccf2-6215-83ae-e1498b508e19",
								true,
							},
						},
						name = "M11N helper setup",
						uuid = "10513d09-e184-fc9e-a4c9-034fbdf88366",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1324 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "d5bbcabc-ccf2-6215-83ae-e1498b508e19",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "90326cc9-f4ec-4e16-aae4-0b721d963f62",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1324,
						name = "Map 1324",
						uuid = "9e1e9a3a-b70b-4ae6-85b7-2dd8526c0df4",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M3/The Tyrant/AutoSim",
			eventType = 11,
			name = "M11N helper setup",
			timeout = 30,
			uuid = "299c14e3-b25d-a19b-93d7-ae6c640ab733",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1324 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1324_14305\"] or {}\nstates[\"1324_14305\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] The Tyrant\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=14305}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"e5a75369-71a8-4b54-b19d-390105ae0451",
								true,
							},
							
							{
								"e26e8fa6-46e0-f32e-82f7-d9a6805f2c9f",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "3d111e3f-7ffc-f4c3-8ea4-20c7a6c31b80",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1324 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1324_14305\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "e26e8fa6-46e0-f32e-82f7-d9a6805f2c9f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e5a75369-71a8-4b54-b19d-390105ae0451",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M3/The Tyrant/AutoSim",
			name = "M11N select boss at encounter start",
			throttleTime = 500,
			uuid = "0f59696c-6908-9d4d-bddf-a0a7327cb535",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(462)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 30)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"28f74452-236a-4254-b3ec-e9d7f3d2c98d",
								true,
							},
							
							{
								"9a0f76fd-faa0-40f7-a136-1fd1dbf947e3",
								true,
							},
							
							{
								"1dccd789-d123-90d3-b452-ef0ba78d5b0d",
								true,
							},
						},
						name = "M11N AutoSim baseline",
						uuid = "511d4cb4-e6a4-693f-9f4f-6981f0895ffb",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1324 and (eventArgs.spellID == 46006 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "1dccd789-d123-90d3-b452-ef0ba78d5b0d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9a0f76fd-faa0-40f7-a136-1fd1dbf947e3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1324,
						name = "Map 1324",
						uuid = "28f74452-236a-4254-b3ec-e9d7f3d2c98d",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M3/The Tyrant/AutoSim",
			eventType = 3,
			name = "M11N AutoSim baseline",
			uuid = "ee766799-1b41-0793-8b90-dec275ccf39c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail",
			name = "AAC Heavyweight M4",
			uuid = "eed13023-e750-e5fb-8d0e-0007fe4a0910",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M4",
			name = "Lindwurm",
			uuid = "e33906da-7d58-e1c7-bee9-df1611c1f82e",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm",
			name = "Draws",
			uuid = "94e08ddd-d0c0-0c7a-9769-ee37a349dbfe",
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
						actionLua = "\nlocal e = eventArgs\nlocal shapes = {[46191]=\"circle\",[46202]=\"circle\",[46203]=\"circle\"}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shapes[e.aoeID] == \"circle\" then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    else\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"09dac0ae-8918-2360-8379-bfe3266a541c",
								true,
							},
							
							{
								"271453c6-7c9c-666b-ba8f-983c0ad71656",
								true,
							},
						},
						name = "M12N hazard draws",
						uuid = "33e6a9de-5c30-6522-960b-8d2592dd80f9",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1326 and (eventArgs.aoeID == 46191 or eventArgs.aoeID == 46202 or eventArgs.aoeID == 46203)",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1326,
						name = "Map 1326",
						uuid = "09dac0ae-8918-2360-8379-bfe3266a541c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 46191 or eventArgs.aoeID == 46202 or eventArgs.aoeID == 46203",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "271453c6-7c9c-666b-ba8f-983c0ad71656",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/Draws",
			eventType = 18,
			name = "M12N hazard draws",
			uuid = "56bcdaa8-065b-fa0b-993b-4bbcb725e848",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm",
			name = "AutoSim",
			uuid = "42d6c937-585a-a925-bcf5-59e4ad8e31a1",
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
						actionLua = "local helper = AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.DutyHelper\nif helper then helper.enabled = false end\nself.used = true",
						conditions = 
						{
							
							{
								"e4bc7214-62b6-487f-8be7-7bc6d6d24a90",
								true,
							},
							
							{
								"eb7f84d7-f0a3-4f92-9533-af4a9c10a990",
								true,
							},
							
							{
								"45fb16da-bb2c-9910-a31c-17c2fe2cbcc2",
								true,
							},
						},
						name = "M12N disable Duty Helper",
						uuid = "72839fde-e44e-8453-b9f7-cdba001805b0",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1326 and (true)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "45fb16da-bb2c-9910-a31c-17c2fe2cbcc2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "eb7f84d7-f0a3-4f92-9533-af4a9c10a990",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1326,
						name = "Map 1326",
						uuid = "e4bc7214-62b6-487f-8be7-7bc6d6d24a90",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/AutoSim",
			eventType = 11,
			name = "M12N disable Duty Helper",
			timeout = 30,
			uuid = "ec0511c6-1d70-6a9b-b4f1-42f371be6f53",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1326 then self.used = true; return end\ndata.normalRaidsInitialTargets = data.normalRaidsInitialTargets or {}\nlocal states = data.normalRaidsInitialTargets\nlocal state = states[\"1326_14378\"] or {}\nstates[\"1326_14378\"] = state\nlocal current = TensorCore.mGetTarget()\nlocal label = \"[Normal raids targeting] Lindwurm\"\nif state.pending then\n    if current and current.id == state.pending then\n        d(label .. \" confirmed target=\" .. tostring(current.id))\n        state.pending = nil\n    elseif Now() - state.requestedAt >= 1500 then\n        d(label .. \" request not confirmed; intended=\" .. tostring(state.pending) ..\n            \" current=\" .. tostring(current and current.id))\n        state.pending = nil\n    end\n    self.used = true\n    return\nend\nif player.incombat or state.done then self.used = true; return end\nlocal boss, nearest = nil, 35 * 35\nfor _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=14378}) or {}) do\n    if candidate.alive and candidate.targetable and candidate.attackable and candidate.pos then\n        local dx = candidate.pos.x - player.pos.x\n        local dy = candidate.pos.y - player.pos.y\n        local dz = candidate.pos.z - player.pos.z\n        local distance = dx*dx + dy*dy + dz*dz\n        if distance <= nearest then\n            boss, nearest = candidate, distance\n        end\n    end\nend\nif not boss then\n    if not state.waitLogged then\n        d(label .. \" waiting for an attackable boss within 35 yalms; current=\" ..\n            tostring(current and current.id))\n        state.waitLogged = true\n    end\n    self.used = true\n    return\nend\nstate.done = true\nif current and current.alive and current.targetable and current.attackable then\n    d(label .. \" kept existing target; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current.id))\nelse\n    state.pending = boss.id\n    state.requestedAt = Now()\n    d(label .. \" target request; intended=\" .. tostring(boss.id) ..\n        \" current=\" .. tostring(current and current.id))\n    Player:SetTarget(boss.id)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"574b5a08-9f1e-4c80-8fb0-e18cd7d63027",
								true,
							},
							
							{
								"9ee8bcd8-560b-6a23-892a-14335d925c9b",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "60c0fde4-082d-bd9c-af9c-1e7d6a5866f0",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1326 then return false end\nlocal states = data.normalRaidsInitialTargets\nlocal state = states and states[\"1326_14378\"]\nreturn (state ~= nil and state.pending ~= nil) or (not player.incombat and (not state or not state.done))",
						dequeueIfLuaFalse = true,
						name = "Duty and initial target",
						uuid = "9ee8bcd8-560b-6a23-892a-14335d925c9b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "574b5a08-9f1e-4c80-8fb0-e18cd7d63027",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/AutoSim",
			name = "M12N select boss at encounter start",
			throttleTime = 500,
			uuid = "d5ff200a-698b-92ea-adfd-4ebbb221f5f0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "\nlocal api = TensorCore.API.TensorACR\nlocal ok, elapsed = pcall(api.getAutoSimTime)\nif ok and type(elapsed) == \"number\" and elapsed >= 0 and elapsed <= 60 and not data.normalRaidForecastSet then\n    api.setAutoSimKillTime(453)\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(0, 29)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    local downtime = {{332.2,354.4}}\n    for _, window in ipairs(downtime) do\n        api.addAutoSimPhase(\"FullDowntime\", window[1], window[2], 1)\n    end\n    data.normalRaidForecastSet = true\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"2a131072-eeac-406a-913f-b33024a22b9c",
								true,
							},
							
							{
								"77aa204e-26e3-47f7-afaa-4c390fca54d6",
								true,
							},
							
							{
								"4dae7ad3-1713-57f5-9056-afbc2c3ad205",
								true,
							},
						},
						name = "M12N AutoSim baseline",
						uuid = "af93a09a-203d-0c86-a3f5-98ade6c3bcac",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1326 and (eventArgs.spellID == 46228 and not data.normalRaidForecastSet)",
						dequeueIfLuaFalse = true,
						name = "Duty and mechanic",
						uuid = "4dae7ad3-1713-57f5-9056-afbc2c3ad205",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "77aa204e-26e3-47f7-afaa-4c390fca54d6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1326,
						name = "Map 1326",
						uuid = "2a131072-eeac-406a-913f-b33024a22b9c",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/AutoSim",
			eventType = 3,
			name = "M12N AutoSim baseline",
			uuid = "0461a116-88ac-b390-bc19-5e48398f8da4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p.incombat then\n    data.m12nBurstHold = nil\n    self.used = true\n    return\nend\n\nlocal state = data.m12nBurstHold\nif not state then\n    state = {}\n    data.m12nBurstHold = state\nend\nlocal boss = state.boss and TensorCore.mGetEntity(state.boss)\nif not state.boss then\n    for _, candidate in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=14378}) or {}) do\n        if candidate.targetable and candidate.attackable and candidate.alive then\n            state.boss = candidate.id\n            boss = candidate\n            break\n        end\n    end\nend\nif state.boss and (not boss or not boss.targetable) then\n    state.sawDowntime = true\nelseif boss and boss.targetable and boss.attackable and boss.hp then\n    if state.sawDowntime and boss.hp.percent > 10 then\n        state.phaseTwo = true\n        if state.holding then d(\"[M12N] Phase two targetable. Releasing burst hold.\") end\n        self.used = true\n        return\n    end\n    if boss.hp.percent < 10 then\n        if not state.holding then d(\"[M12N] Lindwurm below 10%. Holding burst for phase two.\") end\n        state.holding = true\n    end\nend\n-- Short holds expire automatically on phase return, wipe, or duty exit.\nif state.holding then\n    local holdUntil = Now() + 700\n    local api = TensorCore.API.TensorACR\n    if p.job == 39 then\n        api.holdActionUntil(24405, holdUntil)\n    elseif p.job == 25 then\n        api.holdActionUntil(3573, holdUntil)\n        api.holdActionUntil(158, holdUntil)\n        api.holdActionUntil(7421, holdUntil)\n        api.holdActionUntil(25797, holdUntil)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"b89825a3-20f8-494d-8610-8e635a7c8cc0",
								true,
							},
							
							{
								"714e0779-bab9-f889-aea4-35d88b095e44",
								true,
							},
						},
						name = "Hold long burst cooldowns",
						uuid = "5e9e9de2-68e5-bf3b-ae70-248fa6d5163c",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nlocal state = data.m12nBurstHold\nreturn p ~= nil and p.localmapid == 1326 and\n    ((p.incombat and (p.job == 39 or p.job == 25)) or state ~= nil) and\n    (not state or not state.phaseTwo or not p.incombat)",
						dequeueIfLuaFalse = true,
						name = "Duty, job and first phase",
						uuid = "714e0779-bab9-f889-aea4-35d88b095e44",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "b89825a3-20f8-494d-8610-8e635a7c8cc0",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/AutoSim",
			name = "M12N - save burst for phase two",
			throttleTime = 250,
			timeout = 1,
			uuid = "d02ebc1f-83c4-11b9-80e4-e8b5585076a0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm",
			name = "Mitigations",
			uuid = "42565250-8c51-0502-af1e-79c386f364e0",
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
						actionLua = "data.m12nGrotesquerieAt = Now()\nself.used = true",
						conditions = 
						{
							
							{
								"7b8c4116-e74b-4c2a-b5be-d909f61b5585",
								true,
							},
							
							{
								"876a31a5-ef07-5e85-bb7b-d33295e2f066",
								true,
							},
						},
						name = "Record Grotesquerie cast",
						uuid = "6669fdbe-bac1-f036-b881-48736920ef4c",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nlocal e = eventArgs\nreturn p ~= nil and p.localmapid == 1326 and e ~= nil and e.entityContentID == 14378 and e.spellID == 46209",
						dequeueIfLuaFalse = true,
						name = "Duty and knockback sequence",
						uuid = "876a31a5-ef07-5e85-bb7b-d33295e2f066",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1326,
						name = "Map 1326",
						uuid = "7b8c4116-e74b-4c2a-b5be-d909f61b5585",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/Mitigations",
			eventType = 3,
			name = "M12N Grotesquerie - track knockback sequence",
			timeout = 2,
			uuid = "6ebf4a5a-f4e3-0ed3-8847-83f5cd2dec53",
			version = 2,
		},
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
								"bb5d493d-2f06-4dc9-90c9-a5dccaf6245a",
								true,
							},
							
							{
								"87375ba9-559f-31dd-967e-532cd1bace26",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Surecast",
						uuid = "c35930a2-8a4f-be50-ad48-028f4ba20fbc",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nlocal e = eventArgs\nreturn p ~= nil and p.localmapid == 1326 and e ~= nil and e.entityContentID == 14378 and e.spellID == 46185 and type(data.m12nGrotesquerieAt) == \"number\" and Now() - data.m12nGrotesquerieAt < 12000",
						dequeueIfLuaFalse = true,
						name = "Duty and knockback sequence",
						uuid = "87375ba9-559f-31dd-967e-532cd1bace26",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1326,
						name = "Map 1326",
						uuid = "bb5d493d-2f06-4dc9-90c9-a5dccaf6245a",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/Mitigations",
			eventType = 3,
			name = "M12N Shockwave - Surecast",
			timeout = 2,
			uuid = "30bac75c-48ce-f12e-b46b-0c7087efd6d7",
			version = 2,
		},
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
								"1db29a42-51d0-4704-b7f3-6b4761d76e6e",
								true,
							},
							
							{
								"d5290af2-d3cb-b7b7-b59c-9811cb70a6a5",
								true,
							},
						},
						gVar = "ACR_TensorViper4_Hotbar_ArmsLength",
						uuid = "c0b25427-65c6-489b-bfef-26db9f9f5ba3",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nlocal e = eventArgs\nreturn p ~= nil and p.localmapid == 1326 and not (TensorCore.isCaster(p) or TensorCore.isHealer(p)) and e ~= nil and e.entityContentID == 14378 and e.spellID == 46185 and type(data.m12nGrotesquerieAt) == \"number\" and Now() - data.m12nGrotesquerieAt < 12000",
						dequeueIfLuaFalse = true,
						name = "Duty and knockback sequence",
						uuid = "d5290af2-d3cb-b7b7-b59c-9811cb70a6a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1326,
						name = "Map 1326",
						uuid = "1db29a42-51d0-4704-b7f3-6b4761d76e6e",
						version = 3,
					},
				},
			},
			displayPath = "Dawntrail/AAC Heavyweight M4/Lindwurm/Mitigations",
			eventType = 3,
			name = "M12N Shockwave - Arm's Length",
			timeout = 2,
			uuid = "1626e028-b9e0-6bde-ad27-f28b16864e2b",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl