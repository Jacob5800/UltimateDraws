local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Settings",
			uuid = "447fd3ac-a3c4-c16d-801b-e97cb0d1bc52",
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
						actionLua = "-- Shared helpers are initialized before any settings or mechanic consumer.\nif not LevellingDungeons or LevellingDungeons.version~=17 then\n    local previous = LevellingDungeons\n    local L={version=17,definitions={[969]={[\"name\"]=\"The Tower of Babil\",[\"sync\"]=84,[\"bosses\"]={[10279]={[\"name\"]=\"Barnabas\",[\"anchors\"]={[25159]=4.281,[25322]=4.281},[\"kill\"]=138,[\"movement\"]={{35,39},{64.6,69},{134,137}},[\"downtime\"]={},[\"center\"]={-300,71}},[10282]={[\"name\"]=\"Lugae\",[\"anchors\"]={[25338]=4.172},[\"kill\"]=142,[\"movement\"]={{35.4,39.4},{101.3,105.3}},[\"downtime\"]={},[\"center\"]={221,306}},[10285]={[\"name\"]=\"Anima\",[\"anchors\"]={[25342]=5.11},[\"kill\"]=257,[\"movement\"]={{23,26},{32.5,34.5},{56.4,60},{190.2,194}},[\"downtime\"]={{80.985,99.11},{151.063,177.157}},[\"center\"]={0,-180}}},[\"pools\"]={{[\"ids\"]={[10872]=true,[10874]=true},[\"x\"]=-294,[\"y\"]=-180,[\"z\"]=134},{[\"ids\"]={[10883]=true},[\"x\"]=396,[\"y\"]=0,[\"z\"]=-169},{[\"ids\"]={[10887]=true,[10891]=true},[\"x\"]=0,[\"y\"]=481,[\"z\"]=-119}}},[1036]={name=\"Sastasha\",sync=15,bosses={[1204]={name=\"Chopper\",anchors={[351]=13.125},kill=35,movement={},downtime={},center={74.723,-47.074}},[13821]={name=\"Captain Madison (first fight)\",anchors={[870]=14.579},kill=49.9,movement={},downtime={},center=nil},[1382]={name=\"Captain Madison\",anchors={[870]=3.016},kill=47.5,movement={},downtime={},center={-182.2,244.6}},[1206]={name=\"Denn the Orcatoothed\",anchors={[556]=19.75},kill=43.75,movement={},downtime={},center={-330.465,314.839}}},pools={}},[1037]={name=\"The Tam-Tara Deepcroft\",sync=19,bosses={[73]={name=\"Galvanth the Dominator\",anchors={[971]=0.094},kill=79,movement={},downtime={},center={-52.765,-12.789}}},pools={}},[1167]={[\"name\"]=\"Ihuykatumu\",[\"sync\"]=92,[\"bosses\"]={[12723]={[\"name\"]=\"Prime Punutiy\",[\"anchors\"]={[36492]=5.187},[\"kill\"]=135,[\"movement\"]={{14.76,16.56},{28.75,30.55},{53.93,55.73},{59.26,61.06}},[\"center\"]={35.0,-95.0},[\"downtime\"]={}},[12716]={[\"name\"]=\"Drowsie\",[\"anchors\"]={[39132]=9.218},[\"kill\"]=126.1,[\"movement\"]={{33.5,35.3},{44.5,46.3},{59.37,61.17},{64.81,66.61},{103.64,105.44},{122.74,124.54}},[\"center\"]={80.0,53.0},[\"downtime\"]={}},[12711]={[\"name\"]=\"Apollyon\",[\"anchors\"]={[36340]=5.39},[\"kill\"]=158.8,[\"movement\"]={{60.2,61.6},{67.1,69.9},{140.5,144.0}},[\"center\"]={-107.0,265.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[12768]=true},[\"x\"]=-73.106,[\"y\"]=-194.0,[\"z\"]=-32.517},{[\"ids\"]={[12720]=true},[\"x\"]=179.278,[\"y\"]=-159.059,[\"z\"]=112.016},{[\"ids\"]={[12774]=true,[12775]=true},[\"x\"]=-76.127,[\"y\"]=-115.12,[\"z\"]=333.547},{[\"ids\"]={[12720]=true},[\"x\"]=130.173,[\"y\"]=-154.404,[\"z\"]=112.566}}},[1193]={[\"name\"]=\"Worqor Zormor\",[\"sync\"]=94,[\"bosses\"]={[12699]={[\"name\"]=\"Ryoqor Terteh\",[\"anchors\"]={[36279]=9.017},[\"kill\"]=113.8,[\"movement\"]={{35.7,37.5},{38.68,40.48},{69.36,71.16},{72.42,74.22},{95.19,96.99},{97.16,98.96}},[\"center\"]={-108.0,119.0},[\"downtime\"]={}},[12703]={[\"name\"]=\"Kahderyor\",[\"anchors\"]={[36282]=4.179},[\"kill\"]=nil,[\"movement\"]={},[\"center\"]={-53.0,-57.0},[\"downtime\"]={}},[12705]={[\"name\"]=\"Gurfurlur\",[\"anchors\"]={[36269]=5.203},[\"kill\"]=nil,[\"movement\"]={{71.84,73.64}},[\"center\"]={-54.0,-195.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[12810]=true,[12811]=true,[12813]=true,[12819]=true},[\"x\"]=-100.633,[\"y\"]=6.964,[\"z\"]=171.649},{[\"ids\"]={[12815]=true},[\"x\"]=-71.367,[\"y\"]=99.967,[\"z\"]=-13.535},{[\"ids\"]={[12821]=true,[12824]=true},[\"x\"]=-77.165,[\"y\"]=358.109,[\"z\"]=-105.821},{[\"ids\"]={[12810]=true,[12811]=true,[12813]=true,[12819]=true},[\"x\"]=-72.068,[\"y\"]=1.552,[\"z\"]=189.715}}},[1194]={[\"name\"]=\"The Skydeep Cenote\",[\"sync\"]=96,[\"bosses\"]={[12755]={[\"name\"]=\"Feather Ray\",[\"anchors\"]={[36739]=6.203},[\"kill\"]=132.2,[\"movement\"]={{26.24,28.04},{43.09,44.89},{83.5,85.3},{91.25,93.05}},[\"center\"]={-105.0,-160.0},[\"downtime\"]={}},[12888]={[\"name\"]=\"Firearms\",[\"anchors\"]={[36448]=8.164},[\"kill\"]=132.1,[\"movement\"]={},[\"center\"]={-85.0,-155.0},[\"downtime\"]={}},[12728]={[\"name\"]=\"Maulskull\",[\"anchors\"]={[36669]=5.242},[\"kill\"]=173.0,[\"movement\"]={},[\"center\"]={100.0,-430.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[12866]=true},[\"x\"]=-106.676,[\"y\"]=-51.585,[\"z\"]=-97.887},{[\"ids\"]={[12876]=true},[\"x\"]=-79.088,[\"y\"]=-210.0,[\"z\"]=-87.114},{[\"ids\"]={[12876]=true,[13067]=true},[\"x\"]=102.175,[\"y\"]=-194.9,[\"z\"]=-359.023},{[\"ids\"]={[12876]=true,[12877]=true,[13067]=true},[\"x\"]=105.76,[\"y\"]=-194.85,[\"z\"]=-354.574}}},[1198]={[\"name\"]=\"Vanguard\",[\"sync\"]=98,[\"bosses\"]={[12750]={[\"name\"]=\"Vanguard Commander R8\",[\"anchors\"]={[36571]=6.156},[\"kill\"]=132.5,[\"movement\"]={{25.42,27.22}},[\"center\"]={-100.0,207.0},[\"downtime\"]={}},[12757]={[\"name\"]=\"Protector\",[\"anchors\"]={[37161]=6.187},[\"kill\"]=135.6,[\"movement\"]={{24.11,28.19},{28.47,32.53},{32.86,36.89},{84.83,96.62},{106.89,110.91},{111.22,115.23},{115.59,119.48},{126.32,128.12}},[\"center\"]={0.0,-100.0},[\"downtime\"]={}},[12752]={[\"name\"]=\"Zander the Snakeskinner\",[\"anchors\"]={[36594]=6.156},[\"kill\"]=182.5,[\"movement\"]={{19.73,21.53},{45.28,47.08},{50.53,52.33},{55.84,57.64},{61.03,62.83}},[\"center\"]={90.0,-430.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[12778]=true},[\"x\"]=-94.317,[\"y\"]=0.08,[\"z\"]=282.127},{[\"ids\"]={[12780]=true},[\"x\"]=-47.166,[\"y\"]=7.0,[\"z\"]=-11.215},{[\"ids\"]={[12777]=true,[12780]=true},[\"x\"]=82.628,[\"y\"]=7.0,[\"z\"]=-327.443},{[\"ids\"]={[12780]=true},[\"x\"]=-10.391,[\"y\"]=7.03,[\"z\"]=-39.201}}},[1208]={[\"name\"]=\"Origenics\",[\"sync\"]=100,[\"bosses\"]={[12741]={[\"name\"]=\"Herpekaris\",[\"anchors\"]={[36519]=6.203},[\"kill\"]=142.2,[\"movement\"]={{118.45,120.25}},[\"center\"]={-88.0,-180.0},[\"downtime\"]={}},[12693]={[\"name\"]=\"Deceiver\",[\"anchors\"]={[36371]=7.156},[\"kill\"]=160.2,[\"movement\"]={{50.2,52.0},{108.92,110.72},{133.28,135.08}},[\"center\"]={-172.0,-142.0},[\"downtime\"]={}},[12695]={[\"name\"]=\"Ambrose the Undeparted\",[\"anchors\"]={[36436]=6.219},[\"kill\"]=201.9,[\"movement\"]={{23.46,25.27},{110.57,112.37}},[\"center\"]={190.0,0.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[12894]=true,[12895]=true},[\"x\"]=-165.728,[\"y\"]=-94.0,[\"z\"]=-90.196},{[\"ids\"]={[10792]=true,[12840]=true},[\"x\"]=183.337,[\"y\"]=0.0,[\"z\"]=59.129},{[\"ids\"]={[12834]=true},[\"x\"]=27.633,[\"y\"]=302.0,[\"z\"]=92.586}}},[974]={[\"name\"]=\"Ktisis Hyperboreia\",[\"sync\"]=88,[\"bosses\"]={[10396]={[\"name\"]=\"Lyssa\",[\"anchors\"]={[25182]=5.141},[\"kill\"]=156.6,[\"movement\"]={{48.94,50.74},{58.04,59.84},{121.75,123.55},{130.82,132.62}},[\"center\"]={-144.0,49.0},[\"downtime\"]={{23.35,36.45},{82.9,99.0}}},[10398]={[\"name\"]=\"Ladon Lord\",[\"anchors\"]={[25743]=4.172},[\"kill\"]=138.3,[\"movement\"]={},[\"center\"]={0.0,48.0},[\"downtime\"]={}},[10399]={[\"name\"]=\"Hermes\",[\"anchors\"]={[25886]=7.187},[\"kill\"]=nil,[\"movement\"]={{26.45,28.34},{51.49,53.29},{63.17,65.04},{66.17,68.04},{129.07,130.87},{132.07,133.91},{135.07,136.87},{138.12,140.0}},[\"center\"]={0.0,-50.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[10500]=true},[\"x\"]=-92.79,[\"y\"]=488.06,[\"z\"]=87.541},{[\"ids\"]={[10505]=true,[10506]=true,[10507]=true},[\"x\"]=-5.187,[\"y\"]=624.002,[\"z\"]=128.337},{[\"ids\"]={[10511]=true},[\"x\"]=-32.181,[\"y\"]=-140.0,[\"z\"]=8.56},{[\"ids\"]={[10503]=true,[10507]=true},[\"x\"]=6.729,[\"y\"]=624.0,[\"z\"]=175.219}}},[822]={[\"name\"]=\"Mt. Gulg\",[\"sync\"]=80,[\"bosses\"]={[8260]={[\"name\"]=\"Forgiven Cruelty\",[\"anchors\"]={[15611]=9.211},[\"kill\"]=120.9,[\"movement\"]={{18.33,20.13},{68.9,70.7},{111.51,113.31}},[\"center\"]={188.0,-170.0},[\"downtime\"]={}},[8261]={[\"name\"]=\"Forgiven Whimsy\",[\"anchors\"]={[15627]=11.101},[\"kill\"]=135.2,[\"movement\"]={{102.47,104.27},{124.97,126.77}},[\"center\"]={-240.0,-50.0},[\"downtime\"]={}},[8262]={[\"name\"]=\"Forgiven Obscenity\",[\"anchors\"]={[15636]=9.165},[\"kill\"]=181.4,[\"movement\"]={{20.47,22.27},{37.94,39.74},{48.34,50.14},{80.9,82.7},{91.0,92.8},{167.46,169.26}},[\"center\"]={-240.0,237.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[8267]=true,[8269]=true},[\"x\"]=-203.994,[\"y\"]=202.0,[\"z\"]=-105.326},{[\"ids\"]={[7864]=true},[\"x\"]=-230.322,[\"y\"]=204.37,[\"z\"]=185.953},{[\"ids\"]={[8262]=true,[8264]=true,[8265]=true},[\"x\"]=317.159,[\"y\"]=-54.458,[\"z\"]=-164.904},{[\"ids\"]={[8262]=true,[8264]=true,[8265]=true},[\"x\"]=317.159,[\"y\"]=-54.458,[\"z\"]=-164.904},{[\"ids\"]={[8262]=true,[8264]=true,[8265]=true},[\"x\"]=312.274,[\"y\"]=-53.627,[\"z\"]=-158.284},{[\"ids\"]={[8262]=true,[8264]=true,[8265]=true},[\"x\"]=312.274,[\"y\"]=-53.627,[\"z\"]=-158.284}}},[1065]={[\"name\"]=\"The Aery\",[\"sync\"]=56,[\"bosses\"]={[3452]={[\"name\"]=\"Rangda\",[\"anchors\"]={[3889]=6.765},[\"kill\"]=nil,[\"movement\"]={},[\"center\"]=nil,[\"downtime\"]={}},[3455]={[\"name\"]=\"Gyascutus\",[\"anchors\"]={[30191]=5.156},[\"kill\"]=94.0,[\"movement\"]={},[\"center\"]=nil,[\"downtime\"]={}},[3458]={[\"name\"]=\"Nidhogg\",[\"anchors\"]={[30206]=6.234},[\"kill\"]=nil,[\"movement\"]={},[\"center\"]=nil,[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[3442]=true,[3443]=true,[4402]=true},[\"x\"]=350.698,[\"y\"]=81.176,[\"z\"]=-107.988},{[\"ids\"]={[11993]=true},[\"x\"]=97.473,[\"y\"]=47.042,[\"z\"]=53.574},{[\"ids\"]={[3438]=true,[3439]=true},[\"x\"]=34.562,[\"y\"]=129.838,[\"z\"]=-151.69}}},[1038]={[\"name\"]=\"Copperbell Mines\",[\"sync\"]=20,[\"bosses\"]={[548]={[\"name\"]=\"Kottos\",[\"anchors\"]={[28545]=5.172},[\"kill\"]=37.4,[\"movement\"]={},[\"center\"]=nil,[\"downtime\"]={}},[554]={[\"name\"]=\"Ichorous Ire\",[\"anchors\"]={[28462]=6.328},[\"kill\"]=32.8,[\"movement\"]={{26.0,27.8}},[\"center\"]=nil,[\"downtime\"]={}},[101]={[\"name\"]=\"Gyges the Great\",[\"anchors\"]={[28762]=8.14},[\"kill\"]=32.6,[\"movement\"]={{12.34,14.14}},[\"center\"]=nil,[\"downtime\"]={}}},[\"pools\"]={}},[1245]={[\"name\"]=\"Halatali\",[\"sync\"]=23,[\"bosses\"]={[1194]={[\"name\"]=\"Firemane\",[\"anchors\"]={[40592]=6.594},[\"kill\"]=nil,[\"movement\"]={{8.79,10.59}},[\"center\"]=nil,[\"downtime\"]={}},[1196]={[\"name\"]=\"Thunderclap Guivre\",[\"anchors\"]={[40595]=6.195},[\"kill\"]=60.7,[\"movement\"]={{8.39,10.2},{52.26,54.06}},[\"center\"]={-179.0,-133.0},[\"downtime\"]={}},[1197]={[\"name\"]=\"Tangata\",[\"anchors\"]={[40602]=6.149},[\"kill\"]=102.7,[\"movement\"]={{55.84,57.64}},[\"center\"]=nil,[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[117]=true},[\"x\"]=-80.034,[\"y\"]=-11.021,[\"z\"]=-102.495}}},[1039]={[\"name\"]=\"The Thousand Maws of Toto-Rak\",[\"sync\"]=27,[\"bosses\"]={[444]={[\"name\"]=\"Graffias\",[\"anchors\"]={[701]=14.25},[\"kill\"]=40.5,[\"movement\"]={{15.37,17.17},{38.47,40.27}},[\"center\"]={215.0,-145.0},[\"downtime\"]={}}},[\"pools\"]={}},[1040]={[\"name\"]=\"Haukke Manor\",[\"sync\"]=31,[\"bosses\"]={[423]={[\"name\"]=\"Manor Claviger\",[\"anchors\"]={},[\"kill\"]=nil,[\"movement\"]={},[\"center\"]=nil,[\"downtime\"]={}},[427]={[\"name\"]=\"Manor Steward\",[\"anchors\"]={},[\"kill\"]=46.2,[\"movement\"]={},[\"center\"]=nil,[\"downtime\"]={}},[422]={[\"name\"]=\"Lady Amandine\",[\"anchors\"]={[28640]=9.524},[\"kill\"]=nil,[\"movement\"]={},[\"center\"]={0.0,4.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[428]=true},[\"x\"]=32.059,[\"y\"]=17.0,[\"z\"]=-4.471}}},[1041]={[\"name\"]=\"Brayflox's Longstop\",[\"sync\"]=34,[\"bosses\"]={[1280]={[\"name\"]=\"Great Yellow Pelican\",[\"anchors\"]={[506]=11.64},[\"kill\"]=nil,[\"movement\"]={{12.84,14.64}},[\"center\"]=nil,[\"downtime\"]={}},[1279]={[\"name\"]=\"Aiatar\",[\"anchors\"]={[28659]=5.164},[\"kill\"]=42.0,[\"movement\"]={{37.54,39.34}},[\"center\"]={-25.0,-235.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[1293]=true,[1294]=true},[\"x\"]=-102.892,[\"y\"]=-1.52,[\"z\"]=4.044},{[\"ids\"]={[1294]=true},[\"x\"]=-98.497,[\"y\"]=-2.382,[\"z\"]=19.883}}},[1267]={[\"name\"]=\"The Sunken Temple of Qarn\",[\"sync\"]=37,[\"bosses\"]={[1567]={[\"name\"]=\"Teratotaur\",[\"anchors\"]={[42231]=5.171},[\"kill\"]=81.7,[\"movement\"]={},[\"center\"]={-70.0,-60.0},[\"downtime\"]={}},[1569]={[\"name\"]=\"Temple Guardian\",[\"anchors\"]={[42234]=5.219},[\"kill\"]=150,[\"movement\"]={},[\"center\"]={50.0,-10.0},[\"downtime\"]={}},[1570]={[\"name\"]=\"Adjudicator\",[\"anchors\"]={[42245]=5.195},[\"kill\"]=nil,[\"movement\"]={{72.13,74.06},{77.89,79.69},{95.61,97.52}},[\"center\"]={238.0,0.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[1573]=true},[\"x\"]=-131.456,[\"y\"]=-17.588,[\"z\"]=-14.603},{[\"ids\"]={[1572]=true},[\"x\"]=8.987,[\"y\"]=-18.678,[\"z\"]=-15.0},{[\"ids\"]={[1580]=true},[\"x\"]=186.816,[\"y\"]=-4.0,[\"z\"]=-0.015}}},[1303]={[\"name\"]=\"Cutter's Cry\",[\"sync\"]=40,[\"bosses\"]={[1585]={[\"name\"]=\"Myrmidon Princess\",[\"anchors\"]={[44226]=6.156},[\"kill\"]=37.0,[\"movement\"]={{24.6,26.4}},[\"center\"]=nil,[\"downtime\"]={}},[1590]={[\"name\"]=\"Chimera\",[\"anchors\"]={[44243]=12.797},[\"kill\"]=59.6,[\"movement\"]={},[\"center\"]={-170.0,-200.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[1601]=true},[\"x\"]=-175,[\"y\"]=0,[\"z\"]=-136}}},[1042]={[\"name\"]=\"The Stone Vigil\",[\"sync\"]=43,[\"bosses\"]={[1677]={[\"name\"]=\"Chudo-Yudo\",[\"anchors\"]={[902]=6.453},[\"kill\"]=87.2,[\"movement\"]={},[\"center\"]={0.0,115.0},[\"downtime\"]={}},[1678]={[\"name\"]=\"Koshchei\",[\"anchors\"]={[28732]=5.141},[\"kill\"]=nil,[\"movement\"]={},[\"center\"]={40.0,-80.0},[\"downtime\"]={}},[1680]={[\"name\"]=\"Isgebind\",[\"anchors\"]={[1025]=8.235},[\"kill\"]=123.7,[\"movement\"]={},[\"center\"]={0.0,-248.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[114]=true},[\"x\"]=5.203,[\"y\"]=0.0,[\"z\"]=-53.452},{[\"ids\"]={[114]=true,[1675]=true},[\"x\"]=-0.32,[\"y\"]=0.0,[\"z\"]=-187.121}}},[1330]={[\"name\"]=\"Dzemael Darkhold\",[\"sync\"]=46,[\"bosses\"]={[1397]={[\"name\"]=\"All-seeing Eye\",[\"anchors\"]={[45570]=6.328},[\"kill\"]=nil,[\"movement\"]={{109.17,110.97}},[\"center\"]={48.0,78.0},[\"downtime\"]={}},[1415]={[\"name\"]=\"Taulurd\",[\"anchors\"]={[45572]=6.172},[\"kill\"]=103.5,[\"movement\"]={},[\"center\"]={-96.0,-27.0},[\"downtime\"]={}},[1396]={[\"name\"]=\"Batraal\",[\"anchors\"]={[45579]=6.094},[\"kill\"]=143.1,[\"movement\"]={},[\"center\"]={85.0,-175.0},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[1656]=true,[2152]=true},[\"x\"]=119.798,[\"y\"]=-14.0,[\"z\"]=127.214},{[\"ids\"]={[1652]=true,[1654]=true,[1656]=true,[2154]=true},[\"x\"]=-145.647,[\"y\"]=-25.022,[\"z\"]=32.609},{[\"ids\"]={[1652]=true,[2154]=true},[\"x\"]=22.469,[\"y\"]=-21.026,[\"z\"]=-114.238},{[\"ids\"]={[1652]=true,[1654]=true,[2152]=true},[\"x\"]=13.321,[\"y\"]=-16.266,[\"z\"]=-151.293}}},[1331]={[\"name\"]=\"The Aurum Vale\",[\"sync\"]=49,[\"bosses\"]={[1534]={[\"name\"]=\"Locksmith\",[\"anchors\"]={[45742]=6.15},[\"kill\"]=71.9,[\"movement\"]={},[\"center\"]={29,4},[\"downtime\"]={}},[1533]={[\"name\"]=\"Coincounter\",[\"anchors\"]={[45745]=6.195},[\"kill\"]=71.5,[\"movement\"]={},[\"center\"]={-149,-139},[\"downtime\"]={}},[1532]={[\"name\"]=\"Miser's Mistress\",[\"anchors\"]={[45997]=6.562},[\"kill\"]=123.4,[\"movement\"]={{106.24,108.04}},[\"center\"]={-409,-124},[\"downtime\"]={}}},[\"pools\"]={{[\"ids\"]={[1544]=true},[\"x\"]=-116,[\"y\"]=-30,[\"z\"]=-129},{[\"ids\"]={[1536]=true,[1538]=true,[1544]=true,[1546]=true},[\"x\"]=-337,[\"y\"]=-33,[\"z\"]=-136}}}}}\n    L.lastState = previous and previous.lastState\n    LevellingDungeons=L\n    local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n    if not FolderExists(folder) then FolderCreate(folder) end\n    L.path=folder..[[LevellingDungeons.lua]]\n    local saved=FileExists(L.path) and FileLoad(L.path) or {}\n    if type(saved)~=\"table\" then saved={} end\n    L.settings={}\n    local defaults={draws=true,autoSim=true,poolFinal=true,targetBoss=true,\n        estimatedKills=true,movement=true,returnField=false}\n    local changed=false\n    for key,value in pairs(defaults) do\n        if type(saved[key])==\"boolean\" then L.settings[key]=saved[key]\n        else L.settings[key]=value;changed=true end\n    end\n    if changed then FileSave(L.path,L.settings) end\n    function L.state()\n        local p=TensorCore.mGetPlayer()\n        if not p then return end\n        local S=data.levelling_dungeons\n        if not S or S.map~=p.localmapid then\n            S={map=p.localmapid,draws={},phases={},done={},lastHold=0}\n            data.levelling_dungeons=S\n        end\n        L.lastState=S\n        return S,p\n    end\n    function L.clearDraws(S)\n        for id in pairs(S.draws) do Argus.deleteTimedShape(id) end\n        S.draws={}\n    end\n    function L.clearPhases(S)\n        -- AutoSim can discard phases at the end of combat before this reaction runs.\n        local phases = S.phases\n        S.phases = {}\n        for _, id in ipairs(phases) do\n            pcall(TensorCore.API.TensorACR.removeAutoSimPhase, id)\n        end\n    end\nlocal function shouldHoldApex(player)\n if player.job ~= 23 or not player.incombat or not player.pos then return false end\n local count, healthy = 0, false\n TensorCore.forEachEntity(\"alive,targetable,attackable\", function(id)\n  local enemy = TensorCore.mGetEntity(id)\n  if enemy and enemy.incombat and enemy.pos then\n   local dx, dz = enemy.pos.x - player.pos.x, enemy.pos.z - player.pos.z\n   if dx * dx + dz * dz <= 30 * 30 and math.abs(enemy.pos.y - player.pos.y) <= 8 then\n    count = count + 1\n    if not enemy.hp or not enemy.hp.percent or enemy.hp.percent > 8 then healthy = true end\n   end\n  end\n end)\n return count >= 1 and count <= 2 and not healthy\nend\n\n    function L.restoreApex()\n        if L.apexHeld and ACR_TensorRequiem4_Apex == false then ACR_TensorRequiem4_Apex = true end\n        L.apexHeld = nil\n    end\n    function L.cleanup()\n        L.restoreApex()\n        local S=data.levelling_dungeons or L.lastState\n        if S then L.clearDraws(S);L.clearPhases(S) end\n        data.levelling_dungeons=nil;L.lastState=nil\n    end\n    function L.phase(S,kind,a,b,value)\n        if b<=a or a>=1200 then return end\n        local id=TensorCore.API.TensorACR.addAutoSimPhase(kind,a,math.min(b,1200),value)\n        if id then S.phases[#S.phases+1]=id end\n    end\n    function L.boss(args,cid)\n        local S,p=L.state()\n        local def=L.definitions[p.localmapid].bosses[cid]\n        local expected=def.anchors[args.spellID]\n        if not expected or not p.incombat then return end\n        if S.activeBoss==cid then return end\n        local A=TensorCore.API.TensorACR\n        local ok,t=pcall(A.getAutoSimTime)\n        if not ok or type(t)~=\"number\" or t<0 then return end\n        -- The initial cast identifies the boss even where trash shares its name ID.\n        -- Later repeats must not restart a completed encounter forecast.\n        if S.done[cid] then return end\n        L.restoreApex();S.done[cid]=true;S.activeBoss=cid;S.bossEntity=args.entityID;S.pool=nil\n        if L.settings.targetBoss then\n            gStartCombat=false\n            local current=TensorCore.mGetTarget()\n            d(string.format('[Levelling targeting] boss=%s intended=%s current=%s toggle=true startCombat=false request=%s reason=%s',\n                def.name,tostring(args.entityID),tostring(current and current.id),tostring(not current or not current.attackable),current and current.attackable and \"preserve attackable target\" or \"no attackable target\"))\n            if not current or not current.attackable then\n                Player:SetTarget(args.entityID)\n                S.targetRequest={id=args.entityID,at=Now()}\n            end\n        end\n        if not L.settings.autoSim then return end\n        L.clearPhases(S)\n        -- A repeated opener or a boss chained into a trash pull does not establish time zero.\n        if math.abs(t - expected) > 3 then return end\n        local origin=math.max(0,t-expected)\n        if L.settings.estimatedKills and def.kill then\n            A.setAutoSimKillTime(math.min(1200,origin+def.kill))\n            A.addAutoSimUncertainty(t,15)\n        end\n        -- Lyssa's paired targetability changes repeat at these pull-relative times.\n        for _, window in ipairs(def.downtime) do\n            L.phase(S, 'FullDowntime', math.max(t, origin + window[1]), origin + window[2], 1)\n        end\n        -- Optional conservative dodge windows, not observed personal movement.\n        if L.settings.movement then\n            for _,w in ipairs(def.movement) do\n                if origin+w[2]>t then\n                    L.phase(S,'CasterDowntime',math.max(t,origin+w[1]),origin+w[2],1)\n                    if L.settings.returnField then L.phase(S,'GroundFieldMovement',origin+w[2],origin+w[2]+0.2,2) end\n                end\n            end\n        end\n    end\n    function L.draw(args,shapes)\n        if not L.settings.draws or args.friendly then return end\n        local shape=shapes[args.aoeID]\n        if not shape then return end\n        local ms=args.startTime+args.duration*1000-Now()\n        if ms<=0 or ms>30000 then return end\n        local S=L.state()\n        local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n        local v=shape.v\n        local id\n        if shape.kind=='Circle' then id=drawer:addTimedCircle(ms,args.x,args.y,args.z,v[1],0,false,true)\n        elseif shape.kind=='Rect' then id=drawer:addTimedRect(ms,args.x,args.y,args.z,v[1],v[2],args.heading,0,false,true)\n        elseif shape.kind=='Cone' then id=drawer:addTimedCone(ms,args.x,args.y,args.z,v[1],math.rad(v[2]),args.heading,0,false,true)\n        elseif shape.kind=='DonutCone' then id=drawer:addTimedDonutCone(ms,args.x,args.y,args.z,v[1],v[2],math.rad(v[3]),args.heading,0,false,true)\n        elseif shape.kind=='Donut' then id=drawer:addTimedDonut(ms,args.x,args.y,args.z,v[1],v[2],0,false,true) end\n        if id then S.draws[id]=Now()+ms end\n        -- Prune expired ownership without recreating the draw.\n        for owned,expiry in pairs(S.draws) do if expiry<Now() then S.draws[owned]=nil end end\n    end\n    function L.update()\n        local S,p=L.state()\n        local duty=L.definitions[p.localmapid]\n        if not duty then L.restoreApex();return end\n        gStartCombat=false\n        if AnyoneCore and AnyoneCore.Settings then\n            if AnyoneCore.Settings.DutyHelper then AnyoneCore.Settings.DutyHelper.enabled=false end\n            if AnyoneCore.Settings.PrepullHelper then AnyoneCore.Settings.PrepullHelper.enabled=false end\n        end\n        if S.targetRequest then\n            local current=TensorCore.mGetTarget()\n            if current and current.id==S.targetRequest.id then\n                d('[Levelling targeting] confirmed target='..tostring(current.id));S.targetRequest=nil\n            elseif Now()-S.targetRequest.at>1500 then\n                d('[Levelling targeting] target not confirmed; no retry outside initial request');S.targetRequest=nil\n            end\n        end\n        if not p.incombat and S.activeBoss then\n            L.clearPhases(S);S.activeBoss=nil;S.bossEntity=nil\n            -- done is combat-scoped so retries after a non-wipe reset remain possible.\n            S.done={}\n        end\n        local syncedLevel = math.min(p.level, duty.sync)\n        if not L.settings.autoSim or not L.settings.poolFinal or S.activeBoss then L.restoreApex();S.pool=nil;return end\n        local target=TensorCore.mGetTarget()\n        if target then\n            local boss=duty.bosses[target.contentid]\n            if boss and boss.center and (p.pos.x-boss.center[1])^2+(p.pos.z-boss.center[2])^2<30^2 then L.restoreApex();S.pool=nil;return end\n        end\n        -- Apollyon's final pull starts with Pumas up the approach, before the\n        -- party reaches the Maip. Arm the hold before the first enemy is hit.\n        local pos = p.pos\n        local apollyonApproach = p.localmapid == 1167\n            and pos.x >= -116 and pos.x <= -23 and pos.z >= 270 and pos.z <= 350\n            and pos.y > -117 and pos.y < -108\n        if apollyonApproach then\n            S.poolSeenAt = Now()\n        end\n        local region\n        if p.localmapid==1208 and p.incombat then\n            -- Identify the actual last pull even when another mob is selected.\n            local eyeFloor=math.abs(pos.y-302)<10 and (pos.z>=70 or S.pool==duty.pools[3])\n            local doorRoom=math.abs(pos.y)<10 and pos.x>=145 and pos.z>=15 and pos.z<=110\n            if eyeFloor or doorRoom then\n                for _,enemy in pairs(TensorCore.entityList('alive,targetable,attackable,maxdistance=60') or {}) do\n                    if enemy.incombat and enemy.pos and math.abs(enemy.pos.y-pos.y)<10 then\n                        if eyeFloor and enemy.contentid==12834 and Argus.getEntityModel(enemy.id)==17381 then\n                            region=duty.pools[3];break\n                        elseif doorRoom and enemy.contentid==10792 and Argus.getEntityModel(enemy.id)==16998 then\n                            region=duty.pools[2];break\n                        end\n                    end\n                end\n            end\n        end\n        if not region and target and target.incombat then\n            for index,r in ipairs(duty.pools) do\n                if (p.localmapid~=1208 or index==1) and r.ids[target.contentid] and\n                   (pos.x-r.x)^2+(pos.z-r.z)^2<30^2 and math.abs(pos.y-r.y)<12 then\n                    region=r;break\n                end\n            end\n        end\n        if region then S.pool=region;S.poolSeenAt=Now()\n        elseif S.pool and (pos.x-S.pool.x)^2+(pos.z-S.pool.z)^2>60^2 then S.pool=nil end\n        -- Keep the reservation during the short walk between the final pack and boss.\n        -- Renew short holds; turning the option off or detecting the boss releases within 750ms.\n        if S.pool and not p.incombat and Now()-S.poolSeenAt>8000 then S.pool=nil end\n        if S.pool and (ACR_TensorRequiem4_Apex == true or L.apexHeld) and shouldHoldApex(p) then\n            L.apexHeld = true\n            ACR_TensorRequiem4_Apex = false\n        else\n            L.restoreApex()\n        end\n        if p.job == 25 and (S.pool or apollyonApproach) and Now()-S.lastHold>=250 then\n            local A=TensorCore.API.TensorACR\n            local now = Now()\n            local leyLines\n            if syncedLevel >= 52 then leyLines = A.holdActionUntil(3573, now + 750, 1) end\n            local manafont = A.holdActionUntil(158, now + 750, 1)\n            if apollyonApproach and not S.apollyonHoldLogged then\n                d(string.format(\"[Ihuykatumu] Apollyon final-pack hold: Ley Lines=%s Manafont=%s\",\n                    tostring(leyLines), tostring(manafont)))\n                S.apollyonHoldLogged = true\n            end\n            S.lastHold = now\n        end\n    end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"44512213-6c6f-b434-9e80-82da2348a964",
								true,
							},
						},
						name = "Initialize saved dungeon settings",
						uuid = "a41deaee-e3ca-59a6-83c8-6a77112a7dff",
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
						conditionLua = "return LevellingDungeons == nil or LevellingDungeons.version ~= 17",
						dequeueIfLuaFalse = true,
						name = "Helpers not initialized",
						uuid = "44512213-6c6f-b434-9e80-82da2348a964",
						version = 3,
					},
				},
			},
			displayPath = "Settings",
			name = "Initialize saved dungeon settings",
			throttleTime = 1000,
			uuid = "56278cf5-2f89-ffa8-9008-807278096d0d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Settings",
			name = "AutoSim",
			uuid = "279c83bb-8e81-7a17-8dfe-a197443e33db",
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
						actionLua = "-- Tower of Babil last trash packs before each boss, measured from the 06-12-2026 runs.\n-- Lugae's pack is pulled at x~280 and fought at x~215, so it has two areas.\nlocal babil=LevellingDungeons.definitions[969]\nif babil and not babil.lastPacks0612 then\n    local barnabas={[10872]=true,[10873]=true,[10874]=true,[10875]=true,[10876]=true,[10877]=true,[10901]=true}\n    local lugae={[10884]=true,[10885]=true}\n    local anima={[10886]=true,[10887]=true,[10888]=true,[10889]=true,[10891]=true,[10892]=true}\n    babil.pools={\n        {ids=barnabas,x=-260,y=-180,z=140},\n        {ids=lugae,x=265,y=0,z=372},\n        {ids=lugae,x=225,y=0,z=372},\n        {ids=anima,x=15,y=490,z=-72},\n    }\n    babil.lastPacks0612=true\nend\nLevellingDungeons.update()\nself.used=true",
						conditions = 
						{
							
							{
								"de99c3ae-cb61-4886-b97a-f0a39c2d9d86",
								true,
							},
							
							{
								"52c55ee4-a190-435f-b77e-cd8520a9ccd6",
								true,
							},
						},
						name = "Duty setup and final-pack reservation",
						uuid = "2f78e957-4245-f39f-bb5f-672eca1bb2cc",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal L=LevellingDungeons\nif not L or not p or not L.definitions[p.localmapid] then return false end\nlocal S=data.levelling_dungeons\nif not S or S.map~=p.localmapid then return true end\nlocal helpers=AnyoneCore and AnyoneCore.Settings\nif gStartCombat~=false or (helpers and helpers.DutyHelper and helpers.DutyHelper.enabled~=false)\n    or (helpers and helpers.PrepullHelper and helpers.PrepullHelper.enabled~=false) then return true end\n-- pending target confirmation, post-fight reset, or an owned hold\nif S.targetRequest or (not p.incombat and S.activeBoss) or L.apexHeld or S.pool then return true end\nif not L.settings.autoSim or not L.settings.poolFinal or S.activeBoss then return false end\n-- final-pack detection: trash combat, plus the Apollyon approach before the pull\nif p.incombat then return true end\nlocal pos=p.pos\nreturn not not (p.localmapid==1167 and pos and pos.x>=-116 and pos.x<=-23 and pos.z>=270 and pos.z<=350\n    and pos.y>-117 and pos.y<-108)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "52c55ee4-a190-435f-b77e-cd8520a9ccd6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "de99c3ae-cb61-4886-b97a-f0a39c2d9d86",
						version = 3,
					},
				},
			},
			displayPath = "Settings/AutoSim",
			name = "Duty setup and final-pack reservation",
			throttleTime = 250,
			uuid = "f6cc6e6c-2d3f-c024-906d-e5c1163f3729",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\nlocal L=LevellingDungeons\nlocal p=TensorCore.mGetPlayer()\nif p.incombat then\n local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\n -- Live hold status remains visible during combat.\nend\nlocal visible=GUI:Begin(\"Levelling dungeon settings\",true)\nif visible then\n GUI:Text(L.definitions[p.localmapid].name)\n local changed=false\n local function check(key,label)\n  local value,edit=GUI:Checkbox(label,L.settings[key])\n  if edit then L.settings[key]=value;changed=true end\n end\n check(\"draws\",\"Show mechanic draws\")\n check(\"autoSim\",\"Use AutoSim inputs\")\n check(\"targetBoss\",\"Select initial boss when no attackable target\")\n local syncedLevel = math.min(p.level, L.definitions[p.localmapid].sync)\n check(\"poolFinal\",\"Reserve offensive cooldowns on final trash (all jobs)\")\n check(\"estimatedKills\",\"Use sampled boss kill estimates\")\n check(\"movement\",\"Forecast conservative dodge windows\")\n if L.settings.movement then check(\"returnField\",\"Assume return to ground field after each dodge\") end\n GUI:TextWrapped(\"Kill estimates and dodge windows are optional. Forecast changes apply to the next boss. No countdown is required.\")\n if changed then FileSave(L.path,L.settings) end\n do\n local h=DungeonProfilePooling\n if h then\nlocal key=\"levelling_dungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\n GUI:Separator()\n GUI:Text(\"Dungeon holds\")\n do\n  local pooling=h\n  local value,changed=GUI:SliderFloat(\"Hold cooldowns below boss HP %\",pooling.lateHP,0,20)\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Save offensive cooldowns for the next encounter. Zero disables the near-death hold. Final-pack holds use each dungeon's setting.\") end\n  if changed then\n      pooling.lateHP=value\n      if DungeonAutoSimShared then DungeonAutoSimShared.lateHP=value end\n      local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n      if not FolderExists(folder) then FolderCreate(folder) end\n      local path=folder..[[DungeonAutoSim.Shared.lua]]\n      local saved=FileExists(path) and FileLoad(path) or {}\n      if type(saved)~=\"table\" then saved={} end\n      saved.lateHP=value\n      FileSave(path,saved)\n  end\n end\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\n DungeonPullGather.gui()\n end\n end\n\nend\nGUI:End()\nself.used=true",
						conditions = 
						{
							
							{
								"a021e0fd-1841-ff77-8338-3708079f7b28",
								true,
							},
						},
						name = "Dungeon settings",
						uuid = "83958d44-3a7c-13c3-afd7-6b835e206a50",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn LevellingDungeons ~= nil and p ~= nil and LevellingDungeons.definitions[p.localmapid] ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "a021e0fd-1841-ff77-8338-3708079f7b28",
						version = 3,
					},
				},
			},
			displayPath = "Settings",
			eventType = 13,
			name = "Dungeon settings",
			uuid = "4cd2e9fe-8c67-739c-8a28-c87b434d28f6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Settings",
			name = "Cleanup",
			uuid = "921762d2-9a05-e140-ad7f-d002f73cf06e",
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
						actionLua = "LevellingDungeons.cleanup()\nself.used=true",
						conditions = 
						{
							
							{
								"44520a99-b64a-4ff2-ba18-5af3c91db7a8",
								true,
							},
						},
						name = "Clear owned dungeon state - OnWipe",
						uuid = "72fd321d-0436-3a34-a82b-47f4e98696e1",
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
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.lastState ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "44520a99-b64a-4ff2-ba18-5af3c91db7a8",
						version = 3,
					},
				},
			},
			displayPath = "Settings/Cleanup",
			eventType = 9,
			name = "Clear owned dungeon state - OnWipe",
			uuid = "c32287c8-f839-d586-a784-e1de24b6422f",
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
						actionLua = "LevellingDungeons.cleanup()\nself.used=true",
						conditions = 
						{
							
							{
								"ae9c3194-deed-68fe-adac-482792cf3852",
								true,
							},
						},
						name = "Clear owned dungeon state - OnDeath",
						uuid = "a047dcfb-d52f-d524-afcd-7b3815d8427d",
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
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.lastState ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ae9c3194-deed-68fe-adac-482792cf3852",
						version = 3,
					},
				},
			},
			displayPath = "Settings/Cleanup",
			eventType = 10,
			name = "Clear owned dungeon state - OnDeath",
			uuid = "7c3887e0-61dc-4b11-9555-c07f92d13e3c",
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
						actionLua = "LevellingDungeons.cleanup()\nself.used=true",
						conditions = 
						{
							
							{
								"b85a34d7-bb57-1aa7-bb36-adb9a3f1b5f4",
								true,
							},
						},
						name = "Clear owned dungeon state - OnMapChange",
						uuid = "10dd01df-7062-53f0-b1fc-e0a2ab8dffdc",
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
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.lastState ~= nil",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b85a34d7-bb57-1aa7-bb36-adb9a3f1b5f4",
						version = 3,
					},
				},
			},
			displayPath = "Settings/Cleanup",
			eventType = 11,
			name = "Clear owned dungeon state - OnMapChange",
			uuid = "3a155d25-18e8-66ff-b01c-ed6401420f29",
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
						actionLua = "-- The helpers are created once, so their own `data` is the table from before the\n-- last encounter reset. Point state and cleanup at the current shared data.\nlocal L=LevellingDungeons\nlocal live=data\nL.boundData=live\nfunction L.state()\n    local p=TensorCore.mGetPlayer()\n    if not p then return end\n    local S=live.levelling_dungeons\n    if not S or S.map~=p.localmapid then\n        S={map=p.localmapid,draws={},phases={},done={},lastHold=0}\n        live.levelling_dungeons=S\n    end\n    L.lastState=S\n    return S,p\nend\nfunction L.cleanup()\n    L.restoreApex()\n    local S=live.levelling_dungeons or L.lastState\n    if S then L.clearDraws(S);L.clearPhases(S) end\n    live.levelling_dungeons=nil;L.lastState=nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"59f25a37-2b86-bc28-a170-b270aa47c8b9",
								true,
							},
						},
						name = "Rebind state and cleanup",
						uuid = "e399c2a7-6c74-5b98-a6c0-52b293af1ac8",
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
						conditionLua = "local L=LevellingDungeons\nreturn L~=nil and L.state~=nil and L.boundData~=data",
						dequeueIfLuaFalse = true,
						name = "Helper bound to old data",
						uuid = "59f25a37-2b86-bc28-a170-b270aa47c8b9",
						version = 3,
					},
				},
			},
			displayPath = "Settings",
			name = "Bind dungeon state to live reaction data",
			throttleTime = 100,
			uuid = "9df41031-edc0-ca76-8254-d774d0a09cb8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Ihuykatumu",
			uuid = "2916a95b-3d8d-522b-8efd-6b41ae6e79c9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu",
			name = "Prime Punutiy",
			uuid = "8076fe60-ea25-b2e1-a08f-1802086af6e7",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu/Prime Punutiy",
			name = "AutoSim",
			uuid = "8a633947-aacf-b080-80d1-fbdd62065c6e",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12723)\nself.used=true",
						conditions = 
						{
							
							{
								"5eab3d12-604a-11da-99dc-77d704228898",
								true,
							},
							
							{
								"914b52fe-7e02-4971-a4d7-29bca05cc883",
								true,
							},
							
							{
								"f612b73d-ec6d-574c-b550-07f6169581e9",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "b9037947-65d9-7f63-97ae-9697357ad521",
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
						localmapid = 1167,
						name = "Duty 1167",
						uuid = "5eab3d12-604a-11da-99dc-77d704228898",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12723 and (eventArgs.spellID == 36492)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "f612b73d-ec6d-574c-b550-07f6169581e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "914b52fe-7e02-4971-a4d7-29bca05cc883",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Prime Punutiy/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "c046d71c-3c7d-5b58-b926-19847bdcc428",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 12724\nlocal label = \"[Levelling Dungeons] Prodigious Punutiy\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 1167 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\nlocal state = LevellingIhuykatumuProdigiousPunutiyDoT\n\n-- Restore the previous entry on leaving Ihuykatumu or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LevellingIhuykatumuProdigiousPunutiyDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LevellingIhuykatumuProdigiousPunutiyDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"921ad3bd-4137-2c57-bd34-b7529ee9d24c",
								true,
							},
						},
						name = "Block DoTs on Prodigious Punutiy",
						uuid = "0f5bf065-47d2-9f84-b407-5ae93d4be291",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = LevellingIhuykatumuProdigiousPunutiyDoT\nlocal eligible = player.localmapid == 1167 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then\n    return not eligible or player.job ~= state.job\nend\nreturn eligible",
						dequeueIfLuaFalse = true,
						name = "Ihuykatumu BLM / cleanup",
						uuid = "921ad3bd-4137-2c57-bd34-b7529ee9d24c",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Prime Punutiy/AutoSim",
			name = "Prodigious Punutiy DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 1000,
			uuid = "cb85becd-af9f-26fc-8f35-f2dd63864496",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu/Prime Punutiy",
			name = "Draws",
			uuid = "55eec5c3-48c7-d3c4-864d-a79dc11770fc",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36493]={[\"name\"]=\"Hydrowave\",[\"kind\"]=\"Cone\",[\"v\"]={60.0,30.0}},[36494]={[\"name\"]=\"Resurface\",[\"kind\"]=\"Cone\",[\"v\"]={100.0,60.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[36505]={[\"name\"]=\"Decay\",[\"kind\"]=\"Donut\",[\"v\"]={6.0,40.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"51a9954f-1906-1f6f-a9b4-dea72b1cb01c",
								true,
							},
							
							{
								"16b13c6a-e8da-f317-8d52-0db02372cbc8",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "0c4de85a-5c44-91d8-8013-c3eea5b1c73a",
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
						localmapid = 1167,
						name = "Duty 1167",
						uuid = "51a9954f-1906-1f6f-a9b4-dea72b1cb01c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36493 or eventArgs.aoeID == 36494 or eventArgs.aoeID == 36505)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "16b13c6a-e8da-f317-8d52-0db02372cbc8",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Prime Punutiy/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "130b70fa-de90-0622-ac7d-13d5e63daef7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu",
			name = "Drowsie",
			uuid = "3c396e5e-2d44-de1e-8709-252b19ff83fa",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu/Drowsie",
			name = "AutoSim",
			uuid = "55caea33-ed59-b37c-96a1-a6be2914ddec",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12716)\nself.used=true",
						conditions = 
						{
							
							{
								"27325eb3-3ad6-449b-adf1-cbb6db26dfea",
								true,
							},
							
							{
								"794f6438-1e80-437e-8faf-f4427700d33a",
								true,
							},
							
							{
								"fec41b4b-c53f-e03f-a4ee-f36e5145cc41",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "5d664889-2b16-902e-82f1-e08b7603a720",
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
						localmapid = 1167,
						name = "Duty 1167",
						uuid = "27325eb3-3ad6-449b-adf1-cbb6db26dfea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12716 and (eventArgs.spellID == 39132)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "fec41b4b-c53f-e03f-a4ee-f36e5145cc41",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "794f6438-1e80-437e-8faf-f4427700d33a",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Drowsie/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "06311ff2-d9bc-0127-9c95-261efd42d252",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 12720\nlocal label = \"[Levelling Dungeons] Drowsie Mimiclot\"\nlocal api = TensorCore.API.TensorACR\n-- Pre-boss Mimiclots share this content ID on a different floor.\nlocal pos = player.pos\nlocal eligible = player.localmapid == 1167 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\n    and pos ~= nil and math.abs(pos.y + 134) < 3\n    and (pos.x - 80)^2 + (pos.z - 53)^2 <= 22^2\nlocal state = LevellingIhuykatumuDrowsieMimiclotDoT\n\n-- Restore the previous entry on leaving Drowsie's arena or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LevellingIhuykatumuDrowsieMimiclotDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LevellingIhuykatumuDrowsieMimiclotDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"27e3e627-5a12-b45c-80b6-2a121dab29f1",
								true,
							},
						},
						name = "Block Thunder on Drowsie Mimiclots",
						uuid = "4faaf8e4-c537-2a81-8601-650a53501bf0",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal state = LevellingIhuykatumuDrowsieMimiclotDoT\n-- Pre-boss Mimiclots share this content ID on a different floor.\nlocal pos = player.pos\nlocal eligible = player.localmapid == 1167 and (player.job == 25 or player.job == 23 or player.job == 34 or player.job == 39)\n    and pos ~= nil and math.abs(pos.y + 134) < 3\n    and (pos.x - 80)^2 + (pos.z - 53)^2 <= 22^2\neligible = eligible and (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady())\nif state then\n    return not eligible or player.job ~= state.job\nend\nreturn eligible",
						dequeueIfLuaFalse = true,
						name = "Drowsie arena / cleanup",
						uuid = "27e3e627-5a12-b45c-80b6-2a121dab29f1",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Drowsie/AutoSim",
			name = "Mimiclot DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			uuid = "64d7063c-d89e-464f-b41b-98dc8596aa52",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu/Drowsie",
			name = "Draws",
			uuid = "998c1e7f-8379-1140-8811-d9f9f001bafc",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36478]={[\"name\"]=\"Arise\",[\"kind\"]=\"Circle\",[\"v\"]={8.0}},[36479]={[\"name\"]=\"WallopNarrow\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,10.0}},[36482]={[\"name\"]=\"WallopWide\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,16.0}},[36475]={[\"name\"]=\"Sneeze\",[\"kind\"]=\"Cone\",[\"v\"]={60.0,150.0}},[36485]={[\"name\"]=\"FlagrantSpreadGreen\",[\"kind\"]=\"Circle\",[\"v\"]={6.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"db8e122d-7275-9d2a-8eff-38f71cbdcbbf",
								true,
							},
							
							{
								"45360a4c-2a4a-5abf-adc7-09790ba5cd3c",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "4130be9a-e26b-8eed-b1fc-ce158cc421e9",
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
						localmapid = 1167,
						name = "Duty 1167",
						uuid = "db8e122d-7275-9d2a-8eff-38f71cbdcbbf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36478 or eventArgs.aoeID == 36479 or eventArgs.aoeID == 36482 or eventArgs.aoeID == 36475 or eventArgs.aoeID == 36485)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "45360a4c-2a4a-5abf-adc7-09790ba5cd3c",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Drowsie/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "07894374-7e22-7ecb-b363-1dd43e8fde6d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu",
			name = "Apollyon",
			uuid = "9696aa95-2354-d8a9-bf54-5e70d4a6482f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu/Apollyon",
			name = "AutoSim",
			uuid = "253f3ea3-6324-b2d3-9767-b46d28d0bde8",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12711)\nself.used=true",
						conditions = 
						{
							
							{
								"a7e836eb-8e66-74db-906c-130f65521e69",
								true,
							},
							
							{
								"60bb56af-c248-41ba-8875-c741be4930e8",
								true,
							},
							
							{
								"35c55d19-2082-252c-9479-13a6af98c75f",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "5690478e-10fb-6f3f-9aeb-87580735bae5",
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
						localmapid = 1167,
						name = "Duty 1167",
						uuid = "a7e836eb-8e66-74db-906c-130f65521e69",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12711 and (eventArgs.spellID == 36340)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "35c55d19-2082-252c-9479-13a6af98c75f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "60bb56af-c248-41ba-8875-c741be4930e8",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Apollyon/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "387579f9-cb63-9d60-9a10-5ce376a9c4e7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ihuykatumu/Apollyon",
			name = "Draws",
			uuid = "4faa40a7-fd87-3512-923a-8002f60a727d",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36340]={[\"name\"]=\"RazorZephyr\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,12.0}},[36355]={[\"name\"]=\"RazorStorm\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,40.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"573fe5f5-dbc9-f155-bc56-be99491a4e24",
								true,
							},
							
							{
								"9a9380b8-6244-4fb4-bd83-5803cfb756f9",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "fe760a4c-8d83-4adf-b269-5b8911597250",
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
						localmapid = 1167,
						name = "Duty 1167",
						uuid = "573fe5f5-dbc9-f155-bc56-be99491a4e24",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36340 or eventArgs.aoeID == 36355)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "9a9380b8-6244-4fb4-bd83-5803cfb756f9",
						version = 3,
					},
				},
			},
			displayPath = "Ihuykatumu/Apollyon/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "38f973d6-b528-a4bb-a4bb-80db07d65f0c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Worqor Zormor",
			uuid = "8cba14e7-8c2a-c854-833f-2fece46f1c43",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor",
			name = "Ryoqor Terteh",
			uuid = "91affe49-656a-dd85-83d3-7995f47d3ad8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor/Ryoqor Terteh",
			name = "AutoSim",
			uuid = "443411db-c5cb-ef32-b23f-10c0b133672b",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12699)\nself.used=true",
						conditions = 
						{
							
							{
								"ca819805-9d3e-71a6-8b8e-27b1ce6ef364",
								true,
							},
							
							{
								"63982268-2fec-4f7c-84c7-f20b27788b7c",
								true,
							},
							
							{
								"f3b8d0f3-8810-5c5a-aff6-32aace433292",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "397b533a-8687-d1f2-afd9-baaed222c655",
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
						localmapid = 1193,
						name = "Duty 1193",
						uuid = "ca819805-9d3e-71a6-8b8e-27b1ce6ef364",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12699 and (eventArgs.spellID == 36279)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "f3b8d0f3-8810-5c5a-aff6-32aace433292",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "63982268-2fec-4f7c-84c7-f20b27788b7c",
						version = 3,
					},
				},
			},
			displayPath = "Worqor Zormor/Ryoqor Terteh/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "f1e0feda-6f52-82d7-999b-7bc1921019dc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor/Ryoqor Terteh",
			name = "Draws",
			uuid = "1e46e5c2-b58c-266d-8dcd-76861810fe37",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36270]={[\"name\"]=\"IceScream\",[\"kind\"]=\"Rect\",[\"v\"]={20.0,20.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[36272]={[\"name\"]=\"FrozenSwirlAOE\",[\"kind\"]=\"Circle\",[\"v\"]={15.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[36278]={[\"name\"]=\"SnowBoulder\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,6.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"9ac30434-6b11-9b78-b523-d1c31f3d24cb",
								true,
							},
							
							{
								"13ec718a-f216-516e-bfeb-061f237f6e40",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "40c0d66f-e0d6-02fe-a272-e22621081728",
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
						localmapid = 1193,
						name = "Duty 1193",
						uuid = "9ac30434-6b11-9b78-b523-d1c31f3d24cb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36270 or eventArgs.aoeID == 36272 or eventArgs.aoeID == 36278)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "13ec718a-f216-516e-bfeb-061f237f6e40",
						version = 3,
					},
				},
			},
			displayPath = "Worqor Zormor/Ryoqor Terteh/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "8504d61f-c9d0-4774-a368-2e0975cb9107",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor",
			name = "Kahderyor",
			uuid = "74210fa0-3788-3f56-b8e0-351720b5fa80",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor/Kahderyor",
			name = "AutoSim",
			uuid = "c516439c-5ca3-1ef9-9b17-2d35eeadfba2",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12703)\nself.used=true",
						conditions = 
						{
							
							{
								"9d8b3218-18f4-71c1-886a-f29dd4a2786c",
								true,
							},
							
							{
								"1f675a31-b93f-4b4b-a236-1f2d3e5517f3",
								true,
							},
							
							{
								"a2396821-fc84-0d41-949e-cb128a287710",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "97c0f5f4-6897-1695-b1a1-851a74620b65",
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
						localmapid = 1193,
						name = "Duty 1193",
						uuid = "9d8b3218-18f4-71c1-886a-f29dd4a2786c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12703 and (eventArgs.spellID == 36282)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "a2396821-fc84-0d41-949e-cb128a287710",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1f675a31-b93f-4b4b-a236-1f2d3e5517f3",
						version = 3,
					},
				},
			},
			displayPath = "Worqor Zormor/Kahderyor/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "bb8228c4-80b7-3d54-bdac-019b2faeecae",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor/Kahderyor",
			name = "Draws",
			uuid = "396bc2f1-f097-3cda-9d2c-645b43b61ce4",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36290]={[\"kind\"]=\"Rect\",[\"v\"]={50,2}},[36293]={[\"kind\"]=\"Circle\",[\"v\"]={15}},[36294]={[\"kind\"]=\"Donut\",[\"v\"]={8,40}}})\nself.used=true",
						conditions = 
						{
							
							{
								"dccb709f-ff8f-72ff-8e86-1e5d5cc60046",
								true,
							},
							
							{
								"0d617710-e51f-f7a7-bb6e-9e07bad02f89",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "3c01bb93-ef6f-3e30-b938-6d79aa388d17",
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
						localmapid = 1193,
						name = "Duty 1193",
						uuid = "dccb709f-ff8f-72ff-8e86-1e5d5cc60046",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36290 or eventArgs.aoeID == 36293 or eventArgs.aoeID == 36294)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "0d617710-e51f-f7a7-bb6e-9e07bad02f89",
						version = 3,
					},
				},
			},
			displayPath = "Worqor Zormor/Kahderyor/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "40fd0136-a739-f956-9dd6-bf861a57adb8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor",
			name = "Gurfurlur",
			uuid = "83cb270a-09ad-702f-9e38-14c1c04cda6e",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor/Gurfurlur",
			name = "AutoSim",
			uuid = "181f1064-5c0e-1f7a-a13b-a8cd12ef761c",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12705)\nself.used=true",
						conditions = 
						{
							
							{
								"e69f7f33-0dc8-103b-b50a-ab4b565c0c4b",
								true,
							},
							
							{
								"18039fa0-faff-46f3-9431-d88b0f947203",
								true,
							},
							
							{
								"dfda4904-f275-cdd3-9b94-39b161ecc189",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "a113890d-d202-546c-9c9f-9eeec9936e84",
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
						localmapid = 1193,
						name = "Duty 1193",
						uuid = "e69f7f33-0dc8-103b-b50a-ab4b565c0c4b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12705 and (eventArgs.spellID == 36269)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "dfda4904-f275-cdd3-9b94-39b161ecc189",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "18039fa0-faff-46f3-9431-d88b0f947203",
						version = 3,
					},
				},
			},
			displayPath = "Worqor Zormor/Gurfurlur/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "5be7c9c0-e5b5-6a8b-9a78-733a65772fba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Worqor Zormor/Gurfurlur",
			name = "Draws",
			uuid = "53140d85-cb40-0a48-898e-4f0f76a03be9",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36313]={[\"name\"]=\"Sledgehammer\",[\"kind\"]=\"Rect\",[\"v\"]={60.0,8.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"b235d99a-4ec2-1709-995e-0b66c1a45ec0",
								true,
							},
							
							{
								"118c6e26-1d38-eb4e-a93b-4bdc8528ce11",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "612fd50a-3cea-1997-81fa-3813094810f2",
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
						localmapid = 1193,
						name = "Duty 1193",
						uuid = "b235d99a-4ec2-1709-995e-0b66c1a45ec0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36313)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "118c6e26-1d38-eb4e-a93b-4bdc8528ce11",
						version = 3,
					},
				},
			},
			displayPath = "Worqor Zormor/Gurfurlur/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "5fba3431-9979-dd2d-a3f5-b69a32c9a412",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Skydeep Cenote",
			uuid = "5b04fb23-95db-0b8b-a2f3-6b7c3ebbffb5",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote",
			name = "Feather Ray",
			uuid = "4ca1a432-fd0a-bf3d-a7db-6b586da9a769",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote/Feather Ray",
			name = "AutoSim",
			uuid = "f5b78969-272c-581d-b43b-9298c155736a",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12755)\nself.used=true",
						conditions = 
						{
							
							{
								"ecf4dace-62b7-30b5-8b30-5d52621ae37d",
								true,
							},
							
							{
								"86a8b0db-fadf-4b60-a939-3aae642228b0",
								true,
							},
							
							{
								"d6b59f33-e21a-22a1-b14d-5ad8d05e05df",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "ce11920c-be19-27ba-8e77-9aa453e3a76e",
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
						localmapid = 1194,
						name = "Duty 1194",
						uuid = "ecf4dace-62b7-30b5-8b30-5d52621ae37d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12755 and (eventArgs.spellID == 36739)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "d6b59f33-e21a-22a1-b14d-5ad8d05e05df",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "86a8b0db-fadf-4b60-a939-3aae642228b0",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "417b4dc8-97d3-5643-bb77-f953cbb1f0bc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote/Feather Ray",
			name = "Draws",
			uuid = "d5c06a13-0532-408d-90fb-d2cb855068b6",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36728]={[\"name\"]=\"WorrisomeWave\",[\"kind\"]=\"Cone\",[\"v\"]={24.0,30.0}},[36733]={[\"name\"]=\"HydroRing\",[\"kind\"]=\"Donut\",[\"v\"]={12.0,24.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[36738]={[\"name\"]=\"Burst\",[\"kind\"]=\"Circle\",[\"v\"]={6.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"c5cbe244-6fd6-b26c-8ac3-fdb52c0bf3ea",
								true,
							},
							
							{
								"d37a8809-79c7-43cf-a7f9-f7d653b26765",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "7934b8ec-2d3d-58d5-90f5-b49e5ec48778",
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
						localmapid = 1194,
						name = "Duty 1194",
						uuid = "c5cbe244-6fd6-b26c-8ac3-fdb52c0bf3ea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36728 or eventArgs.aoeID == 36733 or eventArgs.aoeID == 36738)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "d37a8809-79c7-43cf-a7f9-f7d653b26765",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "6d7b1eaa-7fc3-6318-9236-3c7a4c2323eb",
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
						actionLua = "local function run()\nif eventArgs.markerID~=514 then return end\nlocal p=TensorCore.mGetPlayer()\nif p and p.localmapid==1194 and p.id==eventArgs.entityID then data.frLockUntil=Now()+5400 end\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"b0e6f13b-894f-47be-92b1-272ee30f87da",
								true,
							},
							
							{
								"48993f6e-b7aa-4837-9609-302ac7669f0b",
								true,
							},
						},
						name = "Nuisance - personal cone",
						uuid = "5f41ccb7-3294-4556-a167-975b416ab381",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 then return false end\nreturn eventArgs.markerID==514",
						dequeueIfLuaFalse = true,
						name = "Nuisance marker",
						uuid = "48993f6e-b7aa-4837-9609-302ac7669f0b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1194,
						name = "Map 1194",
						uuid = "b0e6f13b-894f-47be-92b1-272ee30f87da",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			eventType = 4,
			execute = "if eventArgs.markerID~=514 then return end\nlocal p=TensorCore.mGetPlayer()\nif p and p.localmapid==1194 and p.id==eventArgs.entityID then data.frLockUntil=Now()+5400 end",
			name = "Nuisance - personal cone",
			uuid = "5875aaed-ff84-7020-b087-916fafc52eea",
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
						actionLua = "local function run()\nif eventArgs.aoeID~=36738 or eventArgs.duration<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal now=Now()\nlocal b=data.frBurst\nif not b or b.finish<=now then\n b={ready=now+100,finish=now+eventArgs.duration*1000,points={}}\n data.frBurst=b\nend\nb.points[#b.points+1]={x=eventArgs.x,z=eventArgs.z}\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"bb25d309-33da-4e42-bee7-935180653851",
								true,
							},
							
							{
								"00f63eee-4aa2-459a-8b09-98ac6274cddd",
								true,
							},
						},
						name = "Bubble Bomb - collect Burst positions",
						uuid = "e5442bf8-140c-4a2e-955a-01ffac7e359d",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 then return false end\nreturn eventArgs.aoeID==36738",
						dequeueIfLuaFalse = true,
						name = "Bubble Bomb",
						uuid = "00f63eee-4aa2-459a-8b09-98ac6274cddd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1194,
						name = "Map 1194",
						uuid = "bb25d309-33da-4e42-bee7-935180653851",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			eventType = 18,
			execute = "if eventArgs.aoeID~=36738 or eventArgs.duration<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal now=Now()\nlocal b=data.frBurst\nif not b or b.finish<=now then\n b={ready=now+100,finish=now+eventArgs.duration*1000,points={}}\n data.frBurst=b\nend\nb.points[#b.points+1]={x=eventArgs.x,z=eventArgs.z}",
			name = "Bubble Bomb - collect Burst positions",
			uuid = "22ae22e2-15a9-5391-878c-dccda524195b",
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
						actionLua = "local function run()\nlocal deadline,b=data.frLockUntil,data.frBurst\nif not deadline and not b and not LevellingFeatherRayOwnsLock then return end\nlocal p=TensorCore.mGetPlayer()\nlocal active=p and p.localmapid==1194 and p.alive and p.incombat\nlocal now=Now()\nlocal heading\nif active and deadline and now<deadline then\n local angles={}\n for _,e in pairs(TensorCore.entityList('alive,myparty') or {}) do\n  if e.id~=p.id and e.pos then angles[#angles+1]=TensorCore.getHeadingToTarget(p.pos,e.pos) end\n end\n if #angles>0 then\n  local best=math.cos(math.rad(20))\n  for i=0,71 do\n   local h=i*math.pi/36\n   local worst=-1\n   for _,a in ipairs(angles) do worst=math.max(worst,math.cos(h-a)) end\n   if worst<best then best,heading=worst,h end\n  end\n end\nelse data.frLockUntil=nil end\nif heading then\n local api=TensorCore.API.TensorACR\n api.setLockFaceHeading(heading)\n if not LevellingFeatherRayOwnsLock then\n  api.setHardLockFace(true)\n  api.toggleLockFace(true)\n  LevellingFeatherRayOwnsLock=true\n end\nelse\nif LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\nend\nif not b then return end\nif not active or now>=b.finish then data.frBurst=nil;return end\nif b.shown or now<b.ready then return end\nb.shown=true\nif not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal spots={}\nfor x=-118,-92,2 do\n for z=-173,-147,2 do\n  local clear=true\n  for _,q in ipairs(b.points) do\n   if (x-q.x)^2+(z-q.z)^2<7.2^2 then clear=false;break end\n  end\n  if clear then spots[#spots+1]={x=x,z=z,d=(x-p.pos.x)^2+(z-p.pos.z)^2} end\n end\nend\ntable.sort(spots,function(a,b)return a.d<b.d end)\nlocal shown={}\nlocal drawer=TensorCore.getStaticDrawer(0x9033FF33,2)\nfor _,q in ipairs(spots) do\n local separate=true\n for _,other in ipairs(shown) do\n  if (q.x-other.x)^2+(q.z-other.z)^2<16 then separate=false;break end\n end\n if separate then\n  drawer:addTimedCircle(b.finish-now,q.x,p.pos.y,q.z,1,0,false,true)\n  shown[#shown+1]=q\n  if #shown==3 then break end\n end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"08442246-27d2-4f2a-a793-4e3461633a4d",
								true,
							},
						},
						name = "Feather Ray - facing and green safe spots",
						uuid = "d03bcc9c-3c4d-4b4b-bf4a-22e024d9b7c0",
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
						conditionLua = "return not not (data.frLockUntil or data.frBurst or LevellingFeatherRayOwnsLock)",
						dequeueIfLuaFalse = true,
						name = "Feather Ray state",
						uuid = "08442246-27d2-4f2a-a793-4e3461633a4d",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			execute = "local deadline,b=data.frLockUntil,data.frBurst\nif not deadline and not b and not LevellingFeatherRayOwnsLock then return end\nlocal p=TensorCore.mGetPlayer()\nlocal active=p and p.localmapid==1194 and p.alive and p.incombat\nlocal now=Now()\nlocal heading\nif active and deadline and now<deadline then\n local angles={}\n for _,e in pairs(TensorCore.entityList('alive,myparty') or {}) do\n  if e.id~=p.id and e.pos then angles[#angles+1]=TensorCore.getHeadingToTarget(p.pos,e.pos) end\n end\n if #angles>0 then\n  local best=math.cos(math.rad(20))\n  for i=0,71 do\n   local h=i*math.pi/36\n   local worst=-1\n   for _,a in ipairs(angles) do worst=math.max(worst,math.cos(h-a)) end\n   if worst<best then best,heading=worst,h end\n  end\n end\nelse data.frLockUntil=nil end\nif heading then\n local api=TensorCore.API.TensorACR\n api.setLockFaceHeading(heading)\n if not LevellingFeatherRayOwnsLock then\n  api.setHardLockFace(true)\n  api.toggleLockFace(true)\n  LevellingFeatherRayOwnsLock=true\n end\nelse\nif LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\nend\nif not b then return end\nif not active or now>=b.finish then data.frBurst=nil;return end\nif b.shown or now<b.ready then return end\nb.shown=true\nif not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal spots={}\nfor x=-118,-92,2 do\n for z=-173,-147,2 do\n  local clear=true\n  for _,q in ipairs(b.points) do\n   if (x-q.x)^2+(z-q.z)^2<7.2^2 then clear=false;break end\n  end\n  if clear then spots[#spots+1]={x=x,z=z,d=(x-p.pos.x)^2+(z-p.pos.z)^2} end\n end\nend\ntable.sort(spots,function(a,b)return a.d<b.d end)\nlocal shown={}\nlocal drawer=TensorCore.getStaticDrawer(0x9033FF33,2)\nfor _,q in ipairs(spots) do\n local separate=true\n for _,other in ipairs(shown) do\n  if (q.x-other.x)^2+(q.z-other.z)^2<16 then separate=false;break end\n end\n if separate then\n  drawer:addTimedCircle(b.finish-now,q.x,p.pos.y,q.z,1,0,false,true)\n  shown[#shown+1]=q\n  if #shown==3 then break end\n end\nend",
			name = "Feather Ray - facing and green safe spots",
			throttleTime = 100,
			uuid = "da510746-08c5-5e83-9a01-f4eefd63d6bc",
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
						actionLua = "local function run()\nif LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\ndata.frLockUntil=nil\ndata.frBurst=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"d75b6aac-5613-4714-87a2-e79c5bc34fe7",
								true,
							},
						},
						name = "Feather Ray - release facing on wipe",
						uuid = "ecfbbd5a-f3e5-4d2f-99a3-aeefd031e103",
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
						conditionLua = "return not not (LevellingFeatherRayOwnsLock or data.frLockUntil or data.frBurst)",
						dequeueIfLuaFalse = true,
						name = "Feather Ray state",
						uuid = "d75b6aac-5613-4714-87a2-e79c5bc34fe7",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			eventType = 9,
			execute = "if LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\ndata.frLockUntil=nil\ndata.frBurst=nil",
			name = "Feather Ray - release facing on wipe",
			uuid = "8ca3808d-2be2-ccb9-a197-502e22397b5b",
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
						actionLua = "local function run()\nif LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\ndata.frLockUntil=nil\ndata.frBurst=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"8310fa15-8bb6-44f0-993a-f211d2c5c62c",
								true,
							},
						},
						name = "Feather Ray - release facing on mapchange",
						uuid = "2dae7788-28ea-45f5-a1d8-092515000e4e",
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
						conditionLua = "return not not (LevellingFeatherRayOwnsLock or data.frLockUntil or data.frBurst)",
						dequeueIfLuaFalse = true,
						name = "Feather Ray state",
						uuid = "8310fa15-8bb6-44f0-993a-f211d2c5c62c",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			eventType = 11,
			execute = "if LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\ndata.frLockUntil=nil\ndata.frBurst=nil",
			name = "Feather Ray - release facing on mapchange",
			uuid = "a390e340-d65c-1a59-a5c8-508adc3905cc",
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
						actionLua = "local function run()\nif LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\ndata.frLockUntil=nil\ndata.frBurst=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"f48b7f94-e97c-4c1f-9ea6-8553885814fa",
								true,
							},
						},
						name = "Feather Ray - release facing on death",
						uuid = "825aa945-9c79-4e70-b157-e804beac9480",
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
						conditionLua = "return not not (LevellingFeatherRayOwnsLock or data.frLockUntil or data.frBurst)",
						dequeueIfLuaFalse = true,
						name = "Feather Ray state",
						uuid = "f48b7f94-e97c-4c1f-9ea6-8553885814fa",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Feather Ray/Draws",
			eventType = 10,
			execute = "if LevellingFeatherRayOwnsLock then\n local api=TensorCore.API.TensorACR\n api.toggleLockFace(false)\n api.setHardLockFace(false)\n LevellingFeatherRayOwnsLock=nil\nend\ndata.frLockUntil=nil\ndata.frBurst=nil",
			name = "Feather Ray - release facing on death",
			uuid = "f477c8a2-128a-9fdb-a5d4-c314d5608336",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote",
			name = "Firearms",
			uuid = "88028dc7-1501-9a65-bee3-057ca5a2bdb4",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote/Firearms",
			name = "AutoSim",
			uuid = "eb3f5105-1442-1734-9611-699b29c08679",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12888)\nself.used=true",
						conditions = 
						{
							
							{
								"f18976e7-7a29-c5ed-b772-eecdb6b5d6bf",
								true,
							},
							
							{
								"5543e6b8-c861-4059-a31a-61d6086bf15f",
								true,
							},
							
							{
								"1c065b44-f8f7-bb23-9b0a-ef76bcedd9fa",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "c4fb6e90-8212-11b6-af1e-ef9cc4f3df15",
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
						localmapid = 1194,
						name = "Duty 1194",
						uuid = "f18976e7-7a29-c5ed-b772-eecdb6b5d6bf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12888 and (eventArgs.spellID == 36448)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "1c065b44-f8f7-bb23-9b0a-ef76bcedd9fa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5543e6b8-c861-4059-a31a-61d6086bf15f",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Firearms/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "7599eb41-345c-a73e-ac18-adc526789002",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote/Firearms",
			name = "Draws",
			uuid = "c744b1f9-1d28-90ec-803e-94a3f0bb304d",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[38581]={[\"kind\"]=\"Rect\",[\"v\"]={42,8}},[38582]={[\"kind\"]=\"Rect\",[\"v\"]={49,8}},[38583]={[\"kind\"]=\"Rect\",[\"v\"]={35,8}},[38584]={[\"kind\"]=\"Rect\",[\"v\"]={36,8}},[38660]={[\"kind\"]=\"Rect\",[\"v\"]={10,10}},[38661]={[\"kind\"]=\"Rect\",[\"v\"]={10,10}},[38662]={[\"kind\"]=\"Rect\",[\"v\"]={10,10}},[38663]={[\"kind\"]=\"Rect\",[\"v\"]={10,10}}})\nself.used=true",
						conditions = 
						{
							
							{
								"f6497e72-5503-b662-ba5c-b4e28db05ec8",
								true,
							},
							
							{
								"8d5aadf7-4b37-c4e3-9b4f-4e5eb3d114ef",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "e8b3e89c-95c2-a062-9cd7-919f063523b9",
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
						localmapid = 1194,
						name = "Duty 1194",
						uuid = "f6497e72-5503-b662-ba5c-b4e28db05ec8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 38581 or eventArgs.aoeID == 38582 or eventArgs.aoeID == 38583 or eventArgs.aoeID == 38584 or eventArgs.aoeID == 38660 or eventArgs.aoeID == 38661 or eventArgs.aoeID == 38662 or eventArgs.aoeID == 38663)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "8d5aadf7-4b37-c4e3-9b4f-4e5eb3d114ef",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Firearms/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "c00ef97e-e98a-eae3-a3ab-609f2dfc13a6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote",
			name = "Maulskull",
			uuid = "d59fbcbe-f469-9b1e-88bf-3ac88c85c6c4",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote/Maulskull",
			name = "AutoSim",
			uuid = "fa01d920-2bab-5d27-bbe8-d3d24de5e4ba",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12728)\nself.used=true",
						conditions = 
						{
							
							{
								"9c568adb-8460-164e-bf91-cd7b42dcdea7",
								true,
							},
							
							{
								"ddb33f3e-898b-4249-9f49-7ab5ef043f30",
								true,
							},
							
							{
								"07ac5f36-2dcc-b422-9002-1fa4b5143d4d",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "d0fb8f5c-a790-fe97-beb5-49f42a0299dc",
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
						localmapid = 1194,
						name = "Duty 1194",
						uuid = "9c568adb-8460-164e-bf91-cd7b42dcdea7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12728 and (eventArgs.spellID == 36669)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "07ac5f36-2dcc-b422-9002-1fa4b5143d4d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ddb33f3e-898b-4249-9f49-7ab5ef043f30",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "ab05f7de-5c7b-d005-bf41-8f0a947a84c4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Skydeep Cenote/Maulskull",
			name = "Draws",
			uuid = "84762fc3-4cd3-9163-88c0-293bb45553f6",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36670]={[\"kind\"]=\"Rect\",[\"v\"]={40,20}},[36671]={[\"kind\"]=\"Rect\",[\"v\"]={40,20}},[36684]={[\"kind\"]=\"Rect\",[\"v\"]={40,20}},[36696]={[\"kind\"]=\"Rect\",[\"v\"]={40,20}},[36697]={[\"kind\"]=\"Rect\",[\"v\"]={40,20}},[36685]={[\"kind\"]=\"Rect\",[\"v\"]={45,22}},[36686]={[\"kind\"]=\"Rect\",[\"v\"]={45,22}}})\nself.used=true",
						conditions = 
						{
							
							{
								"ff73d2fb-50d6-bd81-8cf8-6a9b90cf5c5f",
								true,
							},
							
							{
								"cf7dd96c-9704-b645-a67f-f26bdf8dd764",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "6826a5c1-1936-788c-9486-41d8d412cd89",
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
						localmapid = 1194,
						name = "Duty 1194",
						uuid = "ff73d2fb-50d6-bd81-8cf8-6a9b90cf5c5f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36670 or eventArgs.aoeID == 36671 or eventArgs.aoeID == 36684 or eventArgs.aoeID == 36696 or eventArgs.aoeID == 36697 or eventArgs.aoeID == 36685 or eventArgs.aoeID == 36686)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "cf7dd96c-9704-b645-a67f-f26bdf8dd764",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "45d0c6af-f5e6-9818-8d56-765732ce1927",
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
						actionLua = "local function run()\nif eventArgs.spellID~=36677 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not p.alive then return end\ndata.maulskullImpact=Now()+eventArgs.channelTimeMax*1000\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"2ade62ae-d99c-4399-b3a4-f247ba3b4bf8",
								true,
							},
							
							{
								"d0b53977-87ca-441a-9c23-e5772783dac9",
								true,
							},
						},
						name = "Skullcrush - schedule knockback immunity",
						uuid = "65792936-2d96-446c-8c33-92388a3da6ec",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 then return false end\nreturn eventArgs.spellID==36677 and eventArgs.channelTimeMax>0",
						dequeueIfLuaFalse = true,
						name = "Skullcrush cast",
						uuid = "d0b53977-87ca-441a-9c23-e5772783dac9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1194,
						name = "Map 1194",
						uuid = "2ade62ae-d99c-4399-b3a4-f247ba3b4bf8",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			eventType = 3,
			execute = "if eventArgs.spellID~=36677 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not p.alive then return end\ndata.maulskullImpact=Now()+eventArgs.channelTimeMax*1000",
			name = "Skullcrush - schedule knockback immunity",
			uuid = "580273fe-25b3-b54b-854e-6ff87ebd6815",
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
						actionLua = "local function run()\nif eventArgs.spellID~=36667 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not p.alive then return end\ndata.maulskullImpact=Now()+eventArgs.channelTimeMax*1000\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"ea69ee1d-d766-402f-be9c-d9f89c558986",
								true,
							},
							
							{
								"14e39d93-ea61-48ad-aba6-3fef6b0fcdb6",
								true,
							},
						},
						name = "Ringing Blows - schedule knockback immunity",
						uuid = "15c80f5c-d8bc-4638-9123-1f85daa064ed",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 then return false end\nreturn eventArgs.spellID==36667 and eventArgs.channelTimeMax>0",
						dequeueIfLuaFalse = true,
						name = "Ringing Blows cast",
						uuid = "14e39d93-ea61-48ad-aba6-3fef6b0fcdb6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1194,
						name = "Map 1194",
						uuid = "ea69ee1d-d766-402f-be9c-d9f89c558986",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			eventType = 3,
			execute = "if eventArgs.spellID~=36667 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not p.alive then return end\ndata.maulskullImpact=Now()+eventArgs.channelTimeMax*1000",
			name = "Ringing Blows - schedule knockback immunity",
			uuid = "ad481e17-38e4-4c98-a77b-ec3f398a8d7f",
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
						actionLua = "local function run()\nif eventArgs.spellID~=36707 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not p.alive then return end\ndata.maulskullImpact=Now()+eventArgs.channelTimeMax*1000\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"07514fc1-4df1-44d3-9e4e-179882157c52",
								true,
							},
							
							{
								"1952ae9f-338a-4ee6-a89e-f2eef25c3ffe",
								true,
							},
						},
						name = "Colossal Impact - schedule knockback immunity",
						uuid = "e3457d2c-df33-4d44-9b00-c5289ff0e043",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 then return false end\nreturn eventArgs.spellID==36707 and eventArgs.channelTimeMax>0",
						dequeueIfLuaFalse = true,
						name = "Colossal Impact cast",
						uuid = "1952ae9f-338a-4ee6-a89e-f2eef25c3ffe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1194,
						name = "Map 1194",
						uuid = "07514fc1-4df1-44d3-9e4e-179882157c52",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			eventType = 3,
			execute = "if eventArgs.spellID~=36707 or eventArgs.channelTimeMax<=0 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1194 or not p.alive then return end\ndata.maulskullImpact=Now()+eventArgs.channelTimeMax*1000",
			name = "Colossal Impact - schedule knockback immunity",
			uuid = "9c2b76fb-f615-12f4-8b6a-459f92f94cd1",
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
						actionLua = "local function run()\nlocal at=data.maulskullImpact\nlocal owned=LevellingMaulskullKB\nif not at and not owned then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not at or now>at+750 or not p or p.localmapid~=1194 or not p.alive or not p.incombat or (owned and owned.job~=p.job) then\nlocal owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\n data.maulskullImpact=nil\n return\nend\nlocal remaining=at-now\nif remaining>2600 or remaining<=0 then return end\nlocal api=TensorCore.API.TensorACR\nif TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160) then return end\nif owned and owned.toggle then return end\nlocal magic = TensorCore.isCaster(p) or TensorCore.isHealer(p)\nlocal immunityAction = magic and 7559 or 7548\nlocal hotbar\nfor _,option in ipairs(api.getHotbarToggles() or {}) do\n if option.id==immunityAction and option.enabled~=false and type(option.var)=='string' then hotbar=option;break end\nend\nlocal action=hotbar and ActionList:Get(1,immunityAction)\nif action and not action.isoncd and remaining>=450 then\n if _G[hotbar.var]~=true then\n  LevellingMaulskullKB={hotbar=hotbar.var,job=p.job}\n  _G[hotbar.var]=true\n end\n return\nend\nlocal cooldown=action and action.isoncd and action.cdmax-action.cd or 0\nif remaining>800 and action and cooldown<=remaining/1000-.45 then return end\nfor _,option in ipairs(api.getQuickToggles() or {}) do\n local var=option.var\n if option.enabled and type(var)=='string' and var:match('_KBCancel$') then\n  if _G[var]==false then\n   owned=LevellingMaulskullKB or {job=p.job}\n   if owned.hotbar then _G[owned.hotbar]=false;owned.hotbar=nil end\n   owned.toggle=var\n   LevellingMaulskullKB=owned\n   _G[var]=true\n  end\n  return\n end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"cbb00fd9-70be-46ff-ad9d-5e3ac9181a0f",
								true,
							},
						},
						name = "Maulskull - Knockback immunity or KB Cancel",
						uuid = "325e2c38-aab4-4ee0-9626-5e499c6058de",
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
						conditionLua = "return not not (LevellingMaulskullKB or data.maulskullImpact)",
						dequeueIfLuaFalse = true,
						name = "Maulskull state",
						uuid = "cbb00fd9-70be-46ff-ad9d-5e3ac9181a0f",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			execute = "local at=data.maulskullImpact\nlocal owned=LevellingMaulskullKB\nif not at and not owned then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not at or now>at+750 or not p or p.localmapid~=1194 or not p.alive or not p.incombat or (owned and owned.job~=p.job) then\nlocal owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\n data.maulskullImpact=nil\n return\nend\nlocal remaining=at-now\nif remaining>2600 or remaining<=0 then return end\nlocal api=TensorCore.API.TensorACR\nif TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160) then return end\nif owned and owned.toggle then return end\nlocal magic = TensorCore.isCaster(p) or TensorCore.isHealer(p)\nlocal immunityAction = magic and 7559 or 7548\nlocal hotbar\nfor _,option in ipairs(api.getHotbarToggles() or {}) do\n if option.id==immunityAction and option.enabled~=false and type(option.var)=='string' then hotbar=option;break end\nend\nlocal action=hotbar and ActionList:Get(1,immunityAction)\nif action and not action.isoncd and remaining>=450 then\n if _G[hotbar.var]~=true then\n  LevellingMaulskullKB={hotbar=hotbar.var,job=p.job}\n  _G[hotbar.var]=true\n end\n return\nend\nlocal cooldown=action and action.isoncd and action.cdmax-action.cd or 0\nif remaining>800 and action and cooldown<=remaining/1000-.45 then return end\nfor _,option in ipairs(api.getQuickToggles() or {}) do\n local var=option.var\n if option.enabled and type(var)=='string' and var:match('_KBCancel$') then\n  if _G[var]==false then\n   owned=LevellingMaulskullKB or {job=p.job}\n   if owned.hotbar then _G[owned.hotbar]=false;owned.hotbar=nil end\n   owned.toggle=var\n   LevellingMaulskullKB=owned\n   _G[var]=true\n  end\n  return\n end\nend",
			name = "Maulskull - Knockback immunity or KB Cancel",
			throttleTime = 100,
			uuid = "c427072b-fab6-8e66-99a7-c7f074e56f8a",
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
						actionLua = "local function run()\nlocal owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\ndata.maulskullImpact=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"d97ef5f4-7340-4abd-95b5-5ce05346f01d",
								true,
							},
						},
						name = "Maulskull - restore KB controls on wipe",
						uuid = "4b9c5a32-b2ac-4658-996d-eb14f63a7b73",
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
						conditionLua = "return not not (LevellingMaulskullKB or data.maulskullImpact)",
						dequeueIfLuaFalse = true,
						name = "Maulskull state",
						uuid = "d97ef5f4-7340-4abd-95b5-5ce05346f01d",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			eventType = 9,
			execute = "local owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\ndata.maulskullImpact=nil",
			name = "Maulskull - restore KB controls on wipe",
			uuid = "03a59919-32cb-4d2f-b489-d69284cefe19",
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
						actionLua = "local function run()\nlocal owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\ndata.maulskullImpact=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"8b992538-fe92-4b75-bc05-4bd47de80947",
								true,
							},
						},
						name = "Maulskull - restore KB controls on mapchange",
						uuid = "cc80ea27-b26b-4b48-87fb-7a7346da9530",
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
						conditionLua = "return not not (LevellingMaulskullKB or data.maulskullImpact)",
						dequeueIfLuaFalse = true,
						name = "Maulskull state",
						uuid = "8b992538-fe92-4b75-bc05-4bd47de80947",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			eventType = 11,
			execute = "local owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\ndata.maulskullImpact=nil",
			name = "Maulskull - restore KB controls on mapchange",
			uuid = "523c8f41-15d2-ade1-b98e-bd39c614f16f",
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
						actionLua = "local function run()\nlocal owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\ndata.maulskullImpact=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"e1a96119-3421-4770-933a-30fd25ded0e6",
								true,
							},
						},
						name = "Maulskull - restore KB controls on death",
						uuid = "2e4578bf-9007-447a-b4fd-cb568e480725",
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
						conditionLua = "return not not (LevellingMaulskullKB or data.maulskullImpact)",
						dequeueIfLuaFalse = true,
						name = "Maulskull state",
						uuid = "e1a96119-3421-4770-933a-30fd25ded0e6",
						version = 3,
					},
				},
			},
			displayPath = "The Skydeep Cenote/Maulskull",
			eventType = 10,
			execute = "local owned=LevellingMaulskullKB\nif owned then\n if owned.hotbar then _G[owned.hotbar]=false end\n if owned.toggle then _G[owned.toggle]=false end\n LevellingMaulskullKB=nil\nend\ndata.maulskullImpact=nil",
			name = "Maulskull - restore KB controls on death",
			uuid = "8799f610-d509-084c-9f16-d4005b8fa58e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Vanguard",
			uuid = "40575532-fa79-dc43-b4e5-011909b9768b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Vanguard",
			name = "Vanguard Commander R8",
			uuid = "7e4b1179-1176-608b-9632-b44ee813c8a6",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Vanguard/Vanguard Commander R8",
			name = "AutoSim",
			uuid = "0446e7c9-035b-b9cc-b15a-2ca336eab22f",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12750)\nself.used=true",
						conditions = 
						{
							
							{
								"2875ca3b-ed7e-324f-8a98-71614a0933b6",
								true,
							},
							
							{
								"167d9bb5-457e-49ce-b6b5-ffbcc34f2b3a",
								true,
							},
							
							{
								"079ddfe1-c388-faba-b948-39dd91210b1a",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "4a4cb84b-bfc6-3538-9bd0-1a3d17a34663",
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
						localmapid = 1198,
						name = "Duty 1198",
						uuid = "2875ca3b-ed7e-324f-8a98-71614a0933b6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12750 and (eventArgs.spellID == 36571)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "079ddfe1-c388-faba-b948-39dd91210b1a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "167d9bb5-457e-49ce-b6b5-ffbcc34f2b3a",
						version = 3,
					},
				},
			},
			displayPath = "Vanguard/Vanguard Commander R8/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "0749b0fa-3dba-2f6e-826b-4d5ed61f7ae0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Vanguard/Vanguard Commander R8",
			name = "Draws",
			uuid = "8fd247e1-3f34-9e16-a47e-2b22361f0241",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36563]={[\"kind\"]=\"Rect\",[\"v\"]={10,14}},[36564]={[\"kind\"]=\"Rect\",[\"v\"]={10,14}},[37184]={[\"kind\"]=\"Rect\",[\"v\"]={20,14}},[37191]={[\"kind\"]=\"Rect\",[\"v\"]={20,14}}})\nself.used=true",
						conditions = 
						{
							
							{
								"f05eb44f-bdbb-e42a-a108-3ca16dda377f",
								true,
							},
							
							{
								"0b4f551e-199b-43cc-b736-5daa049737e3",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "c9376661-66b0-bbd0-9ade-f57e3461e098",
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
						localmapid = 1198,
						name = "Duty 1198",
						uuid = "f05eb44f-bdbb-e42a-a108-3ca16dda377f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36563 or eventArgs.aoeID == 36564 or eventArgs.aoeID == 37184 or eventArgs.aoeID == 37191)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "0b4f551e-199b-43cc-b736-5daa049737e3",
						version = 3,
					},
				},
			},
			displayPath = "Vanguard/Vanguard Commander R8/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "ad933557-f387-5aa7-8a51-5ff210ec0ce0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Vanguard",
			name = "Protector",
			uuid = "f766f762-9222-57e8-b964-d75589ca919a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Vanguard/Protector",
			name = "AutoSim",
			uuid = "6498513e-2ecc-a386-aba3-4b3e3d394116",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12757)\nself.used=true",
						conditions = 
						{
							
							{
								"5af4e439-6e3c-9d0d-85dc-bdbb79c4a19a",
								true,
							},
							
							{
								"d69c4a7f-0b49-4f17-aa8b-87ccddf5e915",
								true,
							},
							
							{
								"32c76dc6-6da8-5ddc-977b-c9b17d9384a5",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "8e95e130-991e-62aa-ace2-64af81f80e39",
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
						localmapid = 1198,
						name = "Duty 1198",
						uuid = "5af4e439-6e3c-9d0d-85dc-bdbb79c4a19a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12757 and (eventArgs.spellID == 37161)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "32c76dc6-6da8-5ddc-977b-c9b17d9384a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d69c4a7f-0b49-4f17-aa8b-87ccddf5e915",
						version = 3,
					},
				},
			},
			displayPath = "Vanguard/Protector/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "0f805ef5-5ebc-1d51-b6f1-86737ac5a3ef",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Vanguard/Protector",
			name = "Draws",
			uuid = "ea1faf28-e648-7886-a11d-6b7cd5f6eafe",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[37155]={[\"name\"]=\"HomingCannon\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,2.0}},[37156]={[\"name\"]=\"Shock\",[\"kind\"]=\"Circle\",[\"v\"]={3.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[37151]={[\"name\"]=\"BlastCannon\",[\"kind\"]=\"Rect\",[\"v\"]={26.0,4.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[37345]={[\"name\"]=\"HeavyBlastCannon\",[\"kind\"]=\"Rect\",[\"v\"]={36.0,8.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"2125721d-b20b-5906-8b0d-d9ff1a8b0d8a",
								true,
							},
							
							{
								"88b33b9c-d73c-39f0-8257-3c5ffca91a05",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "09c66c71-58e4-e8e5-96d8-d5a000a2a0d4",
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
						localmapid = 1198,
						name = "Duty 1198",
						uuid = "2125721d-b20b-5906-8b0d-d9ff1a8b0d8a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 37155 or eventArgs.aoeID == 37156 or eventArgs.aoeID == 37151 or eventArgs.aoeID == 37345)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "88b33b9c-d73c-39f0-8257-3c5ffca91a05",
						version = 3,
					},
				},
			},
			displayPath = "Vanguard/Protector/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "71f74050-9463-1a49-a9e3-31a93a4ebfc4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Vanguard",
			name = "Zander the Snakeskinner",
			uuid = "356703ff-41e1-6a9e-a635-8f9554c72093",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Vanguard/Zander the Snakeskinner",
			name = "AutoSim",
			uuid = "f7418445-d99c-0e65-a1fb-95001f3590de",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12752)\nself.used=true",
						conditions = 
						{
							
							{
								"778d4ff0-9cc9-f171-87ee-151d9f23919a",
								true,
							},
							
							{
								"234c071d-9b0f-462b-b102-5f65bce5e0a0",
								true,
							},
							
							{
								"8bf32291-633a-768a-b266-6eba1eabe71c",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "831293ae-d27c-a65c-aa5c-ce26b6e60aaf",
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
						localmapid = 1198,
						name = "Duty 1198",
						uuid = "778d4ff0-9cc9-f171-87ee-151d9f23919a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12752 and (eventArgs.spellID == 36594)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "8bf32291-633a-768a-b266-6eba1eabe71c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "234c071d-9b0f-462b-b102-5f65bce5e0a0",
						version = 3,
					},
				},
			},
			displayPath = "Vanguard/Zander the Snakeskinner/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "ee526c6d-ed62-6730-808e-8131c27df861",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Vanguard/Zander the Snakeskinner",
			name = "Draws",
			uuid = "fb2db779-32ae-02f4-bb0f-5b91686c74db",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36574]={[\"name\"]=\"SoulbaneSaber\",[\"kind\"]=\"Rect\",[\"v\"]={20.0,4.0}},[36589]={[\"name\"]=\"SlitherbaneForeguard\",[\"kind\"]=\"Rect\",[\"v\"]={20.0,4.0}},[36590]={[\"name\"]=\"SlitherbaneRearguard\",[\"kind\"]=\"Rect\",[\"v\"]={20.0,4.0}},[37198]={[\"name\"]=\"Syntheslean\",[\"kind\"]=\"Cone\",[\"v\"]={19.0,90.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"dc6bd1cb-9417-0281-88e7-119ee64915c6",
								true,
							},
							
							{
								"bf209ce2-f8e5-09b2-939b-0d2aa07c3f8a",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "ecd5839e-c751-c27a-954f-6468274ef130",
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
						localmapid = 1198,
						name = "Duty 1198",
						uuid = "dc6bd1cb-9417-0281-88e7-119ee64915c6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36574 or eventArgs.aoeID == 36589 or eventArgs.aoeID == 36590 or eventArgs.aoeID == 37198)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "bf209ce2-f8e5-09b2-939b-0d2aa07c3f8a",
						version = 3,
					},
				},
			},
			displayPath = "Vanguard/Zander the Snakeskinner/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "ab2ab1ad-6a6e-84f0-a9c7-7cec51090398",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Origenics",
			uuid = "715f2001-ce83-4761-86b7-5f0bd783bebb",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Origenics",
			name = "Herpekaris",
			uuid = "6c5ab4a1-3bc4-bd35-bd05-3f5c5b6d3fbe",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Origenics/Herpekaris",
			name = "AutoSim",
			uuid = "8cc7b271-94ed-edac-9256-e1fbde7c898a",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12741)\nself.used=true",
						conditions = 
						{
							
							{
								"2cc307f2-7a66-d003-bfa7-fb936253fead",
								true,
							},
							
							{
								"1b657faa-130d-4d92-99d0-d669a41ff408",
								true,
							},
							
							{
								"317eb941-69b9-b035-b256-e5ea63409322",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "3110e76f-20ef-eb11-829b-aed2507441ca",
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
						localmapid = 1208,
						name = "Duty 1208",
						uuid = "2cc307f2-7a66-d003-bfa7-fb936253fead",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12741 and (eventArgs.spellID == 36519)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "317eb941-69b9-b035-b256-e5ea63409322",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1b657faa-130d-4d92-99d0-d669a41ff408",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Herpekaris/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "753ddee1-c585-3593-9d5a-6fe3e403a5c8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Origenics/Herpekaris",
			name = "Draws",
			uuid = "362ae2a5-143c-5f1c-bbe9-50965bd3f68c",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36473]={[\"name\"]=\"CollectiveAgony\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,8.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"7595e226-e148-9a23-9a94-2b08f35dbf7c",
								true,
							},
							
							{
								"1343aff8-8920-86b6-a30e-1b7d97901b33",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "4e7c832d-3e6b-91bb-8c75-d4470e6ecb61",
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
						localmapid = 1208,
						name = "Duty 1208",
						uuid = "7595e226-e148-9a23-9a94-2b08f35dbf7c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36473)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "1343aff8-8920-86b6-a30e-1b7d97901b33",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Herpekaris/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "bd0d5922-aa9c-1229-a566-d71e3309b9dd",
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
						actionLua = "local function run()\nlocal e=eventArgs\nlocal id=e.aoeID\nlocal sweep=id==36465 or id==36466 or id==36467\nif not sweep and id~=36460 and id~=38518 and id~=38519 and id~=37921 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 or e.friendly or e.duration<=0 or not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nif not sweep then\n local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n drawer:addTimedCircle(e.duration*1000,e.x,e.y,e.z,id==36460 and 2 or id==37921 and 5 or 6,0,false,true)\n return\nend\nlocal now=Now()\nlocal q=data.origenicsRiot\nif not q or now>q.expires then\n q={first=1,last=0}\n data.origenicsRiot=q\nend\nlocal prior=q[q.last]\nlocal impact=prior and prior.impact+2000 or now+(e.duration+7.3)*1000\nq.last=q.last+1\nq[q.last]={x=e.x,y=e.y,z=e.z,heading=e.heading,angle=math.rad(id==36467 and 90 or 210),impact=impact,hit=id+4}\nq.expires=impact+900\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"ae379a44-45d4-4525-a07f-a95be29b7342",
								true,
							},
							
							{
								"3b09e99d-909c-45f9-9f77-163bb4c857e2",
								true,
							},
						},
						name = "Writhing Riot previews and poison circles",
						uuid = "47f9cc5e-caed-402f-9287-14298cc0f6e5",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return false end\nlocal ids={[36465]=true,[36466]=true,[36467]=true,[36460]=true,[38518]=true,[38519]=true,[37921]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Writhing Riot attacks",
						uuid = "3b09e99d-909c-45f9-9f77-163bb4c857e2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1208,
						name = "Map 1208",
						uuid = "ae379a44-45d4-4525-a07f-a95be29b7342",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Herpekaris/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nlocal sweep=id==36465 or id==36466 or id==36467\nif not sweep and id~=36460 and id~=38518 and id~=38519 and id~=37921 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 or e.friendly or e.duration<=0 or not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nif not sweep then\n local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n drawer:addTimedCircle(e.duration*1000,e.x,e.y,e.z,id==36460 and 2 or id==37921 and 5 or 6,0,false,true)\n return\nend\nlocal now=Now()\nlocal q=data.origenicsRiot\nif not q or now>q.expires then\n q={first=1,last=0}\n data.origenicsRiot=q\nend\nlocal prior=q[q.last]\nlocal impact=prior and prior.impact+2000 or now+(e.duration+7.3)*1000\nq.last=q.last+1\nq[q.last]={x=e.x,y=e.y,z=e.z,heading=e.heading,angle=math.rad(id==36467 and 90 or 210),impact=impact,hit=id+4}\nq.expires=impact+900",
			name = "Writhing Riot previews and poison circles",
			uuid = "5f8294c2-d17a-9f53-8c25-7d44e1f720ed",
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
						actionLua = "local function run()\nlocal q=data.origenicsRiot\nlocal head=q and q[q.first]\nif not head or eventArgs.spellID~=head.hit or eventArgs.entityContentID~=12741 then return end\nq.first=q.first+1\nif q.first>q.last then data.origenicsRiot=nil end\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"4ad3eaf8-cef4-4502-b79b-17d579f74e91",
								true,
							},
							
							{
								"03c9020f-ca9d-4cff-abe7-5e7f6f9dcf3f",
								true,
							},
						},
						name = "Writhing Riot - advance on sweep hit",
						uuid = "437e8584-c0cb-46c7-9771-f42da0fb0a09",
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
						conditionLua = "return not not (data.origenicsRiot and eventArgs.entityContentID==12741)",
						dequeueIfLuaFalse = true,
						name = "Writhing Riot queued",
						uuid = "03c9020f-ca9d-4cff-abe7-5e7f6f9dcf3f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1208,
						name = "Map 1208",
						uuid = "4ad3eaf8-cef4-4502-b79b-17d579f74e91",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Herpekaris/Draws",
			eventType = 2,
			execute = "local q=data.origenicsRiot\nlocal head=q and q[q.first]\nif not head or eventArgs.spellID~=head.hit or eventArgs.entityContentID~=12741 then return end\nq.first=q.first+1\nif q.first>q.last then data.origenicsRiot=nil end",
			name = "Writhing Riot - advance on sweep hit",
			uuid = "34f63a75-4847-2360-b2a2-cc63fafde25a",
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
			displayPath = "Origenics/Herpekaris/Draws",
			eventType = 12,
			execute = "local q=data.origenicsRiot\nif not q then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=1208 or not p.alive or not p.incombat or now>q.expires then data.origenicsRiot=nil;return end\nif not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nwhile q.first<=q.last and now>q[q.first].impact+700 do q.first=q.first+1 end\nlocal head,nextCone=q[q.first],q[q.first+1]\nif not head then return end\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_UI\nif nextCone then\n local amber=TensorCore.getStaticDrawer(0x6033AAFF,2)\n amber:addCone(nextCone.x,nextCone.y,nextCone.z,25,nextCone.angle,nextCone.heading,false,flags)\nend\nlocal red=TensorCore.getStaticDrawer(0x803333FF,2)\nred:addCone(head.x,head.y,head.z,25,head.angle,head.heading,false,flags)",
			executeType = 2,
			name = "Writhing Riot - current and next cone",
			uuid = "06305abe-3c01-a39e-b4d8-4fa76fde42a3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Origenics",
			name = "Deceiver",
			uuid = "13817f6a-82b1-20f6-b5c4-ea7d781b505d",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Origenics/Deceiver",
			name = "AutoSim",
			uuid = "bebe88e3-ba0e-5feb-87f6-c036b8f9d20d",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12693)\nself.used=true",
						conditions = 
						{
							
							{
								"3af87194-8563-2f3c-adc6-0596fe38e4e1",
								true,
							},
							
							{
								"9aa030a0-4a85-4ef2-8fbb-1ff2866e6de1",
								true,
							},
							
							{
								"730f99d2-7ca1-d7be-b0ed-ed13c56e941b",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "a525a864-7e37-691e-83df-d7b2c91e42f2",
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
						localmapid = 1208,
						name = "Duty 1208",
						uuid = "3af87194-8563-2f3c-adc6-0596fe38e4e1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12693 and (eventArgs.spellID == 36371)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "730f99d2-7ca1-d7be-b0ed-ed13c56e941b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9aa030a0-4a85-4ef2-8fbb-1ff2866e6de1",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "39e71585-906c-5425-b6d0-c254b6af6198",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Origenics/Deceiver",
			name = "Draws",
			uuid = "33a5c3d5-7f1f-970f-86ae-793adb44a768",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[36372]={[\"name\"]=\"SynchroshotReal\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,4.0}},[36373]={[\"name\"]=\"SynchroshotFake\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,4.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[36367]={[\"name\"]=\"Surge\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,40.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"eda7d33a-3b37-6f1e-895a-359d39b53ff3",
								true,
							},
							
							{
								"581ea073-5b0e-0033-902e-3ee225313d28",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "17ad3155-bbb3-5dbd-a586-f3ae89856203",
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
						localmapid = 1208,
						name = "Duty 1208",
						uuid = "eda7d33a-3b37-6f1e-895a-359d39b53ff3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 36372 or eventArgs.aoeID == 36373 or eventArgs.aoeID == 36367)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "581ea073-5b0e-0033-902e-3ee225313d28",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/Draws",
			enabled = false,
			eventType = 18,
			name = "Incoming attacks",
			uuid = "89c1837d-7e2d-327a-a84b-9a1c05f9c49b",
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
						actionLua = "local function run()\nif eventArgs.entityContentID~=12694 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal model=Argus.getEntityModel(eventArgs.entityID)\nif not e or not e.pos or (model~=16753 and model~=16754) or math.abs(e.pos.z+162)>1 then return end\nlocal lanes=data.deceiverAndroids\nlocal now=Now()\nif not lanes or now>=lanes.finish then lanes={finish=now+20000};data.deceiverAndroids=lanes end\nlanes[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,real=model==16753}\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"22099e0c-2813-45b5-8ae4-f67a2074081b",
								true,
							},
							
							{
								"be634fd5-347a-4b31-b745-35218f4eb4ca",
								true,
							},
						},
						name = "Initialize Androids - preview live and flickering lanes",
						uuid = "b61f0290-5edd-464b-83ff-069b10d0024e",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return false end\nreturn eventArgs.entityContentID==12694",
						dequeueIfLuaFalse = true,
						name = "Android appeared",
						uuid = "be634fd5-347a-4b31-b745-35218f4eb4ca",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1208,
						name = "Map 1208",
						uuid = "22099e0c-2813-45b5-8ae4-f67a2074081b",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/Draws",
			eventType = 5,
			execute = "if eventArgs.entityContentID~=12694 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal model=Argus.getEntityModel(eventArgs.entityID)\nif not e or not e.pos or (model~=16753 and model~=16754) or math.abs(e.pos.z+162)>1 then return end\nlocal lanes=data.deceiverAndroids\nlocal now=Now()\nif not lanes or now>=lanes.finish then lanes={finish=now+20000};data.deceiverAndroids=lanes end\nlanes[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,real=model==16753}",
			name = "Initialize Androids - preview live and flickering lanes",
			uuid = "f856a0fb-2b72-fd7c-ae53-587a938aa606",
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
						actionLua = "local function run()\nlocal e=eventArgs\nlocal id=e.aoeID\nif id~=36372 and id~=36373 and id~=36365 and id~=36426 and id~=36366 and id~=38807 and id~=36367 and id~=38320 and id~=36370 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return end\nif e.friendly or e.duration<=0 then return end\nlocal now=Now()\nlocal ms=e.duration*1000\nif id==36372 or id==36373 then\n local lanes=data.deceiverAndroids\n if not lanes or now>=lanes.finish then lanes={finish=now+ms+300};data.deceiverAndroids=lanes end\n lanes.finish=now+ms+300\n lanes[e.entityID]={x=e.x,y=e.y,real=id==36372}\nelseif id==36365 or id==36426 then\n local turrets=data.deceiverTurrets\n if not turrets or now>=turrets.expires then turrets={expires=now+45000,lanes={}};data.deceiverTurrets=turrets end\n turrets.lanes[e.entityID]={x=e.x,y=e.y,z=e.z,h=e.heading,real=id==36365}\nelseif id==36367 then\n data.deceiverSurge=now+ms\nelse\n if not LevellingDungeons or not LevellingDungeons.settings.draws then return end\n local red=TensorCore.getStaticDrawer(0x603333FF,2)\n if id==36366 or id==38807 then\n  local drawer=id==38807 and TensorCore.getStaticDrawer(0x6033FF33,2) or red\n  drawer:addTimedRect(ms,e.x,e.y,e.z,40,10,e.heading,0,false,true)\n elseif id==36370 then red:addTimedCone(ms,e.x,e.y,e.z,30,math.pi/2,e.heading,0,false,true)\n else red:addTimedCircle(ms,e.x,e.y,e.z,5,0,false,true) end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"f8f4037d-ab64-41fc-aef8-88f7a8d6eee2",
								true,
							},
							
							{
								"d816777f-c42f-4de3-b8b5-819e3cde7983",
								true,
							},
						},
						name = "Deceiver - confirm lanes, turret layout and Surge",
						uuid = "fb7a34a8-af09-4990-bed6-27b16a2116f1",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return false end\nlocal ids={[36372]=true,[36373]=true,[36365]=true,[36426]=true,[36366]=true,[38807]=true,[36367]=true,[38320]=true,[36370]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Deceiver attacks",
						uuid = "d816777f-c42f-4de3-b8b5-819e3cde7983",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1208,
						name = "Map 1208",
						uuid = "f8f4037d-ab64-41fc-aef8-88f7a8d6eee2",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nif id~=36372 and id~=36373 and id~=36365 and id~=36426 and id~=36366 and id~=38807 and id~=36367 and id~=38320 and id~=36370 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return end\nif e.friendly or e.duration<=0 then return end\nlocal now=Now()\nlocal ms=e.duration*1000\nif id==36372 or id==36373 then\n local lanes=data.deceiverAndroids\n if not lanes or now>=lanes.finish then lanes={finish=now+ms+300};data.deceiverAndroids=lanes end\n lanes.finish=now+ms+300\n lanes[e.entityID]={x=e.x,y=e.y,real=id==36372}\nelseif id==36365 or id==36426 then\n local turrets=data.deceiverTurrets\n if not turrets or now>=turrets.expires then turrets={expires=now+45000,lanes={}};data.deceiverTurrets=turrets end\n turrets.lanes[e.entityID]={x=e.x,y=e.y,z=e.z,h=e.heading,real=id==36365}\nelseif id==36367 then\n data.deceiverSurge=now+ms\nelse\n if not LevellingDungeons or not LevellingDungeons.settings.draws then return end\n local red=TensorCore.getStaticDrawer(0x603333FF,2)\n if id==36366 or id==38807 then\n  local drawer=id==38807 and TensorCore.getStaticDrawer(0x6033FF33,2) or red\n  drawer:addTimedRect(ms,e.x,e.y,e.z,40,10,e.heading,0,false,true)\n elseif id==36370 then red:addTimedCone(ms,e.x,e.y,e.z,30,math.pi/2,e.heading,0,false,true)\n else red:addTimedCircle(ms,e.x,e.y,e.z,5,0,false,true) end\nend",
			name = "Deceiver - confirm lanes, turret layout and Surge",
			uuid = "7ce47f19-47aa-5585-bda3-6ed6e8ac7d23",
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
			displayPath = "Origenics/Deceiver/Draws",
			eventType = 12,
			execute = "local androids,turrets,impact=data.deceiverAndroids,data.deceiverTurrets,data.deceiverSurge\nif not androids and not (turrets and impact) then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return end\nif not p.alive or not p.incombat or not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal now=Now()\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_UI\nlocal green=TensorCore.getStaticDrawer(0x6033FF33,2)\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nif androids and now<androids.finish then\n for id,lane in pairs(androids) do\n  if id~='finish' then\n   local drawer=lane.real and red or green\n   drawer:addRect(lane.x,lane.y,-142,40,4,0,false,flags)\n  end\n end\nend\nif turrets and impact and now<impact+250 and now<turrets.expires then\n for _,lane in pairs(turrets.lanes) do\n  local x=lane.x+math.sin(lane.h)*10\n  local z=lane.z+math.cos(lane.h)*10\n  local drawer=lane.real and green or red\n  drawer:addRect(x,lane.y,z,20,10,lane.h,false,flags)\n end\nend",
			executeType = 2,
			name = "Deceiver - draw Android and Surge lanes",
			uuid = "f05bdad2-486c-de58-bd40-ede6bed73467",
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
						actionLua = "local function run()\nlocal id=eventArgs.spellID\nif id==36372 or id==36373 then data.deceiverAndroids=nil\nelseif id==36367 then data.deceiverTurrets=nil;data.deceiverSurge=nil end\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"37b61b62-367f-4a9d-a6bd-7a1033be97e2",
								true,
							},
							
							{
								"4c1b6370-d4cd-4af2-8355-70a80fa8a16d",
								true,
							},
						},
						name = "Deceiver - clear resolved lane draws",
						uuid = "b052af54-a9af-4471-aaab-e23aa99fe566",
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
						conditionLua = "local id=eventArgs.spellID\nif id==36372 or id==36373 then return data.deceiverAndroids~=nil end\nreturn id==36367 and not not (data.deceiverTurrets or data.deceiverSurge)",
						dequeueIfLuaFalse = true,
						name = "Deceiver draws to clear",
						uuid = "4c1b6370-d4cd-4af2-8355-70a80fa8a16d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1208,
						name = "Map 1208",
						uuid = "37b61b62-367f-4a9d-a6bd-7a1033be97e2",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/Draws",
			eventType = 2,
			execute = "local id=eventArgs.spellID\nif id==36372 or id==36373 then data.deceiverAndroids=nil\nelseif id==36367 then data.deceiverTurrets=nil;data.deceiverSurge=nil end",
			name = "Deceiver - clear resolved lane draws",
			uuid = "b2a24912-42cf-60d1-a0d6-13b45cfb79a9",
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
						actionLua = "local function run()\nlocal impact=data.deceiverSurge\nlocal owned=LevellingDeceiverArms\nif not impact and not owned then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=1208 or not p.alive or not p.incombat or not impact or now>impact+450 then\n if owned then _G[owned]=false;LevellingDeceiverArms=nil end\n data.deceiverSurge=nil\n return\nend\nif data.deceiverArmsAt==impact or impact-now>2600 or impact-now<450 then return end\nlocal magic = TensorCore.isCaster(p) or TensorCore.isHealer(p)\nlocal immunityAction = magic and 7559 or 7548\nlocal action=ActionList:Get(1,immunityAction)\nif not action or action.isoncd or TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160) then return end\nfor _,option in ipairs(TensorCore.API.TensorACR.getHotbarToggles() or {}) do\n if option.id==immunityAction and option.enabled~=false and type(option.var)=='string' then\n  if _G[option.var]~=true then _G[option.var]=true;LevellingDeceiverArms=option.var end\n  data.deceiverArmsAt=impact\n  return\n end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"0ccba971-88b7-47e8-8531-a3435b8fd5f7",
								true,
							},
						},
						name = "Surge - request Knockback immunity",
						uuid = "6594c2be-19d9-4455-8374-1d67f1c906f5",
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
						conditionLua = "return not not (data.deceiverSurge or LevellingDeceiverArms)",
						dequeueIfLuaFalse = true,
						name = "Surge state",
						uuid = "0ccba971-88b7-47e8-8531-a3435b8fd5f7",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/Draws",
			execute = "local impact=data.deceiverSurge\nlocal owned=LevellingDeceiverArms\nif not impact and not owned then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=1208 or not p.alive or not p.incombat or not impact or now>impact+450 then\n if owned then _G[owned]=false;LevellingDeceiverArms=nil end\n data.deceiverSurge=nil\n return\nend\nif data.deceiverArmsAt==impact or impact-now>2600 or impact-now<450 then return end\nlocal magic = TensorCore.isCaster(p) or TensorCore.isHealer(p)\nlocal immunityAction = magic and 7559 or 7548\nlocal action=ActionList:Get(1,immunityAction)\nif not action or action.isoncd or TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160) then return end\nfor _,option in ipairs(TensorCore.API.TensorACR.getHotbarToggles() or {}) do\n if option.id==immunityAction and option.enabled~=false and type(option.var)=='string' then\n  if _G[option.var]~=true then _G[option.var]=true;LevellingDeceiverArms=option.var end\n  data.deceiverArmsAt=impact\n  return\n end\nend",
			name = "Surge - request Knockback immunity",
			throttleTime = 100,
			uuid = "b1b348e1-e62e-c74d-a35d-04aefb15cf6c",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 12694\nlocal label = \"[Levelling Dungeons] Origenics boss Sentry G9\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 1208\nlocal state = LevellingDeceiverSentryDoT\n\n-- Restore the previous entry on leaving Origenics or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LevellingDeceiverSentryDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- recorded before the attempt so an unsupported ACR is not retried every update\n    LevellingDeceiverSentryDoT = { job = player.job }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LevellingDeceiverSentryDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"b6cf30f6-5879-cd29-a72c-d8aa1725a98e",
								true,
							},
						},
						uuid = "83fb8de3-d5c5-ff83-a46d-4566818bc751",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal eligible = player.localmapid == 1208\nlocal state = LevellingDeceiverSentryDoT\nif state then return not eligible or state.job ~= player.job end\nreturn eligible",
						dequeueIfLuaFalse = true,
						uuid = "b6cf30f6-5879-cd29-a72c-d8aa1725a98e",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Deceiver/Draws",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 12694\nlocal label = \"[Levelling Dungeons] Origenics boss Sentry G9\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 1208\nlocal state = LevellingDeceiverSentryDoT\n\n-- Restore the previous entry on leaving Origenics or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LevellingDeceiverSentryDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LevellingDeceiverSentryDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
			name = "Deceiver Sentry G9 - DoT blacklist",
			throttleTime = 500,
			uuid = "8e5f50e3-9ba9-033e-bfc6-12dda96a6df2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Origenics",
			name = "Ambrose the Undeparted",
			uuid = "018701eb-9b69-8440-ba20-9ede98cff5d8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Origenics/Ambrose the Undeparted",
			name = "AutoSim",
			uuid = "9ee57436-00bf-daf5-8266-82a94ae573d5",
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
						actionLua = "LevellingDungeons.boss(eventArgs,12695)\nself.used=true",
						conditions = 
						{
							
							{
								"caf78217-f932-02f0-aa5f-bb1f79da8857",
								true,
							},
							
							{
								"27ccad76-3268-40df-b437-aa883f698804",
								true,
							},
							
							{
								"c0d4d0af-1d06-ef2f-b799-f3656ba3cf80",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "55f1daea-d369-82b2-8c29-31ecea4caf3f",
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
						localmapid = 1208,
						name = "Duty 1208",
						uuid = "caf78217-f932-02f0-aa5f-bb1f79da8857",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 12695 and (eventArgs.spellID == 36436)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "c0d4d0af-1d06-ef2f-b799-f3656ba3cf80",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "27ccad76-3268-40df-b437-aa883f698804",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Ambrose the Undeparted/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "c2bf6606-0c0c-cf88-9627-253bd75ff64f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Origenics/Ambrose the Undeparted",
			name = "Draws",
			uuid = "e2ba676b-68ad-cd35-90a6-f61c91d977cb",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[39233]={[\"name\"]=\"OverwhelmingChargeSolo\",[\"kind\"]=\"Cone\",[\"v\"]={26.0,180.0}},[36429]={[\"name\"]=\"Electrolance\",[\"kind\"]=\"Circle\",[\"v\"]={22.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"62043c34-d4a1-2946-a395-0decbc34873d",
								true,
							},
							
							{
								"399ad5dd-b813-77bd-bce5-55664cb6f1e8",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "74293d77-7e99-f6f7-85ff-b9d89c4fbddd",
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
						localmapid = 1208,
						name = "Duty 1208",
						uuid = "62043c34-d4a1-2946-a395-0decbc34873d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 39233 or eventArgs.aoeID == 36429)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "399ad5dd-b813-77bd-bce5-55664cb6f1e8",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Ambrose the Undeparted/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "cb217726-3c6d-fabb-a9d6-021df5252eca",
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
						actionLua = "local function run()\nlocal e=eventArgs\nlocal id=e.aoeID\nif id~=36433 and id~=36434 and id~=39072 and id~=36428 and id~=36429 and id~=36438 and id~=39233 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 or e.friendly or e.duration<=0 then return end\nlocal now=Now()\nif id==36433 or id==36434 or id==39072 then\n local kb=data.origenicsExpulsion\n if not kb or now>kb.expires then kb={tiles={},expires=now+11000};data.origenicsExpulsion=kb end\n if id==39072 then\n  kb.cleave={x=e.x,y=e.y,z=e.z,h=e.heading,finish=now+e.duration*1000}\n else\n  local x,z=e.x<190 and 180 or 200,e.z<0 and -10 or 10\n  kb.tiles[e.entityID]={x=x,y=e.y,z=z,h=e.heading}\n  kb.impact=now+e.duration*1000\n end\n return\nend\nif not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal ms=e.duration*1000\nif id==36428 then red:addTimedRect(ms,e.x,e.y,e.z,70,13,e.heading,0,false,true)\nelseif id==39233 then red:addTimedCone(ms,e.x,e.y,e.z,26,math.pi,e.heading,0,false,true)\nelse red:addTimedCircle(ms,e.x,e.y,e.z,id==36429 and 22 or 5,0,false,true) end\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"cc7a5896-e527-4a2a-b9fa-cfea36c76bdf",
								true,
							},
							
							{
								"bd217950-cdfc-486a-9cc6-c93fcd2a57af",
								true,
							},
						},
						name = "Ambrose - capture knockback tiles and draw live attacks",
						uuid = "4e30340e-121d-4de3-aca8-e720ba019352",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 then return false end\nlocal ids={[36433]=true,[36434]=true,[39072]=true,[36428]=true,[36429]=true,[36438]=true,[39233]=true}\nreturn ids[eventArgs.aoeID]==true",
						dequeueIfLuaFalse = true,
						name = "Ambrose attacks",
						uuid = "bd217950-cdfc-486a-9cc6-c93fcd2a57af",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1208,
						name = "Map 1208",
						uuid = "cc7a5896-e527-4a2a-b9fa-cfea36c76bdf",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Ambrose the Undeparted/Draws",
			eventType = 18,
			execute = "local e=eventArgs\nlocal id=e.aoeID\nif id~=36433 and id~=36434 and id~=39072 and id~=36428 and id~=36429 and id~=36438 and id~=39233 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=1208 or e.friendly or e.duration<=0 then return end\nlocal now=Now()\nif id==36433 or id==36434 or id==39072 then\n local kb=data.origenicsExpulsion\n if not kb or now>kb.expires then kb={tiles={},expires=now+11000};data.origenicsExpulsion=kb end\n if id==39072 then\n  kb.cleave={x=e.x,y=e.y,z=e.z,h=e.heading,finish=now+e.duration*1000}\n else\n  local x,z=e.x<190 and 180 or 200,e.z<0 and -10 or 10\n  kb.tiles[e.entityID]={x=x,y=e.y,z=z,h=e.heading}\n  kb.impact=now+e.duration*1000\n end\n return\nend\nif not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nlocal ms=e.duration*1000\nif id==36428 then red:addTimedRect(ms,e.x,e.y,e.z,70,13,e.heading,0,false,true)\nelseif id==39233 then red:addTimedCone(ms,e.x,e.y,e.z,26,math.pi,e.heading,0,false,true)\nelse red:addTimedCircle(ms,e.x,e.y,e.z,id==36429 and 22 or 5,0,false,true) end",
			name = "Ambrose - capture knockback tiles and draw live attacks",
			uuid = "e4beed09-dcee-74e9-8f9a-3a1ee1944fa7",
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
			displayPath = "Origenics/Ambrose the Undeparted/Draws",
			eventType = 12,
			execute = "local kb=data.origenicsExpulsion\nif not kb then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=1208 or not p.alive or not p.incombat or now>kb.expires then data.origenicsExpulsion=nil;return end\nif not LevellingDungeons or not LevellingDungeons.settings.draws then return end\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_UI\nlocal cone=kb.cleave\nif kb.impact and now<kb.impact then\n local green=TensorCore.getStaticDrawer(0x6033FF33,2)\n for _,tile in pairs(kb.tiles) do\n  local x,z=tile.x+20*math.sin(tile.h),tile.z+20*math.cos(tile.h)\n  if not cone or (x-190)*math.sin(cone.h)+z*math.cos(cone.h)<=0 then\n   green:addRect(tile.x<190 and 182.5 or 197.5,tile.y,tile.z<0 and -9.75 or 9.75,19.5,15,0,false,flags)\n  end\n end\nelseif cone and now<cone.finish then\n local red=TensorCore.getStaticDrawer(0x603333FF,2)\n red:addCone(cone.x,cone.y,cone.z,26,math.pi,cone.h,false,flags)\nend",
			executeType = 2,
			name = "Extrasensory Expulsion - green launch tiles",
			uuid = "61571a2b-fac1-df38-8009-a3bb76bc0928",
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
						actionLua = "local function run()\nlocal kb=data.origenicsExpulsion\nlocal impact=kb and kb.impact\nlocal owned=LevellingAmbroseArms\nif not impact and not owned then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=1208 or not p.alive or not p.incombat or not impact or now>impact+450 then\n if owned then _G[owned]=false;LevellingAmbroseArms=nil end\n\n return\nend\nif data.ambroseArmsAt==impact or impact-now>2600 or impact-now<450 then return end\nlocal cone=kb.cleave\nif cone and (p.pos.x-190)*math.sin(cone.h)+p.pos.z*math.cos(cone.h)>-1 then return end\nlocal magic = TensorCore.isCaster(p) or TensorCore.isHealer(p)\nlocal immunityAction = magic and 7559 or 7548\nlocal action=ActionList:Get(1,immunityAction)\nif not action or action.isoncd or TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160) then return end\nfor _,option in ipairs(TensorCore.API.TensorACR.getHotbarToggles() or {}) do\n if option.id==immunityAction and option.enabled~=false and type(option.var)=='string' then\n  if _G[option.var]~=true then _G[option.var]=true;LevellingAmbroseArms=option.var end\n  data.ambroseArmsAt=impact\n  return\n end\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"1de069be-522d-465a-862d-3cc5c618ea1a",
								true,
							},
						},
						name = "Extrasensory Expulsion - Knockback immunity on the safe side",
						uuid = "3616e226-4fc0-4d45-b60d-1fc4b5668125",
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
						conditionLua = "return not not ((data.origenicsExpulsion and data.origenicsExpulsion.impact) or LevellingAmbroseArms)",
						dequeueIfLuaFalse = true,
						name = "Expulsion state",
						uuid = "1de069be-522d-465a-862d-3cc5c618ea1a",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Ambrose the Undeparted/Draws",
			execute = "local kb=data.origenicsExpulsion\nlocal impact=kb and kb.impact\nlocal owned=LevellingAmbroseArms\nif not impact and not owned then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=1208 or not p.alive or not p.incombat or not impact or now>impact+450 then\n if owned then _G[owned]=false;LevellingAmbroseArms=nil end\n\n return\nend\nif data.ambroseArmsAt==impact or impact-now>2600 or impact-now<450 then return end\nlocal cone=kb.cleave\nif cone and (p.pos.x-190)*math.sin(cone.h)+p.pos.z*math.cos(cone.h)>-1 then return end\nlocal magic = TensorCore.isCaster(p) or TensorCore.isHealer(p)\nlocal immunityAction = magic and 7559 or 7548\nlocal action=ActionList:Get(1,immunityAction)\nif not action or action.isoncd or TensorCore.hasBuff(p.id,1209) or TensorCore.hasBuff(p.id,160) then return end\nfor _,option in ipairs(TensorCore.API.TensorACR.getHotbarToggles() or {}) do\n if option.id==immunityAction and option.enabled~=false and type(option.var)=='string' then\n  if _G[option.var]~=true then _G[option.var]=true;LevellingAmbroseArms=option.var end\n  data.ambroseArmsAt=impact\n  return\n end\nend",
			name = "Extrasensory Expulsion - Knockback immunity on the safe side",
			throttleTime = 100,
			uuid = "ed198006-b618-6afa-a748-dd98e9a490ba",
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
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 12697\nlocal label = \"[Levelling Dungeons] Superfluity\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 1208\nlocal state = LevellingAmbroseSuperfluityDoT\n\n-- Restore the previous entry on leaving Origenics or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry and entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LevellingAmbroseSuperfluityDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    -- recorded before the attempt so an unsupported ACR is not retried every update\n    LevellingAmbroseSuperfluityDoT = { job = player.job }\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LevellingAmbroseSuperfluityDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"11b57df8-a1fc-eb23-90b4-0407615e7803",
								true,
							},
						},
						uuid = "a84b2f92-090e-c36c-a48e-f5d06c7496b0",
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
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then return false end\nlocal eligible = player.localmapid == 1208\nlocal state = LevellingAmbroseSuperfluityDoT\nif state then return not eligible or state.job ~= player.job end\nreturn eligible",
						dequeueIfLuaFalse = true,
						uuid = "11b57df8-a1fc-eb23-90b4-0407615e7803",
						version = 3,
					},
				},
			},
			displayPath = "Origenics/Ambrose the Undeparted/Draws",
			execute = "local player = TensorCore.mGetPlayer()\nif not player then self.used = true; return end\n\nlocal contentID = 12697\nlocal label = \"[Levelling Dungeons] Superfluity\"\nlocal api = TensorCore.API.TensorACR\nlocal eligible = player.localmapid == 1208\nlocal state = LevellingAmbroseSuperfluityDoT\n\n-- Restore the previous entry on leaving Origenics or changing jobs.\n-- Keep this state outside pull data so a wipe does not lose the original values.\nif state and (not eligible or state.job ~= player.job) then\n    local entry = state.entry\n    if entry.enabled and entry.allowIfTarget == false and entry.allowSmartDoT == false then\n        if state.created then\n            entry.enabled = false\n            if player.job == state.job and api.getBlacklistEntry(contentID) then\n                local current = api.addBlacklistEntry(contentID)\n                if current == entry and current.name == label then\n                    api.deleteBlacklistEntry(contentID)\n                end\n            end\n        else\n            entry.enabled = state.enabled\n            entry.allowIfTarget = state.allowIfTarget\n            entry.allowSmartDoT = state.allowSmartDoT\n        end\n    end\n    LevellingAmbroseSuperfluityDoT = nil\n    state = nil\nend\n\nif eligible and not state then\n    local supported, exists = pcall(api.getBlacklistEntry, contentID)\n    if supported then\n        local ok, entry = pcall(api.addBlacklistEntry, contentID, label)\n        if ok and entry then\n            LevellingAmbroseSuperfluityDoT = {\n                job = player.job, entry = entry, created = not exists,\n                enabled = entry.enabled, allowIfTarget = entry.allowIfTarget,\n                allowSmartDoT = entry.allowSmartDoT,\n            }\n            entry.enabled = true\n            entry.allowIfTarget = false\n            entry.allowSmartDoT = false\n        end\n    end\nend\nself.used = true",
			name = "Superfluity - DoT blacklist",
			throttleTime = 500,
			uuid = "fd981583-df0b-291a-a831-23a91b04544c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Ktisis Hyperboreia",
			uuid = "4317af70-cae7-3d1d-933b-f929bc65860b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia",
			name = "Lyssa",
			uuid = "015a486f-ff8d-4157-ab38-9ee6abbacbb3",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia/Lyssa",
			name = "AutoSim",
			uuid = "0cad55c9-762a-1be1-8ffb-e8326c391b2f",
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
						actionLua = "LevellingDungeons.boss(eventArgs,10396)\nself.used=true",
						conditions = 
						{
							
							{
								"da8b9320-bdca-d1f3-b3df-59f58221bf85",
								true,
							},
							
							{
								"895505e8-86b2-48b3-b2fe-dfbd25d1153d",
								true,
							},
							
							{
								"2db048ae-3584-168c-9508-97895bfe6e03",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "23fbfa4f-625d-6a04-915a-c77449c994c8",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "da8b9320-bdca-d1f3-b3df-59f58221bf85",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 10396 and (eventArgs.spellID == 25182)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "2db048ae-3584-168c-9508-97895bfe6e03",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "895505e8-86b2-48b3-b2fe-dfbd25d1153d",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Lyssa/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "9d3a7a4e-fa0b-cc66-b4a2-9be33935ef2e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia/Lyssa",
			name = "Draws",
			uuid = "7f50cc97-d927-04bb-bb16-64163bd50e96",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[25179]={[\"name\"]=\"IcePillar\",[\"kind\"]=\"Circle\",[\"v\"]={4.0}},[25375]={[\"name\"]=\"PillarPierce\",[\"kind\"]=\"Rect\",[\"v\"]={80.0,4.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"5fbc0012-bd50-898a-ac3b-3072f070efbc",
								true,
							},
							
							{
								"ab251861-d412-b245-ab46-fc5300ddabb8",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "c764a03d-7374-fc2c-b9dc-753b9dabf452",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "5fbc0012-bd50-898a-ac3b-3072f070efbc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 25179 or eventArgs.aoeID == 25375)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ab251861-d412-b245-ab46-fc5300ddabb8",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Lyssa/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "5497440a-7786-2c38-b8c3-1f130a0bc844",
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
						actionLua = "self.used=true\n-- directions in degrees by map effect (index, value); verified against four logged casts\nlocal dirs={[0]={[1]=0,[16]=60,[128]=120},[1]={[1]=300,[16]=180,[128]=240}}\nlocal deg=dirs[eventArgs.a1] and dirs[eventArgs.a1][eventArgs.a2]\nlocal p=TensorCore.mGetPlayer()\nif not deg or not p or not p.pos or math.abs(p.pos.x+144)>30 or math.abs(p.pos.z-49)>30 then return end\nlocal h=math.rad(deg)\nif h>math.pi then h=h-2*math.pi end\nlocal x,z=-144-math.sin(h)*12.5,49-math.cos(h)*12.5\ndata.lyssaSlices=(data.lyssaSlices or 0)+1\n-- first slice lands about 13 s after the effect, later ones about 16 s\nlocal ms=data.lyssaSlices==1 and 13200 or 16000\nTensorCore.getMoogleFlatDrawer():addTimedRect(ms,x,p.pos.y,z,50,50,h)\nTensorCore.getStaticDrawer(0xA000FFFF):addTimedCircle(ms,x,p.pos.y,z,2)",
						conditions = 
						{
							
							{
								"9f1a5093-2c67-e143-9dc6-2c9e7f1ff8c3",
								true,
							},
							
							{
								"bf1c6174-77a0-e7d1-9307-8e436b4b32df",
								true,
							},
						},
						name = "Draw cleave and landing spot",
						uuid = "fd6d8d5e-a6ea-c900-bce9-7ea7aeacc1e9",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "9f1a5093-2c67-e143-9dc6-2c9e7f1ff8c3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local i,v,w=eventArgs.a1,eventArgs.a2,eventArgs.a3\nreturn not not (LevellingDungeons and LevellingDungeons.settings.draws and (i==0 or i==1) and (v==1 or v==16 or v==128) and w==v*2)",
						dequeueIfLuaFalse = true,
						name = "Lyssa landing map effect",
						uuid = "bf1c6174-77a0-e7d1-9307-8e436b4b32df",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Lyssa/Draws",
			eventType = 14,
			name = "Punishing Slice - early landing and cleave",
			uuid = "16a635c2-7ccb-67c0-afd8-6543245ed0db",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia",
			name = "Ladon Lord",
			uuid = "c3b901ee-c0bd-f0d3-b412-ea31c311768f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia/Ladon Lord",
			name = "AutoSim",
			uuid = "2e45d06e-afa0-78ba-afec-83ba5c03fb0e",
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
						actionLua = "LevellingDungeons.boss(eventArgs,10398)\nself.used=true",
						conditions = 
						{
							
							{
								"8756b4cf-ba9d-73dd-9ca9-8649dd21abef",
								true,
							},
							
							{
								"f5012d3d-a0dd-46a1-acfb-3059f561be1d",
								true,
							},
							
							{
								"b840c2c7-5b11-b9e0-921e-e92335984720",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "24b9d04a-9443-f256-adc3-ce1cdb5382c7",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "8756b4cf-ba9d-73dd-9ca9-8649dd21abef",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 10398 and (eventArgs.spellID == 25743)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b840c2c7-5b11-b9e0-921e-e92335984720",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "f5012d3d-a0dd-46a1-acfb-3059f561be1d",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Ladon Lord/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "96870664-7ca0-5f66-95d1-c45c39d0a9c8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia/Ladon Lord",
			name = "Draws",
			uuid = "bfbbdcd9-3ede-84c0-91ed-658e3be09a68",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[25734]={[\"kind\"]=\"Cone\",[\"v\"]={40,120}},[25735]={[\"kind\"]=\"Cone\",[\"v\"]={40,120}},[25736]={[\"kind\"]=\"Cone\",[\"v\"]={40,120}}})\nself.used=true\n-- second wave: Ladon showed the head order after Inhale (data.ladonHeads)\nlocal e=eventArgs\nlocal rel={F=0,L=math.rad(120),R=-math.rad(120)}\nlocal kind=({[25734]='F',[25735]='L',[25736]='R'})[e.aoeID]\nlocal heads=data.ladonHeads\ndata.ladonHeads=nil\nif not heads or heads[1].kind~=kind or not heads[2] or Now()-heads[2].at>30000 then return end\nlocal ms=math.floor(e.startTime+e.duration*1000-Now())\nif ms<=0 then return end\nlocal h=e.heading-rel[kind]+rel[heads[2].kind]\nwhile h>math.pi do h=h-2*math.pi end\nwhile h<-math.pi do h=h+2*math.pi end\n-- yellow preview while the first breath casts, red once it is next\nTensorCore.getStaticDrawer(0x4000FFFF):addTimedCone(ms,e.x,e.y,e.z,40,math.rad(120),h)\nTensorCore.getMoogleFlatDrawer():addTimedCone(2200,e.x,e.y,e.z,40,math.rad(120),h,ms)",
						conditions = 
						{
							
							{
								"d6ec7f8a-794f-8204-9ab0-f442fd692f8a",
								true,
							},
							
							{
								"11d7fd42-9f06-c872-be67-6e6b09ca2a84",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "90ca6e81-d6a2-9628-b280-82173a10c8d6",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "d6ec7f8a-794f-8204-9ab0-f442fd692f8a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 25734 or eventArgs.aoeID == 25735 or eventArgs.aoeID == 25736)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "11d7fd42-9f06-c872-be67-6e6b09ca2a84",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Ladon Lord/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "4ce35e1f-406f-0839-aba0-3eb061dfee93",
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
						actionLua = "self.used=true\nlocal kind=({[2550]='F',[6015]='L',[8616]='R'})[eventArgs.newAnimID]\nlocal heads=data.ladonHeads\nif not heads or #heads>=2 or Now()-heads[1].at>20000 then heads={} data.ladonHeads=heads end\nheads[#heads+1]={kind=kind,at=Now()}",
						conditions = 
						{
							
							{
								"2321ada4-cfae-3247-905c-b2f933fc948c",
								true,
							},
							
							{
								"6f27d1ac-d83a-6c0a-8e5e-ebda785c5988",
								true,
							},
						},
						name = "Remember head",
						uuid = "8bc2d775-2f8c-4a77-8014-e70408a41bda",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "2321ada4-cfae-3247-905c-b2f933fc948c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs.newAnimID\nreturn eventArgs.entityContentID==10398 and (a==2550 or a==6015 or a==8616)",
						dequeueIfLuaFalse = true,
						name = "Ladon head lights up",
						uuid = "6f27d1ac-d83a-6c0a-8e5e-ebda785c5988",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Ladon Lord/Draws",
			eventType = 23,
			name = "Pyric Breath - record head order",
			uuid = "34d72a66-2bf2-fd4a-8b42-64d1c660847e",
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
						actionLua = "local bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[25734]='Pyric Breath',[25735]='Pyric Breath',[25736]='Pyric Breath',[25737]='Pyric Breath',[25738]='Pyric Breath',[25739]='Pyric Breath',[25741]='Intimidation'}) do\n bl[id]={label=label,source='Levelling Dungeons Reactions'}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1b556957-4850-84e3-ac48-c6279e96570e",
								true,
							},
							
							{
								"bfebf221-0392-aa1d-a214-faeb0e1ef166",
								true,
							},
						},
						name = "Apply Ladon blacklist",
						uuid = "8b910300-1505-4407-bc65-cc97f1022179",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "1b556957-4850-84e3-ac48-c6279e96570e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal bl=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[25734]='Pyric Breath',[25735]='Pyric Breath',[25736]='Pyric Breath',[25737]='Pyric Breath',[25738]='Pyric Breath',[25739]='Pyric Breath',[25741]='Intimidation'}) do\n local e=bl[id]\n if type(e)~='table' or e.label~=label or e.source~='Levelling Dungeons Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "bfebf221-0392-aa1d-a214-faeb0e1ef166",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Ladon Lord",
			name = "[Utility] Ladon Lord Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "289b1b21-b56d-c6c8-806c-f775c1efaad3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia",
			name = "Hermes",
			uuid = "b3bd11ae-c0d6-721b-8f6d-5be4c6a8c228",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia/Hermes",
			name = "AutoSim",
			uuid = "62d36248-99dd-71be-995e-7bb976e6cdc7",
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
						actionLua = "LevellingDungeons.boss(eventArgs,10399)\nself.used=true",
						conditions = 
						{
							
							{
								"3a1fa5d0-b486-b352-b88a-3796bdcf46a5",
								true,
							},
							
							{
								"67e7113b-2fd7-4555-965e-a8758ccc780c",
								true,
							},
							
							{
								"ac6be0cc-2d21-6e1a-85ba-271c3c00bc2b",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "fcb479e3-860a-9611-9380-e64e0daeff70",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "3a1fa5d0-b486-b352-b88a-3796bdcf46a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 10399 and (eventArgs.spellID == 25886)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ac6be0cc-2d21-6e1a-85ba-271c3c00bc2b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "67e7113b-2fd7-4555-965e-a8758ccc780c",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Hermes/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "bfc47458-20d1-37a5-befa-6cae4467257e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Ktisis Hyperboreia/Hermes",
			name = "Draws",
			uuid = "eddeb40e-d9e4-c42e-ba95-5752907550c7",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[25891]={[\"name\"]=\"CosmicKiss\",[\"kind\"]=\"Circle\",[\"v\"]={10.0}},[25889]={[\"name\"]=\"TrueAeroIV\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,10.0}},[27836]={[\"name\"]=\"TrueAeroIV1\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,10.0},[\"source\"]=\"BossMod AID geometry + native cast\"},[27837]={[\"name\"]=\"TrueAeroIV2\",[\"kind\"]=\"Rect\",[\"v\"]={50.0,10.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"d7ebe560-0207-f974-8ea1-f99671a16343",
								true,
							},
							
							{
								"598edbc9-7ced-989f-82fa-74740a5e134f",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "d5f1839b-47d3-1e30-9288-94cc973073dd",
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
						localmapid = 974,
						name = "Duty 974",
						uuid = "d7ebe560-0207-f974-8ea1-f99671a16343",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 25891 or eventArgs.aoeID == 25889 or eventArgs.aoeID == 27836 or eventArgs.aoeID == 27837)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "598edbc9-7ced-989f-82fa-74740a5e134f",
						version = 3,
					},
				},
			},
			displayPath = "Ktisis Hyperboreia/Hermes/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "7247c6b3-780b-d0c3-815f-3d736ac419ec",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Mt. Gulg",
			uuid = "8ebef20d-ba98-0381-b3e9-217667435cd4",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg",
			name = "Forgiven Cruelty",
			uuid = "138ee961-e44c-f920-ac5a-774a718964a4",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg/Forgiven Cruelty",
			name = "AutoSim",
			uuid = "e0711753-3653-bc6e-b7fb-540b28223bd6",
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
						actionLua = "LevellingDungeons.boss(eventArgs,8260)\nself.used=true",
						conditions = 
						{
							
							{
								"a5d5bf3d-0500-53f4-8a1f-dbb21238841a",
								true,
							},
							
							{
								"7ff3a3a4-8ab5-4705-b756-de5cf6d231e4",
								true,
							},
							
							{
								"a2e92942-2899-c4c7-b948-063af27d0d06",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "f64a9fbf-9541-e2bc-b9b3-7b97f814250e",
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
						localmapid = 822,
						name = "Duty 822",
						uuid = "a5d5bf3d-0500-53f4-8a1f-dbb21238841a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 8260 and (eventArgs.spellID == 15611)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "a2e92942-2899-c4c7-b948-063af27d0d06",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "7ff3a3a4-8ab5-4705-b756-de5cf6d231e4",
						version = 3,
					},
				},
			},
			displayPath = "Mt. Gulg/Forgiven Cruelty/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "dc945c19-929d-1d59-9ed7-8632682e79de",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg/Forgiven Cruelty",
			name = "Draws",
			uuid = "f891c415-05bd-f476-b964-3a4a7404cef6",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[16818]={[\"name\"]=\"LumenInfinitum\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,5.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"06c6e7e9-4516-fb59-8538-01e1e1f24fc5",
								true,
							},
							
							{
								"c9ae4fd0-fd2f-343e-969b-24bffde93e86",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "19d86a12-7374-a305-8a50-c368e2afbc66",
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
						localmapid = 822,
						name = "Duty 822",
						uuid = "06c6e7e9-4516-fb59-8538-01e1e1f24fc5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 16818)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "c9ae4fd0-fd2f-343e-969b-24bffde93e86",
						version = 3,
					},
				},
			},
			displayPath = "Mt. Gulg/Forgiven Cruelty/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "f637a33c-9780-0877-b17a-970a44390768",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg",
			name = "Forgiven Whimsy",
			uuid = "00365140-30f7-d05b-9e42-022598286c0c",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg/Forgiven Whimsy",
			name = "AutoSim",
			uuid = "3fecb518-175b-d6b5-a296-b21979deae07",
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
						actionLua = "LevellingDungeons.boss(eventArgs,8261)\nself.used=true",
						conditions = 
						{
							
							{
								"b6491136-2b6e-a401-b4d3-7850363c73de",
								true,
							},
							
							{
								"5d3e9db0-8941-49ab-be91-c5d6679a3912",
								true,
							},
							
							{
								"ba0b123c-12f0-8d69-9c83-f86455280597",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "de9b240b-9e03-0e32-a083-502e354555fd",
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
						localmapid = 822,
						name = "Duty 822",
						uuid = "b6491136-2b6e-a401-b4d3-7850363c73de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 8261 and (eventArgs.spellID == 15627)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ba0b123c-12f0-8d69-9c83-f86455280597",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5d3e9db0-8941-49ab-be91-c5d6679a3912",
						version = 3,
					},
				},
			},
			displayPath = "Mt. Gulg/Forgiven Whimsy/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "672664f5-b2c8-51c2-878d-1d79fd7e6308",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg/Forgiven Whimsy",
			name = "Draws",
			uuid = "d67acafe-347d-00e5-bb6d-7278ee4e4b20",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[15630]={[\"name\"]=\"PerfectContrition\",[\"kind\"]=\"Donut\",[\"v\"]={5.0,15.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"7247a228-6aa9-9c6e-aea4-8d457063f5be",
								true,
							},
							
							{
								"93fe08fc-ef15-09df-953d-be4b7bdee70c",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "60c0705e-4d77-98a6-8e58-e18b5698ff1a",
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
						localmapid = 822,
						name = "Duty 822",
						uuid = "7247a228-6aa9-9c6e-aea4-8d457063f5be",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 15630)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "93fe08fc-ef15-09df-953d-be4b7bdee70c",
						version = 3,
					},
				},
			},
			displayPath = "Mt. Gulg/Forgiven Whimsy/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "3f2c5b45-7990-1432-b29d-99f86fe0580e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg",
			name = "Forgiven Obscenity",
			uuid = "5ec6bc47-8f8d-2365-bd3a-f484fd26bcdb",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg/Forgiven Obscenity",
			name = "AutoSim",
			uuid = "4127156e-9cdd-1ca3-8115-1468d198cd31",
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
						actionLua = "LevellingDungeons.boss(eventArgs,8262)\nself.used=true",
						conditions = 
						{
							
							{
								"5a23c5fd-95c3-b4c1-84b4-f15a622942a4",
								true,
							},
							
							{
								"6fda9875-0379-4b3e-b651-31ef9c558ecd",
								true,
							},
							
							{
								"2e24b23b-4a74-e592-a48a-74d5f5a287a5",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "5d6b1643-06d9-fde2-a2d3-21aa4b574f19",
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
						localmapid = 822,
						name = "Duty 822",
						uuid = "5a23c5fd-95c3-b4c1-84b4-f15a622942a4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 8262 and (eventArgs.spellID == 15636)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "2e24b23b-4a74-e592-a48a-74d5f5a287a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6fda9875-0379-4b3e-b651-31ef9c558ecd",
						version = 3,
					},
				},
			},
			displayPath = "Mt. Gulg/Forgiven Obscenity/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "b967282e-b9e8-4692-b5cc-803292bda209",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Mt. Gulg/Forgiven Obscenity",
			name = "Draws",
			uuid = "762166ad-3de4-27c4-850f-adef4ba10145",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[15638]={[\"name\"]=\"DivineDiminuendo\",[\"kind\"]=\"Circle\",[\"v\"]={8.0}},[15640]={[\"name\"]=\"DivineDiminuendo1\",[\"kind\"]=\"Circle\",[\"v\"]={8.0}},[15649]={[\"name\"]=\"DivineDiminuendo4\",[\"kind\"]=\"Circle\",[\"v\"]={8.0}},[15642]={[\"name\"]=\"ConvictionMarcato\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,5.0}},[15648]={[\"name\"]=\"ConvictionMarcato3\",[\"kind\"]=\"Rect\",[\"v\"]={40.0,5.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"0ddeb1e7-0eef-3c1b-a951-c09b6edad173",
								true,
							},
							
							{
								"08abb00b-2574-f4e3-af56-dd7517629bf4",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "2a29e052-5ed7-7661-b9d4-c3baa2262226",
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
						localmapid = 822,
						name = "Duty 822",
						uuid = "0ddeb1e7-0eef-3c1b-a951-c09b6edad173",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 15638 or eventArgs.aoeID == 15640 or eventArgs.aoeID == 15649 or eventArgs.aoeID == 15642 or eventArgs.aoeID == 15648)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "08abb00b-2574-f4e3-af56-dd7517629bf4",
						version = 3,
					},
				},
			},
			displayPath = "Mt. Gulg/Forgiven Obscenity/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "ab2c59be-3a20-9349-8699-506fb2109421",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Dohn Mheg",
			uuid = "978bd0c8-f240-72af-90a1-76f78c739689",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg",
			name = "Aenc Thon, Lord of the Lingering Gaze",
			uuid = "7b7bcfac-4fe4-e5bd-8a45-4dd8b475d39a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lingering Gaze",
			name = "AutoSim",
			uuid = "68353e0a-94c9-dcf4-871a-87787941ba98",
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
						actionLua = "LevellingDungeons.boss(eventArgs,8141)\nself.used=true",
						conditions = 
						{
							
							{
								"21bebe66-ad47-b529-8b75-2eb27f759fe9",
								true,
							},
							
							{
								"3a25a4d0-a48c-061b-a02c-d8f1b7cae150",
								true,
							},
							
							{
								"d6ec9559-fae8-87b2-9469-787155be63af",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "332382f9-647a-4b30-94b0-49f57465e5df",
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
						localmapid = 821,
						name = "Duty 821",
						uuid = "21bebe66-ad47-b529-8b75-2eb27f759fe9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[821] ~= nil and eventArgs.entityContentID == 8141 and (eventArgs.spellID == 8857)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "d6ec9559-fae8-87b2-9469-787155be63af",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "3a25a4d0-a48c-061b-a02c-d8f1b7cae150",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lingering Gaze/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "eebc9365-11c4-ee55-9927-21a2682c7cea",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lingering Gaze",
			name = "Draws",
			uuid = "361ef779-a2d2-87f2-a3f0-3b1ebedd38ce",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[8893]={name=\"Hydrofall\",kind=\"Circle\",v={6}},[8852]={name=\"LaughingLeap\",kind=\"Circle\",v={4}}})\nself.used=true",
						conditions = 
						{
							
							{
								"f16835b4-8fee-9df1-abd8-1a3ed8ee4105",
								true,
							},
							
							{
								"56e4e582-dfa6-f084-b5c1-4d0c6ef1061d",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "e8743ea4-80a5-7443-9de7-7e14293f0615",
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
						localmapid = 821,
						name = "Duty 821",
						uuid = "f16835b4-8fee-9df1-abd8-1a3ed8ee4105",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 8893 or eventArgs.aoeID == 8852)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "56e4e582-dfa6-f084-b5c1-4d0c6ef1061d",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lingering Gaze/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "3bd0b63e-d361-3355-851a-2a84d171e004",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg",
			name = "Griaule",
			uuid = "04072b32-9abe-bb53-a175-e55711633559",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg/Griaule",
			name = "AutoSim",
			uuid = "bcda3f31-cc8c-1bab-b2ba-18cd95186041",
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
						actionLua = "LevellingDungeons.boss(eventArgs,8143)\nself.used=true",
						conditions = 
						{
							
							{
								"f14a4be2-20c7-3ba9-b166-ec957aca36bf",
								true,
							},
							
							{
								"4aa59f79-28b6-995e-95b8-67b15b7312f9",
								true,
							},
							
							{
								"c4f7bc4d-9feb-7e23-880d-19daf73fca38",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "c301732a-3c2b-74a5-b8b0-19643df78a80",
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
						localmapid = 821,
						name = "Duty 821",
						uuid = "f14a4be2-20c7-3ba9-b166-ec957aca36bf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[821] ~= nil and eventArgs.entityContentID == 8143 and (eventArgs.spellID == 8906)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "c4f7bc4d-9feb-7e23-880d-19daf73fca38",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "4aa59f79-28b6-995e-95b8-67b15b7312f9",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Griaule/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "ccd29cd4-2e3f-24ea-9275-d740e64d1b12",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal api=TensorCore.API.TensorACR\nlocal id,label=8145,'[Dungeon add] Painted Root'\nlocal s=DohnMhegRootDoT\nif s then\n    -- Duty left or job changed: restore only the entry this reaction owns.\n    local saved=s.saved\n    if saved then\n        local e=saved.entry\n        if e.enabled and e.allowIfTarget==false and e.allowSmartDoT==false then\n            if saved.created then\n                e.enabled=false\n                if p.job==s.job and api.getBlacklistEntry(id) then\n                    local current=api.addBlacklistEntry(id)\n                    if current==e and current.name==label then api.deleteBlacklistEntry(id) end\n                end\n            else\n                e.enabled=saved.enabled\n                e.allowIfTarget=saved.allowIfTarget\n                e.allowSmartDoT=saved.allowSmartDoT\n            end\n        end\n    end\n    DohnMhegRootDoT=nil\n    self.used=true\n    return\nend\n-- Recorded before the attempt so an unsupported ACR is not retried every update.\ns={job=p.job}\nDohnMhegRootDoT=s\nlocal supported,exists=pcall(api.getBlacklistEntry,id)\nif supported then\n    local ok,e=pcall(api.addBlacklistEntry,id,label)\n    if ok and e then\n        s.saved={entry=e,created=not exists,enabled=e.enabled,allowIfTarget=e.allowIfTarget,allowSmartDoT=e.allowSmartDoT}\n        e.enabled=true\n        e.allowIfTarget=false\n        e.allowSmartDoT=false\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"a40316ef-b200-98ae-9002-a853e0cfe1fc",
								true,
							},
						},
						name = "Apply or restore Painted Root blacklist",
						uuid = "e33c2241-0569-d36e-a310-3df4054a134a",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p then return false end\nlocal s=DohnMhegRootDoT\nlocal j=p.job\nlocal want=p.localmapid==821 and (j==23 or j==25 or j==34 or j==39)\nif s then return (not want) or s.job~=j end\nreturn want",
						dequeueIfLuaFalse = true,
						name = "Dohn Mheg on a DoT job, or owned cleanup",
						uuid = "a40316ef-b200-98ae-9002-a853e0cfe1fc",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Griaule/AutoSim",
			name = "Painted Root DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 1000,
			uuid = "5374eabb-b1fd-5180-bed4-f56a61ae7397",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg/Griaule",
			name = "Draws",
			uuid = "d0a317c0-5dfc-3058-b055-0df3a7cd49db",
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
						actionLua = "-- Swinge: BossMod 50+R, 60-degree cone; the log reports 53-54y including hitbox.\nLevellingDungeons.draw(eventArgs,{[8906]={name=\"Swinge\",kind=\"Cone\",v={eventArgs.aoeLength,60}}})\nself.used=true",
						conditions = 
						{
							
							{
								"320ed887-ef74-264a-9040-086b13ed62a3",
								true,
							},
							
							{
								"da2dbebf-a7af-55cc-9d22-103d11548acd",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "1ca96e55-3ecf-bc67-a6d8-dc47e59a6969",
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
						localmapid = 821,
						name = "Duty 821",
						uuid = "320ed887-ef74-264a-9040-086b13ed62a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 8906)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "da2dbebf-a7af-55cc-9d22-103d11548acd",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Griaule/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "f655de7a-cfef-2adb-8818-1eea21aa2b46",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg",
			name = "Aenc Thon, Lord of the Lengthsome Gait",
			uuid = "914e9902-f1d0-2226-920a-13d997eee4b0",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lengthsome Gait",
			name = "AutoSim",
			uuid = "6836e4ac-3eb0-f41e-ad42-cf0d78ff6374",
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
						actionLua = "LevellingDungeons.boss(eventArgs,8146)\nself.used=true",
						conditions = 
						{
							
							{
								"dd16edc4-91f2-a10f-ad98-26a0becab695",
								true,
							},
							
							{
								"42e717b9-5e07-e7d6-8e5d-3ef1e1ac7815",
								true,
							},
							
							{
								"60ff65e1-5c7e-5cf7-b180-896691c66406",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "91e936a1-a8f4-57d4-b93b-3e684ba133ca",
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
						localmapid = 821,
						name = "Duty 821",
						uuid = "dd16edc4-91f2-a10f-ad98-26a0becab695",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[821] ~= nil and eventArgs.entityContentID == 8146 and (eventArgs.spellID == 13732)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "60ff65e1-5c7e-5cf7-b180-896691c66406",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "42e717b9-5e07-e7d6-8e5d-3ef1e1ac7815",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lengthsome Gait/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "b1d12b5e-c3eb-247e-9263-bb9276967db3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lengthsome Gait",
			name = "Draws",
			uuid = "84757065-679a-3847-b225-1da2a9c85bac",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[13551]={name=\"ToadChoir\",kind=\"Cone\",v={19.5,150}},[13547]={name=\"CorrosiveBile\",kind=\"Cone\",v={eventArgs.aoeLength,120}},[13550]={name=\"BileBombardment\",kind=\"Circle\",v={8}}})\nself.used=true",
						conditions = 
						{
							
							{
								"dfe847fe-238d-c2b0-81ad-07b501157553",
								true,
							},
							
							{
								"7ba0484c-4ff3-9d21-8d60-c9eafa8898fd",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "2c13b47e-6318-867d-917a-b04a7b6201a5",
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
						localmapid = 821,
						name = "Duty 821",
						uuid = "dfe847fe-238d-c2b0-81ad-07b501157553",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 13551 or eventArgs.aoeID == 13547 or eventArgs.aoeID == 13550)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "7ba0484c-4ff3-9d21-8d60-c9eafa8898fd",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg/Aenc Thon, Lord of the Lengthsome Gait/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "23b23abf-879c-eee2-8583-6c8f4a636870",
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
						actionLua = "-- Added beside the shared helper so a helper version bump re-registers it.\n-- Anchors: first boss cast after engage; kill: 07-12-2026 pulls (821-1, 821-2).\nLevellingDungeons.definitions[821]={name=\"Dohn Mheg\",sync=73,bosses={\n    [8141]={name=\"Aenc Thon, Lord of the Lingering Gaze\",anchors={[8857]=7.14},kill=134.7,movement={},center={0,30},downtime={}},\n    [8143]={name=\"Griaule\",anchors={[8906]=13.53},kill=134.8,movement={},center={7.17,-339.12},downtime={}},\n    [8146]={name=\"Aenc Thon, Lord of the Lengthsome Gait\",anchors={[13732]=6.13},kill=187.4,movement={},center={-128.5,-244},downtime={}},\n},pools={}}\nself.used=true",
						conditions = 
						{
							
							{
								"d36ba975-a505-546a-a402-130488aa5fb5",
								true,
							},
						},
						name = "Register Dohn Mheg definitions",
						uuid = "3e36ac7a-b693-f45f-aeff-0477e38c6c00",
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
						conditionLua = "return LevellingDungeons~=nil and type(LevellingDungeons.definitions)=='table' and LevellingDungeons.definitions[821]==nil",
						dequeueIfLuaFalse = true,
						name = "Helpers ready, Dohn Mheg missing",
						uuid = "d36ba975-a505-546a-a402-130488aa5fb5",
						version = 3,
					},
				},
			},
			displayPath = "Dohn Mheg",
			name = "Register Dohn Mheg definitions",
			throttleTime = 1000,
			uuid = "a07bd4cb-fec4-b42a-a72e-f16415b93ca4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Aery",
			uuid = "8bd808eb-c163-0fe8-8b4c-0b378e6a91fd",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aery",
			name = "Rangda",
			uuid = "f3b85fb7-2b3c-cbcf-87eb-db4c71258daf",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aery/Rangda",
			name = "AutoSim",
			uuid = "e1398d2e-0bbd-3661-8aed-dddca6fcbe71",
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
						actionLua = "LevellingDungeons.boss(eventArgs,3452)\nself.used=true",
						conditions = 
						{
							
							{
								"73d8b02f-3369-be1c-a7e1-0d9af42ae466",
								true,
							},
							
							{
								"904332e6-34ea-4737-b31e-93e808d2134a",
								true,
							},
							
							{
								"aee51b92-351c-e6c3-8006-71dd9d8a11cf",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "f3433e10-fb77-c24a-b652-dfe73d87ade5",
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
						localmapid = 1065,
						name = "Duty 1065",
						uuid = "73d8b02f-3369-be1c-a7e1-0d9af42ae466",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 3452 and (eventArgs.spellID == 3889)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "aee51b92-351c-e6c3-8006-71dd9d8a11cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "904332e6-34ea-4737-b31e-93e808d2134a",
						version = 3,
					},
				},
			},
			displayPath = "The Aery/Rangda/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "99b550bd-a1ab-00d8-bd61-87e52f2f9e40",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aery/Rangda",
			name = "Draws",
			uuid = "cedc01d9-82b8-ce4f-ad25-5c66400b6679",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[3889]={[\"name\"]=\"ElectricCachexia\",[\"kind\"]=\"Donut\",[\"v\"]={7.0,60.0}},[3893]={[\"name\"]=\"LightningBolt\",[\"kind\"]=\"Circle\",[\"v\"]={3.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"8b7d94bd-d347-2c10-8649-6da6bef6086d",
								true,
							},
							
							{
								"cebb5c99-6e05-45db-92c5-0148f51201d4",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "8e15572d-31a5-92cf-b903-2b7f686e2dbc",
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
						localmapid = 1065,
						name = "Duty 1065",
						uuid = "8b7d94bd-d347-2c10-8649-6da6bef6086d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 3889 or eventArgs.aoeID == 3893)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "cebb5c99-6e05-45db-92c5-0148f51201d4",
						version = 3,
					},
				},
			},
			displayPath = "The Aery/Rangda/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "efe8353b-38c2-4968-8fab-0312c9d51b77",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aery",
			name = "Gyascutus",
			uuid = "62346145-5b85-ce9a-bfa5-b27f9dc6a7c6",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aery/Gyascutus",
			name = "AutoSim",
			uuid = "1927ec20-3c2d-1d29-a3f6-b94c2877aeff",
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
						actionLua = "LevellingDungeons.boss(eventArgs,3455)\nself.used=true",
						conditions = 
						{
							
							{
								"72c32ccc-1968-48ba-83b2-5c161bf9fe88",
								true,
							},
							
							{
								"5c27bcdb-551b-4775-a279-76ba3a33a3f7",
								true,
							},
							
							{
								"9b64b43e-409a-5034-acc1-5d6ae9948f33",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "2115c696-2a73-1360-bfcc-6845e5cc64c5",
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
						localmapid = 1065,
						name = "Duty 1065",
						uuid = "72c32ccc-1968-48ba-83b2-5c161bf9fe88",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 3455 and (eventArgs.spellID == 30191)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "9b64b43e-409a-5034-acc1-5d6ae9948f33",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5c27bcdb-551b-4775-a279-76ba3a33a3f7",
						version = 3,
					},
				},
			},
			displayPath = "The Aery/Gyascutus/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "4cabb608-71ec-1b1e-a90b-3c01a587cc68",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aery/Gyascutus",
			name = "Draws",
			uuid = "262c603e-b80a-c885-b5c4-cdef643b2414",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[30191]={[\"name\"]=\"ProximityPyre\",[\"kind\"]=\"Circle\",[\"v\"]={12.0}},[30190]={[\"name\"]=\"AshenOuroboros\",[\"kind\"]=\"Donut\",[\"v\"]={11.0,20.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"d2e59bff-9ae5-c9ea-8b59-b77647909f60",
								true,
							},
							
							{
								"16dc1c7a-14f9-d39e-aebc-5c23aa0345d1",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "c2e1a4a2-da92-b5ab-a3ee-05a661fc22ae",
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
						localmapid = 1065,
						name = "Duty 1065",
						uuid = "d2e59bff-9ae5-c9ea-8b59-b77647909f60",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 30191 or eventArgs.aoeID == 30190)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "16dc1c7a-14f9-d39e-aebc-5c23aa0345d1",
						version = 3,
					},
				},
			},
			displayPath = "The Aery/Gyascutus/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "19fd9b7d-9f30-35a4-b0e1-35508190c333",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aery",
			name = "Nidhogg",
			uuid = "2a465fe4-7b98-0e15-a551-a5fcf380d691",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aery/Nidhogg",
			name = "AutoSim",
			uuid = "516bea16-fb39-95c1-b8dc-616dfd49c0b3",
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
						actionLua = "LevellingDungeons.boss(eventArgs,3458)\nself.used=true",
						conditions = 
						{
							
							{
								"bc8418b0-b45b-1e4d-81bf-86ccbcf34321",
								true,
							},
							
							{
								"56455bd2-fc7e-494a-a82d-bbeb97759de6",
								true,
							},
							
							{
								"dd59c018-a797-0486-a4d7-d3aad41f7ce7",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "35f2e2dd-8f01-8604-a73b-39ea1642fda8",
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
						localmapid = 1065,
						name = "Duty 1065",
						uuid = "bc8418b0-b45b-1e4d-81bf-86ccbcf34321",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 3458 and (eventArgs.spellID == 30206)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "dd59c018-a797-0486-a4d7-d3aad41f7ce7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "56455bd2-fc7e-494a-a82d-bbeb97759de6",
						version = 3,
					},
				},
			},
			displayPath = "The Aery/Nidhogg/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "7b80a677-23bd-e18e-ad29-3ff7e6bdff8c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aery/Nidhogg",
			name = "Draws",
			uuid = "a8ea6b78-ab79-6f12-bf4b-3f31d5ddca72",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[30196]={[\"name\"]=\"HotTail\",[\"kind\"]=\"Rect\",[\"v\"]={68.0,8.0,68.0}},[30198]={[\"name\"]=\"Cauterize\",[\"kind\"]=\"Rect\",[\"v\"]={80.0,22.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"fce0a185-4700-207c-a2a9-b6827101d86c",
								true,
							},
							
							{
								"3b5a8381-c698-e2ce-a5ff-0f33d18f68af",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "cc96139d-e411-a6e6-9d02-230945d669e0",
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
						localmapid = 1065,
						name = "Duty 1065",
						uuid = "fce0a185-4700-207c-a2a9-b6827101d86c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 30196 or eventArgs.aoeID == 30198)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3b5a8381-c698-e2ce-a5ff-0f33d18f68af",
						version = 3,
					},
				},
			},
			displayPath = "The Aery/Nidhogg/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "9bde0399-74fc-a1e8-8588-7a83bcc26c1b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Copperbell Mines",
			uuid = "c6c22a46-a01b-8bc6-bb7d-b919fcb678cf",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines",
			name = "Kottos",
			uuid = "3b329453-6e5e-b508-b2a4-630502b6d616",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines/Kottos",
			name = "AutoSim",
			uuid = "7dda063c-d72e-5e87-b57e-0ddc3c866447",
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
						actionLua = "LevellingDungeons.boss(eventArgs,548)\nself.used=true",
						conditions = 
						{
							
							{
								"e8b5cd64-49d9-e84b-af71-31f8d529e85d",
								true,
							},
							
							{
								"280a691f-2389-40e0-a21d-639ab18a3e38",
								true,
							},
							
							{
								"028a6dfc-30f9-86c4-8797-a941b1157613",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "d8b50906-1890-eb4f-848f-55517f4358b9",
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
						localmapid = 1038,
						name = "Duty 1038",
						uuid = "e8b5cd64-49d9-e84b-af71-31f8d529e85d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 548 and (eventArgs.spellID == 28545)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "028a6dfc-30f9-86c4-8797-a941b1157613",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "280a691f-2389-40e0-a21d-639ab18a3e38",
						version = 3,
					},
				},
			},
			displayPath = "Copperbell Mines/Kottos/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "e43aa6ff-1032-d181-9a1f-4c4d49214f7a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines/Kottos",
			name = "Draws",
			uuid = "75b6b3f3-b028-9902-8ad7-b04a88ac70dd",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[28546]={[\"name\"]=\"ColossalSlam\",[\"kind\"]=\"Cone\",[\"v\"]={30.0,60.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"bd520c3f-46a0-c085-a1bd-96766741e470",
								true,
							},
							
							{
								"bb75ae5d-5f29-a9ea-aa91-889a0b2edff7",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "4f547b8a-2067-311b-be72-550b8660390e",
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
						localmapid = 1038,
						name = "Duty 1038",
						uuid = "bd520c3f-46a0-c085-a1bd-96766741e470",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 28546)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "bb75ae5d-5f29-a9ea-aa91-889a0b2edff7",
						version = 3,
					},
				},
			},
			displayPath = "Copperbell Mines/Kottos/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "6ec87cb0-8dab-2ca2-ba10-fdced0b68a2d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines",
			name = "Ichorous Ire",
			uuid = "ab48dabc-78f5-0dae-bdf1-a4c0eabe3cbe",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines/Ichorous Ire",
			name = "AutoSim",
			uuid = "438df8a0-cc90-6561-9839-c6e5d7f0c5b4",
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
						actionLua = "LevellingDungeons.boss(eventArgs,554)\nself.used=true",
						conditions = 
						{
							
							{
								"4a8a1843-c1b4-eccb-ba40-416c29399020",
								true,
							},
							
							{
								"10cfd66d-be8a-4a9e-b08b-03f11647a280",
								true,
							},
							
							{
								"3d38bf46-e83d-c601-9397-b9ec874c915f",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "7a168958-6681-313e-9753-d571c20a5b9f",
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
						localmapid = 1038,
						name = "Duty 1038",
						uuid = "4a8a1843-c1b4-eccb-ba40-416c29399020",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 554 and (eventArgs.spellID == 28462)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3d38bf46-e83d-c601-9397-b9ec874c915f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "10cfd66d-be8a-4a9e-b08b-03f11647a280",
						version = 3,
					},
				},
			},
			displayPath = "Copperbell Mines/Ichorous Ire/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "3ea2152c-7043-25ed-8988-ebf50ba660ee",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines/Ichorous Ire",
			name = "Draws",
			uuid = "1f6792d2-0ac8-996a-920e-ab16c24694ca",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[28465]={[\"name\"]=\"Burst\",[\"kind\"]=\"Circle\",[\"v\"]={8.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"c4bf9df0-db28-d9ae-8a7d-91d720d5c63c",
								true,
							},
							
							{
								"13245c76-3664-da7a-a32f-36463bf12a2c",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "fb708d25-610c-73e0-be1b-7d84a58dd12e",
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
						localmapid = 1038,
						name = "Duty 1038",
						uuid = "c4bf9df0-db28-d9ae-8a7d-91d720d5c63c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 28465)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "13245c76-3664-da7a-a32f-36463bf12a2c",
						version = 3,
					},
				},
			},
			displayPath = "Copperbell Mines/Ichorous Ire/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "543c0944-65f8-352e-b7bc-697f62d68b6c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines",
			name = "Gyges the Great",
			uuid = "6f2dc4ec-0d33-0921-80d6-7acd925fb390",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines/Gyges the Great",
			name = "AutoSim",
			uuid = "361f6723-75b2-af36-a836-a1b8110fcdca",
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
						actionLua = "LevellingDungeons.boss(eventArgs,101)\nself.used=true",
						conditions = 
						{
							
							{
								"83ab87b9-e68a-1748-98ff-83ce1041cf66",
								true,
							},
							
							{
								"b626ca1f-f4f9-44a8-b119-e0fc16ebdcae",
								true,
							},
							
							{
								"1af268ad-0799-c6c6-94e8-05250ac26ce5",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "fdc1b1c1-e82c-5941-8503-7879927f4c6f",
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
						localmapid = 1038,
						name = "Duty 1038",
						uuid = "83ab87b9-e68a-1748-98ff-83ce1041cf66",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 101 and (eventArgs.spellID == 28762)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "1af268ad-0799-c6c6-94e8-05250ac26ce5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "b626ca1f-f4f9-44a8-b119-e0fc16ebdcae",
						version = 3,
					},
				},
			},
			displayPath = "Copperbell Mines/Gyges the Great/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "1ba55fac-1b94-dae3-bdf2-9eaa15eb3bc0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Copperbell Mines/Gyges the Great",
			name = "Draws",
			uuid = "60d4d7b2-64e1-4b69-9a8f-a071ee7f0bd9",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[28762]={[\"name\"]=\"GiganticSwing\",[\"kind\"]=\"Donut\",[\"v\"]={4.0,40.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"54d693af-10f6-aa82-a5e5-ad4501a38347",
								true,
							},
							
							{
								"4af52ad8-64de-70e2-89c3-547c5da8094e",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "1919a4c4-8dc8-4272-8d38-278cfb433ddd",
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
						localmapid = 1038,
						name = "Duty 1038",
						uuid = "54d693af-10f6-aa82-a5e5-ad4501a38347",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 28762)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "4af52ad8-64de-70e2-89c3-547c5da8094e",
						version = 3,
					},
				},
			},
			displayPath = "Copperbell Mines/Gyges the Great/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "a1b3567a-a77c-ad94-a8bd-56e164c1f88d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Halatali",
			uuid = "7ff799f4-e38c-9fed-9639-57c50434ed93",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Halatali",
			name = "Firemane",
			uuid = "0f1fe283-2d95-decb-8dba-6440616d5566",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Halatali/Firemane",
			name = "AutoSim",
			uuid = "5b8fa2ac-637a-3eb3-8b71-758037c2373b",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1194)\nself.used=true",
						conditions = 
						{
							
							{
								"7b7edec6-2b4f-94bd-8a75-860ddda4d604",
								true,
							},
							
							{
								"b98f4da3-1d98-4cf5-9125-e0aa75b6497b",
								true,
							},
							
							{
								"b5e9e0c2-e49c-4d64-9600-27b3bb438482",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "92a6f931-046a-c849-b4a4-25eb86eebe65",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "7b7edec6-2b4f-94bd-8a75-860ddda4d604",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1194 and (eventArgs.spellID == 40592)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b5e9e0c2-e49c-4d64-9600-27b3bb438482",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "b98f4da3-1d98-4cf5-9125-e0aa75b6497b",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Firemane/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "69f0e2a3-0e5d-639d-929c-f33aa51e4679",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Halatali/Firemane",
			name = "Draws",
			uuid = "0de48651-9050-6c0e-a51f-af845da1871f",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[40592]={[\"name\"]=\"FireII\",[\"kind\"]=\"Circle\",[\"v\"]={5.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"287fee33-d8ea-7364-9efb-e2aa98d4e261",
								true,
							},
							
							{
								"ce8667d6-29d5-a027-ab8f-b1c1a4543b2b",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "62b16728-5f69-6141-91fb-b654c16d87a6",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "287fee33-d8ea-7364-9efb-e2aa98d4e261",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 40592)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ce8667d6-29d5-a027-ab8f-b1c1a4543b2b",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Firemane/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "0e8b7ebe-9cbf-c826-8812-b97cd76b8925",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Halatali",
			name = "Thunderclap Guivre",
			uuid = "24de2156-4996-7d4b-9702-7ac37eeae7df",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Halatali/Thunderclap Guivre",
			name = "AutoSim",
			uuid = "e9d66eed-1c18-1db4-97b9-76b260202d5e",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1196)\nself.used=true",
						conditions = 
						{
							
							{
								"ffdc807a-27ed-2a00-945d-7de702a77b09",
								true,
							},
							
							{
								"e0f7a7ac-3272-408e-8777-c028129ed10b",
								true,
							},
							
							{
								"5cf4ea47-7582-5ecd-9473-e21169b5f75c",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "e17f99a1-fa74-b11f-96ff-f25febb8c24a",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "ffdc807a-27ed-2a00-945d-7de702a77b09",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1196 and (eventArgs.spellID == 40595)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "5cf4ea47-7582-5ecd-9473-e21169b5f75c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e0f7a7ac-3272-408e-8777-c028129ed10b",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Thunderclap Guivre/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "f108a466-2628-8cca-977f-6fa706651850",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Halatali/Thunderclap Guivre",
			name = "Draws",
			uuid = "bee43ff0-cd3b-5d95-8905-b4a101ea9b98",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[40595]={[\"name\"]=\"Electrify\",[\"kind\"]=\"Circle\",[\"v\"]={6.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"b9ccdf66-f825-dccf-9381-54db52b25aa2",
								true,
							},
							
							{
								"3599b280-1ff7-3e04-acac-89c3987e6d66",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "5b02679d-52c7-e1da-99ff-46e6bffa4ec8",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "b9ccdf66-f825-dccf-9381-54db52b25aa2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 40595)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3599b280-1ff7-3e04-acac-89c3987e6d66",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Thunderclap Guivre/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "c0d8b8f8-cbc1-e0b6-b41e-2a81536f8baf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Halatali",
			name = "Tangata",
			uuid = "96b5e73a-6624-8a20-a673-98346348fce9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Halatali/Tangata",
			name = "AutoSim",
			uuid = "25b0021d-f3e5-2223-a526-7e6ea9ebaefc",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1197)\nself.used=true",
						conditions = 
						{
							
							{
								"17af95d7-6424-cd29-88e7-5cfd73543fe7",
								true,
							},
							
							{
								"d0a68fdb-e65d-4300-9cd6-782a2fc51f9c",
								true,
							},
							
							{
								"1303dff3-0313-138f-9dc2-f1d57feca5c7",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "23d3060c-6cd5-75b8-9e71-ccdbd102ea2d",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "17af95d7-6424-cd29-88e7-5cfd73543fe7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1197 and (eventArgs.spellID == 40602)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "1303dff3-0313-138f-9dc2-f1d57feca5c7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d0a68fdb-e65d-4300-9cd6-782a2fc51f9c",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Tangata/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "21a5d037-9c84-0a5f-b69d-59e21b444730",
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
						actionLua = "if data.tangataAddPick then Player:SetTarget(data.tangataAddPick) end\ndata.tangataAddPick=nil\nself.used=true",
						conditions = 
						{
							
							{
								"165bcf60-57d1-4cc8-8c40-744ae214a810",
								true,
							},
							
							{
								"4c732e26-d1a4-4408-9624-0782e2805cd6",
								true,
							},
						},
						name = "Target add",
						uuid = "cbe17eb8-813b-442b-b2a8-86cb4891228f",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "165bcf60-57d1-4cc8-8c40-744ae214a810",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat then return false end\nlocal L=LevellingDungeons\nif not (L and L.settings and L.settings.autoSim) then return false end\n-- Noxius (1195) before Damantus (1187)\nlocal rank={[1195]=2,[1187]=1}\nlocal cur=TensorCore.mGetTarget()\nlocal have=cur and cur.alive and cur.attackable and rank[cur.contentid] or 0\nlocal best,bestRank\nTensorCore.forEachEntity(\"alive,targetable,attackable\",function(id)\n local e=TensorCore.mGetEntity(id)\n local r=e and rank[e.contentid]\n if r and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=1600 and (not bestRank or r>bestRank) then best,bestRank=id,r end\nend)\nif best and bestRank>have then data.tangataAddPick=best return true end\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Higher-priority add alive",
						uuid = "4c732e26-d1a4-4408-9624-0782e2805cd6",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Tangata/AutoSim",
			name = "Switch to adds: Noxius > Damantus",
			throttleTime = 500,
			uuid = "3e254e99-2029-4942-ab23-138698933c8e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Halatali/Tangata",
			name = "Draws",
			uuid = "ab886857-c055-ce76-a779-4c1787ee8081",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[40599]={[\"name\"]=\"PlainPound\",[\"kind\"]=\"Circle\",[\"v\"]={10.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"72f2530f-e144-c1a2-a86c-5b728c37c03b",
								true,
							},
							
							{
								"e04313b0-6b17-0cd0-8e0d-b537100efc0c",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "631f6f2b-9074-8732-8ab7-3d3442a058f0",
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
						localmapid = 1245,
						name = "Duty 1245",
						uuid = "72f2530f-e144-c1a2-a86c-5b728c37c03b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 40599)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "e04313b0-6b17-0cd0-8e0d-b537100efc0c",
						version = 3,
					},
				},
			},
			displayPath = "Halatali/Tangata/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "fc342cc3-70ea-76ee-9a1e-5c72fe8a8875",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Thousand Maws of Toto-Rak",
			uuid = "0de753ed-d419-5759-9bb8-f45cc53e7456",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Thousand Maws of Toto-Rak",
			name = "Graffias",
			uuid = "83ff24da-4647-bd7a-92a7-1880aa77889f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Thousand Maws of Toto-Rak/Graffias",
			name = "AutoSim",
			uuid = "057d213a-edbc-0e14-a27d-7518c72bc9c6",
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
						actionLua = "LevellingDungeons.boss(eventArgs,444)\nself.used=true",
						conditions = 
						{
							
							{
								"e716c3b1-e08a-1d35-ab2a-347cdfadde12",
								true,
							},
							
							{
								"bf493c46-97f6-4bec-82ad-12a498b922af",
								true,
							},
							
							{
								"62989e7d-73b3-ddb2-b6a3-3005a067a26d",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "e8d28d9f-576b-25ae-951d-908d2b80374e",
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
						localmapid = 1039,
						name = "Duty 1039",
						uuid = "e716c3b1-e08a-1d35-ab2a-347cdfadde12",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 444 and (eventArgs.spellID == 701)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "62989e7d-73b3-ddb2-b6a3-3005a067a26d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "bf493c46-97f6-4bec-82ad-12a498b922af",
						version = 3,
					},
				},
			},
			displayPath = "The Thousand Maws of Toto-Rak/Graffias/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "d41f6a86-8497-2484-ae2b-4fa0248269d0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Thousand Maws of Toto-Rak/Graffias",
			name = "Draws",
			uuid = "c43351b1-8e60-cd58-9867-6ed14134bad4",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[701]={[\"name\"]=\"Silkscreen\",[\"kind\"]=\"Rect\",[\"v\"]={18.0,4.0}},[730]={[\"name\"]=\"PodBurst\",[\"kind\"]=\"Circle\",[\"v\"]={7.05}}})\nself.used=true",
						conditions = 
						{
							
							{
								"6f86bc0e-25ed-dd17-88e2-d0634a504c56",
								true,
							},
							
							{
								"686de75b-0dc3-c36d-a316-8b5a198d0023",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "14d701bb-920f-71a5-b230-190e3d0d492c",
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
						localmapid = 1039,
						name = "Duty 1039",
						uuid = "6f86bc0e-25ed-dd17-88e2-d0634a504c56",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 701 or eventArgs.aoeID == 730)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "686de75b-0dc3-c36d-a316-8b5a198d0023",
						version = 3,
					},
				},
			},
			displayPath = "The Thousand Maws of Toto-Rak/Graffias/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "6dfe7724-948b-e901-bdfd-f199ac122998",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Haukke Manor",
			uuid = "a46412f1-fc27-552c-ae19-6f537014c922",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor",
			name = "Manor Claviger",
			uuid = "890dca9e-9243-5427-970c-9a314688a088",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor/Manor Claviger",
			name = "Draws",
			uuid = "b55287ab-a9eb-d046-a00c-508f97ca6b3e",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[705]={[\"name\"]=\"DarkMist\",[\"kind\"]=\"Circle\",[\"v\"]={9.4}}})\nself.used=true",
						conditions = 
						{
							
							{
								"dbbe59fb-508c-218e-bf94-e995f74dbe5e",
								true,
							},
							
							{
								"9a2d96c5-4219-ee4b-a015-f3e289edc06d",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "9f666340-544d-7600-a037-5786ef4c5442",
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
						localmapid = 1040,
						name = "Duty 1040",
						uuid = "dbbe59fb-508c-218e-bf94-e995f74dbe5e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 705)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "9a2d96c5-4219-ee4b-a015-f3e289edc06d",
						version = 3,
					},
				},
			},
			displayPath = "Haukke Manor/Manor Claviger/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "eb4e2179-0f2b-1260-9e18-ade3d74bd7c1",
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
						actionLua = "-- Sweet Steel: uncast frontal cleave, BossMod AOEShapeCone(7.4, 45 deg half-angle)\nlocal e=data.clavigerId and TensorCore.mGetEntity(data.clavigerId)\nif e and e.alive and e.pos then TensorCore.getMoogleDrawer():addCone(e.pos.x,e.pos.y,e.pos.z,7.4,math.rad(90),e.pos.h) end\nself.used=true",
						conditions = 
						{
							
							{
								"2bbd05d9-32ad-4c12-ba86-3ad157b3d992",
								true,
							},
							
							{
								"30e038cb-d247-4e4a-bf92-229c4af79def",
								true,
							},
						},
						name = "Draw Sweet Steel cone",
						uuid = "87426e6f-1177-4187-98a1-7aaa35dfe4fc",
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
						localmapid = 1040,
						name = "Duty 1040",
						uuid = "2bbd05d9-32ad-4c12-ba86-3ad157b3d992",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local L=LevellingDungeons\nif not (L and L.settings and L.settings.draws) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.incombat then data.clavigerId=nil return false end\nlocal e=data.clavigerId and TensorCore.mGetEntity(data.clavigerId)\nif e and e.alive and e.contentid==423 then return true end\ndata.clavigerId=nil\n-- rescan at most once a second while Manor Claviger is not found\nif data.clavigerScanAt and Now()-data.clavigerScanAt<1000 then return false end\ndata.clavigerScanAt=Now()\nlocal list=TensorCore.getEntityGroupList(\"ContentID\",{contentid=423})\nif list then for _,x in pairs(list) do if x.alive then data.clavigerId=x.id return true end end end\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Manor Claviger alive in combat",
						uuid = "30e038cb-d247-4e4a-bf92-229c4af79def",
						version = 3,
					},
				},
			},
			displayPath = "Haukke Manor/Manor Claviger/Draws",
			eventType = 12,
			name = "Sweet Steel cleave",
			uuid = "740bb79b-6dd6-4850-98b0-3f0b5a3add55",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor",
			name = "Manor Steward",
			uuid = "b3cd0e05-3ffb-e7fd-9c85-347d3d4521e4",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor/Manor Steward",
			name = "Draws",
			uuid = "2e2a5761-a826-9549-81c2-39e8664d880d",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[860]={[\"name\"]=\"SoulDrain\",[\"kind\"]=\"Circle\",[\"v\"]={9.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"429f2eb4-69b1-14f8-a7b9-18dbbd620600",
								true,
							},
							
							{
								"9d855f40-79c4-bbe4-91c7-14390ac83735",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "bbe00e16-26c7-1d68-ac8f-e159a2366c6d",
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
						localmapid = 1040,
						name = "Duty 1040",
						uuid = "429f2eb4-69b1-14f8-a7b9-18dbbd620600",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 860)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "9d855f40-79c4-bbe4-91c7-14390ac83735",
						version = 3,
					},
				},
			},
			displayPath = "Haukke Manor/Manor Steward/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "9e6eda91-8efc-7419-b687-0b992e2e9ee1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor",
			name = "Lady Amandine",
			uuid = "badd9900-20b1-5c23-824b-55a6ce26a84a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor/Lady Amandine",
			name = "AutoSim",
			uuid = "c9407cc7-ebee-e9c8-bbe3-4ff86e2513d6",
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
						actionLua = "LevellingDungeons.boss(eventArgs,422)\nself.used=true",
						conditions = 
						{
							
							{
								"a4009857-a835-c7b4-9e73-030e54d21231",
								true,
							},
							
							{
								"e1b13b9e-6b0d-4b12-b050-de5371fb9cd9",
								true,
							},
							
							{
								"a39b8090-2be5-9f30-a97b-8ff6db5743b9",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "e99bd08f-9f6e-3cd7-a6cb-8963e4065a14",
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
						localmapid = 1040,
						name = "Duty 1040",
						uuid = "a4009857-a835-c7b4-9e73-030e54d21231",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 422 and (eventArgs.spellID == 28640)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "a39b8090-2be5-9f30-a97b-8ff6db5743b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "e1b13b9e-6b0d-4b12-b050-de5371fb9cd9",
						version = 3,
					},
				},
			},
			displayPath = "Haukke Manor/Lady Amandine/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "b2c22503-b53e-c262-af83-52c1670a9498",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Haukke Manor/Lady Amandine",
			name = "Draws",
			uuid = "604e44c1-858b-1d13-b0e5-99748d355933",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[28646]={[\"name\"]=\"DarkMist\",[\"kind\"]=\"Circle\",[\"v\"]={9.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"57697605-7435-2c76-85b6-7f4946bdbda0",
								true,
							},
							
							{
								"eb41e2b5-b3b2-3431-9f08-aa5e46db6a21",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "7bcbc272-3e11-d30b-9177-5da1e504c83b",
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
						localmapid = 1040,
						name = "Duty 1040",
						uuid = "57697605-7435-2c76-85b6-7f4946bdbda0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 28646)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "eb41e2b5-b3b2-3431-9f08-aa5e46db6a21",
						version = 3,
					},
				},
			},
			displayPath = "Haukke Manor/Lady Amandine/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "e6d185b1-a115-3341-bd6b-cefa1c835b23",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Brayflox's Longstop",
			uuid = "e3e04bc0-16da-498f-a062-97d9e53d5694",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Brayflox's Longstop",
			name = "Great Yellow Pelican",
			uuid = "600b0393-aba8-1a38-a7b2-c5e05f8f99e0",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Brayflox's Longstop/Great Yellow Pelican",
			name = "AutoSim",
			uuid = "52013723-0772-bb4d-a463-0c3faca2e912",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1280)\nself.used=true",
						conditions = 
						{
							
							{
								"022518b8-fbc7-0bbd-aafc-f6279c18994e",
								true,
							},
							
							{
								"8e0fdc3a-c17b-4c89-bb5b-fc4200edeced",
								true,
							},
							
							{
								"2eaf6e19-3372-ac4b-8c65-932b69b9445b",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "8b7a3f70-5fdd-f2da-ac97-bfd2d44f40cc",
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
						localmapid = 1041,
						name = "Duty 1041",
						uuid = "022518b8-fbc7-0bbd-aafc-f6279c18994e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1280 and (eventArgs.spellID == 506)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "2eaf6e19-3372-ac4b-8c65-932b69b9445b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "8e0fdc3a-c17b-4c89-bb5b-fc4200edeced",
						version = 3,
					},
				},
			},
			displayPath = "Brayflox's Longstop/Great Yellow Pelican/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "e44e0a7d-b941-2ff0-ba72-c873ee5b022f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Brayflox's Longstop/Great Yellow Pelican",
			name = "Draws",
			uuid = "1299452f-cfaf-842f-991d-73452405dec5",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[506]={[\"name\"]=\"NumbingBreath\",[\"kind\"]=\"Cone\",[\"v\"]={9.2,120.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"101884ee-ecf7-d422-b7cb-9073cab4a74d",
								true,
							},
							
							{
								"4da29ea2-97ee-3943-85e7-377aeed7835f",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "835702ab-5c7b-8409-9812-12068d238fa8",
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
						localmapid = 1041,
						name = "Duty 1041",
						uuid = "101884ee-ecf7-d422-b7cb-9073cab4a74d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 506)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "4da29ea2-97ee-3943-85e7-377aeed7835f",
						version = 3,
					},
				},
			},
			displayPath = "Brayflox's Longstop/Great Yellow Pelican/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "59dcdcec-c066-6c47-bf18-98c341e078de",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Brayflox's Longstop",
			name = "Aiatar",
			uuid = "706269c9-1db7-e74b-af14-8c1f6cad4345",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Brayflox's Longstop/Aiatar",
			name = "AutoSim",
			uuid = "1ddd4223-89f1-2370-999c-bea85cf082a8",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1279)\nself.used=true",
						conditions = 
						{
							
							{
								"0cf1e0ee-af53-07fc-8abd-a4b5915168fb",
								true,
							},
							
							{
								"b07cd33f-b367-4889-abc8-307eeb545cd4",
								true,
							},
							
							{
								"fe21c0de-7d10-0c05-850e-8ed8e8f0a858",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "f1c88845-0733-2edd-ac28-10b13c2260af",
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
						localmapid = 1041,
						name = "Duty 1041",
						uuid = "0cf1e0ee-af53-07fc-8abd-a4b5915168fb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1279 and (eventArgs.spellID == 28659)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "fe21c0de-7d10-0c05-850e-8ed8e8f0a858",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "b07cd33f-b367-4889-abc8-307eeb545cd4",
						version = 3,
					},
				},
			},
			displayPath = "Brayflox's Longstop/Aiatar/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "e28208dc-4fe3-fdaa-8c5f-f6bfb4eb6f44",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Brayflox's Longstop/Aiatar",
			name = "Draws",
			uuid = "cb5e61d0-33bc-1b5e-aa78-3b921f3c6754",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[28660]={[\"name\"]=\"DragonBreath\",[\"kind\"]=\"Rect\",[\"v\"]={30.0,8.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"e707c1ae-6b5f-4074-bc73-2767ab112279",
								true,
							},
							
							{
								"9c209d34-6fa3-83d9-adf6-ce48af01a26e",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "e7b5c746-cc8c-bb1a-a4a9-873f92cb05c4",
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
						localmapid = 1041,
						name = "Duty 1041",
						uuid = "e707c1ae-6b5f-4074-bc73-2767ab112279",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 28660)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "9c209d34-6fa3-83d9-adf6-ce48af01a26e",
						version = 3,
					},
				},
			},
			displayPath = "Brayflox's Longstop/Aiatar/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "f8cdd312-5d13-8af5-a960-e73c660c1b03",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Sunken Temple of Qarn",
			uuid = "62ff9bde-85dc-83fc-b529-05ab1d1ebcf2",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn",
			name = "Teratotaur",
			uuid = "ebd3c4b5-84ff-911e-ac9a-52a66c14dfbc",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn/Teratotaur",
			name = "AutoSim",
			uuid = "255d549f-af0c-593a-be93-31b10693775b",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1567)\nself.used=true",
						conditions = 
						{
							
							{
								"8fc8de5e-4d9c-854f-8c41-250fd87b65e8",
								true,
							},
							
							{
								"0b7af0ae-c639-4ca0-91a8-89beb804df1b",
								true,
							},
							
							{
								"efa755d8-1b9b-105d-94d1-da9f9f36e228",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "9e8129fb-a0ee-1fb6-b6d9-7794706e3d80",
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
						localmapid = 1267,
						name = "Duty 1267",
						uuid = "8fc8de5e-4d9c-854f-8c41-250fd87b65e8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1567 and (eventArgs.spellID == 42231)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "efa755d8-1b9b-105d-94d1-da9f9f36e228",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "0b7af0ae-c639-4ca0-91a8-89beb804df1b",
						version = 3,
					},
				},
			},
			displayPath = "The Sunken Temple of Qarn/Teratotaur/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "75b3e6e4-d1ff-6b87-bf1b-ae2c30ffa2bd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn/Teratotaur",
			name = "Draws",
			uuid = "f2098d31-f132-6d76-b137-83c7616cef00",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[42232]={[\"name\"]=\"Mow\",[\"kind\"]=\"Cone\",[\"v\"]={8.24,120.0}},[42233]={[\"name\"]=\"FrightfulRoar\",[\"kind\"]=\"Circle\",[\"v\"]={6.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"c3898ca4-8f98-8454-b87a-9a05f7acc47e",
								true,
							},
							
							{
								"5174674b-0414-4788-9852-e6ef645e124e",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "b6bafc9e-4445-7f23-b05d-d0c3222c9262",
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
						localmapid = 1267,
						name = "Duty 1267",
						uuid = "c3898ca4-8f98-8454-b87a-9a05f7acc47e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 42232 or eventArgs.aoeID == 42233)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "5174674b-0414-4788-9852-e6ef645e124e",
						version = 3,
					},
				},
			},
			displayPath = "The Sunken Temple of Qarn/Teratotaur/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "0561b741-8ba2-08a2-9c7a-66ac3be4baa9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn",
			name = "Temple Guardian",
			uuid = "8c380aa1-7f8c-4344-b63f-bb3bcf92db87",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn/Temple Guardian",
			name = "AutoSim",
			uuid = "adab3901-04d2-c28a-92b2-192bff0be72e",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1569)\nself.used=true",
						conditions = 
						{
							
							{
								"e1f676c2-5a3c-4b4b-bce8-18d957c5566b",
								true,
							},
							
							{
								"c61164a9-caaf-457d-8f47-e22c9b9aeba7",
								true,
							},
							
							{
								"6c7723f5-7ab0-a6a6-a99a-93f7fcf5c35a",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "979f3a0f-fb6d-983f-a416-602aca084218",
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
						localmapid = 1267,
						name = "Duty 1267",
						uuid = "e1f676c2-5a3c-4b4b-bce8-18d957c5566b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1569 and (eventArgs.spellID == 42234)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "6c7723f5-7ab0-a6a6-a99a-93f7fcf5c35a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c61164a9-caaf-457d-8f47-e22c9b9aeba7",
						version = 3,
					},
				},
			},
			displayPath = "The Sunken Temple of Qarn/Temple Guardian/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "ee95dcc7-1151-8cf3-bc73-b198de445ae5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn/Temple Guardian",
			name = "Draws",
			uuid = "dd9a26e1-235b-5ed5-8eaa-94feac5c5273",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[42234]={[\"name\"]=\"BoulderClap\",[\"kind\"]=\"Cone\",[\"v\"]={14.2,120.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"521770b6-05b7-b532-893a-e2dae0a63b0f",
								true,
							},
							
							{
								"97ceb2f8-580d-071a-bf49-d44ca92214c0",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "920574b4-1f63-de6e-a0c2-24498f2c167f",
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
						localmapid = 1267,
						name = "Duty 1267",
						uuid = "521770b6-05b7-b532-893a-e2dae0a63b0f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 42234)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "97ceb2f8-580d-071a-bf49-d44ca92214c0",
						version = 3,
					},
				},
			},
			displayPath = "The Sunken Temple of Qarn/Temple Guardian/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "2f438c1a-80ac-c17d-9362-b807f6d4cbd5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn",
			name = "Adjudicator",
			uuid = "ac5e2821-750c-3d83-b0d2-f19600754af1",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn/Adjudicator",
			name = "AutoSim",
			uuid = "d7a7b2ad-6ca7-6d83-b500-498aa4167b96",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1570)\nself.used=true",
						conditions = 
						{
							
							{
								"cb495e35-bd53-87d9-8b86-2645ff5830d0",
								true,
							},
							
							{
								"a2e1d981-feb4-4310-9094-52a0ad37b87b",
								true,
							},
							
							{
								"97cd85b3-f9b5-e060-9390-4c2563bbf819",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "810a0798-4094-6570-b0e9-f6e3640be643",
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
						localmapid = 1267,
						name = "Duty 1267",
						uuid = "cb495e35-bd53-87d9-8b86-2645ff5830d0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1570 and (eventArgs.spellID == 42245)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "97cd85b3-f9b5-e060-9390-4c2563bbf819",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a2e1d981-feb4-4310-9094-52a0ad37b87b",
						version = 3,
					},
				},
			},
			displayPath = "The Sunken Temple of Qarn/Adjudicator/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "7037a766-62c2-ee3d-b9c4-b75981599614",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Sunken Temple of Qarn/Adjudicator",
			name = "Draws",
			uuid = "be928628-f927-8a93-a949-f53d7237724d",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[42248]={[\"name\"]=\"DarkII\",[\"kind\"]=\"Cone\",[\"v\"]={40.0,120.0}},[42244]={[\"name\"]=\"VergeLine\",[\"kind\"]=\"Rect\",[\"v\"]={60.6,4.0}},[42241]={[\"name\"]=\"VergePulse\",[\"kind\"]=\"Rect\",[\"v\"]={60.6,4.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"9b2515ff-8838-d806-a50d-ecfabea7ec42",
								true,
							},
							
							{
								"6fd688ad-468c-e9b7-aa20-17e3bed799a8",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "21e271df-b800-42c8-a17e-729325661d17",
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
						localmapid = 1267,
						name = "Duty 1267",
						uuid = "9b2515ff-8838-d806-a50d-ecfabea7ec42",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 42248 or eventArgs.aoeID == 42244 or eventArgs.aoeID == 42241)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "6fd688ad-468c-e9b7-aa20-17e3bed799a8",
						version = 3,
					},
				},
			},
			displayPath = "The Sunken Temple of Qarn/Adjudicator/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "9b50a239-2050-4d4d-82a5-9865b053c566",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Stone Vigil",
			uuid = "9f70d53b-f056-b0e3-86c4-3fd21077e71b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil",
			name = "Chudo-Yudo",
			uuid = "23a8e8a5-3e50-ed73-b359-1d04d2e77fe8",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil/Chudo-Yudo",
			name = "AutoSim",
			uuid = "6379cf22-28fd-5272-9227-55b29c4e64be",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1677)\nself.used=true",
						conditions = 
						{
							
							{
								"856b2472-a87e-59e9-9bc6-87ebe9168bd1",
								true,
							},
							
							{
								"171c6ace-6d8b-4a60-ac25-4a365135c453",
								true,
							},
							
							{
								"49f268ff-9d45-1143-b3ba-432d2657483c",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "d8a0ec05-9b24-10ac-b252-afa9d6603f75",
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
						localmapid = 1042,
						name = "Duty 1042",
						uuid = "856b2472-a87e-59e9-9bc6-87ebe9168bd1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1677 and (eventArgs.spellID == 902)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "49f268ff-9d45-1143-b3ba-432d2657483c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "171c6ace-6d8b-4a60-ac25-4a365135c453",
						version = 3,
					},
				},
			},
			displayPath = "The Stone Vigil/Chudo-Yudo/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "85b53d39-c71e-58bc-857c-4f515d6411e3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil/Chudo-Yudo",
			name = "Draws",
			uuid = "11bd61de-66b2-c7d5-92f7-8dfc6b01ef8c",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[902]={[\"name\"]=\"LionsBreath\",[\"kind\"]=\"Cone\",[\"v\"]={10.25,120.0}},[903]={[\"name\"]=\"Swinge\",[\"kind\"]=\"Cone\",[\"v\"]={40.0,60.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"f3a4bfb7-3afc-1013-98a3-5a44fa2e4b89",
								true,
							},
							
							{
								"65bd1879-af23-930e-89aa-b101b8eb3f09",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "653184aa-138e-08cc-bdfa-4e5ff07f53b3",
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
						localmapid = 1042,
						name = "Duty 1042",
						uuid = "f3a4bfb7-3afc-1013-98a3-5a44fa2e4b89",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 902 or eventArgs.aoeID == 903)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "65bd1879-af23-930e-89aa-b101b8eb3f09",
						version = 3,
					},
				},
			},
			displayPath = "The Stone Vigil/Chudo-Yudo/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "58588a2a-770c-5f08-a096-d814a5065e38",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil",
			name = "Koshchei",
			uuid = "cb852801-9c21-d8d2-a190-e76eee97a374",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil/Koshchei",
			name = "AutoSim",
			uuid = "43129a9d-46d6-eefa-bb71-723dad7b616c",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1678)\nself.used=true",
						conditions = 
						{
							
							{
								"da88e4bb-a54a-4f64-8f33-3873770df372",
								true,
							},
							
							{
								"631e6410-6de2-49d0-924e-c5be250a71d4",
								true,
							},
							
							{
								"2081b52a-3115-9f41-b691-b7161f31b31f",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "4aff9312-20b8-30a3-9c14-3b221ae7e5fb",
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
						localmapid = 1042,
						name = "Duty 1042",
						uuid = "da88e4bb-a54a-4f64-8f33-3873770df372",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1678 and (eventArgs.spellID == 28732)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "2081b52a-3115-9f41-b691-b7161f31b31f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "631e6410-6de2-49d0-924e-c5be250a71d4",
						version = 3,
					},
				},
			},
			displayPath = "The Stone Vigil/Koshchei/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "a8111632-e220-78b8-9f78-a774c54dff28",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil",
			name = "Isgebind",
			uuid = "2c1df07b-87fc-a6f6-ad62-c6e7e9410697",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil/Isgebind",
			name = "AutoSim",
			uuid = "9e6578e4-2218-c6bd-82e6-b2747378792b",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1680)\nself.used=true",
						conditions = 
						{
							
							{
								"b642b9bf-f20d-bf7b-8996-b028a95f10ba",
								true,
							},
							
							{
								"521c26b6-72d9-44b2-a725-89131f97439f",
								true,
							},
							
							{
								"bc15a725-170f-27ed-a6b0-e298613f1e66",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "c180e0b8-b05f-3d53-862f-fddb34a4fd82",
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
						localmapid = 1042,
						name = "Duty 1042",
						uuid = "b642b9bf-f20d-bf7b-8996-b028a95f10ba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1680 and (eventArgs.spellID == 1025)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "bc15a725-170f-27ed-a6b0-e298613f1e66",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "521c26b6-72d9-44b2-a725-89131f97439f",
						version = 3,
					},
				},
			},
			displayPath = "The Stone Vigil/Isgebind/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "bd94e588-a655-8d3e-b443-c62da8a3589e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Stone Vigil/Isgebind",
			name = "Draws",
			uuid = "0b05e0f7-22e9-d7c1-a0c8-a6e83e332ba1",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[1026]={[\"name\"]=\"Cauterize\",[\"kind\"]=\"Rect\",[\"v\"]={48.0,20.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"b1520dc8-94f2-b444-8618-476176a57174",
								true,
							},
							
							{
								"38f15d2e-2468-2aa5-a260-0880a647784e",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "45c4f66b-81c0-fb2d-b3b9-3edea9afeb16",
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
						localmapid = 1042,
						name = "Duty 1042",
						uuid = "b1520dc8-94f2-b444-8618-476176a57174",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 1026)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "38f15d2e-2468-2aa5-a260-0880a647784e",
						version = 3,
					},
				},
			},
			displayPath = "The Stone Vigil/Isgebind/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "e7a3d276-062b-9ce2-8d53-084f2dde404a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Dzemael Darkhold",
			uuid = "8b49af1a-d6a3-e23a-9235-1782b205e3b3",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold",
			name = "All-seeing Eye",
			uuid = "04e16780-8b1d-5767-bf69-0790bdd6be97",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold/All-seeing Eye",
			name = "AutoSim",
			uuid = "f194fcd0-586c-d6f5-bb51-7b59f1840774",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1397)\nself.used=true",
						conditions = 
						{
							
							{
								"2da4f621-219c-1ed3-b14f-c018bb07c56d",
								true,
							},
							
							{
								"3e220f50-95e7-4f65-b46e-ecd07cda02d2",
								true,
							},
							
							{
								"ed2aeab7-3642-1518-bd2c-a4310e758aba",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "bdbe8066-fa52-fedc-9581-146f2eac6790",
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
						localmapid = 1330,
						name = "Duty 1330",
						uuid = "2da4f621-219c-1ed3-b14f-c018bb07c56d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1397 and (eventArgs.spellID == 45570)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ed2aeab7-3642-1518-bd2c-a4310e758aba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "3e220f50-95e7-4f65-b46e-ecd07cda02d2",
						version = 3,
					},
				},
			},
			displayPath = "Dzemael Darkhold/All-seeing Eye/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "854a61c7-0eaa-6b73-98fb-caf97ba50523",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold/All-seeing Eye",
			name = "Draws",
			uuid = "d3e3be27-0fe4-020c-826f-0180fda6dd84",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[45570]={[\"name\"]=\"BlusteringBlink\",[\"kind\"]=\"Rect\",[\"v\"]={55.0,10.0}}})\nself.used=true",
						conditions = 
						{
							
							{
								"4580ec6b-4762-b46c-9d4a-5fc970eb439a",
								true,
							},
							
							{
								"e8c0bf4e-e7b3-57bb-b9e5-ec8d1ed0bc1a",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "b1db637e-b14b-ce8f-8008-2e9e4521fd66",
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
						localmapid = 1330,
						name = "Duty 1330",
						uuid = "4580ec6b-4762-b46c-9d4a-5fc970eb439a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 45570)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "e8c0bf4e-e7b3-57bb-b9e5-ec8d1ed0bc1a",
						version = 3,
					},
				},
			},
			displayPath = "Dzemael Darkhold/All-seeing Eye/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "c5fac65a-8a26-fe9b-b844-b2b40884987a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold",
			name = "Taulurd",
			uuid = "0b07e660-883a-f5ef-b022-5c7f35b2fab1",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold/Taulurd",
			name = "AutoSim",
			uuid = "acc3d331-9b6a-5287-8f4d-4fcaeae171a6",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1415)\nself.used=true",
						conditions = 
						{
							
							{
								"99b46204-8d28-efb4-a1fa-2097b67943fd",
								true,
							},
							
							{
								"a7079197-f7fe-43da-a75b-29880e41e461",
								true,
							},
							
							{
								"fc039ae4-06c7-2c9c-8024-fcbcfca53eb7",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "7a4047af-8d04-f339-b0f0-8bd447391f07",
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
						localmapid = 1330,
						name = "Duty 1330",
						uuid = "99b46204-8d28-efb4-a1fa-2097b67943fd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1415 and (eventArgs.spellID == 45572)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "fc039ae4-06c7-2c9c-8024-fcbcfca53eb7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a7079197-f7fe-43da-a75b-29880e41e461",
						version = 3,
					},
				},
			},
			displayPath = "Dzemael Darkhold/Taulurd/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "afb1e87a-c25b-88d1-912d-eda3d26c55fa",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold/Taulurd",
			name = "Draws",
			uuid = "a8c62a4c-942f-77ae-ae39-9ad49b670462",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[45572]={[\"name\"]=\"ElbowDrop\",[\"kind\"]=\"Cone\",[\"v\"]={8.0,120.0}},[45575]={[\"name\"]=\"Firewater\",[\"kind\"]=\"Circle\",[\"v\"]={5.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"aaec1b79-e818-b813-8021-99d004226a06",
								true,
							},
							
							{
								"d3145fa3-0d9b-483d-8ac5-710b1930153f",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "074e3c31-a99d-ee94-ab1c-408afa23fc40",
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
						localmapid = 1330,
						name = "Duty 1330",
						uuid = "aaec1b79-e818-b813-8021-99d004226a06",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 45572 or eventArgs.aoeID == 45575)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "d3145fa3-0d9b-483d-8ac5-710b1930153f",
						version = 3,
					},
				},
			},
			displayPath = "Dzemael Darkhold/Taulurd/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "bd9204b5-b21d-a5e9-8648-fb9e847305da",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold",
			name = "Batraal",
			uuid = "274589d0-2128-e655-90f1-2fcf175fa249",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold/Batraal",
			name = "AutoSim",
			uuid = "d639f9b1-b2be-bde9-9d0b-cf7e50156b07",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1396)\nself.used=true",
						conditions = 
						{
							
							{
								"794cfaa6-9f25-674f-8f06-cd503143e104",
								true,
							},
							
							{
								"9cdc2aa3-08e3-4028-869f-7e01b168eb86",
								true,
							},
							
							{
								"2974a5d1-7f3f-e798-b2cf-f77570a76a3c",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "fdea342e-757a-bae0-aa13-3afbae7b7389",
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
						localmapid = 1330,
						name = "Duty 1330",
						uuid = "794cfaa6-9f25-674f-8f06-cd503143e104",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1396 and (eventArgs.spellID == 45579)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "2974a5d1-7f3f-e798-b2cf-f77570a76a3c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9cdc2aa3-08e3-4028-869f-7e01b168eb86",
						version = 3,
					},
				},
			},
			displayPath = "Dzemael Darkhold/Batraal/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "800d0985-a954-5827-bf0b-e60c7f705b9b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Dzemael Darkhold/Batraal",
			name = "Draws",
			uuid = "5d11e6a8-f666-07e6-b3cf-7d8516b283bd",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[45582]={[\"name\"]=\"Desolation\",[\"kind\"]=\"Rect\",[\"v\"]={60.0,6.0}},[45579]={[\"name\"]=\"GrimHalo\",[\"kind\"]=\"Circle\",[\"v\"]={12.0},[\"source\"]=\"BossMod AID geometry + native cast\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"5030dee6-63bb-e86b-bab9-cb870d81f26d",
								true,
							},
							
							{
								"715c8c22-a50e-eacc-8f6d-f014aca01a6a",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "0fd6403a-7557-bd01-bc45-e4f9ccd31c5f",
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
						localmapid = 1330,
						name = "Duty 1330",
						uuid = "5030dee6-63bb-e86b-bab9-cb870d81f26d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 45582 or eventArgs.aoeID == 45579)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "715c8c22-a50e-eacc-8f6d-f014aca01a6a",
						version = 3,
					},
				},
			},
			displayPath = "Dzemael Darkhold/Batraal/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "085e4edb-1631-bf5d-af7f-35ffe0d35a35",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Cutter's Cry",
			uuid = "91184063-7393-4f99-816a-a3ba0c168143",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Cutter's Cry",
			name = "Myrmidon Princess",
			uuid = "e9d4d289-6d2b-9772-b2d5-0fa7ca2b2886",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Cutter's Cry/Myrmidon Princess",
			name = "AutoSim",
			uuid = "e80d880c-35ff-1f9a-94a5-f73735805f52",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1585)\nself.used=true",
						conditions = 
						{
							
							{
								"f29b177d-a502-d315-a7b4-9dac79950b09",
								true,
							},
							
							{
								"ebce7261-7130-4de0-9754-afa6f31862af",
								true,
							},
							
							{
								"0c991e1b-2250-0a36-9d6a-bdb14e254d09",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "dbcc24b3-3ec3-3e87-ba07-bd322b2d7785",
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
						localmapid = 1303,
						name = "Duty 1303",
						uuid = "f29b177d-a502-d315-a7b4-9dac79950b09",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1585 and (eventArgs.spellID == 44226)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "0c991e1b-2250-0a36-9d6a-bdb14e254d09",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ebce7261-7130-4de0-9754-afa6f31862af",
						version = 3,
					},
				},
			},
			displayPath = "Cutter's Cry/Myrmidon Princess/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "5baa6e60-7578-7834-b3e3-2f77dcb791ec",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Cutter's Cry/Myrmidon Princess",
			name = "Draws",
			uuid = "5a96a1b5-6bd6-e582-97f6-14d46eb2688b",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[44227]={[\"kind\"]=\"Circle\",[\"v\"]={5},[\"name\"]=\"44227\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[44229]={[\"kind\"]=\"Cone\",[\"v\"]={9,90},[\"name\"]=\"44229\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"79bd7832-39ba-3488-9974-361a4bb365cf",
								true,
							},
							
							{
								"5d3b2125-f37d-0e0d-a045-5928a73ca67a",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "5a94418e-fca7-b2b5-bec5-3936a948c70a",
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
						localmapid = 1303,
						name = "Duty 1303",
						uuid = "79bd7832-39ba-3488-9974-361a4bb365cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 44227 or eventArgs.aoeID == 44229)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "5d3b2125-f37d-0e0d-a045-5928a73ca67a",
						version = 3,
					},
				},
			},
			displayPath = "Cutter's Cry/Myrmidon Princess/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "e12ff481-4f0a-8527-8a0b-f2f3c795f455",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Cutter's Cry",
			name = "Chimera",
			uuid = "7768b260-f1e6-01f1-96e6-7c475dad718f",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Cutter's Cry/Chimera",
			name = "AutoSim",
			uuid = "598e837c-4626-95e9-a249-b4222233ebd8",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1590)\nself.used=true",
						conditions = 
						{
							
							{
								"fe2c7d0a-b56b-df17-8361-24dcca59491a",
								true,
							},
							
							{
								"2e35a72f-7e50-4b30-b954-f26c026f81be",
								true,
							},
							
							{
								"08920ec0-3a7e-3948-b4af-b8e37ebf9a3d",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "b092ce4c-7166-071e-a8d0-51207f62bd86",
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
						localmapid = 1303,
						name = "Duty 1303",
						uuid = "fe2c7d0a-b56b-df17-8361-24dcca59491a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1590 and (eventArgs.spellID == 44243)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "08920ec0-3a7e-3948-b4af-b8e37ebf9a3d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "2e35a72f-7e50-4b30-b954-f26c026f81be",
						version = 3,
					},
				},
			},
			displayPath = "Cutter's Cry/Chimera/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "9963730b-4ebe-b642-a716-1d8890d1d0ce",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Cutter's Cry/Chimera",
			name = "Draws",
			uuid = "c20e7149-5253-31ea-94bf-258242d87ab1",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[44237]={[\"kind\"]=\"Circle\",[\"v\"]={9.7},[\"name\"]=\"44237\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[44238]={[\"kind\"]=\"Donut\",[\"v\"]={8,30},[\"name\"]=\"44238\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[44242]={[\"kind\"]=\"Cone\",[\"v\"]={9.7,120},[\"name\"]=\"44242\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[44243]={[\"kind\"]=\"Cone\",[\"v\"]={9.7,120},[\"name\"]=\"44243\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[44245]={[\"kind\"]=\"Circle\",[\"v\"]={5},[\"name\"]=\"44245\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"ed5fdd81-70ef-06b5-a47d-03b74ecafd90",
								true,
							},
							
							{
								"ce69d6c7-5bb5-1819-a7a1-877233fdddbc",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "5cadd12b-1b8c-45db-8241-8294d474ca82",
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
						localmapid = 1303,
						name = "Duty 1303",
						uuid = "ed5fdd81-70ef-06b5-a47d-03b74ecafd90",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 44237 or eventArgs.aoeID == 44238 or eventArgs.aoeID == 44242 or eventArgs.aoeID == 44243 or eventArgs.aoeID == 44245)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "ce69d6c7-5bb5-1819-a7a1-877233fdddbc",
						version = 3,
					},
				},
			},
			displayPath = "Cutter's Cry/Chimera/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "ceca10b1-df8d-5798-ac6f-46ebf28e1d09",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Aurum Vale",
			uuid = "abfcbc33-4733-3922-96a6-d9246cb1ab05",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale",
			name = "Locksmith",
			uuid = "cd7ed25b-8424-09e3-a61e-735c2b77a918",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale/Locksmith",
			name = "Draws",
			uuid = "82fc2a08-7b99-db18-b5fd-f7a832d10781",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[45741]={[\"kind\"]=\"Circle\",[\"v\"]={8},[\"name\"]=\"45741\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"129cfc09-f272-76ed-baf5-b245c9ecd9c7",
								true,
							},
							
							{
								"b348297d-cd1c-17e3-852a-1a2c1e6cd86b",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "50d66ea5-2d2c-d61d-a30b-b3f4d68328ac",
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
						localmapid = 1331,
						name = "Duty 1331",
						uuid = "129cfc09-f272-76ed-baf5-b245c9ecd9c7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 45741)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b348297d-cd1c-17e3-852a-1a2c1e6cd86b",
						version = 3,
					},
				},
			},
			displayPath = "The Aurum Vale/Locksmith/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "02c0942c-d6f2-adf7-b262-aa4f4726f625",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale/Locksmith",
			name = "AutoSim",
			uuid = "ae494268-635a-3612-bd1a-595385dfa5ac",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1534)\nself.used=true",
						conditions = 
						{
							
							{
								"ce82cac9-aaef-4db1-a31e-a76873ff10ac",
								true,
							},
							
							{
								"a877a655-d729-46dc-afc1-980edb45c3bf",
								true,
							},
							
							{
								"19bdc6b3-21a6-7841-bfe8-b5adb8191a85",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "70033ae4-3307-7cd8-9f04-6b919c68de98",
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
						localmapid = 1331,
						name = "Duty 1331",
						uuid = "ce82cac9-aaef-4db1-a31e-a76873ff10ac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1534 and (eventArgs.spellID == 45742)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "19bdc6b3-21a6-7841-bfe8-b5adb8191a85",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a877a655-d729-46dc-afc1-980edb45c3bf",
						version = 3,
					},
				},
			},
			displayPath = "The Aurum Vale/Locksmith/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "2689e2e7-85aa-adbf-8481-cfd640acdd5f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale",
			name = "Coincounter",
			uuid = "3a32c52b-12eb-7103-99db-18616b6f8b41",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale/Coincounter",
			name = "Draws",
			uuid = "714738ae-7f4f-4c61-a5fb-4bb0ef30d198",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[45743]={[\"kind\"]=\"Rect\",[\"v\"]={21,7},[\"name\"]=\"45743\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[45744]={[\"kind\"]=\"Cone\",[\"v\"]={10,120},[\"name\"]=\"45744\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[45745]={[\"kind\"]=\"Cone\",[\"v\"]={10,120},[\"name\"]=\"45745\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[45746]={[\"kind\"]=\"Circle\",[\"v\"]={12},[\"name\"]=\"45746\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"},[45747]={[\"kind\"]=\"DonutCone\",[\"v\"]={8,19,270},[\"name\"]=\"45747\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"9c1078c5-05da-6d67-93cc-2a51fc26ec67",
								true,
							},
							
							{
								"4f7fefb2-80a1-57b4-8fdc-a6979993dc10",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "26596c6a-5f2c-0726-b123-e3a9acf7b40f",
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
						localmapid = 1331,
						name = "Duty 1331",
						uuid = "9c1078c5-05da-6d67-93cc-2a51fc26ec67",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 45743 or eventArgs.aoeID == 45744 or eventArgs.aoeID == 45745 or eventArgs.aoeID == 45746 or eventArgs.aoeID == 45747)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "4f7fefb2-80a1-57b4-8fdc-a6979993dc10",
						version = 3,
					},
				},
			},
			displayPath = "The Aurum Vale/Coincounter/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "38817cc8-5354-f9ea-8615-ee6eab2835cb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale/Coincounter",
			name = "AutoSim",
			uuid = "21c57a0c-e56c-5f4f-995d-a65764e477ab",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1533)\nself.used=true",
						conditions = 
						{
							
							{
								"fd03a52b-b917-191b-9410-8a00fa909ba9",
								true,
							},
							
							{
								"23447300-6ba9-42ca-9709-0a29734860a7",
								true,
							},
							
							{
								"3238b03f-421e-559c-8249-c72d5e79b4de",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "c0747c31-fdcf-36e2-b191-548e58af1cbe",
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
						localmapid = 1331,
						name = "Duty 1331",
						uuid = "fd03a52b-b917-191b-9410-8a00fa909ba9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1533 and (eventArgs.spellID == 45745)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3238b03f-421e-559c-8249-c72d5e79b4de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "23447300-6ba9-42ca-9709-0a29734860a7",
						version = 3,
					},
				},
			},
			displayPath = "The Aurum Vale/Coincounter/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "4d90ad85-b11f-b650-bff1-856e31888e79",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale",
			name = "Miser's Mistress",
			uuid = "7018533b-c81f-de29-930a-02c43aec4bf4",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale/Miser's Mistress",
			name = "AutoSim",
			uuid = "a9662730-0525-b946-a516-4182ac539480",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1532)\nself.used=true",
						conditions = 
						{
							
							{
								"425f2ee0-1cd7-11a3-ace7-b5359ac2032c",
								true,
							},
							
							{
								"ca68a115-2364-4d1b-a0a0-f47b4777eac0",
								true,
							},
							
							{
								"3ba8bbd1-6ef0-d18c-b238-6d083aef03d4",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "9366fbdc-652c-c908-86d6-08581241e6b1",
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
						localmapid = 1331,
						name = "Duty 1331",
						uuid = "425f2ee0-1cd7-11a3-ace7-b5359ac2032c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 1532 and (eventArgs.spellID == 45997)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3ba8bbd1-6ef0-d18c-b238-6d083aef03d4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "ca68a115-2364-4d1b-a0a0-f47b4777eac0",
						version = 3,
					},
				},
			},
			displayPath = "The Aurum Vale/Miser's Mistress/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "6a03fd2b-8996-8701-b7e4-2f7978ce9be5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Aurum Vale/Miser's Mistress",
			name = "Draws",
			uuid = "dd6f5954-283d-e8ae-a5ba-5702ffb488ee",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[45996]={[\"kind\"]=\"Cone\",[\"v\"]={15.85,120},[\"name\"]=\"45996\",[\"source\"]=\"BossmodReborn matched reworked dungeon\"}})\nself.used=true",
						conditions = 
						{
							
							{
								"3076cdbd-e536-70d0-8580-ed3b731ce35b",
								true,
							},
							
							{
								"e5a7cedd-e878-7289-a7a1-dda79c04c0ea",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "85e1f906-6e7c-a021-80ae-618ad6026036",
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
						localmapid = 1331,
						name = "Duty 1331",
						uuid = "3076cdbd-e536-70d0-8580-ed3b731ce35b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 45996)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "e5a7cedd-e878-7289-a7a1-dda79c04c0ea",
						version = 3,
					},
				},
			},
			displayPath = "The Aurum Vale/Miser's Mistress/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "a272e10a-a0d6-120c-87de-5489eb71e93f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Tam-Tara Deepcroft",
			uuid = "da314856-9973-fc26-a3f2-3cbefadb7d59",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tam-Tara Deepcroft",
			name = "Galvanth the Dominator",
			uuid = "83c68736-efff-12e6-b5fb-c20b276bc759",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tam-Tara Deepcroft/Galvanth the Dominator",
			name = "AutoSim",
			uuid = "5328580f-80b2-9c7e-9589-9d44eac97005",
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
						actionLua = "LevellingDungeons.boss(eventArgs,73)\nself.used=true",
						conditions = 
						{
							
							{
								"b04334e1-da12-090e-9ff1-d5ad8ed990ed",
								true,
							},
							
							{
								"cdde83ed-e102-4521-86e9-412cbc58c297",
								true,
							},
							
							{
								"b204ea7a-4a69-6331-a996-112f48b3b95e",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "6e4da1e7-ea5a-2466-89fb-7f9841954bd6",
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
						localmapid = 1037,
						name = "Duty 1037",
						uuid = "b04334e1-da12-090e-9ff1-d5ad8ed990ed",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[1037] ~= nil and eventArgs.entityContentID == 73 and eventArgs.spellID == 971",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b204ea7a-4a69-6331-a996-112f48b3b95e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "cdde83ed-e102-4521-86e9-412cbc58c297",
						version = 3,
					},
				},
			},
			displayPath = "The Tam-Tara Deepcroft/Galvanth the Dominator/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "9da2efff-fb8c-23aa-81f0-c6456f83e3e1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tam-Tara Deepcroft/Galvanth the Dominator",
			name = "Draws",
			uuid = "be999b26-d766-6178-a47b-0887a43de67c",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[987]={kind='Circle',v={9.95}}})\nself.used=true",
						conditions = 
						{
							
							{
								"afa544ba-cbb3-0b0c-952f-1c460fdcafe5",
								true,
							},
							
							{
								"d843c942-0af2-d34c-a17a-42efa42e946e",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "3a3d4bc3-4744-e0b3-8a43-45e70071b79b",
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
						localmapid = 1037,
						name = "Duty 1037",
						uuid = "afa544ba-cbb3-0b0c-952f-1c460fdcafe5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and eventArgs.aoeID == 987",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "d843c942-0af2-d34c-a17a-42efa42e946e",
						version = 3,
					},
				},
			},
			displayPath = "The Tam-Tara Deepcroft/Galvanth the Dominator/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "37c35437-88e4-9844-b8c8-19d13fb6f111",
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
						actionLua = "AnyoneCore.addTimedWorldTextOnEnt(3500,\"Kill imp\",eventArgs.entityID,0xFF66FF66,true,1.2,1.5)\nself.used=true",
						conditions = 
						{
							
							{
								"a2a1fecf-b13a-836e-9603-c9faff362d42",
								true,
							},
							
							{
								"6a8e133e-2986-0408-9880-f838fae48e3a",
								true,
							},
						},
						name = "Mark spawned imps",
						uuid = "7de65865-09e9-fe4f-b796-926c46d1b5f5",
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
						localmapid = 1037,
						name = "Duty 1037",
						uuid = "a2a1fecf-b13a-836e-9603-c9faff362d42",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and AnyoneCore ~= nil and AnyoneCore.addTimedWorldTextOnEnt ~= nil and eventArgs.entityContentID == 456 and eventArgs.isTargetable == true",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "6a8e133e-2986-0408-9880-f838fae48e3a",
						version = 3,
					},
				},
			},
			displayPath = "The Tam-Tara Deepcroft/Galvanth the Dominator/Draws",
			eventType = 26,
			name = "Mark spawned imps",
			uuid = "b1c250ac-bbfd-8371-a639-8d149d93f93f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tam-Tara Deepcroft",
			name = "Void Soulcounter",
			uuid = "c3a10143-33e0-50ed-bb98-cef0dd00d59c",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tam-Tara Deepcroft/Void Soulcounter",
			name = "Draws",
			uuid = "893003ec-ac7c-d2e4-b223-9cdef2411092",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[912]={kind='Cone',v={7,90}}})\nself.used=true",
						conditions = 
						{
							
							{
								"18f73405-680e-4a32-a97a-a89bbe6f13f8",
								true,
							},
							
							{
								"4c069750-a53a-2138-8859-f848fb15ee17",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "c08e7c57-43ca-7362-be5d-eafa5a39c69d",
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
						localmapid = 1037,
						name = "Duty 1037",
						uuid = "18f73405-680e-4a32-a97a-a89bbe6f13f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and eventArgs.aoeID == 912",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "4c069750-a53a-2138-8859-f848fb15ee17",
						version = 3,
					},
				},
			},
			displayPath = "The Tam-Tara Deepcroft/Void Soulcounter/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "e3b884db-1cda-9cfc-9514-49d1b3c8fd00",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Tower of Babil",
			uuid = "c845ab72-89ce-1870-836d-12eb7f15ac41",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil",
			name = "Barnabas",
			uuid = "1b41ccfb-6acd-8101-a172-0c74f2ddb9cf",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil/Barnabas",
			name = "AutoSim",
			uuid = "6041f32b-5e1e-4e01-aa71-c7232372a2a7",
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
						actionLua = "LevellingDungeons.boss(eventArgs, 10279)\nself.used = true",
						conditions = 
						{
							
							{
								"1d7fe9a8-8cbe-442e-83d6-bb60761b62d3",
								true,
							},
							
							{
								"72db484c-f0c5-4515-b71f-dfa9ae9633db",
								true,
							},
							
							{
								"1d842762-778d-b24c-a944-378f22600330",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "d6f5cba8-a669-acfe-8b78-8b7286564457",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "1d7fe9a8-8cbe-442e-83d6-bb60761b62d3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 10279 and (eventArgs.spellID == 25159 or eventArgs.spellID == 25322)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "1d842762-778d-b24c-a944-378f22600330",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "72db484c-f0c5-4515-b71f-dfa9ae9633db",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Barnabas/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "f4768331-b569-21eb-ba56-b9a29e2d76a5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil/Barnabas",
			name = "Draws",
			uuid = "5c6275ed-2468-d4f2-b794-47f888786999",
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
						actionLua = "LevellingDungeons.draw(eventArgs, {[25159]={[\"kind\"]=\"Rect\",[\"v\"]={40,6}},[25322]={[\"kind\"]=\"Rect\",[\"v\"]={40,6}},[25327]={[\"kind\"]=\"Rect\",[\"v\"]={40,6}},[25329]={[\"kind\"]=\"Circle\",[\"v\"]={8}},[25323]={[\"kind\"]=\"Circle\",[\"v\"]={8}},[25330]={[\"kind\"]=\"Circle\",[\"v\"]={8}}})\nself.used = true",
						conditions = 
						{
							
							{
								"039936d3-cd0b-56d1-bdc5-d8d8d925bc85",
								true,
							},
							
							{
								"77276e0e-f799-614c-8e98-666950a760c9",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "7293daf5-978c-2b2c-8ac7-27f4bd2b1963",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "039936d3-cd0b-56d1-bdc5-d8d8d925bc85",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 25159 or eventArgs.aoeID == 25322 or eventArgs.aoeID == 25327 or eventArgs.aoeID == 25329 or eventArgs.aoeID == 25323 or eventArgs.aoeID == 25330)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "77276e0e-f799-614c-8e98-666950a760c9",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Barnabas/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "39cb8978-7f7c-fd4e-8f77-4c4784314b50",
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
						actionLua = "local state = LevellingDungeons.state()\nstate.babilPole = eventArgs.markerID\nstate.babilPoleAt = Now()\nself.used = true",
						conditions = 
						{
							
							{
								"92c1ece7-8187-2c61-9e44-d701ac6e870b",
								true,
							},
							
							{
								"b04ff055-c48a-d2ae-81a0-60f58a17d0a1",
								true,
							},
						},
						name = "Read personal polarity",
						uuid = "5744ba79-7dff-0768-a02e-38f82af00a6f",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "92c1ece7-8187-2c61-9e44-d701ac6e870b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not LevellingDungeons or not LevellingDungeons.settings.draws then return false end\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and eventArgs.entityID == p.id and (eventArgs.markerID == 162 or eventArgs.markerID == 163)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b04ff055-c48a-d2ae-81a0-60f58a17d0a1",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Barnabas/Draws",
			eventType = 4,
			name = "Read personal polarity",
			uuid = "0a73dc54-c3c8-ff42-abe1-3dccab3c3b6f",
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
						actionLua = "local e = eventArgs\nlocal state = LevellingDungeons.state()\nlocal plus = e.spellID == 25326 or e.spellID == 25328\nstate.babilMagnet = { pole = plus and 162 or 163, line = e.spellID == 25157 or e.spellID == 25326,\n    started = Now(), boss = e.entityID }\nself.used = true",
						conditions = 
						{
							
							{
								"b41feb0f-f1db-6073-ac7b-b04a71f2b9e2",
								true,
							},
							
							{
								"0c0a8790-1769-2e08-9f10-c808f5103853",
								true,
							},
						},
						name = "Read Dynamic Pound or Scrapline",
						uuid = "1bfd68e3-8c4a-246a-8828-92595b21ef3c",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "b41feb0f-f1db-6073-ac7b-b04a71f2b9e2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not LevellingDungeons or not LevellingDungeons.settings.draws then return false end\nlocal e = eventArgs\nreturn e.entityContentID == 10279 and (e.spellID == 25157 or e.spellID == 25326 or e.spellID == 25158 or e.spellID == 25328)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "0c0a8790-1769-2e08-9f10-c808f5103853",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Barnabas/Draws",
			eventType = 3,
			name = "Read Dynamic Pound or Scrapline",
			uuid = "e9db94c7-c982-2ecd-a8c3-8afdaf7b7814",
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
						actionLua = "local e = eventArgs\nlocal state = LevellingDungeons.state()\nstate.babilRelease = { x=e.x, y=e.y, z=e.z, heading=e.heading, started=Now(),\n    line=e.aoeID==25327, finish=e.startTime+e.duration*1000 }\nself.used = true",
						conditions = 
						{
							
							{
								"6ae322f2-9ea3-a5d0-a937-4756faffd821",
								true,
							},
							
							{
								"929263ca-98e4-e601-895d-66c2e43b08d4",
								true,
							},
						},
						name = "Read magnetic hazard origin",
						uuid = "95dac05b-7257-53ed-b484-aa6bc7876128",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "6ae322f2-9ea3-a5d0-a937-4756faffd821",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not LevellingDungeons or not LevellingDungeons.settings.draws then return false end\nreturn eventArgs.contentID == 10279 and (eventArgs.aoeID == 25327 or eventArgs.aoeID == 25329)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "929263ca-98e4-e601-895d-66c2e43b08d4",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Barnabas/Draws",
			eventType = 18,
			name = "Read magnetic hazard origin",
			uuid = "5ff219e2-4042-7250-8734-0277ea8621dc",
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
						actionLua = "local state, p = LevellingDungeons.state()\nlocal m, e = state.babilMagnet, state.babilRelease\nlocal repel = state.babilPole == m.pole\nlocal finish = math.min(m.started+8000,e.finish)\n-- Same charge pushes you out, so stand close; opposite charge pulls you in, so stand out.\n-- One label on the player until the magnet resolves.\nif not m.labelled and AnyoneCore and AnyoneCore.addTimedWorldTextOnEnt then\n    m.labelled = true\n    local left = finish-Now()\n    if left > 0 then\n        AnyoneCore.addTimedWorldTextOnEnt(left, repel and 'CLOSE' or 'OUT', p.id, 0xFF33FF33, true, 1.5, 2.5)\n    end\nend\nlocal x, z\nif m.line then\n    -- Keep the landing inside the arena and outside the six-yalm lane.\n    local nx, nz = math.cos(e.heading), -math.sin(e.heading)\n    local side = ((p.pos.x-e.x)*nx + (p.pos.z-e.z)*nz) >= 0 and 1 or -1\n    local offset = (repel and 4.5 or 13.2) * side\n    x, z = e.x + math.sin(e.heading)*19 + nx*offset, e.z + math.cos(e.heading)*19 + nz*offset\nelse\n    local dx, dz = p.pos.x-e.x, p.pos.z-e.z\n    local length = math.sqrt(dx*dx + dz*dz)\n    if length < 0.1 then dx, dz, length = 0, 1, 1 end\n    local radius = repel and 6 or 14\n    x, z = e.x + dx/length*radius, e.z + dz/length*radius\nend\nlocal ms = math.min(260,finish-Now())\nlocal destination = {x=x,y=p.pos.y,z=z}\nif ms > 0 then\n    local drawer = TensorCore.getStaticDrawer(0x9033FF33,2)\n    drawer:addTimedCircle(ms,x,p.pos.y,z,0.9,0,false,true)\n    local distance = TensorCore.getDistance2d(p.pos,destination)\n    if distance > 0.9 then\n        local tip = math.min(1.2,distance*0.4)\n        drawer:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,destination),distance-tip,0.45,tip,1,0,false)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"d4cb3131-c269-01d7-a900-625628324bf5",
								true,
							},
							
							{
								"abb677f6-1b7c-2b8c-9d5e-ccb81b49e4e3",
								true,
							},
						},
						name = "Guide personal polarity positioning",
						uuid = "e86d2d56-d31b-8066-b094-b00a33d68765",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "d4cb3131-c269-01d7-a900-625628324bf5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not LevellingDungeons or not LevellingDungeons.settings.draws then return false end\nlocal s = data.levelling_dungeons\nlocal p = TensorCore.mGetPlayer()\nif not s or s.map ~= 969 or not p or not p.incombat or not p.alive then return false end\nlocal m, e = s.babilMagnet, s.babilRelease\nreturn m ~= nil and e ~= nil and s.babilPoleAt ~= nil and m.line == e.line\n    and math.abs(s.babilPoleAt-m.started)<1500 and math.abs(e.started-m.started)<1500\n    and Now() < math.min(m.started+8000,e.finish)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "abb677f6-1b7c-2b8c-9d5e-ccb81b49e4e3",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Barnabas/Draws",
			name = "Guide personal polarity positioning",
			throttleTime = 250,
			uuid = "4db0d720-1aab-d2c2-9f28-2fa8bd78875d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil",
			name = "Lugae",
			uuid = "23ef159b-247a-ee9d-a631-701753d46af6",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil/Lugae",
			name = "AutoSim",
			uuid = "255579a8-81d7-bb21-9ed2-c8f8e3d94cea",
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
						actionLua = "LevellingDungeons.boss(eventArgs, 10282)\nself.used = true",
						conditions = 
						{
							
							{
								"ca1462f5-34ad-233f-bc6f-c50fab40b8c9",
								true,
							},
							
							{
								"1f3ed1e9-9b77-4e1e-882f-c2a46e54ec23",
								true,
							},
							
							{
								"462d9790-9efe-f5a1-8adb-8f38b7684059",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "08e991d4-a658-b262-8197-2aabdf3b265c",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "ca1462f5-34ad-233f-bc6f-c50fab40b8c9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 10282 and (eventArgs.spellID == 25338)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "462d9790-9efe-f5a1-8adb-8f38b7684059",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1f3ed1e9-9b77-4e1e-882f-c2a46e54ec23",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Lugae/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "120f9d2f-2b04-5293-a2de-dd1f3445614b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil/Lugae",
			name = "Draws",
			uuid = "1b3ffac5-3b5d-4e8d-b5d4-95e6478a9fbb",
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
						actionLua = "LevellingDungeons.draw(eventArgs, {[25332]={[\"kind\"]=\"Rect\",[\"v\"]={40,8}},[25335]={[\"kind\"]=\"Circle\",[\"v\"]={6}},[25340]={[\"kind\"]=\"Rect\",[\"v\"]={50,6}}})\nself.used = true",
						conditions = 
						{
							
							{
								"b8cd48b3-0c2d-1602-b46a-19cebffedd5c",
								true,
							},
							
							{
								"b9977412-9c32-19e7-9b87-d72e505fca09",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "a93887ce-64de-a583-b1ee-e619ad2104a7",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "b8cd48b3-0c2d-1602-b46a-19cebffedd5c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 25332 or eventArgs.aoeID == 25335 or eventArgs.aoeID == 25340)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b9977412-9c32-19e7-9b87-d72e505fca09",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Lugae/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "5c906d6c-53ce-4880-9de6-79598f79586f",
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
						actionLua = "local p = TensorCore.mGetPlayer()\nlocal water = eventArgs.spellID == 25333\nlocal status = water and 2671 or 2504\nif not TensorCore.hasBuff(p.id,status) then\n    local pos = {x=water and 213 or 229,y=1,z=306}\n    local ms = math.min(10000,eventArgs.channelTimeMax*1000+2300)\n    local drawer = TensorCore.getStaticDrawer(0x9033FF33,2)\n    drawer:addTimedCircle(ms,pos.x,pos.y,pos.z,2,0,false,true)\n    local distance = TensorCore.getDistance2d(p.pos,pos)\n    if distance > 2 then\n        drawer:addTimedArrow(ms,p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,pos),distance-1,0.45,1,1,0,false)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"15374ff0-903c-58e2-90ea-d8a9f4a0204d",
								true,
							},
							
							{
								"3af71229-5913-44f1-89e2-6063e8fcf0a7",
								true,
							},
						},
						name = "Guide Lugae transformation pad",
						uuid = "f04917ac-87e8-9372-8ee9-d868b1ddb1f5",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "15374ff0-903c-58e2-90ea-d8a9f4a0204d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not LevellingDungeons or not LevellingDungeons.settings.draws then return false end\nreturn eventArgs.entityContentID == 10282 and (eventArgs.spellID == 25333 or eventArgs.spellID == 25331)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3af71229-5913-44f1-89e2-6063e8fcf0a7",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Lugae/Draws",
			eventType = 3,
			name = "Guide Lugae transformation pad",
			uuid = "977b2346-789a-71b9-807c-91f1b87419c2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil",
			name = "Anima",
			uuid = "ed80dd38-9815-490f-9f44-05ad4ac15a20",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil/Anima",
			name = "AutoSim",
			uuid = "27c62031-442d-fbea-ba04-5125589941bd",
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
						actionLua = "LevellingDungeons.boss(eventArgs, 10285)\nself.used = true",
						conditions = 
						{
							
							{
								"fa686840-b1fa-2e97-8e6e-f0f4dd6047af",
								true,
							},
							
							{
								"d254c99f-7c0c-40a8-adde-ec6c62d37bc9",
								true,
							},
							
							{
								"3f47530e-4715-1845-802c-8b776e9fc43f",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "dd2628a1-639e-0006-863f-fbda8edd67e8",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "fa686840-b1fa-2e97-8e6e-f0f4dd6047af",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and eventArgs.entityContentID == 10285 and (eventArgs.spellID == 25342)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3f47530e-4715-1845-802c-8b776e9fc43f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "d254c99f-7c0c-40a8-adde-ec6c62d37bc9",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Anima/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "6e5a0a7c-262d-346b-8099-31d0cdfba7ba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "The Tower of Babil/Anima",
			name = "Draws",
			uuid = "df098c9e-9269-7952-ab55-533f178f7b1a",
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
						actionLua = "local L=LevellingDungeons\nlocal e=eventArgs\n-- Erupting Pain is a 6y circle on each targeted player: follow that player until it resolves.\nif e.aoeID==25352 and e.targetAttach and e.targetAttach~=0 then\n    if L.settings.draws and not e.friendly then\n        local ms=e.startTime+e.duration*1000-Now()\n        if ms>0 and ms<=30000 then\n            local id=TensorCore.getStaticDrawer(0x603333FF,2):addTimedCircleOnEnt(ms,e.targetAttach,6,0,false,true)\n            if id then L.state().draws[id]=Now()+ms end\n        end\n    end\nelse\n    L.draw(e, {[25343]={[\"kind\"]=\"Rect\",[\"v\"]={20,20}},[24168]={[\"kind\"]=\"Rect\",[\"v\"]={60,8}},[25357]={[\"kind\"]=\"Rect\",[\"v\"]={40,5}},[25358]={[\"kind\"]=\"Circle\",[\"v\"]={3}},[25352]={[\"kind\"]=\"Circle\",[\"v\"]={6}},[25356]={[\"kind\"]=\"Circle\",[\"v\"]={3}}})\nend\nself.used = true",
						conditions = 
						{
							
							{
								"84774c53-06f1-5528-bc65-91888aa52193",
								true,
							},
							
							{
								"5980d9e1-a4a6-6efd-a5dd-9def5501a75f",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "803c2026-35d2-25f4-9ab4-76ddf4ccb7e3",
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
						localmapid = 969,
						name = "Duty 969",
						uuid = "84774c53-06f1-5528-bc65-91888aa52193",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and (eventArgs.aoeID == 25343 or eventArgs.aoeID == 24168 or eventArgs.aoeID == 25357 or eventArgs.aoeID == 25358 or eventArgs.aoeID == 25352 or eventArgs.aoeID == 25356)",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "5980d9e1-a4a6-6efd-a5dd-9def5501a75f",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil/Anima/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "3ecc0302-9240-9fe5-9320-3736e6d7e7c4",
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
						actionLua = "local blacklist=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nblacklist[25338]={label='Thermal Suppression',source='Levelling Dungeons Reactions'}\nblacklist[25344]={label='Mega Graviton',source='Levelling Dungeons Reactions'}\nblacklist[25353]={label='Imperatum',source='Levelling Dungeons Reactions'}\nself.used=true",
						conditions = 
						{
							
							{
								"5c12c1e5-5db8-870f-9e1c-b6452513b27f",
								true,
							},
							
							{
								"76845f40-94f8-6e44-93e2-5f9d476e663a",
								true,
							},
						},
						name = "Apply Tower of Babil blacklist",
						uuid = "16cd5899-f82c-ada0-8036-a3904d9499ba",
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
						localmapid = 969,
						name = "Tower of Babil map",
						uuid = "5c12c1e5-5db8-870f-9e1c-b6452513b27f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal b=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nfor id,label in pairs({[25338]='Thermal Suppression',[25344]='Mega Graviton',[25353]='Imperatum'}) do\n    local e=b[id]\n    if type(e)~='table' or e.label~=label or e.source~='Levelling Dungeons Reactions' then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "76845f40-94f8-6e44-93e2-5f9d476e663a",
						version = 3,
					},
				},
			},
			displayPath = "The Tower of Babil",
			name = "[Utility] The Tower of Babil - Moogle Telegraphs blacklist",
			throttleTime = 5000,
			uuid = "371cb0fb-e370-f304-a0e2-7d4716cefc05",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Shared dungeon controls",
			uuid = "a131f32d-11ce-d456-9c09-de139e7e9045",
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
						actionLua = "-- Shared pull-gathering helper; settings are independent of Minion core Settings.\nif not DungeonNoHolds or DungeonNoHolds.version~=3 then\n local N={version=3,order={1036,1038,1245,1039,1040,1041},names={[1036]='Sastasha',[1038]='Copperbell Mines',[1245]='Halatali',[1039]='The Thousand Maws of Toto-Rak',[1040]='Haukke Manor',[1041]='Brayflox\\'s Longstop'},off={}}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n N.path=folder..[[DungeonAutoSim.NoHolds.lua]]\n local s=FileExists(N.path) and FileLoad(N.path) or {}\n if type(s)~='table' then s={} end\n for _,id in ipairs(N.order) do if type(s[id])=='boolean' then N.off[id]=s[id] else N.off[id]=true end end\n function N.isOff(m) return N.off[m]==true end\n function N.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local t={} for _,id in ipairs(N.order) do t[id]=N.off[id]==true end\n  FileSave(N.path,t)\n end\n function N.gui()\n  if GUI:CollapsingHeader('Dungeons without cooldown holds##DungeonNoHolds') then\n   for _,id in ipairs(N.order) do\n    local v,ch=GUI:Checkbox(N.names[id]..'##DungeonNoHolds'..id,N.off[id]==true)\n    if ch then N.off[id]=v;N.save() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Ticked: no cooldown holds and no Wait for full pull in this dungeon.') end\n   end\n  end\n end\n DungeonNoHolds=N\nend\nif not DungeonPullGather or DungeonPullGather.version~=2026121301 then\n if DungeonPullGather then DungeonPullGather.reset()end -- restore old owned QTs before replacing its state\n local D={version=2026121301}\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n D.path=folder..[[DungeonAutoSim.Gather.lua]]\n local c=FileExists(D.path)and FileLoad(D.path)or{}\n if type(c)~='table'then c={}end\n if type(c.enabled)~='boolean'then c.enabled=true end\n if type(c.diagnostics)~='boolean'then c.diagnostics=true end\n if type(c.settle)~='number'or c.settle<.5 or c.settle>5 then c.settle=3 end\n if type(c.timeout)~='number'or c.timeout<5 or c.timeout>40 then c.timeout=20 end\n if type(c.brdDotHP)~='number'or c.brdDotHP<0 or c.brdDotHP>30 then c.brdDotHP=20 end\n if type(c.apexCap)~='number'or c.apexCap<80 or c.apexCap>100 then c.apexCap=95 end\n if type(c.overrides)~='table'then c.overrides={}end\n if type(c.disabledOverrides)~='table'then c.disabledOverrides={}end\n for map,v in pairs(c.overrides)do\n  if type(map)~='number'or type(v)~='table'or type(v.settle)~='number'or v.settle<.5 or v.settle>5 or type(v.timeout)~='number'or v.timeout<5 or v.timeout>40 then c.overrides[map]=nil end\n end\n if c.migratedSettle3~=true then\n  if math.abs(c.settle-2.3)<.001 then c.settle=3 end\n  for _,v in pairs(c.overrides)do if math.abs(v.settle-2.3)<.001 then v.settle=3 end end\n  c.defaultSettle=3;c.migratedSettle3=true\n end\n D.config=c\n function D.save()\n  if not FolderExists(folder)then FolderCreate(folder)end\n  FileSave(D.path,{enabled=c.enabled,settle=c.settle,timeout=c.timeout,apexCap=c.apexCap,diagnostics=c.diagnostics,defaultSettle=c.defaultSettle,migratedSettle3=c.migratedSettle3,brdDotHP=c.brdDotHP,overrides=c.overrides,disabledOverrides=c.disabledOverrides})\n end\n function D.timing(map)\n  if not c.overrides[map]and not c.disabledOverrides[map]then\n   c.overrides[map]={settle=c.settle,timeout=c.timeout};D.save()\n  end\n  return c.overrides[map]or c\n end\n function D.restoreDots()\n  local r=D.dotToggle\n  if r and _G[r.var]==false then _G[r.var]=r.previous end\n  D.dotToggle=nil;D.dotActive=nil;D.dotStatus=nil\n end\n function D.reset()D.restoreDots();D.pull=nil;D.active=false;D.reason=nil;D.detail=nil;D.bardStatus=nil;D.dotActive=nil;D.dotStatus=nil end\n function D.trace(text)\n  if D.traceText~=text then D.traceText=text;TensorCore.timelineLogToFile('[Dungeon W2W] '..text..'\\n')end\n end\n function D.update(p,valid,isBoss,bosses)\n  if p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then if D.pull then D.reset() end return false end\n  if not c.enabled or not valid or isBoss or not p or not p.alive or not p.incombat then\n   if D.pull then D.trace('released: disabled, boss, death or combat ended')end\n   D.reset();return false\n  end\n  local timing=D.timing(p.localmapid)\n  local now=Now();local tank\n  for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true)or{})do\n   if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n    if not tank or e.id<tank.id then tank=e end\n   end\n  end\n  if not tank then D.reset();D.detail='No nearby engaged party tank';return false end\n  local g=D.pull\n  if not g or g.map~=p.localmapid or g.tank~=tank.id then\n   g={map=p.localmapid,tank=tank.id,start=now,seen={},arrived=now,anchor={x=tank.pos.x,z=tank.pos.z},stationary=now};D.pull=g\n  end\n  if g.released then D.active=false;return false end\n  local count,far,new=0,0,0\n  TensorCore.forEachEntity('alive,targetable,attackable',function(id)\n   local e=TensorCore.mGetEntity(id)\n   if e and e.incombat and e.pos and not bosses[e.contentid] and math.abs(e.pos.y-tank.pos.y)<=10 then\n    local distance=(e.pos.x-tank.pos.x)^2+(e.pos.z-tank.pos.z)^2\n    if distance<=60^2 then\n     count=count+1\n     if not g.seen[id]then g.seen[id]=true;g.arrived=now;new=new+1 end\n     if distance>(12+(e.hitradius or 0))^2 then far=far+1 end\n    end\n   end\n   return true\n  end)\n  if (tank.pos.x-g.anchor.x)^2+(tank.pos.z-g.anchor.z)^2>1^2 then\n   g.anchor={x=tank.pos.x,z=tank.pos.z};g.stationary=now\n  end\n  if count==0 then\n   g.readyAt=nil\n   if now-g.start>=timing.timeout*1000 then g.released=true;D.active=false;D.reason=nil;D.trace('released: gather timeout, no engaged trash');return false end\n  else\n   if far>0 then g.readyAt=nil elseif not g.readyAt then g.readyAt=now end\n  end\n  if count>0 and far==0 and g.readyAt and now-g.readyAt>=timing.settle*1000 and now-g.stationary>=timing.settle*1000 and now-g.arrived>=timing.settle*1000 and now-g.start>=3000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: tank stopped, roster stable and '..count..' enemies gathered');return false\n  end\n  if now-g.start>=timing.timeout*1000 then\n   g.released=true;D.active=false;D.reason=nil;D.trace('released: '..timing.timeout..'s maximum gather wait; far='..far..' engaged='..count);return false\n  end\n  D.active=true;D.reason='Gathering pull'\n  D.detail=string.format('Gathering pull: %d engaged, %d trailing; %.1f / %.0fs',count,far,(now-g.start)/1000,timing.timeout)\n  local stage=far>0 and 'trailing enemies'or now-g.stationary<timing.settle*1000 and 'tank moving'or'waiting for stable pull'\n  D.trace('holding: '..stage..'; tank='..tank.id..'; engaged='..count..'; far='..far)\n  return true\n end\n function D.lease(id,untilMs)\n  if id==16496 or id==25784 or id==100 or id==113 or id==7406 or id==7407 or id==3560 then return false end\n  local accepted=TensorCore.API.TensorACR.holdActionUntil(id,untilMs,1)\n  D.leases=D.leases or{}\n  if accepted then D.leases[id]=untilMs end\n  return accepted\n end\n function D.dotHold(p,valid,target,bosses,encounter,level)\n  local active=valid and p.job==23 and c.brdDotHP>0 and not encounter\n   and target and target.alive and target.targetable and target.attackable and target.incombat\n   and not bosses[target.contentid]and target.hp and target.hp.max>0\n   and target.hp.percent>0 and target.hp.percent<c.brdDotHP\n  if not active then D.restoreDots();D.dotTraceKey=nil;return end\n  -- BRD's global DoTs QT tells the rotation not to plan these GCDs.\n  local variable='ACR_TensorRequiem4_DoTs'\n  if type(_G[variable])~='boolean'then return end\n  if not D.dotToggle then D.dotToggle={var=variable,previous=_G[variable]}end\n  _G[variable]=false;D.dotActive=true\n  D.dotStatus='BRD DoTs off below '..c.brdDotHP..'% trash HP'\n  local key=tostring(target.id)..':'..c.brdDotHP\n  if D.dotTraceKey~=key then\n   D.dotTraceKey=key\n   TensorCore.timelineLogToFile('[Dungeon BRD DoTs] QT off: target='..target.id..' CID='..target.contentid..' HP='..target.hp.percent..' threshold='..c.brdDotHP..'; no GCD action holds\\n')\n  end\n end\n function D.observeBoss(p,encounter,blocked,held)\n  if p.job~=23 or not encounter then D.bossLogAt=nil;D.bossLogKey=nil;return end\n  if not c.diagnostics then return end\n  local now=Now();local target=TensorCore.mGetTarget()\n  local owned=0;for var in pairs(held or{})do if var:match('_CD$')then owned=owned+1 end end\n  local key=tostring(target and target.id)..':'..tostring(blocked)..':'..tostring(ACR_TensorRequiem4_CD)..':'..owned\n  if D.bossLogAt and now-D.bossLogAt<5000 and D.bossLogKey==key then return end\n  D.bossLogAt=now;D.bossLogKey=key\n  local function state(id)\n   local a=ActionList:Get(1,id)\n   if not a then return 'missing action'end\n   local ok,ready=pcall(function()return a:IsReady(p.id)end)\n   return string.format('cd=%.2f onCD=%s ready=%s ownedLeaseRemainingMs=%.0f',math.max(0,a.cdmax-a.cd),tostring(a.isoncd),ok and tostring(ready)or('read error '..tostring(ready)),math.max(0,(D.leases and D.leases[id]or 0)-now))\n  end\n  local bv=TensorCore.getBuff(p,141);local rf=TensorCore.getBuff(p,2964)\n  TensorCore.timelineLogToFile('[Dungeon BRD boss] target='..tostring(target and target.contentid)..' HP='..tostring(target and target.hp and target.hp.percent)..' CDQT='..tostring(ACR_TensorRequiem4_CD)..' ownedCDvars='..owned..' finalOrLowHP='..tostring(blocked)..' gathering='..tostring(D.active)..' BattleVoice{'..state(118)..'} RadiantFinale{'..state(25785)..'} BVbuff='..tostring(bv and bv.duration)..' RFbuff='..tostring(rf and rf.duration)..' BVhotbar='..tostring(ACR_TensorRequiem4_Hotbar_BattleVoice)..'\\n')\n end\n function D.bard(p,gathering,priorityHold)\n  if p.job~=23 or not gathering then return end\n  local untilMs=Now()+450\n  -- BRD gathering owns short burst-action holds, not its broad CD toggle.\n  -- Both party buffs are held and released together; songs/normal damage remain automatic.\n  for _,row in ipairs({{101,4},{107,38},{118,50},{25785,90}})do\n   if p.level>=row[2]then D.lease(row[1],untilMs)end\n  end\n  D.bardStatus='BRD offensive buffs held for gathered targets; Apex uses its toggle'\n end\n function D.gatherApex(p,gathering)\n  return p.job==23 and gathering and not(p.gauge and type(p.gauge[4])=='number'and p.gauge[4]>=c.apexCap)\n end\n function D.gui()\n  local noHoldPlayer=TensorCore.mGetPlayer()\n  if DungeonNoHolds then DungeonNoHolds.gui() end\n  if noHoldPlayer and DungeonNoHolds and DungeonNoHolds.isOff(noHoldPlayer.localmapid) then GUI:TextWrapped('Cooldown holds are off in this dungeon.') return end\n  local value,changed=GUI:Checkbox('Wait for full pull (W2W)',c.enabled)\n  if changed then c.enabled=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Hold major offensive cooldowns until the party tank stops and engaged enemies gather. Last-pack and low-HP holds keep priority. Normal damage continues.')end\n  local diag,edit=GUI:Checkbox('BRD boss-buff diagnostics',c.diagnostics)\n  if edit then c.diagnostics=diag;D.save()end\n  value=GUI:SliderInt('Hold BRD DoTs below trash HP (%)',c.brdDotHP,0,30)\n  if value~=c.brdDotHP then c.brdDotHP=value;D.save()end\n  if GUI:IsItemHovered()then GUI:SetTooltip('Temporarily switches the global BRD DoTs toggle off on selected low-HP trash, then restores its previous value. Bosses are excluded; zero disables.')end\n  if D.dotStatus then GUI:TextWrapped(D.dotStatus)end\n  if c.enabled then\n   local p=TensorCore.mGetPlayer();local map=p and p.localmapid\n   if map then D.timing(map)end\n   local custom=map and c.overrides[map]~=nil or false\n   value,changed=GUI:Checkbox('Use timings for this dungeon',custom)\n   if changed and map then\n    c.disabledOverrides[map]=not value or nil\n    c.overrides[map]=value and {settle=c.settle,timeout=c.timeout}or nil;D.save()\n   end\n   local timing=map and c.overrides[map]or c\n   value=GUI:SliderFloat('Full-pull settle time (seconds)',timing.settle,.5,5,'%.1f')\n   if value~=timing.settle then timing.settle=value;D.save()end\n   value=GUI:SliderFloat('Maximum gather wait (seconds)',timing.timeout,5,40,'%.0f')\n   if value~=timing.timeout then timing.timeout=value;D.save()end\n   value=GUI:SliderInt('Release gathering Apex at Soul Voice',c.apexCap,80,100)\n   if value~=c.apexCap then c.apexCap=value;D.save()end\n   if D.active and D.detail then GUI:TextWrapped(D.detail)end\n   if D.active and D.bardStatus then GUI:TextWrapped(D.bardStatus)end\n  end\n end\n D.save();DungeonPullGather=D\nend\n-- Reuses dungeon lol's all-job CD pooling and owned restoration.\nif not DungeonProfilePooling then\n    local pooling = { held = {}, lateHP = 8 }\n    local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\DungeonAutoSim.Shared.lua]]\n    if FileExists(path) then\n        local saved = FileLoad(path)\n        if type(saved) == \"table\" and type(saved.lateHP) == \"number\" then\n            pooling.lateHP = math.max(0, math.min(20, saved.lateHP))\n        end\n    end\n    function pooling.release()\n        for variable, prior in pairs(pooling.held) do\n            if _G[variable] == false then _G[variable] = prior end\n        end\n        pooling.held = {}\n        pooling.variables = nil\n        if pooling.apexHeld and ACR_TensorRequiem4_Apex == false then\n            ACR_TensorRequiem4_Apex = true\n        end\n        pooling.apexHeld = nil\n        if pooling.smartDotHeld and ACR_TensorRequiem4_SmartDoT == false then\n            ACR_TensorRequiem4_SmartDoT = true\n        end\n        pooling.smartDotHeld = nil\n        pooling.active = false\n        pooling.reason=nil;pooling.status=nil\n    end\n    pooling.maps = {\n        [1164] = {config=\"LunarSubterraneAutoSimConfig\", state=\"lunar_subterrane_autosim\", flag=\"lunar_final_trash\", level=90, bosses={[12500]=true,[12484]=true,[12584]=true}},\n        [189] = {config=\"AmdaporHardAutoSimConfig\", state=\"amdaporhard_autosim\", flag=\"amdaporhard_final_trash\", level=50, bosses={[3272]=true,[3274]=true,[3275]=true}},\n        [1174] = {config=\"GhimlytAutoSimConfig\", state=\"ghimlyt_autosim\", flag=\"ghimlyt_final_trash\", level=70, bosses={[7855]=true,[7856]=true,[7857]=true,[7858]=true}},\n        [1126] = {config=\"AetherfontAutoSimConfig\", state=\"aetherfont_autosim\", flag=\"aetherfont_final_trash\", level=90, bosses={[12336]=true,[12337]=true,[12334]=true}}\n    }\n    DungeonProfilePooling = pooling\nend\nlocal mode = \"levelling\"\nlocal pooling = DungeonProfilePooling\nlocal player = TensorCore.mGetPlayer()\nif not player then pooling.release(); self.used = true; return end\n-- Dungeons ticked under Dungeons without cooldown holds: no cooldown holds; release anything still owned.\nif DungeonNoHolds and DungeonNoHolds.isOff(player.localmapid) then\n    pooling.release()\n    if DungeonPullGather.pull then DungeonPullGather.reset() end\n    self.used = true\n    return\nend\nif pooling.job ~= player.job then\n    pooling.release()\n    pooling.job = player.job\nend\nlocal spec = mode == \"high\" and pooling.maps[player.localmapid]\nlocal config = spec and _G[spec.config]\nlocal state = spec and data[spec.state]\nlocal bosses = spec and spec.bosses\nlocal finalDetected = spec and data[spec.flag]\nlocal level = spec and math.min(player.level, spec.level) or player.level\nlocal levelling = LevellingDungeons\nif mode == \"levelling\" and levelling and levelling.definitions[player.localmapid] then\n    local definition = levelling.definitions[player.localmapid]\n    config = levelling.settings\n    state = data.levelling_dungeons\n    bosses = definition.bosses\n    finalDetected = state and state.pool ~= nil\n    level = math.min(player.level, definition.sync)\nend\nlocal target = TensorCore.mGetTarget()\nlocal enabled = config and (config.enabled == true or config.autoSim == true)\nlocal valid = enabled and player.incombat and player.alive and bosses ~= nil\nlocal boss = valid and target and bosses[target.contentid] and target.alive and target.attackable and target.incombat\nlocal activeBoss = state and (state.activeBoss or state.boss)\nlocal final = valid and config.poolFinal and finalDetected and (not activeBoss or activeBoss == 0) and not boss\nif DungeonAutoSimShared then pooling.lateHP = DungeonAutoSimShared.lateHP end\nlocal bardTrash = valid and player.job == 23 and not boss and (not activeBoss or activeBoss == 0)\n    and target and target.alive and target.attackable and target.incombat and not bosses[target.contentid]\nif bardTrash and ACR_TensorRequiem4_SmartDoT == true then\n    pooling.smartDotHeld = true\n    ACR_TensorRequiem4_SmartDoT = false\nelseif not bardTrash and pooling.smartDotHeld then\n    if ACR_TensorRequiem4_SmartDoT == false then ACR_TensorRequiem4_SmartDoT = true end\n    pooling.smartDotHeld = nil\nend\nlocal finalBosses={[1164]={[12584]=true},[1292]={[13974]=true},[1204]={[12763]=true},[1242]={[13610]=true},[1199]={[12729]=true},[1266]={[13749]=true},[1345]={[14758]=true},[1314]={[14288]=true},[1203]={[12709]=true},[189]={[3275]=true},[1174]={[7857]=true,[7858]=true},[1126]={[12334]=true},[969]={[10285]=true},[1037]={[73]=true},[1167]={[12711]=true},[1193]={[12705]=true},[1194]={[12728]=true},[1198]={[12752]=true},[1208]={[12695]=true},[974]={[10399]=true},[822]={[8262]=true},[1065]={[3458]=true},[1038]={[101]=true},[1245]={[1197]=true},[1039]={[444]=true},[1040]={[422]=true},[1041]={[1279]=true},[1267]={[1570]=true},[1303]={[1590]=true},[1042]={[1680]=true},[1330]={[1396]=true},[1331]={[1532]=true}}\nlocal isFinalBoss=target and finalBosses[player.localmapid] and finalBosses[player.localmapid][target.contentid] == true\nlocal engagedBoss=state and (state.activeBoss or state.boss)\nif finalBosses[player.localmapid] and engagedBoss and finalBosses[player.localmapid][engagedBoss] then isFinalBoss=true end\nif isFinalBoss then final=false;pooling.releaseReason=\"final boss engaged\";pooling.release() end\nlocal late = not isFinalBoss and valid and (player.localmapid~=1208 or boss) and target and target.alive and target.attackable and target.incombat and target.hp and target.hp.max > 0 and target.hp.percent > 0 and target.hp.percent <= pooling.lateHP\n-- Ihuykatumu opens with a single pack of birds before the orobon wave.\n-- Tower of Babil (969): no pull-start gather hold on any pull.\nlocal opening = (player.localmapid == 1167 and target and target.contentid == 12766) or player.localmapid == 969\nlocal gathering = false\nif opening then\n    if DungeonPullGather.pull then DungeonPullGather.reset() end\nelse\n    gathering = DungeonPullGather.update(player,valid,boss or (activeBoss and activeBoss~=0),bosses or{})\nend\nDungeonPullGather.bard(player,gathering,final or late)\nif final or late or gathering then\n    if not pooling.variables then\n        pooling.variables = {}\n        for _, option in pairs(TensorCore.API.TensorACR.getQuickToggles() or {}) do\n            if option.var and option.var:match(\"_CD$\") and type(_G[option.var]) == \"boolean\" then\n                pooling.variables[#pooling.variables + 1] = option.var\n            end\n        end\n    end\n    for _, variable in ipairs(pooling.variables) do\n        if gathering and not final and not late and player.job==23 then\n            if pooling.held[variable]~=nil then if _G[variable]==false then _G[variable]=pooling.held[variable]end;pooling.held[variable]=nil end\n        else\n            if pooling.held[variable]==nil then pooling.held[variable]=_G[variable]end\n            _G[variable]=false\n        end\n    end\n    local api = TensorCore.API.TensorACR\n    local untilMs=Now()+(gathering and not final and not late and 450 or 750)\n    if player.job == 23 then\n        if level>=50 then DungeonPullGather.lease(118,untilMs)end\n        local accepted=level>=90 and DungeonPullGather.lease(25785,untilMs)or false\n        local key = tostring(target and target.id)..\":\"..tostring(final)..\":\"..tostring(late)..\":\"..tostring(accepted)\n        if pooling.radiantTrace ~= key then\n            d(\"[Dungeon pooling] Radiant Finale hold accepted=\"..tostring(accepted)..\" target=\"..tostring(target and target.contentid)..\" HP=\"..tostring(target and target.hp and target.hp.percent)..\" threshold=\"..tostring(pooling.lateHP)..\" final=\"..tostring(final)..\" lowHP=\"..tostring(late))\n            pooling.radiantTrace = key\n        end\n    elseif player.job == 25 then\n        if level >= 52 then api.holdActionUntil(3573, untilMs) end\n        if level >= 30 then api.holdActionUntil(158, untilMs) end\n    end\n    local lastApex=false\n    if final and (player.job == 23 or player.job == 25) then\n        local count, healthy = 0, false\n        local range = player.job == 25 and 35 or 30\n        local height = player.job == 25 and 10 or 8\n        TensorCore.forEachEntity(\"alive,targetable,attackable\", function(id)\n            local enemy = TensorCore.mGetEntity(id)\n            if enemy and enemy.incombat and not bosses[enemy.contentid] and enemy.pos then\n                local dx, dz = enemy.pos.x-player.pos.x, enemy.pos.z-player.pos.z\n                if dx*dx+dz*dz <= range*range and math.abs(enemy.pos.y-player.pos.y) <= height then\n                    count = count + 1\n                    if not enemy.hp or not enemy.hp.percent or enemy.hp.percent > 8 then healthy = true end\n                end\n            end\n            return count < 4\n        end)\n        if player.job == 25 and level >= 66 and count >= 1 and count <= 3 then\n            api.holdActionUntil(7421, untilMs)\n        end\n        lastApex=player.job==23 and level>=80 and count>=1 and count<=2 and not healthy\n    end\n    pooling.lastApex=lastApex\n    pooling.reason=final and \"Holding offensive cooldowns for the next boss\" or late and \"Holding new offensive cooldowns near boss death\" or \"Gathering pull\"\n    pooling.status=pooling.reason\n    pooling.active = true\nelseif pooling.active then\n    pooling.release()\nend\nlocal lastApex=final and pooling.lastApex==true\nlocal gatherApex=DungeonPullGather.gatherApex(player,gathering)\nif (lastApex or gatherApex)and (ACR_TensorRequiem4_Apex==true or pooling.apexHeld)then\n pooling.apexHeld=true;ACR_TensorRequiem4_Apex=false\nelseif pooling.apexHeld then\n if ACR_TensorRequiem4_Apex==false then ACR_TensorRequiem4_Apex=true end\n pooling.apexHeld=nil\nend\nDungeonPullGather.dotHold(player,valid,target,bosses or{},boss or(activeBoss and activeBoss~=0),level)\nDungeonPullGather.observeBoss(player,valid and (boss or(activeBoss and activeBoss~=0)),final or late,pooling.held)\nself.used = true\n",
						conditions = 
						{
							
							{
								"7071152c-b723-5c96-99e4-2016ec26ddf6",
								true,
							},
						},
						name = "[Dungeon pooling] All-job final trash and boss holds",
						uuid = "b3206e5c-4d56-63a1-a342-e32fb0e44c56",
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
						conditionLua = "local H,D=DungeonProfilePooling,DungeonPullGather\n-- anything owned that must be renewed or restored\nif D and D.dotActive then return true end\nif H and (H.active or H.apexHeld or H.smartDotHeld) then return true end\nlocal p=TensorCore.mGetPlayer()\n-- Dungeons ticked under Dungeons without cooldown holds: nothing to hold once owned holds are released.\nif p and DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then return not not (D and D.pull) end\nif not p or not p.incombat or not p.alive then return not not (D and D.pull) end\nlocal L=LevellingDungeons\nlocal def=L and L.definitions[p.localmapid]\nlocal config=def and L.settings\nlocal bosses=def and def.bosses\nlocal state=def and data.levelling_dungeons\nlocal final=state and state.pool~=nil\nif not config or not (config.enabled==true or config.autoSim==true) or not bosses then return not not (D and D.pull) end\n-- helpers not installed yet\nif not H or not D or D.version~=2026121301 then return true end\nlocal t=TensorCore.mGetTarget()\nlocal live=not not (t and t.alive and t.attackable and t.incombat)\nlocal boss=live and bosses[t.contentid]\nlocal engaged=state and (state.activeBoss or state.boss)\nlocal bossFight=not not (boss or (engaged and engaged~=0))\nif bossFight then\n    if D.pull then return true end\nelseif D.config.enabled and p.localmapid~=969 then -- Tower of Babil: no pull-start gather hold\n    if not D.pull or not D.pull.released or D.pull.map~=p.localmapid then return true end\n    -- a changed or lost tank starts a new gather\n    local tank\n    for _,e in pairs(TensorCore.getEntityGroupList('Tank',nil,true) or {}) do\n        if e.alive and e.pos and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=60^2 then\n            if not tank or e.id<tank.id then tank=e end\n        end\n    end\n    if not tank or tank.id~=D.pull.tank then return true end\nelseif D.pull then return true end\n-- final trash hold\nif config.poolFinal and final and not bossFight then return true end\n-- low-HP hold (final bosses are exempt)\nlocal finals={[12584]=true,[13974]=true,[12763]=true,[13610]=true,[12729]=true,[13749]=true,[14758]=true,[14288]=true,[12709]=true,[3275]=true,[7857]=true,[7858]=true,[2118]=true,[12334]=true,[10285]=true,[73]=true,[12711]=true,[12705]=true,[12728]=true,[12752]=true,[12695]=true,[10399]=true,[8262]=true,[3458]=true,[101]=true,[1197]=true,[444]=true,[422]=true,[1279]=true,[1570]=true,[1590]=true,[1680]=true,[1396]=true,[1532]=true}\nlocal finalBoss=(t and finals[t.contentid]) or (engaged and finals[engaged])\nif not finalBoss and live and t.hp and t.hp.percent>0 and t.hp.percent<=(H.lateHP or 8) then return true end\nif p.job==23 and live and not boss then\n    if not bossFight and ACR_TensorRequiem4_SmartDoT==true then return true end\n    if D.config.brdDotHP>0 and not bossFight and t.targetable and t.hp and t.hp.percent>0 and t.hp.percent<D.config.brdDotHP then return true end\nend\n-- Bard boss-buff diagnostics log every 5 seconds\nif p.job==23 and bossFight and D.config.diagnostics and (not D.bossLogAt or Now()-D.bossLogAt>=5000) then return true end\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Supported duty and pooling work",
						uuid = "7071152c-b723-5c96-99e4-2016ec26ddf6",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon pooling] All-job final trash and boss holds",
			throttleTime = 250,
			timeout = 2,
			uuid = "e09f294a-fdd8-c89e-9d72-afb753231f28",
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
								"67a73efb-bead-d9fb-a221-7cb46490d26e",
								true,
							},
						},
						name = "[Dungeon pooling] Restore owned settings on Wipe",
						uuid = "37b6d8b0-2530-c900-afc6-b38774ced9e6",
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
						uuid = "67a73efb-bead-d9fb-a221-7cb46490d26e",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 9,
			name = "[Dungeon pooling] Restore owned settings on Wipe",
			timeout = 2,
			uuid = "0df0b372-dec2-d8f9-8f9e-c5f7d7b6bccf",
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
								"0bc72a4b-d1e6-3df7-906f-3c269c9a0ae4",
								true,
							},
						},
						name = "[Dungeon pooling] Restore owned settings on MapChange",
						uuid = "3f6ab4c0-abab-43b9-93ed-b77e8d5cb2ef",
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
						uuid = "0bc72a4b-d1e6-3df7-906f-3c269c9a0ae4",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 11,
			name = "[Dungeon pooling] Restore owned settings on MapChange",
			timeout = 2,
			uuid = "0474ee32-5f27-cbf8-bc43-8f10c4a21126",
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
								"983cf4e7-f9a9-a84c-8d73-48d68467646e",
								true,
							},
						},
						name = "[Dungeon pooling] Restore owned settings on Death",
						uuid = "9a873bfd-c4bc-4abb-8cc7-1197088d378a",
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
						uuid = "983cf4e7-f9a9-a84c-8d73-48d68467646e",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			eventType = 10,
			name = "[Dungeon pooling] Restore owned settings on Death",
			timeout = 2,
			uuid = "3b7cf251-5f28-ea2d-ae95-1f8f0a5d38a5",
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
						actionLua = "local pooling = DungeonProfilePooling\nif not pooling then self.used=true;return end\nlocal player=TensorCore.mGetPlayer()\nif not player or not (LevellingDungeons and LevellingDungeons.definitions[player.localmapid]) then self.used=true;return end\nlocal visible=GUI:Begin(\"Dungeon cooldown pooling\",true)\nif visible then\n    local value,changed=GUI:SliderFloat(\"Hold cooldowns below boss HP %\",pooling.lateHP,0,20)\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Save offensive cooldowns for the next encounter. Zero disables the near-death hold. Final-pack holds use each dungeon's setting.\") end\n    if changed then\n        pooling.lateHP=value\n        if DungeonAutoSimShared then DungeonAutoSimShared.lateHP=value end\n        local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n        if not FolderExists(folder) then FolderCreate(folder) end\n        local path=folder..[[DungeonAutoSim.Shared.lua]]\n        local saved=FileExists(path) and FileLoad(path) or {}\n        if type(saved)~=\"table\" then saved={} end\n        saved.lateHP=value\n        FileSave(path,saved)\n    end\nend\nGUI:End()\nself.used=true",
						name = "[Dungeon pooling] Shared boss HP threshold",
						uuid = "2940ccb0-c02f-328a-bb44-5251bb21d256",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "Shared dungeon controls",
			enabled = false,
			eventType = 13,
			name = "[Dungeon pooling] Shared boss HP threshold",
			timeout = 2,
			uuid = "5fb744b6-b284-798d-a8e3-0fdd28921dc9",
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
						actionLua = "DungeonHoldDisplays=DungeonHoldDisplays or {}\nif not DungeonHoldDisplays[\"levelling_dungeons\"] then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[levelling_dungeons.Safety.lua]]\n local c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n local changed=false\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true;changed=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true;changed=true end\n if changed then\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n c.path=path;DungeonHoldDisplays[\"levelling_dungeons\"]=c\nend\nlocal p=TensorCore.mGetPlayer()\nlocal h=DungeonProfilePooling\nif not h then self.used=true;return end\nif not h.restoreAuditVersion then\n local original=h.release\n h.release=function()\n  local expected={}\n  for var,old in pairs(h.held) do if _G[var]==false then expected[var]=old end end\n  if h.apexHeld and ACR_TensorRequiem4_Apex==false then expected.ACR_TensorRequiem4_Apex=true end\n  if h.smartDotHeld and ACR_TensorRequiem4_SmartDoT==false then expected.ACR_TensorRequiem4_SmartDoT=true end\n  original()\n  local count,failed=0,0\n  for var,old in pairs(expected) do\n   count=count+1\n   if _G[var]~=old then failed=failed+1;d(\"[Dungeon restoration] VERIFY FAILED variable=\"..var) end\n  end\n  if count>0 then d(\"[Dungeon restoration] reason=\"..tostring(h.releaseReason or \"hold ended\")..\" restored=\"..count..\" failed=\"..failed) end\n  h.releaseReason=nil;h.status=nil\n end\n h.restoreAuditVersion=1\nend\nlocal finalBosses={[1164]={[12584]=true},[1292]={[13974]=true},[1204]={[12763]=true},[1242]={[13610]=true},[1199]={[12729]=true},[1266]={[13749]=true},[1345]={[14758]=true},[1314]={[14288]=true},[1203]={[12709]=true},[189]={[3275]=true},[1174]={[7857]=true,[7858]=true},[1126]={[12334]=true},[969]={[10285]=true},[1037]={[73]=true},[1167]={[12711]=true},[1193]={[12705]=true},[1194]={[12728]=true},[1198]={[12752]=true},[1208]={[12695]=true},[974]={[10399]=true},[822]={[8262]=true},[1065]={[3458]=true},[1038]={[101]=true},[1245]={[1197]=true},[1039]={[444]=true},[1040]={[422]=true},[1041]={[1279]=true},[1267]={[1570]=true},[1303]={[1590]=true},[1042]={[1680]=true},[1330]={[1396]=true},[1331]={[1532]=true}}\nlocal t=TensorCore.mGetTarget()\nlocal spec=p and h.maps[p.localmapid]\nlocal cfg=spec and _G[spec.config]\nlocal state=spec and data[spec.state]\nlocal supported=spec~=nil\nlocal L=LevellingDungeons\nif L and p and L.definitions[p.localmapid] then\n supported=true;cfg=L.settings;state=data.levelling_dungeons\nend\nlocal finalId=state and (state.activeBoss or state.boss)\nlocal finalSet=p and finalBosses[p.localmapid]\nlocal finalEngaged=p and p.incombat and finalSet and ((t and t.alive and t.incombat and finalSet[t.contentid]) or (finalId and finalSet[finalId]))\nlocal enabled=cfg and (cfg.enabled==true or cfg.autoSim==true)\nlocal reason\nif not p then reason=\"player unavailable\"\nelseif not supported then reason=\"left supported duty\"\nelseif not p.alive then reason=\"death\"\nelseif h.job and h.job~=p.job then reason=\"job changed\"\nelseif not enabled then reason=\"dungeon automation disabled\"\nelseif not p.incombat then reason=\"combat ended\"\nelseif finalEngaged then reason=\"final boss engaged\" end\nif reason then\n h.releaseReason=reason\n h.release()\n h.status=nil\nelse\n h.status=(h.active or h.reason) and ((t and t.hp and t.hp.percent<=h.lateHP) and \"Low HP: saving cooldowns\" or \"Final trash: saving cooldowns\") or nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d895cbe5-e75b-333c-93dd-58880840a3b0",
								true,
							},
						},
						name = "[Dungeon safety] Restore and verify owned holds",
						uuid = "9e90fdeb-10b4-8a6a-83ed-4052d894bac2",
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
						conditionLua = "local h=DungeonProfilePooling\nif not h then return false end\nlocal p=TensorCore.mGetPlayer()\nlocal spec=p and h.maps[p.localmapid]\nlocal L=LevellingDungeons\nlocal def=L and p and L.definitions[p.localmapid]\nlocal supported=not not (spec or def)\nif h.restoreAuditVersion==nil and supported then return true end\nif next(h.held)==nil and h.active~=true and h.smartDotHeld~=true and h.apexHeld~=true then return false end\nlocal cfg,state\nif def then cfg=L.settings;state=data.levelling_dungeons\nelseif spec then cfg=_G[spec.config];state=data[spec.state] end\nif not p or not supported or not p.alive or (h.job and h.job~=p.job) or not (cfg and (cfg.enabled==true or cfg.autoSim==true)) or not p.incombat then return true end\nlocal finals={[12584]=true,[13974]=true,[12763]=true,[13610]=true,[12729]=true,[13749]=true,[14758]=true,[14288]=true,[12709]=true,[3275]=true,[7857]=true,[7858]=true,[2118]=true,[12334]=true,[10285]=true,[73]=true,[12711]=true,[12705]=true,[12728]=true,[12752]=true,[12695]=true,[10399]=true,[8262]=true,[3458]=true,[101]=true,[1197]=true,[444]=true,[422]=true,[1279]=true,[1570]=true,[1590]=true,[1680]=true,[1396]=true,[1532]=true}\nlocal t=TensorCore.mGetTarget()\nlocal engaged=state and (state.activeBoss or state.boss)\nif (t and t.alive and t.incombat and finals[t.contentid]) or (engaged and finals[engaged]) then return true end\n-- holding with no release reason: only the status text needs updating\nh.status=(h.active or h.reason) and ((t and t.hp and t.hp.percent<=h.lateHP) and \"Low HP: saving cooldowns\" or \"Final trash: saving cooldowns\") or nil\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Owned state or supported duty",
						uuid = "d895cbe5-e75b-333c-93dd-58880840a3b0",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon safety] Restore and verify owned holds",
			throttleTime = 250,
			timeout = 2,
			uuid = "d4733bc8-f70c-15dc-b6d5-1e39685a3269",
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
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal h=DungeonProfilePooling\nif not p or not h then self.used=true;return end\nlocal key=\"levelling_dungeons\"\nDungeonHoldDisplays=DungeonHoldDisplays or {}\nlocal c=DungeonHoldDisplays[key]\nif not c then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..key..[[.Safety.lua]]\n c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true end\n c.path=path;DungeonHoldDisplays[key]=c\nend\nlocal visible=GUI:Begin(\"Dungeon hold status\",true)\nif visible then\n local value,changed=GUI:Checkbox(\"Show hold reason\",c.showHoldStatus)\n if changed then c.showHoldStatus=value end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shows only holds owned by this dungeon controller. It does not describe holds from other profiles.\") end\n local v,edit=GUI:Checkbox(\"Avoid long BLM casts on dying adds\",c.shortLivedAdds)\n if edit then c.shortLivedAdds=v end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Uses the target's lifetime estimate; lets an existing cast finish. Does not change targets or block healing.\") end\n if changed or edit then\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(c.path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n if c.showHoldStatus then GUI:TextWrapped(h.status or h.reason or \"No dungeon cooldown hold\") end\nend\nGUI:End();self.used=true",
						conditions = 
						{
							
							{
								"c1404a8c-9e76-8347-8f59-2f15831cd6a4",
								true,
							},
						},
						name = "[Dungeon safety] Hold status and safety options",
						uuid = "87a61d34-976a-6793-9582-359c17619030",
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
						conditionLua = "local h=DungeonProfilePooling\nlocal p=TensorCore.mGetPlayer()\nreturn h~=nil and ((next(h.held)~=nil or h.active==true or h.smartDotHeld==true or h.apexHeld==true) or (p~=nil and h.maps[p.localmapid]~=nil) or (p~=nil and LevellingDungeons~=nil and LevellingDungeons.definitions[p.localmapid]~=nil))",
						name = "Owned state or supported duty",
						uuid = "c1404a8c-9e76-8347-8f59-2f15831cd6a4",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			enabled = false,
			eventType = 13,
			name = "[Dungeon safety] Hold status and safety options",
			timeout = 2,
			uuid = "59a5cff6-eb54-65fa-bb6b-21346e887bb5",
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
						actionLua = "DungeonHoldDisplays=DungeonHoldDisplays or {}\nif not DungeonHoldDisplays[\"levelling_dungeons\"] then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[levelling_dungeons.Safety.lua]]\n local c=FileExists(path) and FileLoad(path) or {}\n if type(c)~=\"table\" then c={} end\n local changed=false\n if type(c.showHoldStatus)~=\"boolean\" then c.showHoldStatus=true;changed=true end\n if type(c.shortLivedAdds)~=\"boolean\" then c.shortLivedAdds=true;changed=true end\n if changed then\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{showHoldStatus=c.showHoldStatus,shortLivedAdds=c.shortLivedAdds})\n end\n c.path=path;DungeonHoldDisplays[\"levelling_dungeons\"]=c\nend\nlocal p=TensorCore.mGetPlayer()\nlocal t=TensorCore.mGetTarget()\nlocal h=DungeonProfilePooling\nlocal c=DungeonHoldDisplays and DungeonHoldDisplays[\"levelling_dungeons\"]\nif c and c.shortLivedAdds==false then self.used=true;return end\n-- Existing casts are never cancelled or re-targeted.\nif ActionList:IsCasting() then self.used=true;return end\nif TensorCore.hasBuff(p.id,167) or TensorCore.hasBuff(p.id,1211) then self.used=true;return end\nlocal life=TensorCore.calcTimeToKill(t.id)\nif type(life)~=\"number\" or life<=0 or life>4 then self.used=true;return end\nlocal now=Now()\nlocal sample=data.dungeonShortCastSample\nif not sample or sample.id~=t.id then\n data.dungeonShortCastSample={id=t.id,at=now,life=life};self.used=true;return\nend\nif now-sample.at<500 then self.used=true;return end\nlocal count=0\nTensorCore.forEachEntity(\"alive,targetable,attackable\",function(id)\n local e=TensorCore.mGetEntity(id)\n if e and e.incombat and e.pos and math.abs(e.pos.y-p.pos.y)<10 and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=35^2 then count=count+1 end\n return count<2\nend)\nlocal held=0\nfor _,id in ipairs({154,142,3576,141,147,152,3577,25794,162,16505,25795,25793}) do\n local a=ActionList:Get(1,id)\n if a and a.level<=p.level and a.casttime>=1.5 and life<a.casttime+0.25 and sample.life<a.casttime+0.25 then\n  local instantFire=id==152 and TensorCore.hasBuff(p.id,165)\n  -- Multi-target damage can still land on surviving pack members.\n  if not instantFire and (a.radius==0 or count==1) then\n   if TensorCore.API.TensorACR.holdActionUntil(id,now+700,1) then held=held+1 end\n  end\n end\nend\nlocal reason=held>0 and \"Dying add: avoiding new long BLM casts\" or nil\nif h then\n local key=reason and tostring(t.id) or \"none\"\n if h.castGuardKey~=key then\n  if reason then d(\"[Dungeon cast guard] target=\"..tostring(t.id)..\" lifetime=\"..string.format(\"%.2f\",life)..\" heldSpells=\"..held..\" existing cast preserved\") end\n  h.castGuardKey=key\n end\n h.castGuardStatus=reason;h.castGuardAt=now\nend\nsample.life=life\nself.used=true",
						conditions = 
						{
							
							{
								"ce2e5019-20b1-b71b-bb07-2501629caae4",
								true,
							},
						},
						name = "Protect new casts only",
						uuid = "1fcd6c01-e6c7-fcda-a426-92a9fd062e30",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.job~=25 or not p.alive or not p.incombat then return false end\nlocal h=DungeonProfilePooling\nif not h then return false end\nlocal L=LevellingDungeons\nlocal def=L and L.definitions[p.localmapid]\nlocal cfg=def and L.settings\nlocal bosses=def and def.bosses\nif not cfg or not (cfg.enabled==true or cfg.autoSim==true) or not bosses then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or t.alive~=true or t.attackable~=true or t.incombat~=true or bosses[t.contentid] then return false end\nlocal c=DungeonHoldDisplays and DungeonHoldDisplays[\"levelling_dungeons\"]\nif c and c.shortLivedAdds==false then return false end\nif ActionList:IsCasting() or TensorCore.hasBuff(p.id,167) or TensorCore.hasBuff(p.id,1211) then return false end\nlocal life=TensorCore.calcTimeToKill(t.id)\nif type(life)~=\"number\" or life<=0 or life>4 then return false end\nlocal now=Now()\nlocal sample=data.dungeonShortCastSample\nif not sample or sample.id~=t.id then\n data.dungeonShortCastSample={id=t.id,at=now,life=life};return false\nend\nif now-sample.at<500 then return false end\nlocal count\nfor _,id in ipairs({154,142,3576,141,147,152,3577,25794,162,16505,25795,25793}) do\n local a=ActionList:Get(1,id)\n if a and a.level<=p.level and a.casttime>=1.5 and life<a.casttime+0.25 and sample.life<a.casttime+0.25\n  and not (id==152 and TensorCore.hasBuff(p.id,165)) then\n  if a.radius==0 then return true end\n  -- area spells are held only when this is the sole enemy\n  if not count then\n   count=0\n   TensorCore.forEachEntity(\"alive,targetable,attackable\",function(eid)\n    local e=TensorCore.mGetEntity(eid)\n    if e and e.incombat and e.pos and math.abs(e.pos.y-p.pos.y)<10 and (e.pos.x-p.pos.x)^2+(e.pos.z-p.pos.z)^2<=35^2 then count=count+1 end\n    return count<2\n   end)\n  end\n  if count==1 then return true end\n end\nend\n-- nothing to hold yet: keep the previous lifetime current\nsample.life=life\nreturn false",
						dequeueIfLuaFalse = true,
						name = "BLM and live dungeon add",
						uuid = "ce2e5019-20b1-b71b-bb07-2501629caae4",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon safety] Avoid long casts on dying adds",
			throttleTime = 250,
			timeout = 0.3,
			uuid = "6d829151-2577-8283-9965-d9a3c29c3dc5",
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
								"445d41c6-937d-bd67-94e5-d6acc4296803",
								true,
							},
						},
						name = "Hold Finale and log acceptance",
						uuid = "4950375a-db81-cc55-bda5-3fab0661de38",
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
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or p.job~=23 or not p.incombat or not p.alive then return false end\n-- Dungeons ticked under Dungeons without cooldown holds: no cooldown holds\nif DungeonNoHolds and DungeonNoHolds.isOff(p.localmapid) then return false end\nlocal h=DungeonProfilePooling\nif not h then return false end\nlocal L=LevellingDungeons\nlocal def=L and L.definitions[p.localmapid]\nlocal cfg=def and L.settings\nlocal bosses=def and def.bosses\nif not cfg or not (cfg.enabled==true or cfg.autoSim==true) then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.alive or not t.attackable or not t.incombat or not t.hp or t.hp.percent<=0 or t.hp.percent>h.lateHP then return false end\nlocal finals={[12584]=true,[13974]=true,[12763]=true,[13610]=true,[12729]=true,[13749]=true,[14758]=true,[14288]=true,[12709]=true,[3275]=true,[7857]=true,[7858]=true,[2118]=true,[12334]=true,[10285]=true,[73]=true,[12711]=true,[12705]=true,[12728]=true,[12752]=true,[12695]=true,[10399]=true,[8262]=true,[3458]=true,[101]=true,[1197]=true,[444]=true,[422]=true,[1279]=true,[1570]=true,[1590]=true,[1680]=true,[1396]=true,[1532]=true}\nif finals[t.contentid] then return false end\n-- renew only a new target's hold or one with 600 ms or less left\nlocal left=h.finaleGuardUntil and h.finaleGuardUntil-Now()\nreturn h.finaleGuardTarget~=t.id or not left or left<=600 or left>1200",
						dequeueIfLuaFalse = true,
						name = "BRD supported duty and low HP",
						uuid = "445d41c6-937d-bd67-94e5-d6acc4296803",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "[Dungeon safety] Radiant Finale low-HP guard",
			throttleTime = 100,
			timeout = 0.15,
			uuid = "d9103630-0f23-8906-b17a-4f3114100687",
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
						actionLua = "local p = TensorCore.mGetPlayer()\nif not p then self.used = true; return end\nlocal maps = {\n    [1038] = {[631] = 'Spriggan Copper Copper'},\n    [1330] = {[14416] = 'Wespe', [1653] = 'Bone Nix', [14419] = 'Geshunpest', [2154] = 'Corrupted Crystal'},\n    [1331] = {[1542] = 'Lily of the Vale', [1536] = 'Morbol Fruit'},\n    [1245] = {[1195] = 'Noxius', [1187] = 'Damantus', [14407] = 'Cu Sith', [14416] = 'Wespe'},\n    [1267] = {[1576] = 'The Accused', [1798] = 'Mythril Verge'},\n    [1303] = {[1600] = 'Spriggan Crier'},\n    [974] = {[10507] = 'Ktiseos Lailaps'},\n    [1167] = {[12725] = 'Punutiy', [12726] = 'Petit Punutiy'},\n}\nlocal api = TensorCore.API.TensorACR\nlocal j, m = p.job, p.localmapid\nlocal eligible = maps[m] ~= nil and (j == 23 or j == 25 or j == 34 or j == 39)\nlocal s = LevellingShortAddDoT\n\n-- Restore owned entries on leaving the duty or changing job; entries the user changed are left alone.\nif s and (not eligible or s.job ~= j or s.map ~= m) then\n    for id, saved in pairs(s.entries) do\n        local e = saved.entry\n        if e.enabled and e.allowIfTarget == false and e.allowSmartDoT == false then\n            if saved.created then\n                e.enabled = false\n                if j == s.job and api.getBlacklistEntry(id) then\n                    local current = api.addBlacklistEntry(id)\n                    if current == e and current.name == saved.label then api.deleteBlacklistEntry(id) end\n                end\n            else\n                e.enabled = saved.enabled\n                e.allowIfTarget = saved.allowIfTarget\n                e.allowSmartDoT = saved.allowSmartDoT\n            end\n        end\n    end\n    LevellingShortAddDoT = nil\n    s = nil\nend\n\nif eligible and not s then\n    -- Recorded before the attempt so an unsupported ACR is not retried every update.\n    s = {job = j, map = m, entries = {}}\n    LevellingShortAddDoT = s\n    for id, name in pairs(maps[m]) do\n        local label = '[Dungeon add] ' .. name\n        local supported, exists = pcall(api.getBlacklistEntry, id)\n        if supported then\n            local ok, e = pcall(api.addBlacklistEntry, id, label)\n            if ok and e then\n                s.entries[id] = {entry = e, label = label, created = not exists, enabled = e.enabled, allowIfTarget = e.allowIfTarget, allowSmartDoT = e.allowSmartDoT}\n                e.enabled = true\n                e.allowIfTarget = false\n                e.allowSmartDoT = false\n            end\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"6fe410a1-9569-f029-ba84-f823f0031101",
								true,
							},
						},
						name = "Apply or restore short add blacklist",
						uuid = "2d100944-9b1e-b0c9-afe7-b68e2fffd07a",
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
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal s = LevellingShortAddDoT\nlocal j = p.job\nlocal m = p.localmapid\nlocal eligible = (m == 1038 or m == 1330 or m == 1331 or m == 1245 or m == 1267 or m == 1303 or m == 974 or m == 1167) and (j == 23 or j == 25 or j == 34 or j == 39)\nif s then return not eligible or s.job ~= j or s.map ~= m end\nreturn not not eligible",
						dequeueIfLuaFalse = true,
						name = "Listed duty or owned cleanup",
						uuid = "6fe410a1-9569-f029-ba84-f823f0031101",
						version = 3,
					},
				},
			},
			displayPath = "Shared dungeon controls",
			name = "Short boss adds DoT blacklist (BRD/BLM/SAM/RPR)",
			throttleTime = 500,
			timeout = 0.5,
			uuid = "f7ebb039-45d0-87d7-9d36-22dc8e5b2b9f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "The Orbonne Monastery",
			uuid = "df98e1ba-46c9-7cb9-8c7d-91bd3cee5d7e",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Sastasha",
			uuid = "eb097d20-84fc-ff6a-90c5-a7de3928f449",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Sastasha",
			name = "Chopper",
			uuid = "d89e934b-0723-73ba-a58e-61c02659f38b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Sastasha/Chopper",
			name = "AutoSim",
			uuid = "6c1d9a5b-5e1b-f245-9020-6e0a6d2dd57c",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1204)\nself.used=true",
						conditions = 
						{
							
							{
								"a73623e0-58e8-e26c-a2ef-aff9c6919425",
								true,
							},
							
							{
								"1b6b1d08-29d5-6196-ab0d-dc76ca06ca3e",
								true,
							},
							
							{
								"8514c1ea-b909-7931-bcbf-672c019c43e6",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "ff283431-9a85-ad84-bd7d-b6e118e19e19",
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
						localmapid = 1036,
						name = "Duty 1036",
						uuid = "a73623e0-58e8-e26c-a2ef-aff9c6919425",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1b6b1d08-29d5-6196-ab0d-dc76ca06ca3e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[1036] ~= nil and eventArgs.entityContentID == 1204 and eventArgs.spellID == 351",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "8514c1ea-b909-7931-bcbf-672c019c43e6",
						version = 3,
					},
				},
			},
			displayPath = "Sastasha/Chopper/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "4913acb2-91eb-fa9d-90b5-f37b1f497bb9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sastasha/Chopper",
			name = "Draws",
			uuid = "6f9686ff-5324-9eb4-830e-056541fd2ba9",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[351]={kind='Circle',v={6.15}}})\nself.used=true",
						conditions = 
						{
							
							{
								"821f36e7-c1ba-09f3-894e-8f4a0105c599",
								true,
							},
							
							{
								"a2178564-ba06-2f77-8f3d-d56bd3501fa1",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "e402cf91-024e-83b4-82df-568ac83b8ef6",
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
						localmapid = 1036,
						name = "Duty 1036",
						uuid = "821f36e7-c1ba-09f3-894e-8f4a0105c599",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and eventArgs.aoeID == 351",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "a2178564-ba06-2f77-8f3d-d56bd3501fa1",
						version = 3,
					},
				},
			},
			displayPath = "Sastasha/Chopper/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "72de24a4-62c2-9c28-9fb9-cc4a67d54091",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sastasha",
			name = "Denn the Orcatoothed",
			uuid = "76553f54-d645-a394-808e-b3ebee9bd0af",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Sastasha/Denn the Orcatoothed",
			name = "AutoSim",
			uuid = "725fa8e7-34cd-5fa9-a67e-987747f80386",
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
						actionLua = "LevellingDungeons.boss(eventArgs,1206)\nself.used=true",
						conditions = 
						{
							
							{
								"28f77283-ea67-dc6d-8eaa-a06102e6a4c8",
								true,
							},
							
							{
								"cbc32b75-e4ef-6441-ac33-a8204b27b475",
								true,
							},
							
							{
								"0ad05009-9634-1bde-9cd5-e0f9073c1d48",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "61f27103-05ec-5fab-892d-e60568fa2498",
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
						localmapid = 1036,
						name = "Duty 1036",
						uuid = "28f77283-ea67-dc6d-8eaa-a06102e6a4c8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "cbc32b75-e4ef-6441-ac33-a8204b27b475",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[1036] ~= nil and eventArgs.entityContentID == 1206 and eventArgs.spellID == 556",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "0ad05009-9634-1bde-9cd5-e0f9073c1d48",
						version = 3,
					},
				},
			},
			displayPath = "Sastasha/Denn the Orcatoothed/AutoSim",
			eventType = 3,
			name = "Boss forecast and initial target",
			uuid = "89c2130d-79ca-a42d-99f9-2635dedcdf61",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sastasha/Denn the Orcatoothed",
			name = "Draws",
			uuid = "11324576-da1a-17ed-9de7-603309176539",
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
						actionLua = "LevellingDungeons.draw(eventArgs,{[556]={kind='Cone',v={8,90}}})\nself.used=true",
						conditions = 
						{
							
							{
								"ff99d48f-17e4-afab-b85a-949cb2ff859b",
								true,
							},
							
							{
								"b0d16ca1-f349-5957-b45b-ea9d23e7d236",
								true,
							},
						},
						name = "Incoming attacks",
						uuid = "01b6b01b-572c-ab6f-ba0f-0205376df021",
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
						localmapid = 1036,
						name = "Duty 1036",
						uuid = "ff99d48f-17e4-afab-b85a-949cb2ff859b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.settings.draws and eventArgs.aoeID == 556",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "b0d16ca1-f349-5957-b45b-ea9d23e7d236",
						version = 3,
					},
				},
			},
			displayPath = "Sastasha/Denn the Orcatoothed/Draws",
			eventType = 18,
			name = "Incoming attacks",
			uuid = "86b678cb-345b-bc24-8feb-865625dec98d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sastasha",
			name = "Captain Madison",
			uuid = "30e9558a-aff8-59d8-86d8-cf4c3c6b57fe",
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
						actionLua = "-- Second fight uses model 416 at the second spot; the first fight ends when she flees.\nlocal key = Argus.getEntityModel(eventArgs.entityID)==416 and 1382 or 13821\nLevellingDungeons.boss(eventArgs,key)\nself.used=true",
						conditions = 
						{
							
							{
								"150b0c85-c1a5-ee52-80bb-61066723c33b",
								true,
							},
							
							{
								"1c220e09-4201-57a2-930d-6073976ace0e",
								true,
							},
							
							{
								"3ad7dac5-89c6-e3fa-bbe6-3a72b6c44c1d",
								true,
							},
						},
						name = "Boss forecast and initial target",
						uuid = "99da9698-869c-1ec2-8056-4d0e6a1ada1c",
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
						localmapid = 1036,
						name = "Duty 1036",
						uuid = "150b0c85-c1a5-ee52-80bb-61066723c33b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1c220e09-4201-57a2-930d-6073976ace0e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return LevellingDungeons ~= nil and LevellingDungeons.definitions[1036] ~= nil and eventArgs.entityContentID == 1382 and eventArgs.spellID == 870",
						dequeueIfLuaFalse = true,
						name = "Relevant mechanic",
						uuid = "3ad7dac5-89c6-e3fa-bbe6-3a72b6c44c1d",
						version = 3,
					},
				},
			},
			displayPath = "Sastasha/Captain Madison",
			eventType = 2,
			name = "Boss forecast and initial target",
			uuid = "8f09cfe4-9576-1f88-ac0b-88887666fcef",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl