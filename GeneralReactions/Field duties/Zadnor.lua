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
						actionID = 22352,
						conditions = 
						{
							
							{
								"a7350344-20bb-75a6-82c8-2056839c64a3",
								true,
							},
							
							{
								"5b26806e-e8da-917b-b1fd-66ab3b8e152a",
								true,
							},
							
							{
								"f39a741e-c0f5-6717-92e2-e728600a473c",
								true,
							},
							
							{
								"1811f904-5452-6dd0-9611-692f1e04286a",
								true,
							},
							
							{
								"73afeccd-c8f9-ee35-b077-b41ad44144a1",
								true,
							},
						},
						name = "Lost Flare Star",
						uuid = "a28df6bd-9ebe-cc7a-9975-fefb9f00aa7e",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "a7350344-20bb-75a6-82c8-2056839c64a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						comparator = 2,
						conditionType = 6,
						inRangeValue = 9,
						name = "Target within 9y",
						uuid = "73afeccd-c8f9-ee35-b077-b41ad44144a1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 3,
						mpType = 2,
						mpValue = 9000,
						name = "MP >= 9000",
						uuid = "5b26806e-e8da-917b-b1fd-66ab3b8e152a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						conditionType = 5,
						name = "Target in combat",
						uuid = "f39a741e-c0f5-6717-92e2-e728600a473c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 2,
						buffID = 2440,
						name = "Target missing Flare Star",
						uuid = "1811f904-5452-6dd0-9611-692f1e04286a",
						version = 3,
					},
				},
			},
			name = "[Zadnor] Lost Flare Star (9k MP, no DoT)",
			throttleTime = 1000,
			uuid = "7dfb85b0-1517-9676-8f2a-b60e631b3eca",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 20715,
						conditions = 
						{
							
							{
								"97042ea0-72c2-d1b2-8884-9fe1c36d4563",
								true,
							},
							
							{
								"0c704d54-fff8-65f0-9e9c-3914cd19b73b",
								true,
							},
							
							{
								"f210336b-cc2f-f65b-949a-4fb642200fc7",
								true,
							},
							
							{
								"f1aab346-f6a7-039d-ba64-4c8fa8091250",
								true,
							},
							
							{
								"3b08f009-45a5-3727-9e1d-4f517fb91c54",
								true,
							},
						},
						name = "Lost Font of Magic",
						uuid = "a08795ef-22b4-2432-8777-308ddf114e84",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "97042ea0-72c2-d1b2-8884-9fe1c36d4563",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
						},
						name = "BLM",
						uuid = "0c704d54-fff8-65f0-9e9c-3914cd19b73b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "f210336b-cc2f-f65b-949a-4fb642200fc7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 20715,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Font ready",
						uuid = "f1aab346-f6a7-039d-ba64-4c8fa8091250",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local l = ActionList:Get(1, 3573)\nif not l then return false end\nif not l.isoncd then return true end\nlocal recast = l.recasttime or 120\nreturn (recast - (l.cd or 0)) <= 10",
						name = "Ley Lines <= 10s",
						uuid = "3b08f009-45a5-3727-9e1d-4f517fb91c54",
						version = 3,
					},
				},
			},
			name = "[Zadnor] Lost Font of Magic (Ley Lines <= 10s)",
			throttleTime = 1000,
			uuid = "67d21508-8a99-d234-980a-b66a4195657a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Draws",
			uuid = "195256f8-9fdc-84c1-9f76-bd9e70ad3f78",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Feeling the Burn",
			uuid = "d9747096-3593-0799-8dd6-574270b1c1fd",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ea82b4f8-5ea6-47a8-9689-e78d835b1016",
								true,
							},
							
							{
								"a4a6fff7-9d92-159c-876c-44f4bdb2e7dd",
								true,
							},
						},
						name = "Draw attack",
						uuid = "ad09b003-f69d-4303-8b6c-885873f4d004",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23606]=true,[23612]=true,[23615]=true,[23619]=true,[24658]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "a4a6fff7-9d92-159c-876c-44f4bdb2e7dd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "ea82b4f8-5ea6-47a8-9689-e78d835b1016",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Feeling the Burn",
			eventType = 18,
			name = "[Zadnor CE] Feeling the Burn - draws",
			uuid = "3cf328f0-fea2-e58d-a698-3926787f87a8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "From Beyond the Grave",
			uuid = "0d0e53d0-a109-bd22-aefe-d3cc5de139e0",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[24103]=180}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        -- spreads and stacks aimed at a player follow that player; ground circles stay put\n        if e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n            drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\n        else\n            drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d0a7b15d-ac03-4b72-88d4-801f44f1378e",
								true,
							},
							
							{
								"58724f55-20e0-13bb-ad93-95ec8b4da3c1",
								true,
							},
						},
						name = "Draw attack",
						uuid = "fc26325a-8068-cc82-b9b7-c9abe769877f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24099]=true,[24103]=true,[24104]=true,[24106]=true,[24109]=true,[24111]=true,[24112]=true,[24969]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "58724f55-20e0-13bb-ad93-95ec8b4da3c1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "d0a7b15d-ac03-4b72-88d4-801f44f1378e",
						version = 3,
					},
				},
			},
			displayPath = "Draws/From Beyond the Grave",
			eventType = 18,
			name = "[Zadnor CE] From Beyond the Grave - draws",
			uuid = "eb9c5b30-7088-8672-9c6b-f95d614989ee",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "With Diremite and Main",
			uuid = "07370bf4-66a2-98cc-85ae-e70101e6d6f0",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        -- spreads and stacks aimed at a player follow that player; ground circles stay put\n        if e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n            drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\n        else\n            drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c81acab1-5657-41a5-b0f7-f02074431603",
								true,
							},
							
							{
								"9d81a96b-aeb4-9e78-af18-2c7c6f4749b2",
								true,
							},
						},
						name = "Draw attack",
						uuid = "65bba3da-f1cf-8568-ac2d-b8aef4509177",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24072]=true,[24073]=true,[24074]=true,[24080]=true,[24082]=true,[24087]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "9d81a96b-aeb4-9e78-af18-2c7c6f4749b2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "c81acab1-5657-41a5-b0f7-f02074431603",
						version = 3,
					},
				},
			},
			displayPath = "Draws/With Diremite and Main",
			eventType = 18,
			name = "[Zadnor CE] With Diremite and Main - draws",
			uuid = "b99864ed-5d81-901d-9b7a-80df301a752e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal order=e.markerID-78\nlocal bosses=TensorCore.getEntityGroupList(\"ContentID\",{contentid=9969})\nlocal boss\nfor _,b in pairs(bosses or {}) do if b.alive then boss=b break end end\nif not boss then return end\n-- BossMod: the first lane fires 8.2s after the markers, then one every 2.3s; each is 40 long and 4 wide, aimed from the boss at the marked player\nlocal fire=8200+2300*(order-1)\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\ndrawer:addTimedRectOnEnt(2300,boss.id,40,4,e.entityID,fire-2300,true,false,true)",
						conditions = 
						{
							
							{
								"77eab9b2-6527-4fc3-afde-e629264ee52b",
								true,
							},
							
							{
								"f9475f1f-e25b-8be7-b484-e5aa5926737a",
								true,
							},
						},
						name = "Draw Hailfire lane at the marked player",
						uuid = "bc79afe0-9e6d-d6f1-8695-891d5604c94f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.markerID\nif id<79 or id>82 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975)",
						dequeueIfLuaFalse = true,
						name = "Hailfire marker 1-4",
						uuid = "f9475f1f-e25b-8be7-b484-e5aa5926737a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "77eab9b2-6527-4fc3-afde-e629264ee52b",
						version = 3,
					},
				},
			},
			displayPath = "Draws/With Diremite and Main",
			eventType = 4,
			name = "[Zadnor CE] With Diremite and Main - Hailfire lanes (BossMod)",
			uuid = "202f2603-6f3f-5bd9-b24e-0b82ddb73d70",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Here Comes the Cavalry",
			uuid = "58b7bf86-6926-1145-82d3-3b6856713c6e",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[23931]=120}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        -- spreads and stacks aimed at a player follow that player; ground circles stay put\n        if e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n            drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\n        else\n            drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c18c8a52-7634-4718-b1c5-2d9391b7468e",
								true,
							},
							
							{
								"1aa3e182-1bd1-cd7e-8dd2-f7be67492717",
								true,
							},
						},
						name = "Draw attack",
						uuid = "572429e4-e96a-c4bf-abb8-5acd26f89e41",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23931]=true,[23932]=true,[23936]=true,[23937]=true,[23943]=true,[23945]=true,[23951]=true,[23952]=true,[24872]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "1aa3e182-1bd1-cd7e-8dd2-f7be67492717",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "c18c8a52-7634-4718-b1c5-2d9391b7468e",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Here Comes the Cavalry",
			eventType = 18,
			name = "[Zadnor CE] Here Comes the Cavalry - draws",
			uuid = "47f012f8-20c0-5e59-b29f-b23ed4e2cfdf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "There Would Be Blood",
			uuid = "e06f67b1-06c5-24c0-a22b-2fd560c782a0",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[23579]=90}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"8b6aa661-41be-4b48-89dc-1203548159b1",
								true,
							},
							
							{
								"2f6d1e81-84a0-9237-ba2f-bede42138892",
								true,
							},
						},
						name = "Draw attack",
						uuid = "30c63564-ce78-da6a-a163-47fda68ef806",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[21475]=true,[23568]=true,[23570]=true,[23572]=true,[23579]=true,[24322]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "2f6d1e81-84a0-9237-ba2f-bede42138892",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "8b6aa661-41be-4b48-89dc-1203548159b1",
						version = 3,
					},
				},
			},
			displayPath = "Draws/There Would Be Blood",
			eventType = 18,
			name = "[Zadnor CE] There Would Be Blood - draws",
			uuid = "7517055a-f206-d7f1-bcaa-5480ebceadaf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Never Cry Wolf",
			uuid = "0a9d8aef-ef15-ec8e-bbf7-6775a449b124",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[23592]=20,[23593]=20}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"97153be0-bc1f-4380-a3cb-12be52c7f585",
								true,
							},
							
							{
								"e687a8c8-a3c5-d0ae-bed6-8e5d117e5ddb",
								true,
							},
						},
						name = "Draw attack",
						uuid = "e98dab7b-04a9-9023-bba9-9171851a3ac2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23582]=true,[23583]=true,[23584]=true,[23589]=true,[23592]=true,[23593]=true,[23597]=true,[23601]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "e687a8c8-a3c5-d0ae-bed6-8e5d117e5ddb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "97153be0-bc1f-4380-a3cb-12be52c7f585",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Never Cry Wolf",
			eventType = 18,
			name = "[Zadnor CE] Never Cry Wolf - draws",
			uuid = "1cd90e2f-7a3d-bbdd-8af7-3f2d3a2a0756",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Time to Burn",
			uuid = "449c3dda-ec68-ecf9-b5dd-03ef657de939",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[23958]=90}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"86979d3d-54e9-4077-ad69-4ae77b16067b",
								true,
							},
							
							{
								"a928173e-bce8-45ec-a45d-aff288a824e5",
								true,
							},
						},
						name = "Draw attack",
						uuid = "cb77d900-6079-9e7e-af83-4859abf5079d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23958]=true,[23959]=true,[23960]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "a928173e-bce8-45ec-a45d-aff288a824e5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "86979d3d-54e9-4077-ad69-4ae77b16067b",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Time to Burn",
			eventType = 18,
			name = "[Zadnor CE] Time to Burn - draws",
			uuid = "d0c89d6d-4050-4243-9106-0282566a92c6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Worn to a Shadow",
			uuid = "6ad0fc2b-0952-6a48-9f72-5e9592f508fc",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[24131]=130,[24134]=130}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c1382aa3-d0ba-4e2e-abc5-634b0a29da0b",
								true,
							},
							
							{
								"b33b8cb1-65ad-5ac6-8ebd-e9c697b5eaed",
								true,
							},
						},
						name = "Draw attack",
						uuid = "e80138b4-3d02-de58-889f-0156a462d215",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24127]=true,[24131]=true,[24132]=true,[24134]=true,[24135]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "b33b8cb1-65ad-5ac6-8ebd-e9c697b5eaed",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "c1382aa3-d0ba-4e2e-abc5-634b0a29da0b",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Worn to a Shadow",
			eventType = 18,
			name = "[Zadnor CE] Worn to a Shadow - draws",
			uuid = "203c8c41-cd80-ba60-901c-b0ee50e09461",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "A Familiar Face",
			uuid = "199e9e29-c738-25e8-949c-f52df4dc41fb",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        -- spreads and stacks aimed at a player follow that player; ground circles stay put\n        if e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n            drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\n        else\n            drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7205cc82-6635-45af-a2d1-eb8d5b499065",
								true,
							},
							
							{
								"d0fee26b-d5ac-43dd-bba5-b8aa1b51fc76",
								true,
							},
						},
						name = "Draw attack",
						uuid = "166faf69-d11a-867d-b0a0-4e412213c0cd",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23818]=true,[23819]=true,[23821]=true,[23822]=true,[23823]=true,[23826]=true,[23830]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "d0fee26b-d5ac-43dd-bba5-b8aa1b51fc76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "7205cc82-6635-45af-a2d1-eb8d5b499065",
						version = 3,
					},
				},
			},
			displayPath = "Draws/A Familiar Face",
			eventType = 18,
			name = "[Zadnor CE] A Familiar Face - draws",
			uuid = "90ad56be-e6e8-3e56-b6c6-59399dc072f1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\n-- the first circle is drawn by the sibling reaction; each of the 7 that follow moves 8y along the heading every 0.8s\nlocal dx,dz=math.sin(e.heading),math.cos(e.heading)\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nfor k=1,7 do\n local at=ms+800*k\n -- show only the next four explosions\n local from=math.max(0,at-3200)\n drawer:addTimedCircle(at-from,e.x+dx*8*k,e.y,e.z+dz*8*k,8,from,false,true)\nend",
						conditions = 
						{
							
							{
								"2080c22e-27a3-740c-97d7-931f3ebcd57e",
								true,
							},
							
							{
								"d9ee4856-4274-1cfa-a737-68bc689bab48",
								true,
							},
						},
						name = "Draw the following circles",
						uuid = "5b8816e9-fe37-302f-a717-53c8ad30c6d4",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "2080c22e-27a3-740c-97d7-931f3ebcd57e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID==23819 and not eventArgs.friendly",
						dequeueIfLuaFalse = true,
						name = "Intractable Land first circle",
						uuid = "d9ee4856-4274-1cfa-a737-68bc689bab48",
						version = 3,
					},
				},
			},
			displayPath = "Draws/A Familiar Face",
			eventType = 18,
			name = "[Zadnor CE] A Familiar Face - Intractable Land exaflare lines",
			uuid = "d29c5f42-0cb4-34e3-bdf8-19bce89f3ef4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Looks to Die For",
			uuid = "9db7d917-b979-e46f-ae17-94201b43e552",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={[23977]=180,[23978]=180}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        -- spreads and stacks aimed at a player follow that player; ground circles stay put\n        if e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n            drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\n        else\n            drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"bbd965d4-1625-4a16-a2ac-9b19a669a5f6",
								true,
							},
							
							{
								"2e5d4ae4-cb5b-38d9-a707-9f64aa83c113",
								true,
							},
						},
						name = "Draw attack",
						uuid = "4f9242cd-bad4-c90a-82f9-fc67cc0db6e5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23968]=true,[23970]=true,[23972]=true,[23976]=true,[23977]=true,[23978]=true,[23984]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "2e5d4ae4-cb5b-38d9-a707-9f64aa83c113",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "bbd965d4-1625-4a16-a2ac-9b19a669a5f6",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Looks to Die For",
			eventType = 18,
			name = "[Zadnor CE] Looks to Die For - draws",
			uuid = "7edac083-3422-6996-9f91-4924cf00eec7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\n-- the first circle is drawn by the sibling reaction; BossMod: 3 more, each 5y further along the heading every 1.1s\nlocal dx,dz=math.sin(e.heading),math.cos(e.heading)\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nfor k=1,3 do\n local at=ms+1100*k\n -- show only the next two explosions\n local from=math.max(0,at-2200)\n drawer:addTimedCircle(at-from,e.x+dx*5*k,e.y,e.z+dz*5*k,5,from,false,true)\nend",
						conditions = 
						{
							
							{
								"ad867606-f770-1b73-8040-dcf1657bd617",
								true,
							},
							
							{
								"ba5327ce-00ef-024b-80b1-01b524c1d851",
								true,
							},
						},
						name = "Draw the following circles",
						uuid = "7236c970-7597-72ab-a744-fe859bbab7e1",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "ad867606-f770-1b73-8040-dcf1657bd617",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID==23972 and not eventArgs.friendly",
						dequeueIfLuaFalse = true,
						name = "Cloud to Ground first circle",
						uuid = "ba5327ce-00ef-024b-80b1-01b524c1d851",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Looks to Die For",
			eventType = 18,
			name = "[Zadnor CE] Looks to Die For - Cloud to Ground exaflare lines",
			uuid = "5079b621-c899-b117-ae63-fbab452d8292",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "On Serpents' Wings (Zirnitra, not in BossMod)",
			uuid = "203b0c14-623b-1564-81f0-150aad0ce418",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d65316dd-1665-494f-99f4-4fbf3c6ad526",
								true,
							},
							
							{
								"50264f3e-bd50-1e9a-80ca-148b12a90cc4",
								true,
							},
						},
						name = "Draw attack",
						uuid = "f83dce6a-b13c-ea93-9728-047cfee6b98a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24151]=true,[24152]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "50264f3e-bd50-1e9a-80ca-148b12a90cc4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "d65316dd-1665-494f-99f4-4fbf3c6ad526",
						version = 3,
					},
				},
			},
			displayPath = "Draws/On Serpents' Wings (Zirnitra, not in BossMod)",
			eventType = 18,
			name = "[Zadnor CE] On Serpents' Wings (Zirnitra, not in BossMod) - draws",
			uuid = "de35e6f8-bcc0-9a6f-a6c8-55ca0b3b076a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Lean, Mean, Magitek Machines",
			uuid = "6da07692-8df5-b34e-be15-f8e562e0185f",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"78a877ed-c266-405e-ac7a-1c03d8dcc34a",
								true,
							},
							
							{
								"a4758618-35b6-49e3-b40c-557d50fcd5ea",
								true,
							},
						},
						name = "Draw attack",
						uuid = "8d7c541d-a9d1-2c57-9c55-42f5a8a648bb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[25100]=true,[25102]=true,[25103]=true,[25105]=true,[25184]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "a4758618-35b6-49e3-b40c-557d50fcd5ea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "78a877ed-c266-405e-ac7a-1c03d8dcc34a",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Lean, Mean, Magitek Machines",
			eventType = 18,
			name = "[Zadnor CE] Lean, Mean, Magitek Machines (not in BossMod) - draws",
			uuid = "9f4155a2-3316-30e8-9fac-8a647ce75892",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "4th-make Famfrit",
			uuid = "fa898619-c398-e4a9-bffa-0b53007a5741",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"f6a04f8f-643e-4eae-8a44-5560c6d83487",
								true,
							},
							
							{
								"9649cb9f-ba11-51eb-a159-6e6688164d2e",
								true,
							},
						},
						name = "Draw attack",
						uuid = "53753c02-1d0d-b87c-883e-fc8a9505538e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24830]=true,[24837]=true,[24985]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "9649cb9f-ba11-51eb-a159-6e6688164d2e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "f6a04f8f-643e-4eae-8a44-5560c6d83487",
						version = 3,
					},
				},
			},
			displayPath = "Draws/4th-make Famfrit",
			eventType = 18,
			name = "[Zadnor CE] 4th-make Famfrit (not in BossMod) - draws",
			uuid = "2d49cbb5-d09a-4be0-ab30-420b9307c5fc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Red Chocobo",
			uuid = "c17608b2-76ca-7403-817f-19074704b7e1",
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
						actionLua = "local e=eventArgs\n-- cone full angles come from BossMod where listed; other cones default to 90 (unverified)\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"339a7688-82c6-48de-bf0a-281be1306bbe",
								true,
							},
							
							{
								"8596f2c0-2b81-23d3-95c1-bc7c689e95ea",
								true,
							},
						},
						name = "Draw attack",
						uuid = "0ef050e1-909f-9919-b382-3e16d966cfe3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24768]=true,[24770]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "8596f2c0-2b81-23d3-95c1-bc7c689e95ea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "339a7688-82c6-48de-bf0a-281be1306bbe",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Red Chocobo",
			eventType = 18,
			name = "[Zadnor CE] Red Chocobo (not in BossMod) - draws",
			uuid = "1a52c1d5-e244-313e-8c67-5a2f8d8dc267",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Dalriada D1 Beasts",
			uuid = "fb33bc0c-9ca2-e6b7-97b0-bb09f02e1bab",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Dalriada D3 Cuchulainn",
			uuid = "56963179-3657-e7e2-87b1-95981e003f51",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Dalriada D4 Saunion and Dawon",
			uuid = "33654508-de05-6b96-bb6c-046d4249e93a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Dalriada D5 Diablo Armament",
			uuid = "8be45d64-15d9-fb3a-88ea-6cfe60e875c3",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal id=e.aoeID\n-- Dalriada D4 (Saunion/Dawon): remember the hazard for the subtractive safe-spot draw\nlocal D4={[23989]=true,[23991]=true,[24019]=true,[24005]=true,[24002]=true,[24701]=true}\nif D4[id] then\n data.dalD4Haz=data.dalD4Haz or {}\n local H,T=data.dalD4Haz,Now()+ms\n if id==23989 then H[#H+1]={k='donut',x=e.x,y=e.y,z=e.z,r=9,r2=60,t=T}\n elseif id==24701 then H[#H+1]={k='donut',x=e.x,y=e.y,z=e.z,r=12,r2=60,t=T}\n elseif id==23991 or id==24019 then\n  -- cross=true on Magitek Crossray: the safe-area draw shows the arena minus the cross while it is active\n  for k=0,3 do H[#H+1]={k='rect',x=e.x,y=e.y,z=e.z,l=e.aoeLength,w=e.aoeWidth,h=e.heading+k*math.pi/2,t=T,cross=(id==23991)} end\n else\n  local att=e.targetAttach and e.targetAttach>0 and not e.isAreaTarget and e.targetAttach or nil\n  H[#H+1]={k='circle',x=e.x,y=e.y,z=e.z,r=(id==24005) and 5 or 6,ent=att,t=T}\n end\nend\nif id==24115 then\n -- Purifying Light: 12y circle that cleanses doom\n drawer:addTimedCircle(ms,e.x,e.y,e.z,12,0,false,true)\n return\nend\nif id==23991 or id==24019 then\n -- Magitek Crossray and Fire Brand: a cross made of two lanes\n for k=0,1 do drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading+k*math.pi/2,0,false,true) drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading+math.pi+k*math.pi/2,0,false,true) end\n return\nend\nif id==24005 or id==24002 or id==24003 then\n -- High-Powered Magitek Ray 5, Anti-Personnel Missile and Missile Salvo 6 (stack, green): on the player while the cast runs, on the ground when it is aimed at a spot\n local r=id==24005 and 5 or 6\n local d=(id==24003) and TensorCore.getStaticDrawer(0x6033FF33,2) or drawer\n if e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n  d:addTimedCircleOnEnt(ms,e.targetAttach,r,0,false,true)\n else\n  d:addTimedCircle(ms,e.x,e.y,e.z,r,0,false,true)\n end\n return\nend\n-- inner and outer radius from BossMod: Soul Purge, Plague of Locusts, Storm Without, Frigid Pulse (x2 alkonost, Dawon), Earthbreaker x2, Far Afield, Magitek Halo, Ultimate Pseudoterror\nlocal d={[24101]={10,30},[23569]={6,40},[23595]={10,40},[24130]={8,25},[24133]={8,25},[24083]={10,20},[24084]={20,30},[23947]={10,30},[24362]={8,25},[24365]={8,25},[24701]={12,60},[23989]={9,60},[23715]={15,70}}\nlocal r=d[id]\nif r then drawer:addTimedDonut(ms,e.x,e.y,e.z,r[1],r[2],0,false,true) end",
						conditions = 
						{
							
							{
								"e1b2c003-dd4a-aa78-a747-49c3ee48389e",
								true,
							},
							
							{
								"ae7d12a6-e18f-86cb-a8df-57cc937c068a",
								true,
							},
						},
						name = "Draw attack",
						uuid = "c289f298-9ef0-0068-8709-59cc62b64c0c",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "e1b2c003-dd4a-aa78-a747-49c3ee48389e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.friendly then return false end\nlocal ids={[24101]=true,[23569]=true,[23595]=true,[24130]=true,[24133]=true,[24083]=true,[24084]=true,[23947]=true,[24115]=true,[24362]=true,[24365]=true,[24701]=true,[23989]=true,[23715]=true,[23991]=true,[24019]=true,[24005]=true,[24002]=true,[24003]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Donut, cross or spread attack",
						uuid = "ae7d12a6-e18f-86cb-a8df-57cc937c068a",
						version = 3,
					},
				},
			},
			displayPath = "Draws",
			eventType = 18,
			name = "[Zadnor CE] Donuts, crosses and spread circles (BossMod)",
			uuid = "e1c957a6-0732-614d-9574-a7e2a22bd8b8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Duels",
			uuid = "820d01f9-7f12-caa2-89f2-67d8273a9b7f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Duels",
			name = "The Broken Blade",
			uuid = "ab163782-7224-6f6b-9486-f2d7bd94a4bd",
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
						actionLua = "local e=eventArgs\nlocal cones={[24253]=90,[24254]=90,[24267]=90}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7874fa14-57b0-456d-a6a0-88a839fd5fb1",
								true,
							},
							
							{
								"b9ba5e28-fa3a-9c1d-8329-41472af9bf57",
								true,
							},
						},
						name = "Draw attack",
						uuid = "e3e9e1d8-dd05-ebd2-a091-133d9a5617fd",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24265]=true,[24266]=true,[24267]=true,[24269]=true,[24271]=true,[24253]=true,[24254]=true,[24258]=true,[24259]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "b9ba5e28-fa3a-9c1d-8329-41472af9bf57",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "7874fa14-57b0-456d-a6a0-88a839fd5fb1",
						version = 3,
					},
				},
			},
			displayPath = "Duels/The Broken Blade",
			eventType = 18,
			name = "[Zadnor CE] The Broken Blade (Dabog) - draws",
			uuid = "c9e32cef-395e-1567-bee7-901e9c0ee064",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"43bf8f55-98e7-4752-93ff-ddc868089564",
								true,
							},
							
							{
								"4bb8ccde-b010-0697-8a13-b8cdce099eb1",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "2bd03344-ee8f-c483-bbd6-f84686526483",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==24258 or eventArgs.aoeID==24259",
						dequeueIfLuaFalse = true,
						name = "CE knockback",
						uuid = "4bb8ccde-b010-0697-8a13-b8cdce099eb1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "43bf8f55-98e7-4752-93ff-ddc868089564",
						version = 3,
					},
				},
			},
			displayPath = "Duels/The Broken Blade",
			eventType = 18,
			name = "[Zadnor CE] The Broken Blade - Comet knockback capture",
			uuid = "cb696d55-2345-9808-845f-241777fb28de",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Duels",
			name = "Head of the Snake",
			uuid = "01aa38c6-ebae-6600-b5b0-8745297076dd",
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
						actionLua = "local e=eventArgs\nlocal cones={}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"73b20066-efcf-4f36-b046-b87601e2f599",
								true,
							},
							
							{
								"9312d659-ec2b-0f25-a1a2-02a49278f345",
								true,
							},
						},
						name = "Draw attack",
						uuid = "806f98e3-ea64-e297-bb8a-33c2fb145738",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23873]=true,[23876]=true,[23877]=true,[23878]=true,[23879]=true,[23881]=true,[23882]=true,[23897]=true,[23898]=true,[23900]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "9312d659-ec2b-0f25-a1a2-02a49278f345",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "73b20066-efcf-4f36-b046-b87601e2f599",
						version = 3,
					},
				},
			},
			displayPath = "Duels/Head of the Snake",
			eventType = 18,
			name = "[Zadnor CE] Head of the Snake (Menenius) - draws",
			uuid = "34f124ec-ec99-4c7b-ab37-9d88b6617091",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Duels",
			name = "Taking the Lyon's Share",
			uuid = "45915d5a-74cb-4989-96f9-9a1af7c49a37",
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
						actionLua = "local e=eventArgs\nlocal cones={[23843]=180}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7e45a061-4613-4aea-8723-114096e2b287",
								true,
							},
							
							{
								"a71efbcb-5b41-4391-a0a5-52dd3159eecb",
								true,
							},
						},
						name = "Draw attack",
						uuid = "61aea769-b3e9-c99d-a68a-43b8fc3d6faf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23837]=true,[23843]=true,[23845]=true,[23848]=true,[23850]=true,[23861]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "a71efbcb-5b41-4391-a0a5-52dd3159eecb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "7e45a061-4613-4aea-8723-114096e2b287",
						version = 3,
					},
				},
			},
			displayPath = "Duels/Taking the Lyon's Share",
			eventType = 18,
			name = "[Zadnor CE] Taking the Lyon's Share (Lyon) - draws",
			uuid = "59f8f931-488b-2710-9adf-17e5f4f18084",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"31f2818c-b15a-4426-8f0d-fcda78b7339f",
								true,
							},
							
							{
								"6f8a6d6f-a7c9-dae9-a25d-e84e8514d23f",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "96d7944c-b027-4f37-b7ea-d303d6c856d6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==23851",
						dequeueIfLuaFalse = true,
						name = "CE knockback",
						uuid = "6f8a6d6f-a7c9-dae9-a25d-e84e8514d23f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "31f2818c-b15a-4426-8f0d-fcda78b7339f",
						version = 3,
					},
				},
			},
			displayPath = "Duels/Taking the Lyon's Share",
			eventType = 18,
			name = "[Zadnor CE] Taking the Lyon's Share - Winds' Peak knockback capture",
			uuid = "3a25c19e-5d13-650b-9cf8-b54ea57f26fb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Knockbacks",
			uuid = "c6403cde-8c13-3c14-a706-f742247acd58",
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
						actionID = 7559,
						conditions = 
						{
							
							{
								"157ef78f-6011-c3d0-9e37-716895339652",
								true,
							},
							
							{
								"30b0037e-81b2-6117-9d55-d8f607d363f9",
								true,
							},
						},
						name = "Surecast",
						uuid = "dd71f201-3d23-8733-bba4-701497bfe7fa",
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
						uuid = "157ef78f-6011-c3d0-9e37-716895339652",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k=data.zadnorKB\nif not k then return false end\nlocal left=k.at-Now()\nif left<-500 then data.zadnorKB=nil return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975 and p.alive and left>300 and left<=5000)",
						dequeueIfLuaFalse = true,
						name = "Knockback within 5 s",
						uuid = "30b0037e-81b2-6117-9d55-d8f607d363f9",
						version = 3,
					},
				},
			},
			displayPath = "Knockbacks",
			name = "[Zadnor] Auto Surecast before knockback",
			throttleTime = 100,
			uuid = "3d486831-2941-5179-828a-786ec923393b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Knockbacks",
			name = "Looks to Die For",
			uuid = "5110a043-f9dc-9eca-956f-a0c3dba694cb",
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
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"69518838-4461-4145-beef-7fceb9e4f2bc",
								true,
							},
							
							{
								"d80d5399-b3d9-c6ae-90e1-628975d93483",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "b6c725ba-1f03-7abb-99be-cb3c7a4c49c9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23970]=true,[23977]=true,[23978]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "CE knockback",
						uuid = "d80d5399-b3d9-c6ae-90e1-628975d93483",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "69518838-4461-4145-beef-7fceb9e4f2bc",
						version = 3,
					},
				},
			},
			displayPath = "Knockbacks/Looks to Die For",
			eventType = 18,
			name = "[Zadnor CE] Looks to Die For - knockback capture",
			uuid = "1f34ab96-1da6-d6c2-8475-700016518519",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Knockbacks",
			name = "With Diremite and Main",
			uuid = "5db9e6eb-38bb-ccf9-96be-2be87ff5fc3b",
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
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"5b75dbba-2199-4462-9b5a-5e6c77cb64a4",
								true,
							},
							
							{
								"bca0f412-6956-c1c1-9f0e-50912e1942e9",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "dd909cf5-a65f-bced-82be-18f222472a0d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==24080",
						dequeueIfLuaFalse = true,
						name = "CE knockback",
						uuid = "bca0f412-6956-c1c1-9f0e-50912e1942e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "5b75dbba-2199-4462-9b5a-5e6c77cb64a4",
						version = 3,
					},
				},
			},
			displayPath = "Knockbacks/With Diremite and Main",
			eventType = 18,
			name = "[Zadnor CE] With Diremite and Main - knockback capture",
			uuid = "b6b720ba-45bc-1d1c-8f13-829a9b5689fa",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Knockbacks",
			name = "4th-make Famfrit",
			uuid = "aad160b0-9f29-6c5a-9e1b-237e0ca6f941",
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
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"841b444f-29bd-43e9-8cdf-78568c57d23a",
								true,
							},
							
							{
								"cba424cf-aa63-2c7f-9ee1-f53c36204ba2",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "89ad231b-d073-b81f-b23e-7e8d6be99cd8",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==24779 or eventArgs.aoeID==24780",
						dequeueIfLuaFalse = true,
						name = "CE knockback",
						uuid = "cba424cf-aa63-2c7f-9ee1-f53c36204ba2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "841b444f-29bd-43e9-8cdf-78568c57d23a",
						version = 3,
					},
				},
			},
			displayPath = "Knockbacks/4th-make Famfrit",
			eventType = 18,
			name = "[Zadnor CE] 4th-make Famfrit - Tsunami knockback capture",
			uuid = "9ac3bbd6-81c1-8bfd-9fd1-01c2e5dbcbdf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Knockbacks",
			name = "On Serpents' Wings",
			uuid = "c36ea538-71bc-d9f6-86ce-3b0513c9fac0",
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
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"e1af94c4-fd52-4f73-b7c5-da303b455c6e",
								true,
							},
							
							{
								"3af1a93d-b860-b332-8051-541206fd3057",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "fe7f59e3-fe69-30ce-951d-030336f9179d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==24148 or eventArgs.aoeID==24149",
						dequeueIfLuaFalse = true,
						name = "CE knockback",
						uuid = "3af1a93d-b860-b332-8051-541206fd3057",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "e1af94c4-fd52-4f73-b7c5-da303b455c6e",
						version = 3,
					},
				},
			},
			displayPath = "Knockbacks/On Serpents' Wings",
			eventType = 18,
			name = "[Zadnor CE] On Serpents' Wings - Turbine knockback capture",
			uuid = "7452079f-457c-5155-856b-79415be37f06",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Knockbacks",
			name = "Dalriada D1 Beasts",
			uuid = "464eb23f-5c11-886a-a0ff-251c735a6804",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Knockbacks",
			name = "Dalriada D5 Diablo Armament",
			uuid = "f9d61ea4-c2b8-ef46-bff3-a8fbf185892f",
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
								"b9875d3d-3eba-6d4c-ae8b-7e8857956d5f",
								true,
							},
							
							{
								"c7f42040-5a19-d836-825c-12cf1dba1f09",
								true,
							},
						},
						name = "Arm's Length",
						uuid = "d7805416-faea-ee85-b310-b32a502c7bdd",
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
						uuid = "b9875d3d-3eba-6d4c-ae8b-7e8857956d5f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k=data.zadnorKB\nif not k then return false end\nlocal left=k.at-Now()\nif left<-500 then data.zadnorKB=nil return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975 and p.alive and left>300 and left<=5000)",
						dequeueIfLuaFalse = true,
						name = "Knockback within 5 s",
						uuid = "c7f42040-5a19-d836-825c-12cf1dba1f09",
						version = 3,
					},
				},
			},
			displayPath = "Knockbacks",
			name = "[Zadnor] Auto Arm's Length before knockback",
			throttleTime = 100,
			uuid = "4b4518d1-07c3-fc5c-9764-be93cd75f242",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local c=GetControl('MYCItemBox')\nif not c then return end\nlocal now=Now()\nif not data.lfcFlags or now-(data.lfcAt or 0)>500 then\n local r=c:GetRawData()\n -- after you take an item out the game overwrites part of this data with fresh counts and the layout\n -- no longer holds the red X flags, so only read it while the category names are in place\n if r and r[9] and r[9].value=='Offensive' then\n  local flags={}\n  -- header: slot counts per category, then 7 values per action: id, action, cost, name, red X, count, 0\n  local k=0\n  for cat=1,7 do\n   local n=r[cat+1] and r[cat+1].value or 0\n   for j=0,n-1 do\n    local b=16+7*k\n    local f,q=r[b+4],r[b+5]\n    if f and q and f.value==1 and q.value>=0 then flags[#flags+1]={cat,j} end\n    k=k+1\n   end\n  end\n  data.lfcFlags=flags\n end\n data.lfcAt=now\nend\nif not data.lfcFlags then return end\nlocal x0,y0=c:GetXY()\nlocal s=(c:GetScale() or 1.2)/1.2\nlocal sw,sh=GUI:GetScreenSize()\nGUI:SetNextWindowPos(0,0)\nGUI:SetNextWindowSize(sw,sh)\nGUI:PushStyleColor(GUI.Col_WindowBg,0,0,0,0)\nGUI:PushStyleVar(GUI.StyleVar_WindowBorderSize,0)\nlocal wf=GUI.WindowFlags_NoTitleBar+GUI.WindowFlags_NoResize+GUI.WindowFlags_NoMove+GUI.WindowFlags_NoScrollbar+GUI.WindowFlags_NoScrollWithMouse+GUI.WindowFlags_NoCollapse+GUI.WindowFlags_NoSavedSettings+GUI.WindowFlags_NoFocusOnAppearing+GUI.WindowFlags_NoBringToFrontOnFocus+GUI.WindowFlags_NoInputs\nif GUI:Begin('##TRLostFindsTint',true,wf) then\n local color=GUI:ColorConvertFloat4ToU32(0.9,0.05,0.05,0.5)\n local size=52*s\n for _,f in ipairs(data.lfcFlags) do\n  local cat,j=f[1],f[2]\n  local x,y\n  if cat<=6 then\n   x=x0+(79+j*58)*s\n   y=y0+(68+(cat-1)*77)*s\n  else\n   x=x0+(76+(j%15)*58)*s\n   y=y0+(529+math.floor(j/15)*57.7)*s\n  end\n  GUI:AddRectFilled(x,y,x+size,y+size,color,4)\n end\nend\nGUI:End()\nGUI:PopStyleVar()\nGUI:PopStyleColor()",
						conditions = 
						{
							
							{
								"d6628031-79fc-e0ac-8dcf-1d2640b8dbd1",
								true,
							},
							
							{
								"db894e90-b0cd-7d0e-b777-ebcf52b009f8",
								true,
							},
						},
						name = "Draw red tint on slots the game marks with a red X",
						uuid = "8c1b87f2-2f5e-9103-97b1-6be841c548c5",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "d6628031-79fc-e0ac-8dcf-1d2640b8dbd1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=GetControl('MYCItemBox')\nif c and c:IsOpen() then return true end\ndata.lfcFlags=nil\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Lost Finds Cache open",
						uuid = "db894e90-b0cd-7d0e-b777-ebcf52b009f8",
						version = 3,
					},
				},
			},
			eventType = 13,
			name = "[Zadnor] Lost Finds Cache - tint unusable actions red",
			uuid = "5274032c-d6a3-6e26-a1ca-722cc1ef1256",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Utility",
			uuid = "f9652de6-54eb-6fba-93ba-dd69f192b99e",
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
						actionLua = "-- CE kill time depends on how many players join, so it is estimated from how fast the boss HP drops.\nlocal A = TensorCore.API.TensorACR\nlocal now = Now()\nif not Player.incombat then\n  ZadnorCEAutoSim = nil\n  self.used = true\n  return\nend\nZadnorCEAutoSimDone = ZadnorCEAutoSimDone or {}\nlocal done = ZadnorCEAutoSimDone\nlocal s = ZadnorCEAutoSim\nlocal nm = s and s.id and TensorCore.mGetEntity(s.id)\nif s and (not nm or not nm.alive or not nm.hp or nm.hp.current <= 0) then\n  done[s.id] = now\n  ZadnorCEAutoSim = nil\n  self.used = true\n  return\nend\nif not s then\n  -- Dalriada bosses have their own fixed kill times ([Dalriada] Boss AutoSim kill time)\n  local deep = Player.pos and Player.pos.y < -350\n  local d1 = {[10212]=true,[10207]=true,[10204]=true,[10205]=true}\n  local low = {[9564]=true,[10004]=true,[10000]=true,[9682]=true,[10192]=true,[10006]=true,[10007]=true}\n  -- The highest-HP enemy in combat within 50y (CE bosses are far bigger than regular mobs).\n  for _, e in pairs(EntityList('alive,attackable,incombat,maxdistance=50') or {}) do\n    if e.hp and e.hp.max >= 2000000 and not (done[e.id] and now - done[e.id] < 600000)\n      and not d1[e.contentid] and not (deep and low[e.contentid])\n      and (not nm or e.hp.max > nm.hp.max) then\n      nm = e\n    end\n  end\n  if not nm then self.used = true return end\n  s = { id = nm.id, name = nm.name, samples = {} }\n  ZadnorCEAutoSim = s\n  local kill = A.getAutoSimTime() + math.max(15, nm.hp.percent * 1.2)\n  A.setAutoSimKillTime(kill)\n  s.kill, s.lastSet = kill, now\nend\nlocal pct = nm.hp.percent\nlocal list = s.samples\nlist[#list + 1] = { t = now, p = pct }\nwhile #list > 2 and now - list[1].t > 30000 do table.remove(list, 1) end\nlocal first = list[1]\nlocal span = (now - first.t) / 1000\nlocal rate = span > 0 and (first.p - pct) / span or 0\nif span >= 6 and rate > 0.02 and now - s.lastSet >= 4000 then\n  local remaining = math.max(5, math.min(900, pct / rate))\n  local kill = A.getAutoSimTime() + remaining\n  if math.abs(kill - s.kill) >= 3 then\n    A.setAutoSimKillTime(kill)\n    s.kill = kill\n  end\n  s.lastSet = now\nend\nself.used = true",
						conditions = 
						{
							
							{
								"d27886b0-de2d-edb6-a86a-f4d24cd5f76b",
								true,
							},
							
							{
								"247b4e04-ad9a-ff52-b150-256aaed1cae1",
								true,
							},
						},
						name = "Track CE HP and set kill time",
						uuid = "dfb3a003-b384-4688-96b8-c66cc279c561",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local m = Player and Player.localmapid\nif m ~= 975 then\n  ZadnorCEAutoSim = nil\n  ZadnorCEAutoSimDone = nil\n  return false\nend\n-- Already tracking: keep running so the action can update or clear the state.\nif ZadnorCEAutoSim then return true end\nif not Player.incombat then return false end\n-- Dalriada bosses have their own fixed kill times ([Dalriada] Boss AutoSim kill time)\nlocal deep = Player.pos and Player.pos.y < -350\nlocal d1 = {[10212]=true,[10207]=true,[10204]=true,[10205]=true}\nlocal low = {[9564]=true,[10004]=true,[10000]=true,[9682]=true,[10192]=true,[10006]=true,[10007]=true}\n-- CE bosses are far bigger than regular Zadnor mobs (up to about 550k HP; Hedetet has 13M).\nlocal done = ZadnorCEAutoSimDone or {}\nlocal now = Now()\nfor _, e in pairs(EntityList('alive,attackable,incombat,maxdistance=50') or {}) do\n  if e.hp and e.hp.max >= 2000000 and not (done[e.id] and now - done[e.id] < 600000)\n    and not d1[e.contentid] and not (deep and low[e.contentid]) then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Zadnor, in combat with a CE-sized enemy, or tracking",
						uuid = "d27886b0-de2d-edb6-a86a-f4d24cd5f76b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "247b4e04-ad9a-ff52-b150-256aaed1cae1",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Utility] Zadnor - CE AutoSim kill time",
			throttleTime = 2000,
			uuid = "b5fecedd-ea0f-305a-b8ed-aecdee30b93a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s = ZadnorCEEcho\nif s then\n  -- Map sheet row of Zadnor, needed to place the map flag.\n  local mapRow = Player.mapid\n  for _, fate in ipairs(s.pending) do\n    local text = fate.text\n    -- <flag> turns into a clickable link to the flag just placed on the FATE.\n    if fate.x and fate.z and SetMapFlagPosition(mapRow, 975, fate.x, fate.z) then\n      text = text .. ' <flag>'\n    end\n    SendTextCommand('/e ' .. text)\n  end\n  s.pending = {}\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ed9cba76-0a76-f90d-ad66-6b322879f8da",
								true,
							},
						},
						name = "Echo FATE name and flag",
						uuid = "75570f1c-496e-fce2-8f3e-03c6f4c8ded3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local map = Player and Player.localmapid\nif map ~= 975 then\n  ZadnorCEEcho = nil\n  return false\nend\n-- Settings are shared with the Zadnor settings window; load them here too in case it has not run yet.\nif not ZadnorSettings then\n  local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\ZadnorSettings.lua]]\n  ZadnorSettings = FileExists(path) and FileLoad(path) or {}\n  if type(ZadnorSettings) ~= 'table' then ZadnorSettings = {} end\nend\nif ZadnorSettings.fateEcho == false then\n  ZadnorCEEcho = nil\n  return false\nend\nlocal now = Now()\nlocal s = ZadnorCEEcho\nif not s then\n  -- FATEs already up during the first 10s after entering are recorded without an echo.\n  s = { seen = {}, pending = {}, quietUntil = now + 10000, nextScan = 0 }\n  ZadnorCEEcho = s\nend\nif now >= s.nextScan then\n  s.nextScan = now + 2000\n  for _, f in pairs(MFateList() or {}) do\n    if f.id and f.name and f.name ~= '' then\n      local last = s.seen[f.id]\n      if not last or now - last > 60000 then\n        if now >= s.quietUntil then\n          s.pending[#s.pending + 1] = { text = 'Fate up: ' .. f.name .. ' (Lv ' .. tostring(f.level) .. ')', x = f.x, z = f.z }\n        end\n      end\n      s.seen[f.id] = now\n    end\n  end\nend\nreturn #s.pending > 0",
						dequeueIfLuaFalse = true,
						name = "New FATE up",
						uuid = "ed9cba76-0a76-f90d-ad66-6b322879f8da",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Utility] Zadnor - FATE pop echo",
			throttleTime = 2000,
			uuid = "4c36ea1a-73e3-31d7-8ccc-f61543c19816",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. [[ZadnorSettings.lua]]\nif not ZadnorSettings then\n  ZadnorSettings = FileExists(path) and FileLoad(path) or {}\n  if type(ZadnorSettings) ~= 'table' then ZadnorSettings = {} end\nend\nlocal s = ZadnorSettings\nif type(s.fateEcho) ~= 'boolean' then\n  s.fateEcho = true\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path, s)\nend\nGUI:SetNextWindowSize(260, 0, GUI.SetCond_Once)\nlocal visible = GUI:Begin('Zadnor Settings###ZadnorSettings', true, GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n  local value, changed = GUI:Checkbox('Echo new FATEs with map flag##ZadnorFateEcho', s.fateEcho)\n  if changed then\n    s.fateEcho = value\n    if not FolderExists(folder) then FolderCreate(folder) end\n    FileSave(path, s)\n  end\n  if GUI:IsItemHovered() then GUI:SetTooltip('Echo a message with a clickable map flag when a FATE spawns in Zadnor') end\nend\nGUI:End()",
						conditions = 
						{
							
							{
								"6407371c-d236-78bc-8209-2cf3340dfbe3",
								true,
							},
						},
						name = "Draw Zadnor settings",
						uuid = "bd1700bc-2df9-b7ca-b3b3-2d12994adedc",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "6407371c-d236-78bc-8209-2cf3340dfbe3",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			eventType = 13,
			name = "[Zadnor] Settings window",
			uuid = "da0c5012-85a7-cc6c-8655-a09a504e8f0a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 20706,
						conditions = 
						{
							
							{
								"17496cd4-b609-3aba-9fb7-072a2f8c3c3f",
								true,
							},
							
							{
								"5e77f06f-2aff-30eb-8399-547e3087dc71",
								true,
							},
							
							{
								"a1fd95c4-7f1e-5e85-b6f3-ff52a7bf1027",
								true,
							},
							
							{
								"bc81f798-074b-9104-824a-142822cdc063",
								true,
							},
						},
						name = "Lost Spellforge",
						targetType = "Detection Target",
						uuid = "e20c464c-9fdf-380b-85bf-56b86a5ec9de",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "17496cd4-b609-3aba-9fb7-072a2f8c3c3f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "5e77f06f-2aff-30eb-8399-547e3087dc71",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local t = Player and Player:GetTarget()\nif not (t and t.buffs) then return false end\nfor _, b in pairs(t.buffs) do\n  if b.id == 2370 then return true end\nend\nreturn false",
						name = "Target has Magical Aversion",
						uuid = "a1fd95c4-7f1e-5e85-b6f3-ff52a7bf1027",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Party",
						conditionType = 8,
						jobIDList = 
						{
							1,
							2,
							3,
							4,
							5,
							19,
							20,
							21,
							22,
							23,
							29,
							30,
							31,
							32,
							34,
							37,
							38,
							39,
							41,
						},
						name = "Non-caster job",
						partyTargetType = "Detection Target",
						uuid = "06ef731d-8de8-5bc4-9593-26b805a36fff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 2,
						buffID = 2338,
						category = "Party",
						name = "No Lost Spellforge",
						partyTargetType = "Detection Target",
						uuid = "42f0a168-c875-186c-9538-6d822b27a7ed",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"06ef731d-8de8-5bc4-9593-26b805a36fff",
								true,
							},
							
							{
								"42f0a168-c875-186c-9538-6d822b27a7ed",
								true,
							},
						},
						filterTargetType = "Party",
						name = "Needs Spellforge",
						uuid = "bc81f798-074b-9104-824a-142822cdc063",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Zadnor] Lost Spellforge (non-casters, Magical Aversion target)",
			throttleTime = 1000,
			uuid = "4415ee21-323f-9fa4-acce-388f1ec4cdd9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Dalriada",
			uuid = "0ac12958-84a8-92c7-a5ec-3da85d6043a9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "D1 Beasts",
			uuid = "13ec8f66-79f4-4f8b-9c59-b552eefcaddf",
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
						actionLua = "local e=eventArgs\nlocal cones={[24363]=130,[24366]=130}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"97c5b9db-0393-4283-86a4-b2fe54f78203",
								true,
							},
							
							{
								"7a0be7fb-b0ac-5682-b39b-ca1aec10eac6",
								true,
							},
						},
						name = "Draw attack",
						uuid = "3c5a189f-5733-29c4-a161-b0fd0bfa77ed",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\n-- Terminus Est (24327), Painful Gust (24364), Frigid Pulse and Stormcall orbs (24359) have their own reactions\nlocal ids={[24337]=true,[24345]=true,[24334]=true,[24363]=true,[24366]=true,[24357]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This boss attack",
						uuid = "7a0be7fb-b0ac-5682-b39b-ca1aec10eac6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "97c5b9db-0393-4283-86a4-b2fe54f78203",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 18,
			name = "[Zadnor CE] Dalriada D1 Beasts - draws",
			uuid = "01c9c2d2-3119-5c92-9015-fc56db7213fc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"a7547186-990d-4131-a850-4834b1f27ba3",
								true,
							},
							
							{
								"7d842786-2f7c-d9be-a2e5-caa314e2dc9f",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "2ec86cea-3ee3-90ab-b163-3831a740360d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==24341",
						dequeueIfLuaFalse = true,
						name = "Boss knockback",
						uuid = "7d842786-2f7c-d9be-a2e5-caa314e2dc9f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "a7547186-990d-4131-a850-4834b1f27ba3",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 18,
			name = "[Zadnor CE] Dalriada D1 Turbine - knockback capture",
			uuid = "702356a6-9e2c-7d49-acf2-256d1b98bd33",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- BossMod D1Beasts Wind: 40y knockback 0.7s after the 8s cast (log 10-12-2026: cast start 151.8, hit 160.3); feeds the Auto Arm's Length / Surecast reactions\ndata.zadnorKB={at=Now()+math.floor(eventArgs.channelTimeMax*1000)+700}\nself.used=true",
						conditions = 
						{
							
							{
								"e55c3619-0b1e-3fb2-bea7-06bc45898d87",
								true,
							},
							
							{
								"ed45067f-dec6-2fb8-831e-768c47d16e43",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "ee24cd90-c297-5bb4-8bda-0b7e9fef761d",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "e55c3619-0b1e-3fb2-bea7-06bc45898d87",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn id==24353 or id==24354",
						dequeueIfLuaFalse = true,
						name = "North or South Wind cast",
						uuid = "ed45067f-dec6-2fb8-831e-768c47d16e43",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 3,
			name = "[Dalriada D1] North/South Wind - knockback capture",
			uuid = "41546006-b3c0-dab5-a8d9-e0fe883d4445",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod D1Beasts BallisticImpact: icon 261 on helpers, 24x24 square centred on each; one wave of 2 every ~3 s, each hits ~12-13 s after its marker (log 0829-975-2)\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\nlocal pos=e.pos\nif pos.y<290 or pos.y>315 then return end\ndata.dalMissile=data.dalMissile or {}\nlocal q=data.dalMissile\nlocal now=Now()\nfor i=1,#q do if math.abs(q[i].x-pos.x)<1 and math.abs(q[i].z-pos.z)<1 and now-q[i].t<2000 then return end end\nq[#q+1]={x=pos.x,y=pos.y,z=pos.z,t=now}",
						conditions = 
						{
							
							{
								"2ae9bddc-b7e6-4ad1-a43a-2ee0e1e81adf",
								true,
							},
							
							{
								"abbbd162-8173-468f-9b6e-c377428d1a19",
								true,
							},
						},
						name = "Queue 24x24 square at the marked helper",
						uuid = "8c34ca91-f430-82a2-a940-17d459855651",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.markerID ~= 261 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975)",
						dequeueIfLuaFalse = true,
						name = "Ballistic Impact marker 261",
						uuid = "abbbd162-8173-468f-9b6e-c377428d1a19",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "2ae9bddc-b7e6-4ad1-a43a-2ee0e1e81adf",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 4,
			name = "[Dalriada D1] Anti-personnel Missile - queue marked squares",
			uuid = "8bb24c83-daef-5a9f-b7e1-59954f4b6d30",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal q=data.dalMissile\nif not q then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal idx\nif e and e.pos then\n  for i=1,#q do if math.abs(q[i].x-e.pos.x)<1.5 and math.abs(q[i].z-e.pos.z)<1.5 then idx=i break end end\nend\ntable.remove(q, idx or 1)\nif #q==0 then data.dalMissile=nil end",
						conditions = 
						{
							
							{
								"c4457057-11dd-4d63-aefa-ba21b4c0476a",
								true,
							},
							
							{
								"1f7c96a3-b45d-1c29-806e-ee1a834b252a",
								true,
							},
						},
						name = "Drop the square that hit",
						uuid = "7517ab6b-eb85-d508-b51e-4f65ad32a057",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID ~= 24334 then return false end\nreturn not not (data and data.dalMissile)",
						dequeueIfLuaFalse = true,
						name = "Ballistic Impact 24334 with squares queued",
						uuid = "1f7c96a3-b45d-1c29-806e-ee1a834b252a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "c4457057-11dd-4d63-aefa-ba21b4c0476a",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 2,
			name = "[Dalriada D1] Anti-personnel Missile - remove square on impact",
			uuid = "c13787d7-882d-12bf-830e-78ce4ae5e7f1",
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
			displayPath = "Dalriada/D1 Beasts",
			eventType = 12,
			execute = "-- Draws only the oldest queued wave (squares marked within 1.5 s of each other); the next wave shows once it lands.\nif not data then return end\nlocal q=data.dalMissile\nif not q or not q[1] then return end\nlocal now=Now()\nwhile q[1] and now-q[1].t>15000 do table.remove(q,1) end\nif not q[1] then data.dalMissile=nil return end\nlocal t0=q[1].t\nlocal dr=TensorCore.getMoogleFlatDrawer()\nfor i=1,#q do\n  local e=q[i]\n  -- addRect: XYZ is the bottom centre, heading 0 extends towards +z\n  if e.t-t0<1500 then dr:addRect(e.x,e.y,e.z-12,24,24,0,false) end\nend\nself.used=true",
			executeType = 2,
			name = "[Dalriada D1] Anti-personnel Missile - draw current wave",
			uuid = "314b84cd-97d5-1fa0-876b-72e96ec85716",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod: TerminusEst2 range 50 width 8 rect from each Terminus Est add; hit 5.0 s after the channel (log 0829-975-2)\n-- All 10 adds start together; also scan every Terminus Est (9947) channelling 24327 so a missed event does not drop a lane.\ndata.dalTerm=data.dalTerm or {}\nlocal L=data.dalTerm\nlocal deadline=Now()+(eventArgs.channelTimeMax or 4.7)*1000+500\nlocal function add(id,e)\n if L[id] or not e or not e.pos then return end\n L[id]={x=e.pos.x,y=e.pos.y,z=e.pos.z,h=e.pos.h,deadline=deadline}\nend\nadd(eventArgs.entityID,TensorCore.mGetEntity(eventArgs.entityID))\nfor id,e in pairs(TensorCore.entityList('contentid=9947') or {}) do\n local ci=e.castinginfo\n if ci and ci.channelingid==24327 then add(e.id or id,e) end\nend",
						conditions = 
						{
							
							{
								"fc4bf2b9-076a-48a6-8fb6-22e4d987e300",
								true,
							},
							
							{
								"6b8a8b8d-5b1f-a089-92ee-549cf441c2e4",
								true,
							},
						},
						name = "Store lane (50x8 from the caster)",
						uuid = "64ecd4e3-870f-0ca1-8695-a9f4b51cb025",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID ~= 24327 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975)",
						dequeueIfLuaFalse = true,
						name = "Terminus Est 24327 in Zadnor",
						uuid = "6b8a8b8d-5b1f-a089-92ee-549cf441c2e4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "fc4bf2b9-076a-48a6-8fb6-22e4d987e300",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 3,
			name = "[Dalriada D1] Terminus Est - capture lanes",
			uuid = "90b7d3c6-6639-59c6-9079-0b39d7d5faaf",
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
			displayPath = "Dalriada/D1 Beasts",
			eventType = 12,
			execute = "-- Draws only the Terminus Est lanes that will hit you, plus a green line for the facing that keeps your\n-- Unseen side (1707 right, 1708 left, 1709 back) away from them; locks face 2.5 s before the hit.\nlocal A=TensorCore.API.TensorACR\nlocal L=data and data.dalTerm\nif not L then\n if ZadnorTermLock then A.toggleLockFace(false) A.setHardLockFace(false) ZadnorTermLock=nil end\n return\nend\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nlocal px,pz=nil,nil\nif p and p.pos and p.alive then px,pz=p.pos.x,p.pos.z end\nlocal srcs,any,soon={},false,false\nlocal drHit=TensorCore.getStaticDrawer(0x403333FF,2)\nfor id,l in pairs(L) do\n if now>l.deadline then L[id]=nil else\n  any=true\n  if px then\n   local fx,fz=math.sin(l.h),math.cos(l.h)\n   local dx,dz=px-l.x,pz-l.z\n   local along=dx*fx+dz*fz\n   local across=dx*fz-dz*fx\n   if along>=-0.5 and along<=50.5 and math.abs(across)<=4.5 then\n    drHit:addRect(l.x,l.y,l.z,50,8,l.h,false)\n    srcs[#srcs+1]=l.h+math.pi -- direction from you towards the attacker\n    if l.deadline-now<=2500 then soon=true end\n   end\n  end\n end\nend\nlocal off\nif p and #srcs>0 then\n if TensorCore.getBuff(p,1709) then off=math.pi\n elseif TensorCore.getBuff(p,1708) then off=math.pi/2\n elseif TensorCore.getBuff(p,1707) then off=-math.pi/2 end\nend\nif off then\n -- pick the facing whose weak side points furthest away from every lane hitting you\n local best,bestH=math.huge,0\n for i=0,63 do\n  local h=i*math.pi/32\n  local worst=-math.huge\n  for j=1,#srcs do worst=math.max(worst,math.cos(h+off-srcs[j])) end\n  if worst<best then best=worst bestH=h end\n end\n local y=p.pos.y\n TensorCore.getStaticDrawer(0xC033FF33,2):addRect(px,y,pz,4,0.4,bestH,false)\n TensorCore.getStaticDrawer(0xC03333FF,2):addRect(px,y,pz,2,0.4,bestH+off,false)\n if soon then\n  A.setLockFaceHeading(bestH)\n  A.setHardLockFace(true)\n  A.toggleLockFace(true)\n  ZadnorTermLock=true\n end\nelseif ZadnorTermLock then\n A.toggleLockFace(false) A.setHardLockFace(false) ZadnorTermLock=nil\nend\nif not any then\n data.dalTerm=nil\n if ZadnorTermLock then A.toggleLockFace(false) A.setHardLockFace(false) ZadnorTermLock=nil end\nend\nself.used=true",
			executeType = 2,
			name = "[Dalriada D1] Terminus Est - lanes on you + lock face weak side away",
			uuid = "3c2410b7-48e2-e2fe-bbfd-595d8f4d0b4f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod D1Beasts: PainfulGust 20 circle, FrigidPulse(+Shadow) 8-25 donut; South/North Wind 40y knockback 0.7 s after the cast (log 0829-975-2: hit 8.5 s after the channel)\ndata.dalBeast=data.dalBeast or {casts={},orbs={}}\nlocal B=data.dalBeast\nB.casts=B.casts or {}\nB.orbs=B.orbs or {}\nlocal s=eventArgs.spellID\nlocal ms=(eventArgs.channelTimeMax or 5.7)*1000\nif s==24354 then\n B.wind={oz=-665,h=math.pi,at=Now()+ms+800}\nelseif s==24353 then\n B.wind={oz=-713,h=0,at=Now()+ms+800}\nelse\n local e=TensorCore.mGetEntity(eventArgs.entityID)\n if not e or not e.pos then return end\n B.casts[eventArgs.entityID]={donut=(s~=24364),x=e.pos.x,y=e.pos.y,z=e.pos.z,deadline=Now()+ms+400}\nend",
						conditions = 
						{
							
							{
								"3ee159ec-ef02-4116-b3e9-1939c2e2e4b2",
								true,
							},
							
							{
								"5f0ccf6a-c36a-664f-8507-dc92050abb9a",
								true,
							},
						},
						name = "Store cast",
						uuid = "4a9af241-f030-0a4a-ab46-11f2bee70916",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=eventArgs.spellID\nif s~=24364 and s~=24362 and s~=24365 and s~=24354 and s~=24353 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975)",
						dequeueIfLuaFalse = true,
						name = "Beast cast in Zadnor",
						uuid = "5f0ccf6a-c36a-664f-8507-dc92050abb9a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "3ee159ec-ef02-4116-b3e9-1939c2e2e4b2",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 3,
			name = "[Dalriada D1] Beasts - capture Painful Gust / Frigid Pulse / Wind",
			uuid = "f537fbac-25bc-abe6-b54a-4f6cbef19ee1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod Stormcall: 35 circle at spawn +-48 z; fast orb 13.85 s, slow orb (status 2234) 20.95 s after spawn\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\ndata.dalBeast=data.dalBeast or {casts={},orbs={}}\nlocal B=data.dalBeast\nB.orbs=B.orbs or {}\nB.casts=B.casts or {}\nlocal off=(e.pos.z< -689) and 48 or -48\nB.orbs[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z+off,added=Now()}",
						conditions = 
						{
							
							{
								"ae4b5243-83ee-4b98-834b-3b446a0058f6",
								true,
							},
							
							{
								"94933bbc-1383-89e3-add3-71432a85962d",
								true,
							},
						},
						name = "Store orb",
						uuid = "eff0a912-b50a-fa6a-8487-b9afb55bf306",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.entityContentID~=10057 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975)",
						dequeueIfLuaFalse = true,
						name = "Vortical Orb in Zadnor",
						uuid = "94933bbc-1383-89e3-add3-71432a85962d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "ae4b5243-83ee-4b98-834b-3b446a0058f6",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D1 Beasts",
			eventType = 5,
			name = "[Dalriada D1] Beasts - capture Vortical Orbs",
			uuid = "1df954a5-d157-de8f-bf37-c3e123b91001",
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
			displayPath = "Dalriada/D1 Beasts",
			eventType = 12,
			execute = "local B=data.dalBeast\nif not B then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 then return end\nlocal now=Now()\nlocal d=TensorCore.getMoogleFlatDrawer()\nlocal any=false\nfor id,c in pairs(B.casts or {}) do\n if now>c.deadline then B.casts[id]=nil else\n  any=true\n  local e=TensorCore.mGetEntity(id)\n  local x,y,z=c.x,c.y,c.z\n  if e and e.pos then x,y,z=e.pos.x,e.pos.y,e.pos.z end\n  if c.donut then d:addDonut(x,y,z,8,25,false) else d:addCircle(x,y,z,20,false) end\n end\nend\nlocal best\nfor id,o in pairs(B.orbs or {}) do\n any=true\n if not o.at and now-o.added>300 then\n  local e=TensorCore.mGetEntity(id)\n  local slow=e and TensorCore.getBuff(e,2234)\n  o.at=o.added+(slow and 20950 or 13850)\n end\n if o.at and now>o.at+800 then B.orbs[id]=nil\n elseif o.at and (not best or o.at<best.at) then best=o end\nend\nif best then d:addCircle(best.x,best.y,best.z,35,false) end\nlocal w=B.wind\nif w then\n if now>w.at then B.wind=nil else\n  any=true\n  -- safe strip: within 8 y of the wind's wall (40 y knockback in a 48 y arena)\n  TensorCore.getStaticDrawer(0x4033FF33,1):addRect(222,p.pos.y,w.oz,8,48,w.h,false)\n  local lz=p.pos.z+math.cos(w.h)*40\n  local bad=lz< -713 or lz> -665\n  if lz< -713 then lz=-713 elseif lz> -665 then lz=-665 end\n  local len=math.abs(lz-p.pos.z)\n  local sd=TensorCore.getStaticDrawer(bad and 0xC03333FF or 0x9000D7FF,2)\n  if len>0.5 then sd:addRect(p.pos.x,p.pos.y,p.pos.z,len,0.6,w.h,false) end\n  sd:addCircle(p.pos.x,p.pos.y,lz,1,false)\n end\nend\nif not any then data.dalBeast=nil end",
			executeType = 2,
			name = "[Dalriada D1] Beasts - Painful Gust / Frigid Pulse / orbs / wind draws",
			uuid = "d0d09cf9-b117-9f1a-ae81-0862199fd21d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "D3 Cuchulainn",
			uuid = "6fff061b-22ac-88fb-aaf6-0bbb91703019",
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
						actionLua = "local e=eventArgs\nlocal cones={[23691]=120}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"3636a762-ecac-45ef-8eb2-eea6016998b5",
								true,
							},
							
							{
								"f0077166-34fd-f930-952d-69c33fff7f2d",
								true,
							},
						},
						name = "Draw attack",
						uuid = "338d26aa-6b91-4cd2-bd7e-f647321f1246",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[23685]=true,[23684]=true,[23687]=true,[23694]=true,[23692]=true,[23691]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This boss attack",
						uuid = "f0077166-34fd-f930-952d-69c33fff7f2d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "3636a762-ecac-45ef-8eb2-eea6016998b5",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D3 Cuchulainn",
			eventType = 18,
			name = "[Zadnor CE] Dalriada D3 Cuchulainn - draws",
			uuid = "b349e7ae-25a4-0cdf-9f89-8504e3181894",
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
			displayPath = "Dalriada/D3 Cuchulainn",
			eventType = 12,
			execute = "-- D3 Cuchulainn Burgeoning Dread: line from you to roughly where the forced march ends.\n-- Facing statuses (7 s): 2161 forward, 2162 about face, 2163 left (+90), 2164 right (-90); then Forced March 1257 (3 s, ~6 y/s).\n-- Arena (650, -187.4) r25.5, march stops at the wall.\nif Player.localmapid ~= 975 then return end\nlocal pos = Player.pos\nif not pos or pos.y > -390 or pos.y < -410 then return end\nlocal cx, cz = pos.x - 650, pos.z + 187.4\nif cx * cx + cz * cz > 900 then return end\nlocal off, remain\nlocal fm = TensorCore.getBuff(Player, 1257)\nif fm then\n  off, remain = 0, fm.duration or 0\nelseif TensorCore.getBuff(Player, 2161) then off, remain = 0, 3\nelseif TensorCore.getBuff(Player, 2162) then off, remain = math.pi, 3\nelseif TensorCore.getBuff(Player, 2163) then off, remain = math.pi / 2, 3\nelseif TensorCore.getBuff(Player, 2164) then off, remain = -math.pi / 2, 3\nend\nif not off then return end\nif remain > 3 then remain = 3 end\nlocal h = pos.h + off\nlocal fx, fz = math.sin(h), math.cos(h)\nlocal b = cx * fx + cz * fz\nlocal disc = b * b - (cx * cx + cz * cz - 25 * 25)\nlocal wall = -b + math.sqrt(disc > 0 and disc or 0)\nlocal d = remain * 6\nif wall < d then d = wall end\nif d < 0.3 then return end\nlocal drawer = TensorCore.getStaticDrawer(0x9000D7FF, 2)\n-- addRect: XYZ is the bottom centre, extends length along heading\ndrawer:addRect(pos.x, pos.y, pos.z, d, 0.6, h, false)\ndrawer:addCircle(pos.x + fx * d, pos.y, pos.z + fz * d, 1, false)\nself.used = true",
			executeType = 2,
			name = "[Dalriada D3] Burgeoning Dread - forced march landing line",
			uuid = "16c8ed63-8d19-84b4-abe1-7211022162a4",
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
			displayPath = "Dalriada/D3 Cuchulainn",
			eventType = 12,
			execute = "-- BossMod D3Cuchulainn: puddles r5 at x 662.71/637.27, z -200.133/-174.667; forced march 3 s (~6 y/s, stops at the r25.5 wall).\n-- In the last 1 s of the facing status (2161 fwd, 2162 back, 2163 left, 2164 right), lock a facing whose march path clears every puddle\n-- (current facing kept when it is already clear); hold through Forced March 1257, then release.\nlocal p=TensorCore.mGetPlayer()\nlocal A=TensorCore.API.TensorACR\nlocal function release()\n if ZadnorMarchLock then A.toggleLockFace(false) A.setHardLockFace(false) ZadnorMarchLock=nil ZadnorMarchHeading=nil end\nend\nif not p or not p.pos or p.localmapid~=975 then release() return end\nlocal off,remain\nlocal b=TensorCore.getBuff(p,2161) if b then off,remain=0,b.duration end\nif not off then b=TensorCore.getBuff(p,2162) if b then off,remain=math.pi,b.duration end end\nif not off then b=TensorCore.getBuff(p,2163) if b then off,remain=math.pi/2,b.duration end end\nif not off then b=TensorCore.getBuff(p,2164) if b then off,remain=-math.pi/2,b.duration end end\nif not off then\n if ZadnorMarchLock and TensorCore.getBuff(p,1257) then return end\n release() return\nend\nif remain>1.0 then release() return end\nif p.pos.y< -410 or p.pos.y> -390 then release() return end\nlocal dx,dz=p.pos.x-650,p.pos.z+187.4\nif dx*dx+dz*dz>900 then release() return end\nif not ZadnorMarchHeading then\n local P={{662.71,-200.133},{662.71,-174.667},{637.27,-200.133},{637.27,-174.667}}\n local function clearance(h)\n  local sx,sz=math.sin(h+off),math.cos(h+off)\n  local bb=dx*sx+dz*sz\n  local cc=dx*dx+dz*dz-25.5*25.5\n  local L=math.min(18,-bb+math.sqrt(math.max(0,bb*bb-cc)))\n  if L<0 then L=0 end\n  local m=math.huge\n  for i=1,4 do\n   local qx,qz=P[i][1]-p.pos.x,P[i][2]-p.pos.z\n   local t=qx*sx+qz*sz\n   if t<0 then t=0 elseif t>L then t=L end\n   local ex,ez=qx-sx*t,qz-sz*t\n   local d=math.sqrt(ex*ex+ez*ez)-5\n   if d<m then m=d end\n  end\n  return m\n end\n local cur=p.pos.h\n if clearance(cur)>=1 then\n  ZadnorMarchHeading=cur\n else\n  local bestH,bestTurn,fallH,fallC=nil,math.huge,cur,-math.huge\n  for i=0,63 do\n   local h=i*math.pi/32\n   local c=clearance(h)\n   if c>=1 then\n    local turn=math.abs(math.atan2(math.sin(h-cur),math.cos(h-cur)))\n    if turn<bestTurn then bestTurn=turn bestH=h end\n   end\n   if c>fallC then fallC=c fallH=h end\n  end\n  ZadnorMarchHeading=bestH or fallH\n end\nend\nA.setLockFaceHeading(ZadnorMarchHeading)\nA.setHardLockFace(true)\nA.toggleLockFace(true)\nZadnorMarchLock=true\nself.used=true",
			executeType = 2,
			name = "[Dalriada D3] Burgeoning Dread - lock face so the march misses puddles",
			uuid = "e4b4a970-a4cb-7e44-bace-0700175933b0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod: AmbientPulsation1 r12 circle, 8.0 s cast; log 0837-975-3: 3 waves of 3, hit 7.9 s after the channel, ~1.5 s apart\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\nlocal ms=(eventArgs.channelTimeMax or 7.7)*1000+200\ndata.dalPulse=data.dalPulse or {}\ndata.dalPulse[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z,hit=Now()+ms}\nif AnyoneCore and AnyoneCore.addWorldTextCountdown then\n AnyoneCore.addWorldTextCountdown(ms,{x=e.pos.x,y=e.pos.y+0.5,z=e.pos.z},0xFFFFFFFF,true,1.5)\nend",
						conditions = 
						{
							
							{
								"dca20230-2272-491d-9d4f-9420747680c6",
								true,
							},
							
							{
								"56c3b0cc-0221-2aa5-8bfc-edaa004dd15c",
								true,
							},
						},
						name = "Store circle + countdown",
						uuid = "102c426c-a592-a647-91e1-4bc202f88bd7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID~=23694 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==975)",
						dequeueIfLuaFalse = true,
						name = "Ambient Pulsation 23694 in Zadnor",
						uuid = "56c3b0cc-0221-2aa5-8bfc-edaa004dd15c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "dca20230-2272-491d-9d4f-9420747680c6",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D3 Cuchulainn",
			eventType = 3,
			name = "[Dalriada D3] Ambient Pulsation - capture circles + countdowns",
			uuid = "e165a398-fa8a-d0dc-95d9-58c0f4f4978f",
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
			displayPath = "Dalriada/D3 Cuchulainn",
			eventType = 12,
			execute = "local P=data.dalPulse\nif not P then return end\nlocal now=Now()\nlocal T=math.huge\nfor id,c in pairs(P) do\n if now>c.hit+300 then P[id]=nil elseif c.hit<T then T=c.hit end\nend\nif T==math.huge then data.dalPulse=nil return end\nlocal d=TensorCore.getMoogleFlatDrawer()\nlocal later=TensorCore.getStaticDrawer(0x303333FF,1)\nfor _,c in pairs(P) do\n if c.hit<=T+400 then d:addCircle(c.x,c.y,c.z,12,false) else later:addCircle(c.x,c.y,c.z,12,false) end\nend",
			executeType = 2,
			name = "[Dalriada D3] Ambient Pulsation - circles (next wave brighter)",
			uuid = "4fc08f5e-99d3-b3a3-9f73-8cd3976077d1",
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
			displayPath = "Dalriada/D3 Cuchulainn",
			execute = "-- If the next Ambient Pulsation wave will still cover you 0.3-1.5 s before it hits, gap-close to a party member\n-- outside it (BLM Aetherial Manipulation 155 r25, VPR Slither 34646 r20); prefer one also clear of the following wave.\nlocal P=data.dalPulse\nif not P then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.pos or not p.alive or p.localmapid~=975 then return end\nlocal aid,range\nif p.job==25 then aid,range=155,25 elseif p.job==41 then aid,range=34646,20 else return end\nlocal now=Now()\nlocal T=math.huge\nfor _,c in pairs(P) do if c.hit>now and c.hit<T then T=c.hit end end\nif T==math.huge or data.dalPulseUsed==T then return end\nlocal left=T-now\nif left>1500 or left<300 then return end\nlocal function edge(x,z,from,to)\n local m=math.huge\n for _,c in pairs(P) do\n  if c.hit>=from and c.hit<=to then\n   local dx,dz=x-c.x,z-c.z\n   local dd=math.sqrt(dx*dx+dz*dz)-12\n   if dd<m then m=dd end\n  end\n end\n return m\nend\nif edge(p.pos.x,p.pos.z,T-400,T+400)>0.5 then return end\nlocal best,bestScore\nfor id,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do\n if type(e)=='table' and e.id~=p.id and e.alive and e.pos and math.abs(e.pos.y-p.pos.y)<3 then\n  local dx,dz=e.pos.x-p.pos.x,e.pos.z-p.pos.z\n  if dx*dx+dz*dz<=range*range then\n   local now1=edge(e.pos.x,e.pos.z,T-400,T+400)\n   if now1>=1.5 then\n    local nxt=edge(e.pos.x,e.pos.z,T+400,T+3500)\n    local score=(nxt>=1 and 100 or 0)+math.min(now1,20)\n    if not bestScore or score>bestScore then best,bestScore=e.id,score end\n   end\n  end\n end\nend\nif not best then return end\nlocal a=ActionList:Get(1,aid)\nif a and a:IsReady(best) and a:Cast(best) then data.dalPulseUsed=T end",
			executeType = 2,
			name = "[Dalriada D3] Ambient Pulsation - BLM/VPR gap close to a safe party member",
			throttleTime = 100,
			uuid = "1ba0e38c-b407-5c23-aa02-0680c55ddaa6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "D4 Saunion and Dawon",
			uuid = "d33b0ca4-a981-15ca-bd3a-7761c585749d",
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
						actionLua = "local e=eventArgs\nlocal cones={[24018]=20}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    data.dalD4Haz=data.dalD4Haz or {}\n    local H,T=data.dalD4Haz,Now()+ms\n    if e.aoeCastType==13 then\n        local a=math.rad(cones[e.aoeID] or 90)\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,a,e.heading,0,false,true)\n        H[#H+1]={k='cone',x=e.x,y=e.y,z=e.z,r=e.aoeLength,a=a,h=e.heading,t=T}\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n        H[#H+1]={k='rect',x=e.x,y=e.y,z=e.z,l=e.aoeLength,w=e.aoeWidth,h=e.heading,t=T}\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n        H[#H+1]={k='circle',x=e.x,y=e.y,z=e.z,r=e.aoeLength,t=T}\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"dec7f185-73fa-4674-9730-5fa3621334ad",
								true,
							},
							
							{
								"ebafbea0-1837-25e3-88bf-480f75e6e33b",
								true,
							},
						},
						name = "Draw attack",
						uuid = "f082d439-1ab6-a019-b23d-c826b9e217f6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24004]=true,[24016]=true,[24018]=true,[24015]=true,[24014]=true,[23987]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This boss attack",
						uuid = "ebafbea0-1837-25e3-88bf-480f75e6e33b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "dec7f185-73fa-4674-9730-5fa3621334ad",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D4 Saunion and Dawon",
			eventType = 18,
			name = "[Zadnor CE] Dalriada D4 Saunion and Dawon - draws",
			uuid = "0884db83-eaa3-5339-8ce2-65f1bd0fb628",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal b=TensorCore.mGetEntity(eventArgs.entityID)\nif not b or not b.pos then return end\nlocal id=eventArgs.spellID\n-- BossMod D4SaunionDawon: 23993-23996 Halo and 23997-24000 Crossray = front, right, left, back; Saunion moves 18y that way and hits about 2.1s after the cast (log 10-12-2026)\nlocal dir=(id>=23997) and (id-23997) or (id-23993)\nlocal h=b.pos.h\nlocal fx,fz=math.sin(h),math.cos(h)\nlocal ox,oz\nif dir==0 then ox,oz=fx,fz\nelseif dir==1 then ox,oz=-fz,fx\nelseif dir==2 then ox,oz=fz,-fx\nelse ox,oz=-fx,-fz end\nlocal x,z=b.pos.x+ox*18,b.pos.z+oz*18\nlocal ms=math.floor(eventArgs.channelTimeMax*1000)+2300\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\ndata.dalD4Haz=data.dalD4Haz or {}\nlocal H,T=data.dalD4Haz,Now()+ms\nif id>=23997 then\n for k=0,3 do\n  drawer:addTimedRect(ms,x,b.pos.y,z,60,19,h+k*math.pi/2,0,false,true)\n  H[#H+1]={k='rect',x=x,y=b.pos.y,z=z,l=60,w=19,h=h+k*math.pi/2,t=T,cross=true}\n end\nelse\n drawer:addTimedDonut(ms,x,b.pos.y,z,9,60,0,false,true)\n H[#H+1]={k='donut',x=x,y=b.pos.y,z=z,r=9,r2=60,t=T}\nend",
						conditions = 
						{
							
							{
								"c7abb0ed-0ac8-1776-9bbb-41e3afef0d45",
								true,
							},
							
							{
								"a488de65-fcd9-21eb-97f5-b31d7fd121ec",
								true,
							},
						},
						name = "Draw where Saunion lands",
						uuid = "1197782c-dede-cf60-bf06-b3ed2ff327eb",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "c7abb0ed-0ac8-1776-9bbb-41e3afef0d45",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn (id>=23993 and id<=24000)",
						dequeueIfLuaFalse = true,
						name = "Mobile Crossray or Halo direction cast",
						uuid = "a488de65-fcd9-21eb-97f5-b31d7fd121ec",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D4 Saunion and Dawon",
			eventType = 3,
			name = "[Dalriada D4] Mobile Crossray and Mobile Halo - landing spot",
			uuid = "0cf5738e-7639-0183-b9b9-1b507747cb98",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- While a Saunion/Dawon donut (Magitek Halo, Mobile Halo landing, Frigid Pulse, Obey circle) is active, show its safe inner\n-- circle in green; while a Magitek/Mobile Crossray or Obey cross is active, show the arena in green (BossMod: centre 650,-659, 26.5 half-size).\n-- Every active D4 hit is cut out of the green. Entries with s (start) are not active before s; Obey marks (obey=true)\n-- are also drawn red here because the instant hits (24011/24012) have no cast to draw from.\n-- Flames/plumes (orb=true) that are out while a donut or cross is active keep the green up (arena minus the orbs) until they have hit.\nlocal H=data.dalD4Haz\nif not H or #H==0 then return end\nlocal now=Now()\nlocal n=0\nfor i=1,#H do local v=H[i] if v.t>now then n=n+1 H[n]=v end end\nfor i=#H,n+1,-1 do H[i]=nil end\nlocal donut,crossY,obey,orbT,orbY\nfor i=1,n do local v=H[i]\n if not v.s or v.s<=now then\n  if v.k=='donut' then donut=true elseif v.cross then crossY=v.y end\n  if v.obey then obey=true end\n  if v.orb and (not orbT or v.t>orbT) then orbT,orbY=v.t,v.y end\n end\nend\nif (donut or crossY) and orbT then data.dalD4Hold=math.max(data.dalD4Hold or 0,orbT) end\nlocal hold=data.dalD4Hold and now<data.dalD4Hold\nif not donut and not crossY and not hold then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 then data.dalD4Haz=nil data.dalD4Hold=nil return end\nif obey then\n local red=TensorCore.getStaticDrawer(0x603333FF,2)\n for i=1,n do local v=H[i]\n  if v.obey and (not v.s or v.s<=now) then\n   if v.k=='donut' then red:addDonut(v.x,v.y,v.z,v.r,v.r2,false) else red:addRect(v.x,v.y,v.z,v.l,v.w,v.h,false) end\n  end\n end\nend\nlocal ch=Argus2.getNextUnusedChannel(true)\nif not ch then return end\nlocal F=Argus2.RenderFlags\nlocal base=TensorCore.getStaticDrawer(0x5033FF33,2,ch,F.FLAG_OCCLUSION_BASE+F.FLAG_WARP_TERRAIN+F.FLAG_RENDER_UI)\nlocal block=TensorCore.getStaticDrawer(0x00000000,0,ch,F.FLAG_OCCLUDE+F.FLAG_WARP_TERRAIN+F.FLAG_RENDER_UI)\nlocal arenaY=crossY or ((not donut) and hold and orbY) or nil\nif arenaY then base:addRect(650,arenaY,-685.5,53,53,0,false) end\nfor i=1,n do local v=H[i]\n if v.k=='donut' and (not v.s or v.s<=now) then base:addCircle(v.x,v.y,v.z,v.r,false) end\nend\nfor i=1,n do local v=H[i]\n if not v.s or v.s<=now then\n  if v.k=='donut' or v.k=='ring' then block:addDonut(v.x,v.y,v.z,v.r,v.r2,false)\n  elseif v.k=='cone' then block:addCone(v.x,v.y,v.z,v.r,v.a,v.h,false)\n  elseif v.k=='rect' then block:addRect(v.x,v.y,v.z,v.l,v.w,v.h,false)\n  elseif v.k=='circle' then\n   local x,y,z=v.x,v.y,v.z\n   if v.ent then\n    if v.ent==p.id then x=nil else\n     local e=TensorCore.mGetEntity(v.ent)\n     if e and e.pos then x,y,z=e.pos.x,e.pos.y,e.pos.z else x=nil end\n    end\n   end\n   if x then block:addCircle(x,y,z,v.r,false) end\n  end\n end\nend",
						name = "Green safe area minus other active hits",
						uuid = "ab290f44-5351-87b9-9931-9dc0d853a769",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "Dalriada/D4 Saunion and Dawon",
			eventType = 12,
			name = "[Dalriada D4] Saunion/Dawon donuts, crosses and Obey - subtractive safe area",
			uuid = "15ac9b7d-a320-c20c-9d82-9fa46da3cac4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod Feathers: Vermilion Flame (9694) Raw Heat 10y circle, Verdant Plume (9453) Explosion 3-12 donut,\n-- both go off ~11.47 s after spawning (log 0842-975-4: spawn 126.97, hit 138.44); drawn 12.0 s so they stay until after the hit\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\nlocal ms=12000\nlocal x,y,z=e.pos.x,e.pos.y,e.pos.z\nlocal d=TensorCore.getStaticDrawer(0x603333FF,2)\ndata.dalD4Haz=data.dalD4Haz or {}\nlocal H=data.dalD4Haz\nif eventArgs.entityContentID==9694 then\n d:addTimedCircle(ms,x,y,z,10,0,false,true)\n H[#H+1]={k='circle',x=x,y=y,z=z,r=10,t=Now()+ms,orb=true}\nelse\n d:addTimedDonut(ms,x,y,z,3,12,0,false,true)\n H[#H+1]={k='ring',x=x,y=y,z=z,r=3,r2=12,t=Now()+ms,orb=true}\nend",
						conditions = 
						{
							
							{
								"23727bdc-d4f4-412f-8651-5f1ad286c383",
								true,
							},
							
							{
								"3c9f74e9-92b8-e626-a2c6-29dae3c9cdb4",
								true,
							},
						},
						name = "Draw until it goes off",
						uuid = "6a155ed4-d1b2-091e-80e8-5a1bd3073978",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "23727bdc-d4f4-412f-8651-5f1ad286c383",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=eventArgs.entityContentID\nreturn c==9694 or c==9453",
						dequeueIfLuaFalse = true,
						name = "Flame or plume spawned",
						uuid = "3c9f74e9-92b8-e626-a2c6-29dae3c9cdb4",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D4 Saunion and Dawon",
			eventType = 5,
			name = "[Dalriada D4] Vermilion Flame and Verdant Plume - draw on spawn",
			uuid = "4234f34d-94da-bd49-9f19-c110e11778e5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- Same system as CLL Dawon. Log 0842-975-4: marks 2011623 (circle -> Frigid Pulse 24011, donut 12-60) and 2011624\n-- (cross -> Fire Brand 24012, cross 60 x 14) get a2=1/16/64 (a3=2*a2) at 179.5/183.3/187.3 in Dawon's order, all a3=1024 at 190.5.\n-- Hits 195.59/202.02/208.55 = first mark +16.1 s, then +6.5 s each (BossMod Obey: 16.16 / 6.5).\n-- Cross faces from Dawon's previous spot to the mark (matched his heading on both Fire Brands: -1.249, 2.678).\nlocal e=eventArgs\nlocal en=TensorCore.mGetEntity(e.entityID)\nlocal now=Now()\nif e.a3==1024 then\n local o=data.dalObey\n if o and not o.told and now-o.t0<20000 then\n  o.told=true\n  local s={}\n  for k=1,4 do if o.kind[k]~=nil then s[#s+1]=o.kind[k] and 'Cross' or 'Donut' end end\n  TensorCore.addAlertText(12000,'Obey: '..table.concat(s,' > '),1,2,true,75)\n end\n return\nend\nif not en or not en.pos then return end\nlocal k=({[1]=1,[16]=2,[64]=3,[256]=4})[e.a2]\nif not k then return end\nlocal o=data.dalObey\nif k==1 or not o or now-o.t0>30000 then\n local dp\n for _,b in pairs(TensorCore.entityList('contentid=10006') or {}) do if b.pos and b.alive then dp=b.pos break end end\n o={t0=now,prev={},kind={},told=false,start=dp and {x=dp.x,z=dp.z}}\n data.dalObey=o\nend\nlocal cross=(e.entityContentID==2011624)\nlocal x,y,z=en.pos.x,en.pos.y,en.pos.z\no.prev[k]={x=x,z=z}\no.kind[k]=cross\nlocal hit=o.t0+16100+6500*(k-1)\nlocal s=(k==1) and now or (o.t0+16100+6500*(k-2))\nlocal from=(k==1) and o.start or o.prev[k-1]\nlocal h=0\nif from then h=math.atan2(x-from.x,z-from.z) end\ndata.dalD4Haz=data.dalD4Haz or {}\nlocal H=data.dalD4Haz\nif cross then\n for i=0,3 do H[#H+1]={k='rect',x=x,y=y,z=z,l=60,w=14,h=h+i*math.pi/2,s=s,t=hit+300,cross=true,obey=true} end\nelse\n H[#H+1]={k='donut',x=x,y=y,z=z,r=12,r2=60,s=s,t=hit+300,obey=true}\nend",
						conditions = 
						{
							
							{
								"ff002077-883c-76a5-bccf-4248d9b3d9b9",
								true,
							},
							
							{
								"b86eb9b7-3bbd-16fc-9fdf-29a0864a782e",
								true,
							},
						},
						name = "Queue each mark as a timed hazard",
						uuid = "c889ac09-e95b-3d77-a124-1e1f793a36a9",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "ff002077-883c-76a5-bccf-4248d9b3d9b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=eventArgs.entityContentID\nif c~=2011623 and c~=2011624 then return false end\nlocal a2,a3=eventArgs.a2,eventArgs.a3\nreturn (a3==a2*2 and (a2==1 or a2==16 or a2==64 or a2==256)) or a3==1024",
						dequeueIfLuaFalse = true,
						name = "Obey mark appears or orders",
						uuid = "b86eb9b7-3bbd-16fc-9fdf-29a0864a782e",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D4 Saunion and Dawon",
			eventType = 19,
			name = "[Dalriada D4] Dawon - Obey marks, order and timing",
			uuid = "49a824d9-1276-e683-8f8d-a93ce3e3188c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "Utility",
			uuid = "a2cead74-3962-383d-87d0-72c47495ac2f",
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
						actionLua = "local blacklist=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal wanted={[23711]=\"Diabolic Gate\",[25028]=\"Diabolic Gate\",[23731]=\"Aetheric Boom\",[23732]=\"Aetheric Boom\",[23750]=\"Aetheric Explosion\",[23751]=\"Aetheric Explosion\",[23735]=\"Void Systems Overload\",[23736]=\"Void Systems Overload\",[25364]=\"Void Systems Overload\",[24327]=\"Terminus Est\",[24351]=\"Sanctified Quake III\",[24352]=\"Sanctified Quake III\",[24362]=\"Frigid Pulse\",[24365]=\"Frigid Pulse\",[24701]=\"Frigid Pulse\",[24011]=\"Frigid Pulse\",[23695]=\"Putrified Soul\",[23696]=\"Putrified Soul\",[23688]=\"Burgeoning Dread\",[23689]=\"Burgeoning Dread\",[23694]=\"Ambient Pulsation\",[24909]=\"Ghastly Aura\",[24910]=\"Ghastly Aura\",[24224]=\"Ceruleum Vent\"}\nfor id,label in pairs(wanted) do\n blacklist[id]={label=label,source=\"Zadnor Reactions\"}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"451aebbc-9113-f88d-b8dd-0e304421bb0c",
								true,
							},
							
							{
								"ab7535ac-451f-a2e8-8886-1ce2213505db",
								true,
							},
						},
						name = "Apply Zadnor blacklist",
						uuid = "fc7c5a03-7b20-23a9-9486-1300c1c24d83",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "451aebbc-9113-f88d-b8dd-0e304421bb0c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal wanted={[23711]=\"Diabolic Gate\",[25028]=\"Diabolic Gate\",[23731]=\"Aetheric Boom\",[23732]=\"Aetheric Boom\",[23750]=\"Aetheric Explosion\",[23751]=\"Aetheric Explosion\",[23735]=\"Void Systems Overload\",[23736]=\"Void Systems Overload\",[25364]=\"Void Systems Overload\",[24327]=\"Terminus Est\",[24351]=\"Sanctified Quake III\",[24352]=\"Sanctified Quake III\",[24362]=\"Frigid Pulse\",[24365]=\"Frigid Pulse\",[24701]=\"Frigid Pulse\",[24011]=\"Frigid Pulse\",[23695]=\"Putrified Soul\",[23696]=\"Putrified Soul\",[23688]=\"Burgeoning Dread\",[23689]=\"Burgeoning Dread\",[23694]=\"Ambient Pulsation\",[24909]=\"Ghastly Aura\",[24910]=\"Ghastly Aura\",[24224]=\"Ceruleum Vent\"}\nfor id,label in pairs(wanted) do\n local entry=MoogleTelegraphs.Settings.aoeIDUserBlacklist[id]\n if not entry or entry.label~=label or entry.source~=\"Zadnor Reactions\" then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "ab7535ac-451f-a2e8-8886-1ce2213505db",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/Utility",
			name = "[Utility] Zadnor Moogle Telegraphs blacklist",
			throttleTime = 5000,
			timeout = 1,
			uuid = "2506023d-8b62-d2ff-9646-c91f3ccd89fa",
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
			displayPath = "Dalriada/Utility",
			eventType = 12,
			execute = "-- Personal Spoils are treasure entities (type 4); refresh the list every 500 ms, draw a gold circle under each every frame.\n-- Opened/hidden spoils stay in the entity list but turn untargetable + invisible (log 1700-975-12), so draw only targetable ones.\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 then return end\nlocal now=Now()\nlocal S=ZadnorSpoils\nif not S or now-S.t>500 then\n S={t=now,list={}}\n for _,e in pairs(EntityList('type=4') or {}) do\n  if e.id then S.list[#S.list+1]=e.id end\n end\n ZadnorSpoils=S\nend\nif #S.list==0 then return end\nlocal d=TensorCore.getStaticDrawer(0x9000D7FF,3)\nfor i=1,#S.list do\n local e=TensorCore.mGetEntity(S.list[i])\n if e and e.pos and e.targetable then d:addCircle(e.pos.x,e.pos.y,e.pos.z,1.2,false) end\nend",
			executeType = 2,
			name = "[Zadnor] Personal Spoils - gold circle under each",
			uuid = "a1c6b2f5-91fd-9277-843d-6f8d502e205d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "D5 Diablo Armament",
			uuid = "a5db1183-31b2-b836-b515-5808ca773b70",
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
						actionLua = "local e=eventArgs\nlocal cones={[23737]=20,[23738]=20,[23739]=20}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeCastType==13 then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\n    elseif e.aoeCastType==12 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"0e9053c1-07dd-4439-8fa7-edac34cd034e",
								true,
							},
							
							{
								"564362e9-6a44-fdbe-ac0f-9873e25a2707",
								true,
							},
						},
						name = "Draw attack",
						uuid = "2f58e749-ab13-fb30-8d65-109b9e6b9034",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nlocal ids={[24721]=true,[23718]=true,[23719]=true,[23720]=true,[23721]=true,[24722]=true,[23722]=true,[23723]=true,[24723]=true,[24995]=true,[24908]=true,[24911]=true,[23726]=true,[23728]=true,[23730]=true,[23746]=true,[23737]=true,[23738]=true,[23739]=true,[23744]=true,[23745]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This boss attack",
						uuid = "564362e9-6a44-fdbe-ac0f-9873e25a2707",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "0e9053c1-07dd-4439-8fa7-edac34cd034e",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 18,
			name = "[Zadnor CE] Dalriada D5 Diablo Armament - draws",
			uuid = "1d07713c-cb98-e7ec-a95e-b958357a3bbf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.zadnorKB={at=eventArgs.startTime+eventArgs.duration*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"cc67b230-ddf7-48a5-bc7f-fab3a821c784",
								true,
							},
							
							{
								"ffbb4f83-c87d-281e-9941-81bd4ba13d3e",
								true,
							},
						},
						name = "Store knockback time",
						uuid = "566bb12e-7d44-c885-96fb-a7790ae2482e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or eventArgs.friendly then return false end\nreturn eventArgs.aoeID==23747",
						dequeueIfLuaFalse = true,
						name = "Boss knockback",
						uuid = "ffbb4f83-c87d-281e-9941-81bd4ba13d3e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "cc67b230-ddf7-48a5-bc7f-fab3a821c784",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 18,
			name = "[Zadnor CE] Dalriada D5 Deadly Dealing - knockback capture",
			uuid = "ecaf499a-25d1-9296-9cc5-a8cfb31674dc",
			version = 2,
		},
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
								"85ea1019-f44d-11ba-b021-5862c2ddb571",
								true,
							},
						},
						name = "Stop movement and actions",
						stopAllActions = true,
						stopCasting = true,
						uuid = "238f2871-93b5-70a6-9103-bfaa74ebc6be",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal b=p and TensorCore.getBuff(p,2657)\n-- hold until the bomb is gone, at the latest 2.5s after it should have gone off\nZadnorAccelHold={expires=Now()+math.floor(((b and b.duration) or 1)*1000)+2500}\nif p and p.alive and p:IsMoving() then p:Stop() end\nself.used=true",
						conditions = 
						{
							
							{
								"85ea1019-f44d-11ba-b021-5862c2ddb571",
								true,
							},
						},
						name = "Own the hold",
						uuid = "98ba8f7a-eebf-5bb7-a7a6-943bcb53c3cb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or not p.alive or ZadnorAccelHold then return false end\n-- Acceleration Bomb (2657) lasts 7s and punishes any movement or action when it runs out\nlocal b=TensorCore.getBuff(p,2657)\nreturn not not (b and b.duration<=1.0)",
						dequeueIfLuaFalse = true,
						name = "Acceleration Bomb about to go off",
						uuid = "85ea1019-f44d-11ba-b021-5862c2ddb571",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			name = "[Dalriada D5] Acceleration Bomb - stop movement and actions",
			throttleTime = 50,
			uuid = "8e12c900-2857-f6c3-bce2-cc0fb113f5f5",
			version = 2,
		},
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
								"0508cacd-1d9f-960f-965e-d7eaa3c51255",
								true,
							},
						},
						name = "Release owned stop",
						resumeAllActions = true,
						uuid = "e8b593a1-63f8-84f1-aae5-10f3096bbd2e",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "ZadnorAccelHold=nil\nself.used=true",
						conditions = 
						{
							
							{
								"0508cacd-1d9f-960f-965e-d7eaa3c51255",
								true,
							},
						},
						name = "Clear the hold",
						uuid = "4a12566d-3ded-acce-8835-506b4e10c51c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local h=ZadnorAccelHold\nif not h then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not p or p.localmapid~=975 or not p.alive or Now()>=h.expires or not TensorCore.hasBuff(p,2657)",
						dequeueIfLuaFalse = true,
						name = "Release owned stop gate",
						uuid = "0508cacd-1d9f-960f-965e-d7eaa3c51255",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			name = "[Dalriada D5] Acceleration Bomb - release owned stop",
			throttleTime = 100,
			uuid = "c8145987-bad8-e89b-acee-a88a1a59236c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal b=TensorCore.mGetEntity(eventArgs.entityID)\nif not b or not b.pos then return end\nlocal now=Now()\n-- BossMod D5DiabloArmament DiabolicGate: first dash from the boss 1.5s after the cast, then from the matching gate of the gate it passes through (100 long, 24 wide)\nlocal charges={{x=b.pos.x,z=b.pos.z,h=b.pos.h,at=now+math.floor(eventArgs.channelTimeMax*1000)+1500}}\nlocal gates={}\nfor cid=2011606,2011609 do\n for id,g in pairs(TensorCore.entityList('contentid='..cid) or {}) do\n  if g.pos then gates[#gates+1]={id=id,cid=cid,x=g.pos.x,z=g.pos.z,h=g.pos.h} end\n end\nend\ndata.zadnorPseudo={gates=#gates}\nlocal delays={3940,3050,4260}\nlocal src=charges[1]\nfor i=1,3 do\n if #gates<2 then break end\n local dx,dz=math.sin(src.h),math.cos(src.h)\n local across,best\n for _,g in ipairs(gates) do\n  local rx,rz=g.x-src.x,g.z-src.z\n  local along=rx*dx+rz*dz\n  if along>1 and math.abs(rx*dz-rz*dx)<=12 and (not best or along<best) then across,best=g,along end\n end\n if not across then break end\n local nxt\n for _,g in ipairs(gates) do if g.cid==across.cid and g.id~=across.id then nxt=g end end\n if not nxt then break end\n src={x=nxt.x,z=nxt.z,h=nxt.h,at=charges[#charges].at+delays[i]}\n charges[#charges+1]=src\nend\ndata.zadnorPseudo.charges=#charges\n-- shared with the subtractive safe-area reaction (only when all four dashes were predicted)\nif #charges==4 then charges[4].final=true data.zadnorPseudo.list=charges end\nlocal first=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal later=TensorCore.getStaticDrawer(0x303399FF,2)\nfor i,c in ipairs(charges) do\n local ms=c.at-now\n if ms>0 then (i==1 and first or later):addTimedRect(ms,c.x,b.pos.y,c.z,100,24,c.h,0,false,true) end\nend",
						conditions = 
						{
							
							{
								"1a87bc09-ff5b-07fd-a703-8e6e4b748d91",
								true,
							},
							
							{
								"c83bf81d-3574-7a9d-acc6-60e75dbc2419",
								true,
							},
						},
						name = "Predict the four dashes",
						uuid = "b803cf53-d82e-bc03-9a52-ab98f6f3cf73",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal b=TensorCore.mGetEntity(eventArgs.entityID)\nif not b or not b.pos then return end\n-- BossMod PseudomenBounds: everything outside 17y of the arena centre is hit when Diabolic Gate finishes\nlocal ms=math.floor(eventArgs.channelTimeMax*1000)+300\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedDonut(ms,-720,b.pos.y,-760,17,60,0,false,true)",
						conditions = 
						{
							
							{
								"1a87bc09-ff5b-07fd-a703-8e6e4b748d91",
								true,
							},
							
							{
								"2eacc7be-3f2c-74d8-9eda-cf7a38fea371",
								true,
							},
						},
						name = "Arena shrinks to 17y",
						uuid = "299abe95-6d5c-8280-9a4f-b8dc4b2d56f0",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "1a87bc09-ff5b-07fd-a703-8e6e4b748d91",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==23712",
						dequeueIfLuaFalse = true,
						name = "Ruinous Pseudomen cast",
						uuid = "c83bf81d-3574-7a9d-acc6-60e75dbc2419",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==25028",
						dequeueIfLuaFalse = true,
						name = "Diabolic Gate cast",
						uuid = "2eacc7be-3f2c-74d8-9eda-cf7a38fea371",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 3,
			name = "[Dalriada D5] Ruinous Pseudomen dashes and Diabolic Gate arena edge",
			uuid = "80810f44-b0fa-60d8-a4fe-761ab891d38d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod D5DiabloArmament: marker 230, then 23749 (70 long, 8 wide) from Diablo to the marked player about 5.9s later (log 10-12-2026)\nlocal bossID\nfor _,e in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=10007}) or {}) do\n if e.targetable and e.id then bossID=e.id break end\nend\nif not bossID then return end\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedRectOnEnt(6300,bossID,70,8,eventArgs.entityID,0,true,false,true)",
						conditions = 
						{
							
							{
								"2e60feea-29d1-1b5b-9d10-c1098c7fc336",
								true,
							},
							
							{
								"501913b0-e393-7669-988e-065c77f6e811",
								true,
							},
						},
						name = "Draw line from Diablo to the target",
						uuid = "7d394f5b-9736-a677-bcac-e744cd243249",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "2e60feea-29d1-1b5b-9d10-c1098c7fc336",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==230",
						dequeueIfLuaFalse = true,
						name = "Advanced Death Ray marker (230)",
						uuid = "501913b0-e393-7669-988e-065c77f6e811",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 4,
			name = "[Dalriada D5] Advanced Death Ray - line to the marked player",
			uuid = "25014b3e-f5d9-5b03-8b40-6279a5d78618",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod D5DiabloArmament ShamashStack: 23741 picks the target, 23742 (70 long, 8 wide) hits from the same helper toward that player about 6.05s later (log 10-12-2026)\nTensorCore.getStaticDrawer(0x6033FF33,2):addTimedRectOnEnt(6200,eventArgs.entityID,70,8,eventArgs.targetID,0,true,false,true)",
						conditions = 
						{
							
							{
								"4eda643a-b9c4-f278-ac9c-d35d46e266aa",
								true,
							},
							
							{
								"a4a00314-5489-cb9d-8aef-cf1da4c201ab",
								true,
							},
						},
						name = "Draw green stack line",
						uuid = "a516ad8a-65a0-ea70-a2d8-fda905110254",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "4eda643a-b9c4-f278-ac9c-d35d46e266aa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==23741",
						dequeueIfLuaFalse = true,
						name = "Shamash stack target (23741)",
						uuid = "a4a00314-5489-cb9d-8aef-cf1da4c201ab",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 2,
			name = "[Dalriada D5] Pillar of Shamash - line stack (green)",
			uuid = "35a66208-9e45-b42b-b150-745a28b5c19d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- BossMod D5DiabloArmament ShamashSpread: marker 23, then 23740 (70 long, 4 wide) from Diablo's centre toward each marked player 4.95s later (log 10-12-2026); the line follows the player until it drops\nlocal bossID\nfor _,e in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=10007}) or {}) do\n if e.targetable and e.id then bossID=e.id break end\nend\nif not bossID then return end\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedRectOnEnt(5100,bossID,70,4,eventArgs.entityID,0,true,false,true)",
						conditions = 
						{
							
							{
								"06f579c0-3464-dee6-b99c-23e11e8674d8",
								true,
							},
							
							{
								"c99df7f9-f2f1-8a6f-b7bd-a47e76c64e33",
								true,
							},
						},
						name = "Draw line from Diablo to the marked player",
						uuid = "6c24f7f1-e592-0149-964a-99e0f6fb2599",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "06f579c0-3464-dee6-b99c-23e11e8674d8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==23",
						dequeueIfLuaFalse = true,
						name = "Shamash spread marker (23)",
						uuid = "c99df7f9-f2f1-8a6f-b7bd-a47e76c64e33",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 4,
			name = "[Dalriada D5] Pillar of Shamash - spread lines on marked players",
			uuid = "adfe7025-b578-1366-9b37-3e2670fc4314",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- Shared with [Dalriada D5] Ruinous Pseudomen dashes: data.zadnorPseudo.list = 4 predicted dashes {x,z,h,at(ms)}, only set after the 23712 cast.\n-- Safe area = the 17y arena (BossMod PseudomenBounds, centre -720,-760) minus every dash that has not hit yet.\nlocal Z=data.zadnorPseudo\nlocal L=Z and Z.list\nif not L then return end\nlocal now=Now()\nlocal n=0\nfor i=1,#L do local c=L[i] if c.at+300>now then n=n+1 L[n]=c end end\nfor i=#L,n+1,-1 do L[i]=nil end\nif n==0 then Z.list=nil return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.pos or p.localmapid~=975 then Z.list=nil return end\n-- the 4th dash (24911, 80 long, 4.2s) is not aligned with the gate: take its real position once it is channeling\nlocal last=L[n]\nif last.final and not last.live and now>last.at-4600 then\n for id,e in pairs(TensorCore.entityList('contentid=10007') or {}) do\n  local ci=e.castinginfo\n  if ci and ci.channelingid==24911 and ci.channeltime<ci.casttime and e.pos then\n   last.x,last.z,last.h,last.len,last.live=e.pos.x,e.pos.z,e.pos.h,80,true\n   break\n  end\n end\nend\nlocal ch=Argus2.getNextUnusedChannel(true)\nif not ch then return end\nlocal F=Argus2.RenderFlags\nlocal base=TensorCore.getStaticDrawer(0x5033FF33,2,ch,F.FLAG_OCCLUSION_BASE+F.FLAG_WARP_TERRAIN+F.FLAG_RENDER_UI)\nlocal block=TensorCore.getStaticDrawer(0x00000000,0,ch,F.FLAG_OCCLUDE+F.FLAG_WARP_TERRAIN+F.FLAG_RENDER_UI)\nlocal y=p.pos.y\nbase:addCircle(-720,y,-760,17,false)\nfor i=1,n do local c=L[i]\n block:addRect(c.x,y,c.z,c.len or 100,24,c.h,false)\nend",
						name = "Green 17y arena minus the four dashes",
						uuid = "8a486c21-a9fd-fd14-92c5-85753735fe3a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "Dalriada/D5 Diablo Armament",
			eventType = 12,
			name = "[Dalriada D5] Ruinous Pseudomen - subtractive safe area",
			uuid = "a7c9e135-2b45-9ce4-b7ad-21bf95e50353",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "AutoSim",
			uuid = "6986b47e-35e6-4d04-9dbc-53d5a0c87a98",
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
						actionLua = "self.used=true\nlocal t=TensorCore.mGetTarget()\nif not t or not t.hp then return end\n-- seconds from engaging to the kill, measured from the 10-12-2026 Dalriada clear (first to last player cast on each boss):\n-- D1 Blackburn 67, Augur 43, Alkonost 52, Carrion Crow 81; Scorpion 43, Cuchulainn 212, Satellite 73, Colossus Rubricatus 119; Saunion 284, Dawon 173; Diablo Armament 373\nlocal dur=({[10212]=67,[10207]=43,[10204]=52,[10205]=81,[9564]=43,[10004]=212,[10000]=73,[9682]=119,[10192]=284,[10006]=173,[10007]=373})[t.contentid]\nif not dur then return end\nlocal api=TensorCore.API.TensorACR\nlocal now=api.getAutoSimTime()\nif type(now)~='number' or now<=0 then return end\n-- scale by HP left, so joining or retargeting mid-fight still gives a sensible kill time\napi.setAutoSimKillTime(now+math.max(5,dur*(t.hp.percent or 100)/100))\ndata.dalForecast=data.dalForecast or {}\ndata.dalForecast[t.id]=true",
						conditions = 
						{
							
							{
								"8b354954-cddd-c713-8f11-f096337bc0e4",
								true,
							},
							
							{
								"1a93c680-1dd0-bc92-811d-12eba6435d30",
								true,
							},
							
							{
								"9998c15e-9909-5c87-b666-e61f670b1976",
								true,
							},
						},
						name = "Set the boss's kill time",
						uuid = "9cd5166a-77be-f785-9753-976f74630f51",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "8b354954-cddd-c713-8f11-f096337bc0e4",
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
						uuid = "1a93c680-1dd0-bc92-811d-12eba6435d30",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat or not p.pos then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.incombat or not t.alive or not t.attackable or not t.hp then return false end\nif data.dalForecast and data.dalForecast[t.id] then return false end\n-- D1 bosses have Dalriada-only IDs; the others also need you below the overworld (Dalriada floors sit at y -400 and -540)\nlocal d1={[10212]=true,[10207]=true,[10204]=true,[10205]=true}\nlocal low={[9564]=true,[10004]=true,[10000]=true,[9682]=true,[10192]=true,[10006]=true,[10007]=true}\nreturn not not (d1[t.contentid] or (low[t.contentid] and p.pos.y<-350))",
						dequeueIfLuaFalse = true,
						name = "Engaged a Dalriada boss not yet forecast",
						uuid = "9998c15e-9909-5c87-b666-e61f670b1976",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/AutoSim",
			name = "[Dalriada] Boss AutoSim kill time (fixed, scaled by HP left)",
			throttleTime = 500,
			uuid = "6c57f2a5-28be-fc7b-a508-bcda65deb48a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal id=data.dalWantId\nif id then Player:SetTarget(id) end",
						conditions = 
						{
							
							{
								"234bda6d-6550-9d28-9a62-fad17df2ebc4",
								true,
							},
							
							{
								"3aabaac7-4aa9-d46a-850e-3783e0106b12",
								true,
							},
							
							{
								"e25970a5-1cd2-e770-8a9d-0fe7bb24a0e3",
								true,
							},
						},
						name = "Target the nearest Dalriada boss",
						uuid = "24509e76-9813-54b9-ad0b-3e6749842f71",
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
						localmapid = 975,
						name = "Zadnor map",
						uuid = "234bda6d-6550-9d28-9a62-fad17df2ebc4",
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
						uuid = "3aabaac7-4aa9-d46a-850e-3783e0106b12",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "data.dalWantId=nil\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat or not p.pos then return false end\n-- Dalriada bosses (same lists as the kill-time reaction); the non-D1 ones only count below the overworld\nlocal d1={[10212]=true,[10207]=true,[10204]=true,[10205]=true}\nlocal low={[9564]=true,[10004]=true,[10000]=true,[9682]=true,[10192]=true,[10006]=true,[10007]=true}\nif not next(d1) then return false end\nlocal deep=p.pos.y<-350\nlocal function boss(cid) return d1[cid] or (deep and low[cid]) end\n-- Invincibility (775) and untargetable phases are skipped; only bosses on your floor within 60y\nlocal function ok(e) return e and e.pos and e.alive and e.targetable and math.abs(e.pos.y-p.pos.y)<=6 and TensorCore.getDistance2d(p.pos,e.pos)<60 and not TensorCore.hasBuff(e,775) end\nlocal t=TensorCore.mGetTarget()\nif t and boss(t.contentid) and ok(t) then return false end\nlocal want,best\nfor cid in pairs(d1) do\n for _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=cid}) or {}) do\n  if ok(b) then local d=TensorCore.getDistance2d(p.pos,b.pos) if not best or d<best then want,best=b,d end end\n end\nend\nif deep then\n for cid in pairs(low) do\n  for _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=cid}) or {}) do\n   if ok(b) then local d=TensorCore.getDistance2d(p.pos,b.pos) if not best or d<best then want,best=b,d end end\n  end\n end\nend\nif not want or not want.id then return false end\ndata.dalWantId=want.id\nreturn not (t and t.id==want.id)",
						dequeueIfLuaFalse = true,
						name = "Needs a different target",
						uuid = "e25970a5-1cd2-e770-8a9d-0fe7bb24a0e3",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/AutoSim",
			name = "[Dalriada] Auto target the boss",
			throttleTime = 1000,
			uuid = "9b99cd9e-fb87-ee7e-aa55-cd51f531c7c2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dalriada",
			name = "Satellite corridor",
			uuid = "eed5055f-bfce-2690-9a1e-676e0cfbaaa7",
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
						actionLua = "self.used=true\n-- Log 0837-975-3 (256-341 s): Dalriada Defense Unit Laser Snare panels, rect 16 long (+x from unit) x 20 wide.\n-- Map effect a2=1 on / a2=4 off. Group A (16,18,20,21,23,25) rows z -401.4/-479.4/-519.4: 3 pulses ~1.05 s on, ~1.1 s off, then ~6.0 s off.\n-- Group B (17,19,22,24) rows z -427.4/-499.4: ~4.0 s on, ~6.1 s off.\nlocal grp=(eventArgs.a1==16) and 'A' or 'B'\nlocal on=(eventArgs.a2==1)\ndata.dalSnare=data.dalSnare or {}\nlocal g=data.dalSnare[grp] or {pulse=0,offT=0}\ndata.dalSnare[grp]=g\nlocal now=Now()\nif g.on==on and now-(g.t or 0)<300 then return end\nlocal ms\nif on then\n if grp=='A' then\n  if now-(g.offT or 0)>3000 then g.pulse=1 else g.pulse=(g.pulse or 0)+1 end\n  ms=1050\n else ms=4000 end\nelse\n g.offT=now\n if grp=='A' then ms=((g.pulse or 0)>=3) and 6000 or 1100 else ms=6100 end\nend\ng.on=on g.t=now\nif not (AnyoneCore and AnyoneCore.addWorldTextCountdown) then return end\nlocal rows=(grp=='A') and {-401.4,-479.4,-519.4} or {-427.4,-499.4}\nlocal col=on and 0xFF3333FF or 0xFF00FFFF\nfor i=1,#rows do\n AnyoneCore.addWorldTextCountdown(ms,{x=610,y=-395,z=rows[i]},col,true,1.5)\n AnyoneCore.addWorldTextCountdown(ms,{x=690.3,y=-395,z=rows[i]},col,true,1.5)\nend",
						conditions = 
						{
							
							{
								"62b648d7-65e4-4d4a-b4a3-c9d20ad95851",
								true,
							},
							
							{
								"d1b93e80-190d-e66f-a261-019fb83c8676",
								true,
							},
						},
						name = "Track group + countdown on each panel",
						uuid = "829e7b9a-106f-8f97-8018-683ee86f53aa",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a1,a2=eventArgs.a1,eventArgs.a2\nif (a1~=16 and a1~=17) or (a2~=1 and a2~=4) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or not p.pos then return false end\n-- z up to -260: the section starts while players are still at the north entrance (z -371..-367) or in the previous room (furthest z -334), replay 10-12-2026\nreturn p.pos.x>570 and p.pos.x<725 and p.pos.z>-550 and p.pos.z<-260",
						dequeueIfLuaFalse = true,
						name = "Panel group 16/17 on/off near the corridor",
						uuid = "d1b93e80-190d-e66f-a261-019fb83c8676",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "62b648d7-65e4-4d4a-b4a3-c9d20ad95851",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/Satellite corridor",
			eventType = 14,
			name = "[Dalriada] Laser Snare floor panels - on/off countdowns",
			uuid = "226251ac-e579-a1f1-860f-0c577a12a366",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\n-- High-powered Laser 24213 (radius 80) from Defense Units (10246) at z -534 and -446, beams go +z.\n-- Map effect 27 = lanes x 614/686, 26 = lanes x 606/694. a2=16 arms a lane, a2=64/8 = fired, a2=4 = section end.\n-- Arm -> fire 23.1 s (0837-975-3: 274.0->297.1, 299.0->322.0; replay 10-12-2026: countdown 21.5 at 267.3, fired 288.79).\n-- The first arm of the section is not seen in replays that skip ahead; assumed to be the same 23.1 s.\nlocal me,a2=eventArgs.a1,eventArgs.a2\ndata.dalHPL=data.dalHPL or {}\nlocal now=Now()\nif a2==16 then\n if data.dalHPL[me] and data.dalHPL[me]>now then return end\n data.dalHPL[me]=now+23100\n if AnyoneCore and AnyoneCore.addWorldTextCountdown then\n  local xs=(me==27) and {614,686} or {606,694}\n  for i=1,2 do\n   AnyoneCore.addWorldTextCountdown(23100,{x=xs[i],y=-395,z=-490},0xFF3333FF,true,1.5)\n   AnyoneCore.addWorldTextCountdown(23100,{x=xs[i],y=-395,z=-420},0xFF3333FF,true,1.5)\n  end\n end\nelseif a2==4 then\n data.dalHPL[me]=nil\nend",
						conditions = 
						{
							
							{
								"af92e80b-ba47-4cf0-96e2-54274fc4e31d",
								true,
							},
							
							{
								"e71eee99-ca96-e51e-aadf-73ff5c39e74e",
								true,
							},
						},
						name = "Store/clear lane + countdown",
						uuid = "2dda966c-9103-cb35-9601-97364f4bc01a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a1=eventArgs.a1\nif a1~=26 and a1~=27 then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 or not p.pos then return false end\n-- z up to -260: the first lane is armed as the section starts, while players are still at the north entrance (z -371..-367) or in the previous room (furthest z -334), replay 10-12-2026\nreturn p.pos.x>570 and p.pos.x<725 and p.pos.z>-550 and p.pos.z<-260",
						dequeueIfLuaFalse = true,
						name = "Map effect 26/27 near the corridor",
						uuid = "e71eee99-ca96-e51e-aadf-73ff5c39e74e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 975,
						name = "Map 975",
						uuid = "af92e80b-ba47-4cf0-96e2-54274fc4e31d",
						version = 3,
					},
				},
			},
			displayPath = "Dalriada/Satellite corridor",
			eventType = 14,
			name = "[Dalriada] High-powered Laser - capture next lane (map effect 26/27)",
			uuid = "7e079413-cff5-5360-b651-768c0dd87f49",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "self.used=true\nlocal L=data.dalHPL\nif not L or next(L)==nil then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=975 then return end\nlocal now=Now()\nlocal faint,hot\nfor me,fire in pairs(L) do\n if now>fire+1000 then L[me]=nil\n else\n  local xs=(me==27) and {614,686} or {606,694}\n  local d\n  if fire-now<=5000 then hot=hot or TensorCore.getMoogleFlatDrawer() d=hot\n  else faint=faint or TensorCore.getStaticDrawer(0x303333FF,2) d=faint end\n  -- beams go +z (heading 0): units at z -534 and -446, radius 80 -> covers z -534..-366\n  for i=1,2 do d:addRect(xs[i],-396,-534,168,10,0,false) end\n end\nend",
						name = "Draw next laser lanes",
						uuid = "81974634-f869-45b4-b898-081f52d44b94",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "Dalriada/Satellite corridor",
			eventType = 12,
			name = "[Dalriada] High-powered Laser - lane draws",
			uuid = "1c335ea9-3c8e-70ba-a937-e90158d55865",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl