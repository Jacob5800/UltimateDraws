local tbl = 
{
	
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "3a2c7a86-a4d6-c682-bc4b-b7f4f41180d6",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "cdcd6192-3512-85a3-873c-c4356558ac32",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Setup and cleanup",
				uuid = "912e614e-d89f-cc45-bed9-2e059ccbbba6",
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
				execute = "-- ACR4 AutoSim only: other users keep their prepull/duty helpers.\nlocal A=TensorCore.API.TensorACR\nlocal ok,v=pcall(function() return A.isAutoSimCapable()==true and A.isAutoSimReady()==true end)\nif not (ok and v==true) then return end\ngStartCombat=false\nif AnyoneCore.Settings.PrepullHelper and AnyoneCore.Settings.DutyHelper then\n AnyoneCore.Settings.PrepullHelper.enabled=false\n AnyoneCore.Settings.DutyHelper.enabled=false\n self.used=true\nend",
				executeType = 2,
				mechanicTime = 12,
				name = "AutoSim | Disable encounter helpers",
				timeRange = true,
				timelineIndex = 1,
				timerStartOffset = -120,
				uuid = "3868d01d-3b83-4388-9b6b-ded099a19050",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.p8sPrecast;if s then s.cancelled=true end\nself.used=true",
							name = "Cancel countdown selection",
							uuid = "e54428a6-eca5-4a98-8114-971f8e7d2759",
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
				mechanicTime = 12,
				name = "[P8S] Countdown target cancellation",
				timeRange = true,
				timelineIndex = 1,
				timerStartOffset = -120,
				uuid = "89807fe3-ddf2-666c-9adb-4fb86db93331",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "gStartCombat=false\nAnyoneCore.Settings.PrepullHelper.enabled=false\nAnyoneCore.Settings.DutyHelper.enabled=false\ndata.p8sPrecast={deadline=eventArgs.timeQueued+eventArgs.time*1000,cancelled=false}\nself.used=true",
							conditions = 
							{
								
								{
									"a2dec51f-2e15-f315-b541-84ec25258e80",
									true,
								},
								
								{
									"ca2a280e-ee84-c6ad-983c-da20883bad1b",
									false,
								},
							},
							name = "Keep Start Combat off",
							uuid = "fd117355-afd4-5182-8137-e41c4b35e57e",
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
									"a2dec51f-2e15-f315-b541-84ec25258e80",
									true,
								},
								
								{
									"ca2a280e-ee84-c6ad-983c-da20883bad1b",
									false,
								},
								
								{
									"c971cd8d-492c-ed1a-b8e9-a7b11ac96440",
									true,
								},
								
								{
									"27eb288a-c8db-a55f-9e03-8a044bea8f8f",
									true,
								},
							},
							name = "Select boss for precast",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "5024f21d-9cac-5ce9-ad00-a53e692df7f0",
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
							uuid = "ca2a280e-ee84-c6ad-983c-da20883bad1b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.p8sPrecast\nreturn not not (s and not s.cancelled and Now()<s.deadline)",
							name = "Countdown still active",
							uuid = "c971cd8d-492c-ed1a-b8e9-a7b11ac96440",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nlocal p=TensorCore.mGetPlayer()\nreturn not not (e and p and (e.contentid==11399 or e.contentid==11402) and e.attackable and e.targetable and e.hp.current>0 and TensorCore.getDistance2d(p.pos,e.pos)<=60+e.hitradius)",
							name = "Hephaistos in range",
							uuid = "c900d1e4-72ee-ba96-bedd-c86e89fd510c",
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
									"c900d1e4-72ee-ba96-bedd-c86e89fd510c",
									true,
								},
							},
							filterTargetType = "Enemy",
							name = "Nearest eligible boss",
							uuid = "27eb288a-c8db-a55f-9e03-8a044bea8f8f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local A=TensorCore.API.TensorACR\nlocal ok,v=pcall(function() return A.isAutoSimCapable()==true and A.isAutoSimReady()==true end)\nreturn ok and v==true",
							name = "ACR4 AutoSim ready",
							uuid = "a2dec51f-2e15-f315-b541-84ec25258e80",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				eventType = 16,
				loop = true,
				mechanicTime = 12,
				name = "[P8S] Countdown boss targeting",
				timeRange = true,
				timelineIndex = 1,
				timerStartOffset = -120,
				uuid = "82dc35d0-c501-0bad-ace3-69468bf0cbdd",
				version = 2,
			},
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
									"983c18a0-ab1e-3d66-ab13-dce5622c1bb5",
									true,
								},
								
								{
									"cccd225e-744f-3abb-a5e3-7db970f59b39",
									true,
								},
								
								{
									"e578ed33-2274-8044-a3b3-1ac4c2355cf7",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "True North",
							uuid = "a4e257ee-244b-56d0-a618-458bca65777c",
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
									"983c18a0-ab1e-3d66-ab13-dce5622c1bb5",
									true,
								},
								
								{
									"8fd551ed-1d8b-aa5a-a3d8-dcbf31ac0dd8",
									true,
								},
								
								{
									"6ae19ba1-6443-a406-8951-def6231a70d2",
									true,
								},
								
								{
									"b9039bd4-0d28-95fb-9942-a8960b17f02d",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Slither to Hephaistos",
							targetType = "Current Target",
							uuid = "b1317a4a-1600-9ef4-8e63-b0527016506f",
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
									"983c18a0-ab1e-3d66-ab13-dce5622c1bb5",
									true,
								},
								
								{
									"3289023b-20a6-3f82-bf23-12fd3d2cfd02",
									true,
								},
								
								{
									"6ae19ba1-6443-a406-8951-def6231a70d2",
									true,
								},
								
								{
									"b9039bd4-0d28-95fb-9942-a8960b17f02d",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Gyoten to Hephaistos",
							targetType = "Current Target",
							uuid = "e4425bda-bd49-daa4-904c-2250bc9074a9",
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
									"983c18a0-ab1e-3d66-ab13-dce5622c1bb5",
									true,
								},
								
								{
									"80833087-9296-8b6d-beef-1976f50945e9",
									true,
								},
								
								{
									"6ae19ba1-6443-a406-8951-def6231a70d2",
									true,
								},
								
								{
									"b9039bd4-0d28-95fb-9942-a8960b17f02d",
									true,
								},
							},
							name = "Face Hephaistos",
							uuid = "171e31ab-3d20-076f-a4e7-6901c8b8dafe",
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
									"983c18a0-ab1e-3d66-ab13-dce5622c1bb5",
									true,
								},
								
								{
									"80833087-9296-8b6d-beef-1976f50945e9",
									true,
								},
								
								{
									"6ae19ba1-6443-a406-8951-def6231a70d2",
									true,
								},
								
								{
									"b9039bd4-0d28-95fb-9942-a8960b17f02d",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Hell's Ingress toward Hephaistos",
							uuid = "7535d7f5-b88a-f376-ac1d-00f09d3983cd",
							version = 2.1,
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
							uuid = "cccd225e-744f-3abb-a5e3-7db970f59b39",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.p8sPrecast\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn not not (s and not s.cancelled and left<=2000 and left>1000)",
							name = "Countdown 2s",
							uuid = "e578ed33-2274-8044-a3b3-1ac4c2355cf7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.p8sPrecast\nlocal left=eventArgs.timeQueued+eventArgs.time*1000-Now()\nreturn not not (s and not s.cancelled and left<=500 and left>-100)",
							name = "Countdown 0.5s",
							uuid = "6ae19ba1-6443-a406-8951-def6231a70d2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not not (t and (t.contentid==11399 or t.contentid==11402) and t.targetable and t.attackable)",
							name = "Hephaistos targeted",
							uuid = "b9039bd4-0d28-95fb-9942-a8960b17f02d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==41",
							name = "VPR",
							uuid = "8fd551ed-1d8b-aa5a-a3d8-dcbf31ac0dd8",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==34",
							name = "SAM",
							uuid = "3289023b-20a6-3f82-bf23-12fd3d2cfd02",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==39",
							name = "RPR",
							uuid = "80833087-9296-8b6d-beef-1976f50945e9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local A=TensorCore.API.TensorACR\nlocal ok,v=pcall(function() return A.isAutoSimCapable()==true and A.isAutoSimReady()==true end)\nreturn ok and v==true",
							name = "ACR4 AutoSim ready",
							uuid = "983c18a0-ab1e-3d66-ab13-dce5622c1bb5",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				eventType = 16,
				mechanicTime = 12,
				name = "[P8S] Prepull True North and gap closer",
				timeRange = true,
				timelineIndex = 1,
				timerStartOffset = -120,
				uuid = "e06bb9c3-df77-ff55-86da-c3162eb4a65a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local want = {[31044] = 'Genesis of Flame', [31199] = 'Aioniopyr'}\nfor id, label in pairs(want) do\n    MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] = {label = label, source = 'P8S Reactions (EU Savage)'}\nend\nself.used = true",
							conditions = 
							{
								
								{
									"c3f61749-78e6-b431-ba53-82f36b4e93af",
									true,
								},
							},
							name = "Blacklist P8S actions",
							uuid = "9cfc93fb-5101-d628-a92f-5101dcdcf641",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local bl = MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif type(bl) ~= 'table' then return false end\nlocal want = {[31044] = 'Genesis of Flame', [31199] = 'Aioniopyr'}\nfor id, label in pairs(want) do\n    local e = bl[id]\n    if not (type(e) == 'table' and e.label == label and e.source == 'P8S Reactions (EU Savage)') then return true end\nend\nreturn false",
							name = "Blacklist entry missing",
							uuid = "c3f61749-78e6-b431-ba53-82f36b4e93af",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				mechanicTime = 12,
				name = "[Utility] P8S Moogle Telegraphs blacklist",
				throttleTime = 5000,
				timeRange = true,
				timelineIndex = 1,
				timerStartOffset = -120,
				uuid = "6c1a76d3-5e97-eee2-a004-ab8849b37fa8",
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
				execute = "-- [AA] Autosim - P8S: one shared schedule for every AutoSim job. Clock: seconds since combat start\n-- (acr.getAutoSimTime()), the SECOND timestamp column of the debug logs. Entities by content ID:\n-- Hephaistos 11399 (first half, model 15049), Hephaistos 11402 (second half, model 15077).\n-- Sources (debug logs 10-10-2026 and 15-11-2026): 11399 untargetable (phase end) at combat 125.203 / 125.109 / 125.281 / 133.297, mean 127.2 (n=4).\n-- 11402 targetable 186.500 / 186.422 / 186.594 / 194.704 = 61.30 / 61.31 / 61.31 / 61.41 s later, mean 61.33.\n-- Second half kill: Hephaistos 11402 untargetable at P2 time 97.078 / 117.078 / 115.547 / 104.250 / 104.178, mean 107.6 (n=5, replays that start at the second half; P2 time 0 = 11402 targetable, a full run's first auto attack is 3.98 s after targetable vs 4.06 s in the replays).\n-- Not modelled: raid-buff windows beyond the opener, Gorgon adds (targetable 96.6-123.7 in the first half), movement windows, the later phase (timeline 5000+).\nlocal acr = TensorCore.API.TensorACR\nlocal job = TensorCore.mGetPlayer().job\n-- Planning preference, not a boss modifier: neutral until the user states a raid-buff strength.\nlocal raidBuffWeight = 1.0\nlocal function live(content)\n    for id, _ in pairs(TensorCore.entityList(\"contentid=\" .. content)) do\n        local e = TensorCore.mGetEntity(id)\n        if e and e.targetable and e.attackable and e.hp and e.hp.current > 0 then return id end\n    end\nend\n-- Replays can start in the second half (11402 targetable, 11399 not): then P2 start is combat 0.\nlocal startP2 = live(11402) ~= nil and live(11399) == nil\nlocal P1E = 127.2            -- Hephaistos 11399 untargetable\nlocal P2S = startP2 and 0 or (P1E + 61.33)   -- Hephaistos 11402 targetable\nlocal KILL = P2S + 107.6     -- Hephaistos 11402 untargetable (kill)\nlocal aoeTypes = {\n    \"SelfCircle5Yd\", \"SelfCircle8Yd\", \"Cone8Yd\", \"Cone12Yd\", \"Line10Yd\", \"Line15Yd\", \"Line25Yd\",\n    \"TargetCircle5YdRange3Yd\", \"TargetCircle5YdRange5Yd\", \"TargetCircle5YdRange20Yd\",\n    \"TargetCircle5YdRange25Yd\", \"TargetCircle8YdRange25Yd\",\n}\ndata.p8s_autosim = {\n    version = 1,\n    done = {},\n    kill_time = KILL,\n    hp_anchors = {P1E, KILL},\n    anchors = {\n        p1_end = {t = P1E, model = 15049, up = false},\n        p2_start = {t = P2S, model = 15077, up = true, after = \"p1_end\"},\n    },\n}\nlocal forecast = data.p8s_autosim\nif startP2 then forecast.done.p1_end = true; forecast.done.p2_start = true end\nfunction forecast.build()\n    local s = {}\n    if not startP2 then\n        s[#s + 1] = {\"FullDowntime\", P1E, P2S, 1, 0}\n        s[#s + 1] = {\"TargetLifetime\", 0, P1E, 1, 0}\n        s[#s + 1] = {\"DotAvailability\", 0, P1E - 0.5, 1, 0}\n        s[#s + 1] = {\"RaidBuff\", 2.0, 22.0, raidBuffWeight, 0}\n    end\n    s[#s + 1] = {\"TargetLifetime\", P2S, KILL, 1, 0}\n    s[#s + 1] = {\"DotAvailability\", P2S, KILL, 1, 0}\n    forecast.schedule = s\nend\n-- TensorCore 0.3.63 rejects phases over a maximum length, which aborts the whole schedule.\n-- Split longer windows into equal back-to-back parts so the full window stays covered.\nlocal maxPhaseLength = {GroundFieldMovement = 8, CasterDowntime = 30, MeleeDowntime = 30, Positional = 30,\n    Range6Yd = 30, Range8Yd = 30, RaidBuff = 60, FullDowntime = 150, BossModifier = 150, Stun = 150}\nlocal function addPhase(kind, start, finish, value, slot, group)\n    local api = TensorCore.API.TensorACR\n    local maxLength = maxPhaseLength[kind]\n    local parts = maxLength and math.max(1, math.ceil((finish - start) / (maxLength - 0.01))) or 1\n    local from = start\n    for part = 1, parts do\n        local to = part == parts and finish or start + (finish - start) * part / parts\n        api.addAutoSimPhase(kind, from, to, value, slot, group)\n        from = to\n    end\nend\nfunction forecast.apply(anchor, actual)\n    local api = TensorCore.API.TensorACR\n    forecast.build()\n    api.setAutoSimKillTime(actual + forecast.kill_time - anchor)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    api.clearAutoSimPhases(\"CasterDowntime\")\n    api.clearAutoSimPhases(\"RaidBuff\")\n    for i = 1, #aoeTypes do api.clearAutoSimPhases(aoeTypes[i]) end\n    for slot = 0, 5 do\n        api.clearAutoSimPhases(\"TargetLifetime\", slot)\n        api.clearAutoSimPhases(\"DotAvailability\", slot)\n        if job == 25 then api.clearAutoSimPhases(\"DotAvailability\", slot, 1) end\n    end\n    local s = forecast.schedule\n    for i = 1, #s do\n        local w = s[i]\n        if w[3] > anchor then\n            local sourceStart = w[2]\n            if w[1] == \"FullDowntime\" then sourceStart = sourceStart - 0.5 end\n            local start = actual + math.max(0, sourceStart - anchor)\n            if w[1] == \"TargetLifetime\" then start = actual + w[2] - anchor end\n            local finish = actual + w[3] - anchor\n            addPhase(w[1], start, finish, w[4], w[5])\n            if w[1] == \"FullDowntime\" then addPhase(\"CasterDowntime\", start, finish, 1, 0) end\n            if job == 25 and w[1] == \"DotAvailability\" then addPhase(w[1], start, finish, w[4], w[5], 1) end\n        end\n    end\n    api.clearAutoSimUncertainty()\n    api.addAutoSimUncertainty(actual, 0.5)\n    for i = 1, #forecast.hp_anchors do\n        local h = forecast.hp_anchors[i]\n        if h > anchor + 0.01 then\n            api.addAutoSimUncertainty(actual + h - anchor, 10)\n            break\n        end\n    end\n    forecast.anchor = anchor\n    forecast.actual = actual\nend\nfunction forecast.match(key, args)\n    local a = forecast.anchors[key]\n    if a == nil or forecast.done[key] or args.isTargetable ~= a.up then return false end\n    if a.after and not forecast.done[a.after] then return false end\n    return Argus.getEntityModel(args.entityID) == a.model\nend\nfunction forecast.reanchor(key, entityID)\n    local api = TensorCore.API.TensorACR\n    local actual = api.getAutoSimTime()\n    if actual <= 0 then return end\n    local a = forecast.anchors[key]\n    forecast.done[key] = true\n    if key == \"p2_start\" then api.setAutoSimTarget(0, entityID) end\n    TensorCore.timelineLogToFile(string.format(\"[P8S AutoSim] reanchor %s anchor=%.3f actual=%.3f\\n\", key, a.t, actual))\n    forecast.apply(a.t, actual)\nend\nlocal boss = live(11402) or live(11399)\nif boss then acr.setAutoSimTarget(0, boss) end\nTensorCore.timelineLogToFile(string.format(\"[P8S AutoSim] baseline startP2=%s boss=%s kill=%.1f\\n\", tostring(startP2), tostring(boss), KILL))\nforecast.apply(0, 0)\nself.used = true\n",
				executeType = 2,
				mechanicTime = 12,
				name = "AutoSim | P8S baseline",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 5100,
				timerStartOffset = -120,
				uuid = "55b03243-f9f1-c7f7-a141-16d21cba559f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Gorgon content ID 11517: short-lived adds (targetable about 27 s) that BRD/BLM/SAM/RPR DoTs should not be spent on.\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal ids={11517}\nlocal label='[AA] Autosim P8S gorgons'\nlocal A=api\nlocal ok,t=pcall(function() if A.isAutoSimCapable()==true and A.isAutoSimReady()==true then return A.getAutoSimTime() end return 0 end)\nif not ok or type(t)~='number' then t=0 end\nlocal eligible=(p.job==23 or p.job==25 or p.job==34 or p.job==39) and t<170\nlocal st=P8SAutoSimDoT\nif st and (not eligible or st.job~=p.job) then\n for id,s in pairs(st.entries or {}) do\n  local e=s.entry\n  if e and e.enabled and e.allowIfTarget==false and e.allowSmartDoT==false then\n   if s.created then\n    e.enabled=false\n    if p.job==st.job and api.getBlacklistEntry(id) then\n     local cur=api.addBlacklistEntry(id)\n     if cur==e and cur.name==label then api.deleteBlacklistEntry(id) end\n    end\n   else e.enabled=s.enabled;e.allowIfTarget=s.allowIfTarget;e.allowSmartDoT=s.allowSmartDoT end\n  end\n end\n P8SAutoSimDoT=nil;st=nil\nend\nif eligible and not st then\n -- recorded before the attempt so an unsupported ACR is not retried every update\n P8SAutoSimDoT={job=p.job,entries={}}\n for _,id in ipairs(ids) do\n  local supported,exists=pcall(api.getBlacklistEntry,id)\n  if supported then\n   local ok2,e=pcall(api.addBlacklistEntry,id,label)\n   if ok2 and e then\n    P8SAutoSimDoT.entries[id]={entry=e,created=not exists,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\n    e.enabled=true;e.allowIfTarget=false;e.allowSmartDoT=false\n   end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7e3bbac7-56f2-2bb2-9fb4-91f8ae1f9573",
									true,
								},
							},
							name = "Apply or restore Gorgon blacklist",
							uuid = "4da2b085-8d4c-1e81-ac94-a8f00f989eed",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nif not p then return false end\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(function() if A.isAutoSimCapable()==true and A.isAutoSimReady()==true then return A.getAutoSimTime() end return 0 end)\nif not ok or type(t)~='number' then t=0 end\n-- Gorgons only exist in the first half (targetable 96.6-123.7 s); the entry is released after 170 s of combat.\nlocal eligible=(p.job==23 or p.job==25 or p.job==34 or p.job==39) and t<170\nlocal st=P8SAutoSimDoT\nif st then return not eligible or st.job~=p.job end\nreturn eligible==true",
							dequeueIfLuaFalse = true,
							name = "Setup or cleanup due",
							uuid = "7e3bbac7-56f2-2bb2-9fb4-91f8ae1f9573",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				loop = true,
				mechanicTime = 12,
				name = "[P8S AutoSim] Gorgon DoT blacklist",
				throttleTime = 2000,
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 260,
				timerStartOffset = -120,
				uuid = "ff425807-5799-a7d1-a879-472c0a9833c8",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if not P8SAutoSimConfig then\n local C={na=false}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n C.path=folder..[[AA-Autosim-P8S.lua]]\n if FileExists(C.path) then\n  local s=FileLoad(C.path)\n  if type(s)=='table' and type(s.na)=='boolean' then C.na=s.na end\n end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(C.path,{na=C.na})\n end\n P8SAutoSimConfig=C\nend\nlocal C=P8SAutoSimConfig\nlocal ch,any\nGUI:SetNextWindowSize(360,0,GUI.SetCond_FirstUseEver)\nif GUI:Begin('[AA] Autosim P8S',true) then\n C.na,ch=GUI:Checkbox('NA data centre strats (off = EU)',C.na);any=any or ch\n GUI:TextWrapped('Natural Alignment Fire/Ice: EU = P2 Unsynced Cheese spots (alignment targets D, others 4, tanks A for Fire and 3 for Ice, from your number marks). NA = callouts only.')\nend\nGUI:End()\nif any then C.save() end",
							conditions = 
							{
								
								{
									"80742964-bc62-711d-b152-d21024893666",
									true,
								},
							},
							name = "Settings window",
							uuid = "305fc71a-8b18-065b-b520-2f42c8274344",
							version = 2.1,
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
							uuid = "80742964-bc62-711d-b152-d21024893666",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 13,
				loop = true,
				mechanicTime = 12,
				name = "[P8S AutoSim] Settings",
				timeRange = true,
				timelineIndex = 1,
				timerStartOffset = -120,
				uuid = "7118ab48-ad3f-c93f-9253-168ce98ef4c6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "723b413d-0494-2898-b46e-b556707d1b35",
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
				execute = "-- Wipe/reset: drop per-pull P8S draw state (gorgon order and gaze count, status log flag, tankbuster circles, Natural Alignment, clone lanes).\ndata.p8s_gorgons = nil\ndata.p8s_gazeN = nil\ndata.p8s_gseen = nil\ndata.p8s_tyrant = nil\ndata.p8s_na = nil\ndata.p8s_naC = nil\ndata.p8s_naMe = nil\ndata.p8s_fi = nil\ndata.p8s_lanes = nil\ndata.p8s_flareAt = nil\n",
				executeType = 2,
				loop = true,
				mechanicTime = 12,
				name = "[P8S Draw] Clear mechanic state on wipe",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 5100,
				timerStartOffset = -120,
				uuid = "d17bceff-4213-c2e0-9c86-577624f8ec4c",
				version = 2,
			},
		},
	},
	
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "26a4becd-7229-fef9-ea14-4dbf760ab49d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	}, 
	[6] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "3c24f091-087c-b5b5-96f7-c8cbd170b5a1",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[9] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "8fd6e02e-45ee-a49a-cf96-5d4c9674d3be",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[10] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "b9c22d68-aa0f-218c-8ab6-eea2d6af3fb8",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[11] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "457fbc2d-f869-e9f1-f5ad-729fb68a1d3d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[12] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "1b420566-d34b-2e9a-aae1-0fd4e0491676",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[14] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f0bfc58c-7311-8968-cbd0-0e2ee17cc4dc",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[15] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "3a6705cd-e407-ed77-bd73-a490d512b425",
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
				execute = "-- Gorgon phase (BossMod Snake1 / PetrifactionCommon): only my OWN preview.\n-- Eye of the Gorgon (3351): petrifying cone 25 yalms, 45 deg half angle (BossMod draws it with a 45 deg half angle) from me along my facing.\n-- Blood of the Gorgon (3326): poison circle radius 5 on me. First in line (3004) / second in line (3005): Moogle enemy style when it is my turn, green while I am second and the first pair has not resolved.\n-- Status IDs are from BossMod; they were not present in the old debug logs, so the first time one is seen on me it is written to the timeline log.\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal eye = TensorCore.hasBuff(p, 3351)\nlocal blood = TensorCore.hasBuff(p, 3326)\nif not eye and not blood then return end\nlocal second = TensorCore.hasBuff(p, 3005)\nif not data.p8s_gseen then\n    data.p8s_gseen = true\n    TensorCore.timelineLogToFile(string.format('[P8S Gorgon] my statuses eye=%s blood=%s first=%s second=%s\\n', tostring(eye), tostring(blood), tostring(TensorCore.hasBuff(p, 3004)), tostring(second)))\nend\nlocal delayed = second and (data.p8s_gazeN or 0) < 2\nlocal drawer\nif delayed then\n    drawer = TensorCore.getCachedFlatDrawer(0x3333CC33, 0x3333CC33, 0x3333CC33, 0xCC33CC33, 1.5)\nelse\n    drawer = TensorCore.getMoogleFlatDrawer()\nend\nif eye then\n    drawer:addCone(p.pos.x, p.pos.y, p.pos.z, 25, math.pi / 2, p.pos.h, false)\nelse\n    drawer:addCircle(p.pos.x, p.pos.y, p.pos.z, 5, false)\nend\n",
				executeType = 2,
				loop = true,
				mechanicTime = 106.1,
				name = "[P8S Draw] Into the Shadows my petrify cone / explode preview",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 36,
				uuid = "14e7b8f7-b79f-5dc0-bbf4-3533c228a0ba",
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
				name = "store\\anyone\\savage2\\p8s",
				uuid = "19fbd29a-d491-6166-97d7-33f0fd30942a",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[17] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f43190b7-863b-1b63-06f3-a2d5d4346b47",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "53e0de03-d9c1-c5e6-b9b3-76c35ad22d79",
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
							actionLua = "data.p8s_gorgons = data.p8s_gorgons or {}\ndata.p8s_gorgons[#data.p8s_gorgons + 1] = eventArgs.entityID\nself.used = true",
							conditions = 
							{
								
								{
									"e6ff8d17-8e2d-701b-b8b9-63276bd84232",
									true,
								},
							},
							name = "Remember gorgon order",
							uuid = "c14f7cd3-2c31-3601-bd9e-9c988452a3ff",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.spellID == 31019 and eventArgs.entityContentID == 11517",
							dequeueIfLuaFalse = true,
							name = "Gorgon Petrifaction",
							uuid = "e6ff8d17-8e2d-701b-b8b9-63276bd84232",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 126.2,
				name = "[P8S] Gorgon petrify order",
				timeRange = true,
				timelineIndex = 17,
				timerEndOffset = 12,
				timerStartOffset = -12,
				uuid = "9a2f11d9-d588-1e0f-8b80-c0d1ed1ef9b9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.p8s_gazeN = (data.p8s_gazeN or 0) + 1\nself.used = true",
							conditions = 
							{
								
								{
									"9418f0a7-ad2d-e3e6-b62d-aa5f76c94dfb",
									true,
								},
							},
							name = "Count gaze",
							uuid = "8c80b183-60b1-b57f-991e-038b3fb893ca",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.spellID == 26404 and eventArgs.entityContentID == 11517",
							dequeueIfLuaFalse = true,
							name = "Petrifaction gaze",
							uuid = "9418f0a7-ad2d-e3e6-b62d-aa5f76c94dfb",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 126.2,
				name = "[P8S] Gorgon gaze resolved",
				timeRange = true,
				timelineIndex = 17,
				timerEndOffset = 22,
				timerStartOffset = -2,
				uuid = "9b438881-cc39-c58f-9817-be3716eb87f6",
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
				execute = "-- Petrifaction gaze: turn away from the two gorgons whose gaze resolves next (cast order from '[P8S] Gorgon petrify order', gaze count from '[P8S] Gorgon gaze resolved').\nlocal g = data.p8s_gorgons\nif not g then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal n = data.p8s_gazeN or 0\nlocal sx, sz, fx, fz, c = 0, 0, nil, nil, 0\nfor i = n + 1, math.min(n + 2, #g) do\n    local e = TensorCore.mGetEntity(g[i])\n    if e then\n        local dx, dz = e.pos.x - p.pos.x, e.pos.z - p.pos.z\n        local l = math.sqrt(dx * dx + dz * dz)\n        if l > 0.1 then\n            dx, dz = dx / l, dz / l\n            sx, sz = sx + dx, sz + dz\n            if not fx then fx, fz = dx, dz end\n            c = c + 1\n        end\n    end\nend\nif c == 0 then return end\nlocal l = math.sqrt(sx * sx + sz * sz)\nlocal ax, az\nif l < 0.5 then ax, az = -fz, fx else ax, az = -sx / l, -sz / l end\nPlayer:SetFacing(p.pos.x + ax * 10, p.pos.y, p.pos.z + az * 10)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 126.2,
				name = "[P8S] Look away from first gorgon pair",
				throttleTime = 50,
				timeRange = true,
				timelineIndex = 17,
				timerEndOffset = 1.4,
				timerStartOffset = -5.2,
				uuid = "96067050-81c6-aed3-99f7-e168a220df7e",
				version = 2,
			},
		},
	},
	[19] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "dc89e3b5-ff86-88f9-b0da-a7d72fbe0445",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[20] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "a2665dc5-5e88-dc89-ed9c-9c7bc48e65d5",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[21] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "d2a02760-e8b2-1cc4-fd92-8a3e5571f6f0",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "8fa4aeaf-e081-3f7f-a969-e7977b49fa41",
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
				execute = "-- Petrifaction gaze: turn away from the two gorgons whose gaze resolves next (cast order from '[P8S] Gorgon petrify order', gaze count from '[P8S] Gorgon gaze resolved').\nlocal g = data.p8s_gorgons\nif not g then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal n = data.p8s_gazeN or 0\nlocal sx, sz, fx, fz, c = 0, 0, nil, nil, 0\nfor i = n + 1, math.min(n + 2, #g) do\n    local e = TensorCore.mGetEntity(g[i])\n    if e then\n        local dx, dz = e.pos.x - p.pos.x, e.pos.z - p.pos.z\n        local l = math.sqrt(dx * dx + dz * dz)\n        if l > 0.1 then\n            dx, dz = dx / l, dz / l\n            sx, sz = sx + dx, sz + dz\n            if not fx then fx, fz = dx, dz end\n            c = c + 1\n        end\n    end\nend\nif c == 0 then return end\nlocal l = math.sqrt(sx * sx + sz * sz)\nlocal ax, az\nif l < 0.5 then ax, az = -fz, fx else ax, az = -sx / l, -sz / l end\nPlayer:SetFacing(p.pos.x + ax * 10, p.pos.y, p.pos.z + az * 10)\n",
				executeType = 2,
				loop = true,
				mechanicTime = 134.2,
				name = "[P8S] Look away from second gorgon pair",
				throttleTime = 50,
				timeRange = true,
				timelineIndex = 21,
				timerEndOffset = 1.6,
				timerStartOffset = -3.2,
				uuid = "55a2d441-ac0b-ea28-921f-90ab885979af",
				version = 2,
			},
		},
	},
	[23] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "1f4f68de-5b2e-a412-4ad6-d440896ad12e",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[24] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "a5398089-5bb5-b9c5-5319-8b2f70dce919",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[25] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "2f62c0c4-8bef-8360-41ba-0272687bd2d4",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "5a058500-90b3-a24b-9d6e-e89839f9f3d6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "e864722f-f4d8-cee7-9d4a-e11233f2d97b",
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
							actionLua = "data.p8s_autosim.reanchor(\"p1_end\", eventArgs.entityID)\nself.used = true",
							conditions = 
							{
								
								{
									"8fb82bf8-2c4c-ad8d-8870-45472384ab79",
									true,
								},
							},
							name = "Apply P1 end forecast",
							uuid = "e2ed0e32-ef9a-3322-ad89-4669abd35a3e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local f = data.p8s_autosim\nreturn not not (f ~= nil and f.version == 1 and f.match(\"p1_end\", eventArgs))",
							dequeueIfLuaFalse = true,
							name = "Hephaistos HP push",
							uuid = "8fb82bf8-2c4c-ad8d-8870-45472384ab79",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				mechanicTime = 150.5,
				name = "AutoSim | Reanchor P1 end",
				timeRange = true,
				timelineIndex = 25,
				timerEndOffset = 45,
				timerStartOffset = -35,
				uuid = "b796a34e-8144-afb6-a515-96fc3bf2c5fb",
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
				name = "store\\anyone\\savage2\\p8s",
				uuid = "33968dcf-64b7-a49b-620c-aae9b348359f",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[27] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "a1df4812-d89e-c4de-5132-93244851b1a2",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[34] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "3ed9f262-6f0c-a2ee-0e70-a8a8ff54c572",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "ef66077b-557f-8696-8194-31b5c554a570",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "0970fceb-b826-c0bf-9842-49a896fa3b45",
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
							actionLua = "data.p8s_autosim.reanchor(\"p2_start\", eventArgs.entityID)\nself.used = true",
							conditions = 
							{
								
								{
									"54be33ec-fe24-40a8-8799-ed5acf61bfb4",
									true,
								},
							},
							name = "Apply P2 start forecast",
							uuid = "b259af91-8ca6-6145-9d4c-58751eef6fa9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local f = data.p8s_autosim\nreturn not not (f ~= nil and f.version == 1 and f.match(\"p2_start\", eventArgs))",
							dequeueIfLuaFalse = true,
							name = "Hephaistos 11402 targetable",
							uuid = "54be33ec-fe24-40a8-8799-ed5acf61bfb4",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				mechanicTime = 213.3,
				name = "AutoSim | Reanchor P2 start",
				timeRange = true,
				timelineIndex = 34,
				timerEndOffset = 30,
				timerStartOffset = -35,
				uuid = "14a7f820-c2ca-1f1e-9212-6e75e3e2d7e1",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Setup and cleanup",
				uuid = "0583b39f-96c2-fb17-8bd0-bbd28080042d",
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
									"e42670b9-d175-0c64-a763-18f0618ec636",
									true,
								},
								
								{
									"9fae7f02-30f4-ebd5-9908-16654e341269",
									true,
								},
								
								{
									"8b0fd59e-2842-f5d2-8283-7c59831663fd",
									true,
								},
							},
							name = "Target Hephaistos 11402",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "7b2f4b8d-bf3c-bd71-a9d9-cece22c737f1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not (t and t.contentid==11402 and t.targetable)",
							dequeueIfLuaFalse = true,
							name = "Not on Hephaistos 11402",
							uuid = "9fae7f02-30f4-ebd5-9908-16654e341269",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn not not (e and e.contentid==11402 and e.attackable and e.targetable and e.hp.current>0)",
							name = "Hephaistos 11402",
							uuid = "0352ef2c-3518-6940-9f09-e1a4d29a4af1",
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
									"0352ef2c-3518-6940-9f09-e1a4d29a4af1",
									true,
								},
							},
							filterTargetType = "Enemy",
							name = "Nearest Hephaistos 11402",
							uuid = "8b0fd59e-2842-f5d2-8283-7c59831663fd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local A=TensorCore.API.TensorACR\nlocal ok,v=pcall(function() return A.isAutoSimCapable()==true and A.isAutoSimReady()==true end)\nreturn ok and v==true",
							name = "ACR4 AutoSim ready",
							uuid = "e42670b9-d175-0c64-a763-18f0618ec636",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				loop = true,
				mechanicTime = 213.3,
				name = "[P8S] Second half start boss targeting",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 34,
				timerEndOffset = 30,
				timerStartOffset = -35,
				uuid = "7a6230fc-fcb0-1f4b-aa8a-3eb5a3d792da",
				version = 2,
			},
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
									"8259eb52-5267-ff95-9e5a-156495835ab7",
									true,
								},
								
								{
									"13097272-52ca-a50b-a517-1b4553e1c9c5",
									true,
								},
								
								{
									"3183fa5b-f788-152c-995c-9d0121e9b166",
									true,
								},
								
								{
									"31a213d5-3d1c-2314-a3a6-3d68fe1b9a2f",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "True North",
							uuid = "9915d3b5-ca01-aab2-b9f6-918a301ed135",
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
									"fdd4f2a2-b1a2-18f4-94e6-78c822e3a36d",
									true,
								},
								
								{
									"13097272-52ca-a50b-a517-1b4553e1c9c5",
									true,
								},
								
								{
									"3183fa5b-f788-152c-995c-9d0121e9b166",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Slither to Hephaistos",
							targetType = "Current Target",
							uuid = "da88527e-671a-7890-85d9-d27a9b1e361c",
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
									"4bbe55b0-b921-acd6-9853-cb0fd13836b6",
									true,
								},
								
								{
									"13097272-52ca-a50b-a517-1b4553e1c9c5",
									true,
								},
								
								{
									"3183fa5b-f788-152c-995c-9d0121e9b166",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Gyoten to Hephaistos",
							targetType = "Current Target",
							uuid = "d03676f3-8939-55e3-8215-b5840fb2f54a",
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
									"f1e15442-8792-215e-8317-c937648e9ecb",
									true,
								},
								
								{
									"13097272-52ca-a50b-a517-1b4553e1c9c5",
									true,
								},
								
								{
									"3183fa5b-f788-152c-995c-9d0121e9b166",
									true,
								},
							},
							name = "Face Hephaistos",
							uuid = "bfa794e2-1d9d-1309-9b49-b19fea48d945",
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
									"f1e15442-8792-215e-8317-c937648e9ecb",
									true,
								},
								
								{
									"13097272-52ca-a50b-a517-1b4553e1c9c5",
									true,
								},
								
								{
									"3183fa5b-f788-152c-995c-9d0121e9b166",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Hell's Ingress toward Hephaistos",
							uuid = "898c50f6-dac1-4bfb-aefc-d897edee4582",
							version = 2.1,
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
							uuid = "8259eb52-5267-ff95-9e5a-156495835ab7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local f = data.p8s_autosim\nif not (f and f.done and f.done.p2_start) then return false end\nlocal t = TensorCore.API.TensorACR.getAutoSimTime()\nreturn not not (t - (f.actual or 0) <= 3)",
							name = "Within 3 s of the second half start",
							uuid = "13097272-52ca-a50b-a517-1b4553e1c9c5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not not (t and t.contentid==11402 and t.targetable and t.attackable)",
							name = "Hephaistos 11402 targeted",
							uuid = "3183fa5b-f788-152c-995c-9d0121e9b166",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not (p and TensorCore.hasBuff(p, 1250))",
							name = "No True North yet",
							uuid = "31a213d5-3d1c-2314-a3a6-3d68fe1b9a2f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==41",
							name = "VPR",
							uuid = "fdd4f2a2-b1a2-18f4-94e6-78c822e3a36d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==34",
							name = "SAM",
							uuid = "4bbe55b0-b921-acd6-9853-cb0fd13836b6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==39",
							name = "RPR",
							uuid = "f1e15442-8792-215e-8317-c937648e9ecb",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				loop = true,
				mechanicTime = 213.3,
				name = "[P8S] Second half start True North and gap closer",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 34,
				timerEndOffset = 30,
				timerStartOffset = -35,
				uuid = "2a8a6e09-0751-471b-92b3-e54fa997a692",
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
				name = "store\\anyone\\savage2\\p8s",
				uuid = "831c3c5f-3006-7deb-e201-576d10b44e2f",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[36] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "000cc994-462b-06b0-8346-0fa60ecd5624",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[37] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "b8830fd9-299c-8b95-20e1-4ba31fa76de9",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[38] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "c605a746-61bf-00fa-bcc8-757418c9fa56",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[41] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "5154f286-c786-2c42-1914-7cb8db550196",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[44] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "8c09f1d7-2375-a1cb-e379-3841b4f92c67",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[45] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "409b133a-89f8-7d4e-23e2-01dc179bfc4a",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[47] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "045ea5ac-ceed-ee90-3f95-d12aecea5efc",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[49] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "a6ff582e-3196-c05a-a25d-0ae07eece27e",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[51] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "7bf62ab9-fe24-5cc5-7906-f7434f8798c9",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[53] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "1ad427bf-0726-479b-02d4-3c0d745d730f",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[55] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "8de29875-00f7-7f89-8336-e41715f3b305",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[56] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "2e3a7e4e-fd9d-4712-d3b2-ecece388f41e",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[58] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "0056374c-a515-9838-857a-2a6ef0fb3c9c",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[61] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "4e51228c-561c-a578-9db4-aa823f0e21dc",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[62] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "51c2edb7-49f2-5233-6b07-e2f931c5c847",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[64] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "a311192d-d34e-4c01-177b-650b141b7a3d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[66] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "2a7d1c63-afaa-5b07-015a-99b5e441a573",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[68] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "a3c889f9-8f46-3905-1902-46b790228409",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[69] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e5e47934-b63e-39a0-3ecc-889a1a4bc444",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[70] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "c895b3ea-ad12-f186-21bf-93a09358a87a",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[71] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "53ec5c07-1762-0003-fac7-93059e630417",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[72] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "0e8fc39c-7ab1-8908-c85c-d41eeedf0cec",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[74] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "13741136-9c59-123a-43cb-b404b0eeaac6",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[75] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "ee345333-e7c7-f0d7-345b-78c994331743",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[77] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "bb9014fd-af0b-6791-5931-530f1e005c0d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[78] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e807d352-02bd-572e-c19d-ff7829c2f5e2",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[79] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "91f1fa0f-6925-1c2b-82cf-6dfd6e053fdf",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[80] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e0ad995f-28a9-be63-1a8c-c1916e45ab2f",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[81] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "9c6b4f62-7700-0466-cb9d-feac5ce62272",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[82] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "16146cd9-a13d-bb2d-5349-4ad77d38cae9",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[83] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "5d9e2694-1580-2c68-07da-6c3a6c5eb324",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[85] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "134ea3ee-75b9-d19a-e632-e30818beaa3e",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[86] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "cdde8c95-9ad8-8cf1-82e3-5a0388b4faa5",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[87] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "ea6d07b0-4c7d-c48c-1894-4b866602f440",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[89] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "060101fa-49e5-4f8e-4d4f-b2d447792e0a",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[90] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "1c797f00-d950-ce54-cebb-b10a5e18f310",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[92] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f1953bfe-b926-ad22-3da9-d8bc192381ce",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[94] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e5cddce4-c646-f270-fd9d-da56d7f49574",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[97] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "bea85fef-60a7-91ab-7f97-0e1d05bd2b3f",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[98] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "b7c1cc58-579f-1a2c-e428-a572299cc8a8",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[104] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "3ab43942-d4d7-3b16-e5c8-5108d791a812",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[105] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e9c033bf-89fc-de93-04a1-fdcd6948edcf",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[108] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "82753826-3a94-d132-4ce5-20d488a3cff6",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[111] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "4a05fcc0-e861-466c-c7f2-421ea8e24f90",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "9986dd61-553c-2135-b186-87c1a561b798",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Setup and cleanup",
				uuid = "39e254e8-153c-6afb-9b62-1ca5df87ddcb",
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
				execute = "-- ACR4 AutoSim only: other users keep their prepull/duty helpers.\nlocal A=TensorCore.API.TensorACR\nlocal ok,v=pcall(function() return A.isAutoSimCapable()==true and A.isAutoSimReady()==true end)\nif not (ok and v==true) then return end\ngStartCombat=false\nif AnyoneCore.Settings.PrepullHelper and AnyoneCore.Settings.DutyHelper then\n AnyoneCore.Settings.PrepullHelper.enabled=false\n AnyoneCore.Settings.DutyHelper.enabled=false\n self.used=true\nend",
				executeType = 2,
				mechanicTime = 5049.5,
				name = "AutoSim | P2 replay start disable encounter helpers",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 60,
				timerStartOffset = -60,
				uuid = "d662c177-aa62-eb9d-b508-797883936820",
				version = 2,
			},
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
									"e4bd59ee-0d6e-2cf9-92f2-54170062a86d",
									true,
								},
								
								{
									"c5e43a90-f2ea-9709-ad2a-8ea49f70873d",
									true,
								},
								
								{
									"1afb2b1a-7d99-c5b2-8133-ab9b31250acd",
									true,
								},
							},
							name = "Target Hephaistos 11402",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "bcee52ae-9d2a-5c46-b18e-504bbec8770b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not (t and t.contentid==11402 and t.targetable)",
							dequeueIfLuaFalse = true,
							name = "Not on Hephaistos 11402",
							uuid = "c5e43a90-f2ea-9709-ad2a-8ea49f70873d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn not not (e and e.contentid==11402 and e.attackable and e.targetable and e.hp.current>0)",
							name = "Hephaistos 11402",
							uuid = "05386790-2996-7a2d-b02b-8833e3ec1e6d",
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
									"05386790-2996-7a2d-b02b-8833e3ec1e6d",
									true,
								},
							},
							filterTargetType = "Enemy",
							name = "Nearest Hephaistos 11402",
							uuid = "1afb2b1a-7d99-c5b2-8133-ab9b31250acd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local A=TensorCore.API.TensorACR\nlocal ok,v=pcall(function() return A.isAutoSimCapable()==true and A.isAutoSimReady()==true end)\nreturn ok and v==true",
							name = "ACR4 AutoSim ready",
							uuid = "e4bd59ee-0d6e-2cf9-92f2-54170062a86d",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Replay start (timeline 5000+) boss targeting",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 60,
				timerStartOffset = -60,
				uuid = "4779ea74-b4a2-b6fd-86cc-ad95fa6c49f2",
				version = 2,
			},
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
									"f9f11929-15b8-9915-88a0-1d34b2d4b748",
									true,
								},
								
								{
									"d84231d6-0e65-26b8-ad52-a72a74ec1493",
									true,
								},
								
								{
									"7c706b21-0592-7e64-abde-162ad8f1137b",
									true,
								},
								
								{
									"f0f8b2b1-04e0-b77a-9ad2-671a1bacfac4",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "True North",
							uuid = "fd8d1914-7e14-2c88-84a6-054464b7306f",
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
									"bee7feb0-6d34-a26b-a563-7c5136e5e9fd",
									true,
								},
								
								{
									"d84231d6-0e65-26b8-ad52-a72a74ec1493",
									true,
								},
								
								{
									"7c706b21-0592-7e64-abde-162ad8f1137b",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Slither to Hephaistos",
							targetType = "Current Target",
							uuid = "2697cdbd-cf40-f5ca-92ce-e72f5e83f9b6",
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
									"2f6f334e-e360-b557-bda1-e4cb591a110d",
									true,
								},
								
								{
									"d84231d6-0e65-26b8-ad52-a72a74ec1493",
									true,
								},
								
								{
									"7c706b21-0592-7e64-abde-162ad8f1137b",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Gyoten to Hephaistos",
							targetType = "Current Target",
							uuid = "5b5792ba-3107-d81b-a1df-47d07e0958b2",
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
									"29f7f1a6-6f9a-db8a-b6c3-33484440c0b6",
									true,
								},
								
								{
									"d84231d6-0e65-26b8-ad52-a72a74ec1493",
									true,
								},
								
								{
									"7c706b21-0592-7e64-abde-162ad8f1137b",
									true,
								},
							},
							name = "Face Hephaistos",
							uuid = "cebd2908-9cf6-0928-be31-c0d681907934",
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
									"29f7f1a6-6f9a-db8a-b6c3-33484440c0b6",
									true,
								},
								
								{
									"d84231d6-0e65-26b8-ad52-a72a74ec1493",
									true,
								},
								
								{
									"7c706b21-0592-7e64-abde-162ad8f1137b",
									true,
								},
							},
							ignoreWeaveRules = true,
							name = "Hell's Ingress toward Hephaistos",
							uuid = "c64cef53-fa12-db0b-95e7-478a05751d60",
							version = 2.1,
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
							uuid = "f9f11929-15b8-9915-88a0-1d34b2d4b748",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local f = data.p8s_autosim\nif not (f and f.done and f.done.p2_start) then return false end\nlocal t = TensorCore.API.TensorACR.getAutoSimTime()\nreturn not not (t - (f.actual or 0) <= 3)",
							name = "Within 3 s of the second half start",
							uuid = "d84231d6-0e65-26b8-ad52-a72a74ec1493",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local t=TensorCore.mGetTarget()\nreturn not not (t and t.contentid==11402 and t.targetable and t.attackable)",
							name = "Hephaistos 11402 targeted",
							uuid = "7c706b21-0592-7e64-abde-162ad8f1137b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not (p and TensorCore.hasBuff(p, 1250))",
							name = "No True North yet",
							uuid = "f0f8b2b1-04e0-b77a-9ad2-671a1bacfac4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==41",
							name = "VPR",
							uuid = "bee7feb0-6d34-a26b-a563-7c5136e5e9fd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==34",
							name = "SAM",
							uuid = "2f6f334e-e360-b557-bda1-e4cb591a110d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return Player.job==39",
							name = "RPR",
							uuid = "29f7f1a6-6f9a-db8a-b6c3-33484440c0b6",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Setup and cleanup",
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Replay start (timeline 5000+) True North and gap closer",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 60,
				timerStartOffset = -60,
				uuid = "a66d4a0b-28b2-4693-b59e-6189ddb2b88b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if not P8SAutoSimConfig then\n local C={na=false}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n C.path=folder..[[AA-Autosim-P8S.lua]]\n if FileExists(C.path) then\n  local s=FileLoad(C.path)\n  if type(s)=='table' and type(s.na)=='boolean' then C.na=s.na end\n end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(C.path,{na=C.na})\n end\n P8SAutoSimConfig=C\nend\nlocal C=P8SAutoSimConfig\nlocal ch,any\nGUI:SetNextWindowSize(360,0,GUI.SetCond_FirstUseEver)\nif GUI:Begin('[AA] Autosim P8S',true) then\n C.na,ch=GUI:Checkbox('NA data centre strats (off = EU)',C.na);any=any or ch\n GUI:TextWrapped('Natural Alignment Fire/Ice: EU = P2 Unsynced Cheese spots (alignment targets D, others 4, tanks A for Fire and 3 for Ice, from your number marks). NA = callouts only.')\nend\nGUI:End()\nif any then C.save() end",
							conditions = 
							{
								
								{
									"298070b5-0127-42bd-8ed8-918966fb52ec",
									true,
								},
							},
							name = "Settings window",
							uuid = "6440f154-f978-1319-b45e-5b8415d1cc3d",
							version = 2.1,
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
							uuid = "298070b5-0127-42bd-8ed8-918966fb52ec",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 13,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S AutoSim] Settings (replay start)",
				timeRange = true,
				timelineIndex = 111,
				timerStartOffset = -60,
				uuid = "3cc18ba9-207f-cd89-8657-9f993563395a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "78eac688-cc90-4443-9b4b-81c1d434c1a7",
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
							actionLua = "data.p8s_tyrant = {at = Now(), hits = 0}\nself.used = true",
							conditions = 
							{
								
								{
									"5f82230c-b710-1cac-9e90-6091375416b5",
									true,
								},
							},
							name = "Start tankbuster circles",
							uuid = "449f3c81-21f3-bfed-9f28-7097a8e30f2f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.spellID == 31197 and eventArgs.entityContentID == 11402",
							dequeueIfLuaFalse = true,
							name = "Tyrant's Unholy Darkness channel",
							uuid = "5f82230c-b710-1cac-9e90-6091375416b5",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Tyrant's Unholy Darkness start",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "d414805a-47ca-f3ab-aec0-ca2ea251127e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local t = data.p8s_tyrant\nif t then\n    t.hits = t.hits + 1\n    if t.hits >= 2 then data.p8s_tyrant = nil end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"6c07ad64-bf2c-f165-a35a-be90acee604a",
									true,
								},
							},
							name = "Count tankbuster hit",
							uuid = "81288d26-f574-c568-a456-e960753c3fe8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return not not (data.p8s_tyrant and eventArgs.spellID == 31198 and eventArgs.entityContentID == 11402)",
							dequeueIfLuaFalse = true,
							name = "Tyrant's Unholy Darkness hit",
							uuid = "6c07ad64-bf2c-f165-a35a-be90acee604a",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Tyrant's Unholy Darkness hit",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "c8579924-cf55-caad-9dd9-c837f0b477c9",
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
				execute = "-- Tyrant's Unholy Darkness (BossMod TyrantsUnholyDarkness): a radius 6 circle on each tank (31198 x2, 5.0 s after the 31197 cast starts). Circles follow the tanks and disappear after the hit.\n-- Drawn with the Moogle Telegraphs enemy style, so the red and fill match the normal enemy telegraphs.\nlocal t = data.p8s_tyrant\nif not t then return end\nif Now() - t.at > 9000 then data.p8s_tyrant = nil return end\nlocal tanks = {[1] = true, [3] = true, [19] = true, [21] = true, [32] = true, [37] = true}\nlocal drawer = TensorCore.getMoogleFlatDrawer()\nfor _, e in pairs(TensorCore.getEntityGroupList('Party')) do\n    if tanks[e.job] and e.alive ~= false then\n        drawer:addCircle(e.pos.x, e.pos.y, e.pos.z, 6, false)\n    end\nend\n",
				executeType = 2,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S Draw] Tyrant's Unholy Darkness tank circles",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "e288aaeb-8fa8-6107-9a68-d5e62de3050e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Natural Alignment targets get aura 1572 (40.7 s into the second half). When Twist Nature starts it changes to 1488 (stack first, then spread) or 1490 (spread first, then stack).\n-- About 67 s in it changes again to 1484 (Fire first, then Ice) or 1486 (Ice first, then Fire). Checked on 13 second-half replays: 1488/1484 -> first resolve 31167 (stack) / 31165 (Trifire, fire); 1490/1486 -> first resolve 31168 (spread) / 31166 (Difreeze, ice).\nlocal n = eventArgs.newActiveAura1\nlocal p = TensorCore.mGetPlayer()\nlocal me = p and eventArgs.entityID == p.id\nif n == 1572 then\n    local c = data.p8s_naC\n    if not c or Now() - c.at > 20000 then c = {at = Now(), me = false}; data.p8s_naC = c end\n    if me then c.me = true; data.p8s_naMe = true end\nelseif n == 1484 or n == 1486 then\n    if me then data.p8s_naMe = true end\n    local cur = data.p8s_fi\n    if not (cur and Now() - cur.at < 5000) then\n        data.p8s_fi = {order = (n == 1484) and 'fire' or 'ice', at = Now(), fireDone = false, iceDone = false}\n        TensorCore.timelineLogToFile(string.format('[P8S Natural Alignment] fire/ice order=%s alignmentTarget=%s\\n', data.p8s_fi.order, tostring(data.p8s_naMe)))\n    end\nelse\n    local cur = data.p8s_na\n    if not (cur and Now() - cur.at < 5000) then\n        data.p8s_na = {order = (n == 1490) and 'spread' or 'stack', at = Now(), spreadDone = false, stackDone = false}\n        TensorCore.timelineLogToFile(string.format('[P8S Natural Alignment] order=%s alignmentTarget=%s\\n', data.p8s_na.order, tostring(data.p8s_naC and data.p8s_naC.me)))\n        local mark = data.p8s_naC and data.p8s_naC.me\n        local txt\n        if n == 1490 then\n            txt = mark and 'Spread first, then stack - stay middle together' or 'Spread first, then stack'\n        else\n            txt = mark and 'Stack first, then spread - stay middle together' or 'Stack first, then spread'\n        end\n        TensorCore.addAlertText(4000, txt, 1, 2, true, 75)\n    end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"060dcae1-633f-4c84-a0f3-18a434ae16c2",
									true,
								},
							},
							name = "Remember Natural Alignment order",
							uuid = "e50117b0-4346-0944-8d90-dafdf4d52d61",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local n = eventArgs.newActiveAura1\nreturn n == 1572 or ((n == 1488 or n == 1490 or n == 1484 or n == 1486) and eventArgs.oldActiveAura1 == 1572)",
							dequeueIfLuaFalse = true,
							name = "Natural Alignment aura",
							uuid = "060dcae1-633f-4c84-a0f3-18a434ae16c2",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 25,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Natural Alignment order (aura)",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "ab72c3c0-e250-9d32-ba9c-4fb4bb2517c6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Each part can be reported more than once (one cast event per hit), so only the first report of a part marks it and calls.\nlocal s = eventArgs.spellID\nif s == 31167 or s == 31168 then\n    local n = data.p8s_na\n    if n then\n        local was = (s == 31168) and n.spreadDone or (s == 31167 and n.stackDone)\n        if s == 31168 then n.spreadDone = true else n.stackDone = true end\n        if n.spreadDone and n.stackDone then\n            if not was then data.p8s_na = nil; data.p8s_naC = nil end\n        elseif not was then\n            local mark = data.p8s_naC and data.p8s_naC.me\n            local txt = (s == 31168) and 'Spread done - now stack' or 'Stack done - now spread'\n            if mark then txt = txt .. ' (stay middle)' end\n            TensorCore.addAlertText(3000, txt, 1, 2, true, 75)\n        end\n    end\nelse\n    local f = data.p8s_fi\n    if f then\n        local was = (s == 31165) and f.fireDone or (s == 31166 and f.iceDone)\n        if s == 31165 then f.fireDone = true else f.iceDone = true end\n        if f.fireDone and f.iceDone then\n            if not was then data.p8s_fi = nil; data.p8s_naMe = nil end\n        elseif not was then\n            TensorCore.addAlertText(3000, (s == 31165) and 'Fire done - Ice next' or 'Ice done - Fire next', 1, 2, true, 75)\n        end\n    end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"0e0b4936-50da-3d9b-afe9-f7d588e6e3d3",
									true,
								},
							},
							name = "Mark part resolved",
							uuid = "643e7706-3dd0-9d79-a197-d0c57469ad05",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = eventArgs.spellID\nreturn not not ((data.p8s_na or data.p8s_fi) and eventArgs.entityContentID == 11402 and s >= 31165 and s <= 31168)",
							dequeueIfLuaFalse = true,
							name = "Forcible Fire stack or spread",
							uuid = "0e0b4936-50da-3d9b-afe9-f7d588e6e3d3",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Natural Alignment part resolved",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "bbe8d221-27c9-4812-a0e6-e90ef536d9a1",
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
				execute = "-- Natural Alignment (BossMod NaturalAlignment): spread = radius 6 circle on every player except the two alignment targets; stack = Forcible Fire III.\n-- Alignment targets (aura 1572, two players): no draw here (no spread circle, no middle arrow).\n-- Everyone else, spread first: red circle on me from the Twist Nature start until the spread hits, then an arrow to the middle for the stack until it resolves.\n-- Everyone else, stack first: the circle appears after the stack resolved, until the spread hits.\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal c = data.p8s_naC\nif c and c.me then\n    if Now() - c.at > 40000 then data.p8s_naC = nil end\n    return\nend\nlocal n = data.p8s_na\nif not n then return end\nif Now() - n.at > 30000 then data.p8s_na = nil data.p8s_naC = nil return end\nif not n.spreadDone and (n.order == 'spread' or n.stackDone) then\n    TensorCore.getMoogleFlatDrawer():addCircle(p.pos.x, p.pos.y, p.pos.z, 6, false)\nend\nif n.order == 'spread' and n.spreadDone and not n.stackDone then\n    local target = {x = 100, y = p.pos.y, z = 100}\n    local dist = TensorCore.getDistance2d(p.pos, target)\n    if dist > 2 then\n        TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8), 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\n    end\nend\n",
				executeType = 2,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S Draw] Natural Alignment spread circle and stack arrow",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "6beaadb4-c560-1cf1-aaab-ea4c3cea6443",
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
				execute = "-- Natural Alignment, Fire (Forcible Trifire 31165, the 3 farthest) and Ice (Forcible Difreeze 31166, the 2 closest) in the order given by the alignment aura (1484 fire first, 1486 ice first).\n-- EU (P2 Unsynced Cheese): alignment targets to D, everyone else to 4, tanks to A while Fire is next and 3 while Ice is next. Fixed spots from the strat screenshot (centre (100,100)): A (86,90), 3 (93.5,90), D (100,90), 4 (110,90).\n-- NA: alignment targets stay middle (x 100), DPS go west (x 90), tanks stand together east (x 114 Fire, 106 Ice), all in the free lane of the End of Days clones (z from data.p8s_lanes, default 90). Data centre comes from the P8S settings window.\nlocal f = data.p8s_fi\nif not f then return end\nif Now() - f.at > 30000 then data.p8s_fi = nil data.p8s_naMe = nil return end\nlocal part, partNo\nif not f.fireDone and not f.iceDone then part = f.order partNo = 1\nelseif f.fireDone and not f.iceDone then part = 'ice' partNo = 2\nelseif f.iceDone and not f.fireDone then part = 'fire' partNo = 2\nelse return end\nif not P8SAutoSimConfig then\n    local C = {na = false}\n    local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\n    C.path = folder .. [[AA-Autosim-P8S.lua]]\n    if FileExists(C.path) then\n        local s = FileLoad(C.path)\n        if type(s) == 'table' and type(s.na) == 'boolean' then C.na = s.na end\n    end\n    function C.save()\n        if not FolderExists(folder) then FolderCreate(folder) end\n        FileSave(C.path, {na = C.na})\n    end\n    P8SAutoSimConfig = C\nend\nlocal R = AnyoneCore.Roster\nif not R or not R.current() or not R.isReady() then return end\nlocal slot = R.mySlot()\nif not slot then return end\nlocal p = TensorCore.mGetPlayer()\nif not p then return end\nlocal tank = slot == 'T1' or slot == 'T2'\nlocal x, z\nif P8SAutoSimConfig.na then\n    local set = data.p8s_lanes and data.p8s_lanes.sets[partNo]\n    z = (set and set.free) or 90\n    if data.p8s_naMe then x = 100\n    elseif tank then x = part == 'fire' and 114 or 106\n    else x = 90 end\nelse\n    if data.p8s_naMe then x, z = 100, 90\n    elseif tank then\n        if part == 'fire' then x, z = 86, 90 else x, z = 93.5, 90 end\n    else x, z = 110, 90 end\nend\nlocal green = GUI:ColorConvertFloat4ToU32(0.2, 1, 0.5, 0.8)\nTensorCore.getStaticFlatDrawer(green, 1):addCircle(x, p.pos.y, z, 0.5, false)\nlocal target = {x = x, y = p.pos.y, z = z}\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist > 1.2 then\n    TensorCore.getStaticDrawer(green, 2):addArrow(p.pos.x, p.pos.y, p.pos.z, TensorCore.getHeadingToTarget(p.pos, target), dist - 1, 0.5, 1, 1, true)\nend\n",
				executeType = 2,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S Draw] Natural Alignment fire/ice position",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "2b3a60c8-3506-5110-9963-f15164fde918",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- The boss cast (31369, 3 s) is followed by 8 helper puddles (31370, range 6, 3 s cast; 31368 = the range 8 Limitless version). They appear together, so call once per set.\nif not data.p8s_flareAt or Now() - data.p8s_flareAt > 2500 then\n    data.p8s_flareAt = Now()\n    TensorCore.addAlertText(2500, 'MOVE', 1, 2, true, 75)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"71b795d6-a44b-7ad1-abab-b0ef9113638a",
									true,
								},
							},
							name = "MOVE callout",
							uuid = "166b728d-aa7f-ac33-9760-962c5aa0e734",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = eventArgs.spellID\nreturn (s == 31370 or s == 31368) and eventArgs.entityContentID == 11402",
							dequeueIfLuaFalse = true,
							name = "Tyrant's Flare puddles placed",
							uuid = "71b795d6-a44b-7ad1-abab-b0ef9113638a",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Tyrant's Flare MOVE callout",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "70bc72ff-f5fb-d779-b293-fad914c02278",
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
				eventType = 3,
				execute = "-- Record which z-lanes the End of Days clones (cast 31371) block, per set; the free lane is where Fire/Ice guidance stands.\nif eventArgs.spellID ~= 31371 or eventArgs.entityContentID ~= 11406 then return end\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nif not e then return end\nlocal L = data.p8s_lanes or {sets = {}}\ndata.p8s_lanes = L\nlocal cur = L.sets[#L.sets]\nif not cur or Now() - cur.at > 3000 then cur = {at = Now(), z = {}} L.sets[#L.sets + 1] = cur end\ncur.z[math.floor((e.pos.z - 80) / 10) * 10 + 85] = true\ncur.free = nil\nfor _, lane in ipairs({85, 95, 105, 115}) do if not cur.z[lane] then cur.free = lane end end\n",
				executeType = 2,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S Draw] End of Days clone lanes",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -200,
				uuid = "3a641346-7bea-c847-9bd5-0933b51c9732",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000, 'Stack together for puddle', 1, 2, true, 75)\nself.used = true",
							conditions = 
							{
								
								{
									"9cb0ed14-f901-f952-85a1-e8b00e2a0d31",
									true,
								},
							},
							name = "Stack callout",
							uuid = "b4da4a96-317d-0f95-82c1-2e742023a036",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.spellID == 31369 and eventArgs.entityContentID == 11402",
							dequeueIfLuaFalse = true,
							name = "Tyrant's Flare boss cast",
							uuid = "9cb0ed14-f901-f952-85a1-e8b00e2a0d31",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 5049.5,
				name = "[P8S] Tyrant's Flare stack callout",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 330,
				timerStartOffset = -60,
				uuid = "01cab270-a427-c65d-8514-885046f9d033",
				version = 2,
			},
		},
	},
	[113] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "fcc1b2be-8cda-e1fa-2155-01a063ecde4e",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[115] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "5061bba4-79af-a4c8-aedc-9a5222bdf1f4",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[116] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "5248b3af-8db5-50c3-33f0-e6c9508687bf",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[119] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f1675d18-e478-0694-da48-d83674662528",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[120] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "643073c8-61fe-0c54-9d4a-18828fe2cf58",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[124] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "d2e2156c-4ef4-3070-128d-748e37b3bb7c",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[126] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "775bb0fa-82ed-0aae-cdd4-64d0626558ca",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[128] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "5bc7b6b0-e04c-582c-3e61-f69af49a8200",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[130] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "15c8d0c7-b156-fc63-a190-70a9e92c6097",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[133] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "23112a5c-9e2d-6a68-7a8f-b83239a8696c",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[136] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f81e82bd-2385-caf1-afab-5f3b68c9b88d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[138] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "028299cf-d715-ec0b-4f65-12e1b8ce9c5f",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[139] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "70cb5412-d292-8d8e-2667-7f7c748c5262",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[143] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "577c57e1-14bc-7875-521a-023bd25e4af1",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[148] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "82a6fd32-3a63-0c26-2105-36580c27b182",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[150] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e5162c51-24a5-d725-49f1-035fbe42abe1",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[152] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "dff76997-a4b9-98fb-7f57-d6d95d53e5e7",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[154] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "5f94c18d-1929-a769-3d8b-e8eb6a8602dd",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[155] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "c1c1d0c8-084f-8fa4-7c92-0deeed742c58",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[156] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "d5c77cc3-0a36-87af-3721-f69538d55e93",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[158] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e50078d9-9445-679d-7a4e-c797106e09a9",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[159] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "2c8a3294-a955-3118-6f44-6bfa1b803ce4",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[163] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f4dc9b1f-3023-f3c3-8405-686db90f07af",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[164] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "97065c70-8acf-e96c-4799-b5dab0cc50c0",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[165] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "0622cb55-3f72-a351-1d18-59f7d37e5725",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[168] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "285e842c-13b5-8ab0-9ffb-72ce0130b23c",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[169] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "774d4711-f727-0f95-3978-974b9e83e8a1",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[170] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "f9692863-cdb6-a4c7-7f2c-7c1d23e6b333",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[173] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e63f9668-dafe-fe5c-fd33-485630110678",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[175] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "46793b9a-d9cb-4ff6-3d3f-46bcfe4813ea",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[176] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "6b97f6f1-b00c-56bd-779d-cb27ad42ad01",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[178] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "1f28180b-ba70-6dcf-0f8c-eba59c06d3db",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[180] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "7dd25b86-80d6-8c62-564e-fbf4c9a23e56",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[183] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "6a4a9fcd-fa7f-a9d9-8417-91bf4b9b721d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[186] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "30dc0eac-ced8-44b0-977d-e84e09ae3cbc",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[187] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "7fcad191-b249-c995-30fb-0ccba7017321",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[189] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "39e4862b-f576-9a97-3a4e-5bb15c0fa37b",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[190] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "e80d7dfd-e736-1a89-24e7-6b03d110f3cd",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[191] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "26dc0f78-715f-5ac4-ba98-5c86b2374708",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[193] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "3ff17a36-e3db-e212-8836-f408e498af86",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[195] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "3b0d2c9c-149c-c160-a9de-7d3a97a262ac",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[196] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "8069c507-ed64-e29b-bc90-d2911f4daed7",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[198] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "6005a305-55b8-eec1-76aa-872b7566a9d5",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[200] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "d015d84d-604a-e259-420b-f6aff9cd751d",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	[202] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\savage2\\p8s",
				uuid = "4deca283-2ae4-0edf-50ff-166994e8bfd3",
			},
			inheritanceRoot = "store\\anyone\\savage2\\p8s",
			objectType = "folder",
		},
	},
	inheritedProfiles = 
	{
		"store\\anyone\\savage2\\p8s",
	},
	timelineName = "p8s",
	version = "1.0.4",
}



return tbl