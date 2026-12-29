local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Fight Timer",
			uuid = "b67f880c-2d5c-5090-1128-64c6cded1c1c",
		},
		inheritanceRoot = "Fight Timer",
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
						actionID = 22352,
						conditions = 
						{
							
							{
								"840facdf-6a27-f2d4-a172-7729f313d51f",
								true,
							},
							
							{
								"94021cde-cabc-8911-871d-d2eb3da3868e",
								true,
							},
							
							{
								"af9f57f1-43c2-ca5d-af97-e8bd52d2ff75",
								true,
							},
							
							{
								"5f1ce6dc-5b5f-0389-9525-f35e8ff352e4",
								true,
							},
							
							{
								"2caaa53a-f346-aff1-a24d-70150a80e5e2",
								true,
							},
						},
						uuid = "efd340be-1f00-ab8b-b917-0de04a50349d",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "840facdf-6a27-f2d4-a172-7729f313d51f",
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
						uuid = "94021cde-cabc-8911-871d-d2eb3da3868e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						conditionType = 5,
						name = "Target in combat",
						uuid = "af9f57f1-43c2-ca5d-af97-e8bd52d2ff75",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 2,
						buffID = 2440,
						name = "Target missing Flare Star",
						uuid = "5f1ce6dc-5b5f-0389-9525-f35e8ff352e4",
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
						uuid = "2caaa53a-f346-aff1-a24d-70150a80e5e2",
						version = 3,
					},
				},
			},
			name = "Lost Flare Star (9k MP, no DoT)",
			throttleTime = 1000,
			uuid = "79e1c94d-bf68-0c9d-9c2c-4db7460ee761",
			version = 2,
		},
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
								"cf99fe5f-e037-641e-8136-11d415106b5c",
								true,
							},
							
							{
								"03cba58a-0375-0dbe-8b77-a35eff890a90",
								true,
							},
							
							{
								"f6961945-cdb6-921c-9312-ff4c608fe973",
								true,
							},
							
							{
								"d393b5fb-9e20-b7c5-a270-1822efbf2456",
								true,
							},
							
							{
								"053204cf-7832-0f01-b0d0-14c0104019ad",
								true,
							},
						},
						uuid = "90f52ef5-96e3-4ebc-9530-56b53b28b0f8",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "cf99fe5f-e037-641e-8136-11d415106b5c",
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
						uuid = "03cba58a-0375-0dbe-8b77-a35eff890a90",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "f6961945-cdb6-921c-9312-ff4c608fe973",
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
						uuid = "d393b5fb-9e20-b7c5-a270-1822efbf2456",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 10,
						actionID = 3573,
						category = "Lua",
						comparator = 2,
						conditionLua = "local l = ActionList:Get(1, 3573)\nif not l then return false end\nif not l.isoncd then return true end\nlocal recast = l.recasttime or 120\nreturn (recast - (l.cd or 0)) <= 10",
						conditionType = 4,
						name = "Ley Lines <= 10s",
						uuid = "053204cf-7832-0f01-b0d0-14c0104019ad",
						version = 3,
					},
				},
			},
			name = "Lost Font of Magic (Ley Lines <= 10s)",
			throttleTime = 1000,
			uuid = "615f9d5b-1fd9-ae5a-b212-532cf3abb594",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 then self.used = true return end\nlocal spell = eventArgs.spellID\n-- side: +1 = boss right (heading - pi/2), -1 = boss left; temp applied to players hit.\n-- Mapping from cactbot delubrum_reginae.ts (5B65-5B68, 596D-5970); sides of 23397/23400/22894/22895 confirmed against 29-11-2026 logs.\nlocal BLADES = {\n  [23397] = { side = 1, temp = 2 },   [23398] = { side = 1, temp = -2 },\n  [23399] = { side = -1, temp = 2 },  [23400] = { side = -1, temp = -2 },\n  [22893] = { side = 1, temp = 1 },   [22894] = { side = 1, temp = -1 },\n  [22895] = { side = -1, temp = 1 },  [22896] = { side = -1, temp = -1 },\n}\nlocal b = BLADES[spell]\nif not b then self.used = true return end\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nif not boss then self.used = true return end\nlocal TEMP = { [2205] = 1, [2212] = 2, [2268] = -1, [2274] = -2 }\nlocal myTemp = 0\nfor _, buff in pairs(Player.buffs or {}) do\n  local t = TEMP[buff.id]\n  if t then myTemp = t end\nend\nlocal RED, GREEN = 0x550000FF, 0x5500FF00\nlocal standIn = (myTemp ~= 0) and (myTemp + b.temp == 0)\nlocal lifetime = math.floor((eventArgs.channelTimeMax or 4.7) * 1000)\nlocal hitHeading = boss.pos.h - b.side * (math.pi / 2)\nlocal p = boss.pos\nif standIn then\n  -- player must take this cleave: hit side green, the empty side red\n  Argus2.addTimedRectFilled(lifetime, p.x, p.y, p.z, 30, 60, hitHeading, GREEN, GREEN)\n  Argus2.addTimedRectFilled(lifetime, p.x, p.y, p.z, 30, 60, hitHeading + math.pi, RED, RED)\nelse\n  Argus2.addTimedRectFilled(lifetime, p.x, p.y, p.z, 30, 60, hitHeading, RED, RED)\nend\nself.used = true",
			executeType = 2,
			name = "[Draw] Avowed - Blade of Entropy (debuff-aware)",
			uuid = "c43a98ca-1c7d-978d-af59-1ea675b57e56",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 then self.used = true return end\n-- Avowed weapons: shown from Allegiant Arsenal, drawn by '[Draw] Avowed - Allegiant Arsenal (follow)'.\n-- Arsenal ids (22917-22919) start it; follow-up ids (22897-22899) set the exact end time.\nlocal ARSENAL = { [22917] = 'sword', [22918] = 'bow', [22919] = 'staff' }\nlocal FOLLOWUP = { [22897] = 'sword', [22898] = 'bow', [22899] = 'staff' }\nlocal weapon = ARSENAL[eventArgs.spellID]\nlocal follow = FOLLOWUP[eventArgs.spellID]\nif weapon or follow then\n  DRDraws = DRDraws or {}\n  local life = weapon and 11500 or (math.floor((eventArgs.channelTimeMax or 2.7) * 1000) + 300)\n  DRDraws.arsenal = { id = eventArgs.entityID, weapon = weapon or follow, expires = Now() + life }\n  self.used = true return\nend\n-- Ported from installed Splatoon layouts (map 936). rect width = 2x Splatoon line radius.\nlocal SHAPES = {\n  [23213] = { k = 'circle', r = 20.5 },                 -- Trinity Seeker: Merciful Blooms\n  [22361] = { k = 'cone', r = 36.25, a = 100 },         -- Dahu: Firebreath\n  [22362] = { k = 'cone', r = 36.25, a = 100 },         -- Dahu: Firebreath\n  [22372] = { k = 'rect', l = 59.24, w = 9.3 },         -- Dahu: Charge\n  [22437] = { k = 'rect', l = 50, w = 12 },             -- Bozjan Phantom: Cube Shape\n  [22900] = { k = 'rect', l = 50, w = 10 },             -- Avowed Avatar: Gleaming Arrow\n  [22980] = { k = 'circle', r = 20 },                   -- Queen: Northswain's Glow\n  -- Avowed orbs (temperature): green when the hit brings you to 0\n  [22884] = { k = 'circle', r = 22, t = -1 },           -- Chill Blast\n  [22885] = { k = 'circle', r = 22, t = -2 },           -- Freezing Blast\n  [22886] = { k = 'circle', r = 22, t = 1 },            -- Heated Blast\n  [22887] = { k = 'circle', r = 22, t = 2 },            -- Searing Blast\n}\nlocal s = SHAPES[eventArgs.spellID]\nif not s then self.used = true return end\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used = true return end\nlocal RED, GREEN, SEG = 0x550000FF, 0x5500FF00, 64\nlocal color = RED\nif s.t then\n  local TEMP = { [2205] = 1, [2212] = 2, [2268] = -1, [2274] = -2 }\n  local myTemp = 0\n  for _, buff in pairs(Player.buffs or {}) do\n    local t = TEMP[buff.id]\n    if t then myTemp = t end\n  end\n  if myTemp + s.t == 0 then color = GREEN end\nend\nlocal p = e.pos\nlocal h = p.h + (s.rot or 0)\nlocal ms = math.floor((eventArgs.channelTimeMax or 3) * 1000) + (s.pad or 0)\nif s.k == 'circle' then\n  Argus2.addTimedCircleFilled(ms, p.x, p.y, p.z, s.r, SEG, color, color)\nelseif s.k == 'cone' then\n  Argus2.addTimedConeFilled(ms, p.x, p.y, p.z, s.r, math.rad(s.a), h, SEG, color, color)\nelse\n  Argus2.addTimedRectFilled(ms, p.x, p.y, p.z, s.l, s.w, h, color, color)\nend\nself.used = true",
			executeType = 2,
			name = "[Draw] DR - cast AoEs (Splatoon port)",
			uuid = "239bcc17-03c1-644c-a553-53d49447f7a6",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 then self.used = true return end\n-- Splatoon VFX/buff elements converted to native cast triggers (geometry: Alderan DR Normal preset / cactbot / BossMod).\n-- Mercy Fourfold, Dahu shockwave drawing and Pawn Off have their own draw reactions.\nlocal SHAPES = {\n  [23212] = { k = 'circle', r = 1.5 },                   -- Seeker: Merciful Moon gaze orb marker\n  [22514] = { k = 'circle', r = 10 },                    -- Queen's Knight: Optimal Play (Sword Omen)\n  [22515] = { k = 'donut', ri = 5, ro = 24.34 },         -- Queen's Knight: Optimal Play (Shield Omen)\n  -- Turret's Tour: lasers come from Automatic Turret entities (9847) along their facing (preset: npc 9847, 40 long, width 6)\n  [22540] = { k = 'turrets' }, [22541] = { k = 'turrets' },  -- Queen's Guard\n  [23007] = { k = 'turrets' }, [23008] = { k = 'turrets' },  -- Queen phase\n  -- Judgment Blade: the helper's AoE cast (rect 70 long, width 30, centre offset 10 to the hit side).\n  -- 23427 pairs with boss 22978 and hits her RIGHT (checked: 29-11-2026 pull, glowing blade, nobody hit east).\n  -- 23426 (with 22977) is the mirror, from BossMod ID order; not yet seen in a log.\n  [23427] = { k = 'rect', l = 70, w = 30, side = -10, pad = 300 },\n  [23426] = { k = 'rect', l = 70, w = 30, side = 10, pad = 300 },\n  [22983] = { k = 'rect', l = 50, w = 10, back = 25 },   -- Queen: Heaven's Wrath line\n  -- Dahu shockwaves (cactbot 5760/5761 slow first cast). Only records state; '[Draw] Dahu - Shockwave (subtractive)' draws.\n  -- Log: first resolves +3.0s, opposite follow-up hits +5.6s. Fast follow-ups (22370/22371) are covered here.\n  [22368] = { k = 'shock', hs = -1 },                    -- Left-sided Shockwave first -> then right\n  [22369] = { k = 'shock', hs = 1 },                     -- Right-sided Shockwave first -> then left\n}\nlocal s = SHAPES[eventArgs.spellID]\nif not s then self.used = true return end\nlocal RED, SEG = 0x550000FF, 64\nlocal ms = math.floor((eventArgs.channelTimeMax or 3) * 1000) + (s.pad or 0)\nif s.k == 'turrets' then\n  local list = TensorCore.entityList('contentid=9847')\n  if list then\n    for _, t in pairs(list) do\n      if t.pos then Argus2.addTimedRectFilled(ms + 1000, t.pos.x, t.pos.y, t.pos.z, 40, 6, t.pos.h, RED, RED) end\n    end\n  end\n  self.used = true\n  return\nend\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used = true return end\nlocal p = e.pos\nlocal h = p.h\nlocal x, z = p.x, p.z\nif s.side then x = x + s.side * math.cos(h); z = z - s.side * math.sin(h) end\nif s.back then x = x - s.back * math.sin(h); z = z - s.back * math.cos(h) end\nif s.k == 'shock' then\n  local first = h - s.hs * (math.pi / 2)\n  DRDraws = DRDraws or {}\n  local now = Now()\n  DRDraws.shock = { x = x, y = p.y, z = z, h1 = first, h2 = first + math.pi, t1 = now + 3150, t2 = now + 5800 }\nelseif s.k == 'circle' then\n  Argus2.addTimedCircleFilled(ms, x, p.y, z, s.r, SEG, RED, RED)\nelseif s.k == 'donut' then\n  Argus2.addTimedDonutFilled(ms, x, p.y, z, s.ri, s.ro, SEG, RED, RED)\nelse\n  Argus2.addTimedRectFilled(ms, x, p.y, z, s.l, s.w, h, RED, RED)\nend\nself.used = true",
			executeType = 2,
			name = "[Draw] DR - converted Splatoon elements (native casts)",
			uuid = "e0f21ed5-b7ec-f54a-9794-658df94a949a",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 then self.used = true return end\n-- Replaces Splatoon buff-2447 bomb markers (buff never delivered in logs).\n-- cactbot Normal: Above Board -> 'Stand On Large Bomb'; after Reversal of Forces -> 'Stand On Small Bomb'.\n-- Logs: Above Board cast end +3s first set explodes, +6s second set. Normal: Burst/large (9842) first; after Reversal: Bolt/small (9841) first.\n-- Guard phase: Reversal 22527 / Above Board 22524. Queen phase: Reversal 22996 / Above Board 22993.\nDRDraws = DRDraws or {}\nlocal spell = eventArgs.spellID\nif spell == 22527 or spell == 22996 then DRDraws.reversalAt = Now() self.used = true return end\nif spell ~= 22524 and spell ~= 22993 then self.used = true return end\nlocal reversed = DRDraws.reversalAt ~= nil and (Now() - DRDraws.reversalAt) < 20000\nDRDraws.reversalAt = nil\nlocal standCid, avoidCid = 9842, 9841\nif reversed then standCid, avoidCid = 9841, 9842 end\nlocal castMs = math.floor((eventArgs.channelTimeMax or 5.7) * 1000)\nlocal GREEN, RED = 0x6600FF00, 0x660000FF\nlocal function mark(cid, life, color)\n  local list = TensorCore.entityList('contentid=' .. cid)\n  if not list then return end\n  for _, b in pairs(list) do\n    if b.pos then Argus2.addTimedCircleFilled(life, b.pos.x, b.pos.y, b.pos.z, 10, 64, color, color) end\n  end\nend\nmark(avoidCid, castMs + 6000, RED)\nmark(standCid, castMs + 3000, GREEN)\nself.used = true",
			executeType = 2,
			name = "[Draw] Queen's Guard / Queen - Above Board bombs",
			uuid = "83acc04e-0f8f-962f-826b-37ec84f54aa8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s = AnyoneCore and AnyoneCore.Settings\nif s then\n  if type(s.DutyHelper) == 'table' then s.DutyHelper.enabled = false end\n  if type(s.PrepullHelper) == 'table' then s.PrepullHelper.enabled = false end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"8c4e07fa-0fab-fcc9-b2db-83c71e72c940",
								true,
							},
							
							{
								"0b3fae05-a3a7-5759-92fa-90e0df8cf6ff",
								true,
							},
						},
						name = "Disable helpers",
						uuid = "e5cb905e-0ade-1606-b228-1c633aea5c7d",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "8c4e07fa-0fab-fcc9-b2db-83c71e72c940",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s = AnyoneCore and AnyoneCore.Settings\nif not s then return false end\nreturn not not ((type(s.DutyHelper) == 'table' and s.DutyHelper.enabled) or (type(s.PrepullHelper) == 'table' and s.PrepullHelper.enabled))",
						name = "Helper still on",
						uuid = "0b3fae05-a3a7-5759-92fa-90e0df8cf6ff",
						version = 3,
					},
				},
			},
			name = "[Utility] DR - disable Duty/Prepull Helper",
			throttleTime = 2000,
			uuid = "bc1a6acd-7879-6f92-8f0f-0319c4260873",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p = data.drAutoSimPending\nif not p then self.used = true return end\nlocal A = TensorCore.API.TensorACR\n-- Kill times from the 29-11-2026 debug logs (Lord: estimate). Pull starts on engage (no countdown), so the opener is not pre-planned.\nA.setAutoSimKillTime(p.kill)\nA.clearAutoSimUncertainty()\nA.addAutoSimUncertainty(0, 10)\nA.setAutoSimUnexpectedMovementPct(0.08)\ndata.drAutoSim = data.drAutoSim or {}\ndata.drAutoSim[p.key] = true\ndata.drAutoSimPending = nil\nself.used = true",
						conditions = 
						{
							
							{
								"512bbee3-b9e5-7704-a7e0-9728a497af72",
								true,
							},
							
							{
								"005decbe-69d4-a359-a1fc-236fa0c7bbc8",
								true,
							},
							
							{
								"fac57b7c-c5ad-48e6-8f10-79ad54e401e9",
								true,
							},
							
							{
								"660c2a90-8e42-1836-b23e-82002c2e66ed",
								true,
							},
						},
						name = "Set kill time",
						uuid = "fb7aeec7-577f-399b-ab63-f73dd2f2ce99",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "512bbee3-b9e5-7704-a7e0-9728a497af72",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "005decbe-69d4-a359-a1fc-236fa0c7bbc8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- No countdown in Delubrum: set up on combat start, keyed per boss per pull.\nlocal t = Player:GetTarget()\nif not t then return false end\nlocal key = t.contentid\nif t.name == 'Stygimoloch Lord' then key = 'lord' end\nlocal KILL = { [9834] = 300, [9751] = 120, [9838] = 300, [9840] = 300, [9843] = 300, [9849] = 300, [9755] = 110, [9853] = 340, [9863] = 360, lord = 300 }\nif not KILL[key] then return false end\n-- the four Queen's Guards share one encounter\nif key == 9840 or key == 9843 or key == 9849 then key = 9838 end\nif data.drAutoSim and data.drAutoSim[key] then return false end\nlocal ok, now = pcall(TensorCore.API.TensorACR.getAutoSimTime)\nif not (ok and type(now) == 'number') then return false end\ndata.drAutoSimPending = { key = key, kill = KILL[key] }\nreturn true",
						name = "New boss, AutoSim ready",
						uuid = "660c2a90-8e42-1836-b23e-82002c2e66ed",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "fac57b7c-c5ad-48e6-8f10-79ad54e401e9",
						version = 3,
					},
				},
			},
			name = "[AutoSim] DR - per-boss setup (no countdown)",
			throttleTime = 1000,
			uuid = "76821bae-7238-4156-9a89-85ad2e79fb6a",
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
			eventType = 27,
			execute = "if Player.localmapid ~= 936 then self.used = true return end\n-- First..Fourth Mercy each add a VFX on Trinity Seeker (9834) naming the cleave direction\n-- (dir = boss facing + offset). Only records them; '[Draw] Seeker - Mercy Fourfold cleaves' draws.\nlocal OFFSETS = { [997] = -math.pi / 4, [999] = math.pi / 4, [998] = -3 * math.pi / 4, [1000] = 3 * math.pi / 4 } -- fr, fl, br, bl\nlocal off = OFFSETS[eventArgs.vfxID]\nif not off or eventArgs.primaryEntityContentID ~= 9834 then self.used = true return end\nlocal boss = TensorCore.mGetEntity(eventArgs.primaryEntityID)\nif not boss then self.used = true return end\nDRDraws = DRDraws or {}\nlocal now = Now()\nlocal m = DRDraws.mercy\nif not m or not m.hits or (now - m.last) > 8000 or #m.hits >= 4 then\n  m = { hits = {}, boss = eventArgs.primaryEntityID }\n  DRDraws.mercy = m\nend\nlocal p = boss.pos\ntable.insert(m.hits, { x = p.x, y = p.y, z = p.z, h = p.h + off })\nm.last = now\nself.used = true",
			executeType = 2,
			name = "[Draw] Seeker - Mercy Fourfold pre-draws",
			uuid = "b03c2b2b-b7b0-1a8e-8fe2-728d047da259",
			version = 2,
		},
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
						alertDuration = 6000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Go behind the barricade",
						conditions = 
						{
							
							{
								"2b42df76-24a1-31e5-a3d3-7c18caa9ba98",
								true,
							},
							
							{
								"178be9f3-279b-d74f-aa9b-4d209c2d70c3",
								true,
							},
						},
						uuid = "08bcf7a9-2b35-c6d0-ad48-bb048b2e9da8",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 6000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Get knocked back into the barrier",
						conditions = 
						{
							
							{
								"2b42df76-24a1-31e5-a3d3-7c18caa9ba98",
								true,
							},
							
							{
								"badc2ff7-11b2-4bd7-8f04-606c9776c3d2",
								true,
							},
						},
						uuid = "58c2196c-c8cc-5fd4-bd62-ad1560dd2a2d",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "2b42df76-24a1-31e5-a3d3-7c18caa9ba98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 23201,
						name = "Baleful Blade (out)",
						uuid = "178be9f3-279b-d74f-aa9b-4d209c2d70c3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 23202,
						name = "Baleful Blade (knockback)",
						uuid = "badc2ff7-11b2-4bd7-8f04-606c9776c3d2",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Callout] Seeker - Baleful Blade barricade",
			uuid = "4515b586-bed3-21b6-8107-0f4fe945cce3",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 or eventArgs.spellID ~= 23203 then self.used = true return end\n-- BossMod DRS1 IronSplitter + cactbot center (-0.015, 277.97): Seeker distance from center selects the ring set.\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used = true return end\nlocal CX, CZ = -0.01531982, 277.9735\nlocal d = math.sqrt((e.pos.x - CX) ^ 2 + (e.pos.z - CZ) ^ 2)\nlocal tiles = d < 3 or (d > 9 and d < 11) or (d > 17 and d < 19)\nlocal hazards\nif tiles then\n  hazards = { {0, 4}, {8, 12}, {16, 20} }\nelse\n  hazards = { {4, 8}, {12, 16}, {20, 25} }\nend\nDRDraws = DRDraws or {}\nDRDraws.splitter = { x = CX, y = e.pos.y, z = CZ, hazards = hazards, expires = Now() + math.floor((eventArgs.channelTimeMax or 4.7) * 1000) + 300 }\nself.used = true",
			executeType = 2,
			name = "[Draw] Seeker - Iron Splitter capture",
			uuid = "98b40779-e50e-0e45-99ca-8261d84b58fe",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal s = DRDraws and DRDraws.splitter\nif not s then return end\nif Now() > s.expires then DRDraws.splitter = nil return end\nlocal ch = Argus2.getNextUnusedChannel(true)\nif not ch then return end\nlocal F = Argus2.RenderFlags\nlocal BASE = F.FLAG_OCCLUSION_BASE + F.FLAG_WARP_TERRAIN\nlocal OCC = F.FLAG_OCCLUDE + F.FLAG_WARP_TERRAIN\nlocal GREEN, SEG = 0x5500FF00, 64\n-- visible safe base = whole arena; hazard rings cut out of it\nArgus.addCircleFilled(s.x, s.y, s.z, 25, SEG, GREEN, nil, nil, nil, nil, nil, false, BASE, ch)\nfor _, r in ipairs(s.hazards) do\n  if r[1] == 0 then\n    Argus.addCircleFilled(s.x, s.y, s.z, r[2], SEG, GREEN, nil, nil, nil, nil, nil, false, OCC, ch)\n  else\n    Argus.addDonutFilled(s.x, s.y, s.z, r[1], r[2], SEG, GREEN, nil, nil, nil, nil, nil, false, OCC, ch)\n  end\nend",
			executeType = 2,
			name = "[Draw] Seeker - Iron Splitter safe rings (subtractive)",
			uuid = "6452e64c-e102-543f-82ed-1eae0ca52d84",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 or eventArgs.spellID ~= 23212 then self.used = true return end\n-- Merciful Moon (cactbot 5AAC 'Look Away From Orb'): gaze from the Aetherial Orb.\nDRDraws = DRDraws or {}\nDRDraws.moon = { orb = eventArgs.entityID, expires = Now() + math.floor((eventArgs.channelTimeMax or 3.7) * 1000) + 300 }\nself.used = true",
			executeType = 2,
			name = "[Gaze] Seeker - Merciful Moon capture",
			uuid = "0627a4bd-906c-9f24-a36b-d625d821712d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local A = TensorCore.API.TensorACR\nlocal m = DRDraws and DRDraws.moon\nlocal orb = m and Now() <= m.expires and TensorCore.mGetEntity(m.orb)\nif orb and orb.pos then\n  local p = Player.pos\n  -- face directly away from the orb\n  A.setLockFaceHeading(math.atan2(p.x - orb.pos.x, p.z - orb.pos.z))\n  A.setHardLockFace(true)\n  A.toggleLockFace(true)\n  DRDraws.moonOwnsLock = true\nelse\n  if DRDraws.moonOwnsLock then\n    A.toggleLockFace(false)\n    A.setHardLockFace(false)\n  end\n  DRDraws.moonOwnsLock = nil\n  DRDraws.moon = nil\nend\nself.used = true",
						conditions = 
						{
							
							{
								"af586079-43da-06ba-aa37-8b221ea13b1e",
								true,
							},
							
							{
								"4d77780e-81cb-a083-af7f-d124b6412bc4",
								true,
							},
						},
						name = "Face away / release",
						uuid = "0f97a609-cf75-b533-86b8-45b2ab1fcf18",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "af586079-43da-06ba-aa37-8b221ea13b1e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local m = DRDraws and DRDraws.moon\nreturn not not (m or (DRDraws and DRDraws.moonOwnsLock))",
						name = "Gaze active or lock owned",
						uuid = "4d77780e-81cb-a083-af7f-d124b6412bc4",
						version = 3,
					},
				},
			},
			name = "[Gaze] Seeker - Merciful Moon lockface",
			throttleTime = 100,
			uuid = "b7e22d88-e941-5215-afe6-25465c97a5be",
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
			eventType = 4,
			execute = "if Player.localmapid ~= 936 or eventArgs.markerID ~= 237 then self.used = true return end\n-- Dead Iron (cactbot headmarker 00ED): 50-long 30-degree cone from Trinity Seeker toward each marked player at release.\n-- Log 29-11-2026: marker -> hit +4.5..5.1s.\nlocal seeker\nlocal list = TensorCore.entityList('contentid=9834')\nif list then for _, e in pairs(list) do if e.targetable and e.pos then seeker = e break end end end\nif not seeker then self.used = true return end\nDRDraws = DRDraws or {}\nlocal d = DRDraws.deadIron\nif not d or Now() > d.expires then\n  d = { targets = {}, x = seeker.pos.x, y = seeker.pos.y, z = seeker.pos.z }\n  DRDraws.deadIron = d\nend\nd.targets[eventArgs.entityID] = true\nd.expires = Now() + 5100\nself.used = true",
			executeType = 2,
			name = "[Draw] Seeker - Dead Iron capture",
			uuid = "c41140be-ef0a-1aaf-89ad-3ebbc09c95fd",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal d = DRDraws and DRDraws.deadIron\nif not d then return end\nif Now() > d.expires then DRDraws.deadIron = nil return end\nlocal RED, MINE = 0x550000FF, 0x660080FF\nfor id in pairs(d.targets) do\n  local t = TensorCore.mGetEntity(id)\n  if t and t.pos then\n    local h = math.atan2(t.pos.x - d.x, t.pos.z - d.z)\n    local c = (id == Player.id) and MINE or RED\n    Argus.addConeFilled(d.x, d.y, d.z, 50, math.rad(30), h, 32, c)\n  end\nend",
			executeType = 2,
			name = "[Draw] Seeker - Dead Iron cones (follow)",
			uuid = "b71be5d9-5ba0-727c-aef8-49eca6b9026c",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 or eventArgs.spellID ~= 22357 then self.used = true return end\n-- Feral Howl: raidwide knockback from Dahu that cannot be immuned (BossMod DRS3: knockback 30, arena circle r30 at 82,138).\nlocal e = TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used = true return end\nDRDraws = DRDraws or {}\nlocal castMs = math.floor((eventArgs.channelTimeMax or 4.7) * 1000)\nDRDraws.howl = { x = e.pos.x, z = e.pos.z, expires = Now() + castMs + 300 }\n-- Enable the ACR KB Cancel Quick Toggle (resolved by _KBCancel suffix); restored by 'Feral Howl KB Cancel restore'.\nfor _, t in ipairs(TensorCore.API.TensorACR.getQuickToggles() or {}) do\n  local v = t.var\n  if t.enabled and type(v) == 'string' and v:match('_KBCancel$') then\n    if _G[v] == false and not DRDraws.kbCancel then\n      _G[v] = true\n      DRDraws.kbCancel = { var = v, restoreAt = Now() + castMs + 2500 }\n    elseif DRDraws.kbCancel then\n      DRDraws.kbCancel.restoreAt = Now() + castMs + 2500\n    end\n    break\n  end\nend\nself.used = true",
			executeType = 2,
			name = "[Draw] Dahu - Feral Howl capture",
			uuid = "04e0eda3-f698-3f9d-a255-4f03aa499bde",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal k = DRDraws and DRDraws.howl\nif not k then return end\nif Now() > k.expires then DRDraws.howl = nil return end\nlocal p = Player.pos\nlocal dx, dz = p.x - k.x, p.z - k.z\nlocal d = math.sqrt(dx * dx + dz * dz)\nif d < 0.01 then dx, dz, d = 0, 1, 1 end\nlocal KB, CX, CZ, R = 30, 82, 138, 30\nlocal lx, lz = p.x + dx / d * KB, p.z + dz / d * KB\nlocal out = math.sqrt((lx - CX) ^ 2 + (lz - CZ) ^ 2) > R\nlocal col = out and 0x990000FF or 0x9900FF00\nArgus.addLineFilled(p.x, p.y, p.z, lx, p.y, lz, col, 2, 0)\nArgus.addCircleFilled(lx, p.y, lz, 1, 32, col)",
			executeType = 2,
			name = "[Draw] Dahu - Feral Howl knockback landing",
			uuid = "25ae05fd-425a-c3ef-9fc5-a35c28971e91",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local k = DRDraws and DRDraws.kbCancel\nif k and k.var then _G[k.var] = false end\nDRDraws.kbCancel = nil\nself.used = true",
						conditions = 
						{
							
							{
								"9188de2d-c48b-33e6-81e3-e362a456a15d",
								true,
							},
						},
						name = "Restore KB Cancel",
						uuid = "33ce1933-94be-cae3-abbf-b15fd12b0097",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k = DRDraws and DRDraws.kbCancel\nreturn not not (k and (Now() >= k.restoreAt or Player.localmapid ~= 936))",
						dequeueIfLuaFalse = true,
						name = "KB Cancel owned and due",
						uuid = "9188de2d-c48b-33e6-81e3-e362a456a15d",
						version = 3,
					},
				},
			},
			name = "[Utility] DR - KB Cancel restore",
			throttleTime = 500,
			uuid = "ec954eb6-12ff-4743-afef-142891622aac",
			version = 2,
		},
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
						alertPriority = 3,
						alertTTS = true,
						alertText = "Get in (under Knight)",
						conditions = 
						{
							
							{
								"12fcde35-8e60-9e0b-a159-1c4f7b560a14",
								true,
							},
							
							{
								"21eb9d7b-735b-a69a-8d8b-c252d397b739",
								true,
							},
						},
						uuid = "460d9c48-640e-f913-a94a-aeede2e60e01",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertTTS = true,
						alertText = "Get out (away from Knight)",
						conditions = 
						{
							
							{
								"12fcde35-8e60-9e0b-a159-1c4f7b560a14",
								true,
							},
							
							{
								"4f8dbbfc-d42f-bb98-9d98-e5a7682ca338",
								true,
							},
						},
						uuid = "a5ddb1da-fd39-af94-ad18-f6a5ff041d77",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "12fcde35-8e60-9e0b-a159-1c4f7b560a14",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22515,
						name = "Optimal Play (Shield Omen)",
						uuid = "21eb9d7b-735b-a69a-8d8b-c252d397b739",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22514,
						name = "Optimal Play (Sword Omen)",
						uuid = "4f8dbbfc-d42f-bb98-9d98-e5a7682ca338",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Callout] Queen's Knight - Optimal Play in/out",
			uuid = "cb4178a7-f007-f158-9eb0-16b15cbe2edd",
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
			eventType = 3,
			execute = "if Player.localmapid ~= 936 then self.used = true return end\n-- Coat of Arms: Aetherial Ward (9839) directional parry. BossMod DRS4: FB cast = front+back parried, LR cast = left+right.\n-- Normal IDs from 29-11-2026 log: 22518 / 22519; FB/LR assignment assumed from Savage ID order (FB lower) - unverified.\nlocal SIDES = { [22518] = 'fb', [22519] = 'lr' }\nlocal s = SIDES[eventArgs.spellID]\nif not s then self.used = true return end\nDRDraws = DRDraws or {}\nDRDraws.parry = DRDraws.parry or {}\nDRDraws.parry[eventArgs.entityID] = { sides = s, since = Now() }\n-- AutoSim: repositioning to an open side after the parry applies (estimated 3s, user-approved).\n-- All four wards cast together, so add the window once per batch.\nif not DRDraws.coatPhaseAt or (Now() - DRDraws.coatPhaseAt) > 10000 then\n  DRDraws.coatPhaseAt = Now()\n  local A = TensorCore.API.TensorACR\n  local ok, t = false, nil\n    if A.isAutoSimCapable() and A.isAutoSimReady() then ok, t = pcall(A.getAutoSimTime) end\n  if ok and type(t) == 'number' then\n    local start = t + (eventArgs.channelTimeMax or 3.7)\n    pcall(A.addAutoSimPhase, 'CasterDowntime', start, start + 3)\n    pcall(A.addAutoSimPhase, 'Positional', start, start + 3)\n  end\nend\nself.used = true",
			executeType = 2,
			name = "[Draw] Queen's Guard - Coat of Arms capture",
			uuid = "3af69eaa-316a-9c92-ad3c-3a5a56c11376",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal t = DRDraws and DRDraws.parry\nif not t then return end\nlocal RED, GREEN = 0x550000FF, 0x4400FF00\nlocal any = false\nfor id, v in pairs(t) do\n  local w = TensorCore.mGetEntity(id)\n  if not w or not w.pos or (w.hp and w.hp.current == 0) or (Now() - v.since) > 60000 then\n    t[id] = nil\n  else\n    any = true\n    local p = w.pos\n    local fb = v.sides == 'fb'\n    -- four 90-degree quadrants around the ward: front, right, back, left\n    for i = 0, 3 do\n      local h = p.h - i * (math.pi / 2)\n      local isFB = (i % 2 == 0)\n      local col = (isFB == fb) and RED or GREEN\n      Argus.addConeFilled(p.x, p.y, p.z, 8, math.pi / 2, h, 32, col)\n    end\n  end\nend\nif not any then DRDraws.parry = nil end",
			executeType = 2,
			name = "[Draw] Queen's Guard - Coat of Arms parry sides",
			uuid = "3c4b0911-b67a-2296-b250-f5e83f2c3b26",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal pp = Player.pos\n-- Bozjan Phantom arena only (centre 202, -370)\nif math.abs(pp.x - 202) > 40 or math.abs(pp.z + 370) > 40 then return end\nDRDraws = DRDraws or {}\nlocal m = DRDraws.miasma\nlocal now = Now()\nif m and now > m.expires then m = nil DRDraws.miasma = nil end\n-- Read the miasma helpers' casts directly (10x a second): several start in the same instant and an\n-- event reaction can drop some. 22437 Creeping = lane (50 x 12). 22441 Swirling = donut 5-19, first\n-- hit at helper z+5, then +6 north every ~1.6s (8 hits). The channel id stays set after the cast bar\n-- is full, so only casts with time left count. The boss's Summon (22443) ends the sequence.\nlocal last = DRDraws.miasmaScan or 0\nif now >= last or now < last - 1000 then\n  DRDraws.miasmaScan = now + 100\n  for id, e in pairs(TensorCore.entityList('contentid=9755') or {}) do\n    local c = e.castinginfo\n    local spell = c and c.channelingid\n    local elapsed = c and c.channeltime or 0\n    local remain = c and ((c.casttime or 0) - elapsed) or 0\n    if spell == 22443 and remain > 0.05 then\n      DRDraws.miasma = nil\n      return\n    end\n    if (spell == 22437 or spell == 22441) and remain > 0.05 and not (m and m.seen[id]) then\n      if not m then\n        local start = now - math.floor(elapsed * 1000)\n        m = { start = start, expires = start + 22000, lanes = {}, donuts = {}, seen = {} }\n        DRDraws.miasma = m\n      end\n      m.seen[id] = true\n      local hit = now + math.floor(remain * 1000) + 300\n      if spell == 22437 then\n        table.insert(m.lanes, { x = e.pos.x, y = e.pos.y, z = e.pos.z, hitAt = hit })\n      else\n        table.insert(m.donuts, { x = e.pos.x, y = e.pos.y, z0 = e.pos.z + 5, firstAt = hit })\n      end\n    end\n  end\nend\nif not m then return end\nlocal ch = Argus2.getNextUnusedChannel(true)\nif not ch then return end\nlocal F = Argus2.RenderFlags\nlocal BASE = F.FLAG_OCCLUSION_BASE + F.FLAG_WARP_TERRAIN\nlocal OCC = F.FLAG_OCCLUDE + F.FLAG_WARP_TERRAIN\nlocal GREEN, SEG = 0x5500FF00, 64\n-- arena: x 178..226, z -394..-346 (miasma helper columns/rows); visible safe base\nlocal y = -97\n-- addRectFilled(x,y,z,length,width,heading,fill,outline,thick,ignoreBase,gDist,gMin,gInt,oldDraw,flags,channel)\nArgus.addRectFilled(202, y, -394, 48, 48, 0, GREEN, nil, nil, nil, nil, nil, nil, false, BASE, ch)\nlocal any = false\nfor _, l in ipairs(m.lanes) do\n  if now <= l.hitAt then\n    any = true\n    Argus.addRectFilled(l.x, l.y, l.z, 50, 12, 0, GREEN, nil, nil, nil, nil, nil, nil, false, OCC, ch)\n  end\nend\nlocal STEP, HITS = 1620, 8\nlocal function nextHit(d)\n  if now <= d.firstAt then return 0 end\n  return math.floor((now - d.firstAt) / STEP) + 1\nend\nfor _, d in ipairs(m.donuts) do\n  local k = nextHit(d)\n  if k < HITS then\n    any = true\n    Argus.addDonutFilled(d.x, d.y, d.z0 + 6 * k, 5, 19, SEG, GREEN, nil, nil, nil, nil, nil, false, OCC, ch)\n  end\nend\n-- Second Manipulate pattern (two donuts): guide to one donut hole and ride it. Locked once per sequence.\nif #m.donuts == 2 then\n  if not m.pick then\n    local a, b = m.donuts[1], m.donuts[2]\n    m.pick = math.abs(pp.x - a.x) <= math.abs(pp.x - b.x) and 1 or 2\n  end\n  local d = m.donuts[m.pick]\n  local k = nextHit(d)\n  if k < HITS then\n    local hz = d.z0 + 6 * k\n    Argus.addCircleFilled(d.x, d.y, hz, 5, 48, 0x00000000, 0xFFFFFFFF, 3)\n    Argus.addCircleFilled(d.x, d.y, hz, 0.8, 32, 0xCC00FF00)\n    Argus.addLineFilled(pp.x, pp.y, pp.z, d.x, pp.y, hz, 0x9900FF00, 2, 0)\n  end\nend\nif not any and (now - m.start) > 12000 then DRDraws.miasma = nil end",
			executeType = 2,
			name = "[Draw] Phantom - Miasma safe area (subtractive)",
			uuid = "f5170a79-fa29-4b3e-b4ea-25bedbfb41fc",
			version = 2,
		},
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
						alertDuration = 6000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Stand in the square",
						conditions = 
						{
							
							{
								"b9d957a6-71da-100b-b7bf-041eec7ea1ea",
								true,
							},
							
							{
								"c7fc4f98-94e9-295f-9d26-3f74f9d27614",
								true,
							},
							
							{
								"a616d231-5162-9c41-88dd-7dfccde52d4f",
								true,
							},
						},
						uuid = "dc8a0934-4011-799d-b5fa-5bf73a302f33",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.drManipCount = (data.drManipCount or 0) + 1\nself.used = true",
						conditions = 
						{
							
							{
								"b9d957a6-71da-100b-b7bf-041eec7ea1ea",
								true,
							},
							
							{
								"c7fc4f98-94e9-295f-9d26-3f74f9d27614",
								true,
							},
						},
						name = "Count Manipulate",
						uuid = "896c031d-4834-0310-9320-ace472017d96",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 6000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Unavoidable knockback",
						conditions = 
						{
							
							{
								"b9d957a6-71da-100b-b7bf-041eec7ea1ea",
								true,
							},
							
							{
								"3150df8f-9e81-1fd9-a889-56df534a6f7c",
								true,
							},
						},
						uuid = "648d0768-eefb-80a9-b131-ff2cfe1bef96",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "b9d957a6-71da-100b-b7bf-041eec7ea1ea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22436,
						name = "Manipulate Miasma",
						uuid = "c7fc4f98-94e9-295f-9d26-3f74f9d27614",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not (data and data.drManipCount and data.drManipCount >= 1)",
						name = "First Manipulate this pull",
						uuid = "a616d231-5162-9c41-88dd-7dfccde52d4f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22444,
						name = "Undying Hatred",
						uuid = "3150df8f-9e81-1fd9-a889-56df534a6f7c",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Callout] Phantom - Miasma square / Undying Hatred",
			uuid = "4269ccea-a951-144a-a83d-9fc16756a9cc",
			version = 2,
		},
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
						alertDuration = 6000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Go to safe side",
						conditions = 
						{
							
							{
								"75e33d57-9dba-7d95-a066-d8e163eaa7b5",
								true,
							},
							
							{
								"e4a77bb4-eddf-0066-89b3-347e44bfbaa0",
								true,
							},
							
							{
								"563aa167-93ea-b7ee-a635-52def7acfd18",
								true,
							},
						},
						uuid = "cbb20baf-07a1-1f75-98f1-f49fbae0765f",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "75e33d57-9dba-7d95-a066-d8e163eaa7b5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22437,
						name = "Creeping Miasma hit",
						uuid = "e4a77bb4-eddf-0066-89b3-347e44bfbaa0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not not (data and data.drManipCount == 1)",
						name = "During first Manipulate",
						uuid = "563aa167-93ea-b7ee-a635-52def7acfd18",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Callout] Phantom - Miasma go to safe side",
			uuid = "bd9ff0bf-9f65-bd33-8e53-241d137d5cee",
			version = 2,
		},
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
						alertDuration = 7000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Get out",
						conditions = 
						{
							
							{
								"2fbb2d72-52d8-18ad-bdbe-2a4899054d98",
								true,
							},
							
							{
								"570a83f7-bd54-bfc9-81b0-05b00fe2eb00",
								true,
							},
						},
						uuid = "82a3ea72-86aa-0531-83db-72c300ab3885",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 7000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Get in, behind",
						conditions = 
						{
							
							{
								"2fbb2d72-52d8-18ad-bdbe-2a4899054d98",
								true,
							},
							
							{
								"05c9bcc9-d5ca-467f-8b09-81d89bdb0c59",
								true,
							},
						},
						uuid = "f029e080-6e7d-082b-9286-eed184a1e8aa",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 7000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Get in, front",
						conditions = 
						{
							
							{
								"2fbb2d72-52d8-18ad-bdbe-2a4899054d98",
								true,
							},
							
							{
								"b1db7200-e5e3-47a4-a7e0-16e90d802265",
								true,
							},
						},
						uuid = "4253b45c-2b85-c815-b9ab-0a12985264b6",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "2fbb2d72-52d8-18ad-bdbe-2a4899054d98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22919,
						name = "Arsenal staff",
						uuid = "570a83f7-bd54-bfc9-81b0-05b00fe2eb00",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22918,
						name = "Arsenal bow",
						uuid = "05c9bcc9-d5ca-467f-8b09-81d89bdb0c59",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22917,
						name = "Arsenal sword",
						uuid = "b1db7200-e5e3-47a4-a7e0-16e90d802265",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Callout] Avowed - Allegiant Arsenal in/out",
			uuid = "6ca63ae3-1fb2-8b88-a3f6-3e300141a17d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Orb blasts and the safe Pawn Off (22535): hide the game omen and Moogle (lasts until game restart; DR-only IDs).\n-- Judgment Blade: Moogle only; the profile draws the real offset half.\nlocal NAMES = { [22884] = 'Chill Blast', [22885] = 'Freezing Blast', [22886] = 'Heated Blast', [22887] = 'Searing Blast',\n  [22535] = 'Pawn Off (safe)',\n  [22977] = 'Judgment Blade', [22978] = 'Judgment Blade', [23426] = 'Judgment Blade', [23427] = 'Judgment Blade' }\nlocal bl = MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id, name in pairs(NAMES) do\n  if id < 22900 then\n    Argus.setActionAOEType(id, 0, 0)\n    Argus.setActionAOEType(id, 1, 0)\n  end\n  if bl then bl[id] = { label = name, source = 'Delubrum Reginae Reactions (EU Ultimate)' } end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"496be7e5-8b5c-62a5-b9fd-0906c8e0b62b",
								true,
							},
							
							{
								"45639f81-67b0-2944-ba7b-09a1084a1b35",
								true,
							},
						},
						name = "Hide replaced telegraphs",
						uuid = "804d4b15-5f80-263f-83e6-969fab7c8d96",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "496be7e5-8b5c-62a5-b9fd-0906c8e0b62b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local bl = MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor _, id in ipairs({ 22884, 22885, 22886, 22887, 22535, 22977, 22978, 23426, 23427 }) do\n  if id < 22900 and Argus.getActionAOEType(id, 0) ~= 0 then return true end\n  if bl then\n    local e = bl[id]\n    if type(e) ~= 'table' or e.source ~= 'Delubrum Reginae Reactions (EU Ultimate)' then return true end\n  end\nend\nreturn false",
						name = "Telegraph still visible",
						uuid = "45639f81-67b0-2944-ba7b-09a1084a1b35",
						version = 3,
					},
				},
			},
			name = "[Utility] DR - hide replaced telegraphs",
			throttleTime = 5000,
			uuid = "7d5575cf-cfb8-3da9-81ce-2e94e61903e6",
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
			eventType = 14,
			execute = "-- Arrow floor layout. Only layout seen so far: 21/16/32 (log 20261129-0326-936-2).\nif Player.localmapid == 936 and eventArgs.a1 == 21 and eventArgs.a2 == 16 and eventArgs.a3 == 32 then\n  DRDraws = DRDraws or {}\n  DRDraws.shot = { expires = Now() + 14000 } -- arrows hit +13.5s\nend\nself.used = true",
			executeType = 2,
			name = "[Draw] Avowed - Shimmering Shot capture",
			uuid = "d0673e1f-f978-cf9c-a630-44ad36c74bc7",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal s = DRDraws and DRDraws.shot\nif not s then return end\nlocal now = Now()\nif now > s.expires then DRDraws.shot = nil return end\nif not s.ready then\n  -- confirm arrow spawn rows match the observed pull: Frost (9857) z=-82, Spark (9855) z=-62, west edge\n  local function seen(id, z)\n    for _, e in pairs(TensorCore.entityList('contentid=' .. id) or {}) do\n      if math.abs(e.pos.x + 297) < 2 and math.abs(e.pos.z - z) < 2 then return true end\n    end\n    return false\n  end\n  if not (seen(9857, -82) and seen(9855, -62)) then return end\n  s.ready = true\nend\n-- running temperature plus Elemental Brand\nlocal BASE = { [2205] = 1, [2212] = 2, [2268] = -1, [2274] = -2 }\nlocal BRAND = { [2277] = 1, [2291] = 2, [2292] = -1, [2296] = -2 }\nlocal temp = 0\nfor _, buff in pairs(Player.buffs or {}) do\n  temp = temp + (BASE[buff.id] or 0) + (BRAND[buff.id] or 0)\nend\n-- Arrow names are inverted: Frost arrow (hits z=-102) gives -1, Spark arrow (hits z=-82) gives +1.\n-- So hot (+1) stands at -102, cold (-1) at -82.\nlocal z = (temp == 1 and -102) or (temp == -1 and -82) or nil\nif not z then return end\nArgus.addRectFilled(-252, -182, z - 5, 10, 10, 0, 0x6600FF00, 0xFFFFFFFF, 3)",
			executeType = 2,
			name = "[Draw] Avowed - Shimmering Shot safe square",
			uuid = "bb5bdc50-8dba-a64e-9825-c08bfa2075e1",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal s = DRDraws and DRDraws.arsenal\nif not s then return end\nlocal e = TensorCore.mGetEntity(s.id)\nif Now() > s.expires or not e or not e.alive then DRDraws.arsenal = nil return end\nlocal p = e.pos\nlocal FILL, LINE = 0x550000FF, 0x990000FF\nif s.weapon == 'staff' then\n  -- Fury of Bozja: get out of 10y\n  Argus.addCircleFilled(p.x, p.y, p.z, 10, 64, FILL, LINE, 2)\nelse\n  -- 270 cone following the boss: bow hits the front (safe behind), sword hits the rear (safe in front)\n  local h = p.h + (s.weapon == 'sword' and math.pi or 0)\n  Argus.addConeFilled(p.x, p.y, p.z, 35, math.rad(270), h, 64, FILL, LINE, 2)\nend",
			executeType = 2,
			name = "[Draw] Avowed - Allegiant Arsenal (follow)",
			uuid = "b7bad532-f9d3-5496-8d5c-f961e07a2f14",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal pp = Player.pos\n-- Queen arena only (centre -272, -415)\nif math.abs(pp.x + 272) > 30 or math.abs(pp.z + 415) > 30 then return end\nDRDraws = DRDraws or {}\nlocal c = DRDraws.chess\nif not c then c = {} DRDraws.chess = c end\nlocal now = Now()\n-- Read the guards' step auras directly (968 = 1, 969 = 2, 970 = 3 steps of 10y): an aura event\n-- reaction recorded only one of two guards that changed in the same instant. Scan 4x a second.\nif now >= (DRDraws.chessScan or 0) or now < (DRDraws.chessScan or 0) - 1000 then\n  DRDraws.chessScan = now + 250\n  for _, cid in ipairs({ 9838, 9840, 9843, 9849 }) do\n    for id, e in pairs(TensorCore.entityList('contentid=' .. cid) or {}) do\n      if not c[id] then\n        local _, aura = Argus.getEntityAuras(id)\n        local steps = (aura == 968 and 1) or (aura == 969 and 2) or (aura == 970 and 3)\n        if steps then\n          local p = e.pos\n          c[id] = {\n            x = p.x + math.sin(p.h) * steps * 10, y = p.y, z = p.z + math.cos(p.h) * steps * 10,\n            h = p.h, expires = now + 40000,\n          }\n        end\n      end\n    end\n  end\nend\nlocal HIT = { [22970] = true, [22971] = true, [22972] = true, [22973] = true } -- the Ends / the Means\nfor id, g in pairs(c) do\n  local e = TensorCore.mGetEntity(id)\n  local ci = e and e.castinginfo\n  if not g.hit and ci and HIT[ci.channelingid] then\n    g.hit = true\n    g.expires = now + 2200 -- second hit lands ~2s after the channel starts\n  end\n  if now > g.expires or not e then\n    c[id] = nil\n  else\n    -- + shape: two 120 x 10 bars through the guard's final position\n    for i = 0, 1 do\n      local h = g.h + i * math.pi / 2\n      Argus.addRectFilled(g.x - math.sin(h) * 60, g.y, g.z - math.cos(h) * 60, 120, 10, h, 0x440000FF, 0x990000FF, 2)\n    end\n  end\nend",
			executeType = 2,
			name = "[Draw] Queen - Chess cross AoEs",
			uuid = "d604812b-60f3-238a-be22-4ba00244fffd",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal p = Player.pos\n-- Queen arena only: 5x5 grid of 10y squares centred (-272, -415)\nif math.abs(p.x + 272) > 30 or math.abs(p.z + 415) > 30 then return end\n-- 'Movement Edict' is the announcement; 'Your Move: N Squares' is when it counts.\nlocal EDICT = { [2474] = 2, [2475] = 3, [2476] = 4, [2477] = 2, [2478] = 3, [2479] = 4 }\nlocal move, moveId, n, left\nfor _, b in pairs(Player.buffs or {}) do\n  local m = b.name and tonumber(string.match(b.name, '^Your Move: (%d) Square'))\n  if m then move, moveId = m, b.id end\n  if EDICT[b.id] and (not left or b.duration < left) then n, left = EDICT[b.id], b.duration end\nend\nDRDraws = DRDraws or {}\nlocal cx, cz = math.floor((p.x + 272) / 10 + 0.5), math.floor((p.z + 415) / 10 + 0.5)\nlocal s = DRDraws.edict\nif move then\n  -- lock the square you stand on when Your Move starts\n  if not s or s.id ~= moveId then s = { id = moveId, n = move, cx = cx, cz = cz } DRDraws.edict = s end\nelseif n then\n  s = { n = n, cx = cx, cz = cz, preview = true } -- follows you until Your Move\n  DRDraws.edict = s\nelse\n  DRDraws.edict = nil return\nend\nlocal fill, line = 0x5500FF00, 0xCC00FF00\nif s.preview then fill, line = 0x2200FF00, 0x8800FF00 end\nfor x = -2, 2 do\n  for z = -2, 2 do\n    if math.abs(x - s.cx) + math.abs(z - s.cz) == s.n then\n      local sx, sz = -272 + x * 10, -415 + z * 10\n      -- hide squares under a guard's + AoE ('[Draw] Queen - Chess cross AoEs')\n      local danger = false\n      for _, g in pairs(DRDraws.chess or {}) do\n        if math.abs(sx - g.x) < 5 or math.abs(sz - g.z) < 5 then danger = true end\n      end\n      if not danger then\n        Argus.addRectFilled(sx, -175, sz - 5, 10, 9.4, 0, fill, line, 2)\n      end\n    end\n  end\nend",
			executeType = 2,
			name = "[Draw] Queen - Movement Edict squares",
			uuid = "0ea3ee90-f867-604c-8088-1ede685527c5",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal m = DRDraws and DRDraws.mercy\nif not m or not m.hits or not m.hits[1] then return end\nlocal now = Now()\n-- Timing anchor is the boss's Mercy Fourfold cast (23195): first hit 2.23s after it starts, then every\n-- 1.93s (29-11-2026 logs). The VFX are not evenly spaced, so they must not drive the timing.\nlocal FIRST, STEP = 2230, 1930\nif not m.hit1 then\n  local boss = TensorCore.mGetEntity(m.boss)\n  local c = boss and boss.castinginfo\n  if c and c.channelingid == 23195 then\n    m.hit1 = now + FIRST - math.floor((c.channeltime or 0) * 1000)\n  elseif (now - m.last) > 15000 then\n    DRDraws.mercy = nil return\n  end\nend\nlocal i = 1\nif m.hit1 and now > m.hit1 + 150 then i = math.floor((now - m.hit1 - 150) / STEP) + 2 end\nif i > 4 then DRDraws.mercy = nil return end\nlocal cur = m.hits[i]\nif not cur then return end\n-- Subtractive: green arena (centre 0,278 r25) minus the next hit; only that hit is red.\nlocal ch = Argus2.getNextUnusedChannel(true)\nif ch then\n  local F = Argus2.RenderFlags\n  Argus.addCircleFilled(0, cur.y, 278, 25, 96, 0x5500FF00, nil, nil, nil, nil, nil, false,\n    F.FLAG_OCCLUSION_BASE + F.FLAG_WARP_TERRAIN, ch)\n  Argus.addConeFilled(cur.x, cur.y, cur.z, 50, math.pi, cur.h, 64, 0x5500FF00, nil, nil, nil, nil, nil, false,\n    F.FLAG_OCCLUDE + F.FLAG_WARP_TERRAIN, ch)\nend\nArgus.addConeFilled(cur.x, cur.y, cur.z, 50, math.pi, cur.h, 64, 0x660000FF, 0xFF0000FF, 3)",
			executeType = 2,
			name = "[Draw] Seeker - Mercy Fourfold cleaves",
			uuid = "c8ddb8a4-8501-bbe5-ba77-492de998f222",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nlocal s = DRDraws and DRDraws.shock\nif not s then return end\nlocal now = Now()\nif now > s.t2 then DRDraws.shock = nil return end\n-- only the next hit: first half until it lands, then the other\nlocal h = now <= s.t1 and s.h1 or s.h2\n-- addRectFilled(x,y,z,length,width,heading,fill,outline,thick,ignoreBase,gDist,gMin,gInt,oldDraw,flags,channel)\nlocal ch = Argus2.getNextUnusedChannel(true)\nif ch then\n  local F = Argus2.RenderFlags\n  -- green arena (centre 82,138 r30) minus the next hit's half\n  Argus.addCircleFilled(82, s.y, 138, 30, 96, 0x5500FF00, nil, nil, nil, nil, nil, false,\n    F.FLAG_OCCLUSION_BASE + F.FLAG_WARP_TERRAIN, ch)\n  Argus.addRectFilled(s.x, s.y, s.z, 60, 120, h, 0x5500FF00, nil, nil, nil, nil, nil, nil, false,\n    F.FLAG_OCCLUDE + F.FLAG_WARP_TERRAIN, ch)\nend\nArgus.addRectFilled(s.x, s.y, s.z, 30, 60, h, 0x550000FF, 0xFF0000FF, 3)",
			executeType = 2,
			name = "[Draw] Dahu - Shockwave (subtractive)",
			uuid = "7d4d8a64-3af7-afef-84fd-410a22723768",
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
			eventType = 12,
			execute = "if Player.localmapid ~= 936 then return end\nDRDraws = DRDraws or {}\nlocal now = Now()\nlocal s = DRDraws.pawn\n-- Soldier Avatars (9844): 22535 = safe avatar, 22534 = tethered avatar that hits; both 20y.\n-- Read the casts directly (4 start in the same instant). The channel id stays set after the cast\n-- bar is full, so only casts with time left count.\nlocal last = DRDraws.pawnScan or 0\nif now >= last or now < last - 1000 then\n  DRDraws.pawnScan = now + 200\n  local safe, bad, remain = {}, {}, 0\n  for _, e in pairs(TensorCore.entityList('contentid=9844') or {}) do\n    local c = e.castinginfo\n    local id = c and c.channelingid\n    local left = c and ((c.casttime or 0) - (c.channeltime or 0)) or 0\n    if (id == 22535 or id == 22534) and left > 0.05 then\n      local list = id == 22535 and safe or bad\n      list[#list + 1] = { x = e.pos.x, y = e.pos.y, z = e.pos.z }\n      remain = math.max(remain, left)\n    end\n  end\n  if #safe > 0 or #bad > 0 then\n    -- the hit lands 0.3s after the cast bar\n    s = { safe = safe, bad = bad, endAt = now + math.floor(remain * 1000) + 300 }\n    DRDraws.pawn = s\n  end\nend\nif not s then return end\nif not s.endAt or now > s.endAt then DRDraws.pawn = nil return end\nlocal ch = Argus2.getNextUnusedChannel(true)\nif not ch then return end\nlocal F = Argus2.RenderFlags\n-- green = safe avatars' circles, with the hitting circles cut out\nfor _, p in ipairs(s.safe) do\n  Argus.addCircleFilled(p.x, p.y, p.z, 20, 96, 0x6600FF00, nil, nil, nil, nil, nil, false,\n    F.FLAG_OCCLUSION_BASE + F.FLAG_WARP_TERRAIN, ch)\nend\nfor _, p in ipairs(s.bad) do\n  Argus.addCircleFilled(p.x, p.y, p.z, 20, 96, 0x6600FF00, nil, nil, nil, nil, nil, false,\n    F.FLAG_OCCLUDE + F.FLAG_WARP_TERRAIN, ch)\nend",
			executeType = 2,
			name = "[Draw] Queen's Guard - Pawn Off safe area (subtractive)",
			uuid = "7f6e6044-b4a4-74a7-a30e-7b891eae563a",
			version = 2,
		},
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
						alertDuration = 6000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Knockback",
						conditions = 
						{
							
							{
								"9e760fe9-99af-4d12-9dc5-8326e9ada753",
								true,
							},
							
							{
								"d94a4035-ea8e-c6eb-a507-7deea1cc7376",
								true,
							},
							
							{
								"b15650a2-1407-4ae6-8e15-9ae46ab60feb",
								true,
							},
						},
						uuid = "4e53cd64-49cc-d1dd-bf3a-5beed184e97e",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Enable the ACR KB Cancel Quick Toggle (resolved by _KBCancel suffix) until after the knockback;\n-- restored by '[Utility] DR - KB Cancel restore', only if this turned it on.\nDRDraws = DRDraws or {}\nlocal restoreAt = Now() + math.floor((eventArgs.channelTimeMax or 7) * 1000) + 2500\nfor _, t in ipairs(TensorCore.API.TensorACR.getQuickToggles() or {}) do\n  local v = t.var\n  if t.enabled and type(v) == 'string' and v:match('_KBCancel$') then\n    if _G[v] == false and not DRDraws.kbCancel then\n      _G[v] = true\n      DRDraws.kbCancel = { var = v, restoreAt = restoreAt }\n    elseif DRDraws.kbCancel then\n      DRDraws.kbCancel.restoreAt = restoreAt\n    end\n    break\n  end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"9e760fe9-99af-4d12-9dc5-8326e9ada753",
								true,
							},
							
							{
								"d94a4035-ea8e-c6eb-a507-7deea1cc7376",
								true,
							},
							
							{
								"b15650a2-1407-4ae6-8e15-9ae46ab60feb",
								true,
							},
						},
						name = "Enable KB Cancel",
						uuid = "7203091b-5ce6-32b9-89d2-95d67448ffb6",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertTTS = true,
						alertText = "Knockback into small bomb",
						conditions = 
						{
							
							{
								"9e760fe9-99af-4d12-9dc5-8326e9ada753",
								true,
							},
							
							{
								"d94a4035-ea8e-c6eb-a507-7deea1cc7376",
								true,
							},
							
							{
								"cfe11e6f-033d-5b41-b526-e5bfb7f83ef2",
								true,
							},
						},
						uuid = "3ee04ae9-552c-5bc5-8886-0d0f74eee118",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertTTS = true,
						alertText = "Knockback into big bomb",
						conditions = 
						{
							
							{
								"9e760fe9-99af-4d12-9dc5-8326e9ada753",
								true,
							},
							
							{
								"d94a4035-ea8e-c6eb-a507-7deea1cc7376",
								true,
							},
							
							{
								"e34a2a7e-94a7-57be-b972-79bbe7fb0fe5",
								true,
							},
						},
						uuid = "ae1675ef-8299-a581-98b5-8902357898a4",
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
						localmapid = 936,
						name = "Delubrum map",
						uuid = "9e760fe9-99af-4d12-9dc5-8326e9ada753",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventSpellID = 22983,
						name = "Heaven's Wrath line",
						uuid = "d94a4035-ea8e-c6eb-a507-7deea1cc7376",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not next(TensorCore.entityList('contentid=9841') or {})",
						name = "No bombs",
						uuid = "b15650a2-1407-4ae6-8e15-9ae46ab60feb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local bombs = TensorCore.entityList('contentid=9841') or {}\nif not next(bombs) then return false end\n-- wait for Reversal of Forces to land (about 2.4s into this cast)\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID or cast.channeltime < 2.7 then return false end\n-- reversed bombs show tether 16 / status 2447; a reversed player has status 2447\nlocal bombRev = false\nfor id in pairs(bombs) do\n  if TensorCore.hasBuff(id, 2447) then bombRev = true end\n  for _, t in pairs(Argus.getTethersOnEnt(id) or {}) do\n    if t.type == 16 then bombRev = true end\n  end\nend\nlocal meRev = TensorCore.hasBuff(Player.id, 2447) == true\nreturn bombRev ~= meRev",
						name = "Bombs: go small",
						uuid = "cfe11e6f-033d-5b41-b526-e5bfb7f83ef2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local bombs = TensorCore.entityList('contentid=9841') or {}\nif not next(bombs) then return false end\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID or cast.channeltime < 2.7 then return false end\nlocal bombRev = false\nfor id in pairs(bombs) do\n  if TensorCore.hasBuff(id, 2447) then bombRev = true end\n  for _, t in pairs(Argus.getTethersOnEnt(id) or {}) do\n    if t.type == 16 then bombRev = true end\n  end\nend\nlocal meRev = TensorCore.hasBuff(Player.id, 2447) == true\nreturn bombRev == meRev",
						name = "Bombs: go big",
						uuid = "e34a2a7e-94a7-57be-b972-79bbe7fb0fe5",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Callout] Queen - Heaven's Wrath knockback + KB Cancel",
			uuid = "900cd30c-f673-e956-a291-864ed6ab5c8f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 9839\nlocal label = \"[Delubrum] Aetherial Ward\"\nlocal api = TensorCore.API.TensorACR\nlocal j = player.job\nlocal eligible = player.localmapid == 936 and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal state = DelubrumWardDoT\n\n-- Restore the previous entry on leaving Delubrum Reginae or changing jobs.\nif state and (not eligible or state.job ~= j) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if j == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    DelubrumWardDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    DelubrumWardDoT = {job = j}\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            DelubrumWardDoT = {\n                job = j, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"4c546742-737b-d293-a97e-f98d4ec0587e",
								true,
							},
						},
						name = "Manage Aetherial Ward blacklist",
						uuid = "b2a25547-90cd-91bc-a105-53085fad334a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = DelubrumWardDoT\nlocal j = player.job\nlocal eligible = player.localmapid == 936 and (j == 23 or j == 25 or j == 34 or j == 39)\nif state then\n    return not eligible or j ~= state.job\nend\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "Delubrum job or owned cleanup",
						uuid = "4c546742-737b-d293-a97e-f98d4ec0587e",
						version = 3,
					},
				},
			},
			name = "Aetherial Ward DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			timeout = 0.5,
			uuid = "4f38da37-a9c9-20e5-9dcd-37c63076b525",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
		"Fight Timer",
	},
}



return tbl