local tbl = 
{
	
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "e67d95e7-2cfe-c73b-9a7f-a2e4fc9c537b",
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
							actionLua = "gStartCombat = false\nlocal helpers = AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled = false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled = false end\nlocal current = TensorCore.mGetTarget()\nif not (current and current.alive and current.targetable and current.attackable) and not ActionList:IsCasting() then\n  for _, boss in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=13057}) or {}) do\n    if boss.alive and boss.targetable and boss.attackable then\n      Player:SetTarget(boss.id)\n      break\n    end\n  end\nend\nlocal api = TensorCore.API.TensorACR\n-- Universal AutoSim for M4S (Wicked Thunder): any job; phase types a job's ACR doesn't use are ignored.\n-- Kill 712s = FFLogs median of the full ranking populations (Viper ~708, BLM ~715; p25 ~695, p75 ~730).\n-- Five November 14-15 pulls put the P1 -> P2 untargetable interval at 384.04 to 395.97 on the pull clock. Windows come from real kills and are re-timed when each\n-- anchor ability lands. No knockback or knock-up stops the party outside the transition (FFLogs), so no Stun phases.\n-- Windows after ~660s (Sunrise Sabbath, Tail Thrust 3) are estimated from the timeline; no logged kill reached them.\npcall(api.clearAutoSimPhases, \"FullDowntime\")\npcall(api.clearAutoSimPhases, \"MeleeDowntime\")\npcall(api.clearAutoSimPhases, \"CasterDowntime\")\npcall(api.clearAutoSimPhases, \"Stun\")\npcall(api.clearAutoSimUncertainty)\npcall(api.setAutoSimKillTime, 712)\nlocal function add(kind, a, b)\n  local ok, id = pcall(api.addAutoSimPhase, kind, a, b)\n  if ok then return id end\nend\nTensorM4s = {\n  kill = 712, stamp = Now(), cd = true,\n  f_tr = add(\"FullDowntime\", 384.04, 395.97), -- P1 -> P2 transition (boss untargetable)\n  m_tr = add(\"MeleeDowntime\", 386.60, 400.50), -- Cannonbolt / transition\n  m_st = add(\"MeleeDowntime\", 237.50, 245.00), -- Stampeding Thunder to teleport\n  m_az = add(\"MeleeDowntime\", 506.50, 514.00), -- Azure Thunder / Twilight Sabbath\n  c_bf = add(\"CasterDowntime\", 31.50, 41.00), -- Bewitching Flight\n  c_wh = add(\"CasterDowntime\", 49.00, 62.50), -- Electrifying Witch Hunt / Witch Hunt\n  c_nw = add(\"CasterDowntime\", 74.50, 90.50), -- Narrowing/Widening Witch Hunt + Vortex\n  c_ss1 = add(\"CasterDowntime\", 131.00, 147.00), -- Sidewise Spark 1 / Stars to Wicked Jolt\n  c_ss2 = add(\"CasterDowntime\", 193.00, 206.50), -- Sidewise Spark 2 to Wicked Bolt\n  c_ic = add(\"CasterDowntime\", 216.00, 226.00), -- Ion Cluster / boss jumps north\n  c_es1 = add(\"CasterDowntime\", 245.50, 257.00), -- Teleport + Electron Stream 1\n  c_es2 = add(\"CasterDowntime\", 262.00, 271.50), -- Electron Stream 2\n  c_ff1 = add(\"CasterDowntime\", 330.00, 341.00), -- Fulminous Field set 1\n  c_ff2 = add(\"CasterDowntime\", 352.00, 366.50), -- Fulminous Field set 2\n  -- One window may last 30s at most; the gap falls inside the FullDowntime above.\n  c_tr = add(\"CasterDowntime\", 376.00, 386.00), -- Soulshock / Impact / Cannonbolt\n  c_tr2 = add(\"CasterDowntime\", 394.00, 407.50), -- transition\n  c_wb = add(\"CasterDowntime\", 426.00, 445.00), -- Wicked Blaze + Sabertail / Wicked Special\n  c_tt1 = add(\"CasterDowntime\", 481.50, 491.00), -- Tail Thrust / Switch of Tides 1\n  c_wf = add(\"CasterDowntime\", 517.00, 531.00), -- Twilight Sabbath: Wicked Fire / Wicked Special\n  c_ms = add(\"CasterDowntime\", 549.50, 558.00), -- Midnight Sabbath bursts\n  c_cl = add(\"CasterDowntime\", 613.00, 632.00), -- Chain Lightning\n  c_tt2 = add(\"CasterDowntime\", 639.50, 651.00), -- Tail Thrust / Switch of Tides 2\n  c_sr = add(\"CasterDowntime\", 699.00, 725.00), -- Sunrise Sabbath towers / cannons\n  c_tt3 = add(\"CasterDowntime\", 730.80, 740.30), -- Tail Thrust / Switch of Tides 3\n}\npcall(api.addAutoSimUncertainty, 0, 0.5)\npcall(api.addAutoSimUncertainty, 650, 20)\nself.used = true\n",
							conditions = 
							{
								
								{
									"6c747e04-7ab3-b3f7-af4d-96a511842629",
									true,
								},
							},
							name = "[AutoSim] M4S - setup (any job)",
							uuid = "af53e7d0-4985-fb45-9162-1efc549cfb6c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1232)",
							name = "M4S setup or sync trigger",
							uuid = "6c747e04-7ab3-b3f7-af4d-96a511842629",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 16,
				mechanicTime = 10.6,
				name = "[AutoSim] M4S - setup (any job)",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -5,
				timerStartOffset = -60,
				uuid = "5ae5eb22-b1fa-c781-b06e-f33b4d972028",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.m4sAutoSimSetup = true\nself.used = true\n-- No countdown this pull? Set the schedule up at pull start instead (skip only if the countdown setup just ran).\nif TensorM4s and TensorM4s.cd and TensorM4s.stamp and Now() - TensorM4s.stamp < 75000 then TensorM4s.cd = nil; return end\ngStartCombat = false\nlocal helpers = AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled = false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled = false end\nlocal api = TensorCore.API.TensorACR\n-- Universal AutoSim for M4S (Wicked Thunder): any job; phase types a job's ACR doesn't use are ignored.\n-- Kill 712s = FFLogs median of the full ranking populations (Viper ~708, BLM ~715; p25 ~695, p75 ~730).\n-- Five November 14-15 pulls put the P1 -> P2 untargetable interval at 384.04 to 395.97 on the pull clock. Windows come from real kills and are re-timed when each\n-- anchor ability lands. No knockback or knock-up stops the party outside the transition (FFLogs), so no Stun phases.\n-- Windows after ~660s (Sunrise Sabbath, Tail Thrust 3) are estimated from the timeline; no logged kill reached them.\npcall(api.clearAutoSimPhases, \"FullDowntime\")\npcall(api.clearAutoSimPhases, \"MeleeDowntime\")\npcall(api.clearAutoSimPhases, \"CasterDowntime\")\npcall(api.clearAutoSimPhases, \"Stun\")\npcall(api.clearAutoSimUncertainty)\npcall(api.setAutoSimKillTime, 712)\nlocal function add(kind, a, b)\n  local ok, id = pcall(api.addAutoSimPhase, kind, a, b)\n  if ok then return id end\nend\nTensorM4s = {\n  kill = 712, stamp = Now(),\n  f_tr = add(\"FullDowntime\", 384.04, 395.97), -- P1 -> P2 transition (boss untargetable)\n  m_tr = add(\"MeleeDowntime\", 386.60, 400.50), -- Cannonbolt / transition\n  m_st = add(\"MeleeDowntime\", 237.50, 245.00), -- Stampeding Thunder to teleport\n  m_az = add(\"MeleeDowntime\", 506.50, 514.00), -- Azure Thunder / Twilight Sabbath\n  c_bf = add(\"CasterDowntime\", 31.50, 41.00), -- Bewitching Flight\n  c_wh = add(\"CasterDowntime\", 49.00, 62.50), -- Electrifying Witch Hunt / Witch Hunt\n  c_nw = add(\"CasterDowntime\", 74.50, 90.50), -- Narrowing/Widening Witch Hunt + Vortex\n  c_ss1 = add(\"CasterDowntime\", 131.00, 147.00), -- Sidewise Spark 1 / Stars to Wicked Jolt\n  c_ss2 = add(\"CasterDowntime\", 193.00, 206.50), -- Sidewise Spark 2 to Wicked Bolt\n  c_ic = add(\"CasterDowntime\", 216.00, 226.00), -- Ion Cluster / boss jumps north\n  c_es1 = add(\"CasterDowntime\", 245.50, 257.00), -- Teleport + Electron Stream 1\n  c_es2 = add(\"CasterDowntime\", 262.00, 271.50), -- Electron Stream 2\n  c_ff1 = add(\"CasterDowntime\", 330.00, 341.00), -- Fulminous Field set 1\n  c_ff2 = add(\"CasterDowntime\", 352.00, 366.50), -- Fulminous Field set 2\n  -- One window may last 30s at most; the gap falls inside the FullDowntime above.\n  c_tr = add(\"CasterDowntime\", 376.00, 386.00), -- Soulshock / Impact / Cannonbolt\n  c_tr2 = add(\"CasterDowntime\", 394.00, 407.50), -- transition\n  c_wb = add(\"CasterDowntime\", 426.00, 445.00), -- Wicked Blaze + Sabertail / Wicked Special\n  c_tt1 = add(\"CasterDowntime\", 481.50, 491.00), -- Tail Thrust / Switch of Tides 1\n  c_wf = add(\"CasterDowntime\", 517.00, 531.00), -- Twilight Sabbath: Wicked Fire / Wicked Special\n  c_ms = add(\"CasterDowntime\", 549.50, 558.00), -- Midnight Sabbath bursts\n  c_cl = add(\"CasterDowntime\", 613.00, 632.00), -- Chain Lightning\n  c_tt2 = add(\"CasterDowntime\", 639.50, 651.00), -- Tail Thrust / Switch of Tides 2\n  c_sr = add(\"CasterDowntime\", 699.00, 725.00), -- Sunrise Sabbath towers / cannons\n  c_tt3 = add(\"CasterDowntime\", 730.80, 740.30), -- Tail Thrust / Switch of Tides 3\n}\npcall(api.addAutoSimUncertainty, 0, 0.5)\npcall(api.addAutoSimUncertainty, 650, 20)\nself.used = true\n",
							conditions = 
							{
								
								{
									"c074e1dd-3b42-bdd8-97ae-9b1d20142a1b",
									true,
								},
							},
							name = "[AutoSim] M4S - setup without countdown",
							uuid = "6977fb46-74b0-e880-9c09-f64c0c7dedc0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1232 and p.incombat and not data.m4sAutoSimSetup)",
							name = "M4S setup or sync trigger",
							uuid = "c074e1dd-3b42-bdd8-97ae-9b1d20142a1b",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				loop = true,
				mechanicTime = 10.6,
				name = "[AutoSim] M4S - setup without countdown",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -9,
				timerStartOffset = -14,
				uuid = "4940d458-a38f-7830-af5e-3067fb2309b1",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Re-time each AutoSim window when its anchor boss ability lands\nself.used = true -- one run per queued event (without this TensorReactions re-runs it every tick)\nlocal e = eventArgs\nif not e then return end\nlocal s = TensorM4s\nif not s then return end\nlocal sp = e.spellID\nif not sp then return end\nlocal AL = s.AL\nif not AL then AL = {[38381] = 38380, [38355] = 38354, [38358] = 38359}; s.AL = AL end\nsp = AL[sp] or sp\nlocal BY = s.spec\nif not BY then\n  BY = {}\n  for _, w in ipairs({\n  {20033, 1, \"f_tr\", 8.78, 20.71, \"FullDowntime\"},\n  {20033, 1, \"m_tr\", 7.10, 21.00, \"MeleeDowntime\"},\n  {38354, 1, \"m_st\", 4.40, 11.90, \"MeleeDowntime\"},\n  {38447, 1, \"m_az\", 1.10, 8.60, \"MeleeDowntime\"},\n  {38383, 1, \"c_bf\", 15.50, 25.00, \"CasterDowntime\"},\n  {38383, 1, \"c_wh\", 33.00, 46.50, \"CasterDowntime\"},\n  {38366, 1, \"c_nw\", 16.20, 32.20, \"CasterDowntime\"},\n  {38341, 1, \"c_ss1\", 19.60, 35.60, \"CasterDowntime\"},\n  {38350, 1, \"c_ss2\", 18.20, 31.70, \"CasterDowntime\"},\n  {38380, 2, \"c_ic\", 24.00, 34.00, \"CasterDowntime\"},\n  {38354, 1, \"c_es1\", 12.40, 23.90, \"CasterDowntime\"},\n  {38359, 1, \"c_es2\", 9.30, 18.80, \"CasterDowntime\"},\n  {39123, 1, \"c_ff1\", 12.60, 23.60, \"CasterDowntime\"},\n  {39123, 1, \"c_ff2\", 34.60, 49.10, \"CasterDowntime\"},\n  {39123, 1, \"c_tr\", 58.60, 68.60, \"CasterDowntime\"},\n  {39123, 1, \"c_tr2\", 76.60, 90.10, \"CasterDowntime\"},\n  {38386, 1, \"c_wb\", 13.70, 32.70, \"CasterDowntime\"},\n  {38391, 1, \"c_tt1\", 51.10, 60.60, \"CasterDowntime\"},\n  {38435, 1, \"c_wf\", 5.50, 19.50, \"CasterDowntime\"},\n  {39609, 1, \"c_ms\", 8.50, 17.00, \"CasterDowntime\"},\n  {38420, 1, \"c_cl\", 24.20, 43.20, \"CasterDowntime\"},\n  {38425, 1, \"c_tt2\", 24.50, 36.00, \"CasterDowntime\"},\n  {38434, 1, \"c_sr\", 9.80, 35.80, \"CasterDowntime\"},\n  {39610, 1, \"c_tt3\", 35.50, 45.00, \"CasterDowntime\"}\n  }) do BY[w[1]] = BY[w[1]] or {}; table.insert(BY[w[1]], w) end\n  s.spec = BY\nend\nlocal ws = BY[sp]\nif not ws then return end\nlocal api = TensorCore.API.TensorACR\nlocal okT, t = pcall(api.getAutoSimTime)\nif not (okT and t) then return end\ns.cnt = s.cnt or {}; s.lastC = s.lastC or {}\nif not s.lastC[sp] or t - s.lastC[sp] > 5 then s.lastC[sp] = t; s.cnt[sp] = (s.cnt[sp] or 0) + 1 end\nfor _, w in ipairs(ws) do\n  local key = w[3]\n  if s.cnt[sp] == w[2] and not (s.done and s.done[key]) then\n    s.done = s.done or {}; s.done[key] = true\n    if s[key] then\n      local ok, id = pcall(api.setAutoSimPhase, s[key], t + w[4], t + w[5])\n      if not ok or id == false then\n        local added, replacement = pcall(api.addAutoSimPhase, w[6], t + w[4], t + w[5])\n        if added and replacement then s[key] = replacement end\n      end\n    else\n      local ok, id = pcall(api.addAutoSimPhase, w[6], t + w[4], t + w[5]); if ok then s[key] = id end\n    end\n  end\nend\n",
							conditions = 
							{
								
								{
									"9f511b04-e5e6-cc34-9f15-8408859daf90",
									true,
								},
							},
							name = "[AutoSim] M4S - cast sync",
							uuid = "78c28e23-f2ce-8f2a-a7a1-47be61e1b8a2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local e=eventArgs\nif not e or not TensorM4s or (e.entityContentID~=13057 and e.entityContentID~=13058) then return false end\nlocal id=e.spellID\nreturn id==20033 or id==38341 or id==38350 or id==38354 or id==38355 or id==38358 or id==38359 or id==38366 or id==38380 or id==38381 or id==38383 or id==38386 or id==38391 or id==38420 or id==38425 or id==38434 or id==38435 or id==38447 or id==39123 or id==39609 or id==39610",
							name = "M4S setup or sync trigger",
							uuid = "9f511b04-e5e6-cc34-9f15-8408859daf90",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 2,
				loop = true,
				mechanicTime = 10.6,
				name = "[AutoSim] M4S - cast sync",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 820,
				timerStartOffset = -15,
				uuid = "65105abf-96a2-9d54-81d5-5a15ed0e6f27",
				version = 2,
			},
		},
	}, 
	inheritedProfiles = 
	{
	},
	timelineName = "r4s",
	version = "1.0.2",
}



return tbl