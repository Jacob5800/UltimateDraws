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
						conditionLua = "local m = Player and Player.localmapid\nif m ~= 920 then\n  BozjaCEAutoSim = nil\n  BozjaCEAutoSimDone = nil\n  return false\nend\n-- The Battle of Castrum Lacus Litore shares this map; it has its own AutoSim forecast and CEs are never that far north.\nif Player.pos and Player.pos.z < -100 then\n  BozjaCEAutoSim = nil\n  return false\nend\nif not BozjaSettings then\n  local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\BozjaSettings.lua]]\n  BozjaSettings = FileExists(path) and FileLoad(path) or {}\n  if type(BozjaSettings) ~= 'table' then BozjaSettings = {} end\nend\nif BozjaSettings.killTime == false then\n  BozjaCEAutoSim = nil\n  return false\nend\n-- Already tracking: keep running so the action can update or clear the state.\nif BozjaCEAutoSim then return true end\nif not Player.incombat then return false end\n-- CE bosses are far bigger than regular mobs (assumed at least 2M HP; unverified in Bozja).\nlocal done = BozjaCEAutoSimDone or {}\nlocal now = Now()\nfor _, e in pairs(EntityList('alive,attackable,incombat,maxdistance=50') or {}) do\n  if e.hp and e.hp.max >= 2000000 and not (done[e.id] and now - done[e.id] < 600000) then return true end\nend\nreturn false",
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
								"2f3c35ff-31fe-6d0f-9506-b23a93c26807",
								true,
							},
							
							{
								"7655f07a-070b-f2c0-8512-e3f0c5514842",
								true,
							},
						},
						name = "Tint unusable actions",
						uuid = "eade83e2-1a3c-c9f8-945a-5cdc54cda93c",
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
						uuid = "2f3c35ff-31fe-6d0f-9506-b23a93c26807",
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
						uuid = "7655f07a-070b-f2c0-8512-e3f0c5514842",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			eventType = 13,
			name = "[Bozja] Lost Finds Cache - tint unusable actions red",
			uuid = "d58fb344-82ee-3270-b6ef-4d3bbc255c52",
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
						actionID = 22352,
						conditions = 
						{
							
							{
								"440c4c76-a363-6ca2-9e03-c9ef176ab6f7",
								true,
							},
							
							{
								"dc6e9557-33f0-3693-b1f2-7d7018a41c7e",
								true,
							},
							
							{
								"07d562e8-5b78-e0d4-a5f4-3cfebd3f8105",
								true,
							},
							
							{
								"fb2cdbc5-b24a-dca1-b876-2adfe0dbe709",
								true,
							},
							
							{
								"ae370c0b-4d96-b440-aac4-582190218e13",
								true,
							},
						},
						name = "Lost Flare Star",
						uuid = "47dccf81-1ac7-266b-adf3-07b39424a996",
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
						uuid = "440c4c76-a363-6ca2-9e03-c9ef176ab6f7",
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
						uuid = "ae370c0b-4d96-b440-aac4-582190218e13",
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
						uuid = "dc6e9557-33f0-3693-b1f2-7d7018a41c7e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						conditionType = 5,
						name = "Target in combat",
						uuid = "07d562e8-5b78-e0d4-a5f4-3cfebd3f8105",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 2,
						buffID = 2440,
						name = "Target missing Flare Star",
						uuid = "fb2cdbc5-b24a-dca1-b876-2adfe0dbe709",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Bozja] Lost Flare Star (9k MP, no DoT)",
			throttleTime = 1000,
			uuid = "2a284d11-ea73-3b29-b749-7c3702726bab",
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
								"5b696f06-a6f6-5149-b43a-f985cec53898",
								true,
							},
							
							{
								"2eb9b481-64f3-27f2-9208-c3ddeb96c2b5",
								true,
							},
							
							{
								"75a88889-610a-3d91-b56a-14beccc359c8",
								true,
							},
							
							{
								"5ae0010b-1070-7ecf-956c-41669a55d5fd",
								true,
							},
							
							{
								"d47ec8d2-d846-c8cf-b93d-81beaec1974a",
								true,
							},
						},
						name = "Lost Font of Magic",
						uuid = "d63db065-edb4-a81b-b02a-dba2bf0ac72a",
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
						uuid = "5b696f06-a6f6-5149-b43a-f985cec53898",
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
						uuid = "2eb9b481-64f3-27f2-9208-c3ddeb96c2b5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "75a88889-610a-3d91-b56a-14beccc359c8",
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
						uuid = "5ae0010b-1070-7ecf-956c-41669a55d5fd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local l = ActionList:Get(1, 3573)\nif not l then return false end\nif not l.isoncd then return true end\nlocal recast = l.recasttime or 120\nreturn (recast - (l.cd or 0)) <= 10",
						name = "Ley Lines <= 10s",
						uuid = "d47ec8d2-d846-c8cf-b93d-81beaec1974a",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Bozja] Lost Font of Magic (Ley Lines <= 10s)",
			throttleTime = 1000,
			uuid = "5fede300-818f-0238-a57c-a166279923b5",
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
								"443a8ad0-9148-4ce8-bb47-5c53b0066f93",
								true,
							},
							
							{
								"d2def0d4-a7bf-4dd0-bf04-946a2ac1a54f",
								true,
							},
							
							{
								"e647fdb5-f51f-4aa0-ab5d-9deec2a7d240",
								true,
							},
							
							{
								"a5217347-f534-4194-9ec8-a477502bbd9e",
								true,
							},
						},
						name = "Lost Spellforge",
						targetType = "Detection Target",
						uuid = "472a1b66-9030-4331-8a41-331af5b3d56c",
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
						uuid = "443a8ad0-9148-4ce8-bb47-5c53b0066f93",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "d2def0d4-a7bf-4dd0-bf04-946a2ac1a54f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local t = Player and Player:GetTarget()\nif not (t and t.buffs) then return false end\nfor _, b in pairs(t.buffs) do\n  if b.id == 2370 then return true end\nend\nreturn false",
						name = "Target has Magical Aversion",
						uuid = "e647fdb5-f51f-4aa0-ab5d-9deec2a7d240",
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
						uuid = "9fe6fe5e-da54-4d5f-b3ba-8efeeb3ca143",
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
						uuid = "f6e67ca1-8f43-4c17-8ef5-6b904e54adad",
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
								"9fe6fe5e-da54-4d5f-b3ba-8efeeb3ca143",
								true,
							},
							
							{
								"f6e67ca1-8f43-4c17-8ef5-6b904e54adad",
								true,
							},
						},
						filterTargetType = "Party",
						name = "Needs Spellforge",
						uuid = "a5217347-f534-4194-9ec8-a477502bbd9e",
						version = 3,
					},
				},
			},
			displayPath = "Utility",
			name = "[Bozja] Lost Spellforge (non-casters, Magical Aversion target)",
			throttleTime = 1000,
			uuid = "f2a4ea5d-9dd0-42ce-ba8e-3ce36534e4f2",
			version = 2,
		},
	},

	{
		data = 
		{
			displayPath = "",
			name = "Draws",
			uuid = "649a60d7-bdfe-118d-adcd-241f8a20565e",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Kill It with Fire",
			uuid = "c1f58b70-9b67-073c-9c10-1f0a67e5c2bb",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angles come from BossMod\nlocal cones={[20518]=90,[20519]=90}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n -- stacks aimed at a player follow that player\n drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"50c39792-6630-99b0-98ab-24d59f34ddd8",
								true,
							},
							
							{
								"14dc7cc2-e1b0-563d-83e3-f35cbfaa1254",
								true,
							},
						},
						name = "Draw attack",
						uuid = "465bc069-6ffd-a3fb-982d-216830fc6d7b",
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
						uuid = "50c39792-6630-99b0-98ab-24d59f34ddd8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20518]=true,[20519]=true,[20520]=true,[20522]=true,[20524]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "14dc7cc2-e1b0-563d-83e3-f35cbfaa1254",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Kill It with Fire",
			eventType = 18,
			name = "[Bozja CE] Kill It with Fire - draws",
			uuid = "3d3ad8d3-c185-40b2-8367-9fdd7466b1de",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "The Baying of the Hounds",
			uuid = "2e0b2d6a-a5db-87e5-bad7-62967cc45dfd",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angles and donut radii (inner, outer) come from BossMod\nlocal cones={[20535]=90,[20542]=45,[20544]=30,[20545]=30}\nlocal donuts={[20550]={10,20},[20551]={20,30}}\nlocal d=donuts[e.aoeID]\nif d then\n drawer:addTimedDonut(ms,e.x,e.y,e.z,d[1],d[2],0,false,true)\nelseif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"c8325098-90be-9add-8dfe-12a11ad89d18",
								true,
							},
							
							{
								"3c43950d-fa78-4067-bd1b-9ac366103117",
								true,
							},
						},
						name = "Draw attack",
						uuid = "2f8b86bc-926d-1665-9a21-636a88848d0e",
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
						uuid = "c8325098-90be-9add-8dfe-12a11ad89d18",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20535]=true,[20538]=true,[20553]=true,[20542]=true,[20544]=true,[20545]=true,[20549]=true,[20550]=true,[20551]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "3c43950d-fa78-4067-bd1b-9ac366103117",
						version = 3,
					},
				},
			},
			displayPath = "Draws/The Baying of the Hounds",
			eventType = 18,
			name = "[Bozja CE] The Baying of the Hounds - draws",
			uuid = "ffb74184-fb32-8835-b46b-11846489882d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Vigil for the Lost",
			uuid = "b0ab4a21-5e1e-c4c5-a1df-eb4da314696b",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"07d1a391-6736-b7a3-b7c7-f161ee01bf4b",
								true,
							},
							
							{
								"2bbbc396-36ad-4825-b587-1757252fbb31",
								true,
							},
						},
						name = "Draw attack",
						uuid = "9511377e-2083-654d-ae92-01056aa801d4",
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
						uuid = "07d1a391-6736-b7a3-b7c7-f161ee01bf4b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20146]=true,[20148]=true,[20150]=true,[20151]=true,[20152]=true,[21268]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "2bbbc396-36ad-4825-b587-1757252fbb31",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Vigil for the Lost",
			eventType = 18,
			name = "[Bozja CE] Vigil for the Lost - draws",
			uuid = "0a3d53e2-17d4-5f4b-8c59-04d8e1af2999",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "The Shadow of Death's Hand",
			uuid = "eb2a3142-538f-8002-a705-3b6cd88dda8f",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n -- the Helldive stack follows its target\n drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"0c1e32de-1907-b0c3-9469-a59a777af865",
								true,
							},
							
							{
								"97f81a61-5951-1f9c-a109-86869bdabb65",
								true,
							},
						},
						name = "Draw attack",
						uuid = "d57f22dc-beb4-2409-b42e-4863fe80e7af",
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
						uuid = "0c1e32de-1907-b0c3-9469-a59a777af865",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20164]=true,[20172]=true,[20173]=true,[20174]=true,[20188]=true,[20191]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "97f81a61-5951-1f9c-a109-86869bdabb65",
						version = 3,
					},
				},
			},
			displayPath = "Draws/The Shadow of Death's Hand",
			eventType = 18,
			name = "[Bozja CE] The Shadow of Death's Hand - draws",
			uuid = "96aa0394-ce29-1ad7-b495-d9261cf5178d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "The Final Furlong",
			uuid = "b25f7afa-f3d6-89c1-b8be-f5d0cb5c946c",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angle comes from BossMod\nlocal cones={[20129]=90}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n -- the Hateful Miasma stack follows its target\n drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"2c1a7d1b-171a-b882-b629-66b4a2ba3066",
								true,
							},
							
							{
								"d46fecc1-34d5-006d-a067-c1f4298b541a",
								true,
							},
						},
						name = "Draw attack",
						uuid = "214bd617-6129-9c72-8c34-38c2b59b37ab",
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
						uuid = "2c1a7d1b-171a-b882-b629-66b4a2ba3066",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20125]=true,[20126]=true,[20129]=true,[21019]=true,[20132]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "d46fecc1-34d5-006d-a067-c1f4298b541a",
						version = 3,
					},
				},
			},
			displayPath = "Draws/The Final Furlong",
			eventType = 18,
			name = "[Bozja CE] The Final Furlong - draws",
			uuid = "650f1c11-f434-51ff-971e-48f3bb4fc275",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "The Hunt for Red Choctober",
			uuid = "8a6de60c-e9e5-2922-b03d-21e9c876cb56",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif e.targetAttach and e.targetAttach>0 and not e.isAreaTarget then\n -- Choco Meteor Impact follows its target\n drawer:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"fac6395e-8395-9286-9c75-ede0001fe2c8",
								true,
							},
							
							{
								"d9f66271-891d-759e-8d86-d64cd5c1d5ab",
								true,
							},
						},
						name = "Draw attack",
						uuid = "167b7ab5-3832-2b3b-afff-56c327749cce",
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
						uuid = "fac6395e-8395-9286-9c75-ede0001fe2c8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20570]=true,[20582]=true,[20586]=true,[20587]=true,[20568]=true,[20575]=true,[20574]=true,[20580]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "d9f66271-891d-759e-8d86-d64cd5c1d5ab",
						version = 3,
					},
				},
			},
			displayPath = "Draws/The Hunt for Red Choctober",
			eventType = 18,
			name = "[Bozja CE] The Hunt for Red Choctober - draws",
			uuid = "fcab8ac2-9b15-ba6d-94b0-fa34f8902d01",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Patriot Games",
			uuid = "5bca438e-2039-99f9-957b-032accd6a4e5",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angle comes from BossMod\nlocal cones={[20444]=120}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"31b1345e-c3dd-5c62-a0e8-48e1655d37d0",
								true,
							},
							
							{
								"7c70f024-6701-72b3-83ec-b0d07d3cc78f",
								true,
							},
						},
						name = "Draw attack",
						uuid = "fd0ea325-8562-8008-83c5-488df6ac30c8",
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
						uuid = "31b1345e-c3dd-5c62-a0e8-48e1655d37d0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20443]=true,[20444]=true,[20446]=true,[20455]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "7c70f024-6701-72b3-83ec-b0d07d3cc78f",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Patriot Games",
			eventType = 18,
			name = "[Bozja CE] Patriot Games - draws",
			uuid = "a417908b-729c-71c8-94bf-a1b9490f2dc9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Metal Fox Chaos",
			uuid = "4a1b91ca-a5af-99da-bd69-df3e1108b34e",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angle comes from BossMod\nlocal cones={[20138]=150}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"e0f46f77-37de-68f2-bb2c-0c5b0754ae8c",
								true,
							},
							
							{
								"d066d3f6-b374-2913-9aaa-443f63260c84",
								true,
							},
						},
						name = "Draw attack",
						uuid = "2e09abce-0340-31e7-bedf-180ac418107c",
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
						uuid = "e0f46f77-37de-68f2-bb2c-0c5b0754ae8c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20138]=true,[20140]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "d066d3f6-b374-2913-9aaa-443f63260c84",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Metal Fox Chaos",
			eventType = 18,
			name = "[Bozja CE] Metal Fox Chaos - draws",
			uuid = "d2b5c828-8bc6-b912-9d5c-1f9b8e533765",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Where Strode the Behemoth",
			uuid = "bf1493f4-93df-632f-987a-691a4d206ac1",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nif e.aoeID==20194 then\n -- Blazing Meteor: the subtractive safe-spot reaction draws it from this location\n data.bozjaMeteor={x=e.x,y=e.y,z=e.z,endAt=Now()+ms}\n return\nend\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\ndrawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)",
						conditions = 
						{
							
							{
								"09165e2f-194f-ad6f-bbe7-cf6caebaf3f6",
								true,
							},
							
							{
								"7178ce7d-c50d-5703-86b6-909e19b32311",
								true,
							},
						},
						name = "Draw attack",
						uuid = "e47c45a4-9296-a4b2-867a-327688be9117",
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
						uuid = "09165e2f-194f-ad6f-bbe7-cf6caebaf3f6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20196]=true,[20194]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This CE attack",
						uuid = "7178ce7d-c50d-5703-86b6-909e19b32311",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Where Strode the Behemoth",
			eventType = 18,
			name = "[Bozja CE] Where Strode the Behemoth - draws",
			uuid = "dce92141-8b76-ad03-97f1-83896b910128",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nif not e.channelTimeMax or e.channelTimeMax<=0 then return end\nlocal b=TensorCore.mGetEntity(e.entityID)\nif not b or not b.pos then return end\nlocal p=b.pos\nlocal ms=math.floor(e.channelTimeMax*1000)\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal id=e.spellID\n-- BossMod: Wild Horn 18y 90 degree cone, Thunderbolt (bestial corpses) 45y 90 degree cone, Zombie Breath 60y x 6 lane\nif id==20193 then\n drawer:addTimedCone(ms,p.x,p.y,p.z,18,math.rad(90),p.h,0,false,true)\nelseif id==20197 then\n drawer:addTimedCone(ms,p.x,p.y,p.z,45,math.rad(90),p.h,0,false,true)\nelseif id==20198 then\n drawer:addTimedRect(ms,p.x,p.y,p.z,60,6,p.h,0,false,true)\nend",
						conditions = 
						{
							
							{
								"0a759da2-5b4e-8818-ae5a-4d9ea7c2f5cf",
								true,
							},
							
							{
								"9baddf1a-dc26-75ef-8773-c51ddcb7ed14",
								true,
							},
						},
						name = "Draw from cast start",
						uuid = "d74fe15a-e530-7bfe-8d44-19c59fa098d2",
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
						uuid = "0a759da2-5b4e-8818-ae5a-4d9ea7c2f5cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn id==20193 or id==20197 or id==20198",
						dequeueIfLuaFalse = true,
						name = "Wild Horn, Thunderbolt or Zombie Breath",
						uuid = "9baddf1a-dc26-75ef-8773-c51ddcb7ed14",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Where Strode the Behemoth",
			eventType = 3,
			name = "[Bozja CE] Where Strode the Behemoth - cone and lane draws (from cast start)",
			uuid = "dcdb8736-228c-7fb3-bd13-3e307c4d0dbf",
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
						actionLua = "self.used=true\nlocal s=data.bozjaMeteor\nif not s then return end\n-- the corpses block the line of sight; refresh their positions a few times a second\nlocal now=Now()\nif not s.corpses or now-(s.corpsesAt or 0)>250 then\n local list={}\n for _,c in pairs(TensorCore.entityList('contentid=9428') or {}) do\n  if c.alive and c.pos then list[#list+1]={x=c.pos.x,z=c.pos.z} end\n end\n s.corpses,s.corpsesAt=list,now\nend\nlocal ch=Argus2.getNextUnusedChannel(true)\nif not ch then return end\nlocal F=Argus2.RenderFlags\nlocal base=TensorCore.getStaticDrawer(0x603333FF,2,ch,F.FLAG_OCCLUSION_BASE+F.FLAG_WARP_TERRAIN+F.FLAG_RENDER_UI)\nlocal block=TensorCore.getStaticDrawer(0x00000000,0,ch,F.FLAG_OCCLUDE+F.FLAG_WARP_TERRAIN+F.FLAG_RENDER_UI)\n-- BossMod: line of sight from the meteor location, 60y, blocked by each corpse (radius 4.35)\nbase:addCircle(s.x,s.y,s.z,60,false)\nlocal r=4.35\nfor _,c in ipairs(s.corpses) do\n local dx,dz=c.x-s.x,c.z-s.z\n local d=math.sqrt(dx*dx+dz*dz)\n if d>r then\n  block:addCircle(c.x,s.y,c.z,r,false)\n  local h=math.atan2(dx,dz)\n  local ux,uz=dx/d,dz/d\n  local tan=math.tan(math.asin(r/d))\n  -- the shadow widens with distance; approximate it with bands, each as wide as its near edge\n  local t=d\n  while t<60 do\n   local len=math.min(6,60-t)\n   block:addRect(s.x+ux*t,s.y,s.z+uz*t,len,2*t*tan,h,false)\n   t=t+len\n  end\n end\nend",
						conditions = 
						{
							
							{
								"8bae9e72-05ca-bf01-bd27-76d89fd59659",
								true,
							},
							
							{
								"b5bb6e8f-da60-7a28-bba1-b618dae89bc8",
								true,
							},
						},
						name = "Draw danger minus corpse shadows",
						uuid = "37735fe4-2860-4609-9904-2dc1d9433c3a",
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
						uuid = "8bae9e72-05ca-bf01-bd27-76d89fd59659",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.bozjaMeteor\nif not s then return false end\nif Now()>s.endAt+500 then data.bozjaMeteor=nil return false end\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Blazing Meteor active",
						uuid = "b5bb6e8f-da60-7a28-bba1-b618dae89bc8",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Where Strode the Behemoth",
			eventType = 12,
			name = "[Bozja CE] Where Strode the Behemoth - Blazing Meteor safe spots (subtractive)",
			uuid = "514bc0b2-f5b1-67ba-9366-a6af0099a433",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Of Steel and Flame",
			uuid = "52548ddc-b412-5345-9bb8-c0b9e8253013",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif e.aoeID==20928 then\n -- Grand Crossflame: a cross made of two lanes\n for k=0,1 do drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading+k*math.pi/2,0,false,true) drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading+math.pi+k*math.pi/2,0,false,true) end\n return\nend\n-- cone full angle comes from BossMod\nlocal cones={[21553]=120}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"be5e2706-8956-104e-904c-1c3147efb29c",
								true,
							},
							
							{
								"ee46c260-7219-1926-9d8b-372db3d0c532",
								true,
							},
						},
						name = "Draw attack",
						uuid = "c00bb054-46fb-ec33-b837-6ba29c6a908d",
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
						uuid = "be5e2706-8956-104e-904c-1c3147efb29c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[21556]=true,[21558]=true,[21553]=true,[20927]=true,[20929]=true,[20930]=true,[20931]=true,[20928]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This FATE attack",
						uuid = "ee46c260-7219-1926-9d8b-372db3d0c532",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Of Steel and Flame",
			eventType = 18,
			name = "[Bozja FATE] Of Steel and Flame - draws",
			uuid = "9970fedc-a75c-be7c-936e-0e4a56d921c7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Trampled Under Hoof",
			uuid = "611ab7b1-4b91-c14b-9edc-5f5a4ca5ca21",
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
						actionLua = "-- native event capture; simultaneous eyes share one short-lived controller\ndata.bozjaGazes=data.bozjaGazes or {}\ndata.bozjaGazes[eventArgs.entityID]={spell=eventArgs.spellID,started=Now(),deadline=Now()+eventArgs.channelTimeMax*1000+250}\nself.used=true",
						conditions = 
						{
							
							{
								"4f95de13-4cbc-ef33-a367-84a994aef1f7",
								true,
							},
							
							{
								"8a2d4759-c3d8-a46e-97de-782bb732df3f",
								true,
							},
						},
						name = "Remember the gaze",
						uuid = "4d8b352d-fa5c-0672-b219-4c68ac197e9b",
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
						uuid = "4f95de13-4cbc-ef33-a367-84a994aef1f7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==20962 and eventArgs.entityContentID==9420",
						dequeueIfLuaFalse = true,
						name = "False Demon Eye from a Demonic Eye",
						uuid = "8a2d4759-c3d8-a46e-97de-782bb732df3f",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Trampled Under Hoof",
			eventType = 3,
			name = "[Bozja gaze] Trampled Under Hoof - capture False Demon Eye",
			uuid = "e70db167-91bc-b92c-9fca-3793119ce68c",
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
						actionLua = "local pending=data.bozjaGazes\nlocal A=TensorCore.API.TensorACR\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nlocal angles={}\nlocal remaining=false\nfor id,g in pairs(pending) do\n local e=TensorCore.mGetEntity(id)\n local interrupted=e and now-g.started>500 and now<g.deadline-400 and e.castinginfo.channelingid~=g.spell and e.castinginfo.castingid~=g.spell\n if not p or p.localmapid~=920 or not p.alive or not e or now>=g.deadline or interrupted then\n  pending[id]=nil\n else\n  remaining=true\n  if not g.alerted and g.deadline-now<=2250 then\n   g.alerted=true\n   TensorCore.addAlertText(2250,'Look away',1,2,true,75)\n  end\n  if g.deadline-now<=1650 then\n   angles[#angles+1]=TensorCore.getHeadingToTarget(p.pos,e.pos)\n  end\n end\nend\nif #angles>0 then\n -- Minimize the worst facing dot product, accounting for overlapping gazes.\n local heading,best=0,math.huge\n for i=0,63 do\n  local h=i*math.pi/32\n  local worst=-math.huge\n  for j=1,#angles do worst=math.max(worst,math.cos(h-angles[j])) end\n  if worst<best then best=worst;heading=h end\n end\n A.setLockFaceHeading(heading)\n A.setHardLockFace(true)\n A.toggleLockFace(true)\n data.bozjaGazeOwnsLock=true\nelseif data.bozjaGazeOwnsLock then\n A.toggleLockFace(false)\n A.setHardLockFace(false)\n data.bozjaGazeOwnsLock=nil\nend\nif not remaining then data.bozjaGazes=nil self.used=true end",
						conditions = 
						{
							
							{
								"dd6d90e0-a63e-538d-9960-3b6b3aab1b17",
								true,
							},
						},
						name = "Face away from the eye until the gaze resolves",
						uuid = "2530ea10-6bbc-6e45-bbe4-2e66d3817638",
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
						conditionLua = "return data.bozjaGazes~=nil",
						dequeueIfLuaFalse = true,
						name = "Only while a captured gaze exists",
						uuid = "dd6d90e0-a63e-538d-9960-3b6b3aab1b17",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Trampled Under Hoof",
			name = "[Bozja gaze] Trampled Under Hoof - face away and call out",
			throttleTime = 50,
			uuid = "135fe1f7-9fdb-2519-a670-bfd8ccbeac02",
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
						actionLua = "if data.bozjaGazeOwnsLock then\n TensorCore.API.TensorACR.toggleLockFace(false)\n TensorCore.API.TensorACR.setHardLockFace(false)\nend\ndata.bozjaGazeOwnsLock=nil\ndata.bozjaGazes=nil\nself.used=true",
						conditions = 
						{
							
							{
								"b91af6f0-85e4-dec5-8eb7-643701178c54",
								true,
							},
						},
						name = "Release owned gaze state",
						uuid = "ea826cad-06c9-f517-8fbb-c21bc5ad83f3",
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
						conditionLua = "return data.bozjaGazes~=nil or data.bozjaGazeOwnsLock==true",
						dequeueIfLuaFalse = true,
						name = "Gaze state exists",
						uuid = "b91af6f0-85e4-dec5-8eb7-643701178c54",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Trampled Under Hoof",
			eventType = 9,
			name = "[Bozja gaze] Release on wipe",
			uuid = "7f4bd223-0cdc-7e90-85c0-3f832eedf46a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Rise of the Robots",
			uuid = "82d4fafa-5573-1ce1-856e-358add7296b3",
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
						actionLua = "self.used=true\nlocal e=eventArgs\ndata.bozjaMath={rule=e.spellID,deadline=Now()+e.channelTimeMax*1000,said=false}",
						conditions = 
						{
							
							{
								"bf4b28d0-7336-f43b-944e-3a7ce0d204a4",
								true,
							},
							
							{
								"402e5709-e78e-a8b0-941b-5f1f5f3be725",
								true,
							},
						},
						name = "Remember the rule",
						uuid = "1b71f463-afb6-caa9-ab61-0d151812dd5b",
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
						uuid = "bf4b28d0-7336-f43b-944e-3a7ce0d204a4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn id>=20677 and id<=20680 and eventArgs.entityContentID==9426",
						dequeueIfLuaFalse = true,
						name = "Divide by Three, Four, Five or Indivisible",
						uuid = "402e5709-e78e-a8b0-941b-5f1f5f3be725",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Rise of the Robots",
			eventType = 3,
			name = "[Bozja CE] Rise of the Robots - capture the math rule",
			uuid = "54cf5551-f179-a32e-af25-58b47de29206",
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
						actionLua = "local s=data.bozjaMath\nif not s or s.said then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.hp then return end\n-- the boss sets every player's maximum HP to a single digit; wait until it has\nlocal hp=p.hp.max\nif hp<1 or hp>9 then return end\nlocal primes={[2]=true,[3]=true,[5]=true,[7]=true,[11]=true,[13]=true}\nlocal rule=s.rule\nlocal function ok(sum)\n if rule==20677 then return sum%3==0\n elseif rule==20678 then return sum%4==0\n elseif rule==20679 then return sum%5==0\n else return primes[sum]==true end\nend\nlocal names={[20677]='multiple of 3',[20678]='multiple of 4',[20679]='multiple of 5',[20680]='prime'}\nlocal text\nif ok(hp) then\n text='HP '..hp..' is already a '..names[rule]..': avoid every pad'\nelse\n local pads={}\n for n=1,4 do if ok(hp+n) then pads[#pads+1]=n end end\n if #pads==0 then\n  text='HP '..hp..': no pad makes a '..names[rule]..', avoid every pad'\n else\n  text='HP '..hp..': stand on pad '..table.concat(pads,' or ')..' ('..names[rule]..')'\n end\nend\ns.said=true\nTensorCore.addAlertText(6000,text,1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"25b34a93-7154-17c6-a2e5-bc5aeb6b2aed",
								true,
							},
						},
						name = "Work out your pad",
						uuid = "72587dc6-c9cc-f75d-8617-e8ae9ff4835e",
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
						conditionLua = "local s=data.bozjaMath\nif not s then return false end\nif Now()>s.deadline then data.bozjaMath=nil return false end\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Math rule active",
						uuid = "25b34a93-7154-17c6-a2e5-bc5aeb6b2aed",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Rise of the Robots",
			name = "[Bozja CE] Rise of the Robots - which pad to stand on",
			throttleTime = 250,
			uuid = "23c90f54-6bab-7ec3-a58e-0b9cf8d07080",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Draws",
			name = "Lyon the Beast King",
			uuid = "b1b3d718-9f09-f98a-acd4-bee64f368dc3",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)",
						conditions = 
						{
							
							{
								"4e99f29a-9f25-7c0c-806d-aeddcb8b7842",
								true,
							},
							
							{
								"a2842d1d-cf34-31f2-8b3e-82b460dcadcc",
								true,
							},
						},
						name = "Draw Winds' Peak",
						uuid = "567d6aad-993e-985d-9443-0da2aaa14360",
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
						uuid = "4e99f29a-9f25-7c0c-806d-aeddcb8b7842",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nif eventArgs.friendly or (id~=20847 and id~=20848) then return false end\nlocal p=TensorCore.mGetPlayer()\n-- The circle is huge and reaches Dawon's area, which is 4y lower (Lyon's floor is y 258.7, Dawon's 254.5). Only show it to players standing on Lyon's floor.\nreturn not not (p and p.pos and math.abs(p.pos.y-eventArgs.y)<=2)",
						dequeueIfLuaFalse = true,
						name = "Winds' Peak on your floor",
						uuid = "a2842d1d-cf34-31f2-8b3e-82b460dcadcc",
						version = 3,
					},
				},
			},
			displayPath = "Draws/Lyon the Beast King",
			eventType = 18,
			name = "[Bozja CE] Lyon the Beast King - Winds' Peak (your floor only)",
			uuid = "bc5f6b63-bb05-8f80-acaa-09b152ab49ec",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Duels",
			uuid = "6be17e19-7653-0f7f-8e47-16feb9440b4b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Duels",
			name = "Taking the Lyon's Share",
			uuid = "45d4ba57-90be-45af-b179-db4b44ce11b2",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angles come from BossMod\nlocal cones={[23843]=180}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"d79f5c48-0d2d-8bb6-a82f-e73dd9d72dea",
								true,
							},
							
							{
								"7cb21385-5c87-6421-b7ea-335bf1f92366",
								true,
							},
						},
						name = "Draw attack",
						uuid = "9921dce0-8db4-b460-90f1-3fbefe3bb310",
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
						uuid = "d79f5c48-0d2d-8bb6-a82f-e73dd9d72dea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[23837]=true,[23843]=true,[23845]=true,[23848]=true,[23850]=true,[23861]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This duel attack",
						uuid = "7cb21385-5c87-6421-b7ea-335bf1f92366",
						version = 3,
					},
				},
			},
			displayPath = "Duels/Taking the Lyon's Share",
			eventType = 18,
			name = "[Bozja Duel] Taking the Lyon's Share (Lyon) - draws",
			uuid = "16dbe971-05b8-17bd-a0ee-d04d58c775be",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Duels",
			name = "Head of the Snake",
			uuid = "2ab9bffc-a221-0fca-8b61-350b99923bda",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"cfa5e6bf-7e1c-a851-8ed2-a25b5aad637a",
								true,
							},
							
							{
								"0527725d-3b6d-7e53-ac93-0a98c87d5fd9",
								true,
							},
						},
						name = "Draw attack",
						uuid = "d301bcd3-088f-7d41-8b95-3bcb53d36482",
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
						uuid = "cfa5e6bf-7e1c-a851-8ed2-a25b5aad637a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[23873]=true,[23876]=true,[23877]=true,[23878]=true,[23879]=true,[23881]=true,[23882]=true,[23897]=true,[23898]=true,[23900]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This duel attack",
						uuid = "0527725d-3b6d-7e53-ac93-0a98c87d5fd9",
						version = 3,
					},
				},
			},
			displayPath = "Duels/Head of the Snake",
			eventType = 18,
			name = "[Bozja Duel] Head of the Snake (Menenius) - draws",
			uuid = "d76ccdbc-377a-eefc-8db9-b0c69fcd2d38",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Duels",
			name = "The Broken Blade",
			uuid = "7fa771ca-907e-bc09-af27-bb22d57aa77f",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- cone full angles come from BossMod\nlocal cones={[24253]=90,[24254]=90,[24267]=90}\nif e.aoeCastType==13 then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID] or 90),e.heading,0,false,true)\nelseif e.aoeCastType==12 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
						conditions = 
						{
							
							{
								"d1439181-1667-aec1-bff6-57b6572cb641",
								true,
							},
							
							{
								"6610f831-010f-de35-aff4-9a64e41d8732",
								true,
							},
						},
						name = "Draw attack",
						uuid = "548be647-f135-afd0-a809-1dcf03a69cca",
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
						uuid = "d1439181-1667-aec1-bff6-57b6572cb641",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[24265]=true,[24266]=true,[24267]=true,[24269]=true,[24271]=true,[24253]=true,[24254]=true,[24258]=true,[24259]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This duel attack",
						uuid = "6610f831-010f-de35-aff4-9a64e41d8732",
						version = 3,
					},
				},
			},
			displayPath = "Duels/The Broken Blade",
			eventType = 18,
			name = "[Bozja Duel] The Broken Blade (Dabog) - draws",
			uuid = "7047b246-0864-b4aa-acc2-efdfcf73a649",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Castrum Lacus Litore",
			uuid = "85987f3a-dccc-baa3-9b64-4783ded8130f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "AutoSim",
			uuid = "d8381ddf-2b29-eed5-967c-04f33ab94010",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal t=TensorCore.mGetTarget()\nif not t then return end\n-- seconds from the pull to the kill, measured from the 09-12-2026 clear: Helldiver and Brionac died together about 216s into the log (first casts at 12-18s), Albeleo's casts run about 90s (no death record), Adrammelech died 200s after it spawned (first cast at 9s), Dawon dies at 4:18 (258s)\nlocal duration=({[9439]=205,[9436]=205,[9433]=92,[9442]=195,[9452]=258})[t.contentid]\nif not duration then return end\nlocal api=TensorCore.API.TensorACR\nlocal now=api.getAutoSimTime()\nif type(now)~='number' or now<=0 or now>=duration then return end\napi.setAutoSimKillTime(duration)\ndata.cllForecast=t.id\nself.used=true",
						conditions = 
						{
							
							{
								"d5701c2d-c258-f141-8704-2183941bdb05",
								true,
							},
							
							{
								"d1f89a6e-c5d7-10af-93ea-14d9285fe6ab",
								true,
							},
							
							{
								"c1eabfeb-4889-3a39-8a7d-7f8b2e5b9c3c",
								true,
							},
						},
						name = "Set the boss's fixed kill time",
						uuid = "a62c3da0-6283-f63e-892b-a4da0ef6db45",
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
						uuid = "d5701c2d-c258-f141-8704-2183941bdb05",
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
						uuid = "d1f89a6e-c5d7-10af-93ea-14d9285fe6ab",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat or not p.pos or p.pos.z>-100 then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.incombat or not t.alive or not t.attackable or data.cllForecast==t.id then return false end\nreturn ({[9439]=true,[9436]=true,[9433]=true,[9442]=true,[9452]=true})[t.contentid]==true",
						dequeueIfLuaFalse = true,
						name = "Engaged Castrum Lacus Litore boss",
						uuid = "c1eabfeb-4889-3a39-8a7d-7f8b2e5b9c3c",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/AutoSim",
			name = "[CLL] Boss AutoSim kill time (no estimate)",
			throttleTime = 500,
			uuid = "24623008-767c-3198-9ba2-3bda28195ea2",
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
						actionLua = "gStartCombat = false\nlocal settings = AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled = false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled = false end\nend\nlocal player = TensorCore.mGetPlayer()\nlocal closest, distance\nfor _, cid in ipairs({9439,9436,9433,9442}) do\n    for _, boss in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=cid}) or {}) do\n        if player and player.pos and boss.pos and boss.alive and boss.targetable and math.abs(boss.pos.y-player.pos.y)<=6 then\n            local d = TensorCore.getDistance2d(player.pos, boss.pos)\n            if d < 80 and (not distance or d < distance) then closest, distance = boss, d end\n        end\n    end\nend\nif closest then Player:SetTarget(closest.id) end\nself.used = true",
						conditions = 
						{
							
							{
								"8a644d2f-02c8-4aff-9ed3-be7ba04dd4c0",
								true,
							},
							
							{
								"caa9a3d5-9e01-2648-8059-13f24398f664",
								true,
							},
						},
						name = "Start Combat off, target the nearest boss on your floor",
						uuid = "86aa1d73-af03-fa1b-8c76-11db82cce3e5",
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
						uuid = "8a644d2f-02c8-4aff-9ed3-be7ba04dd4c0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.pos and p.pos.z<-100)",
						dequeueIfLuaFalse = true,
						name = "In Castrum Lacus Litore",
						uuid = "caa9a3d5-9e01-2648-8059-13f24398f664",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/AutoSim",
			eventType = 16,
			name = "[CLL] Countdown boss target",
			uuid = "93c411af-aa82-e844-9956-5aaf53682207",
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
						actionLua = "self.used = true\nlocal id = data.cllWantId\nif id then Player:SetTarget(id) end",
						conditions = 
						{
							
							{
								"a02b4762-5b85-8c33-8715-96a68d1c2466",
								true,
							},
							
							{
								"73cc0cce-2b98-85fa-b4a1-70ff7c8ca2a8",
								true,
							},
							
							{
								"ac9d1a2b-833a-a1e9-ab3c-fe5762b460a9",
								true,
							},
						},
						name = "Switch to the target the condition picked",
						uuid = "587446ee-b3d8-d4d7-8793-a6f5b4d40dad",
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
						uuid = "a02b4762-5b85-8c33-8715-96a68d1c2466",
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
						uuid = "73cc0cce-2b98-85fa-b4a1-70ff7c8ca2a8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\ndata.cllWantId=nil\nif not p or not p.alive or not p.incombat or not p.pos or p.pos.z>-100 then return false end\nlocal t=TensorCore.mGetTarget()\n-- the Gate, Brionac, Albeleo, Adrammelech and Dalriada's Dawon\nlocal ids={[9439]=true,[9436]=true,[9433]=true,[9442]=true,[9452]=true}\n-- Invincibility (775) is what Albeleo and Dawon carry between their vulnerable windows\nlocal function ok(e) return e and e.pos and e.alive and e.targetable and math.abs(e.pos.y-p.pos.y)<=6 and not TensorCore.hasBuff(e,775) end\nlocal want\n-- Brionac's Magitek Core (upstairs) takes priority whenever it is up on your floor\nfor _,c in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=9601}) or {}) do\n if ok(c) then want=c break end\nend\nif not want then\n if t and ok(t) and ids[t.contentid] then return false end\n local best\n for cid in pairs(ids) do\n  for _,b in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=cid}) or {}) do\n   if ok(b) then\n    local d=TensorCore.getDistance2d(p.pos,b.pos)\n    if d<80 and (not best or d<best) then want,best=b,d end\n   end\n  end\n end\nend\nif not want then\n -- every boss is invincible: hit the nearest add instead\n if t and ok(t) and not ids[t.contentid] and t.id~=p.id then return false end\n local best\n for _,e in pairs(EntityList('alive,attackable,incombat,maxdistance=50') or {}) do\n  if ok(e) and not ids[e.contentid] then\n   local d=TensorCore.getDistance2d(p.pos,e.pos)\n   if not best or d<best then want,best=e,d end\n  end\n end\nend\nif not want then return false end\ndata.cllWantId=want.id\nreturn not (t and t.id==want.id)",
						dequeueIfLuaFalse = true,
						name = "Needs a different target",
						uuid = "ac9d1a2b-833a-a1e9-ab3c-fe5762b460a9",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/AutoSim",
			name = "[CLL] Auto target the boss",
			throttleTime = 1000,
			uuid = "46ded62a-345c-5b25-81c0-b4e18c9b9061",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal api=TensorCore.API.TensorACR\nlocal now=api.getAutoSimTime()\nif type(now)~='number' or now<=0 or not e.channelTimeMax or e.channelTimeMax<=0 then return end\nlocal hit=now+e.channelTimeMax\n-- Fire IV: Pyretic arrives about 1.1s after it resolves and lasts 2s, so nothing can be cast from just before the hit until it ends\nlocal fire={[21594]=true,[21596]=true,[20348]=true,[20554]=true}\nif fire[e.spellID] then\n api.addAutoSimPhase('CasterDowntime',math.max(now,hit-1),hit+3.2,1)\n return\nend\n-- seconds before the hit you spend moving out of the mechanic (BossMod shapes and the log's cast times)\nlocal lead={[20985]=1.5,[20971]=2.5,[20976]=3,[20977]=3,[20942]=2.5,[20943]=2.5,[20945]=1.7,[20946]=1.7,[20955]=2.5,[21502]=1.5,[21506]=2,[21505]=1.5,[21503]=1.5,[20352]=2,[20358]=2,[20351]=2,[20357]=2,[20363]=1.5,[20368]=1.5,[20366]=3,[20365]=2,[20558]=2,[20559]=2,[20560]=2,[20561]=2,[20562]=2}\nlocal l=lead[e.spellID]\nif not l then return end\napi.addAutoSimPhase('CasterDowntime',math.max(now,hit-l),hit,1)",
						conditions = 
						{
							
							{
								"1b642db9-0d56-4a01-af59-091d0d290a86",
								true,
							},
							
							{
								"eacc9b58-055c-6267-b7a1-6fe4cb65ec46",
								true,
							},
							
							{
								"8849dc9b-91ab-1738-9d0a-419305e6ad29",
								true,
							},
						},
						name = "Add the caster downtime",
						uuid = "6676b8b4-ab6e-70a2-8f62-da794d4c74c4",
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
						uuid = "1b642db9-0d56-4a01-af59-091d0d290a86",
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
						uuid = "eacc9b58-055c-6267-b7a1-6fe4cb65ec46",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nlocal moves={[20985]=true,[20971]=true,[20976]=true,[20977]=true,[20942]=true,[20943]=true,[20945]=true,[20946]=true,[20955]=true,[21502]=true,[21506]=true,[21505]=true,[21503]=true,[20352]=true,[20358]=true,[20351]=true,[20357]=true,[20363]=true,[20368]=true,[20366]=true,[20365]=true,[20558]=true,[20559]=true,[20560]=true,[20561]=true,[20562]=true,[21594]=true,[21596]=true,[20348]=true,[20554]=true}\nif not moves[id] then return false end\nlocal c=eventArgs.entityContentID\nreturn c==9439 or c==9436 or c==9433 or c==9442 or c==9437 or c==9438",
						dequeueIfLuaFalse = true,
						name = "A mechanic you have to move for",
						uuid = "8849dc9b-91ab-1738-9d0a-419305e6ad29",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/AutoSim",
			eventType = 3,
			name = "[CLL] AutoSim caster downtime windows for the mechanics",
			uuid = "faf5022e-2930-43b5-b74f-c75176ed7628",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal api=TensorCore.API.TensorACR\nlocal now=api.getAutoSimTime()\nif type(now)~='number' then now=0 end\nif e.kind=='Gain' then\n -- the end is unknown until the buff drops, so close it generously and correct it on Lose\n local id=api.addAutoSimPhase('FullDowntime',now,now+60,1)\n data.cllInvuln={id=id,start=now}\nelseif data.cllInvuln then\n local p=data.cllInvuln\n if p.id then api.setAutoSimPhase(p.id,p.start,math.max(now,p.start+0.1),1) end\n data.cllInvuln=nil\nend",
						conditions = 
						{
							
							{
								"cd13006a-d6c2-daf3-ad3e-8591e4792c1b",
								true,
							},
							
							{
								"0695c21c-149a-6e67-a8d7-b4793d418835",
								true,
							},
							
							{
								"be85ee4f-263a-b434-bb64-e1c1e0614b05",
								true,
							},
						},
						name = "Mark the invincible stretch as full downtime",
						uuid = "7055870c-81a6-100e-908e-a1ede73142c2",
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
						uuid = "cd13006a-d6c2-daf3-ad3e-8591e4792c1b",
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
						uuid = "0695c21c-149a-6e67-a8d7-b4793d418835",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn e.buffID==775 and e.entityContentID==9433 and (e.kind=='Gain' or e.kind=='Lose')",
						dequeueIfLuaFalse = true,
						name = "Albeleo gains or loses Invincibility",
						uuid = "be85ee4f-263a-b434-bb64-e1c1e0614b05",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/AutoSim",
			enabled = false,
			eventType = 8,
			name = "[CLL] Albeleo Invincibility - AutoSim full downtime",
			uuid = "a78010ca-ba1a-0b60-8bb7-e19bba1c25cb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "Gate",
			uuid = "bdb1dd99-0275-881d-908a-ea8c0314c1bb",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal c=TensorCore.mGetEntity(e.entityID)\nlocal p=TensorCore.mGetPlayer()\nif not c or not c.pos or not p or not p.pos then return end\n-- the gate has an upper and a lower floor: only show lanes on the floor you stand on\nif math.abs(c.pos.y-p.pos.y)>6 then return end\nlocal ms=math.floor((e.channelTimeMax or 0)*1000)\nif ms<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal id=e.spellID\nif id==20985 then\n drawer:addTimedRect(ms,c.pos.x,c.pos.y,c.pos.z,60,5,c.pos.h,0,false,true)\nelseif e.targetID and e.targetID>0 then\n -- charges run from the Helldiver to the Tunnel Armor: width 6, 10 for the helper half of Dive Formation\n drawer:addTimedRectOnEnt(ms,e.entityID,60,id==20977 and 10 or 6,e.targetID,0,false,false,true)\nend",
						conditions = 
						{
							
							{
								"13972a53-1348-42a6-b46c-9149fda282ab",
								true,
							},
							
							{
								"6f3ff415-b3c8-108a-bc69-97289d3765ad",
								true,
							},
						},
						name = "Draw the lane on your floor",
						uuid = "5d1fe37f-de2d-0d83-8c3b-67b6696b8278",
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
						uuid = "13972a53-1348-42a6-b46c-9149fda282ab",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn id==20985 or id==20971 or id==20976 or id==20977",
						dequeueIfLuaFalse = true,
						name = "Chain Cannon, Linear Dive or Dive Formation",
						uuid = "6f3ff415-b3c8-108a-bc69-97289d3765ad",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Gate",
			eventType = 3,
			name = "[CLL] Gate (Helldivers) - dives and chain cannon from cast start",
			uuid = "537bf031-584c-d30d-96af-ae8016227aed",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)",
						conditions = 
						{
							
							{
								"94aa1dea-b1ae-ab2b-83ae-22fed40ec459",
								true,
							},
							
							{
								"c7355bf8-87f6-0d52-9291-1bdca0271238",
								true,
							},
						},
						name = "Draw attack",
						uuid = "09ab7756-c633-e009-99d7-fea3a766efc6",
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
						uuid = "94aa1dea-b1ae-ab2b-83ae-22fed40ec459",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not eventArgs.friendly and eventArgs.aoeID==20984 and not not (p and p.pos and math.abs(eventArgs.y-p.pos.y)<=6)",
						dequeueIfLuaFalse = true,
						name = "Surface Missile on your floor",
						uuid = "c7355bf8-87f6-0d52-9291-1bdca0271238",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Gate",
			eventType = 18,
			name = "[CLL] Gate (Helldivers) - Surface Missile circles",
			uuid = "92c4f550-a82f-c7ac-a5c0-68ce94840ab5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "Brionac",
			uuid = "71512277-bc68-a608-9307-e7a134c07ee1",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\n-- The cone starts about 5y east of Brionac and points 25 degrees off its facing, so use the AoE's own origin and heading. 47y, 130 degrees across (BossMod 65 degree half-angle, matches the game telegraph).\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedCone(ms,e.x,e.y,e.z,e.aoeLength or 47,math.rad(130),e.heading,0,false,true)",
						conditions = 
						{
							
							{
								"78c9340e-0632-d217-875c-bb025b0d72e2",
								true,
							},
							
							{
								"208e0fdc-8e14-0d29-80d2-6f0d55219afa",
								true,
							},
						},
						name = "Draw cone",
						uuid = "6c0aee29-de53-e57e-a71b-ed1c6d6c2632",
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
						uuid = "78c9340e-0632-d217-875c-bb025b0d72e2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.friendly then return false end\nlocal id=eventArgs.aoeID\nreturn id==20942 or id==20943",
						dequeueIfLuaFalse = true,
						name = "False Thunder",
						uuid = "208e0fdc-8e14-0d29-80d2-6f0d55219afa",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 18,
			name = "[CLL] Brionac - False Thunder cone",
			uuid = "c36f9efb-0c00-1e57-8497-bf1918ba2c22",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)",
						conditions = 
						{
							
							{
								"ac1aa9b6-8159-1232-a51f-dd3c4841a30d",
								true,
							},
							
							{
								"11dbf97d-5bd6-5fd3-8282-38796a977295",
								true,
							},
						},
						name = "Draw attack",
						uuid = "947ab612-5861-53c0-90b6-8c05b067478a",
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
						uuid = "ac1aa9b6-8159-1232-a51f-dd3c4841a30d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not eventArgs.friendly and eventArgs.aoeID==20955",
						dequeueIfLuaFalse = true,
						name = "Voltstream",
						uuid = "11dbf97d-5bd6-5fd3-8282-38796a977295",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 18,
			name = "[CLL] Brionac - Voltstream lane",
			uuid = "41a6da8b-d230-e37f-a279-954fc90e7ac8",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal o=TensorCore.mGetEntity(e.entityID)\nif not o or not o.pos then return end\n-- BossMod: an orb bursts 10.7s after it spawns, at the spot it spawned at (until a Pole Shift swaps it)\ndata.cllOrbs=data.cllOrbs or {}\ndata.cllOrbs[e.entityID]={light=e.entityContentID==9437,x=o.pos.x,y=o.pos.y,z=o.pos.z,at=Now()+10700}",
						conditions = 
						{
							
							{
								"b80c005c-4c5a-d322-8721-bbe982f0eb4d",
								true,
							},
							
							{
								"2300ae47-aca3-94a8-8830-4cd8917bed6f",
								true,
							},
						},
						name = "Register the orb",
						uuid = "d59bde6b-1f81-1520-a1b7-6d66df1d989f",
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
						uuid = "b80c005c-4c5a-d322-8721-bbe982f0eb4d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==9437 or eventArgs.entityContentID==9438",
						dequeueIfLuaFalse = true,
						name = "Lightsphere or Shadowsphere",
						uuid = "2300ae47-aca3-94a8-8830-4cd8917bed6f",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 5,
			name = "[CLL] Brionac - orb spawned (BossMod timing)",
			uuid = "42467f39-d9ef-23c8-b1be-ac7ceb883298",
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
						actionLua = "self.used=true\n-- BossMod: the last 6s before an orb bursts, a Lightsphere shows a 5-20 donut and a Shadowsphere a 12y circle at its burst spot\nlocal now=Now()\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal calledLight,calledDark=false,false\nfor id,b in pairs(data.cllOrbs) do\n if now>b.at+1500 then\n  data.cllOrbs[id]=nil\n elseif b.at-now<6000 then\n  if b.light then drawer:addDonut(b.x,b.y,b.z,5,20,false) else drawer:addCircle(b.x,b.y,b.z,12,false) end\n  -- one callout per kind of orb and per burst, the first time its shape appears (the guides: stand inside the white orb's donut hole)\n  local key=b.light and 'light' or 'dark'\n  local seen=data.cllOrbCalled or {}\n  data.cllOrbCalled=seen\n  if not seen[key] or now-seen[key]>9000 then\n   seen[key]=now\n   TensorCore.addAlertText(math.max(2500,math.floor(b.at-now)),b.light and 'Go to the light orb' or 'Stay out of the dark orbs',1,2,true,75)\n  end\n end\nend",
						conditions = 
						{
							
							{
								"16e4c8e2-922f-1aa6-ba70-b49406d6d712",
								true,
							},
							
							{
								"6246d72c-0030-af9e-a201-2db2190e5f5b",
								true,
							},
						},
						name = "Draw the next bursts",
						uuid = "fef9fead-9100-3044-818d-db0eef946d7d",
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
						uuid = "16e4c8e2-922f-1aa6-ba70-b49406d6d712",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local t=data.cllOrbs\nreturn not not (t and next(t)~=nil)",
						dequeueIfLuaFalse = true,
						name = "Orbs registered",
						uuid = "6246d72c-0030-af9e-a201-2db2190e5f5b",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 12,
			name = "[CLL] Brionac - orb telegraphs 6s before the burst (BossMod timing)",
			uuid = "567804f4-5b7f-1ee6-a39f-41a22d02d742",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal o=data.cllOrbs\nlocal a,b=o[e.sourceEntityID],o[e.newTargetID]\nlocal ea,eb=TensorCore.mGetEntity(e.sourceEntityID),TensorCore.mGetEntity(e.newTargetID)\nif not ea or not eb or not ea.pos or not eb.pos then return end\n-- BossMod: each tethered orb bursts where its partner stands, and every orb is re-timed to 12.1s after the tether\na.x,a.y,a.z=eb.pos.x,eb.pos.y,eb.pos.z\nb.x,b.y,b.z=ea.pos.x,ea.pos.y,ea.pos.z\nlocal at=Now()+12100\nfor _,orb in pairs(o) do orb.at=at end",
						conditions = 
						{
							
							{
								"687b8780-4057-e5fc-8858-4ee8e428f334",
								true,
							},
							
							{
								"04426bb8-dbb4-8f47-898b-21ffca45ccaa",
								true,
							},
						},
						name = "Swap burst spots and reset the timers",
						uuid = "c19cad28-30f9-f368-849c-5796a5025476",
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
						uuid = "687b8780-4057-e5fc-8858-4ee8e428f334",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local o=data.cllOrbs\nreturn eventArgs.newTetherID==21 and not not (o and o[eventArgs.sourceEntityID] and o[eventArgs.newTargetID])",
						dequeueIfLuaFalse = true,
						name = "Orb tether 21",
						uuid = "04426bb8-dbb4-8f47-898b-21ffca45ccaa",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 15,
			name = "[CLL] Brionac - Pole Shift swaps the orbs",
			uuid = "23014ea5-f301-4248-bc6b-a954276b4ade",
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
						actionLua = "self.used=true\nlocal e=eventArgs\ndata.cllOrbs[e.entityID].at=Now()+(e.channelTimeMax or 0)*1000",
						conditions = 
						{
							
							{
								"29ee3cf1-70e4-6d5a-a991-91a7a2b4dee3",
								true,
							},
							
							{
								"558991b1-f57b-4118-ae3a-008067426cbc",
								true,
							},
						},
						name = "Use the real burst time",
						uuid = "d2455b61-8503-bbe5-99dd-e3e4429197fc",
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
						uuid = "29ee3cf1-70e4-6d5a-a991-91a7a2b4dee3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local o=data.cllOrbs\nreturn (eventArgs.spellID==20945 or eventArgs.spellID==20946) and not not (o and o[eventArgs.entityID])",
						dequeueIfLuaFalse = true,
						name = "Lightburst or Shadow Burst of a known orb",
						uuid = "558991b1-f57b-4118-ae3a-008067426cbc",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 3,
			name = "[CLL] Brionac - orb burst starts",
			uuid = "a2950975-2fce-dc44-be14-c8f5acddddd3",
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
						actionLua = "self.used=true\ndata.cllOrbs[eventArgs.entityID]=nil",
						conditions = 
						{
							
							{
								"729ed936-c430-89c9-a5d6-fd071cd575b9",
								true,
							},
							
							{
								"a104695d-3ec6-bb48-a495-58971927a1da",
								true,
							},
						},
						name = "Forget the orb",
						uuid = "98116c23-6a0f-8366-b3ca-17478036d1df",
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
						uuid = "729ed936-c430-89c9-a5d6-fd071cd575b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local o=data.cllOrbs\nreturn (eventArgs.spellID==20945 or eventArgs.spellID==20946) and not not (o and o[eventArgs.entityID])",
						dequeueIfLuaFalse = true,
						name = "Lightburst or Shadow Burst of a known orb",
						uuid = "a104695d-3ec6-bb48-a495-58971927a1da",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Brionac",
			eventType = 2,
			name = "[CLL] Brionac - orb burst done",
			uuid = "a1da3e5b-7674-1d2b-85e9-b758cf830ae5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "Albeleo",
			uuid = "31b4df07-4932-0250-a10c-725cf91ccac2",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal c=TensorCore.mGetEntity(e.entityID)\nif not c or not c.pos then return end\nlocal ms=math.floor((e.channelTimeMax or 0)*1000)\nif ms<=0 then return end\nlocal p=c.pos\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n-- BossMod: Magitek Ray 40y x 6 lane, Grand Sword 27y 120 degree cone\nif e.spellID==21502 then\n drawer:addTimedRect(ms,p.x,p.y,p.z,40,6,p.h,0,false,true)\nelse\n drawer:addTimedCone(ms,p.x,p.y,p.z,27,math.rad(120),p.h,0,false,true)\nend",
						conditions = 
						{
							
							{
								"d8d89baa-a104-8bec-bd10-db2ef6fbf725",
								true,
							},
							
							{
								"7bf0ddef-0458-356f-b605-b2c8a6c45962",
								true,
							},
						},
						name = "Draw from cast start",
						uuid = "b39854d6-271c-65ea-a542-c96d8115b624",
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
						uuid = "d8d89baa-a104-8bec-bd10-db2ef6fbf725",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn id==21502 or id==21506",
						dequeueIfLuaFalse = true,
						name = "Magitek Ray or Grand Sword",
						uuid = "7bf0ddef-0458-356f-b605-b2c8a6c45962",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Albeleo",
			eventType = 3,
			name = "[CLL] Albeleo - Magitek Ray and Grand Sword from cast start",
			uuid = "765a7401-7622-2a9d-a163-b703b137d04a",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)",
						conditions = 
						{
							
							{
								"a11fa809-81e0-bea0-b0b3-25df51a48d84",
								true,
							},
							
							{
								"41c93f35-907b-e4b8-a5c7-ce35caafaa33",
								true,
							},
						},
						name = "Draw attack",
						uuid = "3de4d484-5abc-6099-acb9-a235355a2d0f",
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
						uuid = "a11fa809-81e0-bea0-b0b3-25df51a48d84",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not eventArgs.friendly and (eventArgs.aoeID==21505 or eventArgs.aoeID==21503)",
						dequeueIfLuaFalse = true,
						name = "Magitek Cannon or Diffractive Laser",
						uuid = "41c93f35-907b-e4b8-a5c7-ce35caafaa33",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Albeleo",
			eventType = 18,
			name = "[CLL] Albeleo - cannon and laser circles",
			uuid = "491ad81d-3076-cac8-a733-961195fa42c6",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor((e.channelTimeMax or 3.7)*1000)\n-- a gaze from one of Albeleo's adds while he is invincible; callout only, no forced facing\nTensorCore.addAlertText(ms,'Look away',1,2,true,75)",
						conditions = 
						{
							
							{
								"43636682-5532-722f-a3a1-e5312becddf1",
								true,
							},
							
							{
								"dc64ae71-2ab7-fbad-979a-b1be8e4d5b56",
								true,
							},
						},
						name = "Call out Look away",
						uuid = "b81f3abc-3b6b-aeb4-97af-d330d349c1b8",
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
						uuid = "43636682-5532-722f-a3a1-e5312becddf1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==21508",
						dequeueIfLuaFalse = true,
						name = "Baleful Gaze",
						uuid = "dc64ae71-2ab7-fbad-979a-b1be8e4d5b56",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Albeleo",
			eventType = 3,
			name = "[CLL] Albeleo's Monstrosity - Baleful Gaze look away callout",
			uuid = "bdf9eed8-15a3-524d-8419-304455a5b376",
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
						actionLua = "-- capture the active ACR's real Smart DoT variables, including values that were already false\nlocal saved={vars={}}\nfor _,toggle in ipairs(TensorCore.API.TensorACR.getQuickToggles() or {}) do\n if string.match(toggle.var,\"_SmartDoT$\") and type(_G[toggle.var])==\"boolean\" then\n  saved.vars[toggle.var]=_G[toggle.var]\n end\nend\nCLLSmartDotGuard=saved\nfor var in pairs(saved.vars) do _G[var]=false end\nself.used=true",
						conditions = 
						{
							
							{
								"411b880e-88a4-f5fa-b883-87866fecc705",
								true,
							},
						},
						name = "Save and turn off Smart DoT",
						uuid = "e5deb33f-90b4-cd65-8499-7eba8e68f292",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=920 or not p.alive or not p.incombat or not p.pos or CLLSmartDotGuard then return false end\n-- Albeleo's arena is centred on (80, -392); his adds die too quickly for DoTs to pay off\nreturn p.pos.z<-355 and p.pos.z>-430",
						dequeueIfLuaFalse = true,
						name = "In combat at Albeleo, Smart DoT not yet suppressed",
						uuid = "411b880e-88a4-f5fa-b883-87866fecc705",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Albeleo",
			name = "[CLL] Albeleo - turn Smart DoT off",
			throttleTime = 1000,
			uuid = "35b44fe6-0922-6dfc-ac33-90f779800cbf",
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
						actionLua = "local saved=CLLSmartDotGuard\nif saved and saved.vars then\n for var,value in pairs(saved.vars) do _G[var]=value end\nend\nCLLSmartDotGuard=nil\nself.used=true",
						conditions = 
						{
							
							{
								"80e99fff-8adc-cdae-9d67-b756f656b2e7",
								true,
							},
						},
						name = "Restore Smart DoT",
						uuid = "b8615140-9d5e-7477-99ae-e281f04792e3",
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
						conditionLua = "local saved=CLLSmartDotGuard\nif not saved then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not p or p.localmapid~=920 or not p.alive or not p.incombat or not p.pos or p.pos.z>=-355 or p.pos.z<=-430",
						dequeueIfLuaFalse = true,
						name = "Left Albeleo, combat ended or died",
						uuid = "80e99fff-8adc-cdae-9d67-b756f656b2e7",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Albeleo",
			name = "[CLL] Albeleo - restore Smart DoT",
			throttleTime = 1000,
			uuid = "afb7fd7d-889b-44fe-8102-6a6e034ae47d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "Adrammelech",
			uuid = "e0e4e8de-b547-0092-bd64-5b29765eddff",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal r=({[20363]=6,[20368]=6,[20366]=35,[20351]=18,[20357]=18})[e.aoeID]\n-- BossMod: Thunder IV is an 18y circle, Burst II and Tornado 6y circles, Shock a 35y circle (the Aero IV donut is drawn from its cast start by its own reaction)\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(ms,e.x,e.y,e.z,r,0,false,true)",
						conditions = 
						{
							
							{
								"dd3b75c5-c516-e384-81fc-abc8f10e5f4b",
								true,
							},
							
							{
								"2cfb750d-a897-fd4d-add2-8f783993da33",
								true,
							},
						},
						name = "Draw attack",
						uuid = "b8a4d1dc-e765-5efc-b9cd-431df49f948d",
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
						uuid = "dd3b75c5-c516-e384-81fc-abc8f10e5f4b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ids={[20363]=true,[20366]=true,[20368]=true,[20351]=true,[20357]=true}\nreturn not eventArgs.friendly and ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "This Adrammelech attack",
						uuid = "2cfb750d-a897-fd4d-add2-8f783993da33",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			eventType = 18,
			name = "[CLL] Adrammelech - elemental, burst, tornado and shock draws",
			uuid = "db6f2551-c093-34c5-b2fa-35acb83b69f2",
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
						actionLua = "self.used=true\nlocal e=eventArgs\ndata.cllFire={finish=e.startTime+e.duration*1000}",
						conditions = 
						{
							
							{
								"1619da5f-8b76-ee0c-b3d8-3c32080c050b",
								true,
							},
							
							{
								"4b5bfaf7-9ef9-f926-a602-5531e6f29e6c",
								true,
							},
						},
						name = "Remember when Fire IV resolves",
						uuid = "e725abbc-017d-762a-80e1-b6f8cb12e88b",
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
						uuid = "1619da5f-8b76-ee0c-b3d8-3c32080c050b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn not eventArgs.friendly and (id==21594 or id==21596 or id==20348 or id==20554)",
						dequeueIfLuaFalse = true,
						name = "Fire IV",
						uuid = "4b5bfaf7-9ef9-f926-a602-5531e6f29e6c",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			eventType = 18,
			name = "[CLL Adrammelech] Fire IV - capture the cast end",
			uuid = "d85e883e-7508-a638-bea9-a1dd741ee872",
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
								"42881d23-11a8-51dc-bfd4-54fafab5879c",
								true,
							},
						},
						name = "Stop movement and actions",
						stopAllActions = true,
						stopCasting = true,
						uuid = "7d52dcf3-fea7-4d53-83fb-1dd47e24dec3",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local f=data.cllFire\nif not f then return end\n-- hold until Pyretic (status 960) is gone, at the earliest 1.4s after the cast, at the latest 7.5s\nCLLFireHold={releaseAt=f.finish+1400,expires=f.finish+7500}\nlocal p=TensorCore.mGetPlayer()\nif p and p.alive and p:IsMoving() then p:Stop() end\ndata.cllFire=nil\nself.used=true",
						conditions = 
						{
							
							{
								"42881d23-11a8-51dc-bfd4-54fafab5879c",
								true,
							},
						},
						name = "Own the hold",
						uuid = "918ab442-2091-60fb-9cd9-adf2e3905d3a",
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
						conditionLua = "local f=data.cllFire\nif not f then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=920 or not p.alive or not p.incombat or CLLFireHold then return false end\nlocal remaining=f.finish-Now()\nreturn remaining>=-350 and remaining<=1000",
						dequeueIfLuaFalse = true,
						name = "Fire IV about to resolve",
						uuid = "42881d23-11a8-51dc-bfd4-54fafab5879c",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			name = "[CLL Adrammelech] Fire IV - stop movement and actions (Pyretic)",
			throttleTime = 50,
			uuid = "4f611a0a-46cc-782e-a450-b96f2e0b2eb8",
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
								"eabeeedd-fd83-1cd8-a7d9-a9feb63e60f1",
								true,
							},
						},
						name = "Release owned stop",
						resumeAllActions = true,
						uuid = "cf171048-0eb5-d929-94dc-0a66dfe8d358",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "CLLFireHold=nil\nself.used=true",
						conditions = 
						{
							
							{
								"eabeeedd-fd83-1cd8-a7d9-a9feb63e60f1",
								true,
							},
						},
						name = "Release owned stop",
						uuid = "a11d7e31-e95d-bb37-b259-3f3352fe3dc1",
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
						conditionLua = "local hold=CLLFireHold\nif not hold then return false end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nreturn not p or p.localmapid~=920 or not p.alive or not p.incombat\n    or now>=hold.expires or (now>=hold.releaseAt and not TensorCore.hasBuff(p,960))",
						dequeueIfLuaFalse = true,
						name = "Release owned stop gate",
						uuid = "eabeeedd-fd83-1cd8-a7d9-a9feb63e60f1",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			name = "[CLL Adrammelech] Fire IV - release owned stop",
			throttleTime = 100,
			uuid = "e4a4d952-27da-78ac-8d07-d97c7ff9c8dc",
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
						actionLua = "self.used=true\ndata.cllKB={at=eventArgs.startTime+eventArgs.duration*1000}",
						conditions = 
						{
							
							{
								"bb4538f8-846b-3064-8217-ed698592f461",
								true,
							},
							
							{
								"447a5a20-4fbb-f43d-8d93-5ccb025bd192",
								true,
							},
						},
						name = "Remember when the knockback lands",
						uuid = "a170d77b-6a41-2689-966e-e7aabfbbaa5a",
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
						uuid = "bb4538f8-846b-3064-8217-ed698592f461",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn not eventArgs.friendly and (id==20350 or id==20556 or id==20557 or id==20356)",
						dequeueIfLuaFalse = true,
						name = "Water IV",
						uuid = "447a5a20-4fbb-f43d-8d93-5ccb025bd192",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			eventType = 18,
			name = "[CLL Adrammelech] Water IV - capture the knockback",
			uuid = "e27d873f-4ac5-1442-8c29-80d50bec3f20",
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
						actionID = 7559,
						conditions = 
						{
							
							{
								"5bb98b30-88af-aacb-a9cb-e689c6612984",
								true,
							},
							
							{
								"63e39b2c-ed5f-954a-915e-620fedaaa091",
								true,
							},
							
							{
								"5abbefc4-9baf-2ea1-83de-5001316e4398",
								true,
							},
						},
						name = "Surecast",
						uuid = "4e92caa7-49b5-69b0-a786-ee4f9ccfb140",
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
						conditionType = 14,
						jobIDList = 
						{
							24,
							25,
							27,
							28,
							33,
							35,
							40,
							42,
						},
						name = "Caster or healer",
						uuid = "5bb98b30-88af-aacb-a9cb-e689c6612984",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 0.5,
						actionID = 7559,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Surecast ready",
						uuid = "63e39b2c-ed5f-954a-915e-620fedaaa091",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k=data.cllKB\nif not k then return false end\nlocal left=k.at-Now()\nif left<-500 then data.cllKB=nil return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==920 and p.alive and left>300 and left<=3500)",
						dequeueIfLuaFalse = true,
						name = "Knockback within 3.5 s",
						uuid = "5abbefc4-9baf-2ea1-83de-5001316e4398",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			name = "[CLL Adrammelech] Auto Surecast before Water IV knockback",
			throttleTime = 100,
			uuid = "f797b9b2-3acf-d9f2-832b-b57d1939ed2a",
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
						actionID = 7548,
						conditions = 
						{
							
							{
								"b87a5fc3-e041-01d5-a447-55b8de2fa609",
								true,
							},
							
							{
								"e5379742-80e8-0fe1-9574-cf5a15e2cbec",
								true,
							},
							
							{
								"485bb9f9-3985-4db0-95c2-7acfd4db9288",
								true,
							},
						},
						name = "Arm's Length",
						uuid = "4730eaac-e30d-c2bd-9b8f-b851d8478048",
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
						conditionType = 14,
						jobIDList = 
						{
							19,
							20,
							21,
							22,
							23,
							30,
							31,
							32,
							34,
							37,
							38,
							39,
							41,
						},
						name = "Tank, melee or physical ranged",
						uuid = "b87a5fc3-e041-01d5-a447-55b8de2fa609",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 0.5,
						actionID = 7548,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Arm's Length ready",
						uuid = "e5379742-80e8-0fe1-9574-cf5a15e2cbec",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local k=data.cllKB\nif not k then return false end\nlocal left=k.at-Now()\nif left<-500 then data.cllKB=nil return false end\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==920 and p.alive and left>300 and left<=3500)",
						dequeueIfLuaFalse = true,
						name = "Knockback within 3.5 s",
						uuid = "485bb9f9-3985-4db0-95c2-7acfd4db9288",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			name = "[CLL Adrammelech] Auto Arm's Length before Water IV knockback",
			throttleTime = 100,
			uuid = "02ec31cc-7175-c9b1-8e4e-fc932f56cbf1",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal c=TensorCore.mGetEntity(e.entityID)\nif not c or not c.pos or not e.channelTimeMax or e.channelTimeMax<=0 then return end\n-- Six helpers cast Warped Light together; each dash runs from its own helper to where the next one stands (the last one to the Shock helper).\nlocal w=data.cllWarp\nif not w or Now()-w.at>20000 then w={at=Now(),pts={},drawn={}} data.cllWarp=w end\nw.pts[e.spellID]={x=c.pos.x,y=c.pos.y,z=c.pos.z,ms=math.floor(e.channelTimeMax*1000)}\nlocal order={20365,20558,20559,20560,20561,20562,20366}\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nfor i=1,6 do\n local a,b=w.pts[order[i]],w.pts[order[i+1]]\n if a and b and not w.drawn[i] then\n  w.drawn[i]=true\n  local dx,dz=b.x-a.x,b.z-a.z\n  local len=math.sqrt(dx*dx+dz*dz)\n  -- show each dash for the last 2.5s before it lands\n  local delay=math.max(0,a.ms-2500)\n  drawer:addTimedRect(a.ms-delay,a.x,a.y,a.z,len,3,math.atan2(dx,dz),delay,false,true)\n end\nend",
						conditions = 
						{
							
							{
								"342f4fda-4e56-dee9-9c1c-f8673a920459",
								true,
							},
							
							{
								"2d83fe24-1fe4-656e-aa6b-5472ee718a45",
								true,
							},
						},
						name = "Draw each dash between helper positions",
						uuid = "3a94a80b-7853-7ac5-bb5a-356d872aedf5",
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
						uuid = "342f4fda-4e56-dee9-9c1c-f8673a920459",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.spellID\nreturn eventArgs.entityContentID==9442 and (id==20365 or id==20366 or (id>=20558 and id<=20562))",
						dequeueIfLuaFalse = true,
						name = "Warped Light helper or Shock",
						uuid = "2d83fe24-1fe4-656e-aa6b-5472ee718a45",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			eventType = 3,
			name = "[CLL Adrammelech] Warped Light - charge chain",
			uuid = "3e16a336-c264-b4d8-a79b-59931bfec0a0",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor((e.channelTimeMax or 0)*1000)\nif ms<=0 then return end\nlocal id=e.spellID\nlocal element,text\nif id==20350 or id==20556 or id==20557 or id==20356 or id==21464 then element,text='water','Water: knockback'\nelseif id==21594 or id==21596 or id==20348 or id==20554 then element,text='fire','Fire: stand still after the cast (Pyretic)'\nelseif id==21595 or id==21597 or id==20555 or id==20349 then element,text='blizzard','Blizzard: deep freeze'\nelseif id==20352 or id==20358 then element,text='aero','Aero: stay inside the donut hole'\nelse element,text='thunder','Thunder: get out of the circle' end\n-- Aero IV is a 15-30 donut around the caster (BossMod); drawn from the cast start\nif element=='aero' then\n local c=TensorCore.mGetEntity(e.entityID)\n if c and c.pos then TensorCore.getStaticDrawer(0x603333FF,2):addTimedDonut(ms,c.pos.x,c.pos.y,c.pos.z,15,30,0,false,true) end\nend\n-- several helpers cast the same element together: call it out once\nlocal seen=data.cllAdraCall or {}\ndata.cllAdraCall=seen\nlocal now=Now()\nif seen[element] and now-seen[element]<1500 then return end\nseen[element]=now\nTensorCore.addAlertText(ms,text,1,2,true,75)",
						conditions = 
						{
							
							{
								"af12e653-e83e-fa19-baa5-3f1554d5be2b",
								true,
							},
							
							{
								"4781bedf-da45-30e8-8841-64b6cfd112b4",
								true,
							},
						},
						name = "Draw the Aero donut and call out the element",
						uuid = "ff00f2ac-06ff-3eb3-bfe8-3c086790d272",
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
						uuid = "af12e653-e83e-fa19-baa5-3f1554d5be2b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.entityContentID~=9442 then return false end\nlocal id=eventArgs.spellID\nreturn id==20350 or id==20556 or id==20557 or id==20356 or id==21464 or id==21594 or id==21596 or id==20348 or id==20554 or id==21595 or id==21597 or id==20555 or id==20349 or id==20352 or id==20358 or id==20351 or id==20357",
						dequeueIfLuaFalse = true,
						name = "An Adrammelech element cast",
						uuid = "4781bedf-da45-30e8-8841-64b6cfd112b4",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Adrammelech",
			eventType = 3,
			name = "[CLL Adrammelech] Elemental IV - Aero donut and callouts",
			uuid = "44ee632b-72c9-2997-92c2-4b6ae1afea9e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "Utility",
			uuid = "5c2c3b87-564e-bca4-8979-4d59bd3aaa1f",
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
						actionLua = "local blacklist=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal wanted={[20942]=\"False Thunder\",[20943]=\"False Thunder\",[21444]=\"Lightning Shower\",[21445]=\"Lightning Shower\",[20374]=\"Holy IV\",[20352]=\"Aero IV\",[20358]=\"Aero IV\",[20350]=\"Water IV\",[20556]=\"Water IV\",[20557]=\"Water IV\",[20356]=\"Water IV\",[21464]=\"Water IV\",[20348]=\"Fire IV\",[20554]=\"Fire IV\",[21594]=\"Fire IV\",[21596]=\"Fire IV\",[20858]=\"Molting Plumage\",[20856]=\"Frigid Pulse\",[20880]=\"Flutter\",[20854]=\"Pentagust\",[20855]=\"Pentagust\",[20847]=\"Winds' Peak\",[20848]=\"Winds' Peak\"}\nfor id,label in pairs(wanted) do\n blacklist[id]={label=label,source=\"Bozja Reactions\"}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d5e29e77-5cec-15b6-bea1-9529ad6a600b",
								true,
							},
							
							{
								"6c631d39-404d-fa85-b9e9-7ff8398ec124",
								true,
							},
						},
						name = "Apply CLL blacklist",
						uuid = "825f9aa7-a8aa-f47b-970d-dee446f61d4a",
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
						uuid = "d5e29e77-5cec-15b6-bea1-9529ad6a600b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal wanted={[20942]=\"False Thunder\",[20943]=\"False Thunder\",[21444]=\"Lightning Shower\",[21445]=\"Lightning Shower\",[20374]=\"Holy IV\",[20352]=\"Aero IV\",[20358]=\"Aero IV\",[20350]=\"Water IV\",[20556]=\"Water IV\",[20557]=\"Water IV\",[20356]=\"Water IV\",[21464]=\"Water IV\",[20348]=\"Fire IV\",[20554]=\"Fire IV\",[21594]=\"Fire IV\",[21596]=\"Fire IV\",[20858]=\"Molting Plumage\",[20856]=\"Frigid Pulse\",[20880]=\"Flutter\",[20854]=\"Pentagust\",[20855]=\"Pentagust\",[20847]=\"Winds' Peak\",[20848]=\"Winds' Peak\"}\nfor id,label in pairs(wanted) do\n local entry=MoogleTelegraphs.Settings.aoeIDUserBlacklist[id]\n if not entry or entry.label~=label or entry.source~=\"Bozja Reactions\" then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "6c631d39-404d-fa85-b9e9-7ff8398ec124",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Utility",
			name = "[Utility] CLL Moogle Telegraphs blacklist",
			throttleTime = 5000,
			timeout = 1,
			uuid = "6a00bf02-23e6-9953-9244-feb2f90a8163",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\n-- Adrammelech's Arcane Spheres: no ACR (Reaper, Bard, Black Mage, Samurai and the rest) should DoT or Smart DoT them\nlocal contentID = 9451\nlocal label = \"[CLL] Arcane Sphere\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 920 and player.pos ~= nil and player.pos.z < -100\nlocal state = CLLArcaneSphereDoT\n\n-- Restore the previous entry on leaving the raid or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    CLLArcaneSphereDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- recorded before the attempt so an unsupported ACR is not retried every update\n    CLLArcaneSphereDoT = { job = player.job }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            CLLArcaneSphereDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"71c376da-44d8-36a2-a98b-7a067d56f5dd",
								true,
							},
						},
						name = "Apply or restore the Arcane Sphere DoT blacklist",
						uuid = "d88d8a54-dde7-0b77-b51a-be57a6a18632",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal eligible = player.localmapid == 920 and player.pos ~= nil and player.pos.z < -100\nlocal state = CLLArcaneSphereDoT\nif state then return not eligible or state.job ~= player.job end\nreturn eligible",
						dequeueIfLuaFalse = true,
						name = "Setup or cleanup is due",
						uuid = "71c376da-44d8-36a2-a98b-7a067d56f5dd",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Utility",
			name = "[CLL] Arcane Sphere - DoT blacklist",
			throttleTime = 500,
			uuid = "6bbcfaa3-4836-ad4f-9296-1e406077b74d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Castrum Lacus Litore",
			name = "Dawon",
			uuid = "edd1bbdd-e24b-ead9-820d-7585305ecea1",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal c=TensorCore.mGetEntity(e.entityID)\nif not c or not c.pos then return end\nlocal ms=math.floor((e.channelTimeMax or 0)*1000)\nif ms<=0 then return end\n-- BossMod's Frigid Pulse: a 12-60 donut around the caster (the cast is 4.7s in your log)\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedDonut(ms,c.pos.x,c.pos.y,c.pos.z,12,60,0,false,true)",
						conditions = 
						{
							
							{
								"8091e360-87d8-cdbc-b5b4-fab3da1f3e0a",
								true,
							},
							
							{
								"c84abf35-4f63-6eb4-bf0e-ca428e87722d",
								true,
							},
						},
						name = "Draw the 12-60 donut around Dawon",
						uuid = "919bef4e-cc74-5610-be66-4005e518329e",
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
						uuid = "8091e360-87d8-cdbc-b5b4-fab3da1f3e0a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==20856 and eventArgs.entityContentID==9452",
						dequeueIfLuaFalse = true,
						name = "Frigid Pulse",
						uuid = "c84abf35-4f63-6eb4-bf0e-ca428e87722d",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Dawon",
			eventType = 3,
			name = "[CLL] Dawon - Frigid Pulse donut from cast start",
			uuid = "91a9ece5-1c31-0816-94ec-fbbec061166a",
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
						actionLua = "self.used=true\nlocal pl=TensorCore.mGetEntity(eventArgs.entityID)\nif not pl or not pl.pos then return end\nlocal crows=TensorCore.entityList('contentid=9513')\nlocal x,y,z=pl.pos.x,pl.pos.y,pl.pos.z\nlocal dest\nif crows then\n for _,c in pairs(crows) do\n  if c.pos then\n   local h=c.pos.h\n   local fx,fz=math.sin(h),math.cos(h)\n   local dx,dz=pl.pos.x-c.pos.x,pl.pos.z-c.pos.z\n   local along=dx*fx+dz*fz\n   local lat=math.abs(dx*fz-dz*fx)\n   -- Flutter knocks everything in a 28-wide lane in front of the crow 28y (2 squares) along its facing\n   if along>0 and lat<=14 then\n    local nx,nz=pl.pos.x+28*fx,pl.pos.z+28*fz\n    -- the plume grid is 59-101 x -834 to -792; a push off the grid is not the one that moved it\n    if math.abs(nx-80)<=24 and math.abs(nz+813)<=24 then dest={x=nx,z=nz} break end\n   end\n  end\n end\nend\nif dest then x,z=dest.x,dest.z end\nlocal d=TensorCore.getStaticDrawer(0x603333FF,2)\n-- the plumes go off about 10.4s after they appear (Explosion/Burn land at 116.8s in the log)\nif eventArgs.entityContentID==9453 then\n d:addTimedDonut(10300,x,y,z,3,12,0,false,true)\nelse\n d:addTimedCircle(10300,x,y,z,10,0,false,true)\nend",
						conditions = 
						{
							
							{
								"7c2b9b98-cafc-b163-a4aa-14372d4e2028",
								true,
							},
							
							{
								"7b99422d-1485-346a-bf71-42d81c30a70a",
								true,
							},
						},
						name = "Draw where the plume will be after Flutter",
						uuid = "fa791c82-676e-293d-a379-1ab881536596",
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
						uuid = "7c2b9b98-cafc-b163-a4aa-14372d4e2028",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==9453 or eventArgs.entityContentID==9454",
						dequeueIfLuaFalse = true,
						name = "Verdant or Scarlet Plume",
						uuid = "7b99422d-1485-346a-bf71-42d81c30a70a",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Dawon",
			eventType = 5,
			name = "[CLL] Dawon - plume areas after the Flutter knockback",
			uuid = "fb0c0e43-0cfd-fdd7-9b3c-7fd294d655d6",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\nlocal ms=math.floor((eventArgs.channelTimeMax or 0)*1000)\nif ms<=0 then return end\n-- BossMod: range 50, 10 degree half angle (20 degrees full), from each clone's facing\nTensorCore.getStaticDrawer(0x603333FF,2):addTimedCone(ms,e.pos.x,e.pos.y,e.pos.z,50,math.rad(20),e.pos.h,0,false,true)",
						conditions = 
						{
							
							{
								"ae202279-83e7-3394-956b-c8393fdc6207",
								true,
							},
							
							{
								"1f1d7bfc-b960-88d2-a2de-85856d523573",
								true,
							},
						},
						name = "Draw the 20 degree cone",
						uuid = "798f4a29-fe70-eb3f-a13f-efd91cd906e2",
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
						uuid = "ae202279-83e7-3394-956b-c8393fdc6207",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==20855 and eventArgs.entityContentID==9452",
						dequeueIfLuaFalse = true,
						name = "Pentagust clone",
						uuid = "1f1d7bfc-b960-88d2-a2de-85856d523573",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Dawon",
			eventType = 3,
			name = "[CLL] Dawon - Pentagust cones from cast start",
			uuid = "ae2815c5-32da-8a08-aea5-d3d5ca447828",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal en=TensorCore.mGetEntity(e.entityID)\nif not en or not en.pos then return end\nlocal now=Now()\nlocal o=data.cllObey\n-- the log: a3=1024 when the marks appear (a2 is 2048,4096,8192,16384 in Dawon's order), a3=8 when Dawon is about to go to that mark; content ID 2011197 = donut (Frigid Pulse), 2011198 = cross (Fervid Pulse)\nif e.a3==1024 then\n if not o or now-o.t0>20000 then\n  local dp\n  for _,b in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=9452}) or {}) do if b.pos then dp=b.pos break end end\n  o={t0=now,marks={},prev=dp and {x=dp.x,z=dp.z},told=false}\n  data.cllObey=o\n end\n o.marks[e.entityID]={x=en.pos.x,y=en.pos.y,z=en.pos.z,cross=e.entityContentID==2011198,a2=e.a2}\nelseif e.a3==8 and o and o.marks[e.entityID] then\n local m=o.marks[e.entityID]\n local hd=0\n if o.prev then hd=math.atan2(m.x-o.prev.x,m.z-o.prev.z) end\n m.head=hd\n m.untilT=now+4500\n o.prev={x=m.x,z=m.z}\nend",
						conditions = 
						{
							
							{
								"a40a5c2f-e87f-afb6-ab37-550985062784",
								true,
							},
							
							{
								"acc75d13-8244-c9a7-9f68-b290fd7a8233",
								true,
							},
						},
						name = "Record the marks, activate each as Dawon reaches it",
						uuid = "1765b518-ce84-2d80-8d44-26bd31223b0b",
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
						uuid = "a40a5c2f-e87f-afb6-ab37-550985062784",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==2011197 or eventArgs.entityContentID==2011198",
						dequeueIfLuaFalse = true,
						name = "Obey mark object",
						uuid = "acc75d13-8244-c9a7-9f68-b290fd7a8233",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Dawon",
			eventType = 19,
			name = "[CLL] Dawon - Obey marks and order",
			uuid = "5e67f5a9-8957-2ebe-9325-f794ad108c38",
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
						actionLua = "self.used=true\nlocal o=data.cllObey\nif not o then return end\nlocal now=Now()\nif now-o.t0>60000 then data.cllObey=nil return end\nif not o.told and now-o.t0>600 then\n local list={}\n for _,m in pairs(o.marks) do list[#list+1]=m end\n table.sort(list,function(a,b) return a.a2<b.a2 end)\n if #list>0 then\n  local s={}\n  for _,m in ipairs(list) do s[#s+1]=m.cross and 'Cross' or 'Donut' end\n  TensorCore.addAlertText(15000,'Obey: '..table.concat(s,' > '),1,2,true,75)\n end\n o.told=true\nend\nlocal d=TensorCore.getStaticDrawer(0x603333FF,2)\nfor _,m in pairs(o.marks) do\n if m.untilT and now<m.untilT then\n  if m.cross then\n   for i=0,3 do d:addRect(m.x,m.y,m.z,60,14,m.head+i*math.pi/2,false) end\n  else\n   d:addDonut(m.x,m.y,m.z,12,60,false)\n  end\n end\nend",
						conditions = 
						{
							
							{
								"10afba0f-2e4f-9370-bd18-4da582e66d40",
								true,
							},
							
							{
								"6f4bc662-053a-33db-aeaa-a80ca9f032ee",
								true,
							},
						},
						name = "Callout the order, draw the active mark",
						uuid = "09911908-ba07-72f0-a1a1-5e2946fc0caa",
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
						uuid = "10afba0f-2e4f-9370-bd18-4da582e66d40",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not not data.cllObey",
						dequeueIfLuaFalse = true,
						name = "Obey plan active",
						uuid = "6f4bc662-053a-33db-aeaa-a80ca9f032ee",
						version = 3,
					},
				},
			},
			displayPath = "Castrum Lacus Litore/Dawon",
			eventType = 12,
			name = "[CLL] Dawon - Obey draw next mark",
			uuid = "ec7bf381-0fa8-3059-948a-b52129586a06",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl