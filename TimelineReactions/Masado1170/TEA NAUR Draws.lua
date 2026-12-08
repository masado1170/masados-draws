local tbl = 
{
	[2] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "3c9da7ee-de60-1d2a-49c8-91dc1284c49e",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "b4f56922-0f01-2926-6476-619426c00e72",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local livingLiquid = TensorCore.getEntityByGroup(\"ContentID\", { contentid = 9211 })\nif not livingLiquid or not livingLiquid.id or not livingLiquid.targetid then\n    return true\nend\n\nlocal target = TensorCore.mGetEntity(livingLiquid.targetid)\nlocal drawer = TensorCore.getMoogleDrawer()\nif drawer and target then\n    drawer:addTimedConeOnEnt(5000, livingLiquid.id, 12, math.pi / 2, target.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 8y Fluid Swing cone",
							uuid = "29186c0f-a6f0-75ce-8e82-fc9e1cdebfd5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 11.4,
				name = "[Draw] Fluid Swing",
				timeRange = true,
				timelineIndex = 2,
				timerStartOffset = -5,
				uuid = "4732a7b8-47fc-efc3-b24f-6e087fc2bb93",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local center = { x = 100, z = 100 } -- arena center (given as 100, 0, 100)\nlocal innerRadius = 20              -- arena radius in yalms; the donut hole\nlocal outerRadius = 2000           -- far enough to swallow any off-arena draw\nlocal timeout = 1200000            -- set-and-forget (20 min); re-fire as needed\nlocal occlusionChannel = 0         -- default channel; matches normal draws\n\nlocal floorY = 0\nlocal normalFlags = Argus2.RenderFlags.FLAG_OCCLUDE\nlocal overlayFlags =\n    Argus2.RenderFlags.FLAG_OCCLUDE |\n    Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n\nlocal normalDrawer = TensorCore.getStaticFlatDrawer(0x00000000, 0, occlusionChannel, normalFlags)\nlocal overlayDrawer = TensorCore.getStaticFlatDrawer(0x00000000, 0, occlusionChannel, overlayFlags)\n\nnormalDrawer:addTimedDonut(\n    timeout,\n    center.x, floorY, center.z,\n    innerRadius, outerRadius,\n    0,      -- delay\n    false,  -- oldDraw\n    false,  -- doNotDetect: FALSE so the off-arena ring feeds safe-jump detection\n            --              and acts as an in-bounds boundary (won't jump the edge)\n    normalFlags\n)\n\noverlayDrawer:addTimedDonut(\n    timeout,\n    center.x, floorY, center.z,\n    innerRadius, outerRadius,\n    0,      -- delay\n    false,  -- oldDraw\n    true,   -- doNotDetect: visual-only duplicate of the normal blocker\n    overlayFlags\n)\n\nself.used = true\n",
							uuid = "ecd9f16e-9e3f-014d-988b-d88412aa0611",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 11.4,
				name = "[Draw] Occlusion Draw",
				timelineIndex = 2,
				timerOffset = -11.39999961853,
				uuid = "daf192db-9308-970d-b48c-6abfcc2cc7ef",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local blacklist = MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not blacklist then\n  blacklist = {}\n  MoogleTelegraphs.Settings.aoeIDUserBlacklist = blacklist\nend\n\nblacklist[18869] = \"Protean Wave\"\nblacklist[18526] = \"Inception\"\nblacklist[18482] = \"Propeller Wind\"\nblacklist[18492] = \"Gavel\"\nself.used = true",
							endIfUsed = true,
							name = "Blacklist Moogle AOEs",
							uuid = "76aa8f5c-716f-b2e9-8f54-cd915ca3f819",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 11.4,
				name = "[Misc] Blacklist AOEs",
				timelineIndex = 2,
				timerOffset = -11.39999961853,
				uuid = "b062db66-904e-bb23-84f1-062f992be6b4",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "NAUR Guidance",
				uuid = "72733db4-4253-4bf5-a31e-2ab35d27f8b7",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if not AnyoneCore or not AnyoneCore.Settings or not AnyoneCore.Settings.DutyHelper then return end\nAnyoneCore.Settings.DutyHelper.enabled=false\nself.used=true",
							name = "Disable competing Duty Helper",
							uuid = "338b2d7c-e1b2-2585-bd41-44dddc97b6c1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "NAUR Guidance",
				mechanicTime = 11.4,
				name = "Disable Duty Helper",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = -6.4000000953674,
				timerStartOffset = -11.39999961853,
				uuid = "408326a1-85a8-a8b8-8cbe-860cb2a4667e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "2941dabf-f925-3ac3-841a-74a47095f125",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "2db90389-8511-32db-a1fa-f908ac2d86a1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-16] User: \"is there anyway to the MT/OT spot check like M1/M2\" + \"just make them run only once per pull\".\n-- NAUR P1: the MT tanks Living Liquid (9211), the OT Liquid Hand (9212) - every pull's log shows Living Liquid\n-- auto-attacking the MT. If Living Liquid has been on the roster's OT (T2) for 2 s, swap T1/T2 in the roster, save it and\n-- /echo it. Decides once per pull (data.teaTankSeat), then stops.\nlocal R = NAUR_Roster\nif not R or not R.state or not R.records or not R.slots then self.used = true return end\nlocal now = Now()\nlocal tl = TensorReactions_CurrentTimer or 0\nlocal st = data.teaTankSeat\nif st and (tl < (st.tl or 0) - 1 or now - st.at > 60000) then st = nil end -- a new pull\nif not st then st = { at = now }; data.teaTankSeat = st end\nst.tl = tl\nif st.done then self.used = true return end\nlocal s = R.state()\nif not s or not s.bySlot or not s.bySlot.T1 or not s.bySlot.T2 then return end\nlocal ll\nfor _, e in pairs(TensorCore.entityList(\"contentid=9211\") or {}) do\n    if e and e.targetid and e.targetid ~= 0 then ll = e break end\nend\nif not ll then return end\nlocal kind\nif ll.targetid == s.bySlot.T2.id then kind = \"swap\" elseif ll.targetid == s.bySlot.T1.id then kind = \"ok\" end\nif kind ~= st.kind then st.kind, st.since = kind, now return end\nif not kind or now - st.since < 2000 then return end\nst.done = true\nif kind == \"ok\" then self.used = true return end\nlocal rec = {}\nfor _, slot in ipairs(R.slots) do rec[slot] = s.bySlot[slot].key end\nrec.T1, rec.T2 = rec.T2, rec.T1\nR.records[s.party] = rec\nR.save()\nR.cache = nil\nlocal function label(slot)\n    local row = s.bySlot[slot]\n    local job = row and row.job and TensorCore.getJobNameByID(row.job)\n    return (job or \"?\") .. \" (\" .. tostring(row and row.name or \"?\") .. \")\"\nend\nTensorCore.sendParsedChatMessage(\"/e [NAUR Roster] Swapped MT/OT from Living Liquid's aggro: \" .. label(\"T2\") .. \" is now MT, \" .. label(\"T1\") .. \" is now OT.\")\nself.used = true\n",
							name = "Swap T1/T2 if Living Liquid is on T2",
							uuid = "bb7f5112-c3c2-d5cb-9900-37686bb4a2fb",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				loop = true,
				mechanicTime = 11.4,
				name = "[Roster] Seat MT/OT from Living Liquid aggro",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 2,
				timerEndOffset = 10,
				timerStartOffset = -8,
				uuid = "45b447d0-ac7d-efc8-aaa5-1f1886fa6119",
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
				name = "TEA NAUR DPS Mitigation",
				uuid = "46994d7f-b40b-b95b-07e2-42bd533fed4f",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "f9105e5f-d93c-d113-2f12-ade9d6366d6f",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "f96cadc2-2548-d062-a991-0591a8eb0511",
				version = 2,
			},
			inheritedObjectUUID = "93025fdc-2385-a5d2-833a-fa80da3613ba",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "f457c84a-7a32-3577-ad25-0fff84478060",
				version = 2,
			},
			inheritedObjectUUID = "41cad0f2-0564-d8f7-a23f-06106431fb47",
			inheritedOverwrites = 
			{
				enabled = false,
			},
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
							gVar = "ACR_TensorReaper3_Hotbar_Feint",
							uuid = "f3263176-85e5-ceb4-94ed-fd2c3c1ef172",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				enabled = false,
				mechanicTime = 19.5,
				name = "[Mit] Feint",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = -0.5,
				timerStartOffset = -9.5,
				uuid = "f01987c5-441e-f226-993b-5042fa707ade",
				version = 2,
			},
		},
	},
	[4] = 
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
							actionLua = "if data.liquidRageNewNorth then\n  self.used = true\n  return\nend\n\nlocal center = { x = 100, y = 0, z = 100 }\nlocal rages = TensorCore.entityList(\"contentid=9213\")\nlocal visible = {}\n\nfor _, entity in pairs(rages) do\n  if entity and Argus.isEntityVisible(entity) then\n    visible[#visible + 1] = entity\n  end\nend\n\nif #visible < 3 then\n  return\nend\n\nlocal occupied = {}\nlocal step = math.pi / 4\nlocal spawnParity\n\nfor _, entity in ipairs(visible) do\n  local heading = TensorCore.getHeadingToTarget(center, entity.pos)\n  local slot = math.floor((heading / step) + 0.5) % 8\n  occupied[slot] = true\n\n  local parity = slot % 2\n  if spawnParity == nil then\n    spawnParity = parity\n  elseif spawnParity ~= parity then\n    return\n  end\nend\n\nlocal freeSlot\nfor slot = spawnParity, 7, 2 do\n  if not occupied[slot] then\n    freeSlot = slot\n    break\n  end\nend\n\nif freeSlot then\n  local northHeading = freeSlot * step\n  local textPosition = TensorCore.getPosInDirection(center, northHeading, 18)\n  data.liquidRageNewNorth = textPosition\n  AnyoneCore.addTimedWorldText(72200, \"New North\", textPosition, 0xFFFFFFFF, true, 1.5)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"30d4531e-1a72-35e7-800d-82574584a024",
									true,
								},
								
								{
									"b1416ed8-d5cf-17d5-937e-ed0b0b9a80c7",
									true,
								},
								
								{
									"7d180ffd-07f2-c93e-960e-ed1451273776",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw New North",
							uuid = "0ec03acd-ddb8-eb34-932b-85469db94caf",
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
							eventArgOptionType = 2,
							eventEntityContentID = 9213,
							name = "Liquid Rage",
							uuid = "30d4531e-1a72-35e7-800d-82574584a024",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventBoolValue = 2,
							name = "Was Visible: False",
							uuid = "b1416ed8-d5cf-17d5-937e-ed0b0b9a80c7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 3,
							name = "Is Visible: True",
							uuid = "7d180ffd-07f2-c93e-960e-ed1451273776",
							version = 3,
						},
					},
				},
				eventType = 22,
				mechanicTime = 35.8,
				name = "[Draw] New North",
				timeRange = true,
				timelineIndex = 4,
				timerStartOffset = -16,
				uuid = "7fae842a-2d49-c839-a3ea-4b471796b961",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local rages = TensorCore.entityList(\"contentid=9213\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif rages and party and drawer then\n    for _, rage in pairs(rages) do\n        if rage and rage.id and rage.pos then\n            local closestPlayer = nil\n            local closestDistance = math.huge\n\n            for _, player in pairs(party) do\n                if player and player.id and player.pos then\n                    local distance = TensorCore.getDistance3d(rage.pos, player.pos)\n                    if distance < closestDistance then\n                        closestDistance = distance\n                        closestPlayer = player\n                    end\n                end\n            end\n\n            if closestPlayer then\n                drawer:addCone(\n                    rage.pos.x,\n                    rage.pos.y,\n                    rage.pos.z,\n                    40,\n                    math.pi / 6,\n                    TensorCore.getHeadingToTarget(rage.pos, closestPlayer.pos),\n                    false\n                )\n            end\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones",
							uuid = "c4fc424c-54b0-7326-ae49-0051618c7bc4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 35.8,
				name = "[Draw] Protean Waves",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -2.0999999046326,
				timerStartOffset = -5,
				uuid = "51e09b47-2e5f-47b6-8bb2-4d667ac22c4b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin: Caster west tornado, Phys east, MT south (LPDU had R1/R2/T1).\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    local roster, me = (NAUR_Roster or AnyoneCore.Roster), TensorCore.mGetPlayer()\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    if roster == nil then return nil end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if me and id == me.id then return me.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal sourcePos = player and player.pos\nlocal newNorth = data.liquidRageNewNorth\n\ndata.naurCascadeSpots = {\n    center = { x = 100, y = 0, z = 100 },\n    positions = {\n        -- Radian is an offset from the inward direction (new north toward center).\n        -- Measured live: positive turns east of the new north, negative west.\n        Caster = { radian = -math.pi / 3.1, distance = 19 }, -- west tornado\n        Phys = { radian = math.pi / 3.1, distance = 19 }, -- east tornado\n        MT = { radian = -math.pi / 14, distance = 36 }\n    }\n}\n\nlocal state = data.naurCascadeSpots\nlocal bait = mySlot and state.positions[naurRole(mySlot) or \"\"]\n\nif sourcePos and newNorth and bait then\n    local headingToCenter = TensorCore.getHeadingToTarget(newNorth, state.center)\n    local targetHeading = TensorCore.convertHeading(headingToCenter + bait.radian)\n    local targetPos = TensorCore.getPosInDirection(newNorth, targetHeading, bait.distance)\n\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false)\n\n    Argus.addCircleFilled(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        0.15,\n        32,\n        0xFF00FF00,\n        nil,\n        0,\n        0,\n        0,\n        0,\n        false\n    )\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw arrow and mark role spot",
							uuid = "2684cdeb-84d8-2a91-89e0-ac5f4dc98bc6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 35.8,
				name = "[Draw] Role Spot Arrow",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -1.7999999523163,
				timerStartOffset = -10,
				uuid = "7d5b2169-0179-345a-8ec6-eb0c57480fba",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P1 - Living Liquid",
				uuid = "b52ac1da-9fb4-102c-a788-28365890f15c",
			},
			objectType = "folder",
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
							endIfUsed = true,
							gVar = "ACR_TensorRequiem3_AOE",
							gVarValue = 2,
							name = "AoE off",
							uuid = "34f4f7e8-9378-ec16-876d-1b7a0fae8a30",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P1 - Living Liquid",
				mechanicTime = 35.8,
				name = "[Misc] AoE off before dolls",
				timeRange = true,
				timelineIndex = 4,
				timerEndOffset = -6.4000000953674,
				timerStartOffset = -7.4000000953674,
				uuid = "3004fb57-b4f9-c32a-a3a3-0c0c2a61626f",
				version = 2,
			},
		},
	},
	[9] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "164dc33d-d9f0-3119-382d-ccffc8919bcd",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "066ad369-d1a6-4f8d-21b8-38dfb6aa2bb9",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Hold on Dolls",
				uuid = "a1960745-2723-1764-92b8-214c54cf5683",
				version = 2,
			},
			inheritedObjectUUID = "307aa211-a476-c069-8871-0a913e8782cf",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [2026-11-12] Normal callout (was a raid-warning banner + separate TTS); voice follows the Voice setting (TensorReactions / ACT).\nNAUR_Shotcall(\"Grab Jagd Doll\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"0872cfb6-e339-8228-bbdb-2b99d878566c",
									true,
								},
							},
							name = "Grab Jagd Doll",
							uuid = "1ff89d7b-57ad-984f-9418-cfe94c83790f",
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
							conditionLua = "return TensorCore.isDPS(TensorCore.mGetPlayer())",
							name = "is DPS",
							uuid = "0872cfb6-e339-8228-bbdb-2b99d878566c",
							version = 3,
						},
					},
				},
				mechanicTime = 39.7,
				name = "[Misc] Doll Shotcall",
				timelineIndex = 9,
				timerOffset = -5,
				uuid = "85124321-231a-a05d-8532-ad7fcb7ffab2",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- NAUR/Elinabin doll quadrants: M1 SW, M2 SE, Caster NW, Phys NE.\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    local roster, me = (NAUR_Roster or AnyoneCore.Roster), TensorCore.mGetPlayer()\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    if roster == nil then return nil end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if me and id == me.id then return me.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\nlocal newNorth = data.liquidRageNewNorth\nlocal center = { x = 100, y = 0, z = 100 }\nlocal dolls = TensorCore.entityList(\"contentid=9214\")\nlocal staticDuration = 5000\nlocal mySlot = (NAUR_Roster or AnyoneCore.Roster) and (NAUR_Roster or AnyoneCore.Roster).mySlot() or nil\nlocal drewAny = false\n\nif newNorth and dolls and mySlot then\n    local northHeading = TensorCore.getHeadingToTarget(center, newNorth)\n    local southEastHeading = northHeading - (3 * math.pi / 4)\n    -- NAUR quadrants (clockwise from the new north; a game heading turns clockwise as it decreases).\n    local targetHeadings = {\n        M1 = northHeading - (5 * math.pi / 4),\n        M2 = northHeading - (3 * math.pi / 4),\n        Caster = northHeading - (7 * math.pi / 4),\n        Phys = northHeading - (math.pi / 4)\n    }\n    local targetHeading = targetHeadings[naurRole(mySlot) or \"\"]\n\n    if targetHeading then\n        local targetPoint = TensorCore.getPosInDirection(center, targetHeading, 15)\n        local ourDollID = nil\n        local nearestDistance = math.huge\n\n        for _, doll in pairs(dolls) do\n            if doll and doll.id and doll.pos then\n                local distance = TensorCore.getDistance3d(doll.pos, targetPoint)\n                if distance < nearestDistance then\n                    nearestDistance = distance\n                    ourDollID = doll.id\n                end\n            end\n        end\n\n        local drawer = TensorCore.getMoogleDrawer()\n        if drawer then\n            for _, doll in pairs(dolls) do\n                if doll and doll.id and doll.id ~= ourDollID then\n                    drawer:addTimedCircleOnEnt(staticDuration, doll.id, 9, 0, false, false)\n                    drewAny = true\n                end\n            end\n        end\n    end\nend\n\nif drewAny then\n    self.used = true\nend",
							name = "Draw 9y circles on unassigned dolls",
							uuid = "71ff36ca-76e5-1e06-9155-d68fc70b13d0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 39.7,
				name = "[Draw] Exhaust AOEs",
				timeRange = true,
				timelineIndex = 9,
				timerStartOffset = -5,
				uuid = "9dc4428d-828e-a391-9ad8-72e450264739",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin doll quadrants: M1 SW, M2 SE, Caster NW, Phys NE.\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    local roster, me = (NAUR_Roster or AnyoneCore.Roster), TensorCore.mGetPlayer()\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    if roster == nil then return nil end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if me and id == me.id then return me.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\nlocal newNorth = data.liquidRageNewNorth\nlocal center = { x = 100, y = 0, z = 100 }\nlocal dolls = TensorCore.entityList(\"contentid=9214\")\nlocal player = TensorCore.mGetPlayer()\nlocal ourDollPos = nil\nlocal ourDollID = nil\nlocal mySlot = (NAUR_Roster or AnyoneCore.Roster) and (NAUR_Roster or AnyoneCore.Roster).mySlot() or nil\nlocal drewArrow = false\n\nif newNorth and dolls and player and mySlot then\n    local sourcePos = player.pos\n    local northHeading = TensorCore.getHeadingToTarget(center, newNorth)\n    local southEastHeading = northHeading - (3 * math.pi / 4)\n    -- NAUR quadrants (clockwise from the new north; a game heading turns clockwise as it decreases).\n    local targetHeadings = {\n        M1 = northHeading - (5 * math.pi / 4),\n        M2 = northHeading - (3 * math.pi / 4),\n        Caster = northHeading - (7 * math.pi / 4),\n        Phys = northHeading - (math.pi / 4)\n    }\n    local targetHeading = targetHeadings[naurRole(mySlot) or \"\"]\n\n    if targetHeading then\n        local targetPoint = TensorCore.getPosInDirection(center, targetHeading, 15)\n        local nearestDistance = math.huge\n\n        for _, doll in pairs(dolls) do\n            if doll and doll.id and doll.pos then\n                local targetDistance = TensorCore.getDistance3d(doll.pos, targetPoint)\n                if targetDistance < nearestDistance then\n                    nearestDistance = targetDistance\n                    ourDollID = doll.id\n                    ourDollPos = doll.pos\n                end\n            end\n        end\n\n        -- [2026-11-13] Share the assignment with \"[Doll] Target my assigned Jagd Doll\".\n        data.teaAssignedDoll = ourDollID\n        if ourDollPos then\n            local heading = TensorCore.getHeadingToTarget(sourcePos, ourDollPos)\n            local totalDistance = TensorCore.getDistance2d(sourcePos, ourDollPos)\n            local scale = math.min(1, totalDistance / 15)\n            local baseWidth = math.max(0.5, 1 * scale)\n            local tipWidth = math.max(1.5, 3 * scale)\n            local tipLength = math.max(2, 3 * scale)\n            local baseLength = totalDistance - tipLength\n\n            if baseLength > 1 then\n                local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n                if arrowDrawer then\n                    naurSty(arrowDrawer):addArrow(\n                        sourcePos.x, sourcePos.y, sourcePos.z,\n                        heading,\n                        baseLength, baseWidth, tipLength, tipWidth,\n                        false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n                    )\n                    drewArrow = true\n                end\n            end\n        end\n    end\nend\n\nif drewArrow then\n    self.used = true\nend",
							name = "Draw player-to-assigned-doll arrow",
							uuid = "653ed71b-6c33-3011-ac7b-387295933f45",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				mechanicTime = 39.7,
				name = "[Draw] Doll Arrow",
				timeRange = true,
				timelineIndex = 9,
				timerStartOffset = -5,
				uuid = "6271233a-2266-8f78-b8cd-cba50c6f8ef3",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "28cf6746-1a2e-1524-ad97-6a0db5f36f0d",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "542956ae-fa17-11f2-bc0d-a108257f0930",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local p=TensorCore.mGetPlayer();if not p then return end\nlocal s=data.tea_lpdu_doll\nif not s then\n s={};data.tea_lpdu_doll=s\n function s.clear() if s.shape then Argus.deleteTimedShape(s.shape);s.shape=nil end end\n function s.log(reason,hp,intended)\n  local now=Now();local key=reason..\":\"..tostring(intended)\n  if s.logKey~=key or now-(s.logAt or 0)>=1500 then\n   TensorCore.timelineLogToFile(string.format(\"[TEA doll return] decision=%s own=%s hp=%s current=%s intended=%s latched=%s confirmed=%s\\n\",reason,tostring(s.doll),tostring(hp),tostring(TensorCore.mGetPlayer().targetid),tostring(intended),tostring(s.returnReady),tostring(s.confirmed)))\n   s.logKey=key;s.logAt=now\n  end\n end\nend\nif s.done then self.used=true;return end\nif not s.doll then\n local found\n for _,t in pairs(Argus.getTethersOnEnt(p.id)) do\n  local e=t.partnerid and TensorCore.mGetEntity(t.partnerid)\n  if e and e.contentid==9214 then\n   if found and found~=e.id then s.log(\"ambiguous tether\");self.used=true;return end\n   found=e.id\n  end\n end\n if not found then s.log(\"waiting own tether\");self.used=true;return end\n s.doll=found;s.log(\"assigned from personal tether\")\nend\nlocal doll=TensorCore.mGetEntity(s.doll)\nif not doll or not doll.hp or doll.hp.current<=0 then s.clear();s.done=true;s.log(\"own doll departed\");self.used=true;return end\nlocal hp=doll.hp.percent\nif type(hp)~=\"number\" then s.log(\"waiting HP\");return end\nlocal colour=hp>30 and \"green\" or \"red\"\nif s.colour~=colour then\n s.clear()\n local color=colour==\"green\" and 0x8800FF00 or 0x880000FF\n local drawer=TensorCore.getStaticDrawer(color,2,1)\n s.shape=drawer:addTimedCircleOnEnt(math.max(300,(65-TensorReactions_CurrentTimer)*1000),s.doll,1,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n if s.shape then s.colour=colour end\nend\nif hp <= 24.9 then s.returnReady=true end\nif s.returnReady and not s.confirmed then\n -- NAUR: R1/R2 (by Party Roster slot) swap to the Liquid Hand, everyone else to Living Liquid.\n local roster=AnyoneCore and (NAUR_Roster or AnyoneCore.Roster)\n local slot=roster and roster.current() and roster.mySlot()\n local toHand=slot==\"R1\" or slot==\"R2\"\n local cid=toHand and 9212 or 9211\n local model=toHand and 11336 or 11335\n local label=toHand and \"Liquid Hand\" or \"Living Liquid\"\n local boss=s.boss and TensorCore.mGetEntity(s.boss)\n if not boss or boss.contentid~=cid or not boss.targetable or not boss.hp or boss.hp.current<=0 then\n  boss=nil\n  for _,e in pairs(TensorCore.entityList(\"contentid=\"..cid)) do\n   if e.id and Argus.getEntityModel(e.id)==model and e.targetable and e.attackable and e.hp and e.hp.current>0 then boss=e;s.boss=e.id;break end\n  end\n end\n if not boss then s.log(\"blocked \"..label..\" unavailable\",hp);self.used=true;return end\n if p.targetid==boss.id then\n  s.confirmed=true;s.log(s.requestAt and \"confirmed target change\" or \"already on \"..label,hp,boss.id)\n elseif not s.requestAt or Now()-s.requestAt>=300 then\n  Player:SetTarget(boss.id);s.requestAt=Now();s.log(\"target request sent\",hp,boss.id)\n end\nend\nself.used=true",
							name = "Own tethered doll - Colour and swap target at 24.9%",
							uuid = "7ad5c6cb-c451-db92-9426-cf807c1a7234",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 39.7,
				name = "Own tethered doll - Colour and swap target at 24.9%",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 9,
				timerEndOffset = 25.299999237061,
				timerStartOffset = -9.6999998092651,
				uuid = "962f4509-471c-d942-a26c-2cfa3ad4aa9c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=eventArgs.oldData and eventArgs.oldData.tea_lpdu_doll\nif s and s.shape then Argus.deleteTimedShape(s.shape) end\nself.used=true",
							name = "Own doll - Wipe cleanup",
							uuid = "a3a73b4c-eec7-393a-aec0-43f1d72f5ab5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 9,
				loop = true,
				mechanicTime = 39.7,
				name = "Own doll - Wipe cleanup",
				timeRange = true,
				timelineIndex = 9,
				timerEndOffset = 1460.3000488281,
				timerStartOffset = -39.700000762939,
				uuid = "c5b3777d-b636-9899-ab3c-159b7efa9a2f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"add auto-target to the doll that was assigned to each role\" = the doll \"[Draw] Doll Arrow\" points at\n-- (data.teaAssignedDoll; NAUR M1 SW, M2 SE, Caster NW, Phys NE; tanks/healers have none).\n-- \"target the dolls only once and done\": as soon as you are on your doll this never targets again (retries every 0.3 s\n-- only until the target change lands).\nlocal st = data.teaDollTarget\nif not st then st = {}; data.teaDollTarget = st end\nif st.done then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal roster = NAUR_Roster or (AnyoneCore and AnyoneCore.Roster)\nlocal slot = roster and roster.mySlot()\nif slot ~= \"M1\" and slot ~= \"M2\" and slot ~= \"R1\" and slot ~= \"R2\" then return end\nlocal id = data.teaAssignedDoll\nlocal doll = id and TensorCore.mGetEntity(id)\nif not doll or not doll.targetable or not doll.hp or (doll.hp.current or 0) <= 0 then return end\nlocal cur = Player:GetTarget()\nif cur and cur.id == doll.id then st.done = true; return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(doll.id)\nself.used = true\n",
							name = "Target my NAUR doll",
							uuid = "602c9130-b0e7-df0c-8819-423e5615d778",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"e11f19fd-feaf-7f65-b32c-bfd293398ff4",
									true,
								},
							},
							name = "Stop casting + Stop Everything",
							stopAllActions = true,
							stopCasting = true,
							uuid = "8961cc41-adca-6d7a-bfb9-1d186d75ce63",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"97009cae-e3a3-5035-8ad8-d9c5020349b3",
									true,
								},
							},
							name = "Resume Everything",
							resumeAllActions = true,
							uuid = "e0b7fde7-c0a7-c2f6-8328-e388303d8ef4",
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
							conditionLua = "-- [2026-11-13] User: \"if a targeted doll is below [24.9%], interrupt cast and stop actions\". Same cut-off as\n-- \"Feed Doll to Living Liquid\". True for one frame when it starts (the flag makes Stop Everything fire once).\n-- Movement is not stopped.\nlocal st = data.teaDollStop\nif not st then st = {}; data.teaDollStop = st end\nif st.stopped or FFXIV_Common_BotRunning ~= true then return false end\nlocal t = Player:GetTarget()\nif t and t.contentid == 9214 and t.hp and (t.hp.current or 0) > 0 and t.hp.percent <= 24.9 then\n    st.stopped = true\n    return true\nend\nreturn false",
							name = "Doll at 24.9%: stop",
							uuid = "e11f19fd-feaf-7f65-b32c-bfd293398ff4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- [2026-11-13] Resume once my target is no longer a Jagd Doll at <= 24.9% (swapped, fed, dead or untargetable).\n-- Safety: always resume at TL 64.5, before this reaction's window ends, so nothing stays stopped.\nlocal st = data.teaDollStop\nif not st or not st.stopped then return false end\nlocal t = Player:GetTarget()\nlocal low = t and t.contentid == 9214 and t.targetable ~= false and t.hp and (t.hp.current or 0) > 0 and t.hp.percent <= 24.9\nif low and (TensorReactions_CurrentTimer or 0) < 64.5 then return false end\nst.stopped = false\nreturn true",
							name = "Doll swapped or gone: resume",
							uuid = "97009cae-e3a3-5035-8ad8-d9c5020349b3",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 39.7,
				name = "[Doll] Target my assigned Jagd Doll + stop at 24.9%",
				timeRange = true,
				timelineIndex = 9,
				timerEndOffset = 25.3,
				timerStartOffset = -5.2,
				uuid = "fc7a139a-d247-fc65-9394-26101a28bbdc",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "c7c8c3d5-bb79-1585-996e-ae14f704036a",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Standard Step",
				uuid = "9bf67fa5-64be-1c3f-a528-1bd5d3141396",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P1",
				uuid = "0a3d1c42-ce26-156a-8ea7-c2672a40196e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"detect and change the role of m1/m2 in the roster if it was wrong based on positions\" (nobody says who\n-- is M1/M2, so the roster guessed by party-list order). NAUR doll quadrants: M1 SW, M2 SE of the new north. If the roster's\n-- M1 is clearly in M2's quadrant AND its M2 clearly in M1's, for 1 s, swap M1/M2 in the NAUR roster, save it, and /echo it.\nlocal R = NAUR_Roster\nif not R or not R.state or not R.records or not R.slots then self.used = true return end\nlocal now = Now()\nlocal st = data.teaMeleeSeat\nif st and st.at and now - st.at > 60000 then st = nil end -- a new pull\nif not st then st = { at = now }; data.teaMeleeSeat = st end\nif st.done then self.used = true return end\nlocal s = R.state()\nlocal north = data.liquidRageNewNorth\nif not s or not north then return end\nlocal center = { x = 100, y = 0, z = 100 }\nlocal N = TensorCore.getHeadingToTarget(center, north)\nlocal H1, H2 = N - (5 * math.pi / 4), N - (3 * math.pi / 4) -- same headings as \"[Draw] Doll Arrow\"\nlocal function diff(a, b) local d = (a - b) % (2 * math.pi) if d > math.pi then d = 2 * math.pi - d end return d end\nlocal function ent(slot)\n    local row = s.bySlot[slot]\n    if not row then return nil end\n    local me = TensorCore.mGetPlayer()\n    if me and me.id == row.id then return me end\n    return TensorCore.mGetEntity(row.id)\nend\nlocal a, b = ent(\"M1\"), ent(\"M2\")\nif not (a and b and a.pos and b.pos) then return end\nif TensorCore.getDistance2d(center, a.pos) < 3 or TensorCore.getDistance2d(center, b.pos) < 3 then st.since, st.kind = nil, nil return end\nlocal ha, hb = TensorCore.getHeadingToTarget(center, a.pos), TensorCore.getHeadingToTarget(center, b.pos)\nlocal margin = math.rad(20)\nlocal kind\nif diff(ha, H2) + margin < diff(ha, H1) and diff(hb, H1) + margin < diff(hb, H2) then\n    kind = \"swap\"\nelseif diff(ha, H1) + margin < diff(ha, H2) and diff(hb, H2) + margin < diff(hb, H1) then\n    kind = \"ok\"\nend\nif kind ~= st.kind then st.kind, st.since = kind, now return end\nif not kind or now - st.since < 1000 then return end\nst.done, st.at = true, now\nif kind == \"ok\" then self.used = true return end\nlocal rec = {}\nfor _, slot in ipairs(R.slots) do rec[slot] = s.bySlot[slot].key end\nrec.M1, rec.M2 = rec.M2, rec.M1\nR.records[s.party] = rec\nR.save()\nR.cache = nil\nlocal function label(slot)\n    local row = s.bySlot[slot]\n    local job = row and row.job and TensorCore.getJobNameByID(row.job)\n    return (job or \"?\") .. \" (\" .. tostring(row and row.name or \"?\") .. \")\"\nend\nTensorCore.sendParsedChatMessage(\"/e [NAUR Roster] Swapped M1/M2 from the doll spots: \" .. label(\"M2\") .. \" is now M1, \" .. label(\"M1\") .. \" is now M2.\")\nself.used = true\n",
							name = "Check M1/M2 against the doll quadrants",
							uuid = "d95e17be-aa3a-f2ea-9ea4-5677a052f02d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P1",
				eventType = 12,
				loop = true,
				mechanicTime = 39.7,
				name = "[Roster] Seat M1/M2 from the doll spots",
				timeRange = true,
				timelineIndex = 9,
				timerEndOffset = 3,
				timerStartOffset = -0.5,
				uuid = "8b3cb6e3-217f-e590-aeeb-9d8aa5517e4c",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "6e51dde7-43d5-6843-2317-30497d572277",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[11] = 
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
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [2026-11-12] Normal callout (was a raid-warning banner + separate TTS); voice follows the Voice setting (TensorReactions / ACT).\nNAUR_Shotcall(\"Feed Doll to Living Liquid\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"ee14b4c9-9b51-dcd5-8594-fe3ac3643dea",
									true,
								},
								
								{
									"e8d95e61-d7d4-ea78-b32b-951c56630172",
									true,
								},
							},
							endIfUsed = true,
							name = "Feed Doll to Living Liquid",
							uuid = "eeb281f0-b505-32a3-bd1e-224a902b28da",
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
							conditionLua = "return TensorCore.isDPS(TensorCore.mGetPlayer())",
							name = "Is DPS",
							uuid = "ee14b4c9-9b51-dcd5-8594-fe3ac3643dea",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local player = TensorCore.mGetPlayer()\nif not player then\n    return false\nend\n-- NAUR: melee feed after the first Exhaust (39.7), ranged after the second (50.3). By roster slot, since a\n-- caster can play a melee slot: R1/R2 are the ranged.\nlocal slot = (NAUR_Roster or AnyoneCore.Roster) and (NAUR_Roster or AnyoneCore.Roster).mySlot()\nlocal ranged = slot == \"R1\" or slot == \"R2\"\nif TensorReactions_CurrentTimer < (ranged and 50.6 or 40) then\n    return false\nend\n\nlocal tethers = Argus.getTethersOnEnt(player.id)\nif not tethers then\n    return false\nend\n\nfor _, tether in pairs(tethers) do\n    local partner = tether.partnerid and TensorCore.mGetEntity(tether.partnerid)\n    if partner and partner.contentid == 9214 and partner.hp and partner.hp.percent <= 24.9 then\n        return true\n    end\nend\n\nreturn false",
							name = "Tethered Jagd Doll <= 24.9% HP",
							uuid = "e8d95e61-d7d4-ea78-b32b-951c56630172",
							version = 3,
						},
					},
				},
				mechanicTime = 42.8,
				name = "[Misc] Feed Doll to Living Liquid",
				timeRange = true,
				timelineIndex = 11,
				timerEndOffset = 10,
				timerStartOffset = -10,
				uuid = "fcee0b9a-7400-c290-b18d-c53fdc9ef25a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P1 - Living Liquid",
				uuid = "8f872ea5-f505-29c4-89f1-f5f31a3baf46",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Mark the orb itself, following its live position until it disappears.\nlocal drawer\nfor _, orb in pairs(TensorCore.entityList(\"contentid=9215\") or {}) do\n    if orb.pos and Argus.isEntityVisible(orb) then\n        drawer = drawer or TensorCore.getStaticDrawer(0xE04090FF, 2)\n        drawer:addCircle(orb.pos.x, orb.pos.y, orb.pos.z, 1.6, false, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\n    end\nend\nself.used = true\n",
							name = "Embolus - Orb marker (first)",
							uuid = "c5d9d465-ca43-bbd6-8e16-ecb5bb643d12",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P1 - Living Liquid",
				eventType = 12,
				loop = true,
				mechanicTime = 42.8,
				name = "Embolus - Orb marker (first)",
				timeRange = true,
				timelineIndex = 11,
				timerEndOffset = 24,
				timerStartOffset = -3,
				uuid = "72ef2d73-db1a-c214-851c-8f1b31fdcc2e",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "05801b89-6b21-f285-279f-a1a7f38bc499",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- NAUR: the ranged are R1/R2 by roster slot (a caster can play a melee slot).\nlocal dolls = TensorCore.entityList(\"contentid=9214\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal staticDuration = 5000\nlocal drewAny = false\n\nif dolls and party and drawer then\n    for _, doll in pairs(dolls) do\n        if doll and doll.id then\n            local tethers = Argus.getTethersOnEnt(doll.id)\n            local rangedTarget = nil\n\n            if tethers then\n                for _, tether in pairs(tethers) do\n                    local targetID = tether and tether.targetid\n                    if targetID then\n                        for _, member in pairs(party) do\n                            if member and member.id == targetID and roster and (roster.slotOf(member.id) == \"R1\" or roster.slotOf(member.id) == \"R2\") then\n                                rangedTarget = member\n                                break\n                            end\n                        end\n                    end\n\n                    if rangedTarget then\n                        break\n                    end\n                end\n            end\n\n            if rangedTarget then\n                d(string.format(\"[Draw Exhaust AOEs] drawing 9y circle on doll %s tethered to ranged DPS %s\", tostring(doll.id), tostring(rangedTarget.id)))\n                drawer:addTimedCircleOnEnt(staticDuration, doll.id, 9, 0, false, false)\n                drewAny = true\n            end\n        end\n    end\nelse\n    d(\"[Draw Exhaust AOEs] draw skipped: missing dolls, party, or Moogle drawer\")\nend\n\nif drewAny then\n    self.used = true\nend",
							name = "Draw 9y circles on ranged-tethered dolls",
							uuid = "8adc23c4-1fdb-cdb5-9078-59dca8643c11",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 50.3,
				name = "[Draw] Exhaust AOEs",
				timeRange = true,
				timelineIndex = 12,
				timerStartOffset = -5,
				uuid = "7052b735-eb40-4b39-ba2c-3f5fb3ecbab1",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "eb0d9534-915a-9780-c858-0eea3bd87104",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local livingLiquid = TensorCore.getEntityByGroup(\"ContentID\", { contentid = 9211 })\nlocal liquidHand = TensorCore.getEntityByGroup(\"ContentID\", { contentid = 9212 })\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif drawer and livingLiquid and livingLiquid.id and livingLiquid.targetid then\n    local target = TensorCore.mGetEntity(livingLiquid.targetid)\n    if target then\n        drawer:addTimedConeOnEnt(5000, livingLiquid.id, 12, math.pi / 2, target.id, 0, false, false)\n    end\nend\n\nif drawer and liquidHand and liquidHand.id and liquidHand.targetid then\n    local target = TensorCore.mGetEntity(liquidHand.targetid)\n    if target then\n        drawer:addTimedConeOnEnt(5000, liquidHand.id, 12, math.pi / 2, target.id, 0, false, false)\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Fluid Swing and Fluid Strike cones",
							uuid = "abf49dbb-c9b9-0c93-9a57-6c2c7443a2a7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 56.7,
				name = "[Draw] Fluid Swing/Strike",
				timeRange = true,
				timelineIndex = 13,
				timerStartOffset = -5,
				uuid = "b1bd4000-0fda-ec3f-9d9e-f032e46de76a",
				version = 2,
			},
		},
	},
	[15] = 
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
							actionLua = "local livingLiquids = TensorCore.entityList(\"contentid=9211\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal livingLiquid = nil\n\nif livingLiquids then\n    for _, entity in pairs(livingLiquids) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity) then\n            livingLiquid = entity\n            break\n        end\n    end\nend\n\nif livingLiquid and party and drawer then\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            local heading = TensorCore.getHeadingToTarget(livingLiquid.pos, player.pos)\n            drawer:addCone(\n                livingLiquid.pos.x,\n                livingLiquid.pos.y,\n                livingLiquid.pos.z,\n                40,\n                math.pi / 6,\n                heading,\n                false\n            )\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones on all players",
							uuid = "81d1bc5a-6a90-4c30-8a92-2e4e965f36d6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 69.8,
				name = "[Draw] Protean Waves 1",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = -2.9000000953674,
				timerStartOffset = -5,
				uuid = "e5390239-6a59-3849-b728-ec56f8af556c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal sourcePos = player and player.pos\nlocal newNorth = data.liquidRageNewNorth\nlocal baitDistance\n\nif mySlot == \"T1\" or mySlot == \"T2\" then\n    baitDistance = 22\nelseif mySlot == \"M1\" or mySlot == \"M2\"\n    or mySlot == \"H1\" or mySlot == \"H2\"\n    or mySlot == \"R1\" or mySlot == \"R2\" then\n    baitDistance = 13\nend\n\nif sourcePos and newNorth and baitDistance then\n    data.proteanWave1BaitArrow69 = data.proteanWave1BaitArrow69 or {\n        center = { x = 100, y = 0, z = 100 }\n    }\n\n    local center = data.proteanWave1BaitArrow69.center\n    local headingToCenter = TensorCore.getHeadingToTarget(newNorth, center)\n    local targetPos = TensorCore.getPosInDirection(newNorth, headingToCenter, baitDistance)\n\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            flags\n        )\n    end\n\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n\n    Argus.addCircleFilled(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        0.15,\n        32,\n        0xFF00FF00,\n        nil,\n        0,\n        0,\n        0,\n        0,\n        false,\n        flags\n    )\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Protean Wave 1 bait arrow",
							uuid = "f1711690-cd20-f761-a1eb-c20466e821fa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 69.8,
				name = "[Draw] Protean Wave 1 Bait Arrow",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = -2.9000000953674,
				timerStartOffset = -9,
				uuid = "2f9989b5-bb97-2794-91f7-61f7ec927ec6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "c73adba1-fa92-a0fc-be75-7098e3f03cfe",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal s=data.tea_lpdu_protean_moves\nif not s then s={};data.tea_lpdu_protean_moves=s end\nif not s[\"move67\"] then\n s[\"move67\"] = true\n NAUR_Shotcall(\"Move\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n TensorCore.timelineLogToFile(\"[TEA protean] move67 AOE-created, move cue\\n\")\nend\nself.used=true",
							conditions = 
							{
								
								{
									"c2f0eeda-b192-3769-9193-b559d77cec6d",
									true,
								},
							},
							name = "Proteans dropped - Move 67",
							uuid = "d0cb3275-dfe9-507b-b245-5d458cbec355",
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
							conditionLua = "return eventArgs.aoeID==18468 and eventArgs.contentID==9211",
							dequeueIfLuaFalse = true,
							name = "Baited visible cone created",
							uuid = "c2f0eeda-b192-3769-9193-b559d77cec6d",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 69.8,
				name = "Proteans dropped - Move 67",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 1.2000000476837,
				timerStartOffset = -5.8000001907349,
				uuid = "7b77d9d9-2288-ede0-956e-97ff46caa573",
				version = 2,
			},
		},
	},
	[17] = 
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin protean bait spot (wtfdig.info/ultimates/tea#naur, Living Liquid; spots measured from its pictures).\n-- Spots are x east / z south of the arena centre with the new north (the open side after Cascade) up.\nlocal SPOTS = { M1 = { -3, 0 }, M2 = { 3, 0 }, MT = { 2.4, 2.4 }, OT = { -2.4, 2.4 }, Regen = { -5.6, -8.3 }, Caster = { -5.6, -8.3 }, Shield = { 5.5, -8.3 }, Phys = { 5.5, -8.3 } }\nlocal LATE, LATE_SPOTS = nil, nil\n\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal newNorth = data.liquidRageNewNorth\n\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if player and id == player.id then return player.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\n\nlocal function toWorld(x, z, y)\n    local b = math.atan2(newNorth.x - 100, 100 - newNorth.z)\n    local ex, ez = math.cos(b), math.sin(b)\n    local nx, nz = math.sin(b), -math.cos(b)\n    return { x = 100 + x * ex - z * nx, y = y, z = 100 + x * ez - z * nz }\nend\n\nlocal role = mySlot and naurRole(mySlot)\nlocal table_ = (LATE and TensorReactions_CurrentTimer >= LATE) and LATE_SPOTS or SPOTS\nlocal spot = role and table_[role]\nlocal sourcePos = player and player.pos\nif sourcePos and newNorth and spot then\n    local targetPos = toWorld(spot[1], spot[2], sourcePos.y)\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n        naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, heading, baseLength, baseWidth, tipLength, tipWidth, false, flags)\n    end\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n    Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw Protean Wave 2 bait arrow",
							uuid = "0ae15df4-3e1e-b88f-91af-54ac2889de48",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 71.9,
				name = "[Draw] Protean Wave 2 Bait Arrow",
				timeRange = true,
				timelineIndex = 17,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -5,
				uuid = "9d8cf148-8dfb-40e4-8ca5-20e691ace819",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local livingLiquids = TensorCore.entityList(\"contentid=9211\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal livingLiquid = nil\n\nif livingLiquids then\n    for _, entity in pairs(livingLiquids) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity) then\n            livingLiquid = entity\n            break\n        end\n    end\nend\n\nif livingLiquid and drawer then\n    drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, livingLiquid.pos.h, false)\nend\n\nif livingLiquid and party and drawer then\n    local players = {}\n\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            players[#players + 1] = player\n        end\n    end\n\n    table.sort(players, function(a, b)\n        return TensorCore.getDistance3d(livingLiquid.pos, a.pos) < TensorCore.getDistance3d(livingLiquid.pos, b.pos)\n    end)\n\n    local playerCount = math.min(4, #players)\n    for i = 1, playerCount do\n        local player = players[i]\n        local heading = TensorCore.getHeadingToTarget(livingLiquid.pos, player.pos)\n        drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, heading, false)\n    end\n\n    local furthestStart = math.max(1, #players - 3)\n    for i = furthestStart, #players do\n        local player = players[i]\n        drawer:addCircle(player.pos.x, player.pos.y, player.pos.z, 5, false)\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones on 4 closest players",
							uuid = "6c8c5923-8556-115d-ac23-93ec0f4238f9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 71.9,
				name = "[Draw] Protean Waves 2",
				timeRange = true,
				timelineIndex = 17,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1.25,
				uuid = "d42aab18-c202-238f-9dee-497630b63d8c",
				version = 2,
			},
		},
	},
	[19] = 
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
							actionLua = "local livingLiquids = TensorCore.entityList(\"contentid=9211\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal livingLiquid = nil\n\nif livingLiquids then\n    for _, entity in pairs(livingLiquids) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity) then\n            livingLiquid = entity\n            break\n        end\n    end\nend\n\nif livingLiquid and drawer then\n    drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, livingLiquid.pos.h, false)\nend\n\nif livingLiquid and party and drawer then\n    local players = {}\n\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            players[#players + 1] = player\n        end\n    end\n\n    table.sort(players, function(a, b)\n        return TensorCore.getDistance3d(livingLiquid.pos, a.pos) < TensorCore.getDistance3d(livingLiquid.pos, b.pos)\n    end)\n\n    local playerCount = math.min(4, #players)\n    for i = 1, playerCount do\n        local player = players[i]\n        local heading = TensorCore.getHeadingToTarget(livingLiquid.pos, player.pos)\n        drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, heading, false)\n    end\n\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones on 4 closest players",
							uuid = "a3fa6c67-2c53-d33d-aad0-bfdc9aa5586e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 75,
				name = "[Draw] Protean Waves 3",
				timeRange = true,
				timelineIndex = 19,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1.25,
				uuid = "95cc6414-8200-8ff5-9686-6fb304edf075",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin protean bait spot (wtfdig.info/ultimates/tea#naur, Living Liquid; spots measured from its pictures).\n-- Spots are x east / z south of the arena centre with the new north (the open side after Cascade) up.\nlocal SPOTS = { Regen = { -2.6, -2.7 }, Shield = { 3.1, -2.7 }, Caster = { -3.6, 0 }, Phys = { 3.9, 0 }, OT = { -4, 4.3 }, MT = { 3.7, 4.3 }, M1 = { -4.7, 5.5 }, M2 = { 4.7, 5.9 } }\nlocal LATE, LATE_SPOTS = nil, nil\n\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal newNorth = data.liquidRageNewNorth\n\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if player and id == player.id then return player.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\n\nlocal function toWorld(x, z, y)\n    local b = math.atan2(newNorth.x - 100, 100 - newNorth.z)\n    local ex, ez = math.cos(b), math.sin(b)\n    local nx, nz = math.sin(b), -math.cos(b)\n    return { x = 100 + x * ex - z * nx, y = y, z = 100 + x * ez - z * nz }\nend\n\nlocal role = mySlot and naurRole(mySlot)\nlocal table_ = (LATE and TensorReactions_CurrentTimer >= LATE) and LATE_SPOTS or SPOTS\nlocal spot = role and table_[role]\nlocal sourcePos = player and player.pos\nif sourcePos and newNorth and spot then\n    local targetPos = toWorld(spot[1], spot[2], sourcePos.y)\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n        naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, heading, baseLength, baseWidth, tipLength, tipWidth, false, flags)\n    end\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n    Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw Protean Wave 3 bait arrow",
							uuid = "d1ef528d-81e7-86fb-85b1-04ab88c05a18",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 75,
				name = "[Draw] Protean Wave 3 Bait Arrow",
				timeRange = true,
				timelineIndex = 19,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -2.7999999523163,
				uuid = "e3a9c50c-e9da-5545-9993-873d8f477adb",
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
				name = "TEA NAUR DPS Mitigation",
				uuid = "9a1449bc-2054-ce10-c264-f1c6d42ae60c",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "de994d82-a4e1-8f4e-4834-00b086163212",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "[rDPS] Raid Mitigation",
				uuid = "46240789-a8ba-715b-8dd1-dbb68971b475",
				version = 2,
			},
			inheritedObjectUUID = "fa07daef-0d20-d0ea-b2cf-90066e4c3fd7",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "66bf2137-ccf2-a254-913e-81d9e8d92497",
				version = 2,
			},
			inheritedObjectUUID = "83bc85e9-db25-3e99-83b1-eb48f5a94772",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "0e41efe9-12a8-67b9-a1e7-7a031c178e36",
				version = 2,
			},
			inheritedObjectUUID = "c8f9bd1a-918a-0f83-aa97-1d8128a7126a",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[21] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "32f527bf-5390-261b-e750-aef5582f8c8f",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local rages = TensorCore.entityList(\"contentid=9213\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif rages and drawer then\n    for _, rage in pairs(rages) do\n        if rage and rage.id then\n            local tethers = Argus.getTethersOnEnt(rage.id)\n            if tethers then\n                for _, tether in pairs(tethers) do\n                    if tether and tether.targetid then\n                        local target = TensorCore.mGetEntity(tether.targetid)\n                        if target and target.pos then\n                            drawer:addCircle(target.pos.x, target.pos.y, target.pos.z, 5, false)\n                        end\n                    end\n                end\n            end\n        end\n    end\nend\n\nself.used = true",
							name = "Draw 5y Drainage circles",
							uuid = "34997bce-47cf-2489-93ae-a64afa79688f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 86.6,
				name = "[Draw] Drainage Tankbuster",
				timeRange = true,
				timelineIndex = 21,
				timerStartOffset = -7,
				uuid = "222eb4fa-5df8-9341-bc18-ae9621c28f79",
				version = 2,
			},
		},
	},
	[23] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "ab1c99c5-e882-7f09-28f4-263bcb6b3fd5",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "f5e5f341-114f-443d-5015-67f3831b6bd1",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.liquidRageNewNorth = nil\nself.used = true",
							endIfUsed = true,
							name = "Clear New North",
							uuid = "906d64cf-4baa-47fe-aa5e-c50fe91492aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 91.7,
				name = "[Misc] Clear New North",
				timelineIndex = 23,
				uuid = "2025aa5e-1a55-d011-a07e-3010ef466d6f",
				version = 2,
			},
		},
	},
	[24] = 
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
							actionLua = "if data.liquidRageNewNorth then\n  self.used = true\n  return\nend\n\nlocal center = { x = 100, y = 0, z = 100 }\nlocal rages = TensorCore.entityList(\"contentid=9213\")\nlocal visible = {}\n\nfor _, entity in pairs(rages) do\n  if entity and Argus.isEntityVisible(entity) then\n    visible[#visible + 1] = entity\n  end\nend\n\nif #visible < 3 then\n  return\nend\n\nlocal occupied = {}\nlocal step = math.pi / 4\nlocal spawnParity\n\nfor _, entity in ipairs(visible) do\n  local heading = TensorCore.getHeadingToTarget(center, entity.pos)\n  local slot = math.floor((heading / step) + 0.5) % 8\n  occupied[slot] = true\n\n  local parity = slot % 2\n  if spawnParity == nil then\n    spawnParity = parity\n  elseif spawnParity ~= parity then\n    return\n  end\nend\n\nlocal freeSlot\nfor slot = spawnParity, 7, 2 do\n  if not occupied[slot] then\n    freeSlot = slot\n    break\n  end\nend\n\nif freeSlot then\n  local northHeading = freeSlot * step\n  local textPosition = TensorCore.getPosInDirection(center, northHeading, 18)\n  data.liquidRageNewNorth = textPosition\n  AnyoneCore.addTimedWorldText(25000, \"New North\", textPosition, 0xFFFFFFFF, true, 1.5)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"73879d8b-258a-cd03-b760-5fa022b2a5f9",
									true,
								},
								
								{
									"a6e1804b-2811-7fb0-8b95-36fc82b48f73",
									true,
								},
								
								{
									"5e8a8433-991d-ca2d-a18e-e4fc9d3f18d2",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw New North",
							uuid = "67dc5db5-b1aa-8f36-93b9-d126934c015f",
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
							eventArgOptionType = 2,
							eventEntityContentID = 9213,
							name = "Liquid Rage",
							uuid = "73879d8b-258a-cd03-b760-5fa022b2a5f9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventBoolValue = 2,
							name = "Was Visible: False",
							uuid = "a6e1804b-2811-7fb0-8b95-36fc82b48f73",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 3,
							name = "Is Visible: True",
							uuid = "5e8a8433-991d-ca2d-a18e-e4fc9d3f18d2",
							version = 3,
						},
					},
				},
				eventType = 22,
				mechanicTime = 95.9,
				name = "[Draw] New North",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 5,
				timerStartOffset = -5,
				uuid = "9294c484-5472-3d3a-ae38-dc9bb48cbc99",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P1 - Living Liquid",
				uuid = "850c163b-02e8-9506-a44f-308c5f9649b6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\n-- Healers can Esuna, and Bard can use The Warden's Paean.\nif not player or (not TensorCore.isHealer(player) and player.job ~= 23) then return end\nlocal timers = data.teaThrottleTimers or {}\ndata.teaThrottleTimers = timers\nlocal party = TensorCore.getEntityGroupList(\"Party\", \"Number\") or {}\nparty[player.id] = player\nlocal active = {}\nfor _, member in pairs(party) do\n    if member.id and not active[member.id] and member.hp and member.hp.current > 0 then\n        local buff = TensorCore.getBuff(member, 700)\n        if buff and buff.duration and buff.duration > 0 then\n            active[member.id] = true\n            if not timers[member.id] then\n                timers[member.id] = AnyoneCore.addWorldTextCountdownOnEnt(\n                    math.floor(buff.duration * 1000), member.id,\n                    0xFF40B8FF, true, 1.3, 2.7, 0, \"Throttle \")\n            end\n        end\n    end\nend\nfor id, text in pairs(timers) do\n    if not active[id] then\n        AnyoneCore.removeTimedWorldText(text)\n        timers[id] = nil\n    end\nend\nself.used = true\n",
							name = "Throttle - Cleanser countdowns",
							uuid = "962093fd-32c3-f508-a43e-4d97a3f66111",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P1 - Living Liquid",
				loop = true,
				mechanicTime = 95.9,
				name = "Throttle - Cleanser countdowns",
				throttleTime = 150,
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 23,
				timerStartOffset = -3,
				uuid = "34e3ab36-6829-7c9f-8603-dd76b927f25f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "for _, text in pairs(data.teaThrottleTimers or {}) do\n    AnyoneCore.removeTimedWorldText(text)\nend\ndata.teaThrottleTimers = nil\nself.used = true\n",
							name = "Throttle - Wipe cleanup",
							uuid = "6c319ca1-68fe-9358-9dff-8ddee212cb70",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P1 - Living Liquid",
				eventType = 9,
				mechanicTime = 95.9,
				name = "Throttle - Wipe cleanup",
				timeRange = true,
				timelineIndex = 24,
				timerStartOffset = -110,
				uuid = "dac5ac06-1b89-c4b8-9719-6b02cd7ca335",
				version = 2,
			},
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
									"622b0634-5b03-3fea-b051-7546a44e7d0f",
									true,
								},
							},
							gVar = "ACR_TensorRequiem4_Hotbar_PaeanMouse",
							name = "Warden's Paean",
							targetType = "Event Entity",
							uuid = "9cf439eb-b9f6-99f5-a827-156c592de5e2",
							variableIsHover = true,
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
							conditionLua = "local config = TEA_LPDU_Config\nif not config or config.values.autoThrottlePaean ~= true or eventArgs.kind ~= \"Gain\" or eventArgs.buffID ~= 700 then return false end\nlocal player = TensorCore.mGetPlayer()\nif not player or player.job ~= 23 or not player.pos then return false end\nlocal targetID = eventArgs.entityID\nlocal recipient\nif targetID == player.id then\n    recipient = player\nelse\n    for _, member in pairs(TensorCore.getEntityGroupList(\"Party\", \"Number\") or {}) do\n        if member.id == targetID then\n            recipient = member\n            break\n        end\n    end\nend\nlocal reason\nif not recipient or not recipient.pos or not recipient.hp or recipient.hp.current <= 0 then\n    reason = \"recipient unavailable\"\nelseif TensorCore.getDistance2d(player.pos, recipient.pos) > 30 then\n    reason = \"out of range\"\nelseif not TensorCore.hasBuff(recipient, 700) then\n    reason = \"Throttle absent\"\nelse\n    reason = \"eligible for Paean request\"\nend\n\nlocal decisions = data.teaThrottlePaeanDecisions or {}\ndata.teaThrottlePaeanDecisions = decisions\nif decisions[targetID] ~= reason then\n    decisions[targetID] = reason\n    TensorCore.timelineLogToFile(\"[TEA Paean] Recipient \" .. tostring(targetID) .. \": \" .. reason .. \"\\n\")\nend\nreturn reason == \"eligible for Paean request\"\n",
							dequeueIfLuaFalse = true,
							name = "Bard enabled, living party member with Throttle in range",
							uuid = "622b0634-5b03-3fea-b051-7546a44e7d0f",
							version = 3,
						},
					},
				},
				displayPath = "P1 - Living Liquid",
				eventType = 8,
				mechanicTime = 95.9,
				name = "Throttle - Bard Paean",
				timeRange = true,
				timelineIndex = 24,
				timerEndOffset = 20,
				timerStartOffset = -3,
				uuid = "4e85e850-a493-4f38-a377-3f0248bcd971",
				version = 2,
			},
		},
	},
	[25] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "e1f8e933-8059-38df-3044-78cd3a3154c3",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local livingLiquids = TensorCore.entityList(\"contentid=9211\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal livingLiquid = nil\n\nif livingLiquids then\n    for _, entity in pairs(livingLiquids) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity) then\n            livingLiquid = entity\n            break\n        end\n    end\nend\n\nif livingLiquid and party and drawer then\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            local heading = TensorCore.getHeadingToTarget(livingLiquid.pos, player.pos)\n            drawer:addCone(\n                livingLiquid.pos.x,\n                livingLiquid.pos.y,\n                livingLiquid.pos.z,\n                40,\n                math.pi / 6,\n                heading,\n                false\n            )\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones on all players",
							uuid = "f20b0890-a160-d41e-9073-a28b5ef87695",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 107,
				name = "[Draw] Protean Waves 1",
				timeRange = true,
				timelineIndex = 25,
				timerEndOffset = -2.9000000953674,
				timerStartOffset = -5,
				uuid = "3041e844-4ba3-e3fb-a448-97ef40d2ad4f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin protean bait spot (wtfdig.info/ultimates/tea#naur, Living Liquid; spots measured from its pictures).\n-- Spots are x east / z south of the arena centre with the new north (the open side after Cascade) up.\nlocal SPOTS = { Caster = { 0, -8.3 }, MT = { 0, -6.5 }, Regen = { 0, -4.6 }, OT = { 0, -3 }, M1 = { 0, 2.4 }, Phys = { 0, 5.4 }, Shield = { 0, 6.5 }, M2 = { 0, 8.3 } }\nlocal LATE, LATE_SPOTS = nil, nil\n\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal newNorth = data.liquidRageNewNorth\n\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if player and id == player.id then return player.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\n\nlocal function toWorld(x, z, y)\n    local b = math.atan2(newNorth.x - 100, 100 - newNorth.z)\n    local ex, ez = math.cos(b), math.sin(b)\n    local nx, nz = math.sin(b), -math.cos(b)\n    return { x = 100 + x * ex - z * nx, y = y, z = 100 + x * ez - z * nz }\nend\n\nlocal role = mySlot and naurRole(mySlot)\nlocal table_ = (LATE and TensorReactions_CurrentTimer >= LATE) and LATE_SPOTS or SPOTS\nlocal spot = role and table_[role]\nlocal sourcePos = player and player.pos\nif sourcePos and newNorth and spot then\n    local targetPos = toWorld(spot[1], spot[2], sourcePos.y)\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n        naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, heading, baseLength, baseWidth, tipLength, tipWidth, false, flags)\n    end\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n    Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw Protean Wave 1 bait arrow",
							uuid = "2522ae7e-3ecc-1252-ba55-a8477ab26aa5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 107,
				name = "[Draw] Protean Wave 1 Bait Arrow",
				timeRange = true,
				timelineIndex = 25,
				timerEndOffset = -2.9000000953674,
				timerStartOffset = -9,
				uuid = "124087d4-d3a9-2031-925d-b3cc0eaaaa24",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "9a478d53-10e3-95c5-9ced-54e6975ae4fc",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal s=data.tea_lpdu_protean_moves\nif not s then s={};data.tea_lpdu_protean_moves=s end\nif not s[\"move104\"] then\n s[\"move104\"] = true\n NAUR_Shotcall(\"Move\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n TensorCore.timelineLogToFile(\"[TEA protean] move104 AOE-created, move cue\\n\")\nend\nself.used=true",
							conditions = 
							{
								
								{
									"b79953a9-4466-acee-a25b-35e154345d06",
									true,
								},
							},
							name = "Proteans dropped - Move 104",
							uuid = "37dc9d31-a0a8-bb4c-bd8d-e1dc56f807fe",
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
							conditionLua = "return eventArgs.aoeID==18468 and eventArgs.contentID==9211",
							dequeueIfLuaFalse = true,
							name = "Baited visible cone created",
							uuid = "b79953a9-4466-acee-a25b-35e154345d06",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 18,
				loop = true,
				mechanicTime = 107,
				name = "Proteans dropped - Move 104",
				timeRange = true,
				timelineIndex = 25,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "e4b264bf-2c2f-a261-9687-b81f7d7698d6",
				version = 2,
			},
		},
	},
	[27] = 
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
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin protean bait spot (wtfdig.info/ultimates/tea#naur, Living Liquid; spots measured from its pictures).\n-- Spots are x east / z south of the arena centre with the new north (the open side after Cascade) up.\nlocal SPOTS = { MT = { 2.6, -3 }, M2 = { 3.2, 0.4 }, OT = { -3.6, 0.4 }, M1 = { 0, 4 }, Regen = { -11.4, -8.5 }, Caster = { -11.4, -8.5 }, Shield = { -9.6, 14.4 }, Phys = { 12.3, 8.7 } }\nlocal LATE, LATE_SPOTS = nil, nil\n\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal newNorth = data.liquidRageNewNorth\n\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if player and id == player.id then return player.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\n\nlocal function toWorld(x, z, y)\n    local b = math.atan2(newNorth.x - 100, 100 - newNorth.z)\n    local ex, ez = math.cos(b), math.sin(b)\n    local nx, nz = math.sin(b), -math.cos(b)\n    return { x = 100 + x * ex - z * nx, y = y, z = 100 + x * ez - z * nz }\nend\n\nlocal role = mySlot and naurRole(mySlot)\nlocal table_ = (LATE and TensorReactions_CurrentTimer >= LATE) and LATE_SPOTS or SPOTS\nlocal spot = role and table_[role]\nlocal sourcePos = player and player.pos\nif sourcePos and newNorth and spot then\n    local targetPos = toWorld(spot[1], spot[2], sourcePos.y)\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n        naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, heading, baseLength, baseWidth, tipLength, tipWidth, false, flags)\n    end\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n    Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw Protean Wave 2 bait arrow",
							uuid = "7dc7d0c1-e0d7-3091-b4eb-f139bcc8379c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 109.1,
				name = "[Draw] Protean Wave 2 Bait Arrow",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -5,
				uuid = "cd798737-bfdd-cca9-b0db-62bfcd8da652",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local livingLiquids = TensorCore.entityList(\"contentid=9211\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal livingLiquid = nil\n\nif livingLiquids then\n    for _, entity in pairs(livingLiquids) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity) then\n            livingLiquid = entity\n            break\n        end\n    end\nend\n\nif livingLiquid and drawer then\n    drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, livingLiquid.pos.h, false)\nend\n\nif livingLiquid and party and drawer then\n    local players = {}\n\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            players[#players + 1] = player\n        end\n    end\n\n    table.sort(players, function(a, b)\n        return TensorCore.getDistance3d(livingLiquid.pos, a.pos) < TensorCore.getDistance3d(livingLiquid.pos, b.pos)\n    end)\n\n    local playerCount = math.min(4, #players)\n    for i = 1, playerCount do\n        local player = players[i]\n        local heading = TensorCore.getHeadingToTarget(livingLiquid.pos, player.pos)\n        drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, heading, false)\n    end\n\n    local furthestStart = math.max(1, #players - 3)\n    for i = furthestStart, #players do\n        local player = players[i]\n        drawer:addCircle(player.pos.x, player.pos.y, player.pos.z, 5, false)\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones on 4 closest players",
							uuid = "9c966e16-382e-a7d8-b93f-6743a66b7cfc",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 109.1,
				name = "[Draw] Protean Waves 2",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1.25,
				uuid = "aa5d9060-df98-cc26-9428-21a171420603",
				version = 2,
			},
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
									"ff90b692-ac97-981b-ad03-880cccd59d82",
									true,
								},
							},
							gVar = "ACR_TensorReaper3_Hotbar_SecondWind",
							uuid = "07d5bc13-88c9-dc9a-8231-47a23139d4d1",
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
							category = "Self",
							comparator = 2,
							conditionType = 2,
							hpValue = 50,
							name = "Self HP <= 50%",
							uuid = "ff90b692-ac97-981b-ad03-880cccd59d82",
							version = 3,
						},
					},
				},
				mechanicTime = 109.1,
				name = "[RPR] Second Wind",
				timeRange = true,
				timelineIndex = 27,
				timerEndOffset = 10,
				uuid = "ee1397e8-8a34-8325-916c-f119a8935985",
				version = 2,
			},
		},
	},
	[29] = 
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
							actionLua = "local livingLiquids = TensorCore.entityList(\"contentid=9211\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal livingLiquid = nil\n\nif livingLiquids then\n    for _, entity in pairs(livingLiquids) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity) then\n            livingLiquid = entity\n            break\n        end\n    end\nend\n\nif livingLiquid and drawer then\n    drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, livingLiquid.pos.h, false)\nend\n\nif livingLiquid and party and drawer then\n    local players = {}\n\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            players[#players + 1] = player\n        end\n    end\n\n    table.sort(players, function(a, b)\n        return TensorCore.getDistance3d(livingLiquid.pos, a.pos) < TensorCore.getDistance3d(livingLiquid.pos, b.pos)\n    end)\n\n    local playerCount = math.min(4, #players)\n    for i = 1, playerCount do\n        local player = players[i]\n        local heading = TensorCore.getHeadingToTarget(livingLiquid.pos, player.pos)\n        drawer:addCone(livingLiquid.pos.x, livingLiquid.pos.y, livingLiquid.pos.z, 40, math.pi / 6, heading, false)\n    end\n\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 40y Protean Wave cones on 4 closest players",
							uuid = "618e0a96-7fc0-8093-b318-9156c3f32570",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 112.1,
				name = "[Draw] Protean Waves 3",
				timeRange = true,
				timelineIndex = 29,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1.25,
				uuid = "45e1f0e9-0e30-87a0-9f0f-96c32aba6b72",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR/Elinabin protean bait spot (wtfdig.info/ultimates/tea#naur, Living Liquid; spots measured from its pictures).\n-- Spots are x east / z south of the arena centre with the new north (the open side after Cascade) up.\nlocal SPOTS = { Regen = { -2.1, -2.8 }, Caster = { -3.6, 0 }, Phys = { 3.4, 0 }, Shield = { 0.4, 3.2 }, MT = { 5.2, -5.2 }, M2 = { 4.3, -3.9 }, OT = { -8, 6.2 }, M1 = { 6.5, 7 } }\nlocal LATE, LATE_SPOTS = 113.6, { MT = { 6.4, -6.4 }, M2 = { 10.4, -7.2 }, OT = { -13.5, 9.6 }, M1 = { 10, 13 }, Regen = { -2.1, -2.8 }, Caster = { -3.6, 0 }, Phys = { 3.4, 0.4 }, Shield = { 0.2, 3 } }\n\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal newNorth = data.liquidRageNewNorth\n\n-- NAUR roles: MT/OT/M1/M2 and R1 Phys / R2 Caster by slot; Regen/Shield healer by job (by slot if both or neither match).\nlocal function naurRole(slot)\n    if slot == \"T1\" then return \"MT\" elseif slot == \"T2\" then return \"OT\" elseif slot == \"M1\" or slot == \"M2\" then return slot end\n    local function jobOf(s)\n        local id = roster.idOf(s)\n        if player and id == player.id then return player.job end\n        local e = id and TensorCore.mGetEntity(id)\n        return e and e.job\n    end\n    if slot == \"H1\" or slot == \"H2\" then\n        local REGEN = { [6] = true, [24] = true, [33] = true }\n        local h1Regen = REGEN[jobOf(\"H1\")] == true or REGEN[jobOf(\"H2\")] ~= true\n        return ((slot == \"H1\") == h1Regen) and \"Regen\" or \"Shield\"\n    end\n    -- The user's roster (2026-11-08): R1 is the physical ranged, R2 the caster.\n    if slot == \"R1\" then return \"Phys\" elseif slot == \"R2\" then return \"Caster\" end\nend\n\nlocal function toWorld(x, z, y)\n    local b = math.atan2(newNorth.x - 100, 100 - newNorth.z)\n    local ex, ez = math.cos(b), math.sin(b)\n    local nx, nz = math.sin(b), -math.cos(b)\n    return { x = 100 + x * ex - z * nx, y = y, z = 100 + x * ez - z * nz }\nend\n\nlocal role = mySlot and naurRole(mySlot)\nlocal table_ = (LATE and TensorReactions_CurrentTimer >= LATE) and LATE_SPOTS or SPOTS\nlocal spot = role and table_[role]\nlocal sourcePos = player and player.pos\nif sourcePos and newNorth and spot then\n    local targetPos = toWorld(spot[1], spot[2], sourcePos.y)\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n        naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, heading, baseLength, baseWidth, tipLength, tipWidth, false, flags)\n    end\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n    Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw Protean Wave 3 bait arrow",
							uuid = "ff778045-a48a-1196-99a3-57f26e2edf87",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 112.1,
				name = "[Draw] Protean Wave 3 Bait Arrow",
				timeRange = true,
				timelineIndex = 29,
				timerEndOffset = 4,
				timerStartOffset = -2.7999999523163,
				uuid = "7004a254-d7af-97e9-80d2-b3d2fe87c2a3",
				version = 2,
			},
		},
	},
	[31] = 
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
							actionLua = "local liquidRages = TensorCore.entityList(\"contentid=9213\")\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif liquidRages and party and drawer then\n    for _, rage in pairs(liquidRages) do\n        if rage and rage.id and rage.pos and Argus.isEntityVisible(rage) then\n            local nearestPlayer = nil\n            local nearestDistance = math.huge\n\n            for _, player in pairs(party) do\n                if player and player.id and player.pos then\n                    local distance = TensorCore.getDistance3d(rage.pos, player.pos)\n                    if distance < nearestDistance then\n                        nearestDistance = distance\n                        nearestPlayer = player\n                    end\n                end\n            end\n\n            if nearestPlayer then\n                local heading = TensorCore.getHeadingToTarget(rage.pos, nearestPlayer.pos)\n                drawer:addCone(\n                    rage.pos.x,\n                    rage.pos.y,\n                    rage.pos.z,\n                    40,\n                    math.pi / 6,\n                    heading,\n                    false\n                )\n            end\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw nearest Protean Wave for each Liquid Rage",
							uuid = "d0ea856b-7c84-d076-a226-656068a41764",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 115.1,
				name = "[Draw] Protean Waves near 116",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1.25,
				uuid = "fcd72e13-2457-e549-9254-937ea84638ce",
				version = 2,
			},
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
							gVar = "ACR_TensorReaper3_Hotbar_Feint",
							uuid = "71807dcc-4b8b-2149-b9e7-0626364e7675",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				enabled = false,
				mechanicTime = 115.1,
				name = "[Mit] Feint",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = -0.5,
				timerStartOffset = -9.5,
				uuid = "e1ea8aa2-1ec2-1c80-a95d-61d985d73f13",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "0ec34ba6-de6f-46e1-a956-a4ae1e590ad9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal R=(NAUR_Roster or AnyoneCore.Roster)\nif not R or not R.current() then return end\nlocal slot=R.mySlot()\nif not slot then return end\n-- LPDU second-protean tornado baiters: both melees and off-tank.\nif slot==\"M1\" or slot==\"M2\" or slot==\"T2\" then\n NAUR_Shotcall(\"Bait tornado protean\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\nend\nself.used=true",
							name = "Tornado protean - Assigned bait reminder",
							uuid = "f996786f-3795-02d3-bbc6-9e865abec42b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				mechanicTime = 115.1,
				name = "Tornado protean - Assigned bait reminder",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 0.20000000298023,
				timerStartOffset = -1.1000000238419,
				uuid = "661293e5-f15b-53df-8d72-5ce4119206b3",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P1 - Living Liquid",
				uuid = "f073c8a2-d289-a682-a1ac-3c7f79998ba1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Mark the orb itself, following its live position until it disappears.\nlocal drawer\nfor _, orb in pairs(TensorCore.entityList(\"contentid=9215\") or {}) do\n    if orb.pos and Argus.isEntityVisible(orb) then\n        drawer = drawer or TensorCore.getStaticDrawer(0xE04090FF, 2)\n        drawer:addCircle(orb.pos.x, orb.pos.y, orb.pos.z, 1.6, false, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\n    end\nend\nself.used = true\n",
							name = "Embolus - Orb marker (second)",
							uuid = "b563e152-4ee7-3df3-84ca-1b8cb9b8c0ce",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P1 - Living Liquid",
				eventType = 12,
				loop = true,
				mechanicTime = 115.1,
				name = "Embolus - Orb marker (second)",
				timeRange = true,
				timelineIndex = 31,
				timerEndOffset = 17,
				timerStartOffset = 1,
				uuid = "074469fb-8451-2461-81ff-adeac4c38ad9",
				version = 2,
			},
		},
	},
	[32] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "f4f60fef-8cac-e68b-fbd8-6a6150fab2ff",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[37] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "3fef113e-c9d3-85f2-3bc0-7a980735828e",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "2dfd2c89-0046-47d4-b674-385a5d484b8f",
				version = 2,
			},
			inheritedObjectUUID = "a22c36a9-0dac-dfba-a1d5-7af17a6452df",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Hold",
				uuid = "5df5b459-1c3e-c302-89a7-05e95ff9c573",
				version = 2,
			},
			inheritedObjectUUID = "ddabf827-3896-c793-b521-8a650cfeade3",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[39] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "69e7d0a4-eb59-b930-1b13-d18ae7e0dfb4",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Limit Cut",
				uuid = "7ac52fc5-5111-5ba5-8d98-0f1a89d069e6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal state = data.teaLimitCut\nlocal number = state and state.myNumber\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\n\nif number and sourcePos and state.firstExplosion and state.oppositeExplosion then\n    local targetPos\n    if number == 1 or number == 2 or number == 5 or number == 6 then\n        targetPos = state.firstExplosion\n    else\n        targetPos = state.oppositeExplosion\n    end\n\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local drawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(drawer):addArrow(\n            sourcePos.x, sourcePos.y, sourcePos.z,\n            heading,\n            baseLength, math.max(0.5, scale),\n            tipLength, math.max(1.5, 3 * scale),\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    local markerDrawer = TensorCore.getCachedDrawer(\n        nil,\n        nil,\n        0xFFFF0000,\n        0xFFFF0000,\n        2\n    )\n    markerDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.6, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw assigned start arrow",
							uuid = "7c5412be-25f6-54cb-a59d-c4963feb8c91",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Limit Cut",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Start Arrow",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 2,
				timerStartOffset = -120,
				uuid = "80879357-6a6a-4611-8bac-c8548ba88429",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaLimitCut\n\nif not state or not state.players then\n    self.used = true\n    return\nend\n\nstate.cleaveIndex = (state.cleaveIndex or 0) + 1\nlocal targetNumber = (state.cleaveIndex * 2) - 1\nlocal targetID = state.players[targetNumber]\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif drawer and targetID then\n    drawer:addTimedConeOnEnt(\n        1400,\n        eventArgs.entityID,\n        25,\n        math.pi / 2,\n        targetID,\n        0,\n        false,\n        false\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"36c31ee4-c217-e8a4-98a0-74fa3a372270",
									true,
								},
								
								{
									"65fa3894-f55a-9c2e-93a5-2aa3b7555157",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw Alpha Sword cone",
							uuid = "4771baff-8a29-8eda-8330-69ade5c3e1e3",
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
							eventEntityContentID = 9218,
							name = "Cruise Chaser",
							uuid = "36c31ee4-c217-e8a4-98a0-74fa3a372270",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							name = "Became visible",
							uuid = "65fa3894-f55a-9c2e-93a5-2aa3b7555157",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				eventType = 22,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Cleave Cones",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 24.5,
				timerStartOffset = 5,
				uuid = "fd04a07c-b42a-d305-a7b6-f63360e82358",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local markerID = eventArgs.markerID\nlocal entityID = eventArgs.entityID\n\nif markerID < 79 or markerID > 86 then\n    self.used = true\n    return\nend\n\nlocal number = markerID - 78\nlocal state = data.teaLimitCut\n\nif number == 1 or not state then\n    state = {\n        players = {},\n        cleaveIndex = 0,\n        west = { x = 86, y = 0, z = 100 },\n        east = { x = 114, y = 0, z = 100 }\n    }\n    data.teaLimitCut = state\nend\n\nstate.players[number] = entityID\n\nlocal player = TensorCore.mGetPlayer()\nif player and player.id == entityID then\n    state.myNumber = number\nend\n\nself.used = true",
							name = "Record numbered players",
							uuid = "85aff0bb-c2ac-2a20-9c14-bc5b7d5cc963",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"1\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"de6d5126-94f7-dd00-b7aa-644272d02388",
									true,
								},
							},
							name = "Shotcall Limit Cut 1",
							uuid = "e082df04-aa73-b5ca-92f5-c9ee4dde3ced",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"2\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"0709cd30-336d-f60b-b228-1b9f75411824",
									true,
								},
							},
							name = "Shotcall Limit Cut 2",
							uuid = "c9cacf9f-d12c-66a2-b56b-02572f48c665",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"3\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"a14f974a-d607-54eb-9e53-1a9e7afe81da",
									true,
								},
							},
							name = "Shotcall Limit Cut 3",
							uuid = "3de7e327-3750-39a3-90aa-afc98e75337c",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"4\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"18fbb99c-1658-8882-8e28-88b0832f5acc",
									true,
								},
							},
							name = "Shotcall Limit Cut 4",
							uuid = "ea51d647-660b-02a4-a9ae-22e8fd1523c3",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"5\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"9f0dcddd-814f-38eb-8520-fde075d06c9f",
									true,
								},
							},
							name = "Shotcall Limit Cut 5",
							uuid = "7ea2ad91-2943-ee23-b457-9b722dc7754e",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"6\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"25db4aea-ee31-1e68-9b57-0d79c182d5e9",
									true,
								},
							},
							name = "Shotcall Limit Cut 6",
							uuid = "275548a9-8921-9b06-8a1f-9f75bf09ba41",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"7\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"982bef18-8d14-b036-aeba-d06aec719741",
									true,
								},
							},
							name = "Shotcall Limit Cut 7",
							uuid = "01a540b2-77f1-971a-9d23-249187fdf99d",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"8\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\nself.used = true",
							conditions = 
							{
								
								{
									"b3df2d6e-2233-b8fa-af00-2f428f738284",
									true,
								},
								
								{
									"25421fda-b53c-736e-a307-6229e77ff12d",
									true,
								},
							},
							name = "Shotcall Limit Cut 8",
							uuid = "a5947b4a-51c0-6c46-b0e6-42f55c28b945",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Party",
							conditionType = 10,
							name = "Marker on Self",
							partyTargetType = "Event Entity",
							uuid = "b3df2d6e-2233-b8fa-af00-2f428f738284",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 79,
							name = "Marker 1",
							uuid = "de6d5126-94f7-dd00-b7aa-644272d02388",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 80,
							name = "Marker 2",
							uuid = "0709cd30-336d-f60b-b228-1b9f75411824",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 81,
							name = "Marker 3",
							uuid = "a14f974a-d607-54eb-9e53-1a9e7afe81da",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 82,
							name = "Marker 4",
							uuid = "18fbb99c-1658-8882-8e28-88b0832f5acc",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 83,
							name = "Marker 5",
							uuid = "9f0dcddd-814f-38eb-8520-fde075d06c9f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 84,
							name = "Marker 6",
							uuid = "25db4aea-ee31-1e68-9b57-0d79c182d5e9",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 85,
							name = "Marker 7",
							uuid = "982bef18-8d14-b036-aeba-d06aec719741",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventMarkerID = 86,
							name = "Marker 8",
							uuid = "25421fda-b53c-736e-a307-6229e77ff12d",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				eventType = 4,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Assignment",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 30,
				timerStartOffset = -120,
				uuid = "d9ebf7cb-20ec-b026-9813-2ecdf0972139",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaLimitCut\n\nif not state or not state.players then\n    self.used = true\n    return\nend\n\nstate.dashIndex = (state.dashIndex or 0) + 1\nlocal targetNumber = state.dashIndex * 2\nlocal targetID = state.players[targetNumber]\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif drawer and targetID then\n    drawer:addTimedRectOnEnt(\n        1700,\n        eventArgs.entityID,\n        50,\n        10,\n        targetID,\n        0,\n        true,\n        false,\n        false\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"488e962e-48d4-ed8b-ade4-63c9d10b3442",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw Super Blassty Charge rectangle",
							uuid = "e7e6ca91-1417-f602-9bad-0e881f22078c",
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
							eventSpellID = 18484,
							name = "Alpha Sword",
							uuid = "488e962e-48d4-ed8b-ade4-63c9d10b3442",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Dash Rectangles",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 24.5,
				timerStartOffset = 5,
				uuid = "ef36a53e-d853-4441-b796-b0b1c02ffe36",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal state = data.teaLimitCut\n\nif not state then\n    self.used = true\n    return\nend\n\nstate.baitPairIndex = (state.baitPairIndex or 0) + 1\nlocal pairIndex = state.baitPairIndex\nlocal oddNumber = (pairIndex * 2) - 1\nlocal evenNumber = pairIndex * 2\nlocal myNumber = state.myNumber\n\nif myNumber ~= oddNumber and myNumber ~= evenNumber then\n    self.used = true\n    return\nend\n\nstate.lpduStop=true\nstate.lpduBaitShapes={}\nNAUR_Shotcall(\"Stop and bait\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\nlocal chaser = TensorCore.mGetEntity(eventArgs.entityID)\nlocal player = TensorCore.mGetPlayer()\nlocal chaserPos = chaser and chaser.pos\nlocal playerPos = player and player.pos\n\nif chaserPos and playerPos then\n    local direction = myNumber == oddNumber and 1 or -1\n    local baitDistance = 3\n    local targetPos = {\n        x = chaserPos.x + (math.sin(chaserPos.h) * baitDistance * direction),\n        y = chaserPos.y,\n        z = chaserPos.z + (math.cos(chaserPos.h) * baitDistance * direction)\n    }\n    local duration = 3400\n    local drawer = TensorCore.getCachedDrawer(\n        0xFF00FF00,\n        0xFF00FF00,\n        0xFF00FF00,\n        0xFF00FF00,\n        2\n    )\n\n    local circleID=drawer:addTimedCircle(\n        duration,\n        targetPos.x, targetPos.y, targetPos.z,\n        0.5,\n        0,\n        false,\n        true\n    )\n\n    if circleID then state.lpduBaitShapes[#state.lpduBaitShapes+1]=circleID end\n    local distance = TensorCore.getDistance2d(playerPos, targetPos)\n    local tipLength = math.min(1.5, distance)\n    local baseLength = distance - tipLength\n\n    if baseLength > 0.25 then\n        local heading = TensorCore.getHeadingToTarget(playerPos, targetPos)\n        local arrowID=naurSty(drawer):addTimedArrow(\n            duration,\n            playerPos.x, playerPos.y, playerPos.z,\n            heading,\n            baseLength, 0.35,\n            tipLength, 1,\n            0,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n        if arrowID then state.lpduBaitShapes[#state.lpduBaitShapes+1]=arrowID end\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"4462f4ed-d2ee-c9ae-a0ad-557e553698b0",
									true,
								},
								
								{
									"afdb839b-1fc6-abc9-be04-56c948f0e571",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw local bait arrow",
							uuid = "873beb88-7a2e-0a9b-a09a-9b8d21b7e5fb",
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
							eventEntityContentID = 9218,
							name = "Cruise Chaser",
							uuid = "4462f4ed-d2ee-c9ae-a0ad-557e553698b0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							name = "Became visible",
							uuid = "afdb839b-1fc6-abc9-be04-56c948f0e571",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				eventType = 22,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Bait Guide",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 24.5,
				timerStartOffset = 5,
				uuid = "47bea283-2da3-aabb-b777-cd40f80655a1",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal state = data.teaLimitCut\nlocal x = eventArgs.castPosX\nlocal z = eventArgs.castPosZ\n\nif state and not state.firstExplosion and x and z then\n    local centerX = 100\n    local centerZ = 100\n    local epsilon = 0.1\n    local inWestToNorthEast = z < (centerZ - epsilon)\n        or (math.abs(z - centerZ) <= epsilon and x < centerX)\n\n    if inWestToNorthEast then\n        local y = eventArgs.castPosY or 0\n        state.firstExplosion = { x = x, y = y, z = z }\n        state.oppositeExplosion = {\n            x = (2 * centerX) - x,\n            y = y,\n            z = (2 * centerZ) - z\n        }\n\n        local myNumber = state.myNumber\n        if myNumber then\n            local usesFirstExplosion = myNumber == 1\n                or myNumber == 2\n                or myNumber == 5\n                or myNumber == 6\n            local targetPosition = usesFirstExplosion\n                and state.firstExplosion\n                or state.oppositeExplosion\n            local goNorth = targetPosition.z < centerZ\n            NAUR_Shotcall(\"Take your start arrow, then run clockwise\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n        end\n\n        -- The explosion preview moved to \"Limit Cut Next Explosion\", which follows each real blast.\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"0d8c57e3-bbcf-e1ee-bd92-8bfc88b44f34",
									true,
								},
							},
							endIfUsed = true,
							name = "Store direction and shotcall",
							uuid = "5ebc0d66-e3cb-2539-b439-7192b5d91b4c",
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
							eventSpellID = 18480,
							name = "Hawk Blaster",
							uuid = "0d8c57e3-bbcf-e1ee-bd92-8bfc88b44f34",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut First Explosion",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 0.5,
				timerStartOffset = -120,
				uuid = "f87e5651-1899-e806-b2dd-95216aca0a87",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Limit Cut: draw where the next Hawk Blaster explodes, from each real explosion (port of Splatoon's TEA_P2_Transition flare\n-- preview). Explosions go clockwise around 8 outer spots in opposite pairs; after the 4th and 8th pairs the centre explodes.\n-- Each Hawk Blaster raises OnEntityCast as it explodes, about 2.1-2.4s apart.\nlocal x, z = eventArgs.castPosX, eventArgs.castPosZ\nif not x or not z then self.used = true return end\nlocal now = TensorReactions_CurrentTimer\nlocal s = data.teaLimitCutNext\nif not s or now < (s.last or 0) or now - (s.last or 0) > 6 then\n    s = { count = 0 }\n    data.teaLimitCutNext = s\nend\ns.last = now\ns.count = s.count + 1\nlocal n = s.count\nlocal y = eventArgs.castPosY or 0\n\n-- Clockwise ring of outer explosion spots (x east, z south).\nlocal RING = {\n    { 90, 90 }, { 100, 86 }, { 110, 90 }, { 114, 100 },\n    { 110, 110 }, { 100, 114 }, { 90, 110 }, { 86, 100 },\n}\nlocal function nextOf(px, pz)\n    for i = 1, #RING do\n        local dx, dz = px - RING[i][1], pz - RING[i][2]\n        if dx * dx + dz * dz < 25 then\n            local r = RING[(i % #RING) + 1]\n            return r[1], r[2]\n        end\n    end\n    return nil\nend\n\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal DURATION, RADIUS = 2400, 10\nlocal function show(px, pz)\n    if drawer and px then\n        drawer:addTimedCircle(DURATION, px, y, pz, RADIUS, 0, false, false)\n    end\nend\n\n-- 1256 bait spots (Splatoon's TEA_P2_Transition): the odd number that gets slashed next stops where this pair of blasts went\n-- off. Blasts 5/6 -> 1, 7/8 -> 3, 12/13 -> 5, 16/17 -> 7. Marked for my own number only, on my side of the arena.\nlocal BAIT = { [5] = 1, [6] = 1, [7] = 3, [8] = 3, [12] = 5, [13] = 5, [16] = 7, [17] = 7 }\nlocal lc = data.teaLimitCut\nlocal bait = BAIT[n]\nif bait and lc and lc.myNumber == bait then\n    s.baitSpots = (s.baitN == bait) and s.baitSpots or {}\n    s.baitN = bait\n    s.baitSpots[#s.baitSpots + 1] = { x = x, y = y, z = z }\n    if #s.baitSpots == 2 then\n        local me = TensorCore.mGetPlayer()\n        local a, b = s.baitSpots[1], s.baitSpots[2]\n        local spot = a\n        if me and me.pos then\n            local da = (me.pos.x - a.x) ^ 2 + (me.pos.z - a.z) ^ 2\n            local db = (me.pos.x - b.x) ^ 2 + (me.pos.z - b.z) ^ 2\n            spot = da <= db and a or b\n        end\n        local green = TensorCore.getCachedDrawer(0x4400FF00, 0x4400FF00, 0xFF00FF00, 0xFF00FF00, 2)\n        if green then green:addTimedCircle(2600, spot.x, spot.y, spot.z, 1, 0, false, true) end\n        AnyoneCore.addTimedWorldText(2600, \"Bait \" .. bait, { x = spot.x, y = spot.y + 1, z = spot.z }, 0xFF00FF00, true, 1.5)\n    end\nend\n\nif n == 7 or n == 8 or n == 16 or n == 17 then\n    -- The 4th / 8th pair: the centre goes next. Remember where the ring resumes after it.\n    local nx, nz = nextOf(x, z)\n    s.resume = s.resume or {}\n    s.resume[#s.resume + 1] = { nx, nz }\n    if n == 8 or n == 17 then\n        show(100, 100)\n    end\nelseif n == 9 then\n    -- Centre exploded: the ring resumes one step on from the 4th pair.\n    for _, p in ipairs(s.resume or {}) do show(p[1], p[2]) end\n    s.resume = nil\nelseif n < 18 then\n    show(nextOf(x, z))\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"170a6780-f209-3bb6-862d-0cc7f24ca3e7",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw the next explosion",
							uuid = "b0fa3f9c-f0f4-edc4-acf7-fdfe28b9de66",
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
							eventSpellID = 18480,
							name = "Hawk Blaster",
							uuid = "170a6780-f209-3bb6-862d-0cc7f24ca3e7",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Next Explosion",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 22,
				timerStartOffset = -2,
				uuid = "a10a2d1a-c0a3-2299-b5b4-e8b953fbc46a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Limit Cut numbers at every player's feet (Splatoon \"P2 Transition LC Numbers\"). Markers 79-86 are numbers 1-8.\nlocal n = (eventArgs.markerID or 0) - 78\nif n < 1 or n > 8 or not eventArgs.entityID then self.used = true return end\nlocal ms = math.floor(math.max(1, 224.0 - TensorReactions_CurrentTimer) * 1000)\nAnyoneCore.addTimedWorldTextOnEnt(ms, tostring(n), eventArgs.entityID, 0xFFFFFFFF, true, 1.6, 0.3)\nself.used = true\n",
							endIfUsed = true,
							name = "Limit Cut Numbers on Players",
							uuid = "27bab8b8-b755-d3e0-b9ab-33531715e075",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Limit Cut",
				eventType = 4,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut Numbers on Players",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 30,
				timerStartOffset = -120,
				uuid = "4b60c55d-0a50-8663-a9db-d8fdae9ada04",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "9555ba57-b51f-9b05-9fbf-dcace6a6a795",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "49e4f061-7151-70df-a1ef-aa66b6171e36",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal s=data.teaLimitCut\nif not s or not s.myNumber or not s.firstExplosion or s.lpduStop then self.used=true;return end\nlocal p=TensorCore.mGetPlayer();if not p or not p.pos then return end\nif s.lpduFinished then\n local center={x=100,y=p.pos.y,z=100};local distance=TensorCore.getDistance2d(p.pos,center)\n if distance>2 then\n  naurSty(TensorCore.getStaticDrawer(0xFF00FF00,2,1)):addArrow(p.pos.x,p.pos.y+.1,p.pos.z,TensorCore.getHeadingToTarget(p.pos,center),math.min(3,distance-1),.25,.7,.65,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\n self.used=true;return\nend\nlocal dx,dz=p.pos.x-100,p.pos.z-100\nif dx*dx+dz*dz<64 then self.used=true;return end\n-- The lane swap briefly takes priority over the clockwise arrow.\nif s.lpduSwapUntil and Now() < s.lpduSwapUntil then\n local direction = s.lpduSwapOutward and 1 or -1\n local radius = math.sqrt(dx * dx + dz * dz)\n local target = {x = p.pos.x + direction * dx / radius * 2.5,\n                 y = p.pos.y, z = p.pos.z + direction * dz / radius * 2.5}\n naurSty(TensorCore.getStaticDrawer(0xFF00FF00,2,1)):addArrow(\n  p.pos.x,p.pos.y+.1,p.pos.z,TensorCore.getHeadingToTarget(p.pos,target),\n  1.8,.25,.7,.65,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n self.used = true\n return\nend\nlocal a=TensorCore.getHeadingToTarget({x=100,y=p.pos.y,z=100},p.pos)\nlocal radius=math.sqrt(dx*dx+dz*dz)\nlocal target={x=100+math.sin(a-.2)*radius,y=p.pos.y,z=100+math.cos(a-.2)*radius}\nlocal length=TensorCore.getDistance2d(p.pos,target)\nnaurSty(TensorCore.getStaticDrawer(0xFF00FF00,2,1)):addArrow(p.pos.x,p.pos.y+.1,p.pos.z,TensorCore.getHeadingToTarget(p.pos,target),math.max(.1,length-.7),.25,.7,.65,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used=true",
							name = "Limit Cut - Small running direction arrow",
							uuid = "c2032397-38e2-7b57-8c34-d8d43b83a43f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut - Small running direction arrow",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 24.5,
				timerStartOffset = 2,
				uuid = "3982e1f6-4559-5562-a3eb-5858cf30e8fe",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal s=data.teaLimitCut\nif not s or not s.myNumber then self.used=true;return end\nlocal pair=s.baitPairIndex\nif not pair then self.used=true;return end\n-- The center blast and the final charge can resolve in either order.\nif eventArgs.spellID == 18480 then\n s.lpduFinalCenterClear = true\nelseif eventArgs.spellID==18484 then\n if math.ceil(s.myNumber/2)==pair and s.myNumber%2==1 then NAUR_Shotcall(\"Wait for the charge\", not (NAUR_TTS and NAUR_TTS.enabled==false),1.8,false) end\nelse\n if s.lpduLastCharge==pair then self.used=true;return end\n s.lpduLastCharge=pair\n if math.ceil(s.myNumber/2)==pair then\n  s.lpduStop=false\n  if s.lpduBaitShapes then for _,id in ipairs(s.lpduBaitShapes) do Argus.deleteTimedShape(id) end;s.lpduBaitShapes=nil end\n  if pair > 2 then\n   NAUR_Shotcall(pair==4 and \"Move in\" or \"Continue running clockwise\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\n  end\n end\n -- In 1256, pairs 1 and 3 share a lane, as do pairs 2 and 4.\n -- After the first charge in your lane, the completed pair moves out.\n local myPair = math.ceil(s.myNumber / 2)\n if pair <= 2 and (myPair == pair or myPair == pair + 2) then\n  s.lpduSwapOutward = myPair == pair\n  s.lpduSwapUntil = Now() + 1800\n  NAUR_Shotcall(s.lpduSwapOutward and \"Swap outside\" or \"Swap inside\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n end\nend\nif s.lpduFinalCenterClear and s.lpduLastCharge == 4 and not s.lpduFinished then\n s.lpduFinished = true\n NAUR_Shotcall(\"Move to middle\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, false)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"9e19554d-70a1-2284-86b7-d231cb31922e",
									true,
								},
							},
							name = "Limit Cut - Continue after pair charge",
							uuid = "0b879715-7d14-957f-80ed-a1d0bced57c9",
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
							conditionLua = "if eventArgs.entityContentID ~= 9218 then return false end\nlocal spell = eventArgs.spellID\nif spell == 18484 or spell == 19279 then return true end\n-- The earlier center blast is around 209 on the synced timeline.\nif spell ~= 18480 or TensorReactions_CurrentTimer < 217 then return false end\nlocal x, z = eventArgs.castPosX, eventArgs.castPosZ\nreturn x ~= nil and z ~= nil and math.abs(x - 100) < 1 and math.abs(z - 100) < 1\n",
							dequeueIfLuaFalse = true,
							name = "Own LC cleave or charge",
							uuid = "9e19554d-70a1-2284-86b7-d231cb31922e",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 200,
				name = "Limit Cut - Continue after pair charge",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 24.5,
				timerStartOffset = 5,
				uuid = "0b6f93e2-8243-cc2f-9198-2dad6e55abbc",
				version = 2,
			},
		},
	},
	[43] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "fc7b834f-fc60-d263-5637-620d65150fdf",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Limit Cut",
				uuid = "306510d6-2d1b-8cc0-8aab-a3d0ec4e52f2",
			},
			objectType = "folder",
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
									"0d03e92c-054d-8497-9b34-34730023ab1b",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "629f09b1-3103-5929-b3a2-555051f6775d",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[1] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 1",
							uuid = "0d03e92c-054d-8497-9b34-34730023ab1b",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 207.4,
				name = "Limit Cut Arm's Length #1 Alpha Sword",
				timeRange = true,
				timelineIndex = 43,
				timerStartOffset = -3,
				uuid = "1d76b49a-87d7-9606-ab2d-b92307c87a00",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-16] User: \"add a countdown for cleaves that Cruise Chaser doing on Intermission (Limit Cut)\".\n-- Alpha Sword hits #1/#3/#5/#7 at 207.4/212.1/216.8/221.4. One AnyoneCore countdown per cleave, made once (no blinking).\nlocal st = data.teaLimitCut\nif not st or not st.players then return end\nlocal now = TensorReactions_CurrentTimer or 0\nlocal c = data.teaLcCleaveCd\nif c and c.made and now >= c.made - 0.3 and now <= c.untilT then return end\nc = { made = now, untilT = 207.4 + 14.5, ids = {} }\ndata.teaLcCleaveCd = c\nlocal hits = { 207.4, 212.1, 216.8, 221.4 }\nlocal me = TensorCore.mGetPlayer()\nfor i, t in ipairs(hits) do\n    local id = st.players[i * 2 - 1]\n    local ms = math.floor((t - now) * 1000)\n    if id and ms > 0 then\n        local mine = me and id == me.id\n        c.ids[#c.ids + 1] = AnyoneCore.addWorldTextCountdownOnEnt(ms, id, mine and 0xFF4040FF or 0xFF40C0FF, true,\n            mine and 1.6 or 1.2, 3.0, 0, \"Cleave \" .. (i * 2 - 1) .. \": \")\n    end\nend\nself.used = true",
							name = "Cleave countdowns",
							uuid = "cb3e3fc9-c4aa-ce70-8589-bd87f9227f25",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Limit Cut",
				mechanicTime = 207.4,
				name = "[Draw] Limit Cut cleave countdowns",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 43,
				timerEndOffset = -2,
				timerStartOffset = -6.4,
				uuid = "3fe40257-2594-2c4c-8ce2-191e5d97057d",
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
				name = "Limit Cut",
				uuid = "7d6048ad-1376-0c0e-8a56-8096490a6f5b",
			},
			objectType = "folder",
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
									"88dea614-7a55-3cb8-b0e7-5c7292756609",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "4d314568-8a5d-0ef5-a1df-a6f0604d6568",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[2] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 2",
							uuid = "88dea614-7a55-3cb8-b0e7-5c7292756609",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 208.9,
				name = "Limit Cut Arm's Length #2 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 45,
				timerStartOffset = -3,
				uuid = "4032dbd0-47f3-17c9-8d6a-e7ee2a761dff",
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
				name = "Limit Cut",
				uuid = "90164c13-e501-f992-812d-10f5e13e37e9",
			},
			objectType = "folder",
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
									"9f408bd7-140b-0062-bb04-621178a6d1be",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "8c388576-334d-fa2a-a473-cf2b99af92f2",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[3] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 3",
							uuid = "9f408bd7-140b-0062-bb04-621178a6d1be",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 212.1,
				name = "Limit Cut Arm's Length #3 Alpha Sword",
				timeRange = true,
				timelineIndex = 47,
				timerStartOffset = -3,
				uuid = "779155a7-3844-1640-bff0-39c91e21e939",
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
				name = "Limit Cut",
				uuid = "576c3816-e69c-3b82-bd71-319fb20385c2",
			},
			objectType = "folder",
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
									"296510f1-038e-a5c5-8a07-2bfe0ab215d5",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "b11c2a6e-7bd3-2ba3-8f61-f4ee80688121",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[4] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 4",
							uuid = "296510f1-038e-a5c5-8a07-2bfe0ab215d5",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 213.6,
				name = "Limit Cut Arm's Length #4 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 49,
				timerStartOffset = -3,
				uuid = "13f074a6-d2ea-8184-92f5-d199c41320fb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "58d2eb8f-22f1-dae8-8d67-8126b496094c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "ee9b1235-4e05-9219-8211-75b531f1e445",
			},
			objectType = "folder",
		},
	},
	[51] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Limit Cut",
				uuid = "913cf81f-2b29-a61a-9155-3d87183f51bd",
			},
			objectType = "folder",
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
									"d3e7ec0b-4cc6-904d-b35e-0f439d3f052b",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "1faf27a0-e4e2-d86c-b8cf-d3d993bfd36f",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[5] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 5",
							uuid = "d3e7ec0b-4cc6-904d-b35e-0f439d3f052b",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 216.8,
				name = "Limit Cut Arm's Length #5 Alpha Sword",
				timeRange = true,
				timelineIndex = 51,
				timerStartOffset = -3,
				uuid = "b820d407-ad22-0112-800c-179b678b2f1d",
				version = 2,
			},
		},
	},
	[53] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Limit Cut",
				uuid = "07fa8b09-5c78-b2d5-bb57-175d54178c32",
			},
			objectType = "folder",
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
									"55b10aee-b513-58f8-98e5-20d32da3450b",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "46b4a7f6-9b98-1348-9137-c794fdb25878",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[6] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 6",
							uuid = "55b10aee-b513-58f8-98e5-20d32da3450b",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 218.3,
				name = "Limit Cut Arm's Length #6 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 53,
				timerStartOffset = -3,
				uuid = "8b378c37-2c77-149e-926e-370454a10060",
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
				name = "Limit Cut",
				uuid = "3928a23e-0770-fd11-81ec-a6b52c9b191e",
			},
			objectType = "folder",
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
									"2db5ef12-8fd6-9926-8a4a-e2054e7c4994",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "b5dbac5e-c803-bb5b-b6cc-3d9e93f4cf15",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[7] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 7",
							uuid = "2db5ef12-8fd6-9926-8a4a-e2054e7c4994",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 221.4,
				name = "Limit Cut Arm's Length #7 Alpha Sword",
				timeRange = true,
				timelineIndex = 55,
				timerStartOffset = -3,
				uuid = "bba4921a-42f2-0851-85e6-6244ee1021d7",
				version = 2,
			},
		},
	},
	[56] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Limit Cut",
				uuid = "ba9eed03-da06-ad07-8986-9efde5c49808",
			},
			objectType = "folder",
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
									"7aefd1e0-0321-3259-a3bf-0bf495091048",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "218b8ab5-7400-ce8a-8007-70e8bfd52506",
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
							conditionLua = "local state = data.teaLimitCut\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[8] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 8",
							uuid = "7aefd1e0-0321-3259-a3bf-0bf495091048",
							version = 3,
						},
					},
				},
				displayPath = "Limit Cut",
				mechanicTime = 222.9,
				name = "Limit Cut Arm's Length #8 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 56,
				timerStartOffset = -3,
				uuid = "1cc7fb84-c3da-8864-8548-0cddaa6ea8fa",
				version = 2,
			},
		},
	},
	[57] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "09f45e74-5fc3-d238-ce26-d88e0635f664",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "114e9775-43d6-d166-bb2d-f77cc32e1186",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "d50d58ac-d9a2-f019-9e76-f39eaa43f533",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "44d783b8-5ce3-a1eb-9775-c7e2cdca160c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "df345592-59ee-34fd-a83c-4222c1dfc4da",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "8232bd71-adc6-c332-8aec-cd63e976630a",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"make sure it will be able to hit any target\". Right when the boss comes back (T..T+5 s): if you\n-- hold a Flourish proc and have no live enemy targeted, target the returning boss once. Universal only targets at 229/845/1099,\n-- nothing at Alexander Prime 511.4 / 600.5 / 674.2.\nlocal KIND = \"bjcc\"\nlocal st = data.dncFlourishTarget\nif not st then st = {}; data.dncFlourishTarget = st end\nif st[\"r0\"] then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal proc = false\nfor _, id in ipairs({ 3017, 3018, 1820, 2699 }) do if TensorCore.hasBuff(p, id) then proc = true break end end\nif not proc then return end\nlocal cur = Player:GetTarget()\nif cur and cur.attackable and cur.targetable and cur.hp and (cur.hp.current or 0) > 0 then st[\"r0\"] = true return end\nlocal ids = (KIND == \"bjcc\" and { 9216, 9218 }) or (KIND == \"prime\" and { 9220 }) or { 9042 }\nlocal best, bestScore\nfor _, cid in ipairs(ids) do\n    for _, e in pairs(TensorCore.entityList(\"contentid=\" .. cid) or {}) do\n        if e and e.targetable and e.attackable and e.hp and (e.hp.current or 0) > 0 and e.pos then\n            local score = KIND == \"bjcc\" and TensorCore.getDistance2d(p.pos, e.pos) or -(e.hp.max or 0)\n            if not bestScore or score < bestScore then best, bestScore = e, score end\n        end\n    end\nend\nif not best then return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(best.id)\nself.used = true\n",
							conditions = 
							{
								
								{
									"109430d3-b25b-f802-a46f-3c2d0b703b7a",
									true,
								},
							},
							name = "Target returning boss",
							uuid = "5d8a8de6-1165-42ee-a3cd-308957b2a902",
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
							conditionLua = "return Player and Player.job == 38",
							dequeueIfLuaFalse = true,
							name = "Dancer",
							uuid = "109430d3-b25b-f802-a46f-3c2d0b703b7a",
							version = 3,
						},
					},
				},
				displayPath = "DNC/Flourish",
				eventType = 12,
				loop = true,
				mechanicTime = 226.1,
				name = "[DNC] Target the boss for Flourish procs - P2 BJCC 229.1",
				timeRange = true,
				timelineIndex = 57,
				timerEndOffset = 8,
				timerStartOffset = 3,
				uuid = "c2574534-fea7-873c-8e98-bb73e80d301b",
				version = 2,
			},
		},
	},
	[58] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "9944f683-6956-7b77-cb89-e38514f44313",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[59] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "1bdbe47a-32f1-b426-f2b3-aa70aa85c32a",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "b2ded696-46c3-92ba-f1c2-88804ab89b26",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "27b87750-f668-dda0-b0c8-fc51b27ba5cb",
				version = 2,
			},
			inheritedObjectUUID = "6bfc3b6f-5111-9b13-a8c6-d21ea71de0d1",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "5ec2cd0f-6905-d93e-8884-9c4fc4140644",
				version = 2,
			},
			inheritedObjectUUID = "2fe4de35-aa2a-b3bc-8e63-18047b5deac9",
			inheritedOverwrites = 
			{
				enabled = false,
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
				enabled = false,
				execute = "local roster = AnyoneCore.Roster\nlocal members = roster and roster.members() or {}\n\nlocal slotByJob = {\n  [21] = \"T1\",\n  [32] = \"T2\",\n  [33] = \"H1\",\n  [40] = \"H2\",\n  [34] = \"M1\",\n  [39] = \"M2\",\n  [30] = \"M2\",\n  [38] = \"R1\",\n  [27] = \"R2\"\n}\n\nlocal assignments = {}\nfor _, member in pairs(members) do\n  local targetSlot = member and slotByJob[member.job]\n  if targetSlot and member.guid then\n    assignments[#assignments + 1] = {\n      guid = member.guid,\n      slot = targetSlot\n    }\n  end\nend\n\nfor _, assignment in ipairs(assignments) do\n  roster.assign(assignment.guid, assignment.slot)\nend\n\nd(string.format(\"[TEMP] Set Roster Slot: assigned %d party members by job\", #assignments))\nself.used = true",
				executeType = 2,
				mechanicTime = 238.3,
				name = "[TEMP] Set Roster Slot",
				timelineIndex = 59,
				timerOffset = -5,
				uuid = "a693008a-043e-4796-972c-10d6ca9f2306",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "d6386801-c781-2791-9917-d74a37af4b30",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "eeb48f78-899d-a4bc-bc9c-b849d1cadfa7",
			},
			objectType = "folder",
		},
	},
	[60] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "7528f215-8633-69e8-a881-adc14475136c",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				execute = "local naurSty = data.naurSty or function(d) return d end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal sourcePos = player and player.pos\n\nlocal d = 3.5355\nlocal targetPositions = {\n  T1 = { x = 100, y = 0, z = 95 },\n  T2 = { x = 100, y = 0, z = 105 },\n  H1 = { x = 95, y = 0, z = 100 },\n  H2 = { x = 105, y = 0, z = 100 },\n  M1 = { x = 100 + d, y = 0, z = 100 - d },\n  R2 = { x = 100 + d, y = 0, z = 100 + d },\n  R1 = { x = 100 - d, y = 0, z = 100 + d },\n  M2 = { x = 100 - d, y = 0, z = 100 - d }\n}\nlocal targetPos = mySlot and targetPositions[mySlot]\n\nif sourcePos and targetPos then\n  local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n  local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n  local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n  local scale = math.min(1, totalDistance / 15)\n  local baseWidth = math.max(0.5, 1 * scale)\n  local tipWidth = math.max(1.5, 3 * scale)\n  local tipLength = math.max(2, 3 * scale)\n  local baseLength = totalDistance - tipLength\n\n  if baseLength > 1 then\n    local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n    naurSty(arrowDrawer):addArrow(\n      sourcePos.x, sourcePos.y, sourcePos.z,\n      heading,\n      baseLength, baseWidth, tipLength, tipWidth,\n      false, flags\n    )\n  end\n\n  local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n  blueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n\n  Argus.addCircleFilled(\n    targetPos.x, targetPos.y, targetPos.z,\n    0.15, 32,\n    0xFF00FF00, nil, 0,\n    0, 0, 0,\n    false, flags\n  )\nend\n\nself.used = true",
				executeType = 2,
				loop = true,
				mechanicTime = 241.3,
				name = "P2 - Initial Role Position",
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 6.6999998092651,
				timerStartOffset = -4.3000001907349,
				uuid = "27705133-68fb-bf15-8917-fe5ab74cb8cb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Judgment Nisi letters at the holder's feet (Splatoon \"P2 Nisi Debuffs\").\n-- Each label lives 4s and is only redrawn when that player's Nisi changes or it nears expiry, so it doesn't blink.\nlocal NISI = {\n    -- [2026-11-13] Colours match the debuff icons (and the B/P/O/G lineup): alpha Blue, beta Orange, gamma Purple, delta Green. ABGR.\n    [2222] = { \"Alpha\", 0xFFFF8C3C }, -- blue\n    [2223] = { \"Beta\", 0xFF00A5FF },  -- orange\n    [2137] = { \"Gamma\", 0xFFFF50B4 }, -- purple\n    [2138] = { \"Delta\", 0xFF00FF00 }, -- green\n}\nlocal s = data.teaNisiText\nif not s then s = {}; data.teaNisiText = s end\nlocal now = Now()\nlocal function clear(id)\n    local cur = s[id]\n    if cur and cur.uuid then AnyoneCore.removeTimedWorldText(cur.uuid) end\n    s[id] = nil\nend\nlocal seen = {}\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nif party then\n    for _, member in pairs(party) do\n        if member and member.id then\n            seen[member.id] = true\n            local found\n            for buff, info in pairs(NISI) do\n                if TensorCore.hasBuff(member, buff) then found = info break end\n            end\n            local cur = s[member.id]\n            if found then\n                if not cur or cur.label ~= found[1] or now >= cur.refreshAt then\n                    -- [2026-11-15] No blink: add the new letter first, then remove the old one (same letter, same spot).\n                    local uuid = AnyoneCore.addTimedWorldTextOnEnt(4000, found[1], member.id, found[2], true, 1.8, 0.3)\n                    if cur and cur.uuid then AnyoneCore.removeTimedWorldText(cur.uuid) end\n                    s[member.id] = { label = found[1], uuid = uuid, refreshAt = now + 3500 }\n                end\n            elseif cur then\n                clear(member.id)\n            end\n        end\n    end\nend\nfor id in pairs(s) do\n    if not seen[id] then clear(id) end\nend\nself.used = true\n",
							endIfUsed = true,
							name = "BJCC Nisi Letters",
							uuid = "9937ac26-23c1-c197-a36a-3ea89207f8f5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				loop = true,
				mechanicTime = 241.3,
				name = "BJCC Nisi Letters",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 118,
				uuid = "dfd57785-6176-cb18-856b-50c0807b371f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-16] User: \"Make a nisi analyzer from logs for who fucked up on which steps\". The fight logs never record the\n-- Nisi / Final Decree debuffs, so this records them live: every party member's Nisi (alpha 2222, beta 2223, gamma 2137,\n-- delta 2138) and Final Decree (B 2224, O 2225, P 2139, G 2140). Passes are grouped into steps (a gap of 4s+ starts a\n-- new step). Mistakes found: Nisi kept through a pass step, Nisi dropped with no receiver, two Nisi on one player,\n-- holder died, and the wrong Nisi at the Final Decree check. Report: LuaMods\\TensorReactions\\NisiReports\\ + console.\nlocal NISI = { [2222] = \"Alpha\", [2223] = \"Beta\", [2137] = \"Gamma\", [2138] = \"Delta\" }\nlocal DECREE = { [2224] = \"Alpha\", [2225] = \"Beta\", [2139] = \"Gamma\", [2140] = \"Delta\" }\nlocal LETTER = { Alpha = \"B\", Beta = \"O\", Gamma = \"P\", Delta = \"G\" }\nlocal now = Now()\nlocal tl = TensorReactions_CurrentTimer or 0\nlocal s = data.teaNisiRec\nif not s or (s.startT and tl < s.startT - 1) or (s.made and now - s.made > 300000) then\n    s = { made = now, startT = tl, hold = {}, dec = {}, names = {}, ev = {}, done = false }\n    data.teaNisiRec = s\nend\nif s.done then return end\nlocal function nm(id) return s.names[id] or tostring(id) end\nlocal function add(kind, txt) s.ev[#s.ev + 1] = { t = tl, kind = kind, txt = txt } end\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal cur, curDec, alive = {}, {}, {}\nfor _, m in pairs(party) do\n    if m and m.id then\n        s.names[m.id] = m.name or s.names[m.id]\n        alive[m.id] = m.hp and (m.hp.current or 0) > 0\n        local list = {}\n        for b, n in pairs(NISI) do if TensorCore.hasBuff(m, b) then list[#list + 1] = n end end\n        cur[m.id] = list\n        for b, n in pairs(DECREE) do if TensorCore.hasBuff(m, b) then curDec[m.id] = n end end\n    end\nend\n-- Nisi changes\nlocal lost, gained = {}, {}\nfor id, list in pairs(cur) do\n    local had = s.hold[id] or {}\n    local hs, cs = {}, {}\n    for _, n in ipairs(had) do hs[n] = true end\n    for _, n in ipairs(list) do cs[n] = true end\n    for n in pairs(hs) do if not cs[n] then lost[#lost + 1] = { id = id, n = n } end end\n    for n in pairs(cs) do if not hs[n] then gained[#gained + 1] = { id = id, n = n } end end\n    if #list >= 2 and not (s.dbl and s.dbl[id]) then\n        s.dbl = s.dbl or {}; s.dbl[id] = true\n        add(\"ERR\", nm(id) .. \" holds TWO Nisi (\" .. table.concat(list, \"+\") .. \") - took a pass while still holding one\")\n    elseif #list < 2 and s.dbl then s.dbl[id] = nil end\n    if #list > 0 and alive[id] == false and not (s.dead and s.dead[id]) then\n        s.dead = s.dead or {}; s.dead[id] = true\n        add(\"ERR\", nm(id) .. \" DIED holding \" .. table.concat(list, \"+\"))\n    end\nend\nif not s.started and #gained > 0 then s.started = true; add(\"INFO\", \"Nisi handed out\"); gained = {} end\n-- A pass can show up as the gain and the loss on different ticks: hold unmatched ones for 1.5s before judging them.\ns.pl = s.pl or {}; s.pg = s.pg or {}\nfor _, l in ipairs(lost) do l.t = tl; s.pl[#s.pl + 1] = l end\nfor _, g in ipairs(gained) do g.t = tl; s.pg[#s.pg + 1] = g end\nlocal function stepFor()\n    if not s.stepAt or tl - s.stepAt > 4 then\n        s.step = (s.step or 0) + 1\n        s.stepHolders = {}\n        for id, l in pairs(s.hold) do if #l > 0 then s.stepHolders[id] = table.concat(l, \"+\") end end\n        add(\"STEP\", \"Pass step \" .. s.step)\n    end\n    s.stepAt = tl\nend\nfor gi = #s.pg, 1, -1 do\n    local g = s.pg[gi]\n    for li, l in ipairs(s.pl) do\n        if l.n == g.n and l.id ~= g.id then\n            stepFor()\n            add(\"PASS\", nm(l.id) .. \" -> \" .. nm(g.id) .. \" (\" .. g.n .. \")\")\n            if s.stepHolders then s.stepHolders[l.id] = nil end\n            table.remove(s.pl, li); table.remove(s.pg, gi)\n            break\n        end\n    end\nend\nfor gi = #s.pg, 1, -1 do\n    local g = s.pg[gi]\n    if tl - g.t > 1.5 then add(\"GAIN\", nm(g.id) .. \" got \" .. g.n .. \" from no one\"); table.remove(s.pg, gi) end\nend\nfor li = #s.pl, 1, -1 do\n    local l = s.pl[li]\n    if tl - l.t > 1.5 then\n        table.remove(s.pl, li)\n        if s.decOut then\n            local d = s.dec[l.id]\n            if d and d ~= l.n then add(\"ERR\", nm(l.id) .. \" resolved \" .. l.n .. \" but Final Decree said \" .. d .. \" (\" .. LETTER[d] .. \")\") end\n            if d and d == l.n then add(\"OK\", nm(l.id) .. \" resolved \" .. l.n .. \" correctly\") end\n            if not d then add(\"ERR\", nm(l.id) .. \" resolved \" .. l.n .. \" with NO Final Decree (needed the \" .. LETTER[l.n] .. \" player)\") end\n        else\n            add(\"ERR\", nm(l.id) .. \" lost \" .. l.n .. \" with no one taking it (expired / not passed)\")\n        end\n    end\nend\n-- Keepers: when a step has been quiet for 4s, anyone who held Nisi at its start and never passed kept it\nif s.stepHolders and s.stepAt and tl - s.stepAt > 4 then\n    for id, n in pairs(s.stepHolders) do\n        -- once Final Decrees are out, keeping the Nisi that matches your own decree is correct\n        if not (s.decOut and s.dec[id] == n) then\n            add(\"ERR\", nm(id) .. \" KEPT \" .. n .. \" through pass step \" .. s.step .. \" (did not pass)\")\n        end\n    end\n    s.stepHolders = nil\nend\n-- Decrees\nfor id, d in pairs(curDec) do\n    if s.dec[id] ~= d then s.dec[id] = d; s.decOut = true; add(\"INFO\", nm(id) .. \" Final Decree \" .. d .. \" (\" .. LETTER[d] .. \")\") end\nend\nfor id, d in pairs(s.dec) do\n    if not curDec[id] and not (s.decGone and s.decGone[id]) then\n        s.decGone = s.decGone or {}; s.decGone[id] = true\n        local h = cur[id] or {}\n        local ok = false\n        for _, n in ipairs(h) do if n == d then ok = true end end\n        if #h > 0 and not ok then add(\"ERR\", nm(id) .. \" had Final Decree \" .. d .. \" but was holding \" .. table.concat(h, \"+\")) end\n    end\nend\nfor id, list in pairs(cur) do s.hold[id] = list end\n-- Write the report once the Nisi are all gone (or the window is ending)\nlocal any = false\nfor _, l in pairs(cur) do if #l > 0 then any = true end end\nif s.started and ((not any and #s.pl == 0 and tl - (s.stepAt or tl) > 2) or tl > s.startT + 130) then\n    s.done = true\n    local lines, errs = {}, 0\n    lines[#lines + 1] = \"TEA Nisi report  \" .. os.date(\"%Y-%m-%d %H:%M:%S\")\n    for _, e in ipairs(s.ev) do\n        if e.kind == \"ERR\" then errs = errs + 1 end\n        lines[#lines + 1] = string.format(\"[%6.1f] %-4s %s\", e.t, e.kind, e.txt)\n    end\n    lines[#lines + 1] = errs == 0 and \"No Nisi mistakes.\" or (errs .. \" mistake(s).\")\n    local txt = table.concat(lines, \"\\n\")\n    d(txt)\n    local dir = GetLuaModsPath() .. \"TensorReactions\\NisiReports\\\\\"\n    if not FolderExists(dir) then FolderCreate(dir) end\n    local f = io.open(dir .. \"nisi_\" .. os.date(\"%Y%m%d_%H%M%S\") .. \".txt\", \"w\")\n    if f then f:write(txt .. \"\\n\"); f:close() end\n    data.teaNisiLastReport = txt\nend\n",
							name = "Record Nisi passes",
							uuid = "3f512331-d95d-62d4-8418-5cd1de2e54f1",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				enabled = false,
				loop = true,
				mechanicTime = 241.3,
				name = "[Analyzer] Nisi pass recorder",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 60,
				timerEndOffset = 131,
				timerStartOffset = -1,
				uuid = "ebee5b23-de87-3370-af75-04007093af54",
				version = 2,
			},
		},
	},
	[62] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "4e523253-6a23-ffe5-8f9b-116eb8f9bc16",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal player = TensorCore.mGetPlayer()\n\nif player and player.id then\n    local drawer = TensorCore.getCachedDrawer(\n        softc(0xFF0000FF),\n        softc(0xFF0000FF),\n        softc(0xFF0000FF),\n        0xFF0000FF,\n        2\n    )\n\n    drawer:addTimedCircleOnEnt(\n        2000,\n        player.id,\n        10,\n        0,\n        false,\n        true\n    )\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Optical Sight circles",
							uuid = "bad05466-a1d5-29a7-8af3-4f1449c79142",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 255.4,
				name = "P2 - Optical Sight Circles",
				timelineIndex = 62,
				timerOffset = -1.7000000476837,
				uuid = "9baa41dd-411e-a736-b1af-a4edf1e62a77",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] \"Safe-area draws\" (TEA NAUR Settings): Auto = subtractive with ArgusDraws+, Simple without it.\nlocal simple = (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))\nif simple then\n  -- Faint green safe ring + the chakram lane as a normal telegraph.\n  TensorCore.getCachedDrawer(0x2200FF00, nil, 0x2200FF00, 0xCC00FF00, 2):addTimedDonut(7100, 100, 0, 100, 15, 20.5, 0, false, true)\n  local lane = TensorCore.getMoogleDrawer()\n  lane:addTimedRect(5700, 99.9923, 0, 121.477, 73, 6, 3.12175, 1800, false, true)\n  lane:addTimedRect(5700, 99.9923, 0, 78.4771, 73, 6, 0.163515, 1800, false, true)\n  self.used = true\n  return\nend\nlocal channel = Argus2.getNextUnusedChannel(true)\nif channel then\n  local drawer = TensorCore.getCachedDrawer(\n    0x4400FF00, 0x8800FF00, 0x6600FF00, 0xDD00FF00, 2,\n    channel,\n    Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n  )\n\n  if drawer then\n    drawer:addTimedDonut(\n      7100,\n      100, 0, 100,\n      15, 20.5,\n      0,\n      false,\n      true,\n      Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n    )\n\n    drawer:addTimedRect(\n      5700,\n      99.9923, 0, 121.477,\n      73, 6, 3.12175,\n      1800,\n      false,\n      true,\n      Argus2.RenderFlags.FLAG_OCCLUDE\n    )\n\n    drawer:addTimedRect(\n      5700,\n      99.9923, 0, 78.4771,\n      73, 6, 0.163515,\n      1800,\n      false,\n      true,\n      Argus2.RenderFlags.FLAG_OCCLUDE\n    )\n  end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw safe outside circle",
							uuid = "db7ea157-87eb-b741-b471-2fa363399fe0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 255.4,
				name = "P2 - Optical Sight Safe Outside",
				timelineIndex = 62,
				timerOffset = -7,
				uuid = "e6a34a0b-cceb-c148-8fbe-cb7f85c2af73",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nNAUR_Shotcall(\"Bait AOE outside\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, false)\nself.used = true",
							endIfUsed = true,
							name = "Outside Bait Shotcall",
							uuid = "2f06b0f8-2688-63b6-8260-a2b0b20a34aa",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 255.4,
				name = "P2 - Optical Sight Outside Shotcall",
				throttleTime = 3000,
				timelineIndex = 62,
				timerOffset = -7,
				uuid = "eabc4505-ec73-8b38-8308-b0f41b88744e",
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
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "ada0c170-92e0-f334-8915-eb6a6ad51b58",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal state = data.teaOpticalSightSafeOutside\nif state and state.occlusionChannel then\n  local drawer = TensorCore.getCachedDrawer(\n    nil, nil, softc(0xFFFFFFFF), nil, 1,\n    state.occlusionChannel,\n    Argus2.RenderFlags.FLAG_OCCLUDE\n  )\n\n  if drawer then\n    drawer:addTimedRect(\n      math.floor(eventArgs.duration * 1000),\n      eventArgs.x, 0, eventArgs.z,\n      eventArgs.aoeLength, eventArgs.aoeWidth, eventArgs.heading,\n      0,\n      false,\n      true,\n      Argus2.RenderFlags.FLAG_OCCLUDE\n    )\n  end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"f0014b1d-699b-7fca-a44d-8e537ab6cc5c",
									true,
								},
							},
							endIfUsed = true,
							name = "Subtract Chakram lane from outside ring",
							uuid = "452d737c-8028-fa5a-9eae-ee74d8263906",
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
							conditionLua = "return eventArgs.aoeID == 18517",
							dequeueIfLuaFalse = true,
							name = "Eye of the Chakram",
							uuid = "f0014b1d-699b-7fca-a44d-8e537ab6cc5c",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				enabled = false,
				eventType = 18,
				mechanicTime = 256.2,
				name = "P2 - Optical Sight Chakram Cutouts",
				timeRange = true,
				timelineIndex = 63,
				timerEndOffset = 1.5,
				timerStartOffset = -6.5,
				uuid = "d13cce5a-705a-88cf-94cc-627bdb6412d4",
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
				name = "TEA NAUR DPS Mitigation",
				uuid = "7e56a327-854c-320b-4d3d-d881e027aff7",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "fd43da3e-f595-eb64-a9b9-015159804086",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- NAUR first Nisi: partner = whoever stands on the partner's clock spot after Photon (MT N, OT S, Regen W, Shield E,\n-- M1 NE, M2 NW, Phys SW, Caster SE; DPS rotate CCW). Locked once for 15 s; roster lookup is the fallback.\nlocal function teaSpotPartner(slot)\n local st = data.teaP2 or {}\n data.teaP2 = st\n local lk = st.nisiSpotPartner\n if lk and lk.slot == slot and os.time() - lk.t <= 15 then\n  local e = TensorCore.mGetEntity(lk.id)\n  if e then return e end\n end\n local bearing = { M1 = 0, M2 = 270, R1 = 180, R2 = 90, T1 = 45, H1 = 315, T2 = 225, H2 = 135 }\n local want = slot and bearing[slot]\n local me = TensorCore.mGetPlayer()\n if not want or not me then return nil end\n local best, bestDiff\n for _, e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if e and e.id ~= me.id and e.pos then\n   local dx, dz = e.pos.x - 100, e.pos.z - 100\n   local r = math.sqrt(dx * dx + dz * dz)\n   if r >= 0.5 and r <= 10 then\n    local diff = math.abs((math.deg(math.atan2(dx, -dz)) - want + 540) % 360 - 180)\n    if diff <= 30 and (not bestDiff or diff < bestDiff) then best, bestDiff = e, diff end\n   end\n  end\n end\n if best then st.nisiSpotPartner = { slot = slot, id = best.id, t = os.time() } end\n return best\nend\nlocal function hasNisi(entity)\n  if not entity then return false end\n  local buffs = TensorCore.getBuffs(entity) or {}\n  for _, buff in pairs(buffs) do\n    local name = buff and buff.name\n    if type(name) == \"string\" and string.find(string.lower(name), \"nisi\", 1, true) then\n      return true\n    end\n  end\n  return false\nend\n\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = -- [2026-11-13] \"First Nisi partner\" setting: Role pair (default, roster T1-M1, H1-M2, T2-R1, H2-R2) or Clock spot.\n((TEA_NAUR_NisiPartner or (TEA_LPDU_Config and TEA_LPDU_Config.values and TEA_LPDU_Config.values.nisiPartnerMode)) == \"spot\" and teaSpotPartner(slot)) or (\npartnerSlot and members and members[partnerSlot])\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do\n      if entity and entity.job == partnerJob then\n        return entity\n      end\n    end\n  end\n  return nil\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal partner = resolvePartner()\nif player and partner and hasNisi(player) and hasNisi(partner) then\n  local state = data.teaP2\n  if state and state.photonPartnerArrow then\n    Argus.deleteTimedShape(state.photonPartnerArrow)\n    state.photonPartnerArrow = nil\n  end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"19e95826-5f09-5e7d-a88d-cba18f749020",
									true,
								},
							},
							name = "Remove partner arrow",
							uuid = "8c147b82-fe38-1465-8b62-b237ac837cc9",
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
							name = "Poll for both partners' Nisi",
							uuid = "19e95826-5f09-5e7d-a88d-cba18f749020",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				loop = true,
				mechanicTime = 262.5,
				name = "P2 - Remove Photon Partner Arrow",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 65,
				timerEndOffset = 5,
				timerStartOffset = -0.10000000149012,
				uuid = "2944c9af-bcdc-d38c-a997-51ac950506d7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR first Nisi: partner = whoever stands on the partner's clock spot after Photon (MT N, OT S, Regen W, Shield E,\n-- M1 NE, M2 NW, Phys SW, Caster SE; DPS rotate CCW). Locked once for 15 s; roster lookup is the fallback.\nlocal function teaSpotPartner(slot)\n local st = data.teaP2 or {}\n data.teaP2 = st\n local lk = st.nisiSpotPartner\n if lk and lk.slot == slot and os.time() - lk.t <= 15 then\n  local e = TensorCore.mGetEntity(lk.id)\n  if e then return e end\n end\n local bearing = { M1 = 0, M2 = 270, R1 = 180, R2 = 90, T1 = 45, H1 = 315, T2 = 225, H2 = 135 }\n local want = slot and bearing[slot]\n local me = TensorCore.mGetPlayer()\n if not want or not me then return nil end\n local best, bestDiff\n for _, e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if e and e.id ~= me.id and e.pos then\n   local dx, dz = e.pos.x - 100, e.pos.z - 100\n   local r = math.sqrt(dx * dx + dz * dz)\n   if r >= 0.5 and r <= 10 then\n    local diff = math.abs((math.deg(math.atan2(dx, -dz)) - want + 540) % 360 - 180)\n    if diff <= 30 and (not bestDiff or diff < bestDiff) then best, bestDiff = e, diff end\n   end\n  end\n end\n if best then st.nisiSpotPartner = { slot = slot, id = best.id, t = os.time() } end\n return best\nend\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = {\n    T1 = \"M1\",\n    M1 = \"T1\",\n    H1 = \"M2\",\n    M2 = \"H1\",\n    T2 = \"R1\",\n    R1 = \"T2\",\n    H2 = \"R2\",\n    R2 = \"H2\"\n  }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = -- [2026-11-13] \"First Nisi partner\" setting: Role pair (default, roster T1-M1, H1-M2, T2-R1, H2-R2) or Clock spot.\n((TEA_NAUR_NisiPartner or (TEA_LPDU_Config and TEA_LPDU_Config.values and TEA_LPDU_Config.values.nisiPartnerMode)) == \"spot\" and teaSpotPartner(slot)) or (\npartnerSlot and members and members[partnerSlot])\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do\n      if entity and entity.job == partnerJob then\n        return entity\n      end\n    end\n  end\n  return nil\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal partner = resolvePartner()\nlocal livePartner = partner and partner.id and TensorCore.mGetEntity(partner.id) or partner\n-- [2026-11-13] Remember the 1st-pass partner: NAUR 2nd pass is \"Same partners as First Pass\".\nif livePartner and livePartner.id then data.teaP2 = data.teaP2 or {}; data.teaP2.nisiFirstPartner = livePartner.id end\nlocal sourcePos = player and player.pos\nlocal targetPos = livePartner and livePartner.pos\n\n-- [2026-11-13] Same arrow as the 3rd pass / Gavel: readable minimum size, stops short of the partner, 1.2 y ring on them in\n-- the colour of the Nisi being passed (alpha blue, beta orange, gamma purple, delta green).\nlocal function nisiColor(e)\n  if not e then return nil end\n  for id, c in pairs({ [2222] = 0xFFFF8C3C, [2223] = 0xFF00A5FF, [2137] = 0xFFFF50B4, [2138] = 0xFF00FF00 }) do\n    if TensorCore.hasBuff(e, id) then return c end\n  end\nend\nif sourcePos and targetPos then\n  local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n  local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n  local arrowDistance = math.max(0, totalDistance - 0.8)\n  local scale = math.min(1, arrowDistance / 15)\n  local tipLength = math.max(1.2, math.min(3, arrowDistance * 0.4))\n  local baseLength = arrowDistance - tipLength\n  if baseLength > 0.3 then\n    naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(sourcePos.x, sourcePos.y, sourcePos.z,\n      TensorCore.getHeadingToTarget(sourcePos, targetPos), baseLength, math.max(0.6, scale), tipLength, math.max(1.8, 3 * scale), false, flags)\n  end\n  local c = nisiColor(player) or nisiColor(livePartner) or 0xFFFFFFFF\n  TensorCore.getCachedDrawer(nil, nil, c, c, 4):addCircle(targetPos.x, targetPos.y, targetPos.z, 1.2, false, flags)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"28592b6c-1600-9acb-8a35-9bfa42332e9e",
									true,
								},
							},
							name = "Draw partner arrow",
							uuid = "3467ce89-ad7a-d86c-a15a-9155d5da0d59",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- NAUR first Nisi: partner = whoever stands on the partner's clock spot after Photon (MT N, OT S, Regen W, Shield E,\n-- M1 NE, M2 NW, Phys SW, Caster SE; DPS rotate CCW). Locked once for 15 s; roster lookup is the fallback.\nlocal function teaSpotPartner(slot)\n local st = data.teaP2 or {}\n data.teaP2 = st\n local lk = st.nisiSpotPartner\n if lk and lk.slot == slot and os.time() - lk.t <= 15 then\n  local e = TensorCore.mGetEntity(lk.id)\n  if e then return e end\n end\n local bearing = { M1 = 0, M2 = 270, R1 = 180, R2 = 90, T1 = 45, H1 = 315, T2 = 225, H2 = 135 }\n local want = slot and bearing[slot]\n local me = TensorCore.mGetPlayer()\n if not want or not me then return nil end\n local best, bestDiff\n for _, e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if e and e.id ~= me.id and e.pos then\n   local dx, dz = e.pos.x - 100, e.pos.z - 100\n   local r = math.sqrt(dx * dx + dz * dz)\n   if r >= 0.5 and r <= 10 then\n    local diff = math.abs((math.deg(math.atan2(dx, -dz)) - want + 540) % 360 - 180)\n    if diff <= 30 and (not bestDiff or diff < bestDiff) then best, bestDiff = e, diff end\n   end\n  end\n end\n if best then st.nisiSpotPartner = { slot = slot, id = best.id, t = os.time() } end\n return best\nend\nlocal player = TensorCore.mGetPlayer()\nif player and TensorCore.isDPS(player) then\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = {\n    M1 = \"T1\",\n    M2 = \"H1\",\n    R1 = \"T2\",\n    R2 = \"H2\"\n  }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = -- [2026-11-13] \"First Nisi partner\" setting: Role pair (default, roster T1-M1, H1-M2, T2-R1, H2-R2) or Clock spot.\n((TEA_NAUR_NisiPartner or (TEA_LPDU_Config and TEA_LPDU_Config.values and TEA_LPDU_Config.values.nisiPartnerMode)) == \"spot\" and teaSpotPartner(slot)) or (\npartnerSlot and members and members[partnerSlot])\n  local partnerJob = member and member.job\n  local partnerName = partnerJob and TensorCore.getJobNameByID(partnerJob)\n  if partnerName then\n    NAUR_Shotcall(\"Stack on \" .. partnerName, not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n  end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"28592b6c-1600-9acb-8a35-9bfa42332e9e",
									true,
								},
							},
							endIfUsed = true,
							name = "Photon Partner CCW shotcall",
							uuid = "8903b4db-5588-693d-b7ee-15ba73488367",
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
							conditionLua = "-- NAUR first Nisi: partner = whoever stands on the partner's clock spot after Photon (MT N, OT S, Regen W, Shield E,\n-- M1 NE, M2 NW, Phys SW, Caster SE; DPS rotate CCW). Locked once for 15 s; roster lookup is the fallback.\nlocal function teaSpotPartner(slot)\n local st = data.teaP2 or {}\n data.teaP2 = st\n local lk = st.nisiSpotPartner\n if lk and lk.slot == slot and os.time() - lk.t <= 15 then\n  local e = TensorCore.mGetEntity(lk.id)\n  if e then return e end\n end\n local bearing = { M1 = 0, M2 = 270, R1 = 180, R2 = 90, T1 = 45, H1 = 315, T2 = 225, H2 = 135 }\n local want = slot and bearing[slot]\n local me = TensorCore.mGetPlayer()\n if not want or not me then return nil end\n local best, bestDiff\n for _, e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if e and e.id ~= me.id and e.pos then\n   local dx, dz = e.pos.x - 100, e.pos.z - 100\n   local r = math.sqrt(dx * dx + dz * dz)\n   if r >= 0.5 and r <= 10 then\n    local diff = math.abs((math.deg(math.atan2(dx, -dz)) - want + 540) % 360 - 180)\n    if diff <= 30 and (not bestDiff or diff < bestDiff) then best, bestDiff = e, diff end\n   end\n  end\n end\n if best then st.nisiSpotPartner = { slot = slot, id = best.id, t = os.time() } end\n return best\nend\nlocal function hasNisi(entity)\n  if not entity then return false end\n  local buffs = TensorCore.getBuffs(entity) or {}\n  for _, buff in pairs(buffs) do\n    local name = buff and buff.name\n    if type(name) == \"string\" and string.find(string.lower(name), \"nisi\", 1, true) then\n      return true\n    end\n  end\n  return false\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal slot = roster and roster.mySlot()\nlocal partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\nlocal partnerSlot = slot and partners[slot]\nlocal members = roster and roster.members()\nlocal member = -- [2026-11-13] \"First Nisi partner\" setting: Role pair (default, roster T1-M1, H1-M2, T2-R1, H2-R2) or Clock spot.\n((TEA_NAUR_NisiPartner or (TEA_LPDU_Config and TEA_LPDU_Config.values and TEA_LPDU_Config.values.nisiPartnerMode)) == \"spot\" and teaSpotPartner(slot)) or (\npartnerSlot and members and members[partnerSlot])\nlocal partnerJob = member and member.job\nlocal partner\nlocal party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\nif party and partnerJob then\n  for _, entity in pairs(party) do\n    if entity and entity.job == partnerJob then\n      partner = entity\n      break\n    end\n  end\nend\nif not player or not partner then return false end\nreturn hasNisi(player) ~= hasNisi(partner)",
							name = "Exactly one partner has Nisi",
							uuid = "28592b6c-1600-9acb-8a35-9bfa42332e9e",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 262.5,
				name = "P2 - Photon Partner Arrow",
				timeRange = true,
				timelineIndex = 65,
				timerEndOffset = 5,
				timerStartOffset = -0.10000000149012,
				uuid = "d2f33b36-4492-373e-ab4d-46b146f5555d",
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
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 18486,
							name = "Mechanic event",
							uuid = "9b37f249-a5bf-7f92-a320-ca51d4f9f529",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				enabled = false,
				eventType = 2,
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nif not player then self.used = true return end\nif TensorCore.isDPS(player) then\n  local slot = (NAUR_Roster or AnyoneCore.Roster) and (NAUR_Roster or AnyoneCore.Roster).mySlot()\n  local partners = { M1 = \"T1\", M2 = \"H1\", R1 = \"T2\", R2 = \"H2\" }\n  local partner = slot and partners[slot]\n  if partner then\n    NAUR_Shotcall(\"Photon: one HP - move to \" .. partner .. \" partner CCW\", not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n  else\n    NAUR_Shotcall(\"Photon: one HP - move to partner CCW\", not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n  end\nelse\n  NAUR_Shotcall(\"Photon - party to one HP\", not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\nend\nself.used = true",
				executeType = 2,
				mechanicTime = 262.5,
				name = "P2 - Photon Partner CCW",
				timeRange = true,
				timelineIndex = 65,
				timerEndOffset = 0.5,
				timerStartOffset = -4,
				uuid = "c8cfbac5-60a8-0145-9958-59c77f60b2d0",
				version = 2,
			},
		},
	},
	[66] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "fd4538f7-c887-d365-b703-2544f46292fb",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nif player and TensorCore.hasBuff(player, 2143) then NAUR_Shotcall(\"Lightning: move to T1 north and pass\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true) end\nself.used = true",
				executeType = 2,
				mechanicTime = 272.7,
				name = "P2 - Pass Lightning to T1",
				timelineIndex = 66,
				timerOffset = -7.6999998092651,
				uuid = "ab5a6583-5372-6478-9e97-090d8d78b424",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos or not TensorCore.hasBuff(player, 2143) then return end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not roster.isReady() then return end\nlocal receiver = roster.entOf(\"T1\")\nif not receiver or receiver.id == player.id or not receiver.pos then return end\nlocal distance = TensorCore.getDistance2d(player.pos, receiver.pos)\nif distance <= 1.3 then return end\nlocal drawer = TensorCore.getCachedDrawer(0xFFFF99DD, 0xFFFF99DD, 0xFFFFFFFF, 0xFFFFFFFF, 2)\nlocal tip = math.min(1.1, distance * 0.4)\nnaurSty(drawer):addArrow(player.pos.x, player.pos.y, player.pos.z,\n    TensorCore.getHeadingToTarget(player.pos, receiver.pos),\n    distance - tip, 0.4, tip, 1.1, false, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\nself.used = true\n",
							name = "Lightning - Pass 1 arrow",
							uuid = "271889ec-5abc-a86a-a99a-0cbd89119e63",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 272.7,
				name = "Lightning - Pass 1 arrow",
				timeRange = true,
				timelineIndex = 66,
				timerEndOffset = 0.2,
				timerStartOffset = -8,
				uuid = "f7560aa1-92e4-e71c-bc27-6d28386f4b87",
				version = 2,
			},
		},
	},
	[67] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "c5137c8d-af2f-2c61-acf6-242b681a1f1d",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "19c31bf9-cc13-1785-f849-f4e3da3d8fc9",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw water",
				uuid = "81e89db0-9453-ca90-bd4a-a9c3ba8b2f83",
				version = 2,
			},
			inheritedObjectUUID = "c5454524-b20f-4f3b-b465-d68dee5d8c82",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "ff3a3934-7187-d228-8be6-f749429c78c0",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal water\nfor _, member in pairs(party) do\n  if member and TensorCore.hasBuff(member, 2142) then water = member break end\nend\nif not player or not water then self.used = true return end\n\nlocal _, _, _, _, outlineThickness = TensorCore.getMoogleColors()\nlocal drawer = TensorCore.getCachedDrawer(\n  0x30FF0000, 0x60FF0000, 0xA0FF0000, 0xFFFF0000,\n  outlineThickness, 0, flags\n)\ndrawer:addTimedCircleOnEnt(5000, water.id, 8, 0, false, false, flags)\n\nif water.id == player.id then\n  NAUR_Shotcall(\"Water to D\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true)\n  local destination = { x = 86, y = 0, z = 100 }\n  local heading = TensorCore.getHeadingToTarget(player.pos, destination)\n  local length = math.max(1, TensorCore.getDistance2d(player.pos, destination) - 1)\n  -- The holder's guide arrow is \"[Draw] Water N to D/B\".\nelseif not TensorCore.hasBuff(player, 2143) and\n       (TensorCore.isHealer(player) or ((NAUR_Roster or AnyoneCore.Roster) and ((NAUR_Roster or AnyoneCore.Roster).mySlot() == \"R1\" or (NAUR_Roster or AnyoneCore.Roster).mySlot() == \"R2\"))) then\n  -- Anyone still carrying Water Resistance Down II (2144, extra water damage) must stay out of this stack.\n  -- The name check below is only a fallback.\n  local waterVuln = TensorCore.hasBuff(player, 2144)\n  for _, b in pairs(TensorCore.getBuffs(player) or {}) do\n    if b and type(b.name) == \"string\" and string.find(string.lower(b.name), \"water resistance\", 1, true) then waterVuln = true break end\n  end\n  if waterVuln then\n    NAUR_Shotcall(\"Water vuln: don't stack\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n  else\n    NAUR_Shotcall(\"Stack with water\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n    -- [2026-11-13] Arrow in the guidance style (red/orange/yellow, white outline) and thicker: the old blue one blended\n    -- into the blue water AoE.\n    TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2):addTimedArrowOnEnt(5000, player.id, 1, 0.6, 1.2, 1.8, water.id, 0, false, 0, false, flags)\n  end\nend\nself.used = true",
				executeType = 2,
				mechanicTime = 277.3,
				name = "P2 - First Water Stack",
				timelineIndex = 67,
				timerOffset = -5,
				uuid = "b63ad4d0-2e58-77ba-9aaf-6e726defde25",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR: the Compressed Water holder drops the stack at waymark D (falls back to 86, 100 if D isn't placed).\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\nif not sourcePos then self.used = true return end\nlocal wx, wy, wz, active = Argus.getWaymarkInfo(4)\nlocal targetPos = (active and wx and wz) and { x = wx, y = wy or sourcePos.y, z = wz } or { x = 86, y = sourcePos.y, z = 100 }\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\nlocal scale = math.min(1, totalDistance / 15)\nlocal tipLength = math.max(2, 3 * scale)\nlocal baseLength = totalDistance - tipLength\nif baseLength > 1 then\n    local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n    naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, TensorCore.getHeadingToTarget(sourcePos, targetPos),\n        baseLength, math.max(0.5, scale), tipLength, math.max(1.5, 3 * scale), false, flags)\nend\nlocal blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\nblueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\nArgus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nself.used = true\n",
							conditions = 
							{
								
								{
									"946ac9e1-2589-d664-99f5-5927822654db",
									true,
								},
							},
							endIfUsed = true,
							name = "[Draw] Water 1 to D",
							uuid = "358921f9-2dd2-c35f-a280-31e3832a92a8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffID = 2142,
							category = "Self",
							name = "Has Compressed Water",
							uuid = "946ac9e1-2589-d664-99f5-5927822654db",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 277.3,
				name = "[Draw] Water 1 to D",
				timeRange = true,
				timelineIndex = 67,
				timerStartOffset = -10,
				uuid = "1b5c71a2-a364-6505-a3f5-09e233a6fc3d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "def6b448-cdf0-0da9-b900-f0804da15bbb",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "0d26380f-c7aa-911c-b80f-ca3e1251e0c9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal s=data.tea_lpdu_buffTimers\nif not s then\n s={entries={},generation=0};data.tea_lpdu_buffTimers=s\n function s.remove(entry)\n  AnyoneCore.removeTimedWorldText(entry.uuid)\n  if entry.lightningCircle then Argus.deleteTimedShape(entry.lightningCircle) end\n end\n function s.visit(member,id,color,height,prefix)\n  local key=tostring(member.id)..\":\"..tostring(id)\n  local entry=s.entries[key]\n  local buff=TensorCore.getBuff(member,id)\n  if buff and buff.duration and buff.duration>0 and member.hp.current>0 then\n   if id==2142 then\n    local history=data.tea_lpdu_water\n    if not history then history={};data.tea_lpdu_water=history end\n    if history.current~=member.id then history.previous=history.current;history.current=member.id end\n   end\n   local deadline=Now()+buff.duration*1000\n   if entry and math.abs(entry.deadline-deadline)>1500 then\n    s.remove(entry);s.entries[key]=nil;entry=nil\n   end\n   if not entry then\n    local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(buff.duration*1000),member.id,color,true,1.3,height,0,prefix)\n    if uuid then entry={uuid=uuid,deadline=deadline};s.entries[key]=entry end\n   end\n   if entry then\n    entry.seen = s.generation\n    -- Water previews for five seconds. Use Lightning's live remaining time.\n    if id == 2143 and buff.duration <= 5 and not entry.lightningCircle then\n     local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n     local drawer = TensorCore.getCachedDrawer(\n      0x3000FFFF, 0x6000FFFF, softc(0xA000FFFF), 0xFF00FFFF, 2, 0, flags\n     )\n     entry.lightningCircle = drawer:addTimedCircleOnEnt(\n      math.floor(buff.duration * 1000), member.id, 8, 0, false, false, flags\n     )\n    end\n   end\n  end\n end\nend\ns.generation=s.generation+1\nlocal party=TensorCore.getEntityGroupList(\"Party\")\nfor _,member in pairs(party or {}) do\n if member.id and member.hp then\n  s.visit(member,2142,0xFFFFCC66,2.5,\"Water \")\n  s.visit(member,2143,0xFFFF99DD,3.2,\"Lightning \")\n end\nend\nlocal player = TensorCore.mGetPlayer()\nif player and player.id and player.hp then\n s.visit(player,2143,0xFFFF99DD,3.2,\"Lightning \")\nend\nfor key,entry in pairs(s.entries) do\n if entry.seen~=s.generation then s.remove(entry);s.entries[key]=nil end\nend\nself.used=true",
							name = "Water and Lightning - Following countdowns",
							uuid = "d778102c-f69b-76e8-98f7-c71ad06891ac",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 277.3,
				name = "Water and Lightning - Following countdowns",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 67,
				timerEndOffset = 66,
				timerStartOffset = -39,
				uuid = "ce3c10f0-8f3b-6b10-a1dd-1a8a4e9ad6c9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local old=eventArgs.oldData\nlocal s=old and old.tea_lpdu_buffTimers\nif s then\n for _, entry in pairs(s.entries) do\n  AnyoneCore.removeTimedWorldText(entry.uuid)\n  if entry.lightningCircle then Argus.deleteTimedShape(entry.lightningCircle) end\n end\nend\nself.used=true",
							name = "Water and Lightning - Wipe cleanup",
							uuid = "95e36a3a-f42d-d4cb-a0b1-6c0e26618718",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 9,
				loop = true,
				mechanicTime = 277.3,
				name = "Water and Lightning - Wipe cleanup",
				timeRange = true,
				timelineIndex = 67,
				timerEndOffset = 1100,
				timerStartOffset = -277.29998779297,
				uuid = "cb95301b-7dbb-600e-bc47-7dd54882ac1d",
				version = 2,
			},
		},
	},
	[68] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "2e873eeb-7755-c34d-8aaa-6b41469f8aec",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal slot = (NAUR_Roster or AnyoneCore.Roster) and (NAUR_Roster or AnyoneCore.Roster).mySlot()\nif slot == \"T2\" or slot == \"R1\" then NAUR_Shotcall(\"Bait Earth Missile south beside partner\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true) end\nself.used = true",
				executeType = 2,
				mechanicTime = 288.6,
				name = "P2 - Earth Missile Bait",
				timelineIndex = 68,
				timerOffset = -6.9000000953674,
				uuid = "768dcb05-8945-66a0-8eee-70c353995069",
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
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 18510,
							name = "Mechanic event",
							uuid = "f555fa06-4ef7-0563-be26-c83bca507fdd",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 3,
				execute = "local duration = math.max(1000, math.floor(((eventArgs and eventArgs.channelTimeMax) or 2.7) * 1000 + 0.5))\nlocal caster = eventArgs and eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\nlocal origin = caster and caster.pos\nlocal party = TensorCore.getEntityGroupList(\"Party\", \"Number\") or {}\nlocal furthest = {}\n\nif origin then\n  for _, entity in pairs(party) do\n    local pos = entity and entity.pos\n    if entity and pos then\n      local distance = TensorCore.getDistance2d(origin, pos)\n      if distance then\n        if not furthest[1] or distance > furthest[1].distance then\n          furthest[2] = furthest[1]\n          furthest[1] = { entity = entity, distance = distance }\n        elseif not furthest[2] or distance > furthest[2].distance then\n          furthest[2] = { entity = entity, distance = distance }\n        end\n      end\n    end\n  end\nend\n\nlocal drawer = TensorCore.getMoogleDrawer()\nif drawer then\n  for index = 1, 2 do\n    local target = furthest[index] and furthest[index].entity\n    if target and target.id then\n      drawer:addTimedCircleOnEnt(duration, target.id, 5, 0, false, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n    end\n  end\nend\n\nself.used = true",
				executeType = 2,
				mechanicTime = 288.6,
				name = "P2 - Earth Missile Circles",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 0.5,
				timerStartOffset = -3.5,
				uuid = "2ae9e769-e3ab-2e78-a0cd-53d04150f7ba",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() then return end\nlocal slot = roster.mySlot()\nif slot ~= \"T2\" and slot ~= \"R1\" then return end\n-- Arena south, with separate west/east spots for the two baiters.\nlocal x = slot == \"T2\" and 96 or 103\nlocal duration = math.floor((285.5 - TensorReactions_CurrentTimer) * 1000)\nif duration <= 0 then return end\nTensorCore.getStaticDrawer(0xA040FF20, 2):addTimedCircle(duration, x, 0, 117.5, 1.2, 0, false, true)\nself.used = true\n",
							name = "Earth Missile - South bait spots",
							uuid = "bcf0d0d3-e02a-a490-9343-edbd9b896b78",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 288.6,
				name = "Earth Missile - South bait spots",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = -3.1,
				timerStartOffset = -7,
				uuid = "9a880dca-cf9a-4636-9b0b-20392ad00f5e",
				version = 2,
			},
		},
	},
	[69] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "d8367e60-e4e9-65d4-9e1f-d5e576139ee7",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nif player and TensorCore.isTank(player) then NAUR_Shotcall(\"Tank: soak a hidden mine\", not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true) end\nself.used = true",
				executeType = 2,
				mechanicTime = 290.6,
				name = "P2 - Hidden Minefield",
				timelineIndex = 69,
				timerOffset = -2.7000000476837,
				uuid = "b4c37956-8244-49de-9b77-98eda02c7868",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local source = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\nif not source or not source.pos then return end\nlocal mines = data.teaHiddenMines or {}\ndata.teaHiddenMines = mines\nlocal pos = {x = source.pos.x, y = source.pos.y, z = source.pos.z}\nlocal drawer = TensorCore.getStaticDrawer(0xD020A0FF, 2)\nlocal shape = drawer:addTimedCircle(9000, pos.x, pos.y, pos.z, 1.2, 0, false, true)\n-- [mines 2026-11-12] The mine's real AoE (game onAOECreate for Hidden Minefield: circle, aoeLength 5), drawn like a\n-- normal Moogle telegraph until the OT pops it. Shown to everyone but the OT (who steps on both mines).\nlocal faint\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not (roster and roster.mySlot and roster.mySlot() == \"T2\") then\n    faint = TensorCore.getMoogleDrawer():addTimedCircle(9000, pos.x, pos.y, pos.z, 5, 0, false, true)\nend\nmines[#mines + 1] = {pos = pos, shape = shape, faint = faint}\nself.used = true\n",
							conditions = 
							{
								
								{
									"d0ec2887-59eb-525e-b684-e16c150c37b0",
									true,
								},
								
								{
									"a5ccbe18-9350-baf5-9325-5c0902d2d5aa",
									true,
								},
							},
							name = "Hidden Minefield - Mark mine locations",
							uuid = "4adc9d74-3129-7fb5-a220-45bc744210ea",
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
							eventEntityContentID = 9216,
							name = "Brute Justice",
							uuid = "d0ec2887-59eb-525e-b684-e16c150c37b0",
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
							name = "Mine event",
							spellIDList = 
							{
								18513,
							},
							uuid = "a5ccbe18-9350-baf5-9325-5c0902d2d5aa",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 3,
				loop = true,
				mechanicTime = 290.6,
				name = "Hidden Minefield - Mark mine locations",
				timeRange = true,
				timelineIndex = 69,
				timerEndOffset = 1,
				timerStartOffset = -5,
				uuid = "711658c4-0741-9d62-b380-9df749811c69",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local mines = data.teaHiddenMines\nlocal source = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\nif not mines or not source or not source.pos then return end\n-- Detonation can use a different helper entity at the same location.\nfor index, mine in ipairs(mines) do\n    if TensorCore.getDistance2d(source.pos, mine.pos) < 1 then\n        if mine.shape then Argus.deleteTimedShape(mine.shape) end\n        if mine.faint then Argus.deleteTimedShape(mine.faint) end\n        table.remove(mines, index)\n        break\n    end\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"23b378f7-ab70-2742-a5b8-277e940404d8",
									true,
								},
								
								{
									"f980d74c-3b94-333f-b932-ef3d8b1a0f6e",
									true,
								},
							},
							name = "Hidden Minefield - Clear triggered mine",
							uuid = "06ac4683-8eaa-86c2-84e7-80d305427f50",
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
							eventEntityContentID = 9216,
							name = "Brute Justice",
							uuid = "23b378f7-ab70-2742-a5b8-277e940404d8",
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
							name = "Mine event",
							spellIDList = 
							{
								18514,
							},
							uuid = "f980d74c-3b94-333f-b932-ef3d8b1a0f6e",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 2,
				loop = true,
				mechanicTime = 290.6,
				name = "Hidden Minefield - Clear triggered mine",
				timeRange = true,
				timelineIndex = 69,
				timerEndOffset = 9,
				timerStartOffset = -1,
				uuid = "eb123093-8f90-dd47-9eb5-40e5887e2914",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "for _, mine in ipairs(data.teaHiddenMines or {}) do\n    if mine.shape then Argus.deleteTimedShape(mine.shape) end\n    if mine.faint then Argus.deleteTimedShape(mine.faint) end\nend\ndata.teaHiddenMines = nil\nself.used = true\n",
							name = "Hidden Minefield - Wipe cleanup",
							uuid = "2072d0dc-a14c-17c9-8f35-d70b9a533a9b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 9,
				mechanicTime = 290.6,
				name = "Hidden Minefield - Wipe cleanup",
				timeRange = true,
				timelineIndex = 69,
				timerEndOffset = 950,
				timerStartOffset = -310,
				uuid = "8e3ace4e-9d8b-0e18-b67f-ea8ad9a805ab",
				version = 2,
			},
		},
	},
	[70] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "b4d72e27-e556-c0e6-b9fd-3c8d67b5047e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 65,
							name = "Mechanic event",
							uuid = "2cdf1425-0be9-6b35-b870-9b8cdc3f461c",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 4,
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.teaP2 = data.teaP2 or {}\n\nif not eventArgs or eventArgs.markerID ~= 65 then\n  self.used = true\n  return\nend\n\nlocal defaultSideBySlot = {\n  M1 = \"west\",\n  M2 = \"west\",\n  R1 = \"east\",\n  R2 = \"east\"\n}\n\nlocal function findEntity(entityID)\n  if not entityID then return nil end\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\") or {}\n  for _, entity in pairs(party) do\n    if entity and entity.id == entityID then\n      return entity\n    end\n  end\n  return nil\nend\n\nlocal function drawAndCall(marker, side, localSlot)\n  if not marker then return end\n\n  local drawer = TensorCore.getCachedDrawer(0x4400FF00, 0x8800FF00, 0x6600FF00, 0xDD00FF00, 2)\n  if drawer then\n    drawer:addTimedCircleOnEnt(5000, marker, 5, 0, false, true)\n  end\n\n  local markerSlot = (NAUR_Roster or AnyoneCore.Roster).slotOf(marker.guid)\n  if localSlot and markerSlot and localSlot == markerSlot then\n    NAUR_Shotcall(\"put enum \" .. side, not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true)\n  else\n    local jobName = marker.job and TensorCore.getJobNameByID(marker.job)\n    if jobName then\n      NAUR_Shotcall(\"stack with \" .. side .. \" enumeration \" .. jobName, not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true)\n    end\n  end\nend\n\nlocal slot = (NAUR_Roster or AnyoneCore.Roster).mySlot()\nlocal marker = findEntity(eventArgs.entityID)\nlocal markerSlot = marker and (NAUR_Roster or AnyoneCore.Roster).slotOf(marker.guid)\n\nif not marker or not markerSlot then\n  self.used = true\n  return\nend\n\nlocal state = data.teaP2.enumerationMarkers\nif not state or state.resolved then\n  state = { count = 0 }\n  data.teaP2.enumerationMarkers = state\nend\n\nif not state[marker.id] then\n  state.count = (state.count or 0) + 1\n  state[marker.id] = {\n    entity = marker,\n    slot = markerSlot,\n    defaultSide = defaultSideBySlot[markerSlot]\n  }\nend\n\nif state.count < 2 then\n  self.used = true\n  return\nend\n\nif state.resolved then\n  self.used = true\n  return\nend\n\nlocal sideBySlot = {\n  M1 = \"west\",\n  M2 = \"west\",\n  R1 = \"east\",\n  R2 = \"east\"\n}\n\nlocal westMarkers = 0\nlocal eastMarkers = 0\nfor _, record in pairs(state) do\n  if type(record) == \"table\" and record.slot then\n    if record.defaultSide == \"west\" then\n      westMarkers = westMarkers + 1\n    elseif record.defaultSide == \"east\" then\n      eastMarkers = eastMarkers + 1\n    end\n  end\nend\n\nif westMarkers == 2 or eastMarkers == 2 then\n  sideBySlot.M1 = \"east\"\n  sideBySlot.M2 = \"west\"\n  sideBySlot.R1 = \"west\"\n  sideBySlot.R2 = \"east\"\nend\n\nlocal ownSide\nif slot == \"H1\" then\n  ownSide = \"west\"\nelseif slot == \"H2\" then\n  ownSide = \"east\"\nelseif slot then\n  ownSide = sideBySlot[slot]\nend\n\nlocal selected\nif ownSide then\n  for _, record in pairs(state) do\n    if type(record) == \"table\" and record.entity and sideBySlot[record.slot] == ownSide then\n      selected = record.entity\n      break\n    end\n  end\nend\n\nif selected then\n  drawAndCall(selected, ownSide, slot)\nend\n\nstate.resolved = true\nself.used = true",
				executeType = 2,
				mechanicTime = 292.7,
				name = "P2 - Enumeration",
				timeRange = true,
				timelineIndex = 70,
				timerEndOffset = 0.5,
				timerStartOffset = -6,
				uuid = "865427eb-812d-82dd-875c-c669ca8b16a3",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = {\n    T1 = \"M1\",\n    M1 = \"T1\",\n    H1 = \"M2\",\n    M2 = \"H1\",\n    T2 = \"R1\",\n    R1 = \"T2\",\n    H2 = \"R2\",\n    R2 = \"H2\"\n  }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = partnerSlot and members and members[partnerSlot]\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do\n      if entity and entity.job == partnerJob then\n        return entity\n      end\n    end\n  end\n  return nil\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal partner = resolvePartner()\n-- [2026-11-13] NAUR: \"Same partners as First Pass\" -> use the partner the 1st pass locked in, roster as fallback.\nlocal firstID = data.teaP2 and data.teaP2.nisiFirstPartner\nlocal firstEnt = firstID and TensorCore.mGetEntity(firstID)\nif firstEnt then partner = firstEnt end\nlocal livePartner = partner and partner.id and TensorCore.mGetEntity(partner.id) or partner\nlocal sourcePos = player and player.pos\nlocal targetPos = livePartner and livePartner.pos\n\n-- [2026-11-13] Same arrow as the 3rd pass / Gavel: readable minimum size, stops short of the partner, 1.2 y ring on them in\n-- the colour of the Nisi being passed (alpha blue, beta orange, gamma purple, delta green).\nlocal function nisiColor(e)\n  if not e then return nil end\n  for id, c in pairs({ [2222] = 0xFFFF8C3C, [2223] = 0xFF00A5FF, [2137] = 0xFFFF50B4, [2138] = 0xFF00FF00 }) do\n    if TensorCore.hasBuff(e, id) then return c end\n  end\nend\nif sourcePos and targetPos then\n  local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n  local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n  local arrowDistance = math.max(0, totalDistance - 0.8)\n  local scale = math.min(1, arrowDistance / 15)\n  local tipLength = math.max(1.2, math.min(3, arrowDistance * 0.4))\n  local baseLength = arrowDistance - tipLength\n  if baseLength > 0.3 then\n    naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(sourcePos.x, sourcePos.y, sourcePos.z,\n      TensorCore.getHeadingToTarget(sourcePos, targetPos), baseLength, math.max(0.6, scale), tipLength, math.max(1.8, 3 * scale), false, flags)\n  end\n  local c = nisiColor(player) or nisiColor(livePartner) or 0xFFFFFFFF\n  TensorCore.getCachedDrawer(nil, nil, c, c, 4):addCircle(targetPos.x, targetPos.y, targetPos.z, 1.2, false, flags)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"52574083-67a3-b14f-a6c7-4f93dae85c1b",
									true,
								},
							},
							name = "Draw partner arrow",
							uuid = "ad233c18-5092-0f3a-91c8-5eadca57c791",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nif player and TensorCore.isDPS(player) then\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = {\n    M1 = \"T1\",\n    M2 = \"H1\",\n    R1 = \"T2\",\n    R2 = \"H2\"\n  }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = partnerSlot and members and members[partnerSlot]\n  local partnerJob = member and member.job\n  local partnerName = partnerJob and TensorCore.getJobNameByID(partnerJob)\n  if partnerName then\n    NAUR_Shotcall(\"Stack on \" .. partnerName, not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n  end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"52574083-67a3-b14f-a6c7-4f93dae85c1b",
									true,
								},
							},
							endIfUsed = true,
							name = "Photon Partner CCW shotcall",
							uuid = "8cc3c298-dbef-90bf-b244-e4b6103d8234",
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
							conditionLua = "local function hasNisi(entity)\n  if not entity then return false end\n  local buffs = TensorCore.getBuffs(entity) or {}\n  for _, buff in pairs(buffs) do\n    local name = buff and buff.name\n    if type(name) == \"string\" and string.find(string.lower(name), \"nisi\", 1, true) then\n      return true\n    end\n  end\n  return false\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal slot = roster and roster.mySlot()\nlocal partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\nlocal partnerSlot = slot and partners[slot]\nlocal members = roster and roster.members()\nlocal member = partnerSlot and members and members[partnerSlot]\nlocal partnerJob = member and member.job\nlocal partner\nlocal party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\nif party and partnerJob then\n  for _, entity in pairs(party) do\n    if entity and entity.job == partnerJob then\n      partner = entity\n      break\n    end\n  end\nend\n-- [2026-11-13] Same partner as the 1st pass when known.\nlocal firstID = data.teaP2 and data.teaP2.nisiFirstPartner\nlocal firstEnt = firstID and TensorCore.mGetEntity(firstID)\nif firstEnt then partner = firstEnt end\nif not player or not partner then return false end\nreturn hasNisi(player) ~= hasNisi(partner)",
							name = "Exactly one partner has Nisi",
							uuid = "52574083-67a3-b14f-a6c7-4f93dae85c1b",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 292.7,
				name = "P2 - Pass Nisi to Initial Partner",
				timeRange = true,
				timelineIndex = 70,
				timerEndOffset = 5,
				timerStartOffset = -0.10000000149012,
				uuid = "27eb7ec0-9197-2d8e-bef4-dec19e0a8efe",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local function hasNisi(entity)\n  if not entity then return false end\n  local buffs = TensorCore.getBuffs(entity) or {}\n  for _, buff in pairs(buffs) do\n    local name = buff and buff.name\n    if type(name) == \"string\" and string.find(string.lower(name), \"nisi\", 1, true) then\n      return true\n    end\n  end\n  return false\nend\n\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = partnerSlot and members and members[partnerSlot]\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do\n      if entity and entity.job == partnerJob then\n        return entity\n      end\n    end\n  end\n  return nil\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal partner = resolvePartner()\nif player and partner and hasNisi(player) and hasNisi(partner) then\n  local state = data.teaP2\n  if state and state.photonPartnerArrow then\n    Argus.deleteTimedShape(state.photonPartnerArrow)\n    state.photonPartnerArrow = nil\n  end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"97806cd6-83ae-46d2-97f0-2c2dae910d2d",
									true,
								},
							},
							name = "Remove partner arrow",
							uuid = "c5474aa4-75b4-7055-af19-f3a87e1b70b3",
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
							conditionLua = "local function hasNisi(entity)\n  if not entity then return false end\n  local buffs = TensorCore.getBuffs(entity) or {}\n  for _, buff in pairs(buffs) do\n    local name = buff and buff.name\n    if type(name) == \"string\" and string.find(string.lower(name), \"nisi\", 1, true) then\n      return true\n    end\n  end\n  return false\nend\n\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = partnerSlot and members and members[partnerSlot]\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do\n      if entity and entity.job == partnerJob then\n        return entity\n      end\n    end\n  end\n  return nil\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal partner = resolvePartner()\nreturn player and partner and hasNisi(player) and hasNisi(partner)",
							name = "Both partners have Nisi",
							uuid = "97806cd6-83ae-46d2-97f0-2c2dae910d2d",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				loop = true,
				mechanicTime = 292.7,
				name = "P2 - Remove Initial Partner Arrow",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 70,
				timerEndOffset = 5,
				timerStartOffset = -0.10000000149012,
				uuid = "286e0779-e04e-405e-b197-ed605c7918a1",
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
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 67,
							name = "Mechanic event",
							uuid = "e93a76cd-ebd2-4da4-8983-dbbd22fda426",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 4,
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nif not eventArgs or eventArgs.markerID ~= 67 then\n  self.used = true\n  return\nend\n\nlocal entityID = eventArgs.entityID\nif entityID then\n  TensorCore.getMoogleDrawer():addTimedCircleOnEnt(\n    5000,\n    entityID,\n    6,\n    0,\n    false,\n    false\n  )\n  local player = TensorCore.mGetPlayer()\n  if player and player.id == entityID then\n    NAUR_Shotcall(\"Ice missile: freeze west water tornado\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true)\n  end\nend\n\nself.used = true",
				executeType = 2,
				mechanicTime = 292.7,
				name = "P2 - Ice Earth Missile",
				timeRange = true,
				timelineIndex = 70,
				timerEndOffset = 0.5,
				timerStartOffset = -6,
				uuid = "6296f9b9-9367-cbb0-bf04-729d2980e23d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal state = data.teaP2\nlocal enumState = state and state.enumerationMarkers\nif not enumState or (enumState.count or 0) < 2 then\n  self.used = true\n  return\nend\n\nlocal player = TensorCore.mGetPlayer()\nlocal slot = (NAUR_Roster or AnyoneCore.Roster).mySlot()\nif not player or not slot then\n  self.used = true\n  return\nend\n\nif enumState[player.id] then\n  self.used = true\n  return\nend\n\nlocal sideBySlot = {\n  M1 = \"west\",\n  M2 = \"west\",\n  R1 = \"east\",\n  R2 = \"east\"\n}\n\nlocal westMarkers = 0\nlocal eastMarkers = 0\nfor _, record in pairs(enumState) do\n  if type(record) == \"table\" and record.slot then\n    if record.defaultSide == \"west\" then\n      westMarkers = westMarkers + 1\n    elseif record.defaultSide == \"east\" then\n      eastMarkers = eastMarkers + 1\n    end\n  end\nend\n\nif westMarkers == 2 or eastMarkers == 2 then\n  sideBySlot.M1 = \"east\"\n  sideBySlot.M2 = \"west\"\n  sideBySlot.R1 = \"west\"\n  sideBySlot.R2 = \"east\"\nend\n\nlocal ownSide\nif slot == \"H1\" then\n  ownSide = \"west\"\nelseif slot == \"H2\" then\n  ownSide = \"east\"\nelse\n  ownSide = sideBySlot[slot]\nend\n\nif not ownSide then\n  self.used = true\n  return\nend\n\nlocal target\nfor _, record in pairs(enumState) do\n  if type(record) == \"table\" and record.entity and sideBySlot[record.slot] == ownSide then\n    target = record.entity\n    break\n  end\nend\n\nlocal liveTarget = target and target.id and TensorCore.mGetEntity(target.id) or target\nlocal sourcePos = player.pos\nlocal targetPos = liveTarget and liveTarget.pos\n\nif sourcePos and targetPos then\n  local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n  local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n  local scale = math.min(1, totalDistance / 15)\n  local baseWidth = math.max(0.5, 1 * scale)\n  local tipWidth = math.max(1.5, 3 * scale)\n  local tipLength = math.max(2, 3 * scale)\n  local baseLength = totalDistance - tipLength\n\n  if baseLength > 1 then\n    local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n    naurSty(arrowDrawer):addArrow(\n      sourcePos.x, sourcePos.y, sourcePos.z,\n      heading,\n      baseLength, baseWidth, tipLength, tipWidth,\n      false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\n  end\nend\n\nself.used = true",
							name = "Draw Enumeration Stack Arrow",
							uuid = "07dba793-818d-d4ed-aa46-3d3c83f75543",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 292.7,
				name = "P2 - Enumeration Stack Arrow",
				timeRange = true,
				timelineIndex = 70,
				timerStartOffset = -6,
				uuid = "6acf476c-3822-68f7-a117-227d04c64403",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.teaIncin = { id = eventArgs.entityID, at = Now() }\nself.used = true",
							name = "Remember marker holders",
							uuid = "d604adfc-56cb-449f-a82b-9f103b6f7478",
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
							conditionLua = "return eventArgs.markerID == 65",
							dequeueIfLuaFalse = true,
							name = "Enumeration marker 65",
							uuid = "8cb4934b-a603-c011-915c-1fdc2123e871",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 4,
				mechanicTime = 292.7,
				name = "[Record] P2 Enumeration count markers",
				timeRange = true,
				timelineIndex = 70,
				timerEndOffset = 2,
				timerStartOffset = -8,
				uuid = "b547c37c-ce10-1f13-a8e8-f260ed04a01d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [P2 Enumeration] Live \"x / 3 in\" count on each Enumeration marker (65, ~287.75; hits ~292.7). NAUR P2 solver sends\n-- one healer + one DPS to each marked player, so each stack wants exactly 3. Green = 3, yellow = short, red = too many.\n-- Marker holders come from \"[Record] P2 Enumeration count markers\" (data.teaEnum2, reset on each new marker set).\nlocal st = data.teaEnum2\nlocal now = Now()\nif not st or not st.at then return end\nif now - st.at > 5800 then\n    for k, id in pairs(st.texts or {}) do AnyoneCore.removeTimedWorldText(id); st.texts[k] = nil end\n    return\nend\nst.texts = st.texts or {}\nlocal texts = st.texts\n-- [2026-11-15] User: \"make sure nothing like that left behind\". Each count follows its marked player and is only re-made\n-- when the number changes or the text expires (was removed and re-added every 0.2 s, which blinked).\nst.txt = st.txt or {}\nst.exp = st.exp or {}\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal R, NEED = 5, 3\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nfor key in pairs(st.ids or {}) do\n    do\n        local m = TensorCore.mGetEntity(key)\n        if m and m.pos then\n            local n = 0\n            for _, p in pairs(party) do\n                if p and p.pos and p.hp and (p.hp.current or 0) > 0 then\n                    local dx, dz = p.pos.x - m.pos.x, p.pos.z - m.pos.z\n                    if dx * dx + dz * dz <= R * R then n = n + 1 end\n                end\n            end\n            local col = (n == NEED and 0xFF00FF00) or (n > NEED and 0xFF0000FF) or 0xFF00C0FF\n            TensorCore.getCachedDrawer(nil, nil, 0x00000000, col, 2.5):addCircle(m.pos.x, m.pos.y, m.pos.z, R, false, flags)\n            local txt = n .. \" / \" .. NEED .. \" in\"\n            if st.txt[key] ~= txt or not st.exp[key] or now >= st.exp[key] then\n                if texts[key] then AnyoneCore.removeTimedWorldText(texts[key]) end\n                st.txt[key] = txt\n                st.exp[key] = now + 5500\n                texts[key] = AnyoneCore.addTimedWorldTextOnEnt(6000, txt, key, col, true, 1.6, 2.2)\n            end\n        end\n    end\nend\n",
							name = "Enumeration circles and counts",
							uuid = "47cf54c0-4a2e-d482-8cc7-81bbafa81107",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 292.7,
				name = "[Draw] P2 Enumeration stack count",
				timeRange = true,
				timelineIndex = 70,
				timerEndOffset = 0.5,
				timerStartOffset = -5.5,
				uuid = "023cff87-034d-b564-87b2-2b089b8d778b",
				version = 2,
			},
		},
	},
	[71] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "57c45af6-a46b-7d92-b204-71780e9ce046",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "5c7a6520-2bb3-8764-2e72-f966ff5a6030",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw water",
				uuid = "046aa4e1-0485-88d0-beda-493f740c00e1",
				version = 2,
			},
			inheritedObjectUUID = "6a7c0117-34a8-2ac3-b8e7-9d1c9b994671",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "[rDPS] Raid Mitigation",
				uuid = "8dd2e816-04f2-85b8-a35f-55236c75701d",
				version = 2,
			},
			inheritedObjectUUID = "0a873d3e-2439-290d-a0b2-b86a8fba0bb0",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "6f34513e-7b07-2df8-b8e7-e069b269b0b9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal state = data.teaP2 or {}\ndata.teaP2 = state\nif state.thirdNisiComplete then return end\n\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not roster.isReady() then return end\nlocal slot = roster.mySlot()\nif slot ~= \"M1\" and slot ~= \"M2\" and slot ~= \"R1\" and slot ~= \"R2\" then return end\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos then return end\n\n-- Each index pairs a transferable Nisi with its Verdict requirement.\nlocal activeColors = {[2222] = 1, [2223] = 2, [2137] = 3, [2138] = 4}\nlocal decreeColors = {[2224] = 1, [2225] = 2, [2139] = 3, [2140] = 4}\nlocal function readColors(entity)\n    local active, decree\n    for _, buff in pairs(TensorCore.getBuffs(entity) or {}) do\n        active = activeColors[buff.id] or active\n        decree = decreeColors[buff.id] or decree\n    end\n    return active, decree\nend\n\nlocal myActive, myDecree = readColors(player)\nif not myDecree then return end\nlocal pending = state.thirdNisiTransfer\nif pending then\n    local support = roster.entOf(pending.slot)\n    if support and support.id == pending.id then\n        local theirActive = readColors(support)\n        if myActive == pending.color and theirActive == pending.color then\n            state.thirdNisiComplete = true\n            return\n        end\n    end\nend\n\nlocal partner, passing, partnerSlot\nfor _, supportSlot in ipairs({\"T1\", \"T2\", \"H1\", \"H2\"}) do\n    local support = roster.entOf(supportSlot)\n    if support and support.pos then\n        local theirActive, theirDecree = readColors(support)\n        if myActive and theirActive == myActive and theirDecree == myActive then\n            state.thirdNisiComplete = true\n            return\n        end\n        if myActive and not theirActive and theirDecree == myActive then\n            if partner then return end\n            partner, passing, partnerSlot = support, true, supportSlot\n        elseif not myActive and theirActive == myDecree then\n            if partner then return end\n            partner, passing, partnerSlot = support, false, supportSlot\n        end\n    end\nend\nif not partner then return end\nstate.thirdNisiTransfer = {slot = partnerSlot, id = partner.id, color = passing and myActive or myDecree}\n\n-- The support lineup can shift with Lightning. Follow the live partner.\nlocal sourcePos = player.pos\nlocal targetPos = partner.pos\nif state.thirdNisiCalledPartner ~= partner.id then\n    local job = TensorCore.getJobNameByID(partner.job)\n    if job then\n        local instruction = passing and \"Pass Nisi to \" or \"Take Nisi from \"\n        NAUR_Shotcall(instruction .. job, not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n        state.thirdNisiCalledPartner = partner.id\n    end\nend\nif sourcePos and targetPos then\n  local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n  local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n  local arrowDistance = math.max(0, totalDistance - 1)\n  -- [2026-11-13] User: \"I can barely see it\" -> fixed minimum size (was 0.1-0.3 y wide at Nisi range).\n  local scale = math.min(1, arrowDistance / 15)\n  local baseWidth = math.max(0.6, scale)\n  local tipWidth = math.max(1.8, 3 * scale)\n  local tipLength = math.max(1.2, math.min(3, arrowDistance * 0.4))\n  local baseLength = arrowDistance - tipLength\n  local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n  -- Thick ring on the player to pass to / take from, in the colour of that Nisi (alpha blue, beta orange, gamma purple, delta green).\n  local NISI_COL = {0xFFFF8C3C, 0xFF00A5FF, 0xFFFF50B4, 0xFF00FF00}\n  local ringCol = NISI_COL[passing and myActive or myDecree] or 0xFFFFFFFF\n  TensorCore.getCachedDrawer(nil, nil, ringCol, ringCol, 4):addCircle(targetPos.x, targetPos.y, targetPos.z, 1.2, false, flags)\n  if baseLength > 0.1 then\n    local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n    naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, heading,\n      baseLength, baseWidth, tipLength, tipWidth, false, flags)\n  end\n  local partnerCircle = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n  partnerCircle:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\n  Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32,\n    0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true",
							name = "Draw arrow to clockwise partner",
							uuid = "09321da7-06e7-4440-a7ec-f0dff6454428",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 306.7,
				name = "P2 - Verdict Nisi Arrow",
				timeRange = true,
				timelineIndex = 71,
				timerEndOffset = 24,
				timerStartOffset = 10,
				uuid = "a18c01f2-0988-dcc6-8f52-5abed8a57580",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal water\nfor _, member in pairs(party) do\n  if member and TensorCore.hasBuff(member, 2142) then water = member break end\nend\nif not player or not water then self.used = true return end\n\nlocal _, _, _, _, outlineThickness = TensorCore.getMoogleColors()\nlocal drawer = TensorCore.getCachedDrawer(\n  0x30FF0000, 0x60FF0000, 0xA0FF0000, 0xFFFF0000,\n  outlineThickness, 0, flags\n)\ndrawer:addTimedCircleOnEnt(5000, water.id, 8, 0, false, false, flags)\n\nif water.id == player.id then\n  NAUR_Shotcall(\"Water to B\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, true)\n  local x, y, z, active = Argus.getWaymarkInfo(2)\n  local destination = active and { x = x, y = y, z = z } or { x = 113.7, y = 0, z = 91.9 }\n  local heading = TensorCore.getHeadingToTarget(player.pos, destination)\n  local length = math.max(1, TensorCore.getDistance2d(player.pos, destination) - 1)\n  -- The holder's guide arrow is \"[Draw] Water N to D/B\".\nelseif not TensorCore.hasBuff(player, 2143) and\n       (TensorCore.isHealer(player) or ((NAUR_Roster or AnyoneCore.Roster) and ((NAUR_Roster or AnyoneCore.Roster).mySlot() == \"R1\" or (NAUR_Roster or AnyoneCore.Roster).mySlot() == \"R2\"))) then\n  -- Anyone still carrying Water Resistance Down II (2144, extra water damage) must stay out of this stack.\n  -- The name check below is only a fallback.\n  local waterVuln = TensorCore.hasBuff(player, 2144)\n  for _, b in pairs(TensorCore.getBuffs(player) or {}) do\n    if b and type(b.name) == \"string\" and string.find(string.lower(b.name), \"water resistance\", 1, true) then waterVuln = true break end\n  end\n  if waterVuln then\n    NAUR_Shotcall(\"Water vuln: don't stack\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n  else\n    NAUR_Shotcall(\"Stack with water\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n    -- [2026-11-13] Arrow in the guidance style (red/orange/yellow, white outline) and thicker: the old blue one blended\n    -- into the blue water AoE.\n    TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2):addTimedArrowOnEnt(5000, player.id, 1, 0.6, 1.2, 1.8, water.id, 0, false, 0, false, flags)\n  end\nend\nself.used = true",
				executeType = 2,
				mechanicTime = 306.7,
				name = "P2 - Second Water Stack",
				timelineIndex = 71,
				timerOffset = -5,
				uuid = "ba6a9b14-0191-ef53-ba71-7e391825e05a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = partnerSlot and members and members[partnerSlot]\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do if entity and entity.job == partnerJob then return entity end end\n  end\n  return nil\nend\nlocal state = data.teaP2 or {}\ndata.teaP2 = state\nstate.verdictNisiArrowRemoved = nil\nlocal partner = resolvePartner()\nif not partner or not partner.job then return end\nlocal jobName = TensorCore.getJobNameByID(partner.job)\nif not jobName then return end\nNAUR_Shotcall(\"Stack on \" .. jobName, not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\nself.used = true",
							conditions = 
							{
								
								{
									"7b808643-2b98-7fc8-ab1a-a079e326f986",
									true,
								},
							},
							endIfUsed = true,
							name = "Shotcall clockwise partner",
							uuid = "d291f676-3ed2-21dd-a131-f2ff73147e92",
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
							name = "Verdict timing active",
							uuid = "7b808643-2b98-7fc8-ab1a-a079e326f986",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				enabled = false,
				mechanicTime = 306.7,
				name = "P2 - Verdict Shotcall",
				throttleTime = 100,
				timelineIndex = 71,
				timerOffset = 10,
				uuid = "e6bf6123-16cf-0004-ae5a-2bf1b4d1d360",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaP2 or {}\ndata.teaP2 = state\nif state.verdictNisiArrow then Argus.deleteTimedShape(state.verdictNisiArrow); state.verdictNisiArrow = nil end\nstate.verdictNisiArrowRemoved = true\nstate.verdictNisiTarget = nil\nstate.verdictNisiDecreeID = nil\nstate.verdictNisiShotcalled = nil\nself.used = true",
							conditions = 
							{
								
								{
									"1c745a86-3473-f3ec-83a9-8c833e4655c3",
									true,
								},
							},
							endIfUsed = true,
							name = "Remove Verdict Nisi arrow",
							uuid = "f2a222c1-d604-eb52-921f-d6b823a9466f",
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
							conditionLua = "local state = data.teaP2\nif state and state.verdictNisiArrowRemoved then return false end\nlocal player = TensorCore.mGetPlayer()\nlocal function resolvePartner()\n  local roster = (NAUR_Roster or AnyoneCore.Roster)\n  local slot = roster and roster.mySlot()\n  local partners = { T1 = \"M1\", M1 = \"T1\", H1 = \"M2\", M2 = \"H1\", T2 = \"R1\", R1 = \"T2\", H2 = \"R2\", R2 = \"H2\" }\n  local partnerSlot = slot and partners[slot]\n  local members = roster and roster.members()\n  local member = partnerSlot and members and members[partnerSlot]\n  local partnerJob = member and member.job\n  local party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\n  if party and partnerJob then\n    for _, entity in pairs(party) do if entity and entity.job == partnerJob then return entity end end\n  end\n  return nil\nend\nlocal partner = resolvePartner()\nif not player or not partner then return false end\nlocal decreeIDs = {[2222] = true, [2223] = true, [2137] = true, [2138] = true}\nlocal playerIDs = {}\nfor _, buff in pairs(TensorCore.getBuffs(player) or {}) do\n  if buff and decreeIDs[buff.id] then playerIDs[buff.id] = true end\nend\nfor _, buff in pairs(TensorCore.getBuffs(partner) or {}) do\n  if buff and playerIDs[buff.id] then return true end\nend\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Player and CW partner share Final Decree Nisi ID",
							uuid = "1c745a86-3473-f3ec-83a9-8c833e4655c3",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				enabled = false,
				loop = true,
				mechanicTime = 306.7,
				name = "P2 - Remove Verdict Nisi Arrow",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 71,
				timerEndOffset = 52,
				timerStartOffset = 1.7999999523163,
				uuid = "566d6e81-08c8-4bae-8fac-e14faf37d312",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos or not TensorCore.hasBuff(player, 2143) then return end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not roster.isReady() then return end\nif roster.mySlot() ~= \"T1\" then return end\nlocal water = data.tea_lpdu_water\nlocal previous = water and water.previous\nlocal h1, h2 = roster.entOf(\"H1\"), roster.entOf(\"H2\")\nlocal receiver\nif h1 and h1.id == previous then receiver = h1 end\nif h2 and h2.id == previous then receiver = h2 end\nif not receiver or receiver.id == player.id or not receiver.pos then return end\nlocal distance = TensorCore.getDistance2d(player.pos, receiver.pos)\nif distance <= 1.3 then return end\nlocal drawer = TensorCore.getCachedDrawer(0xFFFF99DD, 0xFFFF99DD, 0xFFFFFFFF, 0xFFFFFFFF, 2)\nlocal tip = math.min(1.1, distance * 0.4)\nnaurSty(drawer):addArrow(player.pos.x, player.pos.y, player.pos.z,\n    TensorCore.getHeadingToTarget(player.pos, receiver.pos),\n    distance - tip, 0.4, tip, 1.1, false, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\nself.used = true\n",
							name = "Lightning - Pass 2 arrow",
							uuid = "0205dc28-2555-11de-a5d1-4773bd48286f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 306.7,
				name = "Lightning - Pass 2 arrow",
				timeRange = true,
				timelineIndex = 71,
				timerEndOffset = 0.2,
				timerStartOffset = -8,
				uuid = "20badaa0-ef38-43b9-ab66-5949d0c8d53a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() then return end\nlocal slot = roster.mySlot()\nif slot ~= \"T1\" and slot ~= \"T2\" and slot ~= \"H1\" and slot ~= \"H2\" then return end\nNAUR_Shotcall(\"Line up north to south: BJ tank, shield healer, regen healer, CC tank. Adjust for lightning.\", not (NAUR_TTS and NAUR_TTS.enabled==false), 6, true)\nself.used = true\n",
							name = "Third Nisi - Support lineup reminder",
							uuid = "645109e3-523e-1298-a363-a9d2e71ce45a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 306.7,
				name = "Third Nisi - Support lineup reminder",
				timeRange = true,
				timelineIndex = 71,
				timerEndOffset = 10,
				timerStartOffset = 6,
				uuid = "17193a93-abbb-4d7e-a728-2b071f872701",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR: the Compressed Water holder drops the stack at waymark B (falls back to 113.7, 91.9 if B isn't placed).\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\nif not sourcePos then self.used = true return end\nlocal wx, wy, wz, active = Argus.getWaymarkInfo(2)\nlocal targetPos = (active and wx and wz) and { x = wx, y = wy or sourcePos.y, z = wz } or { x = 113.7, y = sourcePos.y, z = 91.9 }\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\nlocal scale = math.min(1, totalDistance / 15)\nlocal tipLength = math.max(2, 3 * scale)\nlocal baseLength = totalDistance - tipLength\nif baseLength > 1 then\n    local arrowDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n    naurSty(arrowDrawer):addArrow(sourcePos.x, sourcePos.y, sourcePos.z, TensorCore.getHeadingToTarget(sourcePos, targetPos),\n        baseLength, math.max(0.5, scale), tipLength, math.max(1.5, 3 * scale), false, flags)\nend\nlocal blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\nblueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false, flags)\nArgus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nself.used = true\n",
							conditions = 
							{
								
								{
									"260a4742-726d-c4d7-be33-4cc722f6e10d",
									true,
								},
							},
							endIfUsed = true,
							name = "[Draw] Water 2 to B",
							uuid = "abf640bb-d101-b99f-ac7c-ceb308e23a61",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffID = 2142,
							category = "Self",
							name = "Has Compressed Water",
							uuid = "260a4742-726d-c4d7-be33-4cc722f6e10d",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 306.7,
				name = "[Draw] Water 2 to B",
				timeRange = true,
				timelineIndex = 71,
				timerStartOffset = -10,
				uuid = "eedf02c6-8fca-d983-9ef1-0a8fb1041b12",
				version = 2,
			},
		},
	},
	[73] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "543f36f6-e5c4-891a-f58c-31109b003686",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[74] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "52f978a9-42b8-8935-653f-9df76dbe4a39",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "bd69ed4f-cede-4c3b-8615-f4eda870f4c1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local bruteJustice = TensorCore.getEntityByGroup(\"ContentID\", { contentid = 9216 }, false)\nlocal origin = bruteJustice and bruteJustice.pos\nlocal party = TensorCore.getEntityGroupList(\"Party\", \"Number\") or {}\nlocal closest\nlocal closestDistance\n\nif origin then\n  for _, entity in pairs(party) do\n    local pos = entity and entity.pos\n    if entity and pos then\n      local distance = TensorCore.getDistance2d(origin, pos)\n      if distance and (not closestDistance or distance < closestDistance) then\n        closest = entity\n        closestDistance = distance\n      end\n    end\n  end\nend\n\nlocal drawer = TensorCore.getMoogleDrawer()\nif drawer and origin and closest and closest.pos then\n  local heading = TensorCore.getHeadingToTarget(origin, closest.pos)\n  drawer:addCone(\n    origin.x,\n    origin.y,\n    origin.z,\n    31,\n    math.pi / 2,\n    heading,\n    false\n  )\nend\n\nself.used = true",
							name = "Draw Flarethrower cone",
							uuid = "b53f78b9-200b-a93e-b251-f154cf05ba04",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 315.5,
				name = "P2 - Limit Cut and Flarethrower",
				timeRange = true,
				timelineIndex = 74,
				timerEndOffset = 0.5,
				timerStartOffset = -3,
				uuid = "c98310d0-85dc-973e-b51b-e466fa2ce1d3",
				version = 2,
			},
		},
	},
	[75] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "04eea682-4a78-a486-32dc-5da4e117b752",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "b1ad6154-aef6-19f0-42ac-b53a023c4ca4",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "c9891779-5a24-05aa-800b-da1bfdcaba67",
				version = 2,
			},
			inheritedObjectUUID = "de9c5008-059d-dc3d-8bbb-7f976e355c76",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "b47bd71b-2999-ed4f-9890-8065779dc204",
				version = 2,
			},
			inheritedObjectUUID = "6482afea-57de-0e56-840e-def4d4c10d1c",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[76] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "be9aa457-a097-ccfb-9108-6ead05e1afe7",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "1c629a87-1931-2133-db74-40194e16e197",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Draw water",
				uuid = "3501e7ba-effb-3535-9488-d6d1c2d94c4a",
				version = 2,
			},
			inheritedObjectUUID = "e2966dc7-db47-c72c-a0d9-16a5e286e4bc",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable CDs if potting",
				uuid = "6b2d0645-4102-d821-a747-8b144c8ca7e0",
				version = 2,
			},
			inheritedObjectUUID = "3a1c2ac2-7ebe-94da-81af-6a0ab566695b",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "7bc03265-cb22-a6ef-8ea6-d22eb3128887",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local naurSty = data.naurSty or function(d) return d end\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal player = TensorCore.mGetPlayer()\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal water\nfor _, member in pairs(party) do\n  if member and TensorCore.hasBuff(member, 2142) then water = member break end\nend\nif not player or not water then return end\n\nif water.id~=player.id and not TensorCore.isTank(player) and not TensorCore.hasBuff(player,2143) and\n   (not data.tea_lpdu_water or not data.tea_lpdu_water.previous) then\n if not self.historyDiagnostic then\n  TensorCore.timelineLogToFile(\"[TEA Water3] waiting for previous Water holder; player=\"..tostring(player.id)..\" water=\"..tostring(water.id)..\"\\n\")\n  self.historyDiagnostic=true\n end\n return\nend\nlocal _, _, _, _, outlineThickness = TensorCore.getMoogleColors()\nlocal drawer = TensorCore.getCachedDrawer(\n  0x30FF0000, 0x60FF0000, 0xA0FF0000, 0xFFFF0000,\n  outlineThickness, 0, flags\n)\ndrawer:addTimedCircleOnEnt(5000, water.id, 8, 0, false, false, flags)\n\nif water.id == player.id then\n  NAUR_Shotcall(\"Water: go to B\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n  local x,y,z,active=Argus.getWaymarkInfo(2)\n  local destination=active and {x=x,y=y,z=z} or {x=113.7,y=0,z=91.9}\n  -- [2026-11-15] User: \"arrow supposed to point from player itself to the B\". The old 5 s timed arrow stayed where you\n  -- stood; \"[Draw] P2 Third Water go-to-B arrow\" now draws it from your live position every frame.\n  data.teaWaterGoB = { dest = destination, untilT = (TensorReactions_CurrentTimer or 0) + 5 }\nelseif not TensorCore.hasBuff(player, 2143) and not TensorCore.isTank(player) and\n       data.tea_lpdu_water and data.tea_lpdu_water.previous and data.tea_lpdu_water.previous~=player.id then\n  -- Anyone still carrying Water Resistance Down II (2144, extra water damage) must stay out of this stack.\n  -- The name check below is only a fallback.\n  local waterVuln = TensorCore.hasBuff(player, 2144)\n  for _, b in pairs(TensorCore.getBuffs(player) or {}) do\n    if b and type(b.name) == \"string\" and string.find(string.lower(b.name), \"water resistance\", 1, true) then waterVuln = true break end\n  end\n  if waterVuln then\n    NAUR_Shotcall(\"Water vuln: don't stack\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n  else\n    NAUR_Shotcall(\"Stack with water\", not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n    -- [2026-11-13] Arrow in the guidance style (red/orange/yellow, white outline) and thicker: the old blue one blended\n    -- into the blue water AoE.\n    TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2):addTimedArrowOnEnt(5000, player.id, 1, 0.6, 1.2, 1.8, water.id, 0, false, 0, false, flags)\n  end\nend\nself.used = true",
				executeType = 2,
				mechanicTime = 336.2,
				name = "P2 - Third Water Stack",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 76,
				timerOffset = -5,
				timerStartOffset = -5,
				uuid = "c95211f1-55c5-e811-b361-d74450a6f134",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos or not TensorCore.hasBuff(player, 2143) then return end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not roster.isReady() then return end\nif not TensorCore.isHealer(player) then return end\nlocal receiver = roster.entOf(\"T2\")\nif not receiver or receiver.id == player.id or not receiver.pos then return end\nlocal distance = TensorCore.getDistance2d(player.pos, receiver.pos)\nif distance <= 1.3 then return end\nlocal drawer = TensorCore.getCachedDrawer(0xFFFF99DD, 0xFFFF99DD, 0xFFFFFFFF, 0xFFFFFFFF, 2)\nlocal tip = math.min(1.1, distance * 0.4)\nnaurSty(drawer):addArrow(player.pos.x, player.pos.y, player.pos.z,\n    TensorCore.getHeadingToTarget(player.pos, receiver.pos),\n    distance - tip, 0.4, tip, 1.1, false, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\nself.used = true\n",
							name = "Lightning - Pass 3 arrow",
							uuid = "6f2e6290-2b82-5cbd-8bc6-8054b6d2e4f3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 336.2,
				name = "Lightning - Pass 3 arrow",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 0.2,
				timerStartOffset = -8,
				uuid = "c4f3dd67-a52b-8884-a365-3d332e6ffd27",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] User: \"arrow supposed to point from player itself to the B\". Live arrow from you to waymark B while\n-- you hold Water (2142); the target is set by \"P2 - Third Water Stack\".\nlocal naurSty = data.naurSty or function(d) return d end\nlocal w = data.teaWaterGoB\nlocal now = TensorReactions_CurrentTimer or 0\nlocal player = TensorCore.mGetPlayer()\nif not w or not w.dest or now > w.untilT or not player or not player.pos or not TensorCore.hasBuff(player, 2142) then return end\nlocal dist = TensorCore.getDistance2d(player.pos, w.dest)\nif dist < 1.5 then return end\nlocal _, _, _, _, outlineThickness = TensorCore.getMoogleColors()\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal drawer = TensorCore.getCachedDrawer(0x30FF0000, 0x60FF0000, 0xA0FF0000, 0xFFFF0000, outlineThickness, 0, flags)\nnaurSty(drawer):addArrow(player.pos.x, player.pos.y, player.pos.z, TensorCore.getHeadingToTarget(player.pos, w.dest),\n    math.max(1, dist - 1), 0.35, 1, 0.9, false, flags)\n",
							name = "Arrow from me to B",
							uuid = "3ace39ef-642e-4c13-bbf8-f2fdc19b6d49",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 336.2,
				name = "[Draw] P2 Third Water go-to-B arrow",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 0.5,
				timerStartOffset = -5,
				uuid = "8867145d-5ff3-e27f-9ce7-1a1916fefc79",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "bd80aabf-94a7-000d-96ac-a1806285edf7",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local s=data.tea_lpdu_water\nif not s then s={};data.tea_lpdu_water=s end\nif s.current~=eventArgs.entityID then s.previous=s.current;s.current=eventArgs.entityID end\nself.used=true",
							conditions = 
							{
								
								{
									"4be0993a-6a39-ec73-8cc3-3bd79821ab30",
									true,
								},
							},
							name = "BJCC - Track Water bearer handoffs",
							uuid = "b8164a84-50ca-faa4-b3a3-910966336cc2",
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
							conditionLua = "return eventArgs.kind==\"Gain\" and eventArgs.buffID==2142",
							dequeueIfLuaFalse = true,
							name = "Compressed Water applied",
							uuid = "4be0993a-6a39-ec73-8cc3-3bd79821ab30",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 8,
				loop = true,
				mechanicTime = 336.2,
				name = "BJCC - Track Water bearer handoffs",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 5,
				timerStartOffset = -105,
				uuid = "fa44d852-ee5e-b6ec-a814-42b8e134c86c",
				version = 2,
			},
		},
	},
	[77] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "db6658d6-fa29-764a-affd-c12c956bfec6",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "42060473-27b7-a616-bf21-24c200bc56bf",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] \"Safe-area draws\" (TEA NAUR Settings): Auto = subtractive with ArgusDraws+, Simple without it.\nlocal simple = (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nlocal gelidGaols = TensorCore.entityList(\"contentid=9219\")\nlocal icePillar\n\nif gelidGaols then\n    for _, entity in pairs(gelidGaols) do\n        if entity and entity.pos and Argus.isEntityVisible(entity) then\n            icePillar = entity\n            break\n        end\n    end\nend\n\nif boss and boss.pos and icePillar then\n    local heading = TensorCore.getHeadingToTarget(boss.pos, icePillar.pos)\n    local distance = TensorCore.getDistance2d(boss.pos, icePillar.pos)\n    local safeHalfWidth = 2.5\n    local angle = 2 * math.atan(safeHalfWidth / distance)\n    local timeout = math.floor((eventArgs.channelTimeMax + 0.4) * 1000)\n\n    if simple then\n        -- Only the safe cone behind the ice pillar, in green.\n        TensorCore.getCachedDrawer(0x3000FF00, nil, 0x3000FF00, 0xDD00FF00, 2):addTimedCone(timeout, boss.pos.x, boss.pos.y, boss.pos.z, 42, angle, heading, 0, false, true)\n        self.used = true\n        return\n    end\n    local safeArea = TensorCore.getMoogleDrawer(0, Argus2.RenderFlags.FLAG_OCCLUSION_BASE)\n    local unsafeCone = TensorCore.getMoogleDrawer(0, Argus2.RenderFlags.FLAG_OCCLUDE)\n\n    safeArea:addTimedCircle(timeout, 100, 0, 100, 20, 0, false, false)\n    unsafeCone:addTimedCone(\n        timeout, boss.pos.x, boss.pos.y, boss.pos.z,\n        50, angle, heading, 0, false, false\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"a640bb43-0d7a-4862-b818-9da74feb1dc9",
									true,
								},
							},
							endIfUsed = true,
							name = "Red arena with Gelid Gaol shadow cone",
							uuid = "bd5b38ac-ad5a-df99-b948-717034804dcc",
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
							eventArgType = 2,
							eventSpellID = 18482,
							name = "Propeller Wind 18482",
							uuid = "a640bb43-0d7a-4862-b818-9da74feb1dc9",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 3,
				mechanicTime = 354.5,
				name = "[Draw] Propeller Wind Safe Area",
				timeRange = true,
				timelineIndex = 77,
				timerEndOffset = 0.40000000596046,
				timerStartOffset = -7,
				uuid = "3b866ff1-383d-2a62-8977-256a19dd09fb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- [2026-11-13] User: \"I want the arrow to point to a person who has my resolved debuff\". Gavel (BPOG) lineup: pairs of the\n-- same Final Judgment debuff stand together (alpha 2224 B, gamma 2139 P, beta 2225 O, delta 2140 G), so the arrow follows\n-- the other player with my Final Judgment debuff. Fallback (no partner found): the old spot east of the Gelid Gaol.\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos then return end\nlocal finalToPosition = { [2224] = 1, [2139] = 2, [2225] = 3, [2140] = 4 }\nlocal COL = { [2224] = 0xFFFF8C3C, [2139] = 0xFFFF50B4, [2225] = 0xFF00A5FF, [2140] = 0xFF00FF00 }\nlocal myID\nfor _, buff in pairs(TensorCore.getBuffs(player) or {}) do\n    if buff and finalToPosition[buff.id] then myID = buff.id break end\nend\nif not myID then return end\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal targetPos, partner\n-- [2026-11-15] User: \"draw BPOG static spot but point to a player that I need nisi from instead\". The Nisi that matches my\n-- Final Judgment: alpha 2222<-2224, beta 2223<-2225, gamma 2137<-2139, delta 2138<-2140. If I don't hold it, point at the\n-- player who does (take it); if I hold a Nisi someone else needs, point at them (pass it). Static spots stay drawn.\nlocal NISI_FOR = { [2224] = 2222, [2225] = 2223, [2139] = 2137, [2140] = 2138 }\nlocal FJ_FOR = { [2222] = 2224, [2223] = 2225, [2137] = 2139, [2138] = 2140 }\nlocal NISI_COLOR = { [2222] = 0xFFFF8C3C, [2223] = 0xFF00A5FF, [2137] = 0xFFFF50B4, [2138] = 0xFF00FF00 }\nlocal function nisiOf(e)\n    for _, b in pairs(TensorCore.getBuffs(e) or {}) do if b and FJ_FOR[b.id] then return b.id end end\nend\nlocal myNisi, need = nisiOf(player), NISI_FOR[myID]\nlocal nisiTarget, nisiCol\nif need and myNisi ~= need then\n    local party = TensorCore.getEntityGroupList(\"Party\") or {}\n    if myNisi then -- pass mine to the player whose Final Judgment matches it and who doesn't hold it yet\n        for _, m in pairs(party) do\n            if m and m.id ~= player.id and m.pos and TensorCore.hasBuff(m, FJ_FOR[myNisi]) and nisiOf(m) ~= myNisi then nisiTarget = m break end\n        end\n        nisiCol = NISI_COLOR[myNisi]\n    else -- take the one I need from whoever holds it (prefer a holder who doesn't need it themselves)\n        for _, m in pairs(party) do\n            if m and m.id ~= player.id and m.pos and nisiOf(m) == need then\n                if not TensorCore.hasBuff(m, myID) then nisiTarget = m break end\n                nisiTarget = nisiTarget or m\n            end\n        end\n        nisiCol = NISI_COLOR[need]\n    end\nend\nif nisiTarget then\n    partner = nisiTarget\n    targetPos = nisiTarget.pos\nelse\nfor _, m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if m and m.id ~= player.id and m.pos and TensorCore.hasBuff(m, myID) then partner = m break end\nend\nend\nif partner then\n    targetPos = partner.pos\nelse\n    local gaol\n    for _, entity in pairs(TensorCore.entityList(\"contentid=9219\") or {}) do\n        if entity and entity.pos then\n            if Argus.isEntityVisible(entity) then gaol = entity break end\n            gaol = gaol or entity\n        end\n    end\n    if not gaol then return end\n    local headingToCenter = TensorCore.getHeadingToTarget(gaol.pos, { x = 100, y = 0, z = 100 })\n    targetPos = TensorCore.getPosInDirection(gaol.pos, headingToCenter, 3.5 + ((finalToPosition[myID] - 1) * 3.5))\nend\nlocal totalDistance = TensorCore.getDistance2d(player.pos, targetPos)\nlocal arrowDistance = partner and math.max(0, totalDistance - 0.8) or totalDistance\nlocal scale = math.min(1, arrowDistance / 15)\nlocal tipLength = math.max(1.2, math.min(3, arrowDistance * 0.4))\nlocal baseLength = arrowDistance - tipLength\nif baseLength > 0.3 then\n    naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(player.pos.x, player.pos.y, player.pos.z,\n        TensorCore.getHeadingToTarget(player.pos, targetPos), baseLength, math.max(0.6, scale), tipLength, math.max(1.8, 3 * scale), false, flags)\nend\nif partner then\n    local c = (nisiTarget and nisiCol) or COL[myID] or 0xFFFFFFFF\n    TensorCore.getCachedDrawer(nil, nil, c, c, 4):addCircle(targetPos.x, targetPos.y, targetPos.z, 1.2, false, flags)\nend\n",
							name = "Arrow to the player I take Nisi from / pass Nisi to",
							uuid = "e8f3e98f-966f-1adf-b0f2-e4e1823d3afd",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 354.5,
				name = "P2 - Gelid Gaol Nisi Position Arrow",
				timeRange = true,
				timelineIndex = 77,
				timerEndOffset = 2.0999999046326,
				timerStartOffset = -13,
				uuid = "ea78fcf2-6ee1-fd85-92fa-5a1df96bc8e9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] Live text drawn every frame with AnyoneCore.renderWorldText (OnDraw); was timed texts re-added (blinked).\n-- [2026-11-13] User: \"draw bpog spot to follow players instead of static on last verdict\".\n-- Every player with a Final Decree (Verdict) Nisi gets a ring at their feet and a letter above their head in that Nisi's\n-- colour, following them (was: 4 static spots in front of the Gelid Gaol). B = alpha 2224, P = gamma 2139,\n-- O = beta 2225, G = delta 2140 (same mapping as the position arrow). Colours = debuff icons, BGR.\nlocal DECREE = {\n    [2224] = { \"B\", 0xFF8C3C },\n    [2139] = { \"P\", 0xFF50B4 },\n    [2225] = { \"O\", 0x00A5FF },\n    [2140] = { \"G\", 0x00FF00 },\n}\nlocal st = data.teaBpogFollow\nif not st then st = { texts = {} }; data.teaBpogFollow = st end\nlocal now = Now()\nlocal flags = Argus2.RenderFlags.FLAG_WARP_TERRAIN\nfor _, m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if m and m.id and m.pos then\n        local info\n        for buff, v in pairs(DECREE) do\n            if TensorCore.hasBuff(m, buff) then info = v break end\n        end\n        local t = st.texts[m.id]\n        if info then\n            local rgb = info[2]\n            TensorCore.getCachedDrawer(0x14000000 + rgb, 0x14000000 + rgb, 0x0A000000 + rgb, 0xCC000000 + rgb, 2)\n                :addCircle(m.pos.x, m.pos.y, m.pos.z, 1.0, false, flags)\n            -- [2026-11-15] No blink: made once per player and letter (follows them), only re-made if the letter changes.\n            if not t or t.label ~= info[1] or not t.exp or now >= t.exp then\n                if t and t.uuid then AnyoneCore.removeTimedWorldText(t.uuid) end\n                st.texts[m.id] = { label = info[1], exp = now + 15500, uuid = AnyoneCore.addTimedWorldTextOnEnt(16000, info[1], m.id, 0xFF000000 + rgb, true, 1.5, 2.6) }\n            end\n        elseif t then\n            if t.uuid then AnyoneCore.removeTimedWorldText(t.uuid) end\n            st.texts[m.id] = nil\n        end\n    end\nend\n-- [2026-11-15] User: \"make the BPOG spots more clear ... I mean the static spots\". The 4 lineup spots from the Gelid Gaol\n-- toward the centre (B 3.5y, P 7y, O 10.5y, G 14y - same as the position arrow's fallback): filled disc in the colour,\n-- white edge, big letter on the spot. My own spot (my Final Judgment) is brighter and bigger.\ndo\n    local gaol\n    for _, entity in pairs(TensorCore.entityList(\"contentid=9219\") or {}) do\n        if entity and entity.pos then\n            if Argus.isEntityVisible(entity) then gaol = entity break end\n            gaol = gaol or entity\n        end\n    end\n    local me = TensorCore.mGetPlayer()\n    local SPOTS = { { 2224, \"B\", 0xFF8C3C }, { 2139, \"P\", 0xFF50B4 }, { 2225, \"O\", 0x00A5FF }, { 2140, \"G\", 0x00FF00 } }\n    if gaol then\n        local h = TensorCore.getHeadingToTarget(gaol.pos, { x = 100, y = 0, z = 100 })\n        for i, s in ipairs(SPOTS) do\n            local pos = TensorCore.getPosInDirection(gaol.pos, h, 3.5 * i)\n            local mine = me and TensorCore.hasBuff(me, s[1])\n            local rgb, r = s[3], mine and 1.6 or 1.3\n            TensorCore.getCachedDrawer(0x60000000 + rgb, 0x60000000 + rgb, 0x40000000 + rgb, 0xFF000000 + rgb, mine and 5 or 3)\n                :addCircle(pos.x, pos.y, pos.z, r, true, flags)\n            TensorCore.getCachedDrawer(nil, nil, 0xFFFFFFFF, 0xFFFFFFFF, mine and 2.5 or 1.5)\n                :addCircle(pos.x, pos.y, pos.z, r + 0.15, false, flags)\n            -- [2026-11-15] No blink: each spot label is made once (re-made only if the spot moves or becomes yours).\n            st.static = st.static or {}\n            local sig = string.format(\"%.0f,%.0f,%s\", pos.x, pos.z, tostring(mine))\n            local cur = st.static[i]\n            if not cur or cur.sig ~= sig or not cur.exp or now >= cur.exp then\n                if cur and cur.uuid then AnyoneCore.removeTimedWorldText(cur.uuid) end\n                st.static[i] = { sig = sig, exp = now + 15500, uuid = AnyoneCore.addTimedWorldText(16000, mine and (s[2] .. \" - you\") or s[2],\n                    { x = pos.x, y = pos.y + 0.6, z = pos.z }, 0xFF000000 + rgb, true, mine and 2.6 or 2.0) }\n            end\n        end\n    end\nend\n-- [2026-11-15] No \"self.used\" here: it skipped draw frames (the text blinked ~3x a second).\n",
							endIfUsed = true,
							name = "Draw B/P/O/G on each player",
							uuid = "adced5ba-1af9-c6bb-ab5c-609882b8601d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 354.5,
				name = "P2 - Gelid Gaol Nisi Lineup",
				timeRange = true,
				timelineIndex = 77,
				timerEndOffset = 2,
				timerOffset = -13,
				timerStartOffset = -13,
				uuid = "3c792ea1-3d08-e223-b44c-5976b79c6561",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "b97ea416-fba7-b3e6-8dbb-33ccbc3ff036",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal s={boss=eventArgs.entityID,deadline=Now()+eventArgs.channelTimeMax*1000,covered=false}\ndata.tea_lpdu_wind=s\nNAUR_Shotcall(\"Get behind ice\", not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\nself.used=true",
							conditions = 
							{
								
								{
									"1d554ca5-a0f2-54ec-9d7a-2507b6dfa608",
									true,
								},
							},
							name = "Propeller Wind - Get behind ice",
							uuid = "90195ebf-6edd-c3b8-81cc-d0431642cb18",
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
							conditionLua = "return eventArgs.spellID==18482 and eventArgs.entityContentID==9218",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "1d554ca5-a0f2-54ec-9d7a-2507b6dfa608",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 354.5,
				name = "Propeller Wind - Get behind ice",
				timeRange = true,
				timelineIndex = 77,
				timerEndOffset = 1,
				timerStartOffset = -7,
				uuid = "166a66cd-f7d4-53cb-b59d-314ab9644974",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal s=data.tea_lpdu_wind\nif not s or s.covered or Now()>=s.deadline then self.used=true;return end\nlocal p=TensorCore.mGetPlayer();local boss=TensorCore.mGetEntity(s.boss)\nif not p or not p.pos or not boss or not boss.pos then return end\nlocal pillars=TensorCore.entityList(\"contentid=9219\")\nfor _,ice in pairs(pillars or {}) do\n if ice.pos and Argus.isEntityVisible(ice) then\n  local ix,iz=ice.pos.x-boss.pos.x,ice.pos.z-boss.pos.z\n  local px,pz=p.pos.x-boss.pos.x,p.pos.z-boss.pos.z\n  local d2=ix*ix+iz*iz\n  local along=px*ix+pz*iz\n  if d2>0 and along>d2 and math.abs(px*iz-pz*ix)<=2.5*along/math.sqrt(d2) then\n   s.covered=true;NAUR_Shotcall(\"Behind ice. Stay there\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false);break\n  end\n end\nend\nself.used=true",
							name = "Propeller Wind - Ice shadow confirmation",
							uuid = "752b0225-befd-186e-a522-ea025a4a5ada",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 354.5,
				name = "Propeller Wind - Ice shadow confirmation",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 77,
				timerEndOffset = 1,
				timerStartOffset = -7,
				uuid = "3992caa6-b567-d985-a877-e1b3d9480695",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "f4a0f081-8009-3f9a-b171-14363510e990",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "7a0a76a4-6adb-0b36-acf3-64b38739289e",
			},
			objectType = "folder",
		},
	},
	[78] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "83bc5c93-f5f4-826f-4bb7-f05d21085483",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "b2b1261d-eace-7df1-20d7-e6ebcd8a53ed",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[79] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "6adf9d8e-8072-0d62-a731-1c28152088b5",
			},
			objectType = "folder",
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
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				execute = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nif player then\n  if TensorCore.isHealer(player) then\n    NAUR_Shotcall(\"Tank Photon - heal both tanks\", not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n  elseif TensorCore.isTank(player) then\n    NAUR_Shotcall(\"Tank Photon - tanks to one HP\", not (NAUR_TTS and NAUR_TTS.enabled==false), 4, true)\n  end\nend\nself.used = true",
				executeType = 2,
				mechanicTime = 366.8,
				name = "P2 - Tank Photon",
				timelineIndex = 79,
				timerOffset = -2.7000000476837,
				uuid = "cb4e79ad-8e38-5171-a3bd-170390c93e53",
				version = 2,
			},
		},
	},
	[80] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "9350d413-4765-0cd6-9cab-9b34eb706e3c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nTensorCore.addAlertText(4000,\"Double Rocket Punch - tanks share\",1.0,3,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then NAUR_Say(\"Double Rocket Punch - tanks share\",100) end\nself.used=true\n",
							alertDuration = 4000,
							alertPriority = 3,
							alertScale = 1,
							alertText = "Double Rocket Punch - tanks share",
							alertVolume = 100,
							conditions = 
							{
								
								{
									"1b22e96f-e646-b38d-bc44-50ef842bb64a",
									true,
								},
							},
							name = "Double Rocket Punch - tanks share",
							uuid = "d5904674-8fb8-9c2b-959b-875c5b017898",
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
							conditionLua = "local player = TensorCore.mGetPlayer()\nreturn TensorCore.isTank(player) or TensorCore.isHealer(player) or false",
							name = "Tank or healer",
							uuid = "1b22e96f-e646-b38d-bc44-50ef842bb64a",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 374.8,
				name = "P2 - Double Rocket Punch",
				timelineIndex = 80,
				timerOffset = -3,
				uuid = "d2b4e8ca-9055-100e-a510-87abbb546822",
				version = 2,
			},
		},
	},
	[81] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "6713b775-eb49-9a01-b332-1f3f44928d05",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "e10b4310-9fce-066e-8877-d2a1b0909aa5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nTensorCore.addAlertText(3500,\"Super Jump - farthest player bait\",1.0,2,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then NAUR_Say(\"Super Jump - farthest player bait\",100) end\nself.used=true\n",
							alertDuration = 3500,
							alertPriority = 2,
							alertScale = 1,
							alertText = "Super Jump - farthest player bait",
							alertVolume = 100,
							conditions = 
							{
								
								{
									"3b6872c5-60f3-708e-b6bc-0648050c8e94",
									true,
								},
							},
							name = "Super Jump - farthest player bait",
							uuid = "8f86d01a-e1d5-2fb7-9ab1-ca2820dc8e00",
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
							conditionLua = "-- NAUR: R1 (phys ranged) baits Super Jump at the east wall; nobody else gets this call.\nlocal roster = NAUR_Roster or AnyoneCore.Roster\nreturn roster ~= nil and roster.mySlot() == \"R1\"",
							dequeueIfLuaFalse = true,
							name = "R1 slot",
							uuid = "3b6872c5-60f3-708e-b6bc-0648050c8e94",
							version = 3,
						},
					},
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 382.1,
				name = "P2 - Super Jump",
				timelineIndex = 81,
				timerOffset = -2,
				uuid = "882910e8-e8d9-4ffe-8207-6826525fda96",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not roster.isReady() or roster.mySlot() ~= \"R1\" then return end\nlocal player = TensorCore.mGetPlayer()\nlocal boss = TensorCore.getEntityByGroup(\"ContentID\", {contentid = 9216}, false)\nif not player or not boss or not boss.pos then return end\n\n-- LPDU puts R1 at the east edge, across from the party and Brute Justice.\nlocal bait = {x = 118, y = 0, z = 100}\nlocal radius = 1.2\nlocal baitDistance = TensorCore.getDistance2d(boss.pos, bait)\nlocal party = TensorCore.getEntityGroupList(\"Party\", \"Number\")\nif not party then return end\nlocal checked = 0\nfor _, member in pairs(party) do\n    if member and member.id ~= player.id and member.pos then\n        checked = checked + 1\n        if TensorCore.getDistance2d(boss.pos, member.pos) >= baitDistance - radius - 1 then return end\n    end\nend\nif checked < 7 then return end\n\nlocal remaining = math.floor((382.1 - TensorReactions_CurrentTimer) * 1000)\nif remaining <= 0 then return end\nlocal drawer = TensorCore.getStaticDrawer(softc(0xB040FF20), 2)\ndrawer:addTimedCircle(remaining, bait.x, bait.y, bait.z, radius, 0, false, true)\nAnyoneCore.addTimedWorldText(remaining, \"BAIT JUMP HERE\", {x = bait.x, y = 1.5, z = bait.z}, 0xFF40FF20, true, 1.5)\nNAUR_Shotcall(\"Bait jump east\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nself.used = true\n",
							name = "Mark the east bait spot",
							uuid = "a320f9d3-6058-362e-bbb8-2ee137d8956e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 382.1,
				name = "P2 - R1 Super Jump bait",
				timeRange = true,
				timelineIndex = 81,
				timerEndOffset = -2,
				timerStartOffset = -8,
				uuid = "0a89e1da-caa7-3f8f-80d2-d5ca83b55a53",
				version = 2,
			},
		},
	},
	[82] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "639cdf86-81e2-c742-3b4c-086c3936ded6",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "2ce8048f-9d07-b1ba-96cd-a18282aff260",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nTensorCore.addAlertText(4500,\"Apocalyptic Ray - outrange the frontal cone\",1.0,3,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then NAUR_Say(\"Apocalyptic Ray - outrange the frontal cone\",100) end\nself.used=true\n",
							alertDuration = 4500,
							alertPriority = 3,
							alertScale = 1,
							alertText = "Apocalyptic Ray - outrange the frontal cone",
							alertVolume = 100,
							name = "Apocalyptic Ray - outrange the frontal cone",
							uuid = "1ca34bb9-522c-5542-b308-1897aee9fb32",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 384.4,
				name = "P2 - Apocalyptic Ray",
				timelineIndex = 82,
				timerOffset = -2,
				uuid = "86cf6ea6-c669-c388-afd2-eb9c84282202",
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
				name = "TEA NAUR DPS Mitigation",
				uuid = "5c2f6fbb-512c-841f-77e1-5045a34ba28b",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
	},
	[84] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "cad8f5a4-68c0-2238-a0ca-b1ce48d204b4",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "8cdf5af5-3c5c-3e63-b448-3fc9ab38e834",
				version = 2,
			},
			inheritedObjectUUID = "029c97c8-25a1-3c1c-9bc4-b0f1263530fe",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "14a372fb-36ff-7bec-bd30-7b56c4439a2e",
				version = 2,
			},
			inheritedObjectUUID = "1558aae9-64cc-db17-834c-cf7ef44e0809",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[85] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P2 - Brute Justice + Cruise Chaser",
				uuid = "1247ba1d-2cc9-392f-9e69-7ea92c0023c4",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nTensorCore.addAlertText(4000,\"Final Sentence - finish the phase\",1.0,3,false)\nif not (NAUR_TTS and NAUR_TTS.enabled==false) then NAUR_Say(\"Final Sentence - finish the phase\",100) end\nself.used=true\n",
							alertDuration = 4000,
							alertPriority = 3,
							alertScale = 1,
							alertText = "Final Sentence - finish the phase",
							alertVolume = 100,
							name = "Final Sentence - finish the phase",
							uuid = "07ac57c1-6300-fa9e-add9-4814b06ce52e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P2 - Brute Justice + Cruise Chaser",
				mechanicTime = 413.7,
				name = "P2 - Final Sentence",
				timelineIndex = 85,
				timerOffset = -3,
				uuid = "be912325-8257-d534-8c92-7f83469c4ed5",
				version = 2,
			},
		},
	},
	[86] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "d6c89e5a-2dc4-e80e-09fc-6ef8cb2835aa",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "47bd35d9-e907-158c-944c-395ff384941c",
				version = 2,
			},
			inheritedObjectUUID = "9e7af1e7-40dd-d50c-a6e6-ae401be608fd",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Hold",
				uuid = "3f1e6db8-4da0-c042-89fb-74045c4f157c",
				version = 2,
			},
			inheritedObjectUUID = "319c6d79-c457-7a1f-a5e7-0c73b09e7677",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[88] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "48df0468-0e70-4534-6766-e9eaa321e1b8",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "b2c93510-0102-441b-9d9f-9d47e60232ef",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "P3 - Alexander Prime",
				name = "Temporal Stasis",
				uuid = "72842b51-58a6-52a9-8e75-675e3f8e9db8",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n\n\nlocal function findEntity(contentID, cacheKey)\n    local cachedID=data[cacheKey]\n    local cached=cachedID and TensorCore.mGetEntity(cachedID)\n    if cached and cached.contentid==contentID then return cached end\n    for _,candidate in pairs(TensorCore.entityList(\"contentid=\"..tostring(contentID)) or {}) do\n        if candidate.id then data[cacheKey]=candidate.id;return candidate end\n    end\nend\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal player = TensorCore.mGetPlayer()\nlocal cruiseChaser = findEntity(9218, \"teaTemporalCallCC\")\nlocal bruteJustice = findEntity(9216, \"teaTemporalCallBJ\")\n\nif player and player.id and cruiseChaser and cruiseChaser.pos and bruteJustice and bruteJustice.pos then\n    local partyCount, greenCount, blueCount, aggravatedCount, nothingCount = 0, 0, 0, 0, 0\n    local playerMechanic\n\n    for _, member in pairs(party) do\n        if member and member.id then\n            partyCount = partyCount + 1\n            local mechanic = \"nothing\"\n            for _, buff in pairs(TensorCore.getBuffs(member) or {}) do\n                if buff.id == 1123 then\n                    mechanic = \"green\"\n                    break\n                elseif buff.id == 1124 then\n                    mechanic = \"blue\"\n                    break\n                elseif buff.id == 1121 then\n                    mechanic = \"aggravated\"\n                    break\n                end\n            end\n\n            if mechanic == \"green\" then\n                greenCount = greenCount + 1\n            elseif mechanic == \"blue\" then\n                blueCount = blueCount + 1\n            elseif mechanic == \"aggravated\" then\n                aggravatedCount = aggravatedCount + 1\n            else\n                nothingCount = nothingCount + 1\n            end\n\n            if member.id == player.id then\n                playerMechanic = mechanic\n            end\n        end\n    end\n\n    if partyCount == 8 and greenCount == 2 and blueCount == 2 and aggravatedCount == 2 and nothingCount == 2 and playerMechanic then\n        local ccOnWest = cruiseChaser.pos.x < bruteJustice.pos.x\n        local leftRobotName = ccOnWest and \"CRUISE CHASER\" or \"BRUTE JUSTICE\"\n        local rightRobotName = ccOnWest and \"BRUTE JUSTICE\" or \"CRUISE CHASER\"\n        local isDPS = TensorCore.isDPS(player)\n        local message\n\n        if playerMechanic == \"nothing\" then\n            message = \"NOTHING: \" .. leftRobotName .. \" - \" .. (isDPS and \"SOUTH\" or \"NORTH\")\n        elseif playerMechanic == \"green\" then\n            message = \"GREEN: \" .. rightRobotName .. \" - \" .. (isDPS and \"SOUTH\" or \"NORTH\")\n        elseif playerMechanic == \"blue\" then\n            local side = isDPS and \"EAST\" or \"WEST\" -- NAUR: blue DPS east, support west\n            local playerOnCCSide = (side == \"WEST\" and ccOnWest) or (side == \"EAST\" and not ccOnWest)\n            message = \"BLUE: \" .. side\n            if playerOnCCSide then\n                message = message .. \" - MOVE IN FOR THIRD CC BAIT\"\n            else\n                message = message .. \" - STAY AT WALL\"\n            end\n        else\n            message = bruteJustice.pos.x < 100 and \"AGGRAVATED: BRUTE JUSTICE WEST WALL\" or \"AGGRAVATED: BRUTE JUSTICE EAST WALL\"\n        end\n\n        NAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false), 9, false)\n        self.used = true\n    end\nend\n",
							endIfUsed = true,
							name = "Call local assignment",
							uuid = "3e07af7c-0304-2775-a83f-e2e4f162901f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Temporal Stasis",
				mechanicTime = 500,
				name = "P3 - Temporal Stasis - Personal Shotcall",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 3.5,
				timerStartOffset = -10,
				uuid = "6d361f0d-3fd1-822b-a9fc-45b7f216e8d9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal function findEntity(contentID, cacheKey)\n    local cachedID = data[cacheKey]\n    if cachedID then\n        local cached = EntityList:Get(cachedID)\n        if cached and cached.contentid == contentID and Argus.isEntityVisible(cached) then\n            return cached\n        end\n    end\n\n    local direct = TensorCore.getEntityByGroup(\"ContentID\", { contentid = contentID }, false)\n    if direct and direct.id and Argus.isEntityVisible(direct) then\n        data[cacheKey] = direct.id\n        return direct\n    end\n\n    for _, candidate in pairs(EntityList(\"\") or {}) do\n        if candidate and candidate.id and candidate.contentid == contentID and Argus.isEntityVisible(candidate) then\n            data[cacheKey] = candidate.id\n            return candidate\n        end\n    end\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal alexanderPrime = findEntity(9220, \"teaTemporalTextAP\")\nlocal cruiseChaser = findEntity(9218, \"teaTemporalTextCC\")\nlocal bruteJustice = findEntity(9216, \"teaTemporalTextBJ\")\n\nif alexanderPrime and alexanderPrime.pos and cruiseChaser and cruiseChaser.pos and bruteJustice and bruteJustice.pos then\n    local assignments = {}\n    local partyCount, greenCount, blueCount, aggravatedCount, nothingCount = 0, 0, 0, 0, 0\n\n    for _, member in pairs(party) do\n        if member and member.id and member.pos then\n            partyCount = partyCount + 1\n            local mechanic = \"nothing\"\n            for _, buff in pairs(TensorCore.getBuffs(member) or {}) do\n                if buff.id == 1123 then\n                    mechanic = \"green\"\n                    break\n                elseif buff.id == 1124 then\n                    mechanic = \"blue\"\n                    break\n                elseif buff.id == 1121 then\n                    mechanic = \"aggravated\"\n                    break\n                end\n            end\n\n            if mechanic == \"green\" then\n                greenCount = greenCount + 1\n            elseif mechanic == \"blue\" then\n                blueCount = blueCount + 1\n            elseif mechanic == \"aggravated\" then\n                aggravatedCount = aggravatedCount + 1\n            else\n                nothingCount = nothingCount + 1\n            end\n            assignments[#assignments + 1] = { member = member, mechanic = mechanic }\n        end\n    end\n\n    if partyCount == 8 and greenCount == 2 and blueCount == 2 and aggravatedCount == 2 and nothingCount == 2 then\n        local ccPos = cruiseChaser.pos\n        local bjPos = bruteJustice.pos\n        local leftRobot = ccPos.x < bjPos.x and cruiseChaser or bruteJustice\n        local rightRobot = ccPos.x < bjPos.x and bruteJustice or cruiseChaser\n        local ccSign = ccPos.x < 100 and -1 or 1\n        local bjSign = bjPos.x < 100 and -1 or 1\n        local westOffset = ccSign == -1 and 15.5 or 18.5\n        local eastOffset = ccSign == 1 and 15.5 or 18.5\n\n        local entries = {\n            nothingSupport = { pos = { x = leftRobot.pos.x, y = 0, z = leftRobot.pos.z - 1.8 } },\n            nothingDPS = { pos = { x = leftRobot.pos.x, y = 0, z = leftRobot.pos.z + 1.8 } },\n            greenSupport = { pos = { x = rightRobot.pos.x, y = 0, z = rightRobot.pos.z - 1.8 } },\n            greenDPS = { pos = { x = rightRobot.pos.x, y = 0, z = rightRobot.pos.z + 1.8 } },\n            blueSupport = { pos = { x = 100 - westOffset, y = 0, z = 100 } }, -- NAUR: blue support west\n            blueDPS = { pos = { x = 100 + eastOffset, y = 0, z = 100 } }, -- NAUR: blue DPS east\n            aggravated = { pos = { x = 100 + (bjSign * 18.5), y = 0, z = 100 } }\n        }\n\n        local circleSupport\n        for _, assignment in ipairs(assignments) do\n            local member = assignment.member\n            if member and member.pos and not TensorCore.isDPS(member) then\n                for _, buff in pairs(TensorCore.getBuffs(member) or {}) do\n                    if buff.id == 1124 then\n                        circleSupport = member\n                        break\n                    end\n                end\n            end\n            if circleSupport then\n                break\n            end\n        end\n\n        local player = TensorCore.mGetPlayer()\n        local playerID = player and player.id\n        local myTargetPos\n\n        for _, assignment in ipairs(assignments) do\n            local member = assignment.member\n            local key\n            if assignment.mechanic == \"green\" then\n                key = TensorCore.isDPS(member) and \"greenDPS\" or \"greenSupport\"\n            elseif assignment.mechanic == \"blue\" then\n                key = TensorCore.isDPS(member) and \"blueDPS\" or \"blueSupport\"\n            elseif assignment.mechanic == \"aggravated\" then\n                key = \"aggravated\"\n            else\n                key = TensorCore.isDPS(member) and \"nothingDPS\" or \"nothingSupport\"\n            end\n\n            if member.id == playerID then\n                myTargetPos = entries[key].pos\n            end\n        end\n\n        if player and player.pos and myTargetPos then\n            local sourcePos = { x = player.pos.x, y = 0, z = player.pos.z }\n            local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n            local heading = TensorCore.getHeadingToTarget(sourcePos, myTargetPos)\n            local totalDistance = TensorCore.getDistance2d(sourcePos, myTargetPos)\n            local scale = math.min(1, totalDistance / 15)\n            local baseWidth = math.max(0.5, 1 * scale)\n            local tipWidth = math.max(1.5, 3 * scale)\n            local tipLength = math.max(2, 3 * scale)\n            local baseLength = totalDistance - tipLength\n\n            if baseLength > 1 then\n                local arrowDrawer = TensorCore.getCachedDrawer(\n                    0xFF00FFFF,\n                    0xFF0088FF,\n                    0xFF0000FF,\n                    0xFFFFFFFF,\n                    2\n                )\n                naurSty(arrowDrawer):addArrow(\n                    sourcePos.x,\n                    sourcePos.y,\n                    sourcePos.z,\n                    heading,\n                    baseLength,\n                    baseWidth,\n                    tipLength,\n                    tipWidth,\n                    false,\n                    flags\n                )\n            end\n\n            if circleSupport and circleSupport.pos then\n                local yellowDrawer = TensorCore.getCachedDrawer(nil, nil, softc(0xFF00FFFF), 0xFF00FFFF, 2)\n                yellowDrawer:addCircle(\n                    circleSupport.pos.x,\n                    0,\n                    circleSupport.pos.z,\n                    3,\n                    false,\n                    flags\n                )\n            end\n\n            local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n            blueDrawer:addCircle(myTargetPos.x, myTargetPos.y, myTargetPos.z, 0.4, false, flags)\n\n            Argus.addCircleFilled(\n                myTargetPos.x,\n                myTargetPos.y,\n                myTargetPos.z,\n                0.15,\n                32,\n                0xFF00FF00,\n                nil,\n                0,\n                0,\n                0,\n                0,\n                false,\n                flags\n            )\n        end\n        self.used = true\n    end\nend",
							endIfUsed = true,
							name = "Draw timed job positions",
							uuid = "9898321e-7fd1-ad85-a3bd-facc6fd2e7e3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Temporal Stasis",
				eventType = 12,
				loop = true,
				mechanicTime = 500,
				name = "P3 - Temporal Stasis - Job Positions",
				timeRange = true,
				timelineIndex = 88,
				timerEndOffset = 3.5,
				timerStartOffset = -10,
				uuid = "47868cf0-402b-6793-91d2-df1735c78150",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "e1f51cae-38d6-4374-8530-2eca9abac1bb",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "381d011c-b2ef-2a58-8f4e-1b789a78a45f",
			},
			objectType = "folder",
		},
	},
	[90] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "548386a2-7578-dcbf-8185-a65b5c351aac",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "P3 - Alexander Prime",
				name = "Temporal Stasis",
				uuid = "fc4d6212-998d-bb09-92c1-52856950bb71",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal function findEntity(contentID, cacheKey)\n    local cachedID = data[cacheKey]\n    if cachedID then\n        local cached = EntityList:Get(cachedID)\n        if cached and cached.contentid == contentID and Argus.isEntityVisible(cached) then\n            return cached\n        end\n    end\n\n    local direct = TensorCore.getEntityByGroup(\"ContentID\", { contentid = contentID }, false)\n    if direct and direct.id and Argus.isEntityVisible(direct) then\n        data[cacheKey] = direct.id\n        return direct\n    end\n\n    for _, candidate in pairs(EntityList(\"\") or {}) do\n        if candidate and candidate.id and candidate.contentid == contentID and Argus.isEntityVisible(candidate) then\n            data[cacheKey] = candidate.id\n            return candidate\n        end\n    end\nend\n\nlocal cruiseChaser = findEntity(9218, \"teaTemporalBaitCC\")\nlocal drawer = TensorCore.getCachedDrawer(\n    softc(0xFFFF0000),\n    softc(0xFFFF0000),\n    softc(0xFFFF0000),\n    0xFFFF0000,\n    2\n)\nif cruiseChaser and cruiseChaser.pos and drawer then\n    local first, second, third\n    local firstDistance, secondDistance, thirdDistance = math.huge, math.huge, math.huge\n    for _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        if member and member.id and member.pos then\n            local dx = member.pos.x - cruiseChaser.pos.x\n            local dz = member.pos.z - cruiseChaser.pos.z\n            local distance = (dx * dx) + (dz * dz)\n            if distance < firstDistance then\n                third, thirdDistance = second, secondDistance\n                second, secondDistance = first, firstDistance\n                first, firstDistance = member, distance\n            elseif distance < secondDistance then\n                third, thirdDistance = second, secondDistance\n                second, secondDistance = member, distance\n            elseif distance < thirdDistance then\n                third, thirdDistance = member, distance\n            end\n        end\n    end\n    if first and first.pos then\n        drawer:addCone(cruiseChaser.pos.x, cruiseChaser.pos.y, cruiseChaser.pos.z, 25, math.pi / 2, TensorCore.getHeadingToTarget(cruiseChaser.pos, first.pos), false)\n    end\n    if second and second.pos then\n        drawer:addCone(cruiseChaser.pos.x, cruiseChaser.pos.y, cruiseChaser.pos.z, 25, math.pi / 2, TensorCore.getHeadingToTarget(cruiseChaser.pos, second.pos), false)\n    end\n    if third and third.pos then\n        drawer:addCone(cruiseChaser.pos.x, cruiseChaser.pos.y, cruiseChaser.pos.z, 25, math.pi / 2, TensorCore.getHeadingToTarget(cruiseChaser.pos, third.pos), false)\n    end\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw three closest Alpha Sword cones",
							uuid = "404cc420-901b-a11b-8f09-f23a2edcc1a8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Temporal Stasis",
				eventType = 12,
				loop = true,
				mechanicTime = 505.1,
				name = "P3 - Temporal Stasis - Cruise Chaser Baits",
				timeRange = true,
				timelineIndex = 90,
				timerEndOffset = 2.5,
				timerStartOffset = -10,
				uuid = "2e5e16bb-52e0-1ac9-9ae6-348bf8c75ff5",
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
				name = "P3 - Alexander Prime",
				uuid = "04164c4e-1d95-3b2c-b3e6-daf9ddcca637",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "P3 - Alexander Prime",
				name = "Temporal Stasis",
				uuid = "6af8d741-a5b7-159f-9f2c-26c97288b2d4",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local function findEntity(contentID, cacheKey)\n    local cachedID = data[cacheKey]\n    if cachedID then\n        local cached = EntityList:Get(cachedID)\n        if cached and cached.contentid == contentID and Argus.isEntityVisible(cached) then\n            return cached\n        end\n    end\n\n    local direct = TensorCore.getEntityByGroup(\"ContentID\", { contentid = contentID }, false)\n    if direct and direct.id and Argus.isEntityVisible(direct) then\n        data[cacheKey] = direct.id\n        return direct\n    end\n\n    for _, candidate in pairs(EntityList(\"\") or {}) do\n        if candidate and candidate.id and candidate.contentid == contentID and Argus.isEntityVisible(candidate) then\n            data[cacheKey] = candidate.id\n            return candidate\n        end\n    end\nend\n\nlocal bruteJustice = findEntity(9216, \"teaTemporalBaitBJ\")\nlocal drawer = TensorCore.getMoogleDrawer()\nif bruteJustice and bruteJustice.pos and drawer then\n    local first, second\n    local firstDistance, secondDistance = math.huge, math.huge\n    for _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        if member and member.id and member.pos then\n            local dx = member.pos.x - bruteJustice.pos.x\n            local dz = member.pos.z - bruteJustice.pos.z\n            local distance = (dx * dx) + (dz * dz)\n            if distance < firstDistance then\n                second, secondDistance = first, firstDistance\n                first, firstDistance = member, distance\n            elseif distance < secondDistance then\n                second, secondDistance = member, distance\n            end\n        end\n    end\n    if first and first.pos then\n        drawer:addCone(bruteJustice.pos.x, bruteJustice.pos.y, bruteJustice.pos.z, 31, math.pi / 2, TensorCore.getHeadingToTarget(bruteJustice.pos, first.pos), false)\n    end\n    if second and second.pos then\n        drawer:addCone(bruteJustice.pos.x, bruteJustice.pos.y, bruteJustice.pos.z, 31, math.pi / 2, TensorCore.getHeadingToTarget(bruteJustice.pos, second.pos), false)\n    end\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw two closest Flarethrower cones",
							uuid = "96bdf840-c725-d510-becd-8e870eb21db6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Temporal Stasis",
				eventType = 12,
				loop = true,
				mechanicTime = 505.2,
				name = "P3 - Temporal Stasis - Flarethrower Baits",
				timeRange = true,
				timelineIndex = 91,
				timerEndOffset = 2.5,
				timerStartOffset = -10,
				uuid = "610c1a7e-4d88-2871-9379-029ed61ca162",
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
				name = "DNC",
				uuid = "6d01b096-41ec-ec4f-aebe-f2a911cb0105",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "1786cc72-272d-a613-9dd5-1daf29c1bf99",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"make sure it will be able to hit any target\". Right when the boss comes back (T..T+5 s): if you\n-- hold a Flourish proc and have no live enemy targeted, target the returning boss once. Universal only targets at 229/845/1099,\n-- nothing at Alexander Prime 511.4 / 600.5 / 674.2.\nlocal KIND = \"prime\"\nlocal st = data.dncFlourishTarget\nif not st then st = {}; data.dncFlourishTarget = st end\nif st[\"r1\"] then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal proc = false\nfor _, id in ipairs({ 3017, 3018, 1820, 2699 }) do if TensorCore.hasBuff(p, id) then proc = true break end end\nif not proc then return end\nlocal cur = Player:GetTarget()\nif cur and cur.attackable and cur.targetable and cur.hp and (cur.hp.current or 0) > 0 then st[\"r1\"] = true return end\nlocal ids = (KIND == \"bjcc\" and { 9216, 9218 }) or (KIND == \"prime\" and { 9220 }) or { 9042 }\nlocal best, bestScore\nfor _, cid in ipairs(ids) do\n    for _, e in pairs(TensorCore.entityList(\"contentid=\" .. cid) or {}) do\n        if e and e.targetable and e.attackable and e.hp and (e.hp.current or 0) > 0 and e.pos then\n            local score = KIND == \"bjcc\" and TensorCore.getDistance2d(p.pos, e.pos) or -(e.hp.max or 0)\n            if not bestScore or score < bestScore then best, bestScore = e, score end\n        end\n    end\nend\nif not best then return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(best.id)\nself.used = true\n",
							conditions = 
							{
								
								{
									"7fafc26d-ae96-a9b2-825a-ecc8ee0c1434",
									true,
								},
							},
							name = "Target returning boss",
							uuid = "5d4ce468-8214-86ba-a893-7c9be05cde74",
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
							conditionLua = "return Player and Player.job == 38",
							dequeueIfLuaFalse = true,
							name = "Dancer",
							uuid = "7fafc26d-ae96-a9b2-825a-ecc8ee0c1434",
							version = 3,
						},
					},
				},
				displayPath = "DNC/Flourish",
				eventType = 12,
				loop = true,
				mechanicTime = 507.4,
				name = "[DNC] Target the boss for Flourish procs - Alexander Prime 511.4",
				timeRange = true,
				timelineIndex = 93,
				timerEndOffset = 9,
				timerStartOffset = 4,
				uuid = "660dcb9a-8bdd-b90b-8d5d-d66fc25ae7e2",
				version = 2,
			},
		},
	},
	[95] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "604b8d6e-140a-75b2-682a-d6e8775e167e",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[97] = 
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
							actionLua = "local alexanders = TensorCore.entityList(\"contentid=9220\")\nlocal mainTanks = TensorCore.getEntityGroupList(\"Main Tank\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nlocal alexander = nil\nif alexanders then\n    for _, entity in pairs(alexanders) do\n        if entity and entity.id and Argus.isEntityVisible(entity) then\n            alexander = entity\n            break\n        end\n    end\nend\n\nlocal mainTank = nil\nif mainTanks then\n    for _, entity in pairs(mainTanks) do\n        if entity and entity.id then\n            mainTank = entity\n            break\n        end\n    end\nend\n\nif alexander and mainTank and drawer then\n    drawer:addTimedConeOnEnt(2100, alexander.id, 17, math.pi / 2, mainTank.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Divine Spear 1 cone",
							uuid = "25a6e2fe-2fcd-3749-b16f-2c6269df4d15",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 524.6,
				name = "P3 - Divine Spear 1",
				timeRange = true,
				timelineIndex = 97,
				timerStartOffset = -2.0999999046326,
				uuid = "6c449695-2d4e-b5ff-b2d9-db9f159e00f9",
				version = 2,
			},
		},
	},
	[98] = 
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
							actionLua = "local alexanders = TensorCore.entityList(\"contentid=9220\")\nlocal mainTanks = TensorCore.getEntityGroupList(\"Main Tank\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nlocal alexander = nil\nif alexanders then\n    for _, entity in pairs(alexanders) do\n        if entity and entity.id and Argus.isEntityVisible(entity) then\n            alexander = entity\n            break\n        end\n    end\nend\n\nlocal mainTank = nil\nif mainTanks then\n    for _, entity in pairs(mainTanks) do\n        if entity and entity.id then\n            mainTank = entity\n            break\n        end\n    end\nend\n\nif alexander and mainTank and drawer then\n    drawer:addTimedConeOnEnt(2100, alexander.id, 17, math.pi / 2, mainTank.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Divine Spear 2 cone",
							uuid = "6ca593e0-6e63-5f64-b47f-d6e79ff980bf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 526.7,
				name = "P3 - Divine Spear 2",
				timeRange = true,
				timelineIndex = 98,
				timerStartOffset = -2.0999999046326,
				uuid = "28ad9794-d78d-21f7-a1a3-3ec463e16764",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "9ad6da0a-b5a7-4346-ea24-c8245e43fe9a",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "d6626bf1-a044-4c28-8d37-7f01551af200",
				version = 2,
			},
			inheritedObjectUUID = "bcbfe2f2-3aa1-6091-8141-0b5f56e454ca",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "beaf24b7-852b-3276-a336-01871217c56c",
				version = 2,
			},
			inheritedObjectUUID = "87ca6f12-ab33-4398-a8f0-b10e0a0b0de4",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local alexanders = TensorCore.entityList(\"contentid=9220\")\nlocal mainTanks = TensorCore.getEntityGroupList(\"Main Tank\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nlocal alexander = nil\nif alexanders then\n    for _, entity in pairs(alexanders) do\n        if entity and entity.id and Argus.isEntityVisible(entity) then\n            alexander = entity\n            break\n        end\n    end\nend\n\nlocal mainTank = nil\nif mainTanks then\n    for _, entity in pairs(mainTanks) do\n        if entity and entity.id then\n            mainTank = entity\n            break\n        end\n    end\nend\n\nif alexander and mainTank and drawer then\n    drawer:addTimedConeOnEnt(2100, alexander.id, 17, math.pi / 2, mainTank.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Divine Spear 3 cone",
							uuid = "3daa9a25-908e-e64e-af75-aced44e6afb9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 528.8,
				name = "P3 - Divine Spear 3",
				timeRange = true,
				timelineIndex = 99,
				timerStartOffset = -2.0999999046326,
				uuid = "2672b1f9-1145-ae5b-95f7-ef9467327d16",
				version = 2,
			},
		},
	},
	[100] = 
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
							actionLua = "local alex = TensorCore.mGetEntity(eventArgs.entityID)\nif alex == nil then\n    return\nend\n\ndata.inception = data.inception or {}\nlocal state = data.inception\n\nstate.anchor = state.anchor or {}\nstate.anchor.id = alex.id\nstate.anchor.x = alex.pos.x\nstate.anchor.y = alex.pos.y\nstate.anchor.z = alex.pos.z\nstate.anchor.side = alex.pos.z < 100 and \"North\" or \"South\"\n\nlocal centerX = 100\nlocal centerZ = 100\nlocal radius = 18.25\nlocal diagonal = radius * 0.70710678118655\nlocal forwardZ = state.anchor.side == \"North\" and -1 or 1\nlocal rightX = -forwardZ\nlocal y = alex.pos.y\n\nstate.dots = state.dots or {}\nlocal dots = state.dots\ndots.N = dots.N or {}\ndots.NE = dots.NE or {}\ndots.E = dots.E or {}\ndots.SE = dots.SE or {}\ndots.S = dots.S or {}\ndots.SW = dots.SW or {}\ndots.W = dots.W or {}\ndots.NW = dots.NW or {}\n\ndots.N.x, dots.N.y, dots.N.z = centerX, y, centerZ + forwardZ * radius\ndots.NE.x, dots.NE.y, dots.NE.z = centerX + rightX * diagonal, y, centerZ + forwardZ * diagonal\ndots.E.x, dots.E.y, dots.E.z = centerX + rightX * radius, y, centerZ\ndots.SE.x, dots.SE.y, dots.SE.z = centerX + rightX * diagonal, y, centerZ - forwardZ * diagonal\ndots.S.x, dots.S.y, dots.S.z = centerX, y, centerZ - forwardZ * radius\ndots.SW.x, dots.SW.y, dots.SW.z = centerX - rightX * diagonal, y, centerZ - forwardZ * diagonal\ndots.W.x, dots.W.y, dots.W.z = centerX - rightX * radius, y, centerZ\ndots.NW.x, dots.NW.y, dots.NW.z = centerX - rightX * diagonal, y, centerZ + forwardZ * diagonal\n\nlocal localPlayer = TensorCore.mGetPlayer()\nlocal localID = localPlayer and localPlayer.id\nlocal localPair = localID and (state.tetherPairs or {})[localID]\nlocal route = nil\nif localPair and localPair.sphereID and state.tetherGuide and state.tetherGuide.sphereRoutes then\n    route = state.tetherGuide.sphereRoutes[localPair.sphereID]\nend\n\nif route and dots[route] then\n    local drawer = TensorCore.getStaticDrawer(0xFF00FF00)\n    drawer:addTimedCircle(15000, dots[route].x, dots[route].y, dots[route].z, 0.5, 0, false, true)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"72c1b989-80a5-eed8-8728-36e242da04d0",
									true,
								},
								
								{
									"f704c8e3-857e-f563-89ae-8df0112bf246",
									true,
								},
							},
							name = "Save Anchor and Draw Local Dot",
							uuid = "42d3f542-2a4c-14a0-b737-1877cbd88cf7",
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
							eventEntityContentID = 9220,
							name = "Alexander Prime",
							uuid = "72c1b989-80a5-eed8-8728-36e242da04d0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							name = "Became Visible",
							uuid = "f704c8e3-857e-f563-89ae-8df0112bf246",
							version = 3,
						},
					},
				},
				eventType = 22,
				mechanicTime = 537.9,
				name = "Inception Anchor Debug Dots",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 12,
				uuid = "acfe9a45-8c75-ccbe-b0fd-bb542385d0a6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal state = data.inception\nif state == nil or state.anchor == nil or state.dots == nil then\n    return\nend\n\nstate.tetherGuide = state.tetherGuide or {}\nlocal guide = state.tetherGuide\n\nif guide.anchorX ~= state.anchor.x or guide.anchorY ~= state.anchor.y or guide.anchorZ ~= state.anchor.z or guide.anchorSide ~= state.anchor.side then\n    guide.anchorX = state.anchor.x\n    guide.anchorY = state.anchor.y\n    guide.anchorZ = state.anchor.z\n    guide.anchorSide = state.anchor.side\n    guide.sphereSides = {}\n    guide.sphereRoutes = {}\n    guide.routesReady = false\n    state.tetherPairs = {}\nend\n\nguide.sphereSides = guide.sphereSides or {}\nguide.sphereRoutes = guide.sphereRoutes or {}\nguide.routesReady = guide.routesReady or false\n\nlocal forwardZ = state.anchor.side == \"North\" and -1 or 1\nlocal spheres = TensorCore.entityList(\"contentid=9221\") or {}\nlocal sideSpheres = { West = {}, East = {} }\nlocal sphereByID = {}\nlocal sphereCount = 0\n\nfor _, sphere in pairs(spheres) do\n    if sphere and sphere.id and sphere.pos then\n        sphereByID[sphere.id] = sphere\n        sphereCount = sphereCount + 1\n\n        -- [2026-11-13] West/East in Alexander's frame (right = -forwardZ), the same frame as the dots. World x broke the\n        -- South-anchor case: the 12:52 pull sent the user's east orb to SE instead of SW -> Electromagnetic Burst on 7.\n        local side\n        local frameX = (sphere.pos.x - 100) * -forwardZ\n        if frameX < 0 then\n            side = \"West\"\n        elseif frameX > 0 then\n            side = \"East\"\n        end\n\n        if side then\n            local score = (sphere.pos.z - 100) * forwardZ\n            guide.sphereSides[sphere.id] = side\n            sideSpheres[side][#sideSpheres[side] + 1] = {\n                id = sphere.id,\n                score = score\n            }\n        end\n    end\nend\n\nif guide.routesReady == false and sphereCount >= 4 then\n    for side, entries in pairs(sideSpheres) do\n        local northernScore\n        for _, entry in pairs(entries) do\n            if northernScore == nil or entry.score > northernScore then\n                northernScore = entry.score\n            end\n        end\n\n        for _, entry in pairs(entries) do\n            if entry.score == northernScore then\n                guide.sphereRoutes[entry.id] = side == \"West\" and \"E\" or \"W\"\n            else\n                guide.sphereRoutes[entry.id] = side == \"West\" and \"NE\" or \"NW\"\n            end\n        end\n    end\n    guide.routesReady = true\nend\n\nlocal tetherPairs = state.tetherPairs or {}\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal partyByID = {}\nfor _, member in pairs(party) do\n    if member and member.id then\n        partyByID[member.id] = member\n    end\nend\n\nlocal pairCount = 0\nfor _, pair in pairs(tetherPairs) do\n    if pair and pair.player and pair.sphere then\n        pairCount = pairCount + 1\n    end\nend\n\nif pairCount < 4 then\n    local currentTethers = Argus.getCurrentTethers() or {}\n    for sphereID, tethers in pairs(currentTethers) do\n        local sphere = sphereByID[sphereID]\n        if sphere and tethers then\n            for _, tether in pairs(tethers) do\n                if tether and tether.targetid then\n                    local player = partyByID[tether.targetid]\n                    if player then\n                        tetherPairs[player.id] = {\n                            player = player,\n                            sphere = sphere,\n                            playerID = player.id,\n                            sphereID = sphere.id\n                        }\n                    end\n                end\n            end\n        end\n    end\nend\nstate.tetherPairs = tetherPairs\n\nlocal drawer = TensorCore.getCachedDrawer(\n    0xFF00FFFF,\n    0xFF0088FF,\n    0xFF0000FF,\n    0xFFFFFFFF,\n    2\n)\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n\nlocal function drawArrow(player, dot)\n    if player == nil or player.pos == nil or dot == nil then\n        return\n    end\n\n    local distance = TensorCore.getDistance2d(player.pos, dot)\n    local tipLength = math.max(2, 3 * math.min(1, distance / 15))\n    local baseLength = distance - tipLength\n    if baseLength > 1 then\n        naurSty(drawer):addArrow(\n            player.pos.x,\n            player.pos.y,\n            player.pos.z,\n            TensorCore.getHeadingToTarget(player.pos, dot),\n            baseLength,\n            math.max(0.5, math.min(1, distance / 15)),\n            tipLength,\n            math.max(1.5, 3 * math.min(1, distance / 15)),\n            false,\n            flags\n        )\n    end\nend\n\nlocal localPlayer = TensorCore.mGetPlayer()\nlocal localPair = localPlayer and tetherPairs[localPlayer.id]\nif localPair and localPair.playerID and localPair.sphereID then\n    local livePlayer = partyByID[localPair.playerID]\n    local liveSphere = sphereByID[localPair.sphereID]\n\n    if livePlayer then\n        localPair.player = livePlayer\n    end\n    if liveSphere then\n        localPair.sphere = liveSphere\n    end\n\n    if localPair.player and localPair.sphere then\n        local route = guide.sphereRoutes[localPair.sphereID]\n        if route and Argus.isEntityVisible(localPair.sphere) then\n            drawArrow(localPair.player, state.dots[route])\n        end\n    end\nend\nself.used = true",
							name = "Draw Local Plasmasphere Tether Arrow",
							uuid = "663bae59-97e0-3634-8ea5-3ca0d86e2e92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 537.9,
				name = "Inception Northern Sphere Tether Arrows",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 40,
				timerStartOffset = 3,
				uuid = "584fee37-3eae-1179-81e7-062dddeb6b02",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.inception\nif state == nil then\n    return\nend\n\nstate.tetherPairs = state.tetherPairs or {}\n\nlocal function rememberPair(playerID, sphereID)\n    if playerID == nil or sphereID == nil then\n        return\n    end\n\n    local player = TensorCore.mGetEntity(playerID)\n    local sphere = TensorCore.mGetEntity(sphereID)\n    if player ~= nil and sphere ~= nil then\n        state.tetherPairs[playerID] = {\n            player = player,\n            sphere = sphere,\n            playerID = playerID,\n            sphereID = sphereID\n        }\n    end\nend\n\nlocal sourceID = eventArgs.sourceEntityID\nlocal sourceContentID = eventArgs.sourceEntityContentID\nlocal newTargetID = eventArgs.newTargetID\nlocal newTargetContentID = eventArgs.newTargetContentID\nlocal oldTargetID = eventArgs.oldTargetID\nlocal oldTargetContentID = eventArgs.oldTargetContentID\n\nif sourceContentID == 9221 then\n    if newTargetID ~= nil and newTargetContentID == 0 then\n        rememberPair(newTargetID, sourceID)\n    elseif oldTargetID ~= nil and oldTargetContentID == 0 then\n        rememberPair(oldTargetID, sourceID)\n    end\nelseif sourceContentID == 0 then\n    if newTargetID ~= nil and newTargetContentID == 9221 then\n        rememberPair(sourceID, newTargetID)\n    elseif oldTargetID ~= nil and oldTargetContentID == 9221 then\n        rememberPair(sourceID, oldTargetID)\n    end\nend\n\nself.used = true",
							name = "Store Player Plasmasphere Pair",
							uuid = "2725e8ed-c2df-65f2-af0e-d0948655db78",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 15,
				mechanicTime = 537.9,
				name = "Inception Store Plasmasphere Tether Pairs",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 40,
				uuid = "e274d502-cc13-10e0-b116-aeef54f7836e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Edit these marker angles and distances at the top.\nlocal dot12Radians = math.pi * 0.20\nlocal dot34Radians = math.pi * 0.10\n\nlocal dot12Distance = 8.5\nlocal dot34Distance = 18.5\nlocal dotRadius = 0.5\n\nlocal state = data.inception\nif state == nil or state.anchor == nil then\n    return\nend\n\nlocal guide = state.puddleDebug or {}\nstate.puddleDebug = guide\n\nif guide.anchorX ~= state.anchor.x or guide.anchorY ~= state.anchor.y or guide.anchorZ ~= state.anchor.z or guide.anchorSide ~= state.anchor.side then\n    guide.anchorX = state.anchor.x\n    guide.anchorY = state.anchor.y\n    guide.anchorZ = state.anchor.z\n    guide.anchorSide = state.anchor.side\n    guide.ready = false\n    guide.untetheredPlayers = {}\n    state.tetherPairs = {}\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal partyByID = {}\nfor _, member in pairs(party) do\n    if member and member.id then\n        partyByID[member.id] = member\n    end\nend\n\nlocal tethered = {}\nlocal tetheredCount = 0\nlocal tetherPairs = state.tetherPairs or {}\nfor playerID, pair in pairs(tetherPairs) do\n    if pair and pair.playerID and not tethered[playerID] then\n        tethered[playerID] = true\n        tetheredCount = tetheredCount + 1\n    end\nend\n\nif tetheredCount < 4 then\n    local spheres = TensorCore.entityList(\"contentid=9221\") or {}\n    local sphereByID = {}\n    for _, sphere in pairs(spheres) do\n        if sphere and sphere.id then\n            sphereByID[sphere.id] = sphere\n        end\n    end\n\n    local currentTethers = Argus.getCurrentTethers() or {}\n    for sphereID, tethers in pairs(currentTethers) do\n        if sphereByID[sphereID] and tethers then\n            for _, tether in pairs(tethers) do\n                if tether and tether.targetid and partyByID[tether.targetid] and not tethered[tether.targetid] then\n                    tethered[tether.targetid] = true\n                    tetheredCount = tetheredCount + 1\n                end\n            end\n        end\n    end\nend\n\nif tetheredCount < 4 then\n    return\nend\n\nlocal untethered = {}\nfor _, member in pairs(party) do\n    if member and member.id and not tethered[member.id] then\n        untethered[#untethered + 1] = member.id\n    end\nend\n\nif #untethered < 4 then\n    return\nend\n\nguide.ready = true\nguide.untetheredPlayers = untethered\n\nlocal centerX = 100\nlocal centerZ = 100\nlocal centerY = state.anchor.y or 0\n\nlocal forwardZ = state.anchor.side == \"North\" and -1 or 1\nlocal southZ = -forwardZ\nlocal eastX = -forwardZ\n\nlocal function relativeDot(radians, distance)\n    return {\n        x = centerX + eastX * math.sin(radians) * distance,\n        y = centerY,\n        z = centerZ + southZ * math.cos(radians) * distance\n    }\nend\n\nlocal dots = {\n    relativeDot(-dot12Radians, dot12Distance),\n    relativeDot(dot12Radians, dot12Distance),\n    relativeDot(-dot34Radians, dot34Distance),\n    relativeDot(dot34Radians, dot34Distance)\n}\nguide.dots = dots\n\nlocal localPlayer = TensorCore.mGetPlayer()\nlocal localID = localPlayer and localPlayer.id\nlocal assignedDotIndex = nil\nlocal solver = state.puddleArrowSolver\nif localID and solver and solver.byPlayer then\n    assignedDotIndex = solver.byPlayer[localID]\nend\n\nlocal greenDrawer = TensorCore.getCachedDrawer(\n    0xFF00FF00,\n    0xFF00FF00,\n    0xFF00FF00,\n    0xFFFFFFFF,\n    2\n)\nlocal greyDrawer = TensorCore.getCachedDrawer(\n    0xFF808080,\n    0xFF808080,\n    0xFF808080,\n    0xFFFFFFFF,\n    2\n)\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n\nfor dotIndex, dot in pairs(dots) do\n    local drawer = dotIndex == assignedDotIndex and greenDrawer or greyDrawer\n    drawer:addCircle(dot.x, dot.y, dot.z, dotRadius, false, flags)\nend\nself.used = true",
							name = "Draw Untethered Puddle Assignment Dots",
							uuid = "d599e63b-55e8-c429-8fea-020cffed42d5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 537.9,
				name = "Inception Untethered Puddle Debug Dots",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 20.299999237061,
				timerStartOffset = 3,
				uuid = "fa5a80da-a01d-0be8-8bf1-fbb8d8b9f4de",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- Edit these assignment settings at the top.\nlocal insideRadius = 3.0\nlocal holdSeconds = 0.25\n\nlocal state = data.inception\nif state == nil or state.anchor == nil or state.puddleDebug == nil then\n    return\nend\n\nlocal guide = state.puddleDebug\nif guide.ready ~= true or guide.dots == nil or guide.untetheredPlayers == nil then\n    return\nend\n\nlocal dots = guide.dots\nlocal solver = state.puddleArrowSolver or {}\nstate.puddleArrowSolver = solver\n\nif solver.anchorX ~= state.anchor.x or solver.anchorY ~= state.anchor.y or solver.anchorZ ~= state.anchor.z or solver.anchorSide ~= state.anchor.side then\n    solver.anchorX = state.anchor.x\n    solver.anchorY = state.anchor.y\n    solver.anchorZ = state.anchor.z\n    solver.anchorSide = state.anchor.side\n    solver.byPlayer = {}\n    solver.lockedByDot = {}\n    solver.insideSince = {}\nend\n\nsolver.byPlayer = solver.byPlayer or {}\nsolver.lockedByDot = solver.lockedByDot or {}\nsolver.insideSince = solver.insideSince or {}\n\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal partyByID = {}\nfor _, member in pairs(party) do\n    if member and member.id then\n        partyByID[member.id] = member\n    end\nend\n\nlocal players = {}\nlocal active = {}\nfor _, playerID in pairs(guide.untetheredPlayers) do\n    if playerID and partyByID[playerID] then\n        active[playerID] = true\n        players[#players + 1] = playerID\n    end\nend\n\nif #players < 4 then\n    return\nend\n\nlocal rosterChanged = false\nfor playerID in pairs(solver.byPlayer) do\n    if not active[playerID] then\n        rosterChanged = true\n        break\n    end\nend\nif not rosterChanged then\n    for _, playerID in pairs(solver.lockedByDot) do\n        if not active[playerID] then\n            rosterChanged = true\n            break\n        end\n    end\nend\n\nif rosterChanged then\n    solver.byPlayer = {}\n    solver.lockedByDot = {}\n    solver.insideSince = {}\nend\n\nlocal byPlayer = solver.byPlayer\nlocal lockedByDot = solver.lockedByDot\nlocal insideSince = solver.insideSince\n\nlocal lockedByPlayer = {}\nfor dotIndex = 1, 4 do\n    local playerID = lockedByDot[dotIndex]\n    if playerID and active[playerID] then\n        lockedByPlayer[playerID] = dotIndex\n    else\n        lockedByDot[dotIndex] = nil\n    end\nend\n\nfor playerID, dotIndex in pairs(byPlayer) do\n    if not active[playerID]\n        or dots[dotIndex] == nil\n        or (lockedByPlayer[playerID] and lockedByPlayer[playerID] ~= dotIndex)\n        or (lockedByDot[dotIndex] and lockedByDot[dotIndex] ~= playerID) then\n        byPlayer[playerID] = nil\n    end\nend\n\nfor dotIndex = 1, 4 do\n    local playerID = lockedByDot[dotIndex]\n    if playerID then\n        for otherID, otherDotIndex in pairs(byPlayer) do\n            if otherID ~= playerID and otherDotIndex == dotIndex then\n                byPlayer[otherID] = nil\n            end\n        end\n        byPlayer[playerID] = dotIndex\n    end\nend\n\nlocal byDot = {}\nfor dotIndex = 1, 4 do\n    local playerID = lockedByDot[dotIndex]\n    if playerID then\n        byDot[dotIndex] = playerID\n    end\nend\nfor playerID, dotIndex in pairs(byPlayer) do\n    if byDot[dotIndex] == nil then\n        byDot[dotIndex] = playerID\n    elseif byDot[dotIndex] ~= playerID and lockedByDot[dotIndex] ~= playerID then\n        byPlayer[playerID] = nil\n    end\nend\n\nlocal now = os.clock()\nfor _, playerID in pairs(players) do\n    local player = partyByID[playerID]\n    local since = insideSince[playerID] or {}\n    insideSince[playerID] = since\n\n    if player.pos then\n        for dotIndex = 1, 4 do\n            local dot = dots[dotIndex]\n            if dot and TensorCore.getDistance2d(player.pos, dot) <= insideRadius then\n                if since[dotIndex] == nil then\n                    since[dotIndex] = now\n                end\n            else\n                since[dotIndex] = nil\n            end\n        end\n    else\n        for dotIndex = 1, 4 do\n            since[dotIndex] = nil\n        end\n    end\nend\n\n-- A lock is valid only while its player remains inside that dot.\n-- Leaving releases the dot and lets the solver assign both sides again.\nfor dotIndex = 1, 4 do\n    local playerID = lockedByDot[dotIndex]\n    local player = playerID and partyByID[playerID]\n    local dot = dots[dotIndex]\n\n    if playerID and (player == nil or player.pos == nil or dot == nil or TensorCore.getDistance2d(player.pos, dot) > insideRadius) then\n        lockedByDot[dotIndex] = nil\n        lockedByPlayer[playerID] = nil\n        if byPlayer[playerID] == dotIndex then\n            byPlayer[playerID] = nil\n        end\n        byDot[dotIndex] = nil\n    end\nend\n\nfor dotIndex = 1, 4 do\n    if lockedByDot[dotIndex] == nil then\n        local candidateID = nil\n        local candidateSince = nil\n\n        for _, playerID in pairs(players) do\n            if lockedByPlayer[playerID] == nil then\n                local since = insideSince[playerID] and insideSince[playerID][dotIndex]\n                if since and now - since >= holdSeconds then\n                    if candidateSince == nil or since < candidateSince then\n                        candidateID = playerID\n                        candidateSince = since\n                    end\n                end\n            end\n        end\n\n        if candidateID then\n            local oldDotIndex = byPlayer[candidateID]\n            if oldDotIndex and oldDotIndex ~= dotIndex then\n                byDot[oldDotIndex] = nil\n            end\n\n            local previousID = byDot[dotIndex]\n            if previousID and previousID ~= candidateID then\n                byPlayer[previousID] = nil\n            end\n\n            byPlayer[candidateID] = dotIndex\n            byDot[dotIndex] = candidateID\n            lockedByDot[dotIndex] = candidateID\n            lockedByPlayer[candidateID] = dotIndex\n        end\n    end\nend\n\nfor _, playerID in pairs(players) do\n    if byPlayer[playerID] == nil then\n        local bestDotIndex = nil\n        local bestDistance = nil\n        local player = partyByID[playerID]\n\n        if player and player.pos then\n            for dotIndex = 1, 4 do\n                if byDot[dotIndex] == nil and dots[dotIndex] then\n                    local distance = TensorCore.getDistance2d(player.pos, dots[dotIndex])\n                    if bestDistance == nil or distance < bestDistance then\n                        bestDistance = distance\n                        bestDotIndex = dotIndex\n                    end\n                end\n            end\n        end\n\n        if bestDotIndex then\n            byPlayer[playerID] = bestDotIndex\n            byDot[bestDotIndex] = playerID\n        end\n    end\nend\n\nlocal drawer = TensorCore.getCachedDrawer(\n    0xFF00FFFF,\n    0xFF0088FF,\n    0xFF0000FF,\n    0xFFFFFFFF,\n    2\n)\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n\nlocal localPlayer = TensorCore.mGetPlayer()\nlocal localID = localPlayer and localPlayer.id\nif localID and active[localID] then\n    local player = partyByID[localID]\n    local dotIndex = byPlayer[localID]\n    local dot = dotIndex and dots[dotIndex]\n\n    if player and player.pos and dot then\n        local distance = TensorCore.getDistance2d(player.pos, dot)\n        if distance > 0.75 then\n            -- Scale every dimension from the effective render distance so the\n            -- head and shaft keep the same proportions at any range.\n            local renderDistance = math.max(distance, 0.75)\n            local tipLength = math.min(1.5, math.max(0.25, renderDistance * 0.35))\n            local baseLength = math.max(0.25, renderDistance - tipLength)\n            local widthScale = math.min(1, math.max(0.2, renderDistance / 10))\n            local baseWidth = math.max(0.2, 0.75 * widthScale)\n            local tipWidth = math.max(0.45, 1.8 * widthScale)\n\n            naurSty(drawer):addArrow(\n                player.pos.x,\n                player.pos.y,\n                player.pos.z,\n                TensorCore.getHeadingToTarget(player.pos, dot),\n                baseLength,\n                baseWidth,\n                tipLength,\n                tipWidth,\n                false,\n                flags\n            )\n        end\n    end\nend\nself.used = true",
							name = "Draw Local Untethered Assignment Arrow",
							uuid = "5c7e298d-8941-0f6f-b041-74bc46136142",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 537.9,
				name = "Inception Untethered Puddle Assignment Arrows",
				timeRange = true,
				timelineIndex = 100,
				timerEndOffset = 20.299999237061,
				timerStartOffset = 3,
				uuid = "c0817dbb-10ae-95ff-ae78-0cbdf8f92656",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "eb6f4294-a797-3f58-e13e-7d0260838ea4",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable 20s",
				uuid = "f947f08a-8c38-ae24-b0f6-9657c67b35e8",
				version = 2,
			},
			inheritedObjectUUID = "a5bccebd-e39b-8040-bb1b-cd7a05126463",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable 15s",
				uuid = "9b1f0138-408e-2b6f-bc9b-23869b3158ef",
				version = 2,
			},
			inheritedObjectUUID = "322856c5-209e-6285-8b80-7d3d13f2380e",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "ae15db78-e3df-89ac-b923-2cffcfa65822",
				version = 2,
			},
			inheritedObjectUUID = "ed9b3d74-b723-d85c-a5c9-ebbbd81a8365",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Hold",
				uuid = "db45caec-a484-e8f5-a552-b37b189a64e4",
				version = 2,
			},
			inheritedObjectUUID = "09ecaeb1-b92e-dbcd-a840-7aa92dc8334f",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[102] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "ca5709c7-acb3-cb7b-f88b-22c1ac5e2397",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "[rDPS] Raid Mitigation",
				uuid = "c66d7480-68b3-25f6-913c-7b5fac4cb5de",
				version = 2,
			},
			inheritedObjectUUID = "6bdde76c-3a26-c9c9-ac80-60ad92fb3d6a",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "4dd53256-08dd-992f-8bfc-234ab86b93a4",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "4435e30a-4581-4f74-9c9a-1180b4891d95",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal player = TensorCore.mGetPlayer()\nlocal state = data.inception\nif not player or not state or state.personalPlacementCalled then return end\n\nlocal message\nfor _, pair in pairs(state.tetherPairs or {}) do\n    if (pair.playerID == player.id or (type(pair.player) == \"table\" and pair.player.id == player.id)) and pair.sphere then\n        message = \"Orb tether. Follow your arrow\"\n        break\n    end\nend\n\nlocal solver = state.puddleArrowSolver\nif not message and solver and solver.byPlayer and solver.byPlayer[player.id] then\n    message = \"Drop your crystal at your arrow\"\nend\nif not message then return end\n\nNAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false), 3, false)\nstate.personalPlacementCalled = true\nself.used = true",
							name = "Call crystal or orb assignment",
							uuid = "301a427f-cce8-8284-a2d6-cfe28a626b92",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				mechanicTime = 552.4,
				name = "Inception - Personal placement call",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 102,
				timerStartOffset = -5.4,
				uuid = "d8bfeb8c-c6a7-3401-9cdf-7af962690898",
				version = 2,
			},
		},
	},
	[103] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "0db85db4-e749-e6f0-71ba-49aa264b3944",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "15d63b0a-5ddb-37ae-bdb4-406c6c73375a",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable CDs for Heart",
				uuid = "23377778-67dd-2f11-b1c6-d2d6a6da2822",
				version = 2,
			},
			inheritedObjectUUID = "7c7931b1-8465-571d-b964-08d9a1cea3df",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "8ddd5035-1193-df7b-ab8c-abea12c72c99",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nif g.heartExplained then self.used=true;return end\nNAUR_Shotcall(\"Heart clears crystals. Move away\", not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\ng.heartExplained=true;self.used=true",
							name = "Inception - Heart purpose and crystal escape",
							uuid = "e4b9537a-fc87-1f49-ad69-70d3f84dff84",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 558.2,
				name = "Inception - Heart purpose and crystal escape",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 3,
				timerStartOffset = -0.5,
				uuid = "5188e94d-13a5-8c75-9a28-2fef79b7eaae",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "a25a2d65-8eaf-f321-d1e1-809bfcbe5075",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local entities = TensorCore.entityList(\"contentid=9216\")\nlocal bj\nlocal bestMaxHP = -1\n\nfor _, candidate in pairs(entities or {}) do\n    if candidate and candidate.id and candidate.pos then\n        local maxHP = candidate.hp and candidate.hp.max or 0\n        if bj == nil or maxHP > bestMaxHP then\n            bj = candidate\n            bestMaxHP = maxHP\n        end\n    end\nend\n\nif bj == nil or bj.pos == nil then\n    return\nend\n\nlocal closest\nlocal closestDistance = math.huge\nfor _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if member and member.id and member.pos then\n        local dx = member.pos.x - bj.pos.x\n        local dz = member.pos.z - bj.pos.z\n        local distance = (dx * dx) + (dz * dz)\n        if closest == nil or distance < closestDistance then\n            closest = member\n            closestDistance = distance\n        end\n    end\nend\n\nlocal coneDrawer = TensorCore.getMoogleDrawer()\nif coneDrawer and closest and closest.pos then\n    coneDrawer:addCone(\n        bj.pos.x,\n        bj.pos.y,\n        bj.pos.z,\n        31,\n        math.pi / 2,\n        TensorCore.getHeadingToTarget(bj.pos, closest.pos),\n        false\n    )\nend",
							name = "Flarethrower bait",
							uuid = "e4cc0559-d8d3-93c9-8e50-38306b8d6ac8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 569.5,
				name = "[Draw] Flarethrower",
				timeRange = true,
				timelineIndex = 104,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -3,
				uuid = "c9899f0d-a2fa-3afa-9507-c95c64b4fa32",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal mySlot = roster and roster.mySlot()\nlocal currentTime = TensorReactions_CurrentTimer\n\nlocal calls = {\n    -- NAUR: MT 1st (far), OT 2nd (middle).\n    T1 = { message = \"Bait 1st Flarethrower\", startTime = 565.5, endTime = 570.7 },\n    T2 = { message = \"Bait 2nd Flarethrower\", startTime = 565.5, endTime = 572.5 },\n    other = { message = \"Bait 3rd Flarethrower\", startTime = 565.5, endTime = 574.6 }\n}\n\nlocal bait = mySlot and (calls[mySlot] or calls.other)\nif not bait or currentTime < bait.startTime or currentTime >= bait.endTime then\n    return\nend\n\nlocal timer = math.max(0, bait.endTime - currentTime)\nNAUR_Shotcall(bait.message, not (NAUR_TTS and NAUR_TTS.enabled==false), timer, true)\nself.used = true",
							endIfUsed = true,
							name = "Shotcall Flarethrower role bait",
							uuid = "c7c979c7-d19e-d192-bc6e-06d5fbbdef96",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 569.5,
				name = "[Call] Flarethrower Role Baits",
				timeRange = true,
				timelineIndex = 104,
				timerEndOffset = 5.0999999046326,
				timerStartOffset = -4,
				uuid = "864fc2b3-e79d-4f10-bafa-eb72032d35cb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal player = TensorCore.mGetPlayer()\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal mySlot = roster and roster.mySlot() -- LPDU had a leftover test line pinning everyone to H1\nlocal sourcePos = player and player.pos\n\nlocal positions = {\n    -- [fix 2026-11-12f] Spots re-checked against wtfdig NAUR + the Inception board (MT step 6, party step 7).\n    -- [fix 2026-11-12d] NAUR toolbox 860745463802461 steps 3/6: \"Alex = North\" (where Alexander Prime spawned for\n    -- Judgment Crystal). MT takes the 1st (far) on BJ's side away from Alex, OT the 2nd (middle) straight in front of BJ\n    -- (= waymark D when BJ is west), the party takes the 3rd on the NW/NE dot on BJ's Alex side.\n    T1 = { role = \"mt\", startTime = 561.5, endTime = 570.7 },\n    T2 = { role = \"ot\", startTime = 569, endTime = 572.5 },\n    H1 = { role = \"rest\", startTime = 571.1, endTime = 574.6 },\n    H2 = { role = \"rest\", startTime = 564.5, endTime = 573.8 },\n    M1 = { role = \"rest\", startTime = 564.5, endTime = 573.8 },\n    M2 = { role = \"rest\", startTime = 564.5, endTime = 573.8 },\n    R1 = { role = \"rest\", startTime = 564.5, endTime = 573.8 },\n    R2 = { role = \"rest\", startTime = 564.5, endTime = 573.8 },\n}\n\ndata.tea_flarethrower1_role_baits = data.tea_flarethrower1_role_baits or {}\nlocal state = data.tea_flarethrower1_role_baits\nlocal bait = mySlot and positions[mySlot]\nif not sourcePos or not bait then\n    return\nend\n\nif TensorReactions_CurrentTimer < bait.startTime or TensorReactions_CurrentTimer >= bait.endTime then\n    return\nend\n\nlocal bj\nif state.bjID then\n    local cached = TensorCore.mGetEntity(state.bjID)\n    if cached and cached.contentid == 9216 and cached.pos and Argus.isEntityVisible(cached) then\n        bj = cached\n    else\n        state.bjID = nil\n    end\nend\n\nif not bj then\n    for _, candidate in pairs(TensorCore.entityList(\"contentid=9216\") or {}) do\n        if candidate and candidate.id and candidate.pos and Argus.isEntityVisible(candidate) then\n            bj = candidate\n            state.bjID = candidate.id\n            break\n        end\n    end\nend\n\nif not bj or not bj.pos then\n    return\nend\n\nlocal targetPos\ndo\n    -- Alex = relative North: the real Alexander Prime (visible, big HP) stays where it spawned until Inception (576).\n    local now = Now()\n    if not state.alexDir or now - (state.alexAt or 0) > 40000 then\n        state.alexDir = nil\n        for _, c in pairs(TensorCore.entityList(\"contentid=9220\") or {}) do\n            if c.pos and c.hp and (c.hp.max or 0) > 100000 and Argus.isEntityVisible(c) then\n                local ax, az = c.pos.x - 100, c.pos.z - 100\n                local al = math.sqrt(ax * ax + az * az)\n                if al > 12 then state.alexDir = { x = ax / al, z = az / al }; state.alexAt = now end\n            end\n        end\n    end\n    local fx, fz = 100 - bj.pos.x, 100 - bj.pos.z\n    local L = math.sqrt(fx * fx + fz * fz)\n    if L < 0.5 then fx, fz, L = 1, 0, 1 end\n    fx, fz = fx / L, fz / L\n    -- s = unit vector across BJ toward Alex's side (perpendicular to BJ's facing).\n    local A = state.alexDir or { x = 0, z = -1 }\n    local d = A.x * fx + A.z * fz\n    local sx, sz = A.x - d * fx, A.z - d * fz\n    local sl = math.sqrt(sx * sx + sz * sz)\n    if sl < 0.2 then sx, sz, sl = fz, -fx, 1 end\n    sx, sz = sx / sl, sz / sl\n    if bait.role == \"ot\" then\n        targetPos = { x = bj.pos.x + fx * 7.75, y = bj.pos.y, z = bj.pos.z + fz * 7.75 }\n    elseif bait.role == \"mt\" then\n        -- NAUR Inception board step 6: MT 1.66y toward the arena centre and 3.47y away from Alex (pull 12 MT baited\n        -- the 1st at 2.46 / 3.46).\n        targetPos = { x = bj.pos.x + fx * 1.66 - sx * 3.47, y = bj.pos.y, z = bj.pos.z + fz * 1.66 - sz * 3.47 }\n    else\n        -- NAUR (wtfdig): \"Party takes 3rd at NW/NE red dot\" with Alex = north. Board step 7 party centre: 14.33y toward\n        -- Alex and 9.52y toward BJ's side from the arena centre (pull 12: the 3rd hit you at 90.93, 85.01). The old\n        -- spot (12y from BJ at 45 degrees) sat on the edge of the OT's flame.\n        local d = -fx * A.x - fz * A.z\n        local bx, bz = -fx - d * A.x, -fz - d * A.z\n        local bl = math.sqrt(bx * bx + bz * bz)\n        if bl < 0.2 then bx, bz, bl = -fx, -fz, 1 end\n        bx, bz = bx / bl, bz / bl\n        targetPos = { x = 100 + 14.33 * A.x + 9.52 * bx, y = bj.pos.y, z = 100 + 14.33 * A.z + 9.52 * bz }\n    end\nend\nif not targetPos then\n    return\nend\n\nlocal heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\nlocal totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\nlocal scale = math.min(1, totalDistance / 15)\nlocal baseWidth = math.max(0.5, 1 * scale)\nlocal tipWidth = math.max(1.5, 3 * scale)\nlocal tipLength = math.max(2, 3 * scale)\nlocal baseLength = totalDistance - tipLength\n\nif baseLength > 1 then\n    local arrowDrawer = TensorCore.getCachedDrawer(\n        0xFF00FFFF,\n        0xFF0088FF,\n        0xFF0000FF,\n        0xFFFFFFFF,\n        2\n    )\n    naurSty(arrowDrawer):addArrow(\n        sourcePos.x,\n        sourcePos.y,\n        sourcePos.z,\n        heading,\n        baseLength,\n        baseWidth,\n        tipLength,\n        tipWidth,\n        false,\n        Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\nend\n\nlocal blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\nblueDrawer:addCircle(targetPos.x, targetPos.y, targetPos.z, 0.4, false)\n\nArgus.addCircleFilled(\n    targetPos.x,\n    targetPos.y,\n    targetPos.z,\n    0.15,\n    32,\n    0xFF00FF00,\n    nil,\n    0,\n    0,\n    0,\n    0,\n    false\n)\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Flarethrower 1 role bait",
							uuid = "687b2dac-2d61-592b-88f7-34ba7a397844",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 569.5,
				name = "[Draw] Flarethrower 1 Role Baits",
				timeRange = true,
				timelineIndex = 104,
				timerEndOffset = 5,
				timerStartOffset = -8,
				uuid = "331c4337-d1eb-81a1-9ff7-c6afe4303bd0",
				version = 2,
			},
		},
	},
	[105] = 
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
							actionLua = "local entities = TensorCore.entityList(\"contentid=9216\")\nlocal bj\nlocal bestMaxHP = -1\n\nfor _, candidate in pairs(entities or {}) do\n    if candidate and candidate.id and candidate.pos then\n        local maxHP = candidate.hp and candidate.hp.max or 0\n        if bj == nil or maxHP > bestMaxHP then\n            bj = candidate\n            bestMaxHP = maxHP\n        end\n    end\nend\n\nif bj == nil or bj.pos == nil then\n    return\nend\n\nlocal closest\nlocal closestDistance = math.huge\nfor _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if member and member.id and member.pos then\n        local dx = member.pos.x - bj.pos.x\n        local dz = member.pos.z - bj.pos.z\n        local distance = (dx * dx) + (dz * dz)\n        if closest == nil or distance < closestDistance then\n            closest = member\n            closestDistance = distance\n        end\n    end\nend\n\nlocal coneDrawer = TensorCore.getMoogleDrawer()\nif coneDrawer and closest and closest.pos then\n    coneDrawer:addCone(\n        bj.pos.x,\n        bj.pos.y,\n        bj.pos.z,\n        31,\n        math.pi / 2,\n        TensorCore.getHeadingToTarget(bj.pos, closest.pos),\n        false\n    )\nend",
							name = "Flarethrower bait",
							uuid = "b414cc2a-3b61-4a8e-a09f-5aa4bf1ac802",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 571.7,
				name = "[Draw] Flarethrower",
				timeRange = true,
				timelineIndex = 105,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1,
				uuid = "df1aa3ef-543c-fa4b-b7d9-b53c985cc45a",
				version = 2,
			},
		},
	},
	[106] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "6d5ef4a3-ac5d-051f-8fa0-9ebd65830973",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local entities = TensorCore.entityList(\"contentid=9216\")\nlocal bj\nlocal bestMaxHP = -1\n\nfor _, candidate in pairs(entities or {}) do\n    if candidate and candidate.id and candidate.pos then\n        local maxHP = candidate.hp and candidate.hp.max or 0\n        if bj == nil or maxHP > bestMaxHP then\n            bj = candidate\n            bestMaxHP = maxHP\n        end\n    end\nend\n\nif bj == nil or bj.pos == nil then\n    return\nend\n\nlocal closest\nlocal closestDistance = math.huge\nfor _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if member and member.id and member.pos then\n        local dx = member.pos.x - bj.pos.x\n        local dz = member.pos.z - bj.pos.z\n        local distance = (dx * dx) + (dz * dz)\n        if closest == nil or distance < closestDistance then\n            closest = member\n            closestDistance = distance\n        end\n    end\nend\n\nlocal coneDrawer = TensorCore.getMoogleDrawer()\nif coneDrawer and closest and closest.pos then\n    coneDrawer:addCone(\n        bj.pos.x,\n        bj.pos.y,\n        bj.pos.z,\n        31,\n        math.pi / 2,\n        TensorCore.getHeadingToTarget(bj.pos, closest.pos),\n        false\n    )\nend",
							name = "Flarethrower bait",
							uuid = "b12f5877-ab66-67d8-bcdf-8c9bd5bccaf8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 573.8,
				name = "[Draw] Flarethrower",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 0.30000001192093,
				timerStartOffset = -1,
				uuid = "62a6c86a-1745-d416-87df-3463a2f46362",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "d6a634c7-f24d-8f75-bb5d-3a8a9708260c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nif g.heartGathered then self.used=true;return end\nself.callAt = self.callAt or (Now() + 1000)\nif Now() < self.callAt then return end\n\nNAUR_Shotcall(\"Gather at the heart\", not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\ng.heartGathered=true;self.used=true",
							conditions = 
							{
								
								{
									"758a2d28-63e6-f869-8534-71125a50a742",
									true,
								},
							},
							name = "Inception - Gather after third fire bait",
							uuid = "1d0d5f90-8375-84b0-9846-25a9087d916e",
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
							conditionLua = "return eventArgs.spellID==18540",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "758a2d28-63e6-f869-8534-71125a50a742",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 573.8,
				name = "Inception - Gather after third fire bait",
				timeRange = true,
				timelineIndex = 106,
				timerEndOffset = 3,
				timerStartOffset = -1,
				uuid = "2c3d8e56-f4af-1c2c-b33b-a912a3d922c7",
				version = 2,
			},
		},
	},
	[107] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "97faca36-f083-f0e2-8c64-a6f8f9477886",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "7ff3c8d0-ed61-73e5-80c2-0f296c5331ed",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nif g.heartSplitCalled then self.used=true;return end\nlocal roster=(NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not data.trueHeartNewNorth then return end\nlocal p=TensorCore.mGetPlayer();if not p then return end\nlocal slot=roster.mySlot();local stack=TensorCore.hasBuff(p,1122)\nlocal far=TensorCore.hasBuff(p,1124)\nlocal message\nif slot==\"T1\" or slot==\"T2\" or stack then message=\"Follow your arrow. Stack with tanks\"\nelse message=\"Follow your arrow. Stay out of the stack\" end\nif far then message=message..\". Tether: go far\" end\nNAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false),5,false)\ng.heartSplitCalled=true;self.used=true",
							name = "Inception - Personal Heart split instruction",
							uuid = "0d06bf7d-e42a-44b9-b54e-0613935e6e5d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 581,
				name = "Inception - Personal Heart split instruction",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 107,
				timerEndOffset = 8.5,
				timerStartOffset = -1,
				uuid = "4af06d80-a387-1af1-9d2d-fe03ce9d066b",
				version = 2,
			},
		},
	},
	[108] = 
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
							actionLua = "local hearts = TensorCore.getEntityGroupList(\n    \"ContentID\",\n    { contentid = 9223, noAliveCheck = true }\n)\nlocal heart\n\nif hearts then\n    for _, candidate in pairs(hearts) do\n        if candidate and candidate.pos and candidate.pos.h then\n            heart = candidate\n            break\n        end\n    end\nend\n\nif not heart or not heart.pos then\n    return\nend\n\ndata.trueHeartRestrainingOrderDpsID = nil\nfor _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if member and member.id and TensorCore.isDPS(member) and TensorCore.hasBuff(member, 1124) then\n        data.trueHeartRestrainingOrderDpsID = member.id\n        break\n    end\nend\n\nlocal center = { x = 100, y = 0, z = 100 }\nlocal drawer = TensorCore.getMoogleDrawer()\n\nif not drawer then\n    return\nend\n\nlocal timeout = 6100\n\n-- Predict where the heart's heading ray intersects the 21-yalm circle.\nlocal moveHeading = heart.pos.h\nlocal dirX = math.sin(moveHeading)\nlocal dirZ = math.cos(moveHeading)\nlocal radius = 21\nlocal offsetX = heart.pos.x - center.x\nlocal offsetZ = heart.pos.z - center.z\nlocal b = offsetX * dirX + offsetZ * dirZ\nlocal c = offsetX * offsetX + offsetZ * offsetZ - radius * radius\nlocal discriminant = b * b - c\n\nif discriminant >= 0 then\n    local distanceToCircle = -b + math.sqrt(discriminant)\n\n    if distanceToCircle > 0 then\n        local predicted = {\n            x = heart.pos.x + dirX * distanceToCircle,\n            y = heart.pos.y,\n            z = heart.pos.z + dirZ * distanceToCircle\n        }\n        data.trueHeartNewNorth = predicted\n\n        local predictedHeading = TensorCore.getHeadingToTarget(predicted, center)\n\n        drawer:addTimedCross(\n            timeout,\n            predicted.x,\n            predicted.y,\n            predicted.z,\n            100,\n            16,\n            predictedHeading,\n            0,\n            false,\n            false\n        )\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw predicted True Heart cross",
							uuid = "84c00ae0-2e7a-c11f-a16c-a9bfdafbfc44",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 589.1,
				name = "[Draw] Sacrament",
				timeRange = true,
				timelineIndex = 108,
				timerStartOffset = -6.0999999046326,
				uuid = "fddef5d7-89bd-9a16-b69f-e8964f29682a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.mySlot()\nlocal sourcePos = player and player.pos\nlocal newNorth = data.trueHeartNewNorth\n\ndata.trueHeartSentencePositions = data.trueHeartSentencePositions or {\n    center = { x = 100, y = 0, z = 100 },\n    positions = {\n        -- Relative to trueHeartNewNorth's inward heading: +pi/2 is east, -pi/2 is west.\n        east = { radian = math.pi / 4.275, distance = 27.1 },\n        west = { radian = -math.pi / 4.275, distance = 27.1 }\n    }\n}\n\nlocal state = data.trueHeartSentencePositions\nlocal position\n\n-- NAUR: tanks + Shared Sentence (1122) go WEST (left) of the True Heart, everyone else EAST (right).\n-- Measured (11:24 pull): -radian lands left/west of the new north, +radian right/east.\nif mySlot == \"T1\" or mySlot == \"T2\" or (player and TensorCore.hasBuff(player, 1122)) then\n    position = state.positions.west\nelse\n    position = state.positions.east\nend\n\nif sourcePos and newNorth and position then\n    local headingToCenter = TensorCore.getHeadingToTarget(newNorth, state.center)\n    local targetHeading = TensorCore.convertHeading(headingToCenter + position.radian)\n    local targetPos = TensorCore.getPosInDirection(newNorth, targetHeading, position.distance)\n\n    if targetPos then\n        local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n        local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n        local scale = math.min(1, totalDistance / 15)\n        local baseWidth = math.max(0.5, 1 * scale)\n        local tipWidth = math.max(1.5, 3 * scale)\n        local tipLength = math.max(2, 3 * scale)\n        local baseLength = totalDistance - tipLength\n\n        if baseLength > 1 then\n            local arrowDrawer = TensorCore.getCachedDrawer(\n                0xFF00FFFF,\n                0xFF0088FF,\n                0xFF0000FF,\n                0xFFFFFFFF,\n                2\n            )\n            naurSty(arrowDrawer):addArrow(\n                sourcePos.x,\n                sourcePos.y,\n                sourcePos.z,\n                heading,\n                baseLength,\n                baseWidth,\n                tipLength,\n                tipWidth,\n                false,\n                Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n            )\n        end\n\n        local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n        blueDrawer:addCircle(\n            targetPos.x,\n            targetPos.y,\n            targetPos.z,\n            0.4,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n\n        Argus.addCircleFilled(\n            targetPos.x,\n            targetPos.y,\n            targetPos.z,\n            0.15,\n            32,\n            0xFF00FF00,\n            nil,\n            0,\n            0,\n            0,\n            0,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw True Heart Sentence position",
							uuid = "3e779cff-7e43-90c5-be5e-e33e521c1b2d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 589.1,
				name = "[Draw] Sacrament Arrows",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = -0.20000000298023,
				timerStartOffset = -6.0999999046326,
				uuid = "d042f3a5-9caa-ee28-9a02-323f2277eedf",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal roster = (NAUR_Roster or AnyoneCore.Roster)\nlocal player = TensorCore.mGetPlayer()\nlocal mySlot = roster and roster.current() and roster.mySlot()\nlocal sourcePos = player and player.pos\nlocal restrainingOrderDpsID = data.trueHeartRestrainingOrderDpsID\n\ndata.naurTrueHeartSwordPositions = {\n    center = { x = 100, y = 0, z = 100 },\n    positions = {\n        -- Absolute arena positions, relative to the arena center.\n        H1 = { radian = math.pi, distance = 3 }, -- True north.\n        H2 = { radian = 0, distance = 3 }, -- True south.\n        restrainingOrderDps = { radian = -math.pi / 2, distance = 3 }, -- True west.\n        T1 = { radian = math.pi / 2, distance = 18.25 } -- True east. NAUR: the 1st Flarethrower tank (MT) baits the jump.\n    }\n}\n\nlocal state = data.naurTrueHeartSwordPositions\nlocal position\n\nif mySlot == \"H1\" then\n    position = state.positions.H1\nelseif mySlot == \"H2\" then\n    position = state.positions.H2\nelseif mySlot == \"T1\" then\n    position = state.positions.T1\nelseif player and player.id == restrainingOrderDpsID then\n    position = state.positions.restrainingOrderDps\nend\n\nlocal function drawPosition(targetPos)\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, 1 * scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    local blueDrawer = TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2)\n    blueDrawer:addCircle(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        0.4,\n        false,\n        Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\n\n    Argus.addCircleFilled(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        0.15,\n        32,\n        0xFF00FF00,\n        nil,\n        0,\n        0,\n        0,\n        0,\n        false,\n        Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\nend\n\nlocal targetPos\n\nif sourcePos and position then\n    targetPos = TensorCore.getPosInDirection(\n        state.center,\n        position.radian,\n        position.distance\n    )\nelseif sourcePos and not position then\n    local markerX, markerY, markerZ, markerActive = Argus.getWaymarkInfo(5)\n    if markerActive and markerX and markerY and markerZ then\n        targetPos = {\n            x = markerX,\n            y = markerY,\n            z = markerZ\n        }\n    end\nend\n\n-- [fix 2026-11-12] NAUR step 12: after CC's 3rd Alpha Sword (~597.5) the DPS and the non-baiting tank move in\n-- toward CC so Super Jump on the east tank can't clip them.\nif sourcePos and not position and (TensorReactions_CurrentTimer or 0) >= 597.6 then\n    targetPos = { x = 104, y = 0, z = 100 }\nend\nif sourcePos and targetPos then\n    drawPosition(targetPos)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw True Heart Alpha Sword and Super Jump position",
							uuid = "4cea7230-0ef1-732e-b85a-c3d292e016a7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 589.1,
				name = "[Draw] Alpha Sword + Super Jump Arrows",
				timeRange = true,
				timelineIndex = 108,
				timerEndOffset = 10.60000038147,
				timerStartOffset = -0.20000000298023,
				uuid = "e9266f07-c11e-d4a4-8b39-e392714753a5",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "41d6d916-f585-8e39-a19d-6d1b3f8f0ca6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "fc1fc861-92f3-2e5d-b3e3-0b43c0644a01",
			},
			objectType = "folder",
		},
	},
	[109] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "e0930908-f20f-72d3-b2b1-f96c431313c0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nif g.heartAfterCalled then self.used=true;return end\nlocal roster=(NAUR_Roster or AnyoneCore.Roster);if not roster or not roster.current() then return end\nlocal p=TensorCore.mGetPlayer();if not p then return end\nlocal slot=roster.mySlot();local message\nif slot==\"H1\" then message=\"Bait cleave north\"\nelseif slot==\"H2\" then message=\"Bait cleave south\"\nelseif p.id==data.trueHeartRestrainingOrderDpsID then message=\"Bait cleave west\"\nelseif slot==\"T1\" then message=\"Bait jump east\"\nelse message=\"Go to one. Avoid cleaves\" end\nNAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\ng.heartAfterCalled=true;self.used=true",
							conditions = 
							{
								
								{
									"c848b702-8b30-80a9-b017-658aa0b13de7",
									true,
								},
							},
							name = "Inception - Next bait instructions",
							uuid = "faeacc3c-a0b8-7bcc-b5d5-7ed3def7c9e4",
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
							conditionLua = "return eventArgs.spellID==18527",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "c848b702-8b30-80a9-b017-658aa0b13de7",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 589.4,
				name = "Inception - Next bait instructions",
				timeRange = true,
				timelineIndex = 109,
				timerEndOffset = 3,
				timerStartOffset = -0.5,
				uuid = "c2da0a50-abe5-bb74-8aba-4b99ec706ce5",
				version = 2,
			},
		},
	},
	[110] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "99692cc6-df1b-c0e2-f5f6-2a60e59bb676",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "d344b66c-80b9-07c2-ae2a-1c58805c0475",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "P3 - Alexander Prime",
				name = "Temporal Stasis",
				uuid = "f07f53ec-9307-8cda-8feb-e1f3797a11c0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal function findEntity(contentID, cacheKey)\n    local cachedID = data[cacheKey]\n    if cachedID then\n        local cached = EntityList:Get(cachedID)\n        if cached and cached.contentid == contentID and Argus.isEntityVisible(cached) then\n            return cached\n        end\n    end\n\n    local direct = TensorCore.getEntityByGroup(\"ContentID\", { contentid = contentID }, false)\n    if direct and direct.id and Argus.isEntityVisible(direct) then\n        data[cacheKey] = direct.id\n        return direct\n    end\n\n    for _, candidate in pairs(EntityList(\"\") or {}) do\n        if candidate and candidate.id and candidate.contentid == contentID and Argus.isEntityVisible(candidate) then\n            data[cacheKey] = candidate.id\n            return candidate\n        end\n    end\nend\n\nlocal cruiseChaser = findEntity(9218, \"teaTemporalBaitCC\")\nlocal drawer = TensorCore.getCachedDrawer(\n    softc(0xFFFF0000),\n    softc(0xFFFF0000),\n    softc(0xFFFF0000),\n    0xFFFF0000,\n    2\n)\nif cruiseChaser and cruiseChaser.pos and drawer then\n    local first, second, third\n    local firstDistance, secondDistance, thirdDistance = math.huge, math.huge, math.huge\n    for _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        if member and member.id and member.pos then\n            local dx = member.pos.x - cruiseChaser.pos.x\n            local dz = member.pos.z - cruiseChaser.pos.z\n            local distance = (dx * dx) + (dz * dz)\n            if distance < firstDistance then\n                third, thirdDistance = second, secondDistance\n                second, secondDistance = first, firstDistance\n                first, firstDistance = member, distance\n            elseif distance < secondDistance then\n                third, thirdDistance = second, secondDistance\n                second, secondDistance = member, distance\n            elseif distance < thirdDistance then\n                third, thirdDistance = member, distance\n            end\n        end\n    end\n    if first and first.pos then\n        drawer:addCone(cruiseChaser.pos.x, cruiseChaser.pos.y, cruiseChaser.pos.z, 25, math.pi / 2, TensorCore.getHeadingToTarget(cruiseChaser.pos, first.pos), false)\n    end\n    if second and second.pos then\n        drawer:addCone(cruiseChaser.pos.x, cruiseChaser.pos.y, cruiseChaser.pos.z, 25, math.pi / 2, TensorCore.getHeadingToTarget(cruiseChaser.pos, second.pos), false)\n    end\n    if third and third.pos then\n        drawer:addCone(cruiseChaser.pos.x, cruiseChaser.pos.y, cruiseChaser.pos.z, 25, math.pi / 2, TensorCore.getHeadingToTarget(cruiseChaser.pos, third.pos), false)\n    end\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw three closest Alpha Sword cones",
							uuid = "34d3c0a2-2331-440d-b0f0-bdb81ee46817",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Temporal Stasis",
				eventType = 12,
				loop = true,
				mechanicTime = 595.3,
				name = "P3 - Temporal Stasis - Cruise Chaser Baits",
				timeRange = true,
				timelineIndex = 110,
				timerEndOffset = 3,
				timerStartOffset = -2,
				uuid = "6e667f0a-655b-5238-9405-d00337bf8a54",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "29b5a427-d238-6f4a-b085-dcbcd730ca50",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "310f5f83-039c-71d5-9875-2c86f01a15d5",
			},
			objectType = "folder",
		},
	},
	[113] = 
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
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal bruteJustice\nlocal bruteJusticeList = TensorCore.entityList(\"contentid=9216\")\n\nif bruteJusticeList then\n    for _, entity in pairs(bruteJusticeList) do\n        if entity and entity.id and entity.pos then\n            if not bruteJustice or Argus.isEntityVisible(entity) then\n                bruteJustice = entity\n            end\n\n            if Argus.isEntityVisible(entity) then\n                break\n            end\n        end\n    end\nend\n\nlocal furthestPlayer\n\nif bruteJustice and bruteJustice.pos then\n    local furthestDistanceSquared = -1\n    local party = TensorCore.getEntityGroupList(\"Party\")\n\n    if party then\n        for _, member in pairs(party) do\n            if member and member.pos then\n                local dx = member.pos.x - bruteJustice.pos.x\n                local dz = member.pos.z - bruteJustice.pos.z\n                local distanceSquared = dx * dx + dz * dz\n\n                if distanceSquared > furthestDistanceSquared then\n                    furthestDistanceSquared = distanceSquared\n                    furthestPlayer = member\n                end\n            end\n        end\n    end\nend\n\nif furthestPlayer and furthestPlayer.id then\n    local redDrawer = TensorCore.getCachedDrawer(\n        nil,\n        nil,\n        softc(0xFF0000FF),\n        0xFF0000FF,\n        2\n    )\n    redDrawer:addCircle(\n        furthestPlayer.pos.x,\n        furthestPlayer.pos.y,\n        furthestPlayer.pos.z,\n        10,\n        false\n    )\n    self.used = true\nend",
							endIfUsed = true,
							name = "Draw Super Jump Furthest Player",
							uuid = "4474d360-b9c6-542d-939f-d76a87c4d2ca",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 598.3,
				name = "[Draw] Super Jump Furthest Player",
				timeRange = true,
				timelineIndex = 113,
				timerStartOffset = -5,
				uuid = "bcd86399-f24e-3beb-ae74-b77d6fa78c4f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "9c6d439f-8ebe-4304-bb5e-dcfa6ede6880",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "2a50d8d5-5bdb-cf7d-bf33-402828a32dd0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "cf8ce4d6-cdf5-17ed-8edc-5b7ea81efd9c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"make sure it will be able to hit any target\". Right when the boss comes back (T..T+5 s): if you\n-- hold a Flourish proc and have no live enemy targeted, target the returning boss once. Universal only targets at 229/845/1099,\n-- nothing at Alexander Prime 511.4 / 600.5 / 674.2.\nlocal KIND = \"prime\"\nlocal st = data.dncFlourishTarget\nif not st then st = {}; data.dncFlourishTarget = st end\nif st[\"r2\"] then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal proc = false\nfor _, id in ipairs({ 3017, 3018, 1820, 2699 }) do if TensorCore.hasBuff(p, id) then proc = true break end end\nif not proc then return end\nlocal cur = Player:GetTarget()\nif cur and cur.attackable and cur.targetable and cur.hp and (cur.hp.current or 0) > 0 then st[\"r2\"] = true return end\nlocal ids = (KIND == \"bjcc\" and { 9216, 9218 }) or (KIND == \"prime\" and { 9220 }) or { 9042 }\nlocal best, bestScore\nfor _, cid in ipairs(ids) do\n    for _, e in pairs(TensorCore.entityList(\"contentid=\" .. cid) or {}) do\n        if e and e.targetable and e.attackable and e.hp and (e.hp.current or 0) > 0 and e.pos then\n            local score = KIND == \"bjcc\" and TensorCore.getDistance2d(p.pos, e.pos) or -(e.hp.max or 0)\n            if not bestScore or score < bestScore then best, bestScore = e, score end\n        end\n    end\nend\nif not best then return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(best.id)\nself.used = true\n",
							conditions = 
							{
								
								{
									"fd89d52a-f522-44f6-9c75-cb1518e85b2f",
									true,
								},
							},
							name = "Target returning boss",
							uuid = "6a3b1caa-05e7-1858-b7dc-6aadcace6a16",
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
							conditionLua = "return Player and Player.job == 38",
							dequeueIfLuaFalse = true,
							name = "Dancer",
							uuid = "fd89d52a-f522-44f6-9c75-cb1518e85b2f",
							version = 3,
						},
					},
				},
				displayPath = "DNC/Flourish",
				eventType = 12,
				loop = true,
				mechanicTime = 598.3,
				name = "[DNC] Target the boss for Flourish procs - Prime after Inception 600.5",
				timeRange = true,
				timelineIndex = 113,
				timerEndOffset = 7.2,
				timerStartOffset = 2.2,
				uuid = "47cf8ebd-c0d6-7e61-9349-a12032ca1449",
				version = 2,
			},
		},
	},
	[114] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "9d80f08a-a603-bd5e-baa9-292cd750457a",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "de9c4086-201e-4432-a629-24840a6bb996",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "abab6652-d411-0a8a-8336-2acf40121fd7",
			},
			objectType = "folder",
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
							endIfUsed = true,
							gVar = "ACR_TensorRequiem3_DowntimeSongs",
							name = "Downtime Songs on",
							uuid = "24460466-7228-e2d6-af75-22512db5c19b",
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
							conditionLua = "return eventArgs.isTargetable == true and eventArgs.entityContentID == 9220",
							dequeueIfLuaFalse = true,
							name = "Alexander Prime became targetable",
							uuid = "6ff39170-e1f5-764d-a0c2-82a8c4315748",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Alexander Prime",
				enabled = false,
				eventType = 26,
				mechanicTime = 600.3,
				name = "[Misc] Downtime Songs on at Alexander Prime",
				timeRange = true,
				timelineIndex = 114,
				timerEndOffset = 10,
				timerStartOffset = -2,
				uuid = "5cc7ac02-341d-8b60-a369-553d1cd419e8",
				version = 2,
			},
		},
	},
	[116] = 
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
							actionLua = "local alexanders = TensorCore.entityList(\"contentid=9220\")\nlocal mainTanks = TensorCore.getEntityGroupList(\"Main Tank\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nlocal alexander = nil\nif alexanders then\n    for _, entity in pairs(alexanders) do\n        if entity and entity.id and Argus.isEntityVisible(entity) then\n            alexander = entity\n            break\n        end\n    end\nend\n\nlocal mainTank = nil\nif mainTanks then\n    for _, entity in pairs(mainTanks) do\n        if entity and entity.id then\n            mainTank = entity\n            break\n        end\n    end\nend\n\nif alexander and mainTank and drawer then\n    drawer:addTimedConeOnEnt(2100, alexander.id, 17, math.pi / 2, mainTank.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Divine Spear 1 cone",
							uuid = "31ef87ec-7595-0c7f-afba-4694feb2950d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 616,
				name = "P3 - Divine Spear 1",
				timeRange = true,
				timelineIndex = 116,
				timerStartOffset = -2.0999999046326,
				uuid = "d75315e6-404d-aece-bf19-13d88228f405",
				version = 2,
			},
		},
	},
	[117] = 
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
							actionLua = "local alexanders = TensorCore.entityList(\"contentid=9220\")\nlocal mainTanks = TensorCore.getEntityGroupList(\"Main Tank\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nlocal alexander = nil\nif alexanders then\n    for _, entity in pairs(alexanders) do\n        if entity and entity.id and Argus.isEntityVisible(entity) then\n            alexander = entity\n            break\n        end\n    end\nend\n\nlocal mainTank = nil\nif mainTanks then\n    for _, entity in pairs(mainTanks) do\n        if entity and entity.id then\n            mainTank = entity\n            break\n        end\n    end\nend\n\nif alexander and mainTank and drawer then\n    drawer:addTimedConeOnEnt(2100, alexander.id, 17, math.pi / 2, mainTank.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Divine Spear 2 cone",
							uuid = "016e6424-cc20-943a-98d5-a350e7ecf878",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 618.1,
				name = "P3 - Divine Spear 2",
				timeRange = true,
				timelineIndex = 117,
				timerStartOffset = -2.0999999046326,
				uuid = "b25922af-8b74-3b45-9d4f-dadf45d29a5f",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "217036f2-c1bb-11c6-68bf-f7c8d5350b82",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "4f8779ef-8913-a67a-93d4-cd002f6bc1c2",
				version = 2,
			},
			inheritedObjectUUID = "e3ebce46-58f1-163d-97fc-a3b9364c8c96",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "8c0e7f45-739e-ad27-aadc-8e20c5f40478",
				version = 2,
			},
			inheritedObjectUUID = "d1f6b640-146d-16e2-b753-360b084901fc",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local alexanders = TensorCore.entityList(\"contentid=9220\")\nlocal mainTanks = TensorCore.getEntityGroupList(\"Main Tank\")\nlocal drawer = TensorCore.getMoogleDrawer()\n\nlocal alexander = nil\nif alexanders then\n    for _, entity in pairs(alexanders) do\n        if entity and entity.id and Argus.isEntityVisible(entity) then\n            alexander = entity\n            break\n        end\n    end\nend\n\nlocal mainTank = nil\nif mainTanks then\n    for _, entity in pairs(mainTanks) do\n        if entity and entity.id then\n            mainTank = entity\n            break\n        end\n    end\nend\n\nif alexander and mainTank and drawer then\n    drawer:addTimedConeOnEnt(2100, alexander.id, 17, math.pi / 2, mainTank.id, 0, false, false)\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Pre-draw Divine Spear 3 cone",
							uuid = "ce5c46c6-2816-1c88-8924-c040fee1e35b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 620.2,
				name = "P3 - Divine Spear 3",
				timeRange = true,
				timelineIndex = 118,
				timerStartOffset = -2.0999999046326,
				uuid = "32347c9c-ce3d-4362-8f42-d5991d3626d8",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "d0e695ef-6362-a5b3-df98-cdcd2990e5bf",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Wormhole Formation",
				uuid = "bd6580c9-ffc5-c596-af55-aa702b6a087c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaWormhole\n\nif state == nil then\n    self.used = true\n    return\nend\n\nlocal contentID = eventArgs.entityContentID\n\nif contentID == 2007519 and eventArgs.a2 == 4 and eventArgs.a3 == 8 then\n    state.wormholeCircleExploded = true\n    if state.phase == 1 then\n        state.phase = 2\n    end\nelseif contentID == 2007520 and eventArgs.a2 == 4 and eventArgs.a3 == 8 then\n    state.wormholeCircleExploded = true\n    if state.phase == 2 then\n        state.phase = 3\n    end\nelseif contentID == 2007521 and eventArgs.a2 == 4 and eventArgs.a3 == 8 then\n    state.active = false\nelseif eventArgs.a2 == 1 and eventArgs.a3 == 2 then\n    state.wormholeEntityIDs = state.wormholeEntityIDs or {}\n    state.wormholeEntityIDs[contentID] = state.wormholeEntityIDs[contentID] or {}\n    state.wormholeEntityIDs[contentID][eventArgs.entityID] = true\n\n    if contentID == 2007519 then\n        state.wormholeCircleExploded = false\n        local wormhole = TensorCore.mGetEntity(eventArgs.entityID)\n        local pos = wormhole and wormhole.pos\n\n        if pos then\n            state.inverted =\n                (pos.x > 100 and pos.z < 100) or\n                (pos.x < 100 and pos.z > 100)\n        end\n    elseif contentID == 2007520 then\n        state.wormholeCircleExploded = false\n        if state.phase ~= 2 then\n            state.phase = 2\n        end\n    elseif contentID == 2007521 then\n        state.wormholeCircleExploded = false\n        if state.phase ~= 3 then\n            state.phase = 3\n        end\n    end\nend\n\nself.used = true\n",
							conditions = 
							{
								
								{
									"eb44428c-c528-016c-b74d-52694ac704fc",
									true,
								},
							},
							name = "Advance position",
							uuid = "f45fa966-a139-dbe5-96a8-43e3713fbc36",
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
							conditionLua = "local contentID = eventArgs.entityContentID\nlocal isWormhole = contentID == 2007519 or contentID == 2007520 or contentID == 2007521\nlocal isActivation = eventArgs.a2 == 1 and eventArgs.a3 == 2\nlocal isFinalClose = (contentID == 2007519 or contentID == 2007520 or contentID == 2007521) and eventArgs.a2 == 4 and eventArgs.a3 == 8\nreturn isWormhole and (isActivation or isFinalClose)",
							dequeueIfLuaFalse = true,
							name = "Wormhole activation",
							uuid = "eb44428c-c528-016c-b74d-52694ac704fc",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				eventType = 19,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Track Wormholes",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 36,
				timerStartOffset = 14,
				uuid = "7a8da92d-2950-58c5-8c72-239f77c9d497",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.teaWormhole = data.teaWormhole or {}\nlocal state = data.teaWormhole\nif state.positions == nil then\n    state.positions = {\n        [1] = {{ x = 86.5, y = 0, z = 86 }, { x = 86.5, y = 0, z = 86 }, { x = 81, y = 0, z = 99 }, { x = 90, y = 0, z = 97 }},\n        [2] = {{ x = 113.5, y = 0, z = 86 }, { x = 113.5, y = 0, z = 86 }, { x = 119, y = 0, z = 99 }, { x = 110, y = 0, z = 103 }},\n        [3] = {{ x = 87.150, y = 0, z = 112.8 }, { x = 81, y = 0, z = 101 }, { x = 81, y = 0, z = 101 }},\n        [4] = {{ x = 113, y = 0, z = 113 }, { x = 113, y = 0, z = 113 }, { x = 119, y = 0, z = 101 }, { x = 119, y = 0, z = 101 }},\n        [5] = {{ x = 84.45, y = 0, z = 89.65 }, { x = 82, y = 0, z = 96 }, { x = 86.5, y = 0, z = 86 }},\n        [6] = {{ x = 115.55, y = 0, z = 89.65 }, { x = 118, y = 0, z = 104 }, { x = 113.5, y = 0, z = 86 }},\n        [7] = {{ x = 83, y = 0, z = 93 }, { x = 81.5, y = 0, z = 100 }, { x = 85, y = 0, z = 93 }, { x = 86.5, y = 0, z = 114 }},\n        [8] = {{ x = 117, y = 0, z = 93 }, { x = 118.5, y = 0, z = 100 }, { x = 115, y = 0, z = 107 }, { x = 113.5, y = 0, z = 114 }}\n    }\n    state.targetPos = { x = 0, y = 0, z = 0 }\nend\n\nif state.positions[3] and state.positions[3][4] ~= nil then\n    local oldPlayer3Positions = state.positions[3]\n    state.positions[3] = {\n        oldPlayer3Positions[1],\n        oldPlayer3Positions[3],\n        oldPlayer3Positions[4]\n    }\nend\n\nif state.positions[5] then\n    state.positions[5][4] = nil\nend\n\nif state.positions[6] then\n    state.positions[6][4] = nil\nend\n\nlocal actualNumber = eventArgs.markerID - 78\nstate.actualNumber = actualNumber\nstate.myNumber = actualNumber\nstate.phase = 0\nstate.active = true\nstate.inverted = false\n-- NAUR cheat sheet: Wormhole is Alexander-relative. The spot table is laid out with Alexander Prime south (as in the NAUR\n-- toolbox); when he's north, the Position Arrow, ray baiter and Enumeration turn 180 degrees. He stands at the arena edge.\nstate.alexNorth = false\nlocal alexFar = 0\nfor _, e in pairs(TensorCore.entityList(\"contentid=9220\") or {}) do\n    if e and e.pos then\n        local dz = e.pos.z - 100\n        if math.abs(dz) > alexFar then alexFar = math.abs(dz); state.alexNorth = dz < 0 end\n    end\nend\nif alexFar < 5 then state.alexNorth = false end\nstate.visibleSequence = 0\nstate.firstAlphaResolvedAt = nil\nstate.firstChargeResolvedAt = nil\nstate.apocalypticRayStarted = false\nstate.superJumpAt = nil\nstate.jumpBaiter = nil\nstate.wormholeEntityIDs = {}\nstate.assignmentSequence = (state.assignmentSequence or 0) + 1\n\nif state.shotcallNumber ~= state.myNumber then\n    NAUR_Shotcall(\"Wormhole \" .. tostring(state.myNumber), not (NAUR_TTS and NAUR_TTS.enabled==false), 5, false)\n    state.shotcallNumber = state.myNumber\nend\n\nself.used = true\n",
							conditions = 
							{
								
								{
									"27404c13-dd28-f525-a9cf-bd2150e41527",
									true,
								},
								
								{
									"6a3f6bd5-4445-7d00-90ff-59d448a6961b",
									true,
								},
							},
							name = "Record assignment",
							uuid = "ece0412c-88b5-c0e6-9037-30100c985e37",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Party",
							conditionType = 10,
							dequeueIfLuaFalse = true,
							name = "Marker on Self",
							partyTargetType = "Event Entity",
							uuid = "27404c13-dd28-f525-a9cf-bd2150e41527",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.markerID >= 79 and eventArgs.markerID <= 86",
							dequeueIfLuaFalse = true,
							name = "Wormhole marker 1-8",
							uuid = "6a3f6bd5-4445-7d00-90ff-59d448a6961b",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				eventType = 4,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Assignment",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 16,
				timerStartOffset = 8,
				uuid = "d3ea92d2-7093-4ccf-9f32-1e3da6dd5ca4",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal state = data.teaWormhole\nlocal number = state.myNumber\nlocal phase = state.phase\nlocal positionIndex = number\nlocal positionPhase = phase\n\nlocal sourceEntity = TensorCore.mGetPlayer()\n\nlocal sourcePos = sourceEntity and sourceEntity.pos\n\nif phase == 1 and (number == 1 or number == 2) then\n    local bruteJustice = nil\n    local bruteJustices = TensorCore.entityList(\"contentid=9216\")\n\n    if bruteJustices then\n        for _, entity in pairs(bruteJustices) do\n            if entity and entity.id and entity.pos and Argus.isEntityVisible(entity.id) then\n                bruteJustice = entity\n                break\n            end\n        end\n    end\n\n    local bjAcross = true\n\n    if sourcePos and bruteJustice and bruteJustice.pos then\n        local sourceX = sourcePos.x - 100\n        local sourceZ = sourcePos.z - 100\n        local bruteJusticeX = bruteJustice.pos.x - 100\n        local bruteJusticeZ = bruteJustice.pos.z - 100\n        bjAcross = (sourceX * bruteJusticeX + sourceZ * bruteJusticeZ) < 0\n    end\n\n    local ownAttackResolvedAt = number == 1\n        and state.firstAlphaResolvedAt\n        or state.firstChargeResolvedAt\n    local ownAttackResolved = ownAttackResolvedAt ~= nil\n        and Now() >= ownAttackResolvedAt\n\n    if number == 1 then\n        if state.wormholeCircleExploded == true then\n            positionPhase = 2\n        else\n            positionPhase = 1\n        end\n    elseif (not bjAcross and ownAttackResolved) or state.apocalypticRayStarted == true then\n        positionPhase = 2\n    end\nend\n\nlocal player3AlphaResolvedAt = state.alphaResolvedAt\n    and state.alphaResolvedAt[3]\n\nif number == 3\n    and (player3AlphaResolvedAt == nil or Now() < player3AlphaResolvedAt) then\n    positionPhase = 0\nend\n\nlocal shouldInvert = state.inverted == true and (\n    (phase == 1 and (number == 5 or number == 6)) or\n    (phase == 2 and (number == 7 or number == 8)) or\n    (phase == 3 and (number == 1 or number == 2))\n)\n\nif shouldInvert then\n    if number % 2 == 0 then\n        positionIndex = number - 1\n    else\n        positionIndex = number + 1\n    end\nend\n\nlocal targetPos = state.targetPos\nlocal targetRadius = 0.75\nlocal isWormholeTarget = false\nlocal hasTarget = true\n\nlocal wormholeContentID = nil\n\nif (number == 5 or number == 6) and phase == 1 then\n    wormholeContentID = 2007519\nelseif (number == 7 or number == 8) and phase == 2 then\n    wormholeContentID = 2007520\nelseif (number == 1 or number == 2) and phase == 3 then\n    wormholeContentID = 2007521\nend\n\nif wormholeContentID ~= nil and sourcePos then\n    local nearestWormhole = nil\n    local nearestDistance2 = nil\n    local nearestOutsideDistance2 = nil\n    local wormholeIDs = state.wormholeEntityIDs\n        and state.wormholeEntityIDs[wormholeContentID]\n\n    if wormholeIDs then\n        for entityID, _ in pairs(wormholeIDs) do\n            local entity = TensorCore.mGetEntity(entityID)\n\n            if entity and entity.pos then\n                local dx = entity.pos.x - sourcePos.x\n                local dz = entity.pos.z - sourcePos.z\n                local distance2 = dx * dx + dz * dz\n                local centerDX = entity.pos.x - 100\n                local centerDZ = entity.pos.z - 100\n                local outsideDistance2 = centerDX * centerDX + centerDZ * centerDZ\n\n                if nearestWormhole == nil\n                    or distance2 < nearestDistance2\n                    or (distance2 == nearestDistance2 and outsideDistance2 > nearestOutsideDistance2) then\n                    nearestWormhole = entity\n                    nearestDistance2 = distance2\n                    nearestOutsideDistance2 = outsideDistance2\n                end\n            end\n        end\n    end\n\n    if nearestWormhole == nil then\n        local wormholes = TensorCore.entityList(\n            \"contentid=\" .. tostring(wormholeContentID)\n        )\n\n        if wormholes then\n            for _, entity in pairs(wormholes) do\n                if entity and entity.pos then\n                    local dx = entity.pos.x - sourcePos.x\n                    local dz = entity.pos.z - sourcePos.z\n                    local distance2 = dx * dx + dz * dz\n                    local outsideDistance2 =\n                        (entity.pos.x - 100) * (entity.pos.x - 100) +\n                        (entity.pos.z - 100) * (entity.pos.z - 100)\n\n                    if nearestWormhole == nil\n                        or distance2 < nearestDistance2\n                        or (distance2 == nearestDistance2 and outsideDistance2 > nearestOutsideDistance2) then\n                        nearestWormhole = entity\n                        nearestDistance2 = distance2\n                        nearestOutsideDistance2 = outsideDistance2\n                    end\n                end\n            end\n        end\n    end\n\n    if nearestWormhole then\n        targetPos.x = nearestWormhole.pos.x\n        targetPos.y = nearestWormhole.pos.y\n        targetPos.z = nearestWormhole.pos.z\n        targetRadius = wormholeContentID == 2007521 and 3 or (wormholeContentID == 2007520 and 6 or 8)\n        isWormholeTarget = true\n    else\n        hasTarget = false\n    end\nelse\n    local positionList = state.positions[positionIndex]\n    local position = positionList and positionList[positionPhase + 1]\n\n    if position then\n        targetPos.x = shouldInvert and (200 - position.x) or position.x\n        targetPos.y = position.y\n        targetPos.z = shouldInvert and (200 - position.z) or position.z\n        -- Alexander north: the whole layout turns 180 degrees.\n        if state.alexNorth then\n            targetPos.x = 200 - targetPos.x\n            targetPos.z = 200 - targetPos.z\n        end\n    else\n        hasTarget = false\n    end\nend\n\n-- [2026-11-13] Removed the 7/8 wall slide (added 2026-11-12): it moved #8 off the guide spot into #2's charge lane\n-- (13:12 pull). 7/8 use the guide (Splatoon) spots exactly.\n\n-- [fix 2026-11-12] NAUR: the Super Jump baiter (3 or 4 - whoever is farther from Brute Justice) waits on the red dot\n-- (~16.6y) and, once jumped, steps toward the wall. Apocalyptic Ray is a 90-degree cone from BJ toward 1/2, so standing\n-- on BJ's landing spot gets you hit. Held until the last ray tick (~5.6s after the jump).\nlocal postJump = false\nif (number == 3 or number == 4) and hasTarget and not isWormholeTarget then\n    local jumpAt = state.superJumpAt\n    if phase <= 1 or (jumpAt and Now() < jumpAt + 5600) then\n        if not state.jumpBaiter then\n            local bj\n            for _, e in pairs(TensorCore.entityList(\"contentid=9216\") or {}) do\n                if e and e.id and e.pos and Argus.isEntityVisible(e.id) then bj = e break end\n            end\n            if bj then\n                local function spot(n)\n                    local p = state.positions[n] and state.positions[n][1]\n                    if not p then return 100, 100 end\n                    if state.alexNorth then return 200 - p.x, 200 - p.z end\n                    return p.x, p.z\n                end\n                local x3, z3 = spot(3)\n                local x4, z4 = spot(4)\n                local d3 = (x3 - bj.pos.x) ^ 2 + (z3 - bj.pos.z) ^ 2\n                local d4 = (x4 - bj.pos.x) ^ 2 + (z4 - bj.pos.z) ^ 2\n                state.jumpBaiter = d3 > d4 and 3 or 4\n            end\n        end\n        if state.jumpBaiter == number then\n            if not jumpAt then\n                local r = math.sqrt((targetPos.x - 100) ^ 2 + (targetPos.z - 100) ^ 2)\n                if r > 1 then\n                    targetPos.x = 100 + (targetPos.x - 100) * 16.6 / r\n                    targetPos.z = 100 + (targetPos.z - 100) * 16.6 / r\n                end\n            else\n                postJump = true\n                local bjNow\n                for _, e in pairs(TensorCore.entityList(\"contentid=9216\") or {}) do\n                    if e and e.id and e.pos and Argus.isEntityVisible(e.id) then bjNow = e break end\n                end\n                if bjNow then\n                    local r = math.sqrt((bjNow.pos.x - 100) ^ 2 + (bjNow.pos.z - 100) ^ 2)\n                    if r > 1 then\n                        local nr = math.min(19.3, r + 2.5)\n                        targetPos.x = 100 + (bjNow.pos.x - 100) * nr / r\n                        targetPos.z = 100 + (bjNow.pos.z - 100) * nr / r\n                    end\n                end\n            end\n        end\n    end\nend\n\n-- [2026-11-16] User: \"I cleaved the party from Cruise Chaser\". CC lands next to #3 when it appears (~1.1s before\n-- Alpha Sword #3) and cleaves toward wherever #3 stands. 09:01 pull: #3 walked after CC landed -> cone swung into the\n-- west group. Once CC is next to #3, freeze the spot where #3 stands and say STAY until the cleave resolves.\nlocal ccFreeze = false\nif number == 3 and hasTarget and not isWormholeTarget and state.superJumpAt\n    and (player3AlphaResolvedAt == nil or Now() < player3AlphaResolvedAt) then\n    local meF = TensorCore.mGetPlayer()\n    if meF and meF.pos then\n        for _, e in pairs(TensorCore.entityList(\"contentid=9218\") or {}) do\n            if e and e.id and e.pos and Argus.isEntityVisible(e.id)\n                and (e.pos.x - meF.pos.x) ^ 2 + (e.pos.z - meF.pos.z) ^ 2 < 64 then\n                ccFreeze = true\n                break\n            end\n        end\n        if ccFreeze then\n            local fz = state.ccFreeze\n            if not fz or fz.jumpAt ~= state.superJumpAt then\n                fz = { jumpAt = state.superJumpAt, x = meF.pos.x, y = meF.pos.y, z = meF.pos.z }\n                state.ccFreeze = fz\n                AnyoneCore.addTimedWorldTextOnEnt(1600, \"STAY - CC cleave\", meF.id, 0xFF0000FF, true, 1.6, 2.6)\n            end\n            targetPos.x, targetPos.y, targetPos.z = fz.x, fz.y, fz.z\n            postJump = false\n        end\n    end\nend\n\n-- [fix 2026-11-12b] Dodge Cruise Chaser's live attacks that are NOT aimed at you: Alpha Sword (90-degree cone, r 25,\n-- from CC toward the odd number) and Super Blassty Charge (50x10 rect from the same CC spot to the even number).\n-- If the arrow target is inside one, it moves to the nearest candidate that is outside every live shape, preferring\n-- spots >= 9.5y from the puddles that pop next (never soak by dodging). Candidates: sideways out of the dash band, a step\n-- back behind CC, and either edge of the cone. An odd number dodges the follow-up dash once their own slash resolved.\nif not state.ccDodge then\n    state.ccDodge = function(st, tp, meID)\n        local d = st.ccDanger\n        if not d or not tp then return false end\n        local t = Now()\n        local cc = d.cc and TensorCore.mGetEntity(d.cc)\n        if not cc or not cc.pos then return false end\n        local C = cc.pos\n        local rect, cone\n        if d.chargeTarget and d.chargeTarget ~= meID and t < (d.chargeUntil or 0)\n            and not (d.alphaTarget == meID and t < (d.alphaUntil or 0)) then\n            local e = TensorCore.mGetEntity(d.chargeTarget)\n            if e and e.pos then\n                local ux, uz = e.pos.x - C.x, e.pos.z - C.z\n                local L = math.sqrt(ux * ux + uz * uz)\n                if L > 0.5 then rect = { ux = ux / L, uz = uz / L } end\n            end\n        end\n        if d.alphaTarget and d.alphaTarget ~= meID and t < (d.alphaUntil or 0) then\n            local e = TensorCore.mGetEntity(d.alphaTarget)\n            if e and e.pos then cone = { axis = math.atan2(e.pos.x - C.x, e.pos.z - C.z) } end\n        end\n        if not rect and not cone then return false end\n        local function inRect(x, z)\n            if not rect then return false end\n            local px, pz = x - C.x, z - C.z\n            local al, lat = px * rect.ux + pz * rect.uz, px * rect.uz - pz * rect.ux\n            -- [2026-11-13] 7 y, not 5.5: the 12:45 pull charge hit the user (#7) 5.6 y off its centre line.\n            return al >= -1 and al <= 50 and math.abs(lat) <= 7\n        end\n        local function inCone(x, z)\n            if not cone then return false end\n            local px, pz = x - C.x, z - C.z\n            local r = math.sqrt(px * px + pz * pz)\n            if r < 0.1 or r > 26 then return false end\n            local diff = (math.atan2(px, pz) - cone.axis + math.pi) % (2 * math.pi) - math.pi\n            return math.abs(diff) <= math.pi / 4 + 0.05\n        end\n        if not inRect(tp.x, tp.z) and not inCone(tp.x, tp.z) then return false end\n        local function clampR(x, z)\n            local r = math.sqrt((x - 100) ^ 2 + (z - 100) ^ 2)\n            if r > 19.3 then x = 100 + (x - 100) * 19.3 / r; z = 100 + (z - 100) * 19.3 / r end\n            return x, z\n        end\n        local setID = (st.phase == 2 and 2007520) or (st.phase == 3 and 2007521) or 2007519\n        local function puddleGap(x, z)\n            local best = 99\n            for id in pairs((st.wormholeEntityIDs and st.wormholeEntityIDs[setID]) or {}) do\n                local p = TensorCore.mGetEntity(id)\n                if p and p.pos then\n                    local dd = math.sqrt((x - p.pos.x) ^ 2 + (z - p.pos.z) ^ 2)\n                    if dd < best then best = dd end\n                end\n            end\n            return best\n        end\n        local cands = {}\n        local function add(x, z) x, z = clampR(x, z); cands[#cands + 1] = { x = x, z = z } end\n        if rect then\n            local px, pz = tp.x - C.x, tp.z - C.z\n            local al = px * rect.ux + pz * rect.uz\n            -- [2026-11-13] Only step sideways to the side of the band the player is already on (never cross the\n            -- dash lane, no \"step back behind CC\": that route ran #8 down #2's charge in the 13:12 pull).\n            local me = TensorCore.mGetPlayer()\n            local myLat = me and me.pos and ((me.pos.x - C.x) * rect.uz - (me.pos.z - C.z) * rect.ux) or 0\n            local sides = (myLat > 0.5 and { 1 }) or (myLat < -0.5 and { -1 }) or { 1, -1 }\n            for _, s in ipairs(sides) do\n                for _, off in ipairs({ 8.5, 10.5 }) do\n                    add(C.x + rect.ux * al + rect.uz * s * off, C.z + rect.uz * al - rect.ux * s * off)\n                end\n            end\n        end\n        if cone then\n            local px, pz = tp.x - C.x, tp.z - C.z\n            local r = math.max(3, math.sqrt(px * px + pz * pz))\n            for _, s in ipairs({ 1, -1 }) do\n                local na = cone.axis + s * (math.pi / 4 + math.rad(12))\n                add(C.x + r * math.sin(na), C.z + r * math.cos(na))\n            end\n        end\n        local best\n        for _, c in ipairs(cands) do\n            if not inRect(c.x, c.z) and not inCone(c.x, c.z) then\n                local gap = puddleGap(c.x, c.z)\n                local move = math.sqrt((c.x - tp.x) ^ 2 + (c.z - tp.z) ^ 2)\n                local score = move + (gap < 9.5 and (100 + (9.5 - gap) * 10) or 0)\n                if not best or score < best.score then best = { x = c.x, z = c.z, score = score } end\n            end\n        end\n        if not best then return false end\n        tp.x, tp.z = best.x, best.z\n        return true\n    end\nend\ndo\n    local meP = TensorCore.mGetPlayer()\n    if hasTarget and meP and meP.id and not ccFreeze then\n        state.ccDodge(state, targetPos, meP.id)\n        local d = state.ccDanger\n        if d and not d.called and meP.pos then\n            local here = { x = meP.pos.x, z = meP.pos.z }\n            if state.ccDodge(state, here, meP.id) then\n                d.called = true\n                NAUR_Shotcall(\"Move out of Cruise Chaser\", not (NAUR_TTS and NAUR_TTS.enabled == false), 2, false)\n            end\n        end\n    end\nend\n\n-- The existing personal solver chooses this player's actual puddle.\nlocal soak = data.tea_lpdu_wormCalls\nif isWormholeTarget and phase == 3 and (number == 1 or number == 2)\n    and soak and not soak.ownSoakDone and not soak.finalSoakTimer then\n    local remainingMs = math.floor((664 - TensorReactions_CurrentTimer) * 1000)\n    if remainingMs > 0 then\n        soak.finalSoakTimer = AnyoneCore.addWorldTextCountdown(\n            remainingMs, {x = targetPos.x, y = targetPos.y + 0.5, z = targetPos.z},\n            0xFFFFFFFF, true, 1.35\n        )\n    end\nend\n\nif sourcePos and hasTarget then\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n    local arrowSuppressed = false\n\n    if isWormholeTarget then\n        local dx = sourcePos.x - targetPos.x\n        local dz = sourcePos.z - targetPos.z\n        arrowSuppressed = (dx * dx + dz * dz) <= (targetRadius * targetRadius)\n    end\n\n    -- [2026-11-16] User: \"couldn't see where to go after the Jump bait\". The post-jump spot is only ~2.5y past Brute\n    -- Justice, so the arrow (needs > ~3y) vanished and the small ring hid under BJ. Short arrow + big spot + countdown now.\n    if postJump and totalDistance > 0.6 then\n        tipLength = math.min(tipLength, totalDistance * 0.5)\n        tipWidth = math.min(tipWidth, 1.2)\n        baseLength = math.max(0.4, totalDistance - tipLength)\n    end\n    if (baseLength > 1 or (postJump and totalDistance > 0.6)) and not arrowSuppressed then\n        local arrowChannel = Argus2.getNextUnusedChannel(true)\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2,\n            arrowChannel,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    if isWormholeTarget then\n        if state.wormholeCircleExploded ~= true then\n        local occlusionChannel = 0\n        local safeCircleY = 0\n        local safeCircleFlags =\n            Argus2.RenderFlags.FLAG_OCCLUSION_BASE |\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n\n        local safeDrawer = TensorCore.getCachedDrawer(\n            nil,\n            nil,\n            softc(0xFF00FF00),\n            0xFFFFFFFF,\n            2,\n            occlusionChannel,\n            safeCircleFlags\n        )\n\n        safeDrawer:addCircle(\n            targetPos.x,\n            safeCircleY,\n            targetPos.z,\n            targetRadius,\n            false,\n            safeCircleFlags\n        )\n\n        end\n    else\n        local positionCircleChannel = Argus2.getNextUnusedChannel(true)\n        local spotDrawer = TensorCore.getCachedDrawer(\n            nil,\n            nil,\n            softc(0xFF00FF00),\n            0xFFFFFFFF,\n            2,\n            positionCircleChannel,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n\n        spotDrawer:addCircle(\n            targetPos.x,\n            targetPos.y,\n            targetPos.z,\n            postJump and 1.6 or targetRadius,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n        if postJump then\n            Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 1.6, 32, 0x6000FF00, nil, 0, 0, 0, 0, false,\n                Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n            local left = (state.superJumpAt or 0) + 5600 - Now()\n            if state.jumpLabelFor ~= state.superJumpAt and left > 300 then\n                state.jumpLabelFor = state.superJumpAt\n                AnyoneCore.addWorldTextCountdown(math.floor(left),\n                    { x = targetPos.x, y = targetPos.y + 1.5, z = targetPos.z }, 0xFF00FF00, true, 1.4)\n            end\n        end\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"261adcde-bc51-2896-b459-15ced5f97435",
									true,
								},
							},
							name = "Draw Wormhole arrow",
							uuid = "182778a7-93c3-b6df-ba2a-aaa97105ff22",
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
							conditionLua = "local state = data.teaWormhole\nreturn state ~= nil\n    and state.active == true\n    and state.myNumber ~= nil\n    and state.positions ~= nil\n    and state.phase ~= nil\n    and state.phase >= 0\n    and state.phase <= 3",
							name = "Wormhole position ready",
							uuid = "261adcde-bc51-2896-b459-15ced5f97435",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				eventType = 12,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Position Arrow",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 36,
				timerStartOffset = 8,
				uuid = "787749b9-0fab-f8ae-a394-dfce5080bf65",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaWormhole\n\nif state and state.active and state.phase ~= 1 then\n    state.phase = 1\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"6d252364-4b90-21ea-bef0-fa2ebb3f3d7b",
									true,
								},
							},
							name = "Advance after chakrams",
							uuid = "cc5b9064-3fa8-99cf-ab9f-4a2498d10064",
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
							eventSpellID = 18517,
							name = "Eye of the Chakram",
							uuid = "6d252364-4b90-21ea-bef0-fa2ebb3f3d7b",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				eventType = 2,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Chakram Handoff",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 22,
				timerStartOffset = 19,
				uuid = "de9e0ee3-fc31-e64c-b1d9-da16816b0a16",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local markerID = eventArgs.markerID\n\nif markerID < 79 or markerID > 86 then\n    self.used = true\n    return\nend\n\ndata.teaWormhole = data.teaWormhole or {}\nlocal state = data.teaWormhole\nstate.players = state.players or {}\nstate.players[markerID - 78] = eventArgs.entityID\nstate.active = true\n\nself.used = true",
							name = "Record Wormhole marker assignment",
							uuid = "941fa93c-6da2-721e-805f-5437ba6d2f9a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Wormhole Formation",
				eventType = 4,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Record all limit cut assignments",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 16,
				timerStartOffset = 8,
				uuid = "fab16fc9-d66e-1277-98c9-29d1dab7f53f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Limit Cut numbers at every player's feet (Splatoon \"P2 Transition LC Numbers\"). Markers 79-86 are numbers 1-8.\nlocal n = (eventArgs.markerID or 0) - 78\nif n < 1 or n > 8 or not eventArgs.entityID then self.used = true return end\n-- Only your own number (the user's choice, 2026-11-12).\nlocal me = TensorCore.mGetPlayer()\nif not me or eventArgs.entityID ~= me.id then self.used = true return end\nlocal ms = math.floor(math.max(1, 666.0 - TensorReactions_CurrentTimer) * 1000)\nAnyoneCore.addTimedWorldTextOnEnt(ms, tostring(n), eventArgs.entityID, 0xFFFFFFFF, true, 1.6, 0.3)\nself.used = true\n",
							endIfUsed = true,
							name = "[Wormhole] Limit Cut Numbers on Players",
							uuid = "ae9d89ba-141b-cada-8d07-8a7c59a2fc33",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Wormhole Formation",
				eventType = 4,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Limit Cut Numbers on Players",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 16,
				timerStartOffset = 8,
				uuid = "6cb2b9b7-3b51-8b88-a57e-4e7f4ed4bd9a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "da25194b-c43e-1bee-9ded-5bbef576e35d",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "7521078a-0715-7936-b1d2-538a1a0ad8ec",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal w=data.teaWormhole\nlocal p=TensorCore.mGetPlayer()\nif not w or not w.myNumber or not p then self.used=true;return end\nlocal s=data.tea_lpdu_wormCalls\nif not s or s.assignment~=w.assignmentSequence then\n s={assignment=w.assignmentSequence,soakStage=0};data.tea_lpdu_wormCalls=s\nend\nlocal spell=eventArgs.spellID\nlocal number=w.myNumber\nif spell==18506 then\n -- [fix 2026-11-12] NAUR: the Super Jump baiter steps toward the wall once jumped (see [Wormhole] Position Arrow).\n if not w.superJumpAt then\n  w.superJumpAt=Now()\n  if w.jumpBaiter==number then NAUR_Shotcall(\"Jumped. Step to the wall\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n end\n if not s.rayHolder and eventArgs.castPosX and eventArgs.castPosX>75 and eventArgs.castPosX<125 and math.abs(eventArgs.castPosX-100)>5 then\n  -- Alexander-relative: with Alexander north the jump on 3 lands east, so read it in his frame.\n s.rayHolder=((eventArgs.castPosX<100)~=(w.alexNorth==true)) and 2 or 1\n  if number==s.rayHolder then NAUR_Shotcall(\"Hold. Bait ray\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n end\nelseif spell==18507 then\n if number==s.rayHolder and not s.rayDone then\n  s.rayDone=true;NAUR_Shotcall(\"Ray baited. Move\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n end\nelseif spell==18517 then\n if s.soakStage==0 then\n  s.soakStage=1\n  if number==5 or number==6 then NAUR_Shotcall(\"Soak your puddle\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n  -- [fix 2026-11-12] 7/8 standing in a first-set puddle must leave it before 5/6 soak.\n  if number==7 or number==8 then\n   local inside=false\n   for id in pairs((w.wormholeEntityIDs and w.wormholeEntityIDs[2007519]) or {}) do\n    local e=TensorCore.mGetEntity(id)\n    if e and e.pos and p.pos and TensorCore.getDistance2d(p.pos,e.pos)<10 then inside=true end\n   end\n   if inside then NAUR_Shotcall(\"Out of the puddle. Wait at the wall\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\n  end\n end\nelse\n local stage=spell==18537 and 1 or (spell==18536 and 2 or 3)\n local expected=(stage==1 and (number==5 or number==6)) or (stage==2 and (number==7 or number==8)) or (stage==3 and (number==1 or number==2))\n if expected and not s.ownSoakDone then\n  for _,id in pairs(eventArgs.hitTargets or {}) do\n   if id==p.id then\n    if s.finalSoakTimer then\n     AnyoneCore.removeTimedWorldText(s.finalSoakTimer)\n     s.finalSoakTimer = nil\n    end\n    s.ownSoakDone=true;NAUR_Shotcall(\"Leave puddle\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false);break\n   end\n  end\n end\n if s.soakStage<=stage then\n  s.soakStage=stage+1\n  if not s.ownSoakDone and ((stage==1 and (number==7 or number==8)) or (stage==2 and (number==1 or number==2))) then\n   NAUR_Shotcall(\"Soak your puddle\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"0d904e55-3ed6-4b47-b278-2f44933356d0",
									true,
								},
							},
							name = "Wormhole - Personal soaks and Ray bait",
							uuid = "0651f485-1508-c4f8-b1c0-227328f4fa3f",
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
							conditionLua = "return eventArgs.spellID==18517 or eventArgs.spellID==18506 or eventArgs.spellID==18507 or eventArgs.spellID==18537 or eventArgs.spellID==18536 or eventArgs.spellID==18535",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "0d904e55-3ed6-4b47-b278-2f44933356d0",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 629.3,
				name = "Wormhole - Personal soaks and Ray bait",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 37,
				timerStartOffset = 18,
				uuid = "018f8cc3-17b5-24da-b0e8-d0ad4b94fc6d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- [Wormhole] Finish arrow: after the last puddle pops (Position Arrow stops), 7 keeps its slash spot and 8 its dash\n-- spot until 8's dash (~665.3); everyone else - and then 7/8 - goes to the centre for heals and the Incinerating Heat\n-- stack (NAUR toolbox step 15). CC's live slash/dash is still dodged (state.ccDodge from the Position Arrow).\nlocal state = data.teaWormhole\nif not state or state.active ~= false or not state.myNumber then self.used = true return end\nlocal now = TensorReactions_CurrentTimer or 0\nif now > 670.5 then self.used = true return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos then return end\nlocal n = state.myNumber\nlocal target\nif (n == 7 or n == 8) and now < 665.4 then\n    local pos = state.positions and state.positions[n] and state.positions[n][4]\n    if pos then\n        target = { x = pos.x, z = pos.z }\n        if state.alexNorth then target.x, target.z = 200 - target.x, 200 - target.z end\n    end\nend\ntarget = target or { x = 100, z = 100 }\nif state.ccDodge then state.ccDodge(state, target, p.id) end\ntarget.y = p.pos.y\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist > 0.8 then\n    local scale = math.min(1, dist / 15)\n    local tip = math.min(math.max(2, 3 * scale), dist * 0.45)\n    local base = dist - tip\n    if base > 0.05 then\n        naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(p.pos.x, p.pos.y, p.pos.z,\n            TensorCore.getHeadingToTarget(p.pos, target), base, math.max(0.3, scale), tip, math.max(0.8, 3 * scale), false, flags)\n    end\nend\nTensorCore.getCachedDrawer(nil, nil, 0xFF00FF00, 0xFFFFFFFF, 2):addCircle(target.x, target.y, target.z, 0.75, false, flags)\nself.used = true\n",
							name = "Arrow to final spot",
							uuid = "7253efb8-9f71-ff83-b23a-36261501e520",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 629.3,
				name = "[Wormhole] Finish arrow (7/8 then centre)",
				timeRange = true,
				timelineIndex = 119,
				timerEndOffset = 41.5,
				timerStartOffset = 34,
				uuid = "fe8b52e6-f4af-f85e-a6c8-fae17f0c8d34",
				version = 2,
			},
		},
	},
	[120] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "33a597ff-39de-fb73-b68f-cd295585a98f",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable 20s",
				uuid = "26cc01aa-bf74-8139-b207-935902f22c8f",
				version = 2,
			},
			inheritedObjectUUID = "6634e06b-b28c-e063-b110-c4fe1e5cd56e",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable 15s",
				uuid = "ac249f99-82b1-911c-9148-23e4e8c01153",
				version = 2,
			},
			inheritedObjectUUID = "ca7a884a-7048-4ee6-9153-baa6e5208c31",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "b48325c8-34ba-c969-a0f1-32cc64696de8",
				version = 2,
			},
			inheritedObjectUUID = "1f4161bf-1556-0a50-a1f2-edb98cbb20e9",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[122] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "a7651981-d11a-4275-7ff8-ef07807188d1",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[125] = 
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
							actionLua = "local bruteJustice = nil\nlocal bruteJustices = TensorCore.entityList(\"contentid=9216\")\n\nif bruteJustices then\n    for _, entity in pairs(bruteJustices) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity.id) then\n            bruteJustice = entity\n            break\n        end\n    end\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal furthestPlayer = nil\nlocal furthestDistance = -math.huge\n\nif bruteJustice and party then\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            local distance = TensorCore.getDistance3d(bruteJustice.pos, player.pos)\n            if distance > furthestDistance then\n                furthestDistance = distance\n                furthestPlayer = player\n            end\n        end\n    end\nend\n\nlocal drawer = TensorCore.getMoogleDrawer()\n\n-- Only when you are the Super Jump bait (the user's choice, 2026-11-12).\nlocal me = TensorCore.mGetPlayer()\nif furthestPlayer and me and furthestPlayer.id ~= me.id then furthestPlayer = nil end\nif furthestPlayer and drawer then\n    drawer:addCircle(\n        furthestPlayer.pos.x,\n        furthestPlayer.pos.y,\n        furthestPlayer.pos.z,\n        10,\n        false\n    )\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 10y Super Jump bait circle",
							uuid = "0d77aef5-1939-8c64-b370-d1dde9fdb408",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 650.9,
				name = "[Draw] Super Jump bait circle",
				timeRange = true,
				timelineIndex = 125,
				timerStartOffset = -3,
				uuid = "7ba83540-af81-9703-98f9-a9eb879e2cb2",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "4d167c7d-a061-7e39-7ab2-2ce36ba5038d",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Wormhole Formation",
				uuid = "492331e6-82f4-5a35-9032-d38a19c4cdc9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaWormhole\nif not state or not state.players then\n  self.used = true\n  return\nend\n\nstate.visibleSequence = (state.visibleSequence or 0) + 1\nif state.visibleSequence == 1 then\n  local firstPairStart = Now()\n  state.firstAlphaResolvedAt = firstPairStart + 1200\n  state.firstChargeResolvedAt = firstPairStart + 2700\n  state.alphaResolvedAt = {}\nend\n\nlocal alphaNumber = state.visibleSequence * 2 - 1\nstate.alphaResolvedAt = state.alphaResolvedAt or {}\nstate.alphaResolvedAt[alphaNumber] = Now() + 1200\nlocal chargeNumber = alphaNumber + 1\nlocal assignmentPlayers = state.players\nlocal player = TensorCore.mGetPlayer()\n\nlocal alphaTargetID = assignmentPlayers[alphaNumber]\nlocal chargeTargetID = assignmentPlayers[chargeNumber]\n-- [fix 2026-11-12b] Remember this CC appearance for everyone's dodge arrow ([Wormhole] Position Arrow).\nstate.ccDanger = { cc = eventArgs.entityID, alphaTarget = alphaTargetID, alphaUntil = Now() + 1200,\n  chargeTarget = chargeTargetID, chargeUntil = Now() + 2700 }\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal occlusionFlags =\n  Argus2.RenderFlags.FLAG_OCCLUDE |\n  Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal occlusionDrawer = TensorCore.getMoogleDrawer(0, occlusionFlags)\n\n\nif drawer and player and alphaTargetID == player.id then\n  drawer:addTimedConeOnEnt(1200, eventArgs.entityID, 25, math.pi / 2, alphaTargetID, 0, false, false)\n\n  if occlusionDrawer and alphaTargetID then\n    occlusionDrawer:addTimedConeOnEnt(\n      1200,\n      eventArgs.entityID,\n      25,\n      math.pi / 2,\n      alphaTargetID,\n      0,\n      false,\n      false,\n      0,\n      false,\n      occlusionFlags\n    )\n  end\nend\n\nif drawer and player and chargeTargetID == player.id then\n  drawer:addTimedRectOnEnt(2700, eventArgs.entityID, 50, 10, chargeTargetID, 0, true, false, false)\n\n  if occlusionDrawer and chargeTargetID then\n    occlusionDrawer:addTimedRectOnEnt(\n      2700,\n      eventArgs.entityID,\n      50,\n      10,\n      chargeTargetID,\n      0,\n      true,\n      false,\n      false,\n      0,\n      false,\n      occlusionFlags\n    )\n  end\nend\n\n\n-- [faint lanes 2026-11-12] Everyone else's slash cone and dash lane, drawn faint orange for the whole party,\n-- so the odd number who just took their slash sees the next dash lane and steps out of it.\nlocal faint = TensorCore.getCachedDrawer(0x200066FF, nil, 0x580066FF, 0xC00066FF, 1.5)\nif faint and player then\n  if alphaTargetID and alphaTargetID ~= player.id then\n    faint:addTimedConeOnEnt(1200, eventArgs.entityID, 25, math.pi / 2, alphaTargetID, 0, false, true)\n  end\n  if chargeTargetID and chargeTargetID ~= player.id then\n    faint:addTimedRectOnEnt(2700, eventArgs.entityID, 50, 10, chargeTargetID, 0, true, false, true)\n  end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"1f9e3096-93e8-24a7-bfa8-31fb79e8e327",
									true,
								},
								
								{
									"d0dc5f44-abbe-fe04-b19a-30c2ae211787",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw Alpha Sword then Super Blassty Charge",
							uuid = "12b28cb8-4b62-920a-bb7c-9b8404322664",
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
							eventArgOptionType = 2,
							eventEntityContentID = 9218,
							name = "Cruise Chaser",
							uuid = "1f9e3096-93e8-24a7-bfa8-31fb79e8e327",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 3,
							name = "Became visible",
							uuid = "d0dc5f44-abbe-fe04-b19a-30c2ae211787",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				eventType = 22,
				loop = true,
				mechanicTime = 650.9,
				name = "[Wormhole] Alpha Sword + Super Blassty Charge",
				timeRange = true,
				timelineIndex = 126,
				timerEndOffset = 14,
				timerStartOffset = -2,
				uuid = "0691acfb-b843-c5d0-acd3-d3ec3a65d348",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\nlocal acr = TensorCore.API.TensorACR\n\nif player and player.pos and acr then\n  local arenaCenter = {\n    x = 100,\n    y = player.pos.y,\n    z = 100\n  }\n  local heading = TensorCore.getHeadingToTarget(arenaCenter, player.pos)\n  acr.setLockFaceHeading(heading)\n  acr.toggleLockFace(true)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"86e19d2e-0d3b-72f4-82c2-ee6022f32760",
									true,
								},
							},
							endIfUsed = true,
							name = "Lock Face Radially Outward",
							uuid = "156fecfc-98aa-2e6a-83fb-6840d6a0eb45",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[1] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 1",
							uuid = "86e19d2e-0d3b-72f4-82c2-ee6022f32760",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				loop = true,
				mechanicTime = 650.9,
				name = "[Wormhole] Lock Face #1 Alpha Sword",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 126,
				timerEndOffset = -0.3,
				timerStartOffset = -3.5,
				uuid = "fc5e423f-4923-58b8-8d46-90fe85d00c1b",
				version = 2,
			},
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
									"6807f12f-3812-e18a-8703-243a23791070",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "9125eddc-e5a9-65c5-9ef1-13316a1740d1",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[1] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 1",
							uuid = "6807f12f-3812-e18a-8703-243a23791070",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 650.9,
				name = "[Wormhole] Arm's Length #1 Alpha Sword",
				timeRange = true,
				timelineIndex = 126,
				timerStartOffset = -3,
				uuid = "03eb6b4b-816b-3aeb-a29d-9f79a883e0cb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local acr = TensorCore.API.TensorACR\nif acr then\n  acr.toggleLockFace(false)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"9644ecb6-ec92-3ff7-8d96-4938aedbb632",
									true,
								},
								
								{
									"3e8c533c-4519-35e4-abfb-3184f164bcb7",
									true,
								},
							},
							endIfUsed = true,
							name = "Unlock Face",
							uuid = "99a4b53c-45e3-a7f6-82b0-d9ae3edf3342",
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
							eventArgOptionType = 2,
							eventEntityContentID = 9218,
							name = "Cruise Chaser",
							uuid = "9644ecb6-ec92-3ff7-8d96-4938aedbb632",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventArgType = 2,
							eventSpellID = 18484,
							name = "Alpha Sword",
							uuid = "3e8c533c-4519-35e4-abfb-3184f164bcb7",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				eventType = 2,
				loop = true,
				mechanicTime = 650.9,
				name = "[Wormhole] Unlock Face on Alpha Sword",
				timeRange = true,
				timelineIndex = 126,
				timerEndOffset = 14,
				timerStartOffset = -2,
				uuid = "3b88f3d2-2fae-a843-a3f7-df9d554b5c64",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "c86ac4f1-47eb-2457-92c8-b80ca26b1a61",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [2026-11-12] User: \"add the callout MOVE when Cruise Chaser right after it hit me\" (P3 Wormhole Limit Cut).\n-- Odd numbers: get out before CC dashes your even partner from the same spot. Even numbers: move on after the dash.\ndata.teaWhMoveDone = true\nlocal p = TensorCore.mGetPlayer()\nif p and p.hp and (p.hp.current or 0) > 0 then\n    NAUR_Shotcall(\"MOVE\", not (NAUR_TTS and NAUR_TTS.enabled == false), 2, true)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"0ee9950f-7e06-4a1e-b079-cce416929508",
									true,
								},
							},
							name = "Shotcall MOVE",
							uuid = "443ce13f-4566-b582-83cc-b8b2927cd038",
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
							conditionLua = "-- Cruise Chaser's Wormhole hits: Alpha Sword 18484 (odd numbers), Super Blassty Charge 18883 (even numbers).\n-- [2026-11-13] Only CC's attack on your own number, once per pull. The cast lists only CC itself as its target\n-- (never the player hit), so use the order: CC's Nth Wormhole attack is aimed at Limit Cut number N\n-- (numbers from \"[Wormhole] Record all limit cut assignments\": data.teaWormhole.players[n] = entity ID).\nif data.teaWhMoveDone then return false end\nlocal id = eventArgs.spellID\nif id ~= 18484 and id ~= 18883 then return false end\nlocal cid = eventArgs.entityContentID\nif cid == nil then\n    local e = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\n    cid = e and e.contentid\nend\nif cid ~= 9218 then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.id then return false end\nlocal w = data.teaWormhole or {}\ndata.teaWormhole = w\nlocal now = TensorReactions_CurrentTimer or 0\n-- one count per attack (attacks are >= 1.4 s apart; the same event may be checked more than once)\nif not w.ccAt or now - w.ccAt > 0.8 then w.ccCount = (w.ccCount or 0) + 1; w.ccAt = now end\nif w.players and w.players[w.ccCount] == p.id then return true end\nif eventArgs.targetID == p.id then return true end\nfor _, t in ipairs(eventArgs.hitTargets or {}) do\n    if t == p.id then return true end\nend\nreturn false",
							dequeueIfLuaFalse = true,
							name = "Cruise Chaser hit me",
							uuid = "0ee9950f-7e06-4a1e-b079-cce416929508",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 650.9,
				name = "[Wormhole] MOVE after Cruise Chaser hits you",
				timeRange = true,
				timelineIndex = 126,
				timerEndOffset = 16,
				timerStartOffset = -2,
				uuid = "ffcedbf6-7d3f-1983-a2bc-9461a6c3c72d",
				version = 2,
			},
		},
	},
	[127] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Wormhole Formation",
				uuid = "da3bd37c-7872-40e8-88d8-b531cc4be31f",
			},
			objectType = "folder",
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
									"7f3f64b5-e812-ddca-9d97-9fe2035cb1b4",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "f2c6a691-4084-509b-b2a0-33a0b9c8b647",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[2] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 2",
							uuid = "7f3f64b5-e812-ddca-9d97-9fe2035cb1b4",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 652.4,
				name = "[Wormhole] Arm's Length #2 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 127,
				timerStartOffset = -3,
				uuid = "ca4c69ca-896a-db7b-a3ea-c89da19ad5d4",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "4dd00d67-d350-c18b-c2cf-c921cb11ccb7",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local bruteJustice = nil\nlocal bruteJustices = TensorCore.entityList(\"contentid=9216\")\n\nif bruteJustices then\n    for _, entity in pairs(bruteJustices) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity.id) then\n            bruteJustice = entity\n            break\n        end\n    end\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal furthestPlayer = nil\nlocal furthestDistance = -math.huge\n\nif bruteJustice and party then\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            local distance = TensorCore.getDistance3d(bruteJustice.pos, player.pos)\n            if distance > furthestDistance then\n                furthestDistance = distance\n                furthestPlayer = player\n            end\n        end\n    end\nend\n\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal occlusionFlags =\n    Argus2.RenderFlags.FLAG_OCCLUDE |\n    Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal occlusionDrawer = TensorCore.getMoogleDrawer(0, occlusionFlags)\n\n\nif bruteJustice and furthestPlayer and drawer then\n    local heading = TensorCore.getHeadingToTarget(bruteJustice.pos, furthestPlayer.pos)\n    drawer:addCone(\n        bruteJustice.pos.x,\n        bruteJustice.pos.y,\n        bruteJustice.pos.z,\n        25,\n        math.pi / 2,\n        heading,\n        false\n    )\n\n    if occlusionDrawer then\n        occlusionDrawer:addCone(\n            bruteJustice.pos.x,\n            bruteJustice.pos.y,\n            bruteJustice.pos.z,\n            25,\n            math.pi / 2,\n            heading,\n            false,\n            occlusionFlags\n        )\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw 25y Apocalyptic Ray bait cone",
							uuid = "9362bf2e-f26f-17cb-ac54-60c023e178f5",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 653.3,
				name = "[Draw] Apocalyptic Ray bait preview",
				timeRange = true,
				timelineIndex = 128,
				timerStartOffset = -1.6000000238419,
				uuid = "7bdfc857-2b00-df64-b579-21e3fb330391",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaWormhole\nif state then\n    state.apocalypticRayStarted = true\nend\n\nlocal bruteJustice = nil\nlocal bruteJustices = TensorCore.entityList(\"contentid=9216\")\n\nif bruteJustices then\n    for _, entity in pairs(bruteJustices) do\n        if entity and entity.id and entity.pos and Argus.isEntityVisible(entity.id) then\n            bruteJustice = entity\n            break\n        end\n    end\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal furthestPlayer = nil\nlocal furthestDistance = -math.huge\n\nif bruteJustice and party then\n    for _, player in pairs(party) do\n        if player and player.id and player.pos then\n            local distance = TensorCore.getDistance3d(bruteJustice.pos, player.pos)\n            if distance > furthestDistance then\n                furthestDistance = distance\n                furthestPlayer = player\n            end\n        end\n    end\nend\n\nlocal drawer = TensorCore.getMoogleDrawer()\nlocal occlusionFlags =\n    Argus2.RenderFlags.FLAG_OCCLUDE |\n    Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal occlusionDrawer = TensorCore.getMoogleDrawer(0, occlusionFlags)\n\n\nif bruteJustice and drawer then\n    local heading = bruteJustice.pos.h\n\n    if furthestPlayer then\n        heading = TensorCore.getHeadingToTarget(bruteJustice.pos, furthestPlayer.pos)\n    end\n\n    drawer:addTimedCone(\n        5000,\n        bruteJustice.pos.x,\n        bruteJustice.pos.y,\n        bruteJustice.pos.z,\n        25,\n        math.pi / 2,\n        heading,\n        0,\n        false,\n        false\n    )\n\n    if occlusionDrawer then\n        occlusionDrawer:addTimedCone(\n            5000,\n            bruteJustice.pos.x,\n            bruteJustice.pos.y,\n            bruteJustice.pos.z,\n            25,\n            math.pi / 2,\n            heading,\n            0,\n            false,\n            false,\n            occlusionFlags\n        )\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw one 25y Apocalyptic Ray cone for all 5 hits",
							uuid = "ca58f588-a6f1-e45d-a743-7d5cdf3f85b7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 653.3,
				name = "[Draw] Apocalyptic Ray x5",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 5,
				uuid = "3dfc9519-8f3a-1eaf-8381-7497c1e8561d",
				version = 2,
			},
		},
	},
	[129] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Wormhole Formation",
				uuid = "d07cc787-23f8-ab02-89ee-21b960004698",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\nlocal acr = TensorCore.API.TensorACR\n\nif player and player.pos and acr then\n  local arenaCenter = {\n    x = 100,\n    y = player.pos.y,\n    z = 100\n  }\n  local heading = TensorCore.getHeadingToTarget(arenaCenter, player.pos)\n  acr.setLockFaceHeading(heading)\n  acr.toggleLockFace(true)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"c65045d1-4318-e41a-bc6e-7eff9daf88a8",
									true,
								},
							},
							endIfUsed = true,
							name = "Lock Face Radially Outward",
							uuid = "03d56529-bb37-7dc0-ac16-e40e23091821",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[3] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 3",
							uuid = "c65045d1-4318-e41a-bc6e-7eff9daf88a8",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				loop = true,
				mechanicTime = 655.2,
				name = "[Wormhole] Lock Face #3 Alpha Sword",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 129,
				timerEndOffset = -0.3,
				timerStartOffset = -3.5,
				uuid = "79edb6d9-4bf4-af55-baba-3084e1150826",
				version = 2,
			},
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
									"5c62fd1a-93e7-8fcb-93f1-5ba3f28dcb65",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "d219d017-910a-70ea-9d26-1bbd48cec7d9",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[3] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 3",
							uuid = "5c62fd1a-93e7-8fcb-93f1-5ba3f28dcb65",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 655.2,
				name = "[Wormhole] Arm's Length #3 Alpha Sword",
				timeRange = true,
				timelineIndex = 129,
				timerStartOffset = -3,
				uuid = "e7102749-33db-76f3-a1e1-f9947130e39c",
				version = 2,
			},
		},
	},
	[131] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Wormhole Formation",
				uuid = "255af66c-030d-b090-8407-571e79e34060",
			},
			objectType = "folder",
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
									"b69666e5-67b3-f709-b0f4-f4ebd9a13ae4",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "2ca86c4b-6619-4d54-a180-a5bb3965fc57",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[4] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 4",
							uuid = "b69666e5-67b3-f709-b0f4-f4ebd9a13ae4",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 656.7,
				name = "[Wormhole] Arm's Length #4 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 131,
				timerStartOffset = -3,
				uuid = "6687ba49-92f9-b8a4-b1a6-b557b0013f5e",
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
				name = "Wormhole Formation",
				uuid = "561d1f2a-f497-f633-8e25-72ff4d038f3b",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\nlocal acr = TensorCore.API.TensorACR\n\nif player and player.pos and acr then\n  local arenaCenter = {\n    x = 100,\n    y = player.pos.y,\n    z = 100\n  }\n  local heading = TensorCore.getHeadingToTarget(arenaCenter, player.pos)\n  acr.setLockFaceHeading(heading)\n  acr.toggleLockFace(true)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"03dcb702-758d-4657-a945-91b5ea17c8e5",
									true,
								},
							},
							endIfUsed = true,
							name = "Lock Face Radially Outward",
							uuid = "a4a54d1c-a6c6-61c3-bf55-26f1fb18ff8e",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[5] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 5",
							uuid = "03dcb702-758d-4657-a945-91b5ea17c8e5",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				loop = true,
				mechanicTime = 659.5,
				name = "[Wormhole] Lock Face #5 Alpha Sword",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 133,
				timerEndOffset = -0.3,
				timerStartOffset = -3.5,
				uuid = "85a27279-c740-9d0e-8569-9b0b7efda035",
				version = 2,
			},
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
									"ca452cf6-5bb6-af73-b2a7-c039221d04cc",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "e3469150-274e-2db7-82d7-ab43d326693e",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[5] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 5",
							uuid = "ca452cf6-5bb6-af73-b2a7-c039221d04cc",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 659.5,
				name = "[Wormhole] Arm's Length #5 Alpha Sword",
				timeRange = true,
				timelineIndex = 133,
				timerStartOffset = -3,
				uuid = "493de317-5e55-d4be-b0cc-3271ce57d4ba",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "0f49990e-c0b7-a7ad-b606-0c8340ea4c97",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "d5405176-10c0-f795-9f10-141a5a103011",
			},
			objectType = "folder",
		},
	},
	[135] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Wormhole Formation",
				uuid = "2797abdc-2bc9-e2aa-8048-6f8ab766284f",
			},
			objectType = "folder",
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
									"9b8f8cda-429d-0d9f-a89d-7f19b58a037c",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "639f2df1-3bc1-8795-b0d7-55369e087f65",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[6] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 6",
							uuid = "9b8f8cda-429d-0d9f-a89d-7f19b58a037c",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 660.8,
				name = "[Wormhole] Arm's Length #6 Super Blassty Charge",
				timeRange = true,
				timelineIndex = 135,
				timerStartOffset = -3,
				uuid = "9a8a45fa-5d83-63b6-806d-17dad122e900",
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
				name = "Wormhole Formation",
				uuid = "75cc05ab-c97d-8be3-bee3-6438edade0eb",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\nlocal acr = TensorCore.API.TensorACR\n\nif player and player.pos and acr then\n  local arenaCenter = {\n    x = 100,\n    y = player.pos.y,\n    z = 100\n  }\n  local heading = TensorCore.getHeadingToTarget(arenaCenter, player.pos)\n  acr.setLockFaceHeading(heading)\n  acr.toggleLockFace(true)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"c622209c-1a21-fcd3-b284-0cfd72ec58a4",
									true,
								},
							},
							endIfUsed = true,
							name = "Lock Face Radially Outward",
							uuid = "1aa94534-2ef9-7a66-8106-62d52019f3e9",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[7] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 7",
							uuid = "c622209c-1a21-fcd3-b284-0cfd72ec58a4",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				loop = true,
				mechanicTime = 663.6,
				name = "[Wormhole] Lock Face #7 Alpha Sword",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 136,
				timerEndOffset = -0.3,
				timerStartOffset = -3.5,
				uuid = "88c3c4a7-883d-0d74-a1d9-d022d796eddc",
				version = 2,
			},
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
									"827b6bfd-86a9-3bef-a152-472d54f0d059",
									true,
								},
							},
							endIfUsed = true,
							gVar = "ACR_RikuNIN3_Hotbar_ArmsLength",
							name = "Use Arm's Length",
							uuid = "6c55fd35-d248-32ae-a047-9ad8a83d0512",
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
							conditionLua = "local state = data.teaWormhole\nlocal player = TensorCore.mGetPlayer()\nreturn state and state.players and player and state.players[7] == player.id",
							dequeueIfLuaFalse = true,
							name = "Assigned target 7",
							uuid = "827b6bfd-86a9-3bef-a152-472d54f0d059",
							version = 3,
						},
					},
				},
				displayPath = "Wormhole Formation",
				mechanicTime = 663.6,
				name = "[Wormhole] Arm's Length #7 Alpha Sword",
				timeRange = true,
				timelineIndex = 136,
				timerStartOffset = -3,
				uuid = "503f73e4-7c31-8884-b352-d795bef35233",
				version = 2,
			},
		},
	},
	[140] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "ab1f34b5-bc9b-9f56-aec4-e739659f7c6b",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "d4ab7de9-e465-f233-9cbe-6ddd4a28273b",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal p=TensorCore.mGetPlayer()\nif not p then return end\nif eventArgs.entityID==p.id then NAUR_Shotcall(\"Stack: go middle\", not (NAUR_TTS and NAUR_TTS.enabled==false),4,false) end\nself.used=true",
							conditions = 
							{
								
								{
									"45e15b96-81fc-2bfc-83a9-0724d0b7be53",
									true,
								},
							},
							name = "Own stack to middle",
							uuid = "50837d33-1237-f6f2-b633-59b7d33916cf",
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
							eventMarkerID = 93,
							name = "Incinerating Heat stack marker",
							uuid = "45e15b96-81fc-2bfc-83a9-0724d0b7be53",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 4,
				mechanicTime = 670,
				name = "Incinerating Heat - Own stack to middle",
				timeRange = true,
				timelineIndex = 140,
				timerEndOffset = 2,
				timerStartOffset = -6,
				uuid = "ff03a7c7-0744-1d1e-be88-9e14ddd928cb",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.teaIncin = { id = eventArgs.entityID, at = Now() }\nself.used = true",
							name = "Remember stack target",
							uuid = "8cf9ae2f-11fc-c907-a090-4b70f73bdb83",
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
							conditionLua = "return eventArgs.markerID == 93",
							dequeueIfLuaFalse = true,
							name = "Stack marker 93",
							uuid = "a4c607e8-74f6-0ce4-b8b2-aa7a7b67de83",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 4,
				mechanicTime = 670,
				name = "[Record] Incinerating Heat stack target",
				timeRange = true,
				timelineIndex = 140,
				timerEndOffset = 2,
				timerStartOffset = -8,
				uuid = "299dc6a9-8be9-2966-8547-f333a965a92f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [Incinerating Heat] Stack circle on the marked player (marker 93, ~664.9) with a live \"x / y in\" count.\n-- y = living party members; the circle and count turn green once everyone alive is inside. The hit lands ~4.9 s after\n-- the marker (669.85). If you are outside with under 2.5 s left you get one \"Get in the stack\" call.\nlocal s = data.teaIncin\nif not s or not s.id or not s.at then return end\nlocal now = Now()\nlocal left = s.at + 4900 - now\nif left < -300 then\n    if s.text then AnyoneCore.removeTimedWorldText(s.text); s.text = nil; s.txt = nil end\n    return\nend\nlocal tgt = TensorCore.mGetEntity(s.id)\nif not tgt or not tgt.pos then return end\nlocal R = 6\nlocal inside, alive, meIn = 0, 0, false\nlocal me = TensorCore.mGetPlayer()\nfor _, m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n    if m and m.pos and m.hp and (m.hp.current or 0) > 0 then\n        alive = alive + 1\n        local dx, dz = m.pos.x - tgt.pos.x, m.pos.z - tgt.pos.z\n        if dx * dx + dz * dz <= R * R then\n            inside = inside + 1\n            if me and m.id == me.id then meIn = true end\n        end\n    end\nend\nlocal full = alive > 0 and inside >= alive\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal fill = full and 0x3000FF00 or 0x3000C0FF\nlocal edge = full and 0xFF00FF00 or 0xFF00C0FF\nTensorCore.getCachedDrawer(nil, nil, fill, edge, 2.5):addCircle(tgt.pos.x, tgt.pos.y, tgt.pos.z, R, false, flags)\n-- [2026-11-15] User: \"P3 there are still some blinking\". The count follows the stack target and is only re-made when it\n-- changes or expires (was removed and re-added every 0.2 s, which blinked).\nlocal txt = inside .. \" / \" .. alive .. \" in\"\nif s.txt ~= txt or not s.textExp or now >= s.textExp then\n    if s.text then AnyoneCore.removeTimedWorldText(s.text) end\n    s.txt = txt\n    s.textExp = now + 7500\n    s.text = AnyoneCore.addTimedWorldTextOnEnt(8000, txt, tgt.id, full and 0xFF00FF00 or 0xFF00C0FF, true, 1.6, 2.2)\nend\nif me and not meIn and left > 0 and left < 2500 and not s.called then\n    s.called = true\n    NAUR_Shotcall(\"Get in the stack\", not (NAUR_TTS and NAUR_TTS.enabled == false), 2, false)\nend\n",
							name = "Stack circle and count",
							uuid = "aba86842-6bf9-ec14-94ce-65ba61711508",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 670,
				name = "[Draw] Incinerating Heat stack count",
				timeRange = true,
				timelineIndex = 140,
				timerEndOffset = 0.5,
				timerStartOffset = -6,
				uuid = "58ffed4c-9f61-8a27-8677-4a819a2be719",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "579ef058-3b67-9194-94e9-c2c6794e13a8",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[142] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Brute Justice + Cruise Chaser",
				uuid = "758e7cf6-53ef-cfbb-9638-f41647cbbffd",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.teaP3 = data.teaP3 or {}\nlocal state = data.teaP3\n\nif not eventArgs or not eventArgs.entityID then\n  self.used = true\n  return\nend\n\nif state.resolved then\n  state.enumerationIDs = {}\n  state.count = 0\n  state.resolved = false\nelseif not state.enumerationIDs then\n  state.enumerationIDs = {}\n  state.count = 0\nend\n\nif not state.enumerationIDs[eventArgs.entityID] then\n  state.enumerationIDs[eventArgs.entityID] = true\n  state.count = (state.count or 0) + 1\nend\n\nif state.count >= 2 then\n  state.resolved = true\nend\n\nself.used = true",
							name = "Record Enumeration Marker Entity",
							uuid = "2a28c10e-832c-10ce-9981-17aa7f653fe4",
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
							eventMarkerID = 65,
							name = "Enumeration marker",
							uuid = "544b5fbf-a1cb-5dd6-9c26-e42bbb20a798",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Brute Justice + Cruise Chaser",
				eventType = 4,
				loop = true,
				mechanicTime = 674.6,
				name = "[Record] P3 Enumeration Markers",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = -4.5,
				timerStartOffset = -5.5,
				uuid = "474b74d8-1911-ce4c-b7f9-c7f35762145f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [Enum] NAUR Wormhole Enumerations (toolbox 537197026169861, step 19):\n-- 2 random DPS get Enumeration (3 each). Healers join the WEST one, tanks the EAST one (Alexander-relative:\n-- mirrored when Alexander is north). The 2 marked DPS \"pick a side\": the one further east when the markers land\n-- takes east (locked once). Unmarked DPS move out to the nearer of the north/south out spots.\nlocal player = TensorCore.mGetPlayer()\nlocal state = data.teaP3\nlocal ids = state and state.enumerationIDs\nif not player or not player.pos or not ids then\n  self.used = true\n  return\nend\n\nlocal marked = {}\nfor entityID in pairs(ids) do\n  local entity = (entityID == player.id) and player or TensorCore.mGetEntity(entityID)\n  if entity and entity.pos then marked[#marked + 1] = entity end\nend\nif #marked < 2 then\n  self.used = true\n  return\nend\n\nlocal mirror = (data.teaWormhole and data.teaWormhole.alexNorth) and -1 or 1\nlocal function relX(pos) return (pos.x - 100) * mirror end\n\n-- Lock which marked player is east/west once (eyeballs: whoever is further east right now).\nlocal sides = state.enumSides\nif not sides or sides.ids ~= ids then\n  local a, b = marked[1], marked[2]\n  if relX(b.pos) > relX(a.pos) or (relX(b.pos) == relX(a.pos) and b.id > a.id) then a, b = b, a end\n  sides = { east = a.id, west = b.id, ids = ids }\n  state.enumSides = sides\nend\nlocal function ent(id) return (id == player.id) and player or TensorCore.mGetEntity(id) end\nlocal eastEnt, westEnt = ent(sides.east), ent(sides.west)\nif not eastEnt or not westEnt or not eastEnt.pos or not westEnt.pos then\n  self.used = true\n  return\nend\n\nlocal SPOT = 4      -- yalms east/west of centre for the marked DPS (toolbox puddles ~ -2.8 / +4.3)\nlocal OUT = 7.5     -- yalms north/south of centre for unmarked DPS (clear of both 5y circles)\nlocal function frame(dx, dz) return { x = 100 + dx * mirror, y = player.pos.y, z = 100 + dz } end\n\nlocal mySide, target, message\nlocal function jobOf(e) return e and e.job and TensorCore.getJobNameByID(e.job) or \"?\" end\nif ids[player.id] then\n  mySide = (sides.east == player.id) and \"east\" or \"west\"\n  target = frame(mySide == \"east\" and SPOT or -SPOT, 0)\n  message = \"Enumeration: go \" .. (mySide == \"east\" and \"EAST - tanks with you\" or \"WEST - healers with you\")\nelseif TensorCore.isTank(player) then\n  mySide, target = \"east\", eastEnt.pos\n  message = \"Enumeration: EAST with \" .. jobOf(eastEnt)\nelseif TensorCore.isHealer(player) then\n  mySide, target = \"west\", westEnt.pos\n  message = \"Enumeration: WEST with \" .. jobOf(westEnt)\nelse\n  local north, south = frame(0, -OUT), frame(0, OUT)\n  local dn = TensorCore.getDistance2d(player.pos, north)\n  local ds = TensorCore.getDistance2d(player.pos, south)\n  target = (dn <= ds) and north or south\n  message = \"Stay out of the Enumerations\"\nend\n\nif state.enumCalledFor ~= ids then\n  state.enumCalledFor = ids\n  NAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled == false), 4, true)\nend\n\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal green = TensorCore.getCachedDrawer(0x4400FF00, 0x8800FF00, 0x6600FF00, 0xDD00FF00, 2)\nlocal red = TensorCore.getCachedDrawer(0x440000FF, 0x880000FF, 0x660000FF, 0xDD0000FF, 2)\nfor _, e in ipairs({ eastEnt, westEnt }) do\n  local mine = (mySide == \"east\" and e.id == eastEnt.id) or (mySide == \"west\" and e.id == westEnt.id)\n  ;(mine and green or red):addCircle(e.pos.x, e.pos.y, e.pos.z, 5, false, 0)\nend\n\nif target then\n  local dist = TensorCore.getDistance2d(player.pos, target)\n  local tipLength = math.min(3, math.max(1.5, dist * 0.2))\n  local baseLength = dist - tipLength\n  if baseLength > 0.5 then\n    local scale = math.min(1, dist / 15)\n    local arrow = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)\n    naurSty(arrow):addArrow(player.pos.x, player.pos.y, player.pos.z, TensorCore.getHeadingToTarget(player.pos, target),\n      baseLength, math.max(0.5, scale), tipLength, math.max(1.5, 3 * scale), false, flags)\n  end\n  Argus.addCircleFilled(target.x, target.y, target.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\n\nself.used = true\n",
							name = "Enumeration solver + callout",
							uuid = "28460a18-fc7c-3897-b611-8d5d85e44f94",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Brute Justice + Cruise Chaser",
				eventType = 12,
				loop = true,
				mechanicTime = 674.6,
				name = "[Enum] P3 Enumeration solver",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 0.5,
				timerStartOffset = -6,
				uuid = "1389bdf1-6560-9e94-8966-e70c7e9db6c7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "424f400f-1244-70ef-93fe-3657b8f74da0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "8c59f716-220b-c0c6-8715-74cdde7e5f34",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"make sure it will be able to hit any target\". Right when the boss comes back (T..T+5 s): if you\n-- hold a Flourish proc and have no live enemy targeted, target the returning boss once. Universal only targets at 229/845/1099,\n-- nothing at Alexander Prime 511.4 / 600.5 / 674.2.\nlocal KIND = \"prime\"\nlocal st = data.dncFlourishTarget\nif not st then st = {}; data.dncFlourishTarget = st end\nif st[\"r3\"] then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal proc = false\nfor _, id in ipairs({ 3017, 3018, 1820, 2699 }) do if TensorCore.hasBuff(p, id) then proc = true break end end\nif not proc then return end\nlocal cur = Player:GetTarget()\nif cur and cur.attackable and cur.targetable and cur.hp and (cur.hp.current or 0) > 0 then st[\"r3\"] = true return end\nlocal ids = (KIND == \"bjcc\" and { 9216, 9218 }) or (KIND == \"prime\" and { 9220 }) or { 9042 }\nlocal best, bestScore\nfor _, cid in ipairs(ids) do\n    for _, e in pairs(TensorCore.entityList(\"contentid=\" .. cid) or {}) do\n        if e and e.targetable and e.attackable and e.hp and (e.hp.current or 0) > 0 and e.pos then\n            local score = KIND == \"bjcc\" and TensorCore.getDistance2d(p.pos, e.pos) or -(e.hp.max or 0)\n            if not bestScore or score < bestScore then best, bestScore = e, score end\n        end\n    end\nend\nif not best then return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(best.id)\nself.used = true\n",
							conditions = 
							{
								
								{
									"851d4553-4d45-e94d-ac64-ebe68fd6175f",
									true,
								},
							},
							name = "Target returning boss",
							uuid = "d27c7c8c-7a26-128b-ab94-3d6262f25938",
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
							conditionLua = "return Player and Player.job == 38",
							dequeueIfLuaFalse = true,
							name = "Dancer",
							uuid = "851d4553-4d45-e94d-ac64-ebe68fd6175f",
							version = 3,
						},
					},
				},
				displayPath = "DNC/Flourish",
				eventType = 12,
				loop = true,
				mechanicTime = 674.6,
				name = "[DNC] Target the boss for Flourish procs - Prime after Wormhole 674.2",
				timeRange = true,
				timelineIndex = 142,
				timerEndOffset = 4.6,
				timerStartOffset = -0.4,
				uuid = "b0bf723c-fcd1-e064-ac1e-4fa02d20c583",
				version = 2,
			},
		},
	},
	[144] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "e62d27a5-d691-1bc1-2af9-01a75e870a75",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
	},
	[146] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "5c64b61f-bd57-43a3-1c68-4b791f135a2f",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable 20s",
				uuid = "242f5bbd-19b7-2cd8-95f8-a8ddf51f4eca",
				version = 2,
			},
			inheritedObjectUUID = "541dc94e-b37c-0414-9c88-c2cefaacab2f",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable 15s",
				uuid = "8b8e3a68-cca1-3410-93fc-c36548987588",
				version = 2,
			},
			inheritedObjectUUID = "d0eb3b0d-34f8-739a-b6c0-3b33941487e6",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "1fa1f869-ef38-51fd-9c62-490b8f1e4893",
				version = 2,
			},
			inheritedObjectUUID = "ba196963-1ecb-8dfb-b132-27151183ce35",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[147] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "a08ba1e2-e7f3-1936-4913-bce4ead12d32",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "ea2b3ecb-506e-cea1-9c59-0045d4d8a473",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "4ec3caa4-7bb8-9b14-b5a5-03f192a57a84",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.teaJWaveFocus\nif not state then\n    state = {}\n    data.teaJWaveFocus = state\nend\n\nlocal now = Now()\nif not state.nextScan or now >= state.nextScan then\n    state.nextScan = now + 150\n    local chaser, justice, alexander\n    for _, enemy in pairs(TensorCore.entityList(\"targetable,attackable,alive\") or {}) do\n        if enemy.contentid == 9218 and enemy.modelid == 11342 then\n            chaser = enemy.id\n        elseif enemy.contentid == 9216 and enemy.modelid == 11340 then\n            justice = enemy.id\n        elseif enemy.contentid == 9220 and enemy.modelid == 11347 then\n            alexander = enemy.id\n        end\n    end\n    state.sawJustice = state.sawJustice or justice ~= nil\n    state.target = chaser or justice\n    if state.sawJustice and not state.target then\n        state.target = alexander\n    end\nend\n\nlocal target = state.target and TensorCore.mGetEntity(state.target)\nif target and target.targetable and target.hp and target.hp.current > 0 and target.pos then\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local drawer = TensorCore.getCachedDrawer(nil, nil, 0x40609860, 0xB0609860, 2)\n    drawer:addCircle(target.pos.x, target.pos.y, target.pos.z, 3, false, flags)\nend\nself.used = true",
							name = "Draw muted green priority ring",
							uuid = "172a86db-0518-63c3-95de-5320fe16e1e9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 706.8,
				name = "J Waves - Highlight priority boss",
				timeRange = true,
				timelineIndex = 147,
				timerEndOffset = 65.1,
				uuid = "cd88b5b9-58cf-2fcd-a24b-c13ee7e60d4a",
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
				name = "TEA Bard Optimization",
				uuid = "e72105fb-495b-38bf-70f0-eebde67d6a2b",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "b34f3181-5c29-0ae5-6d93-c26306cb2a11",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "12804556-7355-69e9-891e-a2d0527acd47",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "5b652572-74c3-8826-a28a-eb6a36563c19",
			},
			objectType = "folder",
		},
	},
	[149] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "3bf894a0-6c68-528c-1c3e-d67ec3da8770",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "[rDPS] Raid Mitigation",
				uuid = "df3b7ca3-9d83-3344-b459-9fdd110eccba",
				version = 2,
			},
			inheritedObjectUUID = "f1eb9a80-3241-a5b3-a1b3-b6472b9819d8",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "95519c77-5f24-69e4-bac1-7399e162230c",
				version = 2,
			},
			inheritedObjectUUID = "8061d756-24c7-0f9d-b6fc-8721e8bd5855",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "c86c57ad-25ec-9c6e-a23d-ff45c0d33eba",
				version = 2,
			},
			inheritedObjectUUID = "66912897-56aa-220c-b454-47a343eb9648",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "db34cec4-1ae8-6a66-a644-cf79d1532941",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "9bd9c62a-8b06-3acf-99aa-6c3c45574dc9",
			},
			objectType = "folder",
		},
	},
	[151] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "8e2b6793-7595-aa10-b27f-b98ed8e1aa4c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal C = TEA_LPDU_Config\nif not C then\n    self.used = true\n    return\nend\n\nif g.lbCalled then self.used=true;return end\nlocal roster=(NAUR_Roster or AnyoneCore.Roster);local p=TensorCore.mGetPlayer()\nif not roster or not roster.current() or not p or not TensorCore.isTank(p) or roster.mySlot()~=C.values.lbTank then self.used=true;return end\nNAUR_Shotcall(\"Tank LB now\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\ng.lbCalled=true;self.used=true",
							name = "Transition - Tank LB reminder",
							uuid = "e40c98ff-9ee6-a480-9485-c530462ea269",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 787.3,
				name = "Transition - Tank LB reminder",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = -0.5,
				timerStartOffset = -4,
				uuid = "24926b90-40a3-4f13-a0b2-d97d561e0e29",
				version = 2,
			},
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
									"b3f0962a-6943-19e4-a288-965942ce9c1f",
									true,
								},
							},
							gVar = "ACR_TensorReaper4_Hotbar_LimitBreak",
							name = "Use tank Limit Break",
							uuid = "136bb239-6886-36c7-81d0-023a69844e25",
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
							conditionLua = "local C = TEA_LPDU_Config\nif not C then\n    return false\nend\n\nlocal roster=(NAUR_Roster or AnyoneCore.Roster);local p=TensorCore.mGetPlayer()\nif not C.values.autoLB or not p or not TensorCore.isTank(p) or not roster or not roster.current() or roster.mySlot()~=C.values.lbTank then return false end\nlocal current,maximum=TensorCore.getLBGauge()\nreturn maximum>0 and current>=maximum",
							name = "Enabled assigned tank with full LB",
							uuid = "b3f0962a-6943-19e4-a288-965942ce9c1f",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				mechanicTime = 787.3,
				name = "Transition - Optional automatic tank LB",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = -0.5,
				timerStartOffset = -4,
				uuid = "3b14d865-db52-134a-b595-cb6512dc2e0c",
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
				name = "DNC",
				uuid = "e0e221d2-d731-37cb-8b39-fa06d1c081ff",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "ae86e213-5b56-ed81-a598-82f37afa06c3",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"make sure it will be able to hit any target\". Right when the boss comes back (T..T+5 s): if you\n-- hold a Flourish proc and have no live enemy targeted, target the returning boss once. Universal only targets at 229/845/1099,\n-- nothing at Alexander Prime 511.4 / 600.5 / 674.2.\nlocal KIND = \"pa\"\nlocal st = data.dncFlourishTarget\nif not st then st = {}; data.dncFlourishTarget = st end\nif st[\"r4\"] then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal proc = false\nfor _, id in ipairs({ 3017, 3018, 1820, 2699 }) do if TensorCore.hasBuff(p, id) then proc = true break end end\nif not proc then return end\nlocal cur = Player:GetTarget()\nif cur and cur.attackable and cur.targetable and cur.hp and (cur.hp.current or 0) > 0 then st[\"r4\"] = true return end\nlocal ids = (KIND == \"bjcc\" and { 9216, 9218 }) or (KIND == \"prime\" and { 9220 }) or { 9042 }\nlocal best, bestScore\nfor _, cid in ipairs(ids) do\n    for _, e in pairs(TensorCore.entityList(\"contentid=\" .. cid) or {}) do\n        if e and e.targetable and e.attackable and e.hp and (e.hp.current or 0) > 0 and e.pos then\n            local score = KIND == \"bjcc\" and TensorCore.getDistance2d(p.pos, e.pos) or -(e.hp.max or 0)\n            if not bestScore or score < bestScore then best, bestScore = e, score end\n        end\n    end\nend\nif not best then return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(best.id)\nself.used = true\n",
							conditions = 
							{
								
								{
									"48255e0b-4f9d-46de-8351-fa1f23a813cf",
									true,
								},
							},
							name = "Target returning boss",
							uuid = "f7dc7062-be5f-3265-85f7-0fab92e91d81",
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
							conditionLua = "return Player and Player.job == 38",
							dequeueIfLuaFalse = true,
							name = "Dancer",
							uuid = "48255e0b-4f9d-46de-8351-fa1f23a813cf",
							version = 3,
						},
					},
				},
				displayPath = "DNC/Flourish",
				eventType = 12,
				loop = true,
				mechanicTime = 787.4,
				name = "[DNC] Target the boss for Flourish procs - Perfect Alexander 845.1",
				timeRange = true,
				timelineIndex = 152,
				timerEndOffset = 62.7,
				timerStartOffset = 57.7,
				uuid = "fafe3e54-b706-49b2-bd40-50f13cc38494",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "04f8572d-0152-a339-70f7-0d6767c1b47d",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[155] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "f8b68cc9-ed67-8985-265b-48db11ab4db9",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "0468222f-9ad0-2073-e973-4d054e50cfff",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- NAUR Final Word (PA toolbox steps 1-2): Light Beacon as far north as possible (at/north of A), Dark Beacon on C,\n-- everyone else just in front of the Dark Beacon (slightly north of C). The forced march is ~18-19.5y north; a follower\n-- who ended ~7y from the Light Beacon got Divine Retribution (2026-11-12 logs 11:50 and 14:01), so followers start only\n-- 2.95y in front of C (toolbox step 2 group centre) and the Light Beacon stands near the north edge (r 18.5). The arrow stays until you are on the spot.\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\nlocal buffId\nif player then\n    if TensorCore.hasBuff(player, 2155) then buffId = 2155\n    elseif TensorCore.hasBuff(player, 2153) then buffId = 2153\n    elseif TensorCore.hasBuff(player, 2154) then buffId = 2154\n    elseif TensorCore.hasBuff(player, 2152) then buffId = 2152 end\nend\nlocal function waymark(id, fx, fz)\n    local x, y, z, active = Argus.getWaymarkInfo(id)\n    if active and x then return { x = x, y = y, z = z } end\n    return { x = fx, y = 0, z = fz }\nend\nlocal targetPos\nif buffId == 2155 then\n    targetPos = waymark(3, 99.5, 112.5)\nelseif buffId == 2153 then\n    local A = waymark(1, 99.5, 86)\n    local dx = A.x - 100\n    targetPos = { x = A.x, y = A.y, z = 100 - math.sqrt(math.max(0, 18.5 * 18.5 - dx * dx)) }\nelseif buffId == 2152 or buffId == 2154 then\n    local C = waymark(3, 99.5, 112.5)\n    targetPos = { x = C.x, y = C.y, z = C.z - 2.95 }\nend\nif sourcePos and targetPos then\n    local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local dist = TensorCore.getDistance2d(sourcePos, targetPos)\n    if dist > 0.6 then\n        local scale = math.min(1, dist / 15)\n        local tip = math.min(math.max(2, 3 * scale), dist * 0.45)\n        local base = dist - tip\n        if base > 0.05 then\n            naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(\n                sourcePos.x, sourcePos.y, sourcePos.z, TensorCore.getHeadingToTarget(sourcePos, targetPos),\n                base, math.max(0.3, scale), tip, math.max(0.8, 3 * scale), false, flags)\n        end\n    end\n    TensorCore.getCachedDrawer(nil, nil, 0xFFFF0000, 0xFFFF0000, 2):addCircle(targetPos.x, targetPos.y, targetPos.z, 0.6, false, flags)\n    Argus.addCircleFilled(targetPos.x, targetPos.y, targetPos.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\nend\nself.used = true\n",
							endIfUsed = true,
							name = "Draw Final Word position",
							uuid = "cb5f7906-858b-6102-9679-0486a67b305d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 909.1,
				name = "[Draw] Final Word Position Arrow",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 12,
				timerStartOffset = -1,
				uuid = "e451b1c4-bec8-725c-a535-41fe77d4c306",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "398c68d7-3cf2-9da8-ae1e-3b7bc31317e1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nif g.wordDone then self.used=true;return end\nlocal p=TensorCore.mGetPlayer();if not p then return end\nlocal id,buff\nfor status=2152,2155 do local b=TensorCore.getBuff(p,status);if b and b.duration>0 then id=status;buff=b;break end end\nif not buff then return end\nlocal message\nif id==2153 then message=\"Light beacon: north\"\nelseif id==2155 then message=\"Dark beacon: south\"\nelse message=\"In front of dark beacon\" end\nNAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\n-- Only Contact and Escape followers are forced to move.\nif id == 2152 or id == 2154 then\n    g.timer(buff.duration * 1000, p.id, \"March \")\nend\ng.wordDone=true;self.used=true",
							name = " Final Word - Personal instruction and march timer",
							uuid = "9ae4d3e9-2ff2-bed2-a760-6db824b5b057",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 909.1,
				name = "Final Word - Personal instruction and march timer",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 17,
				timerStartOffset = -2,
				uuid = "7d0f1788-c56b-d221-89c8-93a49f31dbbf",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal old=eventArgs.oldData;local owned=old and old.tea_lpdu_p4\nif owned then\n for _,uuid in pairs(owned.texts) do AnyoneCore.removeTimedWorldText(uuid) end\n for _,uuid in pairs(owned.shapes) do Argus.deleteTimedShape(uuid) end\nend\n-- [2026-11-13] Release TensorDrift's slidecast hold if an Ordained Force Slidecast still held it at the wipe.\nif old and old.teaDriftHold and TensorDrift_SlidecastForceHold ~= nil then TensorDrift_SlidecastForceHold = false end\n-- [2026-11-13] Unlock facing if the Fate Beta march lock was still on at the wipe.\nif old and old.fbFace and old.fbFace.locked and TensorCore.API and TensorCore.API.TensorACR then TensorCore.API.TensorACR.toggleLockFace(false) end\nself.used=true",
							name = "Final guidance - Wipe cleanup",
							uuid = "91c27ea7-e972-caa6-bb51-cf5f8097a2e3",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"384b6705-9412-3203-b000-16912a85167a",
									true,
								},
							},
							name = "Release Stillness stop on wipe",
							resumeAllActions = true,
							uuid = "2c587400-b865-96f4-91eb-a4a0aa079454",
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
							conditionLua = "local g = eventArgs.oldData and eventArgs.oldData.tea_lpdu_p4\nreturn g ~= nil and g.stillnessHeld == true",
							dequeueIfLuaFalse = true,
							name = "Owned Stillness stop",
							uuid = "384b6705-9412-3203-b000-16912a85167a",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 9,
				loop = true,
				mechanicTime = 909.1,
				name = "Final guidance - Wipe cleanup",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 500,
				timerStartOffset = -909.09997558594,
				uuid = "9d911027-b20d-b106-88f2-51321b24d53f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- NAUR guide-arrow style (2026-11-15), shared by the TEA, UCOB, UWU and FRU testdraw profiles and saved to\n-- TensorReactions\\NaurArrowStyle.lua: every guide arrow is TEA's red arrow with a white outline, or with \"Tether\" a line\n-- from you to the spot, in the colour picked here. Scripts call data.naurSty(drawer) in front of addArrow/addTimedArrow.\nif not data.naurStyle or (data.naurStyle.version or 0) < 2 then\n local S = { version = 2 }\n S.path = GetLuaModsPath() .. [[TensorReactions\\NaurArrowStyle.lua]]\n S.NAMES = { \"Red\", \"Orange\", \"Yellow\", \"Green\", \"Cyan\", \"Blue\", \"Magenta\", \"White\" }\n S.COLORS = { Red = 0xFF0000FF, Orange = 0xFF0088FF, Yellow = 0xFF00FFFF, Green = 0xFF00FF00, Cyan = 0xFFFFFF00,\n              Blue = 0xFFFF0000, Magenta = 0xFFFF00FF, White = 0xFFFFFFFF }\n local saved = FileExists(S.path) and FileLoad(S.path)\n if type(saved) ~= \"table\" then saved = {} end\n S.style = saved.style == \"Tether\" and \"Tether\" or \"Arrow\"\n S.color = S.COLORS[saved.color] and saved.color or \"Red\"\n S.lines = {}\n function S.save()\n  FileSave(S.path, { style = S.style, color = S.color })\n end\n -- The line drawer: every colour slot is the chosen colour (a white outline slot turned the whole line white before).\n function S.line()\n  local c = S.COLORS[S.color] or 0xFF0000FF\n  local d = S.lines[c]\n  if d == nil then\n   local overlay = Argus2 and Argus2.RenderFlags and Argus2.RenderFlags.FLAG_RENDER_OVERLAY or 0\n   d = TensorCore.getCachedDrawer(c, c, c, c, 2, 0, overlay)\n   S.lines[c] = d\n  end\n  return d\n end\n -- TEA's arrow drawer; timed arrows stay red the whole time (the frame drawer fades yellow to red on timed draws).\n function S.frame()\n  if S.frameDrawer == nil then S.frameDrawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2) end\n  return S.frameDrawer\n end\n function S.timed()\n  if S.timedDrawer == nil then S.timedDrawer = TensorCore.getCachedDrawer(0xFF0000FF, nil, 0xFF0000FF, 0xFFFFFFFF, 2) end\n  return S.timedDrawer\n end\n -- Stands in for a script's drawer: arrows follow the style, every other call goes to the real drawer.\n local methods = {}\n function methods.addArrow(self, x, y, z, heading, length, width, tip, tipWidth, ...)\n  if S.style == \"Tether\" then\n   local reach = length + tip\n   S.line():addLine(x, y, z, x + math.sin(heading) * reach, y, z + math.cos(heading) * reach, 8, 3)\n  else\n   S.frame():addArrow(x, y, z, heading, length, width, tip, tipWidth, ...)\n  end\n end\n function methods.addTimedArrow(self, timeout, x, y, z, heading, length, width, tip, tipWidth, delay, ...)\n  if S.style == \"Tether\" then\n   local reach = length + tip\n   S.line():addTimedLine(timeout, x, y, z, x + math.sin(heading) * reach, y, z + math.cos(heading) * reach, 8, 3, delay or 0)\n  else\n   S.timed():addTimedArrow(timeout, x, y, z, heading, length, width, tip, tipWidth, delay, ...)\n  end\n end\n local meta = { __index = function(self, k)\n  if methods[k] then return methods[k] end\n  local real = rawget(self, \"real\")\n  local f = real[k]\n  if type(f) == \"function\" then\n   return function(_, ...) return f(real, ...) end\n  end\n  return f\n end }\n function S.wrap(real)\n  if real == nil then return real end\n  return setmetatable({ real = real }, meta)\n end\n -- Two compact rows for a settings window: label, then a fixed-width box at x 150 (v2, 2026-11-15: the v1 full-width boxes\n -- with long labels made the auto-sizing TEA window grow past the screen edge).\n function S.gui()\n  GUI:Separator()\n  GUI:Text(\"Guide arrows\")\n  if GUI:IsItemHovered() then GUI:SetTooltip(\"Shared by the TEA, UCOB and UWU draws.\") end\n  local styles = { \"Arrow\", \"Tether\" }\n  local current = S.style == \"Tether\" and 2 or 1\n  GUI:Text(\"Arrow or tether\")\n  GUI:SameLine(150)\n  GUI:PushItemWidth(138)\n  local picked = GUI:Combo(\"##NaurStyle\", current, styles)\n  GUI:PopItemWidth()\n  if picked ~= current and styles[picked] then\n   S.style = styles[picked]\n   S.save()\n  end\n  local colorIndex = 1\n  for i, name in ipairs(S.NAMES) do\n   if name == S.color then colorIndex = i end\n  end\n  GUI:Text(\"Tether colour\")\n  GUI:SameLine(150)\n  GUI:PushItemWidth(138)\n  local pickedColor = GUI:Combo(\"##NaurStyleColor\", colorIndex, S.NAMES)\n  GUI:PopItemWidth()\n  if pickedColor ~= colorIndex and S.NAMES[pickedColor] then\n   S.color = S.NAMES[pickedColor]\n   S.save()\n  end\n end\n data.naurStyle = S\n data.naurSty = S.wrap\nend\nif not NAUR_TTS then\n local path=GetLuaModsPath()..[[TensorReactions\\Settings\\NAUR-TTS.lua]]\n local v=FileExists(path) and FileLoad(path)\n NAUR_TTS={enabled=not (type(v)==\"table\" and v.enabled==false),path=path}\n function NAUR_TTS.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(NAUR_TTS.path,{enabled=NAUR_TTS.enabled})\n end\nend\n-- NAUR voice route (2026-11-12): \"tr\" = TensorCore TTS (TensorCore.sendTTS) speaks the callouts (default);\n-- \"act\" = each callout is sent as \"/echo [Masado's Callout] <text>\"; the cactbot trigger \"Masado's Callout\" speaks only those lines (user\\raidboss.js relay trigger).\nif not NAUR_TTS.relayVersion or NAUR_TTS.relayVersion < 5 then\n NAUR_TTS.relayVersion = 5\n NAUR_TTS.path = NAUR_TTS.path or (GetLuaModsPath()..[[TensorReactions\\Settings\\NAUR-TTS.lua]])\n local v = FileExists(NAUR_TTS.path) and FileLoad(NAUR_TTS.path)\n NAUR_TTS.mode = (type(v) == \"table\" and v.mode == \"act\") and \"act\" or \"tr\"\n function NAUR_TTS.save()\n  local folder = GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(NAUR_TTS.path, { enabled = NAUR_TTS.enabled, mode = NAUR_TTS.mode })\n end\n function NAUR_TTS.relay(text)\n  if type(text) ~= \"string\" or text == \"\" or not SendTextCommand then return end\n  local t = text:gsub(\"[\\r\\n]+\", \" \")\n  local now = os.clock()\n  if NAUR_TTS.lastRelay == t and now - (NAUR_TTS.lastRelayAt or 0) < 1 then return end\n  NAUR_TTS.lastRelay, NAUR_TTS.lastRelayAt = t, now\n  SendTextCommand(\"/echo [Masado's Callout] \" .. t)\n end\n -- AnyoneCore only shows the text; the voice always comes from NAUR_TTS.say (TensorCore TTS or the ACT relay).\n function NAUR_TTS.shotcall(text, tts, ...)\n  if tts then NAUR_TTS.say(text) end\n  return AnyoneCore.Shotcall(text, false, ...)\n end\n function NAUR_TTS.say(text, volume)\n  if NAUR_TTS.mode == \"act\" then return NAUR_TTS.relay(text) end\n  return TensorCore.sendTTS(text, volume)\n end\nend\n-- NAUR Party Roster (shared by the TEA/UCOB/UWU NAUR settings windows and TOP; same block in each, newest version wins).\n-- v7 (2026-11-15): the window is \"Party Roster\" (everyone's roster, not NAUR's). Seating is by role everywhere (phys R1,\n-- caster R2), except TOP (map 1122) with the NA region, which seats the caster R1 and phys ranged R2. The Region combo\n-- shows in TOP only. Everything else is as v6.\n-- Seats by NAUR rules (Regen H1, Shield H2, melee M1/M2, phys R1, caster R2), editable, saved per party.\n-- Same API as Anyone's roster; falls back to Anyone's roster when off or without 8 members.\nif not NAUR_Roster or (NAUR_Roster.version or 0) < 7 then\n local old = NAUR_Roster\n local R = { version = 7, slots = { \"T1\", \"T2\", \"H1\", \"H2\", \"M1\", \"M2\", \"R1\", \"R2\" } }\n R.folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\n R.path = R.folder .. [[NAUR-Roster.lua]]\n local saved = FileExists(R.path) and FileLoad(R.path)\n if type(saved) ~= \"table\" then saved = {} end\n R.enabled = saved.enabled ~= false\n R.REGIONS = { \"NA\", \"Elemental\", \"OCE\", \"LDPU\", \"Mana\" }\n R.region = \"NA\"\n for _, name in ipairs(R.REGIONS) do if saved.region == name then R.region = name end end\n function R.inTop() return Player ~= nil and Player.localmapid == 1122 end\n R.records = type(saved.records) == \"table\" and saved.records or {}\n R.show = old and old.show or false\n R.openedMap = old and old.openedMap\n R.lastDraw = old and old.lastDraw\n function R.save()\n  if not FolderExists(R.folder) then FolderCreate(R.folder) end\n  FileSave(R.path, { enabled = R.enabled, records = R.records, region = R.region })\n end\n local function anyone() return AnyoneCore and AnyoneCore[\"Roster\"] end\n local TANK = { [1] = true, [3] = true, [19] = true, [21] = true, [32] = true, [37] = true }\n local HEALER = { [6] = true, [24] = true, [28] = true, [33] = true, [40] = true }\n local REGEN = { [6] = true, [24] = true, [33] = true }\n local MELEE = { [2] = true, [4] = true, [20] = true, [22] = true, [29] = true, [30] = true, [34] = true, [39] = true, [41] = true }\n local PHYS = { [5] = true, [23] = true, [31] = true, [38] = true }\n local function partyList()\n  local rows = {}\n  for k, e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n   if e and e.id then\n    local key = e.guid and tostring(e.guid) or e.name\n    if key then rows[#rows + 1] = { order = tonumber(k) or e.id, id = e.id, guid = key, key = key, job = e.job, name = e.name or \"?\" } end\n   end\n  end\n  table.sort(rows, function(a, b) return a.order < b.order end)\n  return rows\n end\n function R.autofill(list)\n  local bySlot, used = {}, {}\n  local function put(slot, row) if row and not bySlot[slot] and not used[row] then bySlot[slot] = row; used[row] = true end end\n  local tanks, healers, melee, ranged = {}, {}, {}, {}\n  for _, row in ipairs(list) do\n   if TANK[row.job] then tanks[#tanks + 1] = row\n   elseif HEALER[row.job] then healers[#healers + 1] = row\n   elseif MELEE[row.job] then melee[#melee + 1] = row\n   elseif row.job then ranged[#ranged + 1] = row end\n  end\n  table.sort(healers, function(a, b)\n   local ra, rb = REGEN[a.job] and 0 or 1, REGEN[b.job] and 0 or 1\n   if ra ~= rb then return ra < rb end\n   return a.order < b.order\n  end)\n  table.sort(ranged, function(a, b)\n   local pa, pb = PHYS[a.job] and 0 or 1, PHYS[b.job] and 0 or 1\n   -- TOP with the NA region: the caster takes R1 and physical ranged R2. Everywhere else physical ranged takes R1.\n   if pa ~= pb then if R.inTop() and R.region == \"NA\" then return pa > pb end return pa < pb end\n   return a.order < b.order\n  end)\n  put(\"T1\", tanks[1]); put(\"T2\", tanks[2])\n  put(\"H1\", healers[1]); put(\"H2\", healers[2])\n  put(\"M1\", melee[1]); put(\"M2\", melee[2])\n  put(\"R1\", ranged[1]); put(\"R2\", ranged[2])\n  for _, slot in ipairs(R.slots) do\n   if not bySlot[slot] then\n    for _, row in ipairs(list) do if not used[row] then put(slot, row) break end end\n   end\n  end\n  return bySlot\n end\n function R.build()\n  local list = partyList()\n  if #list ~= 8 then return nil end\n  local keys = {}\n  for i, row in ipairs(list) do keys[i] = row.key end\n  table.sort(keys)\n  local party = table.concat(keys, \",\")\n  local rec, bySlot = R.records[party], nil\n  if type(rec) == \"table\" then\n   bySlot = {}\n   local taken = {}\n   for _, slot in ipairs(R.slots) do\n    for _, row in ipairs(list) do\n     if row.key == rec[slot] and not taken[row] then bySlot[slot] = row; taken[row] = true end\n    end\n    if not bySlot[slot] then bySlot = nil break end\n   end\n   if not bySlot then rec = nil end\n  else\n   rec = nil\n  end\n  bySlot = bySlot or R.autofill(list)\n  local s = { party = party, list = list, bySlot = bySlot, byId = {}, byKey = {}, saved = rec ~= nil, members = {} }\n  for _, slot in ipairs(R.slots) do\n   local row = bySlot[slot]\n   if not row then return nil end\n   row.slot = slot\n   s.byId[row.id] = row\n   s.byKey[row.key] = row\n   s.members[slot] = { guid = row.guid, job = row.job, name = row.name, id = row.id }\n  end\n  return s\n end\n function R.state()\n  if not R.enabled then return nil end\n  local now = os.clock()\n  if not R.cache or now - R.cache.t > 0.5 or now < R.cache.t then R.cache = { t = now, s = R.build() } end\n  return R.cache.s\n end\n function R.current() local s = R.state() if s then return s end local a = anyone() return a and a.current() end\n function R.members() local s = R.state() if s then return s.members end local a = anyone() return a and a.members() end\n function R.idOf(slot)\n  local s = R.state()\n  if s then local row = s.bySlot[slot] return row and row.id end\n  local a = anyone() return a and a.idOf(slot)\n end\n function R.entOf(slot)\n  local s = R.state()\n  if s then\n   local row = s.bySlot[slot]\n   if not row then return nil end\n   local me = TensorCore.mGetPlayer()\n   if me and me.id == row.id then return me end\n   return TensorCore.mGetEntity(row.id)\n  end\n  local a = anyone() return a and a.entOf(slot)\n end\n function R.slotOf(x)\n  local s = R.state()\n  if s then\n   local row = (type(x) == \"number\" and s.byId[x]) or s.byKey[tostring(x)]\n   return row and row.slot\n  end\n  local a = anyone() return a and a.slotOf(x)\n end\n function R.mySlot()\n  local s = R.state()\n  if s then\n   local me = TensorCore.mGetPlayer()\n   local row = me and s.byId[me.id]\n   return row and row.slot\n  end\n  local a = anyone() return a and a.mySlot()\n end\n function R.isReady()\n  local s = R.state()\n  if s then\n   for _, slot in ipairs(R.slots) do if not R.entOf(slot) then return false end end\n   return true\n  end\n  local a = anyone() return a and a.isReady()\n end\n local function recordOf(s)\n  local rec = {}\n  for _, slot in ipairs(R.slots) do rec[slot] = s.bySlot[slot].key end\n  return rec\n end\n local JOBNAME = { [1] = \"Gladiator\", [2] = \"Pugilist\", [3] = \"Marauder\", [4] = \"Lancer\", [5] = \"Archer\", [6] = \"Conjurer\",\n  [7] = \"Thaumaturge\", [19] = \"Paladin\", [20] = \"Monk\", [21] = \"Warrior\", [22] = \"Dragoon\", [23] = \"Bard\", [24] = \"WhiteMage\",\n  [25] = \"BlackMage\", [26] = \"Arcanist\", [27] = \"Summoner\", [28] = \"Scholar\", [29] = \"Rogue\", [30] = \"Ninja\", [31] = \"Machinist\",\n  [32] = \"DarkKnight\", [33] = \"Astrologian\", [34] = \"Samurai\", [35] = \"RedMage\", [36] = \"BlueMage\", [37] = \"Gunbreaker\",\n  [38] = \"Dancer\", [39] = \"Reaper\", [40] = \"Sage\", [41] = \"Viper\", [42] = \"Pictomancer\" }\n local LABEL = { T1 = \"MT\", T2 = \"OT\", H1 = \"H1\", H2 = \"H2\", M1 = \"M1\", M2 = \"M2\", R1 = \"R1\", R2 = \"R2\" }\n -- Job icons ship with the profile: LuaMods\\TensorReactions\\Images\\NAURRoster\\<Job>.png (no addon needed).\n R.icons = {}\n function R.drawIcon(job, size)\n  local path = R.icons[job]\n  if path == nil then\n   local name = JOBNAME[job]\n   path = name and (GetLuaModsPath() .. [[TensorReactions\\Images\\NAURRoster\\]] .. name .. \".png\") or false\n   if path and not FileExists(path) then path = false end\n   R.icons[job] = path\n  end\n  if path then GUI:Image(path, size, size) end\n end\n local function roleColor(slot)\n  local c = slot:sub(1, 1)\n  if c == \"T\" then return 0.45, 0.62, 1.00 elseif c == \"H\" then return 0.40, 0.82, 0.40 end\n  return 0.95, 0.38, 0.38\n end\n local function swap(s, a, b)\n  if not a or not b or a == b then return end\n  local rec = recordOf(s)\n  rec[a], rec[b] = rec[b], rec[a]\n  R.records[s.party] = rec\n  R.save()\n  R.cache = nil\n end\n function R.draw()\n  -- Open once on entering the instance: a new map, or the profile wasn't drawing for a while (we were outside).\n  local now = os.clock()\n  local map = Player and Player.localmapid\n  if map and map ~= R.openedMap then R.show = true end -- v6 (2026-11-13): auto-open only when entering the instance, not after a wipe/reset gap\n  R.openedMap = map or R.openedMap\n  R.lastDraw = now\n  if not R.show then R.drag = nil return end\n  local visible, open = GUI:Begin(\"Party Roster###NAURPartyRoster\", true, GUI.WindowFlags_AlwaysAutoResize)\n  if visible then\n   local s = R.enabled and R.state()\n   GUI:PushStyleVar(GUI.StyleVar_FrameRounding, 6)\n   GUI:PushStyleColor(GUI.Col_Button, 0.20, 0.22, 0.32, 1)\n   GUI:PushStyleColor(GUI.Col_ButtonHovered, 0.20, 0.22, 0.32, 1)\n   GUI:PushStyleColor(GUI.Col_ButtonActive, 0.20, 0.22, 0.32, 1)\n   GUI:Button(\"Roster##NAURRosterPill\")\n   GUI:PopStyleColor(3)\n   GUI:SameLine()\n   if not R.enabled then\n    GUI:Text(\"Off - the draws use Anyone's Party Roster.\")\n   elseif not s then\n    GUI:Text(\"Waiting for 8 party members (Anyone's roster until then).\")\n   elseif s.saved then\n    GUI:Text(\"Saved roster for this party.\")\n   else\n    GUI:Text(\"New party - seated by \" .. (R.inTop() and (R.region .. \" rules\") or \"role\") .. \". Confirm or adjust.\")\n   end\n   local on, onChanged = GUI:Checkbox(\"Use this roster##NAURRosterOn\", R.enabled)\n   if onChanged then R.enabled = on; R.cache = nil; R.save() end\n   if GUI:IsItemHovered() then GUI:SetTooltip(\"Off: the draws use Anyone's Party Roster.\") end\n   GUI:SameLine()\n   if GUI:Button(\"Anyone's roster##NAURRosterAnyone\") and AnyoneCore and AnyoneCore.RosterPopup and AnyoneCore.RosterPopup.openManual then\n    AnyoneCore.RosterPopup.openManual()\n   end\n   if R.inTop() then\n    GUI:PushItemWidth(120)\n    local regionIndex = 1\n    for i, name in ipairs(R.REGIONS) do if name == R.region then regionIndex = i end end\n    local pickedRegion = GUI:Combo(\"Region##NAURRosterRegion\", regionIndex, R.REGIONS)\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"TOP seating for a new party and Default Order. NA: caster R1, physical ranged R2.\\n\"\n     .. \"Elemental, OCE, LDPU, Mana: physical ranged R1 (D3), caster R2 (D4). A confirmed roster keeps its seats.\") end\n    GUI:PopItemWidth()\n    if pickedRegion ~= regionIndex and R.REGIONS[pickedRegion] then R.region = R.REGIONS[pickedRegion]; R.cache = nil; R.save() end\n   end\n   if s then\n    local W, H = 320, 34\n    local mx, my = GUI:GetMousePos()\n    local rects = {}\n    for _, slot in ipairs(R.slots) do\n     local row = s.bySlot[slot]\n     local x, y = GUI:GetCursorScreenPos()\n     rects[slot] = { x, y, x + W, y + H }\n     local over = R.drag and R.drag ~= slot and mx and mx >= x and mx <= x + W and my >= y and my <= y + H\n     local base = (R.drag == slot and 0.24) or (over and 0.30) or 0.14\n     GUI:PushStyleColor(GUI.Col_Button, base, base, base + 0.03, 1)\n     GUI:PushStyleColor(GUI.Col_ButtonHovered, 0.20, 0.20, 0.24, 1)\n     GUI:PushStyleColor(GUI.Col_ButtonActive, 0.24, 0.24, 0.28, 1)\n     GUI:Button(\"##NAURRosterRow\" .. slot, W, H)\n     GUI:PopStyleColor(3)\n     if GUI:IsItemActive() and GUI:IsMouseDragging(0) then R.drag = R.drag or slot end\n     if GUI:IsItemHovered() and not R.drag then GUI:SetTooltip(row.name) end\n     if GUI:IsItemClicked(1) then R.pick = slot; GUI:OpenPopup(\"NAURRosterPick\") end\n     local r, g, b = roleColor(slot)\n     GUI:SetCursorScreenPos(x + 14, y + 9)\n     GUI:TextColored(r, g, b, 1, LABEL[slot])\n     if row.job then\n      GUI:SetCursorScreenPos(x + 50, y + 4)\n      R.drawIcon(row.job, 26)\n     end\n     GUI:SetCursorScreenPos(x + 88, y + 9)\n     GUI:Text(JOBNAME[row.job] or tostring(row.job))\n     GUI:SetCursorScreenPos(x, y + H + 5)\n    end\n    GUI:Dummy(W, 1)\n    if R.drag and not GUI:IsMouseDown(0) then\n     for slot, rc in pairs(rects) do\n      if mx and mx >= rc[1] and mx <= rc[3] and my >= rc[2] and my <= rc[4] then swap(s, R.drag, slot) break end\n     end\n     R.drag = nil\n    end\n    if GUI:BeginPopup(\"NAURRosterPick\") then\n     GUI:Text((LABEL[R.pick] or \"?\") .. \" is:\")\n     for _, row in ipairs(s.list) do\n      local a, c = GUI:Selectable((JOBNAME[row.job] or \"?\") .. \"  \" .. row.name .. \"##NAURPick\" .. row.key, row.slot == R.pick)\n      if (c == nil and a) or c then swap(s, R.pick, row.slot); GUI:CloseCurrentPopup() end\n     end\n     GUI:EndPopup()\n    end\n    if GUI:Button(\"Default Order##NAURRosterAuto\", 104, 26) then R.records[s.party] = nil; R.save(); R.cache = nil end\n    if GUI:IsItemHovered() then GUI:SetTooltip(\"Forget this party's saved roster and seat by role (TOP: by the Region).\") end\n    GUI:SameLine()\n    if GUI:Button(\"Confirm##NAURRosterSave\", 104, 26) then R.records[s.party] = recordOf(s); R.save(); R.cache = nil; R.show = false; R.drag = nil end\n    GUI:SameLine()\n    if GUI:Button(\"Show labels##NAURRosterLabels\", 104, 26) and AnyoneCore and AnyoneCore.addTimedWorldTextOnEnt then\n     for _, slot in ipairs(R.slots) do AnyoneCore.addTimedWorldTextOnEnt(5000, LABEL[slot], s.bySlot[slot].id, 0xFFFFFFFF, true, 1.8, 0.3) end\n    end\n    GUI:TextColored(0.55, 0.55, 0.6, 1, \"Drag a row onto another to swap. Right-click for a direct pick.\")\n   end\n   GUI:PopStyleVar(1)\n  end\n  GUI:End()\n  if open == false then R.show = false; R.drag = nil end\n end\n setmetatable(R, { __index = function(_, k) local a = anyone() return a and a[k] end })\n NAUR_Roster = R\nend\nNAUR_Roster.draw()\n\n-- OnDraw also runs before combat, when the startup update may not have run.\nlocal C=TEA_LPDU_Config\nif not C then\n C={folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]};C.path=C.folder..[[TEA_LPDU_Draws.lua]]\n local values=FileExists(C.path) and FileLoad(C.path) or {};if type(values)~=\"table\" then values={} end\n local changed=false\n for _,key in ipairs({\"autoStillness\",\"autoMotion\",\"autoLB\"}) do if type(values[key])~=\"boolean\" then values[key]=key~=\"autoLB\";changed=true end end\n if values.lbTank~=\"T1\" and values.lbTank~=\"T2\" then values.lbTank=\"T2\";changed=true end\n if type(values.alphaLabels) ~= \"boolean\" then values.alphaLabels = false; changed = true end\n C.values=values\n function C.save() if not FolderExists(C.folder) then FolderCreate(C.folder) end;FileSave(C.path,C.values) end\n TEA_LPDU_Config=C;if changed then C.save() end\nend\n\n-- [2026-11-13] Settings: every value validated against its allowed set once,\n-- saved back only if something was fixed, and mirrored into its own TEA_NAUR_* global that reactions can read directly.\nif C.checked ~= 2 then -- bumped when a setting is added, so the new key gets validated\n local v, fixed = C.values, false\n local function want(key, ok, default) if not ok(v[key]) then v[key] = default; fixed = true end end\n local function isBool(x) return type(x) == \"boolean\" end\n local function oneOf(...) local set = {} for _, s in ipairs({...}) do set[s] = true end return function(x) return set[x] == true end end\n want(\"keepOpen\", isBool, false)\n want(\"autoMotion\", isBool, true)\n want(\"autoStillness\", isBool, true)\n want(\"alphaLabels\", isBool, false)\n want(\"nisiPartnerMode\", oneOf(\"role\", \"spot\"), \"role\")\n want(\"judgmentStyle\", oneOf(\"Subtractive\", \"Exaflares\"), \"Subtractive\")\n want(\"safeAreaStyle\", oneOf(\"auto\", \"subtractive\", \"simple\"), \"auto\")\n want(\"autoThrottlePaean\", isBool, false)\n want(\"autoLB\", isBool, false)\n want(\"lbTank\", oneOf(\"T1\", \"T2\"), \"T2\")\n want(\"holdLastPot\", isBool, false)\n if fixed then C.save() end\n function C.mirror()\n  local x = C.values\n  TEA_NAUR_KeepOpen = x.keepOpen\n  TEA_NAUR_AutoMotion = x.autoMotion\n  TEA_NAUR_AutoStillness = x.autoStillness\n  TEA_NAUR_AlphaLabels = x.alphaLabels\n  TEA_NAUR_NisiPartner = x.nisiPartnerMode\n  TEA_NAUR_JudgmentStyle = x.judgmentStyle\n  TEA_NAUR_SafeAreaStyle = x.safeAreaStyle\n  TEA_NAUR_AutoThrottlePaean = x.autoThrottlePaean\n  TEA_NAUR_AutoLB = x.autoLB\n  TEA_NAUR_LBTank = x.lbTank\n  x.holdLastPot = false -- [2026-11-15] option hidden: always off\n  TEA_NAUR_HoldLastPot = false\n end\n C.mirror()\n C.checked = 2\nend\n\n-- \"Keep this window open\": Disabled = shows before the pull and hides once the fight is under way (timeline past 50 s).\nif not C.values.keepOpen and (TensorReactions_CurrentTimer or 0) > 50 then self.used = true return end\n\nlocal function row(label, tip)\n GUI:Text(label)\n if tip and GUI:IsItemHovered() then GUI:SetTooltip(tip) end\n GUI:SameLine(150)\n GUI:PushItemWidth(140)\nend\nlocal function combo(id, index, items)\n local sel, changed = GUI:Combo(\"##\" .. id, index, items)\n GUI:PopItemWidth()\n return sel, changed\nend\nlocal function setValue(key, value) C.values[key] = value; C.mirror(); C.save() end\nlocal onOff = {\"Enabled\", \"Disabled\"}\nlocal function boolRow(id, label, key, tip)\n row(label, tip)\n local sel, changed = combo(id, C.values[key] and 1 or 2, onOff)\n if changed then setValue(key, sel == 1) end\nend\n\nGUI:SetNextWindowSize(300, 0, GUI.SetCond_Always)\nlocal visible = GUI:Begin(\"TEA NAUR Settings###TEALPDUSettings\", true, GUI.WindowFlags_NoTitleBar + GUI.WindowFlags_NoCollapse + GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n GUI:Text(\"TEA NAUR Settings\")\n GUI:Separator()\n\n boolRow(\"TEANAURKeepOpen\", \"Keep this window open\", \"keepOpen\",\n  \"Enabled: the window stays on screen for the whole fight.\\nDisabled: it shows before the pull and hides once the fight is under way.\")\n\n row(\"Voice callouts\", \"Shared by the TEA, UCOB and UWU NAUR draws. Disabled: callouts stay on screen, no voice.\")\n local tts, ttsChanged = combo(\"NAURTTS\", NAUR_TTS.enabled and 1 or 2, onOff)\n if ttsChanged then NAUR_TTS.enabled = tts == 1; NAUR_TTS.save() end\n\n row(\"Voice\", \"TensorReactions: Minion speaks the callouts. ACT: callouts go out as /echo [Masado's Callout] <text> and cactbot speaks only those lines in ACT's voice (needs the NAUR relay trigger in cactbot's user folder).\")\n local voiceMode, voiceChanged = combo(\"NAURVoiceMode\", NAUR_TTS.mode == \"act\" and 2 or 1, {\"TensorReactions\", \"ACT (cactbot)\"})\n if voiceChanged then NAUR_TTS.mode = voiceMode == 2 and \"act\" or \"tr\"; NAUR_TTS.save() end\n\n if GUI:Button(\"Test voice##NAURVoiceTest\", 138, 0) then NAUR_TTS.shotcall(\"Voice test\", NAUR_TTS.enabled, 2, false) end\n GUI:SameLine(150)\n if GUI:Button(\"Open Party Roster##NAURRoster\", 140, 0) then NAUR_Roster.show = true end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Opens the NAUR party roster (seated by NAUR rules; editable).\") end\n GUI:Separator()\n\n boolRow(\"TEANAURMotion\", \"Ordained Motion\", \"autoMotion\", \"P4 Final Word and Fate Alpha: jumps for you through each Motion check.\")\n boolRow(\"TEANAURStillness\", \"Ordained Stillness\", \"autoStillness\", \"P4: pauses your rotation and stops you moving through each Stillness check.\")\n boolRow(\"TEANAURAlphaLabels\", \"Fate Alpha labels\", \"alphaLabels\", nil)\n\n row(\"First Nisi partner\", \"Role pair: always your NAUR roster partner (M1-MT, M2-Regen, R1-OT, R2-Shield).\\nClock spot: whoever stands on your partner's clock spot after Photon (roster partner if nobody is there).\")\n local nisi, nisiChanged = combo(\"TEANAURNisi\", C.values.nisiPartnerMode == \"spot\" and 2 or 1, {\"Role pair\", \"Clock spot\"})\n if nisiChanged then setValue(\"nisiPartnerMode\", nisi == 2 and \"spot\" or \"role\") end\n\n local judgmentStyles = {\"Subtractive\", \"Exaflares\"}\n row(\"Almighty Judgment\")\n local judg, judgChanged = combo(\"TEANAURJudgment\", C.values.judgmentStyle == \"Exaflares\" and 2 or 1, judgmentStyles)\n if judgChanged then setValue(\"judgmentStyle\", judgmentStyles[judg]) end\n\n local safeKeys = {\"auto\", \"subtractive\", \"simple\"}\n row(\"Safe-area draws\", \"Big green safe areas with the danger cut out need ArgusDraws+. Simple draws only the danger (and small safe spots) instead.\\nAuto: Subtractive when ArgusDraws+ is on, Simple when it is not. Simple also uses the Exaflares style for Almighty Judgment.\")\n local safe, safeChanged = combo(\"TEANAURSafeArea\", (C.values.safeAreaStyle == \"subtractive\" and 2) or (C.values.safeAreaStyle == \"simple\" and 3) or 1, {\"Auto\", \"Subtractive\", \"Simple\"})\n if safeChanged then setValue(\"safeAreaStyle\", safeKeys[safe]) end\n\n -- [2026-11-15] \"Last pot hold (P4)\" row hidden (user: \"doesn't work correctly\"); the value is forced off below.\n\n local player = TensorCore.mGetPlayer()\n if player and player.job == 23 then\n  boolRow(\"TEANAURPaean\", \"Auto-cleanse Throttle\", \"autoThrottlePaean\", nil)\n end\n if player and TensorCore.isTank(player) then\n  boolRow(\"TEANAURAutoLB\", \"Automatic Tank LB\", \"autoLB\", nil)\n  if C.values.autoLB then\n   row(\"Tank LB user\")\n   local tank, tankChanged = combo(\"TEANAURLBTank\", C.values.lbTank == \"T1\" and 1 or 2, {\"T1\", \"T2\"})\n   if tankChanged then setValue(\"lbTank\", tank == 1 and \"T1\" or \"T2\") end\n  end\n end\nend\nif data.naurStyle then data.naurStyle.gui() end\nGUI:End()\nself.used = true\n",
							name = "TEA - Optional automation settings",
							uuid = "f0875a94-0ffe-1944-996f-54c45c3be10b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 13,
				loop = true,
				mechanicTime = 909.1,
				name = "Settings",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 390.9,
				timerStartOffset = -929.09997558594,
				uuid = "635f712e-df1c-cf5a-a910-01711e7f926b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or eventArgs.targetID ~= p.id then\n    self.used = true\n    return\nend\ng.resolved = g.resolved or {}\nlocal t = TensorReactions_CurrentTimer\nlocal key = t < 921 and \"word1\" or (t < 950 and \"word2\" or (t < 992 and \"alpha1\" or \"alpha2\"))\nif g.resolved[key] then\n    self.used = true\n    return\nend\ng.resolved[key] = true\n-- Alpha uses the final Move in cue after the full sequence.\nif key == \"alpha1\" or key == \"alpha2\" then\n    self.used = true\n    return\nend\nNAUR_Shotcall(eventArgs.spellID == 19039 and \"Ordained Motion resolved\" or \"Ordained Stillness resolved\", not (NAUR_TTS and NAUR_TTS.enabled==false), 2, false)\nself.used = true",
							conditions = 
							{
								
								{
									"0e0e017b-a958-29e8-b3c2-9d7fcd27b938",
									true,
								},
							},
							name = "Ordained - Personal resolved call",
							uuid = "e4cbd9b5-5b1f-21b1-91e1-74e94b352f5e",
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
							conditionLua = "return eventArgs.spellID==19039 or eventArgs.spellID==19040",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "0e0e017b-a958-29e8-b3c2-9d7fcd27b938",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 909.1,
				name = "Ordained - Personal resolved call",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 88,
				timerStartOffset = 4,
				uuid = "c60f7778-4e04-7b69-8dc7-6f79a7dbc837",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal C=TEA_LPDU_Config\nif not C then\n C={folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]};C.path=C.folder..[[TEA_LPDU_Draws.lua]]\n local values=FileExists(C.path) and FileLoad(C.path) or {};if type(values)~=\"table\" then values={} end\n local changed=false\n for _,key in ipairs({\"autoStillness\",\"autoMotion\",\"autoLB\"}) do if type(values[key])~=\"boolean\" then values[key]=key~=\"autoLB\";changed=true end end\n if values.lbTank~=\"T1\" and values.lbTank~=\"T2\" then values.lbTank=\"T2\";changed=true end\n if type(values.alphaLabels) ~= \"boolean\" then values.alphaLabels = false; changed = true end\n C.values=values\n function C.save() if not FolderExists(C.folder) then FolderCreate(C.folder) end;FileSave(C.path,C.values) end\n TEA_LPDU_Config=C;if changed then C.save() end\nend\n\nself.used = true",
							name = "Load saved choices",
							uuid = "b73776d2-57c1-8833-878b-9ba80b541f16",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				mechanicTime = 909.1,
				name = "TEA - Load automation settings",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = -859.09997558594,
				timerStartOffset = -929.09997558594,
				uuid = "13867300-9c1c-d154-a25b-c0d0e9c5a7d6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] One single-line box for Final Word's two Ordained countdowns (\"1. ...\" resolves ~916.2, \"2. ...\" ~926.3),\n-- same style as Fate Alpha. The 1st type comes from \"Ordained - Capture Channel Type\" (channel at ~912.3).\n-- [2026-11-15] User: \"still blinking\". Each part is AnyoneCore's own countdown text on you\n-- (addWorldTextCountdownOnEnt, the same as the \"West Stack 2.4\" labels). It is created once and AnyoneCore ticks the\n-- number itself, so nothing is redrawn or re-added; it is only re-created if that part's label changes.\n-- Lines are stacked: 1 on top.\nlocal function show(key, parts, p)\n    local box = data.teaLabelCd or {}\n    data.teaLabelCd = box\n    for n = 1, 3 do\n        local k = key .. n\n        local part, cur = parts[n], box[k]\n        local sig = part and (part.label .. \"@\" .. part.at)\n        local tnow = TensorReactions_CurrentTimer or 0\n        -- Re-create after a replay scrub back, a new pull (timer went back) or a changed label.\n        if cur and (cur.sig ~= sig or not cur.made or tnow < cur.made - 0.3 or tnow > (cur.untilT or 0)) then\n            if cur.uuid then AnyoneCore.removeTimedWorldText(cur.uuid) end\n            box[k] = nil; cur = nil\n        end\n        if part and not cur and p and p.id then\n            local ms = math.floor((part.at - tnow) * 1000)\n            if ms > 0 then\n                box[k] = { sig = sig, made = tnow, untilT = part.at, uuid = AnyoneCore.addWorldTextCountdownOnEnt(ms, p.id, 0xFFFFFFFF, true, 1.35, 3.0 + (3 - n) * 0.45, 0, part.label .. \": \") }\n            end\n        end\n    end\nend\nlocal now = TensorReactions_CurrentTimer or 0\nlocal p = TensorCore.mGetPlayer()\nlocal t = data.teaOrdainedCurrent\nlocal parts = {}\nif p and now >= 912.4 and (t == \"motion\" or t == \"stillness\") then\n    local name = { motion = \"Motion\", stillness = \"Stillness\" }\n    local second = t == \"motion\" and \"stillness\" or \"motion\"\n    if now < 916.2 then parts[#parts + 1] = { label = \"1. \" .. name[t], at = 916.2 } end\n    if now < 926.3 then parts[#parts + 1] = { label = \"2. \" .. name[second], at = 926.3 } end\nend\nshow(\"word\", parts, p)\nself.used = true\n",
							name = "Two countdown labels",
							uuid = "208b73b3-02ba-fbac-b42a-cc2c24618358",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 909.1,
				name = "Final Word - Ordained countdown labels",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 17,
				timerStartOffset = 3,
				uuid = "60820a64-94b3-5259-9327-3c612a6c8846",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [Ordained] Stillness - stop moving (2026-11-12): in the last ~1 s before each Ordained Stillness check, stop the\n-- character whenever it is moving, until the check hits you. Needs \"Ordained Stillness\" = Enabled in TEA NAUR Settings.\n-- It cannot override movement keys you are holding. The rotation pause stays in the \"Stop and Resume\" reactions.\n-- Checks from the 11:50 / 12:17 / 14:01 logs: Final Word 916.2 and 926.4, Fate Alpha 989.8 and 992.8-993.9.\nlocal now = TensorReactions_CurrentTimer or 0\nif now < 915.1 or (now > 927.3 and now < 988.7) or now > 994.7 then return end\nlocal C = TEA_LPDU_Config\nif not (C and C.values and C.values.autoStillness) then return end\nlocal g = data.tea_lpdu_p4\nlocal done = (g and g.resolved) or {}\nlocal key, word, from, to\nif now <= 917.0 then\n    key, word, from, to = \"word1\", data.teaOrdained1 or data.teaOrdainedCurrent, 915.2, 917.0\nelseif now <= 927.2 then\n    key, word, from, to = \"word2\", data.teaOrdained2, 925.4, 927.2\nelseif now <= 990.6 then\n    key, word, from, to = \"alpha1\", data.teaOrdained989Type, 988.8, 990.6\nelse\n    key, word, from, to = \"alpha2\", data.teaOrdained993Type, 992.0, 994.6\nend\nif word ~= \"stillness\" or now < from or now > to or done[key] then return end\nif Player:IsMoving() then Player:Stop() end\nself.used = true\n",
							name = "Stop moving before Stillness checks",
							uuid = "44e48ee8-1b9c-b897-aa3b-9c0b968577e2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 909.1,
				name = "[Ordained] Stillness - stop moving",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 86,
				timerStartOffset = 5,
				uuid = "d949f1f0-0a4d-41db-a33c-52a8a351f8d9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"add retarget at p4 on every stillness so it keep hitting the boss\".\n-- From each Ordained Stillness check (Final Word 916.1 / 926.3, Fate Alpha 989.8 / 993.8) for 4 s: if you are not\n-- targeting the real Perfect Alexander (the targetable 9042 with the most HP), target it again (every 0.3 s at most).\nlocal now = TensorReactions_CurrentTimer or 0\nif now < 915 or (now > 930.5 and now < 988.5) or now > 998 then return end\nlocal CHECKS = { { 916.1, \"word1\" }, { 926.3, \"word2\" }, { 989.8, \"alpha1\" }, { 993.8, \"alpha2\" } }\nlocal words = { word1 = data.teaOrdained1 or data.teaOrdainedCurrent, word2 = data.teaOrdained2,\n    alpha1 = data.teaOrdained989Type, alpha2 = data.teaOrdained993Type }\nlocal g = data.tea_lpdu_p4\nlocal done = (g and g.resolved) or {}\nlocal active = false\nfor _, c in ipairs(CHECKS) do\n    local t = c[1]\n    if words[c[2]] == \"stillness\" and now <= t + 4 and (done[c[2]] or now >= t + 0.3) and now >= t - 1.2 then\n        active = true\n        break\n    end\nend\nif not active then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal boss\nfor _, e in pairs(TensorCore.entityList(\"contentid=9042\") or {}) do\n    if e and e.targetable and e.hp and (e.hp.current or 0) > 0 and (not boss or (e.hp.max or 0) > (boss.hp.max or 0)) then\n        boss = e\n    end\nend\nif not boss then return end\nlocal cur = Player:GetTarget()\nif cur and cur.id == boss.id then return end\nlocal st = data.teaStillRetarget\nif not st then st = {}; data.teaStillRetarget = st end\nlocal real = Now()\nif st.at and real - st.at < 300 then return end\nst.at = real\nPlayer:SetTarget(boss.id)\nself.used = true\n",
							name = "Target Perfect Alexander after Stillness",
							uuid = "c61ae6d8-365e-1598-bfce-758d19b4a175",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 909.1,
				name = "[Ordained] Stillness - retarget boss",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 89,
				timerStartOffset = 5,
				uuid = "c9fe65b0-fc63-feac-868c-4fc59e1345a3",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "PA Guide",
				uuid = "e2e493ca-4e07-b0c7-bfa6-2dc9b8c9f954",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- [PA Guide] shared helpers (NAUR Perfect Alexander toolbox 170875560147661). Spots for every role; mine is green.\nlocal g = data.paGuide or {}\ndata.paGuide = g\nlocal now = TensorReactions_CurrentTimer or 0\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal function fresh(key)\n  local st = g[key]\n  if not st or now < st.last - 1 or now - st.last > 5 then\n    if st and st.labels then for _, id in ipairs(st.labels) do AnyoneCore.removeTimedWorldText(id) end end\n    st = {}\n    g[key] = st\n  end\n  st.last = now\n  return st\nend\nlocal function wm(id, fx, fz)\n  local x, y, z, active = Argus.getWaymarkInfo(id)\n  if active and x then return { x = x, y = y, z = z } end\n  return { x = fx, y = 0, z = fz }\nend\nlocal mineDrawer = TensorCore.getCachedDrawer(0x3300FF00, 0x3300FF00, 0xFF00FF00, 0xFF00FF00, 2)\nlocal otherDrawer = TensorCore.getCachedDrawer(0x22FFFFFF, 0x22FFFFFF, 0xCCFFFFFF, 0xCCFFFFFF, 2)\n-- spots: { {key=, label=, pos=} }, mine: key of my spot (or nil). Labels are placed once per window.\nlocal function drawSpots(st, tag, spots, mine, labelMs)\n  -- [2026-11-12] Only my own spot (user: \"for p5 also only show my own assignment\"); nothing until it is known.\n  local only = {}\n  for _, s in ipairs(spots) do if s.key == mine then only[#only + 1] = s end end\n  spots = only\n  for _, s in ipairs(spots) do\n    local drawer = (s.key == mine) and mineDrawer or otherDrawer\n    drawer:addCircle(s.pos.x, s.pos.y, s.pos.z, 1.5, false, flags)\n  end\n  if st.labelTag ~= tag .. tostring(mine) then\n    if st.labels then for _, id in ipairs(st.labels) do AnyoneCore.removeTimedWorldText(id) end end\n    st.labels = {}\n    st.labelTag = tag .. tostring(mine)\n    for _, s in ipairs(spots) do\n      local id = AnyoneCore.addTimedWorldText(labelMs, s.label, { x = s.pos.x, y = s.pos.y + 1.6, z = s.pos.z },\n        s.key == mine and 0xFF66FF99 or 0xFFFFFFFF, true, s.key == mine and 1.2 or 0.9)\n      if id then st.labels[#st.labels + 1] = id end\n    end\n  end\nend\nlocal function arrowTo(target)\n  local p = TensorCore.mGetPlayer()\n  if not p or not p.pos or not target then return end\n  local dist = TensorCore.getDistance2d(p.pos, target)\n  local tipLength = math.min(3, math.max(1.5, dist * 0.2))\n  local baseLength = dist - tipLength\n  if baseLength > 0.5 then\n    local scale = math.min(1, dist / 15)\n    naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(p.pos.x, p.pos.y, p.pos.z,\n      TensorCore.getHeadingToTarget(p.pos, target), baseLength, math.max(0.5, scale), tipLength, math.max(1.5, 3 * scale), false, flags)\n  end\nend\n\n-- Final Word (toolbox steps 1-2): Light Beacon as far north as possible (r 18.5 at A's x), Dark Beacon on C, everyone\n-- else just in front of C (2.95y, the step 2 group centre). Matches \"[Draw] Final Word Position Arrow\" (changed 2026-11-12 after Divine Retribution).\nlocal st = fresh(\"fw\")\nlocal A = wm(1, 99.5, 86.0)\nlocal C = wm(3, 99.5, 112.5)\nlocal adx = A.x - 100\nlocal spots = {\n  { key = \"light\", label = \"LIGHT BEACON\", pos = { x = A.x, y = A.y, z = 100 - math.sqrt(math.max(0, 18.5 * 18.5 - adx * adx)) } },\n  { key = \"dark\", label = \"DARK BEACON\", pos = C },\n  { key = \"rest\", label = \"EVERYONE ELSE (face north)\", pos = { x = C.x, y = C.y, z = C.z - 2.95 } },\n}\nlocal p = TensorCore.mGetPlayer()\nlocal mine\nif p then\n  if TensorCore.hasBuff(p, 2153) then mine = \"light\"\n  elseif TensorCore.hasBuff(p, 2155) then mine = \"dark\"\n  elseif TensorCore.hasBuff(p, 2152) or TensorCore.hasBuff(p, 2154) then mine = \"rest\" end\nend\ndrawSpots(st, \"fw\", spots, mine, 13000)\nself.used = true\n",
							name = "Show all Final Word spots",
							uuid = "acb3645a-6597-cf17-8f0a-4b649ede0b74",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "PA Guide",
				eventType = 12,
				loop = true,
				mechanicTime = 909.1,
				name = "[PA Guide] Final Word spots",
				timeRange = true,
				timelineIndex = 155,
				timerEndOffset = 12,
				timerStartOffset = -1,
				uuid = "39123085-f0e9-2c1c-b512-0eef5a3181ff",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "d4b790af-d5d8-d5ac-b52b-5913f5a276b2",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "f77718ec-df94-8fee-9b04-30dae3884e8b",
			},
			objectType = "folder",
		},
	},
	[156] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "603d679c-92ee-b930-de17-9ed6b6e4a32c",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "4e2173af-cab2-be74-b9ea-b2fdae5914a9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "P3 - Alexander Prime",
				name = "Ordained Motion-Stillness",
				uuid = "1d438a0b-cf5a-86b8-a655-a7eb96a03007",
			},
			objectType = "folder",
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
									"0300e2b4-f814-05df-87a3-19d6dbe50b31",
									true,
								},
							},
							name = "Stop Everything",
							stopAllActions = true,
							uuid = "907667ce-7934-1ea1-ac5e-82e6d7647865",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"35267d79-01fd-37bd-b0e2-c9529010ddb2",
									true,
								},
							},
							name = "Resume Everything",
							resumeAllActions = true,
							uuid = "24091ed2-634a-7aa5-b87c-4e9b77d09a72",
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
							conditionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoStillness) or data.teaOrdainedCurrent~=\"stillness\" then\n    return false\nend\ng.stillnessHeld = true\nreturn true",
							name = "Auto Stillness enabled",
							uuid = "0300e2b4-f814-05df-87a3-19d6dbe50b31",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "907667ce-7934-1ea1-ac5e-82e6d7647865",
							category = "Action",
							name = "This reaction stopped actions",
							uuid = "35267d79-01fd-37bd-b0e2-c9529010ddb2",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				mechanicTime = 916.1,
				name = "Ordained 916 - Stop and Resume",
				throttleTime = 2700,
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = 1.6,
				timerStartOffset = -2,
				uuid = "2097e17b-f083-6eb8-ae85-9cf9eaec9914",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nif data.teaOrdainedCurrent == \"stillness\" then\n    NAUR_Shotcall(\"Stop. No actions\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nelseif data.teaOrdainedCurrent == \"motion\" then\n    NAUR_Shotcall(\"keep moving\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nend\nself.used = true",
							name = "Shotcall Ordained Type",
							uuid = "74e444cf-363a-336a-8727-b1247a9dd3d9",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				mechanicTime = 916.1,
				name = "Ordained 916 - Shotcall",
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = -1.7999999523163,
				timerStartOffset = -2,
				uuid = "5ecdcd37-ea72-5876-95bd-198cf156578d",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [fix 2026-11-12e] Final Word has two Ordained words: the 1st channel (~912.3) is checked ~916.2, the 2nd channel\n-- (~923.2, the other word in every log so far) is checked ~926.4. This reaction now loops so it records both:\n-- teaOrdained1 / teaOrdained2 hold each word (the 2nd starts as the opposite of the 1st until its own channel is seen).\nlocal id = eventArgs.spellID or eventArgs.channelID\nlocal t = (id == 18559 and \"stillness\") or (id == 18558 and \"motion\") or nil\nif t then\n    local now = TensorReactions_CurrentTimer or 0\n    if now < 919.5 then\n        data.teaOrdained1 = t\n        data.teaOrdained2 = (t == \"motion\") and \"stillness\" or \"motion\"\n    else\n        data.teaOrdained2 = t\n    end\n    data.teaOrdainedCurrent = t\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"a8a1a703-38f7-936a-b948-b7e0117e8f35",
									true,
								},
							},
							name = "Store Ordained Type",
							uuid = "a3329e06-245a-4ab5-94f4-a1fd03967bf2",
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
							conditionLua = "local id = eventArgs.spellID or eventArgs.channelID\nif id ~= 18559 and id ~= 18558 then return false end\nlocal cid = eventArgs.entityContentID\nif cid == nil then local e = TensorCore.mGetEntity(eventArgs.entityID); cid = e and e.contentid end\nreturn cid == 9042",
							name = "BJ Ordained Channel",
							uuid = "a8a1a703-38f7-936a-b948-b7e0117e8f35",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				eventType = 3,
				loop = true,
				mechanicTime = 916.1,
				name = "Ordained - Capture Channel Type",
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = 10,
				timerStartOffset = -5,
				uuid = "28d568ad-c391-1c99-b7e5-0070473b3947",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] Force slidecast (Stillness/Motion): hold TensorDrift's slidecast\n-- from 3 s before this Ordained check until 0.7 s after it, so TensorDrift never stops you to cast mid-Motion/Stillness.\nTensorDrift_SlidecastForceHold = true\ndata.teaDriftHold = true -- the wipe cleanup releases it if the End Slide action never ran\nself.used = true",
							conditions = 
							{
								
								{
									"c3eea4bf-538d-638f-8b9a-77af7dcfb15d",
									true,
								},
							},
							name = "Force Slidecast",
							uuid = "52ba7560-d54b-662d-84bb-4a9bdb9093e0",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorDrift_SlidecastForceHold = false\ndata.teaDriftHold = nil\nself.used = true",
							conditions = 
							{
								
								{
									"c3eea4bf-538d-638f-8b9a-77af7dcfb15d",
									true,
								},
								
								{
									"e6f9cf23-dbb8-12f7-9694-2e1f20d90d93",
									true,
								},
							},
							name = "End Slide",
							uuid = "18264ba0-0c9f-f22e-acbc-c64a15baeb51",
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
							conditionLua = "return TensorDrift_SlidecastForceHold ~= nil",
							dequeueIfLuaFalse = true,
							name = "TensorDrift",
							uuid = "c3eea4bf-538d-638f-8b9a-77af7dcfb15d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "52ba7560-d54b-662d-84bb-4a9bdb9093e0",
							category = "Action",
							name = "Action Used: Force Slidecast",
							uuid = "e6f9cf23-dbb8-12f7-9694-2e1f20d90d93",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				mechanicTime = 916.1,
				name = "Ordained 916 - Force Slidecast (Stillness/Motion)",
				throttleTime = 3700,
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = 1.6,
				timerStartOffset = -3,
				uuid = "d21bab8b-2b00-c0e3-bad4-96c87496c4c4",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "d0afd9de-1ade-0ddd-b6e9-e4ff282d051f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoMotion) or (data.teaOrdained1 or data.teaOrdainedCurrent)~=\"motion\" or (g.resolved and g.resolved[\"word1\"]) then\n    self.used = true\n    return\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.hp or p.hp.current <= 0 then\n    self.used = true\n    return\nend\n-- [2026-11-15] User: \"change the Light Beacon motion to start jumping when reached/almost reach the spot\". The Light\n-- Beacon (2153) runs north to its spot (same spot as \"[Draw] Final Word Position Arrow\": A's x, r 18.5); from 2.5y away\n-- it jumps every 0.7 s until Motion resolves (~916.1) so it keeps \"moving\" while standing on the spot. Everyone else:\n-- one jump in the last 2 s, as before.\nlocal RESOLVE = 916.1\nlocal left = RESOLVE - (TensorReactions_CurrentTimer or 0)\nlocal function jump()\n    -- A caster mid-cast cannot jump: stop the cast first so Motion registers.\n    if ActionList:IsCasting() then ActionList:StopCasting() end\n    p:Jump()\nend\nif TensorCore.hasBuff(p, 2153) then\n    local x, y, z, active = Argus.getWaymarkInfo(1)\n    local A = (active and x) and { x = x, z = z } or { x = 99.5, z = 86 }\n    local dx = A.x - 100\n    local spot = { x = A.x, y = p.pos.y, z = 100 - math.sqrt(math.max(0, 18.5 * 18.5 - dx * dx)) }\n    -- [2026-11-15] User: \"stop my walking and then jump, until it resolved\" (don't carry a running jump into the death\n    -- wall). Once you have reached the spot (within 0.8 y; User: \"make sure I reached the destination first\") until Motion resolves: stop your movement every frame, and once you are standing\n    -- still (< 0.15 y moved in ~0.15 s) jump straight up every 0.7 s. Further in than r 16 a running jump is safe.\n    local r = TensorCore.getDistance2d(p.pos, { x = 100, y = 0, z = 100 })\n    local near = TensorCore.getDistance2d(p.pos, spot) <= 0.8\n    if near and left > -0.2 then Player:StopMovement() end\n    local nowT = Now()\n    local tr = data.teaBeaconTrack\n    if not tr or nowT - tr.t > 150 then\n        data.teaBeaconTrack = { t = nowT, x = p.pos.x, z = p.pos.z, still = tr and (math.abs(p.pos.x - tr.x) + math.abs(p.pos.z - tr.z) < 0.15) }\n        tr = data.teaBeaconTrack\n    end\n    local safe = r < 16 or tr.still\n    if safe and (near or left <= 0.8) then\n        local nowMs = Now()\n        if not data.teaBeaconJumpAt or nowMs >= data.teaBeaconJumpAt then\n            data.teaBeaconJumpAt = nowMs + 700\n            jump()\n        end\n    end\n    return\nend\nif left > 2 then return end\njump()\nself.used = true",
							name = "Ordained - Auto Motion word1",
							uuid = "900b849c-bded-e4ff-a9e9-67bf99fcd11a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 916.1,
				name = "Ordained - Auto Motion word1",
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = 0.69999998807907,
				timerStartOffset = -7,
				uuid = "dc69e360-2f76-2fff-81c6-d4331c8e2b3b",
				version = 2,
			},
		},
	},
	[157] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "e507b371-320b-6775-c226-c2c3c2105181",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P3 - Alexander Prime",
				uuid = "16c9d248-cf34-e0b5-9d75-48ad8a76e61f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "P3 - Alexander Prime",
				name = "Ordained Motion-Stillness",
				uuid = "efb89c05-6833-916a-8263-5d30c7661a1e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [fix 2026-11-12e] Call the 2nd Final Word word (checked ~926.4). It used to read the 1st word and could only say\n-- \"keep moving\", so after Motion -> Stillness it said \"keep moving\" and after Stillness -> Motion it said nothing.\nlocal t = data.teaOrdained2\nlocal tts = not (NAUR_TTS and NAUR_TTS.enabled == false)\nif t == \"stillness\" then\n    NAUR_Shotcall(\"Stop. No actions\", tts, 3, true)\nelseif t == \"motion\" then\n    NAUR_Shotcall(\"keep moving\", tts, 3, true)\nend\nself.used = true\n",
							name = "Shotcall 926 Ordained Type",
							uuid = "1f832c7b-9af6-5626-b615-d92745b7d0c6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				mechanicTime = 926.3,
				name = "Ordained 926 - Shotcall",
				timeRange = true,
				timelineIndex = 157,
				timerEndOffset = -1.7999999523163,
				timerStartOffset = -2,
				uuid = "1d3bfeff-19ba-386a-84c5-639184f53f21",
				version = 2,
			},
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
									"06af1c8a-d86f-8ab0-91ac-7c504899e190",
									true,
								},
								
								{
									"72e0b009-2cb9-f87e-a727-415419b0f1c4",
									true,
								},
							},
							name = "Stop Everything",
							stopAllActions = true,
							uuid = "f6eed7a4-270f-000f-9ef4-38be08ef4c52",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"38a18690-603e-5e55-8e35-dfd5b137152e",
									true,
								},
							},
							name = "Resume Everything",
							resumeAllActions = true,
							uuid = "82fc1bb8-5c98-1e7c-82a8-0626d5bad7ff",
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
							conditionLua = "return data.teaOrdained2 == \"stillness\"",
							name = "926 is Stillness",
							uuid = "06af1c8a-d86f-8ab0-91ac-7c504899e190",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoStillness) or data.teaOrdained2~=\"stillness\" then\n    return false\nend\ng.stillnessHeld = true\nreturn true",
							name = "Auto Stillness enabled",
							uuid = "72e0b009-2cb9-f87e-a727-415419b0f1c4",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "f6eed7a4-270f-000f-9ef4-38be08ef4c52",
							category = "Action",
							name = "This reaction stopped actions",
							uuid = "38a18690-603e-5e55-8e35-dfd5b137152e",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				mechanicTime = 926.3,
				name = "Ordained 926 - Stop and Resume",
				throttleTime = 2700,
				timeRange = true,
				timelineIndex = 157,
				timerEndOffset = 1.6,
				timerStartOffset = -2,
				uuid = "27cb4c37-8db6-93d7-8fbf-da9d915a4730",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] Force slidecast (Stillness/Motion): hold TensorDrift's slidecast\n-- from 3 s before this Ordained check until 0.7 s after it, so TensorDrift never stops you to cast mid-Motion/Stillness.\nTensorDrift_SlidecastForceHold = true\ndata.teaDriftHold = true -- the wipe cleanup releases it if the End Slide action never ran\nself.used = true",
							conditions = 
							{
								
								{
									"e0e9431c-7421-63ca-a043-5f7bfade73bf",
									true,
								},
							},
							name = "Force Slidecast",
							uuid = "0939a502-84df-dbc5-8933-7a782caf2f4a",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorDrift_SlidecastForceHold = false\ndata.teaDriftHold = nil\nself.used = true",
							conditions = 
							{
								
								{
									"e0e9431c-7421-63ca-a043-5f7bfade73bf",
									true,
								},
								
								{
									"5861e0af-72d5-f47c-a1b3-c88c4718569d",
									true,
								},
							},
							name = "End Slide",
							uuid = "8e14fb8d-b9ad-3e07-8d0e-b761b26a9ba8",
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
							conditionLua = "return TensorDrift_SlidecastForceHold ~= nil",
							dequeueIfLuaFalse = true,
							name = "TensorDrift",
							uuid = "e0e9431c-7421-63ca-a043-5f7bfade73bf",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "0939a502-84df-dbc5-8933-7a782caf2f4a",
							category = "Action",
							name = "Action Used: Force Slidecast",
							uuid = "5861e0af-72d5-f47c-a1b3-c88c4718569d",
							version = 3,
						},
					},
				},
				displayPath = "P3 - Alexander Prime/Ordained Motion-Stillness",
				mechanicTime = 926.3,
				name = "Ordained 926 - Force Slidecast (Stillness/Motion)",
				throttleTime = 3700,
				timeRange = true,
				timelineIndex = 157,
				timerEndOffset = 1.6,
				timerStartOffset = -3,
				uuid = "ca02b4f7-c354-609b-97a0-eabacebe7015",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "b8ee37da-4893-e01b-a279-92b8e08cda63",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoMotion) or data.teaOrdained2~=\"motion\" or (g.resolved and g.resolved[\"word2\"]) then\n    self.used = true\n    return\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.hp or p.hp.current <= 0 then\n    self.used = true\n    return\nend\n-- A caster mid-cast cannot jump: stop the cast first so Motion registers.\nif ActionList:IsCasting() then ActionList:StopCasting() end\np:Jump()\nself.used = true",
							name = "Ordained - Auto Motion word2",
							uuid = "303f4e67-1491-ea3e-9072-ae58e770b99f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 926.3,
				name = "Ordained - Auto Motion word2",
				timeRange = true,
				timelineIndex = 157,
				timerEndOffset = 0.69999998807907,
				timerStartOffset = -2,
				uuid = "3d7489ab-a8eb-8083-9c93-5017738fda66",
				version = 2,
			},
		},
	},
	[158] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "ff2568cf-c9f1-7c8c-958a-830b297821e9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal s=g.optical\nif not s then s={};g.optical=s end\nif s.lastCall and Now()-s.lastCall<1000 then self.used=true;return end\ns.lastCall=Now()\nlocal message = eventArgs.spellID == 18570 and \"Spread\" or \"Split stacks west and east\"\nNAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false), 3, false)\nself.used=true",
							conditions = 
							{
								
								{
									"ef318e1f-b834-5d7a-8484-8d0f4eae5682",
									true,
								},
							},
							name = "Opening Optical Sight - Stack or spread call",
							uuid = "af67aa9a-0b13-bc4c-9edd-27d2952a3c02",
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
							conditionLua = "return eventArgs.entityContentID==9042 and (eventArgs.spellID==18570 or eventArgs.spellID==18571)",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "ef318e1f-b834-5d7a-8484-8d0f4eae5682",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 936.5,
				name = "Opening Optical Sight - Stack or spread call",
				timeRange = true,
				timelineIndex = 158,
				timerEndOffset = 10,
				timerStartOffset = -2,
				uuid = "a813491e-6f6d-93ee-8ff9-4366ec717733",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal s=g.optical\nif not s then s={};g.optical=s end\nlocal id = eventArgs.entityID\nlocal player = TensorCore.mGetPlayer()\nlocal inParty = player and player.id == id\nif not inParty then\n for _, member in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n  if member.id == id then inParty = true; break end\n end\nend\nif not inParty then self.used = true; return end\ns.markers=s.markers or {};local key=tostring(eventArgs.markerID)..\":\"..tostring(id)\nif s.markers[key] and Now()-s.markers[key]<1000 then self.used=true;return end\ns.markers[key]=Now()\nlocal isStack = eventArgs.markerID == 62\nlocal previewMs = 5100\nlocal drawer\nif isStack then\n -- Each marker event submits its own green circle, including a marker on you.\n local flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n drawer = TensorCore.getCachedDrawer(\n  0x3000FF00, 0x6000FF00, softc(0xA000FF00), 0xFF00FF00, 2, 0, flags\n )\n local shape = drawer:addTimedCircleOnEnt(previewMs, id, 6, 0, false, true, flags)\n if shape then g.shapes[#g.shapes + 1] = shape end\n s.stacks = s.stacks or {}\n s.stacks[id] = Now() + previewMs\n s.stackTimers = s.stackTimers or {}\n s.stackTimers[id] = g.timer(previewMs, id, \"Stack \")\nelse\n drawer = TensorCore.getCachedDrawer(nil, nil, 0x550000FF, 0xFF0000FF, 2)\n local shape = drawer:addTimedCircleOnEnt(previewMs, id, 6, 0, false, true)\n if shape then g.shapes[#g.shapes + 1] = shape end\n if player and id == player.id then\n  s.spreadUntil = Now() + previewMs\n  s.spreadTarget = nil\n  g.timer(previewMs, id, \"Spread \")\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"55c1ea0d-009b-9fc3-9c3a-e8e7f536bd80",
									true,
								},
							},
							name = "Opening Optical Sight - Following circles and timers",
							uuid = "cfe00f0d-2736-c25e-ae94-9ff0cf51b133",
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
							conditionLua = "return eventArgs.markerID==62 or eventArgs.markerID==139",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "55c1ea0d-009b-9fc3-9c3a-e8e7f536bd80",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 4,
				loop = true,
				mechanicTime = 936.5,
				name = "Opening Optical Sight - Following circles and timers",
				timeRange = true,
				timelineIndex = 158,
				timerEndOffset = 11,
				timerStartOffset = -3,
				uuid = "f664762b-0a8b-6b3e-80e4-70e7a30a9d58",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal s=g.optical\nif not s or not s.spreadUntil or Now()>=s.spreadUntil then self.used=true;return end\nlocal roster=(NAUR_Roster or AnyoneCore.Roster)\nif not roster or not roster.current() or not roster.isReady() then return end\nlocal p=TensorCore.mGetPlayer();if not p or not p.pos then return end\nif not s.spreadTarget then\n s.positions=s.positions or {T1={x=100,y=0,z=88},T2={x=100,y=0,z=112},H1={x=88,y=0,z=100},H2={x=112,y=0,z=100},M1={x=108.485,y=0,z=91.515},M2={x=91.515,y=0,z=91.515},R1={x=91.515,y=0,z=108.485},R2={x=108.485,y=0,z=108.485}}\n s.spreadTarget=s.positions[roster.mySlot()]\nend\nlocal target=s.spreadTarget;if not target then return end\nlocal distance=TensorCore.getDistance2d(p.pos,target)\nif distance>2 then\n naurSty(TensorCore.getStaticDrawer(0xFF00FF00)):addArrow(p.pos.x,p.pos.y,p.pos.z,TensorCore.getHeadingToTarget(p.pos,target),distance-1,0.35,1,1,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
							name = "Opening Optical Sight - Personal spread position",
							uuid = "62c6552a-7644-757f-8fc3-13f44348eed0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 936.5,
				name = "Opening Optical Sight - Personal spread position",
				timeRange = true,
				timelineIndex = 158,
				timerEndOffset = 11,
				timerStartOffset = -3,
				uuid = "cc098191-f788-c735-83a2-60c19d4c0897",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local guidance = data.tea_lpdu_p4\nlocal optical = guidance and guidance.optical\nif not optical or not optical.stacks or optical.stackSidesLabeled then return end\n\nlocal now = Now()\nlocal targets = {}\nfor id, deadline in pairs(optical.stacks) do\n    if deadline - now > 500 then\n        local target = TensorCore.mGetEntity(id)\n        if not target or not target.pos then return end\n        targets[#targets + 1] = {id = id, x = target.pos.x, remaining = deadline - now}\n    end\nend\nif #targets ~= 2 then return end\n\n-- Smaller world X is arena west, independent of the camera.\nlocal west, east = targets[1], targets[2]\nif west.x > east.x then west, east = east, west end\nif east.x - west.x < 4 then return end\n\nlocal function labelStack(target, prefix)\n    local previous = optical.stackTimers and optical.stackTimers[target.id]\n    if guidance.timer(target.remaining, target.id, prefix) and previous then\n        AnyoneCore.removeTimedWorldText(previous)\n    end\nend\nlabelStack(west, \"West Stack \")\nlabelStack(east, \"East Stack \")\noptical.stackSidesLabeled = true\nself.used = true\n",
							name = "Name the separated stack timers",
							uuid = "9d036bf3-1699-47d7-bb47-638aebb7b454",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				mechanicTime = 936.5,
				name = "Opening Optical Sight - West and east stack labels",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 158,
				timerEndOffset = 11,
				timerStartOffset = -3,
				uuid = "22d0c32c-65ac-ed2b-88db-7f4057c53c7a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P4",
				uuid = "18694032-12af-aa32-9d68-1182d43be1d4",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] Live text drawn every frame with AnyoneCore.renderWorldText (OnDraw); was timed texts re-added (blinked).\n-- [2026-11-15] User: \"add the stack counts like this to p4 stack\" (like the Incinerating Heat \"x / y in\" count).\nlocal R = 6\nlocal now = Now()\nlocal cs = data.teaP4Count or {}\ndata.teaP4Count = cs\nlocal alive = 0\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nfor _, m in pairs(party) do if m and m.pos and m.hp and (m.hp.current or 0) > 0 then alive = alive + 1 end end\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal function count(tgt, need, key)\n    if not tgt or not tgt.pos then return end\n    local inside = 0\n    for _, m in pairs(party) do\n        if m and m.pos and m.hp and (m.hp.current or 0) > 0 then\n            local dx, dz = m.pos.x - tgt.pos.x, m.pos.z - tgt.pos.z\n            if dx * dx + dz * dz <= R * R then inside = inside + 1 end\n        end\n    end\n    local full = need > 0 and inside >= need\n    TensorCore.getCachedDrawer(nil, nil, 0, full and 0xFF00FF00 or 0xFF00C0FF, 2.5):addCircle(tgt.pos.x, tgt.pos.y, tgt.pos.z, R, false, flags)\n    -- [2026-11-15] No blink: the text follows the stack target and is only re-created when the count changes.\n    local st = cs[key] or {}\n    cs[key] = st\n    local txt = inside .. \" / \" .. need .. \" in\"\n    if st.txt ~= txt or not st.exp or now >= st.exp then -- exp: re-made after it expires (replay scrubs, new pulls)\n        if st.uuid then AnyoneCore.removeTimedWorldText(st.uuid) end\n        st.txt = txt\n        st.exp = now + 14500\n        st.uuid = AnyoneCore.addTimedWorldTextOnEnt(15000, txt, tgt.id, full and 0xFF00FF00 or 0xFF00C0FF, true, 1.6, 3.4)\n    end\nend\n-- Opening Optical Sight: two stack markers (62); each half of the party takes one -> \"x / half in\".\nlocal g = data.tea_lpdu_p4\nlocal s = g and g.optical\nif not s or not s.stacks then return end\nlocal need = math.ceil(alive / 2)\nfor id, untilT in pairs(s.stacks) do\n    if untilT and now < untilT + 300 then count(TensorCore.mGetEntity(id), need, \"optical\" .. id)\n    elseif cs[\"optical\" .. id] and cs[\"optical\" .. id].uuid then AnyoneCore.removeTimedWorldText(cs[\"optical\" .. id].uuid); cs[\"optical\" .. id] = nil end\nend\n",
							name = "Stack circle with live count",
							uuid = "6cbd75f8-97a6-f3df-8372-af5e470c4607",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P4",
				eventType = 12,
				loop = true,
				mechanicTime = 936.5,
				name = "[Draw] P4 Opening Optical Sight stack count",
				timeRange = true,
				timelineIndex = 158,
				timerEndOffset = 11,
				timerStartOffset = -3,
				uuid = "926439a1-0c7a-f868-a1df-00f1f44d33a9",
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
				name = "TEA NAUR DPS Mitigation",
				uuid = "85ec7d7b-b097-23cf-2958-8f85e6678a8b",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
	},
	[161] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "7dab1b86-8df6-95c2-5d37-8d98a97a9496",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "c41add44-77a1-0ffe-b558-28eea5401895",
				version = 2,
			},
			inheritedObjectUUID = "797c844f-77aa-e5ca-8400-fe6cec80df20",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "82a6192c-5afc-bc3b-84ba-c4c66498d686",
				version = 2,
			},
			inheritedObjectUUID = "a0ebec83-ef51-c421-a3e2-c8b1239a3233",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[162] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "8121f375-f75d-6881-2c5e-62bbea756bc5",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[163] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "e2054530-ec31-ba2c-01ff-97ee472155c0",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[164] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "30c1c697-7f70-a35b-1d4f-7d61dc1c1e27",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[165] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "f0d6da5a-39d8-b68e-4324-ad0c7cd48b6a",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[166] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "50692f39-9d0e-cb7d-cf65-c35fd793acc9",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\n-- [2026-11-12] \"Safe-area draws\" (TEA NAUR Settings): Auto = subtractive with ArgusDraws+, Simple without it.\nlocal simple = (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))\nlocal entity = eventArgs and eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\nlocal entityPos = entity and entity.pos\n\nif entityPos then\n    if simple then\n        -- Each Sacrament cross as a normal telegraph (no 40x40 base).\n        TensorCore.getMoogleDrawer():addTimedCross(19000, entityPos.x, entityPos.y, entityPos.z, 100, 16, entityPos.h or eventArgs.heading, 0, false, true)\n        self.used = true\n        return\n    end\n    data.finalWordSafeArea = data.finalWordSafeArea or {}\n    local state = data.finalWordSafeArea\n\n    local occlusionChannel = 0\n\n    if state.occlusionChannel ~= occlusionChannel then\n        state.occlusionChannel = occlusionChannel\n        state.baseDrawer = nil\n        state.occluder = nil\n    end\n\n    local timeout = 19000\n    local green = 0x6000FF00\n    local baseFlags =\n        Argus2.RenderFlags.FLAG_WARP_TERRAIN +\n        Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n    local occludeFlags =\n        Argus2.RenderFlags.FLAG_WARP_TERRAIN +\n        Argus2.RenderFlags.FLAG_OCCLUDE\n\n    if state.baseDrawer == nil then\n        state.baseDrawer = TensorCore.getStaticDrawer(\n            softc(green),\n            1,\n            occlusionChannel,\n            baseFlags\n        )\n        state.occluder = TensorCore.getStaticDrawer(\n            softc(0xFFFFFFFF),\n            0,\n            occlusionChannel,\n            occludeFlags\n        )\n\n        state.baseDrawer:addTimedCenteredRect(\n            timeout,\n            100,\n            entityPos.y,\n            100,\n            40,\n            40,\n            0,\n            0,\n            false,\n            true\n        )\n    end\n\n    state.occluder:addTimedCross(\n        timeout,\n        entityPos.x,\n        entityPos.y,\n        entityPos.z,\n        100,\n        16,\n        entityPos.h or eventArgs.heading,\n        0,\n        false,\n        true\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"04643e72-ce47-0547-917e-a4167cf5eff7",
									true,
								},
								
								{
									"c2375a60-1e8c-5a9b-a145-171f3d542235",
									true,
								},
							},
							endIfUsed = true,
							name = "Draw Final Word subtractive cross",
							uuid = "19062d14-3844-a638-8a4f-14ccd548882a",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "04643e72-ce47-0547-917e-a4167cf5eff7",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 18591,
							name = "Final Word Cross Cast",
							uuid = "c2375a60-1e8c-5a9b-a145-171f3d542235",
							version = 3,
						},
					},
				},
				eventType = 2,
				loop = true,
				mechanicTime = 975.9,
				name = "[Draw] Sacrament x3 Safe Area",
				timeRange = true,
				timelineIndex = 166,
				timerEndOffset = 1.1000000238419,
				timerStartOffset = -1.8999999761581,
				uuid = "60b6942b-6359-cde6-af08-161584cf56e0",
				version = 2,
			},
		},
	},
	[167] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Fate Calibration Alpha",
				uuid = "f615695e-09af-d2f8-8d83-760fbcfa8758",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Fate Calibration Alpha",
				name = "Shotcalls",
				uuid = "6e63ad72-77b3-1393-9f27-0451cdfd4dea",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"9373c768-93d8-79a8-b1fc-eaf0cd3e75c6",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "8586d740-8f08-307a-a869-d7cbd19d0d01",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.assignmentShotcallDone ~= true then\n    state.assignmentShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"2. Nothing\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"9373c768-93d8-79a8-b1fc-eaf0cd3e75c6",
									true,
								},
								
								{
									"9d5c16bb-3312-9944-8b21-c1b735d5a420",
									true,
								},
							},
							name = "Shotcall - 2. Nothing",
							uuid = "b944b6fa-8bc3-3571-9892-0edbd5634a3e",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "9373c768-93d8-79a8-b1fc-eaf0cd3e75c6",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = data.fateAlpha\nreturn s ~= nil and s.assignment == \"Nothing\" and eventArgs.spellID == 18596",
							dequeueIfLuaFalse = true,
							name = "Our Nothing",
							uuid = "9d5c16bb-3312-9944-8b21-c1b735d5a420",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 2 Nothing",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "cd3702ad-93c1-fa1b-8795-6834e8976166",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"d637f7d2-d9e6-ef29-b5f7-c9db4960943d",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "ef58af08-e614-2c81-af9f-c21e89f49f64",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.firstShotcallDone ~= true then\n    state.firstShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"1. Motion\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"d637f7d2-d9e6-ef29-b5f7-c9db4960943d",
									true,
								},
								
								{
									"b6739729-27fb-33aa-8d41-0dd10008b6e2",
									true,
								},
							},
							name = "Shotcall - 1. Motion",
							uuid = "4286ad0b-f673-315a-ac02-4bd69297a377",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "d637f7d2-d9e6-ef29-b5f7-c9db4960943d",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Every projection gets the same 1st word, so any 19213 means Motion for us too.\nreturn eventArgs.spellID == 19213",
							dequeueIfLuaFalse = true,
							name = "Our first Motion",
							uuid = "b6739729-27fb-33aa-8d41-0dd10008b6e2",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 1 Motion",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "de97bcd8-7293-2bdc-bc8e-ae9125ca1bbe",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"4ab33035-9467-eea6-af6a-07fc26c64a08",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "1c531ae5-7276-de0b-b686-b70649dfa333",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.thirdShotcallDone ~= true then\n    state.thirdShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"3. Motion\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"4ab33035-9467-eea6-af6a-07fc26c64a08",
									true,
								},
								
								{
									"63ad1f9d-d7a3-3e7a-9299-41ccfa57f19f",
									true,
								},
							},
							name = "Shotcall - 3. Motion",
							uuid = "6caf2587-a798-f45e-8024-0b507e99ba00",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "4ab33035-9467-eea6-af6a-07fc26c64a08",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.spellID == 18585",
							dequeueIfLuaFalse = true,
							name = "Second Motion reveal",
							uuid = "63ad1f9d-d7a3-3e7a-9299-41ccfa57f19f",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 3 Motion",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "185ef935-ea08-09d7-be4b-a7707914569c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"8e55b8c0-901e-d0e9-a496-3f8b488b1344",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "c6e2a5d7-4711-7d07-80fd-313839645ea0",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.firstShotcallDone ~= true then\n    state.firstShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"1. Stillness\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"8e55b8c0-901e-d0e9-a496-3f8b488b1344",
									true,
								},
								
								{
									"d35c0367-8e65-20a7-832a-346969b30fa0",
									true,
								},
							},
							name = "Shotcall - 1. Stillness",
							uuid = "c3bcd898-b70e-85a4-bc0a-dd591e62ec07",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "8e55b8c0-901e-d0e9-a496-3f8b488b1344",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Every projection gets the same 1st word, so any 19214 means Stillness for us too.\nreturn eventArgs.spellID == 19214",
							dequeueIfLuaFalse = true,
							name = "Our first Stillness",
							uuid = "d35c0367-8e65-20a7-832a-346969b30fa0",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 1 Stillness",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "79c062b7-0b95-c034-9b18-61daec6920c9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"8aca5c6f-a5f2-a445-af96-3f5cc259632b",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "d290b1a2-a0ea-f283-9067-721a07098204",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.thirdShotcallDone ~= true then\n    state.thirdShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"3. Stillness\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"8aca5c6f-a5f2-a445-af96-3f5cc259632b",
									true,
								},
								
								{
									"04ce874c-7cc5-072a-bbe1-09e79741097f",
									true,
								},
							},
							name = "Shotcall - 3. Stillness",
							uuid = "b89a8ce1-40df-ca4a-bc4b-209bbcf121ad",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "8aca5c6f-a5f2-a445-af96-3f5cc259632b",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.spellID == 18586",
							dequeueIfLuaFalse = true,
							name = "Second Stillness reveal",
							uuid = "04ce874c-7cc5-072a-bbe1-09e79741097f",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 3 Stillness",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "91898d74-2a7a-c141-9b83-d7288422555c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"adf96dc6-3ff4-fab1-bb3c-8668fe092bcb",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "02ce23a7-008c-e710-89b5-bb0b9e61a7f6",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.assignmentShotcallDone ~= true then\n    state.assignmentShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"2. Defamation\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"adf96dc6-3ff4-fab1-bb3c-8668fe092bcb",
									true,
								},
								
								{
									"635ee900-445c-2c22-b45b-174fa1bc9621",
									true,
								},
							},
							name = "Shotcall - 2. Defamation",
							uuid = "65cdb168-6b31-0a27-ad1a-f248440eb273",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "adf96dc6-3ff4-fab1-bb3c-8668fe092bcb",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = data.fateAlpha\nreturn s ~= nil and s.assignment == \"Defamation\" and (eventArgs.spellID == 18596 or eventArgs.spellID == 18597)",
							dequeueIfLuaFalse = true,
							name = "Our Defamation",
							uuid = "635ee900-445c-2c22-b45b-174fa1bc9621",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 2 Defamation",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "50fb46e7-dcf1-cce7-962b-8aace02b7fd0",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"cffaed13-ed8d-c3c7-9ec8-89795a06189e",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "4ae49bdd-9996-7242-99ae-3e11fe644e4d",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.assignmentShotcallDone ~= true then\n    state.assignmentShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"2. Aggravated Assault\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"cffaed13-ed8d-c3c7-9ec8-89795a06189e",
									true,
								},
								
								{
									"5c4a9d1d-d64b-1cf3-ae20-8bbb133edd90",
									true,
								},
							},
							name = "Shotcall - 2. Aggravated Assault",
							uuid = "9ae3605f-fe19-80b4-b83c-959bf00b68ff",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "cffaed13-ed8d-c3c7-9ec8-89795a06189e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = data.fateAlpha\nreturn s ~= nil and s.assignment == \"Aggravated Assault\" and s.myProjection ~= nil and eventArgs.spellID == 18597 and eventArgs.targetID == s.myProjection",
							dequeueIfLuaFalse = true,
							name = "Our Aggravated Assault",
							uuid = "5c4a9d1d-d64b-1cf3-ae20-8bbb133edd90",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 2 Aggravated Assault",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "190a0871-699c-8ff5-a488-85a35c016b68",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true",
							conditions = 
							{
								
								{
									"6e0cc3d3-f89c-1836-9cdf-4797be4352ee",
									true,
								},
							},
							name = "Keep shotcall armed",
							uuid = "08c67ab7-6dce-5203-abd6-e6045e83fa58",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n\nif state.assignmentShotcallDone ~= true then\n    state.assignmentShotcallDone = true\n    local duration = math.max(0.1, 988 - TensorReactions_CurrentTimer)\n    pcall((not (NAUR_TTS and NAUR_TTS.enabled==false)) and NAUR_Say or tostring,\"2. Shared Sentence\",75)\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"6e0cc3d3-f89c-1836-9cdf-4797be4352ee",
									true,
								},
								
								{
									"e7c14e07-fc7e-2ca5-8c4f-f63d98580ef0",
									true,
								},
							},
							name = "Shotcall - 2. Shared Sentence",
							uuid = "aa9ec059-56ab-aab8-874d-2788fda0e7f1",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "6e0cc3d3-f89c-1836-9cdf-4797be4352ee",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local s = data.fateAlpha\nreturn s ~= nil and s.assignment == \"Shared Sentence\" and s.myProjection ~= nil and eventArgs.spellID == 18598 and eventArgs.targetID == s.myProjection",
							dequeueIfLuaFalse = true,
							name = "Our Shared Sentence",
							uuid = "e7c14e07-fc7e-2ca5-8c4f-f63d98580ef0",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Shotcalls",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Call 2 Shared Sentence",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "6675dc8c-481e-d1ba-afe2-680a1c8109ba",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "data.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\nlocal spellID = eventArgs.spellID\n\nlocal function placeSpot()\n    if state.safeDX and state.assignment then\n        local dx = state.safeDX\n        local dz = state.safeDZ\n        local target = state.targetPos or {}\n        state.targetPos = target\n        target.y = 0\n\n        -- NAUR toolbox step 7 board spots (15 px per y), relative to the safe Alexander: Defamation 18.72y toward it;\n        -- Shared + no debuff 18.19y behind and 3.34y left; Aggravated Assault x3 17.24y behind and 2.15y right.\n        if state.assignment == \"Defamation\" then\n            target.x = 100 + 18.72 * dx\n            target.z = 100 + 18.72 * dz\n        elseif state.assignment == \"Aggravated Assault\" then\n            target.x = 100 - 17.24 * dx - 2.15 * dz\n            target.z = 100 - 17.24 * dz + 2.15 * dx\n        else\n            target.x = 100 - 18.19 * dx + 3.34 * dz\n            target.z = 100 - 18.19 * dz - 3.34 * dx\n        end\n    end\nend\n\nif spellID == 18555 then\n    data.fateAlpha = {\n        tetherCount = 0,\n        sacramentCount = 0,\n        sacramentCasters = {}\n    }\n    self.used = true\n    return\nend\n\n-- [2026-12-01] Assignment from the clone casts onto the projections: 18598 Shared Sentence and 3x 18597 Aggravated Assault\n-- hit their projection; Defamation (18596) targets itself, so Defamation = the tethered projection nobody hit. No tether = Nothing.\nif (spellID == 18597 or spellID == 18598) and eventArgs.targetID then\n    state.hit = state.hit or {}\n    if not state.hit[eventArgs.targetID] then\n        state.hit[eventArgs.targetID] = spellID\n        state.hitCount = (state.hitCount or 0) + 1\n    end\n    if state.hitCount >= 4 and state.assignment == nil then\n        local mine = state.myProjection and state.hit[state.myProjection]\n        if mine == 18598 then state.assignment = \"Shared Sentence\"\n        elseif mine == 18597 then state.assignment = \"Aggravated Assault\"\n        elseif state.myProjection then state.assignment = \"Defamation\"\n        else state.assignment = \"Nothing\" end\n        placeSpot()\n    end\nend\n\nif (spellID == 18596 or spellID == 18597 or spellID == 18598)\n    and state.myProjection\n    and eventArgs.targetID == state.myProjection then\n    state.myClone = eventArgs.entityID\nend\n\nif spellID == 18591 then\n    state.sacramentCasters = state.sacramentCasters or {}\n\n    if not state.sacramentCasters[eventArgs.entityID] then\n        state.sacramentCasters[eventArgs.entityID] = true\n        state.sacramentCount = (state.sacramentCount or 0) + 1\n    end\n\n    if state.sacramentCount >= 3 and state.safeDX == nil then\n        if state.findSafeClone == nil then\n            function state.findSafeClone(entityID, mechanicState)\n                if mechanicState.sacramentCasters[entityID] then\n                    return true\n                end\n\n                local entity = TensorCore.mGetEntity(entityID)\n                local pos = entity and entity.pos\n\n                if pos then\n                    local dx = pos.x - 100\n                    local dz = pos.z - 100\n                    local radiusSquared = dx * dx + dz * dz\n\n                    if radiusSquared > 500 and radiusSquared < 625 then\n                        local radius = math.sqrt(radiusSquared)\n                        mechanicState.safeDX = dx / radius\n                        mechanicState.safeDZ = dz / radius\n                        return false\n                    end\n                end\n\n                return true\n            end\n        end\n\n        TensorCore.forEachEntity(\"contentid=9042\", state.findSafeClone, state)\n\n        placeSpot()\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"5434bca6-d7ea-a021-847f-b52c7f5f2fa9",
									true,
								},
							},
							name = "Record Fate Alpha event",
							uuid = "6fdabd16-fdb5-b247-8c34-5730969203f2",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "5434bca6-d7ea-a021-847f-b52c7f5f2fa9",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Safe Spot Tracker",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "53ecaf26-f83a-97dc-91d6-6682b3cff8b7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "Fate Calibration Alpha",
				name = "Ordained",
				uuid = "fb26b576-f6b7-efc6-b689-fc633ff31555",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if eventArgs.spellID == 19214 then\n    data.teaOrdained989Type = \"stillness\"\nelseif eventArgs.spellID == 19213 then\n    data.teaOrdained989Type = \"motion\"\nend\nself.used = true",
							conditions = 
							{
								
								{
									"37b3181b-dae7-4c63-aed2-de39fa3e9327",
									true,
								},
							},
							name = "Store Our 989 Ordained Type",
							uuid = "3aa453fa-18ff-7ef7-8e5b-d9736069ad4d",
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
							conditionLua = "-- Every projection gets the same 1st word (8 casts at ~966.8), so any one tells us ours.\nreturn eventArgs.spellID == 19213 or eventArgs.spellID == 19214",
							dequeueIfLuaFalse = true,
							name = "Our first projection gets Ordained",
							uuid = "37b3181b-dae7-4c63-aed2-de39fa3e9327",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				eventType = 2,
				mechanicTime = 982.6,
				name = "Fate Alpha - Capture 989 Ordained Type",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 13,
				timerStartOffset = -20,
				uuid = "49eec3fa-6f7b-28e2-a26a-61dac1c92046",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if eventArgs.spellID == 18586 then\n    data.teaOrdained993Type = \"stillness\"\nelseif eventArgs.spellID == 18585 then\n    data.teaOrdained993Type = \"motion\"\nend\nself.used = true",
							conditions = 
							{
								
								{
									"ca4c9c4e-692e-46e2-b012-e429c01eee6d",
									true,
								},
							},
							name = "Store Our 993 Ordained Type",
							uuid = "d523fbb2-4c0c-f762-bf3d-512145e60531",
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
							conditionLua = "-- Only 4 of the 8 projections show the 2nd word (~974.9), but its check (~992.8-993.9) hits everyone.\nreturn eventArgs.spellID == 18585 or eventArgs.spellID == 18586",
							dequeueIfLuaFalse = true,
							name = "Our second projection gets Ordained",
							uuid = "ca4c9c4e-692e-46e2-b012-e429c01eee6d",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				eventType = 2,
				mechanicTime = 982.6,
				name = "Fate Alpha - Capture 993 Ordained Type",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 13,
				timerStartOffset = -20,
				uuid = "5d69d2dc-3751-8d8b-803a-96960d352e30",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\ndata.fateAlpha = data.fateAlpha or {}\nlocal state = data.fateAlpha\n-- [2026-12-01] Only 5 players get a projection tether (1 Defamation, 3 Aggravated, 1 Shared), all in one frame,\n-- so tether order/count says nothing. Just remember the tethered projections; Safe Spot Tracker assigns from the clone casts.\nstate.tetherCount = (state.tetherCount or 0) + 1\nstate.tethered = state.tethered or {}\nstate.tethered[eventArgs.newTargetID] = true\nif player and eventArgs.sourceEntityID == player.id then\n    state.myProjection = eventArgs.newTargetID\nend\nself.used = true",
							conditions = 
							{
								
								{
									"b1314324-9264-25b5-9a04-6938039c3d3c",
									true,
								},
							},
							name = "Store tether and assignment",
							uuid = "98af343d-d443-fada-8841-a4c69ab91882",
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
							conditionLua = "return eventArgs.newTetherID == 98",
							dequeueIfLuaFalse = true,
							name = "Projection tether",
							uuid = "b1314324-9264-25b5-9a04-6938039c3d3c",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha",
				eventType = 15,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Track Projection Tethers",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "013458cc-64be-58cf-ae0d-24265e7ae177",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal state = data.fateAlpha\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\nlocal targetPos = state and state.targetPos\n\nif sourcePos and targetPos then\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    local spotDrawer = TensorCore.getCachedDrawer(\n        nil,\n        nil,\n        0xFF00FF00,\n        0xFFFFFFFF,\n        2\n    )\n    spotDrawer:addCircle(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        1,\n        false,\n        Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"eb501148-df25-548f-b01a-520d688a0b95",
									true,
								},
							},
							name = "Draw position arrow",
							uuid = "3e3aba67-2b96-ff16-8833-c24cea6958ff",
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
							conditionLua = "local s = data.fateAlpha\nreturn s ~= nil and s.targetPos ~= nil",
							name = "Position known",
							uuid = "eb501148-df25-548f-b01a-520d688a0b95",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha",
				eventType = 12,
				loop = true,
				mechanicTime = 982.6,
				name = "[Fate Alpha] Position Arrow",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "2f26948c-00da-4466-b930-7f7a3e13cf2c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "442b2bc7-1e33-22b8-b17b-a8d3721d5eaf",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal s=g.alpha\nif not s then s={preview={},lasers={},commands=0};g.alpha=s end\nlocal spell=eventArgs.spellID\nif s.done then self.used=true;return end\nif spell==18859 or spell==18860 then\n if not s.lastCommand or Now()-s.lastCommand>1000 then\n  s.lastCommand=Now();s.commands=s.commands+1\n  if s.commands==1 then NAUR_Shotcall(\"Stay in your spot\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false) end\n end\nelseif spell==18569 and not s.lasers[eventArgs.entityID] then\n s.lasers[eventArgs.entityID]=true;s.laserCount=(s.laserCount or 0)+1\nend\nif s.commands>=2 and (s.laserCount or 0)>=3 then\n s.done=true\n if data.fateAlpha then data.fateAlpha.targetPos={x=100,y=0,z=100} end\n NAUR_Shotcall(\"Move in\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"ee6f1dac-dd5e-2684-9ea1-1d90247961f7",
									true,
								},
							},
							name = "Fate Alpha - Hold and release after lasers",
							uuid = "7c364b9b-99ae-5746-a188-cdb68afab361",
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
							conditionLua = "return eventArgs.spellID==18859 or eventArgs.spellID==18860 or eventArgs.spellID==18569",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "ee6f1dac-dd5e-2684-9ea1-1d90247961f7",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 982.6,
				name = "Fate Alpha - Hold and release after lasers",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 16,
				timerStartOffset = -9,
				uuid = "be42c2c2-239a-ee3a-8162-6800451153bc",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] User: \"p4 make this into one long text box instead of separating them\". Fate Alpha's three countdowns\n-- (\"1. Motion/Stillness\", \"2. <assignment>\", \"3. Motion/Stillness\") are one single-line box, refreshed every update.\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.alphaLabels) then\n    self.used = true\n    return\nend\n-- [2026-11-15] User: \"still blinking\". Each part is AnyoneCore's own countdown text on you\n-- (addWorldTextCountdownOnEnt, the same as the \"West Stack 2.4\" labels). It is created once and AnyoneCore ticks the\n-- number itself, so nothing is redrawn or re-added; it is only re-created if that part's label changes.\n-- Lines are stacked: 1 on top.\nlocal function show(key, parts, p)\n    local box = data.teaLabelCd or {}\n    data.teaLabelCd = box\n    for n = 1, 3 do\n        local k = key .. n\n        local part, cur = parts[n], box[k]\n        local sig = part and (part.label .. \"@\" .. part.at)\n        local tnow = TensorReactions_CurrentTimer or 0\n        -- Re-create after a replay scrub back, a new pull (timer went back) or a changed label.\n        if cur and (cur.sig ~= sig or not cur.made or tnow < cur.made - 0.3 or tnow > (cur.untilT or 0)) then\n            if cur.uuid then AnyoneCore.removeTimedWorldText(cur.uuid) end\n            box[k] = nil; cur = nil\n        end\n        if part and not cur and p and p.id then\n            local ms = math.floor((part.at - tnow) * 1000)\n            if ms > 0 then\n                box[k] = { sig = sig, made = tnow, untilT = part.at, uuid = AnyoneCore.addWorldTextCountdownOnEnt(ms, p.id, 0xFFFFFFFF, true, 1.35, 3.0 + (3 - n) * 0.45, 0, part.label .. \": \") }\n            end\n        end\n    end\nend\nlocal g = data.tea_lpdu_p4 or {}\nlocal p = TensorCore.mGetPlayer()\nlocal assignment = data.fateAlpha\nlocal now = TensorReactions_CurrentTimer or 0\nlocal res = g.resolved or {}\nlocal parts = {}\nlocal function add(n, label, at) if now < at then parts[#parts + 1] = { label = string.format(\"%d. %s\", n, label), at = at } end end\nif data.teaOrdained989Type and not res.alpha1 then add(1, data.teaOrdained989Type == \"motion\" and \"Motion\" or \"Stillness\", 989.8) end\nif assignment and assignment.assignment then add(2, assignment.assignment, 992.8) end\nif data.teaOrdained993Type and not res.alpha2 then add(3, data.teaOrdained993Type == \"motion\" and \"Motion\" or \"Stillness\", 992.9) end\nshow(\"alpha\", parts, p)\nself.used = true\n",
							name = "Fate Alpha - Three live countdown labels",
							uuid = "31e4e277-8417-71e2-8d9b-5845a105f071",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 982.6,
				name = "Fate Alpha - Three live countdown labels",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 13,
				timerStartOffset = -25,
				uuid = "ad29312e-a801-4eff-ae68-0a7013944c66",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "PA Guide",
				uuid = "40d945e6-21c2-c087-bc5d-d798037cf847",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\n-- [PA Guide] shared helpers (NAUR Perfect Alexander toolbox 170875560147661). Spots for every role; mine is green.\nlocal g = data.paGuide or {}\ndata.paGuide = g\nlocal now = TensorReactions_CurrentTimer or 0\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal function fresh(key)\n  local st = g[key]\n  if not st or now < st.last - 1 or now - st.last > 5 then\n    if st and st.labels then for _, id in ipairs(st.labels) do AnyoneCore.removeTimedWorldText(id) end end\n    st = {}\n    g[key] = st\n  end\n  st.last = now\n  return st\nend\nlocal function wm(id, fx, fz)\n  local x, y, z, active = Argus.getWaymarkInfo(id)\n  if active and x then return { x = x, y = y, z = z } end\n  return { x = fx, y = 0, z = fz }\nend\nlocal mineDrawer = TensorCore.getCachedDrawer(0x3300FF00, 0x3300FF00, 0xFF00FF00, 0xFF00FF00, 2)\nlocal otherDrawer = TensorCore.getCachedDrawer(0x22FFFFFF, 0x22FFFFFF, 0xCCFFFFFF, 0xCCFFFFFF, 2)\n-- spots: { {key=, label=, pos=} }, mine: key of my spot (or nil). Labels are placed once per window.\nlocal function drawSpots(st, tag, spots, mine, labelMs)\n  -- [2026-11-12] Only my own spot (user: \"for p5 also only show my own assignment\"); nothing until it is known.\n  local only = {}\n  for _, s in ipairs(spots) do if s.key == mine then only[#only + 1] = s end end\n  spots = only\n  for _, s in ipairs(spots) do\n    local drawer = (s.key == mine) and mineDrawer or otherDrawer\n    drawer:addCircle(s.pos.x, s.pos.y, s.pos.z, 1.5, false, flags)\n  end\n  if st.labelTag ~= tag .. tostring(mine) then\n    if st.labels then for _, id in ipairs(st.labels) do AnyoneCore.removeTimedWorldText(id) end end\n    st.labels = {}\n    st.labelTag = tag .. tostring(mine)\n    for _, s in ipairs(spots) do\n      local id = AnyoneCore.addTimedWorldText(labelMs, s.label, { x = s.pos.x, y = s.pos.y + 1.6, z = s.pos.z },\n        s.key == mine and 0xFF66FF99 or 0xFFFFFFFF, true, s.key == mine and 1.2 or 0.9)\n      if id then st.labels[#st.labels + 1] = id end\n    end\n  end\nend\nlocal function arrowTo(target)\n  local p = TensorCore.mGetPlayer()\n  if not p or not p.pos or not target then return end\n  local dist = TensorCore.getDistance2d(p.pos, target)\n  local tipLength = math.min(3, math.max(1.5, dist * 0.2))\n  local baseLength = dist - tipLength\n  if baseLength > 0.5 then\n    local scale = math.min(1, dist / 15)\n    naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(p.pos.x, p.pos.y, p.pos.z,\n      TensorCore.getHeadingToTarget(p.pos, target), baseLength, math.max(0.5, scale), tipLength, math.max(1.5, 3 * scale), false, flags)\n  end\nend\n\n-- Fate Alpha (toolbox step 7): facing the safe Alexander, Defamation at the wall in front of it; Shared Sentence +\n-- 3x no debuff stack on the LEFT, 3x Aggravated Assault on the RIGHT (same spots as [Fate Alpha] Safe Spot Tracker; NAUR toolbox step 7 board positions).\nlocal fa = data.fateAlpha\nif not fa or not fa.safeDX then self.used = true return end\nlocal st = fresh(\"alpha\")\nlocal dx, dz = fa.safeDX, fa.safeDZ\nlocal spots = {\n  { key = \"Defamation\", label = \"DEFAMATION\", pos = { x = 100 + 18.72 * dx, y = 0, z = 100 + 18.72 * dz } },\n  { key = \"Stack\", label = \"SHARED + NO DEBUFF\", pos = { x = 100 - 18.19 * dx + 3.34 * dz, y = 0, z = 100 - 18.19 * dz - 3.34 * dx } },\n  { key = \"Aggravated Assault\", label = \"AGGRAVATED x3\", pos = { x = 100 - 17.24 * dx - 2.15 * dz, y = 0, z = 100 - 17.24 * dz + 2.15 * dx } },\n}\nlocal a = fa.assignment\nlocal mine = (a == \"Defamation\" or a == \"Aggravated Assault\") and a or (a and \"Stack\" or nil)\ndrawSpots(st, \"alpha\", spots, mine, 12000)\nself.used = true\n",
							name = "Show all Fate Alpha spots",
							uuid = "ebc5f298-7ad0-ea79-9ac5-6f5547b6258a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "PA Guide",
				eventType = 12,
				loop = true,
				mechanicTime = 982.6,
				name = "[PA Guide] Fate Alpha spots",
				timeRange = true,
				timelineIndex = 167,
				timerEndOffset = 20,
				timerStartOffset = -30,
				uuid = "b420f839-8371-6ac1-b38c-8283b60f39a2",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "8358728b-9dc8-5c67-c90e-d6e564e6ea1b",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable 20s",
				uuid = "e3c422c4-3e14-39bf-9da8-992f352a9a77",
				version = 2,
			},
			inheritedObjectUUID = "3022a73a-b889-9abb-89c9-dcf6250e5c99",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable 15s",
				uuid = "ea9d6b32-4b7e-5012-b593-9ef99063c66e",
				version = 2,
			},
			inheritedObjectUUID = "cba25732-2b40-4d9f-9732-7df67cbd6805",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "3ef980ce-8e06-3318-83a3-115844116ef1",
				version = 2,
			},
			inheritedObjectUUID = "35a682a5-c606-d54b-89f2-614a400e2d84",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[169] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Fate Calibration Alpha",
				uuid = "162dc25a-babb-a6d5-bc9b-a33dd6eafed5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Fate Calibration Alpha",
				name = "Ordained",
				uuid = "ded65a3c-8f6d-ae14-89fa-e373d834fc6f",
			},
			objectType = "folder",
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
									"616f7299-82ec-b155-b85a-dbf02305b655",
									true,
								},
								
								{
									"fe33e9f5-29cb-8d62-8328-dd90dd8301e5",
									true,
								},
							},
							name = "Stop Everything for Stillness",
							stopAllActions = true,
							uuid = "071e9504-bf65-46ac-8bdb-bf7bda711f1c",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"4d0107ee-2264-8bbc-b81d-8df143d6213b",
									true,
								},
							},
							name = "Resume Everything after 989 Stillness",
							resumeAllActions = true,
							uuid = "db19362d-118a-aeaa-bcb7-52a522f2ba3e",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if data.teaOrdained989Type == \"stillness\" then\nelseif data.teaOrdained989Type == \"motion\" then\nend\nself.used = true",
							name = "Shotcall 989 Ordained Type",
							uuid = "90bde5ee-0c0f-70de-b496-8bbc1c1c2b94",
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
							conditionLua = "return data.teaOrdained989Type == \"stillness\"",
							dequeueIfLuaFalse = true,
							name = "Our 989 fate is Stillness",
							uuid = "616f7299-82ec-b155-b85a-dbf02305b655",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return data.teaOrdained989Type == \"motion\"",
							dequeueIfLuaFalse = true,
							name = "Our 989 fate is Motion",
							uuid = "ba71fc65-2337-b4db-b4f7-546543d2b8ad",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoStillness) or data.teaOrdained989Type~=\"stillness\" then\n    return false\nend\ng.stillnessHeld = true\nreturn true",
							name = "Auto Stillness enabled",
							uuid = "fe33e9f5-29cb-8d62-8328-dd90dd8301e5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "071e9504-bf65-46ac-8bdb-bf7bda711f1c",
							category = "Action",
							name = "This reaction stopped actions",
							uuid = "4d0107ee-2264-8bbc-b81d-8df143d6213b",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				mechanicTime = 989.8,
				name = "Fate Alpha - Ordained 989 Actions",
				throttleTime = 2900,
				timeRange = true,
				timelineIndex = 169,
				timerEndOffset = 1.2000000476837,
				timerStartOffset = -2,
				uuid = "1bda8ec1-0bfa-c3d4-b924-116310d96bb6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nif data.teaOrdained989Type == \"stillness\" then\n    NAUR_Shotcall(\"Stop. No actions\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nelseif data.teaOrdained989Type == \"motion\" then\n    NAUR_Shotcall(\"keep moving\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nend\nself.used = true",
							name = "Shotcall 989 Ordained Type",
							uuid = "29139eda-d06b-0377-9939-f5a9fc885512",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				mechanicTime = 989.8,
				name = "Fate Alpha - Ordained 989 Shotcall",
				timeRange = true,
				timelineIndex = 169,
				timerEndOffset = -1.8,
				timerStartOffset = -2,
				uuid = "6157d078-8d53-5883-a437-67b3e2492c56",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] Force slidecast (Stillness/Motion): hold TensorDrift's slidecast\n-- from 3 s before this Ordained check until 0.7 s after it, so TensorDrift never stops you to cast mid-Motion/Stillness.\nTensorDrift_SlidecastForceHold = true\ndata.teaDriftHold = true -- the wipe cleanup releases it if the End Slide action never ran\nself.used = true",
							conditions = 
							{
								
								{
									"b2f48407-d4c7-4e99-b099-f0bbf797c9be",
									true,
								},
							},
							name = "Force Slidecast",
							uuid = "9969a151-ab30-f2bc-881e-960bb6e085f7",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorDrift_SlidecastForceHold = false\ndata.teaDriftHold = nil\nself.used = true",
							conditions = 
							{
								
								{
									"b2f48407-d4c7-4e99-b099-f0bbf797c9be",
									true,
								},
								
								{
									"b36958f7-ddee-168c-b434-431721fb42ce",
									true,
								},
							},
							name = "End Slide",
							uuid = "202495ad-d4cb-b3a8-bd52-4dca0c13f4c5",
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
							conditionLua = "return TensorDrift_SlidecastForceHold ~= nil",
							dequeueIfLuaFalse = true,
							name = "TensorDrift",
							uuid = "b2f48407-d4c7-4e99-b099-f0bbf797c9be",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "9969a151-ab30-f2bc-881e-960bb6e085f7",
							category = "Action",
							name = "Action Used: Force Slidecast",
							uuid = "b36958f7-ddee-168c-b434-431721fb42ce",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				mechanicTime = 989.8,
				name = "Fate Alpha - Ordained 989 Force Slidecast (Stillness/Motion)",
				throttleTime = 3700,
				timeRange = true,
				timelineIndex = 169,
				timerEndOffset = 1.6,
				timerStartOffset = -3,
				uuid = "668cecc5-feb8-4193-83fe-21b4ab6c9a5a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "4496306e-16cf-8f11-ab60-c79fcd24db33",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoMotion) or data.teaOrdained989Type~=\"motion\" or (g.resolved and g.resolved[\"alpha1\"]) then\n    self.used = true\n    return\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.hp or p.hp.current <= 0 then\n    self.used = true\n    return\nend\n-- A caster mid-cast cannot jump: stop the cast first so Motion registers.\nif ActionList:IsCasting() then ActionList:StopCasting() end\np:Jump()\nself.used = true",
							name = "Ordained - Auto Motion alpha1",
							uuid = "6572ec81-20ce-d4c4-b096-d9ac14b932cf",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 989.8,
				name = "Ordained - Auto Motion alpha1",
				timeRange = true,
				timelineIndex = 169,
				timerEndOffset = 0.69999998807907,
				timerStartOffset = -1.5,
				uuid = "6546d992-f2c9-f530-aa93-d9fbac4bce0f",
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
				name = "Fate Calibration Alpha",
				uuid = "fcf0f756-ced2-3601-9986-8348a0fc66fa",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Fate Calibration Alpha",
				name = "Ordained",
				uuid = "b8518615-e0bb-3f67-9c40-9de6db7d3ef9",
			},
			objectType = "folder",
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
									"67458d77-0a6c-ab70-b318-9ef502ac366f",
									true,
								},
								
								{
									"cc9aafac-ead1-1f9e-bb97-159fbe7ed961",
									true,
								},
							},
							name = "Stop Everything for 993 Stillness",
							stopAllActions = true,
							uuid = "df94b18e-ced4-c126-83c5-d79d1846b124",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Misc",
							conditions = 
							{
								
								{
									"d449e2e8-6b7e-5de0-85c0-f52a09ee3602",
									true,
								},
							},
							name = "Resume Everything after 993 Stillness",
							resumeAllActions = true,
							uuid = "b77777ac-c0df-1378-9a73-d6c22dfacb91",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if data.teaOrdained993Type == \"stillness\" then\nelseif data.teaOrdained993Type == \"motion\" then\nend\nself.used = true",
							name = "Shotcall 993 Ordained Type",
							uuid = "2a4d7874-1b3b-c72d-8541-c81b42e97b0d",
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
							conditionLua = "return data.teaOrdained993Type == \"stillness\"",
							dequeueIfLuaFalse = true,
							name = "Our 993 fate is Stillness",
							uuid = "67458d77-0a6c-ab70-b318-9ef502ac366f",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return data.teaOrdained993Type == \"motion\"",
							dequeueIfLuaFalse = true,
							name = "Our 993 fate is Motion",
							uuid = "13e97523-f7f4-7dae-b3e5-1bf9dd8062da",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoStillness) or data.teaOrdained993Type~=\"stillness\" then\n    return false\nend\ng.stillnessHeld = true\nreturn true",
							name = "Auto Stillness enabled",
							uuid = "cc9aafac-ead1-1f9e-bb97-159fbe7ed961",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "df94b18e-ced4-c126-83c5-d79d1846b124",
							category = "Action",
							name = "This reaction stopped actions",
							uuid = "d449e2e8-6b7e-5de0-85c0-f52a09ee3602",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				mechanicTime = 993.8,
				name = "Fate Alpha - Ordained 993 Actions",
				throttleTime = 2900,
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 1.2,
				timerStartOffset = -2,
				uuid = "d9abfaf4-0a4a-e08f-b62c-1c4f7da9dbac",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nif data.teaOrdained993Type == \"stillness\" then\n    NAUR_Shotcall(\"Stop. No actions\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nelseif data.teaOrdained993Type == \"motion\" then\n    NAUR_Shotcall(\"keep moving\", not (NAUR_TTS and NAUR_TTS.enabled==false), 3, true)\nend\nself.used = true",
							name = "Shotcall 993 Ordained Type",
							uuid = "d6928352-e93c-e937-a0e7-791febcc1492",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				mechanicTime = 993.8,
				name = "Fate Alpha - Ordained 993 Shotcall",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = -1.8,
				timerStartOffset = -2,
				uuid = "6e2d6b48-0193-735b-a56d-b1b627a618f7",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] Force slidecast (Stillness/Motion): hold TensorDrift's slidecast\n-- from 3 s before this Ordained check until 0.7 s after it, so TensorDrift never stops you to cast mid-Motion/Stillness.\nTensorDrift_SlidecastForceHold = true\ndata.teaDriftHold = true -- the wipe cleanup releases it if the End Slide action never ran\nself.used = true",
							conditions = 
							{
								
								{
									"9c478908-ddad-0b23-8ba8-bd3438d7ff08",
									true,
								},
							},
							name = "Force Slidecast",
							uuid = "4d5e7d16-e2f7-f3f1-9336-9c78742651c7",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "TensorDrift_SlidecastForceHold = false\ndata.teaDriftHold = nil\nself.used = true",
							conditions = 
							{
								
								{
									"9c478908-ddad-0b23-8ba8-bd3438d7ff08",
									true,
								},
								
								{
									"137c37e6-3a7d-ea73-85ff-9def400b677a",
									true,
								},
							},
							name = "End Slide",
							uuid = "3d6428bf-99e3-d7cb-9ba9-727d03bf40c3",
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
							conditionLua = "return TensorDrift_SlidecastForceHold ~= nil",
							dequeueIfLuaFalse = true,
							name = "TensorDrift",
							uuid = "9c478908-ddad-0b23-8ba8-bd3438d7ff08",
							version = 3,
						},
					},
					
					{
						data = 
						{
							actionUUID = "4d5e7d16-e2f7-f3f1-9336-9c78742651c7",
							category = "Action",
							name = "Action Used: Force Slidecast",
							uuid = "137c37e6-3a7d-ea73-85ff-9def400b677a",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Alpha/Ordained",
				mechanicTime = 993.8,
				name = "Fate Alpha - Ordained 993 Force Slidecast (Stillness/Motion)",
				throttleTime = 3700,
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 1.6,
				timerStartOffset = -3,
				uuid = "354b0047-34de-07d4-bcc7-0ae7eb729db1",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "f09d2ff4-b24e-4b85-a13b-6151418115b5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g = data.tea_lpdu_p4\nif not g then\n    g = {texts = {}, shapes = {}};data.tea_lpdu_p4 = g\n    function g.timer(ms, id, prefix, height)\n        if ms <= 0 then\n            return\n        end\n        local uuid = AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms), id, 0xFFFFFFFF, true, 1.35, height or 2.5, 0, prefix)\n        if uuid then\n            g.texts[#g.texts+1] = uuid\n        end\n        return uuid\n    end\nend\nif not (TEA_LPDU_Config and TEA_LPDU_Config.values.autoMotion) or data.teaOrdained993Type~=\"motion\" or (g.resolved and g.resolved[\"alpha2\"]) then\n    self.used = true\n    return\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.hp or p.hp.current <= 0 then\n    self.used = true\n    return\nend\n-- A caster mid-cast cannot jump: stop the cast first so Motion registers.\nif ActionList:IsCasting() then ActionList:StopCasting() end\np:Jump()\nself.used = true",
							name = "Ordained - Auto Motion alpha2",
							uuid = "7970ed96-60fa-c090-a6ad-343b35c8081a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 993.8,
				name = "Ordained - Auto Motion alpha2",
				timeRange = true,
				timelineIndex = 171,
				timerEndOffset = 0.69999998807907,
				timerStartOffset = -2.4000000953674,
				uuid = "6f62b6ad-2748-da2d-8f23-757b5dd58e59",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "c170e627-a888-9c13-37db-076d7aad3f77",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[178] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "31ff6074-b459-1d78-68e8-890a03eba624",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "cd4863c8-dbac-2ff7-b120-4d2585164fd3",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "8b5aadc3-7539-e9c9-993d-887c31e9d67d",
			},
			objectType = "folder",
		},
	},
	[179] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA Bard Optimization",
				uuid = "0af5cb1f-8b88-c623-8a3e-9d05533be08f",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "70e55441-a0f2-1a8d-718c-7af37156b791",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Fate Calibration Beta",
				uuid = "3bc2872e-1f8e-3efa-aa33-752c62d9ccf5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal state = data.fateBeta\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\nlocal targetPos = state and state.targetPos\n\nif sourcePos and targetPos then\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    local spotDrawer = TensorCore.getCachedDrawer(\n        nil,\n        nil,\n        0xFF00FF00,\n        0xFFFFFFFF,\n        2\n    )\n    spotDrawer:addCircle(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        0.5,\n        false,\n        Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"b7566728-1bb1-19d1-ae2a-499249a74eca",
									true,
								},
							},
							name = "Draw position arrow",
							uuid = "0ed53cfd-9375-346a-8666-8f3022c01182",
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
							conditionLua = "local state = data.fateBeta\nreturn state ~= nil and state.targetPos ~= nil",
							name = "Position known",
							uuid = "b7566728-1bb1-19d1-ae2a-499249a74eca",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Beta",
				eventType = 12,
				loop = true,
				mechanicTime = 1032.3,
				name = "[Fate Beta] Position Arrow",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 43.700000762939,
				timerStartOffset = -5,
				uuid = "72b0810f-d804-30ac-a1f4-3ee16a85813a",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal state = data.fateBeta\nlocal spellID = eventArgs.spellID\n\nif state then\n    if spellID == 18590 then\n        if state.donutPos == nil then\n            local caster = TensorCore.mGetEntity(eventArgs.entityID)\n            if caster and caster.pos then\n                state.donutPos = {\n                    x = caster.pos.x,\n                    y = caster.pos.y,\n                    z = caster.pos.z\n                }\n            end\n        end\n    elseif spellID == 18592 or spellID == 18593 then\n        if spellID == 18592 then\n            state.opticalSight = \"Spread\"\n            state.stackDirection = nil\n        else\n            state.opticalSight = \"Stack\"\n            state.stackDirection = state.color == \"Light\" and \"North\" or \"South\"\n        end\n\n    elseif spellID == 18565 then\n        if state.firstArrowCleared ~= true then\n            state.firstArrowCleared = true\n            state.targetPos = nil\n            state.arrowStage = nil\n        end\n    elseif spellID == 18572 or spellID == 18573 then\n        local player = TensorCore.mGetPlayer()\n        if not player then return end\n        local hit = eventArgs.targetID == player.id\n        for _, id in pairs(eventArgs.hitTargets or {}) do\n            if id == player.id then hit = true; break end\n        end\n        if not hit then self.used = true; return end\n        if state.secondArrowStarted ~= true and state.donutPos then\n            state.secondArrowStarted = true\n            state.targetPos = {\n                x = state.donutPos.x,\n                y = state.donutPos.y,\n                z = state.donutPos.z\n            }\n            state.arrowStage = \"second\"\n\n            local duration = math.max(0.1, 1093.6 - TensorReactions_CurrentTimer)\n            NAUR_Shotcall(\"Under donut\", not (NAUR_TTS and NAUR_TTS.enabled==false), duration, true)\n        end\n    elseif spellID == 18566 then\n        state.targetPos = nil\n        state.arrowStage = nil\n        state.finished = true\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"6b35243f-2083-9702-b574-6883263a2a42",
									true,
								},
							},
							name = "Update Beta phase and callout",
							uuid = "b8e72ede-c37b-bbe7-8f47-107cad05e7af",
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
							conditionLua = "local id = eventArgs.spellID\nreturn id == 18590 or id == 18592 or id == 18593 or id == 18565 or id == 18572 or id == 18573 or id == 18566",
							dequeueIfLuaFalse = true,
							name = "Relevant Beta cast",
							uuid = "6b35243f-2083-9702-b574-6883263a2a42",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Beta",
				eventType = 2,
				loop = true,
				mechanicTime = 1032.3,
				name = "[Fate Beta] Track Future Mechanics",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 65,
				timerStartOffset = -5,
				uuid = "56b7ad71-81ec-1bc4-9475-359bcc696c2f",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\ndata.fateBeta = data.fateBeta or {}\nlocal state = data.fateBeta\nlocal player = TensorCore.mGetPlayer()\nlocal now = TensorReactions_CurrentTimer\n\nif state.lastTetherTimer == nil\n    or now < state.lastTetherTimer\n    or now - state.lastTetherTimer > 2\nthen\n    state = {}\n    data.fateBeta = state\nend\n\nstate.lastTetherTimer = now\nstate.tetherCount = (state.tetherCount or 0) + 1\n\nif player and eventArgs.sourceEntityID == player.id then\n    state.myProjection = eventArgs.newTargetID\n    state.myTetherOrder = state.tetherCount\n\n    local reverseIndex = 8 - state.myTetherOrder\n    -- [2026-11-12] NAUR PA toolbox 170875560147661 step 11 spots, read from the board (600 px = 40 y, 15 px per y),\n    -- relative to the 2 marker (fallback: its board spot 114.0, 99.6). Light roles 3/5/7 are Shared Sentence /\n    -- House Arrest / Restraining Order (projection tethers 28 HA and 29 RO, and the 18598 cast, matched this order in\n    -- the 12:17 and 14:01 logs).\n    local assignments = {\n        [0] = { role = \"Dark Beacon\", detail = \"Dark Beacon\", color = \"Dark\", dx = 0, dz = 0, call = \"Dark beacon - center of 2\" },\n        [1] = { role = \"Light Beacon\", detail = \"Light Beacon\", color = \"Light\", x = 92.73, z = 83.80, call = \"Light beacon - northwest of A on the dot\" },\n        [2] = { role = \"Dark Nothing\", detail = \"Dark Nothing\", color = \"Dark\", dx = -2.13, dz = 0.20, call = \"Dark no tether - west side of 2\" },\n        [3] = { role = \"Light Follow\", detail = \"Light Shared Sentence\", color = \"Light\", dx = 0.00, dz = -2.20, call = \"Light shared stack - north of 2\" },\n        [4] = { role = \"Dark House Arrest\", detail = \"Dark House Arrest\", color = \"Dark\", dx = -0.80, dz = -2.67, call = \"Dark House Arrest - northwest corner of 2\" },\n        [5] = { role = \"Light Follow\", detail = \"Light House Arrest\", color = \"Light\", dx = -0.47, dz = -2.87, call = \"Light House Arrest - north of 2\" },\n        [6] = { role = \"Dark Restraining Order\", detail = \"Dark Restraining Order\", color = \"Dark\", dx = -1.93, dz = 2.47, call = \"Dark Restraining Order - southwest corner of 2\" },\n        [7] = { role = \"Light Follow\", detail = \"Light Restraining Order\", color = \"Light\", dx = -1.27, dz = -1.53, call = \"Light Restraining Order - northwest of 2\" }\n    }\n\n    local assignment = assignments[reverseIndex]\n    if not assignment then\n        self.used = true\n        return\n    end\n    state.assignment = assignment.role\n    state.role = assignment.detail\n    state.color = assignment.color\n\n    if assignment.x then\n        -- NAUR: the arena dot northwest of A, not a waymark.\n        state.targetPos = { x = assignment.x, y = 0, z = assignment.z }\n    else\n        local x, y, z, isActive = Argus.getWaymarkInfo(6)\n        if not (isActive and x and z) then\n            x, y, z = 114.0, 0, 99.6\n        end\n        state.targetPos = { x = x + assignment.dx, y = y or 0, z = z + assignment.dz }\n    end\n    state.lineupPos = { x = state.targetPos.x, y = state.targetPos.y, z = state.targetPos.z }\n\n    state.arrowStage = \"first\"\n\n    if state.assignmentShotcallDone ~= true then\n        state.assignmentShotcallDone = true\n        local duration = 4\n        NAUR_Shotcall(assignment.call, not (NAUR_TTS and NAUR_TTS.enabled==false), duration, true)\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"ef0d2ec9-dd2e-9b79-9153-94bc7baee177",
									true,
								},
							},
							name = "Assign position and callout",
							uuid = "2036a1e0-b864-44e4-ae67-ec12e1eab9bf",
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
							conditionLua = "return eventArgs.newTetherID == 98",
							dequeueIfLuaFalse = true,
							name = "Projection tether",
							uuid = "ef0d2ec9-dd2e-9b79-9153-94bc7baee177",
							version = 3,
						},
					},
				},
				displayPath = "Fate Calibration Beta",
				eventType = 15,
				loop = true,
				mechanicTime = 1032.3,
				name = "[Fate Beta] Track Projection Tethers",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 65,
				timerStartOffset = -5,
				uuid = "e76fb6f8-10e1-dfa5-bda2-97371eb4c657",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "PA Guide",
				uuid = "8d057439-6622-4702-8d03-c5a83082f8a0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\n-- [PA Guide] shared helpers (NAUR Perfect Alexander toolbox 170875560147661). Spots for every role; mine is green.\nlocal g = data.paGuide or {}\ndata.paGuide = g\nlocal now = TensorReactions_CurrentTimer or 0\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal function fresh(key)\n  local st = g[key]\n  if not st or now < st.last - 1 or now - st.last > 5 then\n    if st and st.labels then for _, id in ipairs(st.labels) do AnyoneCore.removeTimedWorldText(id) end end\n    st = {}\n    g[key] = st\n  end\n  st.last = now\n  return st\nend\nlocal function wm(id, fx, fz)\n  local x, y, z, active = Argus.getWaymarkInfo(id)\n  if active and x then return { x = x, y = y, z = z } end\n  return { x = fx, y = 0, z = fz }\nend\nlocal mineDrawer = TensorCore.getCachedDrawer(0x3300FF00, 0x3300FF00, 0xFF00FF00, 0xFF00FF00, 2)\nlocal otherDrawer = TensorCore.getCachedDrawer(0x22FFFFFF, 0x22FFFFFF, 0xCCFFFFFF, 0xCCFFFFFF, 2)\n-- spots: { {key=, label=, pos=} }, mine: key of my spot (or nil). Labels are placed once per window.\nlocal function drawSpots(st, tag, spots, mine, labelMs)\n  -- [2026-11-12] Only my own spot (user: \"for p5 also only show my own assignment\"); nothing until it is known.\n  local only = {}\n  for _, s in ipairs(spots) do if s.key == mine then only[#only + 1] = s end end\n  spots = only\n  for _, s in ipairs(spots) do\n    local drawer = (s.key == mine) and mineDrawer or otherDrawer\n    drawer:addCircle(s.pos.x, s.pos.y, s.pos.z, 1.5, false, flags)\n  end\n  if st.labelTag ~= tag .. tostring(mine) then\n    if st.labels then for _, id in ipairs(st.labels) do AnyoneCore.removeTimedWorldText(id) end end\n    st.labels = {}\n    st.labelTag = tag .. tostring(mine)\n    for _, s in ipairs(spots) do\n      local id = AnyoneCore.addTimedWorldText(labelMs, s.label, { x = s.pos.x, y = s.pos.y + 1.6, z = s.pos.z },\n        s.key == mine and 0xFF66FF99 or 0xFFFFFFFF, true, s.key == mine and 1.2 or 0.9)\n      if id then st.labels[#st.labels + 1] = id end\n    end\n  end\nend\nlocal function arrowTo(target)\n  local p = TensorCore.mGetPlayer()\n  if not p or not p.pos or not target then return end\n  local dist = TensorCore.getDistance2d(p.pos, target)\n  local tipLength = math.min(3, math.max(1.5, dist * 0.2))\n  local baseLength = dist - tipLength\n  if baseLength > 0.5 then\n    local scale = math.min(1, dist / 15)\n    naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(p.pos.x, p.pos.y, p.pos.z,\n      TensorCore.getHeadingToTarget(p.pos, target), baseLength, math.max(0.5, scale), tipLength, math.max(1.5, 3 * scale), false, flags)\n  end\nend\n\n-- Fate Beta (NAUR PA toolbox 170875560147661 steps 11-13; spots read from the board at 15 px per yalm). Before the\n-- march (~1076.5-1080.4 in the 12:17 log): my lineup spot on the 2 marker - the tracker's own spot, so it always\n-- matches the arrow. After it: my exact step-13 spot. Light + Restraining Order takes the north wall (furthest from\n-- Dark + Restraining Order on the south wall; the pair must end > 30y apart), Dark + House Arrest joins the north\n-- group next to Light + House Arrest, the other Light players stack north.\nlocal fb = data.fateBeta\nif not fb or fb.finished or now > 1083.5 then self.used = true return end\nlocal st = fresh(\"beta\")\nlocal role = fb.role or fb.assignment\nlocal LABELS = {\n  [\"Light Beacon\"] = \"LIGHT BEACON\", [\"Dark Beacon\"] = \"DARK BEACON\", [\"Dark Nothing\"] = \"DARK NO TETHER\",\n  [\"Dark House Arrest\"] = \"DARK + HOUSE ARREST\", [\"Dark Restraining Order\"] = \"DARK + RESTRAINING\",\n  [\"Light Shared Sentence\"] = \"LIGHT + SHARED\", [\"Light House Arrest\"] = \"LIGHT + HOUSE ARREST\",\n  [\"Light Restraining Order\"] = \"LIGHT + RESTRAINING\", [\"Light Follow\"] = \"LIGHT\",\n}\nif now < 1076 then\n  local p = fb.lineupPos or fb.targetPos\n  if p and role then\n    drawSpots(st, \"beta1\", { { key = role, label = LABELS[role] or string.upper(role), pos = p } }, role, 25000)\n  end\nelse\n  -- The lineup arrow ([Fate Beta] Position Arrow) would keep pointing back to the 2 marker until J Jump: stop it.\n  if not st.wallStarted then\n    st.wallStarted = true\n    fb.targetPos = nil\n    fb.firstArrowCleared = true\n    local calls = {\n      [\"Light Beacon\"] = \"Into the north stack\", [\"Light Shared Sentence\"] = \"North stack\", [\"Light House Arrest\"] = \"North stack\",\n      [\"Light Restraining Order\"] = \"North wall - in the stack\", [\"Light Follow\"] = \"North stack\",\n      [\"Dark House Arrest\"] = \"North stack\", [\"Dark Nothing\"] = \"West wall\",\n      [\"Dark Restraining Order\"] = \"South wall - all the way\", [\"Dark Beacon\"] = \"East wall\",\n    }\n    if role and calls[role] then NAUR_Shotcall(calls[role], not (NAUR_TTS and NAUR_TTS.enabled == false), 3, true) end\n  end\n  -- Step 13 board spots (game coordinates).\n  local WALL = {\n    [\"Light Restraining Order\"] = { 100.07, 82.13 }, [\"Light Shared Sentence\"] = { 100.60, 84.33 },\n    [\"Light House Arrest\"] = { 100.27, 84.87 }, [\"Light Beacon\"] = { 97.87, 84.20 }, [\"Light Follow\"] = { 100.10, 84.37 },\n    [\"Dark House Arrest\"] = { 99.53, 85.93 }, [\"Dark Restraining Order\"] = { 100.07, 118.07 },\n    [\"Dark Nothing\"] = { 81.87, 99.07 }, [\"Dark Beacon\"] = { 117.60, 99.53 },\n  }\n  local w = role and WALL[role]\n  if w then\n    local pos = { x = w[1], y = 0, z = w[2] }\n    drawSpots(st, \"beta2\", { { key = role, label = LABELS[role] or string.upper(role), pos = pos } }, role, 8000)\n    arrowTo(pos)\n  end\nend\nself.used = true\n",
							name = "Show Fate Beta lineup and wall run",
							uuid = "8ecdc1ac-439d-8958-9229-f82467ae2a22",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "PA Guide",
				eventType = 12,
				loop = true,
				mechanicTime = 1032.3,
				name = "[PA Guide] Fate Beta spots + wall run",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 50,
				timerStartOffset = -5,
				uuid = "333445e3-2ae9-a6f6-a047-984147474efc",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "daf9ac40-337a-ff20-8bcd-33bda4e68751",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "8cca34a7-dc3e-fbe2-a5b5-df7a53ff5d08",
			},
			objectType = "folder",
		},
	},
	[181] = 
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
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal state = data.fateBetaJJump\nlocal entityIDs = state and state.entityIDs\n\nif entityIDs then\n    local party = TensorCore.getEntityGroupList(\"Party\")\n\n    if party then\n        local drawer = TensorCore.getCachedDrawer(\n            nil,\n            nil,\n            softc(0xFF0000FF),\n            0xFF0000FF,\n            2\n        )\n\n        for i = 1, #entityIDs do\n            local source = TensorCore.mGetEntity(entityIDs[i])\n\n            if source and source.pos then\n                local furthestPlayer\n                local furthestDistanceSquared = -1\n\n                for _, member in pairs(party) do\n                    if member and member.pos then\n                        local dx = member.pos.x - source.pos.x\n                        local dz = member.pos.z - source.pos.z\n                        local distanceSquared = dx * dx + dz * dz\n\n                        if distanceSquared > furthestDistanceSquared then\n                            furthestDistanceSquared = distanceSquared\n                            furthestPlayer = member\n                        end\n                    end\n                end\n\n                if furthestPlayer and furthestPlayer.pos then\n                    drawer:addCircle(\n                        furthestPlayer.pos.x,\n                        furthestPlayer.pos.y,\n                        furthestPlayer.pos.z,\n                        10,\n                        false\n                    )\n                end\n            end\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw J Jump furthest target circles",
							uuid = "087e7619-c6c0-14fd-a7bb-24b621f4aa6b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				enabled = false,
				eventType = 12,
				loop = true,
				mechanicTime = 1050.5,
				name = "[Fate Beta] Draw J Jump Furthest Targets",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = 2,
				timerStartOffset = -3,
				uuid = "cebf64ff-573d-6cba-bf68-ab4bcef67de1",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local state = data.fateBetaJJump\nif state == nil then\n    state = {}\n    data.fateBetaJJump = state\nend\n\nstate.entityIDs = state.entityIDs or {}\nlocal entityID = eventArgs.entityID\n\nif entityID then\n    local known = false\n\n    for i = 1, #state.entityIDs do\n        if state.entityIDs[i] == entityID then\n            known = true\n            break\n        end\n    end\n\n    if not known and #state.entityIDs < 3 then\n        state.entityIDs[#state.entityIDs + 1] = entityID\n    end\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"65be29c3-98f6-5056-bf87-ca649072cf9e",
									true,
								},
								
								{
									"d2fa61a9-9bb9-5366-bcbc-fe4c25ec5f08",
									true,
								},
							},
							name = "Save J Jump source entity ID",
							uuid = "1ba99e83-e124-7c4c-8e7c-eb2525d438b1",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "65be29c3-98f6-5056-bf87-ca649072cf9e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 18589,
							name = "J Jump",
							uuid = "d2fa61a9-9bb9-5366-bcbc-fe4c25ec5f08",
							version = 3,
						},
					},
				},
				eventType = 2,
				loop = true,
				mechanicTime = 1050.5,
				name = "[Fate Beta] Track J Jump Sources",
				timeRange = true,
				timelineIndex = 181,
				timerEndOffset = 2,
				timerStartOffset = -3,
				uuid = "408b6b94-b848-b2fa-abe7-3b71baa87b9f",
				version = 2,
			},
		},
	},
	[184] = 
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
							actionLua = "local state = data.fateBeta or {}\ndata.fateBeta = state\nstate.radiantSacramentEntityID = eventArgs.entityID\nself.used = true",
							conditions = 
							{
								
								{
									"90b54cf6-86d5-efee-80ea-092a4dcad078",
									true,
								},
								
								{
									"cae9a57a-9cd1-4cd3-9be1-eed3e1446864",
									true,
								},
							},
							name = "Save Radiant Sacrament source entity ID",
							uuid = "932d4000-f77e-f639-8e7c-b97a90232c2e",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "90b54cf6-86d5-efee-80ea-092a4dcad078",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 18590,
							name = "Radiant Sacrament donut",
							uuid = "cae9a57a-9cd1-4cd3-9be1-eed3e1446864",
							version = 3,
						},
					},
				},
				eventType = 2,
				loop = true,
				mechanicTime = 1061.5,
				name = "[Fate Beta] Track Radiant Sacrament Source",
				timeRange = true,
				timelineIndex = 184,
				timerEndOffset = 2,
				timerStartOffset = -3,
				uuid = "95ffb8af-cda8-df94-a13a-ffbd1beb7e8f",
				version = 2,
			},
		},
	},
	[186] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "6c1518ab-b078-1027-6490-0865bf63cc3b",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable 20s",
				uuid = "6f8adb0a-b3b2-78d5-be82-30c68053571a",
				version = 2,
			},
			inheritedObjectUUID = "d1d6c415-0dd5-6140-b5c8-5d76da6a4eb5",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable 15s",
				uuid = "8bf36df4-85e4-8219-aec0-8fb94f60404b",
				version = 2,
			},
			inheritedObjectUUID = "bf75db8c-8ab4-3a25-9160-eb31170fc44a",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Disable CDs",
				uuid = "4d896c5d-64a4-da43-a14d-7a5f08511a06",
				version = 2,
			},
			inheritedObjectUUID = "9ef55ef3-439a-76e4-9a12-c49dfa5f9c67",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[187] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "e08b2202-0e06-33e9-b98a-285e58ad9316",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User walked into the wall in Fate Beta (13:26 pull): stood on the right lineup spot (NW corner of 2) but faced\n-- north, and the forced march (~1076.5) goes the way you face. NAUR starting positions: \"Dark + Restraining Order:\n-- southwest corner of 2 (aim towards C)\", \"Dark + Nothing: west side of 2 (aim towards D)\", \"Everyone else: northwest\n-- corner of 2 (aim towards A)\". Beacons: no lock. Lock 1074.5 -> 1077.5 (march direction is set at its start).\nlocal acr = TensorCore.API.TensorACR\nif not acr then return end\nlocal st = data.fbFace\nif not st then st = {}; data.fbFace = st end\nlocal now = TensorReactions_CurrentTimer or 0\nlocal p = TensorCore.mGetPlayer()\nlocal dead = not p or not p.hp or (p.hp.current or 0) <= 0\nif now >= 1077.5 or dead then\n    if st.locked then acr.toggleLockFace(false); st.locked = nil end\n    if now >= 1077.5 then st.done = true end\n    return\nend\nif st.done then return end\nlocal fb = data.fateBeta\nlocal role = fb and fb.role\nlocal AIM = { [\"Dark Restraining Order\"] = 3, [\"Dark Nothing\"] = 4, [\"Light Shared Sentence\"] = 1,\n    [\"Light House Arrest\"] = 1, [\"Light Restraining Order\"] = 1, [\"Dark House Arrest\"] = 1 }\nlocal wm = role and AIM[role]\nif not wm or not p.pos then return end\nlocal FALLBACK = { [1] = { 99.5, 86.0 }, [3] = { 99.5, 112.5 }, [4] = { 86.0, 100.0 } }\nlocal x, y, z, active = Argus.getWaymarkInfo(wm)\nlocal tgt = (active and x and z) and { x = x, y = p.pos.y, z = z } or { x = FALLBACK[wm][1], y = p.pos.y, z = FALLBACK[wm][2] }\nif now < 1076.3 or not st.heading then st.heading = TensorCore.getHeadingToTarget(p.pos, tgt) end\nacr.setLockFaceHeading(st.heading)\nif not st.locked then acr.toggleLockFace(true); st.locked = true end\nself.used = true\n",
							name = "Lock facing toward A / C / D",
							uuid = "a5c58bcd-5ef1-c430-a278-c0e95b3568b3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1081.5,
				name = "[Fate Beta] Face your aim marker for the forced march",
				timeRange = true,
				timelineIndex = 187,
				timerEndOffset = -3.5,
				timerStartOffset = -7,
				uuid = "b9085ce9-90a3-b7c3-9a82-c0bc58e9e27f",
				version = 2,
			},
		},
	},
	[188] = 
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
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal state = data.fateBetaJJump\nlocal entityIDs = state and state.entityIDs\n\nif entityIDs then\n    local party = TensorCore.getEntityGroupList(\"Party\")\n\n    if party then\n        local drawer = TensorCore.getCachedDrawer(\n            nil,\n            nil,\n            softc(0xFF0000FF),\n            0xFF0000FF,\n            2\n        )\n\n        for i = 1, #entityIDs do\n            local source = TensorCore.mGetEntity(entityIDs[i])\n\n            if source and source.pos then\n                local furthestPlayer\n                local furthestDistanceSquared = -1\n\n                for _, member in pairs(party) do\n                    if member and member.pos then\n                        local dx = member.pos.x - source.pos.x\n                        local dz = member.pos.z - source.pos.z\n                        local distanceSquared = dx * dx + dz * dz\n\n                        if distanceSquared > furthestDistanceSquared then\n                            furthestDistanceSquared = distanceSquared\n                            furthestPlayer = member\n                        end\n                    end\n                end\n\n                if furthestPlayer and furthestPlayer.pos then\n                    drawer:addCircle(\n                        furthestPlayer.pos.x,\n                        furthestPlayer.pos.y,\n                        furthestPlayer.pos.z,\n                        10,\n                        false\n                    )\n                end\n            end\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw J Jump furthest target circles",
							uuid = "90ff0160-2333-de72-a04f-2e663aaff75b",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				eventType = 12,
				loop = true,
				mechanicTime = 1082.5,
				name = "[Fate Beta] Draw J Jump Furthest Targets",
				timeRange = true,
				timelineIndex = 188,
				timerEndOffset = 0.5,
				timerStartOffset = -3,
				uuid = "68531710-4c25-e5cd-92c1-c2102b111053",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "e3bfa735-ccf0-346a-a34f-7afc65cdeea8",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nif g.betaBaitDone then self.used=true;return end\nlocal s=data.fateBeta;if not s or not s.assignment then return end\nlocal message\nif s.assignment==\"Dark Beacon\" then message=\"Bait jump east\"\nelseif s.assignment == \"Dark Nothing\" then\n    message = \"Bait jump west\"\n    local remainingMs = math.floor((1082.5 - TensorReactions_CurrentTimer) * 1000)\n    if remainingMs > 0 then\n        local drawer = TensorCore.getStaticDrawer(0xFF00FF00)\n        local circle = drawer:addTimedCircle(remainingMs, 81.87, 0, 99.07, 1.2, 0, false, true)\n        if circle then\n            g.westJumpCircle = circle\n            g.shapes[#g.shapes + 1] = circle\n        end\n    end\nelseif s.assignment==\"Dark Restraining Order\" then message=\"Bait jump south\"\nelse message=\"Stack north\" end\nNAUR_Shotcall(message, not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\ng.betaBaitDone=true;self.used=true",
							name = "Fate Beta - Personal jump or stack step",
							uuid = "fb237f1a-96d4-ce11-965b-25c6b852c63e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 1082.5,
				name = "Fate Beta - Personal jump or stack step",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 188,
				timerStartOffset = -5,
				uuid = "e94d9189-b397-9ada-a586-b1d68c29b9ee",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal s=data.fateBeta\nif not s or not s.opticalSight or g.betaReleased then self.used=true;return end\ng.betaJumps=g.betaJumps or {}\nif not g.betaJumps[eventArgs.entityID] then\n g.betaJumps[eventArgs.entityID]=true;g.betaJumpCount=(g.betaJumpCount or 0)+1\nend\nif g.betaJumpCount>=3 then\n g.betaReleased=true\n if g.westJumpCircle then\n  Argus.deleteTimedShape(g.westJumpCircle)\n  g.westJumpCircle = nil\n end\n local call\n if s.opticalSight==\"Spread\" then call=\"Spread\";s.targetPos=nil\n elseif s.color==\"Light\" then call=\"Stack north\";s.targetPos={x=100.10,y=0,z=84.37}\n else call=\"Stack middle\";s.targetPos={x=99.83,y=0,z=99.37} end\n NAUR_Shotcall(call, not (NAUR_TTS and NAUR_TTS.enabled==false),4,false)\nend\nself.used=true",
							conditions = 
							{
								
								{
									"de323fe8-4658-27b7-a875-062135d1bd12",
									true,
								},
							},
							name = "Fate Beta - Release after all jumps",
							uuid = "31f3d06b-6560-7be4-acfd-e58ff427e738",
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
							conditionLua = "return eventArgs.spellID==18565",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "de323fe8-4658-27b7-a875-062135d1bd12",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1082.5,
				name = "Fate Beta - Release after all jumps",
				timeRange = true,
				timelineIndex = 188,
				timerEndOffset = 8,
				timerStartOffset = -1,
				uuid = "eeb66fe3-697e-74a4-a24e-c41a16aee7a3",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "f3debacb-afc8-83b5-8157-d228b2e86ded",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "9652f0f8-260f-9368-a3b1-051e7771868d",
			},
			objectType = "folder",
		},
	},
	[190] = 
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
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal state = data.fateBeta\nlocal timeout = 7000\n\nif state and state.opticalSight == \"Stack\" then\n    -- NAUR toolbox step 15 stack spots: Light north (100.10, 84.37), Dark centre (99.83, 99.37).\n    local ax, ay, az, aActive = 100.10, 0, 84.37, true\n\n    if aActive then\n        local centerX = 99.83\n        local centerY = 0\n        local centerZ = 99.37\n        local greenDrawer = TensorCore.getCachedDrawer(\n            0x6000FF00,\n            0x6000FF00,\n            softc(0xFF00FF00),\n            0xFF00FF00,\n            2\n        )\n        local redDrawer = TensorCore.getCachedDrawer(\n            0x600000FF,\n            0x600000FF,\n            softc(0xFF0000FF),\n            0xFF0000FF,\n            2\n        )\n\n        if state.stackDirection == \"North\" then\n            greenDrawer:addTimedCircle(\n                timeout,\n                ax,\n                ay,\n                az,\n                6,\n                0,\n                false,\n                true\n            )\n            redDrawer:addTimedCircle(\n                timeout,\n                centerX,\n                centerY,\n                centerZ,\n                6,\n                0,\n                false,\n                true\n            )\n        else\n            redDrawer:addTimedCircle(\n                timeout,\n                ax,\n                ay,\n                az,\n                6,\n                0,\n                false,\n                true\n            )\n            greenDrawer:addTimedCircle(\n                timeout,\n                centerX,\n                centerY,\n                centerZ,\n                6,\n                0,\n                false,\n                true\n            )\n        end\n    end\nelseif state and state.opticalSight == \"Spread\" then\n    local party = TensorCore.getEntityGroupList(\"Party\")\n\n    if party then\n        local drawer = TensorCore.getCachedDrawer(\n            0x600000FF,\n            0x600000FF,\n            softc(0xFF0000FF),\n            0xFF0000FF,\n            2\n        )\n\n        for _, member in pairs(party) do\n            if member and member.id then\n                drawer:addTimedCircleOnEnt(\n                    timeout,\n                    member.id,\n                    6,\n                    0,\n                    false,\n                    true\n                )\n            end\n        end\n    end\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Optical Sight timed stack or spread",
							uuid = "3b24c791-d617-7d56-870e-adf69fd10020",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 1088.6,
				name = "[Fate Beta] Draw Optical Sight",
				timeRange = true,
				timelineIndex = 190,
				timerStartOffset = -5,
				uuid = "b56d2826-0515-5276-b21b-13c2ac9c5e20",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "LPDU Guidance",
				uuid = "8670bbf7-0d52-b40a-a826-9808a2fced55",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "53f2ce26-327e-9ebf-a851-912923202cca",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local naurSty = data.naurSty or function(d) return d end\nlocal state = data.fateBeta\nlocal player = TensorCore.mGetPlayer()\nlocal sourcePos = player and player.pos\nlocal targetPos = state and state.arrowStage == \"second\" and state.targetPos\n-- [2026-11-13] state.targetPos is where the Radiant Sacrament clone stood at its projection (18590, ~1061.5); it J Jumps\n-- (~1082.4) before casting, so that spot is stale (13 Nov 10:18: 21 y off, user ran SW and died). Follow the live clone.\nif targetPos and state.radiantSacramentEntityID then\n    local src = TensorCore.mGetEntity(state.radiantSacramentEntityID)\n    if src and src.pos then targetPos = src.pos end\nend\n\nif sourcePos and targetPos then\n    local heading = TensorCore.getHeadingToTarget(sourcePos, targetPos)\n    local totalDistance = TensorCore.getDistance2d(sourcePos, targetPos)\n    local scale = math.min(1, totalDistance / 15)\n    local baseWidth = math.max(0.5, scale)\n    local tipWidth = math.max(1.5, 3 * scale)\n    local tipLength = math.max(2, 3 * scale)\n    local baseLength = totalDistance - tipLength\n\n    if baseLength > 1 then\n        local arrowDrawer = TensorCore.getCachedDrawer(\n            0xFF00FFFF,\n            0xFF0088FF,\n            0xFF0000FF,\n            0xFFFFFFFF,\n            2\n        )\n        naurSty(arrowDrawer):addArrow(\n            sourcePos.x,\n            sourcePos.y,\n            sourcePos.z,\n            heading,\n            baseLength,\n            baseWidth,\n            tipLength,\n            tipWidth,\n            false,\n            Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        )\n    end\n\n    local spotDrawer = TensorCore.getCachedDrawer(\n        nil,\n        nil,\n        0xFF00FF00,\n        0xFFFFFFFF,\n        2\n    )\n    spotDrawer:addCircle(\n        targetPos.x,\n        targetPos.y,\n        targetPos.z,\n        0.5,\n        false,\n        Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\nend\n\nself.used = true",
							name = "Draw arrow to donut safe spot",
							uuid = "7c0d2438-7c36-3418-b5f8-b350bd0ab90a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				eventType = 12,
				loop = true,
				mechanicTime = 1088.6,
				name = "[Fate Beta] Arrow to donut after stack or spread",
				timeRange = true,
				timelineIndex = 190,
				timerEndOffset = 5.4,
				timerStartOffset = -1,
				uuid = "4054bd42-64d5-1356-8732-395019c9ae55",
				version = 2,
			},
		},
	},
	[191] = 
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
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\n-- [2026-11-12] \"Safe-area draws\" (TEA NAUR Settings): Auto = subtractive with ArgusDraws+, Simple without it.\nlocal simple = (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))\nlocal state = data.fateBeta\nlocal entityID = state and state.radiantSacramentEntityID\nlocal source = entityID and TensorCore.mGetEntity(entityID)\n\nif source and source.pos then\n    local timeout = 7000\n    if simple then\n        -- Only the safe spot under the Radiant Sacrament clone (8y), in green.\n        TensorCore.getCachedDrawer(0x3000FF00, nil, 0x3000FF00, 0xDD00FF00, 2):addTimedCircle(timeout, source.pos.x, source.pos.y, source.pos.z, 8, 0, false, true)\n        self.used = true\n        return\n    end\n    local occlusionChannel = 0\n    local baseFlags =\n        Argus2.RenderFlags.FLAG_WARP_TERRAIN +\n        Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n    local occludeFlags =\n        Argus2.RenderFlags.FLAG_WARP_TERRAIN +\n        Argus2.RenderFlags.FLAG_OCCLUDE\n\n    local baseDrawer = TensorCore.getStaticDrawer(\n        0x6000FF00,\n        1,\n        occlusionChannel,\n        baseFlags\n    )\n    local occluder = TensorCore.getStaticDrawer(\n        softc(0xFFFFFFFF),\n        0,\n        occlusionChannel,\n        occludeFlags\n    )\n\n    baseDrawer:addTimedCenteredRect(\n        timeout,\n        100,\n        source.pos.y,\n        100,\n        40,\n        40,\n        0,\n        0,\n        false,\n        true\n    )\n    occluder:addTimedDonut(\n        timeout,\n        source.pos.x,\n        source.pos.y,\n        source.pos.z,\n        8,\n        60,\n        0,\n        false,\n        true\n    )\nend\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Radiant Sacrament green safe area",
							uuid = "fc6e440f-9ca6-79cf-ae51-dc5a00a7a790",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 1093.5,
				name = "[Fate Beta] Draw Radiant Sacrament Safe Area",
				timeRange = true,
				timelineIndex = 191,
				timerEndOffset = 2,
				timerStartOffset = -5,
				uuid = "772780d2-fe33-ddf5-a729-08dee1527919",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "bf8ee1d3-b8d7-7a53-b3b4-7323a50c1b98",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Flourish",
				uuid = "b26715a6-0f6b-19ed-800f-4fd3c1b18f7c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-13] User: \"make sure it will be able to hit any target\". Right when the boss comes back (T..T+5 s): if you\n-- hold a Flourish proc and have no live enemy targeted, target the returning boss once. Universal only targets at 229/845/1099,\n-- nothing at Alexander Prime 511.4 / 600.5 / 674.2.\nlocal KIND = \"pa\"\nlocal st = data.dncFlourishTarget\nif not st then st = {}; data.dncFlourishTarget = st end\nif st[\"r5\"] then return end\nif FFXIV_Common_BotRunning ~= true then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos or not p.hp or (p.hp.current or 0) <= 0 then return end\nlocal proc = false\nfor _, id in ipairs({ 3017, 3018, 1820, 2699 }) do if TensorCore.hasBuff(p, id) then proc = true break end end\nif not proc then return end\nlocal cur = Player:GetTarget()\nif cur and cur.attackable and cur.targetable and cur.hp and (cur.hp.current or 0) > 0 then st[\"r5\"] = true return end\nlocal ids = (KIND == \"bjcc\" and { 9216, 9218 }) or (KIND == \"prime\" and { 9220 }) or { 9042 }\nlocal best, bestScore\nfor _, cid in ipairs(ids) do\n    for _, e in pairs(TensorCore.entityList(\"contentid=\" .. cid) or {}) do\n        if e and e.targetable and e.attackable and e.hp and (e.hp.current or 0) > 0 and e.pos then\n            local score = KIND == \"bjcc\" and TensorCore.getDistance2d(p.pos, e.pos) or -(e.hp.max or 0)\n            if not bestScore or score < bestScore then best, bestScore = e, score end\n        end\n    end\nend\nif not best then return end\nlocal now = Now()\nif st.at and now - st.at < 300 then return end\nst.at = now\nPlayer:SetTarget(best.id)\nself.used = true\n",
							conditions = 
							{
								
								{
									"d8e0249d-d7f5-b959-b05b-f8125522d104",
									true,
								},
							},
							name = "Target returning boss",
							uuid = "92ff5884-d738-60c7-8950-29c0c3af1583",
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
							conditionLua = "return Player and Player.job == 38",
							dequeueIfLuaFalse = true,
							name = "Dancer",
							uuid = "d8e0249d-d7f5-b959-b05b-f8125522d104",
							version = 3,
						},
					},
				},
				displayPath = "DNC/Flourish",
				eventType = 12,
				loop = true,
				mechanicTime = 1093.5,
				name = "[DNC] Target the boss for Flourish procs - PA after Fate Beta 1098.7",
				timeRange = true,
				timelineIndex = 191,
				timerEndOffset = 10.2,
				timerStartOffset = 5.2,
				uuid = "45b402cd-632c-ba0c-9bbf-55bc66066069",
				version = 2,
			},
		},
	},
	[192] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "bb7ede8c-df55-c490-c241-c4ce40de585c",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "Disable CDs for Potion",
				uuid = "536b2a25-5bfc-c16b-bd81-e5b67b9f3625",
				version = 2,
			},
			inheritedObjectUUID = "16cb70b3-431e-94db-b3c9-279917164152",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
	},
	[199] = 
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
							actionLua = "local config = TEA_LPDU_Config\n-- [2026-11-12] Simple safe-area draws (or no ArgusDraws+ on Auto) use the Exaflares style too.\nif config and (config.values.judgmentStyle == \"Exaflares\" or (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))) then\n    self.used = true\n    return\nend\n\nlocal timeout = 17000\nlocal occlusionChannel = 0\nlocal baseFlags =\n    Argus2.RenderFlags.FLAG_WARP_TERRAIN +\n    Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n\nlocal baseDrawer = TensorCore.getStaticDrawer(\n    0x6000FF00,\n    1,\n    occlusionChannel,\n    baseFlags\n)\n\nbaseDrawer:addTimedCenteredRect(\n    timeout,\n    100,\n    0,\n    100,\n    40,\n    40,\n    0,\n    0,\n    false,\n    true\n)\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Almighty Judgment green safe base",
							uuid = "7904c877-6504-c249-8a0d-20cf14992872",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 1130.8,
				name = "[Draw] Almighty Judgment Safe Base",
				timeRange = true,
				timelineIndex = 199,
				timerEndOffset = 1,
				timerStartOffset = -3,
				uuid = "036643e5-330e-ecf4-9da9-9ff6e5781cec",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal spell = eventArgs.spellID\nlocal config = TEA_LPDU_Config\n-- [2026-11-12] Simple safe-area draws (or no ArgusDraws+ on Auto) use the Exaflares style too.\nif config and (config.values.judgmentStyle == \"Exaflares\" or (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))) then\n    self.used = true\n    local source = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\n    if not source or not source.pos then return end\n\n    -- The arena grid has five east-west lanes. Each set has three reveal\n    -- batches, followed by three matching impact batches.\n    local now = Now()\n    local state = data.teaJudgmentExaflares1\n    if not state then\n        if spell ~= 18575 then return end\n        state = {started = now, wave = 0, resolved = 0, lanes = {}}\n        data.teaJudgmentExaflares1 = state\n    end\n    local remaining = 11500 - (now - state.started)\n    if remaining <= 0 then return end\n\n    local pos = source.pos\n    local row = math.floor((pos.z - 84) / 8 + 0.5)\n    local column = math.floor((pos.x - 84) / 8 + 0.5)\n    if row < 0 or row > 4 or column < 0 or column > 4 then return end\n    local lane = state.lanes[row] or {}\n    state.lanes[row] = lane\n\n    if spell == 18575 then\n        if not state.lastReveal or now - state.lastReveal > 1000 then\n            state.wave = state.wave + 1\n        end\n        state.lastReveal = now\n        for _, circle in ipairs(lane) do\n            if circle.column == column then return end\n        end\n        lane[#lane + 1] = {column = column, wave = state.wave, x = pos.x, y = pos.y, z = pos.z}\n    else\n        -- All circles in an impact batch resolve together.\n        if state.lastImpact and now - state.lastImpact < 1000 then return end\n        state.lastImpact = now\n        state.resolved = state.resolved + 1\n    end\n\n    for _, queued in pairs(state.lanes) do\n        local shown = 0\n        for _, circle in ipairs(queued) do\n            local color\n            if circle.wave > state.resolved and shown < 3 then\n                shown = shown + 1\n                local wavesUntilHit = circle.wave - state.resolved\n                if wavesUntilHit == 1 then\n                    color = 0xFF2828FF -- Bright red\n                elseif wavesUntilHit == 2 then\n                    color = 0xA02090FF -- Orange\n                else\n                    color = 0x7800FFFF -- Yellow\n                end\n            end\n            if color ~= circle.color then\n                if circle.shape then Argus.deleteTimedShape(circle.shape) end\n                circle.shape = nil\n                circle.color = color\n                if color then\n                    local drawer = TensorCore.getStaticDrawer(softc(color), 2, 0, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\n                    circle.shape = drawer:addTimedCircle(remaining, circle.x, circle.y, circle.z, 6, 0, false, true)\n                end\n            end\n        end\n    end\n    return\nend\n\n-- The subtractive style only consumes reveal events.\nif spell ~= 18575 then\n    self.used = true\n    return\nend\n\ndata.almighty_judgment = data.almighty_judgment or {}\nlocal state = data.almighty_judgment\nlocal now = Now()\n\nif state.revealStart == nil or (state.lastRevealAt ~= nil and TimeSince(state.lastRevealAt) > 10000) then\n    state.revealStart = now\nend\n\nlocal elapsed = TimeSince(state.revealStart)\nlocal timeout\nlocal delay\n\nif elapsed < 1000 then\n    timeout = 6650\n    delay = 0\nelse\n    timeout = 2100\n    delay = 4550\nend\n\nstate.lastRevealAt = now\n\nlocal source = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\n\nif source and source.pos then\n    local flags = Argus2.RenderFlags.FLAG_WARP_TERRAIN + Argus2.RenderFlags.FLAG_OCCLUDE\n    local drawer = TensorCore.getStaticDrawer(softc(0xFFFFFFFF), 0, 0, flags)\n\n    drawer:addTimedCircle(\n        timeout,\n        source.pos.x,\n        source.pos.y,\n        source.pos.z,\n        6,\n        delay,\n        false,\n        true\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"14161883-03f8-2327-83d9-68ffb4136877",
									true,
								},
								
								{
									"65ceb04e-1ede-327f-a025-635ba42e5698",
									true,
								},
							},
							name = "Draw judgment circles by wave",
							uuid = "b2a467cd-aa95-7c7e-8b8c-3b3e6858e411",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "14161883-03f8-2327-83d9-68ffb4136877",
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
							eventSpellID = 18575,
							name = "Judgment reveal or impact",
							spellIDList = 
							{
								18575,
								18576,
							},
							uuid = "65ceb04e-1ede-327f-a025-635ba42e5698",
							version = 3,
						},
					},
				},
				eventType = 2,
				loop = true,
				mechanicTime = 1130.8,
				name = "[Draw] Almighty Judgment Circles",
				timeRange = true,
				timelineIndex = 199,
				timerEndOffset = 12,
				timerStartOffset = -1,
				uuid = "72d3cd29-d2e2-65da-9ab6-932d07fdd7ee",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "f3970218-801c-c656-9d11-96ff499a5bb5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal key=\"judgment1\"\nlocal s=g[key]\nif not s then s={waves=0,hits=0};g[key]=s end\nif s.done then self.used=true;return end\nif eventArgs.spellID==18575 then\n if not s.lastPreview or Now()-s.lastPreview>1000 then\n  s.waves=s.waves+1;s.lastPreview=Now()\n  if s.waves==1 then\n   g.activeJudgment=s\n   local p=TensorCore.mGetPlayer();if p then s.timer=g.timer(6600,p.id,\"First hit \") end\n   NAUR_Shotcall(\"Find your start spot\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n  elseif s.waves==3 then NAUR_Shotcall(\"Wait\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false) end\n end\nelse\n if not s.lastHit or Now()-s.lastHit>1000 then\n  s.lastHit=Now();s.hits=s.hits+1\n  if s.hits==1 then\n   if s.timer then AnyoneCore.removeTimedWorldText(s.timer);s.timer=nil end\n   NAUR_Shotcall(\"Move together\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n  elseif s.hits==3 then\n   s.done=true;g.activeJudgment=nil\n   if g.grace and Now()<g.grace.deadline then NAUR_Shotcall(\"Stack\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false) end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"6199d6d6-ac43-6dca-a137-9e56accdb258",
									true,
								},
							},
							name = "Judgment - Wait then move 1",
							uuid = "cf561f8a-0610-beeb-95df-8fcfb1e78d12",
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
							conditionLua = "return eventArgs.spellID==18575 or eventArgs.spellID==18576",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "6199d6d6-ac43-6dca-a137-9e56accdb258",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1130.8,
				name = "Judgment - Wait then move 1",
				timeRange = true,
				timelineIndex = 199,
				timerEndOffset = 13,
				timerStartOffset = -1,
				uuid = "1171b3c0-d3f2-bd51-a673-6f1eaa21cee9",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "PA Guide",
				uuid = "441ff790-37a5-6403-bcd7-909beb926a90",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [PA Guide] Almighty Judgment recorder. The arena is a 5x5 grid of 8y cells (centres 84..116). Perfect Alexander\n-- reveals three sets (18575, ~2s apart) and they explode in the same order (18576, ~6.5s after each reveal).\nlocal st = data.paJudg\nlocal now = Now()\nif not st or now - (st.last or 0) > 8000 then\n    st = { sets = {}, setOf = {}, reveals = 0, impacts = 0 }\n    data.paJudg = st\nend\nst.last = now\nlocal e = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then self.used = true return end\nlocal cx = math.floor((e.pos.x - 84) / 8 + 0.5)\nlocal cz = math.floor((e.pos.z - 84) / 8 + 0.5)\nif cx < 0 or cx > 4 or cz < 0 or cz > 4 then self.used = true return end\nlocal key = cx * 10 + cz\nif eventArgs.spellID == 18575 then\n    if not st.lastReveal or now - st.lastReveal > 1000 then\n        st.reveals = st.reveals + 1\n        st.revealAt = st.revealAt or {}\n        st.revealAt[st.reveals] = now -- [2026-11-15] each set explodes ~6.5 s after its reveal\n    end\n    st.lastReveal = now\n    if not st.setOf[key] then\n        st.setOf[key] = st.reveals\n        st.sets[st.reveals] = st.sets[st.reveals] or {}\n        local list = st.sets[st.reveals]\n        list[#list + 1] = { cx = cx, cz = cz }\n    end\nelse\n    if not st.lastImpact or now - st.lastImpact > 1000 then st.impacts = st.impacts + 1 end\n    st.lastImpact = now\nend\nself.used = true\n",
							name = "Record cells",
							uuid = "72bc3765-7b62-2199-8918-791d710d5f35",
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
							conditionLua = "return eventArgs.spellID == 18575 or eventArgs.spellID == 18576",
							dequeueIfLuaFalse = true,
							name = "Judgment reveal or impact",
							uuid = "37504dbc-e0b6-2da2-9ecb-9a8555d6a223",
							version = 3,
						},
					},
				},
				displayPath = "PA Guide",
				eventType = 2,
				loop = true,
				mechanicTime = 1130.8,
				name = "[PA Guide] Judgment 1 recorder",
				timeRange = true,
				timelineIndex = 199,
				timerEndOffset = 13,
				timerStartOffset = -2,
				uuid = "86d41cd9-56de-ef27-b38a-baafd61157f8",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] Live text drawn every frame with AnyoneCore.renderWorldText (OnDraw); was timed texts re-added (blinked).\nlocal naurSty = data.naurSty or function(d) return d end\n-- [PA Guide] Almighty Judgment dodge arrow (like the TOP Exasquare dodge). Sets explode in reveal order A, B, C.\n-- Plan, locked once A and B are revealed: start in the C cell (last to explode) that touches an A cell and is nearest\n-- the party; when A explodes, step into that A cell (the one nearest the arena centre) and stay there for the\n-- Irresistible Grace stack. The move crosses only the shared edge of the two cells.\nlocal st = data.paJudg\nlocal now = Now()\n-- [2026-11-13] Plan from the 2nd reveal: only then is it known which cells explode last. The 1st-reveal plan guessed\n-- wrong in the clear (16:39 Judgment 2 picked 1, the party used 3). Party rule in every log: start on the block cell\n-- that explodes LAST next to one that explodes FIRST, step onto it after the first explosion.\nif not st or st.reveals < 2 or now - (st.last or 0) > 20000 then self.used = true return end\nlocal function centre(cx, cz) return { x = 84 + cx * 8, y = 0, z = 84 + cz * 8 } end\nlocal function setOf(cx, cz)\n    local s = st.setOf[cx * 10 + cz]\n    if s == 1 or s == 2 then return s end\n    return 3 -- sets 1-3 partition the 25 cells, so anything not revealed in 1 or 2 is C\nend\nif not st.plan then\n    -- [2026-11-12] NAUR (wtfdig): \"Use 1/3/4/Center for Trine movement, move only after the first explosion, never\n    -- do a diagonal movement\". Block cells: centre (2,2), 1 = (3,2), 3 = (2,3), 4 = (3,3). Start on the block cell\n    -- that explodes last next to a block cell that explodes first, then step straight onto it. Clear (both\n    -- Judgments): start on 4, step north onto 1. Falls back to the whole grid if the block has no such pair.\n    local BLOCK = { [22] = true, [32] = true, [23] = true, [33] = true }\n    -- [2026-11-13] Start = first of 4, 1, 3, Center that does not explode first (only set A is needed, so the arrow\n    -- shows from the 1st reveal); you leave it right after the first explosion, before the second one.\n    for _, c in ipairs({ { 3, 3 }, { 3, 2 }, { 2, 3 }, { 2, 2 } }) do\n        if not st.plan and setOf(c[1], c[2]) == 3 then\n            for _, dd in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }) do\n                local ax, az = c[1] + dd[1], c[2] + dd[2]\n                if not st.plan and BLOCK[ax * 10 + az] and setOf(ax, az) == 1 then\n                    st.plan = { d = 0, start = { cx = c[1], cz = c[2] }, dest = { cx = ax, cz = az }, naur = true }\n                end\n            end\n        end\n    end\nend\nif not st.plan and st.reveals < 2 then return end -- whole-grid fallback needs set C\nif not st.plan then\n    local sx, sz, n = 0, 0, 0\n    for _, m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        if m and m.pos and not (m.hp and m.hp.current and m.hp.current <= 0) then\n            sx, sz, n = sx + m.pos.x, sz + m.pos.z, n + 1\n        end\n    end\n    local me = TensorCore.mGetPlayer()\n    if n == 0 and me and me.pos then sx, sz, n = me.pos.x, me.pos.z, 1 end\n    if n == 0 then return end\n    local px, pz = sx / n, sz / n\n    local best\n    for cx = 0, 4 do\n        for cz = 0, 4 do\n            if setOf(cx, cz) == 3 then\n                local destBest\n                for _, d in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }) do\n                    local ax, az = cx + d[1], cz + d[2]\n                    if ax >= 0 and ax <= 4 and az >= 0 and az <= 4 and setOf(ax, az) == 1 then\n                        local c = centre(ax, az)\n                        local dc = (c.x - 100) ^ 2 + (c.z - 100) ^ 2\n                        if not destBest or dc < destBest.d then destBest = { cx = ax, cz = az, d = dc } end\n                    end\n                end\n                if destBest then\n                    local c = centre(cx, cz)\n                    local dp = (c.x - px) ^ 2 + (c.z - pz) ^ 2\n                    if not best or dp < best.d then best = { d = dp, start = { cx = cx, cz = cz }, dest = destBest } end\n                end\n            end\n        end\n    end\n    if not best then return end\n    st.plan = best\nend\nlocal target\nif st.impacts < 1 then\n    target = centre(st.plan.start.cx, st.plan.start.cz)\nelse\n    target = centre(st.plan.dest.cx, st.plan.dest.cz)\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos then return end\ntarget.y = p.pos.y\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist > 0.8 then\n    local scale = math.min(1, dist / 15)\n    local tip = math.max(1.2, math.min(math.max(2, 3 * scale), dist * 0.45))\n    local base = dist - tip\n    if base > 0.05 then\n        naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(p.pos.x, p.pos.y, p.pos.z,\n            TensorCore.getHeadingToTarget(p.pos, target), base, math.max(0.6, scale), tip, math.max(1.8, 3 * scale), false, flags)\n    end\nend\nTensorCore.getCachedDrawer(0x3300FF00, 0x3300FF00, 0xFF00FF00, 0xFF00FF00, 2):addCircle(target.x, target.y, target.z, 1.5, false, flags)\nArgus.addCircleFilled(target.x, target.y, target.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\n-- [2026-11-15] User: \"show every step from 1 to 3 for how to dodge, where to start\". Each set explodes ~6.5 s after its\n-- reveal. 1 = start cell (stand here for the 1st hit); 2 = step into the 1st-hit cell right after it explodes;\n-- 3 = stay there for the 2nd and 3rd hits. Current step bright green, the other one dim; label shows time to the next hit.\ndo\n    local hitAt = {}\n    for i = 1, 3 do hitAt[i] = st.revealAt and st.revealAt[i] and (st.revealAt[i] + 6500) end\n    local function secs(t) return t and math.max(0, (t - now) / 1000) end\n    local s1, s2 = centre(st.plan.start.cx, st.plan.start.cz), centre(st.plan.dest.cx, st.plan.dest.cz)\n    local step = (st.impacts or 0) < 1 and 1 or ((st.impacts or 0) < 2 and 2 or 3)\n    local ON, OFF = 0xFF00FF00, 0x8800FF00\n    local y = p.pos.y\n    TensorCore.getCachedDrawer(nil, nil, step == 1 and ON or OFF, step == 1 and ON or OFF, step == 1 and 4 or 2):addCircle(s1.x, y, s1.z, 3.5, false, flags)\n    TensorCore.getCachedDrawer(nil, nil, step >= 2 and ON or OFF, step >= 2 and ON or OFF, step >= 2 and 4 or 2):addCircle(s2.x, y, s2.z, 3.5, false, flags)\n    local l1 = step == 1 and \"1. Start here\" or \"1. Start\"\n    local l2 = (step == 1 and \"2. Move here after the 1st hit  3. Stay\") or (step == 2 and \"2. Move here now  3. Stay\") or \"3. Stay here\"\n    -- [2026-11-15] User: \"still blinking\". Step labels are timed texts made once per step (never re-added); the hit timer\n    -- is AnyoneCore's own countdown (made once per hit, AnyoneCore ticks it), shown under the cell you stand on.\n    local lb = st.labels or {}\n    st.labels = lb\n    if lb.step ~= step or not lb.exp or now >= lb.exp then -- exp: re-made after it expires (replay scrubs, new pulls)\n        if lb.a then AnyoneCore.removeTimedWorldText(lb.a) end\n        if lb.b then AnyoneCore.removeTimedWorldText(lb.b) end\n        lb.step = step\n        lb.exp = now + 14500\n        lb.a = AnyoneCore.addTimedWorldText(15000, l1, { x = s1.x, y = y + 1.6, z = s1.z }, step == 1 and ON or 0xFFB0B0B0, true, step == 1 and 1.4 or 1.0)\n        lb.b = AnyoneCore.addTimedWorldText(15000, l2, { x = s2.x, y = y + 1.6, z = s2.z }, step >= 2 and ON or 0xFFB0B0B0, true, step >= 2 and 1.4 or 1.0)\n        local at = hitAt[step]\n        local cell = step == 1 and s1 or s2\n        if at and at > now then\n            lb.cd = AnyoneCore.addWorldTextCountdown(math.floor(at - now), { x = cell.x, y = y + 0.9, z = cell.z }, ON, true, 1.4)\n        end\n    end\nend\n-- [2026-11-15] No \"self.used\" here: it skipped draw frames (the text blinked ~3x a second).\n",
							name = "Arrow to safe cell",
							uuid = "422d6aa9-5e00-d047-a1fc-e290656e6e20",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "PA Guide",
				eventType = 12,
				loop = true,
				mechanicTime = 1130.8,
				name = "[PA Guide] Judgment 1 safe-spot arrow",
				timeRange = true,
				timelineIndex = 199,
				timerEndOffset = 13,
				timerStartOffset = -2,
				uuid = "2e2fcd88-6358-d68f-9fc9-9162811c185b",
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
				name = "store\\anyone\\tea\\universal",
				uuid = "fa7afc4c-0a56-2150-5260-c75aa278c21c",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[203] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "39057f25-01bc-eaf1-342a-e5e7b15f61f5",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "6647c6a1-f23e-1915-924b-b39727430df1",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "[rDPS] Raid Mitigation",
				uuid = "24303c03-34f9-19c4-9e54-74c8a9933990",
				version = 2,
			},
			inheritedObjectUUID = "20c9a00b-6b40-92c8-bb9b-e64d547862a0",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "9dc7e352-1dd7-a20b-b13e-af5ec32290c6",
				version = 2,
			},
			inheritedObjectUUID = "82a44669-0090-77b6-8892-8a8645551994",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "afbc7909-a853-0b8f-ac61-0b0a6028cd90",
				version = 2,
			},
			inheritedObjectUUID = "bbc51ff6-f356-ce02-9b39-a7ed07529af8",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "8243d768-d3ed-008f-9b3c-7d81ec279b96",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal target=TensorCore.mGetEntity(eventArgs.targetID)\nif not target then self.used=true;return end\nlocal ms=math.floor((eventArgs.channelTimeMax+0.3)*1000)\ng.grace={deadline=Now()+ms,target=target.id}\ng.timer(ms,target.id,\"Stack \",2.8)\nif g.activeJudgment and g.activeJudgment.done then NAUR_Shotcall(\"Stack\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\nself.used=true",
							conditions = 
							{
								
								{
									"b19e384d-4bf6-9588-be5e-390a40e50e2f",
									true,
								},
							},
							name = "Grace - Following stack countdown 1",
							uuid = "b9843e69-f39d-8f89-a619-fe1cd3873af2",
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
							conditionLua = "return eventArgs.spellID==18580 and eventArgs.entityContentID==9042",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "b19e384d-4bf6-9588-be5e-390a40e50e2f",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1142.5,
				name = "Grace - Following stack countdown 1",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "d566e2db-4d5a-e3f8-a8e9-7d2134e47751",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P4",
				uuid = "df190a7f-c962-9986-8840-cdb8c28808f6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] Live text drawn every frame with AnyoneCore.renderWorldText (OnDraw); was timed texts re-added (blinked).\n-- [2026-11-15] User: \"add the stack counts like this to p4 stack\" (like the Incinerating Heat \"x / y in\" count).\nlocal R = 6\nlocal now = Now()\nlocal cs = data.teaP4Count or {}\ndata.teaP4Count = cs\nlocal alive = 0\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nfor _, m in pairs(party) do if m and m.pos and m.hp and (m.hp.current or 0) > 0 then alive = alive + 1 end end\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal function count(tgt, need, key)\n    if not tgt or not tgt.pos then return end\n    local inside = 0\n    for _, m in pairs(party) do\n        if m and m.pos and m.hp and (m.hp.current or 0) > 0 then\n            local dx, dz = m.pos.x - tgt.pos.x, m.pos.z - tgt.pos.z\n            if dx * dx + dz * dz <= R * R then inside = inside + 1 end\n        end\n    end\n    local full = need > 0 and inside >= need\n    TensorCore.getCachedDrawer(nil, nil, 0, full and 0xFF00FF00 or 0xFF00C0FF, 2.5):addCircle(tgt.pos.x, tgt.pos.y, tgt.pos.z, R, false, flags)\n    -- [2026-11-15] No blink: the text follows the stack target and is only re-created when the count changes.\n    local st = cs[key] or {}\n    cs[key] = st\n    local txt = inside .. \" / \" .. need .. \" in\"\n    if st.txt ~= txt or not st.exp or now >= st.exp then -- exp: re-made after it expires (replay scrubs, new pulls)\n        if st.uuid then AnyoneCore.removeTimedWorldText(st.uuid) end\n        st.txt = txt\n        st.exp = now + 14500\n        st.uuid = AnyoneCore.addTimedWorldTextOnEnt(15000, txt, tgt.id, full and 0xFF00FF00 or 0xFF00C0FF, true, 1.6, 3.4)\n    end\nend\n-- Irresistible Grace: everyone stacks on the target (g.grace from \"Grace - Following stack countdown\").\nlocal g = data.tea_lpdu_p4\nlocal s = g and g.grace\nif not s or not s.target or not s.deadline or now > s.deadline + 300 then\n    for k, v in pairs(cs) do if string.sub(k, 1, 5) == \"grace\" and v.uuid then AnyoneCore.removeTimedWorldText(v.uuid); cs[k] = nil end end\n    return\nend\ncount(TensorCore.mGetEntity(s.target), alive, \"grace\" .. s.target)\n",
							name = "Stack circle with live count",
							uuid = "a2df7c2a-aaba-e1c7-b742-de44a6898add",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P4",
				eventType = 12,
				loop = true,
				mechanicTime = 1142.5,
				name = "[Draw] P4 Grace stack count 1",
				timeRange = true,
				timelineIndex = 203,
				timerEndOffset = 1.5,
				timerStartOffset = -6,
				uuid = "b7d73846-adb6-da18-ac1c-cc5f9b75fde2",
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
				name = "TEA Bard Optimization",
				uuid = "a89897cd-6096-5e91-20f6-02eb7690023d",
			},
			inheritanceRoot = "TEA Bard Optimization",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "DNC",
				uuid = "531b2a01-75b0-965a-9473-870c57e22081",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "DNC",
				name = "Technical Step",
				uuid = "e938a99d-a6ba-e91c-b388-075e550ee3f4",
			},
			objectType = "folder",
		},
	},
	[210] = 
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
							actionLua = "local config = TEA_LPDU_Config\n-- [2026-11-12] Simple safe-area draws (or no ArgusDraws+ on Auto) use the Exaflares style too.\nif config and (config.values.judgmentStyle == \"Exaflares\" or (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))) then\n    self.used = true\n    return\nend\n\nlocal timeout = 17000\nlocal occlusionChannel = 0\nlocal baseFlags =\n    Argus2.RenderFlags.FLAG_WARP_TERRAIN +\n    Argus2.RenderFlags.FLAG_OCCLUSION_BASE\n\nlocal baseDrawer = TensorCore.getStaticDrawer(\n    0x6000FF00,\n    1,\n    occlusionChannel,\n    baseFlags\n)\n\nbaseDrawer:addTimedCenteredRect(\n    timeout,\n    100,\n    0,\n    100,\n    40,\n    40,\n    0,\n    0,\n    false,\n    true\n)\n\nself.used = true",
							endIfUsed = true,
							name = "Draw Almighty Judgment green safe base",
							uuid = "7c6b277a-2419-444e-88cc-342a837404f8",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 1176.3,
				name = "[Draw] Almighty Judgment Safe Base",
				timeRange = true,
				timelineIndex = 210,
				timerEndOffset = 1,
				timerStartOffset = -3,
				uuid = "f1afe611-5887-919a-b99d-90fe11dc2c0c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-12] Without ArgusDraws+ big solid fills become see-through (alpha 0x50); with it nothing changes.\nlocal softDraws = not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled())\nlocal function softc(c)\n    if softDraws and type(c) == \"number\" then\n        local u = c < 0 and c + 4294967296 or c -- 0xFF.. colours are negative numbers here\n        if u >= 2684354560 then return (u % 16777216) + 1342177280 end -- alpha >= 0xA0 -> 0x50\n    end\n    return c\nend\nlocal spell = eventArgs.spellID\nlocal config = TEA_LPDU_Config\n-- [2026-11-12] Simple safe-area draws (or no ArgusDraws+ on Auto) use the Exaflares style too.\nif config and (config.values.judgmentStyle == \"Exaflares\" or (TEA_LPDU_Config and TEA_LPDU_Config.values and (TEA_LPDU_Config.values.safeAreaStyle == \"simple\" or (TEA_LPDU_Config.values.safeAreaStyle ~= \"subtractive\" and not (ArgusDrawsPlus and ArgusDrawsPlus.getEnabled and ArgusDrawsPlus.getEnabled()))))) then\n    self.used = true\n    local source = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\n    if not source or not source.pos then return end\n\n    -- The arena grid has five east-west lanes. Each set has three reveal\n    -- batches, followed by three matching impact batches.\n    local now = Now()\n    local state = data.teaJudgmentExaflares2\n    if not state then\n        if spell ~= 18575 then return end\n        state = {started = now, wave = 0, resolved = 0, lanes = {}}\n        data.teaJudgmentExaflares2 = state\n    end\n    local remaining = 11500 - (now - state.started)\n    if remaining <= 0 then return end\n\n    local pos = source.pos\n    local row = math.floor((pos.z - 84) / 8 + 0.5)\n    local column = math.floor((pos.x - 84) / 8 + 0.5)\n    if row < 0 or row > 4 or column < 0 or column > 4 then return end\n    local lane = state.lanes[row] or {}\n    state.lanes[row] = lane\n\n    if spell == 18575 then\n        if not state.lastReveal or now - state.lastReveal > 1000 then\n            state.wave = state.wave + 1\n        end\n        state.lastReveal = now\n        for _, circle in ipairs(lane) do\n            if circle.column == column then return end\n        end\n        lane[#lane + 1] = {column = column, wave = state.wave, x = pos.x, y = pos.y, z = pos.z}\n    else\n        -- All circles in an impact batch resolve together.\n        if state.lastImpact and now - state.lastImpact < 1000 then return end\n        state.lastImpact = now\n        state.resolved = state.resolved + 1\n    end\n\n    for _, queued in pairs(state.lanes) do\n        local shown = 0\n        for _, circle in ipairs(queued) do\n            local color\n            if circle.wave > state.resolved and shown < 3 then\n                shown = shown + 1\n                local wavesUntilHit = circle.wave - state.resolved\n                if wavesUntilHit == 1 then\n                    color = 0xFF2828FF -- Bright red\n                elseif wavesUntilHit == 2 then\n                    color = 0xA02090FF -- Orange\n                else\n                    color = 0x7800FFFF -- Yellow\n                end\n            end\n            if color ~= circle.color then\n                if circle.shape then Argus.deleteTimedShape(circle.shape) end\n                circle.shape = nil\n                circle.color = color\n                if color then\n                    local drawer = TensorCore.getStaticDrawer(softc(color), 2, 0, Argus2.RenderFlags.FLAG_WARP_TERRAIN)\n                    circle.shape = drawer:addTimedCircle(remaining, circle.x, circle.y, circle.z, 6, 0, false, true)\n                end\n            end\n        end\n    end\n    return\nend\n\n-- The subtractive style only consumes reveal events.\nif spell ~= 18575 then\n    self.used = true\n    return\nend\n\ndata.almighty_judgment = data.almighty_judgment or {}\nlocal state = data.almighty_judgment\nlocal now = Now()\n\nif state.revealStart == nil or (state.lastRevealAt ~= nil and TimeSince(state.lastRevealAt) > 10000) then\n    state.revealStart = now\nend\n\nlocal elapsed = TimeSince(state.revealStart)\nlocal timeout\nlocal delay\n\nif elapsed < 1000 then\n    timeout = 6650\n    delay = 0\nelse\n    timeout = 2100\n    delay = 4550\nend\n\nstate.lastRevealAt = now\n\nlocal source = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\n\nif source and source.pos then\n    local flags = Argus2.RenderFlags.FLAG_WARP_TERRAIN + Argus2.RenderFlags.FLAG_OCCLUDE\n    local drawer = TensorCore.getStaticDrawer(softc(0xFFFFFFFF), 0, 0, flags)\n\n    drawer:addTimedCircle(\n        timeout,\n        source.pos.x,\n        source.pos.y,\n        source.pos.z,\n        6,\n        delay,\n        false,\n        true\n    )\nend\n\nself.used = true",
							conditions = 
							{
								
								{
									"1400cfdd-2a22-4da0-9d2f-ac57ccdf24d7",
									true,
								},
								
								{
									"29f4fe77-9eec-8240-93c6-0e6b8f5651e9",
									true,
								},
							},
							name = "Draw judgment circles by wave",
							uuid = "acb3a5e1-3aa0-b4cf-a9ac-2b94850f6ce8",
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
							eventEntityContentID = 9042,
							name = "Perfect Alexander",
							uuid = "1400cfdd-2a22-4da0-9d2f-ac57ccdf24d7",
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
							eventSpellID = 18575,
							name = "Judgment reveal or impact",
							spellIDList = 
							{
								18575,
								18576,
							},
							uuid = "29f4fe77-9eec-8240-93c6-0e6b8f5651e9",
							version = 3,
						},
					},
				},
				eventType = 2,
				loop = true,
				mechanicTime = 1176.3,
				name = "[Draw] Almighty Judgment Circles",
				timeRange = true,
				timelineIndex = 210,
				timerEndOffset = 12,
				timerStartOffset = -1,
				uuid = "91801a2f-bf90-7e77-9e21-80977c1c7210",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "fae198c3-8b2c-eb4e-8eab-a2f990ae8a25",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal key=\"judgment2\"\nlocal s=g[key]\nif not s then s={waves=0,hits=0};g[key]=s end\nif s.done then self.used=true;return end\nif eventArgs.spellID==18575 then\n if not s.lastPreview or Now()-s.lastPreview>1000 then\n  s.waves=s.waves+1;s.lastPreview=Now()\n  if s.waves==1 then\n   g.activeJudgment=s\n   local p=TensorCore.mGetPlayer();if p then s.timer=g.timer(6600,p.id,\"First hit \") end\n   NAUR_Shotcall(\"Find your start spot\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n  elseif s.waves==3 then NAUR_Shotcall(\"Wait\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false) end\n end\nelse\n if not s.lastHit or Now()-s.lastHit>1000 then\n  s.lastHit=Now();s.hits=s.hits+1\n  if s.hits==1 then\n   if s.timer then AnyoneCore.removeTimedWorldText(s.timer);s.timer=nil end\n   NAUR_Shotcall(\"Move together\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false)\n  elseif s.hits==3 then\n   s.done=true;g.activeJudgment=nil\n   if g.grace and Now()<g.grace.deadline then NAUR_Shotcall(\"Stack\", not (NAUR_TTS and NAUR_TTS.enabled==false),2,false) end\n  end\n end\nend\nself.used=true",
							conditions = 
							{
								
								{
									"2b814319-1ab6-bb11-aa2a-1a573dd9dfca",
									true,
								},
							},
							name = "Judgment - Wait then move 2",
							uuid = "e30300be-855f-fb49-b0b6-f3898cac32ed",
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
							conditionLua = "return eventArgs.spellID==18575 or eventArgs.spellID==18576",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "2b814319-1ab6-bb11-aa2a-1a573dd9dfca",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 2,
				loop = true,
				mechanicTime = 1176.3,
				name = "Judgment - Wait then move 2",
				timeRange = true,
				timelineIndex = 210,
				timerEndOffset = 13,
				timerStartOffset = -1,
				uuid = "19a968fb-badf-5d6c-8208-ab9ea29ae3e0",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "PA Guide",
				uuid = "c6ce6e72-aba4-98bc-b2ba-7c826b731085",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [PA Guide] Almighty Judgment recorder. The arena is a 5x5 grid of 8y cells (centres 84..116). Perfect Alexander\n-- reveals three sets (18575, ~2s apart) and they explode in the same order (18576, ~6.5s after each reveal).\nlocal st = data.paJudg\nlocal now = Now()\nif not st or now - (st.last or 0) > 8000 then\n    st = { sets = {}, setOf = {}, reveals = 0, impacts = 0 }\n    data.paJudg = st\nend\nst.last = now\nlocal e = eventArgs.entityID and TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then self.used = true return end\nlocal cx = math.floor((e.pos.x - 84) / 8 + 0.5)\nlocal cz = math.floor((e.pos.z - 84) / 8 + 0.5)\nif cx < 0 or cx > 4 or cz < 0 or cz > 4 then self.used = true return end\nlocal key = cx * 10 + cz\nif eventArgs.spellID == 18575 then\n    if not st.lastReveal or now - st.lastReveal > 1000 then\n        st.reveals = st.reveals + 1\n        st.revealAt = st.revealAt or {}\n        st.revealAt[st.reveals] = now -- [2026-11-15] each set explodes ~6.5 s after its reveal\n    end\n    st.lastReveal = now\n    if not st.setOf[key] then\n        st.setOf[key] = st.reveals\n        st.sets[st.reveals] = st.sets[st.reveals] or {}\n        local list = st.sets[st.reveals]\n        list[#list + 1] = { cx = cx, cz = cz }\n    end\nelse\n    if not st.lastImpact or now - st.lastImpact > 1000 then st.impacts = st.impacts + 1 end\n    st.lastImpact = now\nend\nself.used = true\n",
							name = "Record cells",
							uuid = "c2901573-e26b-cdc2-a06f-7434665b1e23",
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
							conditionLua = "return eventArgs.spellID == 18575 or eventArgs.spellID == 18576",
							dequeueIfLuaFalse = true,
							name = "Judgment reveal or impact",
							uuid = "2aebc80d-2ad9-5add-b8f8-73bc70a6f7d1",
							version = 3,
						},
					},
				},
				displayPath = "PA Guide",
				eventType = 2,
				loop = true,
				mechanicTime = 1176.3,
				name = "[PA Guide] Judgment 2 recorder",
				timeRange = true,
				timelineIndex = 210,
				timerEndOffset = 13,
				timerStartOffset = -2,
				uuid = "b5d9f3d7-8cf8-06a0-a60a-1d4fbb21e5f6",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] Live text drawn every frame with AnyoneCore.renderWorldText (OnDraw); was timed texts re-added (blinked).\nlocal naurSty = data.naurSty or function(d) return d end\n-- [PA Guide] Almighty Judgment dodge arrow (like the TOP Exasquare dodge). Sets explode in reveal order A, B, C.\n-- Plan, locked once A and B are revealed: start in the C cell (last to explode) that touches an A cell and is nearest\n-- the party; when A explodes, step into that A cell (the one nearest the arena centre) and stay there for the\n-- Irresistible Grace stack. The move crosses only the shared edge of the two cells.\nlocal st = data.paJudg\nlocal now = Now()\n-- [2026-11-13] Plan from the 2nd reveal: only then is it known which cells explode last. The 1st-reveal plan guessed\n-- wrong in the clear (16:39 Judgment 2 picked 1, the party used 3). Party rule in every log: start on the block cell\n-- that explodes LAST next to one that explodes FIRST, step onto it after the first explosion.\nif not st or st.reveals < 2 or now - (st.last or 0) > 20000 then self.used = true return end\nlocal function centre(cx, cz) return { x = 84 + cx * 8, y = 0, z = 84 + cz * 8 } end\nlocal function setOf(cx, cz)\n    local s = st.setOf[cx * 10 + cz]\n    if s == 1 or s == 2 then return s end\n    return 3 -- sets 1-3 partition the 25 cells, so anything not revealed in 1 or 2 is C\nend\nif not st.plan then\n    -- [2026-11-12] NAUR (wtfdig): \"Use 1/3/4/Center for Trine movement, move only after the first explosion, never\n    -- do a diagonal movement\". Block cells: centre (2,2), 1 = (3,2), 3 = (2,3), 4 = (3,3). Start on the block cell\n    -- that explodes last next to a block cell that explodes first, then step straight onto it. Clear (both\n    -- Judgments): start on 4, step north onto 1. Falls back to the whole grid if the block has no such pair.\n    local BLOCK = { [22] = true, [32] = true, [23] = true, [33] = true }\n    -- [2026-11-13] Start = first of 4, 1, 3, Center that does not explode first (only set A is needed, so the arrow\n    -- shows from the 1st reveal); you leave it right after the first explosion, before the second one.\n    for _, c in ipairs({ { 3, 3 }, { 3, 2 }, { 2, 3 }, { 2, 2 } }) do\n        if not st.plan and setOf(c[1], c[2]) == 3 then\n            for _, dd in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }) do\n                local ax, az = c[1] + dd[1], c[2] + dd[2]\n                if not st.plan and BLOCK[ax * 10 + az] and setOf(ax, az) == 1 then\n                    st.plan = { d = 0, start = { cx = c[1], cz = c[2] }, dest = { cx = ax, cz = az }, naur = true }\n                end\n            end\n        end\n    end\nend\nif not st.plan and st.reveals < 2 then return end -- whole-grid fallback needs set C\nif not st.plan then\n    local sx, sz, n = 0, 0, 0\n    for _, m in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        if m and m.pos and not (m.hp and m.hp.current and m.hp.current <= 0) then\n            sx, sz, n = sx + m.pos.x, sz + m.pos.z, n + 1\n        end\n    end\n    local me = TensorCore.mGetPlayer()\n    if n == 0 and me and me.pos then sx, sz, n = me.pos.x, me.pos.z, 1 end\n    if n == 0 then return end\n    local px, pz = sx / n, sz / n\n    local best\n    for cx = 0, 4 do\n        for cz = 0, 4 do\n            if setOf(cx, cz) == 3 then\n                local destBest\n                for _, d in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }) do\n                    local ax, az = cx + d[1], cz + d[2]\n                    if ax >= 0 and ax <= 4 and az >= 0 and az <= 4 and setOf(ax, az) == 1 then\n                        local c = centre(ax, az)\n                        local dc = (c.x - 100) ^ 2 + (c.z - 100) ^ 2\n                        if not destBest or dc < destBest.d then destBest = { cx = ax, cz = az, d = dc } end\n                    end\n                end\n                if destBest then\n                    local c = centre(cx, cz)\n                    local dp = (c.x - px) ^ 2 + (c.z - pz) ^ 2\n                    if not best or dp < best.d then best = { d = dp, start = { cx = cx, cz = cz }, dest = destBest } end\n                end\n            end\n        end\n    end\n    if not best then return end\n    st.plan = best\nend\nlocal target\nif st.impacts < 1 then\n    target = centre(st.plan.start.cx, st.plan.start.cz)\nelse\n    target = centre(st.plan.dest.cx, st.plan.dest.cz)\nend\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.pos then return end\ntarget.y = p.pos.y\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal dist = TensorCore.getDistance2d(p.pos, target)\nif dist > 0.8 then\n    local scale = math.min(1, dist / 15)\n    local tip = math.max(1.2, math.min(math.max(2, 3 * scale), dist * 0.45))\n    local base = dist - tip\n    if base > 0.05 then\n        naurSty(TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF0088FF, 0xFF0000FF, 0xFFFFFFFF, 2)):addArrow(p.pos.x, p.pos.y, p.pos.z,\n            TensorCore.getHeadingToTarget(p.pos, target), base, math.max(0.6, scale), tip, math.max(1.8, 3 * scale), false, flags)\n    end\nend\nTensorCore.getCachedDrawer(0x3300FF00, 0x3300FF00, 0xFF00FF00, 0xFF00FF00, 2):addCircle(target.x, target.y, target.z, 1.5, false, flags)\nArgus.addCircleFilled(target.x, target.y, target.z, 0.15, 32, 0xFF00FF00, nil, 0, 0, 0, 0, false, flags)\n-- [2026-11-15] User: \"show every step from 1 to 3 for how to dodge, where to start\". Each set explodes ~6.5 s after its\n-- reveal. 1 = start cell (stand here for the 1st hit); 2 = step into the 1st-hit cell right after it explodes;\n-- 3 = stay there for the 2nd and 3rd hits. Current step bright green, the other one dim; label shows time to the next hit.\ndo\n    local hitAt = {}\n    for i = 1, 3 do hitAt[i] = st.revealAt and st.revealAt[i] and (st.revealAt[i] + 6500) end\n    local function secs(t) return t and math.max(0, (t - now) / 1000) end\n    local s1, s2 = centre(st.plan.start.cx, st.plan.start.cz), centre(st.plan.dest.cx, st.plan.dest.cz)\n    local step = (st.impacts or 0) < 1 and 1 or ((st.impacts or 0) < 2 and 2 or 3)\n    local ON, OFF = 0xFF00FF00, 0x8800FF00\n    local y = p.pos.y\n    TensorCore.getCachedDrawer(nil, nil, step == 1 and ON or OFF, step == 1 and ON or OFF, step == 1 and 4 or 2):addCircle(s1.x, y, s1.z, 3.5, false, flags)\n    TensorCore.getCachedDrawer(nil, nil, step >= 2 and ON or OFF, step >= 2 and ON or OFF, step >= 2 and 4 or 2):addCircle(s2.x, y, s2.z, 3.5, false, flags)\n    local l1 = step == 1 and \"1. Start here\" or \"1. Start\"\n    local l2 = (step == 1 and \"2. Move here after the 1st hit  3. Stay\") or (step == 2 and \"2. Move here now  3. Stay\") or \"3. Stay here\"\n    -- [2026-11-15] User: \"still blinking\". Step labels are timed texts made once per step (never re-added); the hit timer\n    -- is AnyoneCore's own countdown (made once per hit, AnyoneCore ticks it), shown under the cell you stand on.\n    local lb = st.labels or {}\n    st.labels = lb\n    if lb.step ~= step or not lb.exp or now >= lb.exp then -- exp: re-made after it expires (replay scrubs, new pulls)\n        if lb.a then AnyoneCore.removeTimedWorldText(lb.a) end\n        if lb.b then AnyoneCore.removeTimedWorldText(lb.b) end\n        lb.step = step\n        lb.exp = now + 14500\n        lb.a = AnyoneCore.addTimedWorldText(15000, l1, { x = s1.x, y = y + 1.6, z = s1.z }, step == 1 and ON or 0xFFB0B0B0, true, step == 1 and 1.4 or 1.0)\n        lb.b = AnyoneCore.addTimedWorldText(15000, l2, { x = s2.x, y = y + 1.6, z = s2.z }, step >= 2 and ON or 0xFFB0B0B0, true, step >= 2 and 1.4 or 1.0)\n        local at = hitAt[step]\n        local cell = step == 1 and s1 or s2\n        if at and at > now then\n            lb.cd = AnyoneCore.addWorldTextCountdown(math.floor(at - now), { x = cell.x, y = y + 0.9, z = cell.z }, ON, true, 1.4)\n        end\n    end\nend\n-- [2026-11-15] No \"self.used\" here: it skipped draw frames (the text blinked ~3x a second).\n",
							name = "Arrow to safe cell",
							uuid = "c4734734-e920-5ea7-ad2f-e85235371c64",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "PA Guide",
				eventType = 12,
				loop = true,
				mechanicTime = 1176.3,
				name = "[PA Guide] Judgment 2 safe-spot arrow",
				timeRange = true,
				timelineIndex = 210,
				timerEndOffset = 13,
				timerStartOffset = -2,
				uuid = "4b247f77-1aef-ce29-898c-6516acae95ee",
				version = 2,
			},
		},
	},
	[213] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "3b4cfed2-d187-eb56-281d-1360e2c6fc62",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
	},
	[214] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "TEA NAUR DPS Mitigation",
				uuid = "acc0d659-7227-865d-e8d7-261716ccd969",
			},
			inheritanceRoot = "TEA NAUR DPS Mitigation",
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "store\\anyone\\tea\\universal",
				uuid = "8310cb4d-fb95-9789-caef-d1c7d46ab01d",
			},
			inheritanceRoot = "store\\anyone\\tea\\universal",
			objectType = "folder",
		},
		
		{
			data = 
			{
				name = "[rDPS] Raid Mitigation",
				uuid = "ba101381-ad0f-07d4-8c72-57f129bcb91c",
				version = 2,
			},
			inheritedObjectUUID = "fbf7709c-a0bd-71ec-b113-b4a961a65422",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Feint",
				uuid = "8e5b12ee-4089-ba97-9f16-2fe16e3f270f",
				version = 2,
			},
			inheritedObjectUUID = "9c859fbb-bf49-7246-8de4-9ed9b1139f1c",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				name = "Addle",
				uuid = "48163a0d-2eec-d71a-89bb-f8b300a1ae68",
				version = 2,
			},
			inheritedObjectUUID = "6957d0b6-94b6-e5fb-b78b-dd29bac902eb",
			inheritedOverwrites = 
			{
				enabled = false,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "305b768f-3efe-ab2e-ab9c-61a5bb1c1774",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal target=TensorCore.mGetEntity(eventArgs.targetID)\nif not target then self.used=true;return end\nlocal ms=math.floor((eventArgs.channelTimeMax+0.3)*1000)\ng.grace={deadline=Now()+ms,target=target.id}\ng.timer(ms,target.id,\"Stack \",2.8)\nif g.activeJudgment and g.activeJudgment.done then NAUR_Shotcall(\"Stack\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false) end\nself.used=true",
							conditions = 
							{
								
								{
									"b451e155-68b0-6b92-a917-7982d293e112",
									true,
								},
							},
							name = "Grace - Following stack countdown 2",
							uuid = "050f61eb-5dbc-3539-8136-1ecfac20699a",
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
							conditionLua = "return eventArgs.spellID==18580 and eventArgs.entityContentID==9042",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "b451e155-68b0-6b92-a917-7982d293e112",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1187.9,
				name = "Grace - Following stack countdown 2",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = 1,
				timerStartOffset = -6,
				uuid = "7f998e18-516d-ee3e-9862-2ad7d287160b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "P4",
				uuid = "6a32aace-aa40-fa0a-a647-87668e8754f9",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- [2026-11-15] Live text drawn every frame with AnyoneCore.renderWorldText (OnDraw); was timed texts re-added (blinked).\n-- [2026-11-15] User: \"add the stack counts like this to p4 stack\" (like the Incinerating Heat \"x / y in\" count).\nlocal R = 6\nlocal now = Now()\nlocal cs = data.teaP4Count or {}\ndata.teaP4Count = cs\nlocal alive = 0\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nfor _, m in pairs(party) do if m and m.pos and m.hp and (m.hp.current or 0) > 0 then alive = alive + 1 end end\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal function count(tgt, need, key)\n    if not tgt or not tgt.pos then return end\n    local inside = 0\n    for _, m in pairs(party) do\n        if m and m.pos and m.hp and (m.hp.current or 0) > 0 then\n            local dx, dz = m.pos.x - tgt.pos.x, m.pos.z - tgt.pos.z\n            if dx * dx + dz * dz <= R * R then inside = inside + 1 end\n        end\n    end\n    local full = need > 0 and inside >= need\n    TensorCore.getCachedDrawer(nil, nil, 0, full and 0xFF00FF00 or 0xFF00C0FF, 2.5):addCircle(tgt.pos.x, tgt.pos.y, tgt.pos.z, R, false, flags)\n    -- [2026-11-15] No blink: the text follows the stack target and is only re-created when the count changes.\n    local st = cs[key] or {}\n    cs[key] = st\n    local txt = inside .. \" / \" .. need .. \" in\"\n    if st.txt ~= txt or not st.exp or now >= st.exp then -- exp: re-made after it expires (replay scrubs, new pulls)\n        if st.uuid then AnyoneCore.removeTimedWorldText(st.uuid) end\n        st.txt = txt\n        st.exp = now + 14500\n        st.uuid = AnyoneCore.addTimedWorldTextOnEnt(15000, txt, tgt.id, full and 0xFF00FF00 or 0xFF00C0FF, true, 1.6, 3.4)\n    end\nend\n-- Irresistible Grace: everyone stacks on the target (g.grace from \"Grace - Following stack countdown\").\nlocal g = data.tea_lpdu_p4\nlocal s = g and g.grace\nif not s or not s.target or not s.deadline or now > s.deadline + 300 then\n    for k, v in pairs(cs) do if string.sub(k, 1, 5) == \"grace\" and v.uuid then AnyoneCore.removeTimedWorldText(v.uuid); cs[k] = nil end end\n    return\nend\ncount(TensorCore.mGetEntity(s.target), alive, \"grace\" .. s.target)\n",
							name = "Stack circle with live count",
							uuid = "220ff572-e615-2db5-8978-34cbe20528d3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P4",
				eventType = 12,
				loop = true,
				mechanicTime = 1187.9,
				name = "[Draw] P4 Grace stack count 2",
				timeRange = true,
				timelineIndex = 214,
				timerEndOffset = 1.5,
				timerStartOffset = -6,
				uuid = "8e218a46-fdc1-df76-abd7-6ed8876ed65b",
				version = 2,
			},
		},
	},
	[215] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Guidance",
				uuid = "597342c1-7785-3696-91c5-cb04364eb614",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\ng.prison={start=Now()}\nself.used=true",
							conditions = 
							{
								
								{
									"bb548199-1ba9-718c-bb56-8299d792c8e4",
									true,
								},
							},
							name = "Prison - Start tracking",
							uuid = "03df1a27-21cf-48dc-ae63-5ac7e75672bb",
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
							conditionLua = "return eventArgs.spellID==18583 and eventArgs.entityContentID==9042",
							dequeueIfLuaFalse = true,
							name = "Relevant event",
							uuid = "bb548199-1ba9-718c-bb56-8299d792c8e4",
							version = 3,
						},
					},
				},
				displayPath = "Guidance",
				eventType = 3,
				loop = true,
				mechanicTime = 1202.8,
				name = "Prison - Start tracking",
				timeRange = true,
				timelineIndex = 215,
				timerEndOffset = 6,
				uuid = "05e15f06-1ad1-a08d-a59c-191bce544133",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local NAUR_Shotcall = (NAUR_TTS and NAUR_TTS.shotcall) or AnyoneCore.Shotcall -- voice route: TensorReactions or ACT\nlocal NAUR_Say = (NAUR_TTS and NAUR_TTS.say) or TensorCore.sendTTS\nlocal g=data.tea_lpdu_p4\nif not g then\n g={texts={},shapes={}};data.tea_lpdu_p4=g\n function g.timer(ms,id,prefix,height)\n  if ms<=0 then return end\n  local uuid=AnyoneCore.addWorldTextCountdownOnEnt(math.floor(ms),id,0xFFFFFFFF,true,1.35,height or 2.5,0,prefix)\n  if uuid then g.texts[#g.texts+1]=uuid end\n  return uuid\n end\nend\nlocal state=g.prison\nif not state then return end\nlocal roster=(NAUR_Roster or AnyoneCore.Roster)\nlocal player=TensorCore.mGetPlayer()\nif not roster or not roster.current() or not player then return end\nif TensorCore.hasBuff(player,2165) then self.used=true;return end\nlocal slot=roster.mySlot()\nlocal turn=slot==\"H2\" and 1 or slot==\"H1\" and 2 or slot==\"T1\" and 3 or slot==\"T2\" and 4 or nil\nlocal elapsed=(Now()-state.start)/1000\nif turn then\n local remaining=10+(turn-1)*5-elapsed\n if remaining>0 and remaining<=5 and not state.called then\n  state.called=true\n  local direction=turn==1 and \"northeast\" or turn==2 and \"east\" or turn==3 and \"southeast\" or \"south\"\n  NAUR_Shotcall(\"Your prison. \"..direction, not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\n  g.timer(remaining*1000,player.id,\"Prison \")\n end\nelseif slot and elapsed>=22 and elapsed<30 and not state.called then\n state.called=true\n NAUR_Shotcall(\"DPS prisons next. Check your order\", not (NAUR_TTS and NAUR_TTS.enabled==false),3,false)\nend\nself.used=true",
							name = "Prison - Personal turn and countdown",
							uuid = "79a4646f-1b57-eb0b-a1ed-3ca4c4d6dc2a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Guidance",
				loop = true,
				mechanicTime = 1202.8,
				name = "Prison - Personal turn and countdown",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 215,
				timerEndOffset = 46,
				uuid = "a7dd981e-de1d-c836-88d1-376ca63ee1fb",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "tea",
	version = "1.0.2",
}



return tbl