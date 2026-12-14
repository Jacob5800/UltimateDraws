local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Aloalo Island",
			uuid = "75945df3-1e57-b405-9eda-9e4bf57c64a6",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Aloalo Island",
			name = "Draws",
			uuid = "d718983c-4c6d-fd10-8af1-ec0e9bfc7870",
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
						actionLua = "local e = eventArgs\nlocal cones = {[34899]=60,[34902]=90,[34905]=180,[34916]=120,[34917]=90,[34918]=120,[34919]=180,[34920]=180,[34931]=270,[35116]=60,[35733]=120}\nlocal donuts = {[34945]=4,[35435]=4,[35135]=6,[35487]=8,[35488]=8,[35723]=5}\n-- knockbacks and large raidwide-style casts that should not be shown as danger\nlocal skip = {[35461]=true,[35471]=true,[36114]=true}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nlocal t, id = e.aoeCastType, e.aoeID\nif ms > 0 and not skip[id] then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    local drawn = true\n    if (t == 2 or t == 5) and e.aoeLength < 30 then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    elseif t == 12 then\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    elseif t == 11 then\n        drawer:addTimedCross(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    elseif t == 13 and cones[id] then\n        drawer:addTimedCone(ms, e.x, e.y, e.z, e.aoeLength, math.rad(cones[id]), e.heading, 0, false, true)\n    elseif t == 10 and donuts[id] then\n        drawer:addTimedDonut(ms, e.x, e.y, e.z, donuts[id], e.aoeLength, 0, false, true)\n    else\n        drawn = false\n    end\n    if drawn then AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1) end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"32a195b6-5a25-443a-8ca0-2a647a513bf3",
								true,
							},
							
							{
								"6c134ebd-e86f-955a-bfb0-8f19420d173a",
								true,
							},
						},
						name = "Draw cast AoE",
						uuid = "7a8651d0-a926-bb86-944f-c981820963c3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1176 and eventArgs.friendly ~= true",
						dequeueIfLuaFalse = true,
						name = "Duty and hostile AoE",
						uuid = "6c134ebd-e86f-955a-bfb0-8f19420d173a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1176,
						name = "Map 1176",
						uuid = "32a195b6-5a25-443a-8ca0-2a647a513bf3",
						version = 3,
					},
				},
			},
			displayPath = "Aloalo Island/Draws",
			eventType = 18,
			name = "Aloalo hazard draws",
			timeout = 1,
			uuid = "4b2cbb4c-9be5-d7f1-b899-253a75c6072e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Aloalo Island",
			name = "AutoSim",
			uuid = "52c0b102-0c1a-5062-95ea-2cf8ffbdc759",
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
								"f52c910c-faab-4eb3-af51-c089c0d699dd",
								true,
							},
							
							{
								"91058db6-c0c3-376f-a08a-abc7962255d3",
								true,
							},
							
							{
								"dfbe5f9d-3fee-3ac6-b8a3-73cf3e7eb762",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "5e4557a3-8c40-cf51-bb39-e455fc60a451",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1176",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "dfbe5f9d-3fee-3ac6-b8a3-73cf3e7eb762",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "91058db6-c0c3-376f-a08a-abc7962255d3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1176,
						name = "Map 1176",
						uuid = "f52c910c-faab-4eb3-af51-c089c0d699dd",
						version = 3,
					},
				},
			},
			displayPath = "Aloalo Island/AutoSim",
			eventType = 11,
			name = "Aloalo helper setup",
			timeout = 30,
			uuid = "138469e8-965d-e794-813c-e486e2746278",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1176 or player.incombat then self.used = true; return end\ndata.variantTargeted = data.variantTargeted or {}\nlocal boss, nearest = nil, 35 * 35\nfor _, cid in ipairs({12527, 12605, 12639, 12506, 12636}) do\n    if not data.variantTargeted[cid] then\n        for _, c in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.pos then\n                local dx, dy, dz = c.pos.x - player.pos.x, c.pos.y - player.pos.y, c.pos.z - player.pos.z\n                local distance = dx*dx + dy*dy + dz*dz\n                if distance <= nearest then boss, nearest = c, distance end\n            end\n        end\n    end\nend\nif boss then\n    data.variantTargeted[boss.contentid] = true\n    local current = TensorCore.mGetTarget()\n    if not (current and current.alive and current.targetable and current.attackable) then\n        d(\"[Variant targeting] request \" .. tostring(boss.contentid))\n        Player:SetTarget(boss.id)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"8cbfe33d-1545-a673-87ac-bd0e7d57412f",
								true,
							},
							
							{
								"b6121523-b3bb-5548-80fb-4ad4fb56994b",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "4eace997-2bb8-5a24-a51a-3ef8cd966fc8",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1176 and not p.incombat",
						dequeueIfLuaFalse = true,
						name = "Duty and out of combat",
						uuid = "b6121523-b3bb-5548-80fb-4ad4fb56994b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "8cbfe33d-1545-a673-87ac-bd0e7d57412f",
						version = 3,
					},
				},
			},
			displayPath = "Aloalo Island/AutoSim",
			name = "Aloalo select boss at encounter start",
			throttleTime = 500,
			uuid = "a7f8f7d7-c25f-9c77-9def-d1fa88553563",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- boss fight lengths from logs: Quaqua ~154 s, Ketuduke ~225 s, Lala ~240 s\nlocal player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\ndata.variantForecast = data.variantForecast or {}\nlocal api = TensorCore.API.TensorACR\nfor cid, seconds in pairs({[12527] = 154, [12605] = 225, [12639] = 240}) do\n    if not data.variantForecast[cid] then\n        for _, c in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.incombat and c.distance2d <= 40 then\n                local ok, elapsed = pcall(api.getAutoSimTime)\n                if ok and type(elapsed) == \"number\" and elapsed >= 0 then\n                    api.setAutoSimKillTime(elapsed + seconds)\n                    api.clearAutoSimUncertainty()\n                    api.addAutoSimUncertainty(0, 30)\n                    data.variantForecast[cid] = true\n                end\n                break\n            end\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"c4fb95dc-1d9f-57ad-ae94-6999b83d9033",
								true,
							},
							
							{
								"636cc269-2ac5-fd5a-b4e2-030c5eb6ae83",
								true,
							},
						},
						name = "Set boss kill time",
						uuid = "e9b0c3ba-b4bc-bd94-ae1c-ec0db6f53d61",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1176 and p.incombat == true",
						dequeueIfLuaFalse = true,
						name = "Duty and in combat",
						uuid = "636cc269-2ac5-fd5a-b4e2-030c5eb6ae83",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c4fb95dc-1d9f-57ad-ae94-6999b83d9033",
						version = 3,
					},
				},
			},
			displayPath = "Aloalo Island/AutoSim",
			name = "Aloalo boss AutoSim forecast",
			throttleTime = 1000,
			uuid = "01fcf44e-daa0-ddc2-9cc4-86dcef20d52a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Sil'dihn Subterrane",
			uuid = "621dca66-8aa6-7849-be3b-e8658d6bdeee",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Sil'dihn Subterrane",
			name = "Draws",
			uuid = "fad9d269-03f9-5585-96b3-de349f1e3c98",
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
						actionLua = "local e = eventArgs\n-- cone angles and donut inner radii from BossMod V01Sildihn\nlocal cones = {[28908]=180,[28922]=90,[28929]=90,[29851]=30,[29853]=30,[29904]=60,[29905]=180,[30511]=90,[30512]=90,[30513]=225,[30514]=90,[30515]=90,[30516]=225}\nlocal donuts = {[29909]=3,[30274]=8,[30275]=13,[30276]=18,[30521]=5,[30524]=5,[30528]=5}\n-- knockbacks that should not be shown as danger\nlocal skip = {[29902]=true,[29911]=true,[29913]=true,[30532]=true,[30534]=true}\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nlocal t, id = e.aoeCastType, e.aoeID\nif ms > 0 and not skip[id] then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    local drawn = true\n    if (t == 2 or t == 5) and e.aoeLength < 30 then\n        drawer:addTimedCircle(ms, e.x, e.y, e.z, e.aoeLength, 0, false, true)\n    elseif t == 12 then\n        drawer:addTimedRect(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    elseif t == 11 then\n        drawer:addTimedCross(ms, e.x, e.y, e.z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n    elseif t == 13 and cones[id] then\n        drawer:addTimedCone(ms, e.x, e.y, e.z, e.aoeLength, math.rad(cones[id]), e.heading, 0, false, true)\n    elseif t == 10 and donuts[id] then\n        drawer:addTimedDonut(ms, e.x, e.y, e.z, donuts[id], e.aoeLength, 0, false, true)\n    else\n        drawn = false\n    end\n    if drawn then AnyoneCore.addWorldTextCountdown(ms, {x=e.x,y=e.y+1,z=e.z}, 0xFFFFFFFF, true, 1.1) end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"a7604549-0b11-4b1d-98d0-381d1564d4ef",
								true,
							},
							
							{
								"e59d7392-8490-e2ed-afaf-f2dded1c86e9",
								true,
							},
						},
						name = "Draw cast AoE",
						uuid = "dfe7fecb-36bd-a2d2-af1e-8c8b0bc9c93c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1069 and eventArgs.friendly ~= true",
						dequeueIfLuaFalse = true,
						name = "Duty and hostile AoE",
						uuid = "e59d7392-8490-e2ed-afaf-f2dded1c86e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1069,
						name = "Map 1069",
						uuid = "a7604549-0b11-4b1d-98d0-381d1564d4ef",
						version = 3,
					},
				},
			},
			displayPath = "The Sil'dihn Subterrane/Draws",
			eventType = 18,
			name = "Sil'dihn Variant hazard draws",
			timeout = 1,
			uuid = "a2d27695-9392-4793-b2e2-31ceefefb03c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Sil'dihn Subterrane",
			name = "AutoSim",
			uuid = "1546d8ae-f7a3-2494-8d52-217eb22ecc3d",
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
								"0a384e12-3022-4555-bf6b-10b51d449d7a",
								true,
							},
							
							{
								"081f82e4-6cb1-c66d-a8ff-50842f76edd5",
								true,
							},
							
							{
								"764c24bd-f21d-bd3a-b8ae-47cd87075512",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "7922a8bd-8d7e-4989-8b0b-2462941b1b28",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1069",
						dequeueIfLuaFalse = true,
						name = "Duty",
						uuid = "764c24bd-f21d-bd3a-b8ae-47cd87075512",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "081f82e4-6cb1-c66d-a8ff-50842f76edd5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1069,
						name = "Map 1069",
						uuid = "0a384e12-3022-4555-bf6b-10b51d449d7a",
						version = 3,
					},
				},
			},
			displayPath = "The Sil'dihn Subterrane/AutoSim",
			eventType = 11,
			name = "Sil'dihn Variant helper setup",
			timeout = 30,
			uuid = "b4a4a679-0b98-ed3f-83e0-bc4c15259db8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1069 or player.incombat then self.used = true; return end\ndata.variantTargeted = data.variantTargeted or {}\nlocal boss, nearest = nil, 35 * 35\nfor _, cid in ipairs({11442, 11369, 11387, 11393, 11419}) do\n    if not data.variantTargeted[cid] then\n        for _, c in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=cid}) or {}) do\n            if c.alive and c.targetable and c.attackable and c.pos then\n                local dx, dy, dz = c.pos.x - player.pos.x, c.pos.y - player.pos.y, c.pos.z - player.pos.z\n                local distance = dx*dx + dy*dy + dz*dz\n                if distance <= nearest then boss, nearest = c, distance end\n            end\n        end\n    end\nend\nif boss then\n    data.variantTargeted[boss.contentid] = true\n    local current = TensorCore.mGetTarget()\n    if not (current and current.alive and current.targetable and current.attackable) then\n        d(\"[Variant targeting] request \" .. tostring(boss.contentid))\n        Player:SetTarget(boss.id)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"4994db53-11c6-33f0-afd0-5099c3c11ef4",
								true,
							},
							
							{
								"cb0cc42e-8e76-6921-bc71-4a809b3d0e69",
								true,
							},
						},
						name = "Select nearby boss once",
						uuid = "fa694888-fdcc-2d11-bfad-12607a793dfd",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1069 and not p.incombat",
						dequeueIfLuaFalse = true,
						name = "Duty and out of combat",
						uuid = "cb0cc42e-8e76-6921-bc71-4a809b3d0e69",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "4994db53-11c6-33f0-afd0-5099c3c11ef4",
						version = 3,
					},
				},
			},
			displayPath = "The Sil'dihn Subterrane/AutoSim",
			name = "Sil'dihn Variant select boss at encounter start",
			throttleTime = 500,
			uuid = "ea85f95f-3d3d-bbdc-bd2b-4b9d387566f2",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl