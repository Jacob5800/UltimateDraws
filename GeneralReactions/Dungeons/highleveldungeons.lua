local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Shared dungeon controls",
			uuid = "63768d22-553b-34e4-94af-8e238657a7a6",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Reuses dungeon lol's all-job CD pooling and owned restoration.\nif not DungeonProfilePooling then\n    local pooling = { held = {}, lateHP = 8 }\n    local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\DungeonAutoSim.Shared.lua]]\n    if FileExists(path) then\n        local saved = FileLoad(path)\n        if type(saved) == \"table\" and type(saved.lateHP) == \"number\" then\n            pooling.lateHP = math.max(0, math.min(20, saved.lateHP))\n        end\n    end\n    function pooling.release()\n        for variable, prior in pairs(pooling.held) do\n            if _G[variable] == false then _G[variable] = prior end\n        end\n        pooling.held = {}\n        pooling.variables = nil\n        if pooling.apexHeld and ACR_TensorRequiem4_Apex == false then\n            ACR_TensorRequiem4_Apex = true\n        end\n        pooling.apexHeld = nil\n        if pooling.smartDotHeld and ACR_TensorRequiem4_SmartDoT == false then\n            ACR_TensorRequiem4_SmartDoT = true\n        end\n        pooling.smartDotHeld = nil\n        pooling.active = false\n        pooling.reason=nil;pooling.status=nil\n    end\n    pooling.maps = {\n        [1164] = {config=\"LunarSubterraneAutoSimConfig\", state=\"lunar_subterrane_autosim\", flag=\"lunar_final_trash\", level=90, bosses={[12500]=true,[12484]=true,[12584]=true}},\n        [189] = {config=\"AmdaporHardAutoSimConfig\", state=\"amdaporhard_autosim\", flag=\"amdaporhard_final_trash\", level=50, bosses={[3272]=true,[3274]=true,[3275]=true}},\n        [1174] = {config=\"GhimlytAutoSimConfig\", state=\"ghimlyt_autosim\", flag=\"ghimlyt_final_trash\", level=70, bosses={[7855]=true,[7856]=true,[7857]=true,[7858]=true}},\n        [1126] = {config=\"AetherfontAutoSimConfig\", state=\"aetherfont_autosim\", flag=\"aetherfont_final_trash\", level=90, bosses={[12336]=true,[12337]=true,[12334]=true}}\n    }\n    DungeonProfilePooling = pooling\nend\nlocal mode = \"high\"\nlocal pooling = DungeonProfilePooling\nif not pooling.maps[1043] then pooling.maps[1043]={config=\"CastrumMeridianumAutoSimConfig\",state=\"castrummeridianum_autosim\",flag=\"castrummeridianum_final_trash\",level=50,bosses={[557]=true,[2116]=true,[2118]=true}} end\nlocal player = TensorCore.mGetPlayer()\nif not player then pooling.release(); self.used = true; return end\nif pooling.job ~= player.job then\n    pooling.release()\n    pooling.job = player.job\nend\nlocal spec = mode == \"high\" and pooling.maps[player.localmapid]\nlocal config = spec and _G[spec.config]\nlocal state = spec and data[spec.state]\nlocal bosses = spec and spec.bosses\nlocal finalDetected = spec and data[spec.flag]\nlocal level = spec and math.min(player.level, spec.level) or player.level\nlocal levelling = LevellingDungeons\nif mode == \"levelling\" and levelling and levelling.definitions[player.localmapid] then\n    local definition = levelling.definitions[player.localmapid]\n    config = levelling.settings\n    state = data.levelling_dungeons\n    bosses = definition.bosses\n    finalDetected = state and state.pool ~= nil\n    level = math.min(player.level, definition.sync)\nend\nlocal target = TensorCore.mGetTarget()\nlocal enabled = config and (config.enabled == true or config.autoSim == true)\nlocal valid = enabled and player.incombat and player.alive and bosses ~= nil\nlocal boss = valid and target and bosses[target.contentid] and target.alive and target.attackable and target.incombat\nlocal activeBoss = state and (state.activeBoss or state.boss)\nlocal final = valid and config.poolFinal and finalDetected and (not activeBoss or activeBoss == 0) and not boss\nif DungeonAutoSimShared then pooling.lateHP = DungeonAutoSimShared.lateHP end\nlocal bardTrash = valid and player.job == 23 and not boss and (not activeBoss or activeBoss == 0)\n    and target and target.alive and target.attackable and target.incombat and not bosses[target.contentid]\nif bardTrash and ACR_TensorRequiem4_SmartDoT == true then\n    pooling.smartDotHeld = true\n    ACR_TensorRequiem4_SmartDoT = false\nelseif not bardTrash and pooling.smartDotHeld then\n    if ACR_TensorRequiem4_SmartDoT == false then ACR_TensorRequiem4_SmartDoT = true end\n    pooling.smartDotHeld = nil\nend\nlocal finalBosses={[1164]={[12584]=true},[1292]={[13974]=true},[1204]={[12763]=true},[1242]={[13610]=true},[1199]={[12729]=true},[1266]={[13749]=true},[1345]={[14758]=true},[1314]={[14288]=true},[1203]={[12709]=true},[189]={[3275]=true},[1174]={[7857]=true,[7858]=true},[1043]={[2118]=true},[1126]={[12334]=true},[969]={[10285]=true},[1037]={[73]=true},[1167]={[12711]=true},[1193]={[12705]=true},[1194]={[12728]=true},[1198]={[12752]=true},[1208]={[12695]=true},[974]={[10399]=true},[822]={[8262]=true},[1065]={[3458]=true},[1038]={[101]=true},[1245]={[1197]=true},[1039]={[444]=true},[1040]={[422]=true},[1041]={[1279]=true},[1267]={[1570]=true},[1303]={[1590]=true},[1042]={[1680]=true},[1330]={[1396]=true},[1331]={[1532]=true}}\nlocal isFinalBoss=target and finalBosses[player.localmapid] and finalBosses[player.localmapid][target.contentid] == true\nlocal engagedBoss=state and (state.activeBoss or state.boss)\nif finalBosses[player.localmapid] and engagedBoss and finalBosses[player.localmapid][engagedBoss] then isFinalBoss=true end\nif isFinalBoss then final=false;pooling.releaseReason=\"final boss engaged\";pooling.release() end\nlocal late = not isFinalBoss and valid and target and target.alive and target.attackable and target.incombat and target.hp and target.hp.max > 0 and target.hp.percent > 0 and target.hp.percent <= pooling.lateHP\nlocal gathering=DungeonPullGather.update(player,valid,boss or (activeBoss and activeBoss~=0),bosses or{})\nDungeonPullGather.bard(player,gathering,final or late)\nif final or late or gathering then\n    if not pooling.variables then\n        pooling.variables = {}\n        for _, option in pairs(TensorCore.API.TensorACR.getQuickToggles() or {}) do\n            if option.var and option.var:match(\"_CD$\") and type(_G[option.var]) == \"boolean\" then\n                pooling.variables[#pooling.variables + 1] = option.var\n            end\n        end\n    end\n    for _, variable in ipairs(pooling.variables) do\n        if gathering and not final and not late and player.job==23 then\n            if pooling.held[variable]~=nil then if _G[variable]==false then _G[variable]=pooling.held[variable]end;pooling.held[variable]=nil end\n        else\n            if pooling.held[variable]==nil then pooling.held[variable]=_G[variable]end\n            _G[variable]=false\n        end\n    end\n    local api = TensorCore.API.TensorACR\n    local untilMs=Now()+(gathering and not final and not late and 450 or 750)\n    if player.job == 23 then\n        if level>=50 then DungeonPullGather.lease(118,untilMs)end\n        local accepted=level>=90 and DungeonPullGather.lease(25785,untilMs)or false\n        local key = tostring(target and target.id)..\":\"..tostring(final)..\":\"..tostring(late)..\":\"..tostring(accepted)\n        if pooling.radiantTrace ~= key then\n            d(\"[Dungeon pooling] Radiant Finale hold accepted=\"..tostring(accepted)..\" target=\"..tostring(target and target.contentid)..\" HP=\"..tostring(target and target.hp and target.hp.percent)..\" threshold=\"..tostring(pooling.lateHP)..\" final=\"..tostring(final)..\" lowHP=\"..tostring(late))\n            pooling.radiantTrace = key\n        end\n    elseif player.job == 25 then\n        if level >= 52 then api.holdActionUntil(3573, untilMs) end\n        if level >= 30 then api.holdActionUntil(158, untilMs) end\n    end\n    local lastApex=false\n    if final and (player.job == 23 or player.job == 25) then\n        local count, healthy = 0, false\n        local range = player.job == 25 and 35 or 30\n        local height = player.job == 25 and 10 or 8\n        TensorCore.forEachEntity(\"alive,targetable,attackable\", function(id)\n            local enemy = TensorCore.mGetEntity(id)\n            if enemy and enemy.incombat and not bosses[enemy.contentid] and enemy.pos then\n                local dx, dz = enemy.pos.x-player.pos.x, enemy.pos.z-player.pos.z\n                if dx*dx+dz*dz <= range*range and math.abs(enemy.pos.y-player.pos.y) <= height then\n                    count = count + 1\n                    if not enemy.hp or not enemy.hp.percent or enemy.hp.percent > 8 then healthy = true end\n                end\n            end\n            return count < 4\n        end)\n        if player.job == 25 and level >= 66 and count >= 1 and count <= 3 then\n            api.holdActionUntil(7421, untilMs)\n        end\n        lastApex=player.job==23 and level>=80 and count>=1 and count<=2 and not healthy\n    end\n    pooling.lastApex=lastApex\n    pooling.reason=final and \"Holding offensive cooldowns for the next boss\" or late and \"Holding new offensive cooldowns near boss death\" or \"Gathering pull\"\n    pooling.status=pooling.reason\n    pooling.active = true\nelseif pooling.active then\n    pooling.release()\nend\nlocal lastApex=final and pooling.lastApex==true\nlocal gatherApex=DungeonPullGather.gatherApex(player,gathering)\nif (lastApex or gatherApex)and (ACR_TensorRequiem4_Apex==true or pooling.apexHeld)then\n pooling.apexHeld=true;ACR_TensorRequiem4_Apex=false\nelseif pooling.apexHeld then\n if ACR_TensorRequiem4_Apex==false then ACR_TensorRequiem4_Apex=true end\n pooling.apexHeld=nil\nend\nDungeonPullGather.dotHold(player,valid,target,bosses or{},boss or(activeBoss and activeBoss~=0),level)\nDungeonPullGather.observeBoss(player,valid and (boss or(activeBoss and activeBoss~=0)),final or late,pooling.held)\nself.used = true\n",
						conditions = 
						{
							
							{
								"32720bc2-71e9-0f3b-b51b-c184e17aae83",
								true,
							},
						},
						name = "[Dungeon pooling] All-job final trash and boss holds",
						uuid = "d298478d-215e-1353-9a40-9fbd0bcd91fd",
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
						conditionLua = "local H,D=DungeonProfilePooling,DungeonPullGather\n-- anything owned that must be renewed or restored\nif D and D.dotActive then return true end\nif H and (H.active or H.apexHeld or H.smartDotHeld) then return true end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.incombat or not p.alive then return not not (D and D.pull) end\nlocal maps={[1043]={\"CastrumMeridianumAutoSimConfig\",\"castrummeridianum_autosim\",\"castrummeridianum_final_trash\",{[557]=true,[2116]=true,[2118]=true}},[1164]={\"LunarSubterraneAutoSimConfig\",\"lunar_subterrane_autosim\",\"lunar_final_trash\",{[12500]=true,[12484]=true,[12584]=true}},[189]={\"AmdaporHardAutoSimConfig\",\"amdaporhard_autosim\",\"amdaporhard_final_trash\",{[3272]=true,[3274]=true,[3275]=true}},[1174]={\"GhimlytAutoSimConfig\",\"ghimlyt_autosim\",\"ghimlyt_final_trash\",{[7855]=true,[7856]=true,[7857]=true,[7858]=true}},[1126]={\"AetherfontAutoSimConfig\",\"aetherfont_autosim\",\"aetherfont_final_trash\",{[12336]=true,[12337]=true,[12334]=true}}}\nlocal m=maps[p.localmapid]\nlocal config=m and _G[m[1]]\nlocal state=m and data[m[2]]\nlocal final=m and data[m[3]]\nlocal bosses=m and m[4]\nif not config or not (config.enabled==true or config.autoSim==true) or not bosses then return not not (D and D.pull) end\n-- helpers not installed yet\nif not H or not D or D.version~=2026121301 then return true end\nlocal t=TensorCore.mGetTarget()\nlocal live=not not (t and t.alive and t.attackable and t.incombat)\nlocal boss=live and bosses[t.contentid]\nlocal engaged=state and (state.activeBoss or state.boss)\nlocal bossFight=not not (boss or (engaged and engaged~=0))\nif bossFight then\n    if D.pull then return true end\nelseif D.config.enabled then\n    if not D.pull or not D.pull.released or D.pull.map~=p.localmapid then return true end\n    -- a changed or lost tank starts a new gather\n    local tank\n    for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true) or {}) do\n        if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n            if not tank or e.id<tank.id then tank=e end\n        end\n    end\n    if not tank or tank.id~=D.pull.tank then return true end\nelseif D.pull then return true end\n-- final trash hold\nif config.poolFinal and final and not bossFight then return true end\n-- low-HP hold (final bosses are exempt)\nlocal finals={[12584]=true,[13974]=true,[12763]=true,[13610]=true,[12729]=true,[13749]=true,[14758]=true,[14288]=true,[12709]=true,[3275]=true,[7857]=true,[7858]=true,[2118]=true,[12334]=true,[10285]=true,[73]=true,[12711]=true,[12705]=true,[12728]=true,[12752]=true,[12695]=true,[10399]=true,[8262]=true,[3458]=true,[101]=true,[1197]=true,[444]=true,[422]=true,[1279]=true,[1570]=true,[1590]=true,[1680]=true,[1396]=true,[1532]=true}\nlocal finalBoss=(t and finals[t.contentid]) or (engaged and finals[engaged])\nif not finalBoss and live and t.hp and t.hp.percent>0 and t.hp.percent<=(H.lateHP or 8) then return true end\nif p.job==23 and live and not boss then\n    if not bossFight and ACR_TensorRequiem4_SmartDoT==true then return true end\n    if D.config.brdDotHP>0 and not bossFight and t.targetable and t.hp and t.hp.percent>0 and t.hp.percent<D.config.brdDotHP then return true end\nend\n-- Bard boss-buff diagnostics log every 5 seconds\nif p.job==23 and bossFight and D.config.diagnostics and (not D.bossLogAt or Now()-D.bossLogAt>=5000) then return true end\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Supported duty and pooling work",
						uuid = "32720bc2-71e9-0f3b-b51b-c184e17aae83",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon pooling] All-job final trash and boss holds",
			throttleTime = 250,
			timeout = 2,
			uuid = "2a99ec77-ec57-56ae-94c9-a1fd374b368e",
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
						actionLua = "if DungeonPullGather then DungeonPullGather.reset()end\nif DungeonProfilePooling then DungeonProfilePooling.release() end\nself.used=true",
						conditions = 
						{
							
							{
								"d7f68b96-8191-0b56-aaa7-e5a1111648c2",
								true,
							},
						},
						name = "[Dungeon pooling] Restore owned settings on Wipe",
						uuid = "dfcb93fb-f522-626e-a3cf-c8af55e2bc60",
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
						conditionLua = "return DungeonProfilePooling ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "d7f68b96-8191-0b56-aaa7-e5a1111648c2",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 9,
			name = "[Dungeon pooling] Restore owned settings on Wipe",
			timeout = 2,
			uuid = "21376313-f081-1531-884a-b0a7f4e50536",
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
						actionLua = "if DungeonPullGather then DungeonPullGather.reset()end\nif DungeonProfilePooling then DungeonProfilePooling.release() end\nself.used=true",
						conditions = 
						{
							
							{
								"ce279def-f76a-8d80-acc6-bdb5f19ba8ef",
								true,
							},
						},
						name = "[Dungeon pooling] Restore owned settings on MapChange",
						uuid = "fc16b228-ffe0-9f10-8f40-159d70129f5d",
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
						conditionLua = "return DungeonProfilePooling ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "ce279def-f76a-8d80-acc6-bdb5f19ba8ef",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 11,
			name = "[Dungeon pooling] Restore owned settings on MapChange",
			timeout = 2,
			uuid = "b79398a3-df7f-a01b-9cdb-69ae85389fe5",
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
						actionLua = "if DungeonPullGather then DungeonPullGather.reset()end\nif DungeonProfilePooling then DungeonProfilePooling.release() end\nself.used=true",
						conditions = 
						{
							
							{
								"746f6771-391e-be17-8872-1e2bcc4c3831",
								true,
							},
						},
						name = "[Dungeon pooling] Restore owned settings on Death",
						uuid = "af4d54dc-7188-e1ce-a57c-517f21448fea",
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
						conditionLua = "return DungeonProfilePooling ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "746f6771-391e-be17-8872-1e2bcc4c3831",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 10,
			name = "[Dungeon pooling] Restore owned settings on Death",
			timeout = 2,
			uuid = "d904c8c7-b2d9-7d62-ac5e-11fd9363aee2",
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
						actionLua = "local pooling = DungeonProfilePooling\nif not pooling then self.used=true;return end\nlocal player=TensorCore.mGetPlayer()\nif not player or not pooling.maps[player.localmapid] then self.used=true;return end\nlocal visible=GUI:Begin(\"Dungeon cooldown pooling\",true)\nif visible then\n    local value,changed=GUI:SliderFloat(\"Hold cooldowns below boss HP %\",pooling.lateHP,0,20)\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Save offensive cooldowns for the next encounter. Zero disables the near-death hold. Final-pack holds use each dungeon's setting.\") end\n    if changed then\n        pooling.lateHP=value\n        if DungeonAutoSimShared then DungeonAutoSimShared.lateHP=value end\n        local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n        if not FolderExists(folder) then FolderCreate(folder) end\n        local path=folder..[[DungeonAutoSim.Shared.lua]]\n        local saved=FileExists(path) and FileLoad(path) or {}\n        if type(saved)~=\"table\" then saved={} end\n        saved.lateHP=value\n        FileSave(path,saved)\n    end\nend\nGUI:End()\nself.used=true",
						conditions = 
						{
							
							{
								"11f9d90e-2c8d-9b26-b762-c5d1d57b50d6",
								true,
							},
						},
						name = "[Dungeon pooling] Shared boss HP threshold",
						uuid = "10143ba6-fc7f-face-a623-527629f8611f",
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
						conditionLua = "local pooling=DungeonProfilePooling\nlocal p=TensorCore.mGetPlayer()\nreturn not not (pooling and p and pooling.maps[p.localmapid])",
						name = "Supported dungeon",
						uuid = "11f9d90e-2c8d-9b26-b762-c5d1d57b50d6",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 13,
			name = "[Dungeon pooling] Shared boss HP threshold",
			timeout = 2,
			uuid = "91f39f95-3d9c-f717-a73f-4bf768fc7c04",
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
						actionLua = "DungeonHoldDisplays=DungeonHoldDisplays or {}\nif not DungeonHoldDisplays[\"highleveldungeons\"] then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[highleveldungeons.Safety.lua]]\n local c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n local changed=false\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true;changed=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true;changed=true end\n if changed then\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n c.path=path;DungeonHoldDisplays[\"highleveldungeons\"]=c\nend\nlocal p=TensorCore.mGetPlayer()\nlocal h=DungeonProfilePooling\nif not h then self.used=true;return end\nif not h.restoreAuditVersion then\n local original=h.release\n h.release=function()\n  local expected={}\n  for var,old in pairs(h.held) do if _G[var]==false then expected[var]=old end end\n  if h.apexHeld and ACR_TensorRequiem4_Apex==false then expected.ACR_TensorRequiem4_Apex=true end\n  if h.smartDotHeld and ACR_TensorRequiem4_SmartDoT==false then expected.ACR_TensorRequiem4_SmartDoT=true end\n  original()\n  local count,failed=0,0\n  for var,old in pairs(expected) do\n   count=count+1\n   if _G[var]~=old then failed=failed+1;d(\"[Dungeon restoration] VERIFY FAILED variable=\"..var) end\n  end\n  if count>0 then d(\"[Dungeon restoration] reason=\"..tostring(h.releaseReason or \"hold ended\")..\" restored=\"..count..\" failed=\"..failed) end\n  h.releaseReason=nil;h.status=nil\n end\n h.restoreAuditVersion=1\nend\nlocal finalBosses={[1164]={[12584]=true},[1292]={[13974]=true},[1204]={[12763]=true},[1242]={[13610]=true},[1199]={[12729]=true},[1266]={[13749]=true},[1345]={[14758]=true},[1314]={[14288]=true},[1203]={[12709]=true},[189]={[3275]=true},[1174]={[7857]=true,[7858]=true},[1043]={[2118]=true},[1126]={[12334]=true},[969]={[10285]=true},[1037]={[73]=true},[1167]={[12711]=true},[1193]={[12705]=true},[1194]={[12728]=true},[1198]={[12752]=true},[1208]={[12695]=true},[974]={[10399]=true},[822]={[8262]=true},[1065]={[3458]=true},[1038]={[101]=true},[1245]={[1197]=true},[1039]={[444]=true},[1040]={[422]=true},[1041]={[1279]=true},[1267]={[1570]=true},[1303]={[1590]=true},[1042]={[1680]=true},[1330]={[1396]=true},[1331]={[1532]=true}}\nlocal t=TensorCore.mGetTarget()\nlocal spec=p and h.maps[p.localmapid]\nlocal cfg=spec and _G[spec.config]\nlocal state=spec and data[spec.state]\nlocal supported=spec~=nil\n\nlocal finalId=state and (state.activeBoss or state.boss)\nlocal finalSet=p and finalBosses[p.localmapid]\nlocal finalEngaged=p and p.incombat and finalSet and ((t and t.alive and t.incombat and finalSet[t.contentid]) or (finalId and finalSet[finalId]))\nlocal enabled=cfg and (cfg.enabled==true or cfg.autoSim==true)\nlocal reason\nif not p then reason=\"player unavailable\"\nelseif not supported then reason=\"left supported duty\"\nelseif not p.alive then reason=\"death\"\nelseif h.job and h.job~=p.job then reason=\"job changed\"\nelseif not enabled then reason=\"dungeon automation disabled\"\nelseif not p.incombat then reason=\"combat ended\"\nelseif finalEngaged then reason=\"final boss engaged\" end\nif reason then\n h.releaseReason=reason\n h.release()\n h.status=nil\nelse\n h.status=(h.active or h.reason) and ((t and t.hp and t.hp.percent<=h.lateHP) and \"Low HP: saving cooldowns\" or \"Final trash: saving cooldowns\") or nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b81180c8-cdd2-eac0-8836-93d36f73f999",
								true,
							},
						},
						name = "[Dungeon safety] Restore and verify owned holds",
						uuid = "b88d98d9-c576-faf0-86e1-27ebf38f285a",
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
						conditionLua = "local h=DungeonProfilePooling\nif not h then return false end\nlocal p=TensorCore.mGetPlayer()\nlocal spec=p and h.maps[p.localmapid]\nlocal def=nil\nlocal supported=not not (spec or def)\nif h.restoreAuditVersion==nil and supported then return true end\nif next(h.held)==nil and h.active~=true and h.smartDotHeld~=true and h.apexHeld~=true then return false end\nlocal cfg,state\nif def then cfg=L.settings;state=data.levelling_dungeons\nelseif spec then cfg=_G[spec.config];state=data[spec.state] end\nif not p or not supported or not p.alive or (h.job and h.job~=p.job) or not (cfg and (cfg.enabled==true or cfg.autoSim==true)) or not p.incombat then return true end\nlocal finals={[12584]=true,[13974]=true,[12763]=true,[13610]=true,[12729]=true,[13749]=true,[14758]=true,[14288]=true,[12709]=true,[3275]=true,[7857]=true,[7858]=true,[2118]=true,[12334]=true,[10285]=true,[73]=true,[12711]=true,[12705]=true,[12728]=true,[12752]=true,[12695]=true,[10399]=true,[8262]=true,[3458]=true,[101]=true,[1197]=true,[444]=true,[422]=true,[1279]=true,[1570]=true,[1590]=true,[1680]=true,[1396]=true,[1532]=true}\nlocal t=TensorCore.mGetTarget()\nlocal engaged=state and (state.activeBoss or state.boss)\nif (t and t.alive and t.incombat and finals[t.contentid]) or (engaged and finals[engaged]) then return true end\n-- holding with no release reason: only the status text needs updating\nh.status=(h.active or h.reason) and ((t and t.hp and t.hp.percent<=h.lateHP) and \"Low HP: saving cooldowns\" or \"Final trash: saving cooldowns\") or nil\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Owned state or supported duty",
						uuid = "b81180c8-cdd2-eac0-8836-93d36f73f999",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon safety] Restore and verify owned holds",
			throttleTime = 250,
			timeout = 2,
			uuid = "803482d9-0a31-3fbc-a815-b3a8796af8c8",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal h=DungeonProfilePooling\nif not p or not h then self.used=true;return end\nlocal key=\"highleveldungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\nlocal visible=GUI:Begin(\"Dungeon hold status\",true)\nif visible then\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\nend\nGUI:End();self.used=true",
						conditions = 
						{
							
							{
								"b1a4322f-bf95-6f44-a504-71fb1668e049",
								true,
							},
						},
						name = "[Dungeon safety] Hold status and safety options",
						uuid = "2d7c52d0-6964-26f0-ba29-737cb92bb6df",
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
						conditionLua = "local h=DungeonProfilePooling\nlocal p=TensorCore.mGetPlayer()\nreturn h~=nil and ((next(h.held)~=nil or h.active==true or h.smartDotHeld==true or h.apexHeld==true) or (p~=nil and h.maps[p.localmapid]~=nil))",
						name = "Owned state or supported duty",
						uuid = "b1a4322f-bf95-6f44-a504-71fb1668e049",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			enabled = false,
			eventType = 13,
			name = "[Dungeon safety] Hold status and safety options",
			timeout = 2,
			uuid = "28910def-71d2-e767-acc8-772af7f251eb",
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
						actionLua = "DungeonHoldDisplays=DungeonHoldDisplays or {}\nif not DungeonHoldDisplays[\"highleveldungeons\"] then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[highleveldungeons.Safety.lua]]\n local c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n local changed=false\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true;changed=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true;changed=true end\n if changed then\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n c.path=path;DungeonHoldDisplays[\"highleveldungeons\"]=c\nend\nlocal p=TensorCore.mGetPlayer()\nlocal t=TensorCore.mGetTarget()\nlocal h=DungeonProfilePooling\nlocal c=DungeonHoldDisplays and DungeonHoldDisplays[\"highleveldungeons\"]\nif c and c.shortLivedAdds==false then self.used=true;return end\n-- Existing casts are never cancelled or re-targeted.\nif ActionList:IsCasting() then self.used=true;return end\nif TensorCore.hasBuff(p.id,167) or TensorCore.hasBuff(p.id,1211) then self.used=true;return end\nlocal life=TensorCore.calcTimeToKill(t.id)\nif type(life)~=\"number\" or life<=0 or life>4 then self.used=true;return end\nlocal now=Now()\nlocal sample=data.dungeonShortCastSample\nif not sample or sample.id~=t.id then\n data.dungeonShortCastSample={id=t.id,at=now,life=life};self.used=true;return\nend\nif now-sample.at<500 then self.used=true;return end\nlocal count=0\nTensorCore.forEachEntity(\"alive,targetable,attackable\",function(id)\n local e=TensorCore.mGetEntity(id)\n if e and e.incombat and e.pos and math.abs(e.pos.y-p.pos.y)<10 and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=35^2 then count=count+1 end\n return count<2\nend)\nlocal held=0\nfor _,id in ipairs({154,142,3576,141,147,152,3577,25794,162,16505,25795,25793}) do\n local a=ActionList:Get(1,id)\n if a and a.level<=p.level and a.casttime>=1.5 and life<a.casttime+0.25 and sample.life<a.casttime+0.25 then\n  local instantFire=id==152 and TensorCore.hasBuff(p.id,165)\n  -- Multi-target damage can still land on surviving pack members.\n  if not instantFire and (a.radius==0 or count==1) then\n   if TensorCore.API.TensorACR.holdActionUntil(id,now+700,1) then held=held+1 end\n  end\n end\nend\nlocal reason=held>0 and \"Dying add: avoiding new long BLM casts\" or nil\nif h then\n local key=reason and tostring(t.id) or \"none\"\n if h.castGuardKey~=key then\n  if reason then d(\"[Dungeon cast guard] target=\"..tostring(t.id)..\" lifetime=\"..string.format(\"%.2f\",life)..\" heldSpells=\"..held..\" existing cast preserved\") end\n  h.castGuardKey=key\n end\n h.castGuardStatus=reason;h.castGuardAt=now\nend\nsample.life=life\nself.used=true",
						conditions = 
						{
							
							{
								"e96665f5-2805-624a-89a3-2344883ae524",
								true,
							},
						},
						name = "Protect new casts only",
						uuid = "ad024078-ce43-e4d6-b037-a1cac4b950b3",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.job~=25 or not p.alive or not p.incombat then return false end\nlocal h=DungeonProfilePooling\nif not h then return false end\nlocal spec=h.maps[p.localmapid]\nlocal cfg=spec and _G[spec.config]\nlocal bosses=spec and spec.bosses\nif not cfg or not (cfg.enabled==true or cfg.autoSim==true) or not bosses then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or t.alive~=true or t.attackable~=true or t.incombat~=true or bosses[t.contentid] then return false end\nlocal c=DungeonHoldDisplays and DungeonHoldDisplays[\"highleveldungeons\"]\nif c and c.shortLivedAdds==false then return false end\nif ActionList:IsCasting() or TensorCore.hasBuff(p.id,167) or TensorCore.hasBuff(p.id,1211) then return false end\nlocal life=TensorCore.calcTimeToKill(t.id)\nif type(life)~=\"number\" or life<=0 or life>4 then return false end\nlocal now=Now()\nlocal sample=data.dungeonShortCastSample\nif not sample or sample.id~=t.id then\n data.dungeonShortCastSample={id=t.id,at=now,life=life};return false\nend\nif now-sample.at<500 then return false end\nlocal count\nfor _,id in ipairs({154,142,3576,141,147,152,3577,25794,162,16505,25795,25793}) do\n local a=ActionList:Get(1,id)\n if a and a.level<=p.level and a.casttime>=1.5 and life<a.casttime+0.25 and sample.life<a.casttime+0.25\n  and not (id==152 and TensorCore.hasBuff(p.id,165)) then\n  if a.radius==0 then return true end\n  -- area spells are held only when this is the sole enemy\n  if not count then\n   count=0\n   TensorCore.forEachEntity(\"alive,targetable,attackable\",function(eid)\n    local e=TensorCore.mGetEntity(eid)\n    if e and e.incombat and e.pos and math.abs(e.pos.y-p.pos.y)<10 and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=35^2 then count=count+1 end\n    return count<2\n   end)\n  end\n  if count==1 then return true end\n end\nend\n-- nothing to hold yet: keep the previous lifetime current\nsample.life=life\nreturn false",
						dequeueIfLuaFalse = true,
						name = "BLM and live dungeon add",
						uuid = "e96665f5-2805-624a-89a3-2344883ae524",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon safety] Avoid long casts on dying adds",
			throttleTime = 250,
			timeout = 0.3,
			uuid = "deb51d4e-7f5e-c7a2-b33b-1c26d556a869",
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
						actionLua = "local h=DungeonProfilePooling\nlocal t=TensorCore.mGetTarget()\nlocal untilMs=Now()+1200\nlocal accepted=TensorCore.API.TensorACR.holdActionUntil(25785,untilMs,1)\nh.finaleGuardUntil,h.finaleGuardTarget=untilMs,t.id\nlocal key=tostring(t.id)..\":\"..tostring(accepted)\nif h.finaleGuardTrace~=key then\n TensorCore.timelineLogToFile(\"[Dungeon Finale guard] accepted=\"..tostring(accepted)..\" target=\"..tostring(t.id)..\" CID=\"..tostring(t.contentid)..\" HP=\"..tostring(t.hp.percent)..\" threshold=\"..tostring(h.lateHP))\n h.finaleGuardTrace=key\nend\nself.used=true",
						conditions = 
						{
							
							{
								"27559f58-430d-ade3-a75c-11b56912208c",
								true,
							},
						},
						name = "Hold Finale and log acceptance",
						uuid = "cec52495-5d84-e006-97f5-70ec8aed0053",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.job~=23 or not p.incombat or not p.alive then return false end\nlocal h=DungeonProfilePooling\nif not h then return false end\nlocal spec=h.maps[p.localmapid]\nlocal cfg=spec and _G[spec.config]\nlocal bosses=spec and spec.bosses\nif not cfg or not (cfg.enabled==true or cfg.autoSim==true) then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.alive or not t.attackable or not t.incombat or not t.hp or t.hp.percent<=0 or t.hp.percent>h.lateHP then return false end\nlocal finals={[12584]=true,[13974]=true,[12763]=true,[13610]=true,[12729]=true,[13749]=true,[14758]=true,[14288]=true,[12709]=true,[3275]=true,[7857]=true,[7858]=true,[2118]=true,[12334]=true,[10285]=true,[73]=true,[12711]=true,[12705]=true,[12728]=true,[12752]=true,[12695]=true,[10399]=true,[8262]=true,[3458]=true,[101]=true,[1197]=true,[444]=true,[422]=true,[1279]=true,[1570]=true,[1590]=true,[1680]=true,[1396]=true,[1532]=true}\nif finals[t.contentid] then return false end\n-- renew only a new target's hold or one with 600 ms or less left\nlocal left=h.finaleGuardUntil and h.finaleGuardUntil-Now()\nreturn h.finaleGuardTarget~=t.id or not left or left<=600 or left>1200",
						dequeueIfLuaFalse = true,
						name = "BRD supported duty and low HP",
						uuid = "27559f58-430d-ade3-a75c-11b56912208c",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon safety] Radiant Finale low-HP guard",
			throttleTime = 100,
			timeout = 0.15,
			uuid = "0ead4752-7046-a532-8802-473a171f5d80",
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
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p then self.used = true; return end\nlocal maps = {\n    [189] = {[3259] = 'Ruins Wamoura', [3263] = 'Ruins Wamouracampa'},\n    [510] = {[4558] = '8th Order Alchemist', [4566] = 'Pharos Wall', [4565] = 'Time Grenade', [4580] = 'Lava Bomb', [4568] = 'Corruption'},\n    [373] = {[2857] = 'Groom-to-be', [2854] = 'Nameless Spirit', [2970] = 'Bridesmaid'},\n    -- Brayflox Hard: Gobmachine bombs (~15 s) and boss-fight snipers (7-17 s). Illuminati Glider has its own Vangob-only reaction.\n    [362] = {[1385] = 'Bomb', [2654] = 'Illuminati Sniper'},\n}\nlocal api = TensorCore.API.TensorACR\nlocal j, m = p.job, p.localmapid\nlocal eligible = maps[m] ~= nil and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal s = HighLevelShortAddDoT\n\n-- Restore owned entries on leaving the duty or changing job; entries the user changed are left alone.\nif s and (not eligible or s.job ~= j or s.map ~= m) then\n    for id, saved in pairs(s.entries) do\n        local e = saved.entry\n        if e.enabled and e.allowIfTarget == false and e.allowSmartDoT == false then\n            if saved.created then\n                e.enabled = false\n                if j == s.job and api.getBlacklistEntry(id) then\n                    local current = api.addBlacklistEntry(id)\n                    if current == e and current.name == saved.label then api.deleteBlacklistEntry(id) end\n                end\n            else\n                e.enabled = saved.enabled\n                e.allowIfTarget = saved.allowIfTarget\n                e.allowSmartDoT = saved.allowSmartDoT\n            end\n        end\n    end\n    HighLevelShortAddDoT = nil\n    s = nil\nend\n\nif eligible and not s then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    s = {job = j, map = m, entries = {}}\n    HighLevelShortAddDoT = s\n    for id, name in pairs(maps[m]) do\n        local label = '[Dungeon add] ' .. name\n        local supported, exists = pcall(api.getBlacklistEntry, id)\n        if supported then\n            local ok, e = pcall(api.addBlacklistEntry, id, label)\n            if ok and e then\n                s.entries[id] = {entry = e, label = label, created = not exists, enabled = e.enabled, allowIfTarget = e.allowIfTarget, allowSmartDoT = e.allowSmartDoT}\n                e.enabled = true\n                e.allowIfTarget = false\n                e.allowSmartDoT = false\n            end\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"7b56a3f9-c15a-2f93-8cbb-a98a267f074b",
								true,
							},
						},
						name = "Apply or restore short add blacklist",
						uuid = "7db904cf-35d8-9bc7-a6f3-854117dd9df0",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal s = HighLevelShortAddDoT\nlocal j = p.job\nlocal m = p.localmapid\nlocal eligible = (m == 189 or m == 510 or m == 373 or m == 362) and (j == 23 or j == 25 or j == 34 or j == 39)\nif s then return not eligible or s.job ~= j or s.map ~= m end\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "Listed duty or owned cleanup",
						uuid = "7b56a3f9-c15a-2f93-8cbb-a98a267f074b",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "Short boss adds DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			timeout = 0.5,
			uuid = "0106f4e1-ac6f-bf12-9f9d-1d8f9e0ce4c5",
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
						actionLua = "if DungeonFallbackTarget then Player:SetTarget(DungeonFallbackTarget) end\nDungeonFallbackTarget = nil\nself.used = true\n",
						conditions = 
						{
							
							{
								"6d8dcb81-0bf1-fb31-8dee-ac5b97fe5467",
								true,
							},
						},
						name = "Target it",
						uuid = "bed6c8e3-17f7-94be-8221-5bd9d33c15d3",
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
						conditionLua = "local maps = { [1043]=true, [373]=true, [189]=true, [519]=true, [1174]=true, [1126]=true, [1164]=true, [1063]=true, [1111]=true, [360]=true, [367]=true, [460]=true, [510]=true, [362]=true, [884]=true, [557]=true }\nif not maps[Player.localmapid] then return false end\nif not (Player.alive and Player.incombat) then return false end\nlocal t = Player:GetTarget()\nif t and t.alive and t.attackable then return false end\n-- Bosses known to this profile; skip while one is engaged.\nlocal bosses = { [557]=true, [2116]=true, [2118]=true, [12500]=true, [12484]=true, [12584]=true, [3272]=true, [3274]=true, [3275]=true, [7855]=true, [7856]=true, [7857]=true, [7858]=true, [12336]=true, [12337]=true, [12334]=true,\n  [13974]=true, [12763]=true, [13610]=true, [12729]=true, [13749]=true, [14758]=true, [14288]=true, [12709]=true, [10285]=true, [73]=true, [12711]=true, [12705]=true, [12728]=true, [12752]=true, [12695]=true, [10399]=true, [8262]=true, [3458]=true, [101]=true, [1197]=true, [444]=true, [422]=true, [1279]=true, [1570]=true, [1590]=true, [1680]=true, [1396]=true, [1532]=true,\n  [2548]=true, [2549]=true, [2547]=true, [9041]=true, [9044]=true, [9046]=true, [4911]=true, [4913]=true, [4914]=true }\n-- Never picked: Brayflox Hard Gobmachine bombs (they roll and explode on their own); Grand Cosmos furniture; Hullbreaker Hard Firesand Kegs.\nlocal ignore = { [1385]=true, [9047]=true, [9048]=true, [9049]=true, [9050]=true, [9065]=true, [4916]=true }\nlocal best\nfor _, e in pairs(EntityList('attackable,alive,maxdistance=30') or {}) do\n  if e.incombat and not ignore[e.contentid] then\n    if bosses[e.contentid] then return false end\n    if not best or e.level > best.level or (e.level == best.level and (e.hp and e.hp.max or 0) > (best.hp and best.hp.max or 0)) then best = e end\n  end\nend\nif not best then return false end\nDungeonFallbackTarget = best.id\nreturn true",
						name = "Supported dungeon, in combat, no live target, no boss",
						uuid = "6d8dcb81-0bf1-fb31-8dee-ac5b97fe5467",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon targeting] No target: pick highest-level enemy (trash only)",
			throttleTime = 500,
			uuid = "a4b85130-55f1-e13b-954d-781b1b618056",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "A Realm Reborn",
			uuid = "be70061f-39cf-254e-bb56-56a869402498",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "Castrum Meridianum",
			uuid = "989367f7-5d6c-4e66-bf3e-5246287ad431",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Castrum Meridianum",
			name = "AutoSim",
			uuid = "5004954b-ea68-40ea-ad17-fe8eb1fdb485",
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
						actionLua = "-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not CastrumMeridianumAutoSimConfig or CastrumMeridianumAutoSimConfig.fileApiVersion~=1 then\n    local C = CastrumMeridianumAutoSimConfig or {\n        enabled=true, movement=true, returnField=false, trash=true, poolFinal=true,\n        killOverride=true, kill557=121, kill2116=104, kill2118=174,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill557\",\"kill2116\",\"kill2118\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\CastrumMeridianum.AutoSim.lua]]\n    if not CastrumMeridianumAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill557=math.max(15,math.min(1200,C.kill557))\n    C.kill2116=math.max(15,math.min(1200,C.kill2116))\n    C.kill2118=math.max(15,math.min(1200,C.kill2118))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    CastrumMeridianumAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif CastrumMeridianumAutoSimConfig.poolFinal==nil then\n CastrumMeridianumAutoSimConfig.poolFinal=true\n table.insert(CastrumMeridianumAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- Runs after native map 1043, map and combat gates; no timeline timer is used.\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1043 or not p.incombat then self.used=true;return end\nlocal isCaster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\ngStartCombat = false\nlocal helpers = AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled = false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled = false end\nlocal C=CastrumMeridianumAutoSimConfig\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t<0 then return end -- readiness wait, not completion\nif data.castrummeridianum_autosim then self.used=true;return end\nlocal S={enabled=C.enabled,movement=C.movement and isCaster,returnField=false,trash=C.trash,\n    killOverride=C.killOverride,kill557=C.kill557,kill2116=C.kill2116,kill2118=C.kill2118,\n    unexpectedPct=C.unexpectedPct,uncertainty=C.uncertainty,buffEnabled=C.buffEnabled,\n    buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,\n    boss=0,origin=0,counts={},phases={},phaseCount=0,anchorsSeen=0,setup=true}\ndata.castrummeridianum_autosim=S\n-- Filled by the evidence builder; tables are allocated once per combat.\nS.definitions={[557]={[\"name\"]=\"The Black Eft\",[\"anchors\"]={[28773]={5.312,68.453,105.922},[28774]={14.547,40.281,77.89},[29268]={22.781,118.265},[28775]={29.89}},[\"movement\"]={{8,10},{32,34},{71,73},{109,111}}},[2116]={[\"name\"]=\"Magitek Vanguard F-1\",[\"anchors\"]={[28778]={10.515,49.39,102.469},[28780]={26.859,77.015},[28785]={36.922,90.109},[29146]={61.515},[28783]={68.39}},[\"movement\"]={{14,17},{29,32},{53,56},{64,66},{73,76},{79,82}}},[2118]={[\"name\"]=\"Livia sas Junius\",[\"anchors\"]={[28033]={5.156},[28786]={18.469,138.844},[28798]={31.985,78.391},[28791]={45.344},[29357]={91.828,122.938},[28789]={98.016},[28795]={129.063},[29354]={146.5},[29352]={152.672,169.953}},[\"movement\"]={{22,27},{36,39},{65,68},{82,85},{96,101},{127,130},{133,136},{142,146}}}}\n\nfunction S.add(kind,a,b,value,relative)\n    if b<=a or a>=1200 then return end\n    b=math.min(b,1200)\n    local id=A.addAutoSimPhase(kind,a,b,value)\n    if id then\n        S.phaseCount=S.phaseCount+1\n        S.phases[S.phaseCount]={id=id,kind=kind,a=a,b=b,value=value,relative=relative}\n    end\nend\n\nfunction S.startBoss(cid,entityID,origin,now)\n    local def=S.definitions[cid]\n    if not def or S.boss~=0 or not S.enabled then return end\n    gStartCombat=false\n    S.boss=cid;S.entityID=entityID;S.origin=origin\n    A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100)\n    if S.killOverride then\n        A.setAutoSimKillTime(math.min(1200,origin+S[\"kill\"..cid]))\n        A.addAutoSimUncertainty(now,10) -- one normal-party sample: do not claim exact kill timing\n    end\n    -- Keep automatic kill uncertainty by default. Do not invent forced target downtime.\n    -- Only owned movement/field phases are authored; AoE counts and DoT targets stay live.\n    if S.movement then\n        for i=1,#def.movement do\n            local w=def.movement[i]\n            local a,b=origin+w[1],origin+w[2]\n            if b>now then\n                a=math.max(a,now)\n                S.add(\"CasterDowntime\",a,b,1,true)\n                if S.returnField then S.add(\"GroundFieldMovement\",b,b+0.2,2,true) end\n            end\n        end\n    end\n    if cid==2118 then S.add(\"FullDowntime\",origin+50.360,origin+63.235,1,false) end\n    if S.buffEnabled and S.buffPct>0 then\n        local a=origin+S.buffFirst\n        while a<1200 do\n            if a+S.buffDuration>now then S.add(\"RaidBuff\",math.max(a,now),a+S.buffDuration,1+S.buffPct/100,false) end\n            a=a+S.buffPeriod\n        end\n    end\n    C.status=\"Active: \"..def.name..\". Kill estimate: \"..(S.killOverride and \"manual\" or \"automatic\")\nend\n\nfunction S.channel(args)\n    if not S.enabled then return end\n    local cid=args.entityContentID\n    local def=S.definitions[cid]\n    if not def then return end\n    local aid=args.spellID\n    if aid==34780 then aid=34779 end\n    local anchors=def.anchors[aid]\n    if not anchors then return end -- stable boss cast identity before API work\n    if S.boss~=0 and (S.boss~=cid or S.entityID~=args.entityID) then return end\n    local valid,now=pcall(A.getAutoSimTime)\n    if not valid or type(now)~=\"number\" or now<0 or now>=1200 then return end\n    local n=(S.counts[aid] or 0)+1\n    local expected=anchors[n]\n    if not expected then return end\n    if S.boss==0 and math.abs(now-expected)>2 then return end\n    S.counts[aid]=n\n    if S.boss==0 then S.startBoss(cid,args.entityID,now-expected,now) end\n    if S.boss~=cid then return end\n    local candidate=now-expected\n    -- If enabled mid-boss, do not match a late repeat to the first occurrence.\n    if math.abs(candidate-S.origin)>2 then return end\n    local shift=candidate-S.origin\n    S.anchorsSeen=S.anchorsSeen+1\n    if math.abs(shift)<0.15 then return end\n    -- Remove every future owned phase before reinsertion, avoiding transient overlaps.\n    local movementEnd=now\n    local fieldEnd=now\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.relative and phase.id and phase.a>now+0.05 then\n            A.removeAutoSimPhase(phase.id);phase.id=nil;phase.pending=true\n        elseif phase.id and phase.a<=now+0.05 and phase.b>now then\n            if phase.kind==\"CasterDowntime\" then movementEnd=phase.b end\n            if phase.kind==\"GroundFieldMovement\" then fieldEnd=phase.b end\n        end\n    end\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.pending then\n            phase.pending=false\n            local a,b=phase.a+shift,phase.b+shift\n            local minimum=phase.kind==\"CasterDowntime\" and movementEnd or math.max(fieldEnd,movementEnd)\n            a=math.max(a,minimum,now+0.05)\n            if b>a then\n                phase.id=A.addAutoSimPhase(phase.kind,a,b,phase.value)\n                phase.a=a;phase.b=b\n                if phase.kind==\"CasterDowntime\" then movementEnd=b else fieldEnd=b end\n            end\n        end\n    end\n    S.origin=candidate\nend\n\nif S.enabled then\n    local target=TensorCore.mGetTarget()\n    if target and S.definitions[target.contentid] and target.attackable and target.incombat then\n        -- Near pull start, zero is the combat-clock origin; later setup waits for an anchor.\n        if t<=5 then S.startBoss(target.contentid,target.id,0,t) end\n    end\n    if S.boss==0 and S.trash then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"fc72d5c0-9ea0-ba04-8179-a439075bfc09",
								true,
							},
							
							{
								"18f05cd1-d88d-2481-a8d2-01a87edfff0e",
								true,
							},
							
							{
								"f70dabbd-0a9b-44f2-94da-0c4f46023338",
								true,
							},
							
							{
								"e1156181-ecb8-1bd8-9cab-d09ca83d4ce9",
								true,
							},
						},
						name = "Set up this combat",
						uuid = "1794b0dd-e048-eca0-a0dd-f1467f618e3a",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "18f05cd1-d88d-2481-a8d2-01a87edfff0e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and p.incombat and data.castrummeridianum_autosim == nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "e1156181-ecb8-1bd8-9cab-d09ca83d4ce9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "fc72d5c0-9ea0-ba04-8179-a439075bfc09",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "f70dabbd-0a9b-44f2-94da-0c4f46023338",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			name = "[Castrum] Set up this combat",
			throttleTime = 500,
			timeout = 3,
			uuid = "1a453fc0-24e8-0265-8b1f-9735a1ee0660",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not CastrumMeridianumAutoSimConfig or CastrumMeridianumAutoSimConfig.fileApiVersion~=1 then\n    local C = CastrumMeridianumAutoSimConfig or {\n        enabled=true, movement=true, returnField=false, trash=true, poolFinal=true,\n        killOverride=true, kill557=121, kill2116=104, kill2118=174,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill557\",\"kill2116\",\"kill2118\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\CastrumMeridianum.AutoSim.lua]]\n    if not CastrumMeridianumAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill557=math.max(15,math.min(1200,C.kill557))\n    C.kill2116=math.max(15,math.min(1200,C.kill2116))\n    C.kill2118=math.max(15,math.min(1200,C.kill2118))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    CastrumMeridianumAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif CastrumMeridianumAutoSimConfig.poolFinal==nil then\n CastrumMeridianumAutoSimConfig.poolFinal=true\n table.insert(CastrumMeridianumAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- GUI submission belongs only in OnDraw. Native Map ID gates precede it.\nlocal C=CastrumMeridianumAutoSimConfig\nlocal visible=GUI:Begin(\"Castrum Meridianum - AutoSim\")\nif visible then\n    GUI:TextWrapped(\"Four-player dungeon. Changes are saved and apply next combat.\")\n    local v,changed=GUI:Checkbox(\"Enable boss forecasts\",C.enabled)\n    if changed then C.enabled=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Enable the three boss forecasts. Cooldowns and potions remain controlled by your ACR.\") end\n    v,changed=GUI:Checkbox(\"Movement forecasts\",C.movement)\n    if changed then C.movement=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Short repositioning estimates from your logged positions, anchored to boss casts. These are predictions, not automatic movement.\") end\n    v,changed=GUI:Checkbox(\"Ley Lines prediction (unavailable at level 50)\",C.returnField)\n    if changed then C.returnField=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Predict re-entry shortly after each estimated move. Assumes you return when safe; this does not move the character.\") end\n    v,changed=GUI:Checkbox(\"Apply movement reserve to trash\",C.trash)\n    if changed then C.trash=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Use the extra movement allowance on wall-to-wall pulls. Trash lifetime, target count and cooldown use remain automatic.\") end\n    v,changed=GUI:InputFloat(\"Extra movement (%)\",C.unexpectedPct,1,5,\"%.1f\")\n    if changed then C.unexpectedPct=math.max(0,math.min(30,v));C.save() end\n    if GUI:CollapsingHeader(\"Boss kill estimates\") then\n        GUI:TextWrapped(\"Enabled by default: one logged run. Adjust these estimates for your group.\")\n        v,changed=GUI:Checkbox(\"Override automatic kill estimates\",C.killOverride)\n        if changed then C.killOverride=v;C.save() end\n        v,changed=GUI:InputFloat(\"The Black Eft (seconds)\",C.kill557,5,15,\"%.1f\")\n        if changed then C.kill557=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Magitek Vanguard F-1 (seconds)\",C.kill2116,5,15,\"%.1f\")\n        if changed then C.kill2116=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Livia sas Junius (seconds)\",C.kill2118,5,15,\"%.1f\")\n        if changed then C.kill2118=math.max(15,math.min(1200,v));C.save() end\n    end\n    v,changed=GUI:Checkbox(\"Hold offensive cooldowns on final trash (all jobs)\",C.poolFinal)\n    if changed then C.poolFinal=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Recognizes the last pack before Black Eft and Vanguard only; Livia has RP and temporarily turns off the current job’s CD switch. Radiant Finale is explicitly held too. Your previous CD setting is restored when pooling ends; songs keep their own control.\") end\n    local shared=DungeonAutoSimShared\n    if shared then\n        v,changed=GUI:SliderInt(\"Hold new boss cooldowns below HP (%) - shared\",shared.lateHP,0,20)\n        if changed then shared.lateHP=v;shared.save() end\n        if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared across these nine dungeons and all jobs. At this boss HP, stop starting offensive cooldowns; normal attacks continue. 0 disables this rule. Default 8%. Defensive controls and songs keep their own settings.\") end\n    end\n    v,changed=GUI:Checkbox(\"Forecast future party buffs\",C.buffEnabled)\n    if changed then C.buffEnabled=v;C.save() end\n    v,changed=GUI:SliderFloat(\"Combined damage bonus (%)\",C.buffPct,0,50,\"%.1f%%\",1)\n    if changed then C.buffPct=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Optional planning estimate. Zero adds no future buff windows. AST/DNC timing varies; sustained Standard Finish and Devilment should not be treated as a universal periodic damage bonus.\") end\n    if GUI:CollapsingHeader(\"Party buff timing\") then\n        v,changed=GUI:InputFloat(\"First buff (seconds)\",C.buffFirst,1,5,\"%.1f\")\n        if changed then C.buffFirst=math.max(0,math.min(600,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff duration (seconds)\",C.buffDuration,1,5,\"%.1f\")\n        if changed then C.buffDuration=math.max(1,math.min(C.buffPeriod-1,60,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff interval (seconds)\",C.buffPeriod,5,30,\"%.1f\")\n        if changed then C.buffPeriod=math.max(C.buffDuration+1,math.min(600,v));C.save() end\n    end\n    GUI:Separator()\n    GUI:TextWrapped(C.status)\n    if C.poolStatus then GUI:TextWrapped(C.poolStatus) end\n DungeonPullGather.gui()\nend\nGUI:End()\nself.used=true\n",
						conditions = 
						{
							
							{
								"eb4aa9b3-841e-5181-a1f0-f6516fae8805",
								true,
							},
							
							{
								"52bfb9c5-7c29-109d-9e33-0d9776c02072",
								true,
							},
							
							{
								"86ae47d2-02c1-4bcd-af80-6e3cea65e67f",
								true,
							},
						},
						name = "Settings",
						uuid = "187bddad-d5d0-5040-9091-ad1a44fafefe",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "52bfb9c5-7c29-109d-9e33-0d9776c02072",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "eb4aa9b3-841e-5181-a1f0-f6516fae8805",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "86ae47d2-02c1-4bcd-af80-6e3cea65e67f",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			eventType = 13,
			name = "[Castrum] Settings",
			timeout = 3,
			uuid = "1d882711-d1aa-d81f-9e85-0cd1a9449ee5",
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
						actionLua = "data.castrummeridianum_autosim=nil\ndata.castrummeridianum_final_trash=nil\ndata.castrumDrawQueue=nil\nself.used=true",
						conditions = 
						{
							
							{
								"559ec8fd-92a7-2dbc-aa5b-138522f94ffd",
								true,
							},
							
							{
								"3560bcb4-b15a-78b5-b3ed-322a32c0d4d4",
								true,
							},
							
							{
								"a8b80137-5fab-a1db-9602-f9d117c0b3fc",
								true,
							},
						},
						name = "Reset between combats",
						uuid = "58612ee1-7fa9-132d-97fa-e3c5c5e0e380",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "3560bcb4-b15a-78b5-b3ed-322a32c0d4d4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and not p.incombat and data.castrummeridianum_autosim ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "a8b80137-5fab-a1db-9602-f9d117c0b3fc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "559ec8fd-92a7-2dbc-aa5b-138522f94ffd",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			name = "[Castrum] Reset between combats",
			throttleTime = 500,
			timeout = 3,
			uuid = "04df3528-4b7a-6650-b193-4ba0a50508c7",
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
						actionLua = "data.castrummeridianum_autosim.channel(eventArgs)\nself.used=true",
						conditions = 
						{
							
							{
								"bbec62ab-f228-4922-a7a3-d746c87b2c69",
								true,
							},
							
							{
								"d6b6842d-da5d-afe8-b2db-dc9f4c9d6d52",
								true,
							},
							
							{
								"d5d50a96-534d-4ae2-9eee-c8e73fba105c",
								true,
							},
							
							{
								"5623feb9-ac75-58b8-bf02-d6e0ead2098e",
								true,
							},
						},
						name = "Boss cast anchors",
						uuid = "414f597e-20ec-716e-81a0-5cf82e3e1e63",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "d6b6842d-da5d-afe8-b2db-dc9f4c9d6d52",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.castrummeridianum_autosim\nif not s or not s.enabled then return false end\nlocal e=eventArgs\nreturn (e.entityContentID==557 and (e.spellID==28773 or e.spellID==28774 or e.spellID==29268 or e.spellID==28775)) or (e.entityContentID==2116 and (e.spellID==28778 or e.spellID==28780 or e.spellID==28785 or e.spellID==29146 or e.spellID==28783)) or (e.entityContentID==2118 and (e.spellID==28033 or e.spellID==28786 or e.spellID==28798 or e.spellID==28791 or e.spellID==29357 or e.spellID==28789 or e.spellID==28795 or e.spellID==29354 or e.spellID==29352))",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "5623feb9-ac75-58b8-bf02-d6e0ead2098e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "bbec62ab-f228-4922-a7a3-d746c87b2c69",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d5d50a96-534d-4ae2-9eee-c8e73fba105c",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			eventType = 3,
			name = "[Castrum] Boss cast anchors",
			timeout = 3,
			uuid = "5d110491-7164-4870-8e57-63a7cb0c23f5",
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
						actionLua = "data.castrummeridianum_final_trash=true\nself.used=true",
						conditions = 
						{
							
							{
								"541a3520-a153-5bdd-b037-5a4d9a4f9873",
								true,
							},
							
							{
								"c95e351a-d344-86aa-8c9d-de6f19bcea2e",
								true,
							},
							
							{
								"aa2b63a0-6f25-488d-a1ec-25f9fd47d006",
								true,
							},
							
							{
								"eac20245-d057-0ae5-913f-4959c33992ff",
								true,
							},
						},
						name = "Recognize final trash before bosses",
						uuid = "0fbe39da-d091-14cd-9112-82fc857003ca",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "c95e351a-d344-86aa-8c9d-de6f19bcea2e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=CastrumMeridianumAutoSimConfig\nlocal s=data.castrummeridianum_autosim\nif not p or not p.incombat or not c or not c.enabled or not c.poolFinal or not s or s.boss~=0 or data.castrummeridianum_final_trash then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.incombat then return false end\nlocal x,z=p.pos.x,p.pos.z\nreturn ((t.contentid==2107 or t.contentid==2110) and (x-65)^2+(z+53)^2<625) or ((t.contentid==269 or t.contentid==2121) and (x+5)^2+(z-60)^2<625)",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "eac20245-d057-0ae5-913f-4959c33992ff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "541a3520-a153-5bdd-b037-5a4d9a4f9873",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "aa2b63a0-6f25-488d-a1ec-25f9fd47d006",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			name = "[Castrum] Recognize final trash before bosses",
			throttleTime = 500,
			timeout = 3,
			uuid = "a9d5144e-8d82-7092-81ff-924ee4b33c77",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal s=data.castrummeridianum_autosim\nlocal now=TensorCore.API.TensorACR.getAutoSimTime()\nlocal elapsed=now-s.origin\nif elapsed>30 and elapsed<90 then\n for _,p in ipairs(s.phases) do\n  if p.kind==\"FullDowntime\" and p.id then\n   if not eventArgs.isTargetable and not s.liviaGone then\n    s.liviaGone=now\n    TensorCore.API.TensorACR.setAutoSimPhase(p.id,now,now+12.875,1)\n   elseif eventArgs.isTargetable and s.liviaGone and not s.liviaReturned then\n    TensorCore.API.TensorACR.setAutoSimPhase(p.id,s.liviaGone,now,1)\n    s.liviaReturned=true\n   end\n  end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d2fbe94c-b7f7-4378-b00e-89c977db2eab",
								true,
							},
							
							{
								"75d0660d-217d-217c-b927-aaefc281b77f",
								true,
							},
							
							{
								"bcefe138-597a-4489-9c2e-5f9744c569f1",
								true,
							},
							
							{
								"d21cd23c-bdb2-b9e0-9a89-f177c78e2db0",
								true,
							},
						},
						name = "[Castrum] Livia disappearance resync",
						uuid = "ae60db80-cac4-f698-aded-06ae226e4852",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "75d0660d-217d-217c-b927-aaefc281b77f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.castrummeridianum_autosim\nreturn s ~= nil and s.enabled and s.boss==2118 and not s.liviaReturned and eventArgs.entityID==s.entityID",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "d21cd23c-bdb2-b9e0-9a89-f177c78e2db0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "d2fbe94c-b7f7-4378-b00e-89c977db2eab",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "bcefe138-597a-4489-9c2e-5f9744c569f1",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			eventType = 26,
			name = "[Castrum] Livia disappearance resync",
			timeout = 3,
			uuid = "1c4bba39-1e89-9cb0-9e30-d2b6aa5b8049",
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
						actionLua = "gStartCombat=false\nlocal helpers=AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled=false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled=false end\nlocal found\nTensorCore.forEachEntity(\"alive,targetable,attackable\",function(id)\n local e=TensorCore.mGetEntity(id)\n local p=TensorCore.mGetPlayer()\n if e and p and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=900 and (e.contentid==557 or e.contentid==2116 or e.contentid==2118) then found=id;return false end\nend)\nif found then\n local prior=TensorCore.mGetTarget()\n TensorCore.timelineLogToFile(\"[Castrum target] request=\"..found..\" current=\"..tostring(prior and prior.id)..\" StartCombat=false; no valid target; cast protected\")\n Player:SetTarget(found);data.castrumTargetRequest={id=found,at=Now()}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"50d78698-28f0-ff37-9994-3f4023e7eb91",
								true,
							},
							
							{
								"aefb87af-ed2f-d430-9433-087ce7aaaaa6",
								true,
							},
							
							{
								"9c49e10c-6e56-457f-8be4-3665df8fce92",
								true,
							},
							
							{
								"1195d0ed-ecd4-cace-80f5-6a2779451ee8",
								true,
							},
						},
						name = "[Castrum] Select nearby boss without pulling",
						uuid = "4ba98e1c-b4cd-f99f-b021-d1b4ca5382c5",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "aefb87af-ed2f-d430-9433-087ce7aaaaa6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local t=TensorCore.mGetTarget()\nreturn data.castrumTargetRequest==nil and not data.castrumTargetDone and not ActionList:IsCasting() and (t==nil or not t.alive or not t.attackable)",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "1195d0ed-ecd4-cace-80f5-6a2779451ee8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "50d78698-28f0-ff37-9994-3f4023e7eb91",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9c49e10c-6e56-457f-8be4-3665df8fce92",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			name = "[Castrum] Select nearby boss without pulling",
			throttleTime = 500,
			timeout = 3,
			uuid = "b16009f1-07dd-4c2f-9fe5-a384fe831ebf",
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
						actionLua = "local r=data.castrumTargetRequest\nlocal t=TensorCore.mGetTarget()\nif t and t.id==r.id then\n TensorCore.timelineLogToFile(\"[Castrum target] confirmed=\"..r.id)\n data.castrumTargetRequest=nil;data.castrumTargetDone=true\nelseif Now()-r.at>1500 then\n TensorCore.timelineLogToFile(\"[Castrum target] unconfirmed=\"..r.id..\"; no repeated request\")\n data.castrumTargetRequest=nil;data.castrumTargetDone=true\nend\nself.used=true",
						conditions = 
						{
							
							{
								"a1b9ee26-615b-4f39-aa72-fc679440cf23",
								true,
							},
							
							{
								"908b3922-73aa-5488-8ca8-45c48807d2b9",
								true,
							},
							
							{
								"39305bf1-48d6-45dc-a8ee-86387540f18c",
								true,
							},
							
							{
								"e90f8ed4-de8d-b2f5-8937-d1be9a2396a3",
								true,
							},
						},
						name = "[Castrum] Confirm initial target",
						uuid = "b7ab577b-14fb-742a-8d4e-c74cfa3e980c",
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
						localmapid = 1043,
						name = "Castrum Meridianum/AutoSim",
						uuid = "908b3922-73aa-5488-8ca8-45c48807d2b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.castrumTargetRequest~=nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "e90f8ed4-de8d-b2f5-8937-d1be9a2396a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "a1b9ee26-615b-4f39-aa72-fc679440cf23",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "39305bf1-48d6-45dc-a8ee-86387540f18c",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/AutoSim",
			name = "[Castrum] Confirm initial target",
			throttleTime = 250,
			timeout = 3,
			uuid = "2d5f8ef0-f4ac-98a0-a743-5532720c1b7d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Castrum Meridianum",
			name = "Draws",
			uuid = "4868314f-30a8-9b74-b25a-fcc05a5c3596",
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
						actionLua = "local e=eventArgs\nlocal shapes={[28773]={\"Rect\",50,4},[28775]={\"Circle\",6},[28779]={\"Circle\",20},[28781]={\"Circle\",10},[28782]={\"Donut\",12.5,30},[28784]={\"Circle\",5},[29146]={\"Cone\",11,120},[29163]={\"Circle\",10},[28787]={\"Circle\",8},[28793]={\"Rect\",40,4},[28794]={\"Circle\",8},[28797]={\"Cross\",20,4},[28790]={\"Circle\",8},[29164]={\"Circle\",8}}\nlocal shape=shapes[e.aoeID]\nlocal finish=e.startTime+e.duration*1000\nif finish>Now() and finish<Now()+20000 then\n data.castrumDrawQueue=data.castrumDrawQueue or {}\n local q=data.castrumDrawQueue\n q[#q+1]={finish=finish,x=e.x,y=e.y,z=e.z,h=e.heading,length=e.aoeLength,width=e.aoeWidth,shape=shape}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"8f050db0-61c6-83ac-b568-6c915b669829",
								true,
							},
							
							{
								"4053e00b-4618-f695-9945-8d2884d3cba9",
								true,
							},
							
							{
								"e9e638fb-678c-e6ce-a118-ef55ecec6088",
								true,
							},
						},
						name = "Selected attack telegraphs",
						uuid = "736555ca-a120-f696-8c2b-19120f8ea546",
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
						localmapid = 1043,
						name = "Castrum Meridianum/Draws",
						uuid = "4053e00b-4618-f695-9945-8d2884d3cba9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn not e.friendly and (e.aoeID==28773 or e.aoeID==28775 or e.aoeID==28779 or e.aoeID==28781 or e.aoeID==28782 or e.aoeID==28784 or e.aoeID==29146 or e.aoeID==29163 or e.aoeID==28787 or e.aoeID==28793 or e.aoeID==28794 or e.aoeID==28797 or e.aoeID==28790 or e.aoeID==29164)",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "e9e638fb-678c-e6ce-a118-ef55ecec6088",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "8f050db0-61c6-83ac-b568-6c915b669829",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/Draws",
			eventType = 18,
			name = "[Castrum] Selected attack telegraphs",
			timeout = 3,
			uuid = "d6ece5b0-b87b-4b72-94cc-227ab9562750",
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
						actionLua = "local q=data.castrumDrawQueue\nlocal now=Now()\nlocal earliest=math.huge\nfor i=#q,1,-1 do if q[i].finish<=now then table.remove(q,i) else earliest=math.min(earliest,q[i].finish) end end\nlocal d=TensorCore.getStaticDrawer(0x603333FF,2)\nfor _,e in ipairs(q) do\n if not e.drawn and e.finish<=earliest+600 then\n  local ms=e.finish-now\n  local s=e.shape\n  if s[1]==\"Circle\" then d:addTimedCircle(ms,e.x,e.y,e.z,s[2],0,false,true)\n  elseif s[1]==\"Cone\" then d:addTimedCone(ms,e.x,e.y,e.z,s[2],math.rad(s[3]),e.h,0,false,true)\n  elseif s[1]==\"Donut\" then d:addTimedDonut(ms,e.x,e.y,e.z,s[2],s[3],0,false,true)\n  elseif s[1]==\"Cross\" then\n   d:addTimedRect(ms,e.x,e.y,e.z,s[2]*2,s[3],e.h,0,false,true)\n   d:addTimedRect(ms,e.x,e.y,e.z,s[2]*2,s[3],e.h+math.pi/2,0,false,true)\n  else d:addTimedRect(ms,e.x,e.y,e.z,s[2],s[3],e.h,0,false,true) end\n  AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\n  e.drawn=true\n end\nend\nif #q==0 then data.castrumDrawQueue=nil end\nself.used=true",
						conditions = 
						{
							
							{
								"2e76dc88-825e-9fac-84a4-f9da4b843e8e",
								true,
							},
							
							{
								"10558d5c-0dbd-12ba-b499-cd1cc7db627f",
								true,
							},
							
							{
								"7569baf8-c2c1-f229-a1db-ca79f25a59ab",
								true,
							},
						},
						name = "[Castrum] Advance attack previews",
						uuid = "e5d271a3-97fc-943d-81a5-9b10d631dfaa",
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
						localmapid = 1043,
						name = "Castrum Meridianum/Draws",
						uuid = "10558d5c-0dbd-12ba-b499-cd1cc7db627f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.castrumDrawQueue ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "7569baf8-c2c1-f229-a1db-ca79f25a59ab",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1043,
						},
						name = "Map check",
						uuid = "2e76dc88-825e-9fac-84a4-f9da4b843e8e",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Castrum Meridianum/Draws",
			name = "[Castrum] Advance attack previews",
			throttleTime = 200,
			timeout = 3,
			uuid = "6f4960a4-d9c4-e9f8-b3a6-fe5d10db5bdf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "Halatali (Hard)",
			uuid = "cae9d6ae-0cf8-407e-8a7f-e7569578ec84",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Halatali (Hard)",
			name = "AutoSim",
			uuid = "79b65407-ce3f-d637-bed6-66680be43a8e",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.halataliSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"344cf306-f93d-45f1-ba96-dc7d6b40cd7c",
								true,
							},
							
							{
								"c732852f-5a6e-50bb-9272-7ffb4af61179",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "51c94b2a-e354-117f-af19-cb0185983e51",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and (p.localmapid==360 or p.localmapid==460) and not data.halataliSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "c732852f-5a6e-50bb-9272-7ffb4af61179",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "344cf306-f93d-45f1-ba96-dc7d6b40cd7c",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Halatali (Hard)/AutoSim",
			name = "[Halatali Hard] Disable combat helpers",
			throttleTime = 1000,
			timeout = 1,
			uuid = "bdfcd2a4-8dbf-74a4-bb9e-cdeee80d5c22",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal plan=data.halataliPlan\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(plan.kill)\napi.addAutoSimUncertainty(0,20)\ndata.halataliForecast=data.halataliForecast or {}\ndata.halataliForecast[plan.cid]=true\n-- the final pair shares one fight\nif plan.cid==2602 or plan.cid==2603 then data.halataliForecast[2602]=true data.halataliForecast[2603]=true end\nself.used=true",
						conditions = 
						{
							
							{
								"d02b2b7e-d3bf-4295-996d-01e1dd2aeeba",
								true,
							},
							
							{
								"0e4d40a1-dd30-ac68-b0a3-3dc07ff56769",
								true,
							},
						},
						name = "Set kill time",
						uuid = "0fd6070e-f7c7-5e80-9196-d00f57e36b2b",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or (p.localmapid~=360 and p.localmapid~=460) or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\nlocal kill={[2597]=50,[2598]=55,[2602]=60,[2603]=60}\nif not t or not kill[t.contentid] or (data.halataliForecast and data.halataliForecast[t.contentid]) then return false end\nlocal s=TensorCore.API.TensorACR.getAutoSimTime()\nif type(s)~=\"number\" or s<0 or s>60 then return false end\ndata.halataliPlan={cid=t.contentid,kill=kill[t.contentid]}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "0e4d40a1-dd30-ac68-b0a3-3dc07ff56769",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d02b2b7e-d3bf-4295-996d-01e1dd2aeeba",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Halatali (Hard)/AutoSim",
			name = "[Halatali Hard] Set boss forecast",
			throttleTime = 500,
			timeout = 1,
			uuid = "3c9f5b1f-954d-11b5-b93e-a920223f983a",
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
						actionLua = "gStartCombat=false\nPlayer:SetTarget(data.halataliPick)\ndata.halataliTargets=data.halataliTargets or {}\ndata.halataliTargets[data.halataliPick]=true\nself.used=true",
						conditions = 
						{
							
							{
								"879385bb-1242-4a78-8c81-22589a3d4aed",
								true,
							},
							
							{
								"9115f485-c348-8ea3-9688-875ebdb38687",
								true,
							},
						},
						name = "Select boss",
						uuid = "351329d5-c7dd-fac4-be23-2df6c6476966",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or (p.localmapid~=360 and p.localmapid~=460) or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({2597,2598,2603,2602}) do\n    for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n        if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.halataliTargets and data.halataliTargets[boss.id]) then\n            local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then data.halataliPick=boss.id return true end\n        end\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "9115f485-c348-8ea3-9688-875ebdb38687",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "879385bb-1242-4a78-8c81-22589a3d4aed",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Halatali (Hard)/AutoSim",
			name = "[Halatali Hard] Target boss before pull",
			throttleTime = 750,
			timeout = 1,
			uuid = "da68ec7a-04be-c136-b03a-70d74488f37b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Halatali (Hard)",
			name = "Draws",
			uuid = "98399c39-d628-258a-9998-a6937d872282",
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
						actionLua = "local e=eventArgs\n-- cones: full angle in degrees; rects use the attack width; the rest are circles\nlocal cones={[331]=60,[498]=90,[720]=90,[2102]=90,[2131]=90,[2132]=90,[2183]=120}\nlocal rects={[975]=true,[1098]=true,[2126]=true}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if cones[e.aoeID] then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID]),e.heading,0,false,true)\n    elseif rects[e.aoeID] then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"630cb604-ad94-4a01-a7c4-63d48b9a0655",
								true,
							},
							
							{
								"4a3f6c78-48b4-7680-bb5e-3b62ce4bd890",
								true,
							},
						},
						name = "Draw attack",
						uuid = "5fd0fb97-d5d0-a63c-9f0e-cbc31d203a1f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or (p.localmapid~=360 and p.localmapid~=460) then return false end\nlocal ids={[497]=true,[1003]=true,[2073]=true,[2074]=true,[2104]=true,[2128]=true,[2130]=true,[331]=true,[498]=true,[720]=true,[2102]=true,[2131]=true,[2132]=true,[2183]=true,[975]=true,[1098]=true,[2126]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "4a3f6c78-48b4-7680-bb5e-3b62ce4bd890",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							360,
							460,
						},
						name = "Maps 360/460",
						uuid = "630cb604-ad94-4a01-a7c4-63d48b9a0655",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Halatali (Hard)/Draws",
			eventType = 18,
			name = "[Halatali Hard] Hazard draws",
			timeout = 1,
			uuid = "2e527212-7c1a-aed4-83cc-b1874c76ae81",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "Tam-Tara Deepcroft (Hard)",
			uuid = "ff275895-ac00-4d94-af52-82dff66509a9",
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
						actionLua = "local blacklist=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nblacklist[2393]={label='Tantrum',source='High Level Dungeons Reactions'}\nself.used=true",
						conditions = 
						{
							
							{
								"8dd91b82-994f-a67a-be91-79bd7f2e3817",
								true,
							},
							
							{
								"43cd58bb-a119-0029-8db6-d997387be4f5",
								true,
							},
						},
						name = "Apply Tam-Tara Hard blacklist",
						uuid = "43519771-2361-87a0-be53-3132a74b18c8",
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
						localmapid = 373,
						name = "Tam-Tara Hard map",
						uuid = "8dd91b82-994f-a67a-be91-79bd7f2e3817",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal e=MoogleTelegraphs.Settings.aoeIDUserBlacklist[2393]\nreturn type(e)~='table' or e.label~='Tantrum' or e.source~='High Level Dungeons Reactions'",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "43cd58bb-a119-0029-8db6-d997387be4f5",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)",
			name = "[Utility] Tam-Tara Deepcroft (Hard) - Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "6da7b610-a448-faab-b00e-4efbabb2447d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)",
			name = "AutoSim",
			uuid = "d9eb31b6-0b6c-9c9b-9be5-6f8bf2ee0d0c",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.tamtaraHardSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"05000ad3-15d0-a1f5-ab38-e36ad5c52526",
								true,
							},
							
							{
								"ee1be563-3067-c08d-889c-83d7e2c98d7c",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "a107c94c-66d3-fddb-a647-ffa717bffaaf",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "05000ad3-15d0-a1f5-ab38-e36ad5c52526",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==373 and not data.tamtaraHardSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "ee1be563-3067-c08d-889c-83d7e2c98d7c",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)/AutoSim",
			name = "[Tam-Tara Hard] Disable combat helpers",
			throttleTime = 1000,
			uuid = "f8b99db2-2d7e-7077-88c4-ae7b6dc2f082",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal plan=data.tamtaraHardPlan\nif not plan then self.used=true return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(plan.kill)\napi.addAutoSimUncertainty(0,20)\ndata.tamtaraHardForecast=data.tamtaraHardForecast or {}\ndata.tamtaraHardForecast[plan.cid]=true\nself.used=true",
						conditions = 
						{
							
							{
								"ba5a6aa5-1fb9-307e-8935-561576e97cc1",
								true,
							},
							
							{
								"c7336ddf-18b3-aa8d-8f91-4f28772cbcbd",
								true,
							},
						},
						name = "Set kill time",
						uuid = "b64cd162-d92a-67d3-8c99-189a0236eab4",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ba5a6aa5-1fb9-307e-8935-561576e97cc1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=373 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\nlocal kill={[2852]=52,[2855]=58,[2860]=113}\nif not t or not kill[t.contentid] or (data.tamtaraHardForecast and data.tamtaraHardForecast[t.contentid]) then return false end\nlocal s=TensorCore.API.TensorACR.getAutoSimTime()\nif type(s)~=\"number\" or s<0 or s>60 then return false end\ndata.tamtaraHardPlan={cid=t.contentid,kill=kill[t.contentid]}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "c7336ddf-18b3-aa8d-8f91-4f28772cbcbd",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)/AutoSim",
			name = "[Tam-Tara Hard] Set boss forecast",
			throttleTime = 500,
			uuid = "20c64053-9d5a-7439-98a8-32c6972eb60a",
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
						actionLua = "gStartCombat=false\nPlayer:SetTarget(data.tamtaraHardPick)\ndata.tamtaraHardTargets=data.tamtaraHardTargets or {}\ndata.tamtaraHardTargets[data.tamtaraHardPick]=true\nself.used=true",
						conditions = 
						{
							
							{
								"2066582e-f0ed-8850-994e-476d5801f09c",
								true,
							},
							
							{
								"d306bafb-ce61-770b-b222-fe4bd8b7a395",
								true,
							},
						},
						name = "Select boss",
						uuid = "b0e0144a-651f-2b93-8b5b-525583710c4a",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2066582e-f0ed-8850-994e-476d5801f09c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=373 or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({2852,2855,2860}) do\n    for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n        if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.tamtaraHardTargets and data.tamtaraHardTargets[boss.id]) then\n            local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then data.tamtaraHardPick=boss.id return true end\n        end\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "d306bafb-ce61-770b-b222-fe4bd8b7a395",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)/AutoSim",
			name = "[Tam-Tara Hard] Target boss before pull",
			throttleTime = 750,
			uuid = "83604681-08d7-3c23-bb17-f40ce588e482",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)",
			name = "Draws",
			uuid = "6bb9605e-7452-8ccf-8774-014b808c4dbd",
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
						actionLua = "local e=eventArgs\n-- cones: full angle in degrees (unverified); rects use the attack width; the rest are circles\nlocal cones={[912]=90,[1875]=90,[356]=90}\nlocal rects={[2406]=true,[649]=true,[701]=true}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if cones[e.aoeID] then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID]),e.heading,0,false,true)\n    elseif rects[e.aoeID] then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"540cffc7-106e-41dc-840d-bc5517d66b11",
								true,
							},
							
							{
								"687846de-fb5f-e255-8a95-b20287b63269",
								true,
							},
						},
						name = "Draw attack",
						uuid = "30980d83-9e39-6a61-a7cb-254fb9e10bb1",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=373 then return false end\nlocal ids={[585]=true,[2406]=true,[649]=true,[912]=true,[2397]=true,[740]=true,[2450]=true,[1875]=true,[356]=true,[2619]=true,[1914]=true,[701]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "687846de-fb5f-e255-8a95-b20287b63269",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 373,
						name = "Map 373",
						uuid = "540cffc7-106e-41dc-840d-bc5517d66b11",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Tam-Tara Deepcroft (Hard)/Draws",
			eventType = 18,
			name = "[Tam-Tara Hard] Hazard draws",
			uuid = "e2d5cde0-d1c5-9957-99c0-0c5ee6d72fa0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "The Sunken Temple of Qarn (Hard)",
			uuid = "90f13e99-e325-0ef2-b044-47965e3bcbe8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)",
			name = "AutoSim",
			uuid = "806fdc92-b919-b288-957e-7c9fbcebd478",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.qarnHelpers=true\nself.used=true",
						conditions = 
						{
							
							{
								"ba92acf7-9d47-40b9-a376-d311ea95c04a",
								true,
							},
							
							{
								"d4d21da4-8374-453c-81ea-a66dd54cb1a3",
								true,
							},
							
							{
								"843c8903-5b79-a91a-a686-5af93df4bf8e",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "fa4f69ca-9d73-2c99-8d3e-1b17b0aa2cf5",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=367 then return false end\nreturn not data.qarnHelpers",
						name = "Qarn Hard and event state",
						uuid = "843c8903-5b79-a91a-a686-5af93df4bf8e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							367,
						},
						name = "Map check",
						uuid = "ba92acf7-9d47-40b9-a376-d311ea95c04a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d4d21da4-8374-453c-81ea-a66dd54cb1a3",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/AutoSim",
			name = "[Qarn Hard] Disable combat helpers",
			throttleTime = 250,
			uuid = "7c8e5038-3d8e-061f-92f6-fd15bc8dabbe",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal t=api.getAutoSimTime()\nif type(t)~=\"number\" or t<0 then return end\nlocal target=TensorCore.mGetTarget()\nif not target or not target.incombat then return end\nlocal cid=target.contentid\nlocal adjudicator=cid>=3065 and cid<=3068 or cid==3070\nlocal kill=adjudicator and 106 or cid==3071 and 54.5 or cid==3075 and 86.4\nif not kill then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(kill)\napi.addAutoSimUncertainty(0,20)\nif adjudicator then\n    for _,window in ipairs({{14.156,14.656},{23.172,26.265},{45.312,45.500},{56.140,59.203},{80.218,80.781},{90.843,93.922}}) do\n        if t<window[2] then api.addAutoSimPhase(\"FullDowntime\",math.max(t,window[1]),window[2],1) end\n    end\nend\ndata.qarnForecast=true\nself.used=true",
						conditions = 
						{
							
							{
								"74483d88-f750-9f0d-895d-7bf75fda9936",
								true,
							},
							
							{
								"ccd78d25-0308-477d-8a45-3f08607947be",
								true,
							},
							
							{
								"742b98d1-c12c-ebfd-b60f-af11e1c1ce57",
								true,
							},
						},
						name = "Set boss forecast",
						uuid = "c07b0967-8d55-2b34-b0e5-b28a4eb0a859",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=367 then return false end\nreturn p.incombat and not data.qarnForecast",
						dequeueIfLuaFalse = true,
						name = "Qarn Hard and event state",
						uuid = "742b98d1-c12c-ebfd-b60f-af11e1c1ce57",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							367,
						},
						name = "Map check",
						uuid = "74483d88-f750-9f0d-895d-7bf75fda9936",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ccd78d25-0308-477d-8a45-3f08607947be",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/AutoSim",
			name = "[Qarn Hard] Set boss forecast",
			throttleTime = 250,
			uuid = "02d17f1e-3297-9b6e-a8f9-703a802f53c9",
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
						actionLua = "data.qarnForecast=nil\nlocal wave=data.qarnMummies\nif wave and wave.shape then Argus.deleteTimedShape(wave.shape) end\ndata.qarnMummies=nil\nself.used=true",
						conditions = 
						{
							
							{
								"d7964925-fad1-ff47-92dc-8b1f4006fd85",
								true,
							},
							
							{
								"a8543560-c8a6-445e-88eb-f4ae04cb677c",
								true,
							},
						},
						name = "Reset after combat",
						uuid = "7bc4ef3a-8d4d-73f6-8ca0-ddef69a92b4b",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=367 then return false end\nreturn not p.incombat and (data.qarnForecast~=nil or data.qarnMummies~=nil)",
						name = "Qarn Hard and event state",
						uuid = "a8543560-c8a6-445e-88eb-f4ae04cb677c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							367,
						},
						name = "Map check",
						uuid = "d7964925-fad1-ff47-92dc-8b1f4006fd85",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/AutoSim",
			name = "[Qarn Hard] Reset after combat",
			throttleTime = 250,
			uuid = "117c55f7-1639-215f-b3c9-ed729499e024",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.pos or ActionList:IsCasting() then return end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return end\nfor _,cid in ipairs({3071,3075}) do\n    if data.qarnTarget~=cid then\n        for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n            if boss.alive and boss.attackable and boss.targetable and boss.pos then\n                local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n                if dx*dx+dy*dy+dz*dz<=35*35 then\n                    gStartCombat=false\n                    Player:SetTarget(boss.id)\n                    data.qarnTarget=cid\n                    self.used=true\n                    return\n                end\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"e6edcae4-adfc-c138-81e3-392e34cc4b87",
								true,
							},
							
							{
								"5e434c79-90a6-4ef1-ba6a-ab8d00ccb4e4",
								true,
							},
							
							{
								"461373eb-bb47-1d8a-8696-6dbf92d0ed9f",
								true,
							},
						},
						name = "Target Emperatriz or Vicegerent before pull",
						uuid = "4a7e6a99-9973-35e8-9986-a0f6895e8b6a",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=367 then return false end\nreturn p.alive and not p.incombat",
						name = "Qarn Hard and event state",
						uuid = "461373eb-bb47-1d8a-8696-6dbf92d0ed9f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							367,
						},
						name = "Map check",
						uuid = "e6edcae4-adfc-c138-81e3-392e34cc4b87",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5e434c79-90a6-4ef1-ba6a-ab8d00ccb4e4",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/AutoSim",
			name = "[Qarn Hard] Target Emperatriz or Vicegerent before pull",
			throttleTime = 750,
			uuid = "aac72af9-be06-ceed-9226-fba694218e5f",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 3070\nlocal label = \"[High Level Dungeons] Ruins Crawler\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 367 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\nlocal state = QarnHardCrawlerDoT\n\n-- Restore the previous entry on leaving the duty or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    QarnHardCrawlerDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    QarnHardCrawlerDoT = { job = player.job }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            QarnHardCrawlerDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"bbfaa4f8-13d1-eef3-9d80-33f40436e0c4",
								true,
							},
						},
						name = "Apply or restore blacklist",
						uuid = "011f2628-c438-f57b-95f2-4ad96d5a0411",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal eligible = player.localmapid == 367 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\nlocal state = QarnHardCrawlerDoT\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or state.job ~= player.job end\nreturn eligible",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs setup or cleanup",
						uuid = "bbfaa4f8-13d1-eef3-9d80-33f40436e0c4",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/AutoSim",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 3070\nlocal label = \"[High Level Dungeons] Ruins Crawler\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 367 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\nlocal state = QarnHardCrawlerDoT\n\n-- Restore the previous entry on leaving the duty or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    QarnHardCrawlerDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            QarnHardCrawlerDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
			name = "[Qarn Hard] Ruins Crawler - DoT blacklist",
			throttleTime = 500,
			uuid = "95bf7317-e6b6-df21-ad21-1891ddd18cc3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)",
			name = "Draws",
			uuid = "04d27e51-7ec1-42f0-a766-47292e389291",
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
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if e.aoeID==3104 or e.aoeID==3106 then\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    else\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"2b175fbd-3778-9800-9ea8-5f079ee2d9dc",
								true,
							},
							
							{
								"23c81c4e-a688-8719-909c-e4fd3fa8cb96",
								true,
							},
						},
						name = "Draw damaging boss casts",
						uuid = "93e4fb83-0bdd-b7eb-9497-49554a81d3ea",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=367 then return false end\nlocal e=eventArgs\nreturn not not (p.incombat and e and (e.aoeID==2898 or e.aoeID==3104 or e.aoeID==3106 or e.aoeID==3110))",
						name = "Qarn Hard and event state",
						uuid = "23c81c4e-a688-8719-909c-e4fd3fa8cb96",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							367,
						},
						name = "Map check",
						uuid = "2b175fbd-3778-9800-9ea8-5f079ee2d9dc",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/Draws",
			eventType = 18,
			name = "[Qarn Hard] Draw damaging boss casts",
			uuid = "13de040b-d68f-8e31-a670-ea75797842fc",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal e=eventArgs\nlocal mummy=TensorCore.mGetEntity(e.entityID)\nif not p or not p.pos or not mummy or not mummy.pos then return end\nlocal now=Now()\nlocal wave=data.qarnMummies\nif not wave or now-wave.start>500 then\n    if wave and wave.shape then Argus.deleteTimedShape(wave.shape) end\n    wave={start=now,lanes={},seen={}}\n    data.qarnMummies=wave\nend\nif wave.seen[e.entityID] then self.used=true;return end\nwave.seen[e.entityID]=true\nlocal pos=mummy.pos\n-- West-edge spawns cross east. The other observed spawns cross along Z.\nlocal axis=math.abs(pos.x-100.392)<0.2 and \"z\" or \"x\"\nwave.lanes[#wave.lanes+1]={axis=axis,value=pos[axis]}\nif #wave.lanes>10 and wave.shape then\n    Argus.deleteTimedShape(wave.shape)\n    wave.shape=nil\nend\nif #wave.lanes==10 then\n    local bestX,bestZ,bestDistance\n    for x=102,130 do\n        for z=-13,13 do\n            local safe=true\n            for _,lane in ipairs(wave.lanes) do\n                local v=lane.axis==\"x\" and x or z\n                if math.abs(v-lane.value)<2.4 then safe=false;break end\n            end\n            if safe then\n                local distance=(x-p.pos.x)^2+(z-p.pos.z)^2\n                if not bestDistance or distance<bestDistance then bestX,bestZ,bestDistance=x,z,distance end\n            end\n        end\n    end\n    if bestX then\n        local drawer=TensorCore.getStaticDrawer(0x8055FF55,2)\n        wave.shape=drawer:addTimedCircle(8000,bestX,-4,bestZ,1,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"63b43b80-a7a6-327f-a5fa-b4f549a4e20f",
								true,
							},
							
							{
								"6d47d782-9513-acb2-b4e2-d5b44479f37d",
								true,
							},
						},
						name = "Mark gap in walking mummy lanes",
						uuid = "46959849-b054-8875-bccd-73f4cba173c1",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=367 then return false end\nlocal e=eventArgs\nreturn not not (p.incombat and e and e.isVisible and e.entityContentID==3076)",
						name = "Qarn Hard and event state",
						uuid = "6d47d782-9513-acb2-b4e2-d5b44479f37d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							367,
						},
						name = "Map check",
						uuid = "63b43b80-a7a6-327f-a5fa-b4f549a4e20f",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Sunken Temple of Qarn (Hard)/Draws",
			eventType = 22,
			name = "[Qarn Hard] Mark gap in walking mummy lanes",
			uuid = "17229b9c-c7bb-8de6-8623-1d2d9fc2f1c7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "The Keeper of the Lake",
			uuid = "e11e5226-acd8-b13a-93dc-3d140a68f1b8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/The Keeper of the Lake",
			name = "AutoSim",
			uuid = "daecc492-3c20-5286-bdde-ae07282e3973",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.keeperSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"553442b6-38ef-455b-b506-1385969fff6c",
								true,
							},
							
							{
								"272be13f-f6ac-113e-b18c-d34c97fb2246",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "f6fc111e-4a65-4cb3-a99c-b122b9e05353",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==1063 and not data.keeperSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "272be13f-f6ac-113e-b18c-d34c97fb2246",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "553442b6-38ef-455b-b506-1385969fff6c",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Keeper of the Lake/AutoSim",
			name = "[Keeper of the Lake] Disable combat helpers",
			throttleTime = 1000,
			timeout = 1,
			uuid = "fa65d78f-1e48-a4ec-b437-4cb89e411143",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal plan=data.keeperPlan\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(plan.kill)\napi.addAutoSimUncertainty(0,20)\ndata.keeperForecast=data.keeperForecast or {}\ndata.keeperForecast[plan.cid]=true\nself.used=true",
						conditions = 
						{
							
							{
								"2a1d1f59-242c-450b-a969-44386a3502b2",
								true,
							},
							
							{
								"3590e302-df10-bfe0-a558-a157742b9f03",
								true,
							},
						},
						name = "Set kill time",
						uuid = "09f53ea7-f31c-91fa-a7bd-da26cad21d36",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1063 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\nlocal kill={[3369]=85,[3373]=78,[3374]=170}\nif not t or not kill[t.contentid] or (data.keeperForecast and data.keeperForecast[t.contentid]) then return false end\nlocal s=TensorCore.API.TensorACR.getAutoSimTime()\nif type(s)~=\"number\" or s<0 or s>60 then return false end\ndata.keeperPlan={cid=t.contentid,kill=kill[t.contentid]}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "3590e302-df10-bfe0-a558-a157742b9f03",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2a1d1f59-242c-450b-a969-44386a3502b2",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Keeper of the Lake/AutoSim",
			name = "[Keeper of the Lake] Set boss forecast",
			throttleTime = 500,
			timeout = 1,
			uuid = "49bb2310-d3ef-3a83-98c6-ca3ca43e6998",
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
						actionLua = "gStartCombat=false\nPlayer:SetTarget(data.keeperPick)\ndata.keeperTargets=data.keeperTargets or {}\ndata.keeperTargets[data.keeperPick]=true\nself.used=true",
						conditions = 
						{
							
							{
								"ce3f156e-0225-4e75-bc20-9e71f1233c9d",
								true,
							},
							
							{
								"2593cf62-f342-392f-b434-6085a7b87eb0",
								true,
							},
						},
						name = "Select boss",
						uuid = "83599294-bafe-33e1-baa3-34132a2c1c3b",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1063 or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({3369,3373,3374}) do\n    for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n        if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.keeperTargets and data.keeperTargets[boss.id]) then\n            local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then data.keeperPick=boss.id return true end\n        end\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "2593cf62-f342-392f-b434-6085a7b87eb0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ce3f156e-0225-4e75-bc20-9e71f1233c9d",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Keeper of the Lake/AutoSim",
			name = "[Keeper of the Lake] Target boss before pull",
			throttleTime = 750,
			timeout = 1,
			uuid = "c14aa8cb-d4d4-18d9-adda-9ce5eb212d4b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/The Keeper of the Lake",
			name = "Draws",
			uuid = "b70ce5ca-b005-9bb3-9f61-7dce29dc6ee7",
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
						actionLua = "local e=eventArgs\n-- cones: full angle in degrees; donuts: inner radius; rects use the attack width\nlocal cones={[518]=120,[527]=120,[566]=90,[720]=90,[2475]=90,[3389]=120}\nlocal rects={[526]=true,[1433]=true,[3480]=true,[3481]=true}\nlocal donuts={[29287]=6,[29288]=12}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if cones[e.aoeID] then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID]),e.heading,0,false,true)\n    elseif donuts[e.aoeID] then\n        drawer:addTimedDonut(ms,e.x,e.y,e.z,donuts[e.aoeID],e.aoeLength,0,false,true)\n    elseif rects[e.aoeID] then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"3d967d89-cef3-4f80-a8e1-2e987e8b7f7b",
								true,
							},
							
							{
								"a293dbfc-0d6c-00c7-bcb2-08bcc30aebe3",
								true,
							},
						},
						name = "Draw attack",
						uuid = "beef233a-e375-1b1f-ad14-d64b3deb6ac8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1063 then return false end\nlocal ids={[516]=true,[1305]=true,[2335]=true,[2476]=true,[3392]=true,[3482]=true,[3515]=true,[29275]=true,[29286]=true,[518]=true,[527]=true,[566]=true,[720]=true,[2475]=true,[3389]=true,[526]=true,[1433]=true,[3480]=true,[3481]=true,[29287]=true,[29288]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "a293dbfc-0d6c-00c7-bcb2-08bcc30aebe3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1063,
						name = "Map 1063",
						uuid = "3d967d89-cef3-4f80-a8e1-2e987e8b7f7b",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/The Keeper of the Lake/Draws",
			eventType = 18,
			name = "[Keeper of the Lake] Hazard draws",
			timeout = 1,
			uuid = "3d701c77-c682-a8b3-b902-e7e60792ce77",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "Amdapor Keep (Hard)",
			uuid = "6be89c03-9c12-7d25-b4e5-19e03a55b2d8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)",
			name = "AutoSim",
			uuid = "7ab87992-fa05-f95b-98c3-08da29def3ba",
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
						actionLua = "-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not AmdaporHardAutoSimConfig or AmdaporHardAutoSimConfig.fileApiVersion~=1 then\n    local C = AmdaporHardAutoSimConfig or {\n        enabled=true, movement=true, returnField=false, trash=true, poolFinal=true,\n        killOverride=true, kill3272=72.4, kill3274=91.7, kill0=91.7,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill3272\",\"kill3274\",\"kill0\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\AmdaporHard.AutoSim.lua]]\n    if not AmdaporHardAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill3272=math.max(15,math.min(1200,C.kill3272))\n    C.kill3274=math.max(15,math.min(1200,C.kill3274))\n    C.kill0=math.max(15,math.min(1200,C.kill0))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    AmdaporHardAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif AmdaporHardAutoSimConfig.poolFinal==nil then\n AmdaporHardAutoSimConfig.poolFinal=true\n table.insert(AmdaporHardAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- Runs after native map 189, map and combat gates; no timeline timer is used.\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=189 or not p.incombat then self.used=true;return end\nlocal isCaster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\ngStartCombat = false\nlocal helpers = AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled = false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled = false end\nlocal C=AmdaporHardAutoSimConfig\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t<0 then return end -- readiness wait, not completion\nif data.amdaporhard_autosim then self.used=true;return end\nlocal S={enabled=C.enabled,movement=C.movement and isCaster,returnField=false,trash=C.trash,\n    killOverride=C.killOverride,kill3272=C.kill3272,kill3274=C.kill3274,kill0=C.kill0,\n    unexpectedPct=C.unexpectedPct,uncertainty=C.uncertainty,buffEnabled=C.buffEnabled,\n    buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,\n    boss=0,origin=0,counts={},phases={},phaseCount=0,anchorsSeen=0,setup=true}\ndata.amdaporhard_autosim=S\n-- Filled by the evidence builder; tables are allocated once per combat.\nS.definitions={[3272]={[\"name\"]=\"Anchag\",[\"anchors\"]={[3167]={22.515,66.859},[3166]={36.312,55.625}},[\"movement\"]={{23,25}}},[3274]={[\"name\"]=\"Boogyman\",[\"anchors\"]={[3169]={5.204,25.172},[3171]={13.094}},[\"movement\"]={{13,16}}}}\n\nfunction S.add(kind,a,b,value,relative)\n    if b<=a or a>=1200 then return end\n    b=math.min(b,1200)\n    local id=A.addAutoSimPhase(kind,a,b,value)\n    if id then\n        S.phaseCount=S.phaseCount+1\n        S.phases[S.phaseCount]={id=id,kind=kind,a=a,b=b,value=value,relative=relative}\n    end\nend\n\nfunction S.startBoss(cid,entityID,origin,now)\n    local def=S.definitions[cid]\n    if not def or S.boss~=0 or not S.enabled then return end\n    gStartCombat=false\n    S.boss=cid;S.entityID=entityID;S.origin=origin\n    A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100)\n    if S.killOverride then\n        A.setAutoSimKillTime(math.min(1200,origin+S[\"kill\"..cid]))\n        A.addAutoSimUncertainty(now,10) -- one normal-party sample: do not claim exact kill timing\n    end\n    -- Keep automatic kill uncertainty by default. Do not invent forced target downtime.\n    -- Only owned movement/field phases are authored; AoE counts and DoT targets stay live.\n    if S.movement then\n        for i=1,#def.movement do\n            local w=def.movement[i]\n            local a,b=origin+w[1],origin+w[2]\n            if b>now then\n                a=math.max(a,now)\n                S.add(\"CasterDowntime\",a,b,1,true)\n                if S.returnField then S.add(\"GroundFieldMovement\",b,b+0.2,2,true) end\n            end\n        end\n    end\n    if S.buffEnabled and S.buffPct>0 then\n        local a=origin+S.buffFirst\n        while a<1200 do\n            if a+S.buffDuration>now then S.add(\"RaidBuff\",math.max(a,now),a+S.buffDuration,1+S.buffPct/100,false) end\n            a=a+S.buffPeriod\n        end\n    end\n    C.status=\"Active: \"..def.name..\". Kill estimate: \"..(S.killOverride and \"manual\" or \"automatic\")\nend\n\nfunction S.channel(args)\n    if not S.enabled then return end\n    local cid=args.entityContentID\n    local def=S.definitions[cid]\n    if not def then return end\n    local aid=args.spellID\n    if aid==34780 then aid=34779 end\n    local anchors=def.anchors[aid]\n    if not anchors then return end -- stable boss cast identity before API work\n    if S.boss~=0 and (S.boss~=cid or S.entityID~=args.entityID) then return end\n    local valid,now=pcall(A.getAutoSimTime)\n    if not valid or type(now)~=\"number\" or now<0 or now>=1200 then return end\n    local n=(S.counts[aid] or 0)+1\n    local expected=anchors[n]\n    if not expected then return end\n    if S.boss==0 and math.abs(now-expected)>2 then return end\n    S.counts[aid]=n\n    if S.boss==0 then S.startBoss(cid,args.entityID,now-expected,now) end\n    if S.boss~=cid then return end\n    local candidate=now-expected\n    -- If enabled mid-boss, do not match a late repeat to the first occurrence.\n    if math.abs(candidate-S.origin)>2 then return end\n    local shift=candidate-S.origin\n    S.anchorsSeen=S.anchorsSeen+1\n    if math.abs(shift)<0.15 then return end\n    -- Remove every future owned phase before reinsertion, avoiding transient overlaps.\n    local movementEnd=now\n    local fieldEnd=now\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.relative and phase.id and phase.a>now+0.05 then\n            A.removeAutoSimPhase(phase.id);phase.id=nil;phase.pending=true\n        elseif phase.id and phase.a<=now+0.05 and phase.b>now then\n            if phase.kind==\"CasterDowntime\" then movementEnd=phase.b end\n            if phase.kind==\"GroundFieldMovement\" then fieldEnd=phase.b end\n        end\n    end\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.pending then\n            phase.pending=false\n            local a,b=phase.a+shift,phase.b+shift\n            local minimum=phase.kind==\"CasterDowntime\" and movementEnd or math.max(fieldEnd,movementEnd)\n            a=math.max(a,minimum,now+0.05)\n            if b>a then\n                phase.id=A.addAutoSimPhase(phase.kind,a,b,phase.value)\n                phase.a=a;phase.b=b\n                if phase.kind==\"CasterDowntime\" then movementEnd=b else fieldEnd=b end\n            end\n        end\n    end\n    S.origin=candidate\nend\n\nif S.enabled then\n    local target=TensorCore.mGetTarget()\n    if target and S.definitions[target.contentid] and target.attackable and target.incombat then\n        -- Near pull start, zero is the combat-clock origin; later setup waits for an anchor.\n        if t<=5 then S.startBoss(target.contentid,target.id,0,t) end\n    end\n    if S.boss==0 and S.trash then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"36d63027-9150-6be0-a5ca-47756783e6eb",
								true,
							},
							
							{
								"dbe530e9-e4c8-8cc4-9020-46d5fc7f65bb",
								true,
							},
							
							{
								"2a5cf049-9e64-4e79-81bf-17038f3948d6",
								true,
							},
							
							{
								"95adc280-0c38-76fa-89ab-31654a7b0dbf",
								true,
							},
						},
						name = "Set up this combat",
						uuid = "752224ac-d050-577d-b20a-e449fb1c7dd3",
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
						localmapid = 189,
						name = "Amdapor Keep (Hard)/AutoSim",
						uuid = "dbe530e9-e4c8-8cc4-9020-46d5fc7f65bb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and p.incombat and data.amdaporhard_autosim == nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "95adc280-0c38-76fa-89ab-31654a7b0dbf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							189,
						},
						name = "Map check",
						uuid = "36d63027-9150-6be0-a5ca-47756783e6eb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2a5cf049-9e64-4e79-81bf-17038f3948d6",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)/AutoSim",
			name = "Set up this combat",
			throttleTime = 500,
			timeout = 3,
			uuid = "12403807-e0fc-5e35-b18c-c1df987bf59c",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not AmdaporHardAutoSimConfig or AmdaporHardAutoSimConfig.fileApiVersion~=1 then\n    local C = AmdaporHardAutoSimConfig or {\n        enabled=true, movement=true, returnField=false, trash=true, poolFinal=true,\n        killOverride=true, kill3272=72.4, kill3274=91.7, kill0=91.7,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill3272\",\"kill3274\",\"kill0\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\AmdaporHard.AutoSim.lua]]\n    if not AmdaporHardAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill3272=math.max(15,math.min(1200,C.kill3272))\n    C.kill3274=math.max(15,math.min(1200,C.kill3274))\n    C.kill0=math.max(15,math.min(1200,C.kill0))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    AmdaporHardAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif AmdaporHardAutoSimConfig.poolFinal==nil then\n AmdaporHardAutoSimConfig.poolFinal=true\n table.insert(AmdaporHardAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- GUI submission belongs only in OnDraw. Native Map ID gates precede it.\nlocal C=AmdaporHardAutoSimConfig\nlocal visible=GUI:Begin(\"Amdapor Keep (Hard) - AutoSim\")\nif visible then\n    GUI:TextWrapped(\"Four-player dungeon. Changes are saved and apply next combat.\")\n    local v,changed=GUI:Checkbox(\"Enable boss forecasts\",C.enabled)\n    if changed then C.enabled=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Enable the three boss forecasts. Cooldowns and potions remain controlled by your ACR.\") end\n    v,changed=GUI:Checkbox(\"Movement forecasts\",C.movement)\n    if changed then C.movement=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Short repositioning estimates from your logged positions, anchored to boss casts. These are predictions, not automatic movement.\") end\n    v,changed=GUI:Checkbox(\"Predict return to Ley Lines (BLM only)\",C.returnField)\n    if changed then C.returnField=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Predict re-entry shortly after each estimated move. Assumes you return when safe; this does not move the character.\") end\n    v,changed=GUI:Checkbox(\"Apply movement reserve to trash\",C.trash)\n    if changed then C.trash=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Use the extra movement allowance on wall-to-wall pulls. Trash lifetime, target count and cooldown use remain automatic.\") end\n    v,changed=GUI:InputFloat(\"Extra movement (%)\",C.unexpectedPct,1,5,\"%.1f\")\n    if changed then C.unexpectedPct=math.max(0,math.min(30,v));C.save() end\n    if GUI:CollapsingHeader(\"Boss kill estimates\") then\n        GUI:TextWrapped(\"Automatic by default. The optional values below come from one four-player run, not the slower Duty Support samples.\")\n        v,changed=GUI:Checkbox(\"Override automatic kill estimates\",C.killOverride)\n        if changed then C.killOverride=v;C.save() end\n        v,changed=GUI:InputFloat(\"Anchag (seconds)\",C.kill3272,5,15,\"%.1f\")\n        if changed then C.kill3272=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Boogyman (seconds)\",C.kill3274,5,15,\"%.1f\")\n        if changed then C.kill3274=math.max(15,math.min(1200,v));C.save() end\n        if changed then C.kill0=math.max(15,math.min(1200,v));C.save() end\n    end\n    v,changed=GUI:Checkbox(\"Hold offensive cooldowns on final trash (all jobs)\",C.poolFinal)\n    if changed then C.poolFinal=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Recognizes the last pack before each boss and temporarily turns off the current job’s CD switch. Radiant Finale is explicitly held too. Your previous CD setting is restored when pooling ends; songs keep their own control.\") end\n    local shared=DungeonAutoSimShared\n    if shared then\n        v,changed=GUI:SliderInt(\"Hold new boss cooldowns below HP (%) - shared\",shared.lateHP,0,20)\n        if changed then shared.lateHP=v;shared.save() end\n        if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared across these nine dungeons and all jobs. At this boss HP, stop starting offensive cooldowns; normal attacks continue. 0 disables this rule. Default 8%. Defensive controls and songs keep their own settings.\") end\n    end\n    v,changed=GUI:Checkbox(\"Forecast future party buffs\",C.buffEnabled)\n    if changed then C.buffEnabled=v;C.save() end\n    v,changed=GUI:SliderFloat(\"Combined damage bonus (%)\",C.buffPct,0,50,\"%.1f%%\",1)\n    if changed then C.buffPct=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Optional planning estimate. Zero adds no future buff windows. AST/DNC timing varies; sustained Standard Finish and Devilment should not be treated as a universal periodic damage bonus.\") end\n    GUI:Text(\"Party buff timing\")\n    GUI:TextWrapped(C.buffEnabled and \"Forecast enabled. Times are seconds from boss pull.\" or \"Forecast disabled. These values apply only when the party buff forecast is enabled.\")\n        v,changed=GUI:InputFloat(\"First buff (seconds)\",C.buffFirst,1,5,\"%.1f\")\n        if changed then C.buffFirst=math.max(0,math.min(600,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff duration (seconds)\",C.buffDuration,1,5,\"%.1f\")\n        if changed then C.buffDuration=math.max(1,math.min(C.buffPeriod-1,60,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff interval (seconds)\",C.buffPeriod,5,30,\"%.1f\")\n        if changed then C.buffPeriod=math.max(C.buffDuration+1,math.min(600,v));C.save() end\n    GUI:Separator()\n    GUI:TextWrapped(C.status)\n    if C.poolStatus then GUI:TextWrapped(C.poolStatus) end\n do\n local h=DungeonProfilePooling\n if h then\nlocal key=\"highleveldungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\n GUI:Separator()\n GUI:Text(\"Dungeon holds\")\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\n DungeonPullGather.gui()\n end\n end\n\nend\nGUI:End()\nself.used=true",
						conditions = 
						{
							
							{
								"6d9f7b70-cb50-7ef9-b7b1-c2105649e555",
								true,
							},
							
							{
								"ed38e116-6008-61af-a574-112913410be8",
								true,
							},
							
							{
								"5a00463b-b4fc-412e-bfc4-534bd2748657",
								true,
							},
						},
						name = "Settings",
						uuid = "370b45dd-1ad7-9cad-beeb-a94503557313",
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
						localmapid = 189,
						name = "Amdapor Keep (Hard)/AutoSim",
						uuid = "ed38e116-6008-61af-a574-112913410be8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							189,
						},
						name = "Map check",
						uuid = "6d9f7b70-cb50-7ef9-b7b1-c2105649e555",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5a00463b-b4fc-412e-bfc4-534bd2748657",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)/AutoSim",
			eventType = 13,
			name = "Settings",
			timeout = 3,
			uuid = "fd08dcfa-e6aa-5d02-bc07-f835fd412c14",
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
						actionLua = "data.amdaporhard_autosim=nil\nself.used=true",
						conditions = 
						{
							
							{
								"f1dc618b-5a87-78a1-8835-2ff3f5a3f1ee",
								true,
							},
							
							{
								"44745671-5a38-d595-9c9a-779c76a64a8e",
								true,
							},
							
							{
								"8b5e53e9-ab3a-44af-81e8-77b076979e6b",
								true,
							},
						},
						name = "Reset between combats",
						uuid = "b96be9a3-4381-4392-838c-3efad685c81b",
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
						localmapid = 189,
						name = "Amdapor Keep (Hard)/AutoSim",
						uuid = "44745671-5a38-d595-9c9a-779c76a64a8e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and not p.incombat and data.amdaporhard_autosim ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "8b5e53e9-ab3a-44af-81e8-77b076979e6b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							189,
						},
						name = "Map check",
						uuid = "f1dc618b-5a87-78a1-8835-2ff3f5a3f1ee",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)/AutoSim",
			name = "Reset between combats",
			throttleTime = 500,
			timeout = 3,
			uuid = "d1337e0d-fcc5-a423-81b0-2f3361b0e0c3",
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
						actionLua = "data.amdaporhard_autosim.channel(eventArgs)\nself.used=true",
						conditions = 
						{
							
							{
								"14f90c56-b11d-d745-84f3-f28e33468b0d",
								true,
							},
							
							{
								"a4c6597e-c293-8046-8ab5-9b8851ae28aa",
								true,
							},
							
							{
								"57adeeb6-fbbb-4d7b-a571-e023e94ecd72",
								true,
							},
							
							{
								"b4086dda-9ce9-ecac-b571-fde8428e9ba9",
								true,
							},
						},
						name = "Boss cast anchors",
						uuid = "e4745c9b-be9c-3686-b46f-5f61d000f1af",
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
						localmapid = 189,
						name = "Amdapor Keep (Hard)/AutoSim",
						uuid = "a4c6597e-c293-8046-8ab5-9b8851ae28aa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.amdaporhard_autosim\nif not s or not s.enabled then return false end\nlocal e=eventArgs\nreturn (e.entityContentID==3272 and (e.spellID==3167 or e.spellID==3166)) or (e.entityContentID==3274 and (e.spellID==3169 or e.spellID==3171))",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "b4086dda-9ce9-ecac-b571-fde8428e9ba9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							189,
						},
						name = "Map check",
						uuid = "14f90c56-b11d-d745-84f3-f28e33468b0d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "57adeeb6-fbbb-4d7b-a571-e023e94ecd72",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)/AutoSim",
			eventType = 3,
			name = "Boss cast anchors",
			timeout = 3,
			uuid = "a531e2fb-a578-5ad8-8b63-cdb56f25a78b",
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
						actionLua = "data.amdaporhard_final_trash = true\nself.used = true",
						conditions = 
						{
							
							{
								"dd68fea8-b8d1-43a6-b78e-5032c18bc27c",
								true,
							},
							
							{
								"5308f4be-0d64-c047-ba32-daaa60c134fd",
								true,
							},
							
							{
								"a6d80376-6bf0-4c36-9c56-57a6c6f8b9b8",
								true,
							},
							
							{
								"400509d1-4d43-32e4-9c35-885164611206",
								true,
							},
						},
						name = "Reserve cooldowns on confirmed final trash",
						uuid = "bcb50079-63a5-9a41-8b09-643915637abb",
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
						localmapid = 189,
						name = "Amdapor Keep (Hard)/AutoSim",
						uuid = "5308f4be-0d64-c047-ba32-daaa60c134fd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=AmdaporHardAutoSimConfig\nlocal s=data.amdaporhard_autosim\nif not p or not p.incombat or not c or not c.enabled or not c.poolFinal or not s or s.boss~=0 then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.incombat then return false end\nreturn t.contentid==3256 or t.contentid==3262",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "400509d1-4d43-32e4-9c35-885164611206",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							189,
						},
						name = "Map check",
						uuid = "dd68fea8-b8d1-43a6-b78e-5032c18bc27c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a6d80376-6bf0-4c36-9c56-57a6c6f8b9b8",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)/AutoSim",
			name = "Recognize final trash before bosses",
			throttleTime = 500,
			timeout = 3,
			uuid = "c6a745d0-a0f0-6b61-8151-725d5758e553",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)",
			name = "Draws",
			uuid = "21d64702-a47b-f00b-89f4-e0c8a836663b",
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
						actionLua = "local e=eventArgs\nlocal shapes={[3167]={\"Rect\",0}}\nlocal shape=shapes[e.aoeID]\nlocal ms=e.startTime+e.duration*1000-Now()\nif ms>0 and ms<20000 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if shape[1]==\"Circle\" then\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,shape[2],0,false,true)\n    elseif e.aoeWidth>0 and e.aoeLength>0 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"03b5ee01-a082-04c3-88ab-f77df0066d2e",
								true,
							},
							
							{
								"397cf419-4f81-4a75-9528-ab1c30d4a44c",
								true,
							},
							
							{
								"99fa533f-6d93-4626-8b8c-fbc5a98f297c",
								true,
							},
						},
						name = "Selected attack telegraphs",
						uuid = "395a4179-90c3-5974-9c07-0ba028e6b66b",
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
						localmapid = 189,
						name = "Amdapor Keep (Hard)/Draws",
						uuid = "397cf419-4f81-4a75-9528-ab1c30d4a44c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn not e.friendly and (e.aoeID==3167)",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "99fa533f-6d93-4626-8b8c-fbc5a98f297c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							189,
						},
						name = "Map check",
						uuid = "03b5ee01-a082-04c3-88ab-f77df0066d2e",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Amdapor Keep (Hard)/Draws",
			eventType = 18,
			name = "Selected attack telegraphs",
			timeout = 3,
			uuid = "7a640846-3daa-f1d6-a307-ce13b1a40d60",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "Brayflox's Longstop (Hard)",
			uuid = "9a46e448-abea-e279-83c9-714bc0becb11",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)",
			name = "AutoSim",
			uuid = "eeef2d49-5490-7b5e-84e2-005801224ab6",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.brayfloxHardSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"914625b5-f261-76e4-b814-f1593aa188c0",
								true,
							},
							
							{
								"e118d085-543f-b837-aa11-0e1f812c4b43",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "28f7fbdb-a17e-40e5-9ccd-72b611d9c707",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "914625b5-f261-76e4-b814-f1593aa188c0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==362 and not data.brayfloxHardSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "e118d085-543f-b837-aa11-0e1f812c4b43",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/AutoSim",
			name = "[Brayflox Hard] Disable combat helpers",
			throttleTime = 1000,
			uuid = "be595144-22f6-9b69-89cc-f74f063c8630",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal plan=data.brayfloxHardPlan\nif not plan then self.used=true return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(plan.kill)\napi.addAutoSimUncertainty(0,20)\nif plan.cid==2547 then\n    -- Gobmachine goes untargetable while its bombs roll (logged at 31-67 s and 85-121 s after the pull)\n    local now=api.getAutoSimTime()\n    for _,w in ipairs({{31,67},{85,121}}) do\n        if w[2]>now then api.addAutoSimPhase('FullDowntime',math.max(now,w[1]),w[2],1) end\n    end\nend\ndata.brayfloxHardForecast=data.brayfloxHardForecast or {}\ndata.brayfloxHardForecast[plan.cid]=true\nself.used=true",
						conditions = 
						{
							
							{
								"524e36e1-7788-b114-999b-2fe719e90bbd",
								true,
							},
							
							{
								"e914af4c-381b-7fa7-b14a-146320ca34a7",
								true,
							},
						},
						name = "Set kill time and bomb downtime",
						uuid = "200c76ad-d669-eece-90cb-d51eded904b1",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "524e36e1-7788-b114-999b-2fe719e90bbd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=362 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\n-- Illuminati Commander, Magitek Vangob G-III, Gobmachine G-VI (one sampled clear each, 06-12-2026)\nlocal kill={[2548]=44,[2549]=46,[2547]=134}\nif not t or not kill[t.contentid] or (data.brayfloxHardForecast and data.brayfloxHardForecast[t.contentid]) then return false end\nlocal s=TensorCore.API.TensorACR.getAutoSimTime()\nif type(s)~=\"number\" or s<0 or s>60 then return false end\ndata.brayfloxHardPlan={cid=t.contentid,kill=kill[t.contentid]}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "e914af4c-381b-7fa7-b14a-146320ca34a7",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/AutoSim",
			name = "[Brayflox Hard] Set boss forecast",
			throttleTime = 500,
			uuid = "fa2bbdef-6dce-a2a5-9f3e-d50bc37b824e",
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
						actionLua = "gStartCombat=false\nPlayer:SetTarget(data.brayfloxHardPick)\ndata.brayfloxHardTargets=data.brayfloxHardTargets or {}\ndata.brayfloxHardTargets[data.brayfloxHardPick]=true\nself.used=true",
						conditions = 
						{
							
							{
								"c37195d7-85d6-cf63-acda-fe52c8aa4793",
								true,
							},
							
							{
								"d4e20c37-e4ae-3c3a-8651-af5209afbc59",
								true,
							},
						},
						name = "Select boss",
						uuid = "aa44f102-eaf2-5648-b257-ff340087ccb1",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c37195d7-85d6-cf63-acda-fe52c8aa4793",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=362 or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({2548,2549,2547}) do\n    for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n        if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.brayfloxHardTargets and data.brayfloxHardTargets[boss.id]) then\n            local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then data.brayfloxHardPick=boss.id return true end\n        end\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "d4e20c37-e4ae-3c3a-8651-af5209afbc59",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/AutoSim",
			name = "[Brayflox Hard] Target boss before pull",
			throttleTime = 750,
			uuid = "47c65e9f-841e-47f7-b42c-396b36202a71",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal id,label=2656,'[Dungeon add] Illuminati Glider'\nlocal s=BrayfloxGliderDoT\nif s then\n    -- Vangob fight over, duty left or job changed: restore only the entry this reaction owns.\n    local saved=s.saved\n    if saved then\n        local e=saved.entry\n        if e.enabled and e.allowIfTarget==false and e.allowSmartDoT==false then\n            if saved.created then\n                e.enabled=false\n                if p.job==s.job and api.getBlacklistEntry(id) then\n                    local current=api.addBlacklistEntry(id)\n                    if current==e and current.name==label then api.deleteBlacklistEntry(id) end\n                end\n            else\n                e.enabled=saved.enabled\n                e.allowIfTarget=saved.allowIfTarget\n                e.allowSmartDoT=saved.allowSmartDoT\n            end\n        end\n    end\n    BrayfloxGliderDoT=nil\n    self.used=true\n    return\nend\n-- Recorded before the attempt so an unsupported ACR is not retried every update.\ns={job=p.job}\nBrayfloxGliderDoT=s\nlocal supported,exists=pcall(api.getBlacklistEntry,id)\nif supported then\n    local ok,e=pcall(api.addBlacklistEntry,id,label)\n    if ok and e then\n        s.saved={entry=e,created=not exists,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\n        e.enabled=true\n        e.allowIfTarget=false\n        e.allowSmartDoT=false\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"45ac4d5e-c16c-ceec-8b6b-cbd4be3c07d0",
								true,
							},
						},
						name = "Apply or restore Glider blacklist",
						uuid = "3e4e321f-b15c-2cf3-9f0a-e02699b2f9b8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p then return false end\nlocal s=BrayfloxGliderDoT\nlocal j=p.job\nif p.localmapid~=362 or not (j==23 or j==25 or j==34 or j==39) then return s~=nil end\nlocal active=false\nif p.incombat then\n    for _,e in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=2549}) or {}) do\n        if e.alive and e.incombat then active=true break end\n    end\nend\nif s then return (not active) or s.job~=j end\nreturn active",
						dequeueIfLuaFalse = true,
						name = "Vangob fight on a DoT job, or owned cleanup",
						uuid = "45ac4d5e-c16c-ceec-8b6b-cbd4be3c07d0",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/AutoSim",
			name = "[Brayflox Hard] Illuminati Glider DoT blacklist during Magitek Vangob (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "bbbacef2-1a65-784d-8fbb-ee8b90cba373",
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
						actionLua = "if data.brayfloxBombPick then Player:SetTarget(data.brayfloxBombPick) end\ndata.brayfloxBombPick=nil\nself.used=true",
						conditions = 
						{
							
							{
								"199c2141-4b9d-1abe-abed-d6f85fabc4d9",
								true,
							},
							
							{
								"a5f4ab94-a694-3d0c-862d-f2561388847a",
								true,
							},
						},
						name = "Target bomb",
						uuid = "9da0e290-f009-524f-a666-06f350615fc9",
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
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "199c2141-4b9d-1abe-abed-d6f85fabc4d9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=362 or not p.alive or not p.incombat or not p.pos then return false end\n-- Bomb HP never drops; hitting it only pushes it. Pick by distance, never by HP.\nlocal best,bestD,cur,curD\nlocal t=TensorCore.mGetTarget()\nfor _,e in pairs(TensorCore.entityList(\"contentid=1385\") or {}) do\n    if e.alive and e.targetable and e.attackable and e.pos then\n        local d=(e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2\n        if d<=15*15 and (not best or d<bestD) then best,bestD=e,d end\n        if t and e.id==t.id then cur,curD=e,d end\n    end\nend\nif not best then return false end\n-- keep the current bomb while it is still threatening and about as close (avoids flicking)\nif cur and curD<=15*15 and math.sqrt(curD)<=math.sqrt(bestD)+1.5 then return false end\ndata.brayfloxBombPick=best.id\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Closer bomb than current target",
						uuid = "a5f4ab94-a694-3d0c-862d-f2561388847a",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/AutoSim",
			name = "[Brayflox Hard] Target nearest rolling Bomb to push it away",
			throttleTime = 300,
			uuid = "892e0be4-07d4-805e-b916-8a16725f3131",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)",
			name = "Draws",
			uuid = "f45b571e-1912-491b-80ba-d39aba67a71c",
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
						actionLua = "local e=eventArgs\n-- rects: Burst (Hot Cross Bomb lines) and Drill Cannons; the rest are circles\nlocal rects={[1923]=true,[1940]=true}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if rects[e.aoeID] then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"611d7b25-67ff-47e6-b35c-38fd5bb756ae",
								true,
							},
							
							{
								"df212625-3d4b-654c-b7f4-40136c819473",
								true,
							},
						},
						name = "Draw attack",
						uuid = "7227c7c5-56f9-6d27-b11b-0b9c2be8c28f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=362 then return false end\nlocal ids={[2140]=true,[1923]=true,[2182]=true,[1940]=true,[1921]=true,[2177]=true,[1932]=true,[1935]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "df212625-3d4b-654c-b7f4-40136c819473",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 362,
						name = "Map 362",
						uuid = "611d7b25-67ff-47e6-b35c-38fd5bb756ae",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/Draws",
			eventType = 18,
			name = "[Brayflox Hard] Hazard draws",
			uuid = "133400aa-e5d8-ec40-b3c6-84bf439880da",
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
						actionLua = "-- Bombs roll for ~14 s before Burst (12y, 0.7 s cast); follow them so the warning is early.\nlocal list=data.brayfloxBombs\nif not list then self.used=true return end\nlocal drawer=TensorCore.getStaticDrawer(0x403333FF,2)\nfor _,pos in ipairs(list) do\n    drawer:addTimedCircle(200,pos.x,pos.y,pos.z,12,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"58b812cc-6404-f3e5-9d25-7db07bc7b74b",
								true,
							},
						},
						name = "Draw 12y blast around each bomb",
						uuid = "48401ed1-c94c-ac1f-afad-b3b50d5662c2",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=362 or not p.incombat then return false end\nlocal list={}\nfor _,e in pairs(TensorCore.entityList(\"contentid=1385\") or {}) do\n    if e.alive and e.targetable and e.pos then list[#list+1]=e.pos end\nend\ndata.brayfloxBombs=list\nreturn #list>0",
						dequeueIfLuaFalse = true,
						name = "Live Gobmachine bombs",
						uuid = "58b812cc-6404-f3e5-9d25-7db07bc7b74b",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Brayflox's Longstop (Hard)/Draws",
			name = "[Brayflox Hard] Rolling Bomb blast radius",
			throttleTime = 100,
			uuid = "a0b0d269-1bf9-9274-8fb2-bfe210307fba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn",
			name = "Hullbreaker Isle (Hard)",
			uuid = "39a0542d-ba2e-8093-bd1d-c3d39b87eb65",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Hullbreaker Isle (Hard)",
			name = "AutoSim",
			uuid = "3e280e7e-3a26-37ec-8c77-5136a6a803ae",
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
						actionLua = "gStartCombat=false\nlocal s=AnyoneCore and AnyoneCore.Settings\nif s then\n if s.DutyHelper then s.DutyHelper.enabled=false end\n if s.PrepullHelper then s.PrepullHelper.enabled=false end\nend\ndata.hullSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"6bd25e2d-ce19-6510-952e-b8be346f1f1f",
								true,
							},
							
							{
								"d5ac9448-d4e1-a75b-9280-aaea537103d1",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "138c8f9c-a40a-cdfa-848b-b73f8e3d7cc1",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==557 and not data.hullSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "d5ac9448-d4e1-a75b-9280-aaea537103d1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6bd25e2d-ce19-6510-952e-b8be346f1f1f",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Hullbreaker Isle (Hard)/AutoSim",
			name = "[Hullbreaker Hard] Disable combat helpers",
			throttleTime = 1000,
			uuid = "e306399a-83e3-5962-b4dc-78c18be2aa28",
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
						actionLua = "self.used=true\nlocal api=TensorCore.API.TensorACR\nlocal t=TensorCore.mGetTarget()\nif not t then return end\nlocal id=t.contentid\n-- Ymir; Slafyrsyn into Mistbeard (one clear, 08-12-2026)\nlocal kill=({[4911]=80,[4913]=96})[id]\nlocal now=api.getAutoSimTime()\nif not kill or type(now)~='number' or now<0 or now>30 then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases('FullDowntime')\napi.setAutoSimKillTime(kill)\napi.addAutoSimUncertainty(0,20)\nif id==4913 then api.addAutoSimPhase('FullDowntime',33,37) end\ndata.hullForecast=data.hullForecast or {}\ndata.hullForecast[id]=true",
						conditions = 
						{
							
							{
								"9ce22844-d869-1810-909d-26720946def6",
								true,
							},
							
							{
								"89492889-8ab5-287a-aee5-d1248c05032c",
								true,
							},
						},
						name = "Set kill time",
						uuid = "715c1bdc-59a3-2212-94a1-d0cb05f66c17",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=557 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\nlocal id=t and t.contentid\nreturn not not ((id==4911 or id==4913) and not (data.hullForecast and data.hullForecast[id]))",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "89492889-8ab5-287a-aee5-d1248c05032c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9ce22844-d869-1810-909d-26720946def6",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Hullbreaker Isle (Hard)/AutoSim",
			name = "[Hullbreaker Hard] Set boss forecast",
			throttleTime = 500,
			uuid = "ea472b1c-2889-6468-b353-120bc69be769",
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
						actionLua = "self.used=true\nif not data.hullPick then return end\nlocal p=TensorCore.mGetPlayer()\nif not p.incombat then gStartCombat=false end\nPlayer:SetTarget(data.hullPick)\ndata.hullTargets=data.hullTargets or {}\ndata.hullTargets[data.hullPick]=true",
						conditions = 
						{
							
							{
								"42a8d912-a8c7-267c-8ff3-935d57169236",
								true,
							},
							
							{
								"24b99fe0-b83c-8711-93ce-8757836917f7",
								true,
							},
						},
						name = "Select boss",
						uuid = "4e5c1f16-3fef-9774-8d3c-d798ef2ec1f8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=557 or not p.alive or not p.pos then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({4911,4913,4914}) do\n for _,boss in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=cid}) or {}) do\n  if boss.alive and boss.attackable and boss.targetable and boss.pos and (p.incombat or not (data.hullTargets and data.hullTargets[boss.id])) and TensorCore.getDistance2d(p.pos,boss.pos)<=35 then\n   data.hullPick=boss.id return true\n  end\n end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "No target, boss nearby",
						uuid = "24b99fe0-b83c-8711-93ce-8757836917f7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "42a8d912-a8c7-267c-8ff3-935d57169236",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Hullbreaker Isle (Hard)/AutoSim",
			name = "[Hullbreaker Hard] Target boss before pull and between forms",
			throttleTime = 750,
			uuid = "2d7626e9-3b43-8ff7-ab10-ce7dea5cd102",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "A Realm Reborn/Hullbreaker Isle (Hard)",
			name = "Draws",
			uuid = "62735a2a-d909-e1fd-8b13-b99fdc573fad",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\n-- cone angles from the game's own omen names (fan060 / fan090)\nlocal cones={[317]=90,[571]=60,[355]=90,[6109]=90,[6246]=90}\nlocal drawer=TensorCore.getMoogleFlatDrawer()\nif cones[e.aoeID] then\n drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID]),e.heading)\nelseif e.aoeID==6110 or e.aoeID==1135 then\n drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading)\nelse\n drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength)\nend",
						conditions = 
						{
							
							{
								"713fc215-68a4-48a0-9d60-8a208f43f1aa",
								true,
							},
							
							{
								"44c8edd7-e7ea-1416-acd5-72b2c64928b4",
								true,
							},
						},
						name = "Draw attack",
						uuid = "240b25d7-9a63-ac4a-9936-876457f6ca81",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=557 then return false end\nlocal ids={[317]=1,[571]=1,[355]=1,[6109]=1,[6246]=1,[6110]=1,[1135]=1,[6242]=1,[6112]=1,[6509]=1,[6245]=1,[6116]=1,[6122]=1,[1003]=1,[6258]=1,[6135]=1}\nreturn ids[eventArgs.aoeID]==1",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "44c8edd7-e7ea-1416-acd5-72b2c64928b4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 557,
						name = "Map 557",
						uuid = "713fc215-68a4-48a0-9d60-8a208f43f1aa",
						version = 3,
					},
				},
			},
			displayPath = "A Realm Reborn/Hullbreaker Isle (Hard)/Draws",
			eventType = 18,
			name = "[Hullbreaker Hard] Hazard draws",
			uuid = "0f943f46-aed4-c75d-b542-d79704b2abe0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Heavensward",
			uuid = "43094be7-082c-fd4e-81b8-b1c29656fb88",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "Pharos Sirius (Hard)",
			uuid = "04272f84-eb3c-8dfa-8ccf-5a25b4662817",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Pharos Sirius (Hard)",
			name = "AutoSim",
			uuid = "08b12623-1e05-e4c3-9808-30c77b5430c7",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.pharosSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"a2ab094f-86eb-44ac-8a1f-934d375215cc",
								true,
							},
							
							{
								"a01bfae5-b2b6-95a5-88dc-8bebf4f52401",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "9c79f6e6-1613-7aa4-9659-85d249defcfb",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==510 and not data.pharosSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "a01bfae5-b2b6-95a5-88dc-8bebf4f52401",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a2ab094f-86eb-44ac-8a1f-934d375215cc",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Pharos Sirius (Hard)/AutoSim",
			name = "[Pharos Hard] Disable combat helpers",
			throttleTime = 1000,
			timeout = 1,
			uuid = "e4aa657d-5c3a-8223-802d-e526b7a08654",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal plan=data.pharosPlan\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(plan.kill)\napi.addAutoSimUncertainty(0,20)\ndata.pharosForecast=data.pharosForecast or {}\ndata.pharosForecast[plan.cid]=true\nself.used=true",
						conditions = 
						{
							
							{
								"31b871a3-4b47-4ccc-9806-f41c7364cd06",
								true,
							},
							
							{
								"ab8687dd-5fc4-3ec4-800d-b4c6775c0cce",
								true,
							},
						},
						name = "Set kill time",
						uuid = "589e4208-05d7-1b7d-b100-ab66e3303a3d",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=510 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\nlocal kill={[4567]=85,[4571]=83,[4576]=73}\nif not t or not kill[t.contentid] or (data.pharosForecast and data.pharosForecast[t.contentid]) then return false end\nlocal s=TensorCore.API.TensorACR.getAutoSimTime()\nif type(s)~=\"number\" or s<0 or s>60 then return false end\ndata.pharosPlan={cid=t.contentid,kill=kill[t.contentid]}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "ab8687dd-5fc4-3ec4-800d-b4c6775c0cce",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "31b871a3-4b47-4ccc-9806-f41c7364cd06",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Pharos Sirius (Hard)/AutoSim",
			name = "[Pharos Hard] Set boss forecast",
			throttleTime = 500,
			timeout = 1,
			uuid = "7f19d878-9974-712d-97d4-96a75793a181",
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
						actionLua = "gStartCombat=false\nPlayer:SetTarget(data.pharosPick)\ndata.pharosTargets=data.pharosTargets or {}\ndata.pharosTargets[data.pharosPick]=true\nself.used=true",
						conditions = 
						{
							
							{
								"ec650520-eb8b-456a-a13e-570af2d1f90e",
								true,
							},
							
							{
								"606b4766-bc59-83c6-9e8b-7ebd9c18111e",
								true,
							},
						},
						name = "Select boss",
						uuid = "aca26703-33a7-024d-8b14-da4e5e734975",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=510 or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({4567,4571,4576}) do\n    for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n        if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.pharosTargets and data.pharosTargets[boss.id]) then\n            local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then data.pharosPick=boss.id return true end\n        end\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "606b4766-bc59-83c6-9e8b-7ebd9c18111e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ec650520-eb8b-456a-a13e-570af2d1f90e",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Pharos Sirius (Hard)/AutoSim",
			name = "[Pharos Hard] Target boss before pull",
			throttleTime = 750,
			timeout = 1,
			uuid = "7d4755a5-2b68-349d-b571-a2ebd77232ba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/Pharos Sirius (Hard)",
			name = "Draws",
			uuid = "f71a31b0-e1c5-202f-8444-72edd68dde78",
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
						actionLua = "local e=eventArgs\n-- cones: full angle in degrees; rects use the attack width; the rest are circles\nlocal cones={[720]=90,[5312]=120,[5381]=120,[5383]=120}\nlocal rects={[5310]=true,[5380]=true}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if cones[e.aoeID] then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID]),e.heading,0,false,true)\n    elseif rects[e.aoeID] then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d6aea4ff-b6a6-4925-8d8f-223367b11bc0",
								true,
							},
							
							{
								"4448676a-d70c-b3e5-9284-2084123a5fff",
								true,
							},
						},
						name = "Draw attack",
						uuid = "f4aa81a2-452f-8d78-a5fd-17363e23dbff",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=510 then return false end\nlocal ids={[5309]=true,[5314]=true,[5323]=true,[5337]=true,[5340]=true,[5376]=true,[5382]=true,[720]=true,[5312]=true,[5381]=true,[5383]=true,[5310]=true,[5380]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "4448676a-d70c-b3e5-9284-2084123a5fff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 510,
						name = "Map 510",
						uuid = "d6aea4ff-b6a6-4925-8d8f-223367b11bc0",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/Pharos Sirius (Hard)/Draws",
			eventType = 18,
			name = "[Pharos Hard] Hazard draws",
			timeout = 1,
			uuid = "6b883432-5ee9-16d7-899c-15b1770842cf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "The Fractal Continuum",
			uuid = "cb79bc47-c627-94ae-b5f7-e4dd73176ef7",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/The Fractal Continuum",
			name = "AutoSim",
			uuid = "88e101a4-ea75-ddb6-8493-1e66ee2f1bbb",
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
						actionLua = "gStartCombat=false\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ndata.fractalSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"36689228-174a-bfcd-8935-d26feb2eaf23",
								true,
							},
							
							{
								"7bbb2bc9-8fda-2803-98b0-289625927e5d",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "25155aa0-d471-c7e4-b9e3-76782a52a6c9",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==430 and not data.fractalSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "7bbb2bc9-8fda-2803-98b0-289625927e5d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "36689228-174a-bfcd-8935-d26feb2eaf23",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Fractal Continuum/AutoSim",
			name = "[Fractal Continuum] Disable combat helpers",
			throttleTime = 1000,
			timeout = 1,
			uuid = "027ce62d-b247-a837-af4d-9657b8123ad2",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal plan=data.fractalPlan\nif not plan then self.used=true return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\napi.setAutoSimKillTime(plan.kill)\napi.addAutoSimUncertainty(0,20)\ndata.fractalForecast=data.fractalForecast or {}\ndata.fractalForecast[plan.cid]=true\nself.used=true",
						conditions = 
						{
							
							{
								"4d542648-3a93-91fe-b3e4-e200f37eba52",
								true,
							},
							
							{
								"c5898ca7-f4a7-69c2-8a80-aa1716808f90",
								true,
							},
						},
						name = "Set kill time",
						uuid = "f4a7b592-547e-d3d1-bb2a-6bb43088a390",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=430 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\n-- Phantom Ray, Minotaur, The Curator (sampled 07-12-2026 pulls)\nlocal kill={[3428]=85,[3429]=95,[3434]=100}\nif not t or not kill[t.contentid] or (data.fractalForecast and data.fractalForecast[t.contentid]) then return false end\nlocal s=TensorCore.API.TensorACR.getAutoSimTime()\nif type(s)~=\"number\" or s<0 or s>60 then return false end\ndata.fractalPlan={cid=t.contentid,kill=kill[t.contentid]}\nreturn true",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "c5898ca7-f4a7-69c2-8a80-aa1716808f90",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "4d542648-3a93-91fe-b3e4-e200f37eba52",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Fractal Continuum/AutoSim",
			name = "[Fractal Continuum] Set boss forecast",
			throttleTime = 500,
			timeout = 1,
			uuid = "72710e7d-4e52-3db2-af89-80d10e43e9c2",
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
						actionLua = "if not data.fractalPick then self.used=true return end\ngStartCombat=false\nPlayer:SetTarget(data.fractalPick)\ndata.fractalTargets=data.fractalTargets or {}\ndata.fractalTargets[data.fractalPick]=true\nself.used=true",
						conditions = 
						{
							
							{
								"4472da4b-06af-4dc1-a94e-5663e0fb2aa7",
								true,
							},
							
							{
								"b0909e34-bb4e-7fed-bcf2-54f5c204da76",
								true,
							},
						},
						name = "Select boss",
						uuid = "f0c72bf2-ccd7-66f0-8d21-6c954898c71e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=430 or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({3428,3429,3434}) do\n    for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n        if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.fractalTargets and data.fractalTargets[boss.id]) then\n            local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n            if dx*dx+dy*dy+dz*dz<=35*35 then data.fractalPick=boss.id return true end\n        end\n    end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "b0909e34-bb4e-7fed-bcf2-54f5c204da76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "4472da4b-06af-4dc1-a94e-5663e0fb2aa7",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Fractal Continuum/AutoSim",
			name = "[Fractal Continuum] Target boss before pull",
			throttleTime = 750,
			timeout = 1,
			uuid = "63850c28-ec75-2a6f-96a2-04a46c923cca",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal id,label=3435,'[Dungeon add] Clockwork Alarum'\nlocal s=FractalAlarumDoT\nif s then\n    -- Duty left or job changed: restore only the entry this reaction owns.\n    local saved=s.saved\n    if saved then\n        local e=saved.entry\n        if e.enabled and e.allowIfTarget==false and e.allowSmartDoT==false then\n            if saved.created then\n                e.enabled=false\n                if p.job==s.job and api.getBlacklistEntry(id) then\n                    local current=api.addBlacklistEntry(id)\n                    if current==e and current.name==label then api.deleteBlacklistEntry(id) end\n                end\n            else\n                e.enabled=saved.enabled\n                e.allowIfTarget=saved.allowIfTarget\n                e.allowSmartDoT=saved.allowSmartDoT\n            end\n        end\n    end\n    FractalAlarumDoT=nil\n    self.used=true\n    return\nend\n-- Recorded before the attempt so an unsupported ACR is not retried every update.\ns={job=p.job}\nFractalAlarumDoT=s\nlocal supported,exists=pcall(api.getBlacklistEntry,id)\nif supported then\n    local ok,e=pcall(api.addBlacklistEntry,id,label)\n    if ok and e then\n        s.saved={entry=e,created=not exists,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\n        e.enabled=true\n        e.allowIfTarget=false\n        e.allowSmartDoT=false\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9844e9cf-0570-df0e-a2d1-c9f5678223d2",
								true,
							},
						},
						name = "Apply or restore Alarum blacklist",
						uuid = "2a5ceeb6-8972-4736-9d44-653349e11cb8",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p then return false end\nlocal s=FractalAlarumDoT\nlocal j=p.job\nlocal want=p.localmapid==430 and (j==23 or j==25 or j==34 or j==39)\nif s then return (not want) or s.job~=j end\nreturn want",
						dequeueIfLuaFalse = true,
						name = "Fractal Continuum on a DoT job, or owned cleanup",
						uuid = "9844e9cf-0570-df0e-a2d1-c9f5678223d2",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Fractal Continuum/AutoSim",
			name = "[Fractal Continuum] Clockwork Alarum DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 1000,
			uuid = "c843df4d-680e-31a9-9c55-23a174ff91cc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/The Fractal Continuum",
			name = "Draws",
			uuid = "1f0b8f61-d2f1-5458-8f90-b1144a825d67",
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
						actionLua = "local e=eventArgs\n-- cones: full angle in degrees (game Omen fan090/fan120; Minotaur swipes have no omen, sized from log hits)\nlocal cones={[720]=90,[2706]=120,[3027]=90,[3965]=90,[3969]=120,[3971]=90,[4556]=120}\n-- rects: Rive, Exhaust, Shred, Auto-cannons; everything else is a circle\nlocal rects={[1135]=true,[1427]=true,[2705]=true,[3988]=true}\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms>0 then\n    local drawer=TensorCore.getMoogleFlatDrawer()\n    if cones[e.aoeID] then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(cones[e.aoeID]),e.heading,0,false,true)\n    elseif rects[e.aoeID] then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    else\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9f056c6f-f41c-4099-b275-48542da8a085",
								true,
							},
							
							{
								"cd3fda66-5fd9-116f-b9a2-e4fea366d16d",
								true,
							},
						},
						name = "Draw attack",
						uuid = "7c8a4bfb-a9b3-07e4-8598-adc82fd2d30b",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=430 then return false end\nlocal ids={[720]=true,[1135]=true,[1427]=true,[2144]=true,[2705]=true,[2706]=true,[3027]=true,[3028]=true,[3965]=true,[3968]=true,[3969]=true,[3970]=true,[3971]=true,[3975]=true,[3987]=true,[3988]=true,[4555]=true,[4556]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "cd3fda66-5fd9-116f-b9a2-e4fea366d16d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 430,
						name = "Map 430",
						uuid = "9f056c6f-f41c-4099-b275-48542da8a085",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Fractal Continuum/Draws",
			eventType = 18,
			name = "[Fractal Continuum] Hazard draws",
			timeout = 1,
			uuid = "6ec62df1-07fa-23f6-b013-d8825cfe99ff",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "The Antitower",
			uuid = "922ce194-8bbb-880d-a8e7-8ec2db76ef46",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/The Antitower",
			name = "Draws",
			uuid = "e7673de5-c208-7dd1-8ccc-6b092a817152",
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
						actionLua = "local e = eventArgs\nlocal shapes = {[5538]={\"circle\",6,0},[5979]={\"circle\",6,0},[5977]={\"circle\",6,0},[31838]={\"circle\",12,0},[31839]={\"circle\",11,0},[31832]={\"cone\",40,15},[5551]={\"cone\",19.9,30},[5552]={\"donut\",5,10}}\nlocal shape = shapes[e.aoeID]\nlocal ms = math.floor(e.startTime + e.duration * 1000 - Now())\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x803333FF, 2)\n    if shape[1] == \"circle\" then\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,shape[2],0,false,true)\n    elseif shape[1] == \"cone\" then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,shape[2],math.rad(shape[3]),e.heading,0,false,true)\n    elseif shape[1] == \"donut\" then\n        drawer:addTimedDonut(ms,e.x,e.y,e.z,shape[2],shape[3],0,false,true)\n    else\n        drawer:addTimedRect(ms,e.x,e.y,e.z,shape[2],shape[3],e.heading,0,false,true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"b8e2797f-a88d-888e-a207-d7a48764c7c1",
								true,
							},
							
							{
								"35c4c104-6fee-aa7e-b190-d8fb17208d99",
								true,
							},
						},
						endIfUsed = true,
						name = "The Antitower hazard draws",
						uuid = "97a7a44b-1786-8288-9db7-bd5a83598759",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 1111 and (eventArgs.aoeID == 5538 or eventArgs.aoeID == 5979 or eventArgs.aoeID == 5977 or eventArgs.aoeID == 31838 or eventArgs.aoeID == 31839 or eventArgs.aoeID == 31832 or eventArgs.aoeID == 5551 or eventArgs.aoeID == 5552))",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1111,
						name = "Map 1111",
						uuid = "b8e2797f-a88d-888e-a207-d7a48764c7c1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id = eventArgs.aoeID\nreturn id == 5538 or id == 5979 or id == 5977 or id == 31838 or id == 31839 or id == 31832 or id == 5551 or id == 5552",
						dequeueIfLuaFalse = true,
						name = "Mechanic ID",
						uuid = "35c4c104-6fee-aa7e-b190-d8fb17208d99",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Antitower/Draws",
			eventType = 18,
			name = "The Antitower hazard draws",
			timeout = 1,
			uuid = "1945bbb7-52ad-5289-a197-fcba7d2a437d",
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
						actionLua = "local cues = {[5537]=\"Dodge water bombs\",[31833]=\"Hide behind stardust\",[31835]=\"Raidwide\",[31837]=\"Tankbuster\",[5556]=\"Tankbuster\",[5557]=\"Avoid the guarded side\",[5561]=\"Dollhouse\"}\nAnyoneCore.Shotcall(cues[eventArgs.spellID],true,3,false)\nself.used = true",
						conditions = 
						{
							
							{
								"f89921ab-acf0-f948-ab65-0e8b685266d7",
								true,
							},
							
							{
								"b7b20a48-9904-a4a4-ae87-de17399ddf16",
								true,
							},
						},
						endIfUsed = true,
						name = "The Antitower mechanic cues",
						uuid = "0e32d425-b302-f662-a16e-99789cf067c7",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid == 1111 and (eventArgs.spellID == 5537 or eventArgs.spellID == 31833 or eventArgs.spellID == 31835 or eventArgs.spellID == 31837 or eventArgs.spellID == 5556 or eventArgs.spellID == 5557 or eventArgs.spellID == 5561))",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1111,
						name = "Map 1111",
						uuid = "f89921ab-acf0-f948-ab65-0e8b685266d7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mechanic ID",
						spellIDList = 
						{
							5537,
							31833,
							31835,
							31837,
							5556,
							5557,
							5561,
						},
						uuid = "b7b20a48-9904-a4a4-ae87-de17399ddf16",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Antitower/Draws",
			eventType = 3,
			name = "The Antitower mechanic cues",
			timeout = 1,
			uuid = "4748db3b-127e-82fe-a3bb-3f425f25eae0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward",
			name = "The Lost City of Amdapor (Hard)",
			uuid = "6e38b62f-30fa-4f8a-8168-f2c563dfb8de",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)",
			name = "AutoSim",
			uuid = "8f4e47db-9905-ddbc-b087-bc6e48c7e658",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal function run()\nlocal e=eventArgs\nlocal cid=e.entityContentID\nlocal anchor=(cid==4744 and e.spellID==5573 and 11.516) or (cid==4745 and e.spellID==5582 and 7.282) or (cid==4747 and e.spellID==5604 and 3.171)\nif not anchor or data.lostAmdaporBoss==e.entityID then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=519 then return end\nlocal A=TensorCore.API.TensorACR\nlocal now=A.getAutoSimTime()\nif type(now)~='number' or now<0 then return end\nlocal origin=math.max(0,now-anchor)\ndata.lostAmdaporBoss=e.entityID\nlocal kill=cid==4744 and 103.156 or cid==4745 and 103.266 or 133.641\nA.setAutoSimKillTime(origin+kill)\nA.addAutoSimUncertainty(now,10)\nlocal caster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\nlocal movement=cid==4744 and {{16,18},{49.5,51.5},{73.5,75.5}} or cid==4745 and {{9.5,11.3},{49.9,51.7},{98.7,100.5}} or {{4.4,6.2},{61.2,63},{90.3,92.1},{110.7,112.5}}\nif caster then\n for _,w in ipairs(movement) do\n  if origin+w[2]>now then A.addAutoSimPhase('CasterDowntime',math.max(now,origin+w[1]),origin+w[2],1) end\n end\nend\nif cid==4747 then\n for _,w in ipairs({{26.172,34.297},{77.141,81.688}}) do\n  if origin+w[2]>now then A.addAutoSimPhase('FullDowntime',math.max(now,origin+w[1]),origin+w[2],1) end\n end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"f6889d73-09e7-5529-8f95-4486aee3a419",
								true,
							},
							
							{
								"8bb6d8c8-7173-417d-a323-5aafd9f21f7e",
								true,
							},
						},
						name = "Boss anchors and sampled AutoSim forecasts",
						uuid = "c6c04788-c3d4-dc48-aed6-8a2db225ef72",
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
						localmapid = 519,
						name = "Amdapor (Hard)",
						uuid = "f6889d73-09e7-5529-8f95-4486aee3a419",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "8bb6d8c8-7173-417d-a323-5aafd9f21f7e",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/AutoSim",
			eventType = 3,
			execute = "local e=eventArgs\nlocal cid=e.entityContentID\nlocal anchor=(cid==4744 and e.spellID==5573 and 11.516) or (cid==4745 and e.spellID==5582 and 7.282) or (cid==4747 and e.spellID==5604 and 3.171)\nif not anchor or data.lostAmdaporBoss==e.entityID then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=519 then return end\nlocal A=TensorCore.API.TensorACR\nlocal now=A.getAutoSimTime()\nif type(now)~='number' or now<0 then return end\nlocal origin=math.max(0,now-anchor)\ndata.lostAmdaporBoss=e.entityID\nlocal kill=cid==4744 and 103.156 or cid==4745 and 103.266 or 133.641\nA.setAutoSimKillTime(origin+kill)\nA.addAutoSimUncertainty(now,10)\nlocal caster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\nlocal movement=cid==4744 and {{16,18},{49.5,51.5},{73.5,75.5}} or cid==4745 and {{9.5,11.3},{49.9,51.7},{98.7,100.5}} or {{4.4,6.2},{61.2,63},{90.3,92.1},{110.7,112.5}}\nif caster then\n for _,w in ipairs(movement) do\n  if origin+w[2]>now then A.addAutoSimPhase('CasterDowntime',math.max(now,origin+w[1]),origin+w[2],1) end\n end\nend\nif cid==4747 then\n for _,w in ipairs({{26.172,34.297},{77.141,81.688}}) do\n  if origin+w[2]>now then A.addAutoSimPhase('FullDowntime',math.max(now,origin+w[1]),origin+w[2],1) end\n end\nend",
			name = "Boss anchors and sampled AutoSim forecasts",
			uuid = "d50c7642-ef3e-3958-a644-4bdcb4927453",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 4839\nlocal label = \"[High Level Dungeons] Toxic Squama\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 519\nlocal state = LostAmdaporSquamaDoT\n\n-- Restore the previous entry on leaving the duty or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LostAmdaporSquamaDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    LostAmdaporSquamaDoT = { job = player.job }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LostAmdaporSquamaDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"fd623bb6-3734-c459-8c50-da6bbecd6d26",
								true,
							},
						},
						name = "Apply or restore blacklist",
						uuid = "817d88cf-fb8a-aed1-a977-baa4d1be9b9f",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal eligible = player.localmapid == 519\nlocal state = LostAmdaporSquamaDoT\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or state.job ~= player.job end\nreturn eligible",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs setup or cleanup",
						uuid = "fd623bb6-3734-c459-8c50-da6bbecd6d26",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/AutoSim",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 4839\nlocal label = \"[High Level Dungeons] Toxic Squama\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 519\nlocal state = LostAmdaporSquamaDoT\n\n-- Restore the previous entry on leaving the duty or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LostAmdaporSquamaDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LostAmdaporSquamaDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
			name = "Toxic Squama - DoT blacklist",
			throttleTime = 500,
			uuid = "bc71fac6-b47d-a98e-b833-f41101b60a64",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 4815\nlocal label = \"[High Level Dungeons] Arcane Sphere\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 519\nlocal state = LostAmdaporSphereDoT\n\n-- Restore the previous entry on leaving the duty or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LostAmdaporSphereDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    LostAmdaporSphereDoT = { job = player.job }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LostAmdaporSphereDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"49d45fe5-548b-5b06-8d59-dbab5804c644",
								true,
							},
						},
						name = "Apply or restore blacklist",
						uuid = "268b6ea2-e9cd-66a2-b46a-1c5f4b23ac2d",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal eligible = player.localmapid == 519\nlocal state = LostAmdaporSphereDoT\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then return not eligible or state.job ~= player.job end\nreturn eligible",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs setup or cleanup",
						uuid = "49d45fe5-548b-5b06-8d59-dbab5804c644",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/AutoSim",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 4815\nlocal label = \"[High Level Dungeons] Arcane Sphere\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 519\nlocal state = LostAmdaporSphereDoT\n\n-- Restore the previous entry on leaving the duty or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LostAmdaporSphereDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LostAmdaporSphereDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
			name = "Arcane Sphere - DoT blacklist",
			throttleTime = 500,
			uuid = "3f19e849-31a6-1325-a10f-0e461e4b6759",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)",
			name = "Achamoth",
			uuid = "2b3e545a-dd41-1ec7-a886-ddb3f68ded11",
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
						actionLua = "data.lostAmdaporFace={finish=Now()+eventArgs.channelTimeMax*1000,boss=eventArgs.entityID}\nself.used=true",
						conditions = 
						{
							
							{
								"7c67c39e-4887-8466-858b-cfbebe74a881",
								true,
							},
							
							{
								"f004b406-3ed5-5160-b155-16782109a910",
								true,
							},
						},
						name = "Schedule outward facing",
						uuid = "842cc221-b8e3-1586-a706-df36ccbc7800",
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
						localmapid = 519,
						name = "Amdapor (Hard)",
						uuid = "7c67c39e-4887-8466-858b-cfbebe74a881",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==5573 and eventArgs.entityContentID==4744 and eventArgs.channelTimeMax>0",
						dequeueIfLuaFalse = true,
						name = "Neuro Squama facing cast",
						uuid = "f004b406-3ed5-5160-b155-16782109a910",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/Achamoth",
			eventType = 3,
			execute = "if eventArgs.spellID~=5573 or eventArgs.entityContentID~=4744 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=519 then return end\ndata.lostAmdaporFace={finish=Now()+eventArgs.channelTimeMax*1000,boss=eventArgs.entityID}",
			name = "Neuro Squama - schedule outward facing",
			uuid = "63577bac-d9b5-ee9e-ad16-552b1686a0aa",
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
						actionLua = "local function run()\nlocal p=TensorCore.mGetPlayer()\nlocal active=p and p.localmapid==519 and p.alive\nlocal f=data.lostAmdaporFace\nlocal boss=active and f and TensorCore.mGetEntity(f.boss)\nlocal remaining=f and f.finish-Now()\nif active and p.incombat and boss and boss.alive and remaining> -350 and remaining<=1400 then\n local cx,cz=-222,-283\n local dx,dz=p.pos.x-cx,p.pos.z-cz\n if dx*dx+dz*dz<4 then dx,dz=p.pos.x-boss.pos.x,p.pos.z-boss.pos.z end\n if dx*dx+dz*dz>.04 then\n  local api=TensorCore.API.TensorACR\n  api.setLockFaceHeading(TensorCore.getHeadingToTarget(p.pos,{x=p.pos.x+dx,y=p.pos.y,z=p.pos.z+dz}))\n  if not LostAmdaporOwnsFacing then\n   api.setHardLockFace(true)\n   api.toggleLockFace(true)\n   LostAmdaporOwnsFacing=true\n  end\n end\nelse\nif LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\n if f and (not active or not p.incombat or not boss or not boss.alive or remaining<= -350) then data.lostAmdaporFace=nil end\nend\nif not active then return end\ngStartCombat=false\nlocal helpers=AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled=false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled=false end\nif p.incombat or TensorCore.mGetTarget() then return end\nif data.lostAmdaporTargetAt and Now()<data.lostAmdaporTargetAt then return end\ndata.lostAmdaporTargetAt=Now()+750\nfor _,e in pairs(TensorCore.entityList('alive,targetable,attackable,maxdistance=30') or {}) do\n if e.contentid==4744 or e.contentid==4745 or e.contentid==4747 then\n  Player:SetTarget(e.id)\n  break\n end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"e2317251-2aef-bf1c-a627-0f29ec7e33e5",
								true,
							},
						},
						name = "Duty setup and Neuro Squama LockFace",
						uuid = "06fb8ccb-1dfa-73e2-bc1b-c297c6966076",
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
						conditionLua = "if LostAmdaporOwnsFacing or data.lostAmdaporFace then return true end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=519 or not p.alive then return false end\nlocal helpers=AnyoneCore and AnyoneCore.Settings\nif gStartCombat~=false or (helpers and helpers.DutyHelper and helpers.DutyHelper.enabled~=false) or (helpers and helpers.PrepullHelper and helpers.PrepullHelper.enabled~=false) then return true end\nif p.incombat or TensorCore.mGetTarget() then return false end\nif data.lostAmdaporTargetAt and Now()<data.lostAmdaporTargetAt then return false end\nfor _,e in pairs(TensorCore.entityList('alive,targetable,attackable,maxdistance=30') or {}) do\n if e.contentid==4744 or e.contentid==4745 or e.contentid==4747 then return true end\nend\ndata.lostAmdaporTargetAt=Now()+750\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Facing or setup work",
						uuid = "e2317251-2aef-bf1c-a627-0f29ec7e33e5",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/Achamoth",
			execute = "local p=TensorCore.mGetPlayer()\nlocal active=p and p.localmapid==519 and p.alive\nlocal f=data.lostAmdaporFace\nlocal boss=active and f and TensorCore.mGetEntity(f.boss)\nlocal remaining=f and f.finish-Now()\nif active and p.incombat and boss and boss.alive and remaining> -350 and remaining<=1400 then\n local cx,cz=-222,-283\n local dx,dz=p.pos.x-cx,p.pos.z-cz\n if dx*dx+dz*dz<4 then dx,dz=p.pos.x-boss.pos.x,p.pos.z-boss.pos.z end\n if dx*dx+dz*dz>.04 then\n  local api=TensorCore.API.TensorACR\n  api.setLockFaceHeading(TensorCore.getHeadingToTarget(p.pos,{x=p.pos.x+dx,y=p.pos.y,z=p.pos.z+dz}))\n  if not LostAmdaporOwnsFacing then\n   api.setHardLockFace(true)\n   api.toggleLockFace(true)\n   LostAmdaporOwnsFacing=true\n  end\n end\nelse\nif LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\n if f and (not active or not p.incombat or not boss or not boss.alive or remaining<= -350) then data.lostAmdaporFace=nil end\nend\nif not active then return end\ngStartCombat=false\nlocal helpers=AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled=false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled=false end\nif p.incombat or TensorCore.mGetTarget() then return end\nif data.lostAmdaporTargetAt and Now()<data.lostAmdaporTargetAt then return end\ndata.lostAmdaporTargetAt=Now()+750\nfor _,e in pairs(TensorCore.entityList('alive,targetable,attackable,maxdistance=30') or {}) do\n if e.contentid==4744 or e.contentid==4745 or e.contentid==4747 then\n  Player:SetTarget(e.id)\n  break\n end\nend",
			name = "Duty setup and Neuro Squama LockFace",
			throttleTime = 150,
			uuid = "dbe34f51-5cad-5e4a-bc58-5c97190fc2e0",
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
						actionLua = "if LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\ndata.lostAmdaporFace=nil\ndata.lostAmdaporBoss=nil\nself.used=true",
						conditions = 
						{
							
							{
								"fa8a9a6a-70c2-528b-ad7d-784a17837804",
								true,
							},
						},
						name = "Release LockFace",
						uuid = "45cb2ae2-d17d-b37f-b5f7-216260793e43",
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
						conditionLua = "return not not (LostAmdaporOwnsFacing or data.lostAmdaporFace or data.lostAmdaporBoss)",
						dequeueIfLuaFalse = true,
						name = "Owned facing state",
						uuid = "fa8a9a6a-70c2-528b-ad7d-784a17837804",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/Achamoth",
			eventType = 9,
			execute = "if LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\ndata.lostAmdaporFace=nil\ndata.lostAmdaporBoss=nil",
			name = "Release Neuro Squama LockFace on wipe",
			uuid = "b5f7a1bc-3388-9038-8051-6c818d0c3d68",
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
						actionLua = "if LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\ndata.lostAmdaporFace=nil\ndata.lostAmdaporBoss=nil\nself.used=true",
						conditions = 
						{
							
							{
								"ecf8b6b2-477c-5dee-b692-698bd274715f",
								true,
							},
						},
						name = "Release LockFace",
						uuid = "cd3ce73b-2e30-aa29-b2d2-1907953d1213",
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
						conditionLua = "return not not (LostAmdaporOwnsFacing or data.lostAmdaporFace or data.lostAmdaporBoss)",
						dequeueIfLuaFalse = true,
						name = "Owned facing state",
						uuid = "ecf8b6b2-477c-5dee-b692-698bd274715f",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/Achamoth",
			eventType = 11,
			execute = "if LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\ndata.lostAmdaporFace=nil\ndata.lostAmdaporBoss=nil",
			name = "Release Neuro Squama LockFace on mapchange",
			uuid = "a9f87f92-831b-1860-ac7a-db6f92864e97",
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
						actionLua = "if LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\ndata.lostAmdaporFace=nil\ndata.lostAmdaporBoss=nil\nself.used=true",
						conditions = 
						{
							
							{
								"9bb15068-4155-8c69-ab39-d12a83503907",
								true,
							},
						},
						name = "Release LockFace",
						uuid = "6a6e72e1-1dcd-7989-a4e5-17cfaeec3ba2",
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
						conditionLua = "return not not (LostAmdaporOwnsFacing or data.lostAmdaporFace or data.lostAmdaporBoss)",
						dequeueIfLuaFalse = true,
						name = "Owned facing state",
						uuid = "9bb15068-4155-8c69-ab39-d12a83503907",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/Achamoth",
			eventType = 10,
			execute = "if LostAmdaporOwnsFacing then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LostAmdaporOwnsFacing=nil\nend\ndata.lostAmdaporFace=nil\ndata.lostAmdaporBoss=nil",
			name = "Release Neuro Squama LockFace on death",
			uuid = "da0f87c1-f573-6c9b-85e5-324bf338a00a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)",
			name = "Draws",
			uuid = "e8f74e9a-396d-a96b-8860-72350aa52b9c",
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
						actionLua = "local e=eventArgs\nlocal id=e.aoeID\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif id==5571 or id==5574 or id==5604 then\n drawer:addTimedCone(e.duration*1000,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelse\n drawer:addTimedCircle(e.duration*1000,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"278fdd26-fad2-048a-b8bb-d4b84573ec95",
								true,
							},
							
							{
								"5823a2a7-a516-e13d-816c-44a62b61db18",
								true,
							},
						},
						name = "Telegraph cones and ground AoEs",
						uuid = "940da38e-5ef2-3ab8-a2c5-a3f8d5fd54c7",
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
						localmapid = 519,
						name = "Amdapor (Hard)",
						uuid = "278fdd26-fad2-048a-b8bb-d4b84573ec95",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nlocal ids={[5571]=true,[5574]=true,[5604]=true,[5583]=true,[5587]=true,[5597]=true}\nreturn ids[e.aoeID]==true and not e.friendly and e.duration>0",
						dequeueIfLuaFalse = true,
						name = "Hostile tracked AoE",
						uuid = "5823a2a7-a516-e13d-816c-44a62b61db18",
						version = 3,
					},
				},
			},
			displayPath = "Heavensward/The Lost City of Amdapor (Hard)/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nlocal cone=id==5571 or id==5574 or id==5604\nif not cone and id~=5583 and id~=5587 and id~=5597 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=519 then return end\nif e.friendly or e.duration<=0 then return end\nlocal drawer=TensorCore.getStaticDrawer(0x603333FF,2)\nif cone then\n drawer:addTimedCone(e.duration*1000,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelse\n drawer:addTimedCircle(e.duration*1000,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend",
			name = "Telegraph cones and ground AoEs",
			uuid = "cf53663b-0c05-bb6c-adc7-59ed73939dd8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Stormblood",
			uuid = "a284d1a7-2074-9d16-a0c7-49bfa26644b8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood",
			name = "The Ghimlyt Dark",
			uuid = "bc7cbdfd-26fc-839a-802a-4a584546a6ed",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/The Ghimlyt Dark",
			name = "AutoSim",
			uuid = "e330ff8f-db4a-815c-8b02-da8cacaa31a6",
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
						actionLua = "-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not GhimlytAutoSimConfig or GhimlytAutoSimConfig.fileApiVersion~=1 then\n    local C = GhimlytAutoSimConfig or {\n        enabled=true, movement=true, returnField=true, trash=true, poolFinal=true,\n        killOverride=true, kill7855=13.2, kill7856=32.4, kill7857=83,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill7855\",\"kill7856\",\"kill7857\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Ghimlyt.AutoSim.lua]]\n    if not GhimlytAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill7855=math.max(15,math.min(1200,C.kill7855))\n    C.kill7856=math.max(15,math.min(1200,C.kill7856))\n    C.kill7857=math.max(15,math.min(1200,C.kill7857))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    GhimlytAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif GhimlytAutoSimConfig.poolFinal==nil then\n GhimlytAutoSimConfig.poolFinal=true\n table.insert(GhimlytAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- Runs after native map 1174, map and combat gates; no timeline timer is used.\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1174 or not p.incombat then self.used=true;return end\nlocal isCaster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\ngStartCombat = false\nlocal helpers = AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled = false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled = false end\nlocal C=GhimlytAutoSimConfig\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t<0 then return end -- readiness wait, not completion\nif data.ghimlyt_autosim then self.used=true;return end\nlocal S={enabled=C.enabled,movement=C.movement and isCaster,returnField=C.returnField and p.job==25,trash=C.trash,\n    killOverride=C.killOverride,kill7855=C.kill7855,kill7856=C.kill7856,kill7857=C.kill7857,\n    unexpectedPct=C.unexpectedPct,uncertainty=C.uncertainty,buffEnabled=C.buffEnabled,\n    buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,\n    boss=0,origin=0,counts={},phases={},phaseCount=0,anchorsSeen=0,setup=true}\ndata.ghimlyt_autosim=S\n-- Filled by the evidence builder; tables are allocated once per combat.\nS.definitions={[7855]={[\"name\"]=\"Mark III-B Magitek Colossus\",[\"anchors\"]={[14190]={7.17}},[\"movement\"]={}},[7856]={[\"name\"]=\"Prometheus\",[\"anchors\"]={[13401]={29.8}},[\"movement\"]={}},[7857]={[\"name\"]=\"Soranus sisters\",[\"anchors\"]={[14116]={14.422,57.985},[14119]={29.625}},[\"movement\"]={{14,17},{58,61}}}}\n\nfunction S.add(kind,a,b,value,relative)\n    if b<=a or a>=1200 then return end\n    b=math.min(b,1200)\n    local id=A.addAutoSimPhase(kind,a,b,value)\n    if id then\n        S.phaseCount=S.phaseCount+1\n        S.phases[S.phaseCount]={id=id,kind=kind,a=a,b=b,value=value,relative=relative}\n    end\nend\n\nfunction S.startBoss(cid,entityID,origin,now)\n    local def=S.definitions[cid]\n    if not def or S.boss~=0 or not S.enabled then return end\n    gStartCombat=false\n    S.boss=cid;S.entityID=entityID;S.origin=origin\n    A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100)\n    if S.killOverride then\n        A.setAutoSimKillTime(math.min(1200,origin+S[\"kill\"..cid]))\n        A.addAutoSimUncertainty(now,10) -- one normal-party sample: do not claim exact kill timing\n    end\n    -- Keep automatic kill uncertainty by default. Do not invent forced target downtime.\n    -- Only owned movement/field phases are authored; AoE counts and DoT targets stay live.\n    if S.movement then\n        for i=1,#def.movement do\n            local w=def.movement[i]\n            local a,b=origin+w[1],origin+w[2]\n            if b>now then\n                a=math.max(a,now)\n                S.add(\"CasterDowntime\",a,b,1,true)\n                if S.returnField then S.add(\"GroundFieldMovement\",b,b+0.2,2,true) end\n            end\n        end\n    end\n    if S.buffEnabled and S.buffPct>0 then\n        local a=origin+S.buffFirst\n        while a<1200 do\n            if a+S.buffDuration>now then S.add(\"RaidBuff\",math.max(a,now),a+S.buffDuration,1+S.buffPct/100,false) end\n            a=a+S.buffPeriod\n        end\n    end\n    C.status=\"Active: \"..def.name..\". Kill estimate: \"..(S.killOverride and \"manual\" or \"automatic\")\nend\n\nfunction S.channel(args)\n    if not S.enabled then return end\n    local cid=args.entityContentID\n    local def=S.definitions[cid]\n    if not def then return end\n    local aid=args.spellID\n    if aid==34780 then aid=34779 end\n    local anchors=def.anchors[aid]\n    if not anchors then return end -- stable boss cast identity before API work\n    if S.boss~=0 and (S.boss~=cid or S.entityID~=args.entityID) then return end\n    local valid,now=pcall(A.getAutoSimTime)\n    if not valid or type(now)~=\"number\" or now<0 or now>=1200 then return end\n    local n=(S.counts[aid] or 0)+1\n    local expected=anchors[n]\n    if not expected then return end\n    if S.boss==0 and math.abs(now-expected)>2 then return end\n    S.counts[aid]=n\n    if S.boss==0 then S.startBoss(cid,args.entityID,now-expected,now) end\n    if S.boss~=cid then return end\n    local candidate=now-expected\n    -- If enabled mid-boss, do not match a late repeat to the first occurrence.\n    if math.abs(candidate-S.origin)>2 then return end\n    local shift=candidate-S.origin\n    S.anchorsSeen=S.anchorsSeen+1\n    if math.abs(shift)<0.15 then return end\n    -- Remove every future owned phase before reinsertion, avoiding transient overlaps.\n    local movementEnd=now\n    local fieldEnd=now\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.relative and phase.id and phase.a>now+0.05 then\n            A.removeAutoSimPhase(phase.id);phase.id=nil;phase.pending=true\n        elseif phase.id and phase.a<=now+0.05 and phase.b>now then\n            if phase.kind==\"CasterDowntime\" then movementEnd=phase.b end\n            if phase.kind==\"GroundFieldMovement\" then fieldEnd=phase.b end\n        end\n    end\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.pending then\n            phase.pending=false\n            local a,b=phase.a+shift,phase.b+shift\n            local minimum=phase.kind==\"CasterDowntime\" and movementEnd or math.max(fieldEnd,movementEnd)\n            a=math.max(a,minimum,now+0.05)\n            if b>a then\n                phase.id=A.addAutoSimPhase(phase.kind,a,b,phase.value)\n                phase.a=a;phase.b=b\n                if phase.kind==\"CasterDowntime\" then movementEnd=b else fieldEnd=b end\n            end\n        end\n    end\n    S.origin=candidate\nend\n\nif S.enabled then\n    local target=TensorCore.mGetTarget()\n    if target and S.definitions[target.contentid] and target.attackable and target.incombat then\n        -- Near pull start, zero is the combat-clock origin; later setup waits for an anchor.\n        if t<=5 then S.startBoss(target.contentid,target.id,0,t) end\n    end\n    if S.boss==0 and S.trash then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"fe473581-240b-8418-982a-08c2b548509f",
								true,
							},
							
							{
								"76ff4421-f10d-4b5d-96e0-e06fe4dec81e",
								true,
							},
							
							{
								"5ad32cdc-49df-44c9-ba0d-67ce8f7d02c0",
								true,
							},
							
							{
								"ab649018-d7a9-aba4-937c-0de91ea66022",
								true,
							},
						},
						name = "Set up this combat",
						uuid = "f788b3f3-34aa-731a-8d5e-ac9993999227",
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
						localmapid = 1174,
						name = "The Ghimlyt Dark/AutoSim",
						uuid = "76ff4421-f10d-4b5d-96e0-e06fe4dec81e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and p.incombat and data.ghimlyt_autosim == nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "ab649018-d7a9-aba4-937c-0de91ea66022",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1174,
						},
						name = "Map check",
						uuid = "fe473581-240b-8418-982a-08c2b548509f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5ad32cdc-49df-44c9-ba0d-67ce8f7d02c0",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/The Ghimlyt Dark/AutoSim",
			name = "Set up this combat",
			throttleTime = 500,
			timeout = 3,
			uuid = "7cea5d71-7943-8021-a256-0a3f1dd67fbd",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not GhimlytAutoSimConfig or GhimlytAutoSimConfig.fileApiVersion~=1 then\n    local C = GhimlytAutoSimConfig or {\n        enabled=true, movement=true, returnField=true, trash=true, poolFinal=true,\n        killOverride=true, kill7855=13.2, kill7856=32.4, kill7857=83,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill7855\",\"kill7856\",\"kill7857\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Ghimlyt.AutoSim.lua]]\n    if not GhimlytAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill7855=math.max(15,math.min(1200,C.kill7855))\n    C.kill7856=math.max(15,math.min(1200,C.kill7856))\n    C.kill7857=math.max(15,math.min(1200,C.kill7857))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    GhimlytAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif GhimlytAutoSimConfig.poolFinal==nil then\n GhimlytAutoSimConfig.poolFinal=true\n table.insert(GhimlytAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- GUI submission belongs only in OnDraw. Native Map ID gates precede it.\nlocal C=GhimlytAutoSimConfig\nlocal visible=GUI:Begin(\"The Ghimlyt Dark - AutoSim\")\nif visible then\n    GUI:TextWrapped(\"Four-player dungeon. Changes are saved and apply next combat.\")\n    local v,changed=GUI:Checkbox(\"Enable boss forecasts\",C.enabled)\n    if changed then C.enabled=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Enable the three boss forecasts. Cooldowns and potions remain controlled by your ACR.\") end\n    v,changed=GUI:Checkbox(\"Movement forecasts\",C.movement)\n    if changed then C.movement=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Short repositioning estimates from your logged positions, anchored to boss casts. These are predictions, not automatic movement.\") end\n    v,changed=GUI:Checkbox(\"Predict return to Ley Lines (BLM only)\",C.returnField)\n    if changed then C.returnField=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Predict re-entry shortly after each estimated move. Assumes you return when safe; this does not move the character.\") end\n    v,changed=GUI:Checkbox(\"Apply movement reserve to trash\",C.trash)\n    if changed then C.trash=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Use the extra movement allowance on wall-to-wall pulls. Trash lifetime, target count and cooldown use remain automatic.\") end\n    v,changed=GUI:InputFloat(\"Extra movement (%)\",C.unexpectedPct,1,5,\"%.1f\")\n    if changed then C.unexpectedPct=math.max(0,math.min(30,v));C.save() end\n    if GUI:CollapsingHeader(\"Boss kill estimates\") then\n        GUI:TextWrapped(\"Automatic by default. The optional values below come from one four-player run, not the slower Duty Support samples.\")\n        v,changed=GUI:Checkbox(\"Override automatic kill estimates\",C.killOverride)\n        if changed then C.killOverride=v;C.save() end\n        v,changed=GUI:InputFloat(\"Mark III-B Magitek Colossus (seconds)\",C.kill7855,5,15,\"%.1f\")\n        if changed then C.kill7855=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Prometheus (seconds)\",C.kill7856,5,15,\"%.1f\")\n        if changed then C.kill7856=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Soranus sisters (seconds)\",C.kill7857,5,15,\"%.1f\")\n        if changed then C.kill7857=math.max(15,math.min(1200,v));C.save() end\n    end\n    v,changed=GUI:Checkbox(\"Hold offensive cooldowns on final trash (all jobs)\",C.poolFinal)\n    if changed then C.poolFinal=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Recognizes the last pack before each boss and temporarily turns off the current job’s CD switch. Radiant Finale is explicitly held too. Your previous CD setting is restored when pooling ends; songs keep their own control.\") end\n    local shared=DungeonAutoSimShared\n    if shared then\n        v,changed=GUI:SliderInt(\"Hold new boss cooldowns below HP (%) - shared\",shared.lateHP,0,20)\n        if changed then shared.lateHP=v;shared.save() end\n        if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared across these nine dungeons and all jobs. At this boss HP, stop starting offensive cooldowns; normal attacks continue. 0 disables this rule. Default 8%. Defensive controls and songs keep their own settings.\") end\n    end\n    v,changed=GUI:Checkbox(\"Forecast future party buffs\",C.buffEnabled)\n    if changed then C.buffEnabled=v;C.save() end\n    v,changed=GUI:SliderFloat(\"Combined damage bonus (%)\",C.buffPct,0,50,\"%.1f%%\",1)\n    if changed then C.buffPct=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Optional planning estimate. Zero adds no future buff windows. AST/DNC timing varies; sustained Standard Finish and Devilment should not be treated as a universal periodic damage bonus.\") end\n    GUI:Text(\"Party buff timing\")\n    GUI:TextWrapped(C.buffEnabled and \"Forecast enabled. Times are seconds from boss pull.\" or \"Forecast disabled. These values apply only when the party buff forecast is enabled.\")\n        v,changed=GUI:InputFloat(\"First buff (seconds)\",C.buffFirst,1,5,\"%.1f\")\n        if changed then C.buffFirst=math.max(0,math.min(600,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff duration (seconds)\",C.buffDuration,1,5,\"%.1f\")\n        if changed then C.buffDuration=math.max(1,math.min(C.buffPeriod-1,60,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff interval (seconds)\",C.buffPeriod,5,30,\"%.1f\")\n        if changed then C.buffPeriod=math.max(C.buffDuration+1,math.min(600,v));C.save() end\n    GUI:Separator()\n    GUI:TextWrapped(C.status)\n    if C.poolStatus then GUI:TextWrapped(C.poolStatus) end\n do\n local h=DungeonProfilePooling\n if h then\nlocal key=\"highleveldungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\n GUI:Separator()\n GUI:Text(\"Dungeon holds\")\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\n DungeonPullGather.gui()\n end\n end\n\nend\nGUI:End()\nself.used=true\n",
						conditions = 
						{
							
							{
								"112a8a79-7e62-82be-ab59-f4c0ea69dc57",
								true,
							},
							
							{
								"b338f553-a1a7-78df-a536-ca615350c796",
								true,
							},
							
							{
								"6a2a94f3-2f3f-4f5f-8744-45ad9e475351",
								true,
							},
						},
						name = "Settings",
						uuid = "4b85b2dc-f102-7e53-ac24-42c9da875542",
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
						localmapid = 1174,
						name = "The Ghimlyt Dark/AutoSim",
						uuid = "b338f553-a1a7-78df-a536-ca615350c796",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1174,
						},
						name = "Map check",
						uuid = "112a8a79-7e62-82be-ab59-f4c0ea69dc57",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6a2a94f3-2f3f-4f5f-8744-45ad9e475351",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/The Ghimlyt Dark/AutoSim",
			eventType = 13,
			name = "Settings",
			timeout = 3,
			uuid = "f6096579-e26a-29b1-9359-0e18232154a5",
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
						actionLua = "data.ghimlyt_autosim=nil\nself.used=true",
						conditions = 
						{
							
							{
								"c7f7b12c-563c-1b94-b0cb-4b3fb269fae3",
								true,
							},
							
							{
								"719d571a-ab65-c1d8-9d5e-123002c371f1",
								true,
							},
							
							{
								"21267b80-8ed0-f5a7-b532-3ed8895bbf1d",
								true,
							},
						},
						name = "Reset between combats",
						uuid = "60014902-40f9-e29f-917f-fd7246d749fa",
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
						localmapid = 1174,
						name = "The Ghimlyt Dark/AutoSim",
						uuid = "719d571a-ab65-c1d8-9d5e-123002c371f1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and not p.incombat and data.ghimlyt_autosim ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "21267b80-8ed0-f5a7-b532-3ed8895bbf1d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1174,
						},
						name = "Map check",
						uuid = "c7f7b12c-563c-1b94-b0cb-4b3fb269fae3",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/The Ghimlyt Dark/AutoSim",
			name = "Reset between combats",
			throttleTime = 500,
			timeout = 3,
			uuid = "2d0ddc3d-22fc-7fa4-aa67-1c5427c3b3ba",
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
						actionLua = "data.ghimlyt_autosim.channel(eventArgs)\nself.used=true",
						conditions = 
						{
							
							{
								"21402bba-5bf9-c31b-a4f0-c2d67b848158",
								true,
							},
							
							{
								"c0582306-cf68-af09-b268-3a746d3aed34",
								true,
							},
							
							{
								"07a364cd-c795-4e9e-b4d6-a34f154a51a6",
								true,
							},
							
							{
								"8eaf2be6-e045-4b64-8e9d-f993ef020d98",
								true,
							},
						},
						name = "Boss cast anchors",
						uuid = "986ed9a9-1d12-f2ab-ba80-0d2494578ceb",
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
						localmapid = 1174,
						name = "The Ghimlyt Dark/AutoSim",
						uuid = "c0582306-cf68-af09-b268-3a746d3aed34",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.ghimlyt_autosim\nif not s or not s.enabled then return false end\nlocal e=eventArgs\nreturn (e.entityContentID==7855 and (e.spellID==14190)) or (e.entityContentID==7856 and (e.spellID==13401)) or (e.entityContentID==7857 and (e.spellID==14116 or e.spellID==14119))",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "8eaf2be6-e045-4b64-8e9d-f993ef020d98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1174,
						},
						name = "Map check",
						uuid = "21402bba-5bf9-c31b-a4f0-c2d67b848158",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "07a364cd-c795-4e9e-b4d6-a34f154a51a6",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/The Ghimlyt Dark/AutoSim",
			eventType = 3,
			name = "Boss cast anchors",
			timeout = 3,
			uuid = "b0905cd6-6435-d26d-83b8-e3471becc312",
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
						actionLua = "data.ghimlyt_final_trash = true\nself.used = true",
						conditions = 
						{
							
							{
								"7c005193-53a1-87bf-a8fd-55df8ba35a9f",
								true,
							},
							
							{
								"23a76057-9b37-44a0-9067-60064ac634dc",
								true,
							},
							
							{
								"22486c4d-2b03-481e-b8ac-e8239a8ee248",
								true,
							},
							
							{
								"a677a977-cc48-131f-9aec-55277edb0fbc",
								true,
							},
						},
						name = "Reserve cooldowns on confirmed final trash",
						uuid = "d89abef9-ac12-ce3b-af4c-9ba1e4f4c829",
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
						localmapid = 1174,
						name = "The Ghimlyt Dark/AutoSim",
						uuid = "23a76057-9b37-44a0-9067-60064ac634dc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=GhimlytAutoSimConfig\nlocal s=data.ghimlyt_autosim\nif not p or not p.incombat or not c or not c.enabled or not c.poolFinal or not s or s.boss~=0 then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.incombat then return false end\nreturn t.contentid==7884 or t.contentid==7885 or t.contentid==7888 or t.contentid==7887",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "a677a977-cc48-131f-9aec-55277edb0fbc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1174,
						},
						name = "Map check",
						uuid = "7c005193-53a1-87bf-a8fd-55df8ba35a9f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "22486c4d-2b03-481e-b8ac-e8239a8ee248",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/The Ghimlyt Dark/AutoSim",
			name = "Recognize final trash before bosses",
			throttleTime = 500,
			timeout = 3,
			uuid = "abf0ba16-a668-783e-8d8a-653d6cc493f9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Stormblood/The Ghimlyt Dark",
			name = "Draws",
			uuid = "5e2b5383-be10-d157-9385-d5aeeae7366c",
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
						actionLua = "local e=eventArgs\nlocal shapes={[14108]={\"Circle\",8},[14124]={\"Rect\",0},[14115]={\"Rect\",0},[14116]={\"Rect\",0},[14411]={\"Rect\",0},[14412]={\"Rect\",0},[14413]={\"Rect\",0},[14697]={\"Rect\",0},[14698]={\"Rect\",0},[14699]={\"Rect\",0}}\nlocal shape=shapes[e.aoeID]\nlocal ms=e.startTime+e.duration*1000-Now()\nif ms>0 and ms<20000 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if shape[1]==\"Circle\" then\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,shape[2],0,false,true)\n    elseif e.aoeWidth>0 and e.aoeLength>0 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"fea44e4e-d2e5-ff97-bd5d-20323c67f1ec",
								true,
							},
							
							{
								"441d0d3c-0763-9867-a377-3220c5a0be37",
								true,
							},
							
							{
								"cd6c1a55-2344-0124-9c19-b2acc29c92d8",
								true,
							},
						},
						name = "Selected attack telegraphs",
						uuid = "a0e58730-652a-2743-aa71-fa64a0f563fb",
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
						localmapid = 1174,
						name = "The Ghimlyt Dark/Draws",
						uuid = "441d0d3c-0763-9867-a377-3220c5a0be37",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn not e.friendly and (e.aoeID==14108 or e.aoeID==14124 or e.aoeID==14115 or e.aoeID==14116 or e.aoeID==14411 or e.aoeID==14412 or e.aoeID==14413 or e.aoeID==14697 or e.aoeID==14698 or e.aoeID==14699)",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "cd6c1a55-2344-0124-9c19-b2acc29c92d8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1174,
						},
						name = "Map check",
						uuid = "fea44e4e-d2e5-ff97-bd5d-20323c67f1ec",
						version = 3,
					},
				},
			},
			displayPath = "Stormblood/The Ghimlyt Dark/Draws",
			eventType = 18,
			name = "Selected attack telegraphs",
			timeout = 3,
			uuid = "2d248a6c-843f-5f23-8312-bdfb37c93421",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Shadowbringers",
			uuid = "39a3a24e-49b1-aecd-b3cd-17d2df8104ab",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "Paglth'an",
			uuid = "5e88d9fb-4656-91f7-bdfb-90d8d7ecae76",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Paglth'an",
			name = "AutoSim",
			uuid = "664105f8-17d5-a997-88f5-8f9c997426bf",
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
						actionLua = "if not PaglthanConfig then\n    local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n    local path=folder..[[Paglthan.AutoSim.lua]]\n    local values={draws=true,autoSim=true}\n    local saved=FileExists(path) and FileLoad(path)\n    for k in pairs(values) do\n        if type(saved)==\"table\" and type(saved[k])==\"boolean\" then values[k]=saved[k] end\n    end\n    local function save()\n        if not FolderExists(folder) then FolderCreate(folder) end\n        FileSave(path,values)\n    end\n    PaglthanConfig={values=values,save=save}\n    if type(saved)~=\"table\" or type(saved.draws)~=\"boolean\" or type(saved.autoSim)~=\"boolean\" then save() end\nend\nif (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady()) then\nlocal settings=AnyoneCore and AnyoneCore.Settings\nif settings then\n    if settings.DutyHelper then settings.DutyHelper.enabled=false end\n    if settings.PrepullHelper then settings.PrepullHelper.enabled=false end\nend\ngStartCombat=false\ndata.paglthanHelpers=true\nend\nself.used=true",
						conditions = 
						{
							
							{
								"fdd0d929-1415-43a8-93b9-b81c7e51e819",
								true,
							},
							
							{
								"d298c461-9cb2-9dea-854f-be0720766a6d",
								true,
							},
						},
						name = "Initialize settings and helpers",
						uuid = "b0635c2a-fc84-afbe-9a94-82d06ca4e889",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn PaglthanConfig==nil or (data.paglthanHelpers~=true and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady()))",
						name = "Initialize settings and helpers gate",
						uuid = "d298c461-9cb2-9dea-854f-be0720766a6d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "fdd0d929-1415-43a8-93b9-b81c7e51e819",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			name = "[Paglth’an] Initialize settings and helpers",
			throttleTime = 500,
			uuid = "3a8f0062-21af-e8b2-92d6-65592fa39dda",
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
						actionLua = "local c=PaglthanConfig\nif not c then return end\nif GUI:CollapsingHeader(\"Paglth'an settings\") then\n    local value,changed\n    if TensorCore.API.TensorACR.isAutoSimCapable() then\n        value,changed=GUI:Checkbox(\"Enable AutoSim##paglthan\",c.values.autoSim)\n        if changed then c.values.autoSim=value;c.save() end\n    end\n    value,changed=GUI:Checkbox(\"Show boss telegraphs##paglthan\",c.values.draws)\n    if changed then c.values.draws=value;c.save() end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"54f186b2-402f-d27a-be2c-e3fa26aeda11",
								true,
							},
							
							{
								"32a20033-e216-cec3-b4a0-2a7a99eafa30",
								true,
							},
						},
						name = "Draw and AutoSim settings",
						uuid = "fd1434d7-d3d5-c304-b3a7-f6cb23b9765a",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn PaglthanConfig~=nil",
						name = "Draw and AutoSim settings gate",
						uuid = "32a20033-e216-cec3-b4a0-2a7a99eafa30",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "54f186b2-402f-d27a-be2c-e3fa26aeda11",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			eventType = 13,
			name = "[Paglth’an] Draw and AutoSim settings",
			uuid = "98d47f09-c1eb-b65e-ba78-7fcbc2ff7900",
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
						actionLua = "if data.paglthanBoss==nil then data.paglthanBoss=eventArgs.entityContentID end\nself.used=true",
						conditions = 
						{
							
							{
								"5f1169ba-21f9-af7d-b400-7de705876736",
								true,
							},
							
							{
								"e9f79b4d-3c0e-45f5-bda0-382ad23bfe59",
								true,
							},
							
							{
								"7f838a2c-e981-f8fd-b0a8-86c7829f36fd",
								true,
							},
						},
						name = "Boss cast anchors",
						uuid = "c4d8337a-69ed-d125-ab57-c444ca617231",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nlocal e=eventArgs\nreturn (e.entityContentID==10075 or e.entityContentID==10076 or e.entityContentID==10077)\nand data.paglthanBoss==nil",
						name = "Boss cast anchors gate",
						uuid = "7f838a2c-e981-f8fd-b0a8-86c7829f36fd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "5f1169ba-21f9-af7d-b400-7de705876736",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e9f79b4d-3c0e-45f5-bda0-382ad23bfe59",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			eventType = 3,
			name = "[Paglth’an] Boss cast anchors",
			uuid = "c1b87f71-e0d1-49ee-ac33-c47129fc9d78",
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
						actionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then self.used=true return end\nlocal boss=data.paglthanBoss\nif not boss then return end\nlocal api=TensorCore.API.TensorACR\nlocal t=api.getAutoSimTime()\nif type(t)~=\"number\" or t<0 then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases(\"FullDowntime\")\nif boss==10075 then\n    api.setAutoSimKillTime(133)\n    api.addAutoSimUncertainty(0,20)\nelseif boss==10076 then\n    -- Encounter clock includes both ground waves. The logged pull ends with the Core kill at 132.4 s (one sample).\n    api.setAutoSimKillTime(132.4)\n    api.addAutoSimUncertainty(0,30)\n    for _,window in ipairs({{30.11,34.485},{52.953,59.547},{108.156,112.563}}) do\n        local start,finish=math.max(t,window[1]),window[2]\n        if finish>start then api.addAutoSimPhase(\"FullDowntime\",start,finish,1) end\n    end\nelseif boss==10077 then\n    api.setAutoSimKillTime(161)\n    api.addAutoSimUncertainty(0,25)\n    if t<87.7 then api.addAutoSimPhase(\"FullDowntime\",math.max(t,75.3),87.7,1) end\nend\ndata.paglthanForecast=true\nself.used=true",
						conditions = 
						{
							
							{
								"fdef1076-d3f5-cb22-83a7-580f59fe9cc8",
								true,
							},
							
							{
								"21613743-00aa-4734-b562-b6d437e219ef",
								true,
							},
							
							{
								"9c2386e7-2726-53b3-a099-5d62b3d9ad9e",
								true,
							},
						},
						name = "Set up this combat",
						uuid = "64a7b7b4-8d79-323f-940b-ddbd8ece7b26",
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
						conditionLua = "if not pcall(TensorCore.API.TensorACR.getAutoSimTime) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn p.incombat==true and data.paglthanBoss~=nil and data.paglthanForecast~=true\nand PaglthanConfig~=nil and PaglthanConfig.values.autoSim==true",
						dequeueIfLuaFalse = true,
						name = "Set up this combat gate",
						uuid = "9c2386e7-2726-53b3-a099-5d62b3d9ad9e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "fdef1076-d3f5-cb22-83a7-580f59fe9cc8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "21613743-00aa-4734-b562-b6d437e219ef",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			name = "[Paglth’an] Set up this combat",
			throttleTime = 250,
			uuid = "596ccef2-ed27-c4e7-9804-948573e7d0ad",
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
						actionLua = "data.paglthanForecast=nil\ndata.paglthanBoss=nil\nself.used=true",
						conditions = 
						{
							
							{
								"390152b6-f779-3bbc-8584-1a44cec31a6a",
								true,
							},
							
							{
								"9dfefa75-24dd-bd63-b81d-2fbccdaf274a",
								true,
							},
						},
						name = "Reset between combats",
						uuid = "0e06cfd9-84ce-c338-bee1-57669cc2714e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn not p.incombat and data.paglthanForecast==true",
						name = "Reset between combats gate",
						uuid = "9dfefa75-24dd-bd63-b81d-2fbccdaf274a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "390152b6-f779-3bbc-8584-1a44cec31a6a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			name = "[Paglth’an] Reset between combats",
			throttleTime = 500,
			uuid = "0ebedea7-1cb8-52de-8670-3f77f37d10e3",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.pos then return end\nlocal current=TensorCore.mGetTarget()\nlocal pending=data.paglthanTargetPending\nif pending then\n    if current and current.id==pending.id then\n        TensorCore.timelineLogToFile(\"[Paglth'an target] confirmed=\"..pending.id)\n    elseif Now()<pending.expires then\n        return\n    else\n        TensorCore.timelineLogToFile(\"[Paglth'an target] request expired; intended=\"..pending.id..\" current=\"..tostring(current and current.id))\n    end\n    data.paglthanTargetPending=nil\nend\nif p.incombat or (current and current.alive and current.targetable and current.attackable) or ActionList:IsCasting() then return end\nfor _,cid in ipairs({10075,10076,10077}) do\n    if data.paglthanTarget~=cid then\n        for _,boss in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=cid}) or {}) do\n            if boss.alive and boss.attackable and boss.targetable and boss.pos then\n                local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n                if dx*dx+dy*dy+dz*dz<=35*35 then\n                    gStartCombat=false\n                    TensorCore.timelineLogToFile(\"[Paglth'an target] request; intended=\"..boss.id..\" current=\"..tostring(current and current.id)..\" within 35y; Start Combat off\")\n                    Player:SetTarget(boss.id)\n                    data.paglthanTargetPending={id=boss.id,expires=Now()+1500}\n                    data.paglthanTarget=cid\n                    self.used=true\n                    return\n                end\n            end\n        end\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d37cbf16-8749-86e9-9c42-626c454080e9",
								true,
							},
							
							{
								"5e11e0e7-d5c1-4a15-a27e-0b4e25a95c96",
								true,
							},
							
							{
								"9ee33c4f-be33-0a0a-b38d-ca324052f67e",
								true,
							},
						},
						name = "Initial boss targeting",
						uuid = "cd4d3ccc-fdb6-f1f5-abe1-c7327c2c6412",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn data.paglthanTargetPending~=nil or not p.incombat and data.paglthanHelpers==true and PaglthanConfig~=nil and PaglthanConfig.values.autoSim==true",
						name = "Initial boss targeting gate",
						uuid = "9ee33c4f-be33-0a0a-b38d-ca324052f67e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "d37cbf16-8749-86e9-9c42-626c454080e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5e11e0e7-d5c1-4a15-a27e-0b4e25a95c96",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			name = "[Paglth’an] Initial boss targeting",
			throttleTime = 750,
			uuid = "01f45cc7-c0a4-78f9-a75f-4513a561de6e",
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
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif data.paglthanBoss or not e or not e.pos then return end\nlocal pos=e.pos\nif math.abs(pos.x+175)<=15 and math.abs(pos.z-43)<=15 and math.abs(pos.y+25)<=3 then\n    data.paglthanBoss=10076\nend\nself.used=true",
						conditions = 
						{
							
							{
								"435c7b88-8619-322c-9cb4-306af6a68d57",
								true,
							},
							
							{
								"20cf8ece-abde-4369-b8ab-f3e59d5e0c5f",
								true,
							},
							
							{
								"1b5962c1-3ee5-5e08-b436-80ebf743dc3d",
								true,
							},
						},
						name = "Detect opening Magitek Core wave",
						uuid = "7d11ee5e-f8c7-b306-b121-2e4810c1a76f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nlocal e=eventArgs\nreturn data.paglthanBoss==nil and e.isTargetable==true\nand (e.entityContentID==10068 or e.entityContentID==10070)\nand p.pos~=nil and math.abs(p.pos.x+175)<=16 and math.abs(p.pos.z-43)<=16",
						name = "Detect opening Magitek Core wave gate",
						uuid = "1b5962c1-3ee5-5e08-b436-80ebf743dc3d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "435c7b88-8619-322c-9cb4-306af6a68d57",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "20cf8ece-abde-4369-b8ab-f3e59d5e0c5f",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/AutoSim",
			eventType = 26,
			name = "[Paglth’an] Detect opening Magitek Core wave",
			uuid = "651ef9fd-8d11-cdb7-a0b7-f33ea35cc329",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Paglth'an",
			name = "Draws",
			uuid = "17e380f3-f332-f9dd-bb36-bc474b94f0dd",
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
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true;return end\nlocal id=e.aoeID\nlocal drawer=TensorCore.getStaticDrawer(id==23381 and 0x8055FF55 or 0x803333FF,2)\nif id==24773 or id==23631 or id==23385 then\n    local angle=id==24773 and 120 or (id==23631 and 60 or 90)\n    local radius=id==24773 and 26 or (id==23631 and 25 or 30)\n    drawer:addTimedCone(ms,e.x,e.y,e.z,radius,math.rad(angle),e.heading,0,false,true)\nelseif id==23378 or id==23705 then\n    drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelseif id==23373 or id==23381 then\n    if e.targetAttach and e.targetAttach>0 then\n        drawer:addTimedCircleOnEnt(ms,e.targetAttach,id==23373 and 5 or 4,0,false,true)\n    end\nelse\n    drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend\nif id~=23373 and id~=23381 then\n    AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"a3197e96-a03e-362d-81ad-af16ff3a793c",
								true,
							},
							
							{
								"30f6942e-28d2-cf5c-be3b-3051ef44858a",
								true,
							},
						},
						name = "Selected boss attack telegraphs",
						uuid = "c9285cb1-af32-ef62-bbb4-0d6b74bcb804",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nif not PaglthanConfig or not PaglthanConfig.values.draws then return false end\nlocal id=eventArgs.aoeID\nreturn id==24773 or id==23631 or id==23385 or id==23378 or id==23705\nor id==24667 or id==23368 or id==23381 or id==23373 or id==23374\nor id==23371 or id==23370 or id==23708",
						name = "Selected boss attack telegraphs gate",
						uuid = "30f6942e-28d2-cf5c-be3b-3051ef44858a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "a3197e96-a03e-362d-81ad-af16ff3a793c",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 18,
			name = "[Paglth’an] Selected boss attack telegraphs",
			uuid = "51a55941-732a-b5c0-a199-2c7091c030b8",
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
						actionLua = "local e=eventArgs\nif e.isVisible then\n    data.paglthanLevin=data.paglthanLevin or {}\n    data.paglthanLevin[e.entityID]=e.entityContentID==10066 and 10 or 5\nelseif data.paglthanLevin then\n    data.paglthanLevin[e.entityID]=nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"63dba8cc-60a1-7d5a-873d-21f3cb997dfb",
								true,
							},
							
							{
								"a15973e2-bc87-57ce-b12f-ee566cb88579",
								true,
							},
						},
						name = "Track Levin visibility",
						uuid = "a2fd426d-0a8d-bf9a-900a-842cd2dc4464",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn eventArgs.entityContentID==10065 or eventArgs.entityContentID==10066",
						name = "Track Levin visibility gate",
						uuid = "a15973e2-bc87-57ce-b12f-ee566cb88579",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "63dba8cc-60a1-7d5a-873d-21f3cb997dfb",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 22,
			name = "[Paglth’an] Track Levin visibility",
			uuid = "b0356aa7-e9af-81ae-a854-55050519521b",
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
						actionLua = "local levin=data.paglthanLevin\nif not levin then return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\nfor id,radius in pairs(levin) do\n    local orb=TensorCore.mGetEntity(id)\n    if orb and orb.pos then drawer:addCircle(orb.pos.x,orb.pos.y,orb.pos.z,radius,false) end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c4196aa6-5ccb-a50d-9832-f012fcec52d2",
								true,
							},
							
							{
								"bb7042b9-18dc-e37d-9dba-13431979142d",
								true,
							},
						},
						name = "Draw visible Levin circles",
						uuid = "b6b1d42c-2ee5-f52f-b137-98a6d4982aa4",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn PaglthanConfig~=nil and PaglthanConfig.values.draws==true\nand data.paglthanLevin~=nil and next(data.paglthanLevin)~=nil",
						name = "Draw visible Levin circles gate",
						uuid = "bb7042b9-18dc-e37d-9dba-13431979142d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "c4196aa6-5ccb-a50d-9832-f012fcec52d2",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 12,
			name = "[Paglth’an] Draw visible Levin circles",
			uuid = "51dcf0bf-6b4f-cc05-89ea-4298313fd1dd",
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
						actionLua = "local e=eventArgs\ndata.paglthanRods=data.paglthanRods or {}\ndata.paglthanRods[e.entityID]=e.isVisible and true or nil\nself.used=true",
						conditions = 
						{
							
							{
								"13e79b23-0bc8-38c6-b3c1-ca10a33fd38e",
								true,
							},
							
							{
								"f455fc67-6cc0-4fe3-a0dd-5f57c4e0ce27",
								true,
							},
						},
						name = "Track Amhuluk Lightning Rods",
						uuid = "0512d088-4ac9-ca4d-b3e9-192807955664",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn eventArgs.entityContentID==108 and Argus.getEntityModel(eventArgs.entityID)==12726",
						name = "Track Amhuluk Lightning Rods gate",
						uuid = "f455fc67-6cc0-4fe3-a0dd-5f57c4e0ce27",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "13e79b23-0bc8-38c6-b3c1-ca10a33fd38e",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 22,
			name = "[Paglth’an] Track Amhuluk Lightning Rods",
			uuid = "19398d77-34a5-c47a-ba3d-543d98cbfacb",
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
						actionLua = "local ms=math.floor(eventArgs.channelTimeMax*1000)\nif ms>0 then data.paglthanRodUntil=Now()+ms end\nself.used=true",
						conditions = 
						{
							
							{
								"5b866da7-5b23-fa45-b611-cf15c0636c76",
								true,
							},
							
							{
								"364fe7d8-cc01-a034-b0a2-594e7d6dd250",
								true,
							},
						},
						name = "Draw charged Lightning Rod circles",
						uuid = "921dde1d-5bc5-1f42-a521-db9de1e5a48e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn eventArgs.entityContentID==10075 and eventArgs.spellID==23627\nand PaglthanConfig~=nil and PaglthanConfig.values.draws==true and data.paglthanRods~=nil",
						name = "Draw charged Lightning Rod circles gate",
						uuid = "364fe7d8-cc01-a034-b0a2-594e7d6dd250",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "5b866da7-5b23-fa45-b611-cf15c0636c76",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 3,
			name = "[Paglth’an] Draw charged Lightning Rod circles",
			uuid = "5dfe92de-0496-687b-9db8-03573ab710ee",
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
						actionLua = "local rods=data.paglthanRods\nif not rods then return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\nfor id in pairs(rods) do\n    local rod=TensorCore.mGetEntity(id)\n    if rod and rod.pos and TensorCore.hasBuff(id,2574) then\n        drawer:addCircle(rod.pos.x,rod.pos.y,rod.pos.z,10,false)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7d5e11fd-dff9-9cca-aaa1-264217f311c5",
								true,
							},
							
							{
								"ec4f4f3c-5c6a-4fd7-9d22-bd423d1c5e88",
								true,
							},
						},
						name = "Draw armed Lightning Rods during the cast",
						uuid = "02707b77-87c6-b90c-94db-b3933f5f8160",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn PaglthanConfig~=nil and PaglthanConfig.values.draws==true\nand data.paglthanRodUntil~=nil and Now()<data.paglthanRodUntil and data.paglthanRods~=nil",
						name = "Draw armed Lightning Rods during the cast gate",
						uuid = "ec4f4f3c-5c6a-4fd7-9d22-bd423d1c5e88",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "7d5e11fd-dff9-9cca-aaa1-264217f311c5",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 12,
			name = "[Paglth’an] Draw armed Lightning Rods during the cast",
			uuid = "27699b2a-e451-d597-9ee8-1272f2e1d378",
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
						actionLua = "data.paglthanLaunchpad=eventArgs.a2==1\nself.used=true",
						conditions = 
						{
							
							{
								"9621da91-95e5-1af5-9edf-ed5c1f2cb85c",
								true,
							},
							
							{
								"f26c86fd-075f-b2b7-b116-5fe169e11cfa",
								true,
							},
						},
						name = "Track Magitek Core launchpad",
						uuid = "fa71b735-e875-9c51-93ac-e631367e4b01",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn eventArgs.a1==13 and ((eventArgs.a2==1 and eventArgs.a3==2)\nor (eventArgs.a2==4 and eventArgs.a3==8))",
						name = "Track Magitek Core launchpad gate",
						uuid = "f26c86fd-075f-b2b7-b116-5fe169e11cfa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "9621da91-95e5-1af5-9edf-ed5c1f2cb85c",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 14,
			name = "[Paglth’an] Track Magitek Core launchpad",
			uuid = "ee45489e-b03a-8469-910b-055ab100ab6c",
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
						actionLua = "local drawer=TensorCore.getStaticDrawer(0x8040FF40,2)\ndrawer:addCircle(-175,-25,30,2,false)\nself.used=true",
						conditions = 
						{
							
							{
								"64d4984e-5406-a600-adbf-1ec320bbce55",
								true,
							},
							
							{
								"804307bc-0e71-d4a1-b4cb-44ee5aabec48",
								true,
							},
						},
						name = "Draw active Magitek Core launchpad",
						uuid = "d81a1c35-94d4-63cf-b57d-e90ea36ef63a",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nreturn data.paglthanLaunchpad==true and PaglthanConfig~=nil and PaglthanConfig.values.draws==true\nand p.pos~=nil and p.pos.y< -19 and math.abs(p.pos.x+175)<=16 and math.abs(p.pos.z-43)<=16",
						name = "Draw active Magitek Core launchpad gate",
						uuid = "804307bc-0e71-d4a1-b4cb-44ee5aabec48",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							938,
						},
						name = "Map check",
						uuid = "64d4984e-5406-a600-adbf-1ec320bbce55",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 12,
			name = "[Paglth’an] Draw active Magitek Core launchpad",
			uuid = "201673ff-a362-f572-8528-99227b1c2894",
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
						actionLua = "local e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then self.used=true;return end\nlocal id=e.aoeID\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\n-- Shapes come from the log AoE packets (BossMod has no trash modules). Cone angles are not in the packet: 90 degrees is an unverified default.\nif id==24828 or id==24821 or id==24665 or id==24823 or id==24905 then\n    drawer:addTimedCone(ms,e.x,e.y,e.z,e.aoeLength,math.rad(90),e.heading,0,false,true)\nelseif id==24674 or id==24676 then\n    drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n    drawer:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength,0,false,true)\nend\nAnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nself.used=true",
						conditions = 
						{
							
							{
								"8e394823-dfe9-4cfc-990f-bd97e8475cd0",
								true,
							},
							
							{
								"d6778de7-6371-6027-a476-06a85d1b52d3",
								true,
							},
						},
						name = "Draw trash telegraphs",
						uuid = "5a2e4e9c-6b4e-80fc-aeac-f71922ca9a14",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nif not PaglthanConfig or not PaglthanConfig.values or not PaglthanConfig.values.draws then return false end\nif eventArgs.friendly then return false end\nlocal id=eventArgs.aoeID\nreturn id==24828 or id==24821 or id==24665 or id==24823 or id==24905 or id==24904 or id==24865 or id==24824 or id==24907 or id==24674 or id==24676",
						dequeueIfLuaFalse = true,
						name = "Paglth'an trash telegraph gate",
						uuid = "d6778de7-6371-6027-a476-06a85d1b52d3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 938,
						name = "Map 938",
						uuid = "8e394823-dfe9-4cfc-990f-bd97e8475cd0",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 18,
			name = "[Paglth’an] Trash attack telegraphs",
			uuid = "46e25304-e439-d60d-b221-b16810df6e0d",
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
						actionLua = "local st=data.paglthanKanRhai\nif not st or Now()>st.untilTime then st={targets={},shapes={}};data.paglthanKanRhai=st end\nst.targets[eventArgs.entityID]=true\n-- Kan Rhai resolves about 3.7 s after it starts; keep the preview window short.\nst.untilTime=Now()+7000\nself.used=true",
						conditions = 
						{
							
							{
								"010c617f-410d-4401-b782-741e888c78f9",
								true,
							},
							
							{
								"c7f1e6d5-94c7-0c2e-91b3-c497bc756dc7",
								true,
							},
						},
						name = "Track Kan Rhai cross holders",
						uuid = "5c8d458c-b0d4-d25f-9bf8-f185053b5a88",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nif not PaglthanConfig or not PaglthanConfig.values or not PaglthanConfig.values.draws then return false end\nreturn eventArgs.markerID==260",
						dequeueIfLuaFalse = true,
						name = "Paglth'an Kan Rhai marker gate",
						uuid = "c7f1e6d5-94c7-0c2e-91b3-c497bc756dc7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 938,
						name = "Map 938",
						uuid = "010c617f-410d-4401-b782-741e888c78f9",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			eventType = 4,
			name = "[Paglth’an] Kan Rhai cross markers",
			uuid = "4109a77d-64a2-8766-8b62-d64a6907db50",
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
						actionLua = "local st=data.paglthanKanRhai\nif not st then self.used=true;return end\nfor _,u in ipairs(st.shapes) do Argus.deleteTimedShape(u) end\nst.shapes={}\nlocal me=TensorCore.mGetPlayer()\nif Now()>=st.untilTime or not me or me.localmapid~=938 then data.paglthanKanRhai=nil;self.used=true;return end\nlocal drawer=TensorCore.getStaticDrawer(0x803333FF,2)\nfor id in pairs(st.targets) do\n local pl=TensorCore.mGetEntity(id)\n if pl and pl.alive and pl.pos then\n  -- Cross 15 m each way, 6 m wide, not rotated with the boss (BossMod AOEShapeCross(15,3), IgnoreRotation).\n  for _,h in ipairs({0,math.pi/2}) do\n   st.shapes[#st.shapes+1]=drawer:addTimedRect(250,pl.pos.x,pl.pos.y,pl.pos.z,30,6,h,0,false,true)\n  end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d8278ea4-809d-46a4-9de4-c9f4130d9fd4",
								true,
							},
						},
						name = "Redraw crosses on marked players",
						uuid = "1a7b2af1-b5b6-c8f6-8545-48da41d59c28",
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
						conditionLua = "return data.paglthanKanRhai~=nil",
						dequeueIfLuaFalse = true,
						name = "Kan Rhai window active",
						uuid = "d8278ea4-809d-46a4-9de4-c9f4130d9fd4",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Draws",
			name = "[Paglth’an] Kan Rhai cross update",
			throttleTime = 100,
			uuid = "bf403122-065b-5dda-b5b0-13b83700803d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/Paglth'an",
			name = "Mitigations",
			uuid = "5cd6563a-1f27-73d0-b951-b2c7db856dd6",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"e211191c-d5ba-4090-914e-d19aee5f95a4",
								true,
							},
							
							{
								"7189e797-ae87-c52c-833f-bc2aade58913",
								true,
							},
						},
						gVar = "ACR_TensorMagnum3_Hotbar_ArmsLength",
						name = "Ground-to-ground Ballistic - Arm’s Length",
						uuid = "e5654ae5-6b00-de95-8bba-834d51eb7e98",
						variableTogglesType = 2,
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=938 then return false end\nlocal e=eventArgs\nreturn data.paglthanBoss==10076 and e.entityContentID==10067 and e.spellID==23703",
						name = "Ground-to-ground Ballistic - Arm’s Length gate",
						uuid = "7189e797-ae87-c52c-833f-bc2aade58913",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 938,
						name = "Map 938",
						uuid = "e211191c-d5ba-4090-914e-d19aee5f95a4",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/Paglth'an/Mitigations",
			enabled = false,
			eventType = 3,
			name = "[Paglth’an] Ground-to-ground Ballistic - Arm’s Length",
			throttleTime = 10000,
			uuid = "d3cb12b5-bfad-811e-a830-c8ae2faafb56",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers",
			name = "The Grand Cosmos",
			uuid = "c4dcb512-1026-1ae9-99e3-e8a1213216aa",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/The Grand Cosmos",
			name = "AutoSim",
			uuid = "d059a7c8-0c9e-8208-b3ac-c4317e52d5b8",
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
						actionLua = "gStartCombat=false\nlocal s=AnyoneCore and AnyoneCore.Settings\nif s then\n if s.DutyHelper then s.DutyHelper.enabled=false end\n if s.PrepullHelper then s.PrepullHelper.enabled=false end\nend\ndata.cosmosSetup=true\nself.used=true",
						conditions = 
						{
							
							{
								"54ed745d-6df8-ef53-8f3a-944dc9f01b44",
								true,
							},
							
							{
								"9eb6d000-c145-c05f-a218-52327ba8f53f",
								true,
							},
						},
						name = "Disable combat helpers",
						uuid = "aba0bae5-bc2e-d77e-9638-ad239d990bc2",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==884 and not data.cosmosSetup)",
						dequeueIfLuaFalse = true,
						name = "Duty setup due",
						uuid = "9eb6d000-c145-c05f-a218-52327ba8f53f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "54ed745d-6df8-ef53-8f3a-944dc9f01b44",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/AutoSim",
			name = "[Grand Cosmos] Disable combat helpers",
			throttleTime = 1000,
			uuid = "a33630a8-d5f7-fe25-b5c8-9af12bb487e8",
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
						actionLua = "self.used=true\nlocal api=TensorCore.API.TensorACR\nlocal t=TensorCore.mGetTarget()\nlocal kill={[9041]=123,[9044]=121,[9046]=192}\nif not t or not kill[t.contentid] then return end\nlocal now=api.getAutoSimTime()\nif type(now)~='number' or now<0 or now>60 then return end\napi.clearAutoSimUncertainty()\napi.clearAutoSimPhases('FullDowntime')\napi.setAutoSimKillTime(kill[t.contentid])\napi.addAutoSimUncertainty(0,20)\ndata.cosmosForecast=data.cosmosForecast or {}\ndata.cosmosForecast[t.contentid]=true",
						conditions = 
						{
							
							{
								"450bee11-9ce6-acc2-bbb1-7b7a48e9114a",
								true,
							},
							
							{
								"42aaeee4-22c7-a3ce-a485-23fc530d2f06",
								true,
							},
						},
						name = "Set kill time",
						uuid = "bba4e282-cb43-3617-bdeb-8df42d90d46e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=884 or not p.incombat then return false end\nlocal t=TensorCore.mGetTarget()\n-- Seeker of Solitude, Leannan Sith, Lugus (one clear, 08-12-2026)\nlocal kill={[9041]=123,[9044]=121,[9046]=192}\nreturn not not (t and kill[t.contentid] and not (data.cosmosForecast and data.cosmosForecast[t.contentid]))",
						dequeueIfLuaFalse = true,
						name = "New boss engaged",
						uuid = "42aaeee4-22c7-a3ce-a485-23fc530d2f06",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "450bee11-9ce6-acc2-bbb1-7b7a48e9114a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/AutoSim",
			name = "[Grand Cosmos] Set boss forecast",
			throttleTime = 500,
			uuid = "383b32f4-ee3d-2c89-89bd-d94a2843a8a2",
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
						actionLua = "self.used=true\nif not data.cosmosPick then return end\ngStartCombat=false\nPlayer:SetTarget(data.cosmosPick)\ndata.cosmosTargets=data.cosmosTargets or {}\ndata.cosmosTargets[data.cosmosPick]=true",
						conditions = 
						{
							
							{
								"2babcf4a-7210-cc14-88ba-1ad1ada53492",
								true,
							},
							
							{
								"990a0256-0e26-3f15-b0f0-e2fc33e5a522",
								true,
							},
						},
						name = "Select boss",
						uuid = "be3bbfc9-6705-93a7-9903-8ad3a5d7300f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=884 or not p.alive or p.incombat or not p.pos or ActionList:IsCasting() then return false end\nlocal current=TensorCore.mGetTarget()\nif current and current.alive and current.targetable and current.attackable then return false end\nfor _,cid in ipairs({9041,9044,9046}) do\n for _,boss in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=cid}) or {}) do\n  if boss.alive and boss.attackable and boss.targetable and boss.pos and not (data.cosmosTargets and data.cosmosTargets[boss.id]) then\n   local dx,dy,dz=boss.pos.x-p.pos.x,boss.pos.y-p.pos.y,boss.pos.z-p.pos.z\n   if dx*dx+dy*dy+dz*dz<=35*35 then data.cosmosPick=boss.id return true end\n  end\n end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Unselected boss nearby",
						uuid = "990a0256-0e26-3f15-b0f0-e2fc33e5a522",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2babcf4a-7210-cc14-88ba-1ad1ada53492",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/AutoSim",
			name = "[Grand Cosmos] Target boss before pull",
			throttleTime = 750,
			uuid = "51c3b699-8939-bb3e-bbf5-3af101527f70",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/The Grand Cosmos",
			name = "Draws",
			uuid = "baccb399-f7b9-e3b4-94b6-935de9384a19",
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
						actionLua = "self.used=true\nlocal e=eventArgs\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal id=e.aoeID\nlocal red=TensorCore.getMoogleFlatDrawer()\nif id==18282 then\n -- stack: green, follows the marked player\n TensorCore.getStaticDrawer(0x5033FF33):addTimedCircleOnEnt(ms,e.targetAttach,6)\nelseif id==18285 or id==18212 then\n red:addTimedCircleOnEnt(ms,e.targetAttach,e.aoeLength)\nelseif id==18768 then\n red:addTimedDonut(ms,e.x,e.y,e.z,5,40)\nelseif id==18275 or id==18274 then\n -- the AOE heading already points to the cleaved side (boss facing +-90 degrees in the log)\n red:addTimedCone(ms,e.x,e.y,e.z,40,math.pi,e.heading)\nelseif id==18273 then\n red:addTimedCone(ms,e.x,e.y,e.z,20,math.pi/2,e.heading)\nelseif id==18268 then\n for _,h in ipairs({e.heading,e.heading+math.pi/2}) do\n  red:addTimedRect(ms,e.x-math.sin(h)*10,e.y,e.z-math.cos(h)*10,20,4,h)\n end\nelseif id==18721 then\n red:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading)\nelse\n red:addTimedCircle(ms,e.x,e.y,e.z,e.aoeLength)\nend",
						conditions = 
						{
							
							{
								"6978ddc6-a128-440c-9781-4acfdc679b85",
								true,
							},
							
							{
								"b104be3d-82b4-073f-81f3-d69a184c8357",
								true,
							},
						},
						name = "Draw attack",
						uuid = "d8396697-0ee8-e3af-8390-541635844cf0",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=884 then return false end\nlocal ids={[18720]=1,[18721]=1,[18722]=1,[18724]=1,[18725]=1,[18734]=1,[18759]=1,[18852]=1,[18287]=1,[18282]=1,[18285]=1,[18211]=1,[18212]=1,[18768]=1,[18275]=1,[18274]=1,[18268]=1,[18273]=1,[18279]=1}\nreturn ids[eventArgs.aoeID]==1",
						dequeueIfLuaFalse = true,
						name = "Tracked attack",
						uuid = "b104be3d-82b4-073f-81f3-d69a184c8357",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 884,
						name = "Map 884",
						uuid = "6978ddc6-a128-440c-9781-4acfdc679b85",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/Draws",
			eventType = 18,
			name = "[Grand Cosmos] Hazard draws",
			uuid = "626784bd-a83f-0cb0-a9e4-8d440da95402",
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
						actionLua = "self.used=true\nlocal red=TensorCore.getMoogleFlatDrawer()\nfor _,b in pairs(TensorCore.entityList('contentid=9063') or {}) do\n if b.pos and math.abs(b.pos.x)<=23.5 then red:addTimedCircle(250,b.pos.x,b.pos.y,b.pos.z,4) end\nend",
						conditions = 
						{
							
							{
								"ec440511-882f-16e5-8b5b-f162bb2d5f5a",
								true,
							},
						},
						name = "Circle around each broom",
						uuid = "c7caec75-fe8e-28a7-87c2-42fba89bd286",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==884 and p.incombat and p.pos and math.abs(p.pos.x)<30 and math.abs(p.pos.z-180)<30)",
						dequeueIfLuaFalse = true,
						name = "Seeker of Solitude arena in combat",
						uuid = "ec440511-882f-16e5-8b5b-f162bb2d5f5a",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/Draws",
			name = "[Grand Cosmos] Seeker brooms",
			throttleTime = 200,
			uuid = "d2c35407-6bb3-72c5-9743-72473c8a2641",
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
						actionLua = "self.used=true\nlocal green=TensorCore.getStaticDrawer(0x7033FF33)\nfor _,cid in ipairs({9047,9048,9049,9050}) do\n for _,f in pairs(TensorCore.entityList('contentid='..cid) or {}) do\n  if f.pos then green:addTimedCircle(250,f.pos.x,f.pos.y,f.pos.z,2) end\n end\nend\nif not data.cosmosFlameCall or Now()-data.cosmosFlameCall>8000 then\n data.cosmosFlameCall=Now()\n TensorCore.addAlertText(3000,'Pass flame to furniture',1,2,true,75)\nend",
						conditions = 
						{
							
							{
								"93072c20-d161-cb72-bf72-1c521af05d0f",
								true,
							},
						},
						name = "Mark furniture green",
						uuid = "0e366e94-031c-7849-b400-16e6d28eff6f",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==884 and p.alive and TensorCore.hasBuff(p,2136))",
						dequeueIfLuaFalse = true,
						name = "I have Mortal Flame",
						uuid = "93072c20-d161-cb72-bf72-1c521af05d0f",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/Draws",
			name = "[Grand Cosmos] Mortal Flame - furniture",
			throttleTime = 200,
			uuid = "872f6b2d-c8b4-aea9-a1f9-d94036ece956",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Shadowbringers/The Grand Cosmos",
			name = "Mechanics",
			uuid = "6eb02357-1fbf-7bd4-859c-da30863a367a",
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
						actionLua = "local m=eventArgs.markerID\nlocal text=m==25 and 'Black Flame: aim away from furniture' or ('Charge '..(m-49)..' on you')\nTensorCore.addAlertText(4000,text,1,2,true,75)\nself.used=true",
						conditions = 
						{
							
							{
								"831d47b3-59e9-46fe-b9ca-e9b9976f7149",
								true,
							},
							
							{
								"ff3b9e94-2249-99d7-b50e-b52018ff3520",
								true,
							},
						},
						name = "Callout",
						uuid = "e40ecbf1-43e0-1ca6-a8f8-a67af6fca176",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal m=eventArgs.markerID\nreturn not not (p and p.localmapid==884 and eventArgs.entityID==p.id and (m==25 or (m>=50 and m<=53)))",
						dequeueIfLuaFalse = true,
						name = "My Lugus marker",
						uuid = "ff3b9e94-2249-99d7-b50e-b52018ff3520",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 884,
						name = "Map 884",
						uuid = "831d47b3-59e9-46fe-b9ca-e9b9976f7149",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/Mechanics",
			eventType = 4,
			name = "[Grand Cosmos] Lugus marker callouts",
			uuid = "b909cc0b-1144-64c9-ab80-be1e01d1bc21",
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
						aType = "ACR",
						conditions = 
						{
							
							{
								"3ae33b27-ab0b-4caa-847b-dfd276c0d787",
								true,
							},
							
							{
								"5584290a-8a4b-15ea-b66b-6286613a5642",
								true,
							},
							
							{
								"01c2a907-c3ea-c4f8-b0f0-fe9fdb46688a",
								true,
							},
							
							{
								"7ef69197-dc8d-ea7c-b6a0-1a4b7f9793b8",
								true,
							},
						},
						gVar = "ACR_TensorViper4_Hotbar_ArmsLength",
						uuid = "416ce472-2904-431e-b760-781a45285dc3",
						variableTogglesType = 2,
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=884 or not p.alive or eventArgs.spellID~=18209 then return false end\n-- Time left comes from the caster's own cast bar.\nlocal caster=TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast=caster and caster.castinginfo\nif not cast or cast.channelingid~=eventArgs.spellID then return false end\nlocal left=(eventArgs.channelTimeMax-cast.channeltime)*1000\nreturn left<=3500 and left>=500\n",
						name = "Ireful Wind about to hit",
						uuid = "7ef69197-dc8d-ea7c-b6a0-1a4b7f9793b8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and not (TensorCore.isCaster(p) or TensorCore.isHealer(p)))",
						dequeueIfLuaFalse = true,
						name = "Physical job",
						uuid = "01c2a907-c3ea-c4f8-b0f0-fe9fdb46688a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn not not (p and p.localmapid==884 and eventArgs.spellID==18209)",
						dequeueIfLuaFalse = true,
						name = "Ireful Wind cast",
						uuid = "5584290a-8a4b-15ea-b66b-6286613a5642",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 884,
						name = "Map 884",
						uuid = "3ae33b27-ab0b-4caa-847b-dfd276c0d787",
						version = 3,
					},
				},
			},
			displayPath = "Shadowbringers/The Grand Cosmos/Mechanics",
			eventType = 3,
			name = "[Grand Cosmos] Arm's Length for Ireful Wind",
			timeout = 15,
			uuid = "c70d99e7-556c-4ff4-ac33-b8ec42099f70",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Endwalker",
			uuid = "8fe6e1ee-95bf-630e-9bd7-d5bc50956638",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker",
			name = "The Aetherfont",
			uuid = "23760ae1-f915-19f0-a184-16b788e1ca68",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/The Aetherfont",
			name = "AutoSim",
			uuid = "62bb59f7-9021-09be-bbd8-0158b6e1661a",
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
						actionLua = "-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not AetherfontAutoSimConfig or AetherfontAutoSimConfig.fileApiVersion~=1 then\n    local C = AetherfontAutoSimConfig or {\n        enabled=true, movement=true, returnField=true, trash=true, poolFinal=true,\n        killOverride=true, kill12336=103, kill12337=108, kill12334=158,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill12336\",\"kill12337\",\"kill12334\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Aetherfont.AutoSim.lua]]\n    if not AetherfontAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill12336=math.max(15,math.min(1200,C.kill12336))\n    C.kill12337=math.max(15,math.min(1200,C.kill12337))\n    C.kill12334=math.max(15,math.min(1200,C.kill12334))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    AetherfontAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif AetherfontAutoSimConfig.poolFinal==nil then\n AetherfontAutoSimConfig.poolFinal=true\n table.insert(AetherfontAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- Runs after native map 1126, map and combat gates; no timeline timer is used.\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1126 or not p.incombat then self.used=true;return end\nlocal isCaster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\ngStartCombat = false\nlocal helpers = AnyoneCore and AnyoneCore.Settings\nif helpers and helpers.DutyHelper then helpers.DutyHelper.enabled = false end\nif helpers and helpers.PrepullHelper then helpers.PrepullHelper.enabled = false end\nlocal C=AetherfontAutoSimConfig\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t<0 then return end -- readiness wait, not completion\nif data.aetherfont_autosim then self.used=true;return end\nlocal S={enabled=C.enabled,movement=C.movement and isCaster,returnField=C.returnField and p.job==25,trash=C.trash,\n    killOverride=C.killOverride,kill12336=C.kill12336,kill12337=C.kill12337,kill12334=C.kill12334,\n    unexpectedPct=C.unexpectedPct,uncertainty=C.uncertainty,buffEnabled=C.buffEnabled,\n    buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,\n    boss=0,origin=0,counts={},phases={},phaseCount=0,anchorsSeen=0,setup=true}\ndata.aetherfont_autosim=S\n-- Filled by the evidence builder; tables are allocated once per combat.\nS.definitions={[12336]={[\"name\"]=\"Lyngbakr\",[\"anchors\"]={[33338]={5.156,35.015,58.078},[33344]={15.671,87.343}},[\"movement\"]={{16,18},{42,44},{72,74},{76,78},{88,90}}},[12337]={[\"name\"]=\"Arkas\",[\"anchors\"]={[34605]={6.188},[33358]={18.406},[33359]={27.485},[33362]={55.672},[34318]={80.5}},[\"movement\"]={{20,22},{29,31},{57,59},{82,84},{89,91},{95,97}}},[12334]={[\"name\"]=\"Octomammoth\",[\"anchors\"]={[33356]={4.172,73.485},[33347]={16.375},[33355]={40.578,139.157},[33352]={49.782,133.032}},[\"movement\"]={{29,32},{44,46},{54,56},{68,70},{123,126},{143,145}}}}\n\nfunction S.add(kind,a,b,value,relative)\n    if b<=a or a>=1200 then return end\n    b=math.min(b,1200)\n    local id=A.addAutoSimPhase(kind,a,b,value)\n    if id then\n        S.phaseCount=S.phaseCount+1\n        S.phases[S.phaseCount]={id=id,kind=kind,a=a,b=b,value=value,relative=relative}\n    end\nend\n\nfunction S.startBoss(cid,entityID,origin,now)\n    local def=S.definitions[cid]\n    if not def or S.boss~=0 or not S.enabled then return end\n    gStartCombat=false\n    S.boss=cid;S.entityID=entityID;S.origin=origin\n    A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100)\n    if S.killOverride then\n        A.setAutoSimKillTime(math.min(1200,origin+S[\"kill\"..cid]))\n        A.addAutoSimUncertainty(now,10) -- one normal-party sample: do not claim exact kill timing\n    end\n    -- Keep automatic kill uncertainty by default. Do not invent forced target downtime.\n    -- Only owned movement/field phases are authored; AoE counts and DoT targets stay live.\n    if S.movement then\n        for i=1,#def.movement do\n            local w=def.movement[i]\n            local a,b=origin+w[1],origin+w[2]\n            if b>now then\n                a=math.max(a,now)\n                S.add(\"CasterDowntime\",a,b,1,true)\n                if S.returnField then S.add(\"GroundFieldMovement\",b,b+0.2,2,true) end\n            end\n        end\n    end\n    if S.buffEnabled and S.buffPct>0 then\n        local a=origin+S.buffFirst\n        while a<1200 do\n            if a+S.buffDuration>now then S.add(\"RaidBuff\",math.max(a,now),a+S.buffDuration,1+S.buffPct/100,false) end\n            a=a+S.buffPeriod\n        end\n    end\n    C.status=\"Active: \"..def.name..\". Kill estimate: \"..(S.killOverride and \"manual\" or \"automatic\")\nend\n\nfunction S.channel(args)\n    if not S.enabled then return end\n    local cid=args.entityContentID\n    local def=S.definitions[cid]\n    if not def then return end\n    local aid=args.spellID\n    if aid==34780 then aid=34779 end\n    local anchors=def.anchors[aid]\n    if not anchors then return end -- stable boss cast identity before API work\n    if S.boss~=0 and (S.boss~=cid or S.entityID~=args.entityID) then return end\n    local valid,now=pcall(A.getAutoSimTime)\n    if not valid or type(now)~=\"number\" or now<0 or now>=1200 then return end\n    local n=(S.counts[aid] or 0)+1\n    local expected=anchors[n]\n    if not expected then return end\n    if S.boss==0 and math.abs(now-expected)>2 then return end\n    S.counts[aid]=n\n    if S.boss==0 then S.startBoss(cid,args.entityID,now-expected,now) end\n    if S.boss~=cid then return end\n    local candidate=now-expected\n    -- If enabled mid-boss, do not match a late repeat to the first occurrence.\n    if math.abs(candidate-S.origin)>2 then return end\n    local shift=candidate-S.origin\n    S.anchorsSeen=S.anchorsSeen+1\n    if math.abs(shift)<0.15 then return end\n    -- Remove every future owned phase before reinsertion, avoiding transient overlaps.\n    local movementEnd=now\n    local fieldEnd=now\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.relative and phase.id and phase.a>now+0.05 then\n            A.removeAutoSimPhase(phase.id);phase.id=nil;phase.pending=true\n        elseif phase.id and phase.a<=now+0.05 and phase.b>now then\n            if phase.kind==\"CasterDowntime\" then movementEnd=phase.b end\n            if phase.kind==\"GroundFieldMovement\" then fieldEnd=phase.b end\n        end\n    end\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.pending then\n            phase.pending=false\n            local a,b=phase.a+shift,phase.b+shift\n            local minimum=phase.kind==\"CasterDowntime\" and movementEnd or math.max(fieldEnd,movementEnd)\n            a=math.max(a,minimum,now+0.05)\n            if b>a then\n                phase.id=A.addAutoSimPhase(phase.kind,a,b,phase.value)\n                phase.a=a;phase.b=b\n                if phase.kind==\"CasterDowntime\" then movementEnd=b else fieldEnd=b end\n            end\n        end\n    end\n    S.origin=candidate\nend\n\nif S.enabled then\n    local target=TensorCore.mGetTarget()\n    if target and S.definitions[target.contentid] and target.attackable and target.incombat then\n        -- Near pull start, zero is the combat-clock origin; later setup waits for an anchor.\n        if t<=5 then S.startBoss(target.contentid,target.id,0,t) end\n    end\n    if S.boss==0 and S.trash then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"e105041a-ceac-472c-89cc-653019600be0",
								true,
							},
							
							{
								"51707762-1002-a94d-939c-fd392cf190ea",
								true,
							},
							
							{
								"02caa51b-e3d1-484b-b723-570330c80a58",
								true,
							},
							
							{
								"90fdb863-bc76-0dcf-b266-a939592ec235",
								true,
							},
						},
						name = "Set up this combat",
						uuid = "02a1a6d7-abd7-b3e0-9c05-456871ac13b9",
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
						localmapid = 1126,
						name = "The Aetherfont/AutoSim",
						uuid = "51707762-1002-a94d-939c-fd392cf190ea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and p.incombat and data.aetherfont_autosim == nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "90fdb863-bc76-0dcf-b266-a939592ec235",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1126,
						},
						name = "Map check",
						uuid = "e105041a-ceac-472c-89cc-653019600be0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "02caa51b-e3d1-484b-b723-570330c80a58",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/AutoSim",
			name = "Set up this combat",
			throttleTime = 500,
			timeout = 3,
			uuid = "0ce2d014-6a96-6bfb-8165-3752db765425",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not AetherfontAutoSimConfig or AetherfontAutoSimConfig.fileApiVersion~=1 then\n    local C = AetherfontAutoSimConfig or {\n        enabled=true, movement=true, returnField=true, trash=true, poolFinal=true,\n        killOverride=true, kill12336=103, kill12337=108, kill12334=158,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill12336\",\"kill12337\",\"kill12334\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Aetherfont.AutoSim.lua]]\n    if not AetherfontAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill12336=math.max(15,math.min(1200,C.kill12336))\n    C.kill12337=math.max(15,math.min(1200,C.kill12337))\n    C.kill12334=math.max(15,math.min(1200,C.kill12334))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    AetherfontAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif AetherfontAutoSimConfig.poolFinal==nil then\n AetherfontAutoSimConfig.poolFinal=true\n table.insert(AetherfontAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- GUI submission belongs only in OnDraw. Native Map ID gates precede it.\nlocal C=AetherfontAutoSimConfig\nlocal visible=GUI:Begin(\"The Aetherfont - AutoSim\")\nif visible then\n    GUI:TextWrapped(\"Four-player dungeon. Changes are saved and apply next combat.\")\n    local v,changed=GUI:Checkbox(\"Enable boss forecasts\",C.enabled)\n    if changed then C.enabled=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Enable the three boss forecasts. Cooldowns and potions remain controlled by your ACR.\") end\n    v,changed=GUI:Checkbox(\"Movement forecasts\",C.movement)\n    if changed then C.movement=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Short repositioning estimates from your logged positions, anchored to boss casts. These are predictions, not automatic movement.\") end\n    v,changed=GUI:Checkbox(\"Predict return to Ley Lines (BLM only)\",C.returnField)\n    if changed then C.returnField=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Predict re-entry shortly after each estimated move. Assumes you return when safe; this does not move the character.\") end\n    v,changed=GUI:Checkbox(\"Apply movement reserve to trash\",C.trash)\n    if changed then C.trash=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Use the extra movement allowance on wall-to-wall pulls. Trash lifetime, target count and cooldown use remain automatic.\") end\n    v,changed=GUI:InputFloat(\"Extra movement (%)\",C.unexpectedPct,1,5,\"%.1f\")\n    if changed then C.unexpectedPct=math.max(0,math.min(30,v));C.save() end\n    if GUI:CollapsingHeader(\"Boss kill estimates\") then\n        GUI:TextWrapped(\"Automatic by default. The optional values below come from one four-player run, not the slower Duty Support samples.\")\n        v,changed=GUI:Checkbox(\"Override automatic kill estimates\",C.killOverride)\n        if changed then C.killOverride=v;C.save() end\n        v,changed=GUI:InputFloat(\"Lyngbakr (seconds)\",C.kill12336,5,15,\"%.1f\")\n        if changed then C.kill12336=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Arkas (seconds)\",C.kill12337,5,15,\"%.1f\")\n        if changed then C.kill12337=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Octomammoth (seconds)\",C.kill12334,5,15,\"%.1f\")\n        if changed then C.kill12334=math.max(15,math.min(1200,v));C.save() end\n    end\n    v,changed=GUI:Checkbox(\"Hold offensive cooldowns on final trash (all jobs)\",C.poolFinal)\n    if changed then C.poolFinal=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Recognizes the last pack before each boss and temporarily turns off the current job’s CD switch. Radiant Finale is explicitly held too. Your previous CD setting is restored when pooling ends; songs keep their own control.\") end\n    local shared=DungeonAutoSimShared\n    if shared then\n        v,changed=GUI:SliderInt(\"Hold new boss cooldowns below HP (%) - shared\",shared.lateHP,0,20)\n        if changed then shared.lateHP=v;shared.save() end\n        if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared across these nine dungeons and all jobs. At this boss HP, stop starting offensive cooldowns; normal attacks continue. 0 disables this rule. Default 8%. Defensive controls and songs keep their own settings.\") end\n    end\n    v,changed=GUI:Checkbox(\"Forecast future party buffs\",C.buffEnabled)\n    if changed then C.buffEnabled=v;C.save() end\n    v,changed=GUI:SliderFloat(\"Combined damage bonus (%)\",C.buffPct,0,50,\"%.1f%%\",1)\n    if changed then C.buffPct=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Optional planning estimate. Zero adds no future buff windows. AST/DNC timing varies; sustained Standard Finish and Devilment should not be treated as a universal periodic damage bonus.\") end\n    GUI:Text(\"Party buff timing\")\n    GUI:TextWrapped(C.buffEnabled and \"Forecast enabled. Times are seconds from boss pull.\" or \"Forecast disabled. These values apply only when the party buff forecast is enabled.\")\n        v,changed=GUI:InputFloat(\"First buff (seconds)\",C.buffFirst,1,5,\"%.1f\")\n        if changed then C.buffFirst=math.max(0,math.min(600,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff duration (seconds)\",C.buffDuration,1,5,\"%.1f\")\n        if changed then C.buffDuration=math.max(1,math.min(C.buffPeriod-1,60,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff interval (seconds)\",C.buffPeriod,5,30,\"%.1f\")\n        if changed then C.buffPeriod=math.max(C.buffDuration+1,math.min(600,v));C.save() end\n    GUI:Separator()\n    GUI:TextWrapped(C.status)\n    if C.poolStatus then GUI:TextWrapped(C.poolStatus) end\n do\n local h=DungeonProfilePooling\n if h then\nlocal key=\"highleveldungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\n GUI:Separator()\n GUI:Text(\"Dungeon holds\")\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\n DungeonPullGather.gui()\n end\n end\n\nend\nGUI:End()\nself.used=true\n",
						conditions = 
						{
							
							{
								"54cbb743-a5d7-3a78-b85f-57f78658bf55",
								true,
							},
							
							{
								"1967a170-a1ce-ee5f-9a8e-7212a4ca828b",
								true,
							},
							
							{
								"1259f23d-bce8-4ec9-ad6e-2d6ebf41689e",
								true,
							},
						},
						name = "Settings",
						uuid = "22c0bb8b-69e5-2e85-9d8a-e6a0c1003c89",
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
						localmapid = 1126,
						name = "The Aetherfont/AutoSim",
						uuid = "1967a170-a1ce-ee5f-9a8e-7212a4ca828b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1126,
						},
						name = "Map check",
						uuid = "54cbb743-a5d7-3a78-b85f-57f78658bf55",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1259f23d-bce8-4ec9-ad6e-2d6ebf41689e",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/AutoSim",
			eventType = 13,
			name = "Settings",
			timeout = 3,
			uuid = "6e9ea985-23b0-7d90-a828-3f8029259770",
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
						actionLua = "data.aetherfont_autosim=nil\nself.used=true",
						conditions = 
						{
							
							{
								"32a65959-1350-9b7e-b450-412a1580a53f",
								true,
							},
							
							{
								"860c156c-1d4a-a459-9d41-66b4784aed4c",
								true,
							},
							
							{
								"c4e5fd07-15af-802e-bf14-a8e0a5fa0a32",
								true,
							},
						},
						name = "Reset between combats",
						uuid = "51910085-a14b-ae9e-a367-67f0aa1ff20c",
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
						localmapid = 1126,
						name = "The Aetherfont/AutoSim",
						uuid = "860c156c-1d4a-a459-9d41-66b4784aed4c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p ~= nil and not p.incombat and data.aetherfont_autosim ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "c4e5fd07-15af-802e-bf14-a8e0a5fa0a32",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1126,
						},
						name = "Map check",
						uuid = "32a65959-1350-9b7e-b450-412a1580a53f",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/AutoSim",
			name = "Reset between combats",
			throttleTime = 500,
			timeout = 3,
			uuid = "b04b01c1-31b3-0cbd-ada7-d6baf1702e13",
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
						actionLua = "data.aetherfont_autosim.channel(eventArgs)\nself.used=true",
						conditions = 
						{
							
							{
								"f8634cf4-2f88-8f6f-938b-13c39ce7c7e3",
								true,
							},
							
							{
								"33b36485-f940-3c9c-aade-a1bb3e245d4c",
								true,
							},
							
							{
								"e9ca227d-5729-4dc4-a41b-b6c494b474a8",
								true,
							},
							
							{
								"ba484f1d-4719-7540-a8a5-5e4b50053b4b",
								true,
							},
						},
						name = "Boss cast anchors",
						uuid = "cd8945a5-a046-aac9-8619-63ae83cfef66",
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
						localmapid = 1126,
						name = "The Aetherfont/AutoSim",
						uuid = "33b36485-f940-3c9c-aade-a1bb3e245d4c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.aetherfont_autosim\nif not s or not s.enabled then return false end\nlocal e=eventArgs\nreturn (e.entityContentID==12336 and (e.spellID==33338 or e.spellID==33344)) or (e.entityContentID==12337 and (e.spellID==34605 or e.spellID==33358 or e.spellID==33359 or e.spellID==33362 or e.spellID==34318)) or (e.entityContentID==12334 and (e.spellID==33356 or e.spellID==33347 or e.spellID==33355 or e.spellID==33352))",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "ba484f1d-4719-7540-a8a5-5e4b50053b4b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1126,
						},
						name = "Map check",
						uuid = "f8634cf4-2f88-8f6f-938b-13c39ce7c7e3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e9ca227d-5729-4dc4-a41b-b6c494b474a8",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/AutoSim",
			eventType = 3,
			name = "Boss cast anchors",
			timeout = 3,
			uuid = "8dacdd72-a5a1-94bf-b058-25f4f62aab3b",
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
						actionLua = "data.aetherfont_final_trash=true\nself.used=true",
						conditions = 
						{
							
							{
								"1022ccbb-f3bf-8109-ae5a-82ebd27b8971",
								true,
							},
							
							{
								"df00bb6b-41c2-8fb5-bb9b-366ed3376364",
								true,
							},
							
							{
								"595b9a26-f3c7-4c34-a4c0-8c3fc8fe95a2",
								true,
							},
							
							{
								"95ea1854-6b0a-5002-8277-8ac5f0491529",
								true,
							},
						},
						name = "Recognize final trash before bosses",
						uuid = "995a420b-2e13-94be-8f53-5d70ed6c7e4c",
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
						localmapid = 1126,
						name = "The Aetherfont/AutoSim",
						uuid = "df00bb6b-41c2-8fb5-bb9b-366ed3376364",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal c=AetherfontAutoSimConfig\nlocal s=data.aetherfont_autosim\nif not p or p.job~=25 or not p.incombat or not c or not c.enabled or not c.poolFinal or not s or s.boss~=0 then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.incombat then return false end\nreturn (t.contentid==12340 or t.contentid==12341 or t.contentid==12345 or t.contentid==12346 or t.contentid==12347 or t.contentid==12348 or t.contentid==12349 or t.contentid==12350)\nand not data.aetherfont_final_trash\nand ((p.pos.y > 10 and p.pos.y < 30 and (p.pos.x+329)^2+(p.pos.z-238)^2 < 45^2)\nor (p.pos.y > 35 and p.pos.y < 55 and (p.pos.x-392)^2+(p.pos.z+134)^2 < 45^2)\nor (p.pos.y > -825 and p.pos.y < -805 and (p.pos.x+360)^2+(p.pos.z+128)^2 < 45^2))",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "95ea1854-6b0a-5002-8277-8ac5f0491529",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1126,
						},
						name = "Map check",
						uuid = "1022ccbb-f3bf-8109-ae5a-82ebd27b8971",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "595b9a26-f3c7-4c34-a4c0-8c3fc8fe95a2",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/AutoSim",
			name = "Recognize final trash before bosses",
			throttleTime = 500,
			timeout = 3,
			uuid = "c8057a39-d275-3f5f-9d77-5e23de34ea3e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/The Aetherfont",
			name = "Draws",
			uuid = "844196d2-407b-19fe-89b3-7c43a9cda349",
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
						actionLua = "local e=eventArgs\nlocal shapes={[33339]={\"Circle\",8},[33340]={\"Circle\",15},[33344]={\"Cone\",40,180},[33342]={\"Circle\",5},[33360]={\"Circle\",10},[34713]={\"Circle\",10},[33367]={\"Circle\",10},[33365]={\"Circle\",6},[33362]={\"Circle\",10},[34321]={\"Circle\",10},[34714]={\"Circle\",10},[33363]={\"Rect\",0},[33346]={\"Rect\",0},[33348]={\"Cone\",16,120},[33354]={\"Cone\",35,180},[34551]={\"Cone\",35,180},[33353]={\"Circle\",8},[33351]={\"Circle\",12},[33355]={\"Donut\",20,26},[34436]={\"Circle\",6}}\nlocal shape=shapes[e.aoeID]\nlocal ms=e.startTime+e.duration*1000-Now()\nif ms>0 and ms<20000 then\n    local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n    if shape[1]==\"Circle\" then\n        drawer:addTimedCircle(ms,e.x,e.y,e.z,shape[2],0,false,true)\n    elseif shape[1]==\"Cone\" then\n        drawer:addTimedCone(ms,e.x,e.y,e.z,shape[2],math.rad(shape[3]),e.heading,0,false,true)\n    elseif shape[1]==\"Donut\" then\n        drawer:addTimedDonut(ms,e.x,e.y,e.z,shape[2],shape[3],0,false,true)\n    elseif e.aoeWidth>0 and e.aoeLength>0 then\n        drawer:addTimedRect(ms,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\n    end\n    AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.1)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ce1476fd-4d73-79aa-937d-e249d200e2f6",
								true,
							},
							
							{
								"130825e9-ff42-ae2d-a376-591ba1080c32",
								true,
							},
							
							{
								"8c04f05f-7242-3f71-b790-aa6e9b468ea4",
								true,
							},
						},
						name = "Selected attack telegraphs",
						uuid = "04db67e1-97da-64f4-978f-8725a7c1b29e",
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
						localmapid = 1126,
						name = "The Aetherfont/Draws",
						uuid = "130825e9-ff42-ae2d-a376-591ba1080c32",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\n-- Waterspout (33342) is drawn on the targeted player by its own reaction.\nreturn not e.friendly and (e.aoeID==33339 or e.aoeID==33340 or e.aoeID==33344 or e.aoeID==33360 or e.aoeID==34713 or e.aoeID==33367 or e.aoeID==33365 or e.aoeID==33362 or e.aoeID==34321 or e.aoeID==34714 or e.aoeID==33363 or e.aoeID==33346 or e.aoeID==33348 or e.aoeID==33354 or e.aoeID==34551 or e.aoeID==33353 or e.aoeID==33351 or e.aoeID==33355 or e.aoeID==34436)",
						dequeueIfLuaFalse = true,
						name = "Relevant state",
						uuid = "8c04f05f-7242-3f71-b790-aa6e9b468ea4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1126,
						},
						name = "Map check",
						uuid = "ce1476fd-4d73-79aa-937d-e249d200e2f6",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/Draws",
			eventType = 18,
			name = "Selected attack telegraphs",
			timeout = 3,
			uuid = "f211e217-c789-5a47-8186-348ee19afa3f",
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
						actionLua = "local e=eventArgs\ndata.octoSub=data.octoSub or {list={}}\nlocal s=data.octoSub\nlocal ent=TensorCore.mGetEntity(e.entityID)\nif ent and ent.pos then s.bx,s.by,s.bz=ent.pos.x,ent.pos.y,ent.pos.z end\ns.list[#s.list+1]={id=e.aoeID,x=e.x,y=e.y,z=e.z,h=e.heading,expire=Now()+((e.duration or 5)+0.5)*1000}\nself.used=true",
						conditions = 
						{
							
							{
								"695982c0-368d-707c-b563-c18f96912836",
								true,
							},
							
							{
								"65023ce3-d5db-afeb-8d66-6c9c6a4668fb",
								true,
							},
						},
						name = "Store hazard",
						uuid = "6f705f38-b64b-49c9-8b81-0877b7e06df2",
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
						localmapid = 1126,
						name = "Aetherfont map",
						uuid = "695982c0-368d-707c-b563-c18f96912836",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==33346 or id==33348 or id==33351 or id==33353 or id==33354 or id==33355 or id==34551 or id==33344 or id==41360",
						dequeueIfLuaFalse = true,
						name = "Octomammoth/Lyngbakr hazard",
						uuid = "65023ce3-d5db-afeb-8d66-6c9c6a4668fb",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/Draws",
			eventType = 18,
			name = "[Draw] Octomammoth - subtractive hazard capture",
			uuid = "26104a93-a160-771a-99e1-296f41fe740e",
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
						actionLua = "self.used=true\nlocal s=data.octoSub\nif not s or not s.list then return end\nlocal now=Now()\nfor i=#s.list,1,-1 do if now>=s.list[i].expire then table.remove(s.list,i) end end\nif #s.list==0 or not s.bx then return end\nlocal channel=Argus2.getNextUnusedChannel(true)\nif not channel then return end\nlocal flags=Argus2.RenderFlags\nlocal baseFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUSION_BASE\nlocal maskFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUDE\nlocal safe=TensorCore.getStaticDrawer(0x5000FF00,1,channel,baseFlags)\nlocal mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,channel,maskFlags)\nlocal octo=false\nfor _,d in ipairs(s.list) do if d.id~=33344 and d.id~=41360 then octo=true break end end\nlocal y=s.list[1].y\nif octo then\n -- Octomammoth arena (BossMod): 5 islands r8 at 25y from (-370,-368), plus 4 bridges\n local cx,cz=-370,-368\n for i=0,4 do\n  local a=-math.pi/2+i*math.pi/4\n  safe:addCircle(cx+math.sin(a)*25,y,cz+math.cos(a)*25,8,false,baseFlags)\n end\n for i=0,3 do\n  local a=-math.pi*3/8+i*math.pi/4\n  safe:addRect(cx+math.sin(a)*21.2,y,cz+math.cos(a)*21.2,5.3,5.5,a,false,baseFlags)\n end\nelse\n safe:addCircle(s.bx,s.by,s.bz,30,false,baseFlags)\nend\nfor _,d in ipairs(s.list) do\n local id=d.id\n if id==33346 then mask:addRect(d.x,d.y,d.z,22,8,d.h,false,maskFlags)\n elseif id==33348 then mask:addCone(d.x,d.y,d.z,16,math.pi*2/3,d.h,false,maskFlags)\n elseif id==33354 or id==34551 then mask:addCone(d.x,d.y,d.z,35,math.pi,d.h,false,maskFlags)\n elseif id==33344 or id==41360 then mask:addCone(d.x,d.y,d.z,40,math.pi,d.h,false,maskFlags)\n elseif id==33351 then mask:addCircle(d.x,d.y,d.z,12,false,maskFlags)\n elseif id==33353 then mask:addCircle(d.x,d.y,d.z,8,false,maskFlags)\n elseif id==33355 then mask:addDonut(d.x,d.y,d.z,20,26,false,maskFlags) end\nend",
						conditions = 
						{
							
							{
								"1e830da3-99e2-7ec5-b2b6-233de5855ec7",
								true,
							},
							
							{
								"308f3992-c161-602e-9c70-ea7ac8f1f00c",
								true,
							},
						},
						name = "Draw safe area",
						uuid = "d31829c8-8eb5-6563-bd25-a4ae214c07d6",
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
						localmapid = 1126,
						name = "Aetherfont map",
						uuid = "1e830da3-99e2-7ec5-b2b6-233de5855ec7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.octoSub\nreturn not not (s and s.list and #s.list>0)",
						name = "Hazards active",
						uuid = "308f3992-c161-602e-9c70-ea7ac8f1f00c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont/Draws",
			eventType = 12,
			name = "[Draw] Octomammoth - subtractive safe area",
			uuid = "25f8ca5a-1ac9-0a47-a9b1-13a5b7642bcc",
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
						actionLua = "local list = MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif list then\n  for id, label in pairs({ [33335] = 'Body Slam', [33338] = 'Upsweep', [33342] = 'Waterspout', [33364] = 'Battle Cry', [34605] = 'Battle Cry', [33356] = 'Tidal Roar', [34551] = 'Breathstroke' }) do\n    list[id] = { label = label, source = 'High Level Dungeons Reactions' }\n  end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"ad4ec0e9-7034-a9f1-8eb1-331d2a4297ba",
								true,
							},
							
							{
								"e582b89b-9acf-ad42-9717-68eacec2981a",
								true,
							},
						},
						name = "Apply Aetherfont blacklist",
						uuid = "03c41e14-55e9-0623-a194-32b662e6c1e2",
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
						localmapid = 1126,
						name = "Aetherfont map",
						uuid = "ad4ec0e9-7034-a9f1-8eb1-331d2a4297ba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local list = MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not list then return false end\nfor id, label in pairs({ [33335] = 'Body Slam', [33338] = 'Upsweep', [33342] = 'Waterspout', [33364] = 'Battle Cry', [34605] = 'Battle Cry', [33356] = 'Tidal Roar', [34551] = 'Breathstroke' }) do\n  local e = list[id]\n  if type(e) ~= 'table' or e.label ~= label or e.source ~= 'High Level Dungeons Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "e582b89b-9acf-ad42-9717-68eacec2981a",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont",
			name = "[Utility] The Aetherfont - Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "8bfd14f8-2143-e553-b745-0e2e24b34299",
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
						actionLua = "-- Waterspout: 5y spread that follows the targeted player until it resolves.\nTensorCore.getMoogleDrawer():addTimedCircleOnEnt((eventArgs.channelTimeMax + 0.3) * 1000, eventArgs.targetID, 5, 0, false)\nself.used = true\n",
						conditions = 
						{
							
							{
								"4f77e418-7f10-473f-a577-b275fe4cb6ac",
								true,
							},
							
							{
								"179c8e88-dbed-1d5f-a599-bb721a7113e0",
								true,
							},
						},
						name = "Draw 5y circle on the target",
						uuid = "fb3c9161-25fd-f096-9729-9e9c793605d9",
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
						conditionLua = "return Player.localmapid == 1126 and eventArgs.spellID == 33342",
						name = "Aetherfont, Waterspout",
						uuid = "179c8e88-dbed-1d5f-a599-bb721a7113e0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1126,
						name = "Map 1126",
						uuid = "4f77e418-7f10-473f-a577-b275fe4cb6ac",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/The Aetherfont",
			eventType = 3,
			name = "[Aetherfont] Lyngbakr - Waterspout spreads on players",
			uuid = "64f32428-bcb7-f4ce-be67-4c940fd0c13f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Endwalker",
			name = "Lunar Subterrane",
			uuid = "16ff5fb8-b9de-c1fc-b9bd-6463d9055974",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Endwalker/Lunar Subterrane",
			name = "AutoSim",
			uuid = "b09ef6a0-33f3-4e38-b492-7044534d7ae1",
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
						actionLua = "data.lunar_subterrane_autosim=nil\ndata.lunar_final_trash=nil\ndata.lunar_pool_next=nil\nself.used=true",
						conditions = 
						{
							
							{
								"ab58ec1e-1e24-b8c2-b417-6f1e461a676e",
								true,
							},
							
							{
								"a4d346f2-227c-4fd3-9587-00908eb71e42",
								true,
							},
							
							{
								"8e6825b8-4f84-9cd5-b7d6-3b1ee317ad07",
								true,
							},
							
							{
								"2fd9c0cb-6f29-d5d7-a834-a92b49a75658",
								true,
							},
						},
						name = "Reset between combats",
						uuid = "19f71228-a725-80c0-93f4-c1eaebbd08d2",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "a4d346f2-227c-4fd3-9587-00908eb71e42",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						inCombatType = 2,
						name = "Out of combat",
						uuid = "8e6825b8-4f84-9cd5-b7d6-3b1ee317ad07",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.lunar_subterrane_autosim ~= nil",
						name = "Has combat state",
						uuid = "2fd9c0cb-6f29-d5d7-a834-a92b49a75658",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "ab58ec1e-1e24-b8c2-b417-6f1e461a676e",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			name = "[Lunar AutoSim] Reset between combats",
			timeout = 2,
			uuid = "030d5fc6-7f73-2365-9c2d-3f2621c58a0a",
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
						actionLua = "data.lunar_final_trash=true\nself.used=true",
						conditions = 
						{
							
							{
								"b007294b-4e8e-251a-9ded-1964cd93e247",
								true,
							},
							
							{
								"90f7b3d5-56f3-232f-b81f-d1026e69c3b6",
								true,
							},
							
							{
								"98cd8aff-5f83-fd8d-bb05-a3bc3137a5cd",
								true,
							},
							
							{
								"8dc18964-7cdf-4f74-85ad-dd33fcfe3e2c",
								true,
							},
							
							{
								"e558a35f-955e-bfbf-bb8d-23e5bc280701",
								true,
							},
							
							{
								"a4534404-b13b-bda8-b296-0e4051a503d3",
								true,
							},
						},
						name = "Recognize final trash before Dark Elf",
						uuid = "b3a0f046-168a-4901-9159-967135ea575a",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "90f7b3d5-56f3-232f-b81f-d1026e69c3b6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "98cd8aff-5f83-fd8d-bb05-a3bc3137a5cd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=LunarSubterraneAutoSimConfig\nlocal s=data.lunar_subterrane_autosim\nreturn c~=nil and c.enabled and c.poolFinal and s~=nil and s.boss==0 and not data.lunar_final_trash",
						name = "Pooling enabled; not yet detected",
						uuid = "e558a35f-955e-bfbf-bb8d-23e5bc280701",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Party",
						comparator = 2,
						conditionType = 4,
						inRangeValue = 30,
						name = "Within 30 yalms",
						partyTargetType = "Detection Target",
						uuid = "abbfdf46-a209-6a1d-807c-f6d7dd0472ec",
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
								"abbfdf46-a209-6a1d-807c-f6d7dd0472ec",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12652",
						partyTargetContentID = 12652,
						uuid = "b0ea6176-7b0d-1ad2-bb0d-7e80caa1dad2",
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
								"abbfdf46-a209-6a1d-807c-f6d7dd0472ec",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12653",
						partyTargetContentID = 12653,
						uuid = "817e9528-ab43-d0db-b089-70935696d4d8",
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
								"b0ea6176-7b0d-1ad2-bb0d-7e80caa1dad2",
								true,
							},
							
							{
								"817e9528-ab43-d0db-b089-70935696d4d8",
								true,
							},
						},
						matchAnyBuff = true,
						name = "Either final-pack enemy",
						partyTargetNumber = 0,
						uuid = "a4534404-b13b-bda8-b296-0e4051a503d3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "b007294b-4e8e-251a-9ded-1964cd93e247",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "8dc18964-7cdf-4f74-85ad-dd33fcfe3e2c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			name = "[Lunar AutoSim] Recognize final trash before Dark Elf",
			timeout = 2,
			uuid = "b260888b-3ba0-c886-b6ca-d44bd7aba76f",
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
						actionLua = "data.lunar_final_trash=true\nself.used=true",
						conditions = 
						{
							
							{
								"727826f3-dae6-8a27-913c-259eed3c5f27",
								true,
							},
							
							{
								"aae2c4e8-9d69-8252-b2a0-4207270022ee",
								true,
							},
							
							{
								"9eee4b5a-7cb1-964d-8045-e3fc8aa80a5c",
								true,
							},
							
							{
								"81d6efeb-c59e-4287-a74d-cc2a44fa6d75",
								true,
							},
							
							{
								"4bb0830b-6011-d03f-8600-d842517cd8e3",
								true,
							},
							
							{
								"c455e092-0aeb-c2ed-af33-56122049eeea",
								true,
							},
						},
						name = "Recognize final trash before Durante",
						uuid = "8858f5b0-2e94-be3e-acd5-e144574e369a",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "aae2c4e8-9d69-8252-b2a0-4207270022ee",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "9eee4b5a-7cb1-964d-8045-e3fc8aa80a5c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=LunarSubterraneAutoSimConfig\nlocal s=data.lunar_subterrane_autosim\nreturn c~=nil and c.enabled and c.poolFinal and s~=nil and s.boss==0 and not data.lunar_final_trash",
						name = "Pooling enabled; not yet detected",
						uuid = "4bb0830b-6011-d03f-8600-d842517cd8e3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Party",
						comparator = 2,
						conditionType = 4,
						inRangeValue = 30,
						name = "Within 30 yalms",
						partyTargetType = "Detection Target",
						uuid = "9007d380-53a4-e47f-8f8d-e43ac342ebb4",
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
								"9007d380-53a4-e47f-8f8d-e43ac342ebb4",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12581",
						partyTargetContentID = 12581,
						uuid = "bf7b4b02-d978-6f79-a96f-bebdf68f99b6",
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
								"9007d380-53a4-e47f-8f8d-e43ac342ebb4",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12582",
						partyTargetContentID = 12582,
						uuid = "102cab26-8c67-bd6e-a7cf-606cbe184af0",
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
								"9007d380-53a4-e47f-8f8d-e43ac342ebb4",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12583",
						partyTargetContentID = 12583,
						uuid = "14443faa-2496-f700-9cc5-0231c82eceb4",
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
								"9007d380-53a4-e47f-8f8d-e43ac342ebb4",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12660",
						partyTargetContentID = 12660,
						uuid = "65722f01-9c91-45b4-9c49-423c404b3134",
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
								"9007d380-53a4-e47f-8f8d-e43ac342ebb4",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12661",
						partyTargetContentID = 12661,
						uuid = "1729aeb5-6d51-35c9-8927-098f89f719b7",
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
								"bf7b4b02-d978-6f79-a96f-bebdf68f99b6",
								true,
							},
							
							{
								"102cab26-8c67-bd6e-a7cf-606cbe184af0",
								true,
							},
							
							{
								"14443faa-2496-f700-9cc5-0231c82eceb4",
								true,
							},
							
							{
								"65722f01-9c91-45b4-9c49-423c404b3134",
								true,
							},
							
							{
								"1729aeb5-6d51-35c9-8927-098f89f719b7",
								true,
							},
						},
						matchAnyBuff = true,
						name = "Either final-pack enemy",
						partyTargetNumber = 0,
						uuid = "c455e092-0aeb-c2ed-af33-56122049eeea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "727826f3-dae6-8a27-913c-259eed3c5f27",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "81d6efeb-c59e-4287-a74d-cc2a44fa6d75",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			name = "[Lunar AutoSim] Recognize final trash before Durante",
			timeout = 2,
			uuid = "aaa29b4c-a53b-d153-82ba-1bebfd747a83",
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
						actionLua = "local s=data.lunar_subterrane_autosim\nif s then s.channel(eventArgs) end\nself.used=true",
						conditions = 
						{
							
							{
								"53f98fc8-3e31-9dd2-bac6-ae2c5fb08424",
								true,
							},
							
							{
								"08a56439-d103-e81d-9058-41ef74be8552",
								true,
							},
							
							{
								"a8ea705e-2d63-dfab-a5d1-eda3a33c0fc9",
								true,
							},
							
							{
								"e12b2c93-7035-dd39-8fc9-5cfaf6e09bcc",
								true,
							},
							
							{
								"bca8aede-d53a-40f0-874e-0249fb58a94d",
								true,
							},
							
							{
								"87543825-203a-bd9c-9659-95d4770d8c5d",
								true,
							},
						},
						name = "Dark Elf cast anchors",
						uuid = "54a197e4-c805-1e7f-a2ff-8d6e6a4d43e5",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "08a56439-d103-e81d-9058-41ef74be8552",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "a8ea705e-2d63-dfab-a5d1-eda3a33c0fc9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 12500,
						name = "Dark Elf",
						uuid = "e12b2c93-7035-dd39-8fc9-5cfaf6e09bcc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.lunar_subterrane_autosim\nreturn s~=nil and s.enabled",
						name = "Forecast ready",
						uuid = "87543825-203a-bd9c-9659-95d4770d8c5d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "53f98fc8-3e31-9dd2-bac6-ae2c5fb08424",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "bca8aede-d53a-40f0-874e-0249fb58a94d",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			eventType = 3,
			name = "[Lunar AutoSim] Dark Elf cast anchors",
			timeout = 2,
			uuid = "2da4fbf8-ec83-ec4b-ab92-1499c15b9c98",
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
						actionLua = "local s=data.lunar_subterrane_autosim\nif s then s.channel(eventArgs) end\nself.used=true",
						conditions = 
						{
							
							{
								"cfb69eb3-c6b7-9ce7-b5d4-220814e73cfd",
								true,
							},
							
							{
								"7310f06a-d611-098d-a476-70bb1b26376b",
								true,
							},
							
							{
								"e62dfba1-f3bb-909b-9e3b-4f6ef1d5040a",
								true,
							},
							
							{
								"ba3fd076-1d27-73d5-955e-04b22925eccb",
								true,
							},
							
							{
								"f9da37d0-0808-4a17-ae1c-d325679029cd",
								true,
							},
							
							{
								"9517b9ff-490f-8e78-8e7c-2904e2897768",
								true,
							},
						},
						name = "Durante cast anchors",
						uuid = "1fc771ea-b61d-8dde-b6ff-c81b6a2cc263",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "7310f06a-d611-098d-a476-70bb1b26376b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "e62dfba1-f3bb-909b-9e3b-4f6ef1d5040a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 12584,
						name = "Durante",
						uuid = "ba3fd076-1d27-73d5-955e-04b22925eccb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.lunar_subterrane_autosim\nreturn s~=nil and s.enabled",
						name = "Forecast ready",
						uuid = "9517b9ff-490f-8e78-8e7c-2904e2897768",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "cfb69eb3-c6b7-9ce7-b5d4-220814e73cfd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "f9da37d0-0808-4a17-ae1c-d325679029cd",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			eventType = 3,
			name = "[Lunar AutoSim] Durante cast anchors",
			timeout = 2,
			uuid = "0b971a2b-0668-859c-a3d6-aafd00f96aa4",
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
						actionLua = "data.lunar_final_trash=true\nself.used=true",
						conditions = 
						{
							
							{
								"9a06cc98-7ad5-394c-a155-866470ca4d2e",
								true,
							},
							
							{
								"6377ebdf-7228-a111-aae1-168b61ea9de4",
								true,
							},
							
							{
								"d8635870-21fc-0192-9045-da3155be6448",
								true,
							},
							
							{
								"06475c5e-0586-4fda-b443-1d6deba541b4",
								true,
							},
							
							{
								"620dae60-e15b-7ea2-8218-9d394de9eb4a",
								true,
							},
							
							{
								"e60a1156-4d33-a29e-8202-58dd2659c439",
								true,
							},
						},
						name = "Recognize final trash before Damcyan Antlion",
						uuid = "1e5f1862-12bb-01eb-b42d-a323727f939f",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "6377ebdf-7228-a111-aae1-168b61ea9de4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "d8635870-21fc-0192-9045-da3155be6448",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=LunarSubterraneAutoSimConfig\nlocal s=data.lunar_subterrane_autosim\nreturn c~=nil and c.enabled and c.poolFinal and s~=nil and s.boss==0 and not data.lunar_final_trash",
						name = "Pooling enabled; not yet detected",
						uuid = "620dae60-e15b-7ea2-8218-9d394de9eb4a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Party",
						comparator = 2,
						conditionType = 4,
						inRangeValue = 30,
						name = "Within 30 yalms",
						partyTargetType = "Detection Target",
						uuid = "653c3af3-42b1-4ccf-9b09-96481745dd87",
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
								"653c3af3-42b1-4ccf-9b09-96481745dd87",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12575",
						partyTargetContentID = 12575,
						uuid = "4d7c5859-fe6d-7e5b-9e9c-e22d5f352449",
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
								"653c3af3-42b1-4ccf-9b09-96481745dd87",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12655",
						partyTargetContentID = 12655,
						uuid = "f73e5811-f332-ea36-9826-67cd8734f1e3",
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
								"653c3af3-42b1-4ccf-9b09-96481745dd87",
								true,
							},
						},
						filterTargetType = "ContentID",
						name = "Final pack 12656",
						partyTargetContentID = 12656,
						uuid = "04bfe4c2-af4c-d709-93d9-f380c879e650",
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
								"4d7c5859-fe6d-7e5b-9e9c-e22d5f352449",
								true,
							},
							
							{
								"f73e5811-f332-ea36-9826-67cd8734f1e3",
								true,
							},
							
							{
								"04bfe4c2-af4c-d709-93d9-f380c879e650",
								true,
							},
						},
						matchAnyBuff = true,
						name = "Either final-pack enemy",
						partyTargetNumber = 0,
						uuid = "e60a1156-4d33-a29e-8202-58dd2659c439",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "9a06cc98-7ad5-394c-a155-866470ca4d2e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "06475c5e-0586-4fda-b443-1d6deba541b4",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			name = "[Lunar AutoSim] Recognize final trash before Damcyan Antlion",
			timeout = 2,
			uuid = "3f9a46d7-7155-18ce-817b-de2aa6e0be03",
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
						actionLua = "local c=LunarSubterraneAutoSimConfig\nlocal s=data.lunar_subterrane_autosim\nif not c or not c.enabled or not c.poolFinal or not s or s.boss~=0 then self.used=true;return end\nlocal target=TensorCore.mGetTarget()\nif target and (target.contentid==12500 or target.contentid==12484 or target.contentid==12584) then data.lunar_final_trash=nil;self.used=true;return end\nlocal now=Now()\nif not data.lunar_pool_next or now>=data.lunar_pool_next then\n local a=TensorCore.API.TensorACR\n local ll=a.holdActionUntil(3573,now+750)\n local mf=a.holdActionUntil(158,now+750)\n data.lunar_pool_next=now+250\n c.poolStatus=(ll and mf) and \"Holding Ley Lines + Manafont for next boss\" or \"Current ACR did not accept both cooldown holds\"\nend\nself.used=true",
						conditions = 
						{
							
							{
								"df82b6f2-b056-57ec-bd62-692f055bcf2d",
								true,
							},
							
							{
								"82597557-16bd-3c7b-a389-2eba35b9884f",
								true,
							},
							
							{
								"b1934e3b-fdfb-868c-9fc0-eef6e1d75121",
								true,
							},
							
							{
								"bdce3d30-74e3-46d1-be44-3185c317344c",
								true,
							},
							
							{
								"1162b2a5-0737-a2a7-81ce-3cbd6188fd1f",
								true,
							},
						},
						name = "Hold Ley Lines + Manafont on final trash",
						uuid = "c7b5664d-786e-80a1-8ed6-178f7793b2ee",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "df82b6f2-b056-57ec-bd62-692f055bcf2d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 13,
						jobValue = "BLACKMAGE",
						name = "Black Mage",
						uuid = "82597557-16bd-3c7b-a389-2eba35b9884f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "b1934e3b-fdfb-868c-9fc0-eef6e1d75121",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.lunar_final_trash==true",
						name = "Final trash detected",
						uuid = "1162b2a5-0737-a2a7-81ce-3cbd6188fd1f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "bdce3d30-74e3-46d1-be44-3185c317344c",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			enabled = false,
			name = "[Lunar AutoSim] Final-trash hold - replaced by shared cooldown control",
			timeout = 2,
			uuid = "d4974df9-db62-b70e-a5d6-307a741fde51",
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
						actionLua = "local s=data.lunar_subterrane_autosim\nif s then s.channel(eventArgs) end\nself.used=true",
						conditions = 
						{
							
							{
								"69480363-086e-3c0e-9838-7907fd62c35b",
								true,
							},
							
							{
								"c65ade39-078b-2d44-b5f4-7ba7c17bb10f",
								true,
							},
							
							{
								"93a4de5b-65f3-2153-9cb7-d94ed1f8c64f",
								true,
							},
							
							{
								"65669f76-b9e7-7235-948a-05ce1bf1283e",
								true,
							},
							
							{
								"d840330b-8a64-49e5-9b35-b1a0342a95b4",
								true,
							},
							
							{
								"20ab78e0-3e0c-249a-a82b-0efcead347d6",
								true,
							},
						},
						name = "Damcyan Antlion cast anchors",
						uuid = "10a297a0-e7f9-7e16-98be-723306b6dcba",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "c65ade39-078b-2d44-b5f4-7ba7c17bb10f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "93a4de5b-65f3-2153-9cb7-d94ed1f8c64f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 12484,
						name = "Damcyan Antlion",
						uuid = "65669f76-b9e7-7235-948a-05ce1bf1283e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.lunar_subterrane_autosim\nreturn s~=nil and s.enabled",
						name = "Forecast ready",
						uuid = "20ab78e0-3e0c-249a-a82b-0efcead347d6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "69480363-086e-3c0e-9838-7907fd62c35b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d840330b-8a64-49e5-9b35-b1a0342a95b4",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			eventType = 3,
			name = "[Lunar AutoSim] Damcyan Antlion cast anchors",
			timeout = 2,
			uuid = "74e3d721-9f5a-b63d-b028-d5b14df472e8",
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
						actionLua = "-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not LunarSubterraneAutoSimConfig or LunarSubterraneAutoSimConfig.fileApiVersion~=1 then\n    local C = LunarSubterraneAutoSimConfig or {\n        enabled=true, movement=true, returnField=true, trash=true, poolFinal=true,\n        killOverride=true, kill12500=125.891, kill12484=132.86, kill12584=175.298,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill12500\",\"kill12484\",\"kill12584\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\LunarSubterrane.AutoSim.lua]]\n    if not LunarSubterraneAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill12500=math.max(15,math.min(1200,C.kill12500))\n    C.kill12484=math.max(15,math.min(1200,C.kill12484))\n    C.kill12584=math.max(15,math.min(1200,C.kill12584))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    LunarSubterraneAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif LunarSubterraneAutoSimConfig.poolFinal==nil then\n LunarSubterraneAutoSimConfig.poolFinal=true\n table.insert(LunarSubterraneAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- Runs after native map 1164, map and combat gates; no timeline timer is used.\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1164 or not p.incombat then self.used=true;return end\nlocal isCaster=p.job==25 or p.job==27 or p.job==35 or p.job==42 or p.job==36 or p.job==24 or p.job==28 or p.job==33 or p.job==40\nlocal C=LunarSubterraneAutoSimConfig\nlocal A=TensorCore.API.TensorACR\nlocal ok,t=pcall(A.getAutoSimTime)\nif not ok or type(t)~=\"number\" or t<0 then return end -- readiness wait, not completion\nif data.lunar_subterrane_autosim then self.used=true;return end\nlocal S={enabled=C.enabled,movement=C.movement and isCaster,returnField=C.returnField and p.job==25,trash=C.trash,\n    killOverride=C.killOverride,kill12500=C.kill12500,kill12484=C.kill12484,kill12584=C.kill12584,\n    unexpectedPct=C.unexpectedPct,uncertainty=C.uncertainty,buffEnabled=C.buffEnabled,\n    buffPct=C.buffPct,buffFirst=C.buffFirst,buffDuration=C.buffDuration,buffPeriod=C.buffPeriod,\n    boss=0,origin=0,counts={},phases={},phaseCount=0,anchorsSeen=0,setup=true}\ndata.lunar_subterrane_autosim=S\n-- Filled by the evidence builder; tables are allocated once per combat.\nS.definitions={[12500]={[\"name\"]=\"Dark Elf\",[\"movement\"]={{49.0,50.5},{52.0,53.0}},[\"anchors\"]={[34777]={4.469,29.258,61.828,134.734},[35205]={10.61,53.219,91.844},[34779]={19.117,83.727},[34778]={37.422,69.945,142.953},[34781]={46.586,79.102,152.101},[35204]={102.024},[34782]={113.219,122.368}}},[12484]={[\"name\"]=\"Damcyan Antlion\",[\"movement\"]={{22.5,24.0},{48.5,50.5},{63.5,64.5},{66.5,69.5},{97.0,98.0},{104.5,108.5},{109.5,111.0},{112.5,114.5},{125.5,130.0}},[\"anchors\"]={[34813]={8.188,77.164,137.969},[34818]={15.32,41.446,102.25},[34816]={30.32,91.188,152.0},[34821]={57.875,118.672},[34443]={67.023,127.844}}},[12584]={[\"name\"]=\"Durante\",[\"movement\"]={{22.5,23.5},{38.0,39.0},{59.5,62.0},{104.5,107.5},{138.0,140.0},{157.5,162.0},{165.0,166.0}},[\"anchors\"]={[35011]={6.179,116.812,206.219},[36057]={15.64,50.96,219.859},[35003]={31.367,72.07,95.531,187.031},[35905]={77.148,100.641,192.109},[35007]={129.094},[35009]={136.68},[36055]={147.132},[35001]={156.452},[34995]={173.43}}}}\n\nfunction S.add(kind,a,b,value,relative)\n    if b<=a or a>=1200 then return end\n    b=math.min(b,1200)\n    local id=A.addAutoSimPhase(kind,a,b,value)\n    if id then\n        S.phaseCount=S.phaseCount+1\n        S.phases[S.phaseCount]={id=id,kind=kind,a=a,b=b,value=value,relative=relative}\n    end\nend\n\nfunction S.startBoss(cid,entityID,origin,now)\n    local def=S.definitions[cid]\n    if not def or S.boss~=0 or not S.enabled then return end\n    S.boss=cid;S.entityID=entityID;S.origin=origin\n    A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100)\n    if S.killOverride then\n        A.setAutoSimKillTime(math.min(1200,origin+S[\"kill\"..cid]))\n        A.addAutoSimUncertainty(now,10) -- one normal-party sample: do not claim exact kill timing\n    end\n    -- Keep automatic kill uncertainty by default. Do not invent forced target downtime.\n    -- Only owned movement/field phases are authored; AoE counts and DoT targets stay live.\n    if S.movement then\n        for i=1,#def.movement do\n            local w=def.movement[i]\n            local a,b=origin+w[1],origin+w[2]\n            if b>now then\n                a=math.max(a,now)\n                S.add(\"CasterDowntime\",a,b,1,true)\n                if S.returnField then S.add(\"GroundFieldMovement\",b,b+0.2,2,true) end\n            end\n        end\n    end\n    if S.buffEnabled and S.buffPct>0 then\n        local a=origin+S.buffFirst\n        while a<1200 do\n            if a+S.buffDuration>now then S.add(\"RaidBuff\",math.max(a,now),a+S.buffDuration,1+S.buffPct/100,false) end\n            a=a+S.buffPeriod\n        end\n    end\n    C.status=\"Active: \"..def.name..\". Kill estimate: \"..(S.killOverride and \"manual\" or \"automatic\")\nend\n\nfunction S.channel(args)\n    if not S.enabled then return end\n    local cid=args.entityContentID\n    local def=S.definitions[cid]\n    if not def then return end\n    local aid=args.spellID\n    if aid==34780 then aid=34779 end\n    local anchors=def.anchors[aid]\n    if not anchors then return end -- stable boss cast identity before API work\n    if S.boss~=0 and (S.boss~=cid or S.entityID~=args.entityID) then return end\n    local valid,now=pcall(A.getAutoSimTime)\n    if not valid or type(now)~=\"number\" or now<0 or now>=1200 then return end\n    local n=(S.counts[aid] or 0)+1\n    local expected=anchors[n]\n    if not expected then return end\n    if S.boss==0 and math.abs(now-expected)>2 then return end\n    S.counts[aid]=n\n    if S.boss==0 then S.startBoss(cid,args.entityID,now-expected,now) end\n    if S.boss~=cid then return end\n    local candidate=now-expected\n    -- If enabled mid-boss, do not match a late repeat to the first occurrence.\n    if math.abs(candidate-S.origin)>2 then return end\n    local shift=candidate-S.origin\n    S.anchorsSeen=S.anchorsSeen+1\n    if math.abs(shift)<0.15 then return end\n    -- Remove every future owned phase before reinsertion, avoiding transient overlaps.\n    local movementEnd=now\n    local fieldEnd=now\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.relative and phase.id and phase.a>now+0.05 then\n            A.removeAutoSimPhase(phase.id);phase.id=nil;phase.pending=true\n        elseif phase.id and phase.a<=now+0.05 and phase.b>now then\n            if phase.kind==\"CasterDowntime\" then movementEnd=phase.b end\n            if phase.kind==\"GroundFieldMovement\" then fieldEnd=phase.b end\n        end\n    end\n    for i=1,S.phaseCount do\n        local phase=S.phases[i]\n        if phase.pending then\n            phase.pending=false\n            local a,b=phase.a+shift,phase.b+shift\n            local minimum=phase.kind==\"CasterDowntime\" and movementEnd or math.max(fieldEnd,movementEnd)\n            a=math.max(a,minimum,now+0.05)\n            if b>a then\n                phase.id=A.addAutoSimPhase(phase.kind,a,b,phase.value)\n                phase.a=a;phase.b=b\n                if phase.kind==\"CasterDowntime\" then movementEnd=b else fieldEnd=b end\n            end\n        end\n    end\n    S.origin=candidate\nend\n\nif S.enabled then\n    local target=TensorCore.mGetTarget()\n    if target and S.definitions[target.contentid] and target.attackable and target.incombat then\n        -- Near pull start, zero is the combat-clock origin; later setup waits for an anchor.\n        if t<=5 then S.startBoss(target.contentid,target.id,0,t) end\n    end\n    if S.boss==0 and S.trash then A.setAutoSimUnexpectedMovementPct(S.unexpectedPct/100) end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"e260f69e-8985-13e8-a3f3-fd6aea54864f",
								true,
							},
							
							{
								"4b5d3e8d-ed1f-bb3a-ba5f-8d5cc2ca6ca4",
								true,
							},
							
							{
								"e2985892-4fbd-59a7-a9e6-c5ac331ad784",
								true,
							},
							
							{
								"1a553b87-c5b0-4c96-b9d5-f76a212bcefa",
								true,
							},
							
							{
								"35405cd6-dbd3-2d64-8173-b6ba700ad8e9",
								true,
							},
						},
						name = "Set up this combat",
						uuid = "55fff724-64be-6d48-b15e-431a8ca6fd13",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "4b5d3e8d-ed1f-bb3a-ba5f-8d5cc2ca6ca4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "e2985892-4fbd-59a7-a9e6-c5ac331ad784",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.lunar_subterrane_autosim == nil",
						name = "Setup not completed",
						uuid = "35405cd6-dbd3-2d64-8173-b6ba700ad8e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "e260f69e-8985-13e8-a3f3-fd6aea54864f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1a553b87-c5b0-4c96-b9d5-f76a212bcefa",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			name = "[Lunar AutoSim] Set up this combat",
			timeout = 2,
			uuid = "73c207fc-cc83-0216-8fb3-2f89b0618147",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Shared, persisted preferences only. Pull-specific solver state lives in data.\nif not LunarSubterraneAutoSimConfig or LunarSubterraneAutoSimConfig.fileApiVersion~=1 then\n    local C = LunarSubterraneAutoSimConfig or {\n        enabled=true, movement=true, returnField=true, trash=true, poolFinal=true,\n        killOverride=true, kill12500=125.891, kill12484=132.86, kill12584=175.298,\n        unexpectedPct=5, uncertainty=1, buffEnabled=false, buffPct=0,\n        buffFirst=5, buffDuration=20, buffPeriod=120,\n        status=\"Ready. Saved changes apply next combat.\"\n    }\n    C.keys={\"enabled\",\"movement\",\"returnField\",\"trash\",\"poolFinal\",\"killOverride\",\n        \"kill12500\",\"kill12484\",\"kill12584\",\"unexpectedPct\",\"uncertainty\",\n        \"buffEnabled\",\"buffPct\",\"buffFirst\",\"buffDuration\",\"buffPeriod\"}\n    C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\LunarSubterrane.AutoSim.lua]]\n    if not LunarSubterraneAutoSimConfig and FileExists(C.path) then\n     local saved=FileLoad(C.path)\n     if type(saved)==\"table\" then\n      for _,key in ipairs(C.keys) do\n       local v=saved[key]\n       if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n      end\n     end\n    end\n    C.unexpectedPct=math.max(0,math.min(30,C.unexpectedPct))\n    C.uncertainty=math.max(0,math.min(10,C.uncertainty))\n    C.buffPct=math.max(0,math.min(50,C.buffPct))\n    C.buffDuration=math.max(1,math.min(60,C.buffDuration))\n    C.buffPeriod=math.max(C.buffDuration+1,math.min(600,C.buffPeriod))\n    C.buffFirst=math.max(0,math.min(600,C.buffFirst))\n    C.kill12500=math.max(15,math.min(1200,C.kill12500))\n    C.kill12484=math.max(15,math.min(1200,C.kill12484))\n    C.kill12584=math.max(15,math.min(1200,C.kill12584))\n    function C.save()\n     local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n     if not FolderExists(folder) then FolderCreate(folder) end\n     local values={}\n     for _,key in ipairs(C.keys) do values[key]=C[key] end\n     FileSave(C.path,values)\n     C.status=\"Saved. Changes apply next combat.\"\n    end\n    C.fileApiVersion=1\n    C.save()\n    LunarSubterraneAutoSimConfig=C\nend\n\n-- Migrate an already initialized settings table without replacing user choices.\nif LunarSubterraneAutoSimConfig.poolFinal==nil then\n LunarSubterraneAutoSimConfig.poolFinal=true\n table.insert(LunarSubterraneAutoSimConfig.keys,\"poolFinal\")\nend\n\n-- GUI submission belongs only in OnDraw. Native Map ID gates precede it.\nlocal C=LunarSubterraneAutoSimConfig\nlocal visible=GUI:Begin(\"Lunar Subterrane - AutoSim\")\nif visible then\n    GUI:TextWrapped(\"Four-player dungeon. Changes are saved and apply next combat.\")\n    local v,changed=GUI:Checkbox(\"Enable boss forecasts\",C.enabled)\n    if changed then C.enabled=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Enable the three boss forecasts. Cooldowns and potions remain controlled by your ACR.\") end\n    v,changed=GUI:Checkbox(\"Movement forecasts\",C.movement)\n    if changed then C.movement=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Short repositioning estimates from your logged positions, anchored to boss casts. These are predictions, not automatic movement.\") end\n    v,changed=GUI:Checkbox(\"Predict return to Ley Lines (BLM only)\",C.returnField)\n    if changed then C.returnField=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Predict re-entry shortly after each estimated move. Assumes you return when safe; this does not move the character.\") end\n    v,changed=GUI:Checkbox(\"Apply movement reserve to trash\",C.trash)\n    if changed then C.trash=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Use the extra movement allowance on wall-to-wall pulls. Trash lifetime, target count and cooldown use remain automatic.\") end\n    v,changed=GUI:InputFloat(\"Extra movement (%)\",C.unexpectedPct,1,5,\"%.1f\")\n    if changed then C.unexpectedPct=math.max(0,math.min(30,v));C.save() end\n    if GUI:CollapsingHeader(\"Boss kill estimates\") then\n        GUI:TextWrapped(\"Automatic by default. The optional values below come from one four-player run, not the slower Duty Support samples.\")\n        v,changed=GUI:Checkbox(\"Override automatic kill estimates\",C.killOverride)\n        if changed then C.killOverride=v;C.save() end\n        v,changed=GUI:InputFloat(\"Dark Elf (seconds)\",C.kill12500,5,15,\"%.1f\")\n        if changed then C.kill12500=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Damcyan Antlion (seconds)\",C.kill12484,5,15,\"%.1f\")\n        if changed then C.kill12484=math.max(15,math.min(1200,v));C.save() end\n        v,changed=GUI:InputFloat(\"Durante (seconds)\",C.kill12584,5,15,\"%.1f\")\n        if changed then C.kill12584=math.max(15,math.min(1200,v));C.save() end\n    end\n    v,changed=GUI:Checkbox(\"Hold offensive cooldowns on final trash (all jobs)\",C.poolFinal)\n    if changed then C.poolFinal=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Recognizes the last pack before each boss and temporarily turns off the current job’s CD switch. Radiant Finale is explicitly held too. Your previous CD setting is restored when pooling ends; songs keep their own control.\") end\n    local shared=DungeonAutoSimShared\n    if shared then\n        v,changed=GUI:SliderInt(\"Hold new boss cooldowns below HP (%) - shared\",shared.lateHP,0,20)\n        if changed then shared.lateHP=v;shared.save() end\n        if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared across these nine dungeons and all jobs. At this boss HP, stop starting offensive cooldowns; normal attacks continue. 0 disables this rule. Default 8%. Defensive controls and songs keep their own settings.\") end\n    end\n    v,changed=GUI:Checkbox(\"Forecast future party buffs\",C.buffEnabled)\n    if changed then C.buffEnabled=v;C.save() end\n    v,changed=GUI:SliderFloat(\"Combined damage bonus (%)\",C.buffPct,0,50,\"%.1f%%\",1)\n    if changed then C.buffPct=v;C.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Optional planning estimate. Zero adds no future buff windows. AST/DNC timing varies; sustained Standard Finish and Devilment should not be treated as a universal periodic damage bonus.\") end\n    GUI:Text(\"Party buff timing\")\n    GUI:TextWrapped(C.buffEnabled and \"Forecast enabled. Times are seconds from boss pull.\" or \"Forecast disabled. These values apply only when the party buff forecast is enabled.\")\n        v,changed=GUI:InputFloat(\"First buff (seconds)\",C.buffFirst,1,5,\"%.1f\")\n        if changed then C.buffFirst=math.max(0,math.min(600,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff duration (seconds)\",C.buffDuration,1,5,\"%.1f\")\n        if changed then C.buffDuration=math.max(1,math.min(C.buffPeriod-1,60,v));C.save() end\n        v,changed=GUI:InputFloat(\"Buff interval (seconds)\",C.buffPeriod,5,30,\"%.1f\")\n        if changed then C.buffPeriod=math.max(C.buffDuration+1,math.min(600,v));C.save() end\n    GUI:Separator()\n    GUI:TextWrapped(C.status)\n    if C.poolStatus then GUI:TextWrapped(C.poolStatus) end\n do\n local h=DungeonProfilePooling\n if h then\nlocal key=\"highleveldungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\n GUI:Separator()\n GUI:Text(\"Dungeon holds\")\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\n DungeonPullGather.gui()\n end\n end\n\nend\nGUI:End()\nself.used=true\n",
						conditions = 
						{
							
							{
								"bb98852a-48ff-239a-97e0-1666de1351f4",
								true,
							},
							
							{
								"e42637da-b0ea-f95a-92db-536598331dad",
								true,
							},
							
							{
								"7a749710-77be-4ef7-818d-a7978bbef711",
								true,
							},
						},
						name = "Settings",
						uuid = "47509b0c-f6d2-af3a-bd86-3342d8998674",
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
						localmapid = 1164,
						name = "Lunar Subterrane (1164)",
						uuid = "e42637da-b0ea-f95a-92db-536598331dad",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Map check",
						uuid = "bb98852a-48ff-239a-97e0-1666de1351f4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "7a749710-77be-4ef7-818d-a7978bbef711",
						version = 3,
					},
				},
			},
			displayPath = "Endwalker/Lunar Subterrane/AutoSim",
			eventType = 13,
			name = "[Lunar AutoSim] Settings",
			timeout = 2,
			uuid = "09d27fca-d2c9-3528-a5ab-933bd672c4f1",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl