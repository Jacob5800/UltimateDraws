local tbl = 
{
	
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "ca8d3a10-5a5b-5244-b5b0-c89ed253bfa0",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable Duty Helper",
				uuid = "fbb193e4-fd4f-0625-85e6-f515efb25a01",
				version = 2,
			},
			inheritedObjectUUID = "52c59f00-5f86-7381-b817-1bf446c51192",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "6b3003a1-2514-6c55-748a-11c3ffb94ef1",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "311e9e46-5024-f066-a434-6520d037c3b5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Setup and cleanup",
				uuid = "ebe9487e-480b-9b3b-b710-e838b30c56a9",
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
				displayPath = "AutoSim/Setup and cleanup",
				execute = "gStartCombat=false\nif AnyoneCore.Settings.PrepullHelper and AnyoneCore.Settings.DutyHelper then\n AnyoneCore.Settings.PrepullHelper.enabled=false\n AnyoneCore.Settings.DutyHelper.enabled=false\n self.used=true\nend",
				executeType = 2,
				mechanicTime = 11.1,
				name = "AutoSim | Disable encounter helpers",
				timeRange = true,
				timelineIndex = 2,
				timerStartOffset = -120,
				uuid = "ed455d96-27c7-f4f1-9c02-26ca3492bb35",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.p12sPrecast;if s then s.cancelled=true end\nself.used=true",
							name = "Cancel countdown selection",
							uuid = "b5f1d0b8-9510-cdfb-afae-803e30ae379d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "AutoSim/Setup and cleanup",
				eventType = 17,
				loop = true,
				mechanicTime = 11.1,
				name = "[P12S] Countdown target cancellation",
				timeRange = true,
				timelineIndex = 2,
				timerStartOffset = -120,
				uuid = "b909492d-784b-028f-a814-c7648ccdfcb0",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "gStartCombat=false\nAnyoneCore.Settings.PrepullHelper.enabled=false\nAnyoneCore.Settings.DutyHelper.enabled=false\ndata.p12sPrecast={deadline=eventArgs.timeQueued+eventArgs.time*1000,cancelled=false}\nself.used=true",
							conditions = 
							{
								
								{
									"4fb5c9ad-b4d1-e6f4-9d8a-c8f1e99fb8d9",
									false,
								},
							},
							name = "Keep Start Combat off",
							uuid = "7132c867-1fce-a39d-842d-bc32bd5ece6b",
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
									"4fb5c9ad-b4d1-e6f4-9d8a-c8f1e99fb8d9",
									false,
								},
								
								{
									"da55a416-2aec-7952-99c8-852fcd85a253",
									true,
								},
								
								{
									"69508932-a9c8-7130-a6dd-b0fb48f54fb1",
									true,
								},
							},
							name = "Select boss for precast",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "d681edd7-0e6e-6dc9-bc9f-56042945212f",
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
							conditionType = 7,
							uuid = "4fb5c9ad-b4d1-e6f4-9d8a-c8f1e99fb8d9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.p12sPrecast\nreturn not not (s and not s.cancelled and Now()<s.deadline)",
							name = "Countdown still active",
							uuid = "da55a416-2aec-7952-99c8-852fcd85a253",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nlocal p=TensorCore.mGetPlayer()\nreturn not not (e and p and (e.contentid==12377 or e.contentid==12382) and e.attackable and e.targetable and e.hp.current>0 and TensorCore.getDistance2d(p.pos,e.pos)<=60+e.hitradius)",
							name = "Athena / Pallas Athena in range",
							uuid = "2b04502c-e8f1-fe1f-9f44-9ba920f30a29",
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
									"2b04502c-e8f1-fe1f-9f44-9ba920f30a29",
									true,
								},
							},
							filterTargetType = "Enemy",
							name = "Nearest eligible boss",
							uuid = "69508932-a9c8-7130-a6dd-b0fb48f54fb1",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				eventType = 16,
				loop = true,
				mechanicTime = 11.1,
				name = "[P12S] Countdown boss targeting",
				timeRange = true,
				timelineIndex = 2,
				timerStartOffset = -120,
				uuid = "f81a2f1b-a522-0449-a465-54dfccff84a6",
				version = 2,
			},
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
									"1d6ec78b-dc19-d495-9cd1-89a1db61a23b",
									true,
								},
								
								{
									"c74fbd89-cd6b-7da0-ad72-2cdc5ba795f0",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "True North",
							uuid = "987ef141-99b5-4781-9978-ef5df8c2f580",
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
									"e0ae66d8-1883-e2c6-9dfc-349e9d9bd2a9",
									true,
								},
								
								{
									"39388a58-ce2b-a3b1-9682-ddaa5982576e",
									true,
								},
								
								{
									"dcc2ee10-f595-6e47-a24c-5f8619676cd1",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Slither to Athena",
							targetType = "Current Target",
							uuid = "31f2b6b0-0cfe-6b7f-8daa-f45f5d0f42c4",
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
									"f2b674e6-2323-80a4-9ff6-e61403a74106",
									true,
								},
								
								{
									"39388a58-ce2b-a3b1-9682-ddaa5982576e",
									true,
								},
								
								{
									"dcc2ee10-f595-6e47-a24c-5f8619676cd1",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Gyoten to Athena",
							targetType = "Current Target",
							uuid = "9e74ae0c-9e0c-ebd7-a9d0-c1dc817f59a0",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t=TensorCore.mGetTarget()\nPlayer:SetFacing(t.pos.x,t.pos.y,t.pos.z)\nself.used=true",
							conditions = 
							{
								
								{
									"072315f6-6655-9cdd-bef0-247277d2920d",
									true,
								},
								
								{
									"39388a58-ce2b-a3b1-9682-ddaa5982576e",
									true,
								},
								
								{
									"dcc2ee10-f595-6e47-a24c-5f8619676cd1",
									true,
								},
							},
							name = "Face Athena",
							uuid = "680dc1ff-ba82-7ea2-ac37-86c86c91e64f",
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
									"072315f6-6655-9cdd-bef0-247277d2920d",
									true,
								},
								
								{
									"39388a58-ce2b-a3b1-9682-ddaa5982576e",
									true,
								},
								
								{
									"dcc2ee10-f595-6e47-a24c-5f8619676cd1",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Hell's Ingress toward Athena",
							uuid = "0c4ec64e-ffd5-7b48-b6e1-a287d03b919a",
							version = 2.1,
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
							name = "Melee DPS",
							uuid = "1d6ec78b-dc19-d495-9cd1-89a1db61a23b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.p12sPrecast\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn not not (s and not s.cancelled and left<=2000 and left>1000)",
							name = "Countdown 2s",
							uuid = "c74fbd89-cd6b-7da0-ad72-2cdc5ba795f0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.p12sPrecast\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn not not (s and not s.cancelled and left<=500 and left>-100)",
							name = "Countdown 0.5s",
							uuid = "39388a58-ce2b-a3b1-9682-ddaa5982576e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not not (t and (t.contentid==12377 or t.contentid==12382) and t.targetable and t.attackable)",
							name = "Athena / Pallas Athena targeted",
							uuid = "dcc2ee10-f595-6e47-a24c-5f8619676cd1",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==41",
							name = "VPR",
							uuid = "e0ae66d8-1883-e2c6-9dfc-349e9d9bd2a9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==34",
							name = "SAM",
							uuid = "f2b674e6-2323-80a4-9ff6-e61403a74106",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==39",
							name = "RPR",
							uuid = "072315f6-6655-9cdd-bef0-247277d2920d",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				eventType = 16,
				mechanicTime = 11.1,
				name = "[P12S] Prepull True North and gap closer",
				timeRange = true,
				timelineIndex = 2,
				timerStartOffset = -120,
				uuid = "034415da-2f11-1fff-852f-d67d3c23b9a7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local want = {[33540] = 'On the Soul', [33585] = 'The Classical Concepts', [34434] = 'Ultima', [34550] = 'Ultima', [34720] = 'Ultima'}\nfor id = 33505, 33516 do want[id] = 'Trinity of Souls' end\nfor id, label in pairs(want) do\n    MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] = {label = label, source = 'P12S Reactions (EU Savage)'}\nend\nself.used = true",
							conditions = 
							{
								
								{
									"f9cceb04-d9a1-7876-9f99-572ce1d2d82c",
									true,
								},
							},
							name = "Blacklist P12S actions",
							uuid = "4c930b7b-935e-66c9-9c51-35e61e10f311",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local bl = MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif type(bl) ~= 'table' then return false end\nlocal want = {[33540] = 'On the Soul', [33585] = 'The Classical Concepts', [34434] = 'Ultima', [34550] = 'Ultima', [34720] = 'Ultima'}\nfor id = 33505, 33516 do want[id] = 'Trinity of Souls' end\nfor id, label in pairs(want) do\n    local e = bl[id]\n    if not (type(e) == 'table' and e.label == label and e.source == 'P12S Reactions (EU Savage)') then return true end\nend\nreturn false",
							name = "Blacklist entry missing",
							uuid = "f9cceb04-d9a1-7876-9f99-572ce1d2d82c",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				mechanicTime = 11.1,
				name = "[Utility] P12S Moogle Telegraphs blacklist",
				throttleTime = 5000,
				timeRange = true,
				timelineIndex = 2,
				timerStartOffset = -120,
				uuid = "b7ec31eb-a4cc-17d2-8b5f-38d792504653",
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
				displayPath = "AutoSim",
				eventType = 16,
				execute = "-- [AA] Autosim - P12S: one shared schedule for every AutoSim job. Clock: seconds since combat start\n-- (acr.getAutoSimTime()), the SECOND timestamp column of the debug logs. Entities by content ID:\n-- Athena 12377 (P1, model 16171), Pallas Athena 12382 (P2, model 16181).\n-- Sources (06-12-2026, map 1154): P1 end = Athena untargetable at 119.469 / 109.844 / 105.328 / 103.360 / 105.703, mean 108.741 (n=5).\n-- Pallas Athena targetable 63.859 / 63.766 / 63.891 / 63.906 / 63.953 s later, mean 63.875.\n-- P2 'zero' (the clock of P2-only replays: Palladian Grasp channel at +18.3) is 4.97 s after Pallas Athena becomes targetable (full run 1832-1).\n-- P2 kill: Pallas Athena untargetable at zero + 156.735 / 156.782 / 148.406 / 156.9, mean 154.706 (n=4; user kill 2:36).\n-- Raid buffs at P2 zero +2.0 and +123.3. Movement (CasterDowntime): P2 zero +57-61 (7 of 7 replays) and +111-114 (Classical Concepts).\n-- Not verified: raid-buff windows in P1 (only the opener is known), AoE windows and adds (not modelled).\nlocal acr = TensorCore.API.TensorACR\nlocal job = TensorCore.mGetPlayer().job\n-- Planning preference, not a boss modifier: neutral until the user states a raid-buff strength.\nlocal raidBuffWeight = 1.0\nlocal function live(content)\n    for id, _ in pairs(TensorCore.entityList(\"contentid=\" .. content)) do\n        local e = TensorCore.mGetEntity(id)\n        if e and e.targetable and e.attackable and e.hp and e.hp.current > 0 then return id end\n    end\nend\n-- Replays can start at P2 (Pallas Athena targetable, Athena not): then P2 zero is combat 0.\nlocal startP2 = live(12382) ~= nil and live(12377) == nil\nlocal P1E = 108.741          -- Athena untargetable (kill)\nlocal P2S = startP2 and 0 or (P1E + 63.875)   -- Pallas Athena targetable after P1 end\nlocal P2Z = startP2 and 0 or (P2S + 4.97)     -- P2-only replay clock zero\nlocal KILL = P2Z + 154.706   -- Pallas Athena untargetable\nlocal aoeTypes = {\n    \"SelfCircle5Yd\", \"SelfCircle8Yd\", \"Cone8Yd\", \"Cone12Yd\", \"Line10Yd\", \"Line15Yd\", \"Line25Yd\",\n    \"TargetCircle5YdRange3Yd\", \"TargetCircle5YdRange5Yd\", \"TargetCircle5YdRange20Yd\",\n    \"TargetCircle5YdRange25Yd\", \"TargetCircle8YdRange25Yd\",\n}\ndata.p12s_autosim = {\n    version = 1,\n    done = {},\n    kill_time = KILL,\n    hp_anchors = {P1E, KILL},\n    anchors = {\n        p1_end = {t = P1E, model = 16171, up = false},\n        p2_start = {t = P2S, model = 16181, up = true, after = \"p1_end\"},\n    },\n}\nlocal forecast = data.p12s_autosim\nif startP2 then forecast.done.p1_end = true; forecast.done.p2_start = true end\nfunction forecast.build()\n    local s = {}\n    if not startP2 then\n        s[#s + 1] = {\"FullDowntime\", P1E, P2S, 1, 0}\n        s[#s + 1] = {\"TargetLifetime\", 0, P1E, 1, 0}\n        s[#s + 1] = {\"DotAvailability\", 0, P1E - 0.5, 1, 0}\n        s[#s + 1] = {\"RaidBuff\", 2.0, 22.0, raidBuffWeight, 0}\n    end\n    s[#s + 1] = {\"TargetLifetime\", P2S, KILL, 1, 0}\n    s[#s + 1] = {\"DotAvailability\", P2S, KILL, 1, 0}\n    s[#s + 1] = {\"RaidBuff\", P2Z + 2.0, P2Z + 22.0, raidBuffWeight, 0}\n    s[#s + 1] = {\"RaidBuff\", P2Z + 123.3, math.min(P2Z + 143.3, KILL), raidBuffWeight, 0}\n    -- Movement windows (caster): leave the ground field for the P2 moves.\n    s[#s + 1] = {\"CasterDowntime\", P2Z + 57.0, P2Z + 61.0, 1, 0}\n    s[#s + 1] = {\"CasterDowntime\", P2Z + 111.0, P2Z + 114.0, 1, 0}\n    forecast.schedule = s\nend\n-- TensorCore 0.3.63 rejects phases over a maximum length, which aborts the whole schedule.\n-- Split longer windows into equal back-to-back parts so the full window stays covered.\nlocal maxPhaseLength = {GroundFieldMovement = 8, CasterDowntime = 30, MeleeDowntime = 30, Positional = 30,\n    Range6Yd = 30, Range8Yd = 30, RaidBuff = 60, FullDowntime = 150, BossModifier = 150, Stun = 150}\nlocal function addPhase(kind, start, finish, value, slot, group)\n    local api = TensorCore.API.TensorACR\n    local maxLength = maxPhaseLength[kind]\n    local parts = maxLength and math.max(1, math.ceil((finish - start) / (maxLength - 0.01))) or 1\n    local from = start\n    for part = 1, parts do\n        local to = part == parts and finish or start + (finish - start) * part / parts\n        api.addAutoSimPhase(kind, from, to, value, slot, group)\n        from = to\n    end\nend\nfunction forecast.apply(anchor, actual)\n    local api = TensorCore.API.TensorACR\n    forecast.build()\n    api.setAutoSimKillTime(actual + forecast.kill_time - anchor)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    api.clearAutoSimPhases(\"CasterDowntime\")\n    api.clearAutoSimPhases(\"RaidBuff\")\n    for i = 1, #aoeTypes do api.clearAutoSimPhases(aoeTypes[i]) end\n    for slot = 0, 5 do\n        api.clearAutoSimPhases(\"TargetLifetime\", slot)\n        api.clearAutoSimPhases(\"DotAvailability\", slot)\n        if job == 25 then api.clearAutoSimPhases(\"DotAvailability\", slot, 1) end\n    end\n    local s = forecast.schedule\n    for i = 1, #s do\n        local w = s[i]\n        if w[3] > anchor then\n            local sourceStart = w[2]\n            if w[1] == \"FullDowntime\" then sourceStart = sourceStart - 0.5 end\n            local start = actual + math.max(0, sourceStart - anchor)\n            if w[1] == \"TargetLifetime\" then start = actual + w[2] - anchor end\n            local finish = actual + w[3] - anchor\n            addPhase(w[1], start, finish, w[4], w[5])\n            if w[1] == \"FullDowntime\" then addPhase(\"CasterDowntime\", start, finish, 1, 0) end\n            if job == 25 and w[1] == \"DotAvailability\" then addPhase(w[1], start, finish, w[4], w[5], 1) end\n        end\n    end\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(actual, 0.5)\n    for i = 1, #forecast.hp_anchors do\n        local h = forecast.hp_anchors[i]\n        if h > anchor + 0.01 then\n            api.addAutoSimUncertainty(actual + h - anchor, 10)\n            break\n        end\n    end\n    forecast.anchor = anchor\n    forecast.actual = actual\nend\nfunction forecast.match(key, args)\n    local a = forecast.anchors[key]\n    if a == nil or forecast.done[key] or args.isTargetable ~= a.up then return false end\n    if a.after and not forecast.done[a.after] then return false end\n    return Argus.getEntityModel(args.entityID) == a.model\nend\nfunction forecast.reanchor(key, entityID)\n    local api = TensorCore.API.TensorACR\n    local actual = api.getAutoSimTime()\n    if actual <= 0 then return end\n    local a = forecast.anchors[key]\n    forecast.done[key] = true\n    if key == \"p2_start\" then api.setAutoSimTarget(0, entityID) end\n    TensorCore.timelineLogToFile(string.format(\"[P12S AutoSim] reanchor %s anchor=%.3f actual=%.3f\\n\", key, a.t, actual))\n    forecast.apply(a.t, actual)\nend\nlocal boss = live(12382) or live(12377)\nif boss then acr.setAutoSimTarget(0, boss) end\nTensorCore.timelineLogToFile(string.format(\"[P12S AutoSim] baseline startP2=%s boss=%s kill=%.1f\\n\", tostring(startP2), tostring(boss), KILL))\nforecast.apply(0, 0)\nself.used = true\n",
				executeType = 2,
				mechanicTime = 11.1,
				name = "AutoSim | P12S baseline",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1000,
				timerStartOffset = -120,
				uuid = "180db638-a891-a18d-bb6e-29b3850b1174",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "015211d0-1208-aac4-b84f-f3d1401a65c9",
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
				displayPath = "Draws",
				eventType = 9,
				execute = "-- Wipe/reset: drop all per-pull P12S draw state so nothing from the previous attempt (tethers, tower holder, Alpha/Beta, columns, cones, Grasp side) leaks into the next one.\ndata.p12s_eos = nil\ndata.p12s_trinity = nil\ndata.p12s_grasp = nil\ndata.p12s_geo = nil\ndata.p12s_ray = nil\ndata.p12s_cc = nil\ndata.p12s_col = nil\ndata.p12s_ab = nil\n",
				executeType = 2,
				loop = true,
				mechanicTime = 11.1,
				name = "[P12S Draw] Clear mechanic state on wipe",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1500,
				timerStartOffset = -120,
				uuid = "68b712ef-9f79-9181-8338-0b86405f3423",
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
				name = "store\\anyone\\savage3\\p12s",
				uuid = "8977b793-c677-96bf-ba5b-6b916ee19423",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[5] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "d9a7980c-4465-5288-a528-29523bebb75c",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "9bbfa58a-09e4-34e5-b2df-5f9b651f250e",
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
							actionLua = "-- BossMod TrinityOfSouls: first 180-degree cone = boss heading at cast start +90 deg (left hand 33506/33512) or -90 deg (right hand 33505/33511). 33511/33512 = inverted order (middle hit mirrored).\nlocal s = eventArgs.spellID\nlocal b = TensorCore.mGetEntity(eventArgs.entityID)\nif b then\n    local off = (s == 33505 or s == 33511) and -math.pi / 2 or math.pi / 2\n    data.p12s_trinity = {boss = eventArgs.entityID, invert = (s == 33511 or s == 33512), casts = 0, aoes = {{x = b.pos.x, z = b.pos.z, h = b.pos.h + off}}}\nend\nself.used = true",
							conditions = 
							{
								
								{
									"9a65fcb9-15d7-c7bc-914c-816ec4ac59a9",
									true,
								},
							},
							name = "Store first cone",
							uuid = "cd018aa1-2fc4-601b-a496-28b2eacdb491",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = eventArgs.spellID\nreturn s == 33505 or s == 33506 or s == 33511 or s == 33512",
							dequeueIfLuaFalse = true,
							name = "Trinity of Souls cast",
							uuid = "9a65fcb9-15d7-c7bc-914c-816ec4ac59a9",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 36.7,
				name = "[P12S Draw] Trinity of Souls first cone",
				timeRange = true,
				timelineIndex = 5,
				timerEndOffset = 7,
				timerStartOffset = -12,
				uuid = "4dfadc66-68cf-81cf-8f72-edd70f0a34e2",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Wing icons 423/424 = middle hit left/right, 431/433 = last hit left, 432/434 = last hit right. Cone = boss heading now +-90 deg; the middle hit is mirrored when the order is inverted.\nlocal t = data.p12s_trinity\nlocal m = eventArgs.markerID\nlocal b = t and TensorCore.mGetEntity(t.boss)\nif b and #t.aoes < 3 then\n    local mid = m == 423 or m == 424\n    local left = m == 423 or m == 431 or m == 433\n    local off = left and math.pi / 2 or -math.pi / 2\n    if mid and t.invert then off = -off end\n    t.aoes[#t.aoes + 1] = {x = b.pos.x, z = b.pos.z, h = b.pos.h + off}\n    if #t.aoes == 3 then\n        local function same(a, c) local d = (a - c + math.pi) % (2 * math.pi) - math.pi return math.abs(d) < 0.1 end\n        local m1 = not same(t.aoes[1].h, t.aoes[2].h)\n        local m2 = not same(t.aoes[2].h, t.aoes[3].h)\n        local txt = (m1 and m2) and 'Trinity: move twice' or (m1 and 'Trinity: move after first') or (m2 and 'Trinity: move before last') or 'Trinity: stay'\n        TensorCore.addAlertText(4000, txt, 1, 2, true, 75)\n    end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"376020e1-b585-d877-98c9-7fff66cc31a8",
									true,
								},
							},
							name = "Add middle/last cone",
							uuid = "3c18d5d5-c67d-486d-8618-f7c9afab1579",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local m = eventArgs.markerID\nreturn not not (data.p12s_trinity and (m == 423 or m == 424 or (m >= 431 and m <= 434)))",
							dequeueIfLuaFalse = true,
							name = "Middle/last wing icon",
							uuid = "376020e1-b585-d877-98c9-7fff66cc31a8",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 4,
				loop = true,
				mechanicTime = 36.7,
				name = "[P12S Draw] Trinity of Souls wing icons",
				timeRange = true,
				timelineIndex = 5,
				timerEndOffset = 7,
				timerStartOffset = -12,
				uuid = "44ff2a70-abce-59fa-84d9-b88e76a46d7a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t = data.p12s_trinity\nif t then\n    table.remove(t.aoes, 1)\n    t.casts = t.casts + 1\n    if t.casts >= 3 then data.p12s_trinity = nil end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"6012802f-39e2-89f5-82d4-4a83c3d105d2",
									true,
								},
							},
							name = "Cone resolved",
							uuid = "bad5809b-79ec-ee8a-9b42-907934f5fcab",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = eventArgs.spellID\nreturn not not (data.p12s_trinity and eventArgs.entityContentID == 12377 and s >= 33505 and s <= 33516)",
							dequeueIfLuaFalse = true,
							name = "Athena Trinity hit",
							uuid = "6012802f-39e2-89f5-82d4-4a83c3d105d2",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 36.7,
				name = "[P12S Draw] Trinity of Souls hit",
				timeRange = true,
				timelineIndex = 5,
				timerEndOffset = 8,
				timerStartOffset = -12,
				uuid = "c0b89d54-f0f6-661c-95b9-794a40f8c838",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Trinity of Souls: the pending 180-degree cone (BossMod geometry) in the Moogle Telegraphs enemy style, the rest of the arena as a subtractive safe area (occlusion base + blocker on the same channel).\nlocal t = data.p12s_trinity\nlocal a = t and t.aoes[1]\nif not a then return end\nlocal channel = Argus2.getNextUnusedChannel(true)\nif channel == nil then return end\nlocal cx = a.x + math.sin(a.h) * 20\nlocal cz = a.z + math.cos(a.h) * 20\nlocal ground = Argus2.RenderFlags.FLAG_WARP_TERRAIN + Argus2.RenderFlags.FLAG_RENDER_UI\nlocal baseFlags = ground + Argus2.RenderFlags.FLAG_OCCLUSION_BASE\nlocal cutFlags = ground + Argus2.RenderFlags.FLAG_OCCLUDE\nlocal base = TensorCore.getCachedFlatDrawer(0x3333CC33, 0x3333CC33, 0x3333CC33, 0x00000000, 0, channel, baseFlags)\nlocal cut = TensorCore.getCachedFlatDrawer(0x00000000, 0x00000000, 0x00000000, 0x00000000, 0, channel, cutFlags)\nbase:addCenteredRect(a.x, 0.05, a.z, 40, 40, 0, false, baseFlags)\ncut:addCenteredRect(cx, 0.05, cz, 40, 40, a.h, false, cutFlags)\nlocal hazard = TensorCore.getMoogleFlatDrawer(0, ground)\nhazard:addCenteredRect(cx, 0.05, cz, 40, 40, a.h, false, ground)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 36.7,
				name = "[P12S Draw] Trinity of Souls safe half",
				timeRange = true,
				timelineIndex = 5,
				timerEndOffset = 8,
				timerStartOffset = -12,
				uuid = "d3f9962e-95fb-7a16-8baa-9f28fdfd2721",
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
				name = "store\\anyone\\savage3\\p12s",
				uuid = "2b4ced5f-933b-1e73-da4e-2825a34b012f",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[11] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "7024f6b1-747c-983d-93e8-ece30499c241",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "8d183241-d6dc-9669-8412-e6708a7d8573",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Paradeigma II (Engravement of Souls), BossMod's selection: a tower holder (Umbralbright 3579 = light tower, Astralbright 3580 = dark tower) drops it next to a tethered player of the OPPOSITE element\n-- (dark tower -> light tether 233/250, light tower -> dark tether 234/251). Candidate spots are scanned in order: supports clockwise from NE (NE, SE, SW, NW), DPS the reverse from NW (NW, SW, SE, NE).\n-- Each tethered player ends up at the Anthropos position + 40 in the Anthropos' facing (across the boss). The first candidate (BossMod: centre +-7) whose NEAREST expected tethered player is of the opposite element is the spot.\n-- It is drawn at the number waymark positions 1-4 (centre +-10): NE (110,90), SE (110,110), SW (90,110), NW (90,90). Shown until Umbral/Astral Glow lands on me; hidden for tethered players.\nlocal e = data.p12s_eos\nif not (e and e.dropper) or e.dropped or e.tethered or not e.tethers then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal darkTower = TensorCore.hasBuff(p, 3580)\nif not darkTower and not TensorCore.hasBuff(p, 3579) then return end\nlocal R = AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return end\nlocal slot = R.mySlot()\nif not slot then return end\nlocal support = slot == 'T1' or slot == 'T2' or slot == 'H1' or slot == 'H2'\nlocal exp = {}\nfor id, info in pairs(e.tethers) do\n    local src = TensorCore.mGetEntity(info.src)\n    if src then exp[#exp + 1] = {x = src.pos.x + 40 * math.sin(src.pos.h), z = src.pos.z + 40 * math.cos(src.pos.h), light = info.light} end\nend\nif #exp < 4 then return end\nlocal dirs = support and {{1, -1}, {1, 1}, {-1, 1}, {-1, -1}} or {{-1, -1}, {-1, 1}, {1, 1}, {1, -1}}\nlocal target\nfor _, d in ipairs(dirs) do\n    local mx, mz = 100 + 7 * d[1], 100 + 7 * d[2]\n    local nearest, nd\n    for _, t in ipairs(exp) do\n        local dd = (t.x - mx) ^ 2 + (t.z - mz) ^ 2\n        if not nd or dd < nd then nearest, nd = t, dd end\n    end\n    if nearest.light == darkTower then target = {x = 100 + 10 * d[1], y = p.pos.y, z = 100 + 10 * d[2]} break end\nend\nif not target then return end\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist <= 1.5 then return end\nlocal drawer = TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8), 2)\ndrawer:addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 65,
				name = "[P12S Draw] Paradeigma II tower drop (BossMod spot)",
				timeRange = true,
				timelineIndex = 11,
				timerEndOffset = 11.5,
				uuid = "4348117c-7d57-a71f-9acb-441abc11d4bb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Tracks the Anthropos tethers: tethers[target] = {light = light tether (233/250), src = Anthropos entity}; tethered = my own tether is on (stretched = it is the long 250/251 version, mySrc = my Anthropos);\n-- once 4 players are tethered and I am not one of them, I am a tower dropper (dropper = true).\n-- A dead tethered player would leave fewer than 4 tethers; the Umbral/Astral Glow cast on me (tower dropped) still sets 'dropped' as a fallback.\nlocal p = TensorCore.mGetPlayer()\nlocal t = eventArgs.newTetherID\nlocal on = t == 233 or t == 234 or t == 250 or t == 251\nlocal e = data.p12s_eos or {}\ne.tethers = e.tethers or {}\nif on then\n    e.tethers[eventArgs.newTargetID] = {light = (t == 233 or t == 250), src = eventArgs.sourceEntityID}\n    if eventArgs.newTargetID == p.id then\n        e.tethered = true\n        e.stretched = (t == 250 or t == 251)\n        e.mySrc = eventArgs.sourceEntityID\n    end\nelseif eventArgs.oldTargetID == p.id then\n    e.tethered = false\nend\nlocal n = 0\nfor _ in pairs(e.tethers) do n = n + 1 end\nif n >= 4 and not e.tethers[p.id] then e.dropper = true end\ndata.p12s_eos = e\nTensorCore.timelineLogToFile(string.format('[P12S Paradeigma II] tethers=%d tethered=%s stretched=%s dropper=%s\\n', n, tostring(e.tethered), tostring(e.stretched), tostring(e.dropper)))\nself.used = true",
							conditions = 
							{
								
								{
									"de6ac985-4c37-9378-98ff-2f50ff14020c",
									true,
								},
							},
							name = "Track own tether",
							uuid = "79275952-a0fe-6b56-855e-a3122c490db4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal function mine(t) return t == 233 or t == 234 or t == 250 or t == 251 end\nlocal gained = eventArgs.sourceEntityContentID == 12378 and mine(eventArgs.newTetherID)\nlocal lost = eventArgs.oldTargetID == p.id and mine(eventArgs.oldTetherID) and eventArgs.newTetherID == 0\nreturn not not (gained or lost)",
							dequeueIfLuaFalse = true,
							name = "Anthropos tethers / my tether resolved",
							uuid = "de6ac985-4c37-9378-98ff-2f50ff14020c",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 15,
				loop = true,
				mechanicTime = 65,
				name = "[P12S Draw] Paradeigma II own tether",
				timeRange = true,
				timelineIndex = 11,
				timerEndOffset = 14,
				timerStartOffset = -3,
				uuid = "e5b7694b-9f9a-d46c-a3ec-eda028d03581",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- A player who dropped a tower cannot soak: tower arrows stay hidden afterwards.\nlocal e = data.p12s_eos or {}\ne.dropped = true\ndata.p12s_eos = e\nTensorCore.timelineLogToFile(string.format('[P12S Paradeigma II] tower dropped spell=%d\\n', eventArgs.spellID))\nself.used = true",
							conditions = 
							{
								
								{
									"3108117a-5882-1b5a-9ec7-4a6a6fe48415",
									true,
								},
							},
							name = "Remember own tower drop",
							uuid = "19e9b2fc-f49e-37b0-9713-bfb754f2a9c8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nlocal s = eventArgs.spellID\nreturn not not (p and (s == 33548 or s == 33549) and eventArgs.targetID == p.id)",
							dequeueIfLuaFalse = true,
							name = "My tower drop (Umbral/Astral Glow on me)",
							uuid = "3108117a-5882-1b5a-9ec7-4a6a6fe48415",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 65,
				name = "[P12S Draw] Paradeigma II tower dropped",
				timeRange = true,
				timelineIndex = 11,
				timerEndOffset = 14,
				timerStartOffset = -3,
				uuid = "af5ab6a4-1f42-9bcd-aaf6-e783060e01ea",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Paradeigma II, tethered player. 1) Until the tether turns long (250/251): run across the boss to the opposite side of your Anthropos, max melee range.\n-- 2) Then, until Umbral/Astral Glow drops the towers (+75.9 s): arrow to the nearest tower holder with the tower you must soak, before the tower exists.\n--    A dark tether (234/251, Astral tilt) soaks a LIGHT tower (Umbralbright 3579 holder), a light tether (233/250, Umbral tilt) soaks a DARK tower (Astralbright 3580 holder).\n--    Tower holders = party members without a tether; the tower drops where they stand, and BossMod marks the real tower afterwards.\nlocal e = data.p12s_eos\nif not (e and e.mySrc) then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nlocal target\nif e.tethered and not e.stretched then\n    local src = TensorCore.mGetEntity(e.mySrc)\n    if not src then return end\n    local dx, dz = src.pos.x - 100, src.pos.z - 100\n    local len = math.sqrt(dx * dx + dz * dz)\n    if len < 1 then return end\n    target = {x = 100 - dx / len * 13, y = p.pos.y, z = 100 - dz / len * 13}\nelse\n    local mine = e.tethers and e.tethers[p.id]\n    if not mine then return end\n    local buff = mine.light and 3580 or 3579\n    local best, bd\n    for _, m in pairs(TensorCore.getEntityGroupList('Party')) do\n        if m.id ~= p.id and not e.tethers[m.id] and m.alive ~= false and TensorCore.hasBuff(m, buff) then\n            local d = TensorCore.getDistance2d(p.pos, m.pos)\n            if not bd or d < bd then best, bd = m, d end\n        end\n    end\n    if not best then return end\n    target = {x = best.pos.x, y = p.pos.y, z = best.pos.z}\nend\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist <= 1.5 then return end\nTensorCore.getStaticDrawer(green, 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 65,
				name = "[P12S Draw] Paradeigma II tether stretch and tower",
				timeRange = true,
				timelineIndex = 11,
				timerEndOffset = 11.5,
				uuid = "635b1881-9506-2287-8e6e-f942d3d5f6d2",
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
				name = "store\\anyone\\savage3\\p12s",
				uuid = "ace6f660-2d2c-6d8c-b2eb-3b3eb21bb230",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[14] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "8ce14c3e-ef43-a7e2-d2f0-e560812a6bce",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[16] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "17c49c1c-1e12-0f90-608d-f6726d4320ac",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[19] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "53991a69-29cb-9075-8e26-3fbb6729a079",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "b3972721-833c-76c1-8e1f-dcc3b260ea59",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "ee78b9f7-4394-ae80-b88b-007097f8d6d2",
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
							actionLua = "data.p12s_autosim.reanchor(\"p1_end\", eventArgs.entityID)\nself.used = true",
							conditions = 
							{
								
								{
									"a2a30f19-64c9-314f-8e38-bb3dac84ff91",
									true,
								},
							},
							name = "Apply P1 end forecast",
							uuid = "6c97667e-4b9f-bc9c-ae75-322552bfb1de",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local f = data.p12s_autosim\nreturn not not (f ~= nil and f.version == 1 and f.match(\"p1_end\", eventArgs))",
							dequeueIfLuaFalse = true,
							name = "Athena HP push",
							uuid = "a2a30f19-64c9-314f-8e38-bb3dac84ff91",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				mechanicTime = 116.1,
				name = "AutoSim | Reanchor P1 end",
				timeRange = true,
				timelineIndex = 19,
				timerEndOffset = 40,
				timerStartOffset = -60,
				uuid = "075ca656-fd4b-5d27-a725-b6472bca0de0",
				version = 2,
			},
		},
	},
	[21] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "8a23940a-ec16-2ce6-ae48-a7f063ce7e5a",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[23] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "955657f8-4d06-5f24-db3d-ff42c3d1ea88",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[24] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "c0467985-508d-b219-5d9a-0873a4810455",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[25] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "3f781f76-7054-c33a-1249-0f6c0aab8086",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[28] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "ebe71f71-fbfa-87fd-90d6-80bf300b0001",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[29] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "052ef432-cc02-30ee-0ec4-3c88904bad42",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[33] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "69b30af9-0720-9345-e731-535b53084689",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[34] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "7b36eb04-6adc-bdb8-711b-dd6aac95cd14",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[35] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "fab73d0b-2bc5-0d6f-9dfa-98899c3f015b",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[38] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "b4a51cb0-1928-7e9c-341c-825ec2700b80",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[39] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "a01acf67-6f42-e063-a3f0-b5edb0890bf7",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[41] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "332dd580-67ab-1fd4-d5ca-af7a818a86d0",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[42] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "5c46bb51-8db2-a2a5-3543-6fdf05ac3361",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[43] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "afdfcf12-0df9-c616-077c-76a8099d1e22",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[44] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "04d94483-a9af-714f-e03d-3d7507bcd253",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[45] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "a225f2bc-0ef5-2d18-105c-d226bb77dbcc",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[46] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "c9bc2ded-c650-0e49-bf13-316bd5ae427d",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[51] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "0608b575-04b8-4b19-69ad-59afe0d44dc5",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[52] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "af2dcb64-1446-d668-6458-1c0afeee9574",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "f3179255-e23b-4377-abcf-bc6052f53d37",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "0e419ffb-6402-afd8-b558-34f968f5c178",
			},
			objectType = "folder",
		},
	},
	[53] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "e4dea96b-01c9-989f-f574-1d294333edbb",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[60] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "32d0484d-0fa9-fa71-4c94-98c38c8f2e5d",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[63] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "639a031c-e244-6b20-8dbb-4f9eb91887ac",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "e9d6fceb-df67-0e22-9576-8d5972d78bf1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "3e17820a-f47d-cf16-9f38-f08bfb703818",
			},
			objectType = "folder",
		},
	},
	[64] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "bbfa5db1-240e-b90d-20e0-6a37506f2941",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[65] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "86596e72-3c72-4ffe-3bec-e2c099706e82",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[66] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "f34d21d7-7ed2-3fa3-9265-f291e966cbe7",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[69] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "81b380b6-ade6-6f0a-8c51-2c5474ac7cc6",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[70] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "3814876c-d867-f7b0-08ba-0922d2ac28fc",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[72] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "ce5be38e-73e7-4d02-80a7-71d08e9e649e",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[74] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "d4141ff0-938f-662c-a4d2-d66e3ccff7c0",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[76] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "01097742-a776-b14e-ba94-c6cc7e15c552",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[78] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "4a85b444-5f12-9148-4925-68ba8d344154",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[80] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "1c46e9bb-f4b1-0457-dff1-38c5ac586b8b",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[81] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "d8019174-fa20-3fe0-1012-a1b62cd81984",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[83] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "ea08b2b6-87bd-50f2-fe0b-8074dd01aec6",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[84] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "de8bc3ef-bb18-4763-2dcd-a26901d515ff",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[85] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "655d3a23-c87f-cf59-8764-dee95fd9bbca",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "32feee9f-57a0-f11f-ae71-ebc6ad330d64",
			},
			objectType = "folder",
		},
	},
	[86] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "07c3b369-3434-2acd-0495-b2ef1b543979",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[88] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "220996e3-779a-746f-c12f-694dac484fb3",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "0cdb781d-c501-d865-8408-0fd9b65295e9",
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
									"69d810b6-8550-2c70-8811-f7b352a3c533",
									true,
								},
							},
							name = "Target Pallas Athena",
							setTarget = true,
							targetType = "Event Entity",
							uuid = "c792b8eb-4005-6e87-aaf5-def7d946b385",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "if not (eventArgs.isTargetable and eventArgs.entityContentID==12382) then return false end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nreturn not not (e and e.attackable and e.targetable and e.hp.current>0)",
							dequeueIfLuaFalse = true,
							name = "Pallas Athena became targetable",
							uuid = "69d810b6-8550-2c70-8811-f7b352a3c533",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 26,
				loop = true,
				mechanicTime = 1012.1,
				name = "[P12S] P2 Pallas Athena targeting",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 30,
				timerStartOffset = -60,
				uuid = "690c4697-b012-4ce4-8805-dd91790d52be",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Setup and cleanup",
				uuid = "b6d46070-3c8d-4878-8da2-5e7e56ccc74f",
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
				displayPath = "AutoSim/Setup and cleanup",
				execute = "gStartCombat=false\nif AnyoneCore.Settings.PrepullHelper and AnyoneCore.Settings.DutyHelper then\n AnyoneCore.Settings.PrepullHelper.enabled=false\n AnyoneCore.Settings.DutyHelper.enabled=false\n self.used=true\nend",
				executeType = 2,
				mechanicTime = 1012.1,
				name = "AutoSim | P2 disable encounter helpers",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 60,
				timerStartOffset = -60,
				uuid = "51bf7ecd-e995-998d-962c-d821d281b9fd",
				version = 2,
			},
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
									"8c3f1c9b-8ddf-2183-89c7-fa85a903b386",
									true,
								},
								
								{
									"b3ddb582-ce85-28c9-919e-087c527d7381",
									true,
								},
							},
							name = "Target Pallas Athena",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "03f2249d-ef9a-8564-948c-5f9480ac28e6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not (t and t.contentid==12382 and t.targetable)",
							dequeueIfLuaFalse = true,
							name = "Not on Pallas Athena",
							uuid = "8c3f1c9b-8ddf-2183-89c7-fa85a903b386",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn not not (e and e.contentid==12382 and e.attackable and e.targetable and e.hp.current>0)",
							name = "Pallas Athena",
							uuid = "02e0aea2-76d5-2508-af40-dfcb56f0ebb6",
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
									"02e0aea2-76d5-2508-af40-dfcb56f0ebb6",
									true,
								},
							},
							filterTargetType = "Enemy",
							name = "Nearest Pallas Athena",
							uuid = "b3ddb582-ce85-28c9-919e-087c527d7381",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				loop = true,
				mechanicTime = 1012.1,
				name = "[P12S] P2 start boss targeting",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 60,
				timerStartOffset = -60,
				uuid = "ff64015a-783c-e4ac-8781-95369aacca32",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "25d93bca-c5d0-3da2-bbc3-6c4d1d4bca15",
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
							actionLua = "data.p12s_autosim.reanchor(\"p2_start\", eventArgs.entityID)\nself.used = true",
							conditions = 
							{
								
								{
									"b6b7eb1d-10e1-cfb9-8144-815af143cd3f",
									true,
								},
							},
							name = "Apply P2 start forecast",
							uuid = "5bf45e40-507d-ee78-838d-a02dc9e420a3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local f = data.p12s_autosim\nreturn not not (f ~= nil and f.version == 1 and f.match(\"p2_start\", eventArgs))",
							dequeueIfLuaFalse = true,
							name = "Pallas Athena targetable",
							uuid = "b6b7eb1d-10e1-cfb9-8144-815af143cd3f",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				mechanicTime = 1012.1,
				name = "AutoSim | Reanchor P2 start",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 30,
				timerStartOffset = -60,
				uuid = "da2896ba-3b36-2620-b886-f8fa7d7960c7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "a0700d79-c2c9-9035-bb12-87f755f64cf2",
			},
			objectType = "folder",
		},
	},
	[89] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "cbef351c-b6b2-24b8-6715-d43e216db9ac",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "26e95afb-fc88-e224-af03-4ff6a1f6a9e9",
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
							actionLua = "-- The channel's own target is the boss itself (log: Target Pallas Athena); the hit target is the boss's current target (the tank).\n-- The cleaved side is fixed when the channel starts and kept until just after the damage (cast event +0.3 s, damage +0.5 s after the channel ends), like BossMod.\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nlocal tid = boss and boss.targetid\nif not tid or tid == 0 or tid == eventArgs.entityID then return end\nlocal t = TensorCore.mGetEntity(tid)\nif not t then return end\nlocal cx = t.pos.x < 100 and 90 or 110\nlocal ms = (eventArgs.channelTimeMax or 1.5) * 1000 + 1000\ndata.p12s_grasp = {target = tid, cx = cx, expires = Now() + ms}\nTensorCore.timelineLogToFile(string.format('[P12S Grasp] spell=%d bossTarget=%s x=%s cx=%s\\n', eventArgs.spellID, tostring(tid), tostring(t.pos.x), tostring(cx)))\nself.used = true",
							conditions = 
							{
								
								{
									"572e8054-edb6-4e43-b398-2c67c18d8454",
									true,
								},
							},
							name = "Store Palladian Grasp target",
							uuid = "21cec04c-724a-b941-9960-a046b83d3907",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = eventArgs.spellID\nif eventArgs.entityContentID ~= 12382 or (s ~= 33562 and s ~= 33563) then return false end\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nreturn not not (e and e.targetable)",
							dequeueIfLuaFalse = true,
							name = "Pallas Athena Palladian Grasp",
							uuid = "572e8054-edb6-4e43-b398-2c67c18d8454",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 1024.2,
				name = "[P12S Draw] Palladian Grasp target",
				timeRange = true,
				timelineIndex = 89,
				timerEndOffset = 6,
				timerStartOffset = -10,
				uuid = "623659ff-cee3-4a8e-a9ae-2dbd5e677025",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Palladian Grasp: half-arena cleave on the side of the targeted tank (BossMod: arena centre (100,95), rect 40x30, cleaved half = target's side of x=100).\n-- Unsafe half in red; the safe half is a subtractive base (occlusion base + invisible blocker on the same channel). The side (g.cx) is fixed when the channel starts.\nlocal g = data.p12s_grasp\nif not g then return end\nif Now() > g.expires then data.p12s_grasp = nil return end\nlocal channel = Argus2.getNextUnusedChannel(true)\nif channel == nil then return end\nlocal cx = g.cx\nlocal ground = Argus2.RenderFlags.FLAG_WARP_TERRAIN + Argus2.RenderFlags.FLAG_RENDER_UI\nlocal baseFlags = ground + Argus2.RenderFlags.FLAG_OCCLUSION_BASE\nlocal cutFlags = ground + Argus2.RenderFlags.FLAG_OCCLUDE\nlocal base = TensorCore.getCachedFlatDrawer(0x3333CC33, 0x3333CC33, 0x3333CC33, 0x00000000, 0, channel, baseFlags)\nlocal cut = TensorCore.getCachedFlatDrawer(0x00000000, 0x00000000, 0x00000000, 0x00000000, 0, channel, cutFlags)\nbase:addCenteredRect(100, 0.05, 95, 30, 40, 0, false, baseFlags)\ncut:addCenteredRect(cx, 0.05, 95, 30, 20, 0, false, cutFlags)\nlocal hazard = TensorCore.getCachedFlatDrawer(0x2F4444FF, 0x2F4444FF, 0x2F4444FF, 0xCC4444FF, 1, 0, ground)\nhazard:addCenteredRect(cx, 0.05, 95, 30, 20, 0, false, ground)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1024.2,
				name = "[P12S Draw] Palladian Grasp half-arena",
				timeRange = true,
				timelineIndex = 89,
				timerEndOffset = 9,
				timerStartOffset = -10,
				uuid = "1c3ec3d7-04da-4c18-858c-e5c323340540",
				version = 2,
			},
		},
	},
	[91] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "ea9d6077-36f9-9f81-add5-5f5aa0656e48",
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
							actionLua = "local id = data.p12s_am\nif id then Player:SetTarget(id) end\nself.used = true",
							conditions = 
							{
								
								{
									"443bf130-6baf-dfa4-be32-3b8b5a668953",
									true,
								},
							},
							name = "Target safe party member",
							uuid = "c3ed5e7d-7e80-e7b7-be34-533a1c4e6b8c",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							actionID = 29660,
							conditions = 
							{
								
								{
									"443bf130-6baf-dfa4-be32-3b8b5a668953",
									true,
								},
								
								{
									"926b0210-5d07-795f-909f-bf883cc8eca8",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Aetherial Manipulation",
							targetType = "Current Target",
							uuid = "6425964d-041a-5cde-8649-dec307e5afca",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Gaiaochos: the donut (range 7-30 around the small arena centre (100,90)) is known from the cast start; BLM outside the safe circle dashes to a living party member standing inside it.\nif Player.job ~= 25 then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal function cd(e) local dx, dz = e.pos.x - 100, e.pos.z - 90 return math.sqrt(dx * dx + dz * dz) end\nif cd(p) <= 6.5 then return false end\nlocal best, bd\nfor _, e in pairs(TensorCore.getEntityGroupList('Party')) do\n    if e.id ~= p.id and e.alive ~= false then\n        local d = cd(e)\n        if d <= 5.5 and TensorCore.getDistance2d(p.pos, e.pos) <= 27 and (not bd or d < bd) then best, bd = e.id, d end\n    end\nend\nif not best then return false end\ndata.p12s_am = best\nreturn true",
							name = "BLM outside safe circle, party member inside",
							uuid = "443bf130-6baf-dfa4-be32-3b8b5a668953",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t = TensorCore.mGetTarget()\nreturn not not (t and data.p12s_am and t.id == data.p12s_am)",
							name = "Safe party member targeted",
							uuid = "926b0210-5d07-795f-909f-bf883cc8eca8",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				mechanicTime = 1040.8,
				name = "[P12S] Gaiaochos Aetherial Manipulation to safe party member",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 91,
				timerEndOffset = -0.5,
				timerStartOffset = -6.8,
				uuid = "5c320880-edcb-8783-8138-708d6708130e",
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
				name = "store\\anyone\\savage3\\p12s",
				uuid = "9ce4e688-4be9-96c4-09c8-6b869cd38098",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "072ce43a-7026-ee7c-ac48-f7e588817442",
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
							actionLua = "-- Summon Darkness channel (3.0 s) + 7.3 s: the Missing Link buff lands on the party (replays: first buff 58.5 s after pull start, 10.3 s after the channel starts at 48.2 s;\n-- tethers appear about 0.3 s earlier; one replay showed the buffs 0.4 s earlier).\nlocal ms = math.floor(((eventArgs.channelTimeMax or 3.0) + 7.3) * 1000)\nAnyoneCore.addWorldTextCountdown(ms, {x = 100, y = 1, z = 90}, 0xFFFFFFFF, true, 1.5)\nTensorCore.timelineLogToFile(string.format('[P12S Missing Link timer] countdown %d ms\\n', ms))\nself.used = true",
							conditions = 
							{
								
								{
									"52165d54-11e8-bd23-917b-01c57c955723",
									true,
								},
							},
							name = "Countdown to Missing Link buff",
							uuid = "84dcb588-a4f8-90e6-82cd-beca138cd866",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "if eventArgs.entityContentID ~= 12382 or eventArgs.spellID ~= 33583 then return false end\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nreturn not not (e and e.targetable)",
							dequeueIfLuaFalse = true,
							name = "Pallas Athena Summon Darkness",
							uuid = "52165d54-11e8-bd23-917b-01c57c955723",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				mechanicTime = 1051.9,
				name = "[P12S Draw] Missing Link buff countdown",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 3,
				timerStartOffset = -6,
				uuid = "a810c1d3-1c48-0402-a563-8ed8c569b952",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Ultima Ray (3 Hemitheos lines through the small arena centre (100,90)): the safe spots are the two ends of the one axis with no line.\n-- Supports (T1,T2,H1,H2) take the N/W end, DPS (M1,M2,R1,R2) the S/E end. The Hemitheos are placed at about +51.9 s, ~4 s before the cast, so the pattern is known early.\n-- Axis 0 = N-S, 1 = NW-SE, 2 = E-W, 3 = NE-SW (undirected). NE-SW missing: supports NE, DPS SW (assumed, N before W). Stand radius 5.5; replay check pending.\nlocal R = AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return end\nlocal slot = R.mySlot()\nif not slot then return end\nlocal g = data.p12s_ray\nif not g then\n    local axes, n = {}, 0\n    for _, e in pairs(TensorCore.entityList('contentid=12383')) do\n        local dx, dz = e.pos.x - 100, e.pos.z - 90\n        if dx * dx + dz * dz > 25 then\n            local a = math.atan2(math.sin(e.pos.h), math.cos(e.pos.h))\n            local ang = a % math.pi\n            local k = math.floor(ang / (math.pi / 4) + 0.5) % 4\n            if not axes[k] then axes[k] = true n = n + 1 end\n        end\n    end\n    if n < 3 then return end\n    local missing\n    for k = 0, 3 do if not axes[k] then missing = k end end\n    if missing == nil then return end\n    local s, c = 5.5, 3.9\n    local spots = {\n        [0] = {sup = {100, 90 - s}, dps = {100, 90 + s}},\n        [1] = {sup = {100 - c, 90 - c}, dps = {100 + c, 90 + c}},\n        [2] = {sup = {100 - s, 90}, dps = {100 + s, 90}},\n        [3] = {sup = {100 + c, 90 - c}, dps = {100 - c, 90 + c}},\n    }\n    g = {spots = spots[missing], missing = missing}\n    data.p12s_ray = g\n    TensorCore.timelineLogToFile(string.format('[P12S Ultima Ray] lines=%d missing axis=%d\\n', n, missing))\nend\nlocal sup = slot == 'T1' or slot == 'T2' or slot == 'H1' or slot == 'H2'\nlocal spot = sup and g.spots.sup or g.spots.dps\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal target = {x = spot[1], y = p.pos.y, z = spot[2]}\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist < 1.2 then return end\nlocal drawer = TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8), 2)\ndrawer:addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1051.9,
				name = "[P12S Draw] Ultima Ray group side arrow",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 11.5,
				timerStartOffset = -1,
				uuid = "15e5852d-639f-8a98-a2a3-80e30afbaa7c",
				version = 2,
			},
		},
	},
	[94] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "e3be7c86-d5f0-2ada-c2ee-d5889bd81996",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[96] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "b2dae644-35f3-9708-62eb-695af5897354",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "012e2e42-507d-9070-a10b-d430219d8f23",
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
							actionLua = "local s = eventArgs.spellID\nlocal pattern = s == 33577 and 'V' or (s == 33578 and 'C' or 'H')\ndata.p12s_geo = {pattern = pattern, at = Now()}\nlocal R = AnyoneCore.Roster\nTensorCore.timelineLogToFile(string.format('[P12S Geocentrism] pattern=%s spell=%d slot=%s\\n', pattern, s, tostring(R and R.current() and R.mySlot())))\nself.used = true",
							conditions = 
							{
								
								{
									"e5c74414-54dd-1d71-b7eb-20e516cc3e5d",
									true,
								},
							},
							name = "Store Geocentrism pattern",
							uuid = "6f2f0fc3-305b-7e9f-9fe7-da885d347e27",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = eventArgs.spellID\nreturn not not (eventArgs.entityContentID == 12382 and (s == 33577 or s == 33578 or s == 33579))",
							dequeueIfLuaFalse = true,
							name = "Pallas Athena Geocentrism",
							uuid = "e5c74414-54dd-1d71-b7eb-20e516cc3e5d",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				mechanicTime = 1084.2,
				name = "[P12S Draw] Geocentrism pattern",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 4,
				timerStartOffset = -14,
				uuid = "33ea5cb3-18dd-903c-9a47-344d3444234a",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Arrow from the player to their Geocentrism spot (Party Roster slot, boss-relative: boss at (100,80), small arena centre (100,90)), with a small green circle on the spot itself.\n-- Spots are ESTIMATED from the strat screenshots (columns/rows between the Demi Parhelion circles); replay check pending.\nlocal g = data.p12s_geo\nif not g then return end\nif Now() - g.at > 7700 then data.p12s_geo = nil return end\nlocal R = AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return end\nlocal slot = R.mySlot()\nlocal P = {\n    -- vertical lines (cast 33577): two columns between the lines\n    V = {T1 = {97.5, 84.5}, T2 = {102.5, 84.5}, M1 = {97.5, 87.5}, M2 = {102.5, 87.5}, H1 = {97.5, 92.5}, H2 = {102.5, 92.5}, R1 = {97.5, 95.5}, R2 = {102.5, 95.5}},\n    -- horizontal lines (cast 33579): two rows between the lines\n    H = {T1 = {95, 87.5}, M1 = {97.5, 87.5}, M2 = {102.5, 87.5}, T2 = {105, 87.5}, R1 = {95, 92.5}, H1 = {97.5, 92.5}, H2 = {102.5, 92.5}, R2 = {105, 92.5}},\n    -- circle + donut (cast 33578): ring of radius 2.5 around the centre\n    C = {M1 = {99.06, 87.68}, M2 = {100.94, 87.68}, T1 = {97.9, 88.64}, T2 = {102.1, 88.64}, H1 = {97.71, 90.99}, H2 = {102.29, 90.99}, R1 = {99.1, 92.33}, R2 = {100.9, 92.33}},\n}\nlocal spot = P[g.pattern] and P[g.pattern][slot]\nif not spot then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nTensorCore.getStaticFlatDrawer(green, 1):addCircle(spot[1], p.pos.y, spot[2], 0.5, false)\nlocal target = {x = spot[1], y = p.pos.y, z = spot[2]}\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist < 1.2 then return end\nlocal heading = TensorCore.getHeadingToTarget(p.pos, target)\nlocal drawer = TensorCore.getStaticDrawer(green, 2)\ndrawer:addArrow(p.pos.x, p.pos.y, p.pos.z, heading, dist - 1, 0.5, 1, 1, true)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1084.2,
				name = "[P12S Draw] Geocentrism arrow to spot",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 4,
				timerStartOffset = -10,
				uuid = "4b37c1a6-d414-4d2f-a521-50f78c183cc8",
				version = 2,
			},
		},
	},
	[97] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "79cfa54b-b805-db3f-bcc0-82391c49e79b",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[98] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "695ea942-cfbf-c60e-c673-a86ce66af752",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[99] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "091dfc01-218c-f49d-11c4-a173fb9e3991",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "b2879474-0abf-5b79-b401-bec482819b36",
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
							actionLua = "local m = eventArgs.markerID\nlocal col = m == 370 and 0 or (m == 369 and 1 or (m == 367 and 2 or 3))\ndata.p12s_cc = {col = col, at = Now(), invert = false}\ndata.p12s_col = col\ndata.p12s_ab = nil\nTensorCore.timelineLogToFile(string.format('[P12S ClassicalConcepts] 1 marker=%d column=%d\\n', m, col))\nself.used = true",
							conditions = 
							{
								
								{
									"63c5eabe-986c-17f2-8c18-8ea7d5b75273",
									true,
								},
							},
							name = "Store column",
							uuid = "f045870a-3cc3-b293-81b5-e3cbc39d75b6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nlocal m = eventArgs.markerID\nreturn not not (p and eventArgs.entityID == p.id and (m == 367 or m == 368 or m == 369 or m == 370))",
							dequeueIfLuaFalse = true,
							name = "My Classical Concepts icon",
							uuid = "63c5eabe-986c-17f2-8c18-8ea7d5b75273",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 4,
				mechanicTime = 1108.6,
				name = "[P12S Draw] Classical Concepts 1 column",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 10,
				timerStartOffset = -4,
				uuid = "2808a66d-ab89-4103-ad71-ff14ebe8d90e",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Classical Concepts safe spot (BossMod ClassicalConcepts): columns x=88,96,104,112 by icon (cross, square, circle, triangle); the hexagon of your column,\n-- linked to the neighbouring triangle (Alpha 3560) or square (Beta 3561) with the fewest neighbouring hexagons; safe spot = hexagon + (linked - hexagon) / 3.\n-- Alpha/Beta comes from the snapshot taken when the debuff was gained ('[P12S Draw] Alpha/Beta snapshot'), else the live buff; without either both spots are drawn.\nlocal cc = data.p12s_cc\nif not cc then return end\nif Now() - cc.at > 11000 then data.p12s_cc = nil return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nif not cc.spots then\n    local function list(cid) local t = {} for _, e in pairs(TensorCore.entityList('contentid=' .. cid)) do t[#t + 1] = {x = e.pos.x, z = e.pos.z} end return t end\n    local W, F, E = list(12385), list(12384), list(12386)\n    if #W < 4 or #F < 4 or #E < 4 then return end\n    local function adj(a, b) return math.abs(math.abs(a.x - b.x) + math.abs(a.z - b.z) - 8) <= 1 end\n    local function nh(s) local c = 0 for _, h in ipairs(W) do if adj(h, s) then c = c + 1 end end return c end\n    local hexa\n    for _, h in ipairs(W) do if math.abs(h.x - (88 + cc.col * 8)) <= 1 then hexa = h break end end\n    if not hexa then return end\n    local function linked(l) local best, bn = nil, 99 for _, s in ipairs(l) do if adj(s, hexa) then local n = nh(s) if n < bn then best, bn = s, n end end end return best end\n    local function spot(l)\n        if not l then return nil end\n        local hx, hz, lx, lz = hexa.x, hexa.z, l.x, l.z\n        if cc.invert then hx, hz, lx, lz = 200 - hx, 184 - hz, 200 - lx, 184 - lz end\n        return {x = hx + (lx - hx) / 3, z = hz + (lz - hz) / 3}\n    end\n    cc.spots = {alpha = spot(linked(F)), beta = spot(linked(E))}\n    TensorCore.timelineLogToFile(string.format('[P12S ClassicalConcepts] column=%d alpha=%s beta=%s\\n', cc.col, cc.spots.alpha and string.format('%.1f,%.1f', cc.spots.alpha.x, cc.spots.alpha.z) or 'nil', cc.spots.beta and string.format('%.1f,%.1f', cc.spots.beta.x, cc.spots.beta.z) or 'nil'))\nend\nlocal ab = data.p12s_ab\nlocal alpha = ab == 'alpha' or TensorCore.hasBuff(p, 3560)\nlocal beta = ab == 'beta' or TensorCore.hasBuff(p, 3561)\nlocal function arrow(s, color)\n    if not s then return end\n    local target = {x = s.x, y = p.pos.y, z = s.z}\n    local dist = TensorCore.getDistance2d(p.pos, target)\n    if dist < 1.2 then return end\n    TensorCore.getStaticDrawer(color, 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\nend\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nlocal yellow = GUI:ColorConvertFloat4ToU32(1, 0.9, 0.2, 0.6)\nif alpha then arrow(cc.spots.alpha, green)\nelseif beta then arrow(cc.spots.beta, green)\nelse arrow(cc.spots.alpha, yellow) arrow(cc.spots.beta, yellow) end\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1108.6,
				name = "[P12S Draw] Classical Concepts 1 arrow to safe spot",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 14,
				timerStartOffset = -2,
				uuid = "315f813f-c62b-24a2-8a60-cc6e13a30069",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Classical Concepts: each player is tethered to a Concept shape; Concept of Fire (12384) = Alpha, Concept of Earth (12386) = Beta. The tether is gone before Palladian Ray, so remember it.\ndata.p12s_ab = eventArgs.sourceEntityContentID == 12384 and 'alpha' or 'beta'\nTensorCore.timelineLogToFile(string.format('[P12S Alpha/Beta] tether from %d = %s\\n', eventArgs.sourceEntityContentID, data.p12s_ab))\nself.used = true",
							conditions = 
							{
								
								{
									"fad7d398-0976-7b76-840b-8f6f2ed22844",
									true,
								},
							},
							name = "Remember Alpha/Beta",
							uuid = "337ca394-e65c-15c3-b7bb-1d71c0282d6b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nlocal c = eventArgs.sourceEntityContentID\nreturn not not (p and eventArgs.newTargetID == p.id and (c == 12384 or c == 12386))",
							dequeueIfLuaFalse = true,
							name = "Concept shape tethered to me",
							uuid = "fad7d398-0976-7b76-840b-8f6f2ed22844",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 15,
				loop = true,
				mechanicTime = 1108.6,
				name = "[P12S Draw] Classical Concepts 1 Alpha/Beta tether",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 22,
				timerStartOffset = -3,
				uuid = "184add30-5eae-f0c1-b5d7-689a2ff8cc22",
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
				name = "store\\anyone\\savage3\\p12s",
				uuid = "71593d98-3230-9fec-a742-47f634a0a1e8",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[101] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "0c1381cf-7d81-98f3-2810-a2052223641f",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "3004f369-4661-d704-9239-770474ca4940",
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
							actionLua = "-- Palladian Ray: the baited cones (33572) have locked in; the rest follow 1.6 s later, so move away now.\nTensorCore.addAlertText(1500, 'MOVE', 1, 2, true, 75)\nTensorCore.timelineLogToFile('[P12S Palladian Ray] baited cones locked, move callout\\n')\nself.used = true",
							conditions = 
							{
								
								{
									"01b77392-017f-1c3f-a9f9-b3fe1b5c2fb3",
									true,
								},
							},
							name = "Move callout",
							uuid = "5b8fb6ce-3664-f877-a19f-57c3677539cb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return not not (eventArgs.spellID == 33572)",
							dequeueIfLuaFalse = true,
							name = "Palladian Ray baited cones",
							uuid = "01b77392-017f-1c3f-a9f9-b3fe1b5c2fb3",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				mechanicTime = 1133.4,
				name = "[P12S Callout] Palladian Ray move (1)",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 4,
				timerStartOffset = -8,
				uuid = "f5878ba5-0af6-9b9f-97c6-76f0bfd8945d",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Palladian Ray: stand in your B/P/O/G column (x = 88, 96, 104, 112, from your Classical Concepts icon); Alpha north, Beta south.\n-- Alpha/Beta comes from the snapshot taken when the debuff was gained ('[P12S Draw] Alpha/Beta snapshot'), falling back to the live buff.\n-- Row z values are ESTIMATED (north 88, south 96: between the shape rows 84/92/100); replay check pending. Without a detected Alpha/Beta both are drawn.\n-- Drawn until the baited cones lock in (about 132.7 s after P2 start); the MOVE callout follows.\nlocal col = data.p12s_col\nif not col then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal x = 88 + col * 8\nlocal function arrow(z, color)\n    local target = {x = x, y = p.pos.y, z = z}\n    local dist = TensorCore.getDistance2d(p.pos, target)\n    if dist < 1.2 then return end\n    TensorCore.getStaticDrawer(color, 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\nend\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nlocal yellow = GUI:ColorConvertFloat4ToU32(1, 0.9, 0.2, 0.6)\nlocal ab = data.p12s_ab\nlocal alpha = ab == 'alpha' or TensorCore.hasBuff(p, 3560)\nlocal beta = ab == 'beta' or TensorCore.hasBuff(p, 3561)\nif alpha then arrow(88, green)\nelseif beta then arrow(96, green)\nelse arrow(88, yellow) arrow(96, yellow) end\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1133.4,
				name = "[P12S Draw] Palladian Ray 1 arrow to column spot",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 0.3,
				timerStartOffset = -6,
				uuid = "f657c14e-544c-3a92-b5e0-aa0b321b1188",
				version = 2,
			},
		},
	},
	[102] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "4090b3aa-c877-fc0e-3d04-cbb444d927ba",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[107] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "f016b325-9ae4-e281-f742-fa2f1b3309b5",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[109] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "5e9e6e37-0b96-8bcb-6816-068de3e41c87",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[111] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "d123529a-d2d2-cbbe-6219-5d10fe866eaa",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[113] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "c176a1c8-5db6-1b9c-334a-f5622f4ef898",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[114] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "70418895-b616-7631-2103-da93ae0c6e25",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[115] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "b1876bc6-8075-86f2-7133-bb0c2e539196",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[116] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "80de288b-ed69-3a57-b883-e5bdaec55f9b",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[117] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "015dd684-f2d8-75e0-2d6c-56ae8804eb54",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[120] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "3b5afbc2-3044-62a6-09f0-1b3ca8270e92",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[121] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "db1a4e81-0024-cdf5-6ca3-6d03548dfad1",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[122] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "0e65a470-a949-e3e4-c1b2-22de2b751500",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[124] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "08ad680e-f5b2-3ffa-9af7-fe00522f39de",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "77ce97b6-5824-13b7-be7c-d4251d5bfdc3",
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
							actionLua = "local m = eventArgs.markerID\nlocal col = m == 370 and 0 or (m == 369 and 1 or (m == 367 and 2 or 3))\ndata.p12s_cc = {col = col, at = Now(), invert = true}\ndata.p12s_col = col\ndata.p12s_ab = nil\nTensorCore.timelineLogToFile(string.format('[P12S ClassicalConcepts] 2 marker=%d column=%d\\n', m, col))\nself.used = true",
							conditions = 
							{
								
								{
									"35bbd8c2-92e3-7d67-bd33-6ce294d7ff55",
									true,
								},
							},
							name = "Store column",
							uuid = "db1a303e-2317-479f-a70f-eee4991cf31a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nlocal m = eventArgs.markerID\nreturn not not (p and eventArgs.entityID == p.id and (m == 367 or m == 368 or m == 369 or m == 370))",
							dequeueIfLuaFalse = true,
							name = "My Classical Concepts icon",
							uuid = "35bbd8c2-92e3-7d67-bd33-6ce294d7ff55",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 4,
				mechanicTime = 1296.8,
				name = "[P12S Draw] Classical Concepts 2 column",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 10,
				timerStartOffset = -4,
				uuid = "cd5075fe-832c-9bc6-a6c5-47c083d1dc2c",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Classical Concepts 2 (inverted positions, BossMod: (200 - x, 184 - z)); same logic as Classical Concepts 1 (Alpha/Beta from the snapshot, else the live buff).\nlocal cc = data.p12s_cc\nif not cc then return end\nif Now() - cc.at > 11000 then data.p12s_cc = nil return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nif not cc.spots then\n    local function list(cid) local t = {} for _, e in pairs(TensorCore.entityList('contentid=' .. cid)) do t[#t + 1] = {x = e.pos.x, z = e.pos.z} end return t end\n    local W, F, E = list(12385), list(12384), list(12386)\n    if #W < 4 or #F < 4 or #E < 4 then return end\n    local function adj(a, b) return math.abs(math.abs(a.x - b.x) + math.abs(a.z - b.z) - 8) <= 1 end\n    local function nh(s) local c = 0 for _, h in ipairs(W) do if adj(h, s) then c = c + 1 end end return c end\n    local hexa\n    for _, h in ipairs(W) do if math.abs(h.x - (88 + cc.col * 8)) <= 1 then hexa = h break end end\n    if not hexa then return end\n    local function linked(l) local best, bn = nil, 99 for _, s in ipairs(l) do if adj(s, hexa) then local n = nh(s) if n < bn then best, bn = s, n end end end return best end\n    local function spot(l)\n        if not l then return nil end\n        local hx, hz, lx, lz = hexa.x, hexa.z, l.x, l.z\n        if cc.invert then hx, hz, lx, lz = 200 - hx, 184 - hz, 200 - lx, 184 - lz end\n        return {x = hx + (lx - hx) / 3, z = hz + (lz - hz) / 3}\n    end\n    cc.spots = {alpha = spot(linked(F)), beta = spot(linked(E))}\n    TensorCore.timelineLogToFile(string.format('[P12S ClassicalConcepts] column=%d alpha=%s beta=%s\\n', cc.col, cc.spots.alpha and string.format('%.1f,%.1f', cc.spots.alpha.x, cc.spots.alpha.z) or 'nil', cc.spots.beta and string.format('%.1f,%.1f', cc.spots.beta.x, cc.spots.beta.z) or 'nil'))\nend\nlocal ab = data.p12s_ab\nlocal alpha = ab == 'alpha' or TensorCore.hasBuff(p, 3560)\nlocal beta = ab == 'beta' or TensorCore.hasBuff(p, 3561)\nlocal function arrow(s, color)\n    if not s then return end\n    local target = {x = s.x, y = p.pos.y, z = s.z}\n    local dist = TensorCore.getDistance2d(p.pos, target)\n    if dist < 1.2 then return end\n    TensorCore.getStaticDrawer(color, 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\nend\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nlocal yellow = GUI:ColorConvertFloat4ToU32(1, 0.9, 0.2, 0.6)\nif alpha then arrow(cc.spots.alpha, green)\nelseif beta then arrow(cc.spots.beta, green)\nelse arrow(cc.spots.alpha, yellow) arrow(cc.spots.beta, yellow) end\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1296.8,
				name = "[P12S Draw] Classical Concepts 2 arrow to safe spot",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 14,
				timerStartOffset = -2,
				uuid = "3b8806dc-120e-cdb6-a65a-4b286e77f022",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.p12s_ab = eventArgs.sourceEntityContentID == 12384 and 'alpha' or 'beta'\nTensorCore.timelineLogToFile(string.format('[P12S Alpha/Beta] tether from %d = %s\\n', eventArgs.sourceEntityContentID, data.p12s_ab))\nself.used = true",
							conditions = 
							{
								
								{
									"f9207390-cca5-69bd-82e2-004d2efccf1d",
									true,
								},
							},
							name = "Remember Alpha/Beta",
							uuid = "b14c86c3-592e-973a-b1dc-01f51bf8056b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nlocal c = eventArgs.sourceEntityContentID\nreturn not not (p and eventArgs.newTargetID == p.id and (c == 12384 or c == 12386))",
							dequeueIfLuaFalse = true,
							name = "Concept shape tethered to me",
							uuid = "f9207390-cca5-69bd-82e2-004d2efccf1d",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 15,
				loop = true,
				mechanicTime = 1296.8,
				name = "[P12S Draw] Classical Concepts 2 Alpha/Beta tether",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 22,
				timerStartOffset = -3,
				uuid = "f1f95130-54d8-166c-aa12-b1dacf35d658",
				version = 2,
			},
		},
	},
	[126] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "72660bec-2764-0728-17a9-f7929a6d323c",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "84557113-b8da-d15e-bdae-d3b378cb10ed",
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
							actionLua = "-- Palladian Ray: the baited cones (33572) have locked in; the rest follow 1.6 s later, so move away now.\nTensorCore.addAlertText(1500, 'MOVE', 1, 2, true, 75)\nTensorCore.timelineLogToFile('[P12S Palladian Ray] baited cones locked, move callout\\n')\nself.used = true",
							conditions = 
							{
								
								{
									"7c9931d1-cdaf-0638-ac85-49715739f81d",
									true,
								},
							},
							name = "Move callout",
							uuid = "35cdf1f9-3cd5-ba6e-91be-8aa760af4d3a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return not not (eventArgs.spellID == 33572)",
							dequeueIfLuaFalse = true,
							name = "Palladian Ray baited cones",
							uuid = "7c9931d1-cdaf-0638-ac85-49715739f81d",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				mechanicTime = 1322.7,
				name = "[P12S Callout] Palladian Ray move (2)",
				timeRange = true,
				timelineIndex = 126,
				timerEndOffset = 4,
				timerStartOffset = -8,
				uuid = "9d6dcb9d-96e3-faf0-966b-3794941cee92",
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
				displayPath = "Draws",
				eventType = 12,
				execute = "-- Palladian Ray 2 (after Classical Concepts 2, inverted positions: (200 - x, 184 - z)): same logic as Palladian Ray 1 (Alpha/Beta from the snapshot, else the live buff); row z values estimated.\nlocal col = data.p12s_col\nif not col then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal x = 200 - (88 + col * 8)\nlocal function arrow(z, color)\n    local target = {x = x, y = p.pos.y, z = 184 - z}\n    local dist = TensorCore.getDistance2d(p.pos, target)\n    if dist < 1.2 then return end\n    TensorCore.getStaticDrawer(color, 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\nend\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nlocal yellow = GUI:ColorConvertFloat4ToU32(1, 0.9, 0.2, 0.6)\nlocal ab = data.p12s_ab\nlocal alpha = ab == 'alpha' or TensorCore.hasBuff(p, 3560)\nlocal beta = ab == 'beta' or TensorCore.hasBuff(p, 3561)\nif alpha then arrow(88, green)\nelseif beta then arrow(96, green)\nelse arrow(88, yellow) arrow(96, yellow) end\n",
				executeType = 2,
				loop = true,
				mechanicTime = 1322.7,
				name = "[P12S Draw] Palladian Ray 2 arrow to column spot",
				timeRange = true,
				timelineIndex = 126,
				timerEndOffset = 0.3,
				timerStartOffset = -6,
				uuid = "99d2d316-02d4-775c-8c5b-b1e0cb304aa4",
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
				name = "store\\anyone\\savage3\\p12s",
				uuid = "0eddccda-bfbe-46ae-851d-bf948f2e94ea",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[133] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "130837be-a9fb-e792-9fde-afecc6a3230e",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[135] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "330de1e0-9c42-0b3c-68d3-9fc2cc5b5f70",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[144] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "b954c100-7553-0384-ea50-a50e3e6bdb10",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[145] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "a76dc177-f4d3-558b-3c1d-d39d63b3a3c7",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[148] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "a37a8294-aec1-3530-f081-09daf34a71e4",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[150] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "a64ffd9d-155b-ada9-d5a9-26630dd8d46d",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[152] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "098c6bf3-8994-ea2f-4ec5-09cd48f5eb03",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[154] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "26efb581-ba62-9205-0f41-e357a06361d1",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[155] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "873062c2-3994-37f6-14b1-1ee0f3fc7592",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[157] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "5a3b0b70-cf56-bbb4-a24e-2ff2774a7c00",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[158] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "9b65b9d5-e603-37f1-cfe6-793b11f40a65",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[160] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "c59f0af6-34a0-1ff2-52fc-7a986f7d26c6",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	[162] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage3\\p12s",
				uuid = "5b618eb4-a703-0ee0-2233-f0aabf539184",
			},
			inheritanceRoot = "store\\anyone\\savage3\\p12s",
			objectType = "folder",
		},
	},
	inheritedProfiles = 
	{
		"store\\anyone\\savage3\\p12s",
	},
	timelineName = "p12s",
	version = "1.0.3",
}



return tbl