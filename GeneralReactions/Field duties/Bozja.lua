local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Utility",
			uuid = "cc4a88e6-51e6-f206-8be5-00837f4244b5",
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
						actionLua = "local s = BozjaFateEcho\nif s then\n  -- Map sheet row of the current map, needed to place the map flag.\n  local mapRow = Player.mapid\n  for _, fate in ipairs(s.pending) do\n    local text = fate.text\n    -- <flag> turns into a clickable link to the flag just placed on the FATE.\n    if fate.x and fate.z and SetMapFlagPosition(mapRow, 920, fate.x, fate.z) then\n      text = text .. ' <flag>'\n    end\n    SendTextCommand('/e ' .. text)\n  end\n  s.pending = {}\nend\nself.used = true",
						conditions = 
						{
							
							{
								"c9a95efb-cc8b-66e5-adff-3f3bb3d4a99b",
								true,
							},
						},
						name = "Echo FATE name and flag",
						uuid = "80697990-70ac-5a53-992b-c304ebef8061",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local map = Player and Player.localmapid\nif map ~= 920 then\n  BozjaFateEcho = nil\n  return false\nend\n-- Settings are shared with the Bozja settings window; load them here too in case it has not run yet.\nif not BozjaSettings then\n  local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\BozjaSettings.lua]]\n  BozjaSettings = FileExists(path) and FileLoad(path) or {}\n  if type(BozjaSettings) ~= 'table' then BozjaSettings = {} end\nend\nif BozjaSettings.fateEcho == false then\n  BozjaFateEcho = nil\n  return false\nend\nlocal now = Now()\nlocal s = BozjaFateEcho\nif not s then\n  -- FATEs already up during the first 10s after entering are recorded without an echo.\n  s = { seen = {}, pending = {}, quietUntil = now + 10000, nextScan = 0 }\n  BozjaFateEcho = s\nend\nif now >= s.nextScan then\n  s.nextScan = now + 2000\n  for _, f in pairs(MFateList() or {}) do\n    if f.id and f.name and f.name ~= '' then\n      local last = s.seen[f.id]\n      if not last or now - last > 60000 then\n        if now >= s.quietUntil then\n          s.pending[#s.pending + 1] = { text = 'Fate up: ' .. f.name .. ' (Lv ' .. tostring(f.level) .. ')', x = f.x, z = f.z }\n        end\n      end\n      s.seen[f.id] = now\n    end\n  end\nend\nreturn #s.pending > 0",
						dequeueIfLuaFalse = true,
						name = "New FATE up",
						uuid = "c9a95efb-cc8b-66e5-adff-3f3bb3d4a99b",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Utility] Bozja - FATE pop echo",
			throttleTime = 2000,
			uuid = "816a5ac4-be17-7950-a3a9-a607e39b7635",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- CE kill time depends on how many players join, so it is estimated from how fast the boss HP drops.\nlocal A = TensorCore.API.TensorACR\nlocal now = Now()\nif not Player.incombat then\n  BozjaCEAutoSim = nil\n  self.used = true\n  return\nend\nBozjaCEAutoSimDone = BozjaCEAutoSimDone or {}\nlocal done = BozjaCEAutoSimDone\nlocal s = BozjaCEAutoSim\nlocal nm = s and s.id and TensorCore.mGetEntity(s.id)\nif s and (not nm or not nm.alive or not nm.hp or nm.hp.current <= 0) then\n  done[s.id] = now\n  BozjaCEAutoSim = nil\n  self.used = true\n  return\nend\nif not s then\n  -- The highest-HP enemy in combat within 50y (CE bosses are far bigger than regular mobs).\n  for _, e in pairs(EntityList('alive,attackable,incombat,maxdistance=50') or {}) do\n    if e.hp and e.hp.max >= 2000000 and not (done[e.id] and now - done[e.id] < 600000)\n      and (not nm or e.hp.max > nm.hp.max) then\n      nm = e\n    end\n  end\n  if not nm then self.used = true return end\n  s = { id = nm.id, name = nm.name, samples = {} }\n  BozjaCEAutoSim = s\n  local kill = A.getAutoSimTime() + math.max(15, nm.hp.percent * 1.2)\n  A.setAutoSimKillTime(kill)\n  s.kill, s.lastSet = kill, now\nend\nlocal pct = nm.hp.percent\nlocal list = s.samples\nlist[#list + 1] = { t = now, p = pct }\nwhile #list > 2 and now - list[1].t > 30000 do table.remove(list, 1) end\nlocal first = list[1]\nlocal span = (now - first.t) / 1000\nlocal rate = span > 0 and (first.p - pct) / span or 0\nif span >= 6 and rate > 0.02 and now - s.lastSet >= 4000 then\n  local remaining = math.max(5, math.min(900, pct / rate))\n  local kill = A.getAutoSimTime() + remaining\n  if math.abs(kill - s.kill) >= 3 then\n    A.setAutoSimKillTime(kill)\n    s.kill = kill\n  end\n  s.lastSet = now\nend\nself.used = true",
						conditions = 
						{
							
							{
								"92b4b16a-2ee3-4b3b-a046-7f5a2909498b",
								true,
							},
							
							{
								"aeb0402c-f589-f007-9dea-c83760da948c",
								true,
							},
						},
						name = "Track CE HP and set kill time",
						uuid = "ee44c6d0-04af-cfa6-9613-49d4fc2de865",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local m = Player and Player.localmapid\nif m ~= 920 then\n  BozjaCEAutoSim = nil\n  BozjaCEAutoSimDone = nil\n  return false\nend\nif not BozjaSettings then\n  local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\BozjaSettings.lua]]\n  BozjaSettings = FileExists(path) and FileLoad(path) or {}\n  if type(BozjaSettings) ~= 'table' then BozjaSettings = {} end\nend\nif BozjaSettings.killTime == false then\n  BozjaCEAutoSim = nil\n  return false\nend\n-- Already tracking: keep running so the action can update or clear the state.\nif BozjaCEAutoSim then return true end\nif not Player.incombat then return false end\n-- CE bosses are far bigger than regular mobs (assumed at least 2M HP; unverified in Bozja).\nlocal done = BozjaCEAutoSimDone or {}\nlocal now = Now()\nfor _, e in pairs(EntityList('alive,attackable,incombat,maxdistance=50') or {}) do\n  if e.hp and e.hp.max >= 2000000 and not (done[e.id] and now - done[e.id] < 600000) then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Bozja, in combat with a CE-sized enemy, or tracking",
						uuid = "92b4b16a-2ee3-4b3b-a046-7f5a2909498b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "aeb0402c-f589-f007-9dea-c83760da948c",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Utility] Bozja - CE AutoSim kill time",
			throttleTime = 2000,
			uuid = "d75c29ef-6445-f280-8459-e0b4f74e0e93",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. [[BozjaSettings.lua]]\nif not BozjaSettings then\n  BozjaSettings = FileExists(path) and FileLoad(path) or {}\n  if type(BozjaSettings) ~= 'table' then BozjaSettings = {} end\nend\nlocal s = BozjaSettings\nlocal save = false\nif type(s.fateEcho) ~= 'boolean' then s.fateEcho = true save = true end\nif type(s.killTime) ~= 'boolean' then s.killTime = true save = true end\nif save then\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path, s)\nend\nGUI:SetNextWindowSize(260, 0, GUI.SetCond_Once)\nlocal visible = GUI:Begin('Bozja Settings###BozjaSettings', true, GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n  local value, changed = GUI:Checkbox('Echo new FATEs with map flag##BozjaFateEcho', s.fateEcho)\n  if changed then s.fateEcho = value save = true end\n  if GUI:IsItemHovered() then GUI:SetTooltip('Echo a message with a clickable map flag when a FATE spawns') end\n  value, changed = GUI:Checkbox('Set AutoSim kill time for CE bosses##BozjaKillTime', s.killTime)\n  if changed then s.killTime = value save = true end\n  if GUI:IsItemHovered() then GUI:SetTooltip('Estimate the AutoSim kill time from the CE boss HP drop') end\n  if save then\n    if not FolderExists(folder) then FolderCreate(folder) end\n    FileSave(path, s)\n  end\nend\nGUI:End()",
						conditions = 
						{
							
							{
								"c0d660bf-1282-02ae-81d7-6e9fb0c42cd2",
								true,
							},
						},
						name = "Draw Bozja settings",
						uuid = "acca6a95-3185-b5eb-a495-27aded1aa656",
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
						localmapid = 920,
						name = "Bozjan Southern Front map",
						uuid = "c0d660bf-1282-02ae-81d7-6e9fb0c42cd2",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			eventType = 13,
			name = "[Bozja] Settings window",
			uuid = "4bdca367-77f6-c6c6-8e1c-e69d59c1b0f4",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl