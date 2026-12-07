local tbl = 
{
	[2] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "48a26818-7c55-8c1c-7c20-5bf228d04ca8",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "8697aef1-b0d2-9ea5-bf3e-9aeb24632261",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "5beca012-20ed-f9b0-a059-f8ee9d4fedee",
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
							actionLua = "local now=Now()\nlocal s=data.ucobOpeningPlummet\nif not s or now-s.started>20000 then s={started=now,nextSearch=0} data.ucobOpeningPlummet=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==1482 then s.boss=e.id boss=e break end\n end\nend\nif boss and boss.targetid and boss.targetid~=0 and boss.targetid~=boss.id then\n local target=TensorCore.mGetEntity(boss.targetid)\n if not target then self.used=true return end\n local drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\n drawer:addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							name = "Opening Plummet actual target cone",
							uuid = "af1dbe83-2b8d-37e2-a35a-b3fcfc60bd98",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] P1 Opening Plummet - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1,
				timerStartOffset = -7,
				uuid = "03689d3f-e68d-64db-9311-7e8c069e27fd",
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
							actionLua = "local s=data.ucobOpeningPlummet\nif not s then s={started=Now()} data.ucobOpeningPlummet=s end\ns.hit=true\nself.used=true",
							conditions = 
							{
								
								{
									"c52acbde-5c49-3560-b1cf-b240e4cb2ae9",
									true,
								},
							},
							name = "Opening Plummet cone hit cleanup",
							uuid = "b14af867-12f0-7b1d-ac99-02361728ec4f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9896,
							},
							uuid = "c52acbde-5c49-3560-b1cf-b240e4cb2ae9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "Opening Plummet cone hit cleanup",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 2,
				timerStartOffset = -7,
				uuid = "0dffd3de-2f70-a38f-a54a-ec70e9ec1e43",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif p and eventArgs.entityID==p.id then\n if eventArgs.markerID==117 then data.ucobOwnFireball={started=Now(),expires=Now()+9500}\n elseif eventArgs.markerID==118 then data.ucobOwnHatchPending=Now()+15000 end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"fdc3f9e7-e611-17b2-a223-8c1e49b5c4e5",
									true,
								},
							},
							name = "P1 Fireball - Personal marker tracking",
							uuid = "0ccdb5a0-e6b5-97f7-b15b-42f2ed7b8055",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							markerIDList = 
							{
								117,
								118,
							},
							name = "Fireball or Hatch",
							uuid = "fdc3f9e7-e611-17b2-a223-8c1e49b5c4e5",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] P1 Fireball - Personal marker tracking",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 205,
				timerStartOffset = -7,
				uuid = "e1684d87-7da0-f725-acef-c33fd356ed29",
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
							actionLua = "if eventArgs.entityContentID==1482 then data.ucobLHActualTwin=eventArgs.entityID end\nlocal p=TensorCore.mGetPlayer()\nif p then\n for _,id in ipairs(eventArgs.hitTargets or {}) do\n  if id==p.id then\n   if eventArgs.spellID==9903 then data.ucobOwnHatchPending=nil\n   elseif eventArgs.spellID==9900 then data.ucobOwnFireball=nil end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"53cc9a2a-8c07-ca7c-9bd6-74957fd45bee",
									true,
								},
							},
							name = "P1 Fireball - Hatch and stack resolution",
							uuid = "b4926a61-4732-07fc-8c21-aa3163fb288d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9900,
								9903,
							},
							uuid = "53cc9a2a-8c07-ca7c-9bd6-74957fd45bee",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] P1 Fireball - Hatch and stack resolution",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 205,
				timerStartOffset = -7,
				uuid = "da177695-a468-0ca7-85e8-73a30aea47db",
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
							actionLua = "local function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\ndata.ucobLHActualTwin=eventArgs.entityID\nif eventArgs.castPosX==nil or eventArgs.castPosZ==nil then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobLiquidAlert\nif not s or now-s.last>2500 then s={count=0,last=now,puddles={},own=false};data.ucobLiquidAlert=s end\nif now-s.last<150 and s.count>0 then self.used=true return end\ns.count=s.count+1;s.last=now\ns.puddles[#s.puddles+1]={x=eventArgs.castPosX,z=eventArgs.castPosZ,expires=now+30000}\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif p and (p.pos.x-eventArgs.castPosX)^2+(p.pos.z-eventArgs.castPosZ)^2<36 then s.own=true end\nlocal alertEligible\nif not data.ucobP1LHEnded then alertEligible=isFarthest() else alertEligible=R and R.current() and R.mySlot()=='R1' end\nif alertEligible then\n if s.count==1 then AnyoneCore.Shotcall('Liquid Hell, keep moving', not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\n elseif s.count==5 then AnyoneCore.Shotcall('Last puddle, move clear', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"c94dea24-611a-b610-a902-f381ecc6192f",
									true,
								},
							},
							name = "Liquid Hell - L4 volley alerts and tracking",
							uuid = "2530d4d0-a643-5819-ac3a-7897c594803f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9901,
							},
							uuid = "c94dea24-611a-b610-a902-f381ecc6192f",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] Liquid Hell - L4 volley alerts and tracking",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1230,
				timerStartOffset = -7,
				uuid = "c9970f64-34db-2a0a-86a3-fac208cada2c",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal s=data.ucobOwnFireball\nlocal p=TensorCore.mGetPlayer()\nif not s or not p or Now()>=s.expires or Now()-s.started<2000 then self.used=true return end\nif data.ucobOwnHatchPending and Now()<data.ucobOwnHatchPending then self.used=true return end\nfor _,index in ipairs({22,27,31,36}) do\n local hatch=data['ucobMultiHatch'..index]\n local pair=hatch and hatch.assignments and hatch.assignments[p.id]\n if hatch and Now()-hatch.started<25000 and pair and pair.target==p.id and pair.phase==0 then self.used=true return end\nend\nlocal lh=data.ucobLiquidAlert\nif lh and lh.own and Now()-lh.last<6500 and lh.count<5 then self.used=true return end\nlocal b=TensorCore.mGetEntity(p.targetid)\nif not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then self.used=true return end\nlocal dest={x=b.pos.x-math.sin(b.pos.h)*4,y=b.pos.y,z=b.pos.z-math.cos(b.pos.h)*4}\nif lh then\n for _,q in ipairs(lh.puddles) do\n  if Now()<q.expires and (dest.x-q.x)^2+(dest.z-q.z)^2<36 then self.used=true return end\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 Fireball - Delayed personal regroup arrow",
							uuid = "4fb877f7-5e51-90a4-b310-b115cc4d5d28",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] P1 Fireball - Delayed personal regroup arrow",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 205,
				timerStartOffset = -7,
				uuid = "c2d98204-bde2-5ad4-835c-5852f02d1afc",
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
							actionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nlocal dive=false\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then seq={9916,9915}\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) then seq={9916,9917}\nelseif t:find(\"Take fire, O hallowed moon\",1,true) then seq={9917,9916}\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) then seq={9917,9915}\nelseif t:find(\"From on high I descend, the hallowed moon to call\",1,true) then seq={9918,9916}\nelseif t:find(\"From on high I descend, the iron path to walk\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the iron path to call\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916,9920}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918,9920}\nelseif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918}\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nend\nif t:find(\"Fleeting light! 'Neath the red moon, scorch you the earth\",1,true) then seq={9921,9917};dive=true\nelseif t:find(\"Fleeting light! Amid a rain of stars, exalt you the red moon\",1,true) then seq={9920,9921};dive=true end\nif seq then\n data.ucobP1LHEnded=true\n local previous=data.ucobBeamTiming\n if not previous or previous.text~=t or Now()>=previous.expires then\n  data.ucobBeamTiming={seq=seq,step=1,text=t,dive=dive,nextAt=Now()+(dive and 14300 or 5100),expires=Now()+20000}\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"06017892-8f7d-525f-9b57-fc9925869ced",
									true,
								},
							},
							name = "Thermionic Beam - Quote timer capture",
							uuid = "afe96595-8a72-a5cc-af91-70858145767b",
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
							conditionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nreturn t:find(\"O hallowed moon\",1,true)~=nil or t:find(\"Take fire\",1,true)~=nil or t:find(\"Blazing path\",1,true)~=nil or t:find(\"From on high\",1,true)~=nil or t:find(\"From hallowed moon\",1,true)~=nil or t:find(\"Unbending iron\",1,true)~=nil or t:find(\"Fleeting light!\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Relevant Nael quote",
							uuid = "06017892-8f7d-525f-9b57-fc9925869ced",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] Thermionic Beam - Quote timer capture",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = 190,
				uuid = "d47f8702-dc12-5e1b-89c6-f50d313cc944",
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
							actionLua = "local s=data.ucobBeamTiming\nif s and Now()<s.expires and s.seq[s.step]==eventArgs.spellID then\n s.step=s.step+1;s.nextAt=Now()+(s.dive and 2300 or 3100);s.timerStep=nil\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0f3671b8-472b-2f3f-bf06-bdc046f9846d",
									true,
								},
							},
							name = "Thermionic Beam - Damage resolution",
							uuid = "14b12733-1279-f12a-b211-548e6ddff2df",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
								9920,
								9921,
							},
							uuid = "0f3671b8-472b-2f3f-bf06-bdc046f9846d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] Thermionic Beam - Damage resolution",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1230,
				timerStartOffset = -7,
				uuid = "ae4ede69-3c69-6104-81ab-bdb70f7063dc",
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
							actionLua = "local pending=data.ucobBeamTiming\nif not pending or Now()>=pending.expires or pending.seq[pending.step]~=9917 or pending.timerStep==pending.step or Now()>=pending.nextAt then self.used=true return end\nif Now()<(pending.nextTimerCheck or 0) then self.used=true return end\npending.nextTimerCheck=Now()+100\nlocal s=data.ucobBeamTiming\nlocal p=TensorCore.mGetPlayer()\nlocal dives=data.ucobNAURDives\nlocal order=p and dives and dives.order[p.id]\nif s and s.dive and dives and Now()<dives.expires and order and order>dives.locked then self.used=true return end\nif s and p and Now()<s.expires and s.seq[s.step]==9917 and s.timerStep~=s.step and Now()<s.nextAt then\n local id=p.id\n AnyoneCore.addWorldTextCountdown(s.nextAt-Now(),setmetatable({entityID=id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9)\n AnyoneCore.addTimedWorldTextOnEnt(s.nextAt-Now(),'Stack',id,0xFFFFFFFF,true,.8,2.5)\n if s.dive then AnyoneCore.Shotcall('Stack now', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n s.timerStep=s.step\nend\nself.used=true",
							name = "Thermionic Beam - Personal continuous stack timer",
							uuid = "25885782-4aff-8811-8b76-8f81b14fb1e7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] Thermionic Beam - Personal continuous stack timer",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = 190,
				uuid = "81bc8b92-d6d3-d71c-87ad-f12f9847f156",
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
							actionLua = "local pending=data.ucobBeamTiming\nif not pending or Now()>=pending.expires or pending.seq[pending.step]~=9917 then self.used=true return end\nlocal s=data.ucobBeamTiming\nlocal p=TensorCore.mGetPlayer()\nlocal dives=data.ucobNAURDives\nlocal order=p and dives and dives.order[p.id]\nif s and s.dive and dives and Now()<dives.expires and order and order>dives.locked then self.used=true return end\nif s and p and Now()<s.expires and s.seq[s.step]==9917 then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.6),2)\n d:addCircle(p.pos.x,p.pos.y,p.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							name = "Thermionic Beam - Green stack circle until hit",
							uuid = "b7142af0-7f13-ef63-a6b5-caa94462b93d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] Thermionic Beam - Green stack circle until hit",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = 190,
				uuid = "56278f1d-f2ae-2d6a-b466-74c36e7b79e2",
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
							actionLua = "local s=data.ucobPersonalTwister\nif not s then self.used=true return end\nlocal now=Now()\nif now>=s.deadline then data.ucobPersonalTwister=nil self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then data.ucobPersonalTwister=nil self.used=true return end\nlocal x,y=RenderManager:WorldToScreen({x=p.pos.x,y=p.pos.y+2.3,z=p.pos.z},true)\nif not x or not y then self.used=true return end\nlocal width,height=GUI:GetScreenSize()\nGUI:SetNextWindowPos(0,0,GUI.SetCond_Always)\nGUI:SetNextWindowSize(width,height,GUI.SetCond_Always)\nGUI:PushStyleColor(GUI.Col_WindowBg,0,0,0,0)\nlocal flags=GUI.WindowFlags_NoTitleBar+GUI.WindowFlags_NoResize+GUI.WindowFlags_NoMove+GUI.WindowFlags_NoScrollbar+GUI.WindowFlags_NoSavedSettings+GUI.WindowFlags_NoInputs+GUI.WindowFlags_NoFocusOnAppearing\nif GUI:Begin('##UCOBPersonalTwisterTimer',true,flags) then\n GUI:SetWindowFontScale(1.8)\n local text=string.format('Twister %.1f',math.max(0,(s.deadline-now)/1000))\n local w,h=GUI:CalcTextSize(text)\n GUI:AddRectFilled(x-w/2-4,y-h/2-2,x+w/2+4,y+h/2+2,0xA0000000,4)\n GUI:AddText(x-w/2,y-h/2,0xFFFFFFFF,text)\n GUI:SetWindowFontScale(1)\nend\nGUI:End();GUI:PopStyleColor();self.used=true",
							name = "Personal moving Twister countdown",
							uuid = "407874ae-76b2-876d-8124-3aa2e821c2f0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 13,
				loop = true,
				mechanicTime = 7,
				name = "Personal moving Twister countdown",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = -7,
				uuid = "a94f9d16-f251-17ce-b1c2-c2ccf5b6b28f",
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
							actionLua = "data.ucobPersonalTwister=nil\ndata.ucobDoomCWSpoken=nil\nself.used=true",
							name = "Personal Twister and first clockwise reset",
							uuid = "1ed0772c-a9eb-ece7-9ed2-453e31c405bc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 9,
				loop = true,
				mechanicTime = 7,
				name = "Personal Twister and first clockwise reset",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 1500,
				timerStartOffset = -7,
				uuid = "92c42a57-5b14-38cc-8f34-4d0b09b7c9c8",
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
							actionLua = "data.ucobPersonalTwister=nil\nself.used=true",
							name = "Personal Twister death cleanup",
							uuid = "8fb34261-80c3-019e-8805-1d4022e0aab6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 10,
				loop = true,
				mechanicTime = 7,
				name = "Personal Twister death cleanup",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = -7,
				uuid = "aa35adcf-e817-9771-a62b-ef174abe85f3",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "bd0839c8-5e5a-168b-b107-b8ec6ab0e326",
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
							actionLua = "local timer = data.ucobPersonalTwister\nif timer and timer.uuid then AnyoneCore.removeTimedWorldText(timer.uuid) end\ndata.ucobPersonalTwister = nil\nself.used=true",
							conditions = 
							{
								
								{
									"05f922a5-2d9d-62be-9f84-7da591c6ab5d",
									true,
								},
							},
							name = "Personal Twister - Clear on resolution",
							uuid = "c71cd8b8-4e15-bb9d-bca1-133a1a674380",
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
							conditionLua = "local timer=data.ucobPersonalTwister\nreturn timer ~= nil and timer.source == eventArgs.entityID and (eventArgs.spellID == 9898 or eventArgs.spellID == 9906)",
							dequeueIfLuaFalse = true,
							name = "Personal Twister - Clear on resolution",
							uuid = "05f922a5-2d9d-62be-9f84-7da591c6ab5d",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 2,
				loop = true,
				mechanicTime = 7,
				name = "[NAUR] Personal Twister - Clear on resolution",
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 977,
				timerStartOffset = -7,
				uuid = "a6baa99f-794e-78c8-9d04-dafdcf241009",
				version = 2,
			},
		},
	},
	[3] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "4cc9c923-3e31-4c07-36ca-880599a064f3",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "cfecc2f6-322c-c4b3-b179-14f075328017",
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
							actionLua = "local now=Now()\nlocal duration=eventArgs.channelTimeMax*1000\nif duration<=0 then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nlocal old=data.ucobPersonalTwister\nif not old or old.source~=eventArgs.entityID or math.abs(old.deadline-(now+duration))>500 then\n data.ucobPersonalTwister={source=eventArgs.entityID,deadline=now+duration}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"061da81f-c3ce-b8fc-8062-43f427472f9f",
									true,
								},
							},
							name = "[NAUR] P1 Twister countdown capture",
							uuid = "93ab18dc-7ddc-5904-ae67-4ea39ab18f53",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Twister or Twisting Dive",
							spellIDList = 
							{
								9898,
								9906,
							},
							uuid = "061da81f-c3ce-b8fc-8062-43f427472f9f",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] P1 Twister countdown capture",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 187,
				timerStartOffset = -13.10000038147,
				uuid = "dffcc928-6672-446f-8f15-1b7c0ed97075",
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
							actionLua = "-- [NAUR] All Twisters (2026-12-02): same red circle as the P1 opening Twister, for every Twister in the fight\n-- (P1, Quickmarch, Heavensfall, Grand Octet, P4). Same spawn event in every phase (checked in a pull log).\nlocal e=eventArgs\nif not e.entityID or type(e.x)~=\"number\" or type(e.z)~=\"number\" then return end\nlocal s=data.ucobAllTwisters\nif not s then s={spots={}} data.ucobAllTwisters=s end\ns.spots[e.entityID]={x=e.x,y=e.y or 0,z=e.z,expires=Now()+4500}\nself.used=true",
							conditions = 
							{
								
								{
									"fc069c97-329a-264b-88f9-375874096b37",
									true,
								},
							},
							name = "Capture twister",
							uuid = "bc8a76fe-3673-8483-a516-a698ed6083f6",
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
							conditionLua = "local e=eventArgs\nreturn e.entityContentID==2001168 and e.keyID==2001168 and e.type==7 and e.flags==5 and e.state==4",
							dequeueIfLuaFalse = true,
							name = "Twister ground effect",
							uuid = "fc069c97-329a-264b-88f9-375874096b37",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 29,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] All Twisters - Capture spawned twisters",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1440,
				timerStartOffset = -15,
				uuid = "b2213a11-1aa4-55a9-beed-66e00b77b436",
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
							actionLua = "local s=data.ucobAllTwisters\nlocal entity=TensorCore.mGetEntity(eventArgs.entityID)\nlocal pos=entity and entity.pos\nif not s or not pos then return end\nfor id,spot in pairs(s.spots) do\n if (spot.x-pos.x)^2+(spot.z-pos.z)^2<=0.25^2 then s.spots[id]=nil break end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9a9c0b8b-2d2b-54c5-922f-6934cc801ffa",
									true,
								},
							},
							name = "Remove twister",
							uuid = "f4431e2e-db12-7918-96e3-601f5910e9f5",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9899",
							dequeueIfLuaFalse = true,
							name = "Twister went off",
							uuid = "9a9c0b8b-2d2b-54c5-922f-6934cc801ffa",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] All Twisters - Remove triggered twister",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1440,
				timerStartOffset = -15,
				uuid = "51472399-9ce4-fbaa-9d3b-3b024902874b",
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
							actionLua = "local s=data.ucobAllTwisters\nif not s or not next(s.spots) then self.used=true return end\nlocal now=Now()\n-- Skip spots the P1 opening / Grand Octet Twister draws already show, so nothing is drawn twice.\nlocal function shown(spot)\n for _,t in ipairs({data.ucobOpeningTwisterDraw,data.ucobOctetTwisterDraw}) do\n  if t and t.spots then\n   for _,o in pairs(t.spots) do\n    if now<(o.expires or 0) and (o.x-spot.x)^2+(o.z-spot.z)^2<0.25 then return true end\n   end\n  end\n end\n return false\nend\nlocal drawer=TensorCore.getStaticDrawer(0x750000FF,2)\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nfor id,spot in pairs(s.spots) do\n if now>=spot.expires then s.spots[id]=nil\n elseif not shown(spot) then drawer:addCircle(spot.x,spot.y,spot.z,1.25,false,flags) end\nend\nself.used=true",
							name = "Draw red twister circles",
							uuid = "1798103c-c342-4941-9322-48fa575e2116",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] All Twisters - Red circles",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1440,
				timerStartOffset = -15,
				uuid = "185d2ef6-80fa-f8d3-967f-b6f552c12399",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "ec5984f1-7d92-1dbe-83ec-34e586651eb9",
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
							actionLua = "local s=data.ucobOpeningTwisterDraw\nlocal e=eventArgs\nif not s or not e.entityID or type(e.x)~=\"number\" or type(e.y)~=\"number\" or type(e.z)~=\"number\" then return end\ns.previewUntil=nil\ns.spots[e.entityID]={x=e.x,y=e.y,z=e.z,expires=Now()+4500}\nself.used=true",
							conditions = 
							{
								
								{
									"dc538d29-94da-503b-ad17-2fadf97d0b3f",
									true,
								},
							},
							name = "[LPDU] Opening Twister - Actual ground positions",
							uuid = "d1e2aab2-c487-acb9-8ba8-8a1c8254ce10",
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
							conditionLua = "local e=eventArgs\nreturn e.entityContentID==2001168 and e.keyID==2001168 and e.type==7 and e.flags==5 and e.state==4",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Opening Twister - Actual ground positions",
							uuid = "dc538d29-94da-503b-ad17-2fadf97d0b3f",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 29,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] Opening Twister - Actual ground positions",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "29e1727b-61d1-373f-825b-e695ab185745",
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
							actionLua = "local s=data.ucobOpeningTwisterDraw\nif not s then return end\nlocal now=Now()\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nif s.previewUntil and now<s.previewUntil then\n -- This is the current bait position, before the server confirms a spawn.\n local player=TensorCore.mGetPlayer()\n if player and player.alive and player.pos then\n  local p=player.pos\n  TensorCore.getStaticDrawer(0x507080FF,2):addCircle(p.x,p.y,p.z,1.25,false,flags)\n end\nend\nif next(s.spots) then\n local drawer=TensorCore.getStaticDrawer(0x750000FF,2)\n for id,spot in pairs(s.spots) do\n  if now<spot.expires then\n   drawer:addCircle(spot.x,spot.y,spot.z,1.25,false,flags)\n  else\n   s.spots[id]=nil\n  end\n end\nend\nself.used=true",
							name = "[LPDU] Opening Twister - Bait and locked circles",
							uuid = "54f4d37e-f162-9afb-99a4-89a25d481a83",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] Opening Twister - Bait and locked circles",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 6,
				timerStartOffset = -4,
				uuid = "76b9dbf3-9d67-8183-b674-db771853497d",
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
							actionLua = "local s=data.ucobOpeningTwisterDraw\nlocal entity=TensorCore.mGetEntity(eventArgs.entityID)\nlocal pos=entity and entity.pos\nif not s or not pos then return end\nfor id,spot in pairs(s.spots) do\n if (spot.x-pos.x)^2+(spot.z-pos.z)^2<=0.25^2 then s.spots[id]=nil; break end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7a6a6750-70f3-4044-8cbe-5744fe8310b4",
									true,
								},
							},
							name = "[LPDU] Opening Twister - Remove triggered circle",
							uuid = "2862b460-3c95-35fc-8988-0de9b24b5007",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9899",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Opening Twister - Remove triggered circle",
							uuid = "7a6a6750-70f3-4044-8cbe-5744fe8310b4",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 2,
				loop = true,
				mechanicTime = 13.1,
				name = "[NAUR] Opening Twister - Remove triggered circle",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 6,
				timerStartOffset = -2,
				uuid = "9b7b0c3b-2bf4-6adb-bcc6-7c72d2c1aef9",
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
							actionLua = "local duration=(eventArgs.channelTimeMax or 0)*1000\nif duration<=0 then return end\ndata.ucobOpeningTwisterDraw={previewUntil=Now()+duration+1000,spots={}}\nself.used=true",
							conditions = 
							{
								
								{
									"36040b33-6dbd-f73d-b5ad-2e1dea3c8dd8",
									true,
								},
							},
							name = "[LPDU] Opening Twister - Start bait preview",
							uuid = "3e3d6a6c-2e41-74db-9261-65ac34d6cca2",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9898",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Opening Twister - Start bait preview",
							uuid = "36040b33-6dbd-f73d-b5ad-2e1dea3c8dd8",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				mechanicTime = 13.1,
				name = "[NAUR] Opening Twister - Start bait preview",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 1,
				timerStartOffset = -4,
				uuid = "c838fc48-2bed-9940-8b90-a0dfb60b09df",
				version = 2,
			},
		},
	},
	[4] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "68a39f66-6f12-60a2-e5ee-52ec08d6f8f6",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "4ce66016-66cc-a110-8875-0728f405360a",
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
							actionLua = "data.ucobFirstFireball={target=eventArgs.entityID,expires=Now()+9000}\nself.used=true",
							conditions = 
							{
								
								{
									"9f10bb18-12cc-5429-aec5-a359eeab499d",
									true,
								},
							},
							uuid = "d8f2e911-5a1a-7b02-bfc2-3bb8884382bb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 117,
							uuid = "9f10bb18-12cc-5429-aec5-a359eeab499d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 16.3,
				name = "First Fireball marked player capture",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "8207049f-0e17-df86-a18f-a477b55bbc39",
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
							actionLua = "data.ucobFirstFireball=nil\nself.used=true",
							conditions = 
							{
								
								{
									"7a30a48f-4eed-0aed-9d64-d8564b1d3f0b",
									true,
								},
							},
							uuid = "6df82007-0b0f-a697-a7dd-b4cb7d5dba59",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9900,
							},
							uuid = "7a30a48f-4eed-0aed-9d64-d8564b1d3f0b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 16.3,
				name = "First Fireball guidance hit cleanup",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 2,
				timerStartOffset = -8,
				uuid = "9500d17f-6445-5397-a6df-959e5e00c842",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not R.isReady() or not s or Now()>=s.expires then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" and slot~=\"R1\" and slot~=\"R2\" then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest=target.pos\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							uuid = "60c69efe-92bb-87be-9b5a-d2421c26efb7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 16.3,
				name = "First Fireball DPS personal stack arrow",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 0.2,
				timerStartOffset = -4,
				uuid = "1fcc4b39-c6fb-8f7e-b74b-edc83378833c",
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
							alertPriority = 2,
							alertText = "1 healer in, 1 healer out",
							conditions = 
							{
								
								{
									"bb84d004-e7a2-0e85-b112-9b97cfcf38b4",
									true,
								},
							},
							uuid = "154db764-4146-0763-8dec-9ca74dc9a7bd",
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
							conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.NAUR_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-NAUR.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.NAUR_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nlocal slot=R.mySlot()\nlocal choice=ucobSettings.NAUR_UCOB_FirstFireballHealer or \"Unassigned\"\nif choice~=\"Unassigned\" then return false end\nreturn slot==\"H1\" or slot==\"H2\"",
							name = "healer roster slots",
							uuid = "bb84d004-e7a2-0e85-b112-9b97cfcf38b4",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 16.3,
				name = "[NAUR] First Fireball - Unassigned Healer Reminder",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1,
				timerStartOffset = -5,
				uuid = "f4e66e82-5712-6671-8ee7-c53e4720dd5e",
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
							alertPriority = 2,
							alertText = "Fireball: tanks stay out",
							conditions = 
							{
								
								{
									"adff3a99-a0a0-9349-9c31-c5561db91bcc",
									true,
								},
							},
							uuid = "0241b908-a0bc-6167-a1e4-defe1cd80a07",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nlocal slot=R.mySlot()\nreturn slot==\"T1\" or slot==\"T2\"",
							name = "tank roster slots",
							uuid = "adff3a99-a0a0-9349-9c31-c5561db91bcc",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 16.3,
				name = "First Fireball tank reminder",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1,
				timerStartOffset = -5,
				uuid = "b5166513-64cf-d60a-ae24-28d3b77b54bf",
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
							actionLua = "-- NAUR guide-arrow style (2026-11-15), shared by the TEA, UCOB, UWU and FRU testdraw profiles and saved to\n-- TensorReactions\\NaurArrowStyle.lua: every guide arrow is TEA's red arrow with a white outline, or with \"Tether\" a line\n-- from you to the spot, in the colour picked here. Scripts call data.naurSty(drawer) in front of addArrow/addTimedArrow.\nif not data.naurStyle or (data.naurStyle.version or 0) < 2 then\n local S = { version = 2 }\n S.path = GetLuaModsPath() .. [[TensorReactions\\NaurArrowStyle.lua]]\n S.NAMES = { \"Red\", \"Orange\", \"Yellow\", \"Green\", \"Cyan\", \"Blue\", \"Magenta\", \"White\" }\n S.COLORS = { Red = 0xFF0000FF, Orange = 0xFF0088FF, Yellow = 0xFF00FFFF, Green = 0xFF00FF00, Cyan = 0xFFFFFF00,\n              Blue = 0xFFFF0000, Magenta = 0xFFFF00FF, White = 0xFFFFFFFF }\n local saved = FileExists(S.path) and FileLoad(S.path)\n if type(saved) ~= \"table\" then saved = {} end\n S.style = saved.style == \"Tether\" and \"Tether\" or \"Arrow\"\n S.color = S.COLORS[saved.color] and saved.color or \"Red\"\n S.lines = {}\n function S.save()\n  FileSave(S.path, { style = S.style, color = S.color })\n end\n -- The line drawer: every colour slot is the chosen colour (a white outline slot turned the whole line white before).\n function S.line()\n  local c = S.COLORS[S.color] or 0xFF0000FF\n  local d = S.lines[c]\n  if d == nil then\n   local overlay = Argus2 and Argus2.RenderFlags and Argus2.RenderFlags.FLAG_RENDER_OVERLAY or 0\n   d = TensorCore.getCachedDrawer(c, c, c, c, 2, 0, overlay)\n   S.lines[c] = d\n  end\n  return d\n end\n -- TEA's arrow drawer; timed arrows stay red the whole time (the frame drawer fades yellow to red on timed draws).\n function S.frame()\n  if S.frameDrawer == nil then S.frameDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2) end\n  return S.frameDrawer\n end\n function S.timed()\n  if S.timedDrawer == nil then S.timedDrawer = TensorCore.getCachedDrawer(0xFF0000FF, nil, 0xFF0000FF, 0xFFFFFFFF, 2) end\n  return S.timedDrawer\n end\n -- Stands in for a script's drawer: arrows follow the style, every other call goes to the real drawer.\n local methods = {}\n function methods.addArrow(self, x, y, z, heading, length, width, tip, tipWidth, ...)\n  if S.style == \"Tether\" then\n   local reach = length + tip\n   S.line():addLine(x, y, z, x + math.sin(heading) * reach, y, z + math.cos(heading) * reach, 8, 3)\n  else\n   S.frame():addArrow(x, y, z, heading, length, width, tip, tipWidth, ...)\n  end\n end\n function methods.addTimedArrow(self, timeout, x, y, z, heading, length, width, tip, tipWidth, delay, ...)\n  if S.style == \"Tether\" then\n   local reach = length + tip\n   S.line():addTimedLine(timeout, x, y, z, x + math.sin(heading) * reach, y, z + math.cos(heading) * reach, 8, 3, delay or 0)\n  else\n   S.timed():addTimedArrow(timeout, x, y, z, heading, length, width, tip, tipWidth, delay, ...)\n  end\n end\n local meta = { __index = function(self, k)\n  if methods[k] then return methods[k] end\n  local real = rawget(self, \"real\")\n  local f = real[k]\n  if type(f) == \"function\" then\n   return function(_, ...) return f(real, ...) end\n  end\n  return f\n end }\n function S.wrap(real)\n  if real == nil then return real end\n  return setmetatable({ real = real }, meta)\n end\n -- Two compact rows for a settings window: label, then a fixed-width box at x 150 (v2, 2026-11-15: the v1 full-width boxes\n -- with long labels made the auto-sizing TEA window grow past the screen edge).\n function S.gui()\n  GUI:Separator()\n  GUI:Text(\"Guide arrows\")\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared by the TEA, UCOB and UWU draws.\") end\n  local styles = { \"Arrow\", \"Tether\" }\n  local current = S.style == \"Tether\" and 2 or 1\n  GUI:Text(\"Arrow or tether\")\n  GUI:SameLine(150)\n  GUI:PushItemWidth(138)\n  local picked = GUI:Combo(\"##NaurStyle\", current, styles)\n  GUI:PopItemWidth()\n  if picked ~= current and styles[picked] then\n   S.style = styles[picked]\n   S.save()\n  end\n  local colorIndex = 1\n  for i, name in ipairs(S.NAMES) do\n   if name == S.color then colorIndex = i end\n  end\n  GUI:Text(\"Tether colour\")\n  GUI:SameLine(150)\n  GUI:PushItemWidth(138)\n  local pickedColor = GUI:Combo(\"##NaurStyleColor\", colorIndex, S.NAMES)\n  GUI:PopItemWidth()\n  if pickedColor ~= colorIndex and S.NAMES[pickedColor] then\n   S.color = S.NAMES[pickedColor]\n   S.save()\n  end\n end\n data.naurStyle = S\n data.naurSty = S.wrap\nend\nif not NAUR_TTS then\n local path=GetLuaModsPath()..[[TensorReactions\\Settings\\NAUR-TTS.lua]]\n local v=FileExists(path) and FileLoad(path)\n NAUR_TTS={enabled=not (type(v)==\"table\" and v.enabled==false),path=path}\n function NAUR_TTS.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(NAUR_TTS.path,{enabled=NAUR_TTS.enabled})\n end\nend\n-- NAUR Party Roster (shared by the TEA/UCOB/UWU NAUR settings windows and TOP; same block in each, newest version wins).\n-- v7 (2026-11-15): the window is \"Party Roster\" (everyone's roster, not NAUR's). Seating is by role everywhere (phys R1,\n-- caster R2), except TOP (map 1122) with the NA region, which seats the caster R1 and phys ranged R2. The Region combo\n-- shows in TOP only. Everything else is as v6.\n-- Seats by NAUR rules (Regen H1, Shield H2, melee M1/M2, phys R1, caster R2), editable, saved per party.\n-- Same API as Anyone's roster; falls back to Anyone's roster when off or without 8 members.\nif not NAUR_Roster or (NAUR_Roster.version or 0) < 7 then\n local old = NAUR_Roster\n local R = { version = 7, slots = { \"T1\", \"T2\", \"H1\", \"H2\", \"M1\", \"M2\", \"R1\", \"R2\" } }\n R.folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\n R.path = R.folder .. [[NAUR-Roster.lua]]\n local saved = FileExists(R.path) and FileLoad(R.path)\n if type(saved) ~= \"table\" then saved = {} end\n R.enabled = saved.enabled ~= false\n R.REGIONS = { \"NA\", \"Elemental\", \"OCE\", \"LDPU\", \"Mana\" }\n R.region = \"NA\"\n for _, name in ipairs(R.REGIONS) do if saved.region == name then R.region = name end end\n function R.inTop() return Player ~= nil and Player.localmapid == 1122 end\n R.records = type(saved.records) == \"table\" and saved.records or {}\n R.show = old and old.show or false\n R.openedMap = old and old.openedMap\n R.lastDraw = old and old.lastDraw\n function R.save()\n  if not FolderExists(R.folder) then FolderCreate(R.folder) end\n  FileSave(R.path, { enabled = R.enabled, records = R.records, region = R.region })\n end\n local function anyone() return AnyoneCore and AnyoneCore[\"Roster\"] end\n local TANK = { [1] = true, [3] = true, [19] = true, [21] = true, [32] = true, [37] = true }\n local HEALER = { [6] = true, [24] = true, [28] = true, [33] = true, [40] = true }\n local REGEN = { [6] = true, [24] = true, [33] = true }\n local MELEE = { [2] = true, [4] = true, [20] = true, [22] = true, [29] = true, [30] = true, [34] = true, [39] = true, [41] = true }\n local PHYS = { [5] = true, [23] = true, [31] = true, [38] = true }\n local function partyList()\n  local rows = {}\n  for k, e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n   if e and e.id then\n    local key = e.guid and tostring(e.guid) or e.name\n    if key then rows[#rows + 1] = { order = tonumber(k) or e.id, id = e.id, guid = key, key = key, job = e.job, name = e.name or \"?\" } end\n   end\n  end\n  table.sort(rows, function(a, b) return a.order < b.order end)\n  return rows\n end\n function R.autofill(list)\n  local bySlot, used = {}, {}\n  local function put(slot, row) if row and not bySlot[slot] and not used[row] then bySlot[slot] = row; used[row] = true end end\n  local tanks, healers, melee, ranged = {}, {}, {}, {}\n  for _, row in ipairs(list) do\n   if TANK[row.job] then tanks[#tanks + 1] = row\n   elseif HEALER[row.job] then healers[#healers + 1] = row\n   elseif MELEE[row.job] then melee[#melee + 1] = row\n   elseif row.job then ranged[#ranged + 1] = row end\n  end\n  table.sort(healers, function(a, b)\n   local ra, rb = REGEN[a.job] and 0 or 1, REGEN[b.job] and 0 or 1\n   if ra ~= rb then return ra < rb end\n   return a.order < b.order\n  end)\n  table.sort(ranged, function(a, b)\n   local pa, pb = PHYS[a.job] and 0 or 1, PHYS[b.job] and 0 or 1\n   -- TOP with the NA region: the caster takes R1 and physical ranged R2. Everywhere else physical ranged takes R1.\n   if pa ~= pb then if R.inTop() and R.region == \"NA\" then return pa > pb end return pa < pb end\n   return a.order < b.order\n  end)\n  put(\"T1\", tanks[1]); put(\"T2\", tanks[2])\n  put(\"H1\", healers[1]); put(\"H2\", healers[2])\n  put(\"M1\", melee[1]); put(\"M2\", melee[2])\n  put(\"R1\", ranged[1]); put(\"R2\", ranged[2])\n  for _, slot in ipairs(R.slots) do\n   if not bySlot[slot] then\n    for _, row in ipairs(list) do if not used[row] then put(slot, row) break end end\n   end\n  end\n  return bySlot\n end\n function R.build()\n  local list = partyList()\n  if #list ~= 8 then return nil end\n  local keys = {}\n  for i, row in ipairs(list) do keys[i] = row.key end\n  table.sort(keys)\n  local party = table.concat(keys, \",\")\n  local rec, bySlot = R.records[party], nil\n  if type(rec) == \"table\" then\n   bySlot = {}\n   local taken = {}\n   for _, slot in ipairs(R.slots) do\n    for _, row in ipairs(list) do\n     if row.key == rec[slot] and not taken[row] then bySlot[slot] = row; taken[row] = true end\n    end\n    if not bySlot[slot] then bySlot = nil break end\n   end\n   if not bySlot then rec = nil end\n  else\n   rec = nil\n  end\n  bySlot = bySlot or R.autofill(list)\n  local s = { party = party, list = list, bySlot = bySlot, byId = {}, byKey = {}, saved = rec ~= nil, members = {} }\n  for _, slot in ipairs(R.slots) do\n   local row = bySlot[slot]\n   if not row then return nil end\n   row.slot = slot\n   s.byId[row.id] = row\n   s.byKey[row.key] = row\n   s.members[slot] = { guid = row.guid, job = row.job, name = row.name, id = row.id }\n  end\n  return s\n end\n function R.state()\n  if not R.enabled then return nil end\n  local now = os.clock()\n  if not R.cache or now - R.cache.t > 0.5 or now < R.cache.t then R.cache = { t = now, s = R.build() } end\n  return R.cache.s\n end\n function R.current() local s = R.state() if s then return s end local a = anyone() return a and a.current() end\n function R.members() local s = R.state() if s then return s.members end local a = anyone() return a and a.members() end\n function R.idOf(slot)\n  local s = R.state()\n  if s then local row = s.bySlot[slot] return row and row.id end\n  local a = anyone() return a and a.idOf(slot)\n end\n function R.entOf(slot)\n  local s = R.state()\n  if s then\n   local row = s.bySlot[slot]\n   if not row then return nil end\n   local me = TensorCore.mGetPlayer()\n   if me and me.id == row.id then return me end\n   return TensorCore.mGetEntity(row.id)\n  end\n  local a = anyone() return a and a.entOf(slot)\n end\n function R.slotOf(x)\n  local s = R.state()\n  if s then\n   local row = (type(x) == \"number\" and s.byId[x]) or s.byKey[tostring(x)]\n   return row and row.slot\n  end\n  local a = anyone() return a and a.slotOf(x)\n end\n function R.mySlot()\n  local s = R.state()\n  if s then\n   local me = TensorCore.mGetPlayer()\n   local row = me and s.byId[me.id]\n   return row and row.slot\n  end\n  local a = anyone() return a and a.mySlot()\n end\n function R.isReady()\n  local s = R.state()\n  if s then\n   for _, slot in ipairs(R.slots) do if not R.entOf(slot) then return false end end\n   return true\n  end\n  local a = anyone() return a and a.isReady()\n end\n local function recordOf(s)\n  local rec = {}\n  for _, slot in ipairs(R.slots) do rec[slot] = s.bySlot[slot].key end\n  return rec\n end\n local JOBNAME = { [1] = \"Gladiator\", [2] = \"Pugilist\", [3] = \"Marauder\", [4] = \"Lancer\", [5] = \"Archer\", [6] = \"Conjurer\",\n  [7] = \"Thaumaturge\", [19] = \"Paladin\", [20] = \"Monk\", [21] = \"Warrior\", [22] = \"Dragoon\", [23] = \"Bard\", [24] = \"WhiteMage\",\n  [25] = \"BlackMage\", [26] = \"Arcanist\", [27] = \"Summoner\", [28] = \"Scholar\", [29] = \"Rogue\", [30] = \"Ninja\", [31] = \"Machinist\",\n  [32] = \"DarkKnight\", [33] = \"Astrologian\", [34] = \"Samurai\", [35] = \"RedMage\", [36] = \"BlueMage\", [37] = \"Gunbreaker\",\n  [38] = \"Dancer\", [39] = \"Reaper\", [40] = \"Sage\", [41] = \"Viper\", [42] = \"Pictomancer\" }\n local LABEL = { T1 = \"MT\", T2 = \"OT\", H1 = \"H1\", H2 = \"H2\", M1 = \"M1\", M2 = \"M2\", R1 = \"R1\", R2 = \"R2\" }\n -- Job icons ship with the profile: LuaMods\\TensorReactions\\Images\\NAURRoster\\<Job>.png (no addon needed).\n R.icons = {}\n function R.drawIcon(job, size)\n  local path = R.icons[job]\n  if path == nil then\n   local name = JOBNAME[job]\n   path = name and (GetLuaModsPath() .. [[TensorReactions\\Images\\NAURRoster\\]] .. name .. \".png\") or false\n   if path and not FileExists(path) then path = false end\n   R.icons[job] = path\n  end\n  if path then GUI:Image(path, size, size) end\n end\n local function roleColor(slot)\n  local c = slot:sub(1, 1)\n  if c == \"T\" then return 0.45, 0.62, 1.00 elseif c == \"H\" then return 0.40, 0.82, 0.40 end\n  return 0.95, 0.38, 0.38\n end\n local function swap(s, a, b)\n  if not a or not b or a == b then return end\n  local rec = recordOf(s)\n  rec[a], rec[b] = rec[b], rec[a]\n  R.records[s.party] = rec\n  R.save()\n  R.cache = nil\n end\n function R.draw()\n  -- Open once on entering the instance: a new map, or the profile wasn't drawing for a while (we were outside).\n  local now = os.clock()\n  local map = Player and Player.localmapid\n  if map and map ~= R.openedMap then R.show = true end -- v6 (2026-11-13): auto-open only when entering the instance, not after a wipe/reset gap\n  R.openedMap = map or R.openedMap\n  R.lastDraw = now\n  if not R.show then R.drag = nil return end\n  local visible, open = GUI:Begin(\"Party Roster###NAURPartyRoster\", true, GUI.WindowFlags_AlwaysAutoResize)\n  if visible then\n   local s = R.enabled and R.state()\n   GUI:PushStyleVar(GUI.StyleVar_FrameRounding, 6)\n   GUI:PushStyleColor(GUI.Col_Button, 0.20, 0.22, 0.32, 1)\n   GUI:PushStyleColor(GUI.Col_ButtonHovered, 0.20, 0.22, 0.32, 1)\n   GUI:PushStyleColor(GUI.Col_ButtonActive, 0.20, 0.22, 0.32, 1)\n   GUI:Button(\"Roster##NAURRosterPill\")\n   GUI:PopStyleColor(3)\n   GUI:SameLine()\n   if not R.enabled then\n    GUI:Text(\"Off - the draws use Anyone's Party Roster.\")\n   elseif not s then\n    GUI:Text(\"Waiting for 8 party members (Anyone's roster until then).\")\n   elseif s.saved then\n    GUI:Text(\"Saved roster for this party.\")\n   else\n    GUI:Text(\"New party - seated by \" .. (R.inTop() and (R.region .. \" rules\") or \"role\") .. \". Confirm or adjust.\")\n   end\n   local on, onChanged = GUI:Checkbox(\"Use this roster##NAURRosterOn\", R.enabled)\n   if onChanged then R.enabled = on; R.cache = nil; R.save() end\n   if GUI:IsItemHovered() then GUI:SetTooltip(\"Off: the draws use Anyone's Party Roster.\") end\n   GUI:SameLine()\n   if GUI:Button(\"Anyone's roster##NAURRosterAnyone\") and AnyoneCore and AnyoneCore.RosterPopup and AnyoneCore.RosterPopup.openManual then\n    AnyoneCore.RosterPopup.openManual()\n   end\n   if R.inTop() then\n    GUI:PushItemWidth(120)\n    local regionIndex = 1\n    for i, name in ipairs(R.REGIONS) do if name == R.region then regionIndex = i end end\n    local pickedRegion = GUI:Combo(\"Region##NAURRosterRegion\", regionIndex, R.REGIONS)\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"TOP seating for a new party and Default Order. NA: caster R1, physical ranged R2.\\n\"\n     .. \"Elemental, OCE, LDPU, Mana: physical ranged R1 (D3), caster R2 (D4). A confirmed roster keeps its seats.\") end\n    GUI:PopItemWidth()\n    if pickedRegion ~= regionIndex and R.REGIONS[pickedRegion] then R.region = R.REGIONS[pickedRegion]; R.cache = nil; R.save() end\n   end\n   if s then\n    local W, H = 320, 34\n    local mx, my = GUI:GetMousePos()\n    local rects = {}\n    for _, slot in ipairs(R.slots) do\n     local row = s.bySlot[slot]\n     local x, y = GUI:GetCursorScreenPos()\n     rects[slot] = { x, y, x + W, y + H }\n     local over = R.drag and R.drag ~= slot and mx and mx >= x and mx <= x + W and my >= y and my <= y + H\n     local base = (R.drag == slot and 0.24) or (over and 0.30) or 0.14\n     GUI:PushStyleColor(GUI.Col_Button, base, base, base + 0.03, 1)\n     GUI:PushStyleColor(GUI.Col_ButtonHovered, 0.20, 0.20, 0.24, 1)\n     GUI:PushStyleColor(GUI.Col_ButtonActive, 0.24, 0.24, 0.28, 1)\n     GUI:Button(\"##NAURRosterRow\" .. slot, W, H)\n     GUI:PopStyleColor(3)\n     if GUI:IsItemActive() and GUI:IsMouseDragging(0) then R.drag = R.drag or slot end\n     if GUI:IsItemHovered() and not R.drag then GUI:SetTooltip(row.name) end\n     if GUI:IsItemClicked(1) then R.pick = slot; GUI:OpenPopup(\"NAURRosterPick\") end\n     local r, g, b = roleColor(slot)\n     GUI:SetCursorScreenPos(x + 14, y + 9)\n     GUI:TextColored(r, g, b, 1, LABEL[slot])\n     if row.job then\n      GUI:SetCursorScreenPos(x + 50, y + 4)\n      R.drawIcon(row.job, 26)\n     end\n     GUI:SetCursorScreenPos(x + 88, y + 9)\n     GUI:Text(JOBNAME[row.job] or tostring(row.job))\n     GUI:SetCursorScreenPos(x, y + H + 5)\n    end\n    GUI:Dummy(W, 1)\n    if R.drag and not GUI:IsMouseDown(0) then\n     for slot, rc in pairs(rects) do\n      if mx and mx >= rc[1] and mx <= rc[3] and my >= rc[2] and my <= rc[4] then swap(s, R.drag, slot) break end\n     end\n     R.drag = nil\n    end\n    if GUI:BeginPopup(\"NAURRosterPick\") then\n     GUI:Text((LABEL[R.pick] or \"?\") .. \" is:\")\n     for _, row in ipairs(s.list) do\n      local a, c = GUI:Selectable((JOBNAME[row.job] or \"?\") .. \"  \" .. row.name .. \"##NAURPick\" .. row.key, row.slot == R.pick)\n      if (c == nil and a) or c then swap(s, R.pick, row.slot); GUI:CloseCurrentPopup() end\n     end\n     GUI:EndPopup()\n    end\n    if GUI:Button(\"Default Order##NAURRosterAuto\", 104, 26) then R.records[s.party] = nil; R.save(); R.cache = nil end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Forget this party's saved roster and seat by role (TOP: by the Region).\") end\n    GUI:SameLine()\n    if GUI:Button(\"Confirm##NAURRosterSave\", 104, 26) then R.records[s.party] = recordOf(s); R.save(); R.cache = nil; R.show = false; R.drag = nil end\n    GUI:SameLine()\n    if GUI:Button(\"Show labels##NAURRosterLabels\", 104, 26) and AnyoneCore and AnyoneCore.addTimedWorldTextOnEnt then\n     for _, slot in ipairs(R.slots) do AnyoneCore.addTimedWorldTextOnEnt(5000, LABEL[slot], s.bySlot[slot].id, 0xFFFFFFFF, true, 1.8, 0.3) end\n    end\n    GUI:TextColored(0.55, 0.55, 0.6, 1, \"Drag a row onto another to swap. Right-click for a direct pick.\")\n   end\n   GUI:PopStyleVar(1)\n  end\n  GUI:End()\n  if open == false then R.show = false; R.drag = nil end\n end\n setmetatable(R, { __index = function(_, k) local a = anyone() return a and a[k] end })\n NAUR_Roster = R\nend\nNAUR_Roster.draw()\n\n-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.NAUR_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-NAUR.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.NAUR_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal settings=rootSettings and rootSettings.values\nif not settings then return end\n-- Keep-open option (2026-11-23): the window is drawn before the pull and through the first 15s as before; with\n-- \"Keep this window open\" on, it stays up for the whole fight (the reaction range now covers the fight).\nif settings.NAUR_UCOB_KeepWindowOpen~=true and (TensorReactions_CurrentTimer or 0)>15 then self.used=true return end\nif not data.ucobAssignmentGuiOptions then\n data.ucobAssignmentGuiOptions={healer={\"Unassigned\",\"In\",\"Out\"},tower={\"Unassigned\",\"Close\",\"Far\"}}\nend\nlocal options=data.ucobAssignmentGuiOptions\nlocal healer=settings.NAUR_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal slot=R and R.current() and R.mySlot() or nil\nlocal defaultTower=(slot==\"M1\" or slot==\"M2\") and \"Close\" or (slot==\"R1\" or slot==\"R2\") and \"Far\" or nil\noptions.tower[1]=\"Auto: any (NAUR)\"\nlocal tower=settings.NAUR_UCOB_BlackfireTower or \"Unassigned\"\nlocal hi=healer==\"In\" and 2 or healer==\"Out\" and 3 or 1\nlocal ti=tower==\"Close\" and 2 or tower==\"Far\" and 3 or 1\nlocal visible=GUI:Begin(\"[NAUR] UCOB - Assignments\",true,GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n settings.NAUR_UCOB_KeepWindowOpen=GUI:Checkbox(\"Keep this window open##UCOBKeepOpen\",settings.NAUR_UCOB_KeepWindowOpen==true)\n if GUI:IsItemHovered() then GUI:SetTooltip(\"On: this window stays open for the whole fight.\\nOff: it only shows before the pull and in the first 15s.\") end\n local naurTTS=GUI:Checkbox(\"Voice callouts (TTS)##NAURTTS\",NAUR_TTS.enabled)\n if naurTTS~=NAUR_TTS.enabled then NAUR_TTS.enabled=naurTTS;NAUR_TTS.save() end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared by the TEA, UCOB and UWU NAUR draws. Off: callouts stay on screen, no voice.\") end\n if GUI:Button(\"Open Party Roster##NAURRoster\") then NAUR_Roster.show = true end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Opens the NAUR party roster (seated by NAUR rules; editable).\") end\n settings.NAUR_UCOB_AutoTarget=GUI:Checkbox(\"Automatic targeting##UCOBAutoTarget\",settings.NAUR_UCOB_AutoTarget~=false)\n if GUI:IsItemHovered()then GUI:SetTooltip(\"Target attackable enemies at the existing phase/return windows. Automatically yields when the UCOB AutoSim profile owns targeting. This does not disable draws, assignments, potions or mitigation.\")end\n if (data.ucobRPRAutoSim or data.ucobBRDAutoSim or data.ucobBLMAutoSim) then GUI:Text(\"Targeting managed by AutoSim\")end\n GUI:PushItemWidth(150)\n GUI:Text(\"P1 Healer Fireball - DPS targeted\")\n if GUI:IsItemHovered() then\n  GUI:SetTooltip(\"First Fireball only.\\nDPS targeted: use your chosen In/Out assignment.\\nHealer targeted: that healer goes in; the other stays out automatically.\\nUnassigned: agree which healer stays out.\\nBoth tanks stay out.\")\n end\n GUI:SameLine(255)\n local newH,changedH=GUI:Combo(\"##NAURFirstFireballHealer\",hi,options.healer)\n if newH~=hi and options.healer[newH] then settings.NAUR_UCOB_FirstFireballHealer=options.healer[newH] end\n GUI:Text(\"P3 Blackfire DPS Tower\")\n if GUI:IsItemHovered() then GUI:SetTooltip(\"NAUR: any priority for DPS towers; Auto marks both DPS towers.\\nChoose Close/Far for a personal arrow.\") end\n GUI:SameLine(255)\n local newT,changedT=GUI:Combo(\"##NAURBlackfireTower\",ti,options.tower)\n if newT~=ti and options.tower[newT] then settings.NAUR_UCOB_BlackfireTower=newT==1 and \"Unassigned\" or options.tower[newT] end\n if GUI:CollapsingHeader(\"Potions##UCOBPotionsSection\") then\n settings.NAUR_UCOB_PotionsEnabled=GUI:Checkbox(\"Enable NAUR potion schedule##UCOBPots\",settings.NAUR_UCOB_PotionsEnabled~=false)\n if GUI:IsItemHovered() then local route=settings.NAUR_UCOB_PotionSecond or \"Late Nael\"\n local secondTimes={['Late Nael']='5:40.3 (340.3s)', ['Delayed Nael']='6:08.9 (368.9s)', ['Bahamut opener']='8:32.0 (512.0s)', ['After Blackfire']='9:51.3 (591.3s)'}\n local opener=settings.NAUR_UCOB_PotionOpener~=false and \"Opener: 0:03.3 (3.3s)\" or \"Opener: disabled\"\n local secondText=secondTimes[route] and (\"Second: \"..route..\" - \"..secondTimes[route]) or \"Second: disabled / manual\"\n GUI:SetTooltip(opener..\"\\n\"..secondText..\"\\nAdds opener: 14:05.8 (845.8s)\\nLate Golden: 22:46.6 (1366.6s)\\nSynced timeline times, not elapsed pull/replay time.\\nEach window lasts 3 seconds; normal weave rules apply.\\nUnavailable items or potion cooldown can skip a window.\\nDisable duplicate potion automation in your job profile.\") end\n settings.NAUR_UCOB_PotionOpener=GUI:Checkbox(\"Opener potion##UCOBPotOpener\",settings.NAUR_UCOB_PotionOpener~=false)\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Disable for a three-potion route. Default opener: timeline 3.3s.\") end\n if not data.ucobPotionSecondOptions then data.ucobPotionSecondOptions={\"Late Nael\",\"Delayed Nael\",\"Bahamut opener\",\"After Blackfire\",\"Disabled / manual\"} end\n local potOptions=data.ucobPotionSecondOptions\n local second=settings.NAUR_UCOB_PotionSecond or \"Late Nael\"\n local secondIndex=1\n for i=1,#potOptions do if potOptions[i]==second then secondIndex=i break end end\n GUI:Text(\"Second potion window\")\n GUI:SameLine(255)\n local newSecond=GUI:Combo(\"##UCOBSecondPotion\",secondIndex,potOptions)\n if newSecond~=secondIndex and potOptions[newSecond] then settings.NAUR_UCOB_PotionSecond=potOptions[newSecond] end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Alternatives, not extra potions.\\nLate Nael 340.3 / Delayed Nael 368.9 / Bahamut opener 512.0 / After Blackfire 591.3.\\nAdds opener 845.8 and Late Golden 1366.6 remain enabled.\\nTimes are synced timeline coordinates, not seconds since pull.\\nReal cooldown or missing items can cause a window to be skipped.\") end\n end\n if GUI:CollapsingHeader(\"DPS Mitigation##UCOBDPSMitSection\") then\n  settings.NAUR_UCOB_DPSMit=GUI:Checkbox(\"Enable DPS mitigation##UCOBDPSMit\",settings.NAUR_UCOB_DPSMit~=false)\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Hotbar mitigation from the UCOB DPS mit sheet (NAUR DPS Mitigation reactions).\\nWhile on, the universal profile's party mit reactions stand down.\") end\n  settings.NAUR_UCOB_OptionalMit=GUI:Checkbox(\"Use optional mitigation##UCOBOptMit\",settings.NAUR_UCOB_OptionalMit~=false)\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Sheet entries marked optional or 'if LB2':\\nP2 Transition party mit, Nael Quote 1 Feint/Addle/Dismantle, P3 Transition party mit + shields.\\nOff: those are skipped; everything else is unchanged.\") end\n  if not data.ucobMitSlotOptions then data.ucobMitSlotOptions={\"Primary\",\"Secondary\"} end\n  local slots=data.ucobMitSlotOptions\n  local si=settings.NAUR_UCOB_MitSlot==\"Secondary\" and 2 or 1\n  GUI:Text(\"Mitigation slot\")\n  GUI:SameLine(255)\n  local newSlot=GUI:Combo(\"##UCOBMitSlot\",si,slots)\n  if newSlot~=si and slots[newSlot] then settings.NAUR_UCOB_MitSlot=slots[newSlot] end\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Primary: Feint/Addle 1 slots, Golden Feint/Addle 1/3/5, party mit + Dismantle 1/4, Quote 1.\\nSecondary: Feint/Addle 2 slots, Golden 2/4, party mit + Dismantle 2/5, Quote 2.\\nUnnumbered sheet entries are pressed by either slot (buff checks prevent overlap).\") end\n end\n if GUI:CollapsingHeader(\"Golden Exaflares##UCOBExaSection\") then\n  if not data.ucobExaModes then data.ucobExaModes={\"Rolling circles\",\"Safe area\"} end\n  local modes=data.ucobExaModes\n  local mi=settings.NAUR_UCOB_GoldenExaflares==\"Safe area\" and 2 or 1\n  GUI:Text(\"Exaflare draw\")\n  GUI:SameLine(255)\n  local nm=GUI:Combo(\"##UCOBExaMode\",mi,modes)\n  if nm~=mi and modes[nm] then settings.NAUR_UCOB_GoldenExaflares=modes[nm] end\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Rolling circles: the next three blasts of each lane (current draw).\\nSafe area: green arena with the next three blasts of each lane cut out.\") end\n end\n if GUI:CollapsingHeader(\"Automarkers##UCOBAMSection\") then\n  settings.NAUR_UCOB_AMThunder=GUI:Checkbox(\"P2 Thunder automarker##UCOBAMThunder\",settings.NAUR_UCOB_AMThunder==true)\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Marks the two Chain Lightning (Thunderstruck) players in party-list order (Lemegeton's rule).\\nNo targeting: /mk <sign> <me> or <party slot>.\\nStops if a target already has a mark it didn't place. Off by default.\") end\n  if not data.ucobAMSignOptions then data.ucobAMSignOptions={\"Attack 1\",\"Attack 2\",\"Attack 3\",\"Attack 4\",\"Attack 5\",\"Attack 6\",\"Attack 7\",\"Attack 8\",\"Bind 1\",\"Bind 2\",\"Bind 3\",\"Ignore 1\",\"Ignore 2\",\"Square\",\"Circle\",\"Cross\",\"Triangle\"} end\n  local signs=data.ucobAMSignOptions\n  local function pick(label,id,key,default)\n   local cur=settings[key] or default\n   local idx=1\n   for i=1,#signs do if signs[i]==cur then idx=i break end end\n   GUI:Text(label)\n   GUI:SameLine(255)\n   local n=GUI:Combo(id,idx,signs)\n   if n~=idx and signs[n] then settings[key]=signs[n] end\n  end\n  pick(\"First Thunder mark\",\"##UCOBAMThunder1\",\"NAUR_UCOB_AMThunder1\",\"Attack 6\")\n  pick(\"Second Thunder mark\",\"##UCOBAMThunder2\",\"NAUR_UCOB_AMThunder2\",\"Attack 7\")\n  if (settings.NAUR_UCOB_AMThunder1 or \"Attack 6\")==(settings.NAUR_UCOB_AMThunder2 or \"Attack 7\") then GUI:TextColored(1,.4,.3,1,\"Both marks are the same sign; nothing will be marked.\") end\n  settings.NAUR_UCOB_AMClear=GUI:Checkbox(\"Clear marks when Thunderstruck ends##UCOBAMClear\",settings.NAUR_UCOB_AMClear~=false)\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Clears only the marks the automarker placed.\") end\n  GUI:Text(\"Last: \"..tostring(data.ucobAM and data.ucobAM.status or \"Idle\"))\n end\n GUI:PopItemWidth()\nend\nif profileStore.error then\n GUI:Text('Could not save preferences: '..profileStore.error)\n if GUI:Button('Retry saving preferences')then profileStore.failedContent=nil;profileStore.save()end\nend\nif data.naurStyle then data.naurStyle.gui() end\nGUI:End();profileStore.save()\nself.used=true",
							name = "Assignment and potion settings",
							uuid = "a7689b1f-29f6-541f-a839-c69ff7957246",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 13,
				loop = true,
				mechanicTime = 16.3,
				name = "[NAUR] UCOB - Personal Assignment Settings",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 1440,
				timerStartOffset = -17,
				uuid = "2d4a308e-6ea4-77d9-9d6c-934086d7a583",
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
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Fireball: stack in",
							conditions = 
							{
								
								{
									"56c3e3d1-f56b-9e68-80e6-717940280ad8",
									true,
								},
							},
							uuid = "bb5c9efd-a0cc-38ec-b6d3-f17a22585d8f",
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
							conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.NAUR_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-NAUR.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.NAUR_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not s or Now()>=s.expires then return false end\nlocal slot=R.mySlot()\nif slot~=\"H1\" and slot~=\"H2\" then return false end\nlocal choice=ucobSettings.NAUR_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal targetSlot=R.slotOf(s.target)\nlocal goIn=choice==\"In\"\nif targetSlot==\"H1\" or targetSlot==\"H2\" then goIn=targetSlot==slot end\nif choice==\"Unassigned\" and targetSlot~=\"H1\" and targetSlot~=\"H2\" then return false end\nreturn goIn==true",
							name = "Resolved Healer Assignment",
							uuid = "56c3e3d1-f56b-9e68-80e6-717940280ad8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 16.3,
				name = "[NAUR] First Fireball - Healer In Guidance",
				timeRange = true,
				timelineIndex = 4,
				timerStartOffset = -8,
				uuid = "383b86e3-8264-a48b-8fa9-1596916a8d54",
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
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Fireball: stay out",
							conditions = 
							{
								
								{
									"f42143cc-6f7b-c045-8913-020744b18d15",
									true,
								},
							},
							uuid = "197fa10a-a200-4e26-a87e-9e241322da80",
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
							conditionLua = "-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.NAUR_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-NAUR.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.NAUR_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not s or Now()>=s.expires then return false end\nlocal slot=R.mySlot()\nif slot~=\"H1\" and slot~=\"H2\" then return false end\nlocal choice=ucobSettings.NAUR_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal targetSlot=R.slotOf(s.target)\nlocal goIn=choice==\"In\"\nif targetSlot==\"H1\" or targetSlot==\"H2\" then goIn=targetSlot==slot end\nif choice==\"Unassigned\" and targetSlot~=\"H1\" and targetSlot~=\"H2\" then return false end\nreturn goIn==false",
							name = "Resolved Healer Assignment",
							uuid = "f42143cc-6f7b-c045-8913-020744b18d15",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 16.3,
				name = "[NAUR] First Fireball - Healer Out Guidance",
				timeRange = true,
				timelineIndex = 4,
				timerStartOffset = -8,
				uuid = "d76b3ce4-5b0d-392a-8865-62e8f09d4926",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.NAUR_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-NAUR.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.NAUR_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobFirstFireball\nif not R or not R.current() or not s or Now()>=s.expires then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"H1\" and slot~=\"H2\" then self.used=true return end\nlocal choice=ucobSettings.NAUR_UCOB_FirstFireballHealer or \"Unassigned\"\nlocal targetSlot=R.slotOf(s.target)\nlocal goIn=choice==\"In\"\nif targetSlot==\"H1\" or targetSlot==\"H2\" then goIn=targetSlot==slot end\nif not goIn or not R.isReady() then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest=target.pos\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Healer Stack Arrow",
							uuid = "4b005849-f8c8-a4d5-a8bc-30e8406cf7ac",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 16.3,
				name = "[NAUR] First Fireball - Healer Stack Arrow",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 0.2,
				timerStartOffset = -8,
				uuid = "abb7fde8-e429-61e6-b355-671dcfde5ea5",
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
							actionLua = "-- [NAUR] Simple guide text (2026-12-02): shows what to do right now. Any guide reaction can fill data.ucobGuide each frame:\n-- {t=Now(), text=\"what to do\", label=\"spot name\", x,y,z = spot, good=true when already in place}. Hidden 0.3s after the\n-- guide stops updating it.\nlocal g=data.ucobGuide\nif not g or Now()-g.t>300 then self.used=true return end\nlocal width,height=GUI:GetScreenSize()\nGUI:SetNextWindowPos(0,0,GUI.SetCond_Always)\nGUI:SetNextWindowSize(width,height,GUI.SetCond_Always)\nGUI:PushStyleColor(GUI.Col_WindowBg,0,0,0,0)\nlocal flags=GUI.WindowFlags_NoTitleBar+GUI.WindowFlags_NoResize+GUI.WindowFlags_NoMove+GUI.WindowFlags_NoScrollbar+GUI.WindowFlags_NoSavedSettings+GUI.WindowFlags_NoInputs+GUI.WindowFlags_NoFocusOnAppearing\nif GUI:Begin('##UCOBSimpleGuide',true,flags) then\n local color=g.good and 0xFF55FF55 or 0xFF33DDFF\n -- Big instruction near the top of the screen.\n if g.text then\n  GUI:SetWindowFontScale(2.2)\n  local w,h=GUI:CalcTextSize(g.text)\n  local x,y=width/2-w/2,height*0.18\n  GUI:AddRectFilled(x-10,y-6,x+w+10,y+h+6,0xB0000000,6)\n  GUI:AddText(x,y,color,g.text)\n end\n -- Spot name floating over the spot.\n if g.label and g.x then\n  local sx,sy=RenderManager:WorldToScreen({x=g.x,y=(g.y or 0)+1.5,z=g.z},true)\n  if sx and sy then\n   GUI:SetWindowFontScale(2.0)\n   local w,h=GUI:CalcTextSize(g.label)\n   GUI:AddRectFilled(sx-w/2-6,sy-h/2-3,sx+w/2+6,sy+h/2+3,0xB0000000,4)\n   GUI:AddText(sx-w/2,sy-h/2,color,g.label)\n  end\n end\n GUI:SetWindowFontScale(1)\nend\nGUI:End();GUI:PopStyleColor()\nself.used=true\n",
							name = "Simple guide text",
							uuid = "21d3da56-9d40-d913-a271-de4259c6ac8a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 13,
				loop = true,
				mechanicTime = 16.3,
				name = "[NAUR] Simple guide text",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = 1440,
				timerStartOffset = -17,
				uuid = "98df9b17-b9a6-63f6-bf96-bce31725c9f5",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "7296952a-1baa-2568-8011-41c12368ea3a",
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
									"a27a1327-e268-f607-96e2-422355fbeaf6",
									true,
								},
								
								{
									"5648f581-8382-6165-8f4e-c6380d5b3bf7",
									true,
								},
								
								{
									"453f9e4a-aea3-944c-ac4a-b87999a41e26",
									true,
								},
								
								{
									"fb1a531d-7e38-d6b7-9cf9-8e667ce6d983",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "e536dad5-efbd-5e04-b8ec-7c2ea33e9146",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a27a1327-e268-f607-96e2-422355fbeaf6",
									true,
								},
								
								{
									"5648f581-8382-6165-8f4e-c6380d5b3bf7",
									true,
								},
								
								{
									"453f9e4a-aea3-944c-ac4a-b87999a41e26",
									true,
								},
								
								{
									"fb1a531d-7e38-d6b7-9cf9-8e667ce6d983",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "f5f87dbd-9661-785f-bdf3-ea53831caa9b",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a27a1327-e268-f607-96e2-422355fbeaf6",
									true,
								},
								
								{
									"5648f581-8382-6165-8f4e-c6380d5b3bf7",
									true,
								},
								
								{
									"453f9e4a-aea3-944c-ac4a-b87999a41e26",
									true,
								},
								
								{
									"fb1a531d-7e38-d6b7-9cf9-8e667ce6d983",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "e33a5e1a-9a3c-1751-8218-babe709ecdd1",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "a27a1327-e268-f607-96e2-422355fbeaf6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "5648f581-8382-6165-8f4e-c6380d5b3bf7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "453f9e4a-aea3-944c-ac4a-b87999a41e26",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "fb1a531d-7e38-d6b7-9cf9-8e667ce6d983",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 16.3,
				name = "[NAUR] DPS Mit - P1 Fireball 1",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "f8c4a1e1-da4c-f6a1-ba98-be91456efca5",
				version = 2,
			},
		},
	},
	[6] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "e37071e6-ae96-7cf1-ac57-3ec901e4bdc7",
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
							actionLua = "local key='ucobP1Plummet6'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "3cff94ba-a3d3-37d5-8479-125857b09380",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 27.6,
				name = "[NAUR] P1 Plummet 27.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 6,
				timerStartOffset = -3,
				uuid = "8610cde2-41d2-124e-84ea-4e705631c5bc",
				version = 2,
			},
		},
	},
	[7] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "cd1a3897-c0b0-a474-9272-1a754d230304",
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
							actionLua = "TensorCore.addAlertText(4500,\"Liquid Hell, bait edge\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Liquid Hell, bait edge\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Liquid Hell, bait edge",
							conditions = 
							{
								
								{
									"d9bc3ec5-5a89-b3b1-a711-3c046917c2f4",
									true,
								},
							},
							uuid = "933c73c2-8ab4-535b-b2ee-a9b6d7e7a52e",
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
							conditionLua = "local function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nreturn isFarthest()",
							name = "Furthest living player only",
							uuid = "d9bc3ec5-5a89-b3b1-a711-3c046917c2f4",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 32.8,
				name = "[NAUR] P1 Liquid Hell - L4 Edge Bait",
				timeRange = true,
				timelineIndex = 7,
				timerEndOffset = -1.8,
				timerStartOffset = -2.8,
				uuid = "a9f33fdf-bb56-6f11-aef5-2a1e049d1852",
				version = 2,
			},
		},
	},
	[8] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "aa38f472-b431-a916-1a89-cf983cc93502",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "436bcd0e-2f3c-098d-98f0-f01ee81a908a",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn8 and isFarthest() then AnyoneCore.Shotcall('Liquid Hell, bait edge', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobLHBaitWarn8=true end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "L4 first post-Fireball Liquid Hell edge bait",
							uuid = "ecfccc92-48f8-8ea9-b8c2-b5af1119d7d4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 36,
				name = "L4 first post-Fireball Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 8,
				timerEndOffset = -0.1,
				timerStartOffset = -5,
				uuid = "4ea4e63d-63ae-0993-8358-4bb83e866622",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "c4e28c32-6916-76a5-9836-0cbf265e1ba6",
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
									"20385c34-b654-2f04-b780-acd42ddca78f",
									true,
								},
								
								{
									"8a228da8-c82f-2f77-b41f-8f111dc54801",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "2552e332-6fa7-64f2-99e6-925b0b262059",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"20385c34-b654-2f04-b780-acd42ddca78f",
									true,
								},
								
								{
									"a3fb6b56-938a-a48e-a43c-1b4f171bac49",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "6e91ff05-c9f0-fed4-b3d9-0cf2243a0706",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "20385c34-b654-2f04-b780-acd42ddca78f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "68a41fd4-25d5-30df-a2c7-b14581bf194b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "8a228da8-c82f-2f77-b41f-8f111dc54801",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "a3fb6b56-938a-a48e-a43c-1b4f171bac49",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 36,
				name = "[NAUR] DPS Mit - P1 Fireball 2 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 8,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "195662e9-d575-7bf1-aad9-167712fc2af8",
				version = 2,
			},
		},
	},
	[10] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "8fa13a69-51ed-6125-e78b-ebb3a1e80c79",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "ed8b18a1-6b56-db89-9f3d-fa03c055978f",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn10 and isFarthest() then AnyoneCore.Shotcall('Liquid Hell, bait edge', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobLHBaitWarn10=true end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "ac0cb3f0-15bf-f712-9212-a5efa2f16405",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 47.5,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 10,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "3c23edb3-a022-2d74-82bd-897b8bd9b1d7",
				version = 2,
			},
		},
	},
	[12] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "2e007f5f-0962-cf0b-310d-3a0d0563c2ef",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "c25ca508-d6a3-fdcf-82df-e5c9b4c9254a",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\ndata.ucobFirstIntercept=nil\nif not R or not R.current() or eventArgs.entityID~=R.idOf(\"R1\") then self.used=true return end\nlocal dest=nil\nlocal count=0\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 dest={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobFirstIntercept={dest=dest,expires=Now()+12000} end\nself.used=true",
							conditions = 
							{
								
								{
									"408611d3-e757-fefd-a421-30f1e5768443",
									true,
								},
							},
							name = "First Hatch ranged intercept capture",
							uuid = "377367d3-f55f-ceba-ae6d-45d0248ace7d",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Ranged targeted, intercept\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Ranged targeted, intercept\",100) end\nself.used=true\n",
							alertPriority = 2,
							alertText = "Ranged targeted, intercept",
							conditions = 
							{
								
								{
									"408611d3-e757-fefd-a421-30f1e5768443",
									true,
								},
								
								{
									"666e65b8-e98b-636b-9dfe-cc57a7ffd318",
									true,
								},
							},
							uuid = "5f65bfea-528e-ce91-b41c-16bc9b4bbb3b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "408611d3-e757-fefd-a421-30f1e5768443",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nreturn R and R.current() and R.mySlot()==\"R2\" and eventArgs.entityID==R.idOf(\"R1\") and (function() local lh=data.ucobLiquidAlert return lh~=nil and Now()-lh.last<2500 and lh.count<5 end)()",
							dequeueIfLuaFalse = true,
							name = "Caster intercepts marked physical ranged",
							uuid = "666e65b8-e98b-636b-9dfe-cc57a7ffd318",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 56,
				name = "First Hatch ranged intercept capture",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "2d99be48-38b8-3339-98c9-f09bb4cc7153",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobFirstIntercept\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R2\" or not s or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "First Hatch caster personal intercept arrow",
							uuid = "9b737e08-f94b-97aa-abe2-d28647b99728",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 56,
				name = "First Hatch caster personal intercept arrow",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "7b871597-f702-60c6-9a6b-702fb32b2355",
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
							actionLua = "data.ucobFirstIntercept=nil\nself.used=true",
							conditions = 
							{
								
								{
									"a315ddeb-ba28-f5a2-b8ca-1da1a47629ca",
									true,
								},
							},
							name = "First Hatch intercept hit cleanup",
							uuid = "0ce4eb71-b38e-99fe-9e77-51fd349be762",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9903,
							},
							uuid = "a315ddeb-ba28-f5a2-b8ca-1da1a47629ca",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 56,
				name = "First Hatch intercept hit cleanup",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "e44d9a6d-d2fb-98d2-a8b5-8055d92d2ca9",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p or eventArgs.entityID~=p.id then self.used=true return end\ndata.ucobSingleHatch12=nil\n-- Keep the existing physical-ranged/caster interception assignment.\nif p.id==R.idOf(\"R1\") then local lh=data.ucobLiquidAlert if lh and Now()-lh.last<2500 and lh.count<5 then self.used=true return end end\nlocal count,link=0,nil\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 link={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobSingleHatch12={target=p.id,dest=link,ready=true,expires=Now()+12000} end\nself.used=true",
							conditions = 
							{
								
								{
									"0542b8c9-f9ec-c11f-812b-dc7583fc925e",
									true,
								},
							},
							name = "P1 First Hatch - Marked Player Neurolink Capture",
							uuid = "6685607b-10f1-89b9-b3ed-d56e37cd876e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "0542b8c9-f9ec-c11f-812b-dc7583fc925e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 56,
				name = "[NAUR] P1 First Hatch - Marked Player Neurolink Capture",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "10078b64-17eb-ca07-b304-11a62a2834c6",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobSingleHatch12\nif not R or not R.current() or not R.isReady() or not p or not s or s.target~=p.id or not s.ready or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 First Hatch - Marked Player Neurolink Arrow",
							uuid = "07dbc5e6-781e-cb0f-9cde-b0b3e6654148",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 56,
				name = "[NAUR] P1 First Hatch - Marked Player Neurolink Arrow",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 12,
				timerStartOffset = -16,
				uuid = "5d0d0484-efc7-16a8-bdb3-87c26ae172e6",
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
							actionLua = "for _,id in ipairs(eventArgs.hitTargets) do\n local first=data.ucobSingleHatch12\n local second=data.ucobSingleHatch15\n if first and first.target==id then data.ucobSingleHatch12=nil end\n if second and second.target==id then data.ucobSingleHatch15=nil end\n for _,index in ipairs({22,27,31,36,142,172,182}) do\n  local s=data[\"ucobMultiHatch\"..index]\n  if s and s.assignments then\n   local pair=s.assignments[id]\n   if pair then\n    if id==pair.target and pair.phase==0 then pair.phase=1\n    elseif id==pair.backup then pair.phase=2 end\n   end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"edfed3b4-899d-2fe1-ad8f-2bedcfdb4570",
									true,
								},
							},
							name = "Hatch - Native Player Hit Cleanup",
							uuid = "d5643e5f-fa20-a32e-ae5c-c662df85d35d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9903,
							},
							uuid = "edfed3b4-899d-2fe1-ad8f-2bedcfdb4570",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 56,
				name = "[NAUR] Hatch - Native Player Hit Cleanup",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 900,
				timerStartOffset = -16,
				uuid = "06826f43-d9de-3dfc-acce-13bbb0ac12b3",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"e39e479a-e6ef-eecf-ae3e-7ac6c3637cfa",
									true,
								},
							},
							uuid = "2d76ce46-87f2-514b-9f40-37309365aa58",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobSingleHatch12\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"e39e479a-e6ef-eecf-ae3e-7ac6c3637cfa",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "57163963-8304-1d03-be8b-8df989d66d6c",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobSingleHatch12\nif not s or not s.ready or s.soakAlert then return false end\nreturn s.target==p.id and Now()<s.expires",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "e39e479a-e6ef-eecf-ae3e-7ac6c3637cfa",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 56,
				name = "[NAUR] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "328271dc-9fde-84cc-a1d4-a5541b8f83cc",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"ee648df3-6ab3-0103-969a-da959ac3bebc",
									true,
								},
							},
							uuid = "0675e5a9-5c1a-7e5a-90a9-889d30b31794",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobFirstIntercept\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"ee648df3-6ab3-0103-969a-da959ac3bebc",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "4cd3253b-c4a6-8add-9a0c-f618d9668b7c",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobFirstIntercept\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nreturn R.mySlot()==\"R2\" and Now()<s.expires",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "ee648df3-6ab3-0103-969a-da959ac3bebc",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 56,
				name = "[NAUR] P1 Caster Intercept - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 12,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "859830c4-a26b-5003-a71c-9425ef53e38c",
				version = 2,
			},
		},
	},
	[13] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "80a7a434-990a-e7e0-0bda-a25a80af39c4",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "f6455f2a-7cdf-95b7-88df-0d5bb7bf689c",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn13 and isFarthest() then AnyoneCore.Shotcall('Liquid Hell, bait edge', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobLHBaitWarn13=true end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "475f5ccc-8ab2-fa0f-a16b-a6ba34f048e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 59.1,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 13,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "710900db-149a-44e2-a5d2-aa100213200d",
				version = 2,
			},
		},
	},
	[15] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "fd611aa2-80ad-0ec2-9de0-d74789658255",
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
							actionLua = "local s=data.ucobSingleHatch15\nlocal i=data.ucobSecondIntercept\nif (not s or s.ready) and (not i or i.ready) then return end\nlocal st=data.ucobHatch15Gen\nif not st or Now()-st.created>30000 then st={created=Now()};data.ucobHatch15Gen=st end\nfor _,e in pairs(TensorCore.getEntityGroupList(\"ContentID\",1482) or {}) do\n local ci=e.castinginfo\n local id=ci and ((ci.channelingid~=0 and ci.channelingid) or ci.castingid) or 0\n if id==9902 then st.casting=true elseif st.casting and not st.doneAt then st.doneAt=Now() end\n if id==9898 then st.twister=true end\nend\n-- Twister normally starts 1.0-1.1s after Generate; with none by 1.6s, go in now.\nif st.doneAt and not st.twister and Now()-st.doneAt>=1600 then\n if s then s.ready=true end\n if i then i.ready=true end\nend\n",
							name = "Release entry if no Twister",
							uuid = "042b8a9a-d848-4287-b518-cbd630c25c79",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Draws",
				eventType = 12,
				loop = true,
				mechanicTime = 77.6,
				name = "[NAUR] P1 Second Hatch - Go in without Twister",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "9784a5cd-eef6-404a-9638-7e072e74fa8b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "835efe65-e949-f9e6-b87b-28b30be7581c",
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
							actionLua = "data.ucobSecondIntercept=nil\nself.used=true",
							conditions = 
							{
								
								{
									"73e22196-fcb8-44e8-ade9-141a117ff265",
									true,
								},
							},
							name = "Second Hatch intercept hit cleanup",
							uuid = "f23a5ebb-b5d3-4dfb-853c-bf90a1ec622d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9903,
							},
							uuid = "73e22196-fcb8-44e8-ade9-141a117ff265",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch intercept hit cleanup",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "ad3ec5f9-dbf0-531c-b566-f495571408ce",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobSecondIntercept\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R2\" or not s or not s.ready or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Second Hatch caster personal intercept arrow",
							uuid = "98da4e38-5a7b-2f49-8009-6fc907c80cf0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch caster personal intercept arrow",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "f56bbfbe-bf9c-3a88-a5c0-bdaf10fe22ef",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\ndata.ucobSecondIntercept=nil\nif not R or not R.current() or eventArgs.entityID~=R.idOf(\"R1\") then self.used=true return end\nlocal dest=nil\nlocal count=0\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 dest={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobSecondIntercept={dest=dest,expires=Now()+12000,ready=false} end\nself.used=true",
							conditions = 
							{
								
								{
									"16a6d603-88f6-73a9-94e6-6b433b1a88c3",
									true,
								},
							},
							name = "Second Hatch ranged intercept capture",
							uuid = "60d3fa2e-ab68-1f53-b61f-9f39ee2fec54",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Ranged targeted, intercept\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Ranged targeted, intercept\",100) end\nself.used=true\n",
							alertPriority = 2,
							alertText = "Ranged targeted, intercept",
							conditions = 
							{
								
								{
									"16a6d603-88f6-73a9-94e6-6b433b1a88c3",
									true,
								},
								
								{
									"aea31b40-9edc-637a-901a-0f9b0760c6a7",
									true,
								},
							},
							uuid = "c8aa97d9-64b5-d95d-b7d2-2e2bf73b225d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "16a6d603-88f6-73a9-94e6-6b433b1a88c3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nreturn R and R.current() and R.mySlot()==\"R2\" and eventArgs.entityID==R.idOf(\"R1\") and (function() local lh=data.ucobLiquidAlert return lh~=nil and Now()-lh.last<2500 and lh.count<5 end)()",
							dequeueIfLuaFalse = true,
							name = "Caster intercepts marked physical ranged",
							uuid = "aea31b40-9edc-637a-901a-0f9b0760c6a7",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch ranged intercept capture",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "362a426c-4fd7-f060-a055-47cd16cb7d3b",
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
							actionLua = "local s=data.ucobSecondIntercept\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"e54239d4-b3d5-ffcf-8d89-6c1f8b9df30d",
									true,
								},
							},
							uuid = "b7cefd92-dca2-704d-ab97-d3375fc24d0a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "e54239d4-b3d5-ffcf-8d89-6c1f8b9df30d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 77.6,
				name = "Second Hatch intercept wait for Twister",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "92a0b3ea-9df1-3710-9877-851f00632ac6",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p or eventArgs.entityID~=p.id then self.used=true return end\ndata.ucobSingleHatch15=nil\n-- Keep the existing physical-ranged/caster interception assignment.\nif p.id==R.idOf(\"R1\") then local lh=data.ucobLiquidAlert if lh and Now()-lh.last<2500 and lh.count<5 then self.used=true return end end\nlocal count,link=0,nil\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==2001151 then count=count+1 link={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nif count==1 then data.ucobSingleHatch15={target=p.id,dest=link,ready=false,expires=Now()+12000} end\nself.used=true",
							conditions = 
							{
								
								{
									"586e969b-5f94-7db3-847f-eb2c80b6d8b1",
									true,
								},
							},
							name = "P1 Second Hatch - Marked Player Neurolink Capture",
							uuid = "7689c352-77f0-7ed5-a7cc-bffb0d5d0577",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "586e969b-5f94-7db3-847f-eb2c80b6d8b1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 77.6,
				name = "[NAUR] P1 Second Hatch - Marked Player Neurolink Capture",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "fbf4a3fd-b3c7-a443-90af-71217bb2e8ac",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobSingleHatch15\nif not R or not R.current() or not R.isReady() or not p or not s or s.target~=p.id or not s.ready or Now()>=s.expires then self.used=true return end\nlocal dest=s.dest\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 Second Hatch - Marked Player Neurolink Arrow",
							uuid = "6dc81c06-d96c-5c0b-9c80-50ffa595405c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 77.6,
				name = "[NAUR] P1 Second Hatch - Marked Player Neurolink Arrow",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "400c6942-0e74-16dc-ab6e-fecc86e46058",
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
							actionLua = "local s=data.ucobSingleHatch15\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"9e802bbd-e74b-99ed-995b-0635b7aac1be",
									true,
								},
							},
							name = "P1 Second Hatch - Neurolink Entry after Twister",
							uuid = "0700d9bd-8b9f-406c-bdba-0ebf4163994d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "9e802bbd-e74b-99ed-995b-0635b7aac1be",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 77.6,
				name = "[NAUR] P1 Second Hatch - Neurolink Entry after Twister",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 12,
				timerStartOffset = -8,
				uuid = "4b67eb6b-a2f0-e3f6-a2c4-f22f4e7e5563",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"465f03a9-0c2f-7d6e-9ad4-f9e7a33c553b",
									true,
								},
							},
							uuid = "5080bc36-1493-81c1-b53f-ec97910ff726",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobSingleHatch15\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"465f03a9-0c2f-7d6e-9ad4-f9e7a33c553b",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "9e43ea66-34a6-cfe7-a6f4-f1bdf124cd27",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobSingleHatch15\nif not s or not s.ready or s.soakAlert then return false end\nreturn s.target==p.id and Now()<s.expires",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "465f03a9-0c2f-7d6e-9ad4-f9e7a33c553b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 77.6,
				name = "[NAUR] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "9f57e17f-a15f-460b-aad1-e740f370177e",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"a46bebc0-3dc1-84d6-ab9a-92297d026e95",
									true,
								},
							},
							uuid = "51d7315c-d609-03a6-b53c-94748bf8bde9",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobSecondIntercept\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"a46bebc0-3dc1-84d6-ab9a-92297d026e95",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "c1547ff7-3244-bf30-af1e-fa27e2d16f6d",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobSecondIntercept\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nreturn R.mySlot()==\"R2\" and Now()<s.expires and s.ready",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "a46bebc0-3dc1-84d6-ab9a-92297d026e95",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 77.6,
				name = "[NAUR] P1 Caster Intercept - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "528003ad-6876-91af-a5d9-39225f884e74",
				version = 2,
			},
		},
	},
	[17] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "9362dedd-75de-a8c3-ba81-c89a8bb533af",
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
							actionLua = "local key='ucobP1Plummet17'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "92fb96a4-a137-a8fb-a4d9-38515b3c09bf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 86.6,
				name = "[NAUR] P1 Plummet 86.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 17,
				timerStartOffset = -3,
				uuid = "fd83eb0c-a808-6c0e-9cbe-ade6baf11b67",
				version = 2,
			},
		},
	},
	[18] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "b5df9a31-480d-e11d-0c6e-84fbef7c7b81",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "b4a85fc7-8bc6-fbf0-91fb-0f07b9147a4a",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn18 and isFarthest() then AnyoneCore.Shotcall('Liquid Hell, bait edge', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobLHBaitWarn18=true end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "b40e522c-85f7-8550-93dd-291aa812bf4e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 91.7,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 18,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "988ed957-e053-f5ae-8999-6d7bd316ab2e",
				version = 2,
			},
		},
	},
	[20] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "10b1a532-53c2-e3de-18b3-8e10207f8f82",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "d56aa158-2031-40a1-b30e-cc21b596b756",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn20 and isFarthest() then AnyoneCore.Shotcall('Liquid Hell, bait edge', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobLHBaitWarn20=true end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "5f76c91e-5795-bfef-8a10-0efee6cd43d0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 106.4,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 20,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "e31aeba1-d190-94ef-a5c8-3c14932ded8e",
				version = 2,
			},
		},
	},
	[22] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "5b1eb7f3-3d9e-a645-886c-1236b7396f12",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch22\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=true}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch22=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"fc48dd36-eca6-7f7b-a41f-b64148ba8156",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "656bbb62-35a7-ee26-838f-326e5d6830c8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "fc48dd36-eca6-7f7b-a41f-b64148ba8156",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 114.9,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -35,
				uuid = "ada3c083-ff54-6d5f-bfb8-7b0792c9d001",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch22\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Phase on the frame the Neurolink buff (1434) appears; buffs present at first assignment are ignored.\nif pair and pair.phase==0 and pair.target then\n s.preBuff=s.preBuff or {}\n local pre=s.preBuff\n if pre[pair.target]==nil then pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n if not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\nend\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "8819e831-9795-bb30-8b67-fdb6bfb79411",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 114.9,
				name = "[NAUR] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -35,
				uuid = "76b973b7-48b2-d1b7-8084-5b8aa0e1368f",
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
							actionLua = "local s=data.ucobMultiHatch22\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7f779f3c-3c13-1555-8fb8-66ee10e4b5ad",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "65d3b4f9-3a6b-b14c-b670-7a214b99689b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "7f779f3c-3c13-1555-8fb8-66ee10e4b5ad",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 114.9,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "fe5966a7-bf0c-90f4-aa94-d6bb5144708b",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"a513899a-7c5e-6d94-8f16-5adc57a7a8e4",
									true,
								},
							},
							uuid = "da2c260a-accf-9505-bfde-955bf739c509",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch22\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"a513899a-7c5e-6d94-8f16-5adc57a7a8e4",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "2e0c7a61-3382-15bf-9f86-a8f076c38e3a",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch22\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "a513899a-7c5e-6d94-8f16-5adc57a7a8e4",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 114.9,
				name = "[NAUR] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 22,
				timerEndOffset = 14,
				timerStartOffset = -35,
				uuid = "1651b65c-fd74-a7aa-9d57-c66f8eca0fc1",
				version = 2,
			},
		},
	},
	[24] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "60a3830e-3957-3c42-dd43-747ce5e7151e",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "edbecf7e-cc6c-4695-944b-1bd5157bb9a5",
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
							actionLua = "data.ucobFireball124 = {target=eventArgs.entityID, expires=Now()+9000}\nself.used=true",
							conditions = 
							{
								
								{
									"393b1f7e-b0c8-4e62-bbd9-82acefcafd38",
									true,
								},
							},
							name = "Fireball 124.6 - Capture stack target",
							uuid = "ed156b2e-5a7f-7152-88c6-fd11ff436c1b",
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
							conditionLua = "return eventArgs.markerID == 117",
							dequeueIfLuaFalse = true,
							name = "Fireball 124.6 - Capture stack target",
							uuid = "393b1f7e-b0c8-4e62-bbd9-82acefcafd38",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 4,
				mechanicTime = 124.6,
				name = "[NAUR] Fireball 124.6 - Capture stack target",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "d951715c-d497-1f15-b804-994691a7e345",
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
							actionLua = "data.ucobFireball124 = nil\nself.used=true",
							conditions = 
							{
								
								{
									"d8da5760-ebdf-8b1b-81ad-c878feaafea3",
									true,
								},
							},
							name = "Fireball 124.6 - Clear stack arrow",
							uuid = "51760212-7472-a2f4-b682-5b8d4e0b2ed5",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9900",
							dequeueIfLuaFalse = true,
							name = "Fireball 124.6 - Clear stack arrow",
							uuid = "d8da5760-ebdf-8b1b-81ad-c878feaafea3",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 2,
				mechanicTime = 124.6,
				name = "[NAUR] Fireball 124.6 - Clear stack arrow",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 3,
				timerStartOffset = -4,
				uuid = "b9310b48-c62d-8c7c-b1c4-698ba13ae299",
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
							actionLua = "local stack = data.ucobFireball124\nlocal now = Now()\nif not stack or now >= stack.expires then return end\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.alive or player.id == stack.target then return end\nlocal transition = data.ucobP1Transition\nif transition and now < transition.expires then return end\nif data.ucobOwnHatchPending and now < data.ucobOwnHatchPending then return end\nfor _, index in ipairs({22, 27, 31, 36}) do\n local hatch = data[\"ucobMultiHatch\" .. index]\n local pair = hatch and hatch.assignments and hatch.assignments[player.id]\n if pair and pair.phase == 0 and pair.target == player.id and now - hatch.started < 25000 then return end\nend\nlocal volley = data.ucobLiquidAlert\nif volley and volley.own and volley.count < 5 and now - volley.last < 6500 then return end\nlocal boss = data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\nif boss and boss.targetid == player.id then return end\nlocal target = TensorCore.mGetEntity(stack.target)\nif not target or not target.alive or not target.pos then return end\nlocal dest = target.pos\nif volley then\n for _, puddle in ipairs(volley.puddles or {}) do\n  if now < puddle.expires and (dest.x-puddle.x)^2+(dest.z-puddle.z)^2 < 36 then return end\n end\nend\nlocal p = player\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n drawer:addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),math.max(0.1,distance-tip),0.55,tip,1.1,false,flags)\nend\ndrawer:addCircle(dest.x,dest.y,dest.z,0.8,false,flags)\nself.used=true",
							name = "Fireball 124.6 - Stack player arrow",
							uuid = "c7c8ba66-f74d-de76-86e1-20e634b80205",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 124.6,
				name = "[NAUR] Fireball 124.6 - Stack player arrow",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 2,
				timerStartOffset = -4,
				uuid = "a5a8dda9-0a50-a0ba-94ab-a45b943bdddb",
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
				name = "NAUR Personal Guidance",
				uuid = "41d169a5-37d2-4e7a-af09-bc2eb5acd5a6",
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
							actionLua = "local key='ucobP1Plummet26'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "793d6598-2bcb-99b1-bb70-9716c0d426ad",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 136.6,
				name = "[NAUR] P1 Plummet 136.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 26,
				timerStartOffset = -3,
				uuid = "eae0a105-6925-b6cc-9df4-dfe87c682621",
				version = 2,
			},
		},
	},
	[27] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "62ce4921-e804-781c-b336-a18024fbbe74",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch27\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch27=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"effa5914-9155-94c7-9786-8e9f93b70e3d",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "3925ffa9-e14e-ef37-8ebc-49854de0a8a6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "effa5914-9155-94c7-9786-8e9f93b70e3d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 143.6,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "a575c0e2-8c1f-9380-879e-b5bb23b161bf",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch27\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Phase on the frame the Neurolink buff (1434) appears; buffs present at first assignment are ignored.\nif pair and pair.phase==0 and pair.target then\n s.preBuff=s.preBuff or {}\n local pre=s.preBuff\n if pre[pair.target]==nil then pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n if not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\nend\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "6ad57068-f624-7f48-93d3-f5f87f6a1732",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 143.6,
				name = "[NAUR] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "b188aed3-6fa6-2814-ae4f-75437821367e",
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
							actionLua = "local s=data.ucobMultiHatch27\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"fb85c93b-49a8-f309-9ab5-81f15a89549d",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "798e2d27-c1b5-f3aa-9f20-4f8098c3ee1f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "fb85c93b-49a8-f309-9ab5-81f15a89549d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 143.6,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "7255dea6-140f-6ea1-acd6-bedb7db37ec8",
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
							actionLua = "local s=data.ucobMultiHatch27\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"54c2ba59-d137-b636-ad07-14e970d8cc5c",
									true,
								},
							},
							name = "P1 double Hatch wait for Twister",
							uuid = "8e384172-0801-291f-bd6a-76e2b9df5fdf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "54c2ba59-d137-b636-ad07-14e970d8cc5c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 143.6,
				name = "P1 double Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "2624d721-be1f-e21c-aebf-4536e8c927f9",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"549c38b3-7af9-04e9-8337-4f383d232ad0",
									true,
								},
							},
							uuid = "09aa0d21-403b-ce57-85a9-2efa4181d1d4",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch27\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"549c38b3-7af9-04e9-8337-4f383d232ad0",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "46b34f43-f48b-bdbe-bfaf-e108057d4d01",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch27\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "549c38b3-7af9-04e9-8337-4f383d232ad0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 143.6,
				name = "[NAUR] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "e3353512-68d7-d055-90e3-39ea3bc9b49d",
				version = 2,
			},
		},
	},
	[29] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "8ccacaf2-0f38-8dfd-a0bf-5aa516bde0a7",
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
							actionLua = "local key='ucobP1Plummet29'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "f79e02ac-2464-81bc-87c2-02b69ee9a0c9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 151.6,
				name = "[NAUR] P1 Plummet 151.6 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 29,
				timerStartOffset = -3,
				uuid = "d8fc914a-2f54-ebea-a947-1d9f5076a240",
				version = 2,
			},
		},
	},
	[30] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "1a27cd9b-eee1-0e57-7399-dd61d108332b",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "c202e058-0641-f0e3-9bc8-3a7a96f68097",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function isFarthest()\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if not R or not R.current() or not R.isReady() or not p or p.hp.current<=0 then return false end\n local b=TensorCore.mGetEntity(p.targetid)\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then\n  b=data.ucobLHActualTwin and TensorCore.mGetEntity(data.ucobLHActualTwin)\n end\n if not b or b.contentid~=1482 or Argus.getEntityModel(b)~=8159 then return false end\n local d=(p.pos.x-b.pos.x)^2+(p.pos.z-b.pos.z)^2\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.id~=p.id and e.hp.current>0 and (e.pos.x-b.pos.x)^2+(e.pos.z-b.pos.z)^2>d+.01 then return false end\n end\n return true\nend\nif not data.ucobLHBaitWarn30 and isFarthest() then AnyoneCore.Shotcall('Liquid Hell, bait edge', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobLHBaitWarn30=true end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() or R.mySlot()~=\"R1\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nif distance<0.5 then self.used=true return end\nlocal dest={x=p.pos.x/distance*21,y=0,z=p.pos.z/distance*21}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "L4 early Liquid Hell edge bait",
							uuid = "a0637816-c94d-c0ca-ba92-9e4975738293",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 153.8,
				name = "L4 early Liquid Hell edge bait",
				timeRange = true,
				timelineIndex = 30,
				timerEndOffset = -0.10000000149012,
				timerStartOffset = -4,
				uuid = "08eb9118-fd5d-d3f0-885d-a2c7f74d09dd",
				version = 2,
			},
		},
	},
	[31] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "41b21015-4599-a312-8bc5-b4de68ec19b8",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch31\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=true}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch31=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"af6e534e-a9ee-499d-b2cb-e241732561db",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "879042f5-983b-c1d8-973c-c0c9f32583aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "af6e534e-a9ee-499d-b2cb-e241732561db",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 162.3,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "059e2d99-5ad1-c689-91c8-045ceb7fab81",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch31\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Phase on the frame the Neurolink buff (1434) appears; buffs present at first assignment are ignored.\nif pair and pair.phase==0 and pair.target then\n s.preBuff=s.preBuff or {}\n local pre=s.preBuff\n if pre[pair.target]==nil then pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n if not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\nend\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "8953f140-edfe-c654-a144-4dbcb6ab50a0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 162.3,
				name = "[NAUR] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "2b4094f0-90e3-d162-a0a4-ef211eb6a701",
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
							actionLua = "local s=data.ucobMultiHatch31\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"e94c511c-a97a-c8a3-83d3-f7cfbad0ba17",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "df21e17d-8bfe-3dbd-a116-ca41c5b283a9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "e94c511c-a97a-c8a3-83d3-f7cfbad0ba17",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 162.3,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "84f395cf-aae0-8f86-81b3-b10b22545a7b",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"232bc068-0f7e-6c3e-b9ad-189135bd73cf",
									true,
								},
							},
							uuid = "2f5d29ab-fe2a-a150-a5ae-ae3e125f491f",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch31\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"232bc068-0f7e-6c3e-b9ad-189135bd73cf",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "5818776f-106c-8dc9-a107-7ffed78bd36e",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch31\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "232bc068-0f7e-6c3e-b9ad-189135bd73cf",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 162.3,
				name = "[NAUR] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "881ba199-bc85-12ac-971a-e88611f1bf2e",
				version = 2,
			},
		},
	},
	[33] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "b1f0e662-45d3-c74e-3909-2bac460f60b2",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[35] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "73e1d467-8086-6060-b455-bbdd4e0e9e57",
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
							actionLua = "local key='ucobP1Plummet35'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "907826c4-d4f7-2700-a09b-4f4d20b351e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 184,
				name = "[NAUR] P1 Plummet 184 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 35,
				timerStartOffset = -3,
				uuid = "3f0ef9ca-f817-16c5-8825-e6ac52fc015b",
				version = 2,
			},
		},
	},
	[36] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "bef20874-7ca1-4662-8c68-300be7b2cd71",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch36\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch36=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"5e94cb05-82c4-ba48-8324-b3c2a7f3fbd8",
									true,
								},
							},
							name = "P1 double Hatch target and link capture",
							uuid = "2ac71cc5-97cd-eec3-9819-1c3bd32fb206",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "5e94cb05-82c4-ba48-8324-b3c2a7f3fbd8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 191,
				name = "P1 double Hatch target and link capture",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "6f700bad-3d77-ced9-af70-cb424052b0c1",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal transition=data.ucobP1Transition\nif transition and Now()<transition.expires then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch36\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- Refresh only unresolved pairings; never restart the original lifetime.\nif s.assignments and Now()>=(s.nextAssignmentCheck or 0) then\n local resolved=false\n for _,pair in pairs(s.assignments) do if pair.phase>=1 then resolved=true;break end end\n if not resolved then s.assignments=nil end\n s.nextAssignmentCheck=Now()+1000\nend\nif not s.assignments then\n -- Snapshot current positions after marker settling, before locking assignments.\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=2 or #s.links<2 then self.used=true return end\n -- Compare both complete pairings using current positions after marker settling.\n -- Each player receives a separate link; Quickmarch order breaks equal-cost ties.\n local function match(ids,links)\n  -- Respect a marked player already inside a link before comparing travel.\n  for i,link in ipairs(links) do\n   local best,cost=nil,4\n   for _,id in ipairs(ids) do\n    local pos=s.positions[id]\n    local d=(pos.x-link.x)^2+(pos.z-link.z)^2\n    if d<cost then best=id;cost=d end\n   end\n   if best then\n    local other=ids[1]==best and ids[2] or ids[1]\n    if i==1 then return {best,other} else return {other,best} end\n   end\n  end\n  local function distance(id,link)\n   local p=s.positions[id]\n   local dx,dz=p.x-link.x,p.z-link.z\n   return math.sqrt(dx*dx+dz*dz)\n  end\n  local direct=distance(ids[1],links[1])+distance(ids[2],links[2])\n  local swapped=distance(ids[1],links[2])+distance(ids[2],links[1])\n  if swapped<direct-0.001 then return {ids[2],ids[1]} end\n  return {ids[1],ids[2]}\n end\n local links={}\n for i=1,2 do links[i]=s.links[i] end\n local assigned=match(marked,links)\n \n s.assignments={}\n s.nextAssignmentCheck=Now()+1000\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Phase on the frame the Neurolink buff (1434) appears; buffs present at first assignment are ignored.\nif pair and pair.phase==0 and pair.target then\n s.preBuff=s.preBuff or {}\n local pre=s.preBuff\n if pre[pair.target]==nil then pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n if not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\nend\nif not pair or pair.phase>=1 or not s.ready then self.used=true return end\nlocal link=pair.link\nlocal dest=link\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P1 double Hatch deterministic personal arrows",
							uuid = "ae70a37f-e694-51c2-bd07-329718633346",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 191,
				name = "[NAUR] P1 Double Hatch - Closest Separate Neurolinks",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "9a727dcd-18a7-175e-b499-126e99aea49f",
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
							actionLua = "local s=data.ucobMultiHatch36\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"b7f9c093-3280-1365-a353-9190cf78ed4a",
									true,
								},
							},
							name = "P1 double Hatch individual soak resolution",
							uuid = "7a0d8b78-d694-0854-83a2-bc3c2d649038",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "b7f9c093-3280-1365-a353-9190cf78ed4a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 191,
				name = "P1 double Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "61c11299-78fe-f6a8-a42d-e0b6211a52ed",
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
							actionLua = "local s=data.ucobMultiHatch36\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"77466b4b-571f-4c11-b52d-847ebcb74ea5",
									true,
								},
							},
							name = "P1 double Hatch wait for Twister",
							uuid = "7a173f18-8427-8280-be20-f557503b3cbc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "77466b4b-571f-4c11-b52d-847ebcb74ea5",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 191,
				name = "P1 double Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "b0095f6f-d305-bc03-a099-be14ea85bc4c",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"a00a48d5-9cf8-0834-8eb0-23247462ab14",
									true,
								},
							},
							uuid = "aed11611-f511-da01-a23d-4710af8e1e36",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch36\nif s then s.soakAlert=true end\nself.used=true",
							conditions = 
							{
								
								{
									"a00a48d5-9cf8-0834-8eb0-23247462ab14",
									true,
								},
							},
							name = "Soak alert used",
							uuid = "c0ed93dd-d0e4-8bac-9d8d-4072cbe724b4",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch36\nif not s or not s.ready or s.soakAlert then return false end\nlocal a=s.assignments and s.assignments[p.id]\nreturn a~=nil and a.target==p.id and a.phase==0 and Now()-s.started<25000",
							dequeueIfLuaFalse = true,
							name = "Assigned soak ready",
							uuid = "a00a48d5-9cf8-0834-8eb0-23247462ab14",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 191,
				name = "[NAUR] P1 Hatch - Enter Neurolink",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "89074660-5713-91ef-b852-c525aefe7a96",
				version = 2,
			},
		},
	},
	[38] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "5fc53c53-260d-240f-f4f0-9859f3a30e63",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "f39210c1-50b1-afc2-9b90-b7ace3f837f8",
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
							actionLua = "local key='ucobP1Plummet38'\nlocal s=data[key]\nlocal now=Now()\nif not s or now-s.started>10000 then s={started=now,nextSearch=0};data[key]=s end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList('')) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif boss and boss.targetid~=0 then\n local target=TensorCore.mGetEntity(boss.targetid)\n if target then\n  TensorCore.getStaticDrawer(0x593333FF,2):addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Actual tank frontal cone",
							uuid = "275472c0-1108-e366-a8be-92bf3494d18d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 199,
				name = "[NAUR] P1 Plummet 199 - Actual Tank Cone",
				timeRange = true,
				timelineIndex = 38,
				timerStartOffset = -3,
				uuid = "49ef9898-99c9-7b46-b940-708ec6805aff",
				version = 2,
			},
		},
	},
	[39] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "3096e088-f268-f364-af0e-4ba600069658",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "d91e4427-f44c-681b-9279-c96513c845e3",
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
							actionLua = "if eventArgs.entityContentID==1482 and not eventArgs.isTargetable then data.ucobP1Transition={expires=Now()+15000} end\nself.used=true",
							name = "P1 transition regroup capture",
							uuid = "f6bd2085-2ee6-8d6f-bf4c-8989fd33140a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 200,
				name = "P1 transition regroup capture",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -90,
				uuid = "26e1b8f4-b58e-4e9e-aa81-41024a1380a7",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.ucobP1Transition\nif not s or Now()>=s.expires then self.used=true return end\n-- Anti-flicker: the spread arrow takes over once the transition cones are known.\nlocal cones=data.ucobTransitionSlices\nif cones and Now()<cones.expires then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\n-- Stack with the party: point at the most clustered group of party members (not me): the member with\n-- the most others within 6y, then the average position of that group.\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal pts={}\nif R and R.current() and R.isReady() then\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.pos and e.id~=p.id and (not e.hp or e.hp.current>0) then pts[#pts+1]=e.pos end\n end\nelse\n for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if e and e.pos and e.id~=p.id and (not e.hp or e.hp.current>0) then pts[#pts+1]=e.pos end\n end\nend\nif #pts==0 then self.used=true return end\nlocal best,bestN=nil,-1\nfor i=1,#pts do\n local n=0\n for j=1,#pts do\n  local dx,dz=pts[i].x-pts[j].x,pts[i].z-pts[j].z\n  if dx*dx+dz*dz<=36 then n=n+1 end\n end\n if n>bestN then best,bestN=pts[i],n end\nend\nlocal sx,sz,c=0,0,0\nfor j=1,#pts do\n local dx,dz=best.x-pts[j].x,best.z-pts[j].z\n if dx*dx+dz*dz<=36 then sx,sz,c=sx+pts[j].x,sz+pts[j].z,c+1 end\nend\nlocal raw={x=sx/c,y=p.pos.y,z=sz/c}\n-- Anti-flicker: glide toward the cluster centre instead of snapping between tied groups each frame.\nlocal sm=s.smoothDest\nif not sm then sm={x=raw.x,z=raw.z};s.smoothDest=sm else sm.x=sm.x+(raw.x-sm.x)*0.12;sm.z=sm.z+(raw.z-sm.z)*0.12 end\nlocal dest={x=sm.x,y=p.pos.y,z=sm.z}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance>1.5 then\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end\nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true\n",
							name = "P1 transition D marker arrow",
							uuid = "b29e4918-c647-c932-977e-112eb7dbbb92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P1 transition regroup with party",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -90,
				uuid = "069c6fee-f73f-4ee3-a628-15bc99c3bed8",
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
							actionLua = "data.ucobP1Transition=nil\nself.used=true",
							conditions = 
							{
								
								{
									"1ea1802d-30be-7373-a7eb-2025f4ab430b",
									true,
								},
							},
							name = "P1 transition regroup knockback cleanup",
							uuid = "7f923260-0937-b4e4-9293-24a691518eae",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9912,
							},
							uuid = "1ea1802d-30be-7373-a7eb-2025f4ab430b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P1 transition regroup knockback cleanup",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -90,
				uuid = "fcb82150-a776-c4d6-8fea-c8d82ac88c08",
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
							actionLua = "data.ucobTransitionSlices={phase=0,lastBurst=0,expires=Now()+20000}\nself.used=true",
							conditions = 
							{
								
								{
									"a5e88552-7b6f-176d-964e-2400d2faa3cb",
									true,
								},
							},
							name = "P2 transition spread after knockback",
							uuid = "bca4a411-a66c-e8b7-8025-c25b7a85c64d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9912,
							},
							uuid = "a5e88552-7b6f-176d-964e-2400d2faa3cb",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 transition spread after knockback",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -90,
				uuid = "0e50ffc0-2f76-6a1f-bd96-bbc1c4038177",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobTransitionSlices\nif not R or not R.current() or not R.isReady() or not s or Now()>=s.expires then self.used=true return end\nlocal angles={T1=-22.5,H1=-67.5,M1=-112.5,R1=-157.5,T2=22.5,H2=67.5,M2=112.5,R2=157.5}\nlocal angle=angles[R.mySlot()]\nif not angle then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal now=Now()\nlocal phase=math.rad(s.phase*22.5)\nangle=(s.localAngle or math.rad(angle))+phase\nlocal function wrap(a) return (a+math.pi)%(2*math.pi)-math.pi end\nlocal px,pz=p.pos.x,p.pos.z\nlocal pr=math.sqrt(px*px+pz*pz)\nlocal pa=math.atan2(px,-pz)\nlocal cones=s.cones\nlocal threshold=math.cos(math.rad(12.25))\nlocal function safeRoute(x,z)\n for step=1,12 do\n  local t=step/12\n  local sx,sz=px+(x-px)*t,pz+(z-pz)*t\n  local radius=math.sqrt(sx*sx+sz*sz)\n  if radius<5 then return false end\n  if cones then\n   for _,c in pairs(cones) do\n    if now<c.expires then\n     local dot=(sx*c.x+sz*c.z)/radius\n     local initial=pr>0 and (px*c.x+pz*c.z)/pr or 1\n     if dot>threshold and (initial<=threshold or dot>initial+0.0001) then return false end\n    end\n   end\n  end\n end\n return true\nend\nlocal function waypoint(a)\n local delta=wrap(a-pa)\n if math.abs(delta)>math.rad(10) and pr>5 then a=pa+(delta>0 and 1 or -1)*math.rad(10) end\n return {x=math.sin(a)*18,y=0,z=-math.cos(a)*18}\nend\nlocal dest=waypoint(angle)\nif cones and not safeRoute(dest.x,dest.z) then\n local best,cost=nil,math.huge\n local ph=math.atan2(px,pz)\n for _,c in pairs(cones) do\n  if now<c.expires then\n   local h=c.heading-math.pi/8\n   local delta=wrap(h-ph)\n   local score=math.abs(delta)+(delta>0 and 0.00001 or 0)\n   if score<cost then best=h;cost=score end\n  end\n end\n if best then\n  angle=math.atan2(math.sin(best),-math.cos(best))\n  s.localAngle=angle-phase\n  dest=waypoint(angle)\n end\nend\n-- Anti-flicker: only switch the arrow on/off after the route result has held for 300ms.\nlocal safe=safeRoute(dest.x,dest.z)\nif s.arrowOn==nil then s.arrowOn=safe end\nif safe~=s.arrowOn then\n s.arrowFlipAt=s.arrowFlipAt or now\n if now-s.arrowFlipAt>=300 then s.arrowOn=safe;s.arrowFlipAt=nil end\nelse s.arrowFlipAt=nil end\nlocal showArrow=s.arrowOn\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif showArrow and distance>1.2 then\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P2 transition personal spread then clockwise arrow",
							uuid = "8b18142c-bd56-bc94-a6d7-fa5492ef2cda",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P2 transition personal spread then clockwise arrow",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -90,
				uuid = "50739a65-2a97-c759-8ef6-3c03bd38a16a",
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
							actionLua = "local s=data.ucobTransitionSlices\nif s and s.cones then s.cones[eventArgs.entityID]=nil end\nlocal now=Now()\nif s and now-s.lastBurst>1500 then\n s.lastBurst=now\n s.phase=s.phase+1\n if s.phase>=2 then data.ucobTransitionSlices=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"accac1a5-d4a0-47bd-98bb-efb1bd98e67c",
									true,
								},
							},
							name = "P2 transition rotate once per cone volley",
							uuid = "dd82e61c-01d8-17b1-9a9c-b64f5470ce00",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "accac1a5-d4a0-47bd-98bb-efb1bd98e67c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 transition rotate once per cone volley",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -90,
				uuid = "0254f835-9199-8632-b357-c0fb2bccddfe",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif R and R.current() and eventArgs.entityContentID==1482 and R.slotOf(eventArgs.targetID) then data.ucobLastTwinAggro=eventArgs.targetID end\nself.used=true",
							conditions = 
							{
								
								{
									"efcb6605-c4b8-d270-ac7d-e0dfcdbbaa6d",
									true,
								},
							},
							name = "P1 last Twintania aggro capture",
							uuid = "1dbc7920-bbcc-cc38-8fd6-7e3c95ca7e44",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9895,
							},
							uuid = "efcb6605-c4b8-d270-ac7d-e0dfcdbbaa6d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P1 last Twintania aggro capture",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -200,
				uuid = "2ec3292b-a053-977e-a893-a7014e1e24a3",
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
							actionLua = "if eventArgs.entityContentID==1482 and not eventArgs.isTargetable then\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local e=TensorCore.mGetEntity(eventArgs.entityID)\n local id=data.ucobLastTwinAggro\n if R and R.current() and e and R.slotOf(e.targetid) then id=e.targetid end\n data.ucobLandingMark={id=id,volley=0,last=0,active=false}\nend\nself.used=true",
							name = "P2 freeze last Twintania aggro",
							uuid = "594636f6-b860-2f9f-98f7-bd4d8fdc662a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 200,
				name = "P2 freeze last Twintania aggro",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "13e6936f-2bf4-2744-b674-d7f106acae35",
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
							actionLua = "local s=data.ucobLandingMark\nif s and Now()-s.last>1500 then\n s.last=Now();s.volley=s.volley+1\n if s.volley==2 then s.active=true end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"27b133d9-22fa-cf43-8d16-908cb8e486a8",
									true,
								},
							},
							name = "P2 landing target after transition cones",
							uuid = "de39b209-927d-a8cb-bbe0-bda00837b9e6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "27b133d9-22fa-cf43-8d16-908cb8e486a8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 landing target after transition cones",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "aed2c200-03fb-9449-87c1-a480f7aa4813",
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
							actionLua = "local s=data.ucobLandingMark\nif s and s.active and s.id then\n local e=TensorCore.mGetEntity(s.id)\n if e then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.15,0.65),2)\n d:addCircle(e.pos.x,e.pos.y,e.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "P2 last aggro landing target circle",
							uuid = "8160c5fe-cfcb-3314-a339-3ba43c0447ff",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "P2 last aggro landing target circle",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "dce8e4f2-f439-aabe-9efc-625c99baf6ed",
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
							actionLua = "data.ucobLandingMark=nil\ndata.ucobLastTwinAggro=nil\nself.used=true",
							conditions = 
							{
								
								{
									"e3b3828a-23f7-7db5-bde9-d0591f3e86c4",
									true,
								},
							},
							name = "P2 landing target first hit cleanup",
							uuid = "fe352ab3-6039-abcc-b023-987b8c6e2eb0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9921,
							},
							uuid = "e3b3828a-23f7-7db5-bde9-d0591f3e86c4",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "P2 landing target first hit cleanup",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 16,
				timerStartOffset = -90,
				uuid = "05b1c338-bf84-f9c5-b019-532d5295ff09",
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
							actionLua = "local s=data.ucobTransitionSlices\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif s and e then\n s.cones=s.cones or {}\n s.cones[eventArgs.entityID]={heading=e.pos.h,x=math.sin(e.pos.h),z=math.cos(e.pos.h),expires=Now()+eventArgs.channelTimeMax*1000+350}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"5c9e4c0e-24fd-3d54-9a59-32bb3ed911ca",
									true,
								},
							},
							name = "Capture active cone geometry",
							uuid = "6c72f970-d6cd-2bac-a4d5-8d11c9fdefc2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "5c9e4c0e-24fd-3d54-9a59-32bb3ed911ca",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 200,
				name = "[NAUR] P2 Opener - Active Cone Directions",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 14,
				timerStartOffset = -4,
				uuid = "cc588df0-2620-fd2a-a9e0-72250af44235",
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
							actionLua = "data.ucobP1LHEnded=true\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobOpeningMeteorTimers\nif not s or now-s.started>20000 then s={started=now,last=0,hit={},count=0,volley=0};data.ucobOpeningMeteorTimers=s end\nif now-s.last<1500 then self.used=true return end\ns.last=now;s.volley=s.volley+1\nif s.volley>2 then self.used=true return end\nlocal remaining=s.volley==1 and 1600 or 600\nfor _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n local e=R.entOf(slot)\n if e and e.hp.current>0 and not s.hit[e.id] then\n  local id=e.id\n  AnyoneCore.addWorldTextCountdown(remaining,setmetatable({entityID=id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.85)\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"a67bad36-4470-e695-b69d-8c88e9471af6",
									true,
								},
							},
							name = "P2 Opener - Meteor Stream countdowns on party",
							uuid = "ff6709cc-1f67-d36d-bb57-c9174dc488a1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9913,
							},
							uuid = "a67bad36-4470-e695-b69d-8c88e9471af6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 200,
				name = "[NAUR] P2 Opener - Meteor Stream countdowns on party",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 30,
				timerStartOffset = -15,
				uuid = "e4582766-06bc-9d67-96f3-5520b6381007",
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
							actionLua = "local s=data.ucobOpeningMeteorTimers\nif s and Now()-s.started<20000 then\n for _,id in ipairs(eventArgs.hitTargets or {}) do s.hit[id]=true end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7fda7401-8185-c8a0-9989-08ccff944abb",
									true,
								},
							},
							name = "P2 Opener - Meteor Stream target cleanup",
							uuid = "dfb1bd93-1205-aac5-bc4f-122e76da7c90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Mechanic IDs",
							spellIDList = 
							{
								9920,
							},
							uuid = "7fda7401-8185-c8a0-9989-08ccff944abb",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "[NAUR] P2 Opener - Meteor Stream target cleanup",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 30,
				timerStartOffset = -15,
				uuid = "0cb438f6-9b1c-faef-bfcf-b6a8d4323e2d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "b4c8e21f-4e0e-3969-8bcf-b99729dcc8a8",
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
									"3563b9b4-9485-0075-9fbc-07f5ac5db169",
									true,
								},
								
								{
									"36ada93b-2742-e5cd-9b89-55693a2fb48d",
									true,
								},
								
								{
									"730a9593-1f51-e133-aca8-967b61684e26",
									true,
								},
								
								{
									"5750d13f-38d3-5909-a6ae-e15e87a92e5b",
									true,
								},
								
								{
									"c6d8dc01-d26e-ba51-b0b5-d826eead5674",
									true,
								},
								
								{
									"08d63ca3-f250-27b1-b8cf-09acbfb5d4d8",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "71bf1577-1a68-e5b6-b619-42e0976ea45f",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"3563b9b4-9485-0075-9fbc-07f5ac5db169",
									true,
								},
								
								{
									"36ada93b-2742-e5cd-9b89-55693a2fb48d",
									true,
								},
								
								{
									"730a9593-1f51-e133-aca8-967b61684e26",
									true,
								},
								
								{
									"5750d13f-38d3-5909-a6ae-e15e87a92e5b",
									true,
								},
								
								{
									"c6d8dc01-d26e-ba51-b0b5-d826eead5674",
									true,
								},
								
								{
									"08d63ca3-f250-27b1-b8cf-09acbfb5d4d8",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "8b38834e-c406-ddf8-989d-361845e8319b",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"3563b9b4-9485-0075-9fbc-07f5ac5db169",
									true,
								},
								
								{
									"36ada93b-2742-e5cd-9b89-55693a2fb48d",
									true,
								},
								
								{
									"730a9593-1f51-e133-aca8-967b61684e26",
									true,
								},
								
								{
									"5750d13f-38d3-5909-a6ae-e15e87a92e5b",
									true,
								},
								
								{
									"c6d8dc01-d26e-ba51-b0b5-d826eead5674",
									true,
								},
								
								{
									"08d63ca3-f250-27b1-b8cf-09acbfb5d4d8",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "c63dd57c-07e5-522c-8fde-fb97f61430ed",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "36ada93b-2742-e5cd-9b89-55693a2fb48d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "730a9593-1f51-e133-aca8-967b61684e26",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "5750d13f-38d3-5909-a6ae-e15e87a92e5b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "c6d8dc01-d26e-ba51-b0b5-d826eead5674",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "08d63ca3-f250-27b1-b8cf-09acbfb5d4d8",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Menu toggle: DPS Mitigation > Use optional mitigation (sheet's optional / if-LB2 entries).\nlocal s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_OptionalMit~=false",
							name = "Optional Mit On",
							uuid = "3563b9b4-9485-0075-9fbc-07f5ac5db169",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 200,
				name = "[NAUR] DPS Mit - P2 Transition",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "bbd9b610-3482-1b33-b514-28084280e248",
				version = 2,
			},
		},
	},
	[40] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "3bcdee53-a356-18cc-a677-e6713ed05252",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobOpeningSpreads\nif not s or now-s.started>20000 then s={started=now,resolved={},shapes={}} data.ucobOpeningSpreads=s end\nlocal slots={\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}\nfor _,slot in ipairs(slots) do\n local e=R.entOf(slot)\n if e and not s.resolved[e.id] then\n  local safe=true\n  for _,otherSlot in ipairs(slots) do\n   local other=R.entOf(otherSlot)\n   if other and other.id~=e.id then\n    local dx,dz=e.pos.x-other.pos.x,e.pos.z-other.pos.z\n    if dx*dx+dz*dz<16 then safe=false break end\n   end\n  end\n  local color=safe and GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65) or GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65)\n  local drawer=TensorCore.getStaticDrawer(color,2)\n  -- Anti-blink (2026-12-02): keep one timed circle per player; only replace it (new one first, then delete the old) when\n  -- its colour changes or it is about to run out, so there is never a frame without a circle.\n  s.meta=s.meta or {}\n  local m=s.meta[e.id]\n  if not s.shapes[e.id] or not m or m.safe~=safe or now-m.at>700 then\n   local old=s.shapes[e.id]\n   s.shapes[e.id]=drawer:addTimedCircleOnEnt(1000,e.id,4,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n   if old then Argus.deleteTimedShape(old) end\n   s.meta[e.id]={safe=safe,at=now}\n  end\n end\nend\nself.used=true",
							name = "P2 opener Meteor Stream spacing circles",
							uuid = "4d1c93d4-0595-d9ed-887d-fadf80334c31",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 205.5,
				name = "P2 opener Meteor Stream spacing circles",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 40,
				timerEndOffset = 3.0999999046326,
				timerStartOffset = -5.5999999046326,
				uuid = "0806959d-1cbe-624b-9de6-ecce5f382c5e",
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
							actionLua = "local s=data.ucobOpeningSpreads\nif s then\n s.resolved[eventArgs.targetID]=true\n if s.shapes[eventArgs.targetID] then Argus.deleteTimedShape(s.shapes[eventArgs.targetID]) s.shapes[eventArgs.targetID]=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"691cb2f2-8052-79be-9e4b-ac3a9cf87355",
									true,
								},
							},
							name = "P2 opener Meteor Stream circle hit cleanup",
							uuid = "7703eb4f-6e35-f8eb-bd57-89f64688a4f1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9920,
							},
							uuid = "691cb2f2-8052-79be-9e4b-ac3a9cf87355",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 205.5,
				name = "P2 opener Meteor Stream circle hit cleanup",
				timeRange = true,
				timelineIndex = 40,
				timerEndOffset = 4,
				timerStartOffset = -6,
				uuid = "97a387d9-0aad-9300-90c2-2979dd2ff00b",
				version = 2,
			},
		},
	},
	[44] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "145d9560-1c52-626c-4101-0552e3461870",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "7de50f15-08ee-d0be-b96a-ed2f352faee4",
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
							actionLua = "data.ucobP2LandingRegroup={boss=eventArgs.entityID,expires=Now()+9000}\nself.used=true",
							conditions = 
							{
								
								{
									"29f8327c-e118-f47f-ab62-5595f22c8882",
									true,
								},
							},
							name = "Landing Resolved Capture",
							uuid = "267f5ddb-2213-99f3-b1ba-9478da54a1c4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9921,
							},
							uuid = "29f8327c-e118-f47f-ab62-5595f22c8882",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 211.5,
				name = "[NAUR] P2 Opener - Landing Resolved Capture",
				timeRange = true,
				timelineIndex = 44,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "c123987e-743c-ce7e-bd0b-ee277fbb70b8",
				version = 2,
			},
		},
	},
	[45] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "84b57c8b-5343-cf57-68e9-56654f85891b",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "4ae11575-ae15-fe2c-b61e-09dc71ae9e24",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal cones=data.ucobTransitionSlices\nif cones and Now()<cones.expires then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobP2LandingRegroup\nif not R or not R.current() or not R.isReady() or not p or not s or Now()>=s.expires then self.used=true return end\nlocal slot=R.mySlot()\nif not slot or slot==\"T1\" or slot==\"T2\" then self.used=true return end\nlocal b=TensorCore.mGetEntity(s.boss)\nif not b or b.contentid~=2612 then self.used=true return end\nlocal dest={x=b.pos.x-math.sin(b.pos.h)*3,y=b.pos.y,z=b.pos.z-math.cos(b.pos.h)*3}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Regroup Behind Boss - Non Tanks",
							uuid = "b5621ea9-a979-4ece-bdda-652698e4bd09",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 213.5,
				name = "[NAUR] P2 Opener - Regroup Behind Boss - Non Tanks",
				timeRange = true,
				timelineIndex = 45,
				timerEndOffset = 6.5,
				uuid = "0389878e-ad5d-bc2c-aac0-15e4b87140fb",
				version = 2,
			},
		},
	},
	[47] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "cd400ea5-14e1-e321-0447-804ba724d175",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "6710c34b-27d3-47ee-8aef-6e586e57e0aa",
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
							actionLua = "local t=eventArgs.line.line\nlocal mode=nil\nlocal nextMode=nil\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then mode=\"in\";nextMode=\"out\"\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) or t:find(\"Take fire, O hallowed moon\",1,true) or t:find(\"From on high I descend, the hallowed moon to call\",1,true) then mode=\"in\"\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) or t:find(\"From on high I descend, the iron path to walk\",1,true) then mode=\"out\" end\nif mode then\n data.ucobThunderMode={mode=mode,nextMode=nextMode}\n for id,e in pairs(EntityList(\"\")) do if e.contentid==2612 then data.ucobThunderNael=id;break end end\nend\nself.used=true",
							name = "P2 Thunder in out quote capture",
							uuid = "ad8304a3-b311-0268-9799-2428c3904769",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder in out quote capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "d9128fa6-fb6b-618d-a23f-39cdca0204b6",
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
							actionLua = "local s=data.ucobThunderMode\nif s and s.nextMode then s.mode=s.nextMode;s.nextMode=nil end\nself.used=true",
							conditions = 
							{
								
								{
									"b0dc52b5-2826-07fc-8492-9bb2195e9636",
									true,
								},
							},
							name = "P2 Thunder update after Dynamo",
							uuid = "5e7e0dda-fbf6-d156-af19-b2ea5c26aa38",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9916,
							},
							uuid = "b0dc52b5-2826-07fc-8492-9bb2195e9636",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder update after Dynamo",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "08a2ab7e-e97f-4003-8bee-8b2652f485ad",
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
							actionLua = "-- Chain Lightning (9927) finished: its hitTargets list arrives empty here (debug 2026-11-23: hits=0), so the targets\n-- are resolved by \"P2 Thunder target resolver\" from who gains Thunderstruck (466) right after this cast.\ndata.ucobThunderPending={t=Now()}\ndata.ucobThunderTargets=nil\ndata.ucobThunderTargetsParty=nil\nself.used=true\n",
							conditions = 
							{
								
								{
									"5a4c2701-ffbf-5297-9cfd-1079e8dba9ed",
									true,
								},
							},
							name = "P2 Thunder both targets capture",
							uuid = "2682927b-f603-484b-ac2e-29102c2dc628",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9927,
							},
							uuid = "5a4c2701-ffbf-5297-9cfd-1079e8dba9ed",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder both targets capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "17d2de97-5b51-f73b-ae9c-961160f28cf0",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal targets=data.ucobThunderTargets\nif not R or not R.current() or not targets then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.15,0.5),2)\nfor _,id in ipairs(targets) do\n local e=TensorCore.mGetEntity(id)\n if e and id~=R.idOf(R.mySlot()) then d:addCircle(e.pos.x,e.pos.y,e.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nif not R.isReady() then self.used=true return end\nlocal rank=nil\nfor i,id in ipairs(targets) do if id==R.idOf(R.mySlot()) then rank=i end end\nlocal s=data.ucobThunderMode\nlocal n=data.ucobThunderNael and TensorCore.mGetEntity(data.ucobThunderNael)\nif not rank or not s or not n then self.used=true return end\nlocal radius=s.mode==\"out\" and 11 or 5\nlocal side=rank==1 and -1 or 1\n-- NAUR: thunders make a Mickey Mouse shape on the side of Nael opposite the party.\nlocal cx,cz,cn=0,0,0\nfor _,sl in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local e=R.entOf(sl)\n local thunder=false\n if e then for _,id in ipairs(targets) do if id==e.id then thunder=true end end end\n if e and not thunder and e.hp and e.hp.current>0 then cx=cx+e.pos.x cz=cz+e.pos.z cn=cn+1 end\nend\nlocal ux,uz=0,-1\nif cn>0 then local ax,az=n.pos.x-cx/cn,n.pos.z-cz/cn local l=math.sqrt(ax*ax+az*az) if l>0.5 then ux,uz=ax/l,az/l end end\nlocal rx,rz=-uz,ux\nlocal dest={x=n.pos.x+(ux+side*rx)*radius*0.70710678,y=n.pos.y,z=n.pos.z+(uz+side*rz)*radius*0.70710678}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P2 Thunder circles and north personal arrows",
							uuid = "8895186c-bacf-e694-89bf-e2f46419f059",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder circles and opposite-party personal arrows",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "2a4e18a4-8585-9258-9982-dd7e0ffb21e5",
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
							actionLua = "data.ucobThunderTargets=nil\nself.used=true",
							conditions = 
							{
								
								{
									"9554450f-faa3-81e6-af93-be557b72475d",
									true,
								},
							},
							name = "P2 Thunder explosion cleanup",
							uuid = "06c060f8-fda9-2e97-8e23-3b06a78d88e5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9928,
							},
							uuid = "9554450f-faa3-81e6-af93-be557b72475d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder explosion cleanup",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "faf42297-696b-a37c-8d8c-9d7f4a651503",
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
							actionLua = "data.ucobDoomWave={started=Now(),seen=false,first=nil,warned=false}\nself.used=true",
							conditions = 
							{
								
								{
									"1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
									true,
								},
							},
							name = "Doom priority tracking",
							uuid = "6190aa6e-b85d-a3d1-97ba-a6c499281782",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(4000,\"Dodge clockwise around boss\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Dodge clockwise around boss\",100) end\nself.used=true\n",
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Dodge clockwise around boss",
							conditions = 
							{
								
								{
									"1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
									true,
								},
								
								{
									"6b9223ad-2c08-008a-b63c-c9bb0c8dc318",
									true,
								},
							},
							name = "First clockwise call (TTS)",
							uuid = "29806dbc-2060-2c9c-a3cc-fd2a5b2782b0",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Dodge clockwise around boss",
							conditions = 
							{
								
								{
									"1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
									true,
								},
								
								{
									"6b9223ad-2c08-008a-b63c-c9bb0c8dc318",
									false,
								},
							},
							name = "Later clockwise calls (text only)",
							uuid = "311c8d74-329b-1ccf-852e-8da581b85dc1",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.ucobDoomCWSpoken=true\nself.used=true",
							conditions = 
							{
								
								{
									"1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
									true,
								},
							},
							name = "Remember first clockwise call",
							uuid = "149fc2ce-93d7-d9ed-a945-f1559f618da8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9929,
							},
							uuid = "1d26f13b-1a9f-48b6-978a-ba1d69a5bc4a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return data.ucobDoomCWSpoken ~= true",
							name = "First clockwise call",
							uuid = "6b9223ad-2c08-008a-b63c-c9bb0c8dc318",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom clockwise dodge alert",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "c63b7751-9a4d-ec76-a40d-25c3927ccc41",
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
							actionLua = "local s=data.ucobDoomWave\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not s or not R or not R.current() then self.used=true return end\nlocal slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\nlocal first=nil\nlocal remaining=math.huge\nfor _,slot in ipairs(slots) do\n local id=R.idOf(slot)\n if id then\n local b=TensorCore.getBuff(id,210)\n if b and b.duration>0 and b.duration<remaining then first=id;remaining=b.duration end\n end\nend\ns.first=first;s.remaining=remaining\nif first then s.seen=true\nelseif s.seen or Now()-s.started>2500 then data.ucobDoomWave=nil end\nself.used=true",
							name = "Doom priority tracking",
							uuid = "f126103b-6394-bbb6-9836-b500ec2a3d0c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom shortest remaining duration tracking",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "ed7e2970-05e1-7f2b-a3c7-9f5e5f25cfaa",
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
							actionLua = "local s=data.ucobDoomWave\nif s and s.first then\n local e=TensorCore.mGetEntity(s.first)\n if e and TensorCore.getBuff(e,210) then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.7,0.15,1,0.8),2)\n d:addCircle(e.pos.x,e.pos.y,e.pos.z,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
							name = "Doom priority tracking",
							uuid = "7605d3d6-2b75-69a5-89d7-6c94324296eb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom purple circle shortest player only",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "dbf1d1d5-544c-93dc-b874-18f756231f8c",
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
							actionLua = "TensorCore.addAlertText(2500,\"Cleanse doom\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Cleanse doom\",100) end\nself.used=true\n",
							alertDuration = 2500,
							alertPriority = 2,
							alertText = "Cleanse doom",
							conditions = 
							{
								
								{
									"3079025d-870a-13e0-8352-44365c2a0d32",
									true,
								},
							},
							uuid = "b0cf00b8-4183-f74b-9ac2-5d74644e8d5a",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local wave=data.ucobDoomWave\nif wave then wave.warned=true end\nself.used=true",
							conditions = 
							{
								
								{
									"3079025d-870a-13e0-8352-44365c2a0d32",
									true,
								},
							},
							name = "Remember personal cleanse prompt",
							uuid = "a04bd133-4948-1ce7-bfec-ce6baa37df1a",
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
							conditionLua = "local wave=data.ucobDoomWave\nlocal s=data.ucobCleansePatches\nif not wave or wave.warned or not s then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or wave.first~=p.id or s.owner~=p.id or not TensorCore.getBuff(p,210) then return false end\nlocal q=s.patches[1]\nreturn q~=nil and Now()<q.expires",
							dequeueIfLuaFalse = true,
							name = "Own turn and blue cleanse patch",
							uuid = "3079025d-870a-13e0-8352-44365c2a0d32",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Doom personal cleanse alert",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "1b07af74-6e37-a911-a489-f0b7bf1eba1b",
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
							actionLua = "data.ucobCleansePatches={patches={},owner=nil}\nself.used=true",
							conditions = 
							{
								
								{
									"b02d25a8-b5dd-63c6-bf9c-95bfd87e77c1",
									true,
								},
							},
							name = "P2 Doom Cleanse - New Wave",
							uuid = "24d97619-8594-b0e6-9b1f-281d6313a65f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9929,
							},
							uuid = "b02d25a8-b5dd-63c6-bf9c-95bfd87e77c1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Doom Cleanse - New Wave",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "5b97623a-9c4f-a91a-bcec-030f8c670ac0",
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
							actionLua = "if eventArgs.entityContentID==2003412 and eventArgs.radius>0 and eventArgs.radius<=1.1 then\n local s=data.ucobCleansePatches\n if s then\n  local duplicate=false\n  for _,q in ipairs(s.patches) do if q.id==eventArgs.entityID then duplicate=true break end end\n  if not duplicate then s.patches[#s.patches+1]={id=eventArgs.entityID,x=eventArgs.x,y=eventArgs.y,z=eventArgs.z,expires=Now()+12000} end\n end\nend\nself.used=true",
							name = "P2 Doom Cleanse - Actual Patch Capture",
							uuid = "454f5e5d-5c1a-b6d3-98ea-d315eae7b807",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 29,
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Doom Cleanse - Actual Patch Capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "d1303b50-7091-ea0e-b202-98f7c2d1284d",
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
							actionLua = "local s=data.ucobCleansePatches\nlocal wave=data.ucobDoomWave\nif not s then self.used=true return end\nlocal first=wave and wave.first or nil\nif s.owner and s.owner~=first then table.remove(s.patches,1) end\ns.owner=first\nwhile s.patches[1] and Now()>=s.patches[1].expires do table.remove(s.patches,1) end\nself.used=true",
							name = "P2 Doom Cleanse - Priority Handoff",
							uuid = "6f0be4ab-c063-32fe-9437-21522b43f65a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Doom Cleanse - Priority Handoff",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "92f1da41-7029-a89a-b78a-0c8c984b3446",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.ucobCleansePatches\nlocal wave=data.ucobDoomWave\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or not wave or not p or not R or not R.current() or not R.isReady() or wave.first~=p.id or s.owner~=p.id or not TensorCore.getBuff(p,210) then self.used=true return end\nlocal q=s.patches[1]\nif q and Now()<q.expires then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.1,0.85,1,0.7),2)\n d:addCircle(q.x,q.y,q.z,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n local dest={x=q.x,y=q.y,z=q.z}\n local dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\n local distance=math.sqrt(dx*dx+dz*dz)\n if distance>0.8 then\n  local tip=math.min(1.5,distance*0.35)\n  local arrow=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\n   do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \n end\nend\nself.used=true",
							name = "P2 Doom Cleanse - Shortest Doom Personal Patch",
							uuid = "0bbb9009-6544-b9d9-b1a0-bd5caaf95c29",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Doom Cleanse - Shortest Doom Personal Patch",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "52d84831-072a-ce13-b05d-e5d09a711614",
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
							actionLua = "data.ucobNAURDragons={slots={},count=0}\ndata.ucobNAURDives=nil\nself.used=true",
							conditions = 
							{
								
								{
									"78d9b514-16e5-3a18-b2c1-df71d71626c7",
									true,
								},
							},
							name = "Dragon Pattern Reset",
							uuid = "3713e044-ba06-05b5-9ea6-72f4217e2c73",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9922,
							},
							uuid = "78d9b514-16e5-3a18-b2c1-df71d71626c7",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Dragon Dives - Dragon Pattern Reset",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 10,
				timerStartOffset = -25,
				uuid = "a9d5d8be-be36-cf8b-89b7-c73bafe35658",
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
							actionLua = "local cid=eventArgs.entityContentID\nif cid==2630 or cid==2631 or cid==2632 or cid==6957 or cid==6958 then\n local e=TensorCore.mGetEntity(eventArgs.entityID)\n local s=data.ucobNAURDragons\n if e and s then\n  local x,z=e.pos.x,e.pos.z\n  if x*x+z*z>400 then\n   local angle=math.atan2(x,-z)\n   local slot=math.floor(angle/(math.pi/4)+0.5)%8\n   if not s.slots[slot] then s.slots[slot]=true s.count=s.count+1 end\n  end\n end\nend\nself.used=true",
							name = "Dragon Position Capture",
							uuid = "f5cf169c-08bb-a14b-ba6a-1f91356ce05a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 5,
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Dragon Dives - Dragon Position Capture",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 20,
				timerStartOffset = -25,
				uuid = "104c7a66-2a20-26d3-9f4a-c79f9e02f58a",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif p then\n local d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,.15,.15,.5),2)\n d:addCircle(p.pos.x,p.pos.y,p.pos.z,5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9e636904-7e8d-22c4-b80b-96b3de0e5358",
									true,
								},
							},
							name = "Own lightning spread circle",
							uuid = "4c2ae9a7-4854-8506-b482-b09c6ac54c11",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffID = 466,
							category = "Self",
							name = "Own Thunderstruck",
							uuid = "9e636904-7e8d-22c4-b80b-96b3de0e5358",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 own Thunderstruck debuff circle",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "8fc1262d-a085-cf40-ab7e-d584c0ba3f1f",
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
							actionLua = "TensorCore.addAlertText(4000,\"Lightning on you, spread!\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Lightning on you, spread!\",100) end\nself.used=true\n",
							alertDuration = 4000,
							alertText = "Lightning on you, spread!",
							conditions = 
							{
								
								{
									"5e517670-d02f-97f6-9764-31761c211658",
									true,
								},
								
								{
									"efb90db0-6413-054d-8d13-8288c76c0d94",
									true,
								},
							},
							uuid = "5a3e7695-65d0-5a05-8811-7398c6682ce0",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.ucobThunderBuffCalled=true\nself.used=true",
							conditions = 
							{
								
								{
									"5e517670-d02f-97f6-9764-31761c211658",
									true,
								},
							},
							name = "Remember own lightning call",
							uuid = "1f5d45bc-3762-d72c-af92-75a1aa21e2a1",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.ucobThunderBuffCalled=nil\nself.used=true",
							conditions = 
							{
								
								{
									"5e517670-d02f-97f6-9764-31761c211658",
									false,
								},
							},
							name = "Rearm after lightning clears",
							uuid = "e973158b-3276-b1b0-aa7a-67fb81da1e7d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffID = 466,
							category = "Self",
							dequeueIfLuaFalse = true,
							name = "Own Thunderstruck",
							uuid = "5e517670-d02f-97f6-9764-31761c211658",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return data.ucobThunderBuffCalled~=true",
							dequeueIfLuaFalse = true,
							name = "Not called this debuff",
							uuid = "efb90db0-6413-054d-8d13-8288c76c0d94",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "P2 own Thunderstruck spread alert",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "8065baef-0720-efba-8cb9-06024b8747e0",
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
							actionLua = "-- [NAUR] P2 Thunder Automarker (2026-11-22; v3 2026-12-02 rebuilt like the TOP [AM] Writer). Rule from Lemegeton (UltUcob.cs\n-- ChainLightningAm): the two Chain Lightning targets get a mark each in party-list order; the marks are cleared when\n-- Thunderstruck (466) drops.\n-- Marking (as in top_testdraw): the game's own marker action, ActionList:Get(12, marker):Cast(id). No targeting, no chat\n-- commands. All marks go out one per frame; a mark that isn't there 0.6s later is sent again (up to 6 tries). A mark\n-- anyone else placed on the party stops the set. Only marks this writer placed are ever cleared.\nlocal store = _G.NAUR_UCOB_SettingsStore\nlocal values = store and store.values\nif values == nil then self.used = true return end\n\nlocal AM = data.ucobAM\nif AM ~= nil and AM.version ~= 3 then AM = nil end\nif AM == nil then\n    AM = { version = 3, owned = {}, status = \"Idle\" }\n    data.ucobAM = AM\n    AM.SLOTS = { \"T1\", \"T2\", \"H1\", \"H2\", \"M1\", \"M2\", \"R1\", \"R2\" }\n    -- Sign name -> the game's marker number (ActionList type 12; also what entity.marker reads).\n    AM.MARKER = {\n        [\"Attack 1\"] = 1, [\"Attack 2\"] = 2, [\"Attack 3\"] = 3, [\"Attack 4\"] = 4, [\"Attack 5\"] = 5,\n        [\"Attack 6\"] = 15, [\"Attack 7\"] = 16, [\"Attack 8\"] = 17,\n        [\"Bind 1\"] = 6, [\"Bind 2\"] = 7, [\"Bind 3\"] = 8, [\"Ignore 1\"] = 9, [\"Ignore 2\"] = 10,\n        Square = 11, Circle = 12, Cross = 13, Triangle = 14,\n    }\n    function AM.say(text)\n        AM.status = text\n        d(\"[UCOB Automarkers] \" .. text)\n        TensorCore.timelineLogToFile(\"[UCOB Automarkers] \" .. text .. \"\\n\")\n    end\n    function AM.party()\n        local R = NAUR_Roster or (AnyoneCore and AnyoneCore.Roster)\n        if R == nil or R.current() == nil then return nil end\n        local party = {}\n        for rank, slot in ipairs(AM.SLOTS) do\n            local e = R.entOf(slot)\n            if e and e.id then party[#party + 1] = { slot = slot, rank = rank, id = e.id } end\n        end\n        return party\n    end\n    function AM.slotName(id)\n        for _, p in ipairs(AM.party() or {}) do if p.id == id then return p.slot end end\n        return \"?\"\n    end\n    -- Put a sign on a player. Sending the sign a player already wears takes it off (used by clearTick).\n    function AM.send(marker, id)\n        local ok, result = pcall(function()\n            local action = ActionList:Get(12, marker)\n            return action ~= nil and action:Cast(id)\n        end)\n        AM.lastSend = (ok and \"\" or \"error \") .. tostring(result)\n    end\n    function AM.tick(key, queue)\n        local now = Now()\n        local w = AM.writer\n        if w == nil or w.key ~= key then\n            w = { key = key, start = now, sent = {} }\n            AM.writer = w\n        end\n        if w.done or w.blocked or now - w.start < 200 then return end\n        -- A foreign mark on anyone in the party aborts the whole set.\n        for _, p in ipairs(AM.party() or {}) do\n            local e = TensorCore.mGetEntity(p.id)\n            local s = w.sent[p.id]\n            if e and e.marker and e.marker ~= 0 and AM.owned[p.id] ~= e.marker and not (s and s.marker == e.marker) then\n                w.blocked = true\n                AM.say(key .. \": stopped, someone already has a mark\")\n                return\n            end\n        end\n        local missing = false\n        for _, a in ipairs(queue) do\n            local e = TensorCore.mGetEntity(a.id)\n            local s0 = w.sent[a.id]\n            -- Placed: the sign we asked for, or (Attack 6-8 may read back under another number) any new mark after our send.\n            -- Never resend in that case: sending a worn sign again takes it off.\n            if e and e.marker and e.marker ~= 0 and (e.marker == a.marker or (s0 and e.marker ~= s0.before)) then\n                AM.owned[a.id] = e.marker\n                if s0 then s0.marker = e.marker end\n            else\n                missing = true\n                local s = w.sent[a.id]\n                if e == nil then\n                    if now - w.start > 6000 then\n                        w.blocked = true\n                        AM.say(key .. \": stopped, \" .. AM.slotName(a.id) .. \" isn't visible\")\n                        return\n                    end\n                elseif s == nil then\n                    AM.send(a.marker, a.id)\n                    w.sent[a.id] = { marker = a.marker, before = e.marker or 0, at = now, tries = 1 }\n                    return\n                elseif now - s.at > 600 then\n                    if s.tries >= 6 then\n                        w.blocked = true\n                        AM.say(string.format(\"%s: stopped, mark %d on %s didn't land (%s)\", key, a.marker, AM.slotName(a.id), tostring(AM.lastSend)))\n                        return\n                    end\n                    AM.send(a.marker, a.id)\n                    s.at, s.tries = now, s.tries + 1\n                    return\n                end\n            end\n        end\n        if not missing then\n            w.done = true\n            AM.say(string.format(\"%s: marks placed (%.1fs)\", key, (now - w.start) / 1000))\n        end\n    end\n    -- Clear the marks this writer placed on `ids`, one per frame. Returns true when none of ours is left.\n    function AM.clearTick(key, ids)\n        local now = Now()\n        local c = AM.clearer\n        if c == nil or c.key ~= key then\n            c = { key = key, sent = {} }\n            AM.clearer = c\n        end\n        if c.done then return true end\n        if c.blocked then return false end\n        local left = false\n        for _, id in ipairs(ids) do\n            local e = TensorCore.mGetEntity(id)\n            if e and (e.marker == nil or e.marker == 0) then\n                AM.owned[id] = nil\n            elseif e and AM.owned[id] == e.marker then\n                left = true\n                local s = c.sent[id]\n                if s == nil then\n                    AM.send(e.marker, id)\n                    c.sent[id] = { at = now, tries = 1 }\n                    return false\n                elseif now - s.at > 600 then\n                    if s.tries >= 6 then\n                        c.blocked = true\n                        AM.say(key .. \": a mark didn't clear (\" .. tostring(AM.lastSend) .. \")\")\n                        return false\n                    end\n                    AM.send(e.marker, id)\n                    s.at, s.tries = now, s.tries + 1\n                    return false\n                end\n            end\n        end\n        if left then return false end\n        c.done = true\n        AM.say(key .. \": marks cleared\")\n        return true\n    end\nend\n\n-- A new pull (the timer drops): forget the last pull, but clear any of our marks still up first.\nlocal t = TensorReactions_CurrentTimer or 0\nif AM.lastTime and t < AM.lastTime - 5 then\n    local left = {}\n    for id in pairs(AM.owned) do left[#left + 1] = id end\n    AM.leftover = #left > 0 and left or nil\n    AM.writer, AM.clearer = nil, nil\nend\nAM.lastTime = t\nif AM.leftover then\n    if values.NAUR_UCOB_AMClear == false or AM.clearTick(\"leftover\", AM.leftover) then AM.leftover = nil end\n    self.used = true\n    return\nend\n\nif values.NAUR_UCOB_AMThunder ~= true then self.used = true return end\nlocal wave = data.ucobThunderWave\nlocal targets = data.ucobThunderTargetsParty or data.ucobThunderTargets\n_G.UCOB_AMDebug = { t = Now(), wave = wave, n = targets and #targets or -1, status = AM.status, lastSend = AM.lastSend }\nif wave == nil or targets == nil or #targets < 2 then self.used = true return end\nlocal key = \"Thunder \" .. wave\nlocal m1 = AM.MARKER[values.NAUR_UCOB_AMThunder1 or \"Attack 6\"]\nlocal m2 = AM.MARKER[values.NAUR_UCOB_AMThunder2 or \"Attack 7\"]\nif m1 == nil or m2 == nil or m1 == m2 then\n    local why = key .. \": the two Thunder signs must be different\"\n    if AM.status ~= why then AM.say(why) end\n    self.used = true\n    return\nend\n\n-- Thunderstruck gone from either target: this wave is over, clear our marks.\nlocal ended = not TensorCore.hasBuff(targets[1], 466) or not TensorCore.hasBuff(targets[2], 466)\nlocal w = AM.writer\nif ended then\n    if (w and w.key == key) or (AM.clearer and AM.clearer.key == key) then\n        if w and not w.done and not w.blocked then w.blocked = true end\n        if values.NAUR_UCOB_AMClear ~= false then AM.clearTick(key, { targets[1], targets[2] }) end\n    end\n    self.used = true\n    return\nend\nAM.tick(key, { { id = targets[1], marker = m1 }, { id = targets[2], marker = m2 } })\nself.used = true\n",
							name = "P2 Thunder Automarker",
							uuid = "e90bf676-b635-ebfb-bec0-de11a9fee076",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 222.1,
				name = "[NAUR] P2 Thunder Automarker",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 95,
				timerStartOffset = -2,
				uuid = "61498735-45cf-a302-b9e1-05837677cdfe",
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
							actionLua = "-- Resolves the two Chain Lightning targets from Thunderstruck (466) on the Party Roster, then draws the telegraph and\n-- countdown once and starts a new automarker wave. Only runs while a Chain Lightning is pending (<= 2s).\nlocal pend=data.ucobThunderPending\nif not pend then self.used=true return end\nif Now()-pend.t>2000 then data.ucobThunderPending=nil;self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then self.used=true return end\nlocal targets={}\nfor _,sl in ipairs({\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}) do\n local e=R.entOf(sl)\n if e and TensorCore.hasBuff(e.id,466) then targets[#targets+1]=e.id end\nend\nif #targets<2 and Now()-pend.t<1500 then self.used=true return end\ndata.ucobThunderPending=nil\nif #targets==0 then self.used=true return end\ndata.ucobThunderTargets=targets\ndata.ucobThunderTargetsParty=targets\ndata.ucobThunderWave=(data.ucobThunderWave or 0)+1\n_G.UCOB_ThunderDebug={t=Now(),targets=#targets,wave=data.ucobThunderWave,stage='resolved'}\nlocal fill=TensorCore.getCachedDrawer(0x400000FF,0x500000FF,0x700000FF,0xFF0000FF,2)\nfor _,id in ipairs(targets) do\n local b=TensorCore.getBuff(id,466)\n local ms=math.floor(((b and b.duration and b.duration>0) and b.duration or 6.0)*1000)\n fill:addTimedCircleOnEnt(ms,id,5,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n AnyoneCore.addWorldTextCountdown(ms,setmetatable({entityID=id},{__index=function(t,k)\n  local e=TensorCore.mGetEntity(t.entityID)\n  if not e then return 0 end\n  if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end\n end}),0xFFFFFFFF,true,1.2)\nend\nself.used=true\n",
							name = "P2 Thunder target resolver",
							uuid = "a10d2708-86b6-f44b-99ac-ad0d2021b9e7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 222.1,
				name = "P2 Thunder target resolver",
				timeRange = true,
				timelineIndex = 47,
				timerEndOffset = 200,
				timerStartOffset = -25,
				uuid = "084cda32-3ff7-419e-8530-c9574e693e2f",
				version = 2,
			},
		},
	},
	[48] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "da042004-50ed-df18-9a0e-3f4603f58894",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "cb1889f4-1356-ce5f-bdd9-3b7307f13baf",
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
							actionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then seq={9916,9915}\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) then seq={9916,9917}\nelseif t:find(\"Take fire, O hallowed moon\",1,true) then seq={9917,9916}\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) then seq={9917,9915}\nelseif t:find(\"From on high I descend, the hallowed moon to call\",1,true) then seq={9918,9916}\nelseif t:find(\"From on high I descend, the iron path to walk\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the iron path to call\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916,9920}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918,9920}\nelseif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918}\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nend\nif seq then\n local now=Now()\n local previous=data.ucobNaelPersonalCallouts\n if not previous or previous.text~=t or now>=previous.expires then\n  data.ucobNaelPersonalCallouts={seq=seq,step=1,text=t,started=now,expires=now+20000,initialCalled=false}\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"cc02b125-cc1c-3f6d-8e20-4eef58ca07c5",
									true,
								},
							},
							name = "Capture quote state",
							uuid = "478a33b1-349f-dc77-9203-cd4cd7475f75",
							version = 2.1,
						},
						inheritedIndex = 1,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobNaelPersonalCallouts\nif s and Now()<s.expires and s.seq[s.step] and s.calledStep~=s.step then\n s.calledStep=s.step\n self.used=true\nend",
							conditions = 
							{
								
								{
									"23dc5c1f-d4c3-41a8-ab1f-6f3d7668a109",
									true,
								},
								
								{
									"78c2f6bf-73a2-6518-9538-995fca8104de",
									true,
								},
							},
							name = "Claim one callout per step",
							uuid = "23b46a17-988b-ea90-ad99-fa58df435116",
							version = 2.1,
						},
						inheritedIndex = 2,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"In\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"In\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "In",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"6b59f28b-fe0b-6260-83c5-11b4a5829ca8",
									true,
								},
							},
							endIfUsed = true,
							uuid = "3da996ff-773a-d6dd-a634-35d93f96e155",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Out\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Out\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "Out",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"ed3fa211-5aa5-ac89-b623-4776e091802c",
									true,
								},
							},
							endIfUsed = true,
							uuid = "a8aace30-169f-c100-906d-3d05e7acb272",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Stack\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Stack\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "Stack",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"7ef5e16d-56b2-6fbb-8286-9b76291ed970",
									true,
								},
							},
							endIfUsed = true,
							uuid = "f70caacd-127a-0a42-b3ff-069adced5720",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Spread\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Spread\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"87326fb6-dfd1-993d-a707-58d52355dc6d",
									true,
								},
							},
							endIfUsed = true,
							uuid = "7182fe6f-26a2-38a3-97be-8bc8987d2a58",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Spread\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Spread\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"9417c312-e372-0705-910b-b64ce6197822",
									true,
								},
								
								{
									"abc2f3d5-861e-db3e-85f0-bb9c32047863",
									true,
								},
							},
							endIfUsed = true,
							uuid = "992d71c5-0a00-d6b9-81cc-d0fb028fc078",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true",
							endIfUsed = true,
							name = "Finish duplicate callout queue",
							uuid = "b4655a46-45a8-0610-a002-52800a5e7f09",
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
							conditionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nif t:find(\"O hallowed moon, shine you the iron path\",1,true) then seq={9916,9915}\nelseif t:find(\"O hallowed moon, take fire and scorch my foes\",1,true) then seq={9916,9917}\nelseif t:find(\"Take fire, O hallowed moon\",1,true) then seq={9917,9916}\nelseif t:find(\"Blazing path, lead me to iron rule\",1,true) then seq={9917,9915}\nelseif t:find(\"From on high I descend, the hallowed moon to call\",1,true) then seq={9918,9916}\nelseif t:find(\"From on high I descend, the iron path to walk\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the iron path to call\",1,true) then seq={9918,9915}\nelseif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916,9920}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918,9920}\nelseif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918}\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nend\nlocal previous=data.ucobNaelPersonalCallouts\nreturn seq~=nil and (previous==nil or previous.text~=t or Now()>=previous.expires)",
							dequeueIfLuaFalse = true,
							name = "Recognized quote",
							uuid = "cc02b125-cc1c-3f6d-8e20-4eef58ca07c5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9916",
							name = "In",
							uuid = "6b59f28b-fe0b-6260-83c5-11b4a5829ca8",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9915",
							name = "Out",
							uuid = "ed3fa211-5aa5-ac89-b623-4776e091802c",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9917",
							name = "Stack",
							uuid = "7ef5e16d-56b2-6fbb-8286-9b76291ed970",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9918",
							name = "Spread",
							uuid = "87326fb6-dfd1-993d-a707-58d52355dc6d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9920",
							name = "Spread",
							uuid = "abc2f3d5-861e-db3e-85f0-bb9c32047863",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "478a33b1-349f-dc77-9203-cd4cd7475f75",
							category = "Action",
							name = "Quote step updated",
							uuid = "23dc5c1f-d4c3-41a8-ab1f-6f3d7668a109",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]~=nil and s.calledStep~=s.step",
							name = "Current step not announced",
							uuid = "78c2f6bf-73a2-6518-9538-995fca8104de",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "23b46a17-988b-ea90-ad99-fa58df435116",
							category = "Action",
							name = "Callout claimed in this queue",
							uuid = "9417c312-e372-0705-910b-b64ce6197822",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 230.6,
				name = "[NAUR] Nael Quotes - First Step",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 755,
				timerStartOffset = -15,
				uuid = "12c277ac-2691-9559-8ba1-ba24f45e015f",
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
							actionLua = "local s=data.ucobNaelPersonalCallouts\nif s and Now()<s.expires and s.seq[s.step]==eventArgs.spellID then s.step=s.step+1 end\nself.used=true",
							conditions = 
							{
								
								{
									"55f63b8c-501e-20a9-b157-8bd2ba5a9427",
									true,
								},
								
								{
									"42055d24-56da-9cd2-982b-eb518a9fad74",
									true,
								},
							},
							name = "Advance resolved step",
							uuid = "7ef9748f-7cfb-e83a-a317-85f955862208",
							version = 2.1,
						},
						inheritedIndex = 1,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobNaelPersonalCallouts\nif s and Now()<s.expires and s.seq[s.step] and s.calledStep~=s.step then\n s.calledStep=s.step\n self.used=true\nend",
							conditions = 
							{
								
								{
									"a391dc47-e7a0-cee8-91e3-163473e65324",
									true,
								},
								
								{
									"6d6910ba-177b-8174-8195-802cfaae09e1",
									true,
								},
							},
							name = "Claim one callout per step",
							uuid = "c09c56e5-decc-658c-98f5-da248092b36e",
							version = 2.1,
						},
						inheritedIndex = 2,
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"In\",1.2000000476837,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"In\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertText = "In",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"c9fdfc4b-bdde-1a01-9aca-8fbf8d6b337d",
									true,
								},
							},
							endIfUsed = true,
							uuid = "ed0bec36-c340-bb82-9516-7cfa740c70ff",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Out\",1.2000000476837,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Out\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertText = "Out",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"551fc9fc-4600-2a28-9bfc-cec1e7417cc6",
									true,
								},
							},
							endIfUsed = true,
							uuid = "9764fe1c-25a7-95ad-a15e-9cd9e6ee3063",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Stack\",1.2000000476837,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Stack\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertText = "Stack",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"53b8e121-a2bb-7542-be73-cb81b1806f8c",
									true,
								},
							},
							endIfUsed = true,
							uuid = "653cfc6a-4a23-2d75-b039-b87f754bb9cb",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Spread\",1.2000000476837,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Spread\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"33bcd0bd-8818-5f75-a469-af89e04dd1ef",
									true,
								},
							},
							endIfUsed = true,
							uuid = "3316661d-aecc-0c3e-9b06-9b01d20b67a2",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Spread\",1.2000000476837,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Spread\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertScale = 1.2000000476837,
							alertText = "Spread",
							conditions = 
							{
								
								{
									"a7888a14-2ded-f255-9eb0-dfa05bc9728e",
									true,
								},
								
								{
									"166373eb-3312-42f2-be4b-1f0d85508745",
									true,
								},
							},
							endIfUsed = true,
							uuid = "be9c2739-94b4-8a94-968b-559abbdd270b",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true",
							conditions = 
							{
								
								{
									"a391dc47-e7a0-cee8-91e3-163473e65324",
									true,
								},
								
								{
									"3b8be373-e09f-c19b-bff3-3e0ec14d169f",
									true,
								},
							},
							endIfUsed = true,
							name = "Finish completed sequence",
							uuid = "6ac096bf-39f6-e5cd-ba11-749750aaf737",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true",
							endIfUsed = true,
							name = "Finish duplicate callout queue",
							uuid = "886ec4cd-c772-c3f3-8103-ce52d8261d6f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
								9920,
							},
							uuid = "55f63b8c-501e-20a9-b157-8bd2ba5a9427",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==eventArgs.spellID",
							dequeueIfLuaFalse = true,
							name = "Resolve current quote step",
							uuid = "42055d24-56da-9cd2-982b-eb518a9fad74",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9916",
							name = "In",
							uuid = "c9fdfc4b-bdde-1a01-9aca-8fbf8d6b337d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9915",
							name = "Out",
							uuid = "551fc9fc-4600-2a28-9bfc-cec1e7417cc6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9917",
							name = "Stack",
							uuid = "53b8e121-a2bb-7542-be73-cb81b1806f8c",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9918",
							name = "Spread",
							uuid = "33bcd0bd-8818-5f75-a469-af89e04dd1ef",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]==9920",
							name = "Spread",
							uuid = "166373eb-3312-42f2-be4b-1f0d85508745",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "7ef9748f-7cfb-e83a-a317-85f955862208",
							category = "Action",
							name = "Quote step updated",
							uuid = "a391dc47-e7a0-cee8-91e3-163473e65324",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and s.seq[s.step]==nil",
							name = "Sequence complete",
							uuid = "3b8be373-e09f-c19b-bff3-3e0ec14d169f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and Now()<s.expires and s.seq[s.step]~=nil and s.calledStep~=s.step",
							name = "Current step not announced",
							uuid = "6d6910ba-177b-8174-8195-802cfaae09e1",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "c09c56e5-decc-658c-98f5-da248092b36e",
							category = "Action",
							name = "Callout claimed in this queue",
							uuid = "a7888a14-2ded-f255-9eb0-dfa05bc9728e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 230.6,
				name = "[NAUR] Nael Quotes - Next Step",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 755,
				timerStartOffset = -15,
				uuid = "4d1c8790-fced-9181-aa8a-f9df06a75dea",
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
							actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal targeted=false\nfor _,id in ipairs(eventArgs.hitTargets or {}) do if id==p.id then targeted=true;break end end\nif not targeted or (data.ucobOwnThunderCall and Now()-data.ucobOwnThunderCall<1000) then self.used=true return end\ndata.ucobOwnThunderCall=Now()\nAnyoneCore.addWorldTextCountdown(6000,setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+.3 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.85)\nself.used=true",
							conditions = 
							{
								
								{
									"a9a0b0ff-e980-43b0-8cc4-8a31a9face61",
									true,
								},
							},
							name = "Own Thunder spread cue",
							uuid = "f6fb6d1b-0188-8845-ab58-653fa5258eb5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Thunder application",
							spellIDList = 
							{
								9927,
							},
							uuid = "a9a0b0ff-e980-43b0-8cc4-8a31a9face61",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 230.6,
				name = "[NAUR] P2 Thunderstruck - Personal spread call and countdown",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 180,
				timerStartOffset = -40,
				uuid = "0efbaafa-1114-7005-b772-2a4402c91f20",
				version = 2,
			},
		},
	},
	[49] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "6e2cf72f-5515-4023-930c-bd794b95febf",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Thunder",
				uuid = "6923233b-9fe6-938d-8480-0a7094fda3f0",
				version = 2,
			},
			inheritedObjectUUID = "1252000d-b07d-ccce-82fb-d610fea88d0a",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Automark Thunder Debuffs",
				uuid = "fb7c763a-7913-d4a8-b087-1fe2b3e54723",
				version = 2,
			},
			inheritedObjectUUID = "a77bc066-b670-64ef-9407-2b54af531698",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[51] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "3db39f0a-15d9-0c3e-78e0-b37cb653305a",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "5ce3cbf7-125c-36a9-8f15-92b3b51d0567",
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
							actionLua = "data.ucobFireGuide51={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"3304c236-49cc-23d5-8358-a98e961f98ba",
									true,
								},
							},
							name = "Nael Fire Tether 1 - Target capture",
							uuid = "ee9fd96a-a4be-99e8-a67c-7d4aed90b314",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "3304c236-49cc-23d5-8358-a98e961f98ba",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 241.1,
				name = "[NAUR] Nael Fire Tether 1 - Target capture",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "fc39a95f-ba0a-ba80-a08b-6012ab813077",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"32d4555f-68eb-7855-bd57-a978295415a9",
									true,
								},
							},
							uuid = "87d184be-2e40-c155-b2cd-3e48919ad8c8",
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
							conditionLua = "local s=data.ucobFireGuide51\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=1==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "32d4555f-68eb-7855-bd57-a978295415a9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[NAUR] Nael Fire Tether 1 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "74ac2185-1057-d117-8774-baa6e8220e09",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"40270b26-04a2-6e75-8ab3-a80d068901e0",
									true,
								},
							},
							uuid = "a44a6cfd-e927-baac-a96c-b6d83f2db558",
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
							conditionLua = "local s=data.ucobFireGuide51\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=1==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "40270b26-04a2-6e75-8ab3-a80d068901e0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[NAUR] Nael Fire Tether 1 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "77f89d04-38f2-fd3b-8379-c2de703ab272",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"6d9738cf-361a-aa85-839a-b4ff36c007f3",
									true,
								},
							},
							uuid = "a413b1c4-d285-1ce1-b2dc-d4a6bcd89730",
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
							conditionLua = "local s=data.ucobFireGuide51\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=1==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "6d9738cf-361a-aa85-839a-b4ff36c007f3",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[NAUR] Nael Fire Tether 1 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "0572d0ac-874a-4fc3-bcc2-8c2d94002b97",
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
							actionLua = "data.ucobFireGuide51=nil\nself.used=true",
							conditions = 
							{
								
								{
									"04929fe2-5a84-76c7-ab0a-c3dacb2bae24",
									true,
								},
							},
							name = "Nael Fire Tether 1 - Resolution",
							uuid = "845c9600-deb4-0a9d-ba7a-23a62da408a4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "04929fe2-5a84-76c7-ab0a-c3dacb2bae24",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 241.1,
				name = "[NAUR] Nael Fire Tether 1 - Resolution",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "3f65dddd-2ff9-53a3-871a-b7075e33f877",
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
							actionLua = "self.used=true",
							conditions = 
							{
								
								{
									"64bf0c3f-d03f-e9d0-946b-9d8387d136a8",
									true,
								},
							},
							name = "No-op",
							uuid = "190c7de5-c59c-5a34-a340-30d2012421ec",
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
							conditionLua = "-- Fallback (LJ-style live tether read): if the OnTetherChange capture didn't fill this wave, take the player holding\n-- Nael's fire tether (type 5) right now. Never overwrites a capture that already exists.\nlocal k='ucobFireGuide51'\nif data[k] then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nfor _,sl in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local e=R.entOf(sl)\n if e then for _,t in pairs(Argus.getTethersOnEnt(e.id) or {}) do\n  if tonumber(t.type)==5 then data[k]={target=e.id,warned=false,expires=Now()+7000} return false end\n end end\nend\nreturn false",
							name = "Fill missing fire target",
							uuid = "64bf0c3f-d03f-e9d0-946b-9d8387d136a8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 241.1,
				name = "[NAUR] Nael Fire Tether - Live tether fallback (51)",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = -0.5,
				timerStartOffset = -9,
				uuid = "a955d83b-5da1-185d-981e-89a204bc7ac4",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "80d4926d-dcb9-7b6d-8d10-16a1cc36af95",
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
									"3cb4a346-ddd7-52c9-8d07-0b868d2a90cd",
									true,
								},
								
								{
									"4a0f1270-63d7-0145-9f4c-244b03c1049a",
									true,
								},
								
								{
									"978f9cd2-6fd1-b181-961f-28525f45c376",
									true,
								},
								
								{
									"81b8f26f-57e9-d83a-9696-5378a6ac7cef",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "0b4b417d-4b87-8da3-901c-c8856c0ca6c7",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"1dc992c0-851e-2e97-9f85-277f6c676e5c",
									true,
								},
								
								{
									"3cb4a346-ddd7-52c9-8d07-0b868d2a90cd",
									true,
								},
								
								{
									"8fe5dea3-1780-b303-8af3-142996eac910",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "28de360d-63d6-36ea-9cc4-63ea541fc952",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"3cb4a346-ddd7-52c9-8d07-0b868d2a90cd",
									true,
								},
								
								{
									"4a0f1270-63d7-0145-9f4c-244b03c1049a",
									true,
								},
								
								{
									"978f9cd2-6fd1-b181-961f-28525f45c376",
									true,
								},
								
								{
									"81b8f26f-57e9-d83a-9696-5378a6ac7cef",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "cea1edcd-f22c-3c58-a467-cf31d2c766b2",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"3cb4a346-ddd7-52c9-8d07-0b868d2a90cd",
									true,
								},
								
								{
									"4a0f1270-63d7-0145-9f4c-244b03c1049a",
									true,
								},
								
								{
									"978f9cd2-6fd1-b181-961f-28525f45c376",
									true,
								},
								
								{
									"81b8f26f-57e9-d83a-9696-5378a6ac7cef",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "47441eb4-12ef-de1c-9e37-ce1bac61eb4b",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "3cb4a346-ddd7-52c9-8d07-0b868d2a90cd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "8fe5dea3-1780-b303-8af3-142996eac910",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "4a0f1270-63d7-0145-9f4c-244b03c1049a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "978f9cd2-6fd1-b181-961f-28525f45c376",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "81b8f26f-57e9-d83a-9696-5378a6ac7cef",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Menu toggle: DPS Mitigation > Use optional mitigation (sheet's optional / if-LB2 entries).\nlocal s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_OptionalMit~=false",
							name = "Optional Mit On",
							uuid = "1dc992c0-851e-2e97-9f85-277f6c676e5c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 241.1,
				name = "[NAUR] DPS Mit - P2 Quote 1",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "a02c250c-23c3-87ec-a104-8d6fb1abfac0",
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
									"79268f14-c0aa-7504-b8ee-59a1a5e7b1d1",
									true,
								},
								
								{
									"def31387-0d3a-aa49-8919-20c6238ebb7b",
									true,
								},
								
								{
									"de145744-fb40-8864-bd89-587bfce7bec0",
									true,
								},
								
								{
									"f6a46974-7a85-3086-9e1f-f247a76fcb79",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "7ac8b0cd-6d5c-13a3-9515-8b845548272f",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"79268f14-c0aa-7504-b8ee-59a1a5e7b1d1",
									true,
								},
								
								{
									"def31387-0d3a-aa49-8919-20c6238ebb7b",
									true,
								},
								
								{
									"de145744-fb40-8864-bd89-587bfce7bec0",
									true,
								},
								
								{
									"8e01a954-ca02-78fa-90a1-d96adaedfef3",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "7a05855b-ca2b-a4e0-872f-bcc7e789025f",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "def31387-0d3a-aa49-8919-20c6238ebb7b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "de145744-fb40-8864-bd89-587bfce7bec0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "f6a46974-7a85-3086-9e1f-f247a76fcb79",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "8e01a954-ca02-78fa-90a1-d96adaedfef3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Menu toggle: DPS Mitigation > Use optional mitigation (sheet's optional / if-LB2 entries).\nlocal s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_OptionalMit~=false",
							name = "Optional Mit On",
							uuid = "79268f14-c0aa-7504-b8ee-59a1a5e7b1d1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 241.1,
				name = "[NAUR] DPS Mit - P2 Quote 1 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 51,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "e3250375-4d65-654d-bf77-6c8165e4cdfa",
				version = 2,
			},
		},
	},
	[54] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "96204a19-2659-6f35-dd5f-6dbb0bbcac29",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "80e5bec6-49b9-a47f-b52c-7b3757326d94",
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
							actionLua = "data.ucobFireGuide54={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"b1aaab11-db4f-9422-a97c-2e4ca764d862",
									true,
								},
							},
							name = "Nael Fire Tether 2 - Target capture",
							uuid = "4825e7e9-cff3-1ab1-85f6-fbb1377199fa",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "b1aaab11-db4f-9422-a97c-2e4ca764d862",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 256,
				name = "[NAUR] Nael Fire Tether 2 - Target capture",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "4b114a16-88a7-18a4-a599-6f5b6b4b7ecb",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"3079816a-91d7-c471-a767-1a5f16c829cd",
									true,
								},
							},
							uuid = "c2bef4ff-6a0d-fee8-8177-365c017bb215",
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
							conditionLua = "local s=data.ucobFireGuide54\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=2==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "3079816a-91d7-c471-a767-1a5f16c829cd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[NAUR] Nael Fire Tether 2 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "dff4fdc3-7904-eb0e-9eda-a3338e4efe02",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"60e427b5-a876-4f22-9fc5-db1a6c4a95ba",
									true,
								},
							},
							uuid = "5609af10-8bf2-8f2f-9538-4fba43dc2c0d",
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
							conditionLua = "local s=data.ucobFireGuide54\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=2==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "60e427b5-a876-4f22-9fc5-db1a6c4a95ba",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[NAUR] Nael Fire Tether 2 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "6ecdc4f3-7b0e-89aa-9b02-f7e3e52bab70",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"7844947b-7f6e-8758-9dc3-ffdf69d8552b",
									true,
								},
							},
							uuid = "54347f85-5b46-ca44-906b-f407c783f742",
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
							conditionLua = "local s=data.ucobFireGuide54\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=2==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "7844947b-7f6e-8758-9dc3-ffdf69d8552b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[NAUR] Nael Fire Tether 2 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "c56a3ad3-2d62-3613-95f8-a0b1c90a07f9",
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
							actionLua = "data.ucobFireGuide54=nil\nself.used=true",
							conditions = 
							{
								
								{
									"7ec4fe99-47c0-1c4a-ad76-3022d5f9e7ac",
									true,
								},
							},
							name = "Nael Fire Tether 2 - Resolution",
							uuid = "80759936-6491-e6d7-b923-ec60c2007503",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "7ec4fe99-47c0-1c4a-ad76-3022d5f9e7ac",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 256,
				name = "[NAUR] Nael Fire Tether 2 - Resolution",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "3aa2a042-e474-24f4-82fc-9f5de7925502",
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
							actionLua = "self.used=true",
							conditions = 
							{
								
								{
									"887ca70d-7051-58a1-bea8-a6cd7f175a67",
									true,
								},
							},
							name = "No-op",
							uuid = "f5b5d9ab-a2ad-7f8e-ad4a-cf3b6b6f99a6",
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
							conditionLua = "-- Fallback (LJ-style live tether read): if the OnTetherChange capture didn't fill this wave, take the player holding\n-- Nael's fire tether (type 5) right now. Never overwrites a capture that already exists.\nlocal k='ucobFireGuide54'\nif data[k] then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nfor _,sl in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local e=R.entOf(sl)\n if e then for _,t in pairs(Argus.getTethersOnEnt(e.id) or {}) do\n  if tonumber(t.type)==5 then data[k]={target=e.id,warned=false,expires=Now()+7000} return false end\n end end\nend\nreturn false",
							name = "Fill missing fire target",
							uuid = "887ca70d-7051-58a1-bea8-a6cd7f175a67",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 256,
				name = "[NAUR] Nael Fire Tether - Live tether fallback (54)",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = -0.5,
				timerStartOffset = -9,
				uuid = "b96f8437-914b-3ff5-8afb-6c57f4a8f3fa",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "db4ed0e6-0584-5e31-bd5a-6572177dfc05",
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
									"a0643557-49a7-398c-9a23-730d9d849bd9",
									true,
								},
								
								{
									"e94dcadc-b71c-2c54-906f-81f8fbc73eb8",
									false,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "0da5d75f-a4c8-9b3e-9747-71303250f811",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "a0643557-49a7-398c-9a23-730d9d849bd9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "e94dcadc-b71c-2c54-906f-81f8fbc73eb8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 256,
				name = "[NAUR] DPS Mit - P2 Quote 2",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = -1,
				timerStartOffset = -10,
				uuid = "3768623a-b448-eb5f-9f3c-ed50308e22d7",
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
									"b6aff681-b27f-344e-982b-da313db55da1",
									true,
								},
								
								{
									"c5918754-6d54-84b9-858d-dc15c3677808",
									false,
								},
								
								{
									"71d360e9-061a-71f8-912f-6ae47043da7e",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "608b0ef5-3cce-8a36-9d29-9cc0d0e67076",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"b6aff681-b27f-344e-982b-da313db55da1",
									true,
								},
								
								{
									"c5918754-6d54-84b9-858d-dc15c3677808",
									false,
								},
								
								{
									"e70eb731-57d5-b11f-a6ba-efb187c02993",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "3321565b-bba1-100c-8a4f-59c5497ada01",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "b6aff681-b27f-344e-982b-da313db55da1",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "c5918754-6d54-84b9-858d-dc15c3677808",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "71d360e9-061a-71f8-912f-6ae47043da7e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "e70eb731-57d5-b11f-a6ba-efb187c02993",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 256,
				name = "[NAUR] DPS Mit - P2 Quote 2 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "14c635bb-1aea-c945-95da-03db3fe07177",
				version = 2,
			},
		},
	},
	[55] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "9fe0d766-d98f-eaa2-b450-cd10e73221b6",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[56] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "b961a60f-b7c7-63db-5cd3-13959d2d941f",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Thunder",
				uuid = "f390db3f-ce86-4bc0-8b0a-ab00d6d01405",
				version = 2,
			},
			inheritedObjectUUID = "56fe82fb-fd3e-a083-9046-f7374aa30cb5",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[59] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "e1762c72-1eaf-3316-a72a-10b4020979c2",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Thunder",
				uuid = "7779b960-8f99-9ce4-8d0e-8880d2dacaee",
				version = 2,
			},
			inheritedObjectUUID = "440cfaa7-c98b-df5c-b73f-272a7f19201c",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[60] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "4da0f416-b5c7-6e1a-10a2-a2e4d53e92e6",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "fb46e884-654f-ff35-8714-6f48297ba0bc",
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
							actionLua = "data.ucobFireGuide60={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"c464d3f2-b7e7-bff2-8ba8-d27c104143bd",
									true,
								},
							},
							name = "Nael Fire Tether 3 - Target capture",
							uuid = "dcf1414b-9550-1c87-a9e3-7c467895712a",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "c464d3f2-b7e7-bff2-8ba8-d27c104143bd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 281.9,
				name = "[NAUR] Nael Fire Tether 3 - Target capture",
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "35e75626-33e6-412b-aec4-a98a2654ce35",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"a57b7dd7-84f3-2306-b7f9-a659243d6dcb",
									true,
								},
							},
							uuid = "b99fc2a9-c603-bbb4-981b-e6e10493758d",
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
							conditionLua = "local s=data.ucobFireGuide60\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=3==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "a57b7dd7-84f3-2306-b7f9-a659243d6dcb",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[NAUR] Nael Fire Tether 3 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "56bae871-bf1d-2e9e-a83a-9a57043e43e0",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"949ca82d-422e-2ac6-b0ef-ac78d2ad1470",
									true,
								},
							},
							uuid = "92a7e775-3c2f-2b1c-9ae0-3dfc1f733dc1",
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
							conditionLua = "local s=data.ucobFireGuide60\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=3==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "949ca82d-422e-2ac6-b0ef-ac78d2ad1470",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[NAUR] Nael Fire Tether 3 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "d85e7aa3-aad8-277e-b9cd-36eaf3687e25",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"cd3dd76f-19f8-4d9b-b010-3f0cfb7b23e8",
									true,
								},
							},
							uuid = "15cf1249-cf4e-cc54-b686-b5aebd8ff936",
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
							conditionLua = "local s=data.ucobFireGuide60\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=3==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "cd3dd76f-19f8-4d9b-b010-3f0cfb7b23e8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[NAUR] Nael Fire Tether 3 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "5dfa2273-5756-d6b9-b3ce-414c1a50acab",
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
							actionLua = "data.ucobFireGuide60=nil\nself.used=true",
							conditions = 
							{
								
								{
									"1bf7b0ad-1fc9-8cfb-9624-8a9f7fe062d4",
									true,
								},
							},
							name = "Nael Fire Tether 3 - Resolution",
							uuid = "e682fa30-fe5c-0c0e-81d6-909104aceb42",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "1bf7b0ad-1fc9-8cfb-9624-8a9f7fe062d4",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 281.9,
				name = "[NAUR] Nael Fire Tether 3 - Resolution",
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "455e1f93-ce5e-3904-96e6-cec3a97fb128",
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
							actionLua = "self.used=true",
							conditions = 
							{
								
								{
									"ea9fc1a5-27d3-9b80-a8a2-70abe9de854c",
									true,
								},
							},
							name = "No-op",
							uuid = "91b8adca-8a30-711f-9ce1-a4223aa2ba0d",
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
							conditionLua = "-- Fallback (LJ-style live tether read): if the OnTetherChange capture didn't fill this wave, take the player holding\n-- Nael's fire tether (type 5) right now. Never overwrites a capture that already exists.\nlocal k='ucobFireGuide60'\nif data[k] then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nfor _,sl in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local e=R.entOf(sl)\n if e then for _,t in pairs(Argus.getTethersOnEnt(e.id) or {}) do\n  if tonumber(t.type)==5 then data[k]={target=e.id,warned=false,expires=Now()+7000} return false end\n end end\nend\nreturn false",
							name = "Fill missing fire target",
							uuid = "ea9fc1a5-27d3-9b80-a8a2-70abe9de854c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 281.9,
				name = "[NAUR] Nael Fire Tether - Live tether fallback (60)",
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = -0.5,
				timerStartOffset = -9,
				uuid = "bc3045b3-7fc9-491a-bfab-7436dab7380f",
				version = 2,
			},
		},
	},
	[61] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "525e39ea-d8d3-48d8-bc08-3005b187ddb1",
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
							actionLua = "data.ucobP2DiveCallout={mode=\"In\",expires=Now()+15000}\nself.used=true",
							conditions = 
							{
								
								{
									"87ce4fdc-3a90-0f4d-a550-c1e283e937b9",
									true,
								},
							},
							name = "P2 Dive Quote - In",
							uuid = "82277b1a-08b3-d104-b12b-fe4b5883942b",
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
							conditionLua = "return eventArgs.line.line:find(\"From on high I descend, the hallowed moon to call\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Dive quote In",
							uuid = "87ce4fdc-3a90-0f4d-a550-c1e283e937b9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 290.4,
				name = "[NAUR] P2 Dive Quote - In",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "d34570eb-3198-8b4e-b943-2d7e65c4ac51",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "In",
							conditions = 
							{
								
								{
									"82c674eb-8521-73b7-9ed9-ce0eae2f7fb2",
									true,
								},
								
								{
									"35f838a9-eab0-bbc9-a563-1812d4afa9ce",
									true,
								},
							},
							uuid = "f5f93062-da39-e045-8aa2-f6bcf76c08f3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9918,
							},
							uuid = "82c674eb-8521-73b7-9ed9-ce0eae2f7fb2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobP2DiveCallout\nreturn s and Now()<s.expires and s.mode==\"In\"",
							dequeueIfLuaFalse = true,
							name = "Next In",
							uuid = "35f838a9-eab0-bbc9-a563-1812d4afa9ce",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 2,
				loop = true,
				mechanicTime = 290.4,
				name = "[NAUR] P2 Dive Quote - In Callout",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "df0d365e-cf65-06bd-b15f-3cf4fae75fb5",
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
							actionLua = "data.ucobP2DiveCallout={mode=\"Out\",expires=Now()+15000}\nself.used=true",
							conditions = 
							{
								
								{
									"a23b3551-3366-f046-bdb0-d9d7df2f59c6",
									true,
								},
							},
							name = "P2 Dive Quote - Out",
							uuid = "34f92c0b-0dc8-c63d-9022-f37304828a87",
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
							conditionLua = "return eventArgs.line.line:find(\"From on high I descend, the iron path to walk\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Dive quote Out",
							uuid = "a23b3551-3366-f046-bdb0-d9d7df2f59c6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 290.4,
				name = "[NAUR] P2 Dive Quote - Out",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "fedf0a3e-f1b5-d5fb-b4a5-37e5829c53bf",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Out",
							conditions = 
							{
								
								{
									"be8c620d-0480-2bbd-af27-71e2c7e0fc1d",
									true,
								},
								
								{
									"1998079f-d4b0-9a07-9003-dda3fb993f53",
									true,
								},
							},
							uuid = "88f0e9d8-b087-1ee9-a363-d39d3e5875e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9918,
							},
							uuid = "be8c620d-0480-2bbd-af27-71e2c7e0fc1d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobP2DiveCallout\nreturn s and Now()<s.expires and s.mode==\"Out\"",
							dequeueIfLuaFalse = true,
							name = "Next Out",
							uuid = "1998079f-d4b0-9a07-9003-dda3fb993f53",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 2,
				loop = true,
				mechanicTime = 290.4,
				name = "[NAUR] P2 Dive Quote - Out Callout",
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -15,
				uuid = "7e6a096a-5e01-9b64-9172-f78d5b024714",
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
							actionLua = "local s=data.ucobNaelPersonalCallouts\nlocal p=TensorCore.mGetPlayer()\nif s and p then\n local remaining=s.started+5700-Now()\n if remaining>0 then AnyoneCore.addWorldTextCountdown(remaining,setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9);data.ucobOwnDiveTimerStarted=s.started end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0d9f85c7-da90-a993-876e-0aa568732672",
									true,
								},
							},
							uuid = "d06b5f0b-137e-b0c1-9715-a61d24700e46",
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
							conditionLua = "local s=data.ucobNaelPersonalCallouts\nreturn s~=nil and s.step==1 and s.seq[1]==9918 and s.started~=data.ucobOwnDiveTimerStarted and Now()<s.started+5700",
							name = "Own initial Dive countdown pending",
							uuid = "0d9f85c7-da90-a993-876e-0aa568732672",
							version = 3,
						},
					},
				},
				loop = true,
				mechanicTime = 290.4,
				name = "[NAUR] Nael Raven Dive - Personal Countdown",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 61,
				timerEndOffset = 10,
				timerStartOffset = -8,
				uuid = "6cbbab2c-aac9-2cef-9c9c-4acaabace9d2",
				version = 2,
			},
		},
	},
	[63] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "5ff79f7f-cca6-5673-2105-7799eebf618f",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "1512858c-65d2-6c21-b989-8fdfbded4f4f",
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
							actionLua = "data.ucobFireGuide63={target=eventArgs.newTargetID,warned=false,expires=Now()+7000}\nself.used=true",
							conditions = 
							{
								
								{
									"57c1639f-b6ba-5f91-9740-e928498a965a",
									true,
								},
							},
							name = "Nael Fire Tether 4 - Target capture",
							uuid = "d8116779-5ad2-0065-8c9e-d3977f8f7133",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nreturn R and R.current() and eventArgs.newTetherID==5 and R.slotOf(eventArgs.newTargetID)~=nil",
							dequeueIfLuaFalse = true,
							name = "Fire tether on party",
							uuid = "57c1639f-b6ba-5f91-9740-e928498a965a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 15,
				loop = true,
				mechanicTime = 302.9,
				name = "[NAUR] Nael Fire Tether 4 - Target capture",
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "76438063-75cc-1e24-ad6c-30db083c09cb",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stack with tether",
							conditions = 
							{
								
								{
									"8ec258b0-99f6-3fdd-87cf-de765ee5b10d",
									true,
								},
							},
							uuid = "5ff715ae-9ccc-7c32-a6f3-cf7e6729f69b",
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
							conditionLua = "local s=data.ucobFireGuide63\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=4==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"stack\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "8ec258b0-99f6-3fdd-87cf-de765ee5b10d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[NAUR] Nael Fire Tether 4 - Stack",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "6048d5f9-8494-c84f-94f2-9324d6426b9f",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire tether: move out",
							conditions = 
							{
								
								{
									"2d5193c7-aefc-1da7-bf1b-5c5211cb26c7",
									true,
								},
							},
							uuid = "3945a9b8-1c3b-8be7-a33c-e4facb708691",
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
							conditionLua = "local s=data.ucobFireGuide63\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=4==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"out\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "2d5193c7-aefc-1da7-bf1b-5c5211cb26c7",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[NAUR] Nael Fire Tether 4 - Out",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "b8db75de-0aab-9895-a2dc-5d81445111cd",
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
							alertDuration = 4000,
							alertPriority = 2,
							alertText = "Fire: stay away from tether",
							conditions = 
							{
								
								{
									"272f2721-6f8f-cb32-aceb-0a35a67b2806",
									true,
								},
							},
							uuid = "a9a32b33-b0f3-0b96-94ae-5637a3ef41cd",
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
							conditionLua = "local s=data.ucobFireGuide63\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or s.warned or Now()>=s.expires or not R or not R.current() or not p then return false end\nlocal ice=TensorCore.getBuff(p,465)~=nil\nlocal burned=TensorCore.getBuff(p,464)~=nil\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then return false end\nlocal fireOut=4==2 and TensorCore.getBuff(target,465)==nil\nlocal decision\nif p.id==s.target and (fireOut or burned) then decision=\"out\"\nelseif burned or (fireOut and not ice) then decision=\"avoid\"\nelse decision=\"stack\" end\nif decision==\"avoid\" then s.warned=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Personal fire eligibility",
							uuid = "272f2721-6f8f-cb32-aceb-0a35a67b2806",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[NAUR] Nael Fire Tether 4 - Avoid",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1,
				timerStartOffset = -9,
				uuid = "75af360e-c1b6-b1bf-a035-709d67cd76c4",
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
							actionLua = "data.ucobFireGuide63=nil\nself.used=true",
							conditions = 
							{
								
								{
									"3459ad0e-5baa-aec2-bcf4-22e3921e181c",
									true,
								},
							},
							name = "Nael Fire Tether 4 - Resolution",
							uuid = "5b8ccc21-369f-5ebe-93f4-4ee131acc761",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9925,
							},
							uuid = "3459ad0e-5baa-aec2-bcf4-22e3921e181c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 302.9,
				name = "[NAUR] Nael Fire Tether 4 - Resolution",
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "1159ce22-676f-4cef-b34c-c8e03077a39d",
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
							actionLua = "self.used=true",
							conditions = 
							{
								
								{
									"c2232eb7-632d-ddac-a912-40544e984c0e",
									true,
								},
							},
							name = "No-op",
							uuid = "19e17698-4e4c-151e-bfb5-2b652f4ce15c",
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
							conditionLua = "-- Fallback (LJ-style live tether read): if the OnTetherChange capture didn't fill this wave, take the player holding\n-- Nael's fire tether (type 5) right now. Never overwrites a capture that already exists.\nlocal k='ucobFireGuide63'\nif data[k] then return false end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nfor _,sl in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local e=R.entOf(sl)\n if e then for _,t in pairs(Argus.getTethersOnEnt(e.id) or {}) do\n  if tonumber(t.type)==5 then data[k]={target=e.id,warned=false,expires=Now()+7000} return false end\n end end\nend\nreturn false",
							name = "Fill missing fire target",
							uuid = "c2232eb7-632d-ddac-a912-40544e984c0e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 302.9,
				name = "[NAUR] Nael Fire Tether - Live tether fallback (63)",
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = -0.5,
				timerStartOffset = -9,
				uuid = "64bb7ba6-eafc-85cf-acbb-b2b2d07d99b7",
				version = 2,
			},
		},
	},
	[65] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "c10fbb6d-144e-8ce9-0eec-2ea3ea1ee4fd",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Thunder",
				uuid = "db30c7f6-ff0d-c780-9c54-f6adb1059244",
				version = 2,
			},
			inheritedObjectUUID = "68a7f451-45b8-fb31-bfb8-0b2e134df788",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[68] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "44cacd3e-6fcf-2682-d629-50ec0e8604ce",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "9b2f55c6-7142-fad2-83c0-c479b22da08c",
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
							actionLua = "local bahamut = eventArgs and TensorCore.mGetEntity(eventArgs.entityID)\nif not bahamut or not bahamut.pos then self.used = true return end\nlocal ms = math.max(500, math.floor((eventArgs.channelTimeMax or 3.7) * 1000))\nlocal d = TensorCore.getCachedDrawer(0x140000FF, 0x280000FF, 0x550000FF, 0x880000FF, 1.5)\nd:addTimedRect(ms, bahamut.pos.x, bahamut.pos.y, bahamut.pos.z, 50, 12, bahamut.pos.h, 0, nil, true)\nself.used = true\n",
							conditions = 
							{
								
								{
									"349af7a8-979b-4d4c-b3ec-2030a3bcd541",
									true,
								},
							},
							name = "12y line ahead of Bahamut",
							uuid = "d9808d64-176b-4e4c-97ba-77763e232e07",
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
							conditionLua = "return eventArgs.spellID == 9953",
							dequeueIfLuaFalse = true,
							name = "Megaflare Dive cast",
							uuid = "349af7a8-979b-4d4c-b3ec-2030a3bcd541",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 333.5,
				name = "[Draw][Splatoon] Bahamut Megaflare Dive",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 496.5,
				timerStartOffset = 186.5,
				uuid = "b85217ad-a5ef-443e-b301-e6e31d323562",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "30f93d8e-a8a5-47eb-800e-3932342b5a84",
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
							actionLua = "local now=Now()\nlocal s=data.ucobNaelDiveBaits\nif not s or now-s.started>30000 then s={started=now,count=0} data.ucobNaelDiveBaits=s end\ns.count=s.count+1\nif s.count==1 then s.target=eventArgs.entityID s.expires=now+7000 end\nself.used=true",
							conditions = 
							{
								
								{
									"c0301b0c-d42d-340c-a6d8-20c7a6e09d6e",
									true,
								},
							},
							name = "Nael first dive overhead capture",
							uuid = "ac95b7fd-6341-338e-bb41-8982437c5ede",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 20,
							uuid = "c0301b0c-d42d-340c-a6d8-20c7a6e09d6e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 4,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Legacy First Bait (Disabled) Capture",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "a7709c35-bffa-9bff-9f89-e3e818383b19",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobNaelDiveBaits\nif not R or not R.current() or not R.isReady() or not s or not p or s.target~=p.id or Now()>=s.expires then self.used=true return end\nlocal dest={x=18.149,y=0,z=-9.531}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Nael first overhead personal dive bait arrow",
							uuid = "7ad64196-674f-32d5-8e91-e10ebbd4d90c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Legacy First Bait (Disabled) Arrow",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 4,
				timerStartOffset = -8,
				uuid = "d9d250b3-41f2-7e07-be23-aba91289f90d",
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
							actionLua = "local s=data.ucobNAURDives\nif not s or Now()>=s.expires then\n local dragons=data.ucobNAURDragons\n local complete=dragons and dragons.count==5\n local adjusted=complete and dragons.slots[4] and dragons.slots[5] and dragons.slots[6] and dragons.slots[7] or false\n s={count=0,targets={},order={},nova=0,locked=0,casters={},expires=Now()+26000,adjusted=adjusted,patternComplete=complete}\n data.ucobNAURDives=s\nend\nif not s.order[eventArgs.entityID] and s.count<3 then\n s.count=s.count+1\n s.order[eventArgs.entityID]=s.count\n s.targets[s.count]=eventArgs.entityID\nend\nself.used=true",
							conditions = 
							{
								
								{
									"542b843a-e669-071a-84a0-576ad83ce157",
									true,
								},
							},
							name = "Three Personal Bait Assignments",
							uuid = "a39e05f8-1a67-6303-b5f3-dbf0fbb146dc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 20,
							uuid = "542b843a-e669-071a-84a0-576ad83ce157",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Three Personal Bait Assignments",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "ec9df766-895c-5c56-bf60-eac5f3f9738d",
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
							actionLua = "local s=data.ucobNAURDives\nif s and Now()<s.expires then s.nova=math.min(4,s.nova+1) end\nself.used=true",
							conditions = 
							{
								
								{
									"98b7576b-b51f-945b-a9a2-deafe06e9a69",
									true,
								},
							},
							name = "Hypernova Route Steps",
							uuid = "5aa033ca-5b72-10a6-b95d-231056a45a91",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9919,
							},
							uuid = "98b7576b-b51f-945b-a9a2-deafe06e9a69",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Hypernova Route Steps",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "153894af-fbb3-7941-9aad-17e9d5df5dac",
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
							actionLua = "local s=data.ucobNAURDives\nif s and Now()<s.expires and not s.casters[eventArgs.entityID] then\n s.casters[eventArgs.entityID]=true\n local n=0\n for _ in pairs(s.casters) do n=n+1 end\n s.locked=n<=2 and 1 or n==3 and 2 or 3\nend\nself.used=true",
							conditions = 
							{
								
								{
									"dddb7793-d163-de4b-9a1f-2e5c0c7d5aca",
									true,
								},
							},
							name = "Native Dive Lock Cleanup",
							uuid = "29b1c8c5-7c55-cd2c-8741-ed034d4fe65c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9931,
								9932,
								9933,
								9934,
								9935,
							},
							uuid = "dddb7793-d163-de4b-9a1f-2e5c0c7d5aca",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Native Dive Lock Cleanup",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "2a832c8c-49ce-b62d-b7b5-c126ef300587",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobNAURDives\nif not R or not R.current() or not R.isReady() or not p or not s or Now()>=s.expires then self.used=true return end\nlocal order=s.order[p.id]\nif not order then self.used=true return end\nlocal returning=order<=s.locked\nif returning then\n local untilTime=s.returnUntil and s.returnUntil[order]\n if not untilTime or Now()>=untilTime or s.returnSpread or s.returnDone then self.used=true return end\n local slot=R.mySlot()\n if s.returnBuster and (slot==\"T1\" or slot==\"T2\") then self.used=true return end\nend\n-- Estimated NAUR coordinates, independent of replay waymarks.\nlocal dest\nif returning then\n dest={x=0,y=0,z=0}\nelseif order==1 then\n dest={x=18.149,y=0,z=-9.531}\n if s.nova>=1 then\n  local a=math.atan2(dest.x,-dest.z)+math.pi/12\n  dest={x=math.sin(a)*20.5,y=0,z=-math.cos(a)*20.5}\n end\nelseif order==2 then\n -- Suppress the second arrow if the full dragon pattern was not captured.\n if not s.patternComplete then self.used=true return end\n dest={x=s.adjusted and -8 or 8,y=0,z=18.874}\n if s.nova<3 then\n  local a=math.atan2(dest.x,-dest.z)-math.pi/12\n  dest={x=math.sin(a)*20.5,y=0,z=-math.cos(a)*20.5}\n end\nelse\n dest={x=-17.667,y=0,z=10.398}\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Personal PF Route Arrow",
							uuid = "28e48c5a-839c-6b87-bf63-e72115a24e83",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Personal PF Route Arrow",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "6a421288-8149-fdee-948b-540dfef22171",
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
							actionLua = "local s=data.ucobNAURDives\nif s and Now()<s.expires then\n local spell=eventArgs.spellID\n if spell>=9931 and spell<=9935 then\n  s.returnCasters=s.returnCasters or {}\n  if not s.returnCasters[eventArgs.entityID] then\n   s.returnCasters[eventArgs.entityID]=true\n   local n=0\n   for _ in pairs(s.returnCasters) do n=n+1 end\n   local order=n==2 and 1 or n==3 and 2 or n==5 and 3 or nil\n   if order then s.returnUntil=s.returnUntil or {};s.returnUntil[order]=Now()+4000 end\n  end\n elseif spell==9920 then\n  s.returnSpreadHits=s.returnSpreadHits or {}\n  for _,id in ipairs(eventArgs.hitTargets) do s.returnSpreadHits[id]=true end\n  local n=0\n  for _ in pairs(s.returnSpreadHits) do n=n+1 end\n  if n>=4 then s.returnSpread=false end\n elseif spell==9921 then s.returnBuster=false\n elseif spell==9917 then s.returnDone=true end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"f85cedfc-dd72-98c5-9815-1339a44b01fe",
									true,
								},
							},
							name = "Return to Middle after Bait Damage",
							uuid = "ff6b9fe2-9f41-b414-8f66-a27effeea0c7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9931,
								9932,
								9933,
								9934,
								9935,
								9920,
								9921,
								9917,
							},
							uuid = "f85cedfc-dd72-98c5-9815-1339a44b01fe",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Return to Middle after Bait Damage",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "15654521-f9b7-c885-89c8-26c130c42922",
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
							actionLua = "local s=data.ucobNAURDives\nlocal t=eventArgs.line.line\nif s and Now()<s.expires and t:find(\"Fleeting light!\",1,true) then\n s.returnSpread=t:find(\"rain of stars\",1,true)~=nil\n s.returnBuster=t:find(\"red moon\",1,true)~=nil\n s.returnSpreadHits={}\nend\nself.used=true",
							name = "Regroup Quote Safety",
							uuid = "eced3039-5756-2446-9f34-4ac90460b333",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Regroup Quote Safety",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "6f28614e-ab1e-f715-9070-d8e13ec06b4c",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Spread — stay clear of the main tank",
							conditions = 
							{
								
								{
									"7cdcd6cd-f753-fc8e-b268-37cd693a07bf",
									true,
								},
							},
							uuid = "fdfef0e4-95e6-e535-bebe-b39a611e07bb",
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
							conditionLua = "local t=eventArgs.line.line\nreturn t:find(\"Fleeting light!\",1,true)~=nil and t:find(\"rain of stars\",1,true)~=nil",
							dequeueIfLuaFalse = true,
							name = "Meteor Stream quote",
							uuid = "7cdcd6cd-f753-fc8e-b268-37cd693a07bf",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 333.5,
				name = "[NAUR] P2 Dragon Dives - Meteor Stream Spread Alert",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 15,
				timerStartOffset = -8,
				uuid = "cb59ba6f-c776-486c-af2b-07f56d515c03",
				version = 2,
			},
		},
	},
	[72] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "7308f9e8-8f5b-eabc-82e3-332298bc3a58",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
	},
	[73] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "0f2911c6-4cef-8c4a-d58e-a8b082feaf96",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[77] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "3a3ccf6a-a8d6-70a6-a0aa-049cc834893a",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[79] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "e9ee0a35-aa9a-9fe9-33b4-4a237f9fa525",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
	},
	[82] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "86bf1302-8197-989e-1d18-f880eb799352",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "f9593bde-14f3-d4ff-a5b4-49bbf6d507ad",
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
							actionLua = "if eventArgs.entityContentID==2612 then\n if eventArgs.isTargetable then data.ucobEraTransition=nil\n else\n  local dives=data.ucobNAURDives\n  local quote=data.ucobBeamTiming\n  if dives and Now()<dives.expires and (dives.locked<3 or dives.returnSpread or dives.returnBuster) then self.used=true return end\n  if quote and quote.dive and Now()<quote.expires and quote.seq[quote.step] then self.used=true return end\n  if not data.ucobEraTransition or Now()>=data.ucobEraTransition.expires then data.ucobEraTransition={start=Now(),expires=Now()+9000} end\n end\nend\nself.used=true",
							name = "Transition Capture",
							uuid = "42feded1-9fc9-4a7e-b800-409bc139b5c4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 26,
				loop = true,
				mechanicTime = 403.2,
				name = "[NAUR] P2-P3 Seventh Umbral Era - Transition Capture",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "a4604485-b05b-c93c-85b0-bd157e89931f",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobEraTransition\nif not p or not s or s.knockbackAt or Now()>=s.expires then self.used=true return end\n-- Point at the most clustered group of party members (not me): the member with the most others\n-- within 6y, then the average position of that group.\nlocal pts={}\nif R and R.current() and R.isReady() then\n for _,slot in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(slot)\n  if e and e.pos and e.id~=p.id and (not e.hp or e.hp.current>0) then pts[#pts+1]=e.pos end\n end\nelse\n for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if e and e.pos and e.id~=p.id and (not e.hp or e.hp.current>0) then pts[#pts+1]=e.pos end\n end\nend\nif #pts==0 then self.used=true return end\nlocal best,bestN=nil,-1\nfor i=1,#pts do\n local n=0\n for j=1,#pts do\n  local dx,dz=pts[i].x-pts[j].x,pts[i].z-pts[j].z\n  if dx*dx+dz*dz<=36 then n=n+1 end\n end\n if n>bestN then best,bestN=pts[i],n end\nend\nlocal sx,sz,c=0,0,0\nfor j=1,#pts do\n local dx,dz=best.x-pts[j].x,best.z-pts[j].z\n if dx*dx+dz*dz<=36 then sx,sz,c=sx+pts[j].x,sz+pts[j].z,c+1 end\nend\nlocal dest={x=sx/c,y=p.pos.y,z=sz/c}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance>0.8 then\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end\nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true\n",
							name = "Party Knockback Position Arrow",
							uuid = "e2a5a8ea-19d9-f502-bb68-b29ff1f40d56",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 403.2,
				name = "[NAUR] P2-P3 Seventh Umbral Era - Party Knockback Position Arrow",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "83ff047f-7b4f-fc9d-bd51-3d34ade80387",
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
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Tank LB now - Seventh Umbral Era",
							conditions = 
							{
								
								{
									"e2146de3-b716-f994-a86d-201e1fdb5f7a",
									true,
								},
							},
							uuid = "bd7910d4-1456-2d18-b389-3401654d0be4",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobEraTransition\nif not R or not R.current() or not s or s.alerted or Now()>=s.expires or not s.knockbackAt or Now()<s.knockbackAt+1000 then return false end\nlocal slot=R.mySlot()\nif slot~=\"T1\" and slot~=\"T2\" then return false end\ns.alerted=true\nreturn true",
							name = "Tank transition once",
							uuid = "e2146de3-b716-f994-a86d-201e1fdb5f7a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 403.2,
				name = "[NAUR] P2-P3 Seventh Umbral Era - Tank LB Alert",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "cdd61806-2704-f961-8062-214bfb1f5c8a",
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
							actionLua = "local s=data.ucobEraTransition\nif s then s.knockbackAt=Now();s.expires=Now()+12000 end\nself.used=true",
							conditions = 
							{
								
								{
									"d8bd5de2-6dbc-fb1b-baaf-bd9aa2f744b0",
									true,
								},
							},
							name = "Knockback Cleanup",
							uuid = "b21aaa19-c872-004c-9a84-02b12e85dc90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9937,
							},
							uuid = "d8bd5de2-6dbc-fb1b-baaf-bd9aa2f744b0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 403.2,
				name = "[NAUR] P2-P3 Seventh Umbral Era - Knockback Cleanup",
				timeRange = true,
				timelineIndex = 82,
				timerEndOffset = 110,
				timerStartOffset = -120,
				uuid = "3a4b817b-dc7c-58f3-aa29-ac272b67b63e",
				version = 2,
			},
		},
	},
	[83] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "53303c20-f059-9b01-b2aa-243342cc923b",
			},
			objectType = "folder",
		},
	},
	[84] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "edfb85fc-5edc-9f90-4feb-718ee37fabcc",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "c4724ff1-d6ef-3830-ba94-82b9f7a3da8d",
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
									"6e74c312-36bd-9d93-bc53-476ef12648c2",
									true,
								},
								
								{
									"3dd07a5a-df9d-9d19-a33a-21f6b147e72d",
									true,
								},
								
								{
									"ebadf2fb-45eb-e934-ac48-c9fee947dd0f",
									true,
								},
								
								{
									"354f5e7e-3973-aabc-9c24-86d0206d11c2",
									true,
								},
								
								{
									"6b4cef89-8584-ca1e-8e54-673d1dcbda44",
									true,
								},
								
								{
									"9ffeee6b-d3e1-a8f1-929a-e229b598d5f3",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "9f14839b-2056-b0b9-9de5-9daed89004fc",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"6e74c312-36bd-9d93-bc53-476ef12648c2",
									true,
								},
								
								{
									"3dd07a5a-df9d-9d19-a33a-21f6b147e72d",
									true,
								},
								
								{
									"ebadf2fb-45eb-e934-ac48-c9fee947dd0f",
									true,
								},
								
								{
									"354f5e7e-3973-aabc-9c24-86d0206d11c2",
									true,
								},
								
								{
									"6b4cef89-8584-ca1e-8e54-673d1dcbda44",
									true,
								},
								
								{
									"9ffeee6b-d3e1-a8f1-929a-e229b598d5f3",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "a8fb8bb3-f6c1-49a7-a915-f148467325ae",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"6e74c312-36bd-9d93-bc53-476ef12648c2",
									true,
								},
								
								{
									"3dd07a5a-df9d-9d19-a33a-21f6b147e72d",
									true,
								},
								
								{
									"ebadf2fb-45eb-e934-ac48-c9fee947dd0f",
									true,
								},
								
								{
									"354f5e7e-3973-aabc-9c24-86d0206d11c2",
									true,
								},
								
								{
									"6b4cef89-8584-ca1e-8e54-673d1dcbda44",
									true,
								},
								
								{
									"9ffeee6b-d3e1-a8f1-929a-e229b598d5f3",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "652551f2-f3f8-27df-8614-f6563a8e32fa",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"6e74c312-36bd-9d93-bc53-476ef12648c2",
									true,
								},
								
								{
									"3dd07a5a-df9d-9d19-a33a-21f6b147e72d",
									true,
								},
								
								{
									"ebadf2fb-45eb-e934-ac48-c9fee947dd0f",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_NaturesMinne",
							uuid = "c86562e6-560a-6480-a47d-650aec4fcd27",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"6e74c312-36bd-9d93-bc53-476ef12648c2",
									true,
								},
								
								{
									"3dd07a5a-df9d-9d19-a33a-21f6b147e72d",
									true,
								},
								
								{
									"ebadf2fb-45eb-e934-ac48-c9fee947dd0f",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Mantra",
							uuid = "963f8665-0985-ba40-881e-adee028b9acf",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "3dd07a5a-df9d-9d19-a33a-21f6b147e72d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "ebadf2fb-45eb-e934-ac48-c9fee947dd0f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "354f5e7e-3973-aabc-9c24-86d0206d11c2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "6b4cef89-8584-ca1e-8e54-673d1dcbda44",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "9ffeee6b-d3e1-a8f1-929a-e229b598d5f3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Menu toggle: DPS Mitigation > Use optional mitigation (sheet's optional / if-LB2 entries).\nlocal s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_OptionalMit~=false",
							name = "Optional Mit On",
							uuid = "6e74c312-36bd-9d93-bc53-476ef12648c2",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 500,
				name = "[NAUR] DPS Mit - P3 Transition",
				timeRange = true,
				timelineIndex = 84,
				timerEndOffset = 3,
				uuid = "300df64e-b644-3786-a81f-da2eb82264ac",
				version = 2,
			},
		},
	},
	[85] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "177ae467-87eb-403b-d7fc-9e61020987b7",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[87] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "517cd931-075e-e615-9b5f-5c978b19ba81",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "316b92d0-fef7-03e4-1695-298e84f1a300",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
	},
	[88] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "72c62aa8-51b5-e334-b78a-284a1b3bb1f8",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "0057d2a3-35f9-a15b-81d0-3b4b1d58b0de",
				version = 2,
			},
			inheritedObjectUUID = "e96b8ee0-2a83-37cc-b2ee-95334cb12487",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "13c83d8b-e16e-93ce-a2d2-7b903ee89208",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath88\nif not s then s={nextSearch=0} data.ucobFlareBreath88=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss then self.used=true return end\nlocal target=boss.targetid and boss.targetid~=0 and boss.targetid~=boss.id and TensorCore.mGetEntity(boss.targetid)\nlocal heading=target and boss.pos.h or boss.pos.h\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),heading,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "3e14fad3-e0ee-0b57-8958-0c96a392ec32",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 517,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 1,
				timerStartOffset = -2.5,
				uuid = "ab0c4d88-3d67-dfdc-9c5d-b64686dc865a",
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
							actionLua = "local s=data.ucobFlareBreath88\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"16e2366b-70f4-98f1-85f1-eb2971cd7079",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "dcdae39b-95f8-8b4c-95bc-ba55b4875678",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "16e2366b-70f4-98f1-85f1-eb2971cd7079",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 517,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "185827df-3138-f53c-ade7-0ad30e505f86",
				version = 2,
			},
		},
	},
	[89] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "e39642f3-ff0e-be5f-e316-dcbde8216f03",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "04683af3-d619-ae2d-8583-71b1192f6c9e",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"4cd33d3a-4855-baff-949c-8ac35a4ae58a",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "66b0b486-949f-a88b-880d-335a2e241530",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "4cd33d3a-4855-baff-949c-8ac35a4ae58a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				mechanicTime = 525,
				name = "[NAUR] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 89,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "ff8dfff7-8b1b-85ee-a035-1ead688e5377",
				version = 2,
			},
		},
	},
	[90] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "66d60d42-7b0f-24aa-a82b-a2e0b5ca169e",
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
							actionLua = "data.ucobQuickmarch={boss=eventArgs.entityID,started=Now(),shakers={}}\nself.used=true",
							conditions = 
							{
								
								{
									"0477888d-68a4-6a4f-b8dd-dcfe277596b1",
									true,
								},
							},
							name = "Quickmarch capture dive reference",
							uuid = "a471f558-690c-fa0a-94a5-42d252ebcf3a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9954,
							},
							uuid = "0477888d-68a4-6a4f-b8dd-dcfe277596b1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 532,
				name = "Quickmarch capture dive reference",
				timeRange = true,
				timelineIndex = 90,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "9045bfb4-bb06-f023-a68b-b74439f6c201",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dest={x=0,y=p.pos.y,z=0}\nif not data.ucobQuickmarchMiddleCalled then AnyoneCore.Shotcall('Stack middle', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);data.ucobQuickmarchMiddleCalled=true end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Quickmarch - Regroup middle before dive",
							uuid = "d22a883a-9b79-fff1-87ff-6e2eda0852ea",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 532,
				name = "[NAUR] P3 Quickmarch - Regroup middle before dive",
				timeRange = true,
				timelineIndex = 90,
				timerEndOffset = 3.4,
				timerStartOffset = -2,
				uuid = "b72f8c8c-4a2f-ea7c-af0f-a9fda28331d1",
				version = 2,
			},
		},
	},
	[91] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "fc40c20e-cb47-99fa-9d30-4b708184541e",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[92] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "47b4ad17-48d5-4fd3-610f-04754cd89fe7",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "a2ae935b-1cff-3803-a0a6-fa51c2a262ed",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal angle=math.rad(60+order[slot]*20)\nlocal side=left and -1 or 1\nlocal dest={x=20*(n.x*math.cos(angle)+side*rx*math.sin(angle)),y=0,z=20*(n.z*math.cos(angle)+side*rz*math.sin(angle))}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Quickmarch personal dive and Twister bait",
							uuid = "6e33f7c5-3808-be16-bd68-bdf4dedbcc50",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 540,
				name = "Quickmarch personal dive and Twister bait",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = -0.1,
				timerStartOffset = -4.5,
				uuid = "443c7a7d-7725-c23a-881e-a362de3817d8",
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
							actionLua = "TensorCore.addAlertText(2500,\"Move for Twister\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Move for Twister\",100) end\nself.used=true\n",
							alertDuration = 2500,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "Move for Twister",
							endIfUsed = true,
							uuid = "ab1f58e0-1d42-95b9-b324-1efaa06e5529",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 540,
				name = "[NAUR] P3 Quickmarch - Twister Move",
				timelineIndex = 92,
				timerOffset = -2,
				uuid = "b22422b3-4eef-b0eb-9886-938c43685ff6",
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
							actionLua = "local now=Now()\nlocal duration=eventArgs.channelTimeMax*1000\nif duration<=0 then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nlocal old=data.ucobPersonalTwister\nif not old or old.source~=eventArgs.entityID or math.abs(old.deadline-(now+duration))>500 then\n data.ucobPersonalTwister={source=eventArgs.entityID,deadline=now+duration}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"1fb123a0-2b38-bd99-8b86-6646ad8b36f0",
									true,
								},
							},
							name = "[NAUR] P3 Twister countdown capture",
							uuid = "9549b802-f73f-b184-bef1-e09c7da6cdf7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Twister or Twisting Dive",
							spellIDList = 
							{
								9898,
								9906,
							},
							uuid = "1fb123a0-2b38-bd99-8b86-6646ad8b36f0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 540,
				name = "[NAUR] P3 Twister countdown capture",
				timeRange = true,
				timelineIndex = 92,
				timerEndOffset = 300,
				timerStartOffset = -15,
				uuid = "ed6f2dd2-7903-554d-b718-3272c8d6b4e1",
				version = 2,
			},
		},
	},
	[93] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "76dc18ce-2069-3f54-b586-560bb6a126a6",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal angle=math.rad(22.5+order[slot]*45)\nlocal side=left and -1 or 1\nlocal dest={x=12*(n.x*math.cos(angle)+side*rx*math.sin(angle)),y=0,z=12*(n.z*math.cos(angle)+side*rz*math.sin(angle))}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Quickmarch personal spread positions",
							uuid = "297b6429-8f37-3670-afc9-778fd9a11983",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 544,
				name = "Quickmarch personal spread positions",
				timeRange = true,
				timelineIndex = 93,
				timerEndOffset = -0.1,
				timerStartOffset = -3,
				uuid = "091e5ae3-5df8-4a8e-b46e-83d31da6a83e",
				version = 2,
			},
		},
	},
	[94] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "32813d45-9d58-c5c9-1f66-c447074ba195",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[96] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "8be97c62-ef09-e7a5-bf7d-209663700f9d",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal p=TensorCore.mGetPlayer()\nif string.sub(slot,1,1)==\"T\" or string.sub(slot,1,1)==\"H\" or s.shakers[p.id] then self.used=true return end\n-- NAUR: the DPS stack goes SW.\nlocal dest={x=(-n.x-rx)*0.70710678*8,y=0,z=(-n.z-rz)*0.70710678*8}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Quickmarch DPS south stack arrow",
							uuid = "af32b593-a170-fb12-bc47-2cf15e32b7da",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 548,
				name = "Quickmarch DPS SW stack arrow",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 2.4,
				timerStartOffset = -3,
				uuid = "d670a8df-b85b-174e-a782-088390421662",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.stackDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"5fe50871-5630-3263-9677-6c9b332a1531",
									true,
								},
							},
							name = "Quickmarch - Stack Resolved",
							uuid = "d8314ed4-447b-3001-b1cf-4cb0cbf86cc9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9950,
							},
							uuid = "5fe50871-5630-3263-9677-6c9b332a1531",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 548,
				name = "[NAUR] P3 Quickmarch - Stack Resolved",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "f274c598-678a-59e3-8be4-1eb63a815d7d",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Pick up Tempest tethers, then stand in front of your healer",
							conditions = 
							{
								
								{
									"715f48cc-66d6-bc03-b8e8-bb7ae18d71dd",
									true,
								},
								
								{
									"d0e78f1a-fcb5-b3b0-8665-0bad64b6a851",
									true,
								},
							},
							uuid = "deb336d6-1cdd-f23e-9108-1fb40a206854",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9950,
							},
							uuid = "715f48cc-66d6-bc03-b8e8-bb7ae18d71dd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return false end\nlocal s=R.mySlot()\nreturn s==\"T1\" or s==\"T2\"",
							dequeueIfLuaFalse = true,
							name = "Tank only",
							uuid = "d0e78f1a-fcb5-b3b0-8665-0bad64b6a851",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 548,
				name = "[NAUR] P3 Quickmarch - Tank Pick Up Tethers",
				timeRange = true,
				timelineIndex = 96,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "87b9a88d-0b22-5bee-b3e1-8e95f0723a02",
				version = 2,
			},
		},
	},
	[97] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "c96e4900-b7a7-e094-59cc-807e5ec95b10",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "35ebc967-99b0-66aa-9b61-58603a1ee89e",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.shakers[eventArgs.entityID]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"c64b576e-1da6-5904-98ca-9c1c9aa3bfc9",
									true,
								},
							},
							name = "Quickmarch Earthshaker assignments",
							uuid = "ceca4aac-c8d5-4784-b002-7faa76f27e9b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 40,
							uuid = "c64b576e-1da6-5904-98ca-9c1c9aa3bfc9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 550,
				name = "Quickmarch Earthshaker assignments",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "cc43f7b7-85e1-dfe1-8a41-5ccd261b2a22",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif not s or Now()-s.started>35000 then self.used=true return end\nif not s.north then\n local boss=TensorCore.mGetEntity(s.boss)\n if boss then\n  local length=math.sqrt(boss.pos.x*boss.pos.x+boss.pos.z*boss.pos.z)\n  if length>20 then s.north={x=boss.pos.x/length,z=boss.pos.z/length} end\n end\nend\nif not s.north then self.used=true return end\nlocal n=s.north\nlocal rx,rz=-n.z,n.x\nlocal order={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal p=TensorCore.mGetPlayer()\nif not s.shakers[p.id] then self.used=true return end\nlocal dest\n-- NAUR: H1 takes it NW, H2 NE (far out), a DPS takes it SE.\nif slot==\"H1\" then dest={x=(n.x-rx)*0.70710678*15,y=0,z=(n.z-rz)*0.70710678*15}\nelseif slot==\"H2\" then dest={x=(n.x+rx)*0.70710678*15,y=0,z=(n.z+rz)*0.70710678*15}\nelse dest={x=(rx-n.x)*0.70710678*12,y=0,z=(rz-n.z)*0.70710678*12} end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Quickmarch personal Earthshaker arrow",
							uuid = "eb391bc5-5ddd-e165-889a-8dd4f3dc1ab4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 550,
				name = "Quickmarch personal Earthshaker arrow",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 0.4,
				timerStartOffset = -5,
				uuid = "48e8dd46-7cb2-839a-8767-4a07f490fe86",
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
							actionLua = "if eventArgs.spellID==9945 or eventArgs.spellID==9946 then\n local s=data.ucobQuickmarch\n if s then s.shakeDone=true end\nend\nself.used=true",
							name = "P3 Quickmarch - Earth Shaker Resolved",
							uuid = "6916e13f-508e-33e4-98b6-a7dc0f371821",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 550,
				name = "[NAUR] P3 Quickmarch - Earth Shaker Resolved",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 2,
				timerStartOffset = -3,
				uuid = "55a68ff9-01d4-8f67-9920-6f44a70b4247",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "74556553-e48c-2ed5-84b2-2e749ce3717e",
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
							actionLua = "local player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos then return end\nlocal state=data.ucobQuickmarch\nif not state or state.shakersDone or not next(state.shakers) then return end\nlocal now=Now()\nlocal source=state.coneSource and TensorCore.mGetEntity(state.coneSource)\nif not source and now>=(state.nextConeSourceCheck or 0) then\n state.nextConeSourceCheck=now+150\n for _,entity in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=3210}) or {}) do\n  if entity.pos and Argus.getEntityModel(entity)==8168 then\n   source=entity\n   state.coneSource=entity.id\n   break\n  end\n end\nend\nif not source or not source.pos then return end\nlocal origin=source.pos\nlocal targets=state.shakers\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal danger=TensorCore.getStaticDrawer(0x660000FF,2)\nfor id in pairs(targets) do\n if id~=player.id then\n  local target=TensorCore.mGetEntity(id)\n  if target and target.alive and target.pos and TensorCore.getDistance2d(origin,target.pos)>=0.1 then\n   danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,target.pos),false,flags)\n  end\n end\nend\nif not targets[player.id] then self.used=true return end\nlocal roster=AnyoneCore and AnyoneCore.Roster\nif not roster or not roster.current() or not roster.isReady() then\n danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\n self.used=true\n return\nend\nlocal dx,dz=player.pos.x-origin.x,player.pos.z-origin.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance<0.1 then return end\nlocal fx,fz=dx/distance,dz/distance\nlocal clips=false\nfor _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local member=roster.entOf(slot)\n if member and member.id~=player.id and member.alive and member.pos then\n  local x,z=member.pos.x-origin.x,member.pos.z-origin.z\n  local lengthSquared=x*x+z*z\n  local forward=x*fx+z*fz\n  if lengthSquared<=60^2 and forward>=0 and forward*forward>=lengthSquared*0.5 then\n   clips=true\n   break\n  end\n end\nend\nlocal color=clips and 0x660000FF or 0x6600FF00\nlocal drawer=TensorCore.getStaticDrawer(color,2)\ndrawer:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\nself.used=true",
							name = "Color own cone by party overlap",
							uuid = "0696406c-da47-c2a9-b798-c124b637c0b5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 550,
				name = "[NAUR] Quickmarch - Personal Earthshaker cone",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1.5,
				timerStartOffset = -6,
				uuid = "b8fd7cf3-605a-ee3a-99d1-5e185614e196",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.shakersDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"b813f994-04a9-da1a-b105-0784285a8aef",
									true,
								},
							},
							name = "Clear Earthshaker arrow",
							uuid = "624950cb-cea3-2f73-81c5-f4d528cd3a35",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9945",
							dequeueIfLuaFalse = true,
							name = "Quickmarch Earthshaker execution",
							uuid = "b813f994-04a9-da1a-b105-0784285a8aef",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 2,
				mechanicTime = 550,
				name = "[NAUR] Quickmarch Earthshaker - Hit cleanup",
				timeRange = true,
				timelineIndex = 97,
				timerEndOffset = 1.5,
				timerStartOffset = -2,
				uuid = "e50f7228-dd5e-f4b2-8347-8e6007c85b54",
				version = 2,
			},
		},
	},
	[98] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "05a8a9d9-5ad7-2975-4f0d-2ad3609c34e9",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "d1b9038b-0199-cdc1-b00c-fd2de236c30a",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobQuickmarch\nif (slot~=\"T1\" and slot~=\"T2\") or not s or not s.stackDone or not s.north or s.wingsDone then self.used=true return end\nlocal n=s.north\nlocal side=slot==\"T1\" and -1 or 1\n-- After the DPS stack, wait with the DPS (SW) until the Earth Shakers go off, then take the tether spot.\nlocal dest0=nil\nif not s.shakeDone then\n local rx,rz=-n.z,n.x\n dest0={x=(-n.x-rx)*0.70710678*8,y=0,z=(-n.z-rz)*0.70710678*8}\nend\n-- NAUR: T1 takes the tether NW-ish, T2 NE-ish.\nlocal dest=dest0 or {x=(n.x-n.z*side)*0.70710678*6,y=0,z=(n.z+n.x*side)*0.70710678*6}\n-- LJ-style live tether check (Argus.getTethersOnEnt, 2026-11-23): while I don't hold a Tempest Wing tether (type 4),\n-- go to the non-tank holding the one on my side (T1 the left one, T2 the right one, relative to the dive north) and\n-- draw a line to them. Once I hold one, the timing-based spots above apply unchanged.\nlocal function tether4(id)\n for _,t in pairs(Argus.getTethersOnEnt(id) or {}) do if tonumber(t.type)==4 then return true end end\n return false\nend\nlocal grab=nil\nif not tether4(p.id) then\n local rx,rz=-n.z,n.x\n local holders={}\n for _,sl in ipairs({\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n  local e=R.entOf(sl)\n  if e and tether4(e.id) then holders[#holders+1]={e=e,side=e.pos.x*rx+e.pos.z*rz} end\n end\n table.sort(holders,function(a,b) return a.side<b.side end)\n if #holders>=2 then grab=holders[slot==\"T1\" and 1 or 2].e\n elseif #holders==1 then\n  local other=R.entOf(slot==\"T1\" and \"T2\" or \"T1\")\n  local mine=(holders[1].side<0)==(slot==\"T1\")\n  if mine or (other and tether4(other.id)) then grab=holders[1].e end\n end\nend\nif grab then\n dest={x=grab.pos.x,y=grab.pos.y,z=grab.pos.z}\n TensorCore.getCachedDrawer(0xFFFF00FF,0xFFFF00FF,0xFFFF00FF,0xFFFF00FF,2):addLine(p.pos.x,p.pos.y,p.pos.z,grab.pos.x,grab.pos.y,grab.pos.z,8,3)\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Quickmarch - Tank Tether Position",
							uuid = "65a45039-02a2-b1cb-a9bb-377686b685c3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 552,
				name = "[NAUR] P3 Quickmarch - Tank Tether Position",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "28a8c268-d28a-6599-8fc8-e0b40f0d3497",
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
							actionLua = "local s=data.ucobQuickmarch\nif s then s.wingsDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"14bb4610-d57f-4179-bd3a-7b21b4cf3e17",
									true,
								},
							},
							name = "Quickmarch - Tether Hit Cleanup",
							uuid = "59dc6fbe-1ed6-6905-a796-c0d73dc692f5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9943,
							},
							uuid = "14bb4610-d57f-4179-bd3a-7b21b4cf3e17",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 552,
				name = "[NAUR] P3 Quickmarch - Tether Hit Cleanup",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "07ece250-9d67-1968-bc73-afdf68f70ed8",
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
							alertDuration = 3000,
							alertPriority = 2,
							alertText = "Tether still on you: get close to a tank",
							conditions = 
							{
								
								{
									"0770b377-aad9-9b7a-84bf-e4a5c1370026",
									true,
								},
							},
							uuid = "005b1993-7357-32cb-b5fb-6924f03526f1",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not p then return false end\nlocal slot=R.mySlot()\nif not slot or slot==\"T1\" or slot==\"T2\" then return false end\nfor _,t in pairs(Argus.getTethersOnEnt(p.id) or {}) do if tonumber(t.type)==4 then return true end end\nreturn false",
							name = "I hold a Tempest Wing tether (not a tank)",
							uuid = "0770b377-aad9-9b7a-84bf-e4a5c1370026",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 552,
				name = "[NAUR] P3 Quickmarch - DPS Pass Tether Warning",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = -1.8,
				timerStartOffset = -3,
				uuid = "352eae1b-7693-ffce-829f-9b65ead29c20",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "7511b22b-c8c5-b032-98cb-266fbb0137a2",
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
									"7f0b7002-0852-9079-897c-0c47b8d5cd72",
									true,
								},
								
								{
									"f241dcfd-9c72-0230-b5c7-2f457d23b8c7",
									true,
								},
								
								{
									"cf5beca9-776c-1649-9697-64e0500e3212",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "42979708-77d4-6e96-8b35-69831eb56169",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "7f0b7002-0852-9079-897c-0c47b8d5cd72",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "f241dcfd-9c72-0230-b5c7-2f457d23b8c7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "cf5beca9-776c-1649-9697-64e0500e3212",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "16af8055-9cb0-ea7b-84d3-53d4fc3ab660",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 552,
				name = "[NAUR] DPS Mit - P3 Quickmarch (Feint/Addle)",
				timeRange = true,
				timelineIndex = 98,
				timerEndOffset = 3,
				uuid = "af529450-133c-c7ec-83d7-4732a4a898b8",
				version = 2,
			},
		},
	},
	[99] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "bfc65d26-9b00-f9e2-1fde-cf08882a9276",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "8816ba05-f8d0-f7b4-8810-a420a7d3b140",
				version = 2,
			},
			inheritedObjectUUID = "69f8189c-fb29-296c-a1f1-c56a5fa5721d",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "3da66a53-0914-7367-b660-f2c2479f73ca",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath99\nif not s then s={nextSearch=0} data.ucobFlareBreath99=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "afff50e8-9749-6f56-b759-83e6ca6eecd8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 555.9,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "c5e473c7-f290-742f-849f-09eb40bf0917",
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
							actionLua = "local s=data.ucobFlareBreath99\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"f3299529-2212-3b33-b290-3bd5a58733f6",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "f91d430c-ef25-0793-a53b-1331864fcd13",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "f3299529-2212-3b33-b290-3bd5a58733f6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 555.9,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "da788e6d-db29-f080-985e-4f150be63b5f",
				version = 2,
			},
		},
	},
	[100] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "5108150d-1034-c801-bb7c-a56b687a8fdd",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "a8ffae55-ae71-eed8-b1e9-6fc91bd53a6d",
				version = 2,
			},
			inheritedObjectUUID = "e80413de-3430-1f51-81ef-d5624e92d8f4",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "5416d923-aa3a-2d38-9fe0-422252d18ce5",
								version = 2.1,
							},
							inheritedObjectUUID = "e3b16082-04ea-ad0c-8396-aae424ec9a5d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"4352d1da-00a4-cff3-b1a1-0c7f05ba06c0",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d134d66c-c872-817c-81cc-b00c5485ef9d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"0125d6f3-4e46-78b4-9453-969a0967a4bc",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"4352d1da-00a4-cff3-b1a1-0c7f05ba06c0",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"d134d66c-c872-817c-81cc-b00c5485ef9d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "0125d6f3-4e46-78b4-9453-969a0967a4bc",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "b491c0e4-7bdb-ff41-a59d-4a9b399699d5",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"e91b861e-93bc-3028-907c-d2a10b8b43c2",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "68093938-64d6-c5ed-8184-77ce37c21756",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "e91b861e-93bc-3028-907c-d2a10b8b43c2",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				mechanicTime = 563.9,
				name = "[NAUR] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "014342ce-a505-f14e-9270-15aa9c28b2db",
				version = 2,
			},
		},
	},
	[101] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "754f33df-1777-fd9f-86ef-81ec277bec8a",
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
							actionLua = "data.ucobBlackfireGuide={hits=0,expires=Now()+20000}\nself.used=true",
							conditions = 
							{
								
								{
									"60d3b8b7-1ae0-7b5c-bfd8-a76f1c5cf0ec",
									true,
								},
							},
							name = "Blackfire Trio - Bait capture",
							uuid = "93d650a1-0b15-4b11-9607-7a9554cab8a0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9955,
							},
							uuid = "60d3b8b7-1ae0-7b5c-bfd8-a76f1c5cf0ec",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 572,
				name = "[NAUR] Blackfire Trio - Bait capture",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 2,
				timerStartOffset = -5,
				uuid = "90dd9f5a-6d7b-92b7-a9e4-dc3386d13eb7",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.ucobBlackfireGuide\nif not s or Now()>=s.expires then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nif s.hits>0 then\n if not s.dest then self.used=true return end\n dest=s.dest\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Blackfire Trio - Center then Nael",
							uuid = "09ae2e79-ebbc-d480-9e7a-42f93bcab335",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 572,
				name = "[NAUR] Blackfire Trio - Center then Nael",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 10,
				timerStartOffset = -3,
				uuid = "a8e71612-ef03-de75-b5d6-05e77b8a407c",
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
							actionLua = "TensorCore.addAlertText(4500,\"Stack middle\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Stack middle\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Stack middle",
							conditions = 
							{
								
								{
									"73702a4b-1126-39ce-8e87-96c865d73fe2",
									true,
								},
							},
							uuid = "280485d3-e775-e78c-a99c-7f52ba2bc723",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9955,
							},
							uuid = "73702a4b-1126-39ce-8e87-96c865d73fe2",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 572,
				name = "[NAUR] P3 Blackfire Trio - Stack Middle",
				timeRange = true,
				timelineIndex = 101,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "5f8730b6-807b-449d-8798-bc82b1a03349",
				version = 2,
			},
		},
	},
	[102] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "0786c6b3-8724-9537-35ad-51057a4fbe83",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[103] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "3e8dc768-689a-b94c-7b03-24f2ad6a0178",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "d7727552-d05e-2048-aed9-0eca85084e17",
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
							actionLua = "local s=data.ucobBlackfireGuide\nif s then\n s.hits=s.hits+1\n if not s.dest then\n  for _,e in pairs(EntityList(\"\")) do\n   if e.contentid==2612 then\n    local r=math.sqrt(e.pos.x*e.pos.x+e.pos.z*e.pos.z)\n    if r>20 then s.dest={x=e.pos.x/r*16,y=0,z=e.pos.z/r*16} end\n    break\n   end\n  end\n end\n if s.hits>=5 then data.ucobBlackfireGuide=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"a9da9bf6-660e-f1d8-b5b4-186a20cf0fb1",
									true,
								},
							},
							name = "Blackfire Trio - Move toward Nael capture",
							uuid = "3fb87d52-57f9-48dd-954b-6b742f891d5c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9901,
							},
							uuid = "a9da9bf6-660e-f1d8-b5b4-186a20cf0fb1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 576,
				name = "[NAUR] Blackfire Trio - Move toward Nael capture",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 7,
				timerStartOffset = -3,
				uuid = "aa3bf50f-3ca7-1758-b3be-95edea3ca862",
				version = 2,
			},
		},
	},
	[104] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "813ef929-987c-f1e5-1bc2-88d7cfb39af9",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[106] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "12afe11f-33db-1bcb-dd60-9ca1332f516f",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "ce3da0ce-39c2-40c8-bac1-83e9167a6098",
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
							actionLua = "local event = eventArgs\nif not event.x or not event.y or not event.z then return end\nlocal puddles = data.ucobBlackfirePuddles or {}\ndata.ucobBlackfirePuddles = puddles\npuddles[event.entityID] = {x=event.x, y=event.y, z=event.z}\nself.used = true",
							conditions = 
							{
								
								{
									"1a778675-c750-164a-ac6f-ca08046c767e",
									true,
								},
							},
							name = "[LPDU] Blackfire - Capture Hypernova puddles",
							uuid = "81e523a7-1fef-32da-8fa9-951d0c106394",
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
							conditionLua = "local e = eventArgs\nreturn e.entityContentID == 2003393 and e.keyID == 2003393 and e.type == 7 and e.flags == 5 and e.state == 0",
							dequeueIfLuaFalse = true,
							name = "Actual Hypernova ground effect",
							uuid = "1a778675-c750-164a-ac6f-ca08046c767e",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 29,
				loop = true,
				mechanicTime = 586.1,
				name = "[NAUR] Blackfire - Capture Hypernova puddles",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 9,
				timerStartOffset = -2,
				uuid = "2a29d7c9-2e84-3087-b7a7-1c7e59211c38",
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
							actionLua = "local puddles = data.ucobBlackfirePuddles\nif not puddles then return end\nlocal drawer = TensorCore.getStaticDrawer(0x604040FF, 2)\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nfor _, puddle in pairs(puddles) do\n drawer:addCircle(puddle.x, puddle.y, puddle.z, 5, false, flags)\nend\nself.used = true",
							name = "[LPDU] Blackfire - Hypernova puddle hazards",
							uuid = "84eccf96-ef22-c171-9342-5e0e15650bb6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 586.1,
				name = "[NAUR] Blackfire - Hypernova puddle hazards",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 16,
				timerStartOffset = -2,
				uuid = "ce207bb5-0c9b-9ed9-a993-9f4b5c5f1114",
				version = 2,
			},
		},
	},
	[108] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "9f5e6fd5-c2a0-58f9-1d93-f9a3a59033e5",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "c36bc7e0-b9cc-36e8-ad43-dcdc22f9897b",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif not s then\n s={towers={},marked={},markerCount=0,hyper=0,expires=Now()+11000}\n for _,e in pairs(TensorCore.entityList(\"\")) do\n  if e.contentid==2612 and Argus.getEntityModel(e)==8161 then\n   local r=math.sqrt(e.pos.x^2+e.pos.z^2)\n   if r>20 then s.nx=e.pos.x/r s.nz=e.pos.z/r end\n   break\n  end\n end\n data.ucobBlackfireTowerChoice=s\nend\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and not s.towers[eventArgs.entityID] then\n s.towers[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z}\n AnyoneCore.addWorldTextCountdown(eventArgs.channelTimeMax*1000,{x=e.pos.x,y=e.pos.y+1,z=e.pos.z},0xFFFFFFFF,true,1.4)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"ea235b53-a140-b4c8-8274-231aee739cdd",
									true,
								},
							},
							name = "Tower Capture",
							uuid = "9e3e54dc-1803-3a6b-a77f-e01eccb51047",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "ea235b53-a140-b4c8-8274-231aee739cdd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] Blackfire DPS Towers - Tower Capture",
				timeRange = true,
				timelineIndex = 108,
				timerStartOffset = -10,
				uuid = "6ac908db-a7fc-9505-a1d7-b09785585a10",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif s and not s.marked[eventArgs.entityID] then\n s.marked[eventArgs.entityID]=true s.markerCount=s.markerCount+1\nend\nself.used=true",
							conditions = 
							{
								
								{
									"3b8b0210-45e3-e67d-9042-e5bf5ddc5c11",
									true,
								},
							},
							name = "Stack Marker Capture",
							uuid = "1e0bc32d-ae5c-443e-bf8b-136d7fd61213",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 39,
							uuid = "3b8b0210-45e3-e67d-9042-e5bf5ddc5c11",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] Blackfire DPS Towers - Stack Marker Capture",
				timeRange = true,
				timelineIndex = 108,
				timerStartOffset = -10,
				uuid = "fcb05295-6ce1-26aa-a99f-5dbeb1d40326",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif s then\n s.hyper=s.hyper+1\n if s.nx and s.marked[eventArgs.targetID] then\n  local r=math.min(21,8+s.hyper*4)\n  s.stackDest={x=-s.nx*r,y=0,z=-s.nz*r}\n  s.stackRetreat=true\n  local p=TensorCore.mGetPlayer()\n  if p and s.marked[p.id] then AnyoneCore.Shotcall('Back to wall', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2dfe25b3-49b2-e8df-854c-05e364118d5a",
									true,
								},
							},
							name = "Hypernova Entry",
							uuid = "2288931e-0a39-b69b-baa7-4271b99ce0e7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9919,
							},
							uuid = "2dfe25b3-49b2-e8df-854c-05e364118d5a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] Blackfire DPS Towers - Hypernova Entry",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -7,
				uuid = "8525db0a-2dd4-2dff-9e2f-6f4f82d5404a",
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
							actionLua = "data.ucobBlackfireTowerChoice=nil\nself.used=true",
							conditions = 
							{
								
								{
									"86fb15ad-4a88-3f21-b263-42fbfff5cebd",
									true,
								},
							},
							name = "Resolution Cleanup",
							uuid = "e90085a3-e6fa-4f3a-a41b-4498b7e304ac",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "86fb15ad-4a88-3f21-b263-42fbfff5cebd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] Blackfire DPS Towers - Resolution Cleanup",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "b98b8298-c0b2-6126-9c90-33548dd68f4a",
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
							actionLua = "local s=data.ucobBlackfireTowerChoice\nif s then s.stackDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"b865ada2-1345-b86e-af25-891cef912cd6",
									true,
								},
							},
							name = "Stack Resolution",
							uuid = "62eca1a3-4b05-bfbb-b478-107c803f76b9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9950,
							},
							uuid = "b865ada2-1345-b86e-af25-891cef912cd6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] Blackfire DPS Towers - Stack Resolution",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -4,
				uuid = "299985f2-0855-8388-8a6f-2397f2857019",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- Profile-owned preferences; no dependency on Minion's settings subsystem.\nlocal profileStore=_G.NAUR_UCOB_SettingsStore\nif not profileStore or profileStore.fileApiVersion~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[UCOB-NAUR.lua]]\n local values=profileStore and profileStore.values or {}\n if not profileStore and FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then values=saved end\n end\n profileStore=profileStore or {values=values}\n profileStore.path=path\n function profileStore.encode()\n  local lines={}\n  local function encode(s)return (s:gsub('[%%\\t\\r\\n]',function(c)return string.format('%%%02X',string.byte(c))end))end\n  local function visit(values,path)\n   local keys={};for key in pairs(values)do if type(key)=='string' and key:match('^[%w_]+$')then keys[#keys+1]=key end end;table.sort(keys)\n   for _,key in ipairs(keys)do\n    local value=values[key];local full=path=='' and key or path..'.'..key;local kind=type(value)\n    if kind=='table' then visit(value,full)\n    elseif kind=='string' then lines[#lines+1]=full..'\\ts\\t'..encode(value)\n    elseif kind=='number' then lines[#lines+1]=full..'\\tn\\t'..tostring(value)\n    elseif kind=='boolean' then lines[#lines+1]=full..'\\tb\\t'..tostring(value)end\n   end\n  end\n  visit(profileStore.values,'');return table.concat(lines,'\\n')..'\\n'\n end\n function profileStore.save()\n  local text=profileStore.encode()\n  if text==profileStore.saved then return true end\n  if text==profileStore.failedContent then return false end\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local ok,why=pcall(FileSave,path,profileStore.values)\n  if not ok then profileStore.error=tostring(why);profileStore.failedContent=text;return false end\n  profileStore.saved=text;profileStore.error=nil;profileStore.failedContent=nil;return true\n end\n profileStore.fileApiVersion=1\n _G.NAUR_UCOB_SettingsStore=profileStore\nend\n\nlocal rootSettings=profileStore or (_G and profileStore)\nlocal ucobSettings=rootSettings and rootSettings.values\nif not ucobSettings then return end\nlocal s=data.ucobBlackfireTowerChoice\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not s or Now()>=s.expires or not s.nx or s.markerCount~=4 or not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif slot~=\"M1\" and slot~=\"M2\" and slot~=\"R1\" and slot~=\"R2\" then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal choice=ucobSettings.NAUR_UCOB_BlackfireTower\nlocal dest=nil\nif s.marked[p.id] then\n if s.stackDone and not s.stackRetreat then self.used=true return end\n s.stackDest=s.stackDest or {x=-s.nx*8,y=0,z=-s.nz*8}\n dest=s.stackDest\nelse\n if choice~=\"Close\" and choice~=\"Far\" then\n  -- NAUR: any priority for DPS towers, so mark both DPS-side (CCW) towers.\n  if s.hyper>=2 then\n   local ring=TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,0xFF00FF00,2)\n   for _,t in pairs(s.towers) do if t.x*s.nz-t.z*s.nx>0 then ring:addCircle(t.x,t.y,t.z,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end\n  end\n  self.used=true return\n end\n if s.choice~=choice then\n  local selected=nil local score=nil local count=0\n  -- Facing Nael: NAUR DPS left, supports right.\n  for _,t in pairs(s.towers) do\n   if t.x*s.nz-t.z*s.nx>0 then\n    count=count+1\n    local n=t.x*s.nx+t.z*s.nz\n    if not score or (choice==\"Close\" and n>score) or (choice==\"Far\" and n<score) then selected=t score=n end\n   end\n  end\n  if count~=2 or not selected then self.used=true return end\n  s.choice=choice s.selected=selected\n  local r=math.sqrt(selected.x^2+selected.z^2)\n  s.stage={x=selected.x/r*(r+4),y=selected.y,z=selected.z/r*(r+4)}\n end\n dest=s.hyper>=2 and s.selected or s.stage\n local phase=s.hyper>=2 and 'Soak tower' or 'Wait outside'\n if s.stageLabel~=phase then\n  AnyoneCore.addTimedWorldText(math.max(1,s.expires-Now()),phase,{x=dest.x,y=dest.y+1,z=dest.z},0xFFFFFFFF,true,1)\n  AnyoneCore.Shotcall(phase, not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n  s.stageLabel=phase\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Close-Far Personal Arrow",
							uuid = "6d1dfcec-1baa-eedf-97ef-c38a75752e92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] Blackfire DPS Towers - Close-Far Personal Arrow",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "5aeed29c-6eea-d9ac-a953-6395bdcd19ef",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobBlackfireTowerChoice\nif not s or Now()>=s.expires or not s.nx or s.markerCount~=4 or (slot~=\"T1\" and slot~=\"T2\" and slot~=\"H1\" and slot~=\"H2\") then self.used=true return end\nlocal dest\nif s.marked[p.id] then\n if s.stackDone and not s.stackRetreat then self.used=true return end\n dest=s.stackDest or {x=-s.nx*8,y=0,z=-s.nz*8}\nelse\n local count=0\n local score=nil\n local selected=nil\n local close=slot==\"T1\" or slot==\"T2\"\n for _,t in pairs(s.towers) do\n  if t.x*s.nz-t.z*s.nx<0 then\n   count=count+1\n   local n=t.x*s.nx+t.z*s.nz\n   if not score or (close and n>score) or (not close and n<score) then selected=t;score=n end\n  end\n end\n if count~=2 or not selected then self.used=true return end\n dest=selected\n if s.hyper<2 then\n  local r=math.sqrt(dest.x^2+dest.z^2)\n  if r<1 then self.used=true return end\n  dest={x=dest.x/r*(r+4),y=dest.y,z=dest.z/r*(r+4)}\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Blackfire - Support Tower and Stack Arrow",
							uuid = "c29ce067-c5f1-2921-915a-209aa5146193",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 590,
				name = "[NAUR] P3 Blackfire - Support Tower and Stack Arrow",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "ef827278-2966-5e26-91ea-099f02521e1a",
				version = 2,
			},
		},
	},
	[109] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "778bc6c2-c9a1-dac6-196c-98987da7e2d2",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "dd774e5b-a938-ffcf-5761-df71c21fc88b",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
	},
	[110] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "fa9e1b5c-0522-4430-6638-b6c2face59ec",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "rDPS Mitigation",
				uuid = "1d18c8c9-3982-1dab-b651-a800c9b6812e",
				version = 2,
			},
			inheritedObjectUUID = "a1ff3d2a-8dbc-8e9d-afd8-decd60a2d325",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "a2660df4-a204-c6b1-b708-a78086c7d7e9",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"80d45fe1-d868-e290-b4fa-cb862bc2dd38",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "86b12894-c661-c644-ac36-d2ec3321633d",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"80d45fe1-d868-e290-b4fa-cb862bc2dd38",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "71bb39df-d0c8-f7a7-aa34-9c172bc8be01",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"80d45fe1-d868-e290-b4fa-cb862bc2dd38",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "80d45fe1-d868-e290-b4fa-cb862bc2dd38",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "d34ab4d1-0206-64cb-b978-29355272b918",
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
									"386a2079-d365-12b7-ad09-bcc435c47338",
									true,
								},
								
								{
									"a11bb333-9cb4-2b01-b338-41db6e052305",
									false,
								},
								
								{
									"c61c5aa2-7d64-2dce-ac31-ecaf26463ef6",
									true,
								},
								
								{
									"fa29d952-75bd-6e52-932b-13bd031e0c2a",
									true,
								},
								
								{
									"098856b7-2010-fec3-84ae-5b36be14d0c6",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "06bf3f5f-20ea-3fba-8eea-23dfe042363e",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"386a2079-d365-12b7-ad09-bcc435c47338",
									true,
								},
								
								{
									"a11bb333-9cb4-2b01-b338-41db6e052305",
									false,
								},
								
								{
									"c61c5aa2-7d64-2dce-ac31-ecaf26463ef6",
									true,
								},
								
								{
									"fa29d952-75bd-6e52-932b-13bd031e0c2a",
									true,
								},
								
								{
									"098856b7-2010-fec3-84ae-5b36be14d0c6",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "711dc387-500b-6288-8338-1bccf1a6c12d",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"386a2079-d365-12b7-ad09-bcc435c47338",
									true,
								},
								
								{
									"a11bb333-9cb4-2b01-b338-41db6e052305",
									false,
								},
								
								{
									"c61c5aa2-7d64-2dce-ac31-ecaf26463ef6",
									true,
								},
								
								{
									"fa29d952-75bd-6e52-932b-13bd031e0c2a",
									true,
								},
								
								{
									"098856b7-2010-fec3-84ae-5b36be14d0c6",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "8c6cf2fb-79b5-546a-8b79-4da417649d86",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"386a2079-d365-12b7-ad09-bcc435c47338",
									true,
								},
								
								{
									"a11bb333-9cb4-2b01-b338-41db6e052305",
									false,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_NaturesMinne",
							uuid = "ad84f3d8-16be-0887-a6da-2c27e54370dc",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"386a2079-d365-12b7-ad09-bcc435c47338",
									true,
								},
								
								{
									"a11bb333-9cb4-2b01-b338-41db6e052305",
									false,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Mantra",
							uuid = "24b71158-5c30-9043-a414-695cbff085bf",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "386a2079-d365-12b7-ad09-bcc435c47338",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "a11bb333-9cb4-2b01-b338-41db6e052305",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "c61c5aa2-7d64-2dce-ac31-ecaf26463ef6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "fa29d952-75bd-6e52-932b-13bd031e0c2a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "098856b7-2010-fec3-84ae-5b36be14d0c6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 596,
				name = "[NAUR] DPS Mit - P3 Blackfire",
				timeRange = true,
				timelineIndex = 110,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "14f0df5f-972f-66b5-97d0-7f5a93b9de30",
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
									"55df08ee-6395-a896-bcb4-d7f4e62c0e5a",
									true,
								},
								
								{
									"264cff45-394f-c025-ac63-a7830ad69f59",
									false,
								},
								
								{
									"92f391d3-6099-5b81-86f2-f815c2d67ac5",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "7e600c57-1bf0-001d-9a20-9d2f4e10130f",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"55df08ee-6395-a896-bcb4-d7f4e62c0e5a",
									true,
								},
								
								{
									"199ef1ba-0505-e7fa-8db6-974cd6913a6a",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "0c2df642-f0b9-0ae1-951c-7478969aca75",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "55df08ee-6395-a896-bcb4-d7f4e62c0e5a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "264cff45-394f-c025-ac63-a7830ad69f59",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "92f391d3-6099-5b81-86f2-f815c2d67ac5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "199ef1ba-0505-e7fa-8db6-974cd6913a6a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 596,
				name = "[NAUR] DPS Mit - P3 Blackfire (Feint/Addle)",
				timeRange = true,
				timelineIndex = 110,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "10ca7ab5-b1d2-b58d-bad1-53ab5424d311",
				version = 2,
			},
		},
	},
	[111] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "f60dee36-ab4f-e451-b5c0-d48382fe798e",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath111\nif not s then s={nextSearch=0} data.ucobFlareBreath111=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "95c4c3b4-c9a2-f466-bd3a-3081f85afccb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 605,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "90aaabb5-4bcb-11f0-9a9f-f05c4f6a2169",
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
							actionLua = "local s=data.ucobFlareBreath111\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"c862616c-6262-bde7-8df6-b529cb5b8223",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "29cebbaa-a5c2-e01e-8e77-cd288cdd9b9b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "c862616c-6262-bde7-8df6-b529cb5b8223",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 605,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 111,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "e4e938b1-0c35-b352-a746-77fb2b8900a9",
				version = 2,
			},
		},
	},
	[112] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "c6eb4652-5655-6d43-9a78-0e2d57284256",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath112\nif not s then s={nextSearch=0} data.ucobFlareBreath112=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "7523e84b-2598-e45a-8103-956f30945c65",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 607,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 112,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "466402f8-dcec-c9ae-a43f-739e07179807",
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
							actionLua = "local s=data.ucobFlareBreath112\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"4f563028-9d08-fd3a-ad06-cdeae84a1c4b",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "e6e476fe-edfc-f850-9830-a182de9ca24a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "4f563028-9d08-fd3a-ad06-cdeae84a1c4b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 607,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 112,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "2229c10e-5df6-bd47-968a-69355898aa6a",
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
				name = "store\\anyone\\ucob\\universal",
				uuid = "61d70091-0fc3-f935-1b16-4ffbf35ddaa1",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "eb856b5c-c043-de47-a64a-3d3b4efd1f2f",
				version = 2,
			},
			inheritedObjectUUID = "d68ae422-6216-396b-8246-416424a43dda",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "4af54728-0bbf-7c62-8133-91f0e76a9fd8",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath113\nif not s then s={nextSearch=0} data.ucobFlareBreath113=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "b3472b9e-f48f-3e53-85a9-5a222e5c5a77",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 609,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 113,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "dbc5d069-7053-787f-99ee-b0335217d7bd",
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
							actionLua = "local s=data.ucobFlareBreath113\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"1ccd9724-221a-7709-a58b-7cc74ae457a1",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "314da43c-08f8-8e2d-a83f-89024c47643f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "1ccd9724-221a-7709-a58b-7cc74ae457a1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 609,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 113,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "acc44013-c3ac-e9e7-9ff8-7d158c290bb6",
				version = 2,
			},
		},
	},
	[115] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "c507d61b-9219-6007-1f1f-99f1d179e36b",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[116] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "5cd0eee2-ff43-963e-3cb3-c2bc910062f2",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "8e6bb59a-f9df-3f35-aa1c-41d4a567603c",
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
							actionLua = "local t=eventArgs.line.line:gsub(\"%s+\",\" \")\nlocal seq=nil\nif t:find(\"From on high I descend, the moon and stars to bring\",1,true) then seq={9918,9916}\nelseif t:find(\"From hallowed moon I descend, a rain of stars to bring\",1,true) then seq={9916,9918} end\nif seq then\n local nael=nil\n for _,e in pairs(EntityList(\"\")) do if e.contentid==2612 and Argus.getEntityModel(e)==8161 then nael=e.id;break end end\n data.ucobFellruinGuide={seq=seq,step=1,nael=nael,expires=Now()+18000,nextAt=Now()+5100}\nend\nself.used=true",
							name = "Fellruin - Quote Sequence",
							uuid = "7341ecf2-f502-43e2-b298-b09474db661d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 626.6,
				name = "[NAUR] P3 Fellruin - Quote Sequence",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "db98b70e-143a-45b2-abf4-6c8ea4de50ae",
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
							actionLua = "local s=data.ucobFellruinGuide\nif not s or Now()>=s.expires then self.used=true return end\nif s.seq[s.step]==eventArgs.spellID then s.step=s.step+1;s.nextAt=Now()+3100;s.timerStep=nil end\nif eventArgs.spellID==9905 and not s.profDone then\n s.profDone=true;s.nextAt=Now()+3100;s.timerStep=nil\n data.ucobFellruinLinks=nil\n AnyoneCore.Shotcall('Out of link, spread!', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\n s.lastCall='Out of link, spread!'\nend\nif eventArgs.spellID==9920 then data.ucobFellruinGuide=nil end\nself.used=true",
							conditions = 
							{
								
								{
									"7b73a266-7f53-4c39-a695-b4fd1d1bdb8d",
									true,
								},
							},
							name = "Fellruin - Quote Damage Steps",
							uuid = "fdea0223-1fb3-ef3c-aafb-3a8bd873aa78",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9918,
								9916,
								9905,
								9920,
							},
							uuid = "7b73a266-7f53-4c39-a695-b4fd1d1bdb8d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 626.6,
				name = "[NAUR] P3 Fellruin - Quote Damage Steps",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 17,
				timerStartOffset = -6,
				uuid = "7fcb2b91-21cc-92b5-9e06-13ca66c8b848",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nlocal s=data.ucobFellruinGuide\nif not R or not R.current() or not R.isReady() or not p or not s or Now()>=s.expires or not s.nael then self.used=true return end\nlocal slot=R.mySlot()\nlocal nael=TensorCore.mGetEntity(s.nael)\nif not slot or (not nael and not s.profDone) then self.used=true return end\nlocal nextSpell=s.seq[s.step]\nlocal spread=nextSpell==9918 or s.profDone\nlocal links=data.ucobFellruinLinks\nif links and Now()<links.expires and not (nextSpell==9918 and not s.profDone) then self.used=true return end\nif spread then\n local radius=s.profDone and 4 or 3\n local clear=true\n for _,other in ipairs({'T1','T2','H1','H2','M1','M2','R1','R2'}) do\n  local e=R.entOf(other)\n  if e and e.id~=p.id and e.hp.current>0 and (p.pos.x-e.pos.x)^2+(p.pos.z-e.pos.z)^2<radius^2 then clear=false;break end\n end\n local color=clear and GUI:ColorConvertFloat4ToU32(.15,1,.2,.7) or GUI:ColorConvertFloat4ToU32(1,.15,.15,.7)\n local d=TensorCore.getStaticDrawer(color,2)\n d:addCircle(p.pos.x,p.pos.y,p.pos.z,radius,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n if s.nextAt and Now()<s.nextAt and s.timerStep~=s.step then\n  AnyoneCore.addWorldTextCountdown(s.nextAt-Now(),setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1.8 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9)\n  s.timerStep=s.step\n end\n local call=s.profDone and 'Out of link, spread!' or 'Spread for dive'\n if s.lastCall~=call then AnyoneCore.Shotcall(call, not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);s.lastCall=call end\n self.used=true return\nend\nif nextSpell~=9916 then self.used=true return end\nlocal np=nael.pos\nlocal dest=nil\nif slot=='T1' or slot=='T2' then\n local b=nil\n for _,e in pairs(TensorCore.entityList('')) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then b=e.pos;break end end\n if not b then self.used=true return end\n local dx,dz=b.x-np.x,b.z-np.z;local r=math.sqrt(dx*dx+dz*dz)\n if r<1 then self.used=true return end\n dest={x=np.x+dx/r*2,y=np.y,z=np.z+dz/r*2}\nelse\n local best,score=nil,math.huge\n for _,e in pairs(TensorCore.entityList('')) do\n  if e.contentid==2001151 then\n   local r=(e.pos.x-np.x)^2+(e.pos.z-np.z)^2\n   if r<score then best=e.pos;score=r end\n  end\n end\n if not best or score>36 then self.used=true return end\n dest={x=best.x,y=best.y,z=best.z}\nend\nif s.lastCall~='Under Nael' then AnyoneCore.Shotcall('Under Nael', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);s.lastCall='Under Nael' end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Fellruin - Quickmarch Spread and Dynamo",
							uuid = "c5660c77-9c28-4d54-b0a1-5e1a54686e7f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 626.6,
				name = "[NAUR] P3 Fellruin - Quickmarch Spread and Dynamo",
				timeRange = true,
				timelineIndex = 116,
				timerEndOffset = 17,
				timerStartOffset = -6,
				uuid = "aca9d950-a390-9b72-9077-ab1cb908396d",
				version = 2,
			},
		},
	},
	[118] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "7977d594-c9b8-63c8-1a82-6d5a3547abe4",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "2ce49414-307b-0d3c-b07a-064075d7f348",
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
							actionLua = "local links={}\n-- NAUR: the party takes the Neurolink opposite Bahamut; facing Bahamut, T1 takes the left one, T2 the right one.\n-- Bahamut (3210/8168) sits mid-arena until about 3.7s into Aetheric Profusion (log 2026-08-27 15:18), so when it is\n-- not out yet, use the Nael+Twin midpoint: the bosses are 120 degrees apart, so Bahamut is opposite that midpoint.\nlocal baha,nael,twin=nil,nil,nil\nfor _,e in pairs(EntityList(\"\")) do\n if e.contentid==3210 and Argus.getEntityModel(e)==8168 then baha=e.pos\n elseif e.contentid==2612 then nael=e.pos\n elseif e.contentid==1482 then twin=e.pos end\n if e.contentid==2001151 then links[#links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\nend\nlocal fx,fz=nil,nil\nif baha and baha.x^2+baha.z^2>9 then fx,fz=baha.x,baha.z\nelseif nael and twin then fx,fz=-(nael.x+twin.x),-(nael.z+twin.z) end\nlocal r=fx and math.sqrt(fx*fx+fz*fz) or 0\nif r>1 and #links==3 then\n fx,fz=fx/r,fz/r\n table.sort(links,function(a,b) return a.x*fx+a.z*fz<b.x*fx+b.z*fz end)\n do\n  local lx,lz=fz,-fx\n  if links[2].x*lx+links[2].z*lz<links[3].x*lx+links[3].z*lz then links[2],links[3]=links[3],links[2] end\n  data.ucobFellruinLinks={party=links[1],T1=links[2],T2=links[3],expires=Now()+eventArgs.channelTimeMax*1000+1000}\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n if R and R.current() then\n  local slot=R.mySlot()\n  local guide=data.ucobFellruinGuide\n  if slot=='T1' or slot=='T2' then\n   AnyoneCore.Shotcall(slot=='T1' and 'Left Neurolink, face Bahamut' or 'Right Neurolink, face Bahamut', not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\n  elseif not guide or guide.seq[guide.step]~=9918 then\n   if not guide or guide.lastCall~='Under Nael' then AnyoneCore.Shotcall('Under Nael', not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n   if guide then guide.lastCall='Under Nael' end\n  end\n end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0715f608-bb2d-dd04-8024-2dc9a430b40b",
									true,
								},
							},
							name = "Fellruin Aetheric Profusion - Links capture",
							uuid = "fee5b6b7-5eac-013d-86bd-ff3945ccc726",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9905,
							},
							uuid = "0715f608-bb2d-dd04-8024-2dc9a430b40b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 638.1,
				name = "[NAUR] Fellruin Aetheric Profusion - Links capture",
				timeRange = true,
				timelineIndex = 118,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "5452d5ec-422e-ea85-82fa-7bd4f386fd40",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal guide=data.ucobFellruinGuide\nif guide and (guide.profDone or guide.seq[guide.step]==9918) then self.used=true return end\nlocal s=data.ucobFellruinLinks\nif not s or Now()>s.expires then self.used=true return end\nlocal dest=s[slot] or s.party\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nif guide and not guide.profDone then\n local nextSpell=guide.seq[guide.step]\n local call=nil\n if nextSpell==9916 and slot~='T1' and slot~='T2' then call='Under Nael'\n elseif not nextSpell then call='Stay in your link' end\n if call and guide.lastCall~=call then AnyoneCore.Shotcall(call, not (NAUR_TTS and NAUR_TTS.enabled==false),3,false);guide.lastCall=call end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Fellruin Aetheric Profusion - Assigned Neurolink",
							uuid = "fb3b20b0-c8e6-f7e1-a67d-d0e59699e9ad",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 638.1,
				name = "[NAUR] Fellruin Aetheric Profusion - Assigned Neurolink",
				timeRange = true,
				timelineIndex = 118,
				timerEndOffset = 3,
				timerStartOffset = -5,
				uuid = "8894aeff-7a57-aeb4-9201-12f7e770f916",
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
							actionLua = "data.ucobFellruinLinks=nil\nself.used=true",
							conditions = 
							{
								
								{
									"a3d676a0-eac3-5dc5-8e8d-46d2b69cafec",
									true,
								},
							},
							name = "Fellruin Aetheric Profusion - Resolution",
							uuid = "7a1c9191-de02-8d7a-ba11-0a35c7f82e7f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9905,
							},
							uuid = "a3d676a0-eac3-5dc5-8e8d-46d2b69cafec",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 638.1,
				name = "[NAUR] Fellruin Aetheric Profusion - Resolution",
				timeRange = true,
				timelineIndex = 118,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "0f90bf79-2ede-42bd-a788-1b654d347abf",
				version = 2,
			},
		},
	},
	[119] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "c1184bbf-3d17-ed93-3fb5-050d68ebdc8f",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[121] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "836bae2d-41af-7896-b733-ae702830bc62",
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
									"11cb650b-41a7-c2e2-9a4e-32fedf6a398b",
									true,
								},
								
								{
									"dc535332-e5dd-80fc-8f67-131d4fb9746f",
									true,
								},
								
								{
									"c49eadf5-5c05-0779-b54d-e4a7c3c1e5a6",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "8e4dfa57-1d7a-eeb9-8ecf-98a8f2b5f86c",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "11cb650b-41a7-c2e2-9a4e-32fedf6a398b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "dc535332-e5dd-80fc-8f67-131d4fb9746f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "c49eadf5-5c05-0779-b54d-e4a7c3c1e5a6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "db1c0132-daee-0a87-bfb3-eae50d521aec",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 646.1,
				name = "[NAUR] DPS Mit - P3 Fellruin (Feint/Addle)",
				timeRange = true,
				timelineIndex = 121,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "bb36d5c0-342c-d389-9837-355aade091f9",
				version = 2,
			},
		},
	},
	[122] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "272d5209-e6db-31ad-1fbb-c42fcd34b4d9",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "a5ff14cb-e275-c2a6-89ad-0224d9c74250",
				version = 2,
			},
			inheritedObjectUUID = "fb839f4c-3829-c315-ba02-dc7547b618d0",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "f22c480c-f1da-9c4d-85d5-b22259ddaacc",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath122\nif not s then s={nextSearch=0} data.ucobFlareBreath122=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "7ff75d2f-dbc0-3324-89f0-cf6a93b1ae7b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 651.4,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 122,
				timerEndOffset = 0.5,
				timerStartOffset = -1.7999999523163,
				uuid = "eec4a1ed-0fdd-abe5-a8e8-f5da668a379c",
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
							actionLua = "local s=data.ucobFlareBreath122\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"e4d2d51b-a99e-7e52-b34e-c3217bff7ba7",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "4f929ffd-6dfe-b031-8148-4df92771cc34",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "e4d2d51b-a99e-7e52-b34e-c3217bff7ba7",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 651.4,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 122,
				timerEndOffset = 1,
				timerStartOffset = -0.40000000596046,
				uuid = "4a1d68cd-770a-fcd9-82a4-567a801c50f1",
				version = 2,
			},
		},
	},
	[123] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "f880fc96-504f-62fa-8b92-ed0487526826",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "c2a2dd63-bff2-e4ec-a595-37d23f6f96ca",
				version = 2,
			},
			inheritedObjectUUID = "9a3f3041-5ac9-e14a-a8f8-d5b75161b048",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "2825cba9-c84c-939b-8a97-6064d91a3328",
								version = 2.1,
							},
							inheritedObjectUUID = "49a8a62d-cbc1-c548-9e4a-05478afe81c2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"1c207e79-7b81-d2b1-aad8-608f632edaff",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"aaa69b81-f281-177b-8b52-2c4031d3047e",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"a7e44fe7-575b-ef9a-a305-0601cb9dd154",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"1c207e79-7b81-d2b1-aad8-608f632edaff",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"aaa69b81-f281-177b-8b52-2c4031d3047e",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "a7e44fe7-575b-ef9a-a305-0601cb9dd154",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "a85db2f2-affb-ea73-9c88-d1c9dfb061f4",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"2cf788de-104f-a036-9a93-5a583bb1ee51",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "c0f420df-5509-1ada-b376-4a786c6dcac8",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "2cf788de-104f-a036-9a93-5a583bb1ee51",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				mechanicTime = 660.4,
				name = "[NAUR] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 123,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "9a3c5e43-26f9-5f1e-ad43-18168d978278",
				version = 2,
			},
		},
	},
	[124] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "2d7f2d13-8450-1fbf-74ef-5b9d216e9ce3",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "cff762b7-b485-8235-a9b3-edca91f252db",
				version = 2,
			},
			inheritedObjectUUID = "a61cff86-6b0f-72a2-9dc7-fe0a3a904dfe",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "61d4e187-46aa-bda6-9889-a3392047b52e",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath124\nif not s then s={nextSearch=0} data.ucobFlareBreath124=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "087edfd6-d783-da54-8bed-42b0098d035f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 665.4,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "219acdf0-d62b-728e-a720-0d74f47e90ec",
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
							actionLua = "local s=data.ucobFlareBreath124\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"87d276e8-a05b-a7d9-b532-7534e4f98ec0",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "87e3e3d8-a063-5862-a84e-79eed06f5f68",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "87d276e8-a05b-a7d9-b532-7534e4f98ec0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 665.4,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 124,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "c45658c1-b79b-eb49-a12c-82dc55997a65",
				version = 2,
			},
		},
	},
	[125] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "c19f177c-ceb2-3242-94ef-f3f2f03dff5b",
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
							actionLua = "local now=Now()\nlocal s=data.ucobHeavensfallTowers\nif not s or now-s.started>25000 then s={started=now,towers={},kb=false} data.ucobHeavensfallTowers=s end\nlocal reference=data.ucobHFNaelReference\nif reference and now-reference.time<20000 then s.reference=reference.angle end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and not s.towers[e.id] then s.towers[e.id]={id=e.id,x=e.pos.x,y=e.pos.y,z=e.pos.z,expires=now+eventArgs.channelTimeMax*1000} end\nif s.reference and not s.labelsDrawn then\n local towers={}\n for _,tower in pairs(s.towers) do if tower.expires>now then towers[#towers+1]=tower end end\n if #towers==8 then\n  local function angle(t) return math.atan2(t.x,-t.z) end\n  local function clockwise(tower)\n   local d=(angle(tower)-s.reference)%(2*math.pi)\n   if d>2*math.pi-math.rad(1) then d=0 end\n   return d\n  end\n  table.sort(towers,function(a,b) return clockwise(a)<clockwise(b) end)\n  s.ordered=towers\n  local names={'R1','R2','R3','R4','L4','L3','L2','L1'}\n  for i,tower in ipairs(towers) do\n   local remaining=math.max(1,tower.expires-Now())\n   AnyoneCore.addTimedWorldText(remaining,names[i],{x=tower.x,y=tower.y+2,z=tower.z},0xFFFFFFFF,true,1.3)\n   AnyoneCore.addWorldTextCountdown(remaining,{x=tower.x,y=tower.y+.8,z=tower.z},0xFFFFFFFF,true,1.2)\n  end\n  s.labelsDrawn=true\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"e70b1e05-df90-9158-8e26-88f08447cc7a",
									true,
								},
							},
							name = "Heavensfall eight tower position capture",
							uuid = "43cfe947-d274-ace1-834d-9b8177526412",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "e70b1e05-df90-9158-8e26-88f08447cc7a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 673.4,
				name = "Heavensfall eight tower position capture",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 18,
				timerStartOffset = 5,
				uuid = "32a25ba0-b8bd-47e1-bbf8-39f52acf36da",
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
							actionLua = "data.ucobHFGuide={expires=Now()+40000,hits=0}\nself.used=true",
							conditions = 
							{
								
								{
									"00cbd419-91cf-9916-92f1-6bf700ceef75",
									true,
								},
							},
							name = "Heavensfall - Center Bait Capture",
							uuid = "c5fbb840-a670-f43a-991b-e95a45b852ae",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9957,
							},
							uuid = "00cbd419-91cf-9916-92f1-6bf700ceef75",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 673.4,
				name = "[NAUR] P3 Heavensfall - Center Bait Capture",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "de4c1562-4de8-899e-b5d9-50b170ec3927",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nif not s or s.divesLocked or Now()>=s.expires then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Heavensfall - Center Bait Arrow",
							uuid = "d9724d57-3c47-4340-afe8-16ef4cf8c947",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 673.4,
				name = "[NAUR] P3 Heavensfall - Center Bait Arrow",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 9,
				timerStartOffset = -4,
				uuid = "b6d2d5c4-45a3-dc52-958c-89b8a9365c2f",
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
							actionLua = "local s=data.ucobHeavensfallTowers\nif not s or not s.reference or not s.ordered or #s.ordered~=8 or Now()-s.started>25000 then self.used=true return end\nlocal R=(NAUR_Roster or AnyoneCore.Roster)\nif not R.current() or not R.isReady() then self.used=true return end\nlocal rank={T2=1,H2=2,M2=3,R2=4,R1=5,M1=6,H1=7,T1=8}\nlocal index=rank[R.mySlot()]\nlocal t=index and s.ordered[index]\nif not t or Now()>=t.expires then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nd:addCircle(t.x,t.y,t.z,3,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Heavensfall assigned tower green circle",
							uuid = "0343b067-787c-6012-819b-d7cb2e5ecf92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 673.4,
				name = "Heavensfall assigned tower green circle",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 22,
				timerStartOffset = 5,
				uuid = "9497102c-5bd4-98f9-bec7-6e6ee5a198ff",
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
							actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif e and Argus.getEntityModel(e)==8161 and e.pos.x^2+e.pos.z^2>400 then\n data.ucobHFNaelReference={angle=math.atan2(e.pos.x,-e.pos.z),time=Now()}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"41ae1056-1043-024b-98b1-4c5db946495f",
									true,
								},
							},
							uuid = "543302eb-b67d-69ae-aa68-47134bbd4e63",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 2,
							eventEntityContentID = 2612,
							uuid = "41ae1056-1043-024b-98b1-4c5db946495f",
							version = 3,
						},
					},
				},
				eventType = 23,
				loop = true,
				mechanicTime = 673.4,
				name = "[NAUR] Heavensfall - Actual Nael North Capture",
				timeRange = true,
				timelineIndex = 125,
				timerEndOffset = 18,
				uuid = "df92ba31-c4e4-1e8a-9b3c-563ffe61a436",
				version = 2,
			},
		},
	},
	[126] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "6befc3ed-2260-8ec9-66af-284356f8383d",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[127] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "3db6d63a-ab90-9856-fe0d-3d382b6b83ca",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Tower",
				uuid = "bc138366-eb1d-4a7a-943c-361e3ec00c5c",
				version = 2,
			},
			inheritedObjectUUID = "8809dde0-bf27-b929-93c5-bedb48d987d2",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "14b55a78-d595-c233-b576-feb178df9e40",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.divesLocked=true end\nself.used=true",
							conditions = 
							{
								
								{
									"92cb2fc3-c45a-767b-a220-ae523b862db8",
									true,
								},
							},
							name = "Heavensfall - Dive Marker Lock",
							uuid = "f728022d-27cf-584a-ac9b-93b4e6770a88",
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
							conditionLua = "local id=eventArgs.markerID\nreturn id==41 or id==42",
							dequeueIfLuaFalse = true,
							name = "Relevant overhead",
							uuid = "92cb2fc3-c45a-767b-a220-ae523b862db8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 681.4,
				name = "[NAUR] P3 Heavensfall - Dive Marker Lock",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "616f2c02-41d9-d5d0-9ca8-26b23d1abaae",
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
							actionLua = "local s=data.ucobHFGuide\nif not s or s.geometry then self.used=true return end\nlocal nael,twin,baha=nil,nil,nil\nfor _,e in pairs(EntityList(\"\")) do\n local pos=e.pos\n if pos.x^2+pos.z^2>400 then\n  if e.contentid==2612 then nael=pos elseif e.contentid==1482 then twin=pos elseif e.contentid==3210 then baha=pos end\n end\nend\nif nael and twin and baha then\n local function angle(p) return math.atan2(p.x,-p.z) end\n local function wrap(a) return (a+math.pi)%(2*math.pi)-math.pi end\n local n=angle(nael)\n local t=wrap(angle(twin)-n);local b=wrap(angle(baha)-n)\n -- NAUR: L1/R1 to Nael, L2/L3 left and R2/R3 right of the bosses (middle boss), L4/R4 opposite Nael.\n local mid=n\n if t*b>0 then mid=n+((math.abs(t)<math.abs(b)) and t or b) end\n s.geometry={nael=n,mid=mid,axis=mid,angles={10,80,100,170}}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"f88129c7-5e4b-6482-92e5-96a4bd47fcb2",
									true,
								},
							},
							name = "Heavensfall - Dive Geometry Capture",
							uuid = "184404f4-2a6b-dcb3-8bac-a238a8cd939e",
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
							conditionLua = "local id=eventArgs.markerID\nreturn id==41 or id==42",
							dequeueIfLuaFalse = true,
							name = "Relevant overhead",
							uuid = "f88129c7-5e4b-6482-92e5-96a4bd47fcb2",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 681.4,
				name = "[NAUR] P3 Heavensfall - Dive Geometry Capture",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "632db3be-2e05-1167-83f7-8dfca4a68293",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nif not s or not s.divesLocked or not s.geometry or s.diveDone or Now()>=s.expires then self.used=true return end\nlocal rank={T1=1,H1=2,M1=3,R1=4,T2=1,H2=2,M2=3,R2=4}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal g=s.geometry\nlocal axis=(rank[slot]==2 or rank[slot]==3) and (g.mid or g.axis) or (g.nael or g.axis)\nlocal a=axis+(left and -1 or 1)*math.rad(g.angles[rank[slot]])\nlocal dest={x=math.sin(a)*20,y=0,z=-math.cos(a)*20}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Heavensfall - Quickmarch Dive Safespot",
							uuid = "daa2032a-181e-9752-a1b4-7de53e46f9be",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 681.4,
				name = "[NAUR] P3 Heavensfall - Quickmarch Dive Safespot",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "0a44bc6a-7e5c-9139-9c30-3df5266d9b9e",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.diveDone=true end\nself.used=true",
							conditions = 
							{
								
								{
									"d40a04e8-391b-9d79-80ab-4e902c43d9f0",
									true,
								},
							},
							name = "Heavensfall - Dive Resolution",
							uuid = "d106f21b-0876-9991-9cc1-97fd787ba914",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9906,
							},
							uuid = "d40a04e8-391b-9d79-80ab-4e902c43d9f0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 681.4,
				name = "[NAUR] P3 Heavensfall - Dive Resolution",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "2acd26d7-d58d-2e0e-bb31-facaa0c656c3",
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
							actionLua = "TensorCore.addAlertText(2500,\"Move for Twister\",1.2,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Move for Twister\",100) end\nself.used=true\n",
							alertDuration = 2500,
							alertPriority = 2,
							alertScale = 1.2,
							alertText = "Move for Twister",
							endIfUsed = true,
							uuid = "b119e4f8-040d-9e81-be68-e37bf9bc06b6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 681.4,
				name = "[NAUR] P3 Heavensfall - Twister Move",
				timelineIndex = 127,
				timerOffset = -2,
				uuid = "b1d6da2d-d0fb-905c-9f7e-2718abebe6df",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "180fe08a-6405-ea5a-87bd-a4f9e5299dcf",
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
							actionLua = "local s=data.ucobHFGuide\nlocal e=eventArgs\nif not s or s.diveDone then return end\nlocal caster=TensorCore.mGetEntity(e.entityID)\nlocal p=caster and caster.pos\nif not p or type(p.h)~=\"number\" then return end\ns.diveLanes=s.diveLanes or {}\ns.diveLanes[e.spellID]={x=p.x,z=p.z,fx=math.sin(p.h),fz=math.cos(p.h),width=e.spellID==9906 and 4.8 or 6.8}\nself.used=true",
							conditions = 
							{
								
								{
									"55f405a6-8f47-037a-91e3-451d5bb60eda",
									true,
								},
							},
							name = "Record fixed dive heading",
							uuid = "6371da6a-699a-12ba-9ba5-a957e89f9009",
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
							conditionLua = "return (eventArgs.entityContentID==1482 and eventArgs.spellID==9906) or (eventArgs.entityContentID==3210 and eventArgs.spellID==9953)",
							dequeueIfLuaFalse = true,
							name = "Bahamut or Twintania dive",
							uuid = "55f405a6-8f47-037a-91e3-451d5bb60eda",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				loop = true,
				mechanicTime = 681.4,
				name = "[NAUR] Heavensfall - Capture live dive lanes",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "d005ccbc-5a9a-b2e2-8ce9-96affcba90e1",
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
							actionLua = "-- Draws the locked Heavensfall dive lanes (Twintania 9906, Bahamut 9953) captured by \"Heavensfall - Capture live dive lanes\".\nlocal s=data.ucobHFGuide\nif not s or s.diveDone or not s.diveLanes or Now()>=(s.expires or 0) then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(0x500000FF,2)\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nfor _,lane in pairs(s.diveLanes) do\n d:addRect(lane.x,0,lane.z,65,lane.width,math.atan2(lane.fx,lane.fz),false,flags)\nend\nself.used=true",
							name = "Dive lane hazards",
							uuid = "8bc42747-7b28-9dd5-9fee-7093c5791ffa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 681.4,
				name = "[NAUR] Heavensfall - Dive lane hazards",
				timeRange = true,
				timelineIndex = 127,
				timerEndOffset = 8,
				timerStartOffset = -5,
				uuid = "15007833-0ea0-abaa-bf25-222fc1985f1c",
				version = 2,
			},
		},
	},
	[128] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "82809f87-883f-aa1b-03f7-4dc10f40b817",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "d6774ce6-76ff-d7e8-838f-b4520235ce9b",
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
							actionLua = "local s=data.ucobHeavensfallTowers\nif s then s.kb=true end\nself.used=true",
							conditions = 
							{
								
								{
									"9d30515e-c1de-075f-8412-2ae076477118",
									true,
								},
							},
							name = "Heavensfall tower arrows after knockback",
							uuid = "0fdcd952-44d1-942a-8b43-3cbdaade9f8a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9912,
							},
							uuid = "9d30515e-c1de-075f-8412-2ae076477118",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 686.9,
				name = "Heavensfall tower arrows after knockback",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 5,
				timerStartOffset = -2,
				uuid = "4fe0e4f3-6a35-07a3-a2ad-0fdeb7dfb231",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHeavensfallTowers\nif not s or not s.reference or Now()-s.started>15000 then self.used=true return end\nlocal towers=s.ordered\nif not towers or #towers~=8 then self.used=true return end\nlocal rank={T2=1,H2=2,M2=3,R2=4,R1=5,M1=6,H1=7,T1=8}\nlocal tower=towers[rank[slot]]\nlocal dest=tower\nif tower and not s.kb then\n local radius=math.sqrt(tower.x^2+tower.z^2)\n if radius<1 then self.used=true return end\n -- Stage along the assigned tower's radial line for the outward knockback.\n dest={x=tower.x/radius*8,y=tower.y,z=tower.z/radius*8,expires=tower.expires}\nend\nif not dest or Now()>=dest.expires then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nif not s.kb then TensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nself.used=true",
							name = "Heavensfall personal assigned tower arrow",
							uuid = "739699fe-2510-c477-b5c4-7049749b1967",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 686.9,
				name = "Heavensfall personal assigned tower arrow",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 5,
				timerStartOffset = -1,
				uuid = "f762d7f7-c7c9-0d5e-9c24-00c56c4ddf24",
				version = 2,
			},
		},
	},
	[133] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "6a72dd03-f4c7-cb92-97fb-7d4e375d1138",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.hits=s.hits+1;if s.hits>=16 then s.conesDone=true end end\nself.used=true",
							conditions = 
							{
								
								{
									"f4ed27c7-2562-9c96-9e3b-eb6694448630",
									true,
								},
							},
							name = "Heavensfall - Final Cone Resolution",
							uuid = "733c831b-60ad-40fb-8885-14920e8a934a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "f4ed27c7-2562-9c96-9e3b-eb6694448630",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 696,
				name = "[NAUR] P3 Heavensfall - Final Cone Resolution",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "e951c2cd-5e56-633a-9c5a-0062faa5119b",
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
							actionLua = "local s=data.ucobHFGuide\nif not s or s.conesDone then self.used=true return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true return end\nlocal r=s.rotation\nlocal phi=math.pi-e.pos.h\nif not r then\n r={first=phi,active={},puddles={},resolved=-1,expires=Now()+12000}\n s.rotation=r\nelse\n local delta=(phi-r.first+math.pi/2)%math.pi-math.pi/2\n if not r.direction and math.abs(math.abs(delta)-math.pi/8)<0.03 then r.direction=delta>0 and 1 or -1 end\nend\nr.active[eventArgs.entityID]={phi=phi,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"e877a3a6-f414-466e-b6b8-ad04c5597350",
									true,
								},
							},
							name = "Heavensfall - Cone Rotation Capture",
							uuid = "18b9d0ff-27e7-f607-b53b-3ba6eb6b5b90",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
							},
							uuid = "e877a3a6-f414-466e-b6b8-ad04c5597350",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 696,
				name = "[NAUR] P3 Heavensfall - Cone Rotation Capture",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 5,
				timerStartOffset = -6,
				uuid = "5a83ea89-b71a-73f1-9606-7a804ee94385",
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
							actionLua = "local s=data.ucobHFGuide\nlocal r=s and s.rotation\nif r then\n if eventArgs.spellID==9913 then\n  local cone=r.active[eventArgs.entityID]\n  if cone and r.direction then\n   local delta=((cone.phi-r.first)*r.direction)%math.pi\n   local index=math.floor(delta/(math.pi/8)+0.5)%8\n   r.resolved=math.max(r.resolved,index)\n  end\n  r.active[eventArgs.entityID]=nil\n elseif eventArgs.spellID==9919 and eventArgs.castPosX and eventArgs.castPosZ then\n  r.puddles[#r.puddles+1]={x=eventArgs.castPosX,z=eventArgs.castPosZ}\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"d4aee2f1-697c-4543-8a2a-2620b90bca8c",
									true,
								},
							},
							name = "Heavensfall - Resolved Cone and Puddle Capture",
							uuid = "b5ca4951-7788-cd7d-a5cd-d32a5bdc687d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9913,
								9919,
							},
							uuid = "d4aee2f1-697c-4543-8a2a-2620b90bca8c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 696,
				name = "[NAUR] P3 Heavensfall - Resolved Cone and Puddle Capture",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "ecf29c6e-ae73-64a9-ba8f-73124b30b32d",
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
							actionLua = "local s=data.ucobHFGuide\nif s and not s.rotation and eventArgs.castPosX and eventArgs.castPosZ then\n s.earlyPuddles=s.earlyPuddles or {}\n s.earlyPuddles[#s.earlyPuddles+1]={x=eventArgs.castPosX,z=eventArgs.castPosZ}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"63bcc9b5-a203-21eb-81da-574657cf93ff",
									true,
								},
							},
							name = "Heavensfall - Early Hypernova Capture",
							uuid = "98eef9ef-6cc7-1f1d-bb6a-18c83a5b5901",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9919,
							},
							uuid = "63bcc9b5-a203-21eb-81da-574657cf93ff",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 696,
				name = "[NAUR] P3 Heavensfall - Early Hypernova Capture",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 5,
				timerStartOffset = -6,
				uuid = "9555c19a-e01c-e46d-b4c8-fdb73f28d6a3",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nlocal r=s and s.rotation\nif not r or not r.direction or s.conesDone or Now()>=r.expires then self.used=true return end\nlocal function wrap(a) return (a+math.pi)%(2*math.pi)-math.pi end\nlocal pa=math.atan2(p.pos.x,-p.pos.z)\nif not r.gap then\n local a,b=r.first+math.pi/2,r.first-math.pi/2\n r.gap=math.abs(wrap(a-pa))<math.abs(wrap(b-pa)) and a or b\nend\nlocal desired=r.gap\nlocal radius=20\nif r.direction then\n local lead=r.gap+r.direction*math.pi/2\n if r.resolved<0 then desired=lead-r.direction*math.rad(16)\n else\n  desired=lead+r.direction*(r.resolved*math.pi/8+math.rad(5))\n  radius=20-4.5*math.min(1,(r.resolved+1)/8)\n end\nend\nlocal progress=wrap(desired-pa)*r.direction\n-- Never reverse against the observed cone rotation to catch an old waypoint.\nif progress<=0 then self.used=true return end\nlocal step=r.direction*math.min(math.pi/15,progress)\nlocal angle=pa+step\nlocal function safe(x,z)\n local dx,dz=x-p.pos.x,z-p.pos.z\n local len=dx*dx+dz*dz\n local function circleClear(cx,cz,rad)\n  local px,pz=p.pos.x-cx,p.pos.z-cz\n  if px*px+pz*pz<rad*rad then return (px*dx+pz*dz)>=0 and (x-cx)^2+(z-cz)^2>px*px+pz*pz end\n  local t=len>0 and math.max(0,math.min(1,-(px*dx+pz*dz)/len)) or 0\n  return (px+t*dx)^2+(pz+t*dz)^2>=rad*rad\n end\n if not circleClear(0,0,14.5) then return false end\n for _,list in ipairs({s.earlyPuddles or {},r.puddles}) do\n  for _,v in ipairs(list) do if not circleClear(v.x,v.z,5.4) then return false end end\n end\n -- Don't point into telegraphed cones, even before their deadlines.\n for _,v in pairs(r.active) do\n  if Now()<v.expires then\n   local startBad=math.abs(wrap(pa-v.phi))<math.rad(13.25)\n   if not startBad then\n    for i=1,4 do\n     local t=i/4\n     local a=math.atan2(p.pos.x+dx*t,-(p.pos.z+dz*t))\n     if math.abs(wrap(a-v.phi))<math.rad(13.25) then return false end\n    end\n   elseif math.abs(wrap(angle-v.phi))<=math.abs(wrap(pa-v.phi)) then return false end\n  end\n end\n return true\nend\nlocal dest=nil\nfor _,rad in ipairs({radius,20,18,16,15.5}) do\n local x,z=math.sin(angle)*rad,-math.cos(angle)*rad\n if safe(x,z) then dest={x=x,y=0,z=z};break end\nend\nif not dest then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Heavensfall - Follow Cones Inward Arrow",
							uuid = "9dff9337-cfc4-388e-9282-928bec37e8c9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 696,
				name = "[NAUR] P3 Heavensfall - Follow Cones Inward Arrow",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "fb95fc3a-27b3-663d-a460-3fb6bbd58cb4",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "5f201bbf-fe62-5e57-8cc3-ff620757dbb6",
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
							actionLua = "local guide=data.ucobHFGuide\nlocal rotation=guide and guide.rotation\nif not rotation or not rotation.direction or guide.conesDone or Now()>=rotation.expires then return end\n\n-- Preview the first pair beyond the live telegraphs, where it is visible.\nlocal latest=rotation.resolved\nfor _,cone in pairs(rotation.active) do\n local delta=((cone.phi-rotation.first)*rotation.direction)%math.pi\n local pair=math.floor(delta/(math.pi/8)+0.5)%8\n latest=math.max(latest,pair)\nend\nlocal nextPair=latest+1\nif nextPair>=8 then return end\nlocal angle=rotation.first+rotation.direction*nextPair*math.pi/8\nlocal heading=math.pi-angle\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal preview=TensorCore.getStaticDrawer(0x8870B8FF,3)\npreview:addCone(0,0,0,24.5,math.pi/8,heading,false,flags)\npreview:addCone(0,0,0,24.5,math.pi/8,heading+math.pi,false,flags)\nself.used=true",
							name = "Preview one cone pair ahead",
							uuid = "2545d28e-9626-acfb-b213-7bad3415159e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 696,
				name = "[NAUR] Heavensfall - Preview next cone pair",
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = 8,
				timerStartOffset = -5,
				uuid = "fc541725-2621-c146-8618-5e29146b1602",
				version = 2,
			},
		},
	},
	[134] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "e893a78a-9240-faa6-8026-9a149443659a",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[135] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "5fa131fd-d823-4759-c7c7-103f27dbc54d",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "rDPS Mitigation",
				uuid = "de67327d-51df-5dc1-9d3e-253b71150369",
				version = 2,
			},
			inheritedObjectUUID = "b96ba83f-f1dd-6c57-8cdf-137c5b0e4010",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "fde7a7bd-8133-f81b-b66f-c9bf83e238ef",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"77280e49-339f-f784-8259-8dc555b5689b",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "8ef272d7-4f16-0d30-a13d-bc0f74a6bc63",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"77280e49-339f-f784-8259-8dc555b5689b",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "be51fc33-8080-5eff-8b7a-2b09244f9e5d",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"77280e49-339f-f784-8259-8dc555b5689b",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"958d91b9-e1cb-c44d-a7d1-784a5e6a4292",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "77280e49-339f-f784-8259-8dc555b5689b",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "ec2b0e4c-e604-201a-aa84-de010488db2c",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobHFGuide\nif not s or not s.conesDone or s.done or Now()>=s.expires then self.used=true return end\nlocal boss=nil\nfor _,e in pairs(TensorCore.entityList('')) do\n if e.contentid==3210 and Argus.getEntityModel(e)==8168 and Argus.isEntityVisible(e) then boss=e;break end\nend\nif not boss then self.used=true return end\nlocal dest={x=boss.pos.x-math.sin(boss.pos.h)*3,y=boss.pos.y,z=boss.pos.z-math.cos(boss.pos.h)*3}\nif not s.fireballCall then AnyoneCore.Shotcall('Stack behind Bahamut', not (NAUR_TTS and NAUR_TTS.enabled==false),4,false);s.fireballCall=true end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Heavensfall - Middle Fireball Regroup",
							uuid = "7b41c570-91f4-79ee-b0ff-9793b2265418",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 703.5,
				name = "[NAUR] P3 Heavensfall - Bahamut Rear Fireball Regroup",
				timeRange = true,
				timelineIndex = 135,
				timerEndOffset = 1,
				timerStartOffset = -8,
				uuid = "66aeeb63-420e-1549-9466-f40d54dee4f4",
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
							actionLua = "local s=data.ucobHFGuide\nif s then s.done=true end\nself.used=true",
							conditions = 
							{
								
								{
									"6aa027f1-a5cc-cd01-a19e-45d7838c8ca1",
									true,
								},
							},
							name = "Heavensfall - Fireball Cleanup",
							uuid = "413be48f-0f8d-b904-bc11-72a6cf4e74c6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9900,
							},
							uuid = "6aa027f1-a5cc-cd01-a19e-45d7838c8ca1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 703.5,
				name = "[NAUR] P3 Heavensfall - Fireball Cleanup",
				timeRange = true,
				timelineIndex = 135,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "e651d1a8-8363-b190-924f-59735d255ba2",
				version = 2,
			},
		},
	},
	[136] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "36643ecc-47fc-5b1a-85c0-44d43805d09d",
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
									"a57c8022-9f5e-c160-8d8d-c53760af9635",
									true,
								},
								
								{
									"c484e4a7-c3df-32ff-9817-8d4b506df17b",
									true,
								},
								
								{
									"9f33185c-a82b-90f6-97ba-858ab7ebbd4e",
									true,
								},
								
								{
									"1f8084ae-1fe2-e386-9e10-15ac37b591d5",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "0ce177ca-af7b-3339-84ea-92ec5ef773d3",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a57c8022-9f5e-c160-8d8d-c53760af9635",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "c1977f56-424f-476d-9393-12c43addab07",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a57c8022-9f5e-c160-8d8d-c53760af9635",
									true,
								},
								
								{
									"c484e4a7-c3df-32ff-9817-8d4b506df17b",
									true,
								},
								
								{
									"9f33185c-a82b-90f6-97ba-858ab7ebbd4e",
									true,
								},
								
								{
									"1f8084ae-1fe2-e386-9e10-15ac37b591d5",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "2894cfe3-051c-d465-a0da-5effb994ae06",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a57c8022-9f5e-c160-8d8d-c53760af9635",
									true,
								},
								
								{
									"c484e4a7-c3df-32ff-9817-8d4b506df17b",
									true,
								},
								
								{
									"9f33185c-a82b-90f6-97ba-858ab7ebbd4e",
									true,
								},
								
								{
									"1f8084ae-1fe2-e386-9e10-15ac37b591d5",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "d4f65335-0367-c6c3-9b72-60d5cfe75cf8",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "a57c8022-9f5e-c160-8d8d-c53760af9635",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "c484e4a7-c3df-32ff-9817-8d4b506df17b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "9f33185c-a82b-90f6-97ba-858ab7ebbd4e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "1f8084ae-1fe2-e386-9e10-15ac37b591d5",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 708.5,
				name = "[NAUR] DPS Mit - P3 Heavensfall",
				timeRange = true,
				timelineIndex = 136,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "3eb236eb-1962-802f-949d-fe5b3c38ce03",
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
									"8cc19abd-0473-3415-932a-63b761df0570",
									true,
								},
								
								{
									"c3790666-70c3-0c82-a761-9d86db55a8cd",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "b6b10c56-96b4-d98b-9c69-6ec8aced5480",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "8cc19abd-0473-3415-932a-63b761df0570",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "38714fdc-783f-3bce-8184-d33db6336123",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "02c69917-a781-6f16-ae8e-51d204981903",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "c3790666-70c3-0c82-a761-9d86db55a8cd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 708.5,
				name = "[NAUR] DPS Mit - P3 Heavensfall (Feint/Addle)",
				timeRange = true,
				timelineIndex = 136,
				timerEndOffset = -1.5,
				timerStartOffset = -10,
				uuid = "d9a1c0c9-9e4a-6700-bbad-6c9ec95000b2",
				version = 2,
			},
		},
	},
	[137] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "1eb40244-1963-903a-8eb8-acef5bb534f5",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath137\nif not s then s={nextSearch=0} data.ucobFlareBreath137=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "78b87032-de09-a7ac-bae8-20a2eda5f560",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 717.5,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 137,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "8dcb4f56-3678-0616-9b27-5a1938b4549c",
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
							actionLua = "local s=data.ucobFlareBreath137\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"7554c211-77c1-e616-9436-a010d71659c1",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "8301f8ce-9345-869f-be23-02ba4c3478c0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "7554c211-77c1-e616-9436-a010d71659c1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 717.5,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 137,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "a2a32433-bb55-3a14-8aa1-389d3a12e4e1",
				version = 2,
			},
		},
	},
	[138] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "dc56acc6-bb0d-2ae6-bf01-7ad4a86ec935",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath138\nif not s then s={nextSearch=0} data.ucobFlareBreath138=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "345e37ec-9aeb-327e-8986-aefc1e9596a6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 719.5,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 138,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "2330e930-2485-10db-ac8a-1e2f24ee1818",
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
							actionLua = "local s=data.ucobFlareBreath138\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"fe695afd-522b-a3d9-9f49-cf7c5ebfe3a6",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "758d2231-7886-d483-ac03-226ac7912ac5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "fe695afd-522b-a3d9-9f49-cf7c5ebfe3a6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 719.5,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 138,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "1a71468b-d292-e227-ac57-57a0c7fbaec2",
				version = 2,
			},
		},
	},
	[139] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "eeb3aca1-04fb-dac5-cbb6-9a9b1908e431",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "bcdba903-29ed-3ba2-b315-9fe075858c96",
				version = 2,
			},
			inheritedObjectUUID = "4e6f366f-931f-3657-8f4b-2b2997afcd4b",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "f4154289-5286-fbfa-a2a2-4f1ec1ffbf1a",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath139\nif not s then s={nextSearch=0} data.ucobFlareBreath139=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "b95ed710-6575-7a9d-af72-7dbbc366d324",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 721.5,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "fb261195-31ec-e80c-80ee-da8cb11d483c",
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
							actionLua = "local s=data.ucobFlareBreath139\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"48ca91fa-451d-7307-93f1-1d7898ce6d9c",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "2916b34c-8363-402b-bde1-f816abdaf1b5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "48ca91fa-451d-7307-93f1-1d7898ce6d9c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 721.5,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 139,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "0c059fd6-b970-b292-bdcd-b93e08458323",
				version = 2,
			},
		},
	},
	[141] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "1e6bdb46-22c1-c642-1bc3-d9140504c6d6",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[142] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "7ae60fef-d79f-5f7b-0174-be49ddc44e3f",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "b80f70d3-3c4d-68ec-828a-09bc136667da",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nif data.ucobTenstrikeSpreadHit and now-data.ucobTenstrikeSpreadHit<20000 then self.used=true return end\nlocal s=data.ucobMultiHatch142\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nif s and now-s.started<25000 and s.ready and s.assignments and s.assignments[p.id] then self.used=true return end\nlocal slot=R.mySlot()\nlocal GROUP={T1=true,T2=true,H1=true,H2=true}\nif not slot or GROUP[slot] then self.used=true return end\n-- Tenstrike trio raidplan step 1 (raidplan.io/plan/2wu2LOy8wKhG29Tr, measured 2026-12-02): \"Party spreads in QM spots\n-- from north\". Left of 1: T1=L1, H1=L2, M1=L3, R1=L4; right of 1: T2=R1, H2=R2, M2=R3, R2=R4.\n-- Spot n = {degrees from 1, yalms from centre}; the right side mirrors the left.\nlocal SPOT={{22,12.4},{51,10.1},{92,7.8},{148,8.7}}\nlocal order={T1=1,H1=2,M1=3,R1=4,T2=1,H2=2,M2=3,R2=4}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal n=order[slot]\nlocal label=(left and \"L\" or \"R\")..n\nlocal wx,wy,wz,active=Argus.getWaymarkInfo(5)\nlocal north=0\nif active and (wx*wx+wz*wz)>1 then north=math.atan2(wx,-wz) end\nlocal a=north+(left and -1 or 1)*math.rad(SPOT[n][1])\nlocal r=SPOT[n][2]\nlocal dest={x=math.sin(a)*r,y=p.pos.y,z=-math.cos(a)*r}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal there=distance<=1.0\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>1.0 then\n local sc=math.min(1,distance/15) local tl=math.max(2,3*sc)\n if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,flags) end\nend\n-- Spot ring: yellow while walking, green once I'm standing in it.\nlocal ring=there and 0xFF00FF00 or 0xFF00FFFF\nTensorCore.getCachedDrawer(nil,nil,0x3000FF00,ring,3):addCircle(dest.x,dest.y,dest.z,1.0,false,flags)\n-- Words for the guide overlay (\"[NAUR] Simple guide text\").\ndata.ucobGuide={t=now,x=dest.x,y=dest.y,z=dest.z,label=label,\n text=there and (\"You're on \"..label..\". Stay here and wait for Hatch markers\") or (\"Go to your spot: \"..label..\" (follow the arrow)\"),\n good=there}\nself.used=true\n",
							name = "Tenstrike initial Quickmarch position arrows",
							uuid = "37069428-cc4f-91b2-b4fb-5ab51c72af4a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike DPS initial spread arrow",
				timeRange = true,
				timelineIndex = 142,
				timerStartOffset = -5,
				uuid = "9bf39d4e-102f-4eac-ad60-9a1b5e2a0cbb",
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
							actionLua = "-- Shared Tenstrike Hatch solver (v2, 2026-11-22): runs as soon as all three Hatch markers are in, from the\n-- capture event or the per-frame fallback. Returns true once assignments exist.\nif not data.ucobMultiHatch142Solve or data.ucobMultiHatch142SolveVersion~=5 then\n data.ucobMultiHatch142SolveVersion=5\n data.ucobMultiHatch142Solve=function(s,R)\n  if s.assignments then return true end\n  if #s.links<3 then\n   local now=Now()\n   if s.linkScan and now-s.linkScan<250 then return false end\n   s.linkScan=now\n   local links={}\n   for _,e in pairs(EntityList(\"\")) do\n    if e.contentid==2001151 then links[#links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n   end\n   table.sort(links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n   if #links>=2 and links[1].x>links[2].x then links[1],links[2]=links[2],links[1] end\n   s.links=links\n   if #links<3 then return false end\n  end\n  local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n  local marked,unmarked={},{}\n  for _,slot in ipairs(slots) do\n   local e=R.entOf(slot)\n   if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n   local id=R.idOf(slot)\n   if id and s.positions[id] then\n    if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n   end\n  end\n  if #marked~=3 then return false end\n  -- v3 (2026-12-07): match from each player's planned spread spot (raidplan QM spots off waymark 1, same table as the\n  -- spread arrow), not from where they happen to stand, and pick the pairing with the least total distance so\n  -- nobody is sent across the arena because someone else took their nearest link.\n  local SPOT={{22,12.4},{51,10.1},{92,7.8},{148,8.7}}\n  local ORD={T1=1,H1=2,M1=3,R1=4,T2=1,H2=2,M2=3,R2=4}\n  local LEFT={T1=true,H1=true,M1=true,R1=true}\n  local wx,wy,wz,wact=Argus.getWaymarkInfo(5)\n  local north=nil\n  if wact and (wx*wx+wz*wz)>1 then north=math.atan2(wx,-wz) end\n  local plan={}\n  for _,slot in ipairs(slots) do\n   local id=R.idOf(slot)\n   if id and north then\n    local sp=SPOT[ORD[slot]]\n    local a=north+(LEFT[slot] and -1 or 1)*math.rad(sp[1])\n    plan[id]={x=math.sin(a)*sp[2],z=-math.cos(a)*sp[2]}\n   end\n  end\n  local function match(ids,links)\n   local best,bestCost={},math.huge\n   local cur,used={},{}\n   local function rec(i,cost)\n    if cost>=bestCost then return end\n    if i>#links then bestCost=cost for k=1,#links do best[k]=cur[k] end return end\n    for _,id in ipairs(ids) do\n     if not used[id] then\n      -- Where they stand now wins (players are already in their link when Hatch marks go out); planned spot only if not visible.\n      local ent=TensorCore.mGetEntity(id)\n      local pos=(ent and ent.pos) or plan[id] or s.positions[id]\n      local d=math.sqrt((pos.x-links[i].x)^2+(pos.z-links[i].z)^2)\n      used[id]=true cur[i]=id\n      rec(i+1,cost+d)\n      used[id]=nil cur[i]=nil\n     end\n    end\n    -- allow a link without a player only when there are fewer players than links\n    if #ids<#links then rec(i+1,cost+1000) end\n   end\n   rec(1,0)\n   return best\n  end\n  local links={}\n  for i=1,3 do links[i]=s.links[i] end\n  local assigned=match(marked,links)\n  local backups=match(unmarked,links)\n  local assignments,pre={},{}\n  for i,link in ipairs(links) do\n   local pair={target=assigned[i],link=link,phase=0,backup=backups[i]}\n   if pair.target then assignments[pair.target]=pair; pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n   if pair.backup then assignments[pair.backup]=pair; pre[pair.backup]=TensorCore.hasBuff(pair.backup,1434) end\n  end\n  -- A Neurolink buff already present at assignment time is ignored by the per-frame phase check.\n  s.preBuff=pre\n  s.assignments=assignments\n  s.rematch=function(ids)\n   table.sort(ids)\n   local b=match(ids,links)\n   for i,link in ipairs(links) do\n    for id,pair in pairs(s.assignments) do if pair.link==link and pair.backup and pair.backup~=pair.target and id==pair.backup then s.assignments[id]=nil end end\n   end\n   for i,link in ipairs(links) do\n    local pair\n    for _,pr in pairs(s.assignments) do if pr.link==link then pair=pr break end end\n    if pair and b[i] then pair.backup=b[i] s.assignments[b[i]]=pair s.preBuff[b[i]]=TensorCore.hasBuff(b[i],1434) end\n   end\n  end\n  return true\n end\nend\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch142\nif not s or now-s.started>25000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=true}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch142=s\nend\nif not s.assignments then\n s.targets[eventArgs.entityID]=true s.lastMarker=now\n local n=0 for _ in pairs(s.targets) do n=n+1 end\n if n>=3 then data.ucobMultiHatch142Solve(s,R) end\nelseif not s.targets[eventArgs.entityID] and s.rematch then\n -- Second Hatch set (2026-12-07): the second soaker of each link is whoever gets the next Hatch marker,\n -- not a guess from the unmarked players. Re-pair once all three are known.\n s.second=s.second or {}\n s.second[eventArgs.entityID]=true\n local ids={} for id in pairs(s.second) do ids[#ids+1]=id end\n if #ids>=3 and not s.secondDone then s.secondDone=true s.rematch(ids) end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"dc539cc6-9a58-16a8-adba-02811f283987",
									true,
								},
							},
							name = "Tenstrike Hatch target and link capture",
							uuid = "a4641027-aaee-dfc9-b658-48b04237e3aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "dc539cc6-9a58-16a8-adba-02811f283987",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Hatch target and link capture",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "7137648e-e743-e3d0-81ee-f79b707478c6",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch142\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\n-- 2026-12-07: until the first Hatch resolves, re-pair every 0.25s from where people stand now, so a pairing made while\n-- people were still walking into their links never sticks.\nif s.assignments and not s.secondDone and Now()-(s.resolvedAt or 0)>250 then\n local any=false for _,pr in pairs(s.assignments) do if pr.phase>0 then any=true break end end\n if not any then s.assignments=nil end\nend\nif not s.assignments then\n if not data.ucobMultiHatch142Solve or not data.ucobMultiHatch142Solve(s,R) then self.used=true return end\n s.resolvedAt=Now()\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Advance phases on the frame the Neurolink buff (1434) appears instead of waiting for OnNewBuffEntry.\nif pair then\n local pre=s.preBuff or {}\n if pair.phase==0 and pair.target and not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\n if pair.phase==1 and pair.backup and not pre[pair.backup] and TensorCore.hasBuff(pair.backup,1434) then pair.phase=2 end\nend\nif not pair or pair.phase>=2 or not s.ready then self.used=true return end\nlocal link=pair.link\n-- First owner is done after phase0; the backup takes phase1.\nlocal ownTurn=(p.id==pair.target and pair.phase==0) or (p.id==pair.backup and pair.phase==1)\nlocal waiting=p.id==pair.backup and pair.phase==0\nif ownTurn or waiting then\n local color=ownTurn and GUI:ColorConvertFloat4ToU32(.15,1,.2,.55) or GUI:ColorConvertFloat4ToU32(1,.65,.1,.45)\n local linkDrawer=TensorCore.getStaticDrawer(color,2)\n linkDrawer:addCircle(link.x,link.y,link.z,2.5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nlocal dest=link\nif true then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  -- Second soaker waits BESIDE the link (raidplan: \"come in from the side\", never from behind), 5y off to the side at the\n  -- same distance from the centre, on the side I am already on; the side is locked once chosen.\n  if not pair.side then\n   local tx,tz=-link.z/r,link.x/r\n   pair.side=((p.pos.x-link.x)*tx+(p.pos.z-link.z)*tz)>=0 and 1 or -1\n  end\n  local tx,tz=-link.z/r*pair.side,link.x/r*pair.side\n  dest={x=link.x+tx*5,y=link.y,z=link.z+tz*5}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Tenstrike Hatch deterministic personal arrows",
							uuid = "8e7fa717-e534-7225-8187-9cdfdbf751b3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Hatch deterministic personal arrows",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "cf69c05b-ae05-4a84-ab1d-e0a5fdd4d1f1",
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
							actionLua = "local s=data.ucobMultiHatch142\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"d87efcdc-f5d5-2546-b499-6d60818a112c",
									true,
								},
							},
							name = "Tenstrike Hatch individual soak resolution",
							uuid = "110ce25e-d6fa-9aa6-b8e5-b0d985e7be7c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "d87efcdc-f5d5-2546-b499-6d60818a112c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "0512ca7e-a556-d60d-bcac-4ada2982a249",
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
							actionLua = "TensorCore.addAlertText(3000,\"Hatch on you - into your link\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Hatch on you - into your link\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertText = "Hatch on you - into your link",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
								
								{
									"b87ad6c1-30c2-9646-92bd-ef6846fcabe4",
									true,
								},
							},
							uuid = "f2da3249-6a96-6c6c-806b-9e5b7733f89c",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"First soaked—move out\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"First soaked—move out\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertText = "First soaked—move out",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
								
								{
									"b057cbd3-b950-4090-953d-59a7d309eddb",
									true,
								},
							},
							uuid = "fbee907d-8a7d-91c8-ad0c-2c2e000a6e6d",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3000,\"Your turn - soak your link\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Your turn - soak your link\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertPriority = 2,
							alertText = "Your turn - soak your link",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
								
								{
									"4a72e8e4-2000-723e-861a-754274f514da",
									true,
								},
							},
							uuid = "5c855b60-be9a-aa1b-b225-3b6f95370389",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch142\nlocal p=TensorCore.mGetPlayer()\nlocal a=p and s and s.assignments and s.assignments[p.id]\nif a then s.personalHatchCall=(a.target==p.id and 'first' or 'backup')..a.phase end\nself.used=true",
							conditions = 
							{
								
								{
									"55300f01-46ce-6973-a737-60805c660a41",
									true,
								},
							},
							name = "Remember announced Hatch stage",
							uuid = "1c5816f1-3415-8f72-b2b8-445169002fee",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch142\nif not s or not s.ready or Now()-s.started>25000 or not R or not R.current() or not R.isReady() then return false end\nlocal wave=data.ucobTenShakerAlert\nif wave and Now()<wave.expires and #wave.waves>0 then return false end\nlocal p=TensorCore.mGetPlayer()\nlocal a=p and s.assignments and s.assignments[p.id]\nif not a or a.phase>=2 then return false end\nlocal key=(a.target==p.id and 'first' or 'backup')..a.phase\nreturn s.personalHatchCall~=key",
							dequeueIfLuaFalse = true,
							name = "Personal Hatch stage changed",
							uuid = "55300f01-46ce-6973-a737-60805c660a41",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==true and a.phase==0",
							name = "first Hatch stage",
							uuid = "b87ad6c1-30c2-9646-92bd-ef6846fcabe4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==false and a.phase==0",
							name = "wait Hatch stage",
							uuid = "7414c1c8-0b39-0913-b456-ae2b341a7b7a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==true and a.phase==1",
							name = "out Hatch stage",
							uuid = "b057cbd3-b950-4090-953d-59a7d309eddb",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.ucobMultiHatch142\nlocal a=p and s and s.assignments and s.assignments[p.id]\nreturn a~=nil and (a.target==p.id)==false and a.phase==1",
							name = "second Hatch stage",
							uuid = "4a72e8e4-2000-723e-861a-754274f514da",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "[NAUR] P3 Tenstrike Hatch - Personal Neurolink Entry",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 18,
				timerStartOffset = -8,
				uuid = "d1578e43-ad84-bdaa-bf5b-44d7c2dadfe2",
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
							actionLua = "data.ucobTenstrikeSpreadHit=Now()\nself.used=true",
							conditions = 
							{
								
								{
									"e551eacc-e431-bd06-8135-25eaa772a08f",
									true,
								},
								
								{
									"f1e8812b-e599-a885-83b5-dcf2cc5afff6",
									true,
								},
							},
							name = "End personal spread arrow",
							uuid = "e37c742c-2dbc-43e6-aa78-6c2d5b92a888",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Meteor Stream hit",
							spellIDList = 
							{
								9920,
							},
							uuid = "e551eacc-e431-bd06-8135-25eaa772a08f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and eventArgs.targetID==p.id",
							dequeueIfLuaFalse = true,
							name = "Own spread hit",
							uuid = "f1e8812b-e599-a885-83b5-dcf2cc5afff6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike own Meteor Stream spread resolved",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "0c4950d4-a962-9152-a88f-7a2bb8da6a16",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nif data.ucobTenstrikeSpreadHit and now-data.ucobTenstrikeSpreadHit<20000 then self.used=true return end\nlocal s=data.ucobMultiHatch142\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nif s and now-s.started<25000 and s.ready and s.assignments and s.assignments[p.id] then self.used=true return end\nlocal slot=R.mySlot()\nlocal GROUP={T1=true,T2=true,H1=true,H2=true}\nif not slot or not GROUP[slot] then self.used=true return end\n-- Tenstrike trio raidplan step 1 (raidplan.io/plan/2wu2LOy8wKhG29Tr, measured 2026-12-02): \"Party spreads in QM spots\n-- from north\". Left of 1: T1=L1, H1=L2, M1=L3, R1=L4; right of 1: T2=R1, H2=R2, M2=R3, R2=R4.\n-- Spot n = {degrees from 1, yalms from centre}; the right side mirrors the left.\nlocal SPOT={{22,12.4},{51,10.1},{92,7.8},{148,8.7}}\nlocal order={T1=1,H1=2,M1=3,R1=4,T2=1,H2=2,M2=3,R2=4}\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\nlocal n=order[slot]\nlocal label=(left and \"L\" or \"R\")..n\nlocal wx,wy,wz,active=Argus.getWaymarkInfo(5)\nlocal north=0\nif active and (wx*wx+wz*wz)>1 then north=math.atan2(wx,-wz) end\nlocal a=north+(left and -1 or 1)*math.rad(SPOT[n][1])\nlocal r=SPOT[n][2]\nlocal dest={x=math.sin(a)*r,y=p.pos.y,z=-math.cos(a)*r}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal there=distance<=1.0\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>1.0 then\n local sc=math.min(1,distance/15) local tl=math.max(2,3*sc)\n if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,flags) end\nend\n-- Spot ring: yellow while walking, green once I'm standing in it.\nlocal ring=there and 0xFF00FF00 or 0xFF00FFFF\nTensorCore.getCachedDrawer(nil,nil,0x3000FF00,ring,3):addCircle(dest.x,dest.y,dest.z,1.0,false,flags)\n-- Words for the guide overlay (\"[NAUR] Simple guide text\").\ndata.ucobGuide={t=now,x=dest.x,y=dest.y,z=dest.z,label=label,\n text=there and (\"You're on \"..label..\". Stay here and wait for Hatch markers\") or (\"Go to your spot: \"..label..\" (follow the arrow)\"),\n good=there}\nself.used=true\n",
							name = "Tank healer spread until one second before hit window",
							uuid = "2b79418f-d268-85f6-af74-8783884a201a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike tank healer initial spread arrow",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 4,
				timerStartOffset = -5,
				uuid = "12f518dd-5315-615d-9201-8a6efea94f80",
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
							actionLua = "TensorCore.addAlertText(3000,\"No Hatch - stay spread\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"No Hatch - stay spread\",100) end\nself.used=true\n",
							alertDuration = 3000,
							alertText = "No Hatch - stay spread",
							conditions = 
							{
								
								{
									"d3e5554e-24c5-929d-80f9-67a6b8cb9ddd",
									true,
								},
							},
							uuid = "0f9e717e-0094-2b9e-935e-cbad11e5e651",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch142\nif s then s.nonHatchSpreadCalled=true end\nself.used=true",
							conditions = 
							{
								
								{
									"d3e5554e-24c5-929d-80f9-67a6b8cb9ddd",
									true,
								},
							},
							name = "Remember non Hatch spread call",
							uuid = "a36ec449-8fce-0ee7-b492-f43c1a4157ac",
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
							conditionLua = "local s=data.ucobMultiHatch142\nif not s or not s.ready or Now()-s.started>15000 or s.nonHatchSpreadCalled then return false end\nlocal count=0\nfor _ in pairs(s.targets)do count=count+1 end\nif count~=3 then return false end\nlocal p=TensorCore.mGetPlayer()\nreturn p~=nil and not s.targets[p.id]",
							dequeueIfLuaFalse = true,
							name = "Three Hatch targets confirmed; own unmarked",
							uuid = "d3e5554e-24c5-929d-80f9-67a6b8cb9ddd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 740.5,
				name = "Tenstrike non Hatch personal spread call",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 8,
				uuid = "4f345304-4066-b830-91fe-d19d2be4be5d",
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
							actionLua = "TensorCore.addAlertText(3500,\"Spread - wait for Hatch markers\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Spread - wait for Hatch markers\",100) end\nself.used=true\n",
							alertDuration = 3500,
							alertText = "Spread - wait for Hatch markers",
							conditions = 
							{
								
								{
									"6cd1f8c3-8afe-2de3-999c-1683c44c7725",
									true,
								},
							},
							uuid = "bc5e8583-7888-c8d0-9df1-1e0e4cd437ec",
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
							conditionLua = "local s=data.ucobMultiHatch142\nreturn not s or Now()-s.started>25000 or next(s.targets)==nil",
							dequeueIfLuaFalse = true,
							name = "Hatch markers not established",
							uuid = "6cd1f8c3-8afe-2de3-999c-1683c44c7725",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 740.5,
				name = "Tenstrike spread while awaiting Hatch markers",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = -1,
				timerStartOffset = -5,
				uuid = "1d524c19-0121-6ccc-92b8-53416964fb4d",
				version = 2,
			},
		},
	},
	[143] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "f63186c4-1357-b7d0-8aa4-c7d69623d814",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[146] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "c2067d03-de42-4da7-c5ef-612d27514753",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "9dc89f4b-33fa-67fe-b5f7-c74048c856f5",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal wave=data.ucobTenShakerAlert\nif wave and Now()<wave.expires and #wave.waves>0 then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal s=data.ucobMultiHatch142\nif not s or not s.assignments then self.used=true return end\nlocal done=0\nfor id,pair in pairs(s.assignments) do\n if id==pair.target and pair.phase>=2 then done=done+1 end\nend\nif done~=3 then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Tenstrike - Regroup after Hatches",
							uuid = "7007d13e-da4d-9e9d-9a02-932558162c7a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike - Regroup after Hatches",
				timeRange = true,
				timelineIndex = 146,
				timerStartOffset = -8,
				uuid = "c8ce377e-4818-0ed3-b3c0-971eca2afb0c",
				version = 2,
			},
		},
	},
	[147] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "afacb488-521b-8cb0-9ca3-f9d8a98263ea",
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
							actionLua = "local s=data.ucobTenShakerAlert\nif not s or Now()>=s.expires then s={waves={},current=1,expires=Now()+18000,hits={},hitCount=0,lastMarker=0} data.ucobTenShakerAlert=s end\nif Now()-s.lastMarker>1000 then s.waves[#s.waves+1]={targets={},count=0} end\ns.lastMarker=Now()\nlocal w=s.waves[#s.waves]\nif not w.targets[eventArgs.entityID] then w.targets[eventArgs.entityID]=true w.count=w.count+1 end\nself.used=true",
							conditions = 
							{
								
								{
									"315318c8-aa11-ea4d-997f-251e88acd140",
									true,
								},
							},
							name = "Tenstrike Earthshaker - Wave Targets",
							uuid = "ffe0ae20-2d25-4cb3-935b-7bb2b5e2469b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 40,
							uuid = "315318c8-aa11-ea4d-997f-251e88acd140",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike Earthshaker - Wave Targets",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 6,
				timerStartOffset = -8,
				uuid = "8e9f3feb-9733-b7d8-a998-e9df97c8807a",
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
							actionLua = "local s=data.ucobTenShakerAlert\nif s and not s.finished and not s.hits[eventArgs.entityID] then\n s.hits[eventArgs.entityID]=true;s.hitCount=s.hitCount+1\n if s.hitCount>=4 then\n  s.current=s.current+1;s.hits={};s.hitCount=0\n  if s.current>2 then s.finished=true;s.regroupUntil=Now()+6000 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"38848b96-48a8-a608-a574-ed271847914d",
									true,
								},
							},
							name = "Tenstrike Earthshaker - Wave Resolution",
							uuid = "821fc406-ac24-299c-894d-0faaa30f52ab",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorCore.addAlertText(3500,\"Middle—stack\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Middle—stack\",100) end\nself.used=true\n",
							alertDuration = 3500,
							alertPriority = 2,
							alertText = "Middle—stack",
							conditions = 
							{
								
								{
									"38848b96-48a8-a608-a574-ed271847914d",
									true,
								},
								
								{
									"fc531b2b-4239-81a4-a9c0-e697b9279ee8",
									true,
								},
							},
							uuid = "903e8e2c-f1b4-cbbc-bfcc-6da888ff8168",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobTenShakerAlert\nif s then s.regroupAnnounced=true end\nself.used=true",
							conditions = 
							{
								
								{
									"38848b96-48a8-a608-a574-ed271847914d",
									true,
								},
								
								{
									"fc531b2b-4239-81a4-a9c0-e697b9279ee8",
									true,
								},
							},
							name = "Remember final regroup call",
							uuid = "240b5ab9-f04e-210d-bad8-ecdecab04cf5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9946,
							},
							uuid = "38848b96-48a8-a608-a574-ed271847914d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=data.ucobTenShakerAlert\nreturn s~=nil and s.finished==true and not s.regroupAnnounced",
							name = "Both shaker waves resolved once",
							uuid = "fc531b2b-4239-81a4-a9c0-e697b9279ee8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike Earthshaker - Wave Resolution",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -2,
				uuid = "155e1e2e-eaa8-9a7f-95c3-b45b1ea868b1",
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
							actionLua = "TensorCore.addAlertText(4500,\"Earthshaker on you—spread away from 1\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Earthshaker on you—spread away from 1\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Earthshaker on you—spread away from 1",
							conditions = 
							{
								
								{
									"7d49c4c8-1506-424f-b289-301234e8ced8",
									true,
								},
							},
							uuid = "44022bc3-195e-925e-84c2-51ec02fb99eb",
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
							conditionLua = "local s=data.ucobTenShakerAlert\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or Now()>=s.expires or not p or not R or not R.current() then return false end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 or w.alerted then return false end\nlocal targeted=w.targets[p.id]==true\nif targeted~=true then return false end\nw.alerted=true\nreturn true",
							name = "Personal wave once",
							uuid = "7d49c4c8-1506-424f-b289-301234e8ced8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike Earthshaker - Targeted Player Alert",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -8,
				uuid = "6ccbd5cf-bdb4-ae59-8705-6e6142de9bfb",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "No Earthshaker—wait at 1",
							conditions = 
							{
								
								{
									"9e4bd0ec-da62-4d02-89be-cd6047ea330d",
									true,
								},
							},
							uuid = "2e1337e6-58de-776f-8ac1-9e3981768308",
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
							conditionLua = "local s=data.ucobTenShakerAlert\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not s or Now()>=s.expires or not p or not R or not R.current() then return false end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 or w.alerted then return false end\nlocal targeted=w.targets[p.id]==true\nif targeted~=false then return false end\nw.alerted=true\nreturn true",
							name = "Personal wave once",
							uuid = "9e4bd0ec-da62-4d02-89be-cd6047ea330d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike Earthshaker - North Waiting Alert",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -8,
				uuid = "b04c30c7-52fe-08a5-82c8-15a850e5d8af",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.ucobTenShakerAlert\nif not s or Now()>=s.expires then self.used=true return end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or w.targets[p.id] then self.used=true return end\n-- NAUR: 1 marker is safe; wait there (NAUR spot 0,-8 if the waymark is not placed).\nlocal x,y,z,active=Argus.getWaymarkInfo(5)\nif not active then x,y,z=0,0,-8 end\nlocal dest={x=x,y=y,z=z}\nlocal dx,dz=x-p.pos.x,z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>.8 then\n local tip=math.min(1.5,distance*.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Personal wait at waymark 1",
							uuid = "ef3d83ed-da92-05f5-9ea7-3b065919f2c4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "Tenstrike unmarked wait at waymark 1 arrow",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -8,
				uuid = "abe04ff3-4024-1773-b50f-2963b358d306",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.ucobTenShakerAlert\nif not s or not s.finished or not s.regroupUntil or Now()>=s.regroupUntil then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dest={x=0,y=0,z=0}\nlocal distance=math.sqrt(p.pos.x*p.pos.x+p.pos.z*p.pos.z)\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(.15,1,.2,.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>.8 then local tip=math.min(1.5,distance*.35); do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end end\nd:addCircle(0,0,0,.8,false,flags)\nself.used=true",
							name = "Final hit center regroup arrow",
							uuid = "5de24cab-eee0-1a4a-831b-28d41b2e7330",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "Tenstrike final Earthshaker regroup middle",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 17,
				timerStartOffset = -2,
				uuid = "93f48b0b-3fcd-c0a4-a333-b5e3a78e62b8",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.ucobTenShakerAlert\nif not s or Now()>=s.expires or s.finished then self.used=true return end\nlocal w=s.waves[s.current]\nif not w or w.count~=4 then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not w.targets[p.id] then self.used=true return end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then self.used=true return end\n-- Tenstrike trio raidplan (raidplan.io/plan/2wu2LOy8wKhG29Tr, 2026-12-02): the party stays at 1; the four shakers spread to\n-- the four spots away from 1 (about WNW / ENE / SW / SE relative to 1). Set 1: not all the way to the wall (~15y).\n-- Set 2: same four directions, just inside the set-1 puddles (~11y, close to Bahamut is fine).\n-- Each shaker takes the free spot nearest to where they stand when the set is known (role priority breaks ties);\n-- the choice is locked for the set. Non-targets (stacked at 1) are ignored, so the arrow never follows another player.\nlocal x,y,z,active=Argus.getWaymarkInfo(5)\nlocal north=0\nif active and (x*x+z*z)>1 then north=math.atan2(x,-z) end\nlocal radius=s.current==1 and 15 or 11\nlocal angles={290,70,225,135}\nlocal spots={}\nfor i,ang in ipairs(angles) do local a=north+math.rad(ang) spots[i]={x=math.sin(a)*radius,y=0,z=-math.cos(a)*radius} end\nw.spotOf=w.spotOf or {}\nif not w.spotOf[p.id] then\n local prio={T1=1,T2=2,H1=3,H2=4,M1=5,M2=6,R1=7,R2=8}\n local list={}\n for id in pairs(w.targets) do local e=TensorCore.mGetEntity(id) if e then list[#list+1]=e end end\n table.sort(list,function(a,b) return (prio[R.slotOf(a.id) or \"\"] or 99)<(prio[R.slotOf(b.id) or \"\"] or 99) end)\n -- Greedy: repeatedly take the closest (shaker, free spot) pair overall.\n local used,done={},{}\n for _=1,#list do\n  local bi,bs,bd=nil,nil,math.huge\n  for i,e in ipairs(list) do\n   if not done[i] then\n    for k,sp in ipairs(spots) do\n     if not used[k] then\n      local d=(e.pos.x-sp.x)^2+(e.pos.z-sp.z)^2+i*0.001\n      if d<bd then bi,bs,bd=i,k,d end\n     end\n    end\n   end\n  end\n  if not bi then break end\n  done[bi],used[bs]=true,true\n  w.spotOf[list[bi].id]=bs\n end\nend\nlocal k=w.spotOf[p.id]\nif not k then self.used=true return end\nlocal dest=spots[k]\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance>0.8 then\n local sc=math.min(1,distance/15) local tl=math.max(2,3*sc)\n if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Tenstrike Earthshaker - Personal Spread Spot",
							uuid = "19773bd2-62e9-4963-a288-01efc7cd8b09",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike Earthshaker - Personal Spread Spot",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 6,
				timerStartOffset = -6,
				uuid = "2bf1bef9-6958-46f7-8fb3-47f38dd05353",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "863ba568-5ec9-aa5c-bb59-002912210d57",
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
							actionLua = "local player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos then return end\nlocal state=data.ucobTenShakerAlert\nlocal wave=state and state.waves[state.current]\nif not wave or state.finished or Now()>=state.expires or not next(wave.targets) then return end\nlocal now=Now()\nlocal source=state.coneSource and TensorCore.mGetEntity(state.coneSource)\nif not source and now>=(state.nextConeSourceCheck or 0) then\n state.nextConeSourceCheck=now+150\n for _,entity in pairs(TensorCore.getEntityGroupList(\"ContentID\",{contentid=3210}) or {}) do\n  if entity.pos and Argus.getEntityModel(entity)==8168 then\n   source=entity\n   state.coneSource=entity.id\n   break\n  end\n end\nend\nif not source or not source.pos then return end\nlocal origin=source.pos\nlocal targets=wave.targets\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN+Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal danger=TensorCore.getStaticDrawer(0x660000FF,2)\nfor id in pairs(targets) do\n if id~=player.id then\n  local target=TensorCore.mGetEntity(id)\n  if target and target.alive and target.pos and TensorCore.getDistance2d(origin,target.pos)>=0.1 then\n   danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,target.pos),false,flags)\n  end\n end\nend\nif not targets[player.id] then self.used=true return end\nlocal roster=AnyoneCore and AnyoneCore.Roster\nif not roster or not roster.current() or not roster.isReady() then\n danger:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\n self.used=true\n return\nend\nlocal dx,dz=player.pos.x-origin.x,player.pos.z-origin.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance<0.1 then return end\nlocal fx,fz=dx/distance,dz/distance\nlocal clips=false\nfor _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n local member=roster.entOf(slot)\n if member and member.id~=player.id and member.alive and member.pos then\n  local x,z=member.pos.x-origin.x,member.pos.z-origin.z\n  local lengthSquared=x*x+z*z\n  local forward=x*fx+z*fz\n  if lengthSquared<=60^2 and forward>=0 and forward*forward>=lengthSquared*0.5 then\n   clips=true\n   break\n  end\n end\nend\nlocal color=clips and 0x660000FF or 0x6600FF00\nlocal drawer=TensorCore.getStaticDrawer(color,2)\ndrawer:addCone(origin.x,origin.y,origin.z,60,math.pi/2,TensorCore.getHeadingToTarget(origin,player.pos),false,flags)\nself.used=true",
							name = "Color own cone by party overlap",
							uuid = "5cb3bc10-e194-5503-969b-f25668af41b7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 754.4,
				name = "[NAUR] Tenstrike - Personal Earthshaker cone",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 8,
				timerStartOffset = -7,
				uuid = "45a602a1-71ef-c643-a880-6f6ae1933651",
				version = 2,
			},
		},
	},
	[148] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "64fec881-fc3e-148d-7d4a-e1c77e830311",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[149] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "cf9dd397-8833-b0e9-b7b5-153185a5924e",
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
									"a695ea99-f65a-d166-bdf4-f093f414abe2",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_NaturesMinne",
							uuid = "3463bfa2-ef40-8a62-8f5e-cdd8fe7953ca",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a695ea99-f65a-d166-bdf4-f093f414abe2",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Mantra",
							uuid = "32bd3467-9e6d-ee92-beef-4f4f729738a4",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "a695ea99-f65a-d166-bdf4-f093f414abe2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "8cc54f8a-e87f-179a-9fde-e901715e68e9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 767.4,
				name = "[NAUR] DPS Mit - P3 Tenstrike",
				timeRange = true,
				timelineIndex = 149,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "fd30f01d-b5c5-2df3-b676-fec5d02c2c9b",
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
									"572ebd30-9389-8383-b769-c080328c8720",
									true,
								},
								
								{
									"f73a2d4e-7753-720d-a6b4-68c9dbfb6909",
									false,
								},
								
								{
									"04178279-63ab-93b9-8127-dfca9f2fe7b6",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "bad226a7-a3d3-3649-ac8f-7dfd98d97c90",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "572ebd30-9389-8383-b769-c080328c8720",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "f73a2d4e-7753-720d-a6b4-68c9dbfb6909",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "04178279-63ab-93b9-8127-dfca9f2fe7b6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "e84e87b7-1eed-b9c7-95d4-8e92fdafbbba",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 767.4,
				name = "[NAUR] DPS Mit - P3 Tenstrike (Feint/Addle)",
				timeRange = true,
				timelineIndex = 149,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "48e01f4b-11b7-69c6-b989-af96f1e375b7",
				version = 2,
			},
		},
	},
	[150] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "1e826448-481b-fc84-7155-2a269234e5d8",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "3a744c0a-ac58-1e9a-a1ab-a47931ae0670",
				version = 2,
			},
			inheritedObjectUUID = "b337c130-e509-1039-aa31-193cdcf3834e",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "ae331cac-6c37-ab69-b150-567f5e429f24",
								version = 2.1,
							},
							inheritedObjectUUID = "679c4688-3603-eefe-9beb-b145ab7fdab9",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"ab37c546-a46a-a7fd-8e93-c898086b4055",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"68117eae-ddf4-9d28-8725-645224ffebd6",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"c3c54723-475c-cfe3-8fa2-2d94e10774d9",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"ab37c546-a46a-a7fd-8e93-c898086b4055",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"68117eae-ddf4-9d28-8725-645224ffebd6",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "c3c54723-475c-cfe3-8fa2-2d94e10774d9",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "c824fe39-d999-9994-be41-d43107a4a9d8",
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
							actionLua = "local cast = eventArgs\nlocal target = TensorCore.mGetEntity(cast.targetID)\nlocal duration = math.floor((cast.channelTimeMax or 0) * 1000)\nif duration <= 0 or not target or not target.alive then return end\n\n-- Flatten hits one target. This small ring marks the tank.\nlocal drawer = TensorCore.getStaticDrawer(0xFF4040FF, 3)\ndrawer:addTimedCircleOnEnt(duration, target.id, 1.25, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nAnyoneCore.addWorldTextCountdownOnEnt(duration, target.id, 0xFFFFFFFF, true, 1.35, 2.3, 0, \"Flatten \")\nself.used = true",
							conditions = 
							{
								
								{
									"c53ad4e3-4577-30da-af72-61497d86a293",
									true,
								},
							},
							name = "Mark the Flatten target",
							uuid = "dba2df2b-7555-4bad-a039-b15e43b67585",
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
							conditionLua = "return eventArgs.entityContentID == 3210 and eventArgs.spellID == 9941",
							dequeueIfLuaFalse = true,
							name = "Bahamut Prime Flatten cast",
							uuid = "c53ad4e3-4577-30da-af72-61497d86a293",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				mechanicTime = 778.4,
				name = "[NAUR] Flatten - Tank target and countdown",
				timeRange = true,
				timelineIndex = 150,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "38a29a3f-2ca3-87fb-a43d-bd052c7bcb8d",
				version = 2,
			},
		},
	},
	[151] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "91e1ee13-dc44-d3af-b737-76d985d15de3",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw Flare Breath",
				uuid = "b21c4fd1-045e-e9d2-9d88-fcf889cb12d2",
				version = 2,
			},
			inheritedObjectUUID = "84dff798-890a-f3d0-adb3-1d4c30195899",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "5603a9b2-2813-be13-9cc7-8e1944798f47",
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
							actionLua = "local now=Now()\nlocal s=data.ucobFlareBreath151\nif not s then s={nextSearch=0} data.ucobFlareBreath151=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif boss and (boss.contentid~=3210 or Argus.getEntityModel(boss)~=8168) then boss=nil;s.boss=nil end\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==3210 and Argus.getEntityModel(e)==8168 then boss=e;s.boss=e.id;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,29.2,math.rad(92),boss.pos.h,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P3 Flare Breath - Actual Aggro Cone",
							uuid = "9715d4b2-622b-7cf8-b155-b53d161846c7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 781.4,
				name = "[NAUR] P3 Flare Breath - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = 0.5,
				timerStartOffset = -1.8,
				uuid = "d6153977-021c-a800-b1ba-9a1d947eda59",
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
							actionLua = "local s=data.ucobFlareBreath151\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"fdfc768a-ecfb-e6fc-bcc2-42101b516b9a",
									true,
								},
							},
							name = "P3 Flare Breath - Hit Cleanup",
							uuid = "939017fe-52e8-74cf-a27f-c51a56a77773",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9940,
							},
							uuid = "fdfc768a-ecfb-e6fc-bcc2-42101b516b9a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 781.4,
				name = "[NAUR] P3 Flare Breath - Hit Cleanup",
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = 1,
				timerStartOffset = -0.4,
				uuid = "9e7b4cde-dde5-44e3-b986-358354751ed2",
				version = 2,
			},
		},
	},
	[152] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "e1d990fc-676d-fd4d-82c3-50e3bbf3b624",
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
							actionLua = "data.ucobOctetGuide={marked={},count=0,towers={},expires=Now()+45000}\nself.used=true",
							conditions = 
							{
								
								{
									"e4ceb9e5-8c28-914d-aaae-8b284005c4fd",
									true,
								},
							},
							name = "Grand Octet - Reset",
							uuid = "76402f54-5c7a-24e5-b24b-5f428566d78f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9959,
							},
							uuid = "e4ceb9e5-8c28-914d-aaae-8b284005c4fd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 789.4,
				name = "[NAUR] P3 Grand Octet - Reset",
				timeRange = true,
				timelineIndex = 152,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "19d4074c-62b9-7b47-b49c-da47fab44aac",
				version = 2,
			},
		},
	},
	[153] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "d05284ed-2a7d-0139-2afb-2ecfbb5af93d",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[154] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "471d0ed4-ba96-4cb8-156e-45ca1472d724",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "cce5c163-e4a8-4d08-8191-14884eb39058",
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
							actionLua = "local s=data.ucobOctetGuide\nif not s or Now()>=s.expires then self.used=true return end\nlocal id=eventArgs.markerID\n-- From LPDU (2026-11-23): record who each dive is on, for \"Grand Octet - Capture dive snapshots\" (bait lock).\nif id==20 then\n s.dragonTargets=s.dragonTargets or {}\n if not s.marked[eventArgs.entityID] then s.dragonTargets[#s.dragonTargets+1]=eventArgs.entityID end\nelseif id==41 then s.bahamutTarget=eventArgs.entityID end\nif not s.marked[eventArgs.entityID] then s.marked[eventArgs.entityID]=true;s.count=s.count+1 end\nif id==39 then\n s.nonTower=s.nonTower or {};s.nonTower[eventArgs.entityID]=true\n self.used=true return\nend\n-- Nael's marker ID varies between pulls (119, 11): any first marker that isn't a known one is Nael's.\nif id==119 or (not s.naelMarkedAt and id~=20 and id~=39 and id~=41 and id~=42) then\n s.naelMarkedAt=Now()\n s.naelTarget=eventArgs.entityID\n local baha,nael=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.pos.x*e.pos.x+e.pos.z*e.pos.z>400 then\n   if e.contentid==3210 and Argus.getEntityModel(e)==8168 then baha=e.pos elseif e.contentid==2612 and Argus.getEntityModel(e)==8161 then nael=e.pos elseif e.contentid==1482 and Argus.getEntityModel(e)==8159 then s.twin={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n  end\n end\n if baha and nael then\n  local r=math.sqrt(baha.x^2+baha.z^2)\n  if r>20 then\n   local a=math.atan2(baha.x,-baha.z)\n   local oct=math.floor(a/(math.pi/4)+0.5)%8\n   s.cw=oct%2==1\n   local opposite=a+math.pi\n   local nr=math.sqrt(nael.x^2+nael.z^2)\n   if nr>20 and (-baha.x*nael.x-baha.z*nael.z)/(r*nr)>0.9 then opposite=opposite+(s.cw and 1 or -1)*math.pi/4 end\n   s.start={x=math.sin(opposite)*20,y=0,z=-math.cos(opposite)*20}\n   s.startReached=nil;s.routeAngle=nil\n  end\n end\nelseif id==41 then s.center=true\nelseif id==42 then s.baiter=eventArgs.entityID;s.twinLocked=true end\nif s.count==7 and not s.baiter then\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n if R and R.current() and R.isReady() then\n  for _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do local e=R.entOf(slot);if e and not s.marked[e.id] then s.baiter=e.id end end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"45879947-7fa7-0b61-99ba-5c992a5f99b9",
									true,
								},
							},
							name = "Grand Octet - Dive Recipients and Directions",
							uuid = "391bb065-4423-4e43-838c-f667daca56b5",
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
							conditionLua = "return true",
							dequeueIfLuaFalse = true,
							name = "Relevant overhead",
							uuid = "45879947-7fa7-0b61-99ba-5c992a5f99b9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 797.4,
				name = "[NAUR] P3 Grand Octet - Dive Recipients and Directions",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 30,
				timerStartOffset = -3,
				uuid = "3be50c73-75d2-eaff-8d68-196f080fc657",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobOctetGuide\nif not s or Now()>=s.expires or s.finished then self.used=true return end\n-- Resolve the NAUR starting side as soon as all three bosses reach the rim.\nif not s.running and not s.naelMarkedAt and Now()>=(s.nextSpawnCheck or 0) then\n s.nextSpawnCheck=Now()+200\n local baha,nael,twin=nil,nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.pos.x*e.pos.x+e.pos.z*e.pos.z>400 then\n   local model=Argus.getEntityModel(e)\n   if e.contentid==3210 and model==8168 then baha=e.pos\n   elseif e.contentid==2612 and model==8161 then nael=e.pos\n   elseif e.contentid==1482 and model==8159 then twin=e.pos end\n  end\n end\n if baha and nael and twin then\n  local a=math.atan2(baha.x,-baha.z)\n  local oct=math.floor(a/(math.pi/4)+0.5)%8\n  local cw=oct%2==1\n  local opposite=a+math.pi\n  local br=math.sqrt(baha.x^2+baha.z^2)\n  local nr=math.sqrt(nael.x^2+nael.z^2)\n  if (-baha.x*nael.x-baha.z*nael.z)/(br*nr)>0.9 then opposite=opposite+(cw and 1 or -1)*math.pi/4 end\n  local start={x=math.sin(opposite)*20,y=0,z=-math.cos(opposite)*20}\n  if not s.start or (s.start.x-start.x)^2+(s.start.z-start.z)^2>0.01 then s.startReached=nil end\n  s.cw=cw;s.start=start;s.twin={x=twin.x,y=twin.y,z=twin.z}\n end\nend\n-- Preview the next route point 0.4s before the recorded 4s Nael dive impact.\n-- From LPDU: start the rim route as soon as Nael's dive locks (cast start); the 3.6s marker timer stays as a fallback.\nif not s.running and (s.naelDiveLocked or (s.naelMarkedAt and Now()-s.naelMarkedAt>=3600)) then\n s.running=true;s.startReached=nil\n if s.start and s.cw~=nil then s.routeAngle=math.atan2(s.start.x,-s.start.z)+(s.cw and 1 or -1)*math.pi/12 end\nend\nlocal dest=nil\nif s.baiter==p.id and not s.twinLocked and s.twin then\n local t=s.twin;local r=math.sqrt(t.x^2+t.z^2)\n if r>20 then local a=math.atan2(t.x,-t.z)-math.pi/8;dest={x=math.sin(a)*20,y=0,z=-math.cos(a)*20} end\n-- From LPDU: once my own dive has locked (not Nael's/Bahamut's target) go to the middle right away; after Bahamut's\n-- marker everyone goes middle except Bahamut's target until its dive locks.\nelseif not s.towersSpawned and (\n (s.baitLocked and s.baitLocked[p.id] and s.naelTarget~=p.id and s.bahamutTarget~=p.id)\n or (s.center and (s.bahamutTarget~=p.id or (s.baitLocked and s.baitLocked[p.id])))\n) then\n if p.pos.x*p.pos.x+p.pos.z*p.pos.z<=4 then self.used=true return end\n dest={x=0,y=0,z=0}\nelseif not s.running then\n if s.startReached then self.used=true return end\n dest=s.start\n if dest and (p.pos.x-dest.x)^2+(p.pos.z-dest.z)^2<=2.25 then\n  s.startReached=true;self.used=true return\n end\nelseif s.cw~=nil and not s.center and not s.towersSpawned then\n if not s.routeAngle then\n  if not s.start then self.used=true return end\n  s.routeAngle=math.atan2(s.start.x,-s.start.z)+(s.cw and 1 or -1)*math.pi/12\n end\n dest={x=math.sin(s.routeAngle)*20,y=0,z=-math.cos(s.routeAngle)*20}\n local direction=s.cw and 1 or -1\n local playerAngle=math.atan2(p.pos.x,-p.pos.z)\n local onRim=p.pos.x*p.pos.x+p.pos.z*p.pos.z>=16*16\n -- Skip waypoints already passed, including a delayed first handoff.\n for step=1,24 do\n  local delta=(playerAngle-s.routeAngle)*direction\n  delta=(delta+math.pi)%(2*math.pi)-math.pi\n  local close=(p.pos.x-dest.x)^2+(p.pos.z-dest.z)^2<=4\n  -- From LPDU: only skip waypoints while on the rim and within 45 degrees.\n  if not close and (not onRim or delta<0 or delta>math.pi/4) then break end\n  s.routeAngle=s.routeAngle+direction*math.pi/12\n  dest={x=math.sin(s.routeAngle)*20,y=0,z=-math.cos(s.routeAngle)*20}\n end\nend\nif not dest then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Grand Octet - Start Middle and Twin Bait Arrows",
							uuid = "2d4602dd-c0a0-5f89-8d75-2ac9b16a7a14",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 797.4,
				name = "[NAUR] P3 Grand Octet - Start Middle and Twin Bait Arrows",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 26,
				timerStartOffset = -3,
				uuid = "b6495281-1eb3-f602-9e1e-ec817d0aa919",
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
							actionLua = "-- Lunar Dive (9923) cast start: a marker-ID-independent Nael timer for the route preview.\nif eventArgs.spellID==9923 then\n local s=data.ucobOctetGuide\n if s and not s.naelMarkedAt then s.naelMarkedAt=Now() end\nend\nself.used=true",
							name = "P3 Grand Octet - Nael Lunar Dive Start",
							uuid = "db4a3732-b410-2f36-a708-dbfecc84140b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 797.4,
				name = "[NAUR] P3 Grand Octet - Nael Lunar Dive Start",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 4,
				timerStartOffset = -3,
				uuid = "b356451f-48a6-9097-93ee-8fca2caa9146",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "312b6454-474d-9164-92ac-69d52859f7d8",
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
							actionLua = "local s=data.ucobOctetGuide\nif not s then return end\nlocal event=eventArgs\ns.baitLocked=s.baitLocked or {}\ns.seenDiveSources=s.seenDiveSources or {}\nif s.seenDiveSources[event.entityID] then self.used=true;return end\ns.seenDiveSources[event.entityID]=true\nlocal target\nif event.spellID==9923 then s.naelDiveLocked=true\nelseif event.spellID==9953 then target=s.bahamutTarget\nelse\n s.dragonLocks=(s.dragonLocks or 0)+1\n target=s.dragonTargets and s.dragonTargets[s.dragonLocks]\nend\nif target then s.baitLocked[target]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"4bc473d0-c46f-d8d6-8257-d4291e84401a",
									true,
								},
							},
							name = "Record the player whose bait locked",
							uuid = "3b2e1aa8-4e64-cd87-a993-be0c842b2446",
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
							conditionLua = "local e=eventArgs\nreturn e.spellID==9923 or e.spellID==9953 or (e.spellID>=9931 and e.spellID<=9935)",
							dequeueIfLuaFalse = true,
							name = "Grand Octet bait cast",
							uuid = "4bc473d0-c46f-d8d6-8257-d4291e84401a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				loop = true,
				mechanicTime = 797.4,
				name = "[NAUR] Grand Octet - Capture dive snapshots",
				timeRange = true,
				timelineIndex = 154,
				timerEndOffset = 22,
				timerStartOffset = -3,
				uuid = "1b8cdf94-ea6a-9b21-9530-e0c85008e337",
				version = 2,
			},
		},
	},
	[155] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "89904067-56f6-937b-ba05-d08533f3bb5a",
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
							actionLua = "local s=data.ucobOctetGuide\nif s then\n s.running=true\n s.startReached=nil\n if s.start and s.cw~=nil then\n  s.routeAngle=math.atan2(s.start.x,-s.start.z)+(s.cw and 1 or -1)*math.pi/12\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"85b69f0d-2364-1335-b113-28a5f12d5af6",
									true,
								},
							},
							name = "Grand Octet - Nael Dive Start Cleanup",
							uuid = "d0a8c971-c7cf-75c4-a44c-51b20467021b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9923,
							},
							uuid = "85b69f0d-2364-1335-b113-28a5f12d5af6",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 801.4,
				name = "[NAUR] P3 Grand Octet - Nael Dive Start Cleanup",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "ee54af67-94f5-38ee-bb27-0c8680626452",
				version = 2,
			},
		},
	},
	[159] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "f5fbee5b-8537-f977-35e0-bbe1633682ab",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[165] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "590406ac-a0bf-8330-045b-a3f652b100bc",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "b192863c-aeda-f303-9135-baaab0193ff2",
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
							actionLua = "local s=data.ucobOctetTwisterDraw\nlocal e=eventArgs\nif not s or not e.entityID or type(e.x)~=\"number\" or type(e.y)~=\"number\" or type(e.z)~=\"number\" then return end\ns.previewUntil=nil\ns.spots[e.entityID]={x=e.x,y=e.y,z=e.z,expires=Now()+4500}\nself.used=true",
							conditions = 
							{
								
								{
									"9ce2ba9d-4b35-13e3-942c-10bdb9f65d4a",
									true,
								},
							},
							name = "[LPDU] Grand Octet Twister - Actual ground positions",
							uuid = "58ba622c-4ba8-dbca-9e8c-e0d93ea0f92d",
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
							conditionLua = "local e=eventArgs\nreturn e.entityContentID==2001168 and e.keyID==2001168 and e.type==7 and e.flags==5 and e.state==4",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Grand Octet Twister - Actual ground positions",
							uuid = "9ce2ba9d-4b35-13e3-942c-10bdb9f65d4a",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 29,
				loop = true,
				mechanicTime = 827.6,
				name = "[NAUR] Grand Octet Twister - Actual ground positions",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "a1bef818-3cd3-4c3c-a5c5-3451116293a1",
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
							actionLua = "local s=data.ucobOctetTwisterDraw\nif not s then return end\nlocal now=Now()\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nif s.previewUntil and now<s.previewUntil then\n -- This is the current bait position, before the server confirms a spawn.\n local player=TensorCore.mGetPlayer()\n if player and player.alive and player.pos then\n  local p=player.pos\n  TensorCore.getStaticDrawer(0x507080FF,2):addCircle(p.x,p.y,p.z,1.25,false,flags)\n end\nend\nif next(s.spots) then\n local drawer=TensorCore.getStaticDrawer(0x750000FF,2)\n for id,spot in pairs(s.spots) do\n  if now<spot.expires then\n   drawer:addCircle(spot.x,spot.y,spot.z,1.25,false,flags)\n  else\n   s.spots[id]=nil\n  end\n end\nend\nself.used=true",
							name = "[LPDU] Grand Octet Twister - Bait and locked circles",
							uuid = "3953d41a-3a5e-8738-af39-e94312dafee4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 827.6,
				name = "[NAUR] Grand Octet Twister - Bait and locked circles",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 7,
				timerStartOffset = -6,
				uuid = "409e57d7-afe3-c8dd-9e45-aa4081e7f595",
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
							actionLua = "local s=data.ucobOctetTwisterDraw\nlocal entity=TensorCore.mGetEntity(eventArgs.entityID)\nlocal pos=entity and entity.pos\nif not s or not pos then return end\nfor id,spot in pairs(s.spots) do\n if (spot.x-pos.x)^2+(spot.z-pos.z)^2<=0.25^2 then s.spots[id]=nil; break end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"06c1d9ed-1d98-ac64-b1fd-b0b7b0508013",
									true,
								},
							},
							name = "[LPDU] Grand Octet Twister - Remove triggered circle",
							uuid = "aed98f53-5645-cc40-a59d-657a578e6d05",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9899",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Grand Octet Twister - Remove triggered circle",
							uuid = "06c1d9ed-1d98-ac64-b1fd-b0b7b0508013",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 2,
				loop = true,
				mechanicTime = 827.6,
				name = "[NAUR] Grand Octet Twister - Remove triggered circle",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 7,
				timerStartOffset = -1,
				uuid = "736ed9bc-c810-6e1b-bdd9-0761948ee6bd",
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
							actionLua = "local duration=(eventArgs.channelTimeMax or 0)*1000\nif duration<=0 then return end\ndata.ucobOctetTwisterDraw={previewUntil=Now()+duration+2200,spots={}}\nself.used=true",
							conditions = 
							{
								
								{
									"9698d068-b8b9-0ba9-a167-d88a6d645fd3",
									true,
								},
							},
							name = "[LPDU] Grand Octet Twister - Start bait preview",
							uuid = "2c2e67e6-44c8-aedc-a496-545af805ca60",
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
							conditionLua = "return eventArgs.entityContentID == 1482 and eventArgs.spellID == 9906",
							dequeueIfLuaFalse = true,
							name = "[LPDU] Grand Octet Twister - Start bait preview",
							uuid = "9698d068-b8b9-0ba9-a167-d88a6d645fd3",
							version = 3,
						},
					},
				},
				displayPath = "LPDU Ports",
				eventType = 3,
				mechanicTime = 827.6,
				name = "[NAUR] Grand Octet Twister - Start bait preview",
				timeRange = true,
				timelineIndex = 165,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "21938694-7f5b-80c8-aaed-99a626549217",
				version = 2,
			},
		},
	},
	[166] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "2952cb21-03ba-eded-968c-162cee3f5fca",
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
							actionLua = "local s=data.ucobOctetGuide\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif s and e and not s.towers[eventArgs.entityID] then\n local duration=eventArgs.channelTimeMax*1000\n s.towersSpawned=true\n s.towers[eventArgs.entityID]={x=e.pos.x,y=e.pos.y,z=e.pos.z,expires=Now()+duration+400}\n if duration>0 then AnyoneCore.addWorldTextCountdown(duration,{x=e.pos.x,y=e.pos.y+1,z=e.pos.z},0xFFFFFFFF,true,1.2) end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2b713ac2-2bbc-b6e6-8662-56c89d76d056",
									true,
								},
							},
							name = "Grand Octet - Available Tower Draws",
							uuid = "b9b96052-1f50-1231-bb10-48bd9166c540",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "2b713ac2-2bbc-b6e6-8662-56c89d76d056",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 828.4,
				name = "[NAUR] P3 Grand Octet - Available Tower Draws",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "3a0d5f82-4f10-815a-9c88-ba67cfc8fc54",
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
							actionLua = "local s=data.ucobOctetGuide\nif not s or Now()>=s.expires or s.finished then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or (s.nonTower and s.nonTower[p.id]) then self.used=true return end\nlocal now=Now()\nif not s.occupants or now>=(s.nextOccupancyCheck or 0) then\n s.nextOccupancyCheck=now+150\n s.occupants={}\n local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local p=TensorCore.mGetPlayer()\n if R and R.current() and R.isReady() and p then\n  for _,slot in ipairs({\"T1\",\"T2\",\"H1\",\"H2\",\"M1\",\"M2\",\"R1\",\"R2\"}) do\n   local e=R.entOf(slot)\n   if e and e.id~=p.id then\n    s.occupants[#s.occupants+1]={x=e.pos.x,z=e.pos.z}\n   end\n  end\n end\nend\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nfor _,t in pairs(s.towers) do\n if now<t.expires then\n  local occupied=false\n  for _,p in ipairs(s.occupants) do\n   if (p.x-t.x)^2+(p.z-t.z)^2<=9 then occupied=true;break end\n  end\n  if not occupied then d:addCircle(t.x,t.y,t.z,3,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\n end\nend\nself.used=true",
							name = "Grand Octet - Green Tower Circles",
							uuid = "0c64a571-81d9-1fa9-b970-3b134314688a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 828.4,
				name = "[NAUR] P3 Grand Octet - Green Tower Circles",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "23fd8675-1121-8761-bbc4-33395061eef3",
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
							actionLua = "local s=data.ucobOctetGuide\nif s then s.towers[eventArgs.entityID]=nil;s.finished=true end\nself.used=true",
							conditions = 
							{
								
								{
									"73a092e2-1216-899e-8b29-658466ab5de9",
									true,
								},
							},
							name = "Grand Octet - Tower Hit Cleanup",
							uuid = "d7ba182b-30c2-a378-948d-5009ea0dc5e0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "73a092e2-1216-899e-8b29-658466ab5de9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 828.4,
				name = "[NAUR] P3 Grand Octet - Tower Hit Cleanup",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "512d1362-4275-fd36-8f9b-2e0069ed91bf",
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
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Tank LB3 now; fill towers, then move for Twisters",
							conditions = 
							{
								
								{
									"26281ec4-9d8f-1456-b42b-67dc8847748e",
									true,
								},
								
								{
									"49c76196-7540-5352-99c6-f644c8ea08f5",
									true,
								},
							},
							uuid = "6d2a2474-f74c-8554-9366-b00225aa3582",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9951,
							},
							uuid = "26281ec4-9d8f-1456-b42b-67dc8847748e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer();local s=data.ucobOctetGuide\nif not R or not R.current() or not p or not s or not s.baiter or s.lbAlert then return false end\nlocal slot=R.mySlot()\nif (slot==\"T1\" or slot==\"T2\") and p.id~=s.baiter then s.lbAlert=true;return true end\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Nonbaiting tank once",
							uuid = "49c76196-7540-5352-99c6-f644c8ea08f5",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 828.4,
				name = "[NAUR] P3 Grand Octet - Nonbaiting Tank LB",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1,
				timerStartOffset = -10,
				uuid = "b2a5cc80-ffca-903f-9274-5dbcddaa716b",
				version = 2,
			},
		},
	},
	[168] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "69255b63-b60d-a77f-837c-b3150c30f4b3",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "d340779a-157f-2a86-7b14-d0e446bfe18a",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
	},
	[170] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "e1ee8a86-a908-4702-b470-d9c8ab36fbd8",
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
							actionLua = "local now=Now()\nlocal s=data.ucobAddsPlummet170\nif not s then s={nextSearch=0};data.ucobAddsPlummet170=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Plummet - Actual Aggro Cone",
							uuid = "d37a7716-284a-cb40-bde6-d283736d760b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 852.9,
				name = "[NAUR] P4 Plummet - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 170,
				timerEndOffset = 0.5,
				timerStartOffset = -2.5,
				uuid = "46b7bbc7-85cd-f021-b688-540829ededed",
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
							actionLua = "local s=data.ucobAddsPlummet170\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"5557724b-f0c8-019f-9c76-4164c6d80f63",
									true,
								},
							},
							name = "P4 Plummet - Hit Cleanup",
							uuid = "089b8ae4-d182-4590-9ce3-1605fa0e9c30",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9896,
							},
							uuid = "5557724b-f0c8-019f-9c76-4164c6d80f63",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 852.9,
				name = "[NAUR] P4 Plummet - Hit Cleanup",
				timeRange = true,
				timelineIndex = 170,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "ff21bc71-50d0-9835-9613-a8bb8a47e391",
				version = 2,
			},
		},
	},
	[171] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "e130af95-99e9-ac21-712d-8f8794cc19a5",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "5e7c2ee9-09b7-7cc2-8d24-6683fe1d246a",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"R1\" then self.used=true return end\nlocal s=data.ucobAddsLiquidRoute171\nif not s or Now()>=s.expires then self.used=true return end\n-- Raidplan: relative north is between Neurolinks 1 and 3; start at R4 (right of the far link) and walk toward link 2.\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=(one and three) and Now() or 0,one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\nlocal startA=c.north+math.rad(140)\nlocal endA=c.north+math.pi\nlocal dest={x=math.sin(startA)*21,y=0,z=-math.cos(startA)*21}\nif s.hits>0 then\n -- Keep moving along the southern/back edge through each puddle.\n -- CW here is a profile route, corroborated by the logged south-to-west volleys.\n local a=math.atan2(p.pos.x,-p.pos.z)+math.rad(10)\n -- Stop at Neurolink 2 (relative south).\n local d=((a-endA)+math.pi)%(2*math.pi)-math.pi\n if d>0 then a=endA end\n dest={x=math.sin(a)*21,y=p.pos.y,z=-math.cos(a)*21}\n if s.hits>=5 then\n  local q=s.last\n  if not q then self.used=true return end\n  if (p.pos.x-q.x)^2+(p.pos.z-q.z)^2>=49 then\n   data.ucobAddsLiquidRoute171=nil;self.used=true return\n  end\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "[NAUR] P4 Liquid Hell - L4 South Edge Volley Route",
							uuid = "e3ee299a-fa64-0789-a994-69e48e0e24ec",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 856,
				name = "[NAUR] P4 Liquid Hell - L4 South Edge Volley Route",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 9,
				timerStartOffset = -4,
				uuid = "053fb878-4016-35db-a16b-98a9c7b7e6c4",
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
							actionLua = "data.ucobAddsLiquidRoute171={hits=0,expires=Now()+16000}\nself.used=true",
							name = "P4 Liquid Hell - South Route Reset",
							uuid = "40e717fc-8e57-336b-8f7e-aae8ed35a12f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 856,
				name = "[NAUR] P4 Liquid Hell - South Route Reset",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = -2,
				timerStartOffset = -4,
				uuid = "a19f471d-3291-1ab5-bd2f-b7ad586b03b5",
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
							actionLua = "local s=data.ucobAddsLiquidRoute171\nif not s or Now()>=s.expires or s.hits>=5 then self.used=true return end\nif eventArgs.castPosX==nil or eventArgs.castPosZ==nil then self.used=true return end\ns.hits=s.hits+1\ns.last={x=eventArgs.castPosX,z=eventArgs.castPosZ}\nif s.hits==5 then s.expires=Now()+2500 end\nself.used=true",
							conditions = 
							{
								
								{
									"01cb024f-9e97-9a3e-a596-ec3c7206bfa1",
									true,
								},
							},
							name = "P4 Liquid Hell - Five Puddle Progress",
							uuid = "59c14010-d14f-892a-81ec-54aba5fb538f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9901,
							},
							uuid = "01cb024f-9e97-9a3e-a596-ec3c7206bfa1",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 856,
				name = "[NAUR] P4 Liquid Hell - Five Puddle Progress",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 7,
				timerStartOffset = -1,
				uuid = "ed467cb9-aa8d-f8c8-9513-5c663120e875",
				version = 2,
			},
		},
	},
	[172] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "22a3f01e-5957-9180-a273-564179338670",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch172\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch172=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"e83147bc-1977-34fb-a59b-a3c5bfb9085a",
									true,
								},
							},
							name = "Adds triple Hatch target and link capture",
							uuid = "47419652-fba3-1172-b436-92425b1be9c7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "e83147bc-1977-34fb-a59b-a3c5bfb9085a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 864.5,
				name = "Adds triple Hatch target and link capture",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "e26bf3ea-9783-2e2a-af16-a09e38158a54",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch172\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\nif not s.assignments then\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=3 or #s.links<3 then self.used=true return end\n -- Fixed roster priority: L1,L2,L3,L4,right R1,right R2,right R3,right R4.\n -- Marked players and unmarked backups are each ranked independently.\n local function match(ids,links)\n  local result={}\n  for i=1,#links do result[i]=ids[i] end\n  return result\n end\n -- Number the links like the raidplan (2026-11-22 fix): 1/2/3 = the Neurolinks nearest waymarks 1/2/3 when all three are\n -- placed; otherwise 1 = the link nearest true north, 3 = the east one, 2 = the far one (same as the Adds spread solver).\n -- The old sort-and-swap put the north link at index 2, so phys ranged was sent to link 1.\n local links={}\n local pool={}\n for i=1,#s.links do pool[i]=s.links[i] end\n local byMark,used=true,{}\n for n=1,3 do\n  local x,y,z,active=Argus.getWaymarkInfo(4+n)\n  if not active then byMark=false break end\n  local best,cost=nil,math.huge\n  for i,l in ipairs(pool) do if not used[i] then local d=(l.x-x)^2+(l.z-z)^2 if d<cost then best,cost=i,d end end end\n  if not best then byMark=false break end\n  used[best]=true;links[n]=pool[best]\n end\n if not byMark then\n  links={}\n  local rest={}\n  for _,l in ipairs(pool) do rest[#rest+1]={l=l,a=math.atan2(l.x,-l.z)} end\n  table.sort(rest,function(a,b) return math.abs(a.a)<math.abs(b.a) end)\n  links[1]=rest[1] and rest[1].l\n  local r2,r3=rest[2],rest[3]\n  if r2 and r3 and r2.a>r3.a then r2,r3=r3,r2 end\n  links[2]=r2 and r2.l\n  links[3]=r3 and r3.l\n end\n if not links[1] or not links[2] or not links[3] then self.used=true return end\n local assigned=match(marked,links)\n assigned={}\n local used={}\n local function take(slot,index)\n  local id=R.idOf(slot)\n  if s.targets[id] then assigned[index]=id used[id]=true end\n end\n -- NAUR: M1 -> 1 (north link), M2 -> 3 (east link), Phys Ranged -> 2 (far link), caster flexes.\n take(\"M1\",1) take(\"M2\",3) take(\"R1\",2)\n for _,slot in ipairs({\"R2\",\"M1\",\"M2\",\"R1\"}) do\n  local id=R.idOf(slot)\n  if s.targets[id] and not used[id] then\n   local index=not assigned[2] and 2 or not assigned[1] and 1 or 3\n   assigned[index]=id used[id]=true\n  end\n end\n s.assignments={}\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,linkIndex=i,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Phase on the frame the Neurolink buff (1434) appears; buffs present at first assignment are ignored.\nif pair and pair.phase==0 and pair.target then\n s.preBuff=s.preBuff or {}\n local pre=s.preBuff\n if pre[pair.target]==nil then pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n if not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\nend\nif not pair or pair.phase>=1 then self.used=true return end\n-- North links soak first. South receives only its entry arrow after Twister.\nlocal link=pair.link\nlocal dest=link\n-- NAUR: the far link (2) dodges the Twister first.\n-- Far link (2): wait just outside the link, toward the middle, until Twister goes off, then step in (raidplan:\n-- \"far neuro dodges Twister outside of neuro first then eats Hatch\"). Shown from the markers instead of only after Twister.\nif pair.linkIndex==2 and not s.ready then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n -- Outside the link on the arena-edge side (inward put the spot on top of the melee/party stack), and mark the link\n -- itself so the soak spot stays visible while waiting.\n dest={x=link.x+link.x/r*3.5,y=link.y,z=link.z+link.z/r*3.5}\n TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,0xFF00FF00,2):addCircle(link.x,link.y,link.z,1.5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "[NAUR] P4 Hatch - Assigned Link and South Twister Staging",
							uuid = "e2e9802a-036d-a5fb-b4bd-0b2f6cf70e41",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 864.5,
				name = "[NAUR] P4 Hatch - Assigned Neurolink Entry",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "643cd1aa-9169-680c-b41f-df5d9417f593",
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
							actionLua = "local s=data.ucobMultiHatch172\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"36fa756d-8798-f972-8be2-dbfa93054835",
									true,
								},
							},
							name = "Adds triple Hatch individual soak resolution",
							uuid = "974a0cde-1f94-dfa2-a264-5bc710665edb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "36fa756d-8798-f972-8be2-dbfa93054835",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 864.5,
				name = "Adds triple Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "297f018c-6b13-89c7-b831-5c764a356c6b",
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
							actionLua = "local s=data.ucobMultiHatch172\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"f8123a2d-2c9e-1b5f-935c-810b5738f487",
									true,
								},
							},
							name = "Adds triple Hatch wait for Twister",
							uuid = "c2d9d7b0-9e72-d09a-9a32-c3476685138d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "f8123a2d-2c9e-1b5f-935c-810b5738f487",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 864.5,
				name = "Adds triple Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "99c3cf81-76d6-ced0-8970-abc01fae2994",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"ba9fe7ae-4fc6-1c0a-91e8-a0686b4bcaba",
									true,
								},
							},
							uuid = "3fc99449-1dad-de79-b36b-2b1c51002f70",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch172\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"ba9fe7ae-4fc6-1c0a-91e8-a0686b4bcaba",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "114b5e81-18cb-11e5-b192-4ae258342420",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch172\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nif Now()-s.started>25000 then return false end\nlocal a=s.assignments and s.assignments[p.id]\nif not a then return false end\nreturn a.target==p.id and a.phase==0 and (a.linkIndex~=2 or s.ready)",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "ba9fe7ae-4fc6-1c0a-91e8-a0686b4bcaba",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 864.5,
				name = "[NAUR] P4 Hatch - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 172,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "65b0b83d-b353-f025-b296-88b603cb05bf",
				version = 2,
			},
		},
	},
	[173] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "61bd09bb-d84b-9857-a7ba-d8d14c41878b",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "fcaf4a57-e0d8-55ed-b590-4663ca96c886",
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
							actionLua = "data.ucobAddsTwister173={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"ca6012ed-27d5-17fb-8529-926e8898db75",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "61cb6a15-b685-d362-acad-c362e63f8cb4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "ca6012ed-27d5-17fb-8529-926e8898db75",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 868.6,
				name = "[NAUR] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 173,
				timerStartOffset = -5,
				uuid = "e00406fd-4425-848a-8f12-bd930dd7a385",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister173\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch172\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\n-- NAUR adds spreads, new north between the 1 and 3 Neurolinks: tanks far north, M1/M2 toward links 1/3,\n-- H1 east, H2 west, R1 far left, R2 far right (wtfdig NAUR text).\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=Now(),one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\nlocal spot={T1={-15,16},T2={15,16},H1={90,13},H2={-90,13},R1={-140,16},R2={140,16}}\nlocal a,r\nif slot==\"M1\" then a,r=c.one,12 elseif slot==\"M2\" then a,r=c.three,12 else a,r=c.north+math.rad(spot[slot][1]),spot[slot][2] end\nlocal dest={x=math.sin(a)*r,y=0,z=-math.cos(a)*r}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "ae5335b8-70e1-51eb-b054-482a8ea5c970",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 868.6,
				name = "[NAUR] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 173,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "28d87515-34f5-ceda-8f18-bf57d8aa1f0a",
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
							actionLua = "data.ucobAddsTwister173=nil\nself.used=true",
							conditions = 
							{
								
								{
									"7ed35663-2a01-1e45-aa94-ab5c74d02ceb",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "dbcfb6df-cd8f-2530-ad7d-984e8ad0d8f0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "7ed35663-2a01-1e45-aa94-ab5c74d02ceb",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 868.6,
				name = "[NAUR] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 173,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "6977a1fa-2ccb-19b2-b0c0-76c9ad5eb990",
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
							actionLua = "local now=Now()\nlocal duration=eventArgs.channelTimeMax*1000\nif duration<=0 then self.used=true return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then self.used=true return end\nlocal old=data.ucobPersonalTwister\nif not old or old.source~=eventArgs.entityID or math.abs(old.deadline-(now+duration))>500 then\n data.ucobPersonalTwister={source=eventArgs.entityID,deadline=now+duration}\nend\nself.used=true",
							conditions = 
							{
								
								{
									"3ad5dbda-b68e-89e2-a145-778ab98ecf7d",
									true,
								},
							},
							name = "[NAUR] P4 Twister countdown capture",
							uuid = "56af4d84-678c-19ca-8b71-0d60f4d53451",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Twister or Twisting Dive",
							spellIDList = 
							{
								9898,
								9906,
							},
							uuid = "3ad5dbda-b68e-89e2-a145-778ab98ecf7d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 868.6,
				name = "[NAUR] P4 Twister countdown capture",
				timeRange = true,
				timelineIndex = 173,
				timerEndOffset = 116,
				timerStartOffset = -12,
				uuid = "acdf83e3-5fc7-6675-990d-e27b4f142d97",
				version = 2,
			},
		},
	},
	[174] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "5b69621e-378c-3472-e436-73b01c0da56e",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "2319802b-6f2b-e1cb-83dc-9792010493d0",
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
							actionLua = "local t=eventArgs.line.line\nlocal seq=nil\nlocal north=false\nif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917};north=true\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918};north=true end\n-- A repeated quote line must not restart a sequence already in progress.\nlocal cur=data.ucobAddsQuote174\nif seq and not (cur and Now()<cur.expires and cur.seq[1]==seq[1] and cur.seq[2]==seq[2] and cur.seq[3]==seq[3]) then\n data.ucobAddsQuote174={seq=seq,step=1,north=north,expires=Now()+16000}\nend\nself.used=true",
							name = "Adds Nael Quote - Sequence capture",
							uuid = "bec45670-6447-b349-b311-c6cb84ee6f82",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 871.6,
				name = "[NAUR] Adds Nael Quote - Sequence capture",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 14,
				timerStartOffset = -3,
				uuid = "08fff582-8a86-1317-812d-78e6dfa26506",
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
							actionLua = "local s=data.ucobAddsQuote174\nif s and s.seq[s.step]==eventArgs.spellID then\n s.step=s.step+1\n if s.seq[s.step]==9918 then\n  local p=TensorCore.mGetPlayer()\n  if p then\n   AnyoneCore.addWorldTextCountdown(3100,setmetatable({entityID=p.id},{__index=function(t,k)\n    local e=TensorCore.mGetEntity(t.entityID)\n    if not e then return 0 end\n    if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end\n   end}),0xFFFFFFFF,true,1.2)\n  end\n end\n if s.step>#s.seq then data.ucobAddsQuote174=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"7b85870a-5fe7-ff71-9cdf-b1d06f8d3b65",
									true,
								},
							},
							name = "Adds Nael Quote - Advance on hit",
							uuid = "0b4f3371-94ec-44bf-ad6e-901b4f193fab",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
							},
							uuid = "7b85870a-5fe7-ff71-9cdf-b1d06f8d3b65",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 871.6,
				name = "[NAUR] Adds Nael Quote - Advance on hit",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "23ed8c16-373d-045c-b83d-c680c8bd7164",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote174\nif not s or Now()>=s.expires or s.seq[s.step]~=9917 then self.used=true return end\n-- Raidplan: quote stacks are always in the center of the arena.\nlocal dest={x=0,y=0,z=0}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Adds Thermionic Beam - Quote stack",
							uuid = "74855a5c-92a6-38b7-b306-10860659b1d7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 871.6,
				name = "[NAUR] Adds Thermionic Beam - Quote stack",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "d737fb21-2029-7a46-9c11-37ce0af6c875",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote174\nif not s or Now()>=s.expires then self.used=true return end\nlocal next=s.seq[s.step]\nif next~=9918 and next~=9915 and next~=9916 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\n-- NAUR adds spreads, new north between the 1 and 3 Neurolinks: tanks far north, M1/M2 toward links 1/3,\n-- H1 east, H2 west, R1 far left, R2 far right (wtfdig NAUR text).\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n -- Only cache once both Neurolinks are loaded; otherwise use defaults this frame and retry next frame.\n c={t=(one and three) and Now() or 0,one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\n-- Raidplan: healers L2 west / R2 east, caster left of the far Neurolink (L4), phys ranged right (R4).\nlocal spot={T1={-15,16},T2={15,16},H1={-90,13},H2={90,13},R1={140,16},R2={-140,16}}\nlocal a,r\nif slot==\"M1\" then a,r=c.one,12 elseif slot==\"M2\" then a,r=c.three,12 else a,r=c.north+math.rad(spot[slot][1]),spot[slot][2] end\nlocal dest={x=math.sin(a)*r,y=0,z=-math.cos(a)*r}\nif next~=9918 then\n local n=nil\n local cache=data.naurAddsQuote2612 or {}\n data.naurAddsQuote2612=cache\n local ent=cache.id and TensorCore.mGetEntity(cache.id)\n if ent and ent.contentid~=2612 then ent=nil;cache.id=nil end\n if not ent and Now()>=(cache.nextScan or 0) then\n  cache.nextScan=Now()+250\n  for _,e in pairs(EntityList(\"\")) do if e.contentid==2612 then cache.id=e.id;ent=e;break end end\n end\n if ent then n=ent.pos end\n if not n then self.used=true return end\n local dx,dz=dest.x-n.x,dest.z-n.z;local length=math.sqrt(dx*dx+dz*dz)\n if next==9916 then\n  local r=math.sqrt(n.x*n.x+n.z*n.z)\n  if r<1 then self.used=true return end\n  dest={x=n.x-n.x/r*2,y=n.y,z=n.z-n.z/r*2}\n elseif length<10 then\n  if length<0.1 then self.used=true return end\n  dest={x=n.x+dx/length*10,y=n.y,z=n.z+dz/length*10}\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Adds Quote - Quickmarch Spread and In/Out",
							uuid = "9aaff82c-0546-6c0f-8234-b5595284a248",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 871.6,
				name = "[NAUR] P4 Adds Quote - Quickmarch Spread and In/Out",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "a31234c6-8e98-7d34-97cb-a209b471e2f5",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "f97e8252-8c70-c1a9-b528-62a1c0f02fca",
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
									"bda17560-19f8-b2f8-ae4d-0789df0a48a2",
									true,
								},
								
								{
									"22ca7799-c086-dbf0-aa90-fcfdbf7c8b6e",
									true,
								},
								
								{
									"04c79ca8-5f5c-a547-b673-121c75545ea2",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "238f34c4-94cf-e7ff-a6fc-1aca31f94bd5",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "bda17560-19f8-b2f8-ae4d-0789df0a48a2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "22ca7799-c086-dbf0-aa90-fcfdbf7c8b6e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "04c79ca8-5f5c-a547-b673-121c75545ea2",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "48d5bfed-f2a2-f8af-9f3d-de362f3ceeab",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 871.6,
				name = "[NAUR] DPS Mit - P4 Adds Quote 1 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 174,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "9ba0818d-1bf5-5f4a-a8e0-b5e5b4f59b50",
				version = 2,
			},
		},
	},
	[175] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "9da34152-6618-09ce-b20b-37d3679f1914",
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
							actionLua = "data.ucobAddsTwister175={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"394f006c-5bfb-f092-a098-8fcb55cd5c81",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "1b470504-5dcf-a2dc-b1e4-dcddc25b1ddf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "394f006c-5bfb-f092-a098-8fcb55cd5c81",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 885.5,
				name = "[NAUR] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 175,
				timerStartOffset = -5,
				uuid = "6b43010a-3bd3-3250-9756-3cdc4c27ea45",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister175\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch172\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\n-- NAUR adds spreads, new north between the 1 and 3 Neurolinks: tanks far north, M1/M2 toward links 1/3,\n-- H1 east, H2 west, R1 far left, R2 far right (wtfdig NAUR text).\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=Now(),one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\nlocal spot={T1={-15,16},T2={15,16},H1={90,13},H2={-90,13},R1={-140,16},R2={140,16}}\nlocal a,r\nif slot==\"M1\" then a,r=c.one,12 elseif slot==\"M2\" then a,r=c.three,12 else a,r=c.north+math.rad(spot[slot][1]),spot[slot][2] end\nlocal dest={x=math.sin(a)*r,y=0,z=-math.cos(a)*r}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "db6ff1da-2ef0-c39b-943e-42d4f8bc500d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 885.5,
				name = "[NAUR] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 175,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "dec89eb0-e714-1da1-9838-8c2657d8c6d7",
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
							actionLua = "data.ucobAddsTwister175=nil\nself.used=true",
							conditions = 
							{
								
								{
									"b7949879-9cf0-32d5-8a17-7b9b298fa1e4",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "e21ee859-5d3c-f8a8-b669-edbc854c1a1b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "b7949879-9cf0-32d5-8a17-7b9b298fa1e4",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 885.5,
				name = "[NAUR] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 175,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "31bc2674-4fa9-fe99-a29e-ed236ddffb93",
				version = 2,
			},
		},
	},
	[176] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "51a85aa2-b754-d671-b5e2-4de7edabefe1",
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
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
								
								{
									"6a889a54-5bf2-1eab-904a-27e45877e18e",
									true,
								},
								
								{
									"90b7b887-c8ca-105d-abd5-3ac477fd579e",
									true,
								},
								
								{
									"bdac9ec8-c3b1-33f0-ae2a-7d4c6379181a",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "a1e97505-01d4-b195-87b0-f64455c882df",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "dec60a00-9a31-5f60-b309-5a97fc3accee",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
								
								{
									"6a889a54-5bf2-1eab-904a-27e45877e18e",
									true,
								},
								
								{
									"90b7b887-c8ca-105d-abd5-3ac477fd579e",
									true,
								},
								
								{
									"bdac9ec8-c3b1-33f0-ae2a-7d4c6379181a",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "278f2c20-985e-089d-9bb9-b35fcb47b4ea",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
								
								{
									"6a889a54-5bf2-1eab-904a-27e45877e18e",
									true,
								},
								
								{
									"90b7b887-c8ca-105d-abd5-3ac477fd579e",
									true,
								},
								
								{
									"bdac9ec8-c3b1-33f0-ae2a-7d4c6379181a",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "1d68ce2a-2a1d-afe8-95f4-b416a112f826",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_NaturesMinne",
							uuid = "19211686-a922-c6b8-a570-d0a10044e3ac",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Mantra",
							uuid = "a4e4538c-fdc4-702f-ba6d-fe6c31ba0874",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"15dde7d0-d30c-cd43-867e-77d24eb6c87e",
									true,
								},
								
								{
									"70f39488-9907-0ff4-9642-dcbc3d29f15b",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "9b93d8b9-07d6-8c48-a96c-7c65061ce2a2",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "15dde7d0-d30c-cd43-867e-77d24eb6c87e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "6a889a54-5bf2-1eab-904a-27e45877e18e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "90b7b887-c8ca-105d-abd5-3ac477fd579e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "bdac9ec8-c3b1-33f0-ae2a-7d4c6379181a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "70f39488-9907-0ff4-9642-dcbc3d29f15b",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 896.5,
				name = "[NAUR] DPS Mit - P4 Adds Megaflare",
				timeRange = true,
				timelineIndex = 176,
				timerEndOffset = -1,
				timerStartOffset = -6,
				uuid = "ddf4ca27-111c-aed6-aa58-0394ee26b463",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "fba9f692-4b5e-f397-aa98-328a91d4a1ff",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot or slot==\"T1\" or slot==\"T2\" then self.used=true return end\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=(one and three) and Now() or 0,one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\n-- Raidplan slide 14: everyone except tanks closes in toward the middle on their spread side for heals.\nlocal spot={H1=-90,H2=90,M1=-45,M2=45,R1=150,R2=-150}\nlocal a=c.north+math.rad(spot[slot])\nlocal dest={x=math.sin(a)*5,y=0,z=-math.cos(a)*5}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance>0.8 then\n local sc=math.min(1,distance/15) local tl=math.max(2,3*sc)\n if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Adds Megaflare - Close In For Heals",
							uuid = "bcb76e02-0038-1845-a5d6-6b69f560792a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 896.5,
				name = "[NAUR] P4 Adds Megaflare - Close In For Heals",
				timeRange = true,
				timelineIndex = 176,
				timerEndOffset = 0.5,
				timerStartOffset = -6,
				uuid = "3d4e3ab8-32ff-5663-aa8f-2ad7c88a1850",
				version = 2,
			},
		},
	},
	[179] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "ae32c5a4-440b-da0a-9fff-62fe0565f88b",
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
							actionLua = "local now=Now()\nlocal s=data.ucobAddsPlummet179\nif not s then s={nextSearch=0};data.ucobAddsPlummet179=s end\nif s.hit then self.used=true return end\nlocal boss=s.boss and TensorCore.mGetEntity(s.boss)\nif not boss and now>=s.nextSearch then\n s.nextSearch=now+1000\n for _,e in pairs(EntityList(\"\")) do if e.contentid==1482 then s.boss=e.id;boss=e;break end end\nend\nif not boss or not boss.targetid or boss.targetid==0 or boss.targetid==boss.id then self.used=true return end\nlocal target=TensorCore.mGetEntity(boss.targetid)\nif not target then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.1,0.1,0.35),2)\nd:addCone(boss.pos.x,boss.pos.y,boss.pos.z,12,math.rad(120),TensorCore.getHeadingToTarget(boss.pos,target.pos),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Plummet - Actual Aggro Cone",
							uuid = "72e95be6-b7e9-799c-8527-dce2d53e4c0a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 908.6,
				name = "[NAUR] P4 Plummet - Actual Aggro Cone",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 0.5,
				timerStartOffset = -2.5,
				uuid = "958461ff-58e9-7d4e-b675-9de51d5e6d8f",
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
							actionLua = "local s=data.ucobAddsPlummet179\nif s then s.hit=true end\nself.used=true",
							conditions = 
							{
								
								{
									"bde67b42-386c-8df2-b0ca-d8318d4e98a8",
									true,
								},
							},
							name = "P4 Plummet - Hit Cleanup",
							uuid = "5688ebec-bca7-d1ba-9620-f0585f99a621",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9896,
							},
							uuid = "bde67b42-386c-8df2-b0ca-d8318d4e98a8",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 908.6,
				name = "[NAUR] P4 Plummet - Hit Cleanup",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "d8959d31-ad47-930d-8cde-30ff512dc0cb",
				version = 2,
			},
		},
	},
	[181] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "27f373f2-6c7c-7e16-330a-0278e9e85d02",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "dbd61267-9de7-5078-896c-f44c0a74dd42",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"R1\" then self.used=true return end\nlocal s=data.ucobAddsLiquidRoute181\nif not s or Now()>=s.expires then self.used=true return end\n-- Raidplan: relative north is between Neurolinks 1 and 3; start at R4 (right of the far link) and walk toward link 2.\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=(one and three) and Now() or 0,one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\nlocal startA=c.north+math.rad(140)\nlocal endA=c.north+math.pi\nlocal dest={x=math.sin(startA)*21,y=0,z=-math.cos(startA)*21}\nif s.hits>0 then\n -- Keep moving along the southern/back edge through each puddle.\n -- CW here is a profile route, corroborated by the logged south-to-west volleys.\n local a=math.atan2(p.pos.x,-p.pos.z)+math.rad(10)\n -- Stop at Neurolink 2 (relative south).\n local d=((a-endA)+math.pi)%(2*math.pi)-math.pi\n if d>0 then a=endA end\n dest={x=math.sin(a)*21,y=p.pos.y,z=-math.cos(a)*21}\n if s.hits>=5 then\n  local q=s.last\n  if not q then self.used=true return end\n  if (p.pos.x-q.x)^2+(p.pos.z-q.z)^2>=49 then\n   data.ucobAddsLiquidRoute181=nil;self.used=true return\n  end\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "[NAUR] P4 Liquid Hell - L4 South Edge Volley Route",
							uuid = "65c098df-00e3-7835-a881-25f1545ea11e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 917.7,
				name = "[NAUR] P4 Liquid Hell - L4 South Edge Volley Route",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = 9,
				timerStartOffset = -4,
				uuid = "6c63934c-b5ca-0703-a80b-33e42c46697e",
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
							actionLua = "data.ucobAddsLiquidRoute181={hits=0,expires=Now()+16000}\nself.used=true",
							name = "P4 Liquid Hell - South Route Reset",
							uuid = "39c9ca27-fe09-4726-883a-a943dbb4769e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				mechanicTime = 917.7,
				name = "[NAUR] P4 Liquid Hell - South Route Reset",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = -2,
				timerStartOffset = -4,
				uuid = "b14268fe-c0bb-bbe6-a340-dface80cfe1b",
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
							actionLua = "local s=data.ucobAddsLiquidRoute181\nif not s or Now()>=s.expires or s.hits>=5 then self.used=true return end\nif eventArgs.castPosX==nil or eventArgs.castPosZ==nil then self.used=true return end\ns.hits=s.hits+1\ns.last={x=eventArgs.castPosX,z=eventArgs.castPosZ}\nif s.hits==5 then s.expires=Now()+2500 end\nself.used=true",
							conditions = 
							{
								
								{
									"af98829b-ae81-5a1d-b1b2-c63f3f3cb594",
									true,
								},
							},
							name = "P4 Liquid Hell - Five Puddle Progress",
							uuid = "f275129c-0186-ac0b-af88-07659d9e3cf2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9901,
							},
							uuid = "af98829b-ae81-5a1d-b1b2-c63f3f3cb594",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 917.7,
				name = "[NAUR] P4 Liquid Hell - Five Puddle Progress",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = 7,
				timerStartOffset = -1,
				uuid = "976a2b32-7cee-13bd-8002-7211014a7c2e",
				version = 2,
			},
		},
	},
	[182] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "7bb30f53-3286-e2ac-83f6-1b760ef87d8b",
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
							actionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal now=Now()\nlocal s=data.ucobMultiHatch182\nif not s or now-s.started>15000 then\n s={started=now,lastMarker=now,targets={},positions={},links={},hit={},ready=false}\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n for _,slot in ipairs(slots) do\n  local e=R.entOf(slot)\n  if e then s.positions[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z} end\n end\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then s.links[#s.links+1]={x=e.pos.x,y=e.pos.y,z=e.pos.z,id=e.id} end\n end\n table.sort(s.links,function(a,b) if math.abs(a.z-b.z)>1 then return a.z<b.z end return a.x<b.x end)\n if #s.links>=2 and s.links[1].x>s.links[2].x then s.links[1],s.links[2]=s.links[2],s.links[1] end\n data.ucobMultiHatch182=s\nend\nif not s.assignments then s.targets[eventArgs.entityID]=true s.lastMarker=now end\nself.used=true",
							conditions = 
							{
								
								{
									"e025b971-9f7a-e069-887a-e673130ba926",
									true,
								},
							},
							name = "Adds triple Hatch target and link capture",
							uuid = "0ea5148f-ae28-d7e4-9e22-a76d50375f93",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 118,
							uuid = "e025b971-9f7a-e069-887a-e673130ba926",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 926.5,
				name = "Adds triple Hatch target and link capture",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "379f7954-6a97-6a06-b7fc-2df057776cf7",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal s=data.ucobMultiHatch182\nif not R or not R.current() or not R.isReady() or not s or Now()-s.started>25000 then self.used=true return end\nif not s.assignments then\n local slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n local marked,unmarked={},{}\n for _,slot in ipairs(slots) do\n  local id=R.idOf(slot)\n  if id and s.positions[id] then\n   if s.targets[id] then marked[#marked+1]=id else unmarked[#unmarked+1]=id end\n  end\n end\n if #marked~=3 or #s.links<3 then self.used=true return end\n -- Fixed roster priority: L1,L2,L3,L4,right R1,right R2,right R3,right R4.\n -- Marked players and unmarked backups are each ranked independently.\n local function match(ids,links)\n  local result={}\n  for i=1,#links do result[i]=ids[i] end\n  return result\n end\n -- Number the links like the raidplan (2026-11-22 fix): 1/2/3 = the Neurolinks nearest waymarks 1/2/3 when all three are\n -- placed; otherwise 1 = the link nearest true north, 3 = the east one, 2 = the far one (same as the Adds spread solver).\n -- The old sort-and-swap put the north link at index 2, so phys ranged was sent to link 1.\n local links={}\n local pool={}\n for i=1,#s.links do pool[i]=s.links[i] end\n local byMark,used=true,{}\n for n=1,3 do\n  local x,y,z,active=Argus.getWaymarkInfo(4+n)\n  if not active then byMark=false break end\n  local best,cost=nil,math.huge\n  for i,l in ipairs(pool) do if not used[i] then local d=(l.x-x)^2+(l.z-z)^2 if d<cost then best,cost=i,d end end end\n  if not best then byMark=false break end\n  used[best]=true;links[n]=pool[best]\n end\n if not byMark then\n  links={}\n  local rest={}\n  for _,l in ipairs(pool) do rest[#rest+1]={l=l,a=math.atan2(l.x,-l.z)} end\n  table.sort(rest,function(a,b) return math.abs(a.a)<math.abs(b.a) end)\n  links[1]=rest[1] and rest[1].l\n  local r2,r3=rest[2],rest[3]\n  if r2 and r3 and r2.a>r3.a then r2,r3=r3,r2 end\n  links[2]=r2 and r2.l\n  links[3]=r3 and r3.l\n end\n if not links[1] or not links[2] or not links[3] then self.used=true return end\n local assigned=match(marked,links)\n assigned={}\n local used={}\n local function take(slot,index)\n  local id=R.idOf(slot)\n  if s.targets[id] then assigned[index]=id used[id]=true end\n end\n -- NAUR: M1 -> 1 (north link), M2 -> 3 (east link), Phys Ranged -> 2 (far link), caster flexes.\n take(\"M1\",1) take(\"M2\",3) take(\"R1\",2)\n for _,slot in ipairs({\"R2\",\"M1\",\"M2\",\"R1\"}) do\n  local id=R.idOf(slot)\n  if s.targets[id] and not used[id] then\n   local index=not assigned[2] and 2 or not assigned[1] and 1 or 3\n   assigned[index]=id used[id]=true\n  end\n end\n s.assignments={}\n local backups=false and match(unmarked,links) or nil\n for i,link in ipairs(links) do\n  local pair={target=assigned[i],link=link,linkIndex=i,phase=0}\n  if backups then pair.backup=backups[i] end\n  s.assignments[assigned[i]]=pair\n  if backups then s.assignments[backups[i]]=pair end\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal pair=s.assignments[p.id]\n-- Phase on the frame the Neurolink buff (1434) appears; buffs present at first assignment are ignored.\nif pair and pair.phase==0 and pair.target then\n s.preBuff=s.preBuff or {}\n local pre=s.preBuff\n if pre[pair.target]==nil then pre[pair.target]=TensorCore.hasBuff(pair.target,1434) end\n if not pre[pair.target] and TensorCore.hasBuff(pair.target,1434) then pair.phase=1 end\nend\nif not pair or pair.phase>=1 then self.used=true return end\n-- North links soak first. South receives only its entry arrow after Twister.\nlocal link=pair.link\nlocal dest=link\n-- NAUR: the far link (2) dodges the Twister first.\n-- Far link (2): wait just outside the link, toward the middle, until Twister goes off, then step in (raidplan:\n-- \"far neuro dodges Twister outside of neuro first then eats Hatch\"). Shown from the markers instead of only after Twister.\nif pair.linkIndex==2 and not s.ready then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n -- Outside the link on the arena-edge side (inward put the spot on top of the melee/party stack), and mark the link\n -- itself so the soak spot stays visible while waiting.\n dest={x=link.x+link.x/r*3.5,y=link.y,z=link.z+link.z/r*3.5}\n TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,0xFF00FF00,2):addCircle(link.x,link.y,link.z,1.5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nif false then\n local r=math.sqrt(link.x*link.x+link.z*link.z)\n if r<1 then self.used=true return end\n if p.id==pair.target then\n  if pair.phase==1 then dest={x=link.x/r*20.5,y=link.y,z=link.z/r*20.5} end\n elseif pair.phase==0 then\n  local distance=math.min(20.5,r+8.5)\n  dest={x=link.x/r*distance,y=link.y,z=link.z/r*distance}\n end\nend\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "[NAUR] P4 Hatch - Assigned Link and South Twister Staging",
							uuid = "0d5f2986-227a-04dd-b403-c5f24610270a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 926.5,
				name = "[NAUR] P4 Hatch - Assigned Neurolink Entry",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "ffd1fc69-f96c-8884-943b-93b5b1438a65",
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
							actionLua = "local s=data.ucobMultiHatch182\nif s and s.assignments then\n local pair=s.assignments[eventArgs.entityID]\n if pair then\n  if eventArgs.entityID==pair.target and pair.phase==0 then pair.phase=1\n  elseif eventArgs.entityID==pair.backup then pair.phase=2 end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"1ece7599-9b7b-6512-a500-7e5d6a896a09",
									true,
								},
							},
							name = "Adds triple Hatch individual soak resolution",
							uuid = "af95f55c-fed0-cb31-9138-5245dc89bdab",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventBuffID = 1434,
							uuid = "1ece7599-9b7b-6512-a500-7e5d6a896a09",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 926.5,
				name = "Adds triple Hatch individual soak resolution",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "6962ff5e-5ff0-864e-aed3-43ab0972347a",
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
							actionLua = "local s=data.ucobMultiHatch182\nif s then s.ready=true end\nself.used=true",
							conditions = 
							{
								
								{
									"914f91a5-09e6-d1f8-a1e9-38c741d0cc01",
									true,
								},
							},
							name = "Adds triple Hatch wait for Twister",
							uuid = "89893ce1-f53e-3c07-827e-5b48f147a099",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "914f91a5-09e6-d1f8-a1e9-38c741d0cc01",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 926.5,
				name = "Adds triple Hatch wait for Twister",
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "35b899ef-c4a1-53af-bbed-2a525ac8c683",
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
							actionLua = "TensorCore.addAlertText(4500,\"Step into Neurolink\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then TensorCore.sendTTS(\"Step into Neurolink\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 2,
							alertText = "Step into Neurolink",
							conditions = 
							{
								
								{
									"626006ba-1748-f199-8dc4-2e15642573cb",
									true,
								},
							},
							uuid = "72a9f84b-dc24-8ae5-b729-4fd9e94674ee",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.ucobMultiHatch182\nlocal p=TensorCore.mGetPlayer()\nif s and p then s.entryAlerts=s.entryAlerts or {};s.entryAlerts[p.id]=true end\nself.used=true",
							conditions = 
							{
								
								{
									"626006ba-1748-f199-8dc4-2e15642573cb",
									true,
								},
							},
							name = "Personal alert used",
							uuid = "aa08bdf2-e229-50b4-bf55-3368944412fd",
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
							conditionLua = "local R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then return false end\nlocal s=data.ucobMultiHatch182\nif not s or s.entryAlerts and s.entryAlerts[p.id] then return false end\nif Now()-s.started>25000 then return false end\nlocal a=s.assignments and s.assignments[p.id]\nif not a then return false end\nreturn a.target==p.id and a.phase==0 and (a.linkIndex~=2 or s.ready)",
							dequeueIfLuaFalse = true,
							name = "Your soak ready",
							uuid = "626006ba-1748-f199-8dc4-2e15642573cb",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				loop = true,
				mechanicTime = 926.5,
				name = "[NAUR] P4 Hatch - Personal Neurolink Entry",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 182,
				timerEndOffset = 14,
				timerStartOffset = -20,
				uuid = "d389699a-19bc-c665-9594-faf8f9ed81a2",
				version = 2,
			},
		},
	},
	[183] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "ba50188a-9f7d-38e6-9659-757e2c6c8330",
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
							actionLua = "data.ucobAddsTwister183={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"3ea09589-3796-be8e-a429-14ac328bd9da",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "4ddc968d-af0c-66c3-b8c0-8461d3ae4623",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "3ea09589-3796-be8e-a429-14ac328bd9da",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 930.7,
				name = "[NAUR] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 183,
				timerStartOffset = -5,
				uuid = "f96fba9d-0041-bfc5-8624-68336fc9c96d",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister183\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch182\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\n-- NAUR adds spreads, new north between the 1 and 3 Neurolinks: tanks far north, M1/M2 toward links 1/3,\n-- H1 east, H2 west, R1 far left, R2 far right (wtfdig NAUR text).\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=Now(),one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\nlocal spot={T1={-15,16},T2={15,16},H1={90,13},H2={-90,13},R1={-140,16},R2={140,16}}\nlocal a,r\nif slot==\"M1\" then a,r=c.one,12 elseif slot==\"M2\" then a,r=c.three,12 else a,r=c.north+math.rad(spot[slot][1]),spot[slot][2] end\nlocal dest={x=math.sin(a)*r,y=0,z=-math.cos(a)*r}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "6fa83164-5d21-9dde-8703-0ee627e28597",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 930.7,
				name = "[NAUR] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 183,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "bb928723-b265-002a-ae98-ff3404dfcc8a",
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
							actionLua = "data.ucobAddsTwister183=nil\nself.used=true",
							conditions = 
							{
								
								{
									"8d4eddd3-ad9b-9d2e-8b74-c4db101b8577",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "0b855606-bc0c-ac8a-818b-cee4c327cee3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "8d4eddd3-ad9b-9d2e-8b74-c4db101b8577",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 930.7,
				name = "[NAUR] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 183,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "5eea61e9-23cc-faf9-b1dd-43bb01750733",
				version = 2,
			},
		},
	},
	[184] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "8a50eba1-dfeb-456d-b8cf-526fb4a62331",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "9457149c-9567-4b7a-a93f-6a6a6a60fda6",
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
							actionLua = "local t=eventArgs.line.line\nlocal seq=nil\nlocal north=false\nif t:find(\"From hallowed moon I descend, upon burning earth to tread\",1,true) then seq={9916,9918,9917};north=true\nelseif t:find(\"Unbending iron, take fire and descend\",1,true) then seq={9915,9917,9918}\nelseif t:find(\"Unbending iron, descend with fiery edge\",1,true) then seq={9915,9918,9917}\nelseif t:find(\"From hallowed moon I bare iron, in my descent to wield\",1,true) then seq={9916,9915,9918};north=true end\n-- A repeated quote line must not restart a sequence already in progress.\nlocal cur=data.ucobAddsQuote184\nif seq and not (cur and Now()<cur.expires and cur.seq[1]==seq[1] and cur.seq[2]==seq[2] and cur.seq[3]==seq[3]) then\n data.ucobAddsQuote184={seq=seq,step=1,north=north,expires=Now()+16000}\nend\nself.used=true",
							name = "Adds Nael Quote - Sequence capture",
							uuid = "889c64d4-ff2b-0761-b3e0-bf65570f503c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 7,
				loop = true,
				mechanicTime = 934.7,
				name = "[NAUR] Adds Nael Quote - Sequence capture",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 14,
				timerStartOffset = -3,
				uuid = "0d716a8e-2680-ceaa-aadc-f3fc8851283f",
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
							actionLua = "local s=data.ucobAddsQuote184\nif s and s.seq[s.step]==eventArgs.spellID then\n s.step=s.step+1\n if s.seq[s.step]==9918 then\n  local p=TensorCore.mGetPlayer()\n  if p then\n   AnyoneCore.addWorldTextCountdown(3100,setmetatable({entityID=p.id},{__index=function(t,k)\n    local e=TensorCore.mGetEntity(t.entityID)\n    if not e then return 0 end\n    if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end\n   end}),0xFFFFFFFF,true,1.2)\n  end\n end\n if s.step>#s.seq then data.ucobAddsQuote184=nil end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"63968660-c2dd-935a-8f12-ed1383ea519a",
									true,
								},
							},
							name = "Adds Nael Quote - Advance on hit",
							uuid = "17a56d71-8f09-3e6b-8412-5adbf4750969",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9915,
								9916,
								9917,
								9918,
							},
							uuid = "63968660-c2dd-935a-8f12-ed1383ea519a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 934.7,
				name = "[NAUR] Adds Nael Quote - Advance on hit",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "c02555ea-6385-0311-88ec-4733aa24b4ca",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote184\nif not s or Now()>=s.expires or s.seq[s.step]~=9917 then self.used=true return end\n-- Raidplan: quote stacks are always in the center of the arena.\nlocal dest={x=0,y=0,z=0}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Adds Thermionic Beam - Quote stack",
							uuid = "f975fe42-5ae8-206c-9b66-137e0ac119b0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 934.7,
				name = "[NAUR] Adds Thermionic Beam - Quote stack",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "831a13de-04cf-fa9f-93a8-a8a9d60b1fcc",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsQuote184\nif not s or Now()>=s.expires then self.used=true return end\nlocal next=s.seq[s.step]\nif next~=9918 and next~=9915 and next~=9916 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\n-- NAUR adds spreads, new north between the 1 and 3 Neurolinks: tanks far north, M1/M2 toward links 1/3,\n-- H1 east, H2 west, R1 far left, R2 far right (wtfdig NAUR text).\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n -- Only cache once both Neurolinks are loaded; otherwise use defaults this frame and retry next frame.\n c={t=(one and three) and Now() or 0,one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\n-- Raidplan: healers L2 west / R2 east, caster left of the far Neurolink (L4), phys ranged right (R4).\nlocal spot={T1={-15,16},T2={15,16},H1={-90,13},H2={90,13},R1={140,16},R2={-140,16}}\nlocal a,r\nif slot==\"M1\" then a,r=c.one,12 elseif slot==\"M2\" then a,r=c.three,12 else a,r=c.north+math.rad(spot[slot][1]),spot[slot][2] end\nlocal dest={x=math.sin(a)*r,y=0,z=-math.cos(a)*r}\nif next~=9918 then\n local n=nil\n local cache=data.naurAddsQuote2612 or {}\n data.naurAddsQuote2612=cache\n local ent=cache.id and TensorCore.mGetEntity(cache.id)\n if ent and ent.contentid~=2612 then ent=nil;cache.id=nil end\n if not ent and Now()>=(cache.nextScan or 0) then\n  cache.nextScan=Now()+250\n  for _,e in pairs(EntityList(\"\")) do if e.contentid==2612 then cache.id=e.id;ent=e;break end end\n end\n if ent then n=ent.pos end\n if not n then self.used=true return end\n local dx,dz=dest.x-n.x,dest.z-n.z;local length=math.sqrt(dx*dx+dz*dz)\n if next==9916 then\n  local r=math.sqrt(n.x*n.x+n.z*n.z)\n  if r<1 then self.used=true return end\n  dest={x=n.x-n.x/r*2,y=n.y,z=n.z-n.z/r*2}\n elseif length<10 then\n  if length<0.1 then self.used=true return end\n  dest={x=n.x+dx/length*10,y=n.y,z=n.z+dz/length*10}\n end\nend\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Adds Quote - Quickmarch Spread and In/Out",
							uuid = "32054e3f-e379-a0d1-b97d-05f92d0420f7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 934.7,
				name = "[NAUR] P4 Adds Quote - Quickmarch Spread and In/Out",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 16,
				timerStartOffset = -3,
				uuid = "c7c9d6a8-a68b-b5aa-adcf-137b638a2247",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "6f1f2d33-0679-2e18-bfd1-ffbc45a51ad9",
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
									"192a2957-502e-e61b-b8fb-23686736f1ff",
									true,
								},
								
								{
									"7ee153c2-9d5d-6edb-a328-456fbc5439bd",
									false,
								},
								
								{
									"2f60e824-219b-6e20-ac71-7333c1306b8a",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "5d07ace1-a2cf-6b4d-92af-62e284a22a5f",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "192a2957-502e-e61b-b8fb-23686736f1ff",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "7ee153c2-9d5d-6edb-a328-456fbc5439bd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "2f60e824-219b-6e20-ac71-7333c1306b8a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "4d70da7a-bc7b-e9cd-8d8c-c27eb8b8da0e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 934.7,
				name = "[NAUR] DPS Mit - P4 Adds Quote 2 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = -1,
				timerStartOffset = -6,
				uuid = "19bc5193-d2fd-4017-9d20-990294c7f4d9",
				version = 2,
			},
		},
	},
	[185] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "9fe18642-d200-f630-a29a-eb5d52a55782",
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
							actionLua = "data.ucobAddsTwister185={expires=Now()+eventArgs.channelTimeMax*1000+300}\nself.used=true",
							conditions = 
							{
								
								{
									"bb2369f4-1dc2-3a9f-9a13-deefe50768ab",
									true,
								},
							},
							name = "P4 Twister - Capture",
							uuid = "d6b8f79d-6a02-ff82-8781-6c09a930b6fa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "bb2369f4-1dc2-3a9f-9a13-deefe50768ab",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 947.9,
				name = "[NAUR] P4 Twister - Capture",
				timeRange = true,
				timelineIndex = 185,
				timerStartOffset = -5,
				uuid = "6a7cffff-f64c-f4fe-815b-aa6f46311f18",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nlocal p=TensorCore.mGetPlayer()\nif not R or not R.current() or not R.isReady() or not p then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAddsTwister185\nif not s or Now()>=s.expires then self.used=true return end\nlocal hatch=data.ucobMultiHatch182\nlocal pair=hatch and hatch.assignments and hatch.assignments[p.id]\n-- Active Hatch recipients retain their existing Neurolink guidance.\nif pair and pair.phase==0 then self.used=true return end\nlocal rank={T1=0,H1=1,M1=2,R1=3,T2=0,H2=1,M2=2,R2=3}\nif rank[slot]==nil then self.used=true return end\nlocal left=slot==\"T1\" or slot==\"H1\" or slot==\"M1\" or slot==\"R1\"\n-- NAUR adds spreads, new north between the 1 and 3 Neurolinks: tanks far north, M1/M2 toward links 1/3,\n-- H1 east, H2 west, R1 far left, R2 far right (wtfdig NAUR text).\nlocal c=data.naurAddsNorth\nif not c or Now()-c.t>30000 then\n local one,three=nil,nil\n for _,e in pairs(EntityList(\"\")) do\n  if e.contentid==2001151 then\n   local la=math.atan2(e.pos.x,-e.pos.z)\n   if math.abs(la)<math.rad(30) then one=la elseif la>0 then three=la end\n  end\n end\n c={t=Now(),one=one or 0,three=three or math.rad(122)}\n c.north=(c.one+c.three)/2\n data.naurAddsNorth=c\nend\nlocal spot={T1={-15,16},T2={15,16},H1={90,13},H2={-90,13},R1={-140,16},R2={140,16}}\nlocal a,r\nif slot==\"M1\" then a,r=c.one,12 elseif slot==\"M2\" then a,r=c.three,12 else a,r=c.north+math.rad(spot[slot][1]),spot[slot][2] end\nlocal dest={x=math.sin(a)*r,y=0,z=-math.cos(a)*r}\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P4 Twister - Quickmarch Direction",
							uuid = "610602c8-e40c-7ef5-96fe-54575218f064",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 947.9,
				name = "[NAUR] P4 Twister - Quickmarch Direction",
				timeRange = true,
				timelineIndex = 185,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "35b89789-d33a-d277-b64a-c32039f52f2f",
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
							actionLua = "data.ucobAddsTwister185=nil\nself.used=true",
							conditions = 
							{
								
								{
									"e58aecab-98d0-83ea-a459-c6a1cae65252",
									true,
								},
							},
							name = "P4 Twister - Hit Cleanup",
							uuid = "f1657030-55cb-85f8-993e-0f64603aec15",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9898,
							},
							uuid = "e58aecab-98d0-83ea-a459-c6a1cae65252",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 947.9,
				name = "[NAUR] P4 Twister - Hit Cleanup",
				timeRange = true,
				timelineIndex = 185,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "19746a2d-d07a-47ee-ac21-674c69e8db2e",
				version = 2,
			},
		},
	},
	[188] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "0c35f6db-95bf-cb02-85aa-cbe3c8ef8cd6",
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
									"86e71942-c369-47aa-99a8-5d0bbc1ee8cc",
									true,
								},
								
								{
									"0238005c-ced0-eb24-b38e-d191ace0f3ee",
									true,
								},
								
								{
									"03d3def1-9dba-8e79-bd07-4cd063aac9d3",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "ad8cf46f-4f41-fc87-be2e-9468b283c8be",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "86e71942-c369-47aa-99a8-5d0bbc1ee8cc",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "0238005c-ced0-eb24-b38e-d191ace0f3ee",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "03d3def1-9dba-8e79-bd07-4cd063aac9d3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "e2acca3d-7a7c-028f-be50-cb1ef0feca4e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 973,
				name = "[NAUR] DPS Mit - P4 Adds Megaflare 2 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 188,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "13956fb2-cdb3-bc5e-b451-f92145bff17d",
				version = 2,
			},
		},
	},
	[189] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "8430e68a-63a6-573e-0b23-63a02fe0a49a",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[193] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "1cdc3829-d39c-b37d-cfcb-30936b50d9f9",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[194] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "da2b0668-a498-ff64-9acd-001649074078",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "rDPS Mitigate",
				uuid = "4478e4f2-3e5f-8929-8a3d-69404dc67a8a",
				version = 2,
			},
			inheritedObjectUUID = "91f0cb03-e036-03c6-ae24-7986b1f72530",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "be280ce0-2996-5f9e-81b2-3a1fb9916fe8",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"62028f64-0742-3788-97c6-8beb87030335",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "41399b92-1dfd-3b4a-9c3a-53c116925406",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"62028f64-0742-3788-97c6-8beb87030335",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "c7a0719e-993d-eddd-ad2b-4ad884fda450",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"62028f64-0742-3788-97c6-8beb87030335",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "62028f64-0742-3788-97c6-8beb87030335",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "417816bb-03f9-60df-8391-b570b092cf1c",
				version = 2,
			},
			inheritedObjectUUID = "8f88ff07-fc8f-2bae-8ae9-05dbf1f9b021",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "cf630c72-ddac-1545-b061-5a5406834379",
								version = 2.1,
							},
							inheritedObjectUUID = "5be46102-80ab-d7de-9292-a61095dfeb6d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"fded4d97-8591-6277-bc55-451d585b7215",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"f0d0fd69-f5a1-3768-b14b-d774f9571cb2",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"fded4d97-8591-6277-bc55-451d585b7215",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "f0d0fd69-f5a1-3768-b14b-d774f9571cb2",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "343b4a86-64a1-e69d-9618-f764586b1f72",
				version = 2,
			},
			inheritedObjectUUID = "52d3c079-dedc-8309-8eed-1247e26c39cf",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "18f01fe8-426f-cb90-9793-99e5a8bc24e6",
								version = 2.1,
							},
							inheritedObjectUUID = "5be46102-80ab-d7de-9292-a61095dfeb6d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"e9e97386-9e39-9543-84ab-4ba153cff795",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "e9e97386-9e39-9543-84ab-4ba153cff795",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "b2dc58e0-3592-4471-9883-a39e33cfc831",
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
							actionLua = "data.ucobAfah194={target=eventArgs.targetID,boss=eventArgs.entityID,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"c3f6acbd-1820-ad4e-bfc6-dce5736c8ff0",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "0a79dbdb-2fdc-c8a0-a019-a92b331f675f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "c3f6acbd-1820-ad4e-bfc6-dce5736c8ff0",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1251.1,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 194,
				timerStartOffset = -8,
				uuid = "303fa719-e1df-520e-a07d-0cf559379292",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah194\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.boss)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden dps Morn Afah personal stack arrow",
							uuid = "11d9c061-6107-5869-a1a0-b3628b506a75",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1251.1,
				name = "[NAUR] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 194,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "e1b2d8cd-b685-35a6-9e74-aac71a0e1a3f",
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
							actionLua = "data.ucobAfah194=nil\nself.used=true",
							conditions = 
							{
								
								{
									"ebbbfa0f-260d-bd2b-ba7b-a145b1a80343",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "b68242a8-6af6-93db-9345-f96196b9bb26",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "ebbbfa0f-260d-bd2b-ba7b-a145b1a80343",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1251.1,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 194,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "8ba84e48-e8ba-44dc-8477-37d8208043f7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "5738340c-6acb-fcb8-8231-1fa550f282c0",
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
									"e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
									true,
								},
								
								{
									"ee995b2f-d7b9-fe79-b490-9244fc43322b",
									true,
								},
								
								{
									"43d0dd75-176c-0667-afb1-44d9a5f34bd3",
									true,
								},
								
								{
									"e3ee3bfc-cf99-2c7c-9e7f-b61dcce8f4be",
									true,
								},
								
								{
									"4feb1a6e-d5c7-da3f-9a8c-2bec4f181fca",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "d9d3f1a6-1ffc-b73e-b5e0-eb893d1e735b",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
									true,
								},
								
								{
									"ee995b2f-d7b9-fe79-b490-9244fc43322b",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "0d97d0da-2593-b68f-898d-282a96f3e32c",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
									true,
								},
								
								{
									"ee995b2f-d7b9-fe79-b490-9244fc43322b",
									true,
								},
								
								{
									"43d0dd75-176c-0667-afb1-44d9a5f34bd3",
									true,
								},
								
								{
									"e3ee3bfc-cf99-2c7c-9e7f-b61dcce8f4be",
									true,
								},
								
								{
									"4feb1a6e-d5c7-da3f-9a8c-2bec4f181fca",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "0f34d242-7c23-9c88-92e4-fab5d92568a2",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
									true,
								},
								
								{
									"ee995b2f-d7b9-fe79-b490-9244fc43322b",
									true,
								},
								
								{
									"43d0dd75-176c-0667-afb1-44d9a5f34bd3",
									true,
								},
								
								{
									"e3ee3bfc-cf99-2c7c-9e7f-b61dcce8f4be",
									true,
								},
								
								{
									"4feb1a6e-d5c7-da3f-9a8c-2bec4f181fca",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "af38641e-5837-27e5-935f-45482ad7ce11",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_NaturesMinne",
							uuid = "c81f49ce-98a3-2474-9728-460c82098387",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Mantra",
							uuid = "1abaf1f5-e220-3931-8c3e-600fb964b6c7",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "e624ef8f-ae5f-78a4-8396-ac77a9c3d813",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "ee995b2f-d7b9-fe79-b490-9244fc43322b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "43d0dd75-176c-0667-afb1-44d9a5f34bd3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "e3ee3bfc-cf99-2c7c-9e7f-b61dcce8f4be",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "4feb1a6e-d5c7-da3f-9a8c-2bec4f181fca",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1251.1,
				name = "[NAUR] DPS Mit - P5 Morn Afah 1",
				timeRange = true,
				timelineIndex = 194,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "8eabfc10-4e93-7e27-92f8-121daa6a39a7",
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
									"19932397-af96-242d-91bf-2cc3bcac99ef",
									true,
								},
								
								{
									"2da142ff-af40-5978-a0fd-f4b799082b90",
									true,
								},
								
								{
									"ce8de42c-7688-67fb-9aba-ff92eb153030",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "58fb3090-1282-fc29-b226-b2450f652de7",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"19932397-af96-242d-91bf-2cc3bcac99ef",
									true,
								},
								
								{
									"2da142ff-af40-5978-a0fd-f4b799082b90",
									true,
								},
								
								{
									"ec493ec4-0fba-ec7b-b9a3-6a4772842f0a",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "7febda2a-2207-850b-9551-811b31b34386",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "19932397-af96-242d-91bf-2cc3bcac99ef",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "2da142ff-af40-5978-a0fd-f4b799082b90",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "ce8de42c-7688-67fb-9aba-ff92eb153030",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "ec493ec4-0fba-ec7b-b9a3-6a4772842f0a",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1251.1,
				name = "[NAUR] DPS Mit - P5 Morn Afah 1 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 194,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "4081c32c-6bab-7e1a-8b89-a9f92ab97998",
				version = 2,
			},
		},
	},
	[195] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "777abdc7-f54a-84c3-9206-3038b1dd0a0c",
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
							actionLua = "data.ucobMorn195={target=eventArgs.targetID,boss=eventArgs.entityID,started=Now(),hits=0}\nself.used=true",
							conditions = 
							{
								
								{
									"23c21a82-2006-50dc-aaca-5001fa89a89f",
									true,
								},
							},
							name = "Golden shared Akh Morn capture",
							uuid = "3cf77f06-ad8e-e482-81ea-da44ad20f4b1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "23c21a82-2006-50dc-aaca-5001fa89a89f",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1257.5,
				name = "Golden shared Akh Morn capture",
				timeRange = true,
				timelineIndex = 195,
				timerStartOffset = -5,
				uuid = "586386c9-de9b-c1fc-ad92-22c787061e7d",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"T1\" and slot~=\"T2\" then self.used=true return end\nlocal s=data.ucobMorn195\nif not s or Now()-s.started>14000 then self.used=true return end\n-- NAUR: take it where the boss already faces (same 9y as NAUR's spot, along the boss heading).\nlocal b=s.boss and TensorCore.mGetEntity(s.boss)\nlocal dest=b and {x=b.pos.x+math.sin(b.pos.h)*9,y=b.pos.y,z=b.pos.z+math.cos(b.pos.h)*9} or {x=0,y=0,z=-9}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden shared Akh Morn tank arrow",
							uuid = "97872b1a-b966-3113-82d6-4a8aa2034ea3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1257.5,
				name = "[NAUR] P5 Shared Akh Morn - Tank Arrow",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 8,
				timerStartOffset = -3,
				uuid = "98e5ac9e-1c45-5453-9224-d5d17f0b4ff0",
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
							actionLua = "local s=data.ucobMorn195\nif s then s.hits=s.hits+1 if s.hits>=3 then data.ucobMorn195=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"611a3dd3-1b7b-d689-a440-dc7aa5511a51",
									true,
								},
							},
							name = "Golden shared Akh Morn final hit cleanup",
							uuid = "5a2cac0b-f0d8-ce6c-88e3-ee379ee38da1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "611a3dd3-1b7b-d689-a440-dc7aa5511a51",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1257.5,
				name = "Golden shared Akh Morn final hit cleanup",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "b16425f6-c560-8fed-8fbe-aaa8b7088f1d",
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
							actionLua = "data.ucobGoldenAkhDanger195={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"36e31511-4a5d-2f4f-94fe-41055cdd1056",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "fbff14e8-7683-003f-9080-71308927f4b7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "36e31511-4a5d-2f4f-94fe-41055cdd1056",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1257.5,
				name = "[NAUR] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 195,
				timerStartOffset = -6,
				uuid = "04a2f2d0-b08a-295e-a803-3dee41acbe83",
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
							actionLua = "local s=data.ucobGoldenAkhDanger195\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "164716b9-ca92-0143-8c1f-02583eee5032",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1257.5,
				name = "[NAUR] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "a9ead667-c610-c40b-8c27-4422e9b18cb2",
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
							actionLua = "local s=data.ucobGoldenAkhDanger195\nif s then s.hits=s.hits+1;if s.hits>=3 then data.ucobGoldenAkhDanger195=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"a6cd269f-0873-62f9-83e0-081e8f94f62c",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "f5b6d32c-c5b6-f8bd-b73a-cb80afbc44a6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "a6cd269f-0873-62f9-83e0-081e8f94f62c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1257.5,
				name = "[NAUR] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 195,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "8977de63-72d9-07cb-b7f1-29dbe016097d",
				version = 2,
			},
		},
	},
	[196] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Draws",
				uuid = "8b7bcc2a-1d39-4698-902f-200251a2307b",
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
							actionLua = "data.ucobNAURExaflares={lines={}}\nself.used=true",
							conditions = 
							{
								
								{
									"257d4417-ac9e-8a60-b1b3-2bc6089efbeb",
									true,
								},
							},
							name = "Native Wave Reset",
							uuid = "0884530c-aff8-0974-9afc-e55c5b7a84b4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9967,
							},
							uuid = "257d4417-ac9e-8a60-b1b3-2bc6089efbeb",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 1270,
				name = "[NAUR] P5 Exaflares - Native Wave Reset",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "7249c458-4685-39bd-b39d-874b32532a0f",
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
							actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif e then\n local s=data.ucobNAURExaflares\n if not s then s={lines={}} data.ucobNAURExaflares=s end\n if not s.clipChannel then s.clipChannel=Argus2.getNextUnusedChannel(true) end\n local now=Now()\n -- Recorded 3.7s channel plus approximately 0.3s effect delay.\n local lead=eventArgs.channelTimeMax*1000+300\n s.lines[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z,dx=math.sin(e.pos.h)*8,dz=math.cos(e.pos.h)*8,nextAt=now+lead,expires=now+20000}\nlocal st=_G.NAUR_UCOB_SettingsStore\nif st and st.values.NAUR_UCOB_GoldenExaflares==\"Safe area\" then self.used=true return end -- \"Safe area render\" draws instead\n local flags=Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n local drawer=TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2,s.clipChannel,flags)\n drawer.gradientDistance=1.5\n drawer.gradientIntensity=2\n drawer.gradientMinOpacity=0.15\n local dx,dz=math.sin(e.pos.h)*8,math.cos(e.pos.h)*8\n -- Match Lj's timed-circle appearance with UCOB's observed 8-yalm / 1.5s movement.\n for step=0,2 do\n  local x,z=e.pos.x+dx*step,e.pos.z+dz*step\n  if x*x+z*z<=27*27 then\n   local timeout=lead+1500*step\n   drawer:addTimedCircle3D(timeout,x,e.pos.y,z,6,0,0,0,false,false,flags)\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9802f05f-6b7a-5765-b880-36153eafb619",
									true,
								},
							},
							name = "Lj style rolling three circles",
							uuid = "7c7ef08f-6ae4-50e8-9a4c-e3a8ba506321",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9968,
							},
							uuid = "9802f05f-6b7a-5765-b880-36153eafb619",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Draws",
				eventType = 3,
				loop = true,
				mechanicTime = 1270,
				name = "[NAUR] P5 Exaflares - Lj Style Three Blast Preview",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "4fabd904-c2cd-f62c-b752-4b6ff98ea8f8",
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
							actionLua = "local s=data.ucobNAURExaflares\nlocal q=s and s.lines[eventArgs.entityID]\nif q then\n q.x=q.x+q.dx q.z=q.z+q.dz\n q.nextAt=Now()+1500\n -- No more circles can touch the 21-yalm arena once this line exits.\n if q.x*q.x+q.z*q.z>27*27 then\n  s.lines[eventArgs.entityID]=nil\n else\n  -- Reveal only the new third blast after this line's leading blast resolves.\n  local x,z=q.x+q.dx*2,q.z+q.dz*2\n  if x*x+z*z<=27*27 then\nlocal st=_G.NAUR_UCOB_SettingsStore\nif st and st.values.NAUR_UCOB_GoldenExaflares==\"Safe area\" then self.used=true return end -- \"Safe area render\" draws instead\n local flags=Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n local drawer=TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2,s.clipChannel,flags)\n drawer.gradientDistance=1.5\n drawer.gradientIntensity=2\n drawer.gradientMinOpacity=0.15\n\n   local timeout=4500\n   drawer:addTimedCircle3D(timeout,x,q.y,z,6,0,0,0,false,false,flags)\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"d2beb6a6-dc7a-b6ac-abe9-21b2f8595c46",
									true,
								},
							},
							name = "Native Blast Advance and Cleanup",
							uuid = "005ea072-74e9-2032-9356-3b75e3512d55",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9968,
								9969,
							},
							uuid = "d2beb6a6-dc7a-b6ac-abe9-21b2f8595c46",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Draws",
				eventType = 2,
				loop = true,
				mechanicTime = 1270,
				name = "[NAUR] P5 Exaflares - Native Blast Advance and Cleanup",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "2ab0328e-0499-b626-9736-d1c4c13dda33",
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
							actionLua = "local s=data.ucobNAURExaflares\nif not s then self.used=true return end\nlocal now=Now()\nif not s.colors then\n s.colors={outline=GUI:ColorConvertFloat4ToU32(1,0.25,0.05,0.9),base=GUI:ColorConvertFloat4ToU32(1,0.25,0.05,0.07),fill=GUI:ColorConvertFloat4ToU32(1,0.25,0.05,0.4)}\nend\nlocal flags=Argus2.RenderFlags.FLAG_WARP_TERRAIN\nfor id,q in pairs(s.lines) do\n if now>=q.expires or now>q.nextAt+500 then\n  s.lines[id]=nil\n else\n  for j=0,2 do\n   local x,z=q.x+j*q.dx,q.z+j*q.dz\n   local due=q.nextAt+j*1500\n   local remaining=due-now\n   if remaining<=4000 and x*x+z*z<=27*27 then\n    Argus.addCircleFilled(x,q.y,z,6,50,s.colors.base,s.colors.outline,1.5,0,1,0,false,flags)\n    local progress=math.max(0,math.min(1,1-remaining/4000))\n    if progress>0 then\n     Argus.addCircleFilled(x,q.y,z,6*math.sqrt(progress),50,s.colors.fill,nil,0,0,1,0,false,flags)\n    end\n   end\n  end\n end\nend\nself.used=true",
							name = "Early Circles with Progressive Fill",
							uuid = "81eda5e7-707e-559d-b871-02d8dd4d2d4c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Draws",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 1270,
				name = "[NAUR] P5 Exaflares - Early Circles with Progressive Fill",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "8c5b6981-fee6-6003-9b5f-be36dcc9ce7b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "76710157-7d5b-ab6b-99fc-bf62427b6477",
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
							actionLua = "local s=data.ucobNAURExaflares\nif s and s.clipChannel then\n local now=Now()\n local active=false\n for _,q in pairs(s.lines) do\n  if now<q.expires and now<q.nextAt+500 then active=true break end\n end\n if active then\n  -- UCOB's playable radius is 21y. Only the exterior is invisible-blocked.\n  local flags=Argus2.RenderFlags.FLAG_OCCLUDE\n  local mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,s.clipChannel,flags)\n  mask:addDonut(0,0,0,21,60,false,flags)\n end\nend\nself.used=true",
							name = "P5 Exaflares - Arena Edge Occluder",
							uuid = "7ffe25ae-547a-bdbd-a980-9958cfce1b58",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1270,
				name = "[NAUR] P5 Exaflares - Arena Edge Occluder",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "98466503-6775-1cf3-8eb5-1756bdd9b7a9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Testing",
				uuid = "3a84c2b7-8faf-7045-bbf8-451e321a4661",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Ports",
				uuid = "128ca60f-b90b-a1c9-8b07-68f743546874",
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
							actionLua = "local state=data.ucobNAURExaflares\nif not state or not next(state.lines) then return end\n-- Adapted from LPDU: our lane state and NAUR settings; draws only in \"Safe area\" mode (our timed circles cover the other).\nlocal store=_G.NAUR_UCOB_SettingsStore\nlocal subtractive=store and store.values.NAUR_UCOB_GoldenExaflares==\"Safe area\"\nif not subtractive then return end\nlocal now=Now()\n-- Both modes carve out each lane's next three blasts (the pending one plus two ahead).\nlocal lastStep=2\n-- A lane whose blast event is late keeps moving on its own timer (one step per 1.55 s) instead of vanishing, so the draw never goes blank while a lane is still live.\nlocal function lateSteps(line)\n local late=now-line.nextAt-300\n if late<=0 then return 0 end\n return math.floor(late/1550)+1\nend\nlocal hasBlast=false\nfor _,line in pairs(state.lines) do\n if now<line.expires then\n  local first=lateSteps(line)\n  for step=first,first+lastStep do\n   local x,z=line.x+line.dx*step,line.z+line.dz*step\n   if x*x+z*z<=27*27 then\n    hasBlast=true\n    break\n   end\n  end\n end\nend\nif not hasBlast then return end\nlocal flags=Argus2.RenderFlags\nlocal channel=Argus2.getNextUnusedChannel(true)\nif not channel or channel==0 then return end\nlocal baseFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUSION_BASE\nlocal maskFlags=flags.FLAG_WARP_TERRAIN+flags.FLAG_OCCLUDE\nlocal mask=TensorCore.getStaticDrawer(0xFFFFFFFF,0,channel,maskFlags)\nlocal preview\nif subtractive then\n local safe=TensorCore.getStaticDrawer(0x5000FF00,1,channel,baseFlags)\n safe:addCircle(0,0,0,21,false,baseFlags)\nelse\n preview=TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2,channel,baseFlags)\n preview.gradientDistance=1.5\n preview.gradientIntensity=2\n preview.gradientMinOpacity=0.15\n mask:addDonut(0,0,0,21,60,false,maskFlags)\nend\nfor _,line in pairs(state.lines) do\n if now<line.expires then\n  local first=lateSteps(line)\n  for step=first,first+lastStep do\n   local x,z=line.x+line.dx*step,line.z+line.dz*step\n   if x*x+z*z<=27*27 then\n    if subtractive then\n     mask:addCircle(x,line.y,z,6,false,maskFlags)\n    else\n     preview:addCircle3D(x,line.y,z,6,0,0,false,baseFlags)\n    end\n   end\n  end\n end\nend\nself.used=true",
							name = "P5 Exaflares - Arena Edge Occluder",
							uuid = "793c85de-1a36-290f-bd77-a8d088eb19ed",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "LPDU Ports",
				eventType = 12,
				loop = true,
				mechanicTime = 1270,
				name = "[NAUR] P5 Exaflares - Safe area render",
				timeRange = true,
				timelineIndex = 196,
				timerEndOffset = 175,
				timerStartOffset = -10,
				uuid = "385a55b1-fb56-8c10-a2a6-fda901f3a8e9",
				version = 2,
			},
		},
	},
	[197] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "977de805-b0e5-70b4-9805-972c5372ac6b",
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
							actionLua = "data.ucobGoldenAkhDanger197={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"252588e2-1ea4-f016-a101-eaaee1ecd653",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "755a567e-f1cb-760a-845f-b7cb343a8b55",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "252588e2-1ea4-f016-a101-eaaee1ecd653",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1289.3,
				name = "[NAUR] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 197,
				timerStartOffset = -6,
				uuid = "f67bb3c3-c842-952e-bcb8-4f3364540348",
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
							actionLua = "local s=data.ucobGoldenAkhDanger197\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "2e8d4f85-7689-d79f-9d6b-48f17e560b21",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1289.3,
				name = "[NAUR] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 197,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "727f31da-b594-12b4-a9cf-61a3de28bda0",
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
							actionLua = "local s=data.ucobGoldenAkhDanger197\nif s then s.hits=s.hits+1;if s.hits>=4 then data.ucobGoldenAkhDanger197=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"28ea2445-1dbf-5d8b-bc27-66f18f6aae4d",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "3c804977-e4a5-5e3b-a14e-b8a1b8350258",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "28ea2445-1dbf-5d8b-bc27-66f18f6aae4d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1289.3,
				name = "[NAUR] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 197,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "8c230662-28e2-60ef-a00a-79e79b03b317",
				version = 2,
			},
		},
	},
	[198] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "e9a411bc-6a41-9c40-55ad-b7a2114b3a4c",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "rDPS Mitigate",
				uuid = "18c65116-7b45-9cac-9ae3-66df06b6fc7d",
				version = 2,
			},
			inheritedObjectUUID = "38e54c44-f99f-f927-9f41-4e3c9fff6bca",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "cf3d4df4-893e-3e32-80ad-4be7f9c3e53a",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"d5f8f2ef-45ed-0c38-9046-6e4890551821",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "b8ab9663-919e-c40d-aba6-c4aa4c445197",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"d5f8f2ef-45ed-0c38-9046-6e4890551821",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "017d8e33-0287-c410-a38a-1aca0e49f1e1",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"d5f8f2ef-45ed-0c38-9046-6e4890551821",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "d5f8f2ef-45ed-0c38-9046-6e4890551821",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "56f98f91-9414-112f-bc27-690d8ea2c8eb",
				version = 2,
			},
			inheritedObjectUUID = "0bfd6a6e-8c2c-d214-bd49-c4bfd35e464e",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "31073e42-f035-316f-b99b-9956475ca498",
								version = 2.1,
							},
							inheritedObjectUUID = "d30c6859-1a04-3549-b4b2-a4155457e3b1",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"66236068-0ec1-308b-a736-27aa9fe9395e",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"053c4618-7a5b-75d4-942e-0a7fe2c298f4",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cd0f39c0-bce6-8707-abb2-04647b4b9615",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"5f19fcd3-b095-db83-bc40-d5b019532624",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"66236068-0ec1-308b-a736-27aa9fe9395e",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"053c4618-7a5b-75d4-942e-0a7fe2c298f4",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"cd0f39c0-bce6-8707-abb2-04647b4b9615",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "5f19fcd3-b095-db83-bc40-d5b019532624",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "857867fa-75a5-9f49-85ba-eca40df100e0",
				version = 2,
			},
			inheritedObjectUUID = "14c2fd33-6086-1b91-9f5b-22d35788a4d4",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "d79693e7-1d04-f0d9-a436-6b95ad530f9c",
								version = 2.1,
							},
							inheritedObjectUUID = "5be46102-80ab-d7de-9292-a61095dfeb6d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"e288d781-586f-870d-8856-ab6f361561a6",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "e288d781-586f-870d-8856-ab6f361561a6",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "8efcc061-900e-30e1-9f76-48a007dc6d53",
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
							actionLua = "data.ucobAfah198={target=eventArgs.targetID,boss=eventArgs.entityID,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"2b65931a-9c84-92d3-8f11-2bc4648c195d",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "ce95297c-b719-86dd-9ffb-8353354a3c45",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "2b65931a-9c84-92d3-8f11-2bc4648c195d",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1306.9,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 198,
				timerStartOffset = -8,
				uuid = "d64b4085-3c1e-1fd8-aaac-e927401690a4",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah198\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden support Morn Afah personal stack arrow",
							uuid = "91069956-8542-79cd-a436-db16280bf5df",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1306.9,
				name = "[NAUR] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 198,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "9b5157f3-5e76-6e74-a567-7e29e35e8eaf",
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
							actionLua = "data.ucobAfah198=nil\nself.used=true",
							conditions = 
							{
								
								{
									"d0499529-1679-ca3b-b94e-7810843550ab",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "844412d2-62de-2a3b-925a-49c94e694a20",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "d0499529-1679-ca3b-b94e-7810843550ab",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1306.9,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 198,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "21d27e48-c8ad-55e4-bdd3-91ae9141ce64",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "1ed380d7-d743-d7af-918c-e23dccde6750",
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
									"1cfa0958-83d3-fa44-a053-cf62f073f2ce",
									true,
								},
								
								{
									"122f5409-df97-c36b-8562-9ad0c38399f4",
									false,
								},
								
								{
									"5063beb1-002b-ded0-a6cb-814de1f88709",
									true,
								},
								
								{
									"87a61b8f-f654-b1ea-bfaa-e6f2397ab7c0",
									true,
								},
								
								{
									"551be5e6-1c37-4b23-bd3b-d5984bd7bddd",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "84d305d9-f88e-9fee-a977-26f8919f365a",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"1cfa0958-83d3-fa44-a053-cf62f073f2ce",
									true,
								},
								
								{
									"122f5409-df97-c36b-8562-9ad0c38399f4",
									false,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "38a8c764-0f2e-5bdf-b4a8-eeb19d5741c4",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"1cfa0958-83d3-fa44-a053-cf62f073f2ce",
									true,
								},
								
								{
									"122f5409-df97-c36b-8562-9ad0c38399f4",
									false,
								},
								
								{
									"5063beb1-002b-ded0-a6cb-814de1f88709",
									true,
								},
								
								{
									"87a61b8f-f654-b1ea-bfaa-e6f2397ab7c0",
									true,
								},
								
								{
									"551be5e6-1c37-4b23-bd3b-d5984bd7bddd",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "849f369b-f61c-b6ee-b1ce-4a9d66510277",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"1cfa0958-83d3-fa44-a053-cf62f073f2ce",
									true,
								},
								
								{
									"122f5409-df97-c36b-8562-9ad0c38399f4",
									false,
								},
								
								{
									"5063beb1-002b-ded0-a6cb-814de1f88709",
									true,
								},
								
								{
									"87a61b8f-f654-b1ea-bfaa-e6f2397ab7c0",
									true,
								},
								
								{
									"551be5e6-1c37-4b23-bd3b-d5984bd7bddd",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "d0deb92c-5492-21b4-abc5-0b6644d0935f",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "1cfa0958-83d3-fa44-a053-cf62f073f2ce",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "122f5409-df97-c36b-8562-9ad0c38399f4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "5063beb1-002b-ded0-a6cb-814de1f88709",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "87a61b8f-f654-b1ea-bfaa-e6f2397ab7c0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "551be5e6-1c37-4b23-bd3b-d5984bd7bddd",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1306.9,
				name = "[NAUR] DPS Mit - P5 Morn Afah 2",
				timeRange = true,
				timelineIndex = 198,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "f75f9376-1438-9cbf-b066-383921422af2",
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
									"019b7e1b-d704-9ac9-8524-d52d02db600d",
									true,
								},
								
								{
									"1c9dc043-dae2-4e71-bc7a-e34a2f516e98",
									false,
								},
								
								{
									"e54c5c20-d7df-cd3b-9689-8477fa6e627a",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "a2b88b3b-04cd-49af-b2b1-d835b3a5a3bc",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"019b7e1b-d704-9ac9-8524-d52d02db600d",
									true,
								},
								
								{
									"1c9dc043-dae2-4e71-bc7a-e34a2f516e98",
									false,
								},
								
								{
									"47f0538e-c4e9-5d45-9374-380a927065b9",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "fcdb6460-bb2a-cfc0-a778-aaf2fbb84320",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "019b7e1b-d704-9ac9-8524-d52d02db600d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "1c9dc043-dae2-4e71-bc7a-e34a2f516e98",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "e54c5c20-d7df-cd3b-9689-8477fa6e627a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "47f0538e-c4e9-5d45-9374-380a927065b9",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1306.9,
				name = "[NAUR] DPS Mit - P5 Morn Afah 2 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 198,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "f48e0ce8-8762-90fd-8171-89ae505e686e",
				version = 2,
			},
		},
	},
	[199] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "cea98d27-40cb-36eb-a277-3c352fd51637",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[200] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "d2b8b3d0-54a1-a8b4-677d-42faeb658aa0",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "1add8d05-5b2b-32d7-a9cb-77e4f8a0f5eb",
				version = 2,
			},
			inheritedObjectUUID = "f8927081-5c18-5f00-ac27-4073266fcee3",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "f4ef61a6-1b86-d353-bd37-ee9a9d66b291",
								version = 2.1,
							},
							inheritedObjectUUID = "c37f793d-278a-4412-aac1-b8b94ee924dc",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"42acae2a-4a96-40d6-a8c8-4330c950bfca",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"0a0cca21-430a-29fc-8e2b-cceebd8701ec",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"549d0ddc-b7ae-13ab-bd04-7a7d4306833d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"3387fdb3-7e1b-d9a8-b181-13f48969333f",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"42acae2a-4a96-40d6-a8c8-4330c950bfca",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"0a0cca21-430a-29fc-8e2b-cceebd8701ec",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"549d0ddc-b7ae-13ab-bd04-7a7d4306833d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "3387fdb3-7e1b-d9a8-b181-13f48969333f",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "a4f4a9f4-ae12-b62c-954c-114102efaaec",
				version = 2,
			},
			inheritedObjectUUID = "904afe3b-7471-6fa9-ba0f-a53b598ef789",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "3b2c4ba2-60b5-11b4-860c-98de0c7ac591",
								version = 2.1,
							},
							inheritedObjectUUID = "5be46102-80ab-d7de-9292-a61095dfeb6d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"19e60595-5ab3-810e-8935-5cbc307d7e88",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "19e60595-5ab3-810e-8935-5cbc307d7e88",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "rDPS Mitigate",
				uuid = "f11fceca-9bde-7147-a20c-2d5c6354dae0",
				version = 2,
			},
			inheritedObjectUUID = "ed09d723-aaa1-4d5e-8e0f-92ae860e45d2",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "ccf2f68f-5521-40a3-858a-32da247b2d76",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"1cb42121-8ea3-101b-bf56-a2625e1407bf",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "b9c03e1b-f9b7-07b6-8f30-12e932cb6b10",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"1cb42121-8ea3-101b-bf56-a2625e1407bf",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "176e9958-d91b-53e2-a3fc-dab59c8eaa95",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"1cb42121-8ea3-101b-bf56-a2625e1407bf",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"cc6c95ba-49d3-3344-8668-a845dc65e080",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "1cb42121-8ea3-101b-bf56-a2625e1407bf",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "cdeea8f3-810b-b110-988f-c6da4234a115",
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
							actionLua = "data.ucobAfah200={target=eventArgs.targetID,boss=eventArgs.entityID,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"642bf278-889a-968d-a2d7-776596645f83",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "06ea3df1-f734-9c91-a994-79b1e02ea012",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "642bf278-889a-968d-a2d7-776596645f83",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1340.5,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 200,
				timerStartOffset = -8,
				uuid = "93e449e8-b55a-a1c4-a322-e9abb5e2e2b9",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah200\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden all Morn Afah personal stack arrow",
							uuid = "f2c11886-bbd6-add0-a314-acd99053ff95",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1340.5,
				name = "[NAUR] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 200,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "f1d41633-bad2-0f82-8088-68625afe836d",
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
							actionLua = "data.ucobAfah200=nil\nself.used=true",
							conditions = 
							{
								
								{
									"72da2362-31e1-4f65-9888-bd586d857cfc",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "794e9e77-0bad-9d02-bd91-b2106b88cd93",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "72da2362-31e1-4f65-9888-bd586d857cfc",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1340.5,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 200,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "93fea73d-8d2a-4013-906a-00214c611339",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "75e7c20e-8886-92d4-a81d-1d03b2a30d82",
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
									"f9c89eab-a8f5-95ca-bd6c-4968a19ae950",
									true,
								},
								
								{
									"32d9fb35-ff3e-e40b-bd62-16852314f27e",
									true,
								},
								
								{
									"a31c009e-51b1-978e-972e-fbd03d4b54f3",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "b6599103-b331-6322-91a3-f8adedb67ec0",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"f9c89eab-a8f5-95ca-bd6c-4968a19ae950",
									true,
								},
								
								{
									"32d9fb35-ff3e-e40b-bd62-16852314f27e",
									true,
								},
								
								{
									"f4999a7a-d8bb-580a-8b01-8e5484dd9373",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "7b98a173-75dc-c609-849c-acced5633015",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "f9c89eab-a8f5-95ca-bd6c-4968a19ae950",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "32d9fb35-ff3e-e40b-bd62-16852314f27e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "a31c009e-51b1-978e-972e-fbd03d4b54f3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "f4999a7a-d8bb-580a-8b01-8e5484dd9373",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1340.5,
				name = "[NAUR] DPS Mit - P5 Morn Afah 3 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 200,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "bb522f3d-afde-bbcc-a477-a294bd0dc6db",
				version = 2,
			},
		},
	},
	[201] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "06e9f13c-af55-5950-8a4f-18aa82454c8f",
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
							actionLua = "data.ucobGoldenAkhDanger201={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"b6000bc6-6618-7cab-8d56-3b3b6cbc824f",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "ead4cd59-3b51-e3d3-818f-1fd4f24cbe29",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "b6000bc6-6618-7cab-8d56-3b3b6cbc824f",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1352.7,
				name = "[NAUR] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 201,
				timerStartOffset = -6,
				uuid = "35fc1dad-24de-eebc-913a-ba857fb40d31",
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
							actionLua = "local s=data.ucobGoldenAkhDanger201\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "b1cac681-f51d-bca3-a768-20d3aa84f33b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1352.7,
				name = "[NAUR] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 201,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "90f15e16-f612-4b05-ab98-9ec5319ad4c8",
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
							actionLua = "local s=data.ucobGoldenAkhDanger201\nif s then s.hits=s.hits+1;if s.hits>=5 then data.ucobGoldenAkhDanger201=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"5b2f90e0-448f-2fc3-8e4c-551bfb2a67f3",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "b138143a-6bcd-d4f0-a408-2daada357704",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "5b2f90e0-448f-2fc3-8e4c-551bfb2a67f3",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1352.7,
				name = "[NAUR] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 201,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "8eca8271-c748-e3b0-99f5-6014581c9eb5",
				version = 2,
			},
		},
	},
	[202] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "e222c242-8b29-9c76-b5dc-9d08e38a0ad2",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "UCOB\\ACR3 optimization UCOB",
				uuid = "480e49db-dba6-c89f-7b31-71012801f08b",
			},
			inheritanceRoot = "UCOB\\ACR3 optimization UCOB",
			objectType = "folder",
		},
	},
	[203] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "09f56b55-639b-3ee9-e50a-f8d30b725be5",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "rDPS Mitigate",
				uuid = "0733e56a-ca8d-ae80-a309-9046e8983252",
				version = 2,
			},
			inheritedObjectUUID = "4aeb582a-0d70-ff13-b8d5-baf88fa49e31",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "9786acda-a078-8e12-8433-86356aa2094b",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"ffa67a0c-15e4-8a00-8b4d-b27452e2377f",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "80bfb756-f98f-2e04-96a9-0268083cff32",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"ffa67a0c-15e4-8a00-8b4d-b27452e2377f",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "1aeeda1c-f5e3-fec1-b23b-f373baf0499a",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"ffa67a0c-15e4-8a00-8b4d-b27452e2377f",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "ffa67a0c-15e4-8a00-8b4d-b27452e2377f",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "108d396b-859c-a99c-9be9-80057eba3e08",
				version = 2,
			},
			inheritedObjectUUID = "62f02c14-90f9-e8f1-bf0f-0cf7a457733a",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "50acd0bf-7ea7-7b23-8344-8ef03b83bbdf",
								version = 2.1,
							},
							inheritedObjectUUID = "43058be0-bb95-0943-92f1-ff5c9fd41dcb",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8330db77-bc5a-cf12-946b-fc5584816383",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"8cbe79f2-a3ca-f67f-aebb-b50a7d490f00",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5d09d751-25dd-80d5-9f86-ab2eb9735488",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"288658f7-65e0-c3f0-bd03-184bfe4d76b4",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8330db77-bc5a-cf12-946b-fc5584816383",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"8cbe79f2-a3ca-f67f-aebb-b50a7d490f00",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"5d09d751-25dd-80d5-9f86-ab2eb9735488",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "288658f7-65e0-c3f0-bd03-184bfe4d76b4",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "cd1c5a5a-8b55-83c8-8b0e-4f95287d35ac",
				version = 2,
			},
			inheritedObjectUUID = "dbf950b6-309f-ab3b-a036-276858f83b03",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "7ef9eabe-60f3-bfde-a0a6-c7b0522fcb9b",
								version = 2.1,
							},
							inheritedObjectUUID = "5be46102-80ab-d7de-9292-a61095dfeb6d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"c86e0bd0-a9c7-ffd3-8134-cc3ccb58a0fb",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "c86e0bd0-a9c7-ffd3-8134-cc3ccb58a0fb",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "5c3e459d-c049-2cb1-a770-8ae7ab0509c7",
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
							actionLua = "data.ucobAfah203={target=eventArgs.targetID,boss=eventArgs.entityID,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"ee38028e-9870-93ba-8ed7-456f5960226c",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "28d76725-400f-6770-a2ab-5441e01c13b9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "ee38028e-9870-93ba-8ed7-456f5960226c",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1390.6,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 203,
				timerStartOffset = -8,
				uuid = "5d92c3e2-b141-2388-a068-f3bf0cea449b",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah203\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden dps Morn Afah personal stack arrow",
							uuid = "ef550c88-3a31-6642-8962-51acaccf6d25",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1390.6,
				name = "[NAUR] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "8750562c-7dce-7a38-8b34-72df05ab529f",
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
							actionLua = "data.ucobAfah203=nil\nself.used=true",
							conditions = 
							{
								
								{
									"911cddff-4a48-1432-b1d9-85f9b0da4b79",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "2a68fafb-0546-1927-bff9-bea2a7c41ec0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "911cddff-4a48-1432-b1d9-85f9b0da4b79",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1390.6,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "5d0a5521-0870-19a5-a248-69ea1d2d3b2b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "56bc6d14-fcc4-71c4-8347-72caabe08af3",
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
									"a3fc1abf-6775-b552-85f4-ffb5ed3da1f8",
									true,
								},
								
								{
									"3c96f554-887d-7050-8a4b-a7d57ccfa5bc",
									true,
								},
								
								{
									"f778cf81-910f-2776-8998-2401e1812aad",
									true,
								},
								
								{
									"76fef25d-452c-c2e1-8b5c-ca2ebd4266bd",
									true,
								},
								
								{
									"993edbba-db9b-036d-82e4-897982726e37",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "80e6739b-3505-8564-b683-8a8b98ac282f",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a3fc1abf-6775-b552-85f4-ffb5ed3da1f8",
									true,
								},
								
								{
									"3c96f554-887d-7050-8a4b-a7d57ccfa5bc",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "a48d8cea-4d91-a7d2-b53d-e9529d22680d",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a3fc1abf-6775-b552-85f4-ffb5ed3da1f8",
									true,
								},
								
								{
									"3c96f554-887d-7050-8a4b-a7d57ccfa5bc",
									true,
								},
								
								{
									"f778cf81-910f-2776-8998-2401e1812aad",
									true,
								},
								
								{
									"76fef25d-452c-c2e1-8b5c-ca2ebd4266bd",
									true,
								},
								
								{
									"993edbba-db9b-036d-82e4-897982726e37",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "e96b9e79-2987-b56f-bfbc-82accab1e611",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"a3fc1abf-6775-b552-85f4-ffb5ed3da1f8",
									true,
								},
								
								{
									"3c96f554-887d-7050-8a4b-a7d57ccfa5bc",
									true,
								},
								
								{
									"f778cf81-910f-2776-8998-2401e1812aad",
									true,
								},
								
								{
									"76fef25d-452c-c2e1-8b5c-ca2ebd4266bd",
									true,
								},
								
								{
									"993edbba-db9b-036d-82e4-897982726e37",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "4d0b7c48-054f-2399-a1ab-725d958db6b9",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "a3fc1abf-6775-b552-85f4-ffb5ed3da1f8",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "3c96f554-887d-7050-8a4b-a7d57ccfa5bc",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "f778cf81-910f-2776-8998-2401e1812aad",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "76fef25d-452c-c2e1-8b5c-ca2ebd4266bd",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "993edbba-db9b-036d-82e4-897982726e37",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1390.6,
				name = "[NAUR] DPS Mit - P5 Morn Afah 4",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "a196dffc-af0b-e7aa-8420-d861e1246aa4",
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
									"52f8e45a-b83a-b512-96ca-59f60f50e9a4",
									true,
								},
								
								{
									"877b6a7a-62e8-3b3a-a2d3-c7f84cfdcb0b",
									false,
								},
								
								{
									"e85a0777-751c-9be1-88f7-cfe39719277f",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "d93b96b4-f99c-7347-b379-30716926e495",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"52f8e45a-b83a-b512-96ca-59f60f50e9a4",
									true,
								},
								
								{
									"877b6a7a-62e8-3b3a-a2d3-c7f84cfdcb0b",
									false,
								},
								
								{
									"d15cc4d6-7a20-f51d-8e0e-0d9061673953",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "7f6ba811-5a87-8199-9aa0-ebd5fbc83015",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "52f8e45a-b83a-b512-96ca-59f60f50e9a4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "877b6a7a-62e8-3b3a-a2d3-c7f84cfdcb0b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "e85a0777-751c-9be1-88f7-cfe39719277f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "d15cc4d6-7a20-f51d-8e0e-0d9061673953",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1390.6,
				name = "[NAUR] DPS Mit - P5 Morn Afah 4 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "643b1481-d1d8-63af-b2f0-9ec152cd3129",
				version = 2,
			},
		},
	},
	[204] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "c3a6c10d-de87-d939-8a0c-93a6604da50e",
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
							actionLua = "data.ucobMorn204={target=eventArgs.targetID,started=Now(),hits=0}\nself.used=true",
							conditions = 
							{
								
								{
									"25efa7de-5890-c9e8-8f13-f4f93a9c0025",
									true,
								},
							},
							name = "Golden shared Akh Morn capture",
							uuid = "58602ec1-5985-17a3-8551-fb1b2a49911a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "25efa7de-5890-c9e8-8f13-f4f93a9c0025",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1402.7,
				name = "Golden shared Akh Morn capture",
				timeRange = true,
				timelineIndex = 204,
				timerStartOffset = -5,
				uuid = "856fe1bd-59ef-9d53-9cef-2f95e1560c52",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nif slot~=\"T1\" and slot~=\"T2\" then self.used=true return end\nlocal s=data.ucobMorn204\nif not s or Now()-s.started>14000 then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden shared Akh Morn tank arrow",
							uuid = "99671d90-bdb3-7b5a-93a1-8375b93af153",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1402.7,
				name = "[NAUR] P5 Shared Akh Morn - Tank Arrow",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 8,
				timerStartOffset = -6,
				uuid = "8078bda5-dc83-c8e0-9df5-802d5598bd2f",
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
							actionLua = "local s=data.ucobMorn204\nif s then s.hits=s.hits+1 if s.hits>=6 then data.ucobMorn204=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"8bce3027-b029-3282-9f42-6f2fbde73a6f",
									true,
								},
							},
							name = "Golden shared Akh Morn final hit cleanup",
							uuid = "0687ec7c-ebee-8778-96ee-4b12ab74c3a2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "8bce3027-b029-3282-9f42-6f2fbde73a6f",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1402.7,
				name = "Golden shared Akh Morn final hit cleanup",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "459de03d-5206-cece-b395-e38c7931d4f3",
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
							actionLua = "data.ucobGoldenAkhDanger204={target=eventArgs.targetID,hits=0,expires=Now()+14000}\nself.used=true",
							conditions = 
							{
								
								{
									"768b0a9d-56ef-02de-89bb-c74747411b9e",
									true,
								},
							},
							name = "P5 Akh Morn - Actual Tank Target",
							uuid = "38189bd3-f778-8a25-a37b-b5fc16a9bb5d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
							},
							uuid = "768b0a9d-56ef-02de-89bb-c74747411b9e",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1402.7,
				name = "[NAUR] P5 Akh Morn - Actual Tank Target",
				timeRange = true,
				timelineIndex = 204,
				timerStartOffset = -6,
				uuid = "ca1d78ec-fd19-96a3-bd96-f9be7148983d",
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
							actionLua = "local s=data.ucobGoldenAkhDanger204\nif not s or Now()>=s.expires then self.used=true return end\nlocal t=TensorCore.mGetEntity(s.target)\nif not t then self.used=true return end\nlocal d=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1,0.15,0.1,0.65),2)\nd:addCircle(t.pos.x,t.pos.y,t.pos.z,4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "P5 Akh Morn - Red Tank Circle",
							uuid = "7b6556d7-feb7-af7b-9d6e-81b3b8eec8ed",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1402.7,
				name = "[NAUR] P5 Akh Morn - Red Tank Circle",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 10,
				timerStartOffset = -6,
				uuid = "6b5e409e-9790-152b-8e20-90c0fa4726a9",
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
							actionLua = "local s=data.ucobGoldenAkhDanger204\nif s then s.hits=s.hits+1;if s.hits>=6 then data.ucobGoldenAkhDanger204=nil end end\nself.used=true",
							conditions = 
							{
								
								{
									"8fc1e759-d84f-28b8-a7c0-6f5482052b0f",
									true,
								},
							},
							name = "P5 Akh Morn - Final Hit Cleanup",
							uuid = "2034a414-1a39-265c-8459-ef30355f7ce0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9962,
								9963,
							},
							uuid = "8fc1e759-d84f-28b8-a7c0-6f5482052b0f",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1402.7,
				name = "[NAUR] P5 Akh Morn - Final Hit Cleanup",
				timeRange = true,
				timelineIndex = 204,
				timerEndOffset = 10,
				timerStartOffset = -1,
				uuid = "c01b9e66-9d27-9fab-9967-f7d94dd95c14",
				version = 2,
			},
		},
	},
	[205] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "9da349a7-1bf3-0873-398e-6ec9fa19ff37",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
	},
	[206] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\ucob\\universal",
				uuid = "fc8e69de-0514-201a-53dd-8994ba26aaae",
			},
			inheritanceRoot = "store\\anyone\\ucob\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "rDPS Mitigate",
				uuid = "87319e7f-f846-20c9-ba0d-65cf4a362a95",
				version = 2,
			},
			inheritedObjectUUID = "eb9e3782-4e13-5cae-8a8e-d14ae93dc3b3",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "fdab6f9c-acff-197e-aac0-651a16a8fb4f",
								version = 2.1,
							},
							inheritedObjectUUID = "1a3b5855-9029-4521-9ec7-c97d859add1a",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"a18e7854-d438-9047-bb9d-5df35ccf0f38",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "3b31b9d0-e553-844e-93a2-863e0b949e23",
								version = 2.1,
							},
							inheritedObjectUUID = "b73161d9-bc4d-d789-8e28-e7fb9dc40ae2",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"a18e7854-d438-9047-bb9d-5df35ccf0f38",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "52b0ddb6-34b6-1ef6-9434-08213f5c557b",
								version = 2.1,
							},
							inheritedObjectUUID = "ae225451-aaee-4910-af2a-0b262159c1ca",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"a18e7854-d438-9047-bb9d-5df35ccf0f38",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"8dea2096-c460-c2ab-b760-ace7e05b7ee6",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"5641f342-cd76-76d2-a455-6a0e194d6266",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"b43d0aef-0b33-068a-a94b-12f70cb9f8bd",
											true,
										},
									},
									
									{
										position = 5,
										type = "add",
										value = 
										{
											"e4aab0b3-3b72-56c9-9d26-99efcaf94043",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
								name = "NAUR DPS Mit On",
								uuid = "a18e7854-d438-9047-bb9d-5df35ccf0f38",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "ac31d3d3-3f6a-54b1-9a8f-a873c99929c0",
				version = 2,
			},
			inheritedObjectUUID = "24041f9c-182b-3489-9e49-08c80552ec0f",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "182ae396-91e8-4dc8-b49f-de27f5656a07",
								version = 2.1,
							},
							inheritedObjectUUID = "bd59f404-409a-73ae-bc86-959ff187ba71",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"2f86e29a-d389-5381-b2de-09af749179a1",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"7703fddf-ae96-cc7c-8c6f-8083ed959ecf",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"3d15d663-c7e6-bbee-9be2-52f462952bc5",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"5176d63e-737d-3334-8c64-da2fbea9e9b4",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"2f86e29a-d389-5381-b2de-09af749179a1",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"7703fddf-ae96-cc7c-8c6f-8083ed959ecf",
											true,
										},
									},
									
									{
										position = 4,
										type = "add",
										value = 
										{
											"3d15d663-c7e6-bbee-9be2-52f462952bc5",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "5176d63e-737d-3334-8c64-da2fbea9e9b4",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "81a8536a-f6cc-1540-bdef-c7a46c9f3202",
				version = 2,
			},
			inheritedObjectUUID = "aee63aef-28c8-ac13-bfb8-135ec8ac8006",
			inheritedOverwrites = 
			{
				actions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								name = "",
								uuid = "9e312f68-50e4-0519-8581-f92d0b279edd",
								version = 2.1,
							},
							inheritedObjectUUID = "5be46102-80ab-d7de-9292-a61095dfeb6d",
							inheritedOverwrites = 
							{
								conditions = 
								{
									
									{
										type = "remove",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										type = "remove",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
									
									{
										position = 1,
										type = "add",
										value = 
										{
											"9c5925d4-2b30-e276-a406-ea57e9e55252",
											false,
										},
									},
									
									{
										position = 2,
										type = "add",
										value = 
										{
											"2eca8c43-fc76-fe47-a5fa-71a81e97954a",
											true,
										},
									},
									
									{
										position = 3,
										type = "add",
										value = 
										{
											"d4ebd007-9b34-8563-aeca-cb979a38f66d",
											true,
										},
									},
								},
							},
						},
					},
				},
				conditions = 
				{
					
					{
						type = "add",
						value = 
						{
							data = 
							{
								category = "Lua",
								conditionLua = "-- jobs whose Feint/Addle hotbars are in the NAUR DPS Mitigation reactions (one shared hotbar per role)\nlocal s=_G.NAUR_UCOB_SettingsStore\nif s==nil or s.values.NAUR_UCOB_DPSMit==false then return false end\nlocal covered={[2]=true,[20]=true,[4]=true,[22]=true,[29]=true,[30]=true,[34]=true,[39]=true,[41]=true,[7]=true,[25]=true,[26]=true,[27]=true,[35]=true,[42]=true}\nreturn Player~=nil and covered[Player.job]==true",
								name = "NAUR Feint/Addle Covers Job",
								uuid = "9c5925d4-2b30-e276-a406-ea57e9e55252",
								version = 3,
							},
						},
					},
				},
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Personal Guidance",
				uuid = "586518e4-1520-66c3-aef2-ccceb2662121",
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
							actionLua = "data.ucobAfah206={target=eventArgs.targetID,boss=eventArgs.entityID,expires=Now()+eventArgs.channelTimeMax*1000+500}\nself.used=true",
							conditions = 
							{
								
								{
									"ec3b8c4a-2910-af91-8874-bba75902cf00",
									true,
								},
							},
							name = "Golden Morn Afah target capture",
							uuid = "39cd8966-1cca-4733-b0d7-ba460950c052",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "ec3b8c4a-2910-af91-8874-bba75902cf00",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1441.6,
				name = "Golden Morn Afah target capture",
				timeRange = true,
				timelineIndex = 206,
				timerStartOffset = -8,
				uuid = "6b7d04b8-8279-95a6-80dc-43b5a7b7ab33",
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal R=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() or not R.isReady() then self.used=true return end\nlocal slot=R.mySlot()\nif not slot then self.used=true return end\nlocal s=data.ucobAfah206\nif not s or Now()>s.expires then self.used=true return end\nlocal target=TensorCore.mGetEntity(s.target)\nif not target then self.used=true return end\nlocal dest={x=target.pos.x,y=target.pos.y,z=target.pos.z}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true return end\nlocal dx,dz=dest.x-p.pos.x,dest.z-p.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nlocal drawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(0.15,1,0.2,0.65),2)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif distance>0.8 then\n local tip=math.min(1.5,distance*0.35)\n  do local sc=math.min(1,distance/15) local tl=math.max(2,3*sc) if distance-tl>1 then naurSty(TensorCore.getCachedDrawer(0xFF00FFFF,0xFF0088FF,0xFF0000FF,0xFFFFFFFF,2)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,dest),distance-tl,math.max(0.5,sc),tl,math.max(1.5,3*sc),false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end end \nend\nTensorCore.getCachedDrawer(nil,nil,0xFFFF0000,0xFFFF0000,2):addCircle(dest.x,dest.y,dest.z,0.4,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) TensorCore.getCachedDrawer(nil,nil,0xFF00FF00,nil,0):addCircle(dest.x,dest.y,dest.z,0.15,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Golden all Morn Afah personal stack arrow",
							uuid = "36f36e96-36ea-31f7-a6c9-6b3f71fdd32d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1441.6,
				name = "[NAUR] P5 Morn Afah - Party Stack",
				timeRange = true,
				timelineIndex = 206,
				timerEndOffset = 0.2,
				timerStartOffset = -6,
				uuid = "b06d239a-09cd-7bae-96be-269a16cef127",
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
							actionLua = "data.ucobAfah206=nil\nself.used=true",
							conditions = 
							{
								
								{
									"52341375-b8ca-c617-8b6a-bfe98e377e43",
									true,
								},
							},
							name = "Golden Morn Afah arrow hit cleanup",
							uuid = "7c70454b-666b-1666-a0aa-7bc3575639a0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							spellIDList = 
							{
								9964,
							},
							uuid = "52341375-b8ca-c617-8b6a-bfe98e377e43",
							version = 3,
						},
					},
				},
				displayPath = "NAUR Personal Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1441.6,
				name = "Golden Morn Afah arrow hit cleanup",
				timeRange = true,
				timelineIndex = 206,
				timerEndOffset = 1,
				timerStartOffset = -1,
				uuid = "dee47bc7-485d-b55c-b234-ac3debf6ba06",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR DPS Mitigation",
				uuid = "a50abaa9-85e7-64be-b02a-9fdab89c27bf",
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
									"2029acdc-fd05-def6-be50-1c218f74b6c9",
									true,
								},
								
								{
									"d1e7f31f-501a-80c6-b7cd-09b7209ecacc",
									false,
								},
								
								{
									"1e94c7f9-a287-2dbe-98b6-e749df6dd871",
									true,
								},
								
								{
									"b4dd00aa-9e31-fb20-9dac-76e2dc31e3f7",
									true,
								},
								
								{
									"7a0d731b-3c4c-9995-9b14-bd6025202a59",
									true,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Tactician",
							uuid = "015d1d80-b546-7675-a437-1b90b0d87c33",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"2029acdc-fd05-def6-be50-1c218f74b6c9",
									true,
								},
								
								{
									"d1e7f31f-501a-80c6-b7cd-09b7209ecacc",
									false,
								},
							},
							gVar = "ACR_TensorMagnum3_Hotbar_Dismantle",
							uuid = "584d1290-bd52-72c7-8135-b6bef262327e",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"2029acdc-fd05-def6-be50-1c218f74b6c9",
									true,
								},
								
								{
									"d1e7f31f-501a-80c6-b7cd-09b7209ecacc",
									false,
								},
								
								{
									"1e94c7f9-a287-2dbe-98b6-e749df6dd871",
									true,
								},
								
								{
									"b4dd00aa-9e31-fb20-9dac-76e2dc31e3f7",
									true,
								},
								
								{
									"7a0d731b-3c4c-9995-9b14-bd6025202a59",
									true,
								},
							},
							gVar = "ACR_RikuDNC3_Hotbar_ShieldSamba",
							uuid = "be0cd254-0535-f21b-aa48-e60c439ed3f8",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"2029acdc-fd05-def6-be50-1c218f74b6c9",
									true,
								},
								
								{
									"d1e7f31f-501a-80c6-b7cd-09b7209ecacc",
									false,
								},
								
								{
									"1e94c7f9-a287-2dbe-98b6-e749df6dd871",
									true,
								},
								
								{
									"b4dd00aa-9e31-fb20-9dac-76e2dc31e3f7",
									true,
								},
								
								{
									"7a0d731b-3c4c-9995-9b14-bd6025202a59",
									true,
								},
							},
							gVar = "ACR_TensorRequiem3_Hotbar_Troubadour",
							uuid = "b55b388d-2bf0-e942-b4be-d242ccae67ec",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "2029acdc-fd05-def6-be50-1c218f74b6c9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "d1e7f31f-501a-80c6-b7cd-09b7209ecacc",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1934,
							category = "Self",
							name = "Troubadour Missing",
							uuid = "1e94c7f9-a287-2dbe-98b6-e749df6dd871",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1951,
							category = "Self",
							name = "Tactician Missing",
							uuid = "b4dd00aa-9e31-fb20-9dac-76e2dc31e3f7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1826,
							category = "Self",
							name = "Samba Missing",
							uuid = "7a0d731b-3c4c-9995-9b14-bd6025202a59",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1441.6,
				name = "[NAUR] DPS Mit - P5 Morn Afah 5",
				timeRange = true,
				timelineIndex = 206,
				timerEndOffset = -1,
				timerStartOffset = -15,
				uuid = "84d4920f-5baf-4bfc-9a9c-71b95bc6fd51",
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
									"23650867-f2fb-0407-b4f5-d633b8c9fd01",
									true,
								},
								
								{
									"a0b8960e-aab7-b3fb-8d62-99a993d1a2de",
									true,
								},
								
								{
									"1d983dab-230b-562c-9519-3cba2cfe4e6e",
									true,
								},
							},
							gVar = "ACR_RikuMNK3_Hotbar_Feint",
							uuid = "b32472fe-8474-c701-8bb3-8e48ca37a473",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							conditions = 
							{
								
								{
									"23650867-f2fb-0407-b4f5-d633b8c9fd01",
									true,
								},
								
								{
									"a0b8960e-aab7-b3fb-8d62-99a993d1a2de",
									true,
								},
								
								{
									"31832b86-a440-efae-81d3-98b12b1ea7ca",
									true,
								},
							},
							gVar = "ACR_TensorNuke4_Hotbar_Addle",
							uuid = "b9246ab3-fa4f-cf3e-a736-84766af84327",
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
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s~=nil and s.values.NAUR_UCOB_DPSMit~=false",
							name = "Mit On",
							uuid = "23650867-f2fb-0407-b4f5-d633b8c9fd01",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s=_G.NAUR_UCOB_SettingsStore return s==nil or s.values.NAUR_UCOB_MitSlot~=\"Secondary\"",
							name = "Primary Slot",
							uuid = "a0b8960e-aab7-b3fb-8d62-99a993d1a2de",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1195,
							name = "Feint Missing",
							uuid = "1d983dab-230b-562c-9519-3cba2cfe4e6e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							buffCheckType = 2,
							buffID = 1203,
							name = "Addle Missing",
							uuid = "31832b86-a440-efae-81d3-98b12b1ea7ca",
							version = 3,
						},
					},
				},
				displayPath = "NAUR DPS Mitigation",
				mechanicTime = 1441.6,
				name = "[NAUR] DPS Mit - P5 Morn Afah 5 (Feint/Addle)",
				timeRange = true,
				timelineIndex = 206,
				timerEndOffset = -1,
				timerStartOffset = -8,
				uuid = "39a6e0df-d999-2ee2-b756-3928d44ab61b",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
		"store\\anyone\\ucob\\universal",
		"UCOB\\ACR3 optimization UCOB",
	},
	timelineName = "ucob",
	version = "1.0.3",
}



return tbl