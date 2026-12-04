local tbl = 
{
	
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
							actionLua = "local options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=968 or p.incombat then self.used=true;return end\noptions.p2barrier=options.p2barrier or 1\nlocal changed=false\nlocal visible=GUI:Begin(\"LPDU DSR mits\",true,GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n local function choice(key,label,items)\n  local value=GUI:Combo(label,options[key],items)\n  if value~=options[key] then options[key]=value;changed=true end\n end\n choice(\"ranged\",\"Physical ranged plan\",{\"Primary\",\"Secondary\"})\n choice(\"role\",\"Feint / Addle plan\",{\"Primary\",\"Secondary\"})\n choice(\"p2barrier\",\"Magick Barrier P2\",{\"Strength\",\"Ultimate End\"})\n choice(\"barrier\",\"Magick Barrier P7\",{\"Scholar plan\",\"Sage plan\"})\n choice(\"p7\",\"P7 ranged / Dismantle plan\",{\"Default (primary ranged: AM2 + late AM3)\",\"Alternate P7 schedule\"})\n choice(\"minne\",\"Nature's Minne in P5\",{\"Before Wrath\",\"Before Death\"})\n choice(\"improv\",\"Improvisation in P5\",{\"Wrath\",\"Death PlayStation\"})\n local value=GUI:Checkbox(\"Feint / Addle at P2 Heel (non-invuln plan)\",options.heel)\n if value~=options.heel then options.heel=value;changed=true end\nend\nGUI:End()\nif changed then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n if not FolderExists(folder) then FolderCreate(folder) end\n FileSave(folder..\"LPDU-DSR-mits.lua\",options)\nend\nself.used=true",
							name = "Mitigation options",
							uuid = "c8a4719a-3bf3-2918-b26f-14ccbd989962",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 13,
				loop = true,
				name = "LPDU DSR mits settings",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 1900,
				timerStartOffset = -120,
				uuid = "0c2e18d6-5838-8c0b-af08-14ba492e8b8f",
				version = 2,
			},
		},
	}, 
	[50] = 
	{
		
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
									"ec95ecce-6268-6441-9971-a38ce5fb43df",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "924b9e35-57b5-e82d-a04a-9c4cd7cdaae5",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "ec95ecce-6268-6441-9971-a38ce5fb43df",
							version = 3,
						},
					},
				},
				mechanicTime = 335.3,
				name = "P2 Strength after cleaves - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 6,
				timerStartOffset = 0.9,
				uuid = "92669797-844c-ef57-8371-43ef3526c21d",
				version = 2,
			},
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
									"aa6758e5-078b-12e6-be24-7c9db0d73c3b",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "91fa2bb7-72ee-de02-80ea-62276dc89249",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "aa6758e5-078b-12e6-be24-7c9db0d73c3b",
							version = 3,
						},
					},
				},
				mechanicTime = 335.3,
				name = "P2 Strength after cleaves - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 6,
				timerStartOffset = 0.9,
				uuid = "a84bf1a4-4cab-5f09-9cd0-0c14d0bf4fd9",
				version = 2,
			},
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
									"0df78dd6-231f-4abf-a085-2b319694706e",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "8450f122-96d6-1e6d-980b-cfadb3d6448b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "0df78dd6-231f-4abf-a085-2b319694706e",
							version = 3,
						},
					},
				},
				mechanicTime = 335.3,
				name = "P2 Strength after cleaves - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 6,
				timerStartOffset = 0.9,
				uuid = "51ae3d96-80ff-3c91-b2e1-84c24feedfee",
				version = 2,
			},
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
									"8966d9f3-7351-cd9e-9999-0a556d4915b7",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "5b16afce-ab51-b787-9e4c-11ea03aa3091",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "8966d9f3-7351-cd9e-9999-0a556d4915b7",
							version = 3,
						},
					},
				},
				mechanicTime = 335.3,
				name = "P2 Strength after cleaves - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 6,
				timerStartOffset = 0.9,
				uuid = "d7dbd342-1ba1-5505-a950-795f8d6af06d",
				version = 2,
			},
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
									"1f738d11-8efe-bccd-9019-cc6dd502c42a",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "a1518606-9093-0b30-b9e9-d43bb9719477",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "1f738d11-8efe-bccd-9019-cc6dd502c42a",
							version = 3,
						},
					},
				},
				mechanicTime = 335.3,
				name = "P2 Strength after cleaves - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 6,
				timerStartOffset = 0.9,
				uuid = "3783aed1-23a3-3c1e-b309-e29dcbc70ec6",
				version = 2,
			},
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
									"fc530f85-8f5c-585e-a054-cc7322d94b3a",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "4355ea11-877e-898b-a318-cd06d73ac865",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "fc530f85-8f5c-585e-a054-cc7322d94b3a",
							version = 3,
						},
					},
				},
				mechanicTime = 335.3,
				name = "P2 Strength after cleaves - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 50,
				timerEndOffset = 6,
				timerStartOffset = 0.9,
				uuid = "54d0b623-aba5-a4c6-8918-01f0dfef19be",
				version = 2,
			},
		},
	},
	[52] = 
	{
		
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
									"5e2082f5-5362-f409-b8ff-0e0a0de262e6",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "8a80727f-b8ec-800a-a8b8-253faebaf119",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p2barrier==1)",
							name = "Mitigation assignment",
							uuid = "5e2082f5-5362-f409-b8ff-0e0a0de262e6",
							version = 3,
						},
					},
				},
				mechanicTime = 345.4,
				name = "P2 Strength - Magick",
				timeRange = true,
				timelineIndex = 52,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "6bf269cc-f3dd-548a-a42d-875e874e31c1",
				version = 2,
			},
		},
	},
	[58] = 
	{
		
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
									"8a40333b-e623-f1b4-841e-4e3098d075ed",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "d24dcdc4-1060-0d75-a5a4-5fe8f46f8f12",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "8a40333b-e623-f1b4-841e-4e3098d075ed",
							version = 3,
						},
					},
				},
				mechanicTime = 358,
				name = "P2 Quaga - Dismantle",
				timeRange = true,
				timelineIndex = 58,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "43fc8c0a-55b0-4f53-b20f-c8f36c69c2dc",
				version = 2,
			},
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
									"7fadae64-7730-c468-8c2e-f66a5e64105f",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "9e35495c-5c60-4d10-8f75-33c5f465650b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "7fadae64-7730-c468-8c2e-f66a5e64105f",
							version = 3,
						},
					},
				},
				mechanicTime = 358,
				name = "P2 Quaga - Addle (Primary)",
				timeRange = true,
				timelineIndex = 58,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "993ecf4c-aa5d-3801-8524-8d3b08513cf9",
				version = 2,
			},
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
									"76277bed-a063-3f6d-b8d4-61fb940ac5a9",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "01ba13ff-61cb-08c2-974f-242e2237649d",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "76277bed-a063-3f6d-b8d4-61fb940ac5a9",
							version = 3,
						},
					},
				},
				mechanicTime = 358,
				name = "P2 Quaga - Feint (Primary)",
				timeRange = true,
				timelineIndex = 58,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "5b8cb759-bb40-1b7e-b920-1b505aebc788",
				version = 2,
			},
		},
	},
	[59] = 
	{
		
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
									"d06edb7f-c4a3-09ad-9967-445331c3a1ef",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "a5496fc9-e3a6-514b-a404-23c539f7f8c1",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "d06edb7f-c4a3-09ad-9967-445331c3a1ef",
							version = 3,
						},
					},
				},
				mechanicTime = 368.2,
				name = "P2 after Heel - Nature's Minne",
				timeRange = true,
				timelineIndex = 59,
				timerEndOffset = 2,
				timerStartOffset = 0.25,
				uuid = "e0a7c5f6-aaf9-5e99-839d-f6174c615b4f",
				version = 2,
			},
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
									"2663983c-a073-b991-8094-ce1f664bb4cd",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "736c5032-2a13-3c17-b75b-0b1a2fabca67",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (not primary and options.heel)",
							name = "Mitigation assignment",
							uuid = "2663983c-a073-b991-8094-ce1f664bb4cd",
							version = 3,
						},
					},
				},
				mechanicTime = 368.2,
				name = "P2 non-invuln Heel - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 59,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "3cd34217-b434-f558-acf1-a9230e65dadd",
				version = 2,
			},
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
									"45b36a4a-cd47-141e-8286-d08e31cc4a18",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "a9f3a8ec-c387-ecd8-96ae-867147d6248c",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (not primary and options.heel)",
							name = "Mitigation assignment",
							uuid = "45b36a4a-cd47-141e-8286-d08e31cc4a18",
							version = 3,
						},
					},
				},
				mechanicTime = 368.2,
				name = "P2 non-invuln Heel - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 59,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "d4759e62-c509-262e-96d0-a1ee5e463555",
				version = 2,
			},
		},
	},
	[84] = 
	{
		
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
									"868bfa16-eb54-d12e-8c93-7d9412688654",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "2c14af84-8891-74dc-a08d-ada7dd4a4c53",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "868bfa16-eb54-d12e-8c93-7d9412688654",
							version = 3,
						},
					},
				},
				mechanicTime = 452.7,
				name = "P2 Ultimate End - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "035c9e58-78ca-fd32-81bd-416164e18b3c",
				version = 2,
			},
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
									"7e51b29d-0011-852c-8f9d-133299c7e0d6",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "3206b566-46d2-f098-b511-a042d82b8294",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "7e51b29d-0011-852c-8f9d-133299c7e0d6",
							version = 3,
						},
					},
				},
				mechanicTime = 452.7,
				name = "P2 Ultimate End - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "46a780b1-dedb-703b-95d0-45ff4b3980dc",
				version = 2,
			},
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
									"13eff11c-2861-c6eb-ba18-e6448602184d",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "7da2ea9e-188b-b419-9ddc-6ad374faef9d",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "13eff11c-2861-c6eb-ba18-e6448602184d",
							version = 3,
						},
					},
				},
				mechanicTime = 452.7,
				name = "P2 Ultimate End - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "7f20ca83-52d3-a519-8e91-7b41e35a5577",
				version = 2,
			},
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
									"fe46298c-aff3-bbcc-b7e4-a29af2a60c0b",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "e832424f-4180-f278-b9d3-dbf97cb9c802",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p2barrier==2)",
							name = "Mitigation assignment",
							uuid = "fe46298c-aff3-bbcc-b7e4-a29af2a60c0b",
							version = 3,
						},
					},
				},
				mechanicTime = 452.7,
				name = "P2 Ultimate End - Magick",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "70d3c4ee-aabe-f338-839f-2299412ee831",
				version = 2,
			},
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
									"d64e30ca-3d90-1aff-ab42-ea426e054e71",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "e19c0414-7bdb-a708-a998-b5b15e4b445e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "d64e30ca-3d90-1aff-ab42-ea426e054e71",
							version = 3,
						},
					},
				},
				mechanicTime = 452.7,
				name = "P2 Ultimate End - Addle (Primary)",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "036c1b37-9bce-a37d-a30a-df762f66af03",
				version = 2,
			},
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
									"b6c7a20f-5d37-e14b-8677-bfa184778e22",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "7c08d84f-61b3-4a08-b21c-c4e15d9cf913",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "b6c7a20f-5d37-e14b-8677-bfa184778e22",
							version = 3,
						},
					},
				},
				mechanicTime = 452.7,
				name = "P2 Ultimate End - Feint (Primary)",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "7d537dde-febe-f208-a3a5-621c7e3434db",
				version = 2,
			},
		},
	},
	[98] = 
	{
		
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
									"3aa2071c-6ec7-ab0e-bee9-0c072c1bae33",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "c1104447-aff3-0ecc-a4cc-edd65d2e6986",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "3aa2071c-6ec7-ab0e-bee9-0c072c1bae33",
							version = 3,
						},
					},
				},
				mechanicTime = 602.3,
				name = "P3 Final Chorus - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = -0.5,
				timerStartOffset = -3,
				uuid = "dce31462-2f28-8140-b17e-adf8e2865c3e",
				version = 2,
			},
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
									"12d5dafa-c510-e12e-9cfc-7ba010fdec87",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "21a0db96-a285-6f30-8606-dcf0228b18d6",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "12d5dafa-c510-e12e-9cfc-7ba010fdec87",
							version = 3,
						},
					},
				},
				mechanicTime = 602.3,
				name = "P3 Final Chorus - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = -0.5,
				timerStartOffset = -3,
				uuid = "272614d9-fd8b-aa71-863e-4a9de70134fc",
				version = 2,
			},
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
									"4ffe4ed8-1515-ff04-b67c-aaf4fdccb2d3",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "4fa6e9dd-9e80-bc08-bc0a-4450302daaa8",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "4ffe4ed8-1515-ff04-b67c-aaf4fdccb2d3",
							version = 3,
						},
					},
				},
				mechanicTime = 602.3,
				name = "P3 Final Chorus - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = -0.5,
				timerStartOffset = -3,
				uuid = "1367ab4a-935d-0dfe-a750-22b0fdc9ff42",
				version = 2,
			},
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
									"3f1c05af-ff4b-282f-ade7-b141212fe281",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "6f498bd9-ab6c-2050-9eb4-f9bb37c5c633",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "3f1c05af-ff4b-282f-ade7-b141212fe281",
							version = 3,
						},
					},
				},
				mechanicTime = 602.3,
				name = "P3 transition - Improv",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = -0.4,
				timerStartOffset = -2.5,
				uuid = "a03d18f9-c11a-972d-82ca-5ec303613a3c",
				version = 2,
			},
		},
	},
	[102] = 
	{
		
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
									"9e958a88-de1b-621e-8e5b-403284ce8ab8",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "ae4e331c-6a90-252b-94dd-674b8247a6f4",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn true",
							name = "Mitigation assignment",
							uuid = "9e958a88-de1b-621e-8e5b-403284ce8ab8",
							version = 3,
						},
					},
				},
				mechanicTime = 630.4,
				name = "P3 first stack - Dismantle",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "aec02192-f999-0632-9d52-91d645e8bcd8",
				version = 2,
			},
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
									"f08b3c5a-4f95-7e59-8bb6-015d10f7bd23",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "30cef568-423f-18a0-a8de-48d29678582f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "f08b3c5a-4f95-7e59-8bb6-015d10f7bd23",
							version = 3,
						},
					},
				},
				mechanicTime = 630.4,
				name = "P3 first stack - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "235dfbcb-3236-ed90-8001-2c61baa0af57",
				version = 2,
			},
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
									"dde63a6e-c60a-19cb-82c6-3e3cc044d9de",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "a820ded4-1fcb-81db-864a-36bb65767523",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "dde63a6e-c60a-19cb-82c6-3e3cc044d9de",
							version = 3,
						},
					},
				},
				mechanicTime = 630.4,
				name = "P3 first stack - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "49790f85-f445-51f3-8954-416a7e4aadf9",
				version = 2,
			},
		},
	},
	[111] = 
	{
		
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
									"d4e9b0e7-06dc-15f6-a93b-842a018d2e33",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "5c5e47b9-c58c-661c-9a2f-3853527dbd67",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,7405)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "d4e9b0e7-06dc-15f6-a93b-842a018d2e33",
							version = 3,
						},
					},
				},
				mechanicTime = 651.9,
				name = "P3 second stack - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = -1,
				timerStartOffset = -3.5,
				uuid = "ae1e91c6-5cef-8022-ba91-902203eaf332",
				version = 2,
			},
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
									"9019d175-0da5-0625-be00-3a676cc188d0",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "9b4b4a98-a702-4378-a928-192dfc155387",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16889)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "9019d175-0da5-0625-be00-3a676cc188d0",
							version = 3,
						},
					},
				},
				mechanicTime = 651.9,
				name = "P3 second stack - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = -1,
				timerStartOffset = -3.5,
				uuid = "60305865-a3b6-083b-9593-686da60a7177",
				version = 2,
			},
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
									"c749321b-f5a2-49c9-83f1-913c94c2b49a",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "a1783d8b-1d25-feee-a9fc-f1fdec4c2cfd",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,2887)\nreturn not not (action and not action.isoncd)",
							name = "Mitigation assignment",
							uuid = "c749321b-f5a2-49c9-83f1-913c94c2b49a",
							version = 3,
						},
					},
				},
				mechanicTime = 651.9,
				name = "P3 second stack - Dismantle",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e4613264-c859-68f6-92e5-7f5733dc1d2d",
				version = 2,
			},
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
									"00d3d9c3-b436-b07b-87f4-45372c3a26b1",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "43956511-d8ff-b5ef-ac74-edc81aa4c742",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16012)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "00d3d9c3-b436-b07b-87f4-45372c3a26b1",
							version = 3,
						},
					},
				},
				mechanicTime = 651.9,
				name = "P3 second stack - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = -1,
				timerStartOffset = -3.5,
				uuid = "f92e1375-d6f3-910f-9c3a-b849725de3c1",
				version = 2,
			},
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
									"a9c7aec1-a620-018d-97b5-1212cc5419d7",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "48917527-275a-a927-b2a5-5ab2ff8f0e74",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nlocal action=ActionList:Get(1,7560)\nif not action or action.isoncd then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "a9c7aec1-a620-018d-97b5-1212cc5419d7",
							version = 3,
						},
					},
				},
				mechanicTime = 651.9,
				name = "P3 second stack - Addle (Primary)",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = -1,
				timerStartOffset = -3.8,
				uuid = "a8a4abba-30b5-8369-8c4c-5cecac6bcf0b",
				version = 2,
			},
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
									"888a72ce-bf6c-bc2c-8aa0-7ea9abc057f8",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "cdb640f7-c524-fd2a-8b34-6e05eaa43be2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nlocal action=ActionList:Get(1,7549)\nif not action or action.isoncd then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "888a72ce-bf6c-bc2c-8aa0-7ea9abc057f8",
							version = 3,
						},
					},
				},
				mechanicTime = 651.9,
				name = "P3 second stack - Feint (Primary)",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = -1,
				timerStartOffset = -3.8,
				uuid = "ff9064bc-561c-89b4-a528-ad50f23a1e57",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.dsrMitSecondStack=data.dsrMitSecondStack or {}\ndata.dsrMitSecondStack[eventArgs.spellID]=true\nself.used=true",
							conditions = 
							{
								
								{
									"3d683fb5-caea-431c-91f1-ed7df19f9d92",
									true,
								},
							},
							name = "Remember successful use",
							uuid = "0acdf0dc-9493-bdfb-b6d6-b28a74ad8c79",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==968 and eventArgs.entityID==p.id and ({[7405]=true,[16889]=true,[16012]=true})[eventArgs.spellID])",
							dequeueIfLuaFalse = true,
							name = "Own ranged mitigation",
							uuid = "3d683fb5-caea-431c-91f1-ed7df19f9d92",
							version = 3,
						},
					},
				},
				eventType = 2,
				loop = true,
				mechanicTime = 651.9,
				name = "Record mitigation used at second stack",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 1,
				timerStartOffset = -4,
				uuid = "906f3c0b-f566-d875-a71f-895329cf21aa",
				version = 2,
			},
		},
	},
	[120] = 
	{
		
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
									"6eb18f43-45b7-48f0-a458-6042d86d1fd6",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "859a9d3d-c857-de4b-9647-2a19f2025131",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nif data.dsrMitSecondStack and data.dsrMitSecondStack[7560] then return false end\nlocal action=ActionList:Get(1,7560)\nif not action or action.isoncd then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "6eb18f43-45b7-48f0-a458-6042d86d1fd6",
							version = 3,
						},
					},
				},
				mechanicTime = 683.9,
				name = "P3 after Soul Tether fallback - Addle (Primary)",
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = 1.8,
				timerStartOffset = 0.3,
				uuid = "d067b3bd-3136-ca8f-bf81-c3e3aa8ee62c",
				version = 2,
			},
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
									"b04a64bf-288d-28da-b32a-f43d3fe68a35",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "155933e7-1ed6-b417-9d90-3d45345f083e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nif data.dsrMitSecondStack and data.dsrMitSecondStack[7549] then return false end\nlocal action=ActionList:Get(1,7549)\nif not action or action.isoncd then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "b04a64bf-288d-28da-b32a-f43d3fe68a35",
							version = 3,
						},
					},
				},
				mechanicTime = 683.9,
				name = "P3 after Soul Tether fallback - Feint (Primary)",
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = 1.8,
				timerStartOffset = 0.3,
				uuid = "8c3c7cfd-01ac-5cbc-b32e-5bfffbb9ec0a",
				version = 2,
			},
		},
	},
	[128] = 
	{
		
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
									"57633016-032e-dd06-8ef1-0e65fc692cf4",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "dea1b4fa-af10-dcef-a136-7209e9e231e9",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "57633016-032e-dd06-8ef1-0e65fc692cf4",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 Hatebound - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "57b9f90e-d951-060f-b0a0-cc64144f425e",
				version = 2,
			},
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
									"9fa3cd20-62bb-f835-8de2-5fee61b863c5",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "57678aca-16b8-f762-bfa6-f43f51368fd4",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nif data.dsrMitSecondStack and data.dsrMitSecondStack[7405] then return false end\nlocal action=ActionList:Get(1,7405)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "9fa3cd20-62bb-f835-8de2-5fee61b863c5",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 bleed fallback - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 3,
				timerStartOffset = 0.2,
				uuid = "a59cf414-4533-6e7f-a824-7f74d01f98a3",
				version = 2,
			},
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
									"c509ee68-dfe3-cce5-b00e-bb6e9b54b728",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "c334be8e-6c4f-9ae2-b93f-8cbba48e9705",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "c509ee68-dfe3-cce5-b00e-bb6e9b54b728",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 opening bleed - Nature's Minne",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 2,
				timerStartOffset = 0.25,
				uuid = "58444192-1cbc-da0f-bd1a-b36dbe1dd51f",
				version = 2,
			},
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
									"1aea7683-6a33-b060-bb0f-ccacbc8361e9",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "c58b5e30-59ae-90d7-ba2a-c715d1ef796b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "1aea7683-6a33-b060-bb0f-ccacbc8361e9",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 Hatebound - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "f832ca26-aabb-2bce-a630-1e1c8428abbf",
				version = 2,
			},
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
									"5a51803f-45d8-baa5-a306-fc8b8dd30c80",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "8c64d762-9bcc-611f-be40-94a8314b7325",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nif data.dsrMitSecondStack and data.dsrMitSecondStack[16889] then return false end\nlocal action=ActionList:Get(1,16889)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "5a51803f-45d8-baa5-a306-fc8b8dd30c80",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 bleed fallback - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 3,
				timerStartOffset = 0.2,
				uuid = "eb01359f-93e8-6a16-a743-0623573f2d8f",
				version = 2,
			},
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
									"1ea4c9d3-d041-9d6b-890e-2010549e0a75",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "346a72b1-56e2-6e75-a8ad-f17cec492cac",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "1ea4c9d3-d041-9d6b-890e-2010549e0a75",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 Hatebound - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "ce3c25ed-8068-7aad-9beb-d8297c7cb980",
				version = 2,
			},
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
									"1f52bf1e-eb1c-cdb4-b4d0-c3eac40098e6",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "0c56c1fe-9f26-b13a-8896-d9db9848524a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nif data.dsrMitSecondStack and data.dsrMitSecondStack[16012] then return false end\nlocal action=ActionList:Get(1,16012)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "1f52bf1e-eb1c-cdb4-b4d0-c3eac40098e6",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 bleed fallback - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 3,
				timerStartOffset = 0.2,
				uuid = "cfbd8e10-6a9e-90cf-8ff6-6b901b731b31",
				version = 2,
			},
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
									"60fa27c5-73f6-308b-be07-179afaadd512",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "10aa2cc9-488d-091f-98e7-31c97259126c",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "60fa27c5-73f6-308b-be07-179afaadd512",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 transition - Improv",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = -0.4,
				timerStartOffset = -2.5,
				uuid = "dc23c248-22a2-dfaa-b8a2-7407076b28b0",
				version = 2,
			},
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
									"c88172f0-81ec-bc86-b7b5-a9f0b18592d5",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "e25cca4b-0072-cff2-bab4-e8ca290f0f70",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "c88172f0-81ec-bc86-b7b5-a9f0b18592d5",
							version = 3,
						},
					},
				},
				mechanicTime = 772.7,
				name = "P4 orbs - Magick",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 5.5,
				timerStartOffset = 3.8,
				uuid = "6417110f-d1e4-67e9-8a1d-90f6b7eabd5a",
				version = 2,
			},
		},
	},
	[139] = 
	{
		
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
									"e63f89d0-a02c-8776-bd49-3fbe08470da1",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "320e1f24-5d24-e76a-8f0f-d72d12706ac3",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "e63f89d0-a02c-8776-bd49-3fbe08470da1",
							version = 3,
						},
					},
				},
				mechanicTime = 915.9,
				name = "Rewind tank LB window - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e542d0da-625f-5e4e-97f9-9e77f62c2e67",
				version = 2,
			},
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
									"d6a58251-247f-8cdd-ad66-638ac000aca4",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "3ff5834f-2c6a-0db4-a3ea-a9bf922603a2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "d6a58251-247f-8cdd-ad66-638ac000aca4",
							version = 3,
						},
					},
				},
				mechanicTime = 915.9,
				name = "Rewind tank LB window - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "33748322-e20f-f74d-98f7-c1be20ba6fec",
				version = 2,
			},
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
									"75ddf4d8-3f3f-8de5-a907-2d55f9c75dc5",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "599a4b4d-8812-0718-9ac2-aaccc66a6f74",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "75ddf4d8-3f3f-8de5-a907-2d55f9c75dc5",
							version = 3,
						},
					},
				},
				mechanicTime = 915.9,
				name = "Rewind tank LB window - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "442c8f89-1943-4214-ad16-d98180f603e9",
				version = 2,
			},
		},
	},
	[140] = 
	{
		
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
									"b9dc147c-7a03-4ea0-b6ae-9c09b03bd9a6",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "84501af0-0ac4-433c-9748-f3b6a9d0b797",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3642 then return false end\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "b9dc147c-7a03-4ea0-b6ae-9c09b03bd9a6",
							version = 3,
						},
					},
				},
				mechanicTime = 920.9,
				name = "Rewind after ranged cleaves - Dismantle",
				timeRange = true,
				timelineIndex = 140,
				timerEndOffset = 1.8,
				timerStartOffset = 0.25,
				uuid = "0b4c515a-8f7e-c847-b5ae-03972a884957",
				version = 2,
			},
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
									"10cd0f5a-10ca-a77b-a0d6-63c5fa4b301e",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "6778577d-4eee-5662-a21f-b6285d588115",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3642 then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "10cd0f5a-10ca-a77b-a0d6-63c5fa4b301e",
							version = 3,
						},
					},
				},
				mechanicTime = 920.9,
				name = "Rewind after ranged cleaves - Addle (Primary)",
				timeRange = true,
				timelineIndex = 140,
				timerEndOffset = 1.8,
				timerStartOffset = 0.25,
				uuid = "48f5d5df-c682-d6d6-b546-b444111e5fbc",
				version = 2,
			},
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
									"c412c2dd-2db4-8fe1-a0bb-50952151bc29",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "3e8fd94e-451c-e920-8711-4147da6f6e85",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3642 then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "c412c2dd-2db4-8fe1-a0bb-50952151bc29",
							version = 3,
						},
					},
				},
				mechanicTime = 920.9,
				name = "Rewind after ranged cleaves - Feint (Primary)",
				timeRange = true,
				timelineIndex = 140,
				timerEndOffset = 1.8,
				timerStartOffset = 0.25,
				uuid = "2dbb6fa0-cd43-d24d-a165-b62e6781c9b9",
				version = 2,
			},
		},
	},
	[141] = 
	{
		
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
									"b179c1a9-146d-c145-803a-b4f2ed63fc26",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "c3a1b8b2-1379-edb9-8243-1f4efbaa2905",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3642 then return false end\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "b179c1a9-146d-c145-803a-b4f2ed63fc26",
							version = 3,
						},
					},
				},
				mechanicTime = 923.8,
				name = "Rewind after healer cleaves - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 141,
				timerEndOffset = 1.5,
				timerStartOffset = 0.25,
				uuid = "6509903a-eb00-d894-9009-d3ad127f02ab",
				version = 2,
			},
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
									"5b698275-30fb-fa28-9de1-9ff1b9cb589b",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "e358c347-3fc1-dd82-ac7b-b6d5f8e4bb7a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3642 then return false end\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "5b698275-30fb-fa28-9de1-9ff1b9cb589b",
							version = 3,
						},
					},
				},
				mechanicTime = 923.8,
				name = "Rewind after healer cleaves - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 141,
				timerEndOffset = 1.5,
				timerStartOffset = 0.25,
				uuid = "a53f4db7-8892-940d-a719-9aa276ece61c",
				version = 2,
			},
		},
	},
	[142] = 
	{
		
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
									"15c4192b-75d3-461f-a1e4-58d1d0b1990a",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "063e2931-aa4a-6a79-a323-bc021a3ca604",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "15c4192b-75d3-461f-a1e4-58d1d0b1990a",
							version = 3,
						},
					},
				},
				mechanicTime = 925.9,
				name = "Rewind after melee cleaves - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e932b7c1-fbca-e1e4-98ec-6ca48a10be03",
				version = 2,
			},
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
									"477cbc14-fddb-09e6-8464-612bbc12901e",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "4eac5151-e129-0113-99f6-e5f8f40f79b2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "477cbc14-fddb-09e6-8464-612bbc12901e",
							version = 3,
						},
					},
				},
				mechanicTime = 925.9,
				name = "Rewind after melee cleaves - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "f25e02e1-7280-14e5-b197-21602f786e57",
				version = 2,
			},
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
									"66e74b8d-3a5f-afda-8824-760311f5ccd5",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "f98a3a52-8eb8-3dde-9d98-3a834b4f61f2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "66e74b8d-3a5f-afda-8824-760311f5ccd5",
							version = 3,
						},
					},
				},
				mechanicTime = 925.9,
				name = "Rewind after melee cleaves - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "c7a92761-c573-4a9d-861f-73d1b9becae5",
				version = 2,
			},
		},
	},
	[154] = 
	{
		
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
									"5ed83d1c-068b-be43-852a-8670632aa8f8",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "4c358f5a-c5fe-55ac-b0d4-300e6541e23f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.minne==1)",
							name = "Mitigation assignment",
							uuid = "5ed83d1c-068b-be43-852a-8670632aa8f8",
							version = 3,
						},
					},
				},
				mechanicTime = 1024.8,
				name = "P5 before Wrath - Nature's Minne",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "3c082087-fe84-3b05-8e6e-4973b08c25cc",
				version = 2,
			},
		},
	},
	[160] = 
	{
		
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
									"17e1a065-477f-5212-9270-62d835819d81",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "a72bef9c-83fb-c33a-8b89-4ccf0ad1a9a6",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,7405)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "17e1a065-477f-5212-9270-62d835819d81",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "4adb1285-87a9-401f-a42e-a44ed9d748af",
				version = 2,
			},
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
									"8793d119-d6fe-dd95-8ce6-658c48556b3c",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "3862b872-686a-de1d-b32f-5551cc5a38eb",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,7405)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "8793d119-d6fe-dd95-8ce6-658c48556b3c",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "94212398-661c-3c1f-ac6f-9dc6732f0b95",
				version = 2,
			},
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
									"1915f93a-4b0e-ed29-bb0e-f9203dd0be0d",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "2a176f12-aeb2-e737-abe4-d55bca340f7f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16889)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "1915f93a-4b0e-ed29-bb0e-f9203dd0be0d",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "ed247645-9ead-cc5f-9666-f89f87bf7fbe",
				version = 2,
			},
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
									"50ee38a8-65c8-cb23-9b47-b2904a3cdf16",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "0a637838-448b-a17f-8cdc-a909ac446940",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16889)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "50ee38a8-65c8-cb23-9b47-b2904a3cdf16",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "71549a16-8a5c-da18-b337-8e67e1a7fdcd",
				version = 2,
			},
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
									"5a13e397-fe58-3533-98f3-6e5ec2fe0563",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "a988e61e-f248-6594-b934-fce6df3b6d2c",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16012)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "5a13e397-fe58-3533-98f3-6e5ec2fe0563",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "df74aa3e-aaf3-6766-a118-51b425fd5916",
				version = 2,
			},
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
									"eab22db2-701b-69a3-b2d1-e19f499ec25b",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "df465b2a-39c3-dd8a-8dcc-e8cf8f9aea68",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16012)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "eab22db2-701b-69a3-b2d1-e19f499ec25b",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "229e57ae-efae-1dd5-8950-3de544b522a1",
				version = 2,
			},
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
									"48327e18-edcb-ff85-9944-ac037b527b9d",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "a1a9dffb-d264-5fb4-82e1-f59887b5c28f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.improv==1)",
							name = "Mitigation assignment",
							uuid = "48327e18-edcb-ff85-9944-ac037b527b9d",
							version = 3,
						},
					},
				},
				mechanicTime = 1042.2,
				name = "P5 Wrath - Improv",
				timeRange = true,
				timelineIndex = 160,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "09d6ef1f-eeff-cb9c-8a6b-bb0b576129e4",
				version = 2,
			},
		},
	},
	[174] = 
	{
		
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
									"a2131c02-e432-84a6-955e-57b63fd8efab",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "aee02110-1e7c-1c29-bd22-9eccf9be11fd",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,7405)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "a2131c02-e432-84a6-955e-57b63fd8efab",
							version = 3,
						},
					},
				},
				mechanicTime = 1057.2,
				name = "P5 Wrath cooldown fallback - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "5335eaeb-ce1e-11aa-80a4-026022f5caad",
				version = 2,
			},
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
									"2a41e3bb-3148-b672-8726-efcea625a8af",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "aa896756-8d01-fd23-9f05-65a5ebc9e179",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16889)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "2a41e3bb-3148-b672-8726-efcea625a8af",
							version = 3,
						},
					},
				},
				mechanicTime = 1057.2,
				name = "P5 Wrath cooldown fallback - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "2401a3c3-2001-6279-be99-638442f347b7",
				version = 2,
			},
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
									"74f6bc71-3acf-7d72-befd-f03415912415",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "731ffa45-fcc7-7d67-84ad-28e23a64728b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal action=ActionList:Get(1,16012)\nif not action or action.isoncd then return false end\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "74f6bc71-3acf-7d72-befd-f03415912415",
							version = 3,
						},
					},
				},
				mechanicTime = 1057.2,
				name = "P5 Wrath cooldown fallback - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "eb29640f-9b88-bc48-92bc-847a37ebd74d",
				version = 2,
			},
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
									"f8681403-3d39-2f23-af30-79ddbe0463c4",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "a59dfc42-207e-f604-8599-4ce86ff43fab",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "f8681403-3d39-2f23-af30-79ddbe0463c4",
							version = 3,
						},
					},
				},
				mechanicTime = 1057.2,
				name = "P5 first raidwide - Magick",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "12da76f3-943b-19e6-8c65-c1a51dcc2584",
				version = 2,
			},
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
									"5e2c81b5-41e9-fb54-8ebf-19dfd0650116",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "1ff927b7-da10-e669-86ba-080f1a66227a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "5e2c81b5-41e9-fb54-8ebf-19dfd0650116",
							version = 3,
						},
					},
				},
				mechanicTime = 1057.2,
				name = "P5 first Quaga - Addle (Primary)",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "0d19a3d8-2a61-b858-a3f7-d01090f92bd4",
				version = 2,
			},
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
									"29c42938-eb3c-1814-98ff-3b774e9ddf73",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "5972bebe-fa46-86e3-9cc3-1d3106b14c92",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "29c42938-eb3c-1814-98ff-3b774e9ddf73",
							version = 3,
						},
					},
				},
				mechanicTime = 1057.2,
				name = "P5 first Quaga - Feint (Primary)",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "2527f135-aca5-5d24-b19a-0a98ce79c7e1",
				version = 2,
			},
		},
	},
	[180] = 
	{
		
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
									"67855153-b09a-2b3f-a5e7-78ba83a542e6",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "e8487c6c-4929-c29b-838e-9a07bbb2178f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.minne==2)",
							name = "Mitigation assignment",
							uuid = "67855153-b09a-2b3f-a5e7-78ba83a542e6",
							version = 3,
						},
					},
				},
				mechanicTime = 1085.1,
				name = "P5 before Death - Nature's Minne",
				timeRange = true,
				timelineIndex = 180,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "f82d15ed-bb6b-304c-bbb2-c10c9435cce5",
				version = 2,
			},
		},
	},
	[190] = 
	{
		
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
									"5a4084bc-908d-9f02-ba45-229b1538f4d5",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "ea576562-03f7-7509-ba91-10823a27441c",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.improv==2)",
							name = "Mitigation assignment",
							uuid = "5a4084bc-908d-9f02-ba45-229b1538f4d5",
							version = 3,
						},
					},
				},
				mechanicTime = 1115.3,
				name = "P5 Death PlayStation - Improv",
				timeRange = true,
				timelineIndex = 190,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e9ee8529-275f-f28d-b974-d46efc99b8f0",
				version = 2,
			},
		},
	},
	[196] = 
	{
		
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
									"ff9ce751-29b6-7200-bd56-9eb8f8d86eb4",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "e9e39dcb-3b45-bc68-a699-f9740e48a66c",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "ff9ce751-29b6-7200-bd56-9eb8f8d86eb4",
							version = 3,
						},
					},
				},
				mechanicTime = 1142.2,
				name = "P5 second Quaga - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = -0.45,
				timerStartOffset = -2.2,
				uuid = "204fcea8-bb2e-ba55-8d8d-5fe40624c726",
				version = 2,
			},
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
									"2dee8732-6d85-0c97-bc1b-9a258e4d519c",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "c2b803c5-a742-5797-a022-3c9afc333921",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "2dee8732-6d85-0c97-bc1b-9a258e4d519c",
							version = 3,
						},
					},
				},
				mechanicTime = 1142.2,
				name = "P5 second Quaga - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = -0.45,
				timerStartOffset = -2.2,
				uuid = "361211e6-1043-c2f5-825e-d10452c2f28b",
				version = 2,
			},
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
									"bc29d27a-d12b-dcb9-b937-8550030df95c",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "4714e290-b186-581d-8b9f-6d8347281848",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "bc29d27a-d12b-dcb9-b937-8550030df95c",
							version = 3,
						},
					},
				},
				mechanicTime = 1142.2,
				name = "P5 second Quaga - Dismantle",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = -0.45,
				timerStartOffset = -2.2,
				uuid = "98194863-d80f-047f-8835-349d44837c56",
				version = 2,
			},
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
									"c854f7c7-801c-bf52-8b37-6d086be73eb2",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "0a9cd088-f23d-0854-9c9c-3e0b8664533c",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "c854f7c7-801c-bf52-8b37-6d086be73eb2",
							version = 3,
						},
					},
				},
				mechanicTime = 1142.2,
				name = "P5 second Quaga - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = -0.45,
				timerStartOffset = -2.2,
				uuid = "a3334b2e-deb9-5743-9e96-b69473c65e88",
				version = 2,
			},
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
									"03b3f443-e531-d903-a168-720039d8856a",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "6cf74ac6-2f4f-9133-b70d-99f1891ba4ca",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "03b3f443-e531-d903-a168-720039d8856a",
							version = 3,
						},
					},
				},
				mechanicTime = 1142.2,
				name = "P5 second Quaga - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = -0.45,
				timerStartOffset = -2.2,
				uuid = "0fb0b5fe-64fb-8d4d-ac98-65a36f04fdae",
				version = 2,
			},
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
									"b86e71dd-9464-9954-9e9b-dd67e59dcaa9",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "92e94dd9-e468-c811-b92b-e9aa0fb35a39",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "b86e71dd-9464-9954-9e9b-dd67e59dcaa9",
							version = 3,
						},
					},
				},
				mechanicTime = 1142.2,
				name = "P5 second Quaga - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = -0.45,
				timerStartOffset = -2.2,
				uuid = "4783b042-c5b1-e3e1-ba65-ebdfca20b10d",
				version = 2,
			},
		},
	},
	[197] = 
	{
		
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
									"38c7772c-3a17-73e2-a08f-7a63b614fb62",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "0e119bb2-b356-046c-a235-5175f869b661",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "38c7772c-3a17-73e2-a08f-7a63b614fb62",
							version = 3,
						},
					},
				},
				mechanicTime = 1158.4,
				name = "P5 second Heel - Addle (Primary)",
				timeRange = true,
				timelineIndex = 197,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "16f0bcf1-2075-f09e-88fb-c97416dc68b1",
				version = 2,
			},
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
									"8e8c0817-365e-b99c-b979-6bafea92265b",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "e7699b7e-29d7-5c3c-8e4b-769e05dd3b87",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "8e8c0817-365e-b99c-b979-6bafea92265b",
							version = 3,
						},
					},
				},
				mechanicTime = 1158.4,
				name = "P5 second Heel - Feint (Primary)",
				timeRange = true,
				timelineIndex = 197,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "9d881ddb-4e22-c4ac-a967-69066b483853",
				version = 2,
			},
		},
	},
	[205] = 
	{
		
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
									"94b66dbf-c66e-df63-b978-5d6556b7f100",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "de55c016-c5c8-9810-9d25-60a36e30e47d",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "94b66dbf-c66e-df63-b978-5d6556b7f100",
							version = 3,
						},
					},
				},
				mechanicTime = 1235.1,
				name = "P6 Wyrmsbreath 1 - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 205,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "30fd5581-764a-6e84-8248-5a5636cca6ca",
				version = 2,
			},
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
									"8ba71086-e51f-9b21-ad8c-3f0fb4eb918c",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "d3d60827-8e32-2dc3-888c-bb348c976460",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "8ba71086-e51f-9b21-ad8c-3f0fb4eb918c",
							version = 3,
						},
					},
				},
				mechanicTime = 1235.1,
				name = "P6 Wyrmsbreath 1 - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 205,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "f93eb5c8-9640-9fa0-8014-a3552bae26c6",
				version = 2,
			},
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
									"b1afffdd-9fc4-f845-bb95-ea5088f9da65",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "de702f0e-6547-b469-b765-784ebc8912e6",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "b1afffdd-9fc4-f845-bb95-ea5088f9da65",
							version = 3,
						},
					},
				},
				mechanicTime = 1235.1,
				name = "P6 Wyrmsbreath 1 - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 205,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "ad5ca160-4a2f-3986-952d-20e2f1d5c53d",
				version = 2,
			},
		},
	},
	[214] = 
	{
		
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
									"9effcaad-9505-5683-bc26-a2662b4ad934",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "0e9f9c6f-3459-ad2d-ad1c-b2f66e1d0358",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "9effcaad-9505-5683-bc26-a2662b4ad934",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "edbd1de8-d836-bd1f-9951-19dd4fc691fb",
				version = 2,
			},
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
									"3359d4b9-5eff-e65c-a757-57fe0e94b12d",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "e95cd5a4-7cd1-06dd-bbe7-268de312b540",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "3359d4b9-5eff-e65c-a757-57fe0e94b12d",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Nature's Minne",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "c9b2c35f-8f03-5394-be9e-febc0bb6a1fb",
				version = 2,
			},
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
									"a9d2806e-e189-6407-ac09-4bf274d590d4",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "9e91bbca-d011-4636-b729-d762be509029",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "a9d2806e-e189-6407-ac09-4bf274d590d4",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "10bf0ffa-af9b-c90e-9220-780e770f39a2",
				version = 2,
			},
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
									"3335d2e0-bc02-2d5d-924d-4ce5bfb0e0bf",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "2626039f-b873-1b10-af3e-45143ade5ae4",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "3335d2e0-bc02-2d5d-924d-4ce5bfb0e0bf",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "b7603121-98cf-998d-b035-a671d030877f",
				version = 2,
			},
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
									"2c81daaa-6fd8-da6f-af1f-08196db24a64",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "51c1d18f-f3f5-dd93-89c9-3c691ed3963d",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "2c81daaa-6fd8-da6f-af1f-08196db24a64",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Improv",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "7e547784-2c2f-9920-8aa5-c5d65310b5d7",
				version = 2,
			},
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
									"a78ecdb8-d919-6db8-b17f-06c1b80a15fb",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "4af0d208-deb7-17da-8cb6-57eb27fc175b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "a78ecdb8-d919-6db8-b17f-06c1b80a15fb",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Magick",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "a3b5ad96-0474-793c-a03b-291f84187ed6",
				version = 2,
			},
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
									"b0f6972e-e91a-b7d3-b856-e37a047f6666",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "b2474d12-edcc-d89e-bb84-e16ddebc294f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3458 then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "b0f6972e-e91a-b7d3-b856-e37a047f6666",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Addle (Primary)",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -1,
				timerStartOffset = -3.6,
				uuid = "33a0a76e-a2bd-ff24-8444-b3502dfcb362",
				version = 2,
			},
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
									"9a915011-d954-47b1-bc6e-4bad03c66520",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "8e13d822-9c07-a6f9-a2aa-bb81dd53cdea",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=3458 then return false end\nreturn not not (primary)",
							name = "Mitigation assignment",
							uuid = "9a915011-d954-47b1-bc6e-4bad03c66520",
							version = 3,
						},
					},
				},
				mechanicTime = 1293.5,
				name = "P6 Wroth - Feint (Primary)",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = -1,
				timerStartOffset = -3.6,
				uuid = "a9b92082-1f70-fef1-809f-fd155956e9f8",
				version = 2,
			},
		},
	},
	[228] = 
	{
		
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
									"dc570b54-9d40-433a-bc4c-88e5d81466b0",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "93373886-c4bb-fcd1-b29d-012dfdac7496",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=4954 then return false end\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "dc570b54-9d40-433a-bc4c-88e5d81466b0",
							version = 3,
						},
					},
				},
				mechanicTime = 1337,
				name = "P6 second plume on Hraesvelgr - Dismantle",
				timeRange = true,
				timelineIndex = 228,
				timerEndOffset = -1,
				timerStartOffset = -3.6,
				uuid = "98e7760d-24bb-1704-ade5-aa2ac2a2489f",
				version = 2,
			},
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
									"54f69035-eef5-fbfb-9aed-81a3a68f4635",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "7fede797-b4d4-a1b4-8557-ae6498fca3dc",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=4954 then return false end\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "54f69035-eef5-fbfb-9aed-81a3a68f4635",
							version = 3,
						},
					},
				},
				mechanicTime = 1337,
				name = "P6 second plume on Hraesvelgr - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 228,
				timerEndOffset = -1,
				timerStartOffset = -3.6,
				uuid = "da735725-a42a-7060-b65c-7645f43233e4",
				version = 2,
			},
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
									"89bc3c85-931a-3639-828a-670d993fefe5",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "6657785e-4f5f-75b7-9fbb-4b39001fd3e7",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nlocal target=TensorCore.mGetTarget()\nif not target or target.contentid~=4954 then return false end\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "89bc3c85-931a-3639-828a-670d993fefe5",
							version = 3,
						},
					},
				},
				mechanicTime = 1337,
				name = "P6 second plume on Hraesvelgr - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 228,
				timerEndOffset = -1,
				timerStartOffset = -3.6,
				uuid = "551fb4c7-281d-8786-920c-4d95e3415aed",
				version = 2,
			},
		},
	},
	[232] = 
	{
		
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
									"bacbe92b-cb3b-f79f-8bc3-b853db880bfb",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "c6abd77f-3fae-1f03-a3c6-7b21e9b04f64",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "bacbe92b-cb3b-f79f-8bc3-b853db880bfb",
							version = 3,
						},
					},
				},
				mechanicTime = 1355.7,
				name = "P6 Wyrmsbreath 2 - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 232,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e3817548-5f0b-226d-9fff-bc9ec08f809c",
				version = 2,
			},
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
									"9a9f5fbd-461f-b07f-9768-84332dd16400",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "f4551987-f4b8-76a7-84a4-a08a033ae7bb",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "9a9f5fbd-461f-b07f-9768-84332dd16400",
							version = 3,
						},
					},
				},
				mechanicTime = 1355.7,
				name = "P6 Wyrmsbreath 2 - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 232,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "bbfad8a5-79fb-cea4-bceb-040da9612bac",
				version = 2,
			},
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
									"370a00d7-fdd9-7564-aa2d-bfa1de299ffa",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "d0831d84-75c6-06e4-ad64-491595b18d9e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2)",
							name = "Mitigation assignment",
							uuid = "370a00d7-fdd9-7564-aa2d-bfa1de299ffa",
							version = 3,
						},
					},
				},
				mechanicTime = 1355.7,
				name = "P6 Wyrmsbreath 2 - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 232,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "d370d523-a978-3185-a899-2709ae1a9fe7",
				version = 2,
			},
		},
	},
	[242] = 
	{
		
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
									"61b52d3d-4420-f58f-9224-f9cb9654b837",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "71c085e8-cee4-6238-acf5-525aa80578c2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "61b52d3d-4420-f58f-9224-f9cb9654b837",
							version = 3,
						},
					},
				},
				mechanicTime = 1532.8,
				name = "P7 transition - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 242,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "49bd3258-d776-39bd-92a2-bf802186a938",
				version = 2,
			},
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
									"8ad0bf94-bb66-bdc0-92c2-8c50fdfb476a",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "6d3f3968-2061-1bc1-a60d-59c7a7dfa21a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "8ad0bf94-bb66-bdc0-92c2-8c50fdfb476a",
							version = 3,
						},
					},
				},
				mechanicTime = 1532.8,
				name = "P7 transition - Nature's Minne",
				timeRange = true,
				timelineIndex = 242,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "54c185f2-f456-5a93-a064-c1fc91c41c5a",
				version = 2,
			},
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
									"d997a974-bc47-eab1-aeb3-2dd0ffc1cbb1",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "7da061d5-5e6b-2f82-8431-41f144b7174a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "d997a974-bc47-eab1-aeb3-2dd0ffc1cbb1",
							version = 3,
						},
					},
				},
				mechanicTime = 1532.8,
				name = "P7 transition - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 242,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "825e75a0-3101-c26b-a103-2ca07c19a14a",
				version = 2,
			},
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
									"8f6aeeb5-a7e0-5394-a9c3-9254d2c2edd8",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "3431fe02-5f77-5e1a-805a-366e939c8402",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1)",
							name = "Mitigation assignment",
							uuid = "8f6aeeb5-a7e0-5394-a9c3-9254d2c2edd8",
							version = 3,
						},
					},
				},
				mechanicTime = 1532.8,
				name = "P7 transition - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 242,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "72f6e091-7457-8cc4-a0c5-f9e723f9607e",
				version = 2,
			},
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
									"0e40aea9-7be9-bae0-83a9-1d8b5c9e1309",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "e5deeb95-4c74-cc92-b214-c2dbb5b7dee5",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "0e40aea9-7be9-bae0-83a9-1d8b5c9e1309",
							version = 3,
						},
					},
				},
				mechanicTime = 1532.8,
				name = "P7 transition - Improv",
				timeRange = true,
				timelineIndex = 242,
				timerEndOffset = 3,
				timerStartOffset = 1,
				uuid = "d05a80d5-80ef-0c43-acb8-f9689bea0d13",
				version = 2,
			},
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
									"c6b9813c-a749-d2c3-9187-c6e155f3d407",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "2974b3b1-39da-4b21-9906-566ff702544f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "c6b9813c-a749-d2c3-9187-c6e155f3d407",
							version = 3,
						},
					},
				},
				mechanicTime = 1532.8,
				name = "P7 transition - Magick",
				timeRange = true,
				timelineIndex = 242,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "72d49ac8-cc7c-0002-87b2-cb26078ad339",
				version = 2,
			},
		},
	},
	[248] = 
	{
		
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
									"1eb9efc1-af72-1e69-b8e1-beb5f549423e",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "2ffe544a-458e-5477-a13a-3ed1beebc510",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "1eb9efc1-af72-1e69-b8e1-beb5f549423e",
							version = 3,
						},
					},
				},
				mechanicTime = 1573.9,
				name = "P7 AM1 - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 248,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "a772ea5a-7d11-c2c8-ac81-cf18aeb17c5c",
				version = 2,
			},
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
									"5d5acc17-e5c8-5253-b30c-2a5d8a6972d6",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "32ece645-c0d2-30f8-b155-952a9acc6fb5",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "5d5acc17-e5c8-5253-b30c-2a5d8a6972d6",
							version = 3,
						},
					},
				},
				mechanicTime = 1573.9,
				name = "P7 AM1 - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 248,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "64a482ae-bbd3-00cc-8c8a-239ed6fedeb4",
				version = 2,
			},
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
									"4cd2dce6-c209-b1a3-8e72-d4d3b478f007",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "8ce522c7-fe99-7816-86ef-aab780db417f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p7==2 and options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "4cd2dce6-c209-b1a3-8e72-d4d3b478f007",
							version = 3,
						},
					},
				},
				mechanicTime = 1573.9,
				name = "P7 AM1 - Dismantle",
				timeRange = true,
				timelineIndex = 248,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e4924c02-3ea1-f657-886f-a67b76b8742d",
				version = 2,
			},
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
									"af3883fc-fbfc-fc1b-a000-bf208be83a8c",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "bff59d66-5613-20d5-8230-d05c16ada5c9",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "af3883fc-fbfc-fc1b-a000-bf208be83a8c",
							version = 3,
						},
					},
				},
				mechanicTime = 1573.9,
				name = "P7 AM1 - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 248,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "7e6e039b-c2fc-b3b0-ab07-49903f6756c6",
				version = 2,
			},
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
									"228aaed2-59c2-3dfe-a1a0-ec277cbdf801",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "9c12c85a-0e31-816a-9031-7921f7f0ddda",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary and options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "228aaed2-59c2-3dfe-a1a0-ec277cbdf801",
							version = 3,
						},
					},
				},
				mechanicTime = 1573.9,
				name = "P7 AM1 - Addle (Primary)",
				timeRange = true,
				timelineIndex = 248,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e241fd02-10d0-22f8-b4f5-29cbcf69946a",
				version = 2,
			},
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
									"b3d740bd-797b-ec7c-9f6e-bd49ff43153a",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "83f95bd7-1ea8-db6e-b50e-2526fa8bf712",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary and options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "b3d740bd-797b-ec7c-9f6e-bd49ff43153a",
							version = 3,
						},
					},
				},
				mechanicTime = 1573.9,
				name = "P7 AM1 - Feint (Primary)",
				timeRange = true,
				timelineIndex = 248,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "be94e355-957e-7fec-90db-291bae54c7eb",
				version = 2,
			},
		},
	},
	[252] = 
	{
		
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
									"633d1863-067a-9853-a614-031e7c3b6521",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "533da42a-b023-3aee-8557-ad1b148bd0e4",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "633d1863-067a-9853-a614-031e7c3b6521",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "5f0eaf74-bc0b-5616-b307-b1a9fbd76985",
				version = 2,
			},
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
									"a5fd3e61-3983-7770-92be-4d7a20696e6e",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "158ba905-4b27-a311-a056-54c4ddedd3fd",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "a5fd3e61-3983-7770-92be-4d7a20696e6e",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "b23e2dac-c985-a392-96c5-b7498c6cf599",
				version = 2,
			},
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
									"ec19fd86-fb9b-2741-b0f3-1dda401b6f30",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "8a309e7c-c66d-1108-863b-cafcf4f70b1e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p7==2 and options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "ec19fd86-fb9b-2741-b0f3-1dda401b6f30",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Dismantle",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "74a17eab-9af9-7524-9756-44c0c6c22ce4",
				version = 2,
			},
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
									"65583c6b-21a4-ba37-a36a-a2ead08511c7",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "922c5021-3706-c4d7-b073-52a535ee2003",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "65583c6b-21a4-ba37-a36a-a2ead08511c7",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "106b31e8-8c94-4696-afa3-33bda16ef71c",
				version = 2,
			},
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
									"30d70195-0d72-a3ee-a2a7-8c31f919f81b",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "16d00e0f-48ca-420f-af60-af4e3d882034",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "30d70195-0d72-a3ee-a2a7-8c31f919f81b",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Magick",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "fa4c28f1-6cbc-54ca-84c6-32629396253d",
				version = 2,
			},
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
									"7915f636-4966-cdc2-99b8-e656f0b167a7",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "f5da18c4-650b-fcd8-9e25-13c9783e22cb",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary and options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "7915f636-4966-cdc2-99b8-e656f0b167a7",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "6c075c06-86eb-0a17-bde0-d00fd62491d9",
				version = 2,
			},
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
									"73d23335-bb99-9e11-9200-c8c000c94edc",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "5cd8c74b-5ee5-cb53-b9e7-79138594f0f2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "73d23335-bb99-9e11-9200-c8c000c94edc",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "08592137-59b0-7f03-9dcd-6169e0405ccb",
				version = 2,
			},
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
									"3f3fd053-a1ca-095f-972c-bcce5b0d520c",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "e80999b8-57f5-b5f1-a803-bf786975d3b5",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary and options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "3f3fd053-a1ca-095f-972c-bcce5b0d520c",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "783047f7-3774-cc03-81bc-873adbae4c4c",
				version = 2,
			},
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
									"2ea81526-59ce-d6c9-8743-f52118669cd1",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "bcccbeee-61b9-0f01-8b2a-4084395ba76b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "2ea81526-59ce-d6c9-8743-f52118669cd1",
							version = 3,
						},
					},
				},
				mechanicTime = 1600.8,
				name = "P7 Giga1 - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 252,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "7d922454-91e4-71c6-ab57-2165552d4251",
				version = 2,
			},
		},
	},
	[261] = 
	{
		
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
									"1e7f4aa5-e380-bf96-804d-56027aa680d0",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "c4306f8e-d8f8-9a42-9c66-c2996b86f698",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "1e7f4aa5-e380-bf96-804d-56027aa680d0",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 AM2 after second Trinity - Troubadour (Primary)",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -1,
				timerStartOffset = -5.5,
				uuid = "506bfca6-816c-87be-9cde-4041b7edc7bd",
				version = 2,
			},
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
									"8f1b6eee-8191-cb6b-ad15-24c5097b6118",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_NaturesMinne",
							name = "Nature's Minne",
							uuid = "130c24d9-658c-beb0-a21f-7ec4dcde2158",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "8f1b6eee-8191-cb6b-ad15-24c5097b6118",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 AM2 - Nature's Minne",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "1fb8fedf-9416-f570-9b10-9fe575c52221",
				version = 2,
			},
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
									"d2c89029-32f4-f0f1-970d-2db56094876a",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "fd4af181-7a4e-7abe-b669-a07389ab7e87",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "d2c89029-32f4-f0f1-970d-2db56094876a",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 AM2 after second Trinity - Tactician (Primary)",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -1,
				timerStartOffset = -5.5,
				uuid = "4a85f401-9706-3b33-b8ff-0d3a4b6d5487",
				version = 2,
			},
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
									"addb03a2-730b-c874-88e5-a499ec4899a6",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "8381a70e-9117-2bc9-8d61-3a0ca6aa7776",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p7==1)",
							name = "Mitigation assignment",
							uuid = "addb03a2-730b-c874-88e5-a499ec4899a6",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 AM2 - Dismantle",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "a5ccbd5e-ba2a-8a05-8d4d-1f50c967e6ca",
				version = 2,
			},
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
									"3e8a98fd-aeca-fe5b-89d6-bcb1912e80d6",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "8c93c600-e43a-fc20-a58a-2d6cafc14b8a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "3e8a98fd-aeca-fe5b-89d6-bcb1912e80d6",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 AM2 after second Trinity - Shield Samba (Primary)",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -1,
				timerStartOffset = -5.5,
				uuid = "8cf7735f-12cb-f388-9fc2-841c8eafc6df",
				version = 2,
			},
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
									"a200355d-4371-5c7e-bbef-0d227110b752",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "26ab8870-08f3-afc1-a2b3-070a58d9fff2",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "a200355d-4371-5c7e-bbef-0d227110b752",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 AM2 - Magick",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "fc6b3d23-66e1-4c41-9df5-7ec3f59fd37a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 7405,
							conditions = 
							{
								
								{
									"9996c00f-dd94-1b56-8225-ea4c9e4fb63e",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Troubadour",
							uuid = "9e5c03c1-ce02-d8b8-b66a-38279dba1f9a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn options.ranged==1 and options.p7==1",
							name = "Primary ranged assignment",
							uuid = "9996c00f-dd94-1b56-8225-ea4c9e4fb63e",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 early AM2 - Troubadour (Primary, bypass weave)",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -7.3,
				timerStartOffset = -8,
				uuid = "4a993036-be3e-2690-a473-6c2cb4f8ad32",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 16889,
							conditions = 
							{
								
								{
									"95504646-fb4f-05ba-9c96-0e5e4fc06162",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Tactician",
							uuid = "8057ce52-b954-bc78-ae8f-090b969fdaee",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn options.ranged==1 and options.p7==1",
							name = "Primary ranged assignment",
							uuid = "95504646-fb4f-05ba-9c96-0e5e4fc06162",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 early AM2 - Tactician (Primary, bypass weave)",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -7.3,
				timerStartOffset = -8,
				uuid = "c15e23bf-c674-66f8-8e74-4ba2ab37e1f5",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 16012,
							conditions = 
							{
								
								{
									"afc0c0d2-12d8-4b32-b004-6bf1306ba30e",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Shield Samba",
							uuid = "978dc700-38e6-b942-af86-03953c0e11c1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn options.ranged==1 and options.p7==1",
							name = "Primary ranged assignment",
							uuid = "afc0c0d2-12d8-4b32-b004-6bf1306ba30e",
							version = 3,
						},
					},
				},
				mechanicTime = 1652.9,
				name = "P7 early AM2 - Shield Samba (Primary, bypass weave)",
				timeRange = true,
				timelineIndex = 261,
				timerEndOffset = -7.3,
				timerStartOffset = -8,
				uuid = "671a1896-3e4c-20fa-83a2-fd463fc44c0f",
				version = 2,
			},
		},
	},
	[265] = 
	{
		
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
									"effbdc88-bb16-36c9-9291-6bc6bbed350f",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "8f0dadc9-408b-f2aa-af0e-af1a9a17277a",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "effbdc88-bb16-36c9-9291-6bc6bbed350f",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "a3a4acac-022a-15e1-843a-5213498cb7c8",
				version = 2,
			},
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
									"173891c8-2965-33ce-8718-57d062777779",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "d50c758e-600c-5179-9d54-37d22113b417",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "173891c8-2965-33ce-8718-57d062777779",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "132774cb-9602-ccef-a275-7bba2760d4cd",
				version = 2,
			},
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
									"c364883f-cb03-0f62-a59a-687de1786826",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "1ad62e7f-306d-2112-acc9-e9ef2d1ebd34",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p7==2 and options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "c364883f-cb03-0f62-a59a-687de1786826",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Dismantle",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "1aab3d7f-28a1-f539-b478-5fa81c4daeb3",
				version = 2,
			},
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
									"e9a8d94a-3b05-2079-9530-19de8b1d3797",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "5d16a53b-16f0-2d3b-9b65-5080030323f8",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==1)",
							name = "Mitigation assignment",
							uuid = "e9a8d94a-3b05-2079-9530-19de8b1d3797",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "f4a673a0-32b4-68d9-a8e2-e4db7cd48389",
				version = 2,
			},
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
									"a69276de-5cdf-5489-ac87-6d6f6b4d86d5",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_Improvisation",
							name = "Improv",
							uuid = "3b71bdc7-bb4a-c8d6-8aca-37c2b12cd29e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (true)",
							name = "Mitigation assignment",
							uuid = "a69276de-5cdf-5489-ac87-6d6f6b4d86d5",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Improv",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "7b43fee1-4373-c9e9-adf5-c7662a74a70b",
				version = 2,
			},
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
									"844a9b11-27c9-58ae-ab0a-41e957ca3b67",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "622527ea-c866-453f-a7e9-018237496026",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary and options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "844a9b11-27c9-58ae-ab0a-41e957ca3b67",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Addle (Primary)",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "43565369-ead5-10dc-b7e5-9b129070dfbc",
				version = 2,
			},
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
									"16152552-5dbc-e49b-87b1-886b2daac6e0",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "95240463-5225-4675-a9fc-c1fe4f8cdce0",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary and options.barrier==1)",
							name = "Mitigation assignment",
							uuid = "16152552-5dbc-e49b-87b1-886b2daac6e0",
							version = 3,
						},
					},
				},
				mechanicTime = 1680.9,
				name = "P7 Giga2 - Feint (Primary)",
				timeRange = true,
				timelineIndex = 265,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "9201d4b6-4d02-ba4c-8b9f-b907240fea66",
				version = 2,
			},
		},
	},
	[274] = 
	{
		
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
									"11756577-0329-1154-96c0-1d7d886ebfb7",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "15dbad87-50c6-7998-bc91-1d25eaf63382",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "11756577-0329-1154-96c0-1d7d886ebfb7",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 after opening hit - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = 2,
				timerStartOffset = 0.35,
				uuid = "a559f03c-11ed-a9ef-bdf0-003c04342624",
				version = 2,
			},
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
									"d3f500f6-e2ea-c827-805f-2f0c2aba2711",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
							name = "Troubadour",
							uuid = "1f800914-0458-e484-9b1e-f43f35739ed4",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "d3f500f6-e2ea-c827-805f-2f0c2aba2711",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Troubadour (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "9a1a7593-1161-4715-8128-f63a287c3af8",
				version = 2,
			},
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
									"017bbb0c-8644-903b-b036-202a24ca3804",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "d3b36808-e75a-3ec7-9f14-7891965adaaa",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "017bbb0c-8644-903b-b036-202a24ca3804",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 after opening hit - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = 2,
				timerStartOffset = 0.35,
				uuid = "162150cc-dcf7-4228-9390-3e083f7beb91",
				version = 2,
			},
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
									"9ef2d99b-2868-11ed-af05-2a21fa6d4d06",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							name = "Tactician",
							uuid = "7f5266b5-4e4a-4a1b-b1e6-e3e469c3cde3",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "9ef2d99b-2868-11ed-af05-2a21fa6d4d06",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Tactician (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "bf235aec-0d94-24f5-aea4-4cc931b41091",
				version = 2,
			},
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
									"773a391e-a0f4-47ac-ba49-9f8f28757e65",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							name = "Dismantle",
							uuid = "d7d3d42e-ec48-9ac4-8c24-9f54fa87ee50",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.p7==2 and options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "773a391e-a0f4-47ac-ba49-9f8f28757e65",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Dismantle",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "11cc6722-73a6-fa89-a896-ff56324ac795",
				version = 2,
			},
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
									"f15f9cf0-6744-7410-8d63-217d75cc3926",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "45ce4c6b-73f5-ae16-a6bd-8517803583ed",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==1 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "f15f9cf0-6744-7410-8d63-217d75cc3926",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 after opening hit - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = 2,
				timerStartOffset = 0.35,
				uuid = "1aede768-6abe-838d-a329-8012397a329e",
				version = 2,
			},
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
									"72d55fc1-48fd-4419-b07d-7ae254cc6a62",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							name = "Shield Samba",
							uuid = "37a7fad5-850b-b4ed-83b0-9808d207ce2f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.ranged==2 and options.p7==2)",
							name = "Mitigation assignment",
							uuid = "72d55fc1-48fd-4419-b07d-7ae254cc6a62",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Shield Samba (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "3cea6ce1-53a3-6741-98b6-57e0fdee2e71",
				version = 2,
			},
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
									"cf88b45d-fa5c-9899-b42c-f5afe6dd3c3c",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
							name = "Magick",
							uuid = "d51f1318-301f-c1ac-868e-8f03900a1f43",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=35 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn not not (options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "cf88b45d-fa5c-9899-b42c-f5afe6dd3c3c",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Magick",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "1c0d2f55-0d3c-4ed4-ba93-1c065a4fb358",
				version = 2,
			},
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
									"0c83a11f-d8df-bbc6-9a09-5ca74e8d06dd",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "dd3cae2c-ccc2-cf47-ab69-f39b67d44c76",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (primary and options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "0c83a11f-d8df-bbc6-9a09-5ca74e8d06dd",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "e59c1e08-b580-c5b7-8c00-0f70ac7836bd",
				version = 2,
			},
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
									"f6ee1217-3935-0fd4-9086-68face91aa30",
									true,
								},
							},
							gVar = "ACR_RikuRDM3_Hotbar_Addle",
							name = "Addle",
							uuid = "026746d0-4f05-ebde-98fb-3ee7a255075b",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[25]=true,[27]=true,[35]=true,[42]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal primary=options.role==1\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "f6ee1217-3935-0fd4-9086-68face91aa30",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Addle (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "760919bb-3bda-4b0f-8ab4-856f017acdb3",
				version = 2,
			},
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
									"d71fb29c-0bcc-7901-bda8-fbff66710d0d",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "37c5ad61-f8be-3b66-934d-94727d19c64e",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (primary and options.barrier==2)",
							name = "Mitigation assignment",
							uuid = "d71fb29c-0bcc-7901-bda8-fbff66710d0d",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "2d8e2bdd-50c9-5f79-9fae-3a581c0082ee",
				version = 2,
			},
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
									"81c12c92-1e38-f1fe-9692-90ac3d4732a3",
									true,
								},
							},
							gVar = "ACR_RikuDRG3_Hotbar_Feint",
							name = "Feint",
							uuid = "9e238394-76d9-d94e-b85b-5a858afeb21f",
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
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or not ({[20]=true,[22]=true,[30]=true,[34]=true,[39]=true,[41]=true})[p.job] then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nlocal roster=AnyoneCore and AnyoneCore.Roster\nlocal slot=roster and roster.current() and roster.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" then return false end\nlocal primary=slot==\"M1\"\nreturn not not (not primary)",
							name = "Mitigation assignment",
							uuid = "81c12c92-1e38-f1fe-9692-90ac3d4732a3",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 AM3 - Feint (Secondary)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = -0.8,
				timerStartOffset = -3.5,
				uuid = "fd126062-8ea2-c079-8ebb-d552d2d934d9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 7405,
							conditions = 
							{
								
								{
									"6e3b475e-44df-0c2d-917c-2a32531f8e80",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Troubadour",
							uuid = "756479cd-95fa-7515-9246-bab1a2f3916c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=23 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn options.ranged==1 and options.p7==1",
							name = "Primary ranged assignment",
							uuid = "6e3b475e-44df-0c2d-917c-2a32531f8e80",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 late AM3 - Troubadour (Primary, bypass weave)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = 5.8,
				timerStartOffset = 2.05,
				uuid = "fad5dcbc-7a7e-4f05-8a0c-4ea95bf8031c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 16889,
							conditions = 
							{
								
								{
									"8b01978a-a0c6-9cf7-bc4d-eeb348c223e5",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Tactician",
							uuid = "495dea34-b253-6d7e-b60f-10893e27837e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=31 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn options.ranged==1 and options.p7==1",
							name = "Primary ranged assignment",
							uuid = "8b01978a-a0c6-9cf7-bc4d-eeb348c223e5",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 late AM3 - Tactician (Primary, bypass weave)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = 5.8,
				timerStartOffset = 2.05,
				uuid = "ccfa42fe-7869-4487-b890-3e4e2c062bca",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							actionID = 16012,
							conditions = 
							{
								
								{
									"95c065be-5078-f9bc-872e-32bc41d7eec5",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Shield Samba",
							uuid = "7346c4fa-1b1f-65f0-a97d-519620e5cd24",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=968 or p.job~=38 then return false end\nlocal options=_G.LPDU_DSR_Mits\nif not options then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..\"LPDU-DSR-mits.lua\"\n local saved=FileExists(path) and FileLoad(path)\n options={ranged=1,role=1,barrier=1,p7=1,p2barrier=1,minne=1,improv=1,heel=false}\n for key,default in pairs(options) do\n  local value=type(saved)==\"table\" and saved[key]\n  if type(value)==type(default) and (type(value)~=\"number\" or value==1 or value==2) then options[key]=value end\n end\n _G.LPDU_DSR_Mits=options\nend\nreturn options.ranged==1 and options.p7==1",
							name = "Primary ranged assignment",
							uuid = "95c065be-5078-f9bc-872e-32bc41d7eec5",
							version = 3,
						},
					},
				},
				mechanicTime = 1732.9,
				name = "P7 late AM3 - Shield Samba (Primary, bypass weave)",
				timeRange = true,
				timelineIndex = 274,
				timerEndOffset = 5.8,
				timerStartOffset = 2.05,
				uuid = "d05f15c2-39e4-535e-8fb5-a50478224962",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "dsw",
	version = "1.0.5",
}



return tbl