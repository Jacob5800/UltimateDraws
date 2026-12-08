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
						aType = "Lua",
						actionLua = "local F = TRFightTimer\nif not F then\n  F = {}\n  local folder = GetLuaModsPath() .. [[TensorReactions\\Settings]]\n  F.file = folder .. [[\\FightTimer.lua]]\n  local s = FileExists(F.file) and FileLoad(F.file) or nil\n  if type(s) ~= \"table\" then s = {} end\n  if type(s.best) ~= \"table\" then s.best = {} end\n  if type(s.echo) ~= \"boolean\" then s.echo = true end\n  F.s = s\n  F.save = function()\n    if not FolderExists(folder) then FolderCreate(folder) end\n    FileSave(F.file, F.s)\n  end\n  F.fmt = function(ms)\n    local t = math.floor((ms or 0) / 1000 + 0.5)\n    return string.format(\"%d:%02d\", math.floor(t / 60), t % 60)\n  end\n  F.say = function(msg)\n    local line = \"[Fight Timer] \" .. msg\n    if F.s.echo then SendTextCommand(\"/echo \" .. line) end\n    TensorCore.timelineLogToFile(line .. \"\\n\")\n  end\n  F.bestFor = function(map)\n    local b = F.s.best[map]\n    if type(b) ~= \"table\" then b = {} F.s.best[map] = b end\n    if type(b.phases) ~= \"table\" then b.phases = {} end\n    return b\n  end\n  F.closePhase = function(r, now, complete)\n    local ph = r.t and r.t[r.phase]\n    if not ph then return nil end\n    local dur = now - r.phaseStart\n    local txt = ph.name .. \" \" .. F.fmt(dur)\n    if complete then\n      local b = F.bestFor(r.map)\n      local old = b.phases[r.phase]\n      if type(old) ~= \"number\" or dur < old then\n        b.phases[r.phase] = dur\n        F.dirty = true\n        txt = txt .. (type(old) == \"number\" and (\" (new best, was \" .. F.fmt(old) .. \")\") or \" (first time)\")\n      else\n        txt = txt .. \" (best \" .. F.fmt(old) .. \")\"\n      end\n    end\n    return txt\n  end\n  -- Ultimate phase tables: a phase starts when the next listed contentID becomes targetable.\n  F.phases = {\n    [733] = { {id=1482,name=\"P1 Twintania\"}, {id=2612,name=\"P2 Nael\"}, {id=3210,name=\"P3 Bahamut Prime\"}, {id=2612,name=\"P4 Adds\"}, {id=3210,name=\"P5 Golden Bahamut\"} },\n    [777] = { {id=1644,name=\"P1 Garuda\"}, {id=1185,name=\"P2 Ifrit\"}, {id=1801,name=\"P3 Titan\"}, {id=2143,name=\"P4 Ultima\"} },\n    [887] = { {id=9211,name=\"P1 Living Liquid\"}, {id=9216,name=\"P2 BJ/CC\"}, {id=9220,name=\"P3 Alexander Prime\"}, {id=9042,name=\"P4 Perfect Alexander\"} },\n    [968] = { {id=0,name=\"P1 Knights\"}, {id=3632,name=\"P2 Thordan\"}, {id=3458,name=\"P3 Nidhogg\"}, {id=11318,name=\"P4 Eyes\"}, {id=3642,name=\"Intermission\"}, {id=3632,name=\"P5 Thordan\"}, {id=4954,name=\"P6 Dragons\"}, {id=11319,name=\"P7 Dragon-king\"} },\n    [1122] = { {id=7695,name=\"P1 Omega\"}, {id=7633,name=\"P2 Omega-M/F\"}, {id=7636,name=\"P3 Reconfigured\"}, {id=12257,name=\"P4 Blue Screen\"}, {id=12258,name=\"P5 Dynamis\"}, {id=12256,name=\"P6 Alpha Omega\"} },\n    [1238] = { {id=9707,name=\"P1 Fatebreaker\"}, {id=12809,name=\"P2 Usurper\"}, {id=9832,name=\"P3 Oracle\"}, {id=12809,name=\"P4 Usurper & Oracle\"}, {id=13561,name=\"P5 Pandora\"} },\n    -- DMU: Kefka returns at ~208s (P2), ~802s (P4) and ~966s (P5) per the dmu 1.5.5 timeline and logs\n    [1363] = { {id=7131,name=\"P1 Kefka\"}, {id=7131,name=\"P2 Kefka\"}, {id=7691,name=\"P3 Chaos & Exdeath\"}, {id=7131,name=\"P4 Kefka\"}, {id=7131,name=\"P5 Kefka\"} },\n  }\n  TRFightTimer = F\n  self.used = true\n  return\nend\n-- Re-check the state here: when two inherited profiles both carry Fight Timer, a second\n-- copy of this reaction can run in the same tick after the first already acted.\nlocal p = TensorCore.mGetPlayer()\nif not p then self.used = true return end\nlocal now = Now()\nlocal r = F.run\nif r and p.localmapid ~= r.map then\n  F.run = nil\n  F.quietSince = nil\n  self.used = true\n  return\nend\nif not r then\n  if not p.incombat or (F.cooldownUntil and now < F.cooldownUntil) then self.used = true return end\n  local map = p.localmapid\n  local t = F.phases[map]\n  local idx = 1\n  if t then\n    -- checkpoint start: highest phase whose (first-listed) marker is already targetable\n    for i = #t, 2, -1 do\n      local id = t[i].id\n      local dup = false\n      for j = 1, i - 1 do if t[j].id == id then dup = true break end end\n      if not dup then\n        local l = TensorCore.entityList(\"contentid=\" .. id)\n        if l then for _, e in pairs(l) do if e.targetable and e.alive then idx = i break end end end\n      end\n      if idx > 1 then break end\n    end\n  end\n  local size = 0\n  local pl = TensorCore.getEntityGroupList(\"Party\")\n  if pl then for _ in pairs(pl) do size = size + 1 end end\n  F.run = { map = map, start = now, t = t, phase = idx, startPhase = idx, phaseStart = now, size = math.max(size, 1) }\n  if idx > 1 then F.say(\"Pull started at \" .. t[idx].name .. \" (checkpoint)\") end\n  self.used = true\n  return\nend\n-- combat ended without the Exit appearing\nif not (F.quietSince and now - F.quietSince >= 5000) then self.used = true return end\nlocal endAt = F.quietSince\nlocal total = endAt - r.start\nlocal wipe = F.quietDead or (F.quietAlive or 0) * 2 <= r.size\nlocal ph = r.t and r.t[r.phase]\nif wipe then\n  if total >= 15000 then\n    local msg = \"Wipe at \" .. F.fmt(total)\n    if ph then msg = msg .. \" in \" .. ph.name .. \" (\" .. F.fmt(endAt - r.phaseStart) .. \" into the phase)\" end\n    F.say(msg)\n  end\nelseif total >= 90000 then\n  F.say(\"Combat ended after \" .. F.fmt(total))\nend\nF.run = nil\nF.quietSince = nil\nF.cooldownUntil = now + 10000\nif F.dirty then F.dirty = nil F.save() end\nself.used = true",
						conditions = 
						{
							
							{
								"1cdd0551-b93e-84af-98f8-a895f5cc3a2b",
								true,
							},
						},
						name = "Start / end the fight timer",
						uuid = "5767ab96-b18b-ae30-bdbb-ced20cdedd3c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local F = TRFightTimer\nif not F then return true end\nlocal p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal r = F.run\nif r and p.localmapid ~= r.map then return true end\nlocal fighting = p.incombat\nlocal pl\nif not fighting and r then\n  pl = TensorCore.getEntityGroupList(\"Party\")\n  if pl then for _, e in pairs(pl) do if e.incombat then fighting = true break end end end\nend\nlocal now = Now()\nif fighting then\n  F.quietSince = nil\n  if r then return false end\n  return not (F.cooldownUntil and now < F.cooldownUntil)\nend\nif not r then return false end\nif not F.quietSince then\n  local alive = 0\n  if pl then for _, e in pairs(pl) do if e.alive then alive = alive + 1 end end end\n  F.quietSince = now\n  F.quietAlive = alive\n  F.quietDead = not p.alive\n  return false\nend\nreturn now - F.quietSince >= 5000",
						dequeueIfLuaFalse = true,
						name = "Combat started / ended",
						uuid = "1cdd0551-b93e-84af-98f8-a895f5cc3a2b",
						version = 3,
					},
				},
			},
			name = "[Fight Timer] Pull, wipe and settings",
			throttleTime = 250,
			uuid = "5049a3b1-7666-0616-9fb6-1115fdc154c8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local F = TRFightTimer\nlocal r = F and F.run\nif not r then self.used = true return end\nlocal now = Now()\nlocal id = eventArgs.entityContentID\nif id == 2000139 then\n  local total = now - r.start\n  local last = F.closePhase(r, now, true)\n  local msg = \"Clear in \" .. F.fmt(total)\n  if r.startPhase == 1 then\n    local b = F.bestFor(r.map)\n    if type(b.kill) ~= \"number\" or total < b.kill then\n      msg = msg .. (type(b.kill) == \"number\" and (\" (new best, was \" .. F.fmt(b.kill) .. \")\") or \" (first clear)\")\n      b.kill = total\n      F.dirty = true\n    else\n      msg = msg .. \" (best \" .. F.fmt(b.kill) .. \")\"\n    end\n  else\n    msg = msg .. \" from checkpoint\"\n  end\n  if last then msg = msg .. \" | \" .. last end\n  F.say(msg)\n  F.run = nil\n  F.quietSince = nil\n  F.cooldownUntil = now + 15000\nelse\n  -- Re-check: a second inherited copy of this reaction gets the same event after the first advanced the phase.\n  local nx = r.t and r.t[r.phase + 1]\n  if not (nx and nx.id == id and now - r.phaseStart >= 3000) then self.used = true return end\n  local txt = F.closePhase(r, now, true)\n  r.phase = r.phase + 1\n  r.phaseStart = now\n  F.say(txt .. \" | \" .. r.t[r.phase].name .. \" at \" .. F.fmt(now - r.start))\nend\nif F.dirty then F.dirty = nil F.save() end\nself.used = true",
						conditions = 
						{
							
							{
								"bba7d866-fb0b-9c3c-916f-0645fd473083",
								true,
							},
						},
						name = "Report split / clear",
						uuid = "a2da45f6-515d-8231-b02d-c615129e13e0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local F = TRFightTimer\nlocal r = F and F.run\nif not (r and eventArgs.isTargetable) then return false end\nlocal id = eventArgs.entityContentID\nif id == 2000139 then return true end\n-- ignore a marker in the first 3 s of a phase (boss turning targetable at pull)\nif Now() - r.phaseStart < 3000 then return false end\nlocal nx = r.t and r.t[r.phase + 1]\nreturn not not (nx and nx.id == id)",
						dequeueIfLuaFalse = true,
						name = "Next phase boss or Exit targetable",
						uuid = "bba7d866-fb0b-9c3c-916f-0645fd473083",
						version = 3,
					},
				},
			},
			eventType = 26,
			name = "[Fight Timer] Phase splits and clear",
			uuid = "81357d6b-6359-12cb-958f-8689a23c9c75",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl