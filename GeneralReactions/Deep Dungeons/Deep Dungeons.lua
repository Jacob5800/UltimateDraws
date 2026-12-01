local tbl = 
{
	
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
			execute = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p then return end\nlocal e=eventArgs\nlocal shapes={\n [6417]={561,4986,'cone',18,45}, [6418]={561,4986,'circle',12},\n [6422]={562,4999,'circle',9.6}, [6425]={562,4999,'line',47.6,12},\n [6429]={563,5012,'donut',5,50}, [6431]={564,5025,'line',53.8,8},\n}\nlocal s=shapes[e.spellID]\nif not s or p.localmapid~=s[1] or e.entityContentID~=s[2] or e.channelTimeMax<=0 then return end\nlocal boss=TensorCore.mGetEntity(e.entityID)\nif not boss or not boss.pos then return end\nlocal b=boss.pos\nlocal ms=e.channelTimeMax*1000\nlocal d=TensorCore.getStaticDrawer(0x803333FF,2)\nif s[3]=='cone' then d:addTimedCone(ms,b.x,b.y,b.z,s[4],math.rad(s[5]),b.h,0,false,true)\nelseif s[3]=='circle' then d:addTimedCircle(ms,b.x,b.y,b.z,s[4],0,false,true)\nelseif s[3]=='line' then d:addTimedRect(ms,b.x,b.y,b.z,s[4],s[5],b.h,0,false,true)\nelse\n d:addTimedDonut(ms,b.x,b.y,b.z,s[4],s[5],0,false,true)\n AnyoneCore.Shotcall('Go inside',true,3,false)\nend",
			executeType = 2,
			name = "Palace of the Dead floors 10–40: boss casts",
			uuid = "6dd8140e-b79b-5990-96da-7288fa20ea8b",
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
			eventType = 18,
			execute = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p then return end\nlocal e=eventArgs\nlocal shapes={[6419]={561,6},[6423]={562,8},[6430]={564,4},[6434]={564,8}}\nlocal s=shapes[e.aoeID]\nif not s or p.localmapid~=s[1] or not e.duration or e.duration<=0 then return end\nTensorCore.getStaticDrawer(0x803333FF,2):addTimedCircle(e.duration*1000,e.x,e.y,e.z,s[2],0,false,true)",
			executeType = 2,
			name = "Palace of the Dead floors 10–40: ground AoEs",
			uuid = "679ec881-3f8c-8a43-8406-65da1dabfe84",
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
			execute = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid<1281 or p.localmapid>1289 then return end\nlocal e=eventArgs\nlocal shapes={\n [44854]={1281,'circle',14,0},\n [44855]={1281,'circle',14,0},\n [43456]={1282,'circle',11,0},\n [43457]={1282,'circle',11,0},\n [43458]={1282,'circle',11,0},\n [43459]={1282,'circle',11,0},\n [43455]={1282,'warning',0,0},\n [39642]={1283,'donut',9,14},\n [39643]={1283,'donut',14,19},\n [39674]={1283,'donut',19,24},\n [40551]={1283,'line',60,30},\n [44927]={1283,'line',60,30},\n [42128]={1284,'warning',0,0},\n [42129]={1284,'circle',20,0},\n [45169]={1284,'circle',13,0},\n [45170]={1284,'donut',8,60},\n [43532]={1285,'circle',5,0},\n [43534]={1285,'circle',6,0},\n [43538]={1285,'quicksand',0,0},\n [44858]={1286,'line',10,10},\n [44860]={1286,'line',10,10},\n [44859]={1286,'line',30,30},\n [44861]={1286,'line',30,30},\n [43407]={1287,'line',5,10},\n [43408]={1287,'line',5,10},\n [43409]={1287,'line',5,10},\n [43410]={1287,'line',5,10},\n [43412]={1287,'line',5,10},\n [43413]={1287,'line',5,10},\n [43414]={1287,'line',5,10},\n [43415]={1287,'line',5,10},\n [43417]={1287,'donut',3,20},\n [43429]={1287,'circle',8,0},\n [43431]={1287,'warning',0,0},\n [43468]={1288,'donut',8,40},\n [43472]={1288,'circle',12,0},\n [43473]={1288,'cone',40,90},\n [44060]={1288,'circle',30,0},\n [44262]={1289,'cone',35,45},\n [44257]={1289,'line',50,10},\n [43796]={1289,'line',50,10},\n [44266]={1289,'warning',0,0},\n}\nlocal s=shapes[e.spellID]\nif not s or s[1]~=p.localmapid or e.channelTimeMax<=0 then return end\nif s[2]=='warning' or s[2]=='quicksand' then\n AnyoneCore.Shotcall(s[2]=='quicksand' and 'Use quicksand for knockback' or 'Prepare for knockback',true,3,false)\n return\nend\nlocal actor=TensorCore.mGetEntity(e.entityID)\nif not actor or not actor.pos then return end\nlocal b=actor.pos\nlocal ms=e.channelTimeMax*1000\nlocal d=TensorCore.getStaticDrawer(0x803333FF,2)\nif s[2]=='circle' then d:addTimedCircle(ms,b.x,b.y,b.z,s[3],0,false,true)\nelseif s[2]=='donut' then d:addTimedDonut(ms,b.x,b.y,b.z,s[3],s[4],0,false,true)\nelseif s[2]=='line' then d:addTimedRect(ms,b.x,b.y,b.z,s[3],s[4],b.h,0,false,true)\nelseif s[2]=='cone' then\n local heading=b.h\n if e.spellID==43473 and TensorCore.hasBuff(p,4518) then heading=heading+math.pi end\n d:addTimedCone(ms,b.x,b.y,b.z,s[3],math.rad(s[4]),heading,0,false,true)\nend",
			executeType = 2,
			name = "Pilgrim's Traverse floors 10-90: boss casts",
			uuid = "92ed9866-bc3a-5362-b121-215629b2d7a3",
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
			eventType = 18,
			execute = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid<1281 or p.localmapid>1289 then return end\nlocal e=eventArgs\nlocal shapes={[43461]={1282,6},[43464]={1282,6},[44918]={1283,4},\n [44047]={1284,5},[42131]={1284,5},[44268]={1289,6}}\nlocal s=shapes[e.aoeID]\nif not s or s[1]~=p.localmapid or not e.duration or e.duration<=0 then return end\nTensorCore.getStaticDrawer(0x803333FF,2):addTimedCircle(e.duration*1000,e.x,e.y,e.z,s[2],0,false,true)",
			executeType = 2,
			name = "Pilgrim's Traverse floors 10-90: ground AoEs",
			uuid = "428026e7-154a-0269-828e-53065834b416",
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
			eventType = 2,
			execute = "self.used=true\nlocal e=eventArgs\nif e.spellID~=44058 or not e.castPosX or not e.castPosY or not e.castPosZ then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=1281 then return end\nlocal now=Now()\nlocal sequence=data.deepDungeonLeafmash\nif not sequence or now-sequence.first>6000 then\n sequence={first=now,count=0}\n data.deepDungeonLeafmash=sequence\nend\nlocal ms=8800-200*math.min(sequence.count,2)\nsequence.count=sequence.count+1\nTensorCore.getStaticDrawer(0x803333FF,2):addTimedCircle(ms,e.castPosX,e.castPosY,e.castPosZ,15,0,false,true)",
			executeType = 2,
			name = "Pilgrim floor 10: early Leafmash circles",
			uuid = "37c9f2be-4173-c88d-800b-73afdf6ec20b",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl