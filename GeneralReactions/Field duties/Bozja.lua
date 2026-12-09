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
	inheritedProfiles = 
	{
	},
}



return tbl