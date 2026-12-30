local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Fight Timer",
			uuid = "444d23d2-1137-6f26-4a9b-b6e43b556ae2",
		},
		inheritanceRoot = "Fight Timer",
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Quantum40",
			uuid = "aee149b8-04ba-1702-b8be-631dc6ce4051",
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
						displayPath = "",
						name = "Quantum40",
						uuid = "270af919-0510-d7b2-9ca7-cd5db06cdc12",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 2500,
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertText = "NO DEBUFF",
						conditions = 
						{
							
							{
								"22e37a6e-3216-796e-9b04-67b9ef438e3d",
								true,
							},
							
							{
								"5b6e3f7e-72c5-5382-bdd8-d605a492b860",
								true,
							},
							
							{
								"ab86153d-46f9-5d16-9902-342adb140bba",
								true,
							},
							
							{
								"e78a174c-7cbb-85e0-91f3-57e66ad39205",
								true,
							},
						},
						displayPath = "Quantum40",
						name = "NO DEBUFF",
						uuid = "fb6639f3-4878-24f3-be47-10a019724da4",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40_no_debuff_next = Now() + 5000\nself.used = true",
						conditions = 
						{
							
							{
								"22e37a6e-3216-796e-9b04-67b9ef438e3d",
								true,
							},
							
							{
								"5b6e3f7e-72c5-5382-bdd8-d605a492b860",
								true,
							},
							
							{
								"ab86153d-46f9-5d16-9902-342adb140bba",
								true,
							},
							
							{
								"e78a174c-7cbb-85e0-91f3-57e66ad39205",
								true,
							},
						},
						displayPath = "Quantum40",
						name = "Start 5s gap",
						uuid = "ba30110d-e50e-d554-a1c5-f4ba156cbbfc",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "b0da491a-ce19-886e-a4f3-ccbd33e13d0c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40",
						localmapid = 1311,
						name = "Quantum40 Map",
						uuid = "22e37a6e-3216-796e-9b04-67b9ef438e3d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 6,
						buffIDList = 
						{
							4559,
							4560,
						},
						category = "Self",
						displayPath = "Quantum40",
						name = "Missing Dark + Light Vengeance",
						uuid = "ab86153d-46f9-5d16-9902-342adb140bba",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local nextAt = data.q40_no_debuff_next\nreturn nextAt == nil or Now() >= nextAt",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40",
						name = "5s since last alert",
						uuid = "e78a174c-7cbb-85e0-91f3-57e66ad39205",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 2,
						hpType = 2,
						hpValue = 1,
						name = "Alive",
						uuid = "5b6e3f7e-72c5-5382-bdd8-d605a492b860",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40",
			name = "[Quantum40] No Debuff Alert",
			throttleTime = 1000,
			timeout = 2,
			uuid = "03378a63-bf84-fb01-89af-12b8a47fd06a",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "Bounds of Sin",
			uuid = "fad96cfa-f669-1012-b7bc-2df8dd44bd0c",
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
						displayPath = "",
						name = "Quantum40",
						uuid = "2139f284-4534-be8f-a2e4-f4eae3b9af2f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Bounds of Sin",
						uuid = "7f8aba7a-1fcc-db18-aa76-b81805c81059",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif p == nil or p.pos == nil then\n    self.used = true\n    return\nend\n\nlocal function assignedRole(entity)\n    if entity == nil then\n        return nil\n    end\n    if entity.name and gLj_Toolbox and gLj_Toolbox.Settings and gLj_Toolbox.Settings.partyRoles then\n        local assigned = gLj_Toolbox.Settings.partyRoles[entity.name]\n        if assigned ~= nil and assigned ~= \"None\" then\n            return assigned\n        end\n    end\n    if gLj_PartyRoles and entity.id ~= nil then\n        for candidate, entityID in pairs(gLj_PartyRoles) do\n            if entityID == entity.id then\n                return candidate\n            end\n        end\n    end\n    return nil\nend\n\nlocal function roleKind(role)\n    if role == \"MT\" or role == \"OT\" then\n        return \"tank\"\n    elseif role == \"H1\" or role == \"H2\" then\n        return \"healer\"\n    elseif role == \"M1\" or role == \"M2\" then\n        return \"melee\"\n    elseif role == \"R1\" or role == \"R2\" then\n        return \"ranged\"\n    end\n    return nil\nend\n\nlocal function jobKind(job)\n    if job == 19 or job == 21 or job == 32 or job == 37 then\n        return \"tank\"\n    elseif job == 24 or job == 28 or job == 33 or job == 40 then\n        return \"healer\"\n    elseif job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41 then\n        return \"melee\"\n    end\n    return \"ranged\"\nend\n\nlocal function entityKind(entity)\n    return roleKind(assignedRole(entity)) or jobKind(entity and entity.job)\nend\n\nlocal kind = entityKind(p)\nif kind == nil then\n    self.used = true\n    return\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal seen = {}\nlocal function addEntity(entity)\n    if entity and entity.id and not seen[entity.id] then\n        seen[entity.id] = true\n        return true\n    end\n    return false\nend\naddEntity(p)\n\nlocal entities = {p}\nfor _, entity in pairs(party) do\n    if addEntity(entity) then\n        table.insert(entities, entity)\n    end\nend\n\nlocal centerX = -600.0\nlocal centerZ = -300.0\nlocal minX, maxX = p.pos.x, p.pos.x\nlocal minZ, maxZ = p.pos.z, p.pos.z\nfor _, entity in ipairs(entities) do\n    if entity.pos then\n        minX = math.min(minX, entity.pos.x)\n        maxX = math.max(maxX, entity.pos.x)\n        minZ = math.min(minZ, entity.pos.z)\n        maxZ = math.max(maxZ, entity.pos.z)\n    end\nend\n\nlocal axis\nlocal xSpread = maxX - minX\nlocal zSpread = maxZ - minZ\nif xSpread > zSpread * 1.15 then\n    axis = \"WE\"\nelseif zSpread > xSpread * 1.15 then\n    axis = \"NS\"\nelse\n    axis = \"NS\"\nend\n\nlocal partnerKind\nif axis == \"NS\" then\n    if kind == \"tank\" then\n        partnerKind = \"melee\"\n    elseif kind == \"melee\" then\n        partnerKind = \"tank\"\n    elseif kind == \"healer\" then\n        partnerKind = \"ranged\"\n    elseif kind == \"ranged\" then\n        partnerKind = \"healer\"\n    end\nelse\n    if kind == \"tank\" then\n        partnerKind = \"ranged\"\n    elseif kind == \"ranged\" then\n        partnerKind = \"tank\"\n    elseif kind == \"healer\" then\n        partnerKind = \"melee\"\n    elseif kind == \"melee\" then\n        partnerKind = \"healer\"\n    end\nend\n\nif partnerKind == nil then\n    self.used = true\n    return\nend\n\nlocal partnerRoles = {}\nif axis == \"NS\" then\n    if kind == \"tank\" then\n        partnerRoles = { \"M1\", \"M2\" }\n    elseif kind == \"melee\" then\n        partnerRoles = { \"MT\", \"OT\" }\n    elseif kind == \"healer\" then\n        partnerRoles = { \"R1\", \"R2\" }\n    elseif kind == \"ranged\" then\n        partnerRoles = { \"H1\", \"H2\" }\n    end\nelse\n    if kind == \"tank\" then\n        partnerRoles = { \"R1\", \"R2\" }\n    elseif kind == \"ranged\" then\n        partnerRoles = { \"MT\", \"OT\" }\n    elseif kind == \"healer\" then\n        partnerRoles = { \"M1\", \"M2\" }\n    elseif kind == \"melee\" then\n        partnerRoles = { \"H1\", \"H2\" }\n    end\nend\n\nlocal exactPartners = {}\nlocal fallbackPartners = {}\nlocal exactSeen = {}\nlocal fallbackSeen = {}\nfor _, entity in ipairs(entities) do\n    if entity.id ~= p.id and entity.pos then\n        local entityRole = assignedRole(entity)\n        local exact = false\n        for _, partnerRole in ipairs(partnerRoles) do\n            if entityRole == partnerRole then\n                exact = true\n                break\n            end\n        end\n        if exact and not exactSeen[entity.id] then\n            exactSeen[entity.id] = true\n            table.insert(exactPartners, entity)\n        end\n        if entityKind(entity) == partnerKind and not fallbackSeen[entity.id] then\n            fallbackSeen[entity.id] = true\n            table.insert(fallbackPartners, entity)\n        end\n    end\nend\n\nlocal partners = (#exactPartners > 0) and exactPartners or fallbackPartners\n\nlocal sideOffset = 8.5\nlocal sideX, sideZ\nif axis == \"NS\" then\n    sideX = centerX\n    sideZ = (kind == \"tank\" or kind == \"melee\") and (centerZ - sideOffset) or (centerZ + sideOffset)\nelse\n    sideX = (kind == \"tank\" or kind == \"ranged\") and (centerX - sideOffset) or (centerX + sideOffset)\n    sideZ = centerZ\nend\n\nlocal target = {x = sideX, y = p.pos.y, z = sideZ}\nlocal distance = TensorCore.getDistance2d(p.pos, target)\nlocal heading = TensorCore.getHeadingToTarget(p.pos, target)\nlocal length = math.max(3.0, math.min(distance, sideOffset))\nlocal drawer = TensorCore.getCachedFlatDrawer(0xDD50FF70, 0xDD50FF70, 0xDD50FF70, 0xFFFFFFFF, 2.4, 1)\ndrawer:addTimedArrow(8000, p.pos.x, p.pos.y, p.pos.z, heading, length, 0.9, 1.8, 1.3, 0, false)\n\nlocal labels = {}\nfor _, entity in ipairs(partners) do\n    drawer:addTimedCircleOnEnt(8000, entity.id, 1.5, 0, false, true)\n    local label = tostring(entity.name or \"\")\n    if label == \"\" or label == \"Player\" then\n        label = tostring(assignedRole(entity) or entity.job or partnerKind)\n    end\n    table.insert(labels, label)\nend\n\nlocal partnerLabel\nif #labels == 0 then\n    partnerLabel = tostring(partnerKind)\nelseif #labels == 1 then\n    partnerLabel = labels[1]\nelse\n    partnerLabel = table.concat(labels, \" / \")\nend\nTensorCore.addAlertText(3500, \"STACK WITH \" .. partnerLabel, 0.85, 2, false)\n\nself.used = true\n",
						conditions = 
						{
							
							{
								"0a7dc35e-6b42-8c22-a225-ae1cd971443a",
								true,
							},
							
							{
								"827cb6c8-2801-74a2-80c7-aa643e6e571e",
								true,
							},
						},
						displayPath = "Quantum40/Bounds of Sin",
						name = "Draw partner split and marker",
						uuid = "88d16770-1de3-6ad0-bd23-78dddac39706",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "7b38fea1-907a-87a3-a6e3-80f28c2d6c84",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Bounds of Sin",
						uuid = "5aeb4423-a420-ed11-9f28-02c73599fddd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						conditionLua = "\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1311 and spellID == 44121 and entityContentID == 14038\n",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Bounds of Sin",
						eventArgType = 2,
						eventSpellID = 44121,
						name = "Bounds cast spell (Argus)",
						uuid = "0a7dc35e-6b42-8c22-a225-ae1cd971443a",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Bounds of Sin",
						eventArgOptionType = 2,
						eventEntityContentID = 14038,
						name = "Devoured Eater entity (Moogle)",
						uuid = "827cb6c8-2801-74a2-80c7-aa643e6e571e",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Bounds of Sin",
			enabled = false,
			eventType = 3,
			name = "[Quantum40] Bounds of Sin - Partner Split",
			throttleTime = 1000,
			timeout = 2,
			uuid = "00b07f2e-ef42-3014-a5a6-7c2bf4b6c08e",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "4a3c3287-75d0-b4a5-8b84-d0590276bcbf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Bounds of Sin",
						uuid = "d361f3ed-f29e-5e24-a96b-c58e15ba98bd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local b=data.q40bounds or {at=Now()};data.q40bounds=b;b.resolvedAt=Now()\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.pos then self.used=true return end\nlocal s=data.q40bounds\nif not s or Now()-s.at>15000 then s={at=Now()};data.q40bounds=s end\nif s.towerUntil then self.used=true return end\nif not data.q40towers or not next(data.q40towers) then self.used=true return end\ns.towerAt=Now()+1300\ns.towerUntil=Now()+5500\nself.used=true",
						conditions = 
						{
							
							{
								"03b8aa15-d3b9-56ad-8ff7-a1d02fbc6d21",
								true,
							},
							
							{
								"4b51d832-e238-456f-bbed-bcb05bf07b35",
								true,
							},
						},
						displayPath = "Quantum40/Bounds of Sin",
						name = "Draw role tower and debuff warning",
						uuid = "ad91edcc-ad37-f360-8d16-abc6acd12c38",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "ad215653-1049-1010-9142-09782ed40e65",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Bounds of Sin",
						uuid = "ccc00447-54d4-dc70-a45a-b5c44422ada2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						conditionLua = "\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1311 and spellID == 44123 and entityContentID == 14038\n",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Bounds of Sin",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 44123,
						name = "Matching spell",
						spellIDList = 
						{
							44123,
							44124,
						},
						uuid = "03b8aa15-d3b9-56ad-8ff7-a1d02fbc6d21",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Bounds of Sin",
						eventArgOptionType = 2,
						eventEntityContentID = 14038,
						name = "Devoured Eater entity (Moogle)",
						uuid = "4b51d832-e238-456f-bbed-bcb05bf07b35",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Bounds of Sin",
			eventType = 2,
			name = "[Quantum40] Bounds of Sin - Tower Guide",
			throttleTime = 1000,
			timeout = 2,
			uuid = "877df1ab-538b-be75-b662-3ac0a25a9f72",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "Scourging Blaze",
			uuid = "272ce160-bcb2-fa64-b0a7-78a871952341",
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
						displayPath = "",
						name = "Quantum40",
						uuid = "6ddf2e23-da67-681f-bd98-1ef436618ac3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Scourging Blaze",
						uuid = "bb2e1b2e-ff84-b672-b6de-5e9c2150d4f2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local id=eventArgs.spellID\nlocal s=data.quantum40_scourging\nif id==44797 or id==44798 then\n if s and s.openingID==id and Now()-s.at<1000 then self.used=true return end\n if s then for _,h in ipairs(s.handles or {}) do Argus.deleteTimedShape(h) end;for _,l in pairs(s.lines or {}) do for _,h in pairs(l.handles or {}) do Argus.deleteTimedShape(h) end end end\n s={orbs={},handles={},lines={},at=Now(),openingID=id};data.quantum40_scourging=s\nend\nif s then s.mode=(id==44797 or id==44799) and 'EW' or 'NS' end\nself.used=true",
						conditions = 
						{
							
							{
								"07690648-780c-8f50-b16f-2255bb3c2f79",
								true,
							},
							
							{
								"37f7f123-0880-72a2-9260-812178764381",
								true,
							},
						},
						displayPath = "Quantum40/Scourging Blaze",
						name = "Store NS or EW opening",
						uuid = "de15a572-5cda-fb2d-8c85-acdc5fbf35b7",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "a9f132cb-cc30-14fd-a41c-f06b9974c010",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Scourging Blaze",
						uuid = "d23b8b2a-0142-1cc7-9676-1c8e8938f4fe",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						conditionLua = "\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1311 and entityContentID == 14037 and (spellID == 44798 or spellID == 44797)\n",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Scourging Blaze",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Matching spell",
						spellIDList = 
						{
							44797,
							44798,
							44799,
							44800,
						},
						uuid = "07690648-780c-8f50-b16f-2255bb3c2f79",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Scourging Blaze",
						eventArgOptionType = 2,
						eventEntityContentID = 14037,
						name = "Eminent Grief entity (Moogle)",
						uuid = "37f7f123-0880-72a2-9260-812178764381",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Scourging Blaze",
			eventType = 2,
			name = "[Quantum40] Scourging Blaze - Read Opening",
			timeout = 2,
			uuid = "97094a77-1f6e-6b9d-88b2-94b7e0c1f078",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "f76d869a-429a-b311-b2a2-6d59193787d8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Scourging Blaze",
						uuid = "192f8bdc-43cc-0219-9f66-55bc73180554",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.quantum40_scourging\nif not s or not s.mode then self.used=true return end\nlocal x,z=eventArgs.x,eventArgs.z\nfor _,o in ipairs(s.orbs) do if math.abs(o.x-x)<.5 and math.abs(o.z-z)<.5 then self.used=true return end end\ns.orbs[#s.orbs+1]={x=x,z=z,dx=s.mode=='EW' and 1 or 0,dz=s.mode=='NS' and 1 or 0}\nlocal candidates={{x=-594.25,z=-313},{x=-594.25,z=-287},{x=-605.75,z=-287},{x=-605.75,z=-313}}\nlocal good={}\nfor _,p in ipairs(candidates) do\n local safe=true\n for _,o in ipairs(s.orbs) do local across=(p.x-o.x)*o.dz-(p.z-o.z)*o.dx;if math.abs(across)<5 then safe=false break end end\n if safe then good[#good+1]=p end\nend\ns.safe=#good==1 and good[1] or nil\nself.used=true",
						conditions = 
						{
							
							{
								"f2d82571-843f-477f-a934-0df8e9a14794",
								true,
							},
							
							{
								"f4c260ce-5982-faf7-8cbe-21ea12a692d4",
								true,
							},
						},
						displayPath = "Quantum40/Scourging Blaze",
						name = "Draw numbered safe marker",
						uuid = "9d9ea67d-e1db-05da-8c40-0cc2c888e7c3",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "78bb3219-4ae6-6d9a-959a-989150550ad9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Scourging Blaze",
						uuid = "2dd2d399-a964-3f9f-9995-cd7b6a5b8d8b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.keyID==2014832 and eventArgs.state==1",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Scourging Blaze",
						name = "Active crystal creation",
						uuid = "f4c260ce-5982-faf7-8cbe-21ea12a692d4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1311,
						name = "Map 1311",
						uuid = "f2d82571-843f-477f-a934-0df8e9a14794",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Scourging Blaze",
			eventType = 29,
			name = "[Quantum40] Scourging Blaze - Safe Marker",
			timeout = 2,
			uuid = "f789b6b5-15c7-013f-a3f8-e68632daf80e",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "LJ Quantum",
			uuid = "659dd06a-e0c2-30fd-af58-af52535bf262",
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
						aType = "Misc",
						conditions = 
						{
							
							{
								"5485188d-ecba-2fc5-aafe-665761770072",
								true,
							},
							
							{
								"a8f5541e-5c47-c2f8-8448-c8bf00409550",
								true,
							},
							
							{
								"db7d4579-907f-39b7-b172-6b66edd143a5",
								true,
							},
						},
						endIfUsed = true,
						name = "Stop Moving",
						stopMoving = true,
						uuid = "9fa3b01d-c6c8-282c-b6a7-67b2e5f4ba12",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Misc",
						conditions = 
						{
							
							{
								"5485188d-ecba-2fc5-aafe-665761770072",
								true,
							},
							
							{
								"a8f5541e-5c47-c2f8-8448-c8bf00409550",
								true,
							},
							
							{
								"a93278d6-7d7b-4e52-a012-91bd6ed42667",
								true,
							},
							
							{
								"e58acd91-04e3-d91f-9f80-ec5d646975b7",
								true,
							},
							
							{
								"2955e76e-d6c1-84e3-94d9-7565b11b7c2c",
								false,
							},
							
							{
								"693fe82e-8708-e70c-873a-bf286231a30b",
								false,
							},
							
							{
								"f051a4f7-b8c4-c279-a6c2-262d1a147434",
								false,
							},
						},
						endIfUsed = true,
						name = "Target Dark Boss",
						setTarget = true,
						targetContentID = 14038,
						targetType = "ContentID",
						uuid = "18de7548-aa73-37c7-a1f6-1e91f567b1ea",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Misc",
						conditions = 
						{
							
							{
								"5485188d-ecba-2fc5-aafe-665761770072",
								true,
							},
							
							{
								"a8f5541e-5c47-c2f8-8448-c8bf00409550",
								true,
							},
							
							{
								"a93278d6-7d7b-4e52-a012-91bd6ed42667",
								true,
							},
							
							{
								"ede039a8-7958-e8a8-882c-5946fd4798fa",
								true,
							},
							
							{
								"6047a452-1222-a016-a6ef-bb33ed71a0b4",
								false,
							},
							
							{
								"693fe82e-8708-e70c-873a-bf286231a30b",
								false,
							},
							
							{
								"f051a4f7-b8c4-c279-a6c2-262d1a147434",
								false,
							},
						},
						endIfUsed = true,
						name = "Target Light Boss",
						setTarget = true,
						targetContentID = 14037,
						targetType = "ContentID",
						uuid = "93d84d1d-cf4c-a327-b95b-bcdf0f43adca",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Misc",
						conditions = 
						{
							
							{
								"5485188d-ecba-2fc5-aafe-665761770072",
								true,
							},
							
							{
								"a8f5541e-5c47-c2f8-8448-c8bf00409550",
								true,
							},
							
							{
								"a378b4de-6466-4ab9-8cbe-26365d68f9e4",
								true,
							},
							
							{
								"f051a4f7-b8c4-c279-a6c2-262d1a147434",
								true,
							},
						},
						endIfUsed = true,
						name = "Target Adds or Nail",
						setTarget = true,
						targetType = "Detection Target",
						uuid = "814a0c68-c483-3342-b4f4-b91d2b3dd7a2",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1311,
							1333,
							1290,
						},
						uuid = "5485188d-ecba-2fc5-aafe-665761770072",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return FFXIV_Common_BotRunning == true",
						name = "Assist Enabled",
						uuid = "a8f5541e-5c47-c2f8-8448-c8bf00409550",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- Leave the target alone while a Vodoriga (14039) is up or you are on a living font (14042) or Flameborn (14041).\n-- Hands off while any font is up in Quantum: the closest-font reaction picks once.\nlocal me = TensorCore.mGetPlayer()\nif me and me.localmapid == 1311 then\n    for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 14042}) or {}) do\n        if e.alive and e.targetable then return false end\n    end\nend\nlocal t = TensorCore.mGetTarget()\nif t and (t.contentid == 14042 or t.contentid == 14041) and t.alive and t.targetable then return false end\nfor _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 14039}) or {}) do\n    if e.alive and e.targetable then return false end\nend\nreturn true",
						name = "No add up, not on a font",
						uuid = "a93278d6-7d7b-4e52-a012-91bd6ed42667",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- Pick only when you are not already on a living font (14042), Vodoriga (14039) or Flameborn (14041).\n-- Hands off while any font is up in Quantum: the closest-font reaction picks once.\nlocal me = TensorCore.mGetPlayer()\nif me and me.localmapid == 1311 then\n    for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 14042}) or {}) do\n        if e.alive and e.targetable then return false end\n    end\nend\nlocal t = TensorCore.mGetTarget()\nreturn not (t and (t.contentid == 14042 or t.contentid == 14039 or t.contentid == 14041) and t.alive and t.targetable)",
						name = "Not on a font or add",
						uuid = "a378b4de-6466-4ab9-8cbe-26365d68f9e4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						buffID = 4562,
						category = "Self",
						name = "Chains of Condemnation",
						uuid = "db7d4579-907f-39b7-b172-6b66edd143a5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						buffID = 4559,
						category = "Self",
						name = "Dark Vengeance",
						uuid = "e58acd91-04e3-d91f-9f80-ec5d646975b7",
						version = 5,
					},
				},
				
				{
					data = 
					{
						buffID = 4560,
						category = "Self",
						name = "Light Vengeance",
						uuid = "ede039a8-7958-e8a8-882c-5946fd4798fa",
						version = 5,
					},
				},
				
				{
					data = 
					{
						conditionType = 2,
						contentid = 14038,
						name = "Dark Boss Target",
						uuid = "2955e76e-d6c1-84e3-94d9-7565b11b7c2c",
						version = 5,
					},
				},
				
				{
					data = 
					{
						conditionType = 2,
						contentid = 14037,
						name = "Light Boss Target",
						uuid = "6047a452-1222-a016-a6ef-bb33ed71a0b4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						conditionType = 2,
						contentid = 14041,
						name = "Flameborn Target",
						uuid = "693fe82e-8708-e70c-873a-bf286231a30b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						filterTargetType = "ContentID",
						name = "F - Nails",
						partyTargetContentID = 14042,
						uuid = "5c27b545-a9fe-7903-9b71-62fc4205f3a1",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						filterTargetSubtype = "Highest HP",
						filterTargetType = "ContentID",
						name = "F - Adds",
						partyTargetContentID = 14039,
						uuid = "b2fe0626-0c36-1950-b025-8e9c6171c5bd",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						matchAnyBuff = true,
						name = "F - Adds OR Nails Exist",
						partyTargetNumber = 0,
						uuid = "f051a4f7-b8c4-c279-a6c2-262d1a147434",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/LJ Quantum",
			name = "Lj: Quantum | Target Selector",
			uuid = "3aa04d0d-336d-24b8-a464-9eec88d3c0a6",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "Mitigations",
			uuid = "158b67e5-32bc-f645-8647-8bec70b05539",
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
						displayPath = "",
						name = "Quantum40",
						uuid = "08a16e56-8b2e-c750-900d-9d6e908e7a90",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Mitigations",
						uuid = "134a9f89-c4d8-e401-92a8-5d0bcc20cf7c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "TANK LIMIT BREAK NOW",
						conditions = 
						{
							
							{
								"4c23ee99-4416-4473-8536-1c688c147d3f",
								true,
							},
							
							{
								"a9064e4c-00c2-d9cd-b3f2-5c3f3b0a0836",
								true,
							},
							
							{
								"a19b5e12-a8fc-10a7-acb5-3bffee198b2b",
								true,
							},
						},
						displayPath = "Quantum40/Mitigations",
						name = "TTS - Tank LB",
						uuid = "900e73b2-ee19-78c1-82a0-0e186708a6c0",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Quantum40",
						uuid = "452c25d2-20e4-c7fa-9c74-13dc313f0258",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Quantum40",
						name = "Mitigations",
						uuid = "ac07e33b-2de3-2dca-8aff-27bc1076eddd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Mitigations",
						localMapIDList = 
						{
							1311,
							1333,
							1290,
						},
						name = "Q40 map",
						uuid = "4c23ee99-4416-4473-8536-1c688c147d3f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Mitigations",
						eventArgType = 2,
						eventSpellID = 44171,
						name = "Self-destruct action",
						uuid = "a9064e4c-00c2-d9cd-b3f2-5c3f3b0a0836",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not eventArgs or eventArgs.spellID ~= 44171 then\n    return false\nend\n\nif Q40RoleConfig == nil or Q40RoleConfig.mitSlot == nil or Q40RoleConfig.mitSlot() ~= \"tank\" then\n    return false\nend\n\nlocal mapID = tonumber(player.localmapid)\nif mapID ~= 1311 and mapID ~= 1333 and mapID ~= 1290 then\n    return false\nend\n\ndata.quantum40_tank_lb_warning = data.quantum40_tank_lb_warning or {}\nlocal state = data.quantum40_tank_lb_warning\nlocal timer = tonumber(TensorReactions_CurrentCombatTimer) or 0\n\nif state.lastTimer ~= nil and timer < state.lastTimer then\n    state.selfDestructCount = 0\nend\n\nstate.lastTimer = timer\nstate.selfDestructCount = (state.selfDestructCount or 0) + 1\nreturn state.selfDestructCount == 3",
						dequeueIfLuaFalse = true,
						displayPath = "Quantum40/Mitigations",
						name = "Third Self-destruct (Tank role)",
						uuid = "a19b5e12-a8fc-10a7-acb5-3bffee198b2b",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			eventType = 3,
			name = "[Quantum40] Self-destruct 3 - Tank LB Warning",
			throttleTime = 5000,
			timeout = 3,
			uuid = "a495dce8-8572-8705-ae18-f6e0714bca22",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						actionID = 7549,
						name = "Feint",
						targetContentID = 14037,
						targetSubType = "Nearest",
						targetType = "ContentID",
						conditions = 
						{
							{
								"dfb99de0-6415-53fa-88e6-050c3ed5072c",
								true,
							},
							{
								"89ed587f-bc89-5b3a-80da-cd01967d5125",
								true,
							},
							{
								"f24e6621-e445-5ad4-bacb-b38abbe7b3d4",
								true,
							},
							{
								"e9e88b78-c079-5332-bf32-3d2dcc3f4428",
								true,
							},
						},
						uuid = "b0605bd9-4e1d-56a2-90c1-0e5cbd897a90",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "dfb99de0-6415-53fa-88e6-050c3ed5072c",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							20,
							22,
							30,
							34,
							39,
							41,
						},
						name = "Job",
						uuid = "89ed587f-bc89-5b3a-80da-cd01967d5125",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\", 14037)",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "f24e6621-e445-5ad4-bacb-b38abbe7b3d4",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "e9e88b78-c079-5332-bf32-3d2dcc3f4428",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Feint (Eminent Grief)",
			throttleTime = 200,
			timeout = 3,
			uuid = "fe2509cb-a4cb-5dec-806a-cbccb8c0f4e7",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						actionID = 7549,
						name = "Feint",
						targetContentID = 14038,
						targetSubType = "Nearest",
						targetType = "ContentID",
						conditions = 
						{
							{
								"7277020b-df1d-582d-8955-b91ccfead98b",
								true,
							},
							{
								"59405338-921d-54fc-95be-8709b8995471",
								true,
							},
							{
								"93cf2141-566f-58cb-8434-828e429e8b22",
								true,
							},
							{
								"25aa1dae-f455-5138-9386-0f0d2f4e42a8",
								true,
							},
						},
						uuid = "ac6981be-d942-5ca7-975b-2b819cc296a5",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "7277020b-df1d-582d-8955-b91ccfead98b",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							20,
							22,
							30,
							34,
							39,
							41,
						},
						name = "Job",
						uuid = "59405338-921d-54fc-95be-8709b8995471",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\", 14038)",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "93cf2141-566f-58cb-8434-828e429e8b22",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "25aa1dae-f455-5138-9386-0f0d2f4e42a8",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Feint (Devoured Eater)",
			throttleTime = 200,
			timeout = 3,
			uuid = "8c7a2b81-8999-5547-be3c-7ee773e80161",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						actionID = 7560,
						name = "Addle",
						targetContentID = 14037,
						targetSubType = "Nearest",
						targetType = "ContentID",
						conditions = 
						{
							{
								"0de570e6-f1d0-5c65-a013-c635a7462b02",
								true,
							},
							{
								"d32bba01-73ac-58b1-9349-32cce08bc684",
								true,
							},
							{
								"928ea0c8-3081-559f-a266-0464621935b6",
								true,
							},
							{
								"b9325cf4-3542-5649-a827-c1df3911d762",
								true,
							},
						},
						uuid = "0ef0fbc4-b668-5b6f-aa20-1a0b9dc6458f",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "0de570e6-f1d0-5c65-a013-c635a7462b02",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							25,
							27,
							35,
							42,
						},
						name = "Job",
						uuid = "d32bba01-73ac-58b1-9349-32cce08bc684",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\", 14037)",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "928ea0c8-3081-559f-a266-0464621935b6",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7560,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "b9325cf4-3542-5649-a827-c1df3911d762",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Addle (Eminent Grief)",
			throttleTime = 200,
			timeout = 3,
			uuid = "c21131bc-67b4-5bd6-a868-fb7ae2c127cf",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						actionID = 7560,
						name = "Addle",
						targetContentID = 14038,
						targetSubType = "Nearest",
						targetType = "ContentID",
						conditions = 
						{
							{
								"3be1225b-3ba8-5f38-8e6f-84680273dfe6",
								true,
							},
							{
								"72f875f7-4d18-5d26-b6ec-7358b6dd1104",
								true,
							},
							{
								"d5c68ef2-f60f-550f-a53c-06dca50963e7",
								true,
							},
							{
								"9fb18721-ee95-5de2-b3b4-a4261a3db6fe",
								true,
							},
						},
						uuid = "f154a953-e2b2-552f-8038-c7a0330494cd",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "3be1225b-3ba8-5f38-8e6f-84680273dfe6",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							25,
							27,
							35,
							42,
						},
						name = "Job",
						uuid = "72f875f7-4d18-5d26-b6ec-7358b6dd1104",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\", 14038)",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "d5c68ef2-f60f-550f-a53c-06dca50963e7",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7560,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "9fb18721-ee95-5de2-b3b4-a4261a3db6fe",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Addle (Devoured Eater)",
			throttleTime = 200,
			timeout = 3,
			uuid = "a4a8a44e-2994-5773-abf1-4cb890fc8736",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						actionID = 2887,
						name = "Dismantle",
						targetContentID = 14037,
						targetSubType = "Nearest",
						targetType = "ContentID",
						conditions = 
						{
							{
								"5e1f7bbb-e0a5-5ede-a550-a6aaa0fdbc84",
								true,
							},
							{
								"ad6ea5a3-1052-525f-b392-4a9db5bd3363",
								true,
							},
							{
								"44a1f365-09cf-5150-a6be-cec8f4ba723e",
								true,
							},
							{
								"51e0c74f-eed6-5b2f-a7cb-e56e6cdfb64d",
								true,
							},
						},
						uuid = "a7152d9a-d470-5c34-a8ad-9896a178fc64",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "5e1f7bbb-e0a5-5ede-a550-a6aaa0fdbc84",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							31,
						},
						name = "Job",
						uuid = "ad6ea5a3-1052-525f-b392-4a9db5bd3363",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"dismantle\", 14037)",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "44a1f365-09cf-5150-a6be-cec8f4ba723e",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 2887,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "51e0c74f-eed6-5b2f-a7cb-e56e6cdfb64d",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Dismantle (Eminent Grief)",
			throttleTime = 200,
			timeout = 3,
			uuid = "160d1364-dc87-5adc-8fb7-d970d7bfd95c",
			version = 2.1,
		},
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
						gVar = "ACR_TensorRequiem4_Hotbar_Troubadour",
						name = "Troubadour",
						variableTogglesType = 2,
						conditions = 
						{
							{
								"f032d03a-da61-57a8-8ca3-fba68effec43",
								true,
							},
							{
								"f6828694-66a3-5be4-9c9e-2ccc77c2daa3",
								true,
							},
							{
								"e0dba4d9-0e3b-5ecf-9f01-49ceb4f62ce1",
								true,
							},
							{
								"7c31559d-0cc0-5367-9222-24ce24ea68a4",
								true,
							},
						},
						uuid = "7d666d23-ebc0-5b11-bfce-3bd66ba43e6d",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "f032d03a-da61-57a8-8ca3-fba68effec43",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							23,
						},
						name = "Job",
						uuid = "f6828694-66a3-5be4-9c9e-2ccc77c2daa3",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "e0dba4d9-0e3b-5ecf-9f01-49ceb4f62ce1",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7405,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "7c31559d-0cc0-5367-9222-24ce24ea68a4",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Troubadour",
			throttleTime = 200,
			timeout = 3,
			uuid = "d83ec9c2-9c1f-5d08-9e80-a65910a188b6",
			version = 2.1,
		},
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
						gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
						name = "Tactician",
						variableTogglesType = 2,
						conditions = 
						{
							{
								"14fbe212-42b8-5a03-832b-ad36139f98b0",
								true,
							},
							{
								"13478eca-62a6-5e96-9b2d-e26c2fcce936",
								true,
							},
							{
								"963b296e-1d3e-5008-af3f-8dab88d6e812",
								true,
							},
							{
								"695533d7-5b20-530d-880e-3098faaa8741",
								true,
							},
						},
						uuid = "e65bd0d7-ae84-5c64-985d-d23288b79c71",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "14fbe212-42b8-5a03-832b-ad36139f98b0",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							31,
						},
						name = "Job",
						uuid = "13478eca-62a6-5e96-9b2d-e26c2fcce936",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "963b296e-1d3e-5008-af3f-8dab88d6e812",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16889,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "695533d7-5b20-530d-880e-3098faaa8741",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Tactician",
			throttleTime = 200,
			timeout = 3,
			uuid = "27e5055f-0793-58f6-9d22-6f86c6cba48e",
			version = 2.1,
		},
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
						gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
						name = "Shield Samba",
						variableTogglesType = 2,
						conditions = 
						{
							{
								"018dcf10-97d2-5f26-b0a2-08a69348c9b9",
								true,
							},
							{
								"0f912d6f-ac57-5cae-a283-73dafad74a96",
								true,
							},
							{
								"4da3f2c6-f6cf-5364-add2-77a4649ce1ea",
								true,
							},
							{
								"1215caf9-8e43-5861-84fc-85903fa872e3",
								true,
							},
						},
						uuid = "cb8b5bce-49c4-5345-a46c-8f3ed966ebc3",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "018dcf10-97d2-5f26-b0a2-08a69348c9b9",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							38,
						},
						name = "Job",
						uuid = "0f912d6f-ac57-5cae-a283-73dafad74a96",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"main\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "4da3f2c6-f6cf-5364-add2-77a4649ce1ea",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "1215caf9-8e43-5861-84fc-85903fa872e3",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Shield Samba",
			throttleTime = 200,
			timeout = 3,
			uuid = "fd227ca1-341a-5bec-a052-9da62af0ae41",
			version = 2.1,
		},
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
						gVar = "ACR_RikuPCT3_Hotbar_TemperaCoat",
						name = "Tempera Coat",
						variableTogglesType = 2,
						conditions = 
						{
							{
								"8daabbb0-461b-5300-850f-5a233fd897f2",
								true,
							},
							{
								"c0138db1-11a9-5115-ae13-7c34bb1e9ad7",
								true,
							},
							{
								"f1a14f38-452b-580b-b2e0-0a4f2fa8812e",
								true,
							},
							{
								"b48e597d-9f61-5c03-b2ec-aa54fd8b36fd",
								true,
							},
						},
						uuid = "cd86450f-4223-5eb6-8017-a5d13f42e9a2",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "8daabbb0-461b-5300-850f-5a233fd897f2",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							42,
						},
						name = "Job",
						uuid = "c0138db1-11a9-5115-ae13-7c34bb1e9ad7",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"tempera\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "f1a14f38-452b-580b-b2e0-0a4f2fa8812e",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 34685,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "b48e597d-9f61-5c03-b2ec-aa54fd8b36fd",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Tempera Coat",
			throttleTime = 200,
			timeout = 3,
			uuid = "c6a66ab3-d466-5a38-a02f-f41af01733ce",
			version = 2.1,
		},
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
						gVar = "ACR_RikuRDM3_Hotbar_MagickBarrier",
						name = "Magick Barrier",
						variableTogglesType = 2,
						conditions = 
						{
							{
								"36ad98dd-64f0-57f7-8b3d-f377493203d2",
								true,
							},
							{
								"9558ec03-afc8-55e9-8658-07ef9ae2c79b",
								true,
							},
							{
								"3b123cb9-f525-5fdb-8cdd-a0a2bdc4944a",
								true,
							},
							{
								"c866ae95-5018-5330-9b93-b1ea1ec45aef",
								true,
							},
						},
						uuid = "d24fa3c6-0f52-52e7-9301-4aabbdaf07b2",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "36ad98dd-64f0-57f7-8b3d-f377493203d2",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							35,
						},
						name = "Job",
						uuid = "9558ec03-afc8-55e9-8658-07ef9ae2c79b",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"barrier\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "3b123cb9-f525-5fdb-8cdd-a0a2bdc4944a",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 25857,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "c866ae95-5018-5330-9b93-b1ea1ec45aef",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Magick Barrier",
			throttleTime = 200,
			timeout = 3,
			uuid = "74652a7c-b3d7-5076-a89f-d3f40af0ce1d",
			version = 2.1,
		},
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
						gVar = "ACR_RikuPLD3_Tankbar_Reprisal",
						name = "Reprisal",
						variableTogglesType = 3,
						conditions = 
						{
							{
								"bff30b2f-a835-548f-bb66-7249aa8540be",
								true,
							},
							{
								"e3cb8906-673e-5657-8294-b21e7c5f34ec",
								true,
							},
							{
								"2c9da130-75da-50a9-a5d1-b81b5408b462",
								true,
							},
							{
								"0009e9ac-c428-5c56-a13e-425ba52f36a6",
								true,
							},
						},
						uuid = "726fcdc5-324e-5907-afff-76defe5447a7",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "bff30b2f-a835-548f-bb66-7249aa8540be",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
						},
						name = "Job",
						uuid = "e3cb8906-673e-5657-8294-b21e7c5f34ec",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"reprisal\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "2c9da130-75da-50a9-a5d1-b81b5408b462",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "0009e9ac-c428-5c56-a13e-425ba52f36a6",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Reprisal",
			throttleTime = 200,
			timeout = 3,
			uuid = "11317ee7-d4d9-515f-9173-9ec29b361178",
			version = 2.1,
		},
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
						gVar = "ACR_RikuGNB3_Tankbar_HeartOfLight",
						name = "Heart of Light",
						variableTogglesType = 3,
						conditions = 
						{
							{
								"1b2dac92-d7bc-5310-aa13-b2b0c38292d6",
								true,
							},
							{
								"e61862cd-5cab-5f92-9a4c-dbf11dae3c22",
								true,
							},
							{
								"92343628-7e57-5c6a-be7f-4b29c9f8d2d1",
								true,
							},
							{
								"a341b947-9523-597b-90f9-24dc25b4e4b9",
								true,
							},
						},
						uuid = "2f57f15f-0486-542f-899c-dc6062966ae5",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "1b2dac92-d7bc-5310-aa13-b2b0c38292d6",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							37,
						},
						name = "Job",
						uuid = "e61862cd-5cab-5f92-9a4c-dbf11dae3c22",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"tankParty\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "92343628-7e57-5c6a-be7f-4b29c9f8d2d1",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16160,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "a341b947-9523-597b-90f9-24dc25b4e4b9",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Heart of Light",
			throttleTime = 200,
			timeout = 3,
			uuid = "4f13f09b-81f0-57ff-899c-65bb34ed8091",
			version = 2.1,
		},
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
						gVar = "ACR_RikuDRK3_Tankbar_DarkMissionary",
						name = "Dark Missionary",
						variableTogglesType = 3,
						conditions = 
						{
							{
								"89b837ed-7106-5f19-836a-d5d346e27787",
								true,
							},
							{
								"10fb602f-aaca-5534-abd6-e1cbaf4f2881",
								true,
							},
							{
								"6f5ff6d9-249c-58a7-9e78-6a13141c58eb",
								true,
							},
							{
								"6132667c-e633-542b-bb9f-bf45b1669984",
								true,
							},
						},
						uuid = "d823cdad-b025-59ea-8936-f5b644c64fb0",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "89b837ed-7106-5f19-836a-d5d346e27787",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							32,
						},
						name = "Job",
						uuid = "10fb602f-aaca-5534-abd6-e1cbaf4f2881",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"tankParty\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "6f5ff6d9-249c-58a7-9e78-6a13141c58eb",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16471,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "6132667c-e633-542b-bb9f-bf45b1669984",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Dark Missionary",
			throttleTime = 200,
			timeout = 3,
			uuid = "59e40fec-3548-5ac6-bcf7-1af4ad83d878",
			version = 2.1,
		},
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
						gVar = "ACR_RikuWAR3_Tankbar_ShakeItOff",
						name = "Shake It Off",
						variableTogglesType = 3,
						conditions = 
						{
							{
								"f3734b53-1234-5f65-8b40-c2a15c918d8b",
								true,
							},
							{
								"8743e196-e85e-5b90-83d3-9e3cbe95aa03",
								true,
							},
							{
								"dd88820d-6088-55bb-8ba4-b45e544b6897",
								true,
							},
							{
								"7f79de64-3002-565b-98b6-1cc3cd378411",
								true,
							},
						},
						uuid = "b4752710-11a2-5673-a3aa-46ff5e1c2749",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "f3734b53-1234-5f65-8b40-c2a15c918d8b",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							21,
						},
						name = "Job",
						uuid = "8743e196-e85e-5b90-83d3-9e3cbe95aa03",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"tankShield\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "dd88820d-6088-55bb-8ba4-b45e544b6897",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7388,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "7f79de64-3002-565b-98b6-1cc3cd378411",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Shake It Off",
			throttleTime = 200,
			timeout = 3,
			uuid = "31519371-c107-50cf-a1b8-b2b3fdd67d7b",
			version = 2.1,
		},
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
						gVar = "ACR_RikuPLD3_Tankbar_DivineVeil",
						name = "Divine Veil",
						variableTogglesType = 3,
						conditions = 
						{
							{
								"0ba346de-196e-5022-8055-f86b32fbe1ea",
								true,
							},
							{
								"fa1d657a-d4b8-5469-bdf0-714f2948c43b",
								true,
							},
							{
								"3f81c425-c416-55bd-b52d-83012427b3d4",
								true,
							},
							{
								"ac5c6488-7693-5c54-a8f8-42ee13c70366",
								true,
							},
						},
						uuid = "64aa4119-77b3-5cb9-ba3c-851592131847",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "0ba346de-196e-5022-8055-f86b32fbe1ea",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							19,
						},
						name = "Job",
						uuid = "fa1d657a-d4b8-5469-bdf0-714f2948c43b",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and Q40RoleConfig.mitDue(\"tankShield\")",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "3f81c425-c416-55bd-b52d-83012427b3d4",
						version = 5,
					},
				},
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 3540,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						name = "Ready",
						uuid = "ac5c6488-7693-5c54-a8f8-42ee13c70366",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Mitigation - Divine Veil",
			throttleTime = 200,
			timeout = 3,
			uuid = "d4f42425-d63c-5059-b9a0-c66a0d4663be",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40potionCalled = true\nTensorCore.addAlertText(5000, \"USE PILGRIM'S POTION\", 1, 2, true, 75)\nself.used = true",
						name = "Potion callout",
						conditions = 
						{
							{
								"0b1c0cf0-e6c9-547c-bd14-8bfa90d43af0",
								true,
							},
							{
								"f10909dc-a32f-55f2-86ff-f3d01c81b61f",
								true,
							},
						},
						uuid = "d1bd720b-86c7-56a2-b144-0947cacedcfc",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "0b1c0cf0-e6c9-547c-bd14-8bfa90d43af0",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local t = tonumber(TensorReactions_CurrentCombatTimer) or 0\nif t < 449.5 or t > 455 or data.q40potionCalled then return false end\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.alive == true and Q40RoleConfig ~= nil and Q40RoleConfig.mitSlot ~= nil and Q40RoleConfig.mitSlot() ~= nil",
						dequeueIfLuaFalse = true,
						name = "Planned time and role",
						uuid = "f10909dc-a32f-55f2-86ff-f3d01c81b61f",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Mitigations",
			name = "[Quantum40] Searing Chains 3 - Pilgrim's Potion callout",
			throttleTime = 200,
			timeout = 3,
			uuid = "3d28420e-21be-57d6-b968-cd21c385f71e",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "Guidance",
			uuid = "7a4c275f-5837-401a-b00f-75817b777767",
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
						actionLua = "local b=data.q40bounds\nif b then if b.towerArrow then Argus.deleteTimedShape(b.towerArrow) end;if b.towerCircle then Argus.deleteTimedShape(b.towerCircle) end end\n-- n = which Bounds of this pull (cleared with q40bounds on a wipe).\ndata.q40bounds={at=Now(),samples={},n=(b and b.n or 0)+1}\nself.used=true",
						conditions = 
						{
							
							{
								"4851bfcb-82d7-6602-b3d5-0f56a3f9651f",
								true,
							},
							
							{
								"2dac5cab-6da5-3ff2-969e-dd769831aec1",
								true,
							},
						},
						name = "[Quantum40] Bounds - reset pattern",
						uuid = "e2f59350-fc7b-e8b5-b815-033ffa60c330",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "4851bfcb-82d7-6602-b3d5-0f56a3f9651f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Matching spell",
						spellIDList = 
						{
							44121,
						},
						uuid = "2dac5cab-6da5-3ff2-969e-dd769831aec1",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Bounds - reset pattern",
			timeout = 1,
			uuid = "96ff3d09-60f1-b459-a51d-a8007a96e73a",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40bounds\nif not s or Now()-s.at>12000 then self.used=true return end\nlocal dx,dz=eventArgs.x+600,eventArgs.z+300\nlocal radial=dx*math.sin(eventArgs.heading)+dz*math.cos(eventArgs.heading)\nif not s.mode then\n s.mode=radial>0 and 'IN' or 'OUT'\n if s.mode=='IN' then TensorCore.addAlertText(4000,'IN - stay middle',1,2,true) end\nend\n-- Single ring (Bounds 2 and 4): crystals fill one by one, 30 degrees apart, and the party leaves where the last one lands.\n-- Clock position 0 = north, 3 = east, 6 = south, 9 = west. Bounds 1 and 3 fill two arcs at once and get no side.\nlocal clock=math.floor(math.deg(math.atan2(dx,-dz))/30+.5)%12\nif not s.firstClock then s.firstClock=clock\nelseif not s.side and not s.twoArcs and clock~=s.firstClock then\n local step=(clock-s.firstClock+6)%12-6\n local last=(s.firstClock-step)%12\n if (step==1 or step==-1) and last%3==0 then s.side=({[0]='NORTH',[3]='EAST',[6]='SOUTH',[9]='WEST'})[last] else s.twoArcs=true end\nend\n-- The first cardinal pair is already firing; split through the perpendicular pair.\nif not s.axis and (math.abs(dx)<.6 or math.abs(dz)<.6) then\n s.axis=math.abs(dx)<.6 and 'EW' or 'NS'\n if s.mode=='OUT' then TensorCore.addAlertText(4000,'OUT - '..(s.side or (s.axis=='NS' and 'NORTH / SOUTH' or 'WEST / EAST')),1,2,true) end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9c76365d-ec5d-8106-9631-7cca78d4aa00",
								true,
							},
							
							{
								"58941949-e209-be48-98f1-c058e107eac9",
								true,
							},
						},
						name = "[Quantum40] Bounds - actual In Out axis",
						uuid = "0ff91797-97e8-e9df-8d35-98a53c9b09e6",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "9c76365d-ec5d-8106-9631-7cca78d4aa00",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID==44122 and eventArgs.contentID==14038",
						dequeueIfLuaFalse = true,
						name = "Bounds icicle AOE",
						uuid = "58941949-e209-be48-98f1-c058e107eac9",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 18,
			name = "[Quantum40] Bounds - actual In Out axis",
			timeout = 1,
			uuid = "980e7b07-269c-e92d-b95b-f7985d2d9904",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40bounds\nlocal p=TensorCore.mGetPlayer()\nif not s then self.used=true return end\nif not p or not Q40RoleConfig then return end\nlocal k=Q40RoleConfig.kind(p.job);local x,z,name,index\nif k=='tank' then x=-607.78;z=-307.78;name='TANK NW TOWER';index=27\nelseif k=='healer' then x=-592.22;z=-292.22;name='HEALER SE TOWER';index=30\nelseif k=='melee' then x=-592.22;z=-307.78;name='MELEE NE TOWER';index=28\nelse x=-607.78;z=-292.22;name='RANGED SW TOWER';index=29 end\nlocal active=data.q40towers and data.q40towers[index]\nif not active or not s.towerUntil or Now()>=s.towerUntil or not p.alive or Now()<s.towerAt or Now()<(data.q40towerBlockUntil or 0) then\n if s.towerArrow then Argus.deleteTimedShape(s.towerArrow);s.towerArrow=nil end\n if s.towerCircle then Argus.deleteTimedShape(s.towerCircle);s.towerCircle=nil end\n if not active or not s.towerUntil or Now()>=s.towerUntil then s.towerUntil=nil end\n self.used=true return\nend\nlocal ms=s.towerUntil-Now()\nlocal drawer=TensorCore.getCachedFlatDrawer(0x4433FF33,0x6633FF33,0x8833FF33,0xFF33FF33,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nlocal pos={x=x,y=p.pos.y,z=z};local d=TensorCore.getDistance2d(p.pos,pos);local h=TensorCore.getHeadingToTarget(p.pos,pos)\nif not s.towerCircle then s.towerCircle=drawer:addTimedCircle(ms,x,p.pos.y,z,1,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\nif d>.7 or (s.towerArrow and Now()<(s.towerArrowAt or 0)+4000) then\n if s.towerArrow then drawer:updateTimedArrow(s.towerArrow,ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)\n else s.towerArrowAt=Now();s.towerArrow=drawer:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI) end\nelseif s.towerArrow then Argus.deleteTimedShape(s.towerArrow);s.towerArrow=nil end\nif not s.towerSaid then TensorCore.addAlertText(2500,name,.9,2,false);s.towerSaid=true end\nself.used=true",
						conditions = 
						{
							
							{
								"5ab47c03-b84b-5742-9b38-fa7653d6d2d2",
								true,
							},
							
							{
								"dadc4dbe-6332-0821-8223-56b19c13a134",
								true,
							},
						},
						name = "[Quantum40] Bounds - job tower arrow",
						uuid = "ee5bbd1c-6782-9f7b-9815-2ac65917c484",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "5ab47c03-b84b-5742-9b38-fa7653d6d2d2",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.q40bounds;if not s then return false end\nif s.towerArrow~=nil or s.towerCircle~=nil then return true end\nreturn s.towerUntil~=nil and s.towerAt~=nil and Now()>=s.towerAt and Now()>=(data.q40towerBlockUntil or 0)",
						dequeueIfLuaFalse = true,
						name = "Tower window",
						uuid = "dadc4dbe-6332-0821-8223-56b19c13a134",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Bounds - job tower arrow",
			throttleTime = 100,
			timeout = 1,
			uuid = "74a126c5-745f-ae9c-aa14-bb32d34f2e60",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local i=eventArgs.a1;local t=data.q40towers or {};data.q40towers=t\nif eventArgs.a2==1 and eventArgs.a3==2 then\n if not next(t) then\n  data.q40quadWave=(data.q40quadWave or 0)+1\n  if data.q40quadWave>1 then\n   local b=data.q40bounds or {at=Now()};data.q40bounds=b\n   b.towerAt=math.max(Now(),data.q40towerBlockUntil or 0);b.towerUntil=Now()+15000;b.towerSaid=nil\n  end\n end\n t[i]=true\nelseif (eventArgs.a2==4 and eventArgs.a3==8) or (eventArgs.a2==16 and eventArgs.a3==32) then t[i]=nil end\nself.used=true",
						conditions = 
						{
							
							{
								"8c9a3364-8f79-135d-8265-75cd0f80c59a",
								true,
							},
							
							{
								"3b90e968-d687-9271-b836-bfb0a4d63ee6",
								true,
							},
						},
						name = "[Quantum40] Tower spawn and resolution",
						uuid = "444346e1-362f-02e7-83d8-32a6404a1514",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "8c9a3364-8f79-135d-8265-75cd0f80c59a",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.a1>=27 and eventArgs.a1<=30",
						dequeueIfLuaFalse = true,
						name = "Tower map effect",
						uuid = "3b90e968-d687-9271-b836-bfb0a4d63ee6",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 14,
			name = "[Quantum40] Tower spawn and resolution",
			timeout = 1,
			uuid = "fa5412ca-2d58-15c4-b709-f359f183d1db",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.quantum40_scourging\nif not s then data.q40renderDirty=true;self.used=true return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then data.q40renderDirty=true;self.used=true return end\nlocal o\nfor _,orb in ipairs(s.orbs) do if math.abs(orb.x-e.pos.x)<1 and math.abs(orb.z-e.pos.z)<1 then o=orb;break end end\nlocal anyActive=false;for _,l in pairs(s.lines) do if Now()<l.expires then anyActive=true break end end\nif not anyActive then s.safeShown=false end\nif o and (not s.lines[eventArgs.entityID] or Now()>=s.lines[eventArgs.entityID].expires) then\n s.lines[eventArgs.entityID]={x=o.x,z=o.z,y=e.pos.y,dx=o.dx,dz=o.dz,handles={},hit={},expires=Now()+25000}\nend\ndata.q40renderDirty=true;self.used=true",
						conditions = 
						{
							
							{
								"5bda82f6-cbed-ff00-8cc8-10700d074a0f",
								true,
							},
							
							{
								"4d552d3d-03ce-4ea8-a5d5-d3d66b0d3d6c",
								true,
							},
						},
						name = "[Quantum40] Exacrystals - three per lane",
						uuid = "f1349b74-a4a6-e177-811f-4195d4cc5809",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "5bda82f6-cbed-ff00-8cc8-10700d074a0f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Matching spell",
						spellIDList = 
						{
							44118,
						},
						uuid = "4d552d3d-03ce-4ea8-a5d5-d3d66b0d3d6c",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Exacrystals - three per lane",
			timeout = 1,
			uuid = "42da2503-6288-4674-b472-a752573330a3",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.quantum40_scourging\nif not s then data.q40renderDirty=true;self.used=true return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal x,z=eventArgs.castPosX,eventArgs.castPosZ\nif not x or not z then if not e then data.q40renderDirty=true;self.used=true return end;x=e.pos.x;z=e.pos.z end\nfor _,l in pairs(s.lines) do\n if Now()<l.expires then\n  local across=(x-l.x)*l.dz-(z-l.z)*l.dx\n  if math.abs(across)<.7 then local k=math.floor(((x-l.x)*l.dx+(z-l.z)*l.dz)/4+.5);l.hit[k]=true end\n end\nend\ndata.q40renderDirty=true;self.used=true",
						conditions = 
						{
							
							{
								"f4a534e9-9d62-5a73-bea7-6875adad1fa9",
								true,
							},
							
							{
								"977e945e-280f-20cd-9152-0b4cf7b87b70",
								true,
							},
						},
						name = "[Quantum40] Exacrystals - advance previews",
						uuid = "b86a8bb9-7866-17a5-b4f3-856e79d42c85",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "f4a534e9-9d62-5a73-bea7-6875adad1fa9",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Matching spell",
						spellIDList = 
						{
							44118,
							44119,
						},
						uuid = "977e945e-280f-20cd-9152-0b4cf7b87b70",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 2,
			name = "[Quantum40] Exacrystals - advance previews",
			timeout = 1,
			uuid = "9a9f0866-a975-c553-bd10-ad1570960d98",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local C=Q40RoleConfig;if not C or not C.roles then return end\nlocal party=C.players()\nlocal p=TensorCore.mGetPlayer()\nlocal owner,buff\nif p and p.alive then local b=TensorCore.getBuff(p,4567);if b then owner=p;buff=b end end\nfor _,e in ipairs(party) do local b=TensorCore.getBuff(e,4567);if b and e.alive then owner=e;buff=b;break end end\nlocal s=data.q40sin or {};data.q40sin=s\nif not owner then\n s.missingSince=s.missingSince or Now()\n if Now()-s.missingSince>=500 then if s.circle then Argus.deleteTimedShape(s.circle) end;data.q40sin=nil end\n self.used=true return\nend\ns.missingSince=nil\nlocal radius=buff.stacks>=10 and 4 or 1.2\nlocal drawer=TensorCore.getCachedFlatDrawer(0x99FFFFFF,0x99FFFFFF,0x99FFFFFF,0xFFFFFFFF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nif s.owner~=owner.id then if s.circle then Argus.deleteTimedShape(s.circle) end;s.owner=owner.id;s.circle=drawer:addTimedCircleOnEnt(60000,owner.id,radius,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)\nelseif not drawer:updateTimedCircleOnEnt(s.circle,60000,owner.id,radius,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) then\n s.circle=drawer:addTimedCircleOnEnt(60000,owner.id,radius,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\n\n-- The diagram defines the complete pass order from the first holder's job.\n-- Roles come from the spots in the Q40 window; the order is kept with the roles it was made from.\nif not data.q40sinPassOrder then\n local roles=C.roles()\n local sequences={tank={'tank','melee','ranged','healer'},healer={'healer','ranged','melee','tank'},ranged={'ranged','healer','tank','melee'},melee={'melee','tank','healer','ranged'}}\n local sequence=sequences[roles[owner.id]];local byRole={};local valid=true\n local function take(e)\n  local k=roles[e.id];if not k then valid=false return end\n  if byRole[k] then valid=false else byRole[k]=e.id end\n end\n for _,e in ipairs(party) do take(e) end\n if valid and sequence then\n  local order={};for i,k in ipairs(sequence) do if not byRole[k] then valid=false break end;order[i]=byRole[k] end\n  if valid then data.q40sinPassOrder=order;data.q40sinRoles=roles end\n end\nend\nlocal nextID\nfor i,id in ipairs(data.q40sinPassOrder or {}) do if id==owner.id then nextID=data.q40sinPassOrder[i+1];break end end\nlocal nextPlayer=nextID and TensorCore.mGetEntity(nextID)\nif s.nextLabelOwner~=owner.id then s.nextLabelOwner=nil;s.nextLabelID=nil;s.nextLabelRole=nil end\nif buff.stacks>=8 and nextPlayer and nextPlayer.alive and not TensorCore.getBuff(nextPlayer,4569) and not s.nextLabelID then\n s.nextLabelOwner=owner.id;s.nextLabelID=nextPlayer.id\n local names={ranged='Ranged',healer='Healer',tank='Tank',melee='Melee'}\n s.nextLabelRole=names[(data.q40sinRoles or {})[nextPlayer.id]]\nend\nif s.nextLabelID and p and p.alive and p.id==s.nextLabelID and s.nextWarnedOwner~=owner.id then\n TensorCore.addAlertText(4000,\"YOU'RE NEXT - GO NEAR SINBEARER\",.95,2,true);s.nextWarnedOwner=owner.id\nend\n\n-- The Toolbox documents fixed entity labels, not an update/count-up API. Display real stacks as a short refreshed status label.\nAnyoneCore.addTimedWorldTextOnEnt(270,tostring(buff.stacks)..'/16',owner.id,0xFFFFFFFF,true,2.34,2)\nself.used=true",
						conditions = 
						{
							
							{
								"9074db67-b4ee-82ff-8832-5246ddb22949",
								true,
							},
							
							{
								"105ea3f0-f175-e493-9c0e-323eae84b413",
								true,
							},
						},
						name = "[Quantum40] Sin Bearer - holder and count",
						uuid = "7c3bacec-b1c7-d35a-9839-21b34ba2a656",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "9074db67-b4ee-82ff-8832-5246ddb22949",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if data.q40sin~=nil then return true end\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive and TensorCore.getBuff(p,4567) then return true end\nif not Q40RoleConfig or not Q40RoleConfig.roles then return false end\nfor _,e in ipairs(Q40RoleConfig.players()) do\n if e.alive and TensorCore.getBuff(e,4567) then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Sin holder or cleanup",
						uuid = "105ea3f0-f175-e493-9c0e-323eae84b413",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Sin Bearer - holder and count",
			throttleTime = 250,
			timeout = 1,
			uuid = "1a5563cd-dd4b-a77b-b880-7419199279da",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not e or not e.alive then self.used=true return end\nif not Q40RoleConfig or not Q40RoleConfig.roles then return end\nlocal found=Q40RoleConfig.isMember(e.id)\nlocal ms=(eventArgs.buffDuration or 0)*1000\nif ms<=0 or ms>5000 then ms=5000 end\nif found then TensorCore.addAlertText(5000,'ESUNA '..tostring(e.name)..' - DOOM',1.1,3,true);AnyoneCore.addTimedWorldTextOnEnt(ms,'ESUNA - DOOM',e.id,0xFFFFFFFF,true,1.3,2) end\nself.used=true",
						conditions = 
						{
							
							{
								"40242444-380a-7237-9d99-faf80ea77071",
								true,
							},
							
							{
								"53de3376-f762-51a5-9513-6496784ef5a5",
								true,
							},
						},
						name = "[Quantum40] Doom - healer Esuna alert",
						uuid = "6f955748-7268-4355-95d7-1e3be8b173ac",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "40242444-380a-7237-9d99-faf80ea77071",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.kind~=\"Gain\" or eventArgs.buffID~=4594 then return false end\nlocal p=TensorCore.mGetPlayer();return p~=nil and p.alive and (p.job==24 or p.job==28 or p.job==33 or p.job==40)",
						dequeueIfLuaFalse = true,
						name = "Doom on healer client",
						uuid = "53de3376-f762-51a5-9513-6496784ef5a5",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 8,
			name = "[Quantum40] Doom - healer Esuna alert",
			timeout = 1,
			uuid = "a3ed38eb-5f0a-2cd9-8694-a0d5621e57ca",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Which Spinelash this is follows from the Bounds before it: after Bounds 1 left, after Bounds 2 right, later ones middle.\n-- Do not count the markers: one missed marker (dead, target not loaded) would send the middle stack to a side.\nlocal e=TensorCore.mGetEntity(eventArgs.entityID);local p=TensorCore.mGetPlayer()\nif not e or not p or not p.alive then self.used=true return end\nlocal old=data.q40stack\nif old then for _,key in ipairs({'circle','guideCircle','guideArrow'}) do if old[key] then Argus.deleteTimedShape(old[key]) end end end\nlocal n=data.q40bounds and data.q40bounds.n or 1\ndata.q40stack={target=e.id,at=Now(),expires=Now()+10500,first=n==1,fixed=n<=2}\nself.used=true",
						conditions = 
						{
							
							{
								"3f349861-7889-016f-9431-7a91d8627df8",
								true,
							},
							
							{
								"f885aed0-7713-06d6-ae36-c05104db6282",
								true,
							},
						},
						name = "[Quantum40] Spinelash - stack target and timer",
						uuid = "5bb318ab-0f44-fe73-971b-a3ed8c327eaa",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "3f349861-7889-016f-9431-7a91d8627df8",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==23",
						dequeueIfLuaFalse = true,
						name = "Spinelash target marker",
						uuid = "f885aed0-7713-06d6-ae36-c05104db6282",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 4,
			name = "[Quantum40] Spinelash - stack target and timer",
			throttleTime = 500,
			timeout = 1,
			uuid = "2f2157e9-dea5-a1fb-b66c-adf09085b1e3",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40urgent=nil;data.q40urgentUntil=nil;data.q40chainGather=nil\nif data.q40pairCircle and data.q40pairCircle.handle then Argus.deleteTimedShape(data.q40pairCircle.handle)end\ndata.q40pairCircle=nil;data.q40stillActive=nil;data.q40drains=nil\ndata.q40preFlame=nil\nfor _,h in pairs(data.q40dpsShackleCircles or {})do Argus.deleteTimedShape(h)end\ndata.q40dpsShackleCircles=nil;data.q40dpsShackleTargets=nil\ndata.q40lateLight=nil\ndata.q40puddleSeen=nil;data.q40fireBait=nil;data.q40still=nil;data.q40hellishStart=nil;data.q40eruptionSoon=nil;data.q40moveCall=nil\nlocal s=data.quantum40_scourging;if s and s.preview then Argus.deleteTimedShape(s.preview)end\ndata.q40openingReminder=nil;data.q40blade=nil;data.q40flamebornAt=nil;data.q40flameTethers=nil\nlocal s=data.quantum40_scourging\nif s then for _,h in ipairs(s.handles or {}) do Argus.deleteTimedShape(h) end;for _,l in pairs(s.lines or {}) do for _,h in pairs(l.handles) do Argus.deleteTimedShape(h) end end end\nlocal b=data.q40bounds;if b then if b.towerArrow then Argus.deleteTimedShape(b.towerArrow) end;if b.towerCircle then Argus.deleteTimedShape(b.towerCircle) end end\nif data.q40sin and data.q40sin.circle then Argus.deleteTimedShape(data.q40sin.circle) end\nif data.q40stack then for _,key in ipairs({'circle','guideCircle','guideArrow'}) do local h=data.q40stack[key];if h then Argus.deleteTimedShape(h) end end end\ndata.q40spinelashCount=nil\nlocal r=data.q40roleSpot;if r then if r.arrow then Argus.deleteTimedShape(r.arrow) end;if r.circle then Argus.deleteTimedShape(r.circle) end end\ndata.q40roleSpot=nil;data.q40sprintSaid=nil;data.q40flamePotionAt=nil\ndata.quantum40_scourging=nil;data.q40bounds=nil;data.q40sin=nil;data.q40stack=nil;data.q40towers=nil\nlocal t=data.q40tankTower;if t then if t.arrow then Argus.deleteTimedShape(t.arrow) end;if t.circle then Argus.deleteTimedShape(t.circle) end end\nlocal t=data.q40chain;if t then if t.arrow then Argus.deleteTimedShape(t.arrow) end;if t.circle then Argus.deleteTimedShape(t.circle) end end\ndata.q40tankTower=nil;data.q40chain=nil;data.q40quadWave=nil;data.q40towerBlockUntil=nil;data.q40vengeanceWarn=nil;data.q40renderDirty=nil\nif data.q40shackle and data.q40shackle.circle then Argus.deleteTimedShape(data.q40shackle.circle) end\nif data.q40tailBeam then Argus.deleteTimedShape(data.q40tailBeam) end\ndata.q40shackle=nil;data.q40tailBeam=nil;data.q40pullDeadline=nil;data.q40eruptionLast=nil\ndata.q40sinPassOrder=nil\nself.used=true",
						conditions = 
						{
							
							{
								"540b8edf-331c-85cb-afca-531f98ed6a8d",
								true,
							},
						},
						name = "[Quantum40] Owned guidance cleanup",
						uuid = "86b9a905-c747-5b04-a50c-6f93f2294c7c",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "540b8edf-331c-85cb-afca-531f98ed6a8d",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 9,
			name = "[Quantum40] Owned guidance cleanup",
			timeout = 1,
			uuid = "c9df6624-b604-76b8-8291-ceeb048d26f7",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40renderDirty=nil\nlocal now=Now();local b=data.q40bounds;local s=data.quantum40_scourging\nlocal pending=b~=nil and b.resolvedAt==nil\nlocal drawer=TensorCore.getCachedFlatDrawer(0x223333FF,0x443333FF,0x663333FF,0xCC3333FF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nif s then\n local allowed=not pending\n if pending and s.safe and not s.safeShown then\n  if s.preview and (math.abs(s.previewX-s.safe.x)>.1 or math.abs(s.previewZ-s.safe.z)>.1) then Argus.deleteTimedShape(s.preview);s.preview=nil end\n  if not s.preview then\n   local y=TensorCore.getCachedFlatDrawer(0x2233FFFF,0x4433FFFF,0x6633FFFF,0xFF33FFFF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\n   s.preview=y:addTimedCircle(25000,s.safe.x,.15,s.safe.z,1.2,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)\n   s.previewX=s.safe.x;s.previewZ=s.safe.z;s.handles[#s.handles+1]=s.preview\n  end\n elseif s.preview then Argus.deleteTimedShape(s.preview);s.preview=nil end\n for _,l in pairs(s.lines or {}) do\n  local wanted={}\n  if allowed and now<l.expires then\n   for _,dir in ipairs({-1,1}) do\n    local first=0;while l.hit[first] do first=first+dir end\n    for n=0,3 do local k=first+n*dir;local x,z=l.x+k*4*l.dx,l.z+k*4*l.dz\n     if math.abs(x+600)<=19.5 and math.abs(z+300)<=14.5 then wanted[k]={x=x,z=z} end\n    end\n   end\n  end\n  for k,h in pairs(l.handles) do if not wanted[k] then Argus.deleteTimedShape(h);l.handles[k]=nil end end\n  for k,p in pairs(wanted) do\n   local ms=math.max(1,l.expires-now)\n   if not l.handles[k] then l.handles[k]=drawer:addTimedCircle(ms,p.x,l.y+.08,p.z,5,0,false,false,Argus2.RenderFlags.FLAG_RENDER_UI) end\n  end\n end\n if allowed and next(s.lines) and s.safe and not s.safeShown then\n  local p=TensorCore.mGetPlayer()\n  if p and p.alive then\n   local v={x=s.safe.x,y=p.pos.y,z=s.safe.z};local d=TensorCore.getDistance2d(p.pos,v)\n   local g=TensorCore.getCachedFlatDrawer(0x2233FF33,0x4433FF33,0x6633FF33,0xFF33FF33,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\n   s.handles[#s.handles+1]=g:addTimedCircle(12000,v.x,v.y+.15,v.z,1.2,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)\n   if d>.8 then s.handles[#s.handles+1]=g:addTimedArrow(6500,p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,v),math.max(.1,d-1),.7,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI) end\n   local label;local best=math.huge\n   local labels={'A','B','C','D','1','2','3','4'}\n   for i=1,8 do local wx,wy,wz,active=Argus.getWaymarkInfo(i);if active then local d2=(wx-v.x)^2+(wz-v.z)^2;if d2<best then best=d2;label=labels[i] end end end\n   local corner=' ('..(v.z<-300 and 'N' or 'S')..(v.x<-600 and 'W' or 'E')..')'\n   TensorCore.addAlertText(3500,(label and ('EXACRYSTALS - WAYMARK '..label) or 'EXACRYSTAL SAFE SPOT')..corner,.95,2,true);s.safeShown=true\n  end\n end\nend\nlocal stack=data.q40stack\nif stack then\n local e=TensorCore.mGetEntity(stack.target);local p=TensorCore.mGetPlayer()\n if now>=stack.expires or not e or not e.alive or not p or not p.alive then\n  if stack.circle then Argus.deleteTimedShape(stack.circle) end\n  if stack.guideCircle then Argus.deleteTimedShape(stack.guideCircle) end\n  if stack.guideArrow then Argus.deleteTimedShape(stack.guideArrow) end\n  data.q40stack=nil\n elseif not pending then\n  local ms=stack.expires-now\n  local g=TensorCore.getCachedFlatDrawer(0x2233FF33,0x4433FF33,0x6633FF33,0xFF33FF33,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\n  local tank=p.job==19 or p.job==21 or p.job==32 or p.job==37\n  local kind=tank and 'tank' or (Q40RoleConfig and Q40RoleConfig.kind(p.job))\n  local fixed={x=stack.first and -613.5 or -586.5,y=p.pos.y+.15,z=-299.5}\n  if not stack.circle then\n   if stack.fixed then\n    stack.circle=g:addTimedCircle(ms,fixed.x,fixed.y,fixed.z,1.4,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)\n   else stack.circle=g:addTimedCircleOnEnt(ms,e.id,1.4,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\n   local pos=stack.fixed and {x=fixed.x,y=fixed.y+1,z=fixed.z} or {x=e.pos.x,y=e.pos.y+1,z=e.pos.z}\n   AnyoneCore.addWorldTextCountdown(ms,pos,0xFFFFFFFF,true,2.34)\n   local text=tank and 'TANK IN FRONT OF LINE STACK' or 'STACK BEHIND TANK'\n   if not stack.fixed and kind=='melee' then text='MIDDLE - RIGHT BEHIND TANK' elseif not stack.fixed and not tank then text='MIDDLE - BACK STACK' end\n   TensorCore.addAlertText(4500,text,1,2,true)\n  end\n  if not stack.fixed then\n   -- Line stack plus light/dark stacks: tank at the very front, melee right behind, healer and ranged at the back.\n   local dest={x=-600,y=p.pos.y,z=kind=='tank' and -303.8 or kind=='melee' and -302.3 or -297}\n   local dist=TensorCore.getDistance2d(p.pos,dest)\n   if not stack.guideCircle then stack.guideCircle=g:addTimedCircle(ms,dest.x,dest.y,dest.z,.8,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)end\n   if dist>.7 then\n    local h=TensorCore.getHeadingToTarget(p.pos,dest)\n    if stack.guideArrow then g:updateTimedArrow(stack.guideArrow,ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,dist-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)\n    else stack.guideArrow=g:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,dist-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)end\n   elseif stack.guideArrow then Argus.deleteTimedShape(stack.guideArrow);stack.guideArrow=nil end\n  end\n  if stack.fixed then\n   local dest={x=fixed.x,y=fixed.y,z=tank and -302.5 or fixed.z}\n   if tank and not stack.guideCircle then stack.guideCircle=g:addTimedCircle(ms,dest.x,dest.y,dest.z,.8,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\n   local d=TensorCore.getDistance2d(p.pos,dest)\n   if d>.7 or (stack.guideArrow and Now()<(stack.guideArrowAt or 0)+3000) then\n    local h=TensorCore.getHeadingToTarget(p.pos,dest)\n    if stack.guideArrow then g:updateTimedArrow(stack.guideArrow,ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)\n    else stack.guideArrowAt=Now();stack.guideArrow=g:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI) end\n   elseif stack.guideArrow then Argus.deleteTimedShape(stack.guideArrow);stack.guideArrow=nil end\n  end\n  stack.px=p.pos.x;stack.pz=p.pos.z\n end\nend\nlocal t=data.q40tankTower\nif t then\n local p=TensorCore.mGetPlayer()\n local blocked=pending or now<(data.q40towerBlockUntil or 0)\n if now>=t.expires or not p or not p.alive or blocked then\n  if t.arrow then Argus.deleteTimedShape(t.arrow);t.arrow=nil end\n  if t.circle then Argus.deleteTimedShape(t.circle);t.circle=nil end\n  if now>=t.expires or not p or not p.alive then data.q40tankTower=nil end\n else\n  local g=TensorCore.getCachedFlatDrawer(0x2233FF33,0x4433FF33,0x6633FF33,0xFF33FF33,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\n  local ms=t.expires-now;local dest={x=t.x,y=t.y,z=t.z};local d=TensorCore.getDistance2d(p.pos,dest);local h=TensorCore.getHeadingToTarget(p.pos,dest)\n  if not t.circle then t.circle=g:addTimedCircle(ms,t.x,t.y,t.z,1.5,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\n  if d>.7 or (t.arrow and Now()<(t.arrowAt or 0)+3000) then\n   if t.arrow then g:updateTimedArrow(t.arrow,ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)\n   else t.arrowAt=Now();t.arrow=g:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI) end\n  elseif t.arrow then Argus.deleteTimedShape(t.arrow);t.arrow=nil end\n  t.px=p.pos.x;t.pz=p.pos.z\n  if not t.said then TensorCore.addAlertText(2500,'TANK SOAK TOWER',1,2,true);t.said=true end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"47c8a838-688c-ac92-9a57-05f25b41d8ee",
								true,
							},
							
							{
								"96f28686-b8b7-8ffc-a758-610fdbb28003",
								true,
							},
						},
						name = "Render after In Out",
						uuid = "6e83c1f8-2da6-94fa-950c-835263bcbf40",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "47c8a838-688c-ac92-9a57-05f25b41d8ee",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local now=Now();local b=data.q40bounds;local pending=b~=nil and b.resolvedAt==nil\nlocal s=data.quantum40_scourging\nif s then\n for _,l in pairs(s.lines or {}) do\n  if next(l.handles or {}) and (pending or now>=l.expires) then return true end\n  if not pending and now<l.expires and data.q40renderDirty then return true end\n end\nend\nlocal t=data.q40stack\nif t then\n local p=TensorCore.mGetPlayer();local e=TensorCore.mGetEntity(t.target)\n if now>=t.expires or not p or not p.alive or not e or not e.alive then return true end\n if not pending and (not t.circle or t.px==nil or (p.pos.x-t.px)^2+(p.pos.z-t.pz)^2>.0225) then return true end\nend\nlocal t=data.q40tankTower\nif t then\n local p=TensorCore.mGetPlayer()\n if not p or not p.alive or now>=t.expires then return true end\n local blocked=pending or now<(data.q40towerBlockUntil or 0)\n if blocked then return t.arrow~=nil or t.circle~=nil end\n return t.px==nil or (p.pos.x-t.px)^2+(p.pos.z-t.pz)^2>.0225\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Active owned guidance",
						uuid = "96f28686-b8b7-8ffc-a758-610fdbb28003",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Deferred exa and stack draws",
			throttleTime = 100,
			timeout = 1,
			uuid = "9cbfb4eb-232a-c708-98d9-660817fa6a33",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nif not Q40RoleConfig or not Q40RoleConfig.roles then return end\nlocal found=Q40RoleConfig.isMember(eventArgs.entityID)\nif found and (not data.q40pairCall or Now()-data.q40pairCall>3000) then data.q40pairCall=Now();local b=data.q40bounds;local text='STACK WITH PARTNER';if b and b.n==3 then local k=Q40RoleConfig.roles()[p.id] or Q40RoleConfig.kind(p.job);text=(k=='tank' or k=='melee') and 'STACK WITH PARTNER - FRONT' or 'STACK WITH PARTNER - BACK' end;TensorCore.addAlertText(4500,text,1,2,true,75) end\nself.used=true",
						conditions = 
						{
							
							{
								"ab3bd025-7daa-4a33-8446-b0e1d9dcc554",
								true,
							},
							
							{
								"1d63e986-0ec3-c485-9893-65427328a4b4",
								true,
							},
						},
						name = "Partner stack once per set",
						uuid = "cc3044b4-2e52-9ea3-bb3c-af7b41562d5b",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "ab3bd025-7daa-4a33-8446-b0e1d9dcc554",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==77 or eventArgs.markerID==78",
						dequeueIfLuaFalse = true,
						name = "Light dark pair marker",
						uuid = "1d63e986-0ec3-c485-9893-65427328a4b4",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 4,
			name = "[Quantum40] Light dark - partner stack call",
			throttleTime = 1000,
			timeout = 1,
			uuid = "838ad22f-4685-335f-b35c-e6b1eb058a4f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif p and p.alive and (not data.q40flameCall or Now()-data.q40flameCall>2000) then\n data.q40flameCall=Now()\n local C=Q40RoleConfig\n local t=C and C.flameTags and C.flameTags(C.kind(p.job))\n TensorCore.addAlertText(4000,t and t[1] or 'TAG FLAMEBORN',1,2,true,75)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"6b722a5a-c304-d36c-8381-ca1b42aed5b7",
								true,
							},
							
							{
								"f792e322-7157-4e69-b567-2bbcc2245d4a",
								true,
							},
						},
						name = "[Quantum40] Flameborn targetable - tag call",
						uuid = "20a4d30c-fd38-d4f7-bdb0-af6f4dfb476a",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "6b722a5a-c304-d36c-8381-ca1b42aed5b7",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==14041 and eventArgs.isTargetable==true",
						dequeueIfLuaFalse = true,
						name = "Matching mechanic",
						uuid = "f792e322-7157-4e69-b567-2bbcc2245d4a",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 26,
			name = "[Quantum40] Flameborn targetable - tag call",
			timeout = 1,
			uuid = "0d6d1791-214a-d113-bbf3-a5239640838f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not p.alive or not e then self.used=true return end\nlocal s=data.q40tankTower\nif s then if s.arrow then Argus.deleteTimedShape(s.arrow) end;if s.circle then Argus.deleteTimedShape(s.circle) end end\ndata.q40tankTower={x=e.pos.x,y=e.pos.y,z=e.pos.z,expires=Now()+eventArgs.channelTimeMax*1000+2000}\nself.used=true",
						conditions = 
						{
							
							{
								"3f7f2b70-93ae-741d-990f-480351a39d74",
								true,
							},
							
							{
								"5ce0260d-d8e7-5582-9b6e-a04d75740b2c",
								true,
							},
						},
						name = "[Quantum40] Manifold - assigned tank tower",
						uuid = "f2acdc15-fb69-3c91-a89a-e539066da140",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "3f7f2b70-93ae-741d-990f-480351a39d74",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer();return eventArgs.spellID==44159 and p~=nil and (p.job==19 or p.job==21 or p.job==32 or p.job==37)",
						dequeueIfLuaFalse = true,
						name = "Matching mechanic",
						uuid = "5ce0260d-d8e7-5582-9b6e-a04d75740b2c",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Manifold - assigned tank tower",
			timeout = 1,
			uuid = "65733dfd-7975-cd28-af62-82919e1fc74f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40towerBlockUntil=math.max(data.q40towerBlockUntil or 0,Now()+eventArgs.channelTimeMax*1000+250)\nself.used=true",
						conditions = 
						{
							
							{
								"a26f6105-62f5-9e86-9d90-dacd4eb3738f",
								true,
							},
							
							{
								"5a443865-455e-7bfe-9acd-d285d380c775",
								true,
							},
						},
						name = "[Quantum40] Towers - wait for preceding mechanic",
						uuid = "dce7d590-8721-26ab-a829-9a7b68bee8d4",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "a26f6105-62f5-9e86-9d90-dacd4eb3738f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==44801 or eventArgs.spellID==44156 or eventArgs.spellID==44152 or eventArgs.spellID==44153 or eventArgs.spellID==44104 or eventArgs.spellID==44110 or eventArgs.spellID==44097 or eventArgs.spellID==44105 or eventArgs.spellID==44100 or eventArgs.spellID==44107",
						dequeueIfLuaFalse = true,
						name = "Matching mechanic",
						uuid = "5a443865-455e-7bfe-9acd-d285d380c775",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Towers - wait for preceding mechanic",
			timeout = 1,
			uuid = "8e436993-15b2-7108-b36e-ba333fefb3d9",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Repeats about once per second in combat; the voice speaks at 10 and at 5 seconds left, once each per debuff.\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive then self.used = true return end\nfor _, id in ipairs({4559, 4560}) do\n    local b = TensorCore.getBuff(p, id)\n    if b and b.duration > 0 and b.duration < 10 then\n        local now = Now()\n        local deadline = now + b.duration * 1000\n        local w = data.q40vengeanceWarn\n        local first = not w or w.id ~= id or math.abs(w.deadline - deadline) > 2000\n        local left = math.ceil(b.duration)\n        local saidFive = not first and w.saidFive or false\n        local speak = first or (left <= 5 and not saidFive)\n        data.q40vengeanceWarn = {id = id, deadline = deadline, at = now, saidFive = saidFive or left <= 5}\n        TensorCore.addAlertText(1000, string.format(\"%s DEBUFF %ds LEFT\", id == 4559 and \"DARK\" or \"LIGHT\", left), 1, 2, false, 75)\n        if speak then TensorCore.sendTTS(string.format(\"%s debuff, %d %s left\", id == 4559 and \"Dark\" or \"Light\", left, left == 1 and \"second\" or \"seconds\")) end\n        break\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"567b4501-405b-76cb-938a-5bd9ab1b25d2",
								true,
							},
							
							{
								"936ca4e1-5edf-ce41-afdd-e0e20c0fb845",
								true,
							},
						},
						name = "[Quantum40] Vengeance - below 10s every second",
						uuid = "066db0c1-bf0d-e10d-95f1-c591e74a2be4",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "567b4501-405b-76cb-938a-5bd9ab1b25d2",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat then return false end\nlocal w = data.q40vengeanceWarn\nif w and w.at and Now() - w.at < 1000 then return false end\nfor _, id in ipairs({4559, 4560}) do\n    local b = TensorCore.getBuff(p, id)\n    if b and b.duration > 0 and b.duration < 10 then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Eligible warning",
						uuid = "936ca4e1-5edf-ce41-afdd-e0e20c0fb845",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Vengeance - below 10s every second",
			throttleTime = 250,
			timeout = 1,
			uuid = "c5ea786f-5c0c-8fc1-ae9f-1ce178ba3be7",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if p and p.alive then TensorCore.addAlertText(3500,'Switch to Add',1,2,true) end\nself.used=true",
						conditions = 
						{
							
							{
								"499d47a9-5b08-849c-8bde-9d1b5d59c814",
								true,
							},
							
							{
								"65ed409b-6942-0ecb-87b4-5c9a84baf780",
								true,
							},
							
							{
								"87a42da9-89a7-1605-80a1-0afbd6c0a11f",
								true,
							},
						},
						name = "[Quantum40] Vodoriga - switch to add",
						uuid = "0ccdec1f-36ff-ffcf-affe-20a8f6e16dd4",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "499d47a9-5b08-849c-8bde-9d1b5d59c814",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 14039,
						name = "Vodoriga spawn",
						uuid = "65ed409b-6942-0ecb-87b4-5c9a84baf780",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.isTargetable==true",
						dequeueIfLuaFalse = true,
						name = "Add became targetable",
						uuid = "87a42da9-89a7-1605-80a1-0afbd6c0a11f",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 26,
			name = "[Quantum40] Vodoriga - switch to add",
			timeout = 1,
			uuid = "8e181cb4-3702-90c0-89dd-149d03188183",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Targets each Vodoriga once, then the boss your debuff hits when the add is gone and you have no other target.\nlocal s = data.q40addTarget\nif not s then self.used = true return end\nlocal cur = TensorCore.mGetTarget()\nlocal curID = cur and cur.id or 0\nif s.gone then\n    if curID ~= 0 and curID ~= s.id then\n        s.back = true\n        TensorCore.timelineLogToFile(string.format(\"[Q40 add target] add gone, target now %s (%s)\\n\", tostring(cur.name), curID == s.bossID and \"confirmed\" or \"your own choice\"))\n    elseif s.backTries >= 10 then\n        s.back = true\n        TensorCore.timelineLogToFile(\"[Q40 add target] gave up returning to a boss\\n\")\n    else\n        s.backTries = s.backTries + 1\n        s.backAt = Now()\n        local p = TensorCore.mGetPlayer()\n        local want = p and (TensorCore.getBuff(p, 4560) and 14037 or TensorCore.getBuff(p, 4559) and 14038) or nil\n        local ok = false\n        for _, e in pairs(want and TensorCore.getEntityGroupList(\"ContentID\", {contentid = want}) or {}) do\n            if e.alive and e.targetable and e.attackable then\n                s.bossID = e.id\n                ok = Player:SetTarget(e.id)\n                break\n            end\n        end\n        TensorCore.timelineLogToFile(string.format(\"[Q40 add target] return to boss=%s try=%d request=%s\\n\", tostring(want or \"no debuff\"), s.backTries, tostring(ok)))\n    end\nelseif s.done then\n    self.used = true\n    return\nelseif curID == s.id then\n    s.done = true\n    TensorCore.timelineLogToFile(string.format(\"[Q40 add target] confirmed add=%s after %d requests\\n\", tostring(s.id), s.tries))\nelseif s.tries >= 10 then\n    s.done = true\n    TensorCore.timelineLogToFile(string.format(\"[Q40 add target] gave up add=%s current=%s\\n\", tostring(s.id), tostring(curID)))\nelse\n    s.tries = s.tries + 1\n    s.at = Now()\n    local ok = Player:SetTarget(s.id)\n    TensorCore.timelineLogToFile(string.format(\"[Q40 add target] intended=%s current=%s try=%d request=%s\\n\", tostring(s.id), tostring(curID), s.tries, tostring(ok)))\nend\nself.used = true",
						conditions = 
						{
							
							{
								"10c84c5c-238f-4a64-a198-d72f2dcc48a3",
								true,
							},
							
							{
								"bfe3b015-dd5a-40bd-b97c-b0bbf3c9ee57",
								true,
							},
						},
						name = "Vodoriga - target the add",
						uuid = "82539035-c9f5-4ff5-ba9b-43f78571ee9b",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "10c84c5c-238f-4a64-a198-d72f2dcc48a3",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- Vodoriga Minion (14039) comes up at about 98, 275 and 437 seconds.\nlocal t = tonumber(TensorReactions_CurrentCombatTimer) or 0\nif not ((t > 90 and t < 130) or (t > 265 and t < 305) or (t > 430 and t < 470)) then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat then return false end\nfor _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 14039}) or {}) do\n    if e.alive and e.targetable and e.attackable then\n        local s = data.q40addTarget\n        if not s or s.id ~= e.id then\n            data.q40addTarget = {id = e.id, tries = 0, at = 0, backTries = 0, backAt = 0}\n            return true\n        end\n        s.gone = false\n        return not s.done and Now() - s.at >= 300\n    end\nend\nlocal s = data.q40addTarget\nif not s or s.back then return false end\ns.gone = true\nreturn Now() - s.backAt >= 300",
						dequeueIfLuaFalse = true,
						name = "Add up and not targeted yet",
						uuid = "bfe3b015-dd5a-40bd-b97c-b0bbf3c9ee57",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Vodoriga - target the add, then the boss",
			throttleTime = 100,
			timeout = 1,
			uuid = "43bee0e2-7cfe-4677-9395-e25092a234d8",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Set by the condition: the closest living font. Your own target choice is left alone after this.\nlocal s = data.q40font\nif s and s.id then\n    s.tries = s.tries + 1\n    s.at = Now()\n    local ok = Player:SetTarget(s.id)\n    TensorCore.timelineLogToFile(string.format('[Q40 font] closest=%s distance=%.1f try=%d request=%s\\n', tostring(s.id), s.dist or 0, s.tries, tostring(ok)))\nend\nself.used = true",
						conditions = 
						{
							
							{
								"7ab59e5e-305a-4e3c-ae7a-97409239bce3",
								true,
							},
							
							{
								"715bf5ca-9b5c-480e-96ec-d5a64e2612b0",
								true,
							},
						},
						name = "Arcane Font - target the closest",
						uuid = "43f73236-d2ff-43f9-a869-ded3e14f2062",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "7ab59e5e-305a-4e3c-ae7a-97409239bce3",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- Five Arcane Fonts (14042) come up at about 121 seconds. Pick the closest once, and again whenever you have no target.\nlocal t = tonumber(TensorReactions_CurrentCombatTimer) or 0\nif t < 118 or t > 175 then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat then return false end\nlocal s = data.q40font\nlocal best, bestDist\nfor _, e in pairs(TensorCore.getEntityGroupList('ContentID', {contentid = 14042}) or {}) do\n    if e.alive and e.targetable and e.attackable then\n        local d = TensorCore.getDistance2d(p.pos, e.pos)\n        if not best or d < bestDist then best, bestDist = e, d end\n    end\nend\nif not best then return false end\nif not s then s = {pick = true, tries = 0, at = 0}; data.q40font = s end\nlocal cur = TensorCore.mGetTarget()\nlocal curUp = cur and cur.alive and cur.targetable\nif curUp and cur.contentid == 14042 then\n    s.pick, s.tries = false, 0\n    return false\nend\nif curUp and cur.contentid == 14039 then return false end\nif not s.pick then\n    if curUp then return false end\n    s.pick, s.tries = true, 0\nend\nif s.tries >= 5 then s.pick, s.at = false, Now() + 2000 return false end\nif Now() - s.at < 300 then return false end\ns.id, s.dist = best.id, bestDist\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Font up and a pick is due",
						uuid = "715bf5ca-9b5c-480e-96ec-d5a64e2612b0",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Arcane Font - target the closest once",
			throttleTime = 100,
			timeout = 1,
			uuid = "6d6a4b5e-179b-4508-9716-e0bdcf691e54",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal adds = {\n    [14039] = \"[Quantum40] Vodoriga Minion\",\n    [14041] = \"[Quantum40] Flameborn\",\n}\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 1311 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = Quantum40DoT\n\n-- Restore the previous entries on leaving the duty or changing jobs.\nif state and (not eligible or state.job ~= j) then\n    for contentID, saved in pairs(state.entries) do\n        local entry = saved.entry\n        if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n            if saved.created then\n                entry.enabled = false\n                if j == state.job and api.getBlacklistEntry(contentID) then\n                    local current = api.addBlacklistEntry(contentID)\n                    if current == entry and current.name == adds[contentID] then\n                        api.deleteBlacklistEntry(contentID)\n                    end\n                end\n            else\n                entry.enabled = saved.enabled\n                entry.allowIfTarget = saved.allowIfTarget\n                entry.allowSmartDoT = saved.allowSmartDoT\n            end\n        end\n    end\n    Quantum40DoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- record the visit first, so an unsupported ACR is not retried every update\n    state = { job = j, entries = {} }\n    Quantum40DoT = state\n    for contentID, label in pairs(adds) do\n        local supported, exists = pcall(api.getBlacklistEntry, contentID)\n        if supported then\n            local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n            if ok and entry then\n                state.entries[contentID] = {\n                    entry = entry, created = not exists,\n                    enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                    allowSmartDoT = entry.allowSmartDoT,\n                }\n                entry.enabled = true\n                entry.allowIfTarget = false\n                entry.allowSmartDoT = false\n            end\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"265a2620-9be2-4ba2-a345-0d576321e107",
								true,
							},
						},
						name = "Manage add blacklists",
						uuid = "eb18d526-13a2-4d6c-b913-b54deff62435",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = Quantum40DoT\nlocal j = player.job\nlocal eligible = player.localmapid == 1311 and (j == 23 or j == 25 or j == 34 or j == 39)\nif state then\n    return not eligible or j ~= state.job\nend\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "Quantum job or owned cleanup",
						uuid = "265a2620-9be2-4ba2-a345-0d576321e107",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Vodoriga and Flameborn DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			timeout = 0.5,
			uuid = "a6bc022b-45b8-4e6e-b149-37536dd5da81",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40sin\nif not s or not s.nextLabelID or s.nextLabelOwner~=s.owner then self.used=true return end\nlocal e=TensorCore.mGetEntity(s.nextLabelID)\nlocal owner=TensorCore.mGetEntity(s.owner)\nlocal p=TensorCore.mGetPlayer()\nif not e or not e.alive or not owner or not owner.alive or not TensorCore.getBuff(owner,4567) or not p or not p.alive then self.used=true return end\nlocal now=Now()\nif s.nativeLabelAt and now-s.nativeLabelAt<250 then self.used=true return end\ns.nativeLabelAt=now\nAnyoneCore.addTimedWorldTextOnEnt(300,'Next '..(s.nextLabelRole or ''),e.id,0xFFFFFFFF,true,1.5,3.5)\nif p.id==e.id then AnyoneCore.addTimedWorldTextOnEnt(300,'Go near Sinbearer',e.id,0xFFFFFFFF,true,1.5,2.8)end\nself.used=true",
						conditions = 
						{
							
							{
								"2d6373ff-6612-81f9-8d66-fe8390586bb3",
								true,
							},
						},
						name = "Pass owned labels until actual holder changes",
						uuid = "49655db3-1c92-9fb6-921c-db51f58e3d9d",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "2d6373ff-6612-81f9-8d66-fe8390586bb3",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Sin - persistent next role labels",
			throttleTime = 100,
			uuid = "2c9d4e7f-1481-6040-b026-50adca44e630",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not data.q40openingReminder then data.q40preFlame={at=Now()+340800,expires=Now()+345800};data.q40openingReminder={at=Now()+17800,expires=Now()+22000} end\nself.used=true",
						conditions = 
						{
							
							{
								"b5e56a03-aac3-6307-af5c-a1162f5a9eb4",
								true,
							},
							
							{
								"133803fb-4dd6-12fb-b465-f95904755639",
								true,
							},
						},
						name = "Opening light reminder clock",
						uuid = "06781e74-9303-3926-b6f3-365813890f3e",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "b5e56a03-aac3-6307-af5c-a1162f5a9eb4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44797,
							44798,
						},
						uuid = "133803fb-4dd6-12fb-b465-f95904755639",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Opening light reminder clock",
			timeout = 1,
			uuid = "aa732f41-943c-36b9-988f-a8d948d944e8",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40openingReminder\nif not s or s.done or Now()<s.at then self.used=true return end\ns.done=true\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive and Now()<s.expires and TensorCore.getBuff(p,4559) then TensorCore.addAlertText(4000,'GET LIGHT DEBUFF',1,2,true) end\nself.used=true",
						conditions = 
						{
							
							{
								"5e3ecc17-7c47-5f38-ac2e-391ed0c5ddfd",
								true,
							},
						},
						name = "Grab light before opening towers",
						uuid = "fcb6f9e2-eacd-a9c8-86c5-6753a79f21dd",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "5e3ecc17-7c47-5f38-ac2e-391ed0c5ddfd",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Grab light before opening towers",
			timeout = 1,
			uuid = "b3be5ac4-261b-8a22-be9d-bcb89027caf9",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nlocal function group(job)\n if job==19 or job==21 or job==32 or job==37 then return 'tank' end\n if job==24 or job==28 or job==33 or job==40 then return 'healer' end\n if job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then return 'melee' end\n return 'ranged'\nend\nlocal role=Q40RoleConfig and Q40RoleConfig.kind(p.job) or group(p.job)\n-- Partners are tank+melee and healer+ranged, except the first Bounds West/East: tank+ranged and healer+melee.\nlocal b=data.q40bounds\nlocal swapped=b and b.n==1 and b.resolvedAt==nil and b.axis=='EW'\nlocal tankSide=role=='tank' or role==(swapped and 'ranged' or 'melee')\nlocal anchorRole=tankSide and 'tank' or 'healer'\nlocal anchor=group(p.job)==anchorRole and p or nil\nlocal relevant=eventArgs.entityID==p.id\n-- Nearby players instead of the party list: the duty only holds the party, and the party list can miss members (seen in replays).\nfor _,e in pairs(TensorCore.entityList('chartype=4')or {})do\n if e.id==eventArgs.entityID then relevant=true end\n if e.alive and group(e.job)==anchorRole then anchor=e end\nend\nif not relevant or not anchor then self.used=true return end\nlocal now=Now();local s=data.q40pairCircle\nif s and now<s.expires then self.used=true return end\nlocal g=TensorCore.getCachedFlatDrawer(0x2233FF33,0x4433FF33,0x6633FF33,0xFF33FF33,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\ndata.q40pairCircle={expires=now+5100,anchor=anchor.id,handle=g:addTimedCircleOnEnt(5100,anchor.id,1.5,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)}\nself.used=true",
						conditions = 
						{
							
							{
								"9c8b0df5-815c-7913-964c-32683551ac44",
								true,
							},
							
							{
								"b82b4279-c9d3-d508-b069-19331815521e",
								true,
							},
						},
						name = "One tank melee or healer ranged circle",
						uuid = "548c529e-1e18-4386-ac5c-ab6104af173f",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "9c8b0df5-815c-7913-964c-32683551ac44",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==77 or eventArgs.markerID==78",
						dequeueIfLuaFalse = true,
						name = "Partner ring marker",
						uuid = "b82b4279-c9d3-d508-b069-19331815521e",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 4,
			name = "[Quantum40] Own role set partner circle",
			timeout = 1,
			uuid = "212f2d7b-bb09-9f73-a262-c9b12564a9a2",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nif not Q40RoleConfig then return end\nlocal now=Now();local id=eventArgs.spellID\nlocal middle=id==44103 or id==44109\nlocal ms=eventArgs.channelTimeMax*1000+800\n-- Same roles as the towers: tank NW and ranged SW go left, melee NE and healer SE go right.\nlocal k=Q40RoleConfig.kind(p.job);local left=k=='tank' or k=='ranged'\nlocal towerStage=data.q40flamebornAt and now-data.q40flamebornAt>20000 and now-data.q40flamebornAt<80000\nlocal x=middle and -600 or (towerStage and left and -610 or -590)\nlocal z=math.max(-312,math.min(-288,p.pos.z))\nlocal q=data.q40urgent or {};data.q40urgent=q;q['blade']={text=middle and 'MIDDLE SAFE' or (towerStage and left and 'SIDES - LEFT TOWARD YOUR TOWER' or (towerStage and 'SIDES - RIGHT TOWARD YOUR TOWER' or 'SIDES - GO RIGHT')),deadline=now+ms-800,expires=now+ms-800,priority=2}\ndata.q40blade={x=x,y=p.pos.y,z=z,expires=now+ms}\nself.used=true",
						conditions = 
						{
							
							{
								"677025ed-66d5-f691-98fb-8c8e4d6abbd5",
								true,
							},
							
							{
								"1818c31f-3bd4-9af9-80df-e8bf6caf2134",
								true,
							},
						},
						name = "Blade middle or right guidance",
						uuid = "52dcaa98-eb26-03da-91d4-f98b07613968",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "677025ed-66d5-f691-98fb-8c8e4d6abbd5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44102,
							44103,
							44108,
							44109,
						},
						uuid = "1818c31f-3bd4-9af9-80df-e8bf6caf2134",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Blade middle or right guidance",
			timeout = 1,
			uuid = "4bbbbd29-01de-1550-b83b-85de9d5340d4",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40blade\nif not s or Now()>=s.expires then self.used=true return end\nlocal p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nlocal dest={x=s.x,y=s.y,z=s.z};local dist=TensorCore.getDistance2d(p.pos,dest);local f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>.8 then d:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(.1,dist-1),.55,1,1.1,false,f)end\nd:addCircle(s.x,s.y,s.z,.8,false,f);self.used=true",
						conditions = 
						{
							
							{
								"5017db47-e1b1-23be-9bea-4b1698712fb1",
								true,
							},
						},
						name = "Blade destination arrow",
						uuid = "ecf9a882-584e-9aa9-8708-d51434e959e4",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "5017db47-e1b1-23be-9bea-4b1698712fb1",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 12,
			name = "[Quantum40] Blade destination arrow",
			timeout = 1,
			uuid = "71ab04a6-2312-70b9-a591-6fef83cc7961",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40flamebornAt=Now()\ndata.q40lateLight={at=Now()+30000,expires=Now()+40000}\nself.used=true",
						conditions = 
						{
							
							{
								"9122b320-68e8-7be0-bc77-84ac3624e551",
								true,
							},
							
							{
								"e1f8e181-ac0a-68c7-a898-c9e95a10cf2e",
								true,
							},
						},
						name = "Preposition for Flameborn",
						uuid = "652627e5-6f72-ded1-912b-bcc3088a5453",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "9122b320-68e8-7be0-bc77-84ac3624e551",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44170,
						},
						uuid = "e1f8e181-ac0a-68c7-a898-c9e95a10cf2e",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Preposition for Flameborn",
			timeout = 1,
			uuid = "f505582e-b8cb-6945-9b16-f08b8664caaf",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40flameTethers or {};data.q40flameTethers=s\nif eventArgs.newTetherID==17 then s[eventArgs.sourceEntityID]=eventArgs.newTargetID else s[eventArgs.sourceEntityID]=nil end\nself.used=true",
						conditions = 
						{
							
							{
								"779da6b7-54ad-b8eb-96ab-d4373d8d19b9",
								true,
							},
							
							{
								"9e2455da-20d5-a6f8-b1bc-d1f40c092b4d",
								true,
							},
						},
						name = "Flameborn tether ownership",
						uuid = "d868dc0f-88de-eb2d-bc73-3b353014f0f4",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "779da6b7-54ad-b8eb-96ab-d4373d8d19b9",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.sourceEntityContentID==14041",
						dequeueIfLuaFalse = true,
						name = "Flameborn source",
						uuid = "9e2455da-20d5-a6f8-b1bc-d1f40c092b4d",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 15,
			name = "[Quantum40] Flameborn tether ownership",
			timeout = 1,
			uuid = "f41f2def-5d70-6652-8c71-30e54119522f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40flameTethers\nif not s or not next(s) then self.used=true return end\nlocal counts={}\nfor source,target in pairs(s)do\n local e=TensorCore.mGetEntity(source);local p=TensorCore.mGetEntity(target)\n if e and e.alive and p and p.alive then counts[target]=(counts[target]or 0)+1 else s[source]=nil end\nend\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.7,.15,1,.65),2)\nfor id,count in pairs(counts)do if count==1 then local e=TensorCore.mGetEntity(id);d:addCircle(e.pos.x,e.pos.y,e.pos.z,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)end end\nself.used=true",
						conditions = 
						{
							
							{
								"2834a914-4ac9-b2aa-a90d-34ad1888a686",
								true,
							},
						},
						name = "Single Flameborn tether player circle",
						uuid = "b1b90043-cda7-e6f0-becf-e0c9da9b83ff",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "2834a914-4ac9-b2aa-a90d-34ad1888a686",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 12,
			name = "[Quantum40] Single Flameborn tether player circle",
			timeout = 1,
			uuid = "fafb4fe3-93b4-9b1f-9f4f-dabd42b4941a",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nif not Q40RoleConfig or not Q40RoleConfig.roles then return end\nlocal ms=eventArgs.channelTimeMax*1000+1300\nlocal g=TensorCore.getCachedFlatDrawer(0x223333FF,0x443333FF,0x663333FF,0xCC3333FF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nfor _,e in ipairs(Q40RoleConfig.players())do\n if e.id~=p.id and e.alive then\n  local j=e.job;local tank=j==19 or j==21 or j==32 or j==37;local healer=j==24 or j==28 or j==33 or j==40\n  if not tank then g:addTimedCircleOnEnt(ms,e.id,healer and 21 or 8,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d2908e20-2e72-e4ad-8dc7-c20f480b6838",
								true,
							},
							
							{
								"d7a52d34-8608-9cc1-8727-b65f1ff76619",
								true,
							},
						},
						name = "Other healer and DPS shackle spreads",
						uuid = "aa529b6a-3053-a97d-859e-f66265e8f7cb",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "d2908e20-2e72-e4ad-8dc7-c20f480b6838",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44801,
						},
						uuid = "d7a52d34-8608-9cc1-8727-b65f1ff76619",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Other healer and DPS shackle spreads",
			timeout = 1,
			uuid = "d2edd254-50be-564e-a524-25a321c05e39",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now=Now();local key=tostring(eventArgs.entityID)..':'..tostring(eventArgs.aoeID)..':'..tostring(eventArgs.startTime)\nlocal seen=data.q40puddleSeen or {};data.q40puddleSeen=seen\nif seen[key] then self.used=true return end;seen[key]=now\nfor k,t in pairs(seen)do if now-t>10000 then seen[k]=nil end end\nlocal ms=math.max(1,eventArgs.startTime+eventArgs.duration*1000-now)\nif ms>10000 then self.used=true return end\nlocal g=TensorCore.getCachedFlatDrawer(0x223333FF,0x443333FF,0x663333FF,0xDD3333FF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\ng:addTimedCircle(ms,eventArgs.x,eventArgs.y+.08,eventArgs.z,6,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive and (eventArgs.x-p.pos.x)^2+(eventArgs.z-p.pos.z)^2<=9 then AnyoneCore.addWorldTextCountdown(ms,{x=eventArgs.x,y=eventArgs.y+1,z=eventArgs.z},0xFFFFFFFF,true,2.16)end\nif not data.q40moveCall or now-data.q40moveCall>1000 then\n TensorCore.addAlertText(1800,'MOVE',1,2,true);data.q40urgentUntil=Now()+1800;if data.q40urgent then data.q40urgent.eruptionSoon=nil end;data.q40moveCall=now\nend\ndata.q40fireBait=nil\ndata.q40blade=nil\nself.used=true",
						conditions = 
						{
							
							{
								"812d4abb-695f-ac29-b1a0-de5d56deab57",
								true,
							},
							
							{
								"9e595571-6c60-b696-b3dd-ef2534a1c494",
								true,
							},
						},
						name = "Locked fireball and eruption puddles",
						uuid = "0a9035c5-f4c2-16c4-8f51-386b223def8c",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "812d4abb-695f-ac29-b1a0-de5d56deab57",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID==44098 or eventArgs.aoeID==44156",
						dequeueIfLuaFalse = true,
						name = "Fireball or eruption AoE",
						uuid = "9e595571-6c60-b696-b3dd-ef2534a1c494",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 18,
			name = "[Quantum40] Locked fireball and eruption puddles",
			timeout = 1,
			uuid = "35165570-41b4-525c-bece-518a23b87670",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nlocal ms=eventArgs.channelTimeMax*1000+300\ndata.q40fireBait={expires=Now()+ms}\nTensorCore.addAlertText(3500,'BAIT FIREBALLS - THEN MOVE',1,2,true)\nself.used=true",
						conditions = 
						{
							
							{
								"7581a2fa-6f56-9a83-8d3a-686449e9906f",
								true,
							},
							
							{
								"62f6f10c-1277-de15-8d01-00ef87fa4393",
								true,
							},
						},
						name = "Four fireballs bait preview",
						uuid = "beccf336-47f4-4f40-a6af-e5f3ff6a55ad",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "7581a2fa-6f56-9a83-8d3a-686449e9906f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44097,
							44105,
						},
						uuid = "62f6f10c-1277-de15-8d01-00ef87fa4393",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Four fireballs bait preview",
			timeout = 1,
			uuid = "6d1355e3-d158-b89c-96f9-499e020a54a7",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40fireBait\nif not s or Now()>=s.expires then self.used=true return end\nlocal p=TensorCore.mGetPlayer();if p and p.alive then local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.15,.15,.4),2);d:addCircle(p.pos.x,p.pos.y,p.pos.z,6,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)end\nself.used=true",
						conditions = 
						{
							
							{
								"49694f6a-1622-b3dc-9057-14fa6d7a37d8",
								true,
							},
						},
						name = "Personal fireball bait circle",
						uuid = "9e742a31-386c-59af-9d95-1be9e9086a89",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "49694f6a-1622-b3dc-9057-14fa6d7a37d8",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 12,
			name = "[Quantum40] Personal fireball bait circle",
			timeout = 1,
			uuid = "00b6a80c-387f-765b-916f-65dea0a2bb63",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nlocal ms=eventArgs.channelTimeMax*1000\ndata.q40still={at=Now()+math.max(0,ms-1000),expires=Now()+ms+4000,resolveAt=Now()+ms}\nTensorCore.addAlertText(4000,'STILLNESS - GET SAFE, THEN STOP MOVING',1,2,true)\nself.used=true",
						conditions = 
						{
							
							{
								"839ba370-5e91-19a4-b9ff-17b40a376e27",
								true,
							},
							
							{
								"ba427a9f-405c-c7a6-91cc-e6ead4e837fa",
								true,
							},
						},
						name = "Two chained fireballs stillness",
						uuid = "45e903fb-4b52-a9d8-bc19-1c91ce83eea0",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "839ba370-5e91-19a4-b9ff-17b40a376e27",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44100,
							44107,
						},
						uuid = "ba427a9f-405c-c7a6-91cc-e6ead4e837fa",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Two chained fireballs stillness",
			timeout = 1,
			uuid = "98902997-35e2-beb8-b481-acb537f5212e",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40still\nif not s or s.said or Now()<s.at or Now()>=s.expires then self.used=true return end\ns.said=true;data.q40blade=nil\nTensorCore.addAlertText(2500,'STOP MOVING - KEEP ATTACKING',1,2,true)\nself.used=true",
						conditions = 
						{
							
							{
								"83aaf3c5-9093-0185-9969-7e46acff2366",
								true,
							},
						},
						name = "Stillness final warning",
						uuid = "93cbd314-382d-bf19-b46e-9438ea2a8db1",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "83aaf3c5-9093-0185-9969-7e46acff2366",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Stillness final warning",
			timeout = 1,
			uuid = "9a3727ae-7e6a-9a9d-97fd-ae815fa1b2a5",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now=Now()\nif eventArgs.spellID==44151 then\n data.q40hellishStart=now;data.q40eruptionSoon={at=now+8100,expires=now+11000}\nelseif data.q40hellishStart and now-data.q40hellishStart>20000 and now-data.q40hellishStart<45000 then\n data.q40eruptionSoon={at=now+22000,expires=now+25000}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7823e03d-69e9-a446-907e-2753ee8c2646",
								true,
							},
							
							{
								"8dea4f70-d4eb-2e34-b3a3-357d2a6aada1",
								true,
							},
						},
						name = "Eruption set anticipation",
						uuid = "04e80c9a-fc08-617f-8509-82aa624df7d1",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "7823e03d-69e9-a446-907e-2753ee8c2646",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44151,
							44157,
							44158,
						},
						uuid = "8dea4f70-d4eb-2e34-b3a3-357d2a6aada1",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Eruption set anticipation",
			timeout = 1,
			uuid = "846be0d1-0755-8963-a8f0-107bd866dc9e",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40eruptionSoon\nif not s or s.said or Now()<s.at then self.used=true return end\ns.said=true\nif Now()<s.expires then local q=data.q40urgent or {};data.q40urgent=q;q['eruptionSoon']={text='ERUPTIONS SOON - BAIT',deadline=s.expires-1000,expires=s.expires-1000,priority=1}end\nself.used=true",
						conditions = 
						{
							
							{
								"bd6d2d50-3a15-2ee5-be94-a00c949854b9",
								true,
							},
						},
						name = "Eruptions soon warning",
						uuid = "052c5d03-88ef-4c61-8cc9-74383fd0e21f",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "bd6d2d50-3a15-2ee5-be94-a00c949854b9",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Eruptions soon warning",
			timeout = 1,
			uuid = "53577473-2618-6172-b1d7-e05a30d11fa9",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40lateLight\nif not s or s.said or Now()<s.at then self.used=true return end\ns.said=true\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive and Now()<s.expires and not TensorCore.getBuff(p,4560) then TensorCore.addAlertText(4500,'GET LIGHT - TOWERS COMING',1,2,true)end\nself.used=true",
						conditions = 
						{
							
							{
								"fcac7089-f04f-de2a-836f-3fe3b9df1ca2",
								true,
							},
						},
						name = "Early own dark reminder before tower Blade",
						uuid = "3ac6b586-6d9e-8be2-9af1-25df340071e8",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "fcac7089-f04f-de2a-836f-3fe3b9df1ca2",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Post Flameborn prepare light towers",
			throttleTime = 100,
			uuid = "01d54df1-3de6-1e60-9b2f-ba98a7299cbc",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if eventArgs.kind~=\"Gain\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer();local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not Q40RoleConfig or not Q40RoleConfig.roles then return end\nif p and e and p.id~=e.id and Q40RoleConfig.isMember(e.id) then\n local t=data.q40dpsShackleTargets or {};data.q40dpsShackleTargets=t;t[e.id]=true\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c34eec60-6bc8-9e88-8ea6-3aba3f9df13b",
								true,
							},
							
							{
								"17ca6b9c-e85e-4515-8249-fa0b8407e7d7",
								true,
							},
						},
						name = "Other marked DPS only",
						uuid = "68248ebe-47b0-1dd0-bfa0-87af5c35b085",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "c34eec60-6bc8-9e88-8ea6-3aba3f9df13b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventBuffID = 4565,
						uuid = "17ca6b9c-e85e-4515-8249-fa0b8407e7d7",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 8,
			name = "[Quantum40] Other DPS Shackled Abilities capture",
			timeout = 1,
			uuid = "cac487b6-3b00-4fd8-ada8-0cda9d026743",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local t=data.q40dpsShackleTargets\nif not t or not next(t)then self.used=true return end\nlocal p=TensorCore.mGetPlayer();local h=data.q40dpsShackleCircles or {};data.q40dpsShackleCircles=h\nlocal d=TensorCore.getCachedFlatDrawer(0x223333FF,0x443333FF,0x663333FF,0xCC3333FF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nfor id in pairs(t)do\n local e=TensorCore.mGetEntity(id)\n if not e or not e.alive or not p or not p.alive or id==p.id or not TensorCore.getBuff(e,4565)then\n  if h[id]then Argus.deleteTimedShape(h[id]);h[id]=nil end;t[id]=nil\n elseif not h[id]then h[id]=d:addTimedCircleOnEnt(90000,id,8,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7e79d5be-0367-d3d8-b38e-d9922ae47862",
								true,
							},
						},
						name = "Eight yard other DPS danger circles",
						uuid = "690576f6-f9c4-afe1-8cb8-0d301e511a62",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "7e79d5be-0367-d3d8-b38e-d9922ae47862",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Other DPS shackle circles until debuff clears",
			throttleTime = 150,
			timeout = 1,
			uuid = "f3ac9fcc-1857-d2f0-959d-dadf680ae101",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now=Now();local s=data.q40fireBait;local label='Bait'\nlocal deadline=s and s.expires\nif not deadline or now>=deadline then s=data.q40still;deadline=s and s.resolveAt;label='Stillness' end\nif not deadline or now>=deadline then self.used=true return end\nlocal p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nlocal x,y=RenderManager:WorldToScreen({x=p.pos.x,y=p.pos.y+1,z=p.pos.z},true)\nif not x or not y then self.used=true return end\nlocal width,height=GUI:GetScreenSize();GUI:SetNextWindowPos(0,0,GUI.SetCond_Always);GUI:SetNextWindowSize(width,height,GUI.SetCond_Always)\nGUI:PushStyleColor(GUI.Col_WindowBg,0,0,0,0)\nlocal flags=GUI.WindowFlags_NoTitleBar+GUI.WindowFlags_NoResize+GUI.WindowFlags_NoMove+GUI.WindowFlags_NoScrollbar+GUI.WindowFlags_NoSavedSettings+GUI.WindowFlags_NoInputs+GUI.WindowFlags_NoFocusOnAppearing\nif GUI:Begin('##Q40PersonalBaitTimer',true,flags)then\n GUI:SetWindowFontScale(2.16)\n local text=string.format('%s %.1f',label,math.max(0,(deadline-now)/1000));local w,h=GUI:CalcTextSize(text)\n GUI:AddRectFilled(x-w/2-4,y-h/2-2,x+w/2+4,y+h/2+2,0xA0000000,4);GUI:AddText(x-w/2,y-h/2,0xFFFFFFFF,text)\n GUI:SetWindowFontScale(1)\nend\nGUI:End();GUI:PopStyleColor();self.used=true",
						conditions = 
						{
							
							{
								"10d33699-d61e-c13c-be85-d4a4e7118888",
								true,
							},
						},
						name = "Following personal bait and stillness countdown",
						uuid = "354381a3-1ebb-3962-a98a-f7dbdfcdd715",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "10d33699-d61e-c13c-be85-d4a4e7118888",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 13,
			name = "[Quantum40] Following personal bait and stillness countdown",
			timeout = 1,
			uuid = "abeab70b-6ae4-023b-b849-b5e3c3a5c0b8",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local at=data.q40flamebornAt\nif not at or Now()-at<80000 or Now()-at>220000 then self.used=true return end\nlocal id=eventArgs.spellID;local delay\nif id==44157 or id==44158 then delay=8600\nelse delay=eventArgs.channelTimeMax*1000+12100 end\ndata.q40eruptionSoon={at=Now()+delay,expires=Now()+delay+3000}\nself.used=true",
						conditions = 
						{
							
							{
								"d3865ea0-256a-3a30-a36b-5ef523cf8187",
								true,
							},
							
							{
								"a3dc4a10-d197-73b0-8c0c-3f0ddaf05744",
								true,
							},
						},
						name = "Late eruption set anticipation",
						uuid = "723d12ec-84fc-bdae-99f0-737159755aac",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "d3865ea0-256a-3a30-a36b-5ef523cf8187",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44157,
							44158,
							44129,
							44130,
						},
						uuid = "a3dc4a10-d197-73b0-8c0c-3f0ddaf05744",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Late eruption set anticipation",
			timeout = 1,
			uuid = "39cb6cb6-5325-cf28-ba97-d298c6a79d78",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40preFlame\nif not s or s.said or Now()<s.at then self.used=true return end\ns.said=true\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive and Now()<s.expires then TensorCore.addAlertText(4500,'PREPOSITION FOR FLAMEBORN',1,2,true)end\nself.used=true",
						conditions = 
						{
							
							{
								"bb21ae7b-f3e9-7235-9160-90b867106fc4",
								true,
							},
						},
						name = "Earlier once per pull preposition",
						uuid = "3a39314b-c256-2cc4-9982-f1622c1b6341",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "bb21ae7b-f3e9-7235-9160-90b867106fc4",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Flameborn preposition at 350",
			throttleTime = 100,
			timeout = 1,
			uuid = "ec211c5f-6ea6-dab8-8e56-d2f42678eb72",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40pairCircle;local now=Now()\nif not s or now>=s.expires then self.used=true return end\nlocal e=TensorCore.mGetEntity(s.anchor);local p=TensorCore.mGetPlayer()\nif not e or not e.alive or not p or not p.alive then self.used=true return end\nlocal x,y=RenderManager:WorldToScreen({x=e.pos.x,y=e.pos.y+1,z=e.pos.z},true)\nif not x or not y then self.used=true return end\nlocal width,height=GUI:GetScreenSize();GUI:SetNextWindowPos(0,0,GUI.SetCond_Always);GUI:SetNextWindowSize(width,height,GUI.SetCond_Always)\nGUI:PushStyleColor(GUI.Col_WindowBg,0,0,0,0)\nlocal flags=GUI.WindowFlags_NoTitleBar+GUI.WindowFlags_NoResize+GUI.WindowFlags_NoMove+GUI.WindowFlags_NoScrollbar+GUI.WindowFlags_NoSavedSettings+GUI.WindowFlags_NoInputs+GUI.WindowFlags_NoFocusOnAppearing\nif GUI:Begin('##Q40PartnerCountdown',true,flags)then\n GUI:SetWindowFontScale(1.5);local text=string.format('Partner %.1f',math.max(0,(s.expires-now)/1000));local w,h=GUI:CalcTextSize(text)\n GUI:AddRectFilled(x-w/2-4,y-h/2-2,x+w/2+4,y+h/2+2,0xA0000000,4);GUI:AddText(x-w/2,y-h/2,0xFFFFFFFF,text);GUI:SetWindowFontScale(1)\nend\nGUI:End();GUI:PopStyleColor();self.used=true",
						conditions = 
						{
							
							{
								"2c914cb5-00de-3c9e-81ce-803988608325",
								true,
							},
						},
						name = "Partner set continuous countdown",
						uuid = "2a018016-f351-fbad-84f3-28f99be9e392",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "2c914cb5-00de-3c9e-81ce-803988608325",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 13,
			name = "[Quantum40] Partner set continuous countdown",
			timeout = 1,
			uuid = "ad10cf94-3369-d263-861a-15815ac94a6d",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif eventArgs.kind==\"Gain\" and p and p.alive and eventArgs.entityID==p.id then data.q40stillActive={at=Now(),expires=Now()+math.max(15000,(eventArgs.buffDuration or 0)*1000+2000)} end\nself.used=true",
						conditions = 
						{
							
							{
								"39bcec9d-1639-7d69-acae-676f2702b74d",
								true,
							},
							
							{
								"9073c074-585e-1080-aab9-a127d0edfaae",
								true,
							},
						},
						name = "Own Stillness active",
						uuid = "accd845c-356e-a462-8c33-58c925cfeb9f",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "39bcec9d-1639-7d69-acae-676f2702b74d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventBuffID = 4562,
						uuid = "9073c074-585e-1080-aab9-a127d0edfaae",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 8,
			name = "[Quantum40] Own Stillness active",
			timeout = 1,
			uuid = "ede42b5b-f503-db6a-aa19-e8a462a6a44a",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40stillActive\nif not s then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or Now()>=s.expires then data.q40stillActive=nil;self.used=true return end\nif Now()-s.at>=250 and not TensorCore.getBuff(p,4562)then\n TensorCore.addAlertText(2500,'YOU CAN MOVE',1,2,true)\n data.q40stillActive=nil;data.q40still=nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"849378bd-b690-0d91-b2d2-33186324c1e0",
								true,
							},
						},
						name = "Stillness cleared move call",
						uuid = "c7c7726f-e614-88d5-898c-b8a9e873a50a",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "849378bd-b690-0d91-b2d2-33186324c1e0",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Stillness cleared move call",
			throttleTime = 100,
			timeout = 1,
			uuid = "5ad9aaa2-3952-91e6-8fcc-2e3349a9a945",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now=Now();local id=eventArgs.spellID\nlocal color=(id==44129 or id==44130)and 'LIGHT' or 'DARK'\nlocal ms=eventArgs.channelTimeMax*1000\nlocal s=data.q40drains\nif not s or now>=s.expires then s={pending={},seen={},expires=now+30000};data.q40drains=s end\nlocal key=tostring(eventArgs.entityID)..':'..tostring(id)\nif s.seen[key]then self.used=true return end;s.seen[key]=true\ns.pending[#s.pending+1]={color=color,deadline=now+ms}\ntable.sort(s.pending,function(a,b)return a.deadline<b.deadline end)\nself.used=true",
						conditions = 
						{
							
							{
								"52628729-bee8-f6bd-8499-4c9317c03158",
								true,
							},
							
							{
								"2ef7951d-75ae-9ce8-8470-631229c5fc8f",
								true,
							},
						},
						name = "Drain Aether ordered colour capture",
						uuid = "9fa33205-a76a-8624-9b72-63cbe6f7259c",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "52628729-bee8-f6bd-8499-4c9317c03158",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44129,
							44130,
							44132,
							44134,
						},
						uuid = "2ef7951d-75ae-9ce8-8470-631229c5fc8f",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 3,
			name = "[Quantum40] Drain Aether ordered colour capture",
			timeout = 1,
			uuid = "caf8502c-b416-b4ee-9fe8-885cc1f86fb7",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40drains\nif not s or Now()>=s.expires or #s.pending==0 then self.used=true return end\nlocal next=s.pending[1];if s.announced==next then self.used=true return end\nlocal p=TensorCore.mGetPlayer();if not p or not p.alive then self.used=true return end\nlocal sin=TensorCore.getBuff(p,4567)\nlocal need=next.color\nif need=='LIGHT' and sin then need='DARK' end\nlocal correct=TensorCore.getBuff(p,need=='LIGHT' and 4560 or 4559)~=nil\nlocal text\nif next.color=='LIGHT' and sin then text='SINBEARER - STAY DARK FOR THIS DRAIN'\nelse text=(correct and 'STAY ' or 'GET ')..need..' FOR DRAIN' end\nlocal q=data.q40urgent or {};data.q40urgent=q;q['drain']={text=text,deadline=next.deadline,expires=next.deadline,priority=2};s.announced=next\nself.used=true",
						conditions = 
						{
							
							{
								"690ef377-b10b-47b0-ad7c-9508cb6389f4",
								true,
							},
						},
						name = "Drain Aether personal colour instruction",
						uuid = "673283ff-6126-1f39-97f4-0a2bf4ee3e07",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "690ef377-b10b-47b0-ad7c-9508cb6389f4",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Drain Aether personal colour instruction",
			throttleTime = 100,
			timeout = 1,
			uuid = "5a9a55c5-121d-a3e1-8f8a-cd10e5dc3428",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if data.q40urgent then data.q40urgent.drain=nil end\nlocal s=data.q40drains\nif s and #s.pending>0 then\n local color=(eventArgs.spellID==44129 or eventArgs.spellID==44130)and 'LIGHT' or 'DARK'\n for i,v in ipairs(s.pending)do if v.color==color then table.remove(s.pending,i);break end end\n if #s.pending==0 then data.q40drains=nil end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"2714e276-a962-2dbe-9386-e40cc1ba691c",
								true,
							},
							
							{
								"2f919b3c-ee50-04a2-b393-726084382dfb",
								true,
							},
						},
						name = "Drain Aether advance on actual hit",
						uuid = "ee3cb669-4c13-851d-94e2-b5b53006f15e",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "2714e276-a962-2dbe-9386-e40cc1ba691c",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44129,
							44130,
							44132,
							44134,
						},
						uuid = "2f919b3c-ee50-04a2-b393-726084382dfb",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 2,
			name = "[Quantum40] Drain Aether advance on actual hit",
			timeout = 1,
			uuid = "7aac35f3-d6e4-2db5-ab1a-6cfaa58bde68",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local q=data.q40urgent;local now=Now()\nif not q then self.used=true return end\nlocal p=TensorCore.mGetPlayer();if not p or not p.alive then data.q40urgent=nil;self.used=true return end\nlocal best,key\nfor k,v in pairs(q)do\n if now>=v.expires then q[k]=nil\n elseif not best or v.deadline<best.deadline or (v.deadline==best.deadline and v.priority>best.priority)then best=v;key=k end\nend\nif best and now>=(data.q40urgentUntil or 0)then\n local ms=math.min(1800,best.expires-now)\n TensorCore.addAlertText(ms,best.text,1,2,true);q[key]=nil;data.q40urgentUntil=now+ms\nend\nself.used=true",
						conditions = 
						{
							
							{
								"dbd5db61-8009-7160-a5b5-20f2c641d286",
								true,
							},
						},
						name = "Immediate sequence instruction queue",
						uuid = "5ef22799-f142-3efa-83dc-6e02b8cff3fd",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "dbd5db61-8009-7160-a5b5-20f2c641d286",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Immediate sequence instruction queue",
			throttleTime = 100,
			timeout = 1,
			uuid = "4def8007-9979-c3c9-bf57-28b424fe7182",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local at=data.q40flamebornAt;local now=Now()\nif at and now-at>65000 and now-at<130000 and not data.q40chainGather then data.q40chainGather={at=now,expires=now+12000}end\nself.used=true",
						conditions = 
						{
							
							{
								"2942b168-6fd6-e305-8d3e-ef3f1b20d0c0",
								true,
							},
							
							{
								"440c2e3c-6365-8ce9-873a-45bc3466cb2e",
								true,
							},
						},
						name = "Late exaflare chain gather arm",
						uuid = "dac6eefd-5b53-872b-9004-6fd3aaa5f346",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "2942b168-6fd6-e305-8d3e-ef3f1b20d0c0",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44118,
							44119,
						},
						uuid = "440c2e3c-6365-8ce9-873a-45bc3466cb2e",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 2,
			name = "[Quantum40] Late exaflare chain gather arm",
			timeout = 1,
			uuid = "2c47af3c-62fe-0c8d-90d6-083e39671025",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local t=data.q40chainGather;local now=Now()\nif not t or t.said or now<t.at+250 then self.used=true return end\nif now>=t.expires then t.said=true;self.used=true return end\nlocal s=data.quantum40_scourging;if not s or not next(s.lines or {})then self.used=true return end\nfor _,l in pairs(s.lines)do\n if now<l.expires then\n  for k=-10,10 do\n   local x,z=l.x+k*4*l.dx,l.z+k*4*l.dz\n   if (x+600)^2+(z+300)^2<36 and not l.hit[k]then self.used=true return end\n  end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive then TensorCore.addAlertText(3000,'MIDDLE FOR CHAINS',1,2,true);t.said=true end\nself.used=true",
						conditions = 
						{
							
							{
								"8f01e4b7-d0f1-d917-ac27-5676c5533cf8",
								true,
							},
						},
						name = "Middle for chains after centre clears",
						uuid = "81872669-3617-acce-a848-e58dd84f28ec",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "8f01e4b7-d0f1-d917-ac27-5676c5533cf8",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Middle for chains after centre clears",
			throttleTime = 100,
			timeout = 1,
			uuid = "02c68bc9-2902-247b-9ef2-a88bc9bef235",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- dps: 1 = spot by job, 2 = melee spot, 3 = ranged spot (only used on DPS jobs)\n-- flame: 1 = off, 2 = 1 merge, 3 = 2 merge, 4 = 3 merge with the healer east, 5 = 3 merge with the ranged east\nlocal folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\n-- mit (DPS mitigation): 1 = off, 2 = by job, 3 = melee, 4 = caster / physical ranged, 5 = extra only. mitTank: tank mitigation on/off\nlocal C = {dps = 1, flame = 5, mit = 2, mitTank = true, path = folder .. [[Q40.Roles.lua]]}\nif FileExists(C.path) then\n    local saved = FileLoad(C.path)\n    if type(saved) == \"table\" then\n        if saved.dps == 1 or saved.dps == 2 or saved.dps == 3 then C.dps = saved.dps end\n        for i = 1, 5 do\n            if saved.flame == i then C.flame = i end\n            if saved.mit == i then C.mit = i end\n        end\n        if type(saved.mitTank) == \"boolean\" then C.mitTank = saved.mitTank end\n    end\nend\nfunction C.save()\n    if not FolderExists(folder) then FolderCreate(folder) end\n    FileSave(C.path, {dps = C.dps, flame = C.flame, mit = C.mit, mitTank = C.mitTank})\nend\nfunction C.jobKind(j)\n    if j == 19 or j == 21 or j == 32 or j == 37 then return \"tank\" end\n    if j == 24 or j == 28 or j == 33 or j == 40 then return \"healer\" end\n    if j == 20 or j == 22 or j == 30 or j == 34 or j == 39 or j == 41 then return \"melee\" end\n    return \"ranged\"\nend\nfunction C.kind(j)\n    local k = C.jobKind(j)\n    if k == \"melee\" or k == \"ranged\" then\n        if C.dps == 2 then return \"melee\" end\n        if C.dps == 3 then return \"ranged\" end\n    end\n    return k\nend\n-- The party is read from nearby players: this duty only holds the party, and the party list can miss members.\nfunction C.players()\n    local out, seen = {}, {}\n    local function add(e) if e and e.id and not seen[e.id] then seen[e.id] = true; out[#out + 1] = e end end\n    add(TensorCore.mGetPlayer())\n    for _, e in pairs(TensorCore.entityList(\"chartype=4\") or {}) do add(e) end\n    return out\nend\nfunction C.isMember(id)\n    for _, e in ipairs(C.players()) do if e.id == id then return true end end\n    return false\nend\n-- Role per player ID. Tank and healer follow from the job. On DPS your own spot decides and the other DPS gets the other spot.\n-- On tank or healer the two DPS follow from their job; two of the same kind need the \"Melee spot\" choice (C.meleeID).\n-- Second result: the two DPS when that choice is needed.\nfunction C.roles()\n    local p = TensorCore.mGetPlayer()\n    local out, dps = {}, {}\n    for _, e in ipairs(C.players()) do\n        if e.job and e.job > 0 then\n            local k = C.jobKind(e.job)\n            if k == \"tank\" or k == \"healer\" then out[e.id] = k else dps[#dps + 1] = {id = e.id, name = e.name, kind = k} end\n        end\n    end\n    if #dps ~= 2 then\n        for _, d in ipairs(dps) do out[d.id] = p and d.id == p.id and C.kind(p.job) or d.kind end\n        return out\n    end\n    local a, b = dps[1], dps[2]\n    if p and (a.id == p.id or b.id == p.id) then\n        local mine = C.kind(p.job)\n        out[p.id] = mine\n        out[a.id == p.id and b.id or a.id] = mine == \"melee\" and \"ranged\" or \"melee\"\n    elseif a.kind ~= b.kind then\n        out[a.id], out[b.id] = a.kind, b.kind\n    else\n        if C.meleeID == a.id or C.meleeID == b.id then\n            out[a.id] = C.meleeID == a.id and \"melee\" or \"ranged\"\n            out[b.id] = C.meleeID == b.id and \"melee\" or \"ranged\"\n        end\n        return out, dps\n    end\n    return out\nend\n-- Fevered Flame: which adds a role tags (in order) and the callout for it.\nlocal tags = {\n    [2] = {tank = {\"TAG NW ADD\", \"NW\"}, melee = {\"TAG NE ADD\", \"NE\"}, healer = {\"WAIT 1 GCD - TAG SW ADD\", \"SW\"}, ranged = {\"TAG SE, THEN MIDDLE ADD\", \"SE\", \"MID\"}},\n    [3] = {tank = {\"TAG NW ADD\", \"NW\"}, melee = {\"TAG SW ADD\", \"SW\"}, healer = {\"TAG MIDDLE ADD\", \"MID\"}, ranged = {\"TAG NE - SE AFTER 3 GCDS\", \"NE\", \"SE\"}},\n    [4] = {tank = {\"TAG MIDDLE ADD\", \"MID\"}, melee = {\"TAG SW ADD\", \"SW\"}, ranged = {\"TAG NW ADD\", \"NW\"}, healer = {\"TAG SE AND NE ADDS\", \"SE\", \"NE\"}},\n}\ntags[5] = {tank = tags[4].tank, melee = tags[4].melee, healer = tags[4].ranged, ranged = tags[4].healer}\nfunction C.flameTags(kind) return tags[C.flame] and tags[C.flame][kind] end\n-- Where to stand, relative to the middle; nil when this role is done.\n-- a: popped(corner), merged(corner, ...), mine(corner), x(corner), z(corner)\nfunction C.flameSpot(kind, a)\n    if C.flame == 2 then\n        if kind == \"tank\" or kind == \"melee\" then\n            if a.popped(\"NW\") and a.popped(\"NE\") then return nil end\n            if not a.merged(\"NW\", \"NE\") then if kind == \"tank\" then return 10.1, -7.2 end return -2.9, -12.9 end\n            -- The merged add keeps either tether: tank pops it in the puddle north of the middle, melee in the west one.\n            if kind == \"melee\" then return -14.2, -2 end\n            if a.mine(\"NW\") then return 5.4, 0 end\n            return 10.1, -7.2\n        elseif kind == \"healer\" then\n            if a.popped(\"SW\") then return nil end\n            return -.9, 12.5\n        end\n        if a.popped(\"MID\") then return nil end\n        if a.popped(\"SE\") and a.z(\"MID\") > 5 then return -9, 13.2 end\n        if a.popped(\"SE\") and a.x(\"MID\") > 10 then return 15.5, 8.5 end\n        return 18.5, 0\n    elseif C.flame == 3 then\n        if kind == \"healer\" then\n            if a.popped(\"MID\") then return nil end\n            return 6.7, -6.6\n        elseif kind == \"ranged\" then\n            if a.popped(\"NE\") and a.popped(\"SE\") then return nil end\n            if a.merged(\"NE\", \"SE\") then return -11.5, 5.2 end\n            return -1.1, 8.8\n        end\n        if a.popped(\"NW\") and a.popped(\"SW\") then return nil end\n        if a.merged(\"NW\", \"SW\") then return -5.7, -6.9 end\n        if kind == \"tank\" then return -12.5, 6.5 end\n        return -10.3, -13.6\n    end\n    local east = C.flame == 4 and \"healer\" or \"ranged\"\n    if kind == east then\n        if a.popped(\"SE\") and a.popped(\"NE\") then\n            if a.popped(\"MID\") then return nil end\n            return 6.1, 3.9\n        end\n        if a.popped(\"SE\") then return 18.5, 13.8 end\n        return 18.5, .5\n    end\n    if a.popped(\"MID\") and a.popped(\"SW\") and a.popped(\"NW\") then return nil end\n    if a.merged(\"MID\", \"SW\", \"NW\") then\n        -- Final spot once the big add is far enough east, or when you already ran there.\n        local p = TensorCore.mGetPlayer()\n        if a.x(\"MID\") > 2 or (p and p.pos.x > -587 and p.pos.z < -309) then return 16.5, -12.9 end\n        return 10.2, -5.4\n    end\n    if kind == \"tank\" then return -18.5, -.4 end\n    if kind == \"melee\" then return -6.9, -13.8 end\n    return -6.8, 13.8\nend\n-- Mitigation plan (Quantum Mitigations sheet 1.2). Times are combat seconds {from, to, boss}, set from logged pulls so the\n-- effect covers the hit. 14037 = Eminent Grief, 14038 = Devoured Eater.\nlocal GRIEF, EATER = 14037, 14038\nlocal plan = {\n    melee = {{84, 91.8, GRIEF}, {260, 268.3, GRIEF}, {423, 430.8, GRIEF}, {534, 541.5, EATER}},\n    caster = {{38, 44.5, GRIEF}, {139, 144.6, EATER}, {286, 293.6, GRIEF}, {403, 410.5, GRIEF}, {534, 541.5, EATER}},\n    dismantle = {{84, 91.8, GRIEF}, {260, 268.3, GRIEF}, {423, 430.8, GRIEF}},\n    tempera = {{84, 91.8}, {260, 268.3}, {366, 372}, {448, 455}},\n    barrier = {{38, 44.5}, {286.5, 293.6}, {403, 410.5}},\n    reprisal = {{78, 91}, {139, 144.6}, {260, 268.3}, {334, 340}, {423, 430.8}, {534, 541.5}},\n    tankParty = {{38, 44.5}, {139, 144.6}, {260, 268.3}, {366, 372}, {534, 541.5}},\n    tankShield = {{38, 44.5}, {139, 144.6}, {260, 268.3}, {373.5, 380}, {534, 541.5}},\n}\nlocal mainNames = {[23] = \"Troubadour\", [31] = \"Tactician\", [38] = \"Shield Samba\"}\nlocal extraNames = {[31] = \"Dismantle\", [35] = \"Magick Barrier\", [42] = \"Tempera Coat\"}\nfunction C.isPhysRanged(j) return mainNames[j] ~= nil end\nfunction C.mainMit(j)\n    return mainNames[j] or (C.jobKind(j) == \"melee\" and \"Feint\" or \"Addle\")\nend\nfunction C.extraMit(j) return extraNames[j] end\n-- Which column you play: \"tank\", \"melee\", \"caster\", \"extra\" or nil (off, and healers).\n-- By job, a physical ranged takes the column the other DPS does not fill.\nfunction C.mitSlot()\n    local p = TensorCore.mGetPlayer()\n    if not p then return nil end\n    local k = C.jobKind(p.job)\n    if k == \"healer\" then return nil end\n    if k == \"tank\" then return C.mitTank and \"tank\" or nil end\n    if C.mit == 1 then return nil end\n    if C.mit == 3 then return \"melee\" end\n    if C.mit == 4 then return \"caster\" end\n    if C.mit == 5 then return \"extra\" end\n    if k == \"melee\" then return \"melee\" end\n    if not C.isPhysRanged(p.job) then return \"caster\" end\n    for _, e in ipairs(C.players()) do\n        if e.id ~= p.id and e.job and e.job > 0 then\n            if C.jobKind(e.job) == \"melee\" then return \"caster\" end\n            if C.isPhysRanged(e.job) and e.id < p.id then return \"caster\" end\n        end\n    end\n    return \"melee\"\nend\n-- kind: \"main\" (Feint, Addle or the physical ranged party mitigation) or a plan name above. boss: only when aimed at that boss.\nfunction C.mitDue(kind, boss)\n    local now = tonumber(TensorReactions_CurrentCombatTimer) or 0\n    local function due(list)\n        for _, w in ipairs(list or {}) do\n            if now >= w[1] and now <= w[2] and (boss == nil or w[3] == boss) then return true end\n        end\n        return false\n    end\n    if kind == \"main\" then\n        if not (due(plan.melee) or due(plan.caster)) then return false end\n    elseif not due(plan[kind]) then\n        return false\n    end\n    local p = TensorCore.mGetPlayer()\n    if not p or not p.alive then return false end\n    local slot = C.mitSlot()\n    if slot == nil then return false end\n    if kind == \"main\" then return (slot == \"melee\" or slot == \"caster\") and due(plan[slot]) end\n    if kind == \"reprisal\" or kind == \"tankParty\" or kind == \"tankShield\" then return slot == \"tank\" end\n    return slot ~= \"tank\"\nend\nQ40RoleConfig = C\nself.used = true",
						conditions = 
						{
							
							{
								"36b18daf-abd7-bcd3-b4d9-3f7572a31bae",
								true,
							},
							
							{
								"dcdde4fe-189b-1a62-b14d-12aa3f07ced2",
								true,
							},
						},
						name = "Load role setting",
						uuid = "51b72f59-6d5b-13f2-8292-7deda587d2b2",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "36b18daf-abd7-bcd3-b4d9-3f7572a31bae",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig == nil or Q40RoleConfig.mitDue == nil",
						dequeueIfLuaFalse = true,
						name = "Roles not loaded",
						uuid = "dcdde4fe-189b-1a62-b14d-12aa3f07ced2",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Bounds - role setup",
			throttleTime = 1000,
			timeout = 1,
			uuid = "a10d3140-b4e5-677c-b31e-d8186e836595",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local C = Q40RoleConfig\nlocal p = TensorCore.mGetPlayer()\nlocal job = C.jobKind(p.job)\nif GUI:Begin(\"Q40 - Spots and strategy\", true, GUI.WindowFlags_AlwaysAutoResize) then\n    GUI:PushItemWidth(240)\n    if job == \"melee\" or job == \"ranged\" then\n        GUI:Text(\"DPS spot\")\n        local v = GUI:Combo(\"##Q40_dps_spot\", C.dps, {\"By job\", \"Melee spot\", \"Ranged spot\"}, 3)\n        if v ~= C.dps and (v == 1 or v == 2 or v == 3) then C.dps = v; C.save() end\n        if C.kind(p.job) == \"melee\" then GUI:Text(\"Bounds: north / east, tower NE\") else GUI:Text(\"Bounds: south / west, tower SW\") end\n        local same = 0\n        for _, e in ipairs(C.players()) do\n            if e.id ~= p.id and C.jobKind(e.job) == job then same = same + 1 end\n        end\n        if same > 0 then GUI:Text(\"Two \" .. job .. \" DPS: agree who takes which spot.\") end\n        GUI:Separator()\n    else\n        local _, pair = C.roles()\n        if pair then\n            table.sort(pair, function(l, r) return l.id < r.id end)\n            GUI:Text(\"Melee spot\")\n            local at = 1\n            for i = 1, 2 do if pair[i].id == C.meleeID then at = i + 1 end end\n            local v = GUI:Combo(\"##Q40_melee_spot\", at, {\"Not set\", tostring(pair[1].name), tostring(pair[2].name)}, 3)\n            if v ~= at and (v == 1 or v == 2 or v == 3) then C.meleeID = v > 1 and pair[v - 1].id or nil end\n            GUI:Separator()\n        end\n    end\n    GUI:Text(\"Fevered Flame\")\n    local f = GUI:Combo(\"##Q40_flame\", C.flame, {\"Off\", \"1 merge\", \"2 merge\", \"3 merge (healer east)\", \"3 merge (ranged east)\"}, 5)\n    if f ~= C.flame and (f == 1 or f == 2 or f == 3 or f == 4 or f == 5) then C.flame = f; C.save() end\n    local t = C.flameTags(C.kind(p.job))\n    if t then GUI:Text(\"You: \" .. t[1]) end\n    if job == \"tank\" then\n        GUI:Separator()\n        GUI:Text(\"Mitigation\")\n        local at = C.mitTank and 2 or 1\n        local v = GUI:Combo(\"##Q40_mit_tank\", at, {\"Off\", \"Tank\"}, 2)\n        if v ~= at and (v == 1 or v == 2) then C.mitTank = v == 2; C.save() end\n        if C.mitTank then GUI:Text(\"You: Reprisal and party mitigation\") end\n    elseif job ~= \"healer\" then\n        GUI:Separator()\n        GUI:Text(\"Mitigation\")\n        local v = GUI:Combo(\"##Q40_mit\", C.mit, {\"Off\", \"By job\", \"Melee\", \"Caster / phys ranged\", \"Extra only\"}, 5)\n        if v ~= C.mit and (v == 1 or v == 2 or v == 3 or v == 4 or v == 5) then C.mit = v; C.save() end\n        local slot, extra = C.mitSlot(), C.extraMit(p.job)\n        if slot == \"melee\" then GUI:Text(\"You: \" .. C.mainMit(p.job) .. \" on Spinelash 1-3, Unholy Darkness 3\")\n        elseif slot == \"caster\" then GUI:Text(\"You: \" .. C.mainMit(p.job) .. \" on Abyssal Sun 1-2, Unholy Darkness 1 and 3, Searing Chains 2\") end\n        if slot and extra then GUI:Text(\"Extra: \" .. extra)\n        elseif slot == \"extra\" then GUI:Text(\"Your job has no extra mitigation.\") end\n    end\n    GUI:PopItemWidth()\nend\nGUI:End()\nself.used = true",
						conditions = 
						{
							
							{
								"2bba7528-428f-3433-91a1-67b81977eb24",
								true,
							},
							
							{
								"a1e5ce62-ab44-bb7a-8f20-59bf35e654c6",
								true,
							},
							
							{
								"63d48880-000a-d46c-82d1-a52071fdf582",
								true,
							},
						},
						name = "Draw spot picker",
						uuid = "37d37a4a-7275-2a13-8972-2ef36200365b",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "2bba7528-428f-3433-91a1-67b81977eb24",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						dequeueIfLuaFalse = true,
						inCombatType = 2,
						name = "Out of combat",
						uuid = "a1e5ce62-ab44-bb7a-8f20-59bf35e654c6",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return Q40RoleConfig ~= nil and Q40RoleConfig.mitDue ~= nil and TensorCore.mGetPlayer() ~= nil",
						dequeueIfLuaFalse = true,
						name = "Roles loaded",
						uuid = "63d48880-000a-d46c-82d1-a52071fdf582",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 13,
			name = "[Quantum40] Spots and strategy window",
			uuid = "a02927f4-1c87-5eea-870c-34e58c120e05",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Bounds 1: West/East = tank+ranged W, healer+melee E. North/South = tank+melee N, healer+ranged S.\n-- Bounds 3: West/East = tank+healer W, melee+ranged E. North/South as Bounds 1.\n-- Bounds 2 and 4 (single ring): everyone goes out on the side where the last crystal lands (s.side).\n-- OUT goes outside the ring (11y), IN splits a little around the middle (3y).\nlocal s = data.q40bounds\nlocal g = data.q40boundsSplit\nlocal p = TensorCore.mGetPlayer()\nlocal active = s and s.resolvedAt == nil and s.axis ~= nil and Now() - s.at < 13000 and p and p.alive\nif active then\n    if s.side then active = s.mode == \"OUT\" else active = s.n == 1 or s.n == 3 end\nend\nif not active then\n    if g then\n        if g.arrow then Argus.deleteTimedShape(g.arrow) end\n        if g.circle then Argus.deleteTimedShape(g.circle) end\n        data.q40boundsSplit = nil\n    end\n    self.used = true\n    return\nend\nif not g then g = {}; data.q40boundsSplit = g end\nlocal kind = Q40RoleConfig.kind(p.job)\nlocal out = s.mode == \"IN\" and 3 or 11\nlocal x, z = -600, -300\nif s.side == \"NORTH\" then z = z - out\nelseif s.side == \"SOUTH\" then z = z + out\nelseif s.side == \"WEST\" then x = x - out\nelseif s.side == \"EAST\" then x = x + out\nelseif s.axis == \"NS\" then\n    z = z + ((kind == \"tank\" or kind == \"melee\") and -out or out)\nelse\n    local westPartner = s.n == 3 and \"healer\" or \"ranged\"\n    x = x + ((kind == \"tank\" or kind == westPartner) and -out or out)\nend\nlocal ms = math.max(100, 13000 - (Now() - s.at))\nlocal f = Argus2.RenderFlags.FLAG_RENDER_UI\nlocal drawer = TensorCore.getCachedFlatDrawer(0x4433FF33, 0x6633FF33, 0x8833FF33, 0xFF33FF33, 2, 1, f)\nlocal pos = {x = x, y = p.pos.y, z = z}\nif not g.circle then g.circle = drawer:addTimedCircle(ms, x, p.pos.y, z, 1, 0, false, true, f) end\nlocal d = TensorCore.getDistance2d(p.pos, pos)\nif d > 1 then\n    local h, len = TensorCore.getHeadingToTarget(p.pos, pos), math.max(.1, d - 1)\n    if g.arrow then drawer:updateTimedArrow(g.arrow, ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f)\n    else g.arrow = drawer:addTimedArrow(ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f) end\nelseif g.arrow then\n    Argus.deleteTimedShape(g.arrow)\n    g.arrow = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"e3cdb19b-d044-afe0-b714-80ccedb10e48",
								true,
							},
							
							{
								"17569fe5-0a24-0b45-9409-d7fe730c69a5",
								true,
							},
						},
						name = "Draw role split arrow",
						uuid = "a2bc03e6-aea2-7d77-8ae2-e8d879371b85",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "e3cdb19b-d044-afe0-b714-80ccedb10e48",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if Q40RoleConfig == nil then return false end\nif data.q40boundsSplit ~= nil then return true end\nlocal s = data.q40bounds\nif s == nil or s.resolvedAt ~= nil or s.axis == nil or Now() - s.at >= 13000 then return false end\nif s.side ~= nil then return s.mode == \"OUT\" end\nreturn s.n == 1 or s.n == 3",
						dequeueIfLuaFalse = true,
						name = "Split window",
						uuid = "17569fe5-0a24-0b45-9409-d7fe730c69a5",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Bounds - role split arrow",
			throttleTime = 100,
			timeout = 1,
			uuid = "7ae2e5ea-d21f-8269-8c0d-d8434ae694b3",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- The third Bounds pull has landed: everyone leaves for the chain waymarks.\ndata.q40sprintSaid = true\nlocal p = TensorCore.mGetPlayer()\nif p and p.alive then TensorCore.addAlertText(2500, \"SPRINT\", 1, 2, true, 75) end\nself.used = true",
						conditions = 
						{
							{
								"8c1dfe85-7176-5f08-a028-c2960ef1e38c",
								true,
							},
							{
								"f6babc4c-209f-5078-baaf-71ae8d812378",
								true,
							},
						},
						name = "Bounds 3 - Sprint callout",
						uuid = "3b318bed-c9d5-5866-8b88-dcd3579e396d",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "8c1dfe85-7176-5f08-a028-c2960ef1e38c",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local b = data.q40bounds\nif not b or b.n ~= 3 or data.q40sprintSaid then return false end\nlocal e = Now() - b.at\nreturn e >= 3700 and e < 6000",
						dequeueIfLuaFalse = true,
						name = "Third Bounds pull landed",
						uuid = "f6babc4c-209f-5078-baaf-71ae8d812378",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Bounds 3 - Sprint callout",
			throttleTime = 100,
			timeout = 1,
			uuid = "38d2e5f8-3344-5c96-abcf-1a7c005dcd17",
			version = 2.1,
		},
	},
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- 648 is Rehabilitation, the 30 second status the potion gives.\ndata.q40flamePotionAt = Now()\nTensorCore.addAlertText(2500, \"USE PILGRIM'S POTION\", 1, 2, true, 75)\nself.used = true",
						conditions = 
						{
							{
								"c5b9ce91-197a-5c80-8124-d5881860ef7a",
								true,
							},
							{
								"9ed782b9-0691-501a-ab80-db7e65278270",
								true,
							},
						},
						name = "Fevered Flame - Pilgrim's Potion reminder",
						uuid = "0998fe6b-496a-51dd-898b-ad9ff3dab6bf",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "c5b9ce91-197a-5c80-8124-d5881860ef7a",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local t = tonumber(TensorReactions_CurrentCombatTimer) or 0\nif t < 360 or t > 388 then return false end\nif data.q40flamePotionAt and Now() - data.q40flamePotionAt < 10000 then return false end\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.alive == true and TensorCore.getBuff(p, 648) == nil",
						dequeueIfLuaFalse = true,
						name = "Fevered Flame without potion",
						uuid = "9ed782b9-0691-501a-ab80-db7e65278270",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Fevered Flame - Pilgrim's Potion reminder",
			throttleTime = 200,
			timeout = 1,
			uuid = "d4e32313-4faa-5d5e-bdcd-4886a9ca24c8",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- 648 is Rehabilitation, the 30 second status the potion gives.\ndata.q40bleedPotionAt = Now()\nTensorCore.addAlertText(2500, \"USE PILGRIM'S POTION\", 1, 2, true, 75)\nself.used = true",
						conditions = 
						{
							
							{
								"2cc8720c-9e78-4c46-a93e-aad7b6d880b5",
								true,
							},
							
							{
								"6fb4180c-542a-4926-9a99-f6271de878e6",
								true,
							},
						},
						name = "Unholy Darkness - Pilgrim's Potion reminder",
						uuid = "6926670e-6c46-4c3a-b4c3-3df2dcdbc316",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "2cc8720c-9e78-4c46-a93e-aad7b6d880b5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- Unholy Darkness hits at about 145 seconds, during the Arcane Fonts, and leaves Bleeding (2088) for 15 seconds.\nlocal t = tonumber(TensorReactions_CurrentCombatTimer) or 0\nif t < 142 or t > 166 then return false end\nif data.q40bleedPotionAt and Now() - data.q40bleedPotionAt < 5000 then return false end\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.alive == true and TensorCore.getBuff(p, 2088) ~= nil and TensorCore.getBuff(p, 648) == nil",
						dequeueIfLuaFalse = true,
						name = "Unholy Darkness bleed without potion",
						uuid = "6fb4180c-542a-4926-9a99-f6271de878e6",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Unholy Darkness - Pilgrim's Potion reminder",
			throttleTime = 200,
			timeout = 1,
			uuid = "af7714da-70ce-47bf-85af-70b9da67a778",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Set by the condition: gap in percent and the debuff that hits the boss with more HP (Light = Eminent Grief, Dark = Devoured Eater).\nlocal g = data.q40hpGap\nif not g then self.used = true return end\ndata.q40hpGapAt = Now()\nlocal p = TensorCore.mGetPlayer()\nlocal has = p and TensorCore.getBuff(p, g.color == \"LIGHT\" and 4560 or 4559) ~= nil\nTensorCore.addAlertText(4000, string.format(\"HP GAP %.0f%% - %s %s\", g.pct, has and \"STAY\" or \"SWITCH TO\", g.color), 1, 2, true, 75)\nself.used = true",
						conditions = 
						{
							
							{
								"587c9643-ce60-4a4a-87ca-a1de9b98a128",
								true,
							},
							
							{
								"847df7be-97eb-4495-851e-a4354007b646",
								true,
							},
						},
						name = "Boss HP gap over 8%",
						uuid = "abcc31b2-c925-4d69-a462-a1e5f97ddabc",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "587c9643-ce60-4a4a-87ca-a1de9b98a128",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- True while the two bosses are more than 8% HP apart, at most once per 8 seconds.\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.incombat then return false end\nif data.q40hpGapAt and Now() - data.q40hpGapAt < 8000 then return false end\nlocal function pct(id)\n    for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = id}) or {}) do\n        if e.alive and e.hp and e.hp.max > 0 then return e.hp.current / e.hp.max * 100 end\n    end\nend\nlocal grief, eater = pct(14037), pct(14038)\nif not grief or not eater then return false end\nlocal gap = math.abs(grief - eater)\nif gap <= 8 then return false end\ndata.q40hpGap = {pct = gap, color = grief > eater and \"LIGHT\" or \"DARK\"}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Bosses more than 8% apart",
						uuid = "847df7be-97eb-4495-851e-a4354007b646",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Boss HP gap over 8%",
			throttleTime = 500,
			timeout = 1,
			uuid = "a3a2d642-02fa-41e9-a7f7-b357901b6bd4",
			version = 2.1,
		},
	},
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Shackles are being cast; the spots show once that cast is done, 5 seconds before Hellish Earth starts.\nif Q40RoleConfig == nil then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal k = Q40RoleConfig.roles()[p.id] or Q40RoleConfig.kind(p.job)\nlocal spots = {tank = {-618.5, -286.5, \"BACK LEFT CORNER\"}, melee = {-582, -313.5, \"FRONT RIGHT CORNER\"}, ranged = {-618, -313.5, \"FRONT LEFT CORNER\"}, healer = {-600, -286.5, \"SOUTH\"}}\nlocal s = spots[k]\nif s then\n    local at = Now() + eventArgs.channelTimeMax * 1000\n    data.q40roleSpot = {kind = \"hellish\", role = k, x = s[1], z = s[2], text = \"HELLISH EARTH - \" .. s[3], showAt = at, expires = at + 12000}\nend\nself.used = true",
						conditions = 
						{
							{
								"99cc1d17-cae1-5fd5-89de-27e6709aa9dc",
								true,
							},
							{
								"4bda28c3-7228-5585-9302-1f4eef43f7e3",
								true,
							},
						},
						name = "Hellish Earth - role spot",
						uuid = "911544b1-454e-5202-9f58-7b0117013541",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "99cc1d17-cae1-5fd5-89de-27e6709aa9dc",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Shackles of Greater Sanctity",
						spellIDList = 
						{
							44801,
						},
						uuid = "4bda28c3-7228-5585-9302-1f4eef43f7e3",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			eventType = 3,
			name = "[Quantum40] Hellish Earth - role spot",
			timeout = 1,
			uuid = "a1f40c23-d70c-5d26-b77e-11299063906d",
			version = 2.1,
		},
	},
	{
		data = 
		{
			actions = 
			{
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s, now = data.q40roleSpot, Now()\nlocal p = TensorCore.mGetPlayer()\nif not s then\n    -- Light/dark stacks after the third Bounds: tank+melee in front, healer+ranged behind.\n    local pair = data.q40pairCircle\n    if not p or not pair or not Q40RoleConfig then self.used = true return end\n    local k = Q40RoleConfig.roles()[p.id] or Q40RoleConfig.kind(p.job)\n    s = {kind = \"stack\", x = -600, z = (k == \"tank\" or k == \"melee\") and -306 or -299, showAt = now, expires = pair.expires}\n    data.q40roleSpot = s\nend\nlocal stop = s.expires\n-- The tank is taken from the corner a second before the pull reaches the others.\nif s.kind == \"hellish\" and data.q40pullDeadline then stop = math.min(stop, data.q40pullDeadline - (s.role == \"tank\" and 1000 or 0)) end\nif now >= stop or not p or not p.alive then\n    if s.arrow then Argus.deleteTimedShape(s.arrow) end\n    if s.circle then Argus.deleteTimedShape(s.circle) end\n    s.arrow, s.circle = nil, nil\n    if now >= stop then data.q40roleSpot = nil end\n    self.used = true\n    return\nend\nif s.text then\n    TensorCore.addAlertText(4000, s.text, 1, 2, true, 75)\n    s.text = nil\nend\nlocal ms = math.max(100, stop - now)\nlocal f = Argus2.RenderFlags.FLAG_RENDER_UI\nlocal drawer = TensorCore.getCachedFlatDrawer(0x4433FF33, 0x6633FF33, 0x8833FF33, 0xFF33FF33, 2, 1, f)\nif not s.circle then s.circle = drawer:addTimedCircle(ms, s.x, p.pos.y, s.z, 1, 0, false, true, f) end\nlocal pos = {x = s.x, y = p.pos.y, z = s.z}\nlocal d = TensorCore.getDistance2d(p.pos, pos)\nif d > .8 then\n    local h, len = TensorCore.getHeadingToTarget(p.pos, pos), math.max(.1, d - 1)\n    if s.arrow then drawer:updateTimedArrow(s.arrow, ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f)\n    else s.arrow = drawer:addTimedArrow(ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f) end\nelseif s.arrow then\n    Argus.deleteTimedShape(s.arrow)\n    s.arrow = nil\nend\nself.used = true",
						conditions = 
						{
							{
								"b8572514-8ba1-5177-af60-419f69c7f1ea",
								true,
							},
							{
								"1d51898e-8fae-587f-8fa5-3a2f192798a7",
								true,
							},
						},
						name = "Role spot - circle and arrow",
						uuid = "67cc3fe2-b5f6-5562-a741-fafe04db8d9a",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "b8572514-8ba1-5177-af60-419f69c7f1ea",
						version = 5,
					},
				},
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if data.q40roleSpot ~= nil then return Now() >= data.q40roleSpot.showAt end\nlocal b, pair = data.q40bounds, data.q40pairCircle\nreturn Q40RoleConfig ~= nil and b ~= nil and b.n == 3 and pair ~= nil and Now() < pair.expires",
						dequeueIfLuaFalse = true,
						name = "Hellish Earth or final stacks",
						uuid = "1d51898e-8fae-587f-8fa5-3a2f192798a7",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Role spot - circle and arrow",
			throttleTime = 100,
			timeout = 1,
			uuid = "6dfed017-2e03-5657-a61c-51f36f44ef32",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Light/dark stacks in the crystal safe spot: tank+melee in front (nearer the boss), healer+ranged behind.\nlocal b, s, g = data.q40bounds, data.quantum40_scourging, data.q40pairSpot\nlocal p = TensorCore.mGetPlayer()\nlocal pair = data.q40pairCircle\nlocal hit = b and pair and pair.expires > b.at + 20000 and Now() >= pair.expires\nlocal active = b and b.n == 2 and b.resolvedAt and not hit and Now() - b.at < 26000 and s and s.safe and p and p.alive\nif not active then\n    if g then\n        if g.arrow then Argus.deleteTimedShape(g.arrow) end\n        if g.circle then Argus.deleteTimedShape(g.circle) end\n        data.q40pairSpot = nil\n    end\n    if b and (hit or Now() - b.at >= 26000) then b.pairDone = true end\n    self.used = true\n    return\nend\nif not g then\n    g = {}\n    data.q40pairSpot = g\n    -- This spot replaces the shared safe spot circle and arrow.\n    for _, h in ipairs(s.handles or {}) do Argus.deleteTimedShape(h) end\n    s.handles = {}\nend\nlocal kind = Q40RoleConfig.kind(p.job)\nlocal front = kind == \"tank\" or kind == \"melee\"\nlocal x, z = s.safe.x, nil\nif s.safe.z < -300 then z = front and -313.8 or -310.2 else z = front and -289.7 or -286.2 end\nlocal ms = math.max(100, 26000 - (Now() - b.at))\nlocal f = Argus2.RenderFlags.FLAG_RENDER_UI\nlocal drawer = TensorCore.getCachedFlatDrawer(0x4433FF33, 0x6633FF33, 0x8833FF33, 0xFF33FF33, 2, 1, f)\nlocal pos = {x = x, y = p.pos.y, z = z}\nif not g.circle then\n    g.circle = drawer:addTimedCircle(ms, x, p.pos.y, z, 1, 0, false, true, f)\n    TensorCore.addAlertText(3500, front and \"SAFE SPOT - FRONT\" or \"SAFE SPOT - BACK\", 1, 2, true, 75)\nend\nlocal d = TensorCore.getDistance2d(p.pos, pos)\nif d > .8 then\n    local h, len = TensorCore.getHeadingToTarget(p.pos, pos), math.max(.1, d - 1)\n    if g.arrow then drawer:updateTimedArrow(g.arrow, ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f)\n    else g.arrow = drawer:addTimedArrow(ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f) end\nelseif g.arrow then\n    Argus.deleteTimedShape(g.arrow)\n    g.arrow = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"6c3e18d5-6034-2dfc-9072-eed053692e0f",
								true,
							},
							
							{
								"fbfd4247-8295-f50e-a696-639c45fc3e77",
								true,
							},
						},
						name = "Draw front or back spot",
						uuid = "c6f17acb-ed91-24e1-81d1-a7e807f82ce5",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "6c3e18d5-6034-2dfc-9072-eed053692e0f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if Q40RoleConfig == nil then return false end\nif data.q40pairSpot ~= nil then return true end\nlocal b, s = data.q40bounds, data.quantum40_scourging\nreturn b ~= nil and b.n == 2 and b.resolvedAt ~= nil and not b.pairDone and Now() - b.at < 26000\n    and s ~= nil and s.mode == \"NS\" and s.safe ~= nil and s.safeShown == true",
						dequeueIfLuaFalse = true,
						name = "Second Bounds safe spot",
						uuid = "fbfd4247-8295-f50e-a696-639c45fc3e77",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Bounds 2 - front or back stack spot",
			throttleTime = 100,
			timeout = 1,
			uuid = "7e92a4eb-2288-1b83-bb46-6d56204b9c41",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local into = eventArgs.targetID\nif (not into or into == 0) and eventArgs.hitTargets then into = eventArgs.hitTargets[1] end\nif into and into ~= eventArgs.entityID then\n    local m = data.q40flameFused or {}\n    data.q40flameFused = m\n    m[eventArgs.entityID] = into\nend\nself.used = true",
						conditions = 
						{
							
							{
								"380c680d-f015-25be-90c7-f33af88f44af",
								true,
							},
							
							{
								"9885dc6f-8efd-726f-afb6-b11d70388e89",
								true,
							},
						},
						name = "Record which add absorbed this one",
						uuid = "72256d42-243d-c797-bcee-32bb48760956",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "380c680d-f015-25be-90c7-f33af88f44af",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID == 44172",
						dequeueIfLuaFalse = true,
						name = "Fuse",
						uuid = "9885dc6f-8efd-726f-afb6-b11d70388e89",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			eventType = 2,
			name = "[Quantum40] Fevered Flame - merged adds",
			timeout = 1,
			uuid = "4f77ee6b-c82e-7032-a1bc-587ea4d1419e",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Chosen merge strategy (Q40RoleConfig.flame): yellow circles on your adds until tagged, green spot and arrow for where to stand.\nlocal C, now, at = Q40RoleConfig, Now(), data.q40flamebornAt\nlocal s = data.q40flame\nlocal p = TensorCore.mGetPlayer()\nlocal function drop(key)\n    if s and s[key] then Argus.deleteTimedShape(s[key]); s[key] = nil end\nend\nlocal function finish()\n    if s then\n        drop(\"circle\"); drop(\"arrow\")\n        for k, h in pairs(s.marks) do Argus.deleteTimedShape(h); s.marks[k] = nil end\n        s.done = true\n    end\n    if at == nil then data.q40flame = nil end\n    self.used = true\nend\nif not at or not C or not C.flameSpot or C.flame == 1 or now - at >= 45000 or not p or not p.alive or (s and s.at ~= at) then\n    finish()\n    if s and at and s.at ~= at then data.q40flame = nil end\n    return\nend\nif not s then\n    local ids, n = {}, 0\n    for id, e in pairs(TensorCore.entityList(\"contentid=14041\") or {}) do\n        local x, z = e.pos.x + 600, e.pos.z + 300\n        local corner = \"MID\"\n        if math.abs(x) > 5 then corner = (z < 0 and \"N\" or \"S\") .. (x < 0 and \"W\" or \"E\") end\n        if not ids[corner] then ids[corner] = e.id; n = n + 1 end\n    end\n    if n < 5 then self.used = true; return end\n    s = {at = at, ids = ids, marks = {}, popped = {}}\n    data.q40flame = s\n    data.q40flameFused = nil\n    data.q40flameTethers = nil\nend\nlocal fused, tethers = data.q40flameFused or {}, data.q40flameTethers or {}\nlocal function root(corner)\n    local id = s.ids[corner]\n    for _ = 1, 5 do if not fused[id] then break end; id = fused[id] end\n    return id\nend\nlocal seen = {}\nlocal function add(corner)\n    local id = root(corner)\n    if seen[id] == nil then seen[id] = TensorCore.mGetEntity(id) or false end\n    return seen[id] or nil, id\nend\nlocal a = {}\nfunction a.popped(corner)\n    local e, id = add(corner)\n    if s.popped[id] then return true end\n    local cast = e and e.castinginfo\n    if not e or not e.alive or (cast and cast.channelingid == 44171) then s.popped[id] = true; return true end\n    return false\nend\nfunction a.merged(first, ...)\n    local id = root(first)\n    for _, corner in ipairs({...}) do if root(corner) ~= id then return false end end\n    return true\nend\nfunction a.mine(corner) return tethers[root(corner)] == p.id end\nfunction a.x(corner) local e = add(corner); return e and e.pos.x + 600 or 0 end\nfunction a.z(corner) local e = add(corner); return e and e.pos.z + 300 or 0 end\nlocal kind = C.kind(p.job)\nlocal x, z = C.flameSpot(kind, a)\nif not x then finish(); return end\nlocal ms = math.max(100, 45000 - (now - at))\nlocal f = Argus2.RenderFlags.FLAG_RENDER_UI\nlocal yellow = TensorCore.getCachedFlatDrawer(0x2233FFFF, 0x4433FFFF, 0x6633FFFF, 0xFF33FFFF, 2, 1, f)\nlocal tags = C.flameTags(kind)\nfor i = 2, #tags do\n    local corner = tags[i]\n    local id = s.ids[corner]\n    local open = tethers[id] == nil and fused[id] == nil and not a.popped(corner)\n    if open and not s.marks[id] then s.marks[id] = yellow:addTimedCircleOnEnt(ms, id, 2, 0, false, true, f)\n    elseif not open and s.marks[id] then Argus.deleteTimedShape(s.marks[id]); s.marks[id] = nil end\nend\nlocal green = TensorCore.getCachedFlatDrawer(0x4433FF33, 0x6633FF33, 0x8833FF33, 0xFF33FF33, 2, 1, f)\nlocal pos = {x = x - 600, y = p.pos.y, z = z - 300}\nif s.x ~= x or s.z ~= z then drop(\"circle\"); s.x = x; s.z = z end\nif not s.circle then s.circle = green:addTimedCircle(ms, pos.x, pos.y, pos.z, 1, 0, false, true, f) end\nlocal d = TensorCore.getDistance2d(p.pos, pos)\nif d > 1 then\n    local h, len = TensorCore.getHeadingToTarget(p.pos, pos), math.max(.1, d - 1)\n    if s.arrow then green:updateTimedArrow(s.arrow, ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f)\n    else s.arrow = green:addTimedArrow(ms, p.pos.x, p.pos.y, p.pos.z, h, len, .65, 1, 1.3, 0, false, f) end\nelse drop(\"arrow\") end\nself.used = true",
						conditions = 
						{
							
							{
								"05069633-9d9b-7544-bdd6-e40d4f438ce6",
								true,
							},
							
							{
								"42d5520a-1a28-6851-a00d-bf1e34248cac",
								true,
							},
						},
						name = "Add circles and kite spot",
						uuid = "3bc63d09-7a59-f200-b2f7-b455d3cea402",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "05069633-9d9b-7544-bdd6-e40d4f438ce6",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s = data.q40flame\nif s ~= nil and not s.done then return true end\nlocal C, at = Q40RoleConfig, data.q40flamebornAt\nif at == nil or C == nil or C.flameSpot == nil or C.flame == 1 or Now() - at >= 45000 then return false end\nreturn s == nil or s.at ~= at",
						dequeueIfLuaFalse = true,
						name = "Fevered Flame window",
						uuid = "42d5520a-1a28-6851-a00d-bf1e34248cac",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Guidance",
			name = "[Quantum40] Fevered Flame - merge guidance",
			throttleTime = 100,
			timeout = 1,
			uuid = "9010ea55-01a9-0d10-a433-c8ee54b42cb0",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "Chains",
			uuid = "f95ee7bd-7a7b-ff17-b2bf-fb80bb28d378",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or eventArgs.entityID~=p.id then self.used=true return end\nlocal old=data.q40chain;if old then if old.arrow then Argus.deleteTimedShape(old.arrow) end;if old.circle then Argus.deleteTimedShape(old.circle) end end\ndata.q40chain={x=-600,z=-300,expires=Now()+5000,stage='middle'}\nTensorCore.addAlertText(3500,'MIDDLE FOR CHAINS - REFRESH VENGEANCE',.9,2,true)\nself.used=true",
						conditions = 
						{
							
							{
								"613d56d5-6b87-8b4b-922b-0580f48a9cf4",
								true,
							},
							
							{
								"b30a4df3-01e8-8280-81ef-adc7c5a125c1",
								true,
							},
						},
						name = "[Quantum40] Chains - gather middle",
						uuid = "cd19fa79-c9f7-a57a-bac3-5a3de973c35d",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "613d56d5-6b87-8b4b-922b-0580f48a9cf4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventMarkerID = 97,
						uuid = "b30a4df3-01e8-8280-81ef-adc7c5a125c1",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Chains",
			eventType = 4,
			name = "[Quantum40] Chains - gather middle",
			timeout = 1,
			uuid = "07c10674-ecbb-f005-8c22-fab72485130b",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or (eventArgs.sourceEntityID~=p.id and eventArgs.newTargetID~=p.id and eventArgs.oldTargetID~=p.id) then self.used=true return end\nif not Q40RoleConfig then return end\nlocal old=data.q40chain;if old then if old.arrow then Argus.deleteTimedShape(old.arrow) end;if old.circle then Argus.deleteTimedShape(old.circle) end end\ndata.q40chain=nil\nif eventArgs.newTetherID==9 and p.alive then\n local k=Q40RoleConfig.kind(p.job);local marker,label\n if k=='tank' then marker=4;label='D'\n elseif k=='healer' then marker=3;label='C'\n elseif k=='melee' then marker=1;label='A'\n else marker=2;label='B' end\n local x,y,z,active=Argus.getWaymarkInfo(marker)\n if active then data.q40chain={x=x,z=z,y=y,expires=Now()+12000,stage='break'} end\n TensorCore.addAlertText(4500,'BREAK CHAIN - WAYMARK '..label,1,2,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"cc05f4f3-26fa-0b22-8d81-247d0f37f06a",
								true,
							},
							
							{
								"56c28ade-a287-e017-8574-13dd78884e8f",
								true,
							},
						},
						name = "[Quantum40] Chains - assigned waymark",
						uuid = "9d593be5-99f0-e45c-b9cb-d20cd6b18f9b",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "cc05f4f3-26fa-0b22-8d81-247d0f37f06a",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.newTetherID==9 or eventArgs.oldTetherID==9",
						dequeueIfLuaFalse = true,
						name = "Searing chain change",
						uuid = "56c28ade-a287-e017-8574-13dd78884e8f",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Chains",
			eventType = 15,
			name = "[Quantum40] Chains - assigned waymark",
			timeout = 1,
			uuid = "548bd0b9-5e96-f109-9059-dab6cfca1a9b",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- The chains attach about 4 seconds after this marker; Sprint goes off about 1 second before that.\nlocal p = TensorCore.mGetPlayer()\nif p and p.alive and eventArgs.entityID == p.id then\n    data.q40chainSprintFrom = Now() + 2800\n    data.q40chainSprint = Now() + 8000\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ef7c6c5f-269d-4fe0-873e-75b2d2ff6347",
								true,
							},
							
							{
								"3a2e7e8e-e4b9-477a-89c6-aa2741b36063",
								true,
							},
						},
						name = "[Quantum40] Chains - Sprint timer",
						uuid = "f9d01aa2-c039-42c2-86e3-76c725e34f63",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "ef7c6c5f-269d-4fe0-873e-75b2d2ff6347",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventMarkerID = 97,
						uuid = "3a2e7e8e-e4b9-477a-89c6-aa2741b36063",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Chains",
			eventType = 4,
			name = "[Quantum40] Chains - Sprint timer",
			timeout = 1,
			uuid = "512af89d-39fe-4de7-9a76-510203be1652",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = TensorCore.mGetPlayer()\nif p and (eventArgs.sourceEntityID == p.id or eventArgs.newTargetID == p.id or eventArgs.oldTargetID == p.id) then\n    if eventArgs.newTetherID == 9 and p.alive then data.q40chainSprint = Now() + 4000 else data.q40chainSprint = nil end\n    data.q40chainSprintFrom = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"9277de57-c258-400f-a405-7b31a3acf451",
								true,
							},
							
							{
								"31941ac2-8d12-48e3-810c-c9e4fd0d0b5a",
								true,
							},
						},
						name = "[Quantum40] Chains - Sprint arm",
						uuid = "5acff92b-eedd-4187-87d2-8d84edb2a098",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "9277de57-c258-400f-a405-7b31a3acf451",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.newTetherID==9 or eventArgs.oldTetherID==9",
						dequeueIfLuaFalse = true,
						name = "Searing chain change",
						uuid = "31941ac2-8d12-48e3-810c-c9e4fd0d0b5a",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Chains",
			eventType = 15,
			name = "[Quantum40] Chains - Sprint arm",
			timeout = 1,
			uuid = "c1c32999-adfa-4cf2-83af-143696e0d51d",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 3,
						conditions = 
						{
							
							{
								"e29fe8d2-e79d-4177-8c8b-b1f261a08255",
								true,
							},
							
							{
								"09e6af4a-d2c2-43b5-8355-a40360ec15ec",
								true,
							},
							
							{
								"8b46013b-1f90-402b-b335-ecad61be8d1b",
								true,
							},
							
							{
								"064b9366-03cf-4d34-9899-d7abe62d7b34",
								true,
							},
						},
						ignoreWeaveRules = true,
						uuid = "57e17e00-cff7-4d9c-8fee-3868fccbdc89",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "e29fe8d2-e79d-4177-8c8b-b1f261a08255",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 2,
						hpType = 2,
						hpValue = 1,
						uuid = "09e6af4a-d2c2-43b5-8355-a40360ec15ec",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.q40chainSprint ~= nil and Now() < data.q40chainSprint and Now() >= (data.q40chainSprintFrom or 0)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "8b46013b-1f90-402b-b335-ecad61be8d1b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 0.3,
						actionID = 3,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						uuid = "064b9366-03cf-4d34-9899-d7abe62d7b34",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Chains",
			name = "[Quantum40] Chains - Sprint to waymark",
			throttleTime = 6000,
			timeout = 1,
			uuid = "8b16c444-ebf3-42ba-b829-9e36f2b4f296",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40chain;local p=TensorCore.mGetPlayer()\nif not s then self.used=true return end\nif not p or not p.alive or Now()>=s.expires then\n if s.arrow then Argus.deleteTimedShape(s.arrow) end;if s.circle then Argus.deleteTimedShape(s.circle) end;data.q40chain=nil;self.used=true return\nend\nlocal g=TensorCore.getCachedFlatDrawer(0x2233FF33,0x4433FF33,0x6633FF33,0xFF33FF33,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nlocal dest={x=s.x,y=s.y or p.pos.y,z=s.z};local ms=s.expires-Now();local d=TensorCore.getDistance2d(p.pos,dest)\nif not s.circle then s.circle=g:addTimedCircle(ms,dest.x,dest.y+.05,dest.z,.8,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\nif s.stage=='break' or d>.8 or (s.arrow and Now()<(s.arrowAt or 0)+3000) then\n local h=TensorCore.getHeadingToTarget(p.pos,dest)\n if s.arrow then g:updateTimedArrow(s.arrow,ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)\n else s.arrowAt=Now();s.arrow=g:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,h,math.max(.1,d-1),.65,1,1.3,0,false,Argus2.RenderFlags.FLAG_RENDER_UI) end\nelseif s.arrow then Argus.deleteTimedShape(s.arrow);s.arrow=nil end\ns.px=p.pos.x;s.pz=p.pos.z;self.used=true",
						conditions = 
						{
							
							{
								"baa33146-5d14-2fc0-9d08-4b935130d39e",
								true,
							},
							
							{
								"c0920576-26b5-4e19-b8fa-05d76e62bb4d",
								true,
							},
						},
						name = "[Quantum40] Chains - movement arrow",
						uuid = "93e03566-fc32-6fbe-af07-b179445a818e",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "baa33146-5d14-2fc0-9d08-4b935130d39e",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.q40chain;if not s then return false end\nlocal p=TensorCore.mGetPlayer();if not p or not p.alive or Now()>=s.expires then return true end\nreturn s.px==nil or (p.pos.x-s.px)^2+(p.pos.z-s.pz)^2>.0225",
						dequeueIfLuaFalse = true,
						name = "Chain movement changed",
						uuid = "c0920576-26b5-4e19-b8fa-05d76e62bb4d",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Chains",
			name = "[Quantum40] Chains - movement arrow",
			throttleTime = 100,
			timeout = 1,
			uuid = "9066e9be-e9b2-221c-a326-ad6ae2a35789",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "Quantum40",
			name = "Shackles",
			uuid = "6b6cf082-fc59-3bee-931c-ec34082eca6a",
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
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.targetID);local p=TensorCore.mGetPlayer()\nif not e or not e.alive or not p or p.id==e.id then self.used=true return end\nif not Q40RoleConfig or not Q40RoleConfig.roles then return end\nif not Q40RoleConfig.isMember(e.id) then self.used=true return end\nif data.q40shackle and data.q40shackle.circle then Argus.deleteTimedShape(data.q40shackle.circle) end\nlocal b=TensorCore.getBuff(e,4564);local ms=b and b.duration>0 and b.duration*1000 or 90000\nlocal d=TensorCore.getCachedFlatDrawer(0x2233FFFF,0x3333FFFF,0x4433FFFF,0xFF33FFFF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\ndata.q40shackle={id=e.id,at=Now(),expires=Now()+ms,x=e.pos.x,z=e.pos.z,circle=d:addTimedCircle(ms,e.pos.x,e.pos.y+.15,e.pos.z,21,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI)}\nself.used=true",
						conditions = 
						{
							
							{
								"6bb7852e-1123-9bfb-b3a5-af77fb2c2b61",
								true,
							},
							
							{
								"bcf74953-b965-daf3-ba41-b1ec1f59ddb2",
								true,
							},
						},
						name = "[Quantum40] Shackled Healing - healer danger circle",
						uuid = "65ec74d8-0a3c-2325-a84a-ae1a6476b4aa",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "6bb7852e-1123-9bfb-b3a5-af77fb2c2b61",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventBuffID = 4564,
						spellIDList = 
						{
							44147,
						},
						uuid = "bcf74953-b965-daf3-ba41-b1ec1f59ddb2",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			eventType = 2,
			name = "[Quantum40] Shackled Healing - healer danger circle",
			timeout = 1,
			uuid = "4723ed5c-4759-13b4-9dd9-c1ea0b296a0f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40shackle;local e=s and TensorCore.mGetEntity(s.id);local p=TensorCore.mGetPlayer()\nif not s then self.used=true return end\nif not e or not e.alive or not p or p.id==s.id or Now()>=s.expires or (Now()-s.at>1000 and TensorCore.getBuff(e,4564)==nil) then\n if s.circle then Argus.deleteTimedShape(s.circle) end;data.q40shackle=nil;self.used=true return\nend\nlocal d=TensorCore.getCachedFlatDrawer(0x2233FFFF,0x3333FFFF,0x4433FFFF,0xFF33FFFF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nlocal ms=s.expires-Now()\nif not d:updateTimedCircle(s.circle,ms,e.pos.x,e.pos.y+.15,e.pos.z,21,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) then s.circle=d:addTimedCircle(ms,e.pos.x,e.pos.y+.15,e.pos.z,21,0,false,true,Argus2.RenderFlags.FLAG_RENDER_UI) end\ns.x=e.pos.x;s.z=e.pos.z;self.used=true",
						conditions = 
						{
							
							{
								"36de2b9b-d8a7-e817-9eef-19ce5bd32327",
								true,
							},
							
							{
								"75aad2cf-813b-25d0-84a6-3d0a4b060cab",
								true,
							},
						},
						name = "[Quantum40] Shackled Healing - clear expired circle",
						uuid = "8ed2acad-d542-e3c2-8f4f-3e9b060d8026",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "36de2b9b-d8a7-e817-9eef-19ce5bd32327",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.q40shackle;if not s then return false end\nlocal e=TensorCore.mGetEntity(s.id);local p=TensorCore.mGetPlayer()\nif not e or not e.alive or not p or p.id==s.id or Now()>=s.expires then return true end\nif Now()-s.at>1000 and TensorCore.getBuff(e,4564)==nil then return true end\nreturn (e.pos.x-s.x)^2+(e.pos.z-s.z)^2>.01",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "75aad2cf-813b-25d0-84a6-3d0a4b060cab",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			name = "[Quantum40] Shackled Healing - maintain circle",
			throttleTime = 250,
			timeout = 1,
			uuid = "e6338b88-d115-2864-84b8-f63acde1be8f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40pullDeadline=Now()+eventArgs.channelTimeMax*1000\nself.used=true",
						conditions = 
						{
							
							{
								"cf53f5cb-af8b-7e61-b54b-d4a4be2c4fd7",
								true,
							},
							
							{
								"42de311c-1964-0190-9094-43823b2ea34d",
								true,
							},
						},
						name = "[Quantum40] Hellish Earth - pull deadline",
						uuid = "e63e18f5-b56e-146d-8fc3-7484d08c6b62",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "cf53f5cb-af8b-7e61-b54b-d4a4be2c4fd7",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44152,
							44153,
						},
						uuid = "42de311c-1964-0190-9094-43823b2ea34d",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			eventType = 3,
			name = "[Quantum40] Hellish Earth - pull deadline",
			timeout = 1,
			uuid = "e67d990f-316f-fdf0-ac7b-e4b2abc0fc44",
			version = 2.1,
		},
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
								"84385414-4bf6-9aae-99e8-2e077ec9a71c",
								true,
							},
							
							{
								"ad1ff6f3-8bdd-7eb0-8fd8-20cd04cd1ae0",
								true,
							},
							
							{
								"f070f8b0-b9d7-41bd-b3b8-c98bf1603d9b",
								true,
							},
							
							{
								"92bf3526-909b-1280-9378-88a954a55220",
								true,
							},
							
							{
								"4f6de439-2774-356b-8e31-1fa4f6306acf",
								true,
							},
						},
						ignoreWeaveRules = true,
						uuid = "c0ea5f1a-8951-08f9-a659-a44e180559db",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "84385414-4bf6-9aae-99e8-2e077ec9a71c",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 2,
						hpType = 2,
						hpValue = 1,
						uuid = "ad1ff6f3-8bdd-7eb0-8fd8-20cd04cd1ae0",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							20,
							22,
							30,
							34,
							39,
							41,
							23,
							31,
							38,
						},
						uuid = "f070f8b0-b9d7-41bd-b3b8-c98bf1603d9b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.q40pullDeadline~=nil and Now()>=data.q40pullDeadline-3000 and Now()<data.q40pullDeadline-300",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "92bf3526-909b-1280-9378-88a954a55220",
						version = 5,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 0.3,
						actionID = 7548,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						uuid = "4f6de439-2774-356b-8e31-1fa4f6306acf",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			name = "[Quantum40] Hellish Earth - Arm's Length",
			throttleTime = 6000,
			timeout = 1,
			uuid = "a43427c4-7974-1025-a4ac-c49bab65729b",
			version = 2.1,
		},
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
								"611e9d09-86b2-1563-9960-e8d917b9e8a8",
								true,
							},
							
							{
								"16483d8a-3af5-1cc6-a9a2-642fd092a8c2",
								true,
							},
							
							{
								"932ae8d2-c16f-e3b6-b703-8106695f963f",
								true,
							},
							
							{
								"0a638149-586e-bc7b-b654-6de06fc361f9",
								true,
							},
							
							{
								"f3972e4d-35b4-5504-a044-507592f7e937",
								true,
							},
						},
						ignoreWeaveRules = true,
						uuid = "ec8a0230-a654-3754-9c75-c35d351c0dd2",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "611e9d09-86b2-1563-9960-e8d917b9e8a8",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 2,
						hpType = 2,
						hpValue = 1,
						uuid = "16483d8a-3af5-1cc6-a9a2-642fd092a8c2",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							24,
							28,
							33,
							40,
							25,
							27,
							35,
							42,
						},
						uuid = "932ae8d2-c16f-e3b6-b703-8106695f963f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.q40pullDeadline~=nil and Now()>=data.q40pullDeadline-3000 and Now()<data.q40pullDeadline-300",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "0a638149-586e-bc7b-b654-6de06fc361f9",
						version = 5,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 0.3,
						actionID = 7559,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						uuid = "f3972e4d-35b4-5504-a044-507592f7e937",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			name = "[Quantum40] Hellish Earth - Surecast",
			throttleTime = 6000,
			timeout = 1,
			uuid = "1caa7f18-e358-9bc8-9a81-efecef8ad2fb",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not data.q40moveCall or Now()-data.q40moveCall>1000 then TensorCore.addAlertText(1800,'MOVE',1,2,true);data.q40urgentUntil=Now()+1800;if data.q40urgent then data.q40urgent.eruptionSoon=nil end;data.q40moveCall=Now()end\nself.used=true",
						conditions = 
						{
							
							{
								"d4df6abc-6222-e6b5-ba39-0f46530b40f5",
								true,
							},
							
							{
								"6b807e3a-c786-8524-84a1-e8b2eed15a95",
								true,
							},
							
							{
								"fa948c8d-1f12-74bb-8c63-fb97b429c419",
								true,
							},
							
							{
								"be2fe365-c8b3-0e95-a6f4-70ec9e93507f",
								true,
							},
						},
						name = "[Quantum40] Eruptions - bait once per set",
						uuid = "39ded397-7522-a568-bda2-2d41d433c7de",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "d4df6abc-6222-e6b5-ba39-0f46530b40f5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 2,
						hpType = 2,
						hpValue = 1,
						uuid = "6b807e3a-c786-8524-84a1-e8b2eed15a95",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44156,
						},
						uuid = "fa948c8d-1f12-74bb-8c63-fb97b429c419",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							20,
							22,
							30,
							34,
							39,
							41,
							23,
							31,
							38,
							24,
							28,
							33,
							40,
							25,
							27,
							35,
							42,
						},
						uuid = "be2fe365-c8b3-0e95-a6f4-70ec9e93507f",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			eventType = 3,
			name = "[Quantum40] Eruptions - bait once per set",
			timeout = 1,
			uuid = "ccf4120b-bb44-4580-ae82-55f6b72693a2",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID);if not e then self.used=true return end\nlocal d=TensorCore.getCachedFlatDrawer(0x223333FF,0x443333FF,0x663333FF,0xDD3333FF,2,1,Argus2.RenderFlags.FLAG_RENDER_UI)\nlocal ms=eventArgs.channelTimeMax*1000+300\nif data.q40tailBeam then Argus.deleteTimedShape(data.q40tailBeam) end\ndata.q40tailBeam=d:addTimedRectOnEnt(ms,e.id,42,9,nil,0,true,false,false,0,false,Argus2.RenderFlags.FLAG_RENDER_UI)\nself.used=true",
						conditions = 
						{
							
							{
								"4458ad8e-b9f5-075b-a90e-c3ff1ef8d999",
								true,
							},
							
							{
								"e366b25e-72b8-8e16-aaf2-0c39416e9c76",
								true,
							},
						},
						name = "[Quantum40] Manifold - advance tail beam",
						uuid = "ba04fa86-8cab-faf1-bc44-1a325128a2de",
						version = 2.2,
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
						localmapid = 1311,
						uuid = "4458ad8e-b9f5-075b-a90e-c3ff1ef8d999",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							44161,
						},
						uuid = "e366b25e-72b8-8e16-aaf2-0c39416e9c76",
						version = 5,
					},
				},
			},
			displayPath = "Quantum40/Shackles",
			eventType = 3,
			name = "[Quantum40] Manifold - advance tail beam",
			timeout = 1,
			uuid = "6c62ba33-0283-a347-84cd-61df7a3c4236",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "AutoSim",
			uuid = "bbc4b851-6cda-51be-a983-5401db32f209",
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
						actionLua = "if not Q40AutoSimConfig or Q40AutoSimConfig.fileApiVersion~=1 then\n    local C=Q40AutoSimConfig or {enabled=true,movement=true,killOverride=true,killTime=545,uncertainty=15,unexpectedPct=5,buffEnabled=false,buffPct=0,buffFirst=5,buffDuration=20,buffPeriod=120,status=\"Ready; changes apply next pull.\"}\n    C.keys={\"enabled\",\"movement\",\"killOverride\",\"killTime\",\"uncertainty\",\"unexpectedPct\",\"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Q40.AutoSim.lua]]\n    if not Q40AutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.killTime=math.max(60,math.min(1200,C.killTime));C.uncertainty=math.max(0,math.min(30,C.uncertainty));C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.buffPct=math.max(0,math.min(50,C.buffPct));C.buffFirst=math.max(0,math.min(1200,C.buffFirst));C.buffDuration=math.max(1,math.min(60,C.buffDuration));C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    Q40AutoSimConfig=C\nend\nlocal C=Q40AutoSimConfig\nlocal visible=GUI:Begin(\"Q40 - Shared AutoSim\")\nif visible then\n    local changed,v\n    v,changed=GUI:Checkbox(\"Enable AutoSim encounter forecasts\",C.enabled);if changed then C.enabled=v;C.save() end\n    v,changed=GUI:Checkbox(\"Conservative caster movement forecasts\",C.movement);if changed then C.movement=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Union of possible mechanic repositioning windows, not measured forced movement for every assignment. Casting jobs only. No automatic movement or ground-field return.\") end\n    v,changed=GUI:SliderInt(\"Extra caster movement allowance (%)\",C.unexpectedPct,0,30);if changed then C.unexpectedPct=v;C.save() end\n    v,changed=GUI:Checkbox(\"Override automatic kill estimate\",C.killOverride);if changed then C.killOverride=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Off uses AutoSim's own default of about 8:30 +/- 30s. The enrage hits at about 559.5s. Default here: 545s +/- 15s.\") end\n    if C.killOverride then\n        v,changed=GUI:SliderInt(\"Expected kill time (s)\",C.killTime,60,1200);if changed then C.killTime=v;C.save() end\n        v,changed=GUI:SliderInt(\"Timing uncertainty (+/- seconds)\",C.uncertainty,0,30);if changed then C.uncertainty=v;C.save() end\n    end\n    v,changed=GUI:Checkbox(\"Forecast future party buffs\",C.buffEnabled);if changed then C.buffEnabled=v;C.save() end\n    if C.buffEnabled then\n        v,changed=GUI:SliderInt(\"Combined buff gain (%)\",C.buffPct,0,50);if changed then C.buffPct=v;C.save() end\n        v,changed=GUI:SliderInt(\"First buff window (s)\",C.buffFirst,0,1200);if changed then C.buffFirst=v;C.save() end\n        v,changed=GUI:SliderInt(\"Buff duration (s)\",C.buffDuration,1,60);if changed then C.buffDuration=v;C.buffPeriod=math.max(v+1,C.buffPeriod);C.save() end\n        v,changed=GUI:SliderInt(\"Buff repeat period (s)\",C.buffPeriod,C.buffDuration+1,600);if changed then C.buffPeriod=v;C.save() end\n    end\n    GUI:Text(\"Existing target selection retained. No cooldown reservations.\")\n    GUI:Text(\"Observed terminal sequence: Unholy Darkness ~541.5s; Hellish Earth ~559.5s.\")\n    GUI:Text(C.status)\nend\nGUI:End()\nself.used=true\n",
						conditions = 
						{
							
							{
								"2d707af0-3c51-28af-8f9c-fe35f3fa38d1",
								true,
							},
							
							{
								"67cb1b2b-c26f-4f60-87a6-66640109e078",
								true,
							},
						},
						name = "Settings",
						uuid = "1ee008b9-dcb9-ff34-a527-e9607c68f33d",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum only",
						uuid = "2d707af0-3c51-28af-8f9c-fe35f3fa38d1",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "67cb1b2b-c26f-4f60-87a6-66640109e078",
						version = 5,
					},
				},
			},
			displayPath = "AutoSim",
			eventType = 13,
			name = "[Q40 AutoSim] Settings",
			uuid = "afde0b3f-6655-6409-bda3-68e91e4c6bb8",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not Q40AutoSimConfig or Q40AutoSimConfig.fileApiVersion~=1 then\n    local C=Q40AutoSimConfig or {enabled=true,movement=true,killOverride=true,killTime=545,uncertainty=15,unexpectedPct=5,buffEnabled=false,buffPct=0,buffFirst=5,buffDuration=20,buffPeriod=120,status=\"Ready; changes apply next pull.\"}\n    C.keys={\"enabled\",\"movement\",\"killOverride\",\"killTime\",\"uncertainty\",\"unexpectedPct\",\"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Q40.AutoSim.lua]]\n    if not Q40AutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.killTime=math.max(60,math.min(1200,C.killTime));C.uncertainty=math.max(0,math.min(30,C.uncertainty));C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.buffPct=math.max(0,math.min(50,C.buffPct));C.buffFirst=math.max(0,math.min(1200,C.buffFirst));C.buffDuration=math.max(1,math.min(60,C.buffDuration));C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    Q40AutoSimConfig=C\nend\nlocal C=Q40AutoSimConfig\nif data.q40AutoSim then self.used=true;return end\nif not C.enabled then data.q40AutoSim={disabled=true};self.used=true;return end\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t< -120 then return end\nif t>10 then data.q40AutoSim={disabled=true};C.status=\"Opening missed; forecasts start next pull.\";self.used=true;return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1311 then self.used=true;return end\nlocal job=p.job\nlocal caster=job==25 or job==27 or job==35 or job==42 or job==36 or job==24 or job==28 or job==33 or job==40\nlocal S={movement=C.movement and caster,killOverride=C.killOverride,killTime=C.killTime,uncertainty=C.uncertainty,unexpectedPct=C.unexpectedPct,buffEnabled=C.buffEnabled,buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,shift=0,phases={},lastAnchor=-999,anchorsSeen=0}\ndata.q40AutoSim=S\nS.anchors={[\"14037:44797\"]={9.136,291.094,368.877},[\"14038:44120\"]={29.172,189.742,281.88,409.063,501.672,504.5},[\"14037:44097\"]={56.046,236.518,395.928},[\"14038:44109\"]={56.046,236.781,395.833},[\"14037:44125\"]={79.193,255.724,418.097},[\"14037:44126\"]={89.238,265.762,428.173},[\"14038:44801\"]={105.421},[\"14037:44151\"]={113.455},[\"14037:44157\"]={122.541,147.578,458.469},[\"14038:44163\"]={138.534,333.931},[\"14037:44798\"]={166.7,290.773,369.281},[\"14038:44165\"]={225.572},[\"14037:44099\"]={56.074,236.719,396.063},[\"14038:44108\"]={56.074,236.459,396.078},[\"14037:44130\"]={312.793},[\"14038:44131\"]={312.793},[\"14037:44170\"]={355.905},[\"14037:44158\"]={122.5,147.661,458.034},[\"14037:44105\"]={56.219,515.485},[\"14038:44102\"]={56.195,515.485},[\"14037:44129\"]={313.125,477.547},[\"14038:44133\"]={313.125,477.547},[\"14037:44174\"]={532.532},[\"14038:44175\"]={532.532},[\"14038:44103\"]={56.219}}\nS.windows={{29.157,45.157},{56.141,68.14099999999999},{79.266,84.266},{89.328,94.328},{105.422,113.422},{113.469,136.5},{147.672,161.672},{189.828,205.828},{236.719,251.719},{255.828,260.828},{265.875,270.875},{282.032,298.032},{312.969,326.969},{355.953,385.453},{396.063,425.157},{428.266,433.266},{458.375,472.375},{477.422,491.422},{504.5,527.485}}\nfunction S.rebuild(now,shift)\n    for i=1,#S.phases do\n        local v=S.phases[i]\n        if v.id and v.a>now then A.removeAutoSimPhase(v.id);v.id=nil end\n    end\n    local activeEnd=now\n    for i=1,#S.phases do local v=S.phases[i];if v.id and v.a<=now and v.b>activeEnd then activeEnd=v.b end end\n    for i=1,#S.windows do\n        local w=S.windows[i];local a,b=math.max(w[1]+shift,now,activeEnd),w[2]+shift\n        if b>a then\n            local id=A.addAutoSimPhase(\"CasterDowntime\",a,b)\n            if id then S.phases[#S.phases+1]={id=id,a=a,b=b};activeEnd=b end\n        end\n    end\nend\nif S.killOverride then A.setAutoSimKillTime(S.killTime);A.addAutoSimUncertainty(math.max(-120,t),S.uncertainty) end\nif caster then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nif S.movement then S.rebuild(math.max(0,t),0) end\n-- Arcane Fonts: planned as 1.1 while they are up (about 121-157 s). The Font value reaction switches it off while you are not on a font.\nS.font={id=A.addAutoSimPhase(\"BossModifier\",121,157,1.1),a=121,b=157}\nif S.buffEnabled and S.buffPct>0 then\n    local at=S.buffFirst\n    while at<1200 do A.addAutoSimPhase(\"RaidBuff\",at,math.min(1200,at+S.buffDuration),1+S.buffPct/100);at=at+S.buffPeriod end\nend\nfunction S.channel(args)\n    local key=tostring(args.entityContentID)..\":\"..tostring(args.spellID)\n    local list=S.anchors[key]\n    if not list then return end\n    local ok,now=pcall(A.getAutoSimTime)\n    if not ok or type(now)~=\"number\" or now<0 or now>1200 then return end\n    if now-S.lastAnchor<0.5 then return end\n    local expected,best=nil,8\n    for i=1,#list do local distance=math.abs(now-(list[i]+S.shift));if distance<best then expected=list[i];best=distance end end\n    if not expected then return end\n    S.lastAnchor=now;S.anchorsSeen=S.anchorsSeen+1\n    local correction=now-expected\n    if math.abs(correction-S.shift)>=0.25 and S.movement then S.rebuild(now,correction) end\n    S.shift=correction\nend\nC.status=\"Active shared Q40 forecast; settings captured for this pull.\"\nself.used=true\n",
						conditions = 
						{
							
							{
								"2f72510d-6759-a04e-ae1e-f79fbb00b2f0",
								true,
							},
							
							{
								"399237a4-c111-47ac-889d-364730b96905",
								true,
							},
							
							{
								"329fddff-d754-6632-812c-3c15182a1532",
								true,
							},
						},
						name = "Countdown setup",
						uuid = "883f02e8-e443-5970-bad5-c8aa1a4bb279",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum only",
						uuid = "2f72510d-6759-a04e-ae1e-f79fbb00b2f0",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.q40AutoSim == nil",
						name = "Not initialized this pull",
						uuid = "329fddff-d754-6632-812c-3c15182a1532",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "399237a4-c111-47ac-889d-364730b96905",
						version = 5,
					},
				},
			},
			displayPath = "AutoSim",
			eventType = 16,
			name = "[Q40 AutoSim] Countdown setup",
			timeout = 30,
			uuid = "c83ebf12-186a-d88b-aa70-8d3572e14d9f",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not Q40AutoSimConfig or Q40AutoSimConfig.fileApiVersion~=1 then\n    local C=Q40AutoSimConfig or {enabled=true,movement=true,killOverride=true,killTime=545,uncertainty=15,unexpectedPct=5,buffEnabled=false,buffPct=0,buffFirst=5,buffDuration=20,buffPeriod=120,status=\"Ready; changes apply next pull.\"}\n    C.keys={\"enabled\",\"movement\",\"killOverride\",\"killTime\",\"uncertainty\",\"unexpectedPct\",\"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Q40.AutoSim.lua]]\n    if not Q40AutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.killTime=math.max(60,math.min(1200,C.killTime));C.uncertainty=math.max(0,math.min(30,C.uncertainty));C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.buffPct=math.max(0,math.min(50,C.buffPct));C.buffFirst=math.max(0,math.min(1200,C.buffFirst));C.buffDuration=math.max(1,math.min(60,C.buffDuration));C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    Q40AutoSimConfig=C\nend\nlocal C=Q40AutoSimConfig\nif data.q40AutoSim then self.used=true;return end\nif not C.enabled then data.q40AutoSim={disabled=true};self.used=true;return end\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t< -120 then return end\nif t>10 then data.q40AutoSim={disabled=true};C.status=\"Opening missed; forecasts start next pull.\";self.used=true;return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1311 then self.used=true;return end\nlocal job=p.job\nlocal caster=job==25 or job==27 or job==35 or job==42 or job==36 or job==24 or job==28 or job==33 or job==40\nlocal S={movement=C.movement and caster,killOverride=C.killOverride,killTime=C.killTime,uncertainty=C.uncertainty,unexpectedPct=C.unexpectedPct,buffEnabled=C.buffEnabled,buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,shift=0,phases={},lastAnchor=-999,anchorsSeen=0}\ndata.q40AutoSim=S\nS.anchors={[\"14037:44797\"]={9.136,291.094,368.877},[\"14038:44120\"]={29.172,189.742,281.88,409.063,501.672,504.5},[\"14037:44097\"]={56.046,236.518,395.928},[\"14038:44109\"]={56.046,236.781,395.833},[\"14037:44125\"]={79.193,255.724,418.097},[\"14037:44126\"]={89.238,265.762,428.173},[\"14038:44801\"]={105.421},[\"14037:44151\"]={113.455},[\"14037:44157\"]={122.541,147.578,458.469},[\"14038:44163\"]={138.534,333.931},[\"14037:44798\"]={166.7,290.773,369.281},[\"14038:44165\"]={225.572},[\"14037:44099\"]={56.074,236.719,396.063},[\"14038:44108\"]={56.074,236.459,396.078},[\"14037:44130\"]={312.793},[\"14038:44131\"]={312.793},[\"14037:44170\"]={355.905},[\"14037:44158\"]={122.5,147.661,458.034},[\"14037:44105\"]={56.219,515.485},[\"14038:44102\"]={56.195,515.485},[\"14037:44129\"]={313.125,477.547},[\"14038:44133\"]={313.125,477.547},[\"14037:44174\"]={532.532},[\"14038:44175\"]={532.532},[\"14038:44103\"]={56.219}}\nS.windows={{29.157,45.157},{56.141,68.14099999999999},{79.266,84.266},{89.328,94.328},{105.422,113.422},{113.469,136.5},{147.672,161.672},{189.828,205.828},{236.719,251.719},{255.828,260.828},{265.875,270.875},{282.032,298.032},{312.969,326.969},{355.953,385.453},{396.063,425.157},{428.266,433.266},{458.375,472.375},{477.422,491.422},{504.5,527.485}}\nfunction S.rebuild(now,shift)\n    for i=1,#S.phases do\n        local v=S.phases[i]\n        if v.id and v.a>now then A.removeAutoSimPhase(v.id);v.id=nil end\n    end\n    local activeEnd=now\n    for i=1,#S.phases do local v=S.phases[i];if v.id and v.a<=now and v.b>activeEnd then activeEnd=v.b end end\n    for i=1,#S.windows do\n        local w=S.windows[i];local a,b=math.max(w[1]+shift,now,activeEnd),w[2]+shift\n        if b>a then\n            local id=A.addAutoSimPhase(\"CasterDowntime\",a,b)\n            if id then S.phases[#S.phases+1]={id=id,a=a,b=b};activeEnd=b end\n        end\n    end\nend\nif S.killOverride then A.setAutoSimKillTime(S.killTime);A.addAutoSimUncertainty(math.max(-120,t),S.uncertainty) end\nif caster then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nif S.movement then S.rebuild(math.max(0,t),0) end\n-- Arcane Fonts: planned as 1.1 while they are up (about 121-157 s). The Font value reaction switches it off while you are not on a font.\nS.font={id=A.addAutoSimPhase(\"BossModifier\",121,157,1.1),a=121,b=157}\nif S.buffEnabled and S.buffPct>0 then\n    local at=S.buffFirst\n    while at<1200 do A.addAutoSimPhase(\"RaidBuff\",at,math.min(1200,at+S.buffDuration),1+S.buffPct/100);at=at+S.buffPeriod end\nend\nfunction S.channel(args)\n    local key=tostring(args.entityContentID)..\":\"..tostring(args.spellID)\n    local list=S.anchors[key]\n    if not list then return end\n    local ok,now=pcall(A.getAutoSimTime)\n    if not ok or type(now)~=\"number\" or now<0 or now>1200 then return end\n    if now-S.lastAnchor<0.5 then return end\n    local expected,best=nil,8\n    for i=1,#list do local distance=math.abs(now-(list[i]+S.shift));if distance<best then expected=list[i];best=distance end end\n    if not expected then return end\n    S.lastAnchor=now;S.anchorsSeen=S.anchorsSeen+1\n    local correction=now-expected\n    if math.abs(correction-S.shift)>=0.25 and S.movement then S.rebuild(now,correction) end\n    S.shift=correction\nend\nC.status=\"Active shared Q40 forecast; settings captured for this pull.\"\nself.used=true\n",
						conditions = 
						{
							
							{
								"b2b4b210-b8c9-8e13-8175-c95a82eb0f4b",
								true,
							},
							
							{
								"64f33af5-0b89-8e3b-9043-52607f1d2270",
								true,
							},
							
							{
								"0019183c-4ea8-4c83-a0a6-0348e95a33d7",
								true,
							},
							
							{
								"ae259ab2-5ea0-3409-afbe-a769a60e27ce",
								true,
							},
						},
						name = "Combat setup fallback",
						uuid = "373e7584-fe79-9e48-90d6-48dce93d0a6c",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum only",
						uuid = "b2b4b210-b8c9-8e13-8175-c95a82eb0f4b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "64f33af5-0b89-8e3b-9043-52607f1d2270",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.q40AutoSim == nil",
						name = "Not initialized this pull",
						uuid = "ae259ab2-5ea0-3409-afbe-a769a60e27ce",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "0019183c-4ea8-4c83-a0a6-0348e95a33d7",
						version = 5,
					},
				},
			},
			displayPath = "AutoSim",
			name = "[Q40 AutoSim] Combat setup fallback",
			timeout = 10,
			uuid = "a0a37e49-6514-2f1b-9b3f-a81e2b0d8f95",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.q40AutoSim\nif s and not s.disabled then s.channel(eventArgs) end\nself.used=true",
						conditions = 
						{
							
							{
								"adfd786f-8cda-d4c7-8499-568e34bed314",
								true,
							},
							
							{
								"805d817d-430c-468d-a339-453f53b6811b",
								true,
							},
							
							{
								"5545db0b-94c0-37fe-8fd6-4f8dcd4d93da",
								true,
							},
						},
						name = "Boss cast corrections",
						uuid = "d5581434-703b-6171-8368-f2a9ed1bd4ac",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum only",
						uuid = "adfd786f-8cda-d4c7-8499-568e34bed314",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return (eventArgs.entityContentID==14037 or eventArgs.entityContentID==14038) and data.q40AutoSim~=nil",
						dequeueIfLuaFalse = true,
						name = "Main boss cast identity",
						uuid = "5545db0b-94c0-37fe-8fd6-4f8dcd4d93da",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "805d817d-430c-468d-a339-453f53b6811b",
						version = 5,
					},
				},
			},
			displayPath = "AutoSim",
			eventType = 3,
			name = "[Q40 AutoSim] Boss cast corrections",
			uuid = "71b8b446-bf5f-c59a-aa69-f2eff45eb3fd",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local F = data.q40AutoSim.font\nlocal A = TensorCore.API.TensorACR\nlocal ok, err = pcall(function()\n    local t = A.getAutoSimTime()\n    local target = TensorCore.mGetTarget()\n    local on = target ~= nil and target.contentid == 14042 and target.alive == true\n    if on and F.id then\n        F.b = math.max(F.b, t + 6)\n        F.id = A.setAutoSimPhase(F.id, F.a, F.b, 1.1)\n    elseif on then\n        F.a, F.b = t, math.max(157, t + 6)\n        F.id = A.addAutoSimPhase(\"BossModifier\", F.a, F.b, 1.1)\n    elseif F.id then\n        A.setAutoSimPhase(F.id, F.a, math.min(F.b, t), 1.1)\n        F.id, F.closed = nil, true\n    end\n    TensorCore.timelineLogToFile(string.format(\"[Q40 font value] %s at %.1f\\n\", F.id and \"1.1\" or \"1.0\", t))\nend)\nF.since = nil\nif not ok then\n    F.off = true\n    TensorCore.timelineLogToFile(string.format(\"[Q40 font value] stopped: %s\\n\", tostring(err)))\nend\nself.used = true",
						conditions = 
						{
							
							{
								"9e759aa6-dab1-4d04-b1f4-c07202ffdb61",
								true,
							},
							
							{
								"2bf8f422-fd03-442d-91cd-4ebfa7645554",
								true,
							},
						},
						name = "Font value 1.1 only on fonts",
						uuid = "a918c4db-ddfa-45af-8f39-9ea2ca84205f",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum map",
						uuid = "9e759aa6-dab1-4d04-b1f4-c07202ffdb61",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- True only when the 1.1 font value has to change: your target went to or from a living Arcane Font (14042), or the phase is about to run out.\nlocal S = data.q40AutoSim\nlocal F = S and not S.disabled and S.font\nif not F or F.off then return false end\nif not F.id and not F.closed then F.off = true return false end\nlocal A = TensorCore.API.TensorACR\nif A.isAutoSimCapable() ~= true or A.isAutoSimReady() ~= true then return false end\nlocal t = A.getAutoSimTime()\nif t < 122 or t > 180 then return false end\nlocal target = TensorCore.mGetTarget()\nlocal on = target ~= nil and target.contentid == 14042 and target.alive == true\nif on == (F.id ~= nil) then\n    F.since = nil\n    return on and t > F.b - 1\nend\nif not F.since then F.since = t return false end\nreturn t - F.since >= 0.7",
						dequeueIfLuaFalse = true,
						name = "Font value has to change",
						uuid = "2bf8f422-fd03-442d-91cd-4ebfa7645554",
						version = 5,
					},
				},
			},
			displayPath = "AutoSim",
			name = "[Q40 AutoSim] Font value",
			throttleTime = 200,
			timeout = 1,
			uuid = "bfa66ff9-a11a-48fa-8c82-99a6bbdb6078",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.q40AutoSim=nil\nif Q40AutoSimConfig then Q40AutoSimConfig.status=\"Ready; changes apply next pull.\" end\nself.used=true",
						conditions = 
						{
							
							{
								"5c74634a-3e86-0ecd-8d95-7f0f178d6e04",
								true,
							},
						},
						name = "Reset",
						uuid = "ad7131e9-757a-8e63-b53e-d2548a459a0d",
						version = 2.2,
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
						localmapid = 1311,
						name = "Quantum only",
						uuid = "5c74634a-3e86-0ecd-8d95-7f0f178d6e04",
						version = 5,
					},
				},
			},
			displayPath = "AutoSim",
			eventType = 9,
			name = "[Q40 AutoSim] Reset",
			uuid = "73928407-08d4-87c8-974c-98d1db39f623",
			version = 2.1,
		},
	}, 
	inheritedProfiles = 
	{
		"Fight Timer",
	},
}



return tbl