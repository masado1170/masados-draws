local tbl = 
{
	
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P6 Wroth Flames",
				uuid = "1b6d5c5d-53ba-364f-8921-1dd3f138487e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local player = TensorCore.mGetPlayer()\nif player == nil or player.incombat then self.used = true; return end\nlocal settingsPath = GetLuaModsPath() .. [[DSR_DRAWS_WrothSettings.lua]]\nif not DSR_DRAWS_WROTH_SETTINGS then\n    DSR_DRAWS_WROTH_SETTINGS = FileExists(settingsPath) and (FileLoad(settingsPath) or {}) or {}\nend\nlocal settings = DSR_DRAWS_WROTH_SETTINGS\nif settings.strategy ~= \"NA\" then settings.strategy = \"JP Mana\" end\nlocal flags = GUI.WindowFlags_NoTitleBar + GUI.WindowFlags_NoCollapse + GUI.WindowFlags_AlwaysAutoResize\nGUI:SetNextWindowSize(300, 0, GUI.SetCond_Always)\nlocal visible = GUI:Begin(\"DSR Wroth Layout###DSRWrothLayout\", true, flags)\nif visible then\n    GUI:Text(\"DSR Wroth Flames Layout\")\n    GUI:Text(\"Choose the raidplan orientation\")\n    GUI:PushItemWidth(180)\n    local index = settings.strategy == \"NA\" and 2 or 1\n    local newIndex, changed = GUI:Combo(\"##DSRWrothStrategy\", index, {\"JP Mana\", \"NA\"})\n    GUI:PopItemWidth()\n    if changed then\n        settings.strategy = newIndex == 2 and \"NA\" or \"JP Mana\"\n        FileSave(settingsPath, settings)\n    end\nend\nGUI:End()\nself.used = true",
							name = "DSR Wroth Layout",
							uuid = "dd305a84-4a93-cedc-a1cb-18d8d612b620",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "P6 Wroth Flames",
				eventType = 13,
				name = "[Settings] DSR Wroth Layout",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 15,
				timerStartOffset = -30,
				uuid = "127e27a7-d77f-9528-b3be-e8c4aeefd3b3",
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
				name = "P2 Meteors",
				uuid = "82bac541-6020-f786-bb07-abcc826a4bb8",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- P2 Sanctity of the Ward pt.2: remember who carries the Prey (meteor) marker.\n-- Both marker-285 events land on the same tick and a timeline reaction may only\n-- run one of them, so scan the party for the marker instead of trusting the event.\nlocal nowMs = Now()\nlocal state = data.p2_meteor\nif state == nil or nowMs - state.t > 40000 then\n    state = { t = nowMs, prey = {}, me = false, drawn = false }\n    data.p2_meteor = state\nend\n\nstate.prey[eventArgs.entityID] = true\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nif party ~= nil then\n    for _, e in pairs(party) do\n        if e ~= nil and e.marker == 285 then\n            state.prey[e.id] = true\n        end\n    end\nend\n\nlocal player = TensorCore.mGetPlayer()\nif player ~= nil and (state.prey[player.id] == true or player.marker == 285) then\n    state.me = true\nend\n\nself.used = true\n",
							conditions = 
							{
								
								{
									"0ea55735-0b1e-3d4e-8fec-f5d4383773f0",
									true,
								},
							},
							name = "Record Prey",
							uuid = "9185efa1-a0b0-8124-be46-126c22785254",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Alert",
							alertDuration = 6000,
							alertPriority = 3,
							alertText = "METEOR PREY - run clockwise",
							conditions = 
							{
								
								{
									"0ea55735-0b1e-3d4e-8fec-f5d4383773f0",
									true,
								},
								
								{
									"7074d40f-28f6-cada-bfb7-7a438e57d8fe",
									true,
								},
							},
							name = "Alert - Meteor Prey",
							uuid = "b82cdfe1-ee51-6e73-af41-1f384f8f9dc5",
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
							eventMarkerID = 285,
							name = "Prey marker 285",
							uuid = "0ea55735-0b1e-3d4e-8fec-f5d4383773f0",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local player = TensorCore.mGetPlayer()\nreturn player ~= nil and (player.id == eventArgs.entityID or player.marker == 285)",
							name = "Marker on me",
							uuid = "7074d40f-28f6-cada-bfb7-7a438e57d8fe",
							version = 3,
						},
					},
				},
				displayPath = "P2 Meteors",
				eventType = 4,
				mechanicTime = 417.2,
				name = "[Draw] P2 Meteor Prey Flag",
				timeRange = true,
				timelineIndex = 70,
				timerStartOffset = -10,
				uuid = "d135fd59-8482-980f-bf9a-4d4f9dec4ef4",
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
				name = "P2 Meteors",
				uuid = "e446c72e-97f1-68a3-a63f-5c3e09bc7894",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- P2 Sanctity of the Ward pt.2 meteors (NAUR raidplan): the two Prey players (status 562) start on the\n-- N/S outer towers, run clockwise along the rim dropping 7 Holy Comets, then take the opposite N/S tower.\n-- Comets closer than ~5y link and wipe (BossmodReborn: HolyImpact), so my 7 drops are spread evenly in the\n-- gap before the other prey's first comet and stay >= 6y from it; own drops are never closer than 6y either.\n-- Timing from fight logs: Holy Comet cast ends 421.6; comet k is placed where I stand at ~421.9 + 1.42*(k-1)\n-- (each comet is snapshotted when the previous one explodes and appears ~0.5 s later).\n-- Triggered by Ser Noudenet's Holy Comet cast (25576).\nlocal PREY = 562\nlocal player = TensorCore.mGetPlayer()\nif player == nil or player.pos == nil or not TensorCore.hasBuff(player, PREY) then\n    self.used = true\n    return\nend\n\nlocal CX, CY, CZ = 100.0, 0.0, 100.0\nlocal RIM_R, TOWER_R = 19.5, 19.5\nlocal FIRST_SNAP, GAP = 421.9, 1.42\nlocal SAFE = 6.0\nlocal MAX_STEP = math.rad(24.0)\nlocal TWO_PI = math.pi * 2.0\n\nlocal function angleOf(x, z) return math.atan2(x - CX, CZ - z) end -- 0 = N, clockwise\nlocal function rimX(a) return CX + RIM_R * math.sin(a) end\nlocal function rimZ(a) return CZ - RIM_R * math.cos(a) end\n\nlocal myA = angleOf(player.pos.x, player.pos.z)\nlocal partner\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nif party ~= nil then\n    for _, e in pairs(party) do\n        if e ~= nil and e.id ~= player.id and e.pos ~= nil and TensorCore.hasBuff(e, PREY) then partner = e end\n    end\nend\n\nlocal safeA = 2.0 * math.asin(SAFE / (2.0 * RIM_R)) -- rim angle for SAFE yalms (~17.7 deg)\nlocal gap = math.pi\nlocal partnerA\nif partner ~= nil then\n    partnerA = angleOf(partner.pos.x, partner.pos.z)\n    gap = (partnerA - myA) % TWO_PI\nend\nlocal step = (gap - safeA) / 6.0\nif step > MAX_STEP then step = MAX_STEP end\nif step < safeA then step = safeA end -- cannot fit (should not happen from N/S); keep own drops apart\n\nlocal now = TensorReactions_CurrentTimer or 421.6\nlocal function ms(t)\n    local v = (t - now) * 1000.0\n    if v < 0.0 then v = 0.0 end\n    return v\nend\n\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal H = 0.05\nlocal spotAll = TensorCore.getStaticFlatDrawer(0x88FFFFFF, 1.5, 0, overlay)   -- white rings: upcoming drops\nspotAll:setHeightOffset(H)\nlocal spotNow = TensorCore.getStaticFlatDrawer(0xFF00FFFF, 3.0, 0, overlay)   -- yellow: drop here next\nspotNow:setHeightOffset(H)\nlocal danger = TensorCore.getStaticFlatDrawer(0xFF0000FF, 2.0, 0, overlay)    -- red: other prey's first comet\ndanger:setHeightOffset(H)\nlocal tower = TensorCore.getStaticFlatDrawer(0xFF00FF00, 3.0, 0, overlay)     -- green: my tower\ntower:setHeightOffset(H)\nlocal arrow = TensorCore.getCachedDrawer(0xFF0000FF, nil, 0xFF0000FF, 0xFFFFFFFF, 2)\n\nlocal function guideArrow(dur, delay, x1, z1, x2, z2)\n    local dx, dz = x2 - x1, z2 - z1\n    local dist = math.sqrt(dx * dx + dz * dz)\n    local scale = math.min(1.0, dist / 15.0)\n    local tipLen = math.max(2.0, 3.0 * scale)\n    if dist - tipLen <= 1.0 then return end\n    local heading = TensorCore.getHeadingToTarget2(x1, CY, z1, x2, CY, z2)\n    arrow:addTimedArrow(dur, x1, CY, z1, heading, dist - tipLen, math.max(0.5, scale), tipLen,\n        math.max(1.5, 3.0 * scale), delay, false, overlay)\nend\n\nlocal lastSnap = FIRST_SNAP + 6.0 * GAP\nlocal xs, zs = {}, {}\nfor k = 1, 7 do\n    local a = myA + (k - 1) * step\n    xs[k], zs[k] = rimX(a), rimZ(a)\n    local snap = FIRST_SNAP + (k - 1) * GAP\n    spotAll:addTimedCircle(ms(snap + 0.3), xs[k], CY, zs[k], 1.2, 0, false, true, overlay)\n    local from = (k == 1) and now or (snap - GAP)\n    spotNow:addTimedCircle(ms(snap + 0.3) - ms(from), xs[k], CY, zs[k], 1.6, ms(from), false, true, overlay)\nend\nfor k = 1, 6 do\n    local snap = FIRST_SNAP + (k - 1) * GAP\n    guideArrow(GAP * 1000.0, ms(snap), xs[k], zs[k], xs[k + 1], zs[k + 1])\nend\n\nif partnerA ~= nil then\n    danger:addTimedCircle(ms(lastSnap + 1.0), rimX(partnerA), CY, rimZ(partnerA), 5.0, 0, false, true, overlay)\nend\n\n-- Opposite N/S tower: started north -> south tower, started south -> north tower.\nlocal towerA = (math.cos(myA) > 0.0) and math.pi or 0.0\nlocal tx, tz = CX + TOWER_R * math.sin(towerA), CZ - TOWER_R * math.cos(towerA)\ntower:addTimedCircle(ms(lastSnap + 6.0), tx, CY, tz, 3.0, 0, false, true, overlay)\nguideArrow(5000.0, ms(lastSnap + 0.2), xs[7], zs[7], tx, tz)\n\nself.used = true\n",
							conditions = 
							{
								
								{
									"4f7b5039-f3a1-d311-b32d-cbfe3578fdaf",
									true,
								},
							},
							name = "Draw Meteor Path",
							uuid = "ebc2cc84-5d4f-a44c-8c43-b8ad648fd8ce",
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
							eventSpellID = 25576,
							name = "Holy Comet 25576",
							uuid = "4f7b5039-f3a1-d311-b32d-cbfe3578fdaf",
							version = 3,
						},
					},
				},
				displayPath = "P2 Meteors",
				eventType = 2,
				mechanicTime = 421.6,
				name = "[Draw] P2 Meteor Drop Path",
				timeRange = true,
				timelineIndex = 72,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "a7f4c3ff-2f30-4635-91bf-4612bc932861",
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
				name = "Draws",
				uuid = "a175cd7f-e839-e081-bac3-2cc6e64499f9",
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
				displayPath = "Draws",
				eventType = 13,
				execute = "local now = TensorReactions_CurrentTimer\nlocal state = DSR_DRAWS_P4_RED_CHAIN_STATE\nif type(state) ~= \"table\" then\n    state = { hits = {}, lastTimer = now }\n    DSR_DRAWS_P4_RED_CHAIN_STATE = state\nelseif state.lastTimer ~= nil and now < state.lastTimer then\n    state.hits = {}\nend\nstate.hits = state.hits or {}\nstate.lastTimer = now\n\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal drawers = DSR_DRAWS_P4_RED_CHAIN_DRAWERS\nif type(drawers) ~= \"table\" then\n    drawers = {\n        red = TensorCore.getStaticFlatDrawer(0xCCFF0000, 2.0, 0, overlay),\n        yellow = TensorCore.getStaticFlatDrawer(0xCCFFFF00, 2.0, 0, overlay),\n    }\n    DSR_DRAWS_P4_RED_CHAIN_DRAWERS = drawers\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nif party ~= nil then\n    for _, entity in pairs(party) do\n        if entity ~= nil and entity.id ~= nil and entity.pos ~= nil then\n            if TensorCore.hasBuff(entity, 2775) then\n                local yellowUntil = state.hits[entity.id]\n                local drawer = yellowUntil ~= nil and yellowUntil > now and drawers.yellow or drawers.red\n                drawer:addDonut(entity.pos.x, entity.pos.y, entity.pos.z, 3.8, 4.0, false, overlay)\n            elseif state.hits[entity.id] ~= nil and state.hits[entity.id] <= now then\n                state.hits[entity.id] = nil\n            end\n        end\n    end\nend",
				executeType = 2,
				mechanicTime = 772.7,
				name = "[Draw] P4 Red Chain Circles",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 44.3,
				timerStartOffset = 16.3,
				uuid = "c293a7b0-0650-d446-a8fa-b6cb17cc4d53",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local targetID = eventArgs.targetID\nif targetID ~= nil and targetID ~= 0 then\n    local state = DSR_DRAWS_P4_RED_CHAIN_STATE\n    if type(state) ~= \"table\" then\n        state = { hits = {} }\n        DSR_DRAWS_P4_RED_CHAIN_STATE = state\n    end\n    state.hits = state.hits or {}\n    state.hits[targetID] = TensorReactions_CurrentTimer + 1.0\nend\nself.used = true",
							conditions = 
							{
								
								{
									"920f22e3-7ccd-a80e-ac0d-4bdff26c49cf",
									true,
								},
							},
							name = "Flash hit target yellow",
							uuid = "b208a5ca-08ca-5885-b842-3bc36a3275d3",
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
							name = "Mirage Dive hit",
							spellIDList = 
							{
								26820,
							},
							uuid = "920f22e3-7ccd-a80e-ac0d-4bdff26c49cf",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 2,
				mechanicTime = 772.7,
				name = "[Draw] P4 Red Chain Hit Flash",
				timeRange = true,
				timelineIndex = 128,
				timerEndOffset = 44.3,
				timerStartOffset = 16.3,
				uuid = "becbc896-b318-2a9b-8578-61a452e47262",
				version = 2,
			},
		},
	},
	[219] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "P6 Wroth Flames",
				uuid = "6ecdd9c5-019b-ba66-87fd-3440350a5153",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- P6 Wroth Flames spots, west (Nidhogg, x 78) -> east (Hraesvelgr).\n-- Triggered by Nidhogg's Hot Wing (27947) / Hot Tail (27949) channel, ~7 s before Spreading Flames\n-- (2758, 5y spread) and Entangled Flames (2759, 4y pair stack) resolve. Spots: BossmodReborn standard.\n--   NA (toolbox P6 plan): spreads west -> east M1 M2 R1 R2 H1 H2 T1 T2 at x 82/88/94/100;\n--      stacks east at 109 (closer to middle, higher priority) and 118 (by Hraesvelgr).\n--   JP Mana (Notion cheatsheet): mirrored, priority MT ST D1 D2 D3 D4 H1 H2 west -> east;\n--      stacks at 82/91 (Nidhogg side), spreads at 100/106/112/118.\n-- Lane (z), from the Hot Wing/Tail AoEs (rects from x 78, heading east):\n--   Hot Wing = two 21-wide side cleaves (z 75-96 and 104-125) -> stand on z 100.\n--   Hot Tail = one 16-wide centre cleave (z 92-108) -> z 85 or 115 (where groups stand in the logs), away from the\n--   baited Akh Morn puddles (recorded by \"[Draw] P6 Akh Morn Puddle Side\").\nlocal settingsPath = GetLuaModsPath() .. [[DSR_DRAWS_WrothSettings.lua]]\nif not DSR_DRAWS_WROTH_SETTINGS then\n    DSR_DRAWS_WROTH_SETTINGS = FileExists(settingsPath) and (FileLoad(settingsPath) or {}) or {}\nend\nlocal STRAT = (DSR_DRAWS_WROTH_SETTINGS.strategy == \"NA\") and \"NA\" or \"MANA\"\n\n-- Job IDs: PLD19 WAR21 DRK32 GNB37 | MNK20 DRG22 NIN30 SAM34 RPR39 VPR41 | BRD23 MCH31 DNC38\n-- BLM25 SMN27 RDM35 PCT42 | WHM24 AST33 (H1) SCH28 SGE40 (H2). Used only for players not in the roster.\nlocal LAYOUTS = {\n    NA = {\n        spreadX = { 82.0, 88.0, 94.0, 100.0 },\n        stackX = { 109.0, 118.0 },\n        slotOrder = { \"M1\", \"M2\", \"R1\", \"R2\", \"H1\", \"H2\", \"T1\", \"T2\" },\n        jobOrder = { 20, 22, 30, 34, 39, 41, 23, 31, 38, 25, 27, 35, 42, 24, 33, 28, 40, 19, 21, 32, 37 },\n    },\n    MANA = {\n        spreadX = { 100.0, 106.0, 112.0, 118.0 },\n        stackX = { 82.0, 91.0 },\n        slotOrder = { \"T1\", \"T2\", \"M1\", \"M2\", \"R1\", \"R2\", \"H1\", \"H2\" },\n        jobOrder = { 19, 21, 32, 37, 20, 22, 30, 34, 39, 41, 23, 31, 38, 25, 27, 35, 42, 24, 33, 28, 40 },\n    },\n}\nlocal SPREAD_BUFF, STACK_BUFF = 2758, 2759\nlocal DURATION = 7500.0 -- until the flames resolve\nlocal CY = 0.0\n\nlocal laneZ\nif eventArgs.spellID == 27947 then\n    laneZ = 100.0\nelseif eventArgs.spellID == 27949 then\n    local p = data.dsr_wroth_puddles\n    if p == nil or p.n == nil or p.n == 0 then\n        d(\"[DSR Wroth] Hot Tail but no Akh Morn puddles recorded: no spots drawn\")\n        self.used = true\n        return\n    end\n    laneZ = (p.sumZ > 0.0) and 85.0 or 115.0 -- puddles south -> north lane, puddles north -> south lane\nelse\n    self.used = true\n    return\nend\n\nlocal layout = LAYOUTS[STRAT]\nlocal SPREAD_X, STACK_X = layout.spreadX, layout.stackX\n\nlocal rank = {}\nfor i, job in ipairs(layout.jobOrder) do rank[job] = 100 + i end\nfor i, slot in ipairs(layout.slotOrder) do rank[slot] = i end\n\n-- Anyone's roster: slot by roster lookup, else by matching the roster's member names.\nlocal roster = AnyoneCore ~= nil and AnyoneCore.Roster or nil\nlocal slotByName = {}\nif roster ~= nil and roster.members ~= nil then\n    local ok, members = pcall(roster.members)\n    if ok and type(members) == \"table\" then\n        for slot, info in pairs(members) do\n            if type(info) == \"table\" and info.name ~= nil then slotByName[info.name] = slot end\n        end\n    end\nend\nlocal function priority(e)\n    local slot\n    if roster ~= nil and roster.slotOf ~= nil then\n        local ok, s = pcall(roster.slotOf, e)\n        if ok and type(s) == \"string\" then slot = s end\n    end\n    if slot == nil or rank[slot] == nil then slot = slotByName[e.name] end\n    if slot ~= nil and rank[slot] ~= nil then return rank[slot] end\n    return rank[e.job] or 999\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal spreads, stackers, partners = {}, {}, {}\nlocal me = TensorCore.mGetPlayer()\nif party ~= nil then\n    for _, e in pairs(party) do\n        if e ~= nil then\n            local hasSpread = TensorCore.hasBuff(e, SPREAD_BUFF)\n            local hasStack = TensorCore.hasBuff(e, STACK_BUFF)\n            if hasSpread and not hasStack then\n                spreads[#spreads + 1] = e\n            elseif hasStack and not hasSpread then\n                stackers[#stackers + 1] = e\n            elseif not hasSpread and not hasStack then\n                partners[#partners + 1] = e\n            end\n        end\n    end\nend\nlocal function sortPriority(list)\n    table.sort(list, function(a, b)\n        local ra, rb = priority(a), priority(b)\n        if ra ~= rb then return ra < rb end\n        return a.id < b.id\n    end)\nend\nsortPriority(spreads)\nsortPriority(stackers)\nsortPriority(partners)\n\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal height = 0.05\nlocal DOT_R, MY_R = 0.5, 1.0\nlocal dot = TensorCore.getStaticFlatDrawer(0x55FFFFFF, 1.0, 0, overlay)  -- faint white: other spots\ndot:setHeightOffset(height)\nlocal mine = TensorCore.getStaticFlatDrawer(0x9900FF00, 2.0, 0, overlay) -- green: my spot\nmine:setHeightOffset(height)\n\nlocal myX\nlocal valid = #spreads == 4 and #stackers == 2 and #partners == 2\nif valid and me ~= nil then\n    local function findIndex(list)\n        for i, e in ipairs(list) do\n            if e.id == me.id then return i end\n        end\n    end\n    local si, ki, pi = findIndex(spreads), findIndex(stackers), findIndex(partners)\n    if si then myX = SPREAD_X[si]\n    elseif ki then myX = STACK_X[ki]\n    elseif pi then myX = STACK_X[pi] end\nend\nfor _, x in ipairs(SPREAD_X) do\n    if myX == x then mine:addTimedCircle(DURATION, x, CY, laneZ, MY_R, 0, false, true, overlay)\n    else dot:addTimedCircle(DURATION, x, CY, laneZ, DOT_R, 0, false, true, overlay) end\nend\nfor _, x in ipairs(STACK_X) do\n    if myX == x then mine:addTimedCircle(DURATION, x, CY, laneZ, MY_R, 0, false, true, overlay)\n    else dot:addTimedCircle(DURATION, x, CY, laneZ, DOT_R, 0, false, true, overlay) end\nend\n\n-- Guide arrow (the user's arrow style) from where I stand now to my spot.\nif myX ~= nil and me ~= nil and me.pos ~= nil then\n    local dx, dz = myX - me.pos.x, laneZ - me.pos.z\n    local dist = math.sqrt(dx * dx + dz * dz)\n    local scale = math.min(1.0, dist / 15.0)\n    local tipLen = math.max(2.0, 3.0 * scale)\n    if dist - tipLen > 1.0 then\n        local arrow = TensorCore.getCachedDrawer(0xFF0000FF, nil, 0xFF0000FF, 0xFFFFFFFF, 2)\n        local heading = TensorCore.getHeadingToTarget2(me.pos.x, CY, me.pos.z, myX, CY, laneZ)\n        arrow:addTimedArrow(DURATION, me.pos.x, CY, me.pos.z, heading, dist - tipLen, math.max(0.5, scale), tipLen,\n            math.max(1.5, 3.0 * scale), 0, false, overlay)\n    end\nend\n\nself.used = true\n",
							conditions = 
							{
								
								{
									"5d90ed34-b25e-d47c-a046-5ef45ccf15fa",
									true,
								},
							},
							name = "Draw Wroth Flames Spots",
							uuid = "65ff9235-c989-fb50-a059-1b4f560e5dc1",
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
							name = "Hot Wing/Tail channel",
							spellIDList = 
							{
								27947,
								27949,
							},
							uuid = "5d90ed34-b25e-d47c-a046-5ef45ccf15fa",
							version = 3,
						},
					},
				},
				displayPath = "P6 Wroth Flames",
				eventType = 3,
				mechanicTime = 1306.5,
				name = "[Draw] P6 Wroth Flames Spots",
				timeRange = true,
				timelineIndex = 219,
				timerEndOffset = -3,
				timerStartOffset = -9,
				uuid = "31d61cfb-e082-c183-a18c-694c517abf78",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- P6 Wroth Flames: spread / stack spots, west -> east.\n-- Triggered when Nidhogg starts Hot Wing (27947) or Hot Tail (27949), ~7s before\n-- Spreading Flames (2758, 5y) and Entangled Flames (2759, 4y) resolve.\n--\n-- STRAT: \"NA\"   = spreads on Nidhogg's (west) side, stacks by Hraesvelgr (east).\n--                 Spread priority west -> east: M1 M2 R1 R2 H1 H2 T1 T2.\n--        \"MANA\" = mirrored: stacks on Nidhogg's side, spreads toward Hraesvelgr.\n--                 Spread priority west -> east: T1 T2 M1 M2 R1 R2 H1 H2 (MT ST D1 D2 D3 D4 H1 H2).\n-- Priority comes from Anyone's roster (AnyoneCore.Roster slots). Anyone not found in the\n-- roster falls back to the job order below, after everyone who is.\nlocal STRAT = \"MANA\"\n\n-- Job IDs: MNK20 DRG22 NIN30 SAM34 RPR39 VPR41 BRD23 MCH31 DNC38 BLM25 SMN27 RDM35 PCT42\n-- WHM24 SCH28 AST33 SGE40 PLD19 WAR21 DRK32 GNB37. Same-role ties use this order; edit to match your party.\nlocal LAYOUTS = {\n    NA = {\n        spreadX = { 82.0, 88.0, 94.0, 100.0 },   -- spread #1..#4\n        stackX = { 109.0, 117.0 },                -- stack 2 (closer to middle), stack 1 (by Hraesvelgr)\n        slotOrder = { \"M1\", \"M2\", \"R1\", \"R2\", \"H1\", \"H2\", \"T1\", \"T2\" },\n        jobOrder = { 20, 22, 30, 34, 39, 41, 23, 31, 38, 25, 27, 35, 42, 24, 28, 33, 40, 19, 21, 32, 37 },\n    },\n    MANA = {\n        spreadX = { 100.0, 106.0, 112.0, 118.0 }, -- spread #1..#4\n        stackX = { 83.0, 91.0 },                  -- stack 1 (by Nidhogg), stack 2 (closer to middle)\n        -- Tanks, melee (D1/D2), phys ranged (D3), caster (D4), H1 (WHM/AST), H2 (SCH/SGE)\n        slotOrder = { \"T1\", \"T2\", \"M1\", \"M2\", \"R1\", \"R2\", \"H1\", \"H2\" },\n        jobOrder = { 19, 21, 32, 37, 20, 22, 30, 34, 39, 41, 23, 31, 38, 25, 27, 35, 42, 24, 33, 28, 40 },\n    },\n}\n\nlocal SPREAD_BUFF, STACK_BUFF = 2758, 2759\nlocal ROW_Z = { [27947] = 100.0, [27949] = 85.0 }      -- Hot Wing: middle row; Hot Tail: north row\nlocal DURATION = 7500.0                                 -- until the flames resolve (~1307.3)\nlocal CY = 0.0\n\nlocal layout = LAYOUTS[STRAT] or LAYOUTS.NA\nlocal SPREAD_X = layout.spreadX\nlocal STACK_A_X, STACK_B_X = layout.stackX[1], layout.stackX[2]\nlocal JOB_ORDER = layout.jobOrder\n\nlocal rowZ = ROW_Z[eventArgs.spellID]\nif rowZ == nil then\n    self.used = true\n    return\nend\n\nlocal rank = {}\nfor i, job in ipairs(JOB_ORDER) do rank[job] = 100 + i end\nfor i, slot in ipairs(layout.slotOrder) do rank[slot] = i end\n\n-- Anyone's roster: slot by roster lookup, else by matching the roster's member names.\nlocal roster = AnyoneCore ~= nil and AnyoneCore.Roster or nil\nlocal slotByName = {}\nif roster ~= nil and roster.members ~= nil then\n    local ok, members = pcall(roster.members)\n    if ok and type(members) == \"table\" then\n        for slot, info in pairs(members) do\n            if type(info) == \"table\" and info.name ~= nil then slotByName[info.name] = slot end\n        end\n    end\nend\nlocal function priority(e)\n    local slot\n    if roster ~= nil and roster.slotOf ~= nil then\n        local ok, s = pcall(roster.slotOf, e)\n        if ok and type(s) == \"string\" then slot = s end\n    end\n    if slot == nil or rank[slot] == nil then slot = slotByName[e.name] end\n    if slot ~= nil and rank[slot] ~= nil then return rank[slot] end\n    return rank[e.job] or 999\nend\n\nlocal party = TensorCore.getEntityGroupList(\"Party\")\nlocal spreads, me = {}, TensorCore.mGetPlayer()\nlocal myIsSpread, myIsStack = false, false\nif party ~= nil then\n    for _, e in pairs(party) do\n        if e ~= nil and TensorCore.hasBuff(e, SPREAD_BUFF) then\n            spreads[#spreads + 1] = e\n            if me ~= nil and e.id == me.id then myIsSpread = true end\n        elseif e ~= nil and me ~= nil and e.id == me.id and TensorCore.hasBuff(e, STACK_BUFF) then\n            myIsStack = true\n        end\n    end\nend\n\ntable.sort(spreads, function(a, b)\n    local ra, rb = priority(a), priority(b)\n    if ra ~= rb then return ra < rb end\n    return a.id < b.id\nend)\n\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal height = 0.05\n-- Minimal markers: small dots for the other spots, one small bright marker for mine.\nlocal DOT_R, MY_R = 0.5, 1.0\nlocal dot = TensorCore.getStaticFlatDrawer(0x55FFFFFF, 1.0, 0, overlay)        -- faint white, other spots\ndot:setHeightOffset(height)\nlocal mine = TensorCore.getStaticFlatDrawer(0x9900FF00, 2.0, 0, overlay)       -- green, my spot\nmine:setHeightOffset(height)\nlocal arrow = TensorCore.getStaticFlatDrawer(0xAA00FF00, 1.0, 0, overlay)\narrow:setHeightOffset(height)\n\nlocal myX\nfor i = 1, #SPREAD_X do\n    local isMine = myIsSpread and spreads[i] ~= nil and spreads[i].id == me.id\n    if isMine then\n        mine:addTimedCircle(DURATION, SPREAD_X[i], CY, rowZ, MY_R, 0, false, true, overlay)\n        myX = SPREAD_X[i]\n    else\n        dot:addTimedCircle(DURATION, SPREAD_X[i], CY, rowZ, DOT_R, 0, false, true, overlay)\n    end\nend\n\nlocal stackMine = (not myIsSpread)   -- stack holders and unmarked players both go to a stack spot\nfor _, x in ipairs({ STACK_A_X, STACK_B_X }) do\n    if stackMine then\n        mine:addTimedCircle(DURATION, x, CY, rowZ, MY_R, 0, false, true, overlay)\n    else\n        dot:addTimedCircle(DURATION, x, CY, rowZ, DOT_R, 0, false, true, overlay)\n    end\nend\n\n-- Thin arrow from where I stand now toward my spot (nearest stack spot if I'm a stack/unmarked player).\nif me ~= nil and me.pos ~= nil then\n    local tx = myX\n    if tx == nil then\n        tx = (math.abs(me.pos.x - STACK_A_X) <= math.abs(me.pos.x - STACK_B_X)) and STACK_A_X or STACK_B_X\n    end\n    local dx, dz = tx - me.pos.x, rowZ - me.pos.z\n    local dist = math.sqrt(dx * dx + dz * dz)\n    if dist > 3.0 then\n        local heading = TensorCore.getHeadingToTarget2(me.pos.x, CY, me.pos.z, tx, CY, rowZ)\n        arrow:addTimedArrow(DURATION, me.pos.x, CY, me.pos.z, heading, dist - 2.0, 0.15, 0.8, 0.7, 0, false, overlay)\n    end\nend\n\nself.used = true\n",
							conditions = 
							{
								
								{
									"039428d4-70fb-fef3-bf63-140996b28780",
									true,
								},
							},
							name = "Draw Wroth Flames Spots",
							uuid = "83cc6c5e-c9ba-452f-a68a-0554199a32c4",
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
							name = "Hot Wing/Tail channel",
							spellIDList = 
							{
								27947,
								27949,
							},
							uuid = "039428d4-70fb-fef3-bf63-140996b28780",
							version = 3,
						},
					},
				},
				displayPath = "P6 Wroth Flames",
				enabled = false,
				eventType = 3,
				mechanicTime = 1306.5,
				name = "[Draw] P6 Wroth Flames Spots (Mana)",
				timeRange = true,
				timelineIndex = 219,
				timerEndOffset = -3,
				timerStartOffset = -9,
				uuid = "d10e094f-b094-751c-89ee-7462075900cd",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- P6: remember which side (N/S) the baited Akh Morn puddles (EventObj 2012803) landed on,\n-- for the Hot Tail lane in \"[Draw] P6 Wroth Flames Spots\".\nlocal p = data.dsr_wroth_puddles\nif p == nil then\n    p = { sumZ = 0.0, n = 0 }\n    data.dsr_wroth_puddles = p\nend\nif eventArgs.z ~= nil then\n    p.sumZ = p.sumZ + (eventArgs.z - 100.0)\n    p.n = p.n + 1\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"ac6c044c-8d6e-995e-a6ab-83a137e3a6e3",
									true,
								},
							},
							name = "Remember puddle side",
							uuid = "65009fe6-a16c-c2f3-8206-d58cb6b50645",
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
							eventEntityContentID = 2012803,
							name = "Akh Morn puddle",
							uuid = "ac6c044c-8d6e-995e-a6ab-83a137e3a6e3",
							version = 3,
						},
					},
				},
				displayPath = "P6 Wroth Flames",
				eventType = 29,
				mechanicTime = 1306.5,
				name = "[Draw] P6 Akh Morn Puddle Side",
				timeRange = true,
				timelineIndex = 219,
				timerEndOffset = -7,
				timerStartOffset = -16,
				uuid = "32ab5049-c1de-7bbe-aa16-c93949055e4b",
				version = 2,
			},
		},
	},
	[244] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "bc338b05-8f25-1f6a-935a-fd09b7cf74e3",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if eventArgs.entityContentID ~= 11319 then self.used = true return end\nlocal aura = eventArgs.newActiveAura1\nif aura ~= 1119 and aura ~= 1120 then self.used = true return end\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nif boss == nil or boss.pos == nil then self.used = true return end\nlocal nowMs = Now()\nlocal bossX, bossZ = boss.pos.x, boss.pos.z\nlocal iceIn = aura == 1120\nlocal CX, CY, CZ = 100.0, 0.0, 100.0\nlocal lines, count, hitAt = {}, 0, nil\nfor _, a in ipairs(Argus.getCurrentAOEs()) do\n    if a.aoeID == 28060 then\n        count = count + 1\n        if a.aoeCastType ~= 2 or a.aoeLength == nil or a.aoeLength <= 0 then self.used = true return end\n        lines[count] = { x = a.x, z = a.z, h = a.heading, r = a.aoeLength }\n        local t = a.startTime + a.duration * 1000.0\n        if hitAt == nil or t < hitAt then hitAt = t end\n    end\nend\nif count < 3 or hitAt == nil then self.used = true return end\nlocal HIT_R = lines[1].r\nfor i = 2, count do\n    if math.abs(lines[i].r - HIT_R) > 0.01 then self.used = true return end\nend\nlocal ARENA_R, STEP = 20.0, 7.0\nlocal WAVES = 5\nlocal firstImpact = hitAt - nowMs + 270.0\nlocal inOutRemaining = hitAt - nowMs - 900.0\nif inOutRemaining <= 0 then self.used = true return end\nlocal waveOffsets, linger = {0, 1860, 3720, 5580, 7330}, 300.0\nlocal channel, height = 7, 0.05\nlocal hits = {}\nfor w = 1, WAVES do hits[w] = {} end\nlocal halfPi = math.pi * 0.5\nfor _, s in ipairs(lines) do\n    hits[1][#hits[1] + 1] = { x = s.x, z = s.z }\n    for w = 2, WAVES do\n        local d = STEP * (w - 1)\n        for b = -1, 1 do\n            local hd = s.h + b * halfPi\n            local x, z = s.x + math.sin(hd) * d, s.z + math.cos(hd) * d\n            local dx, dz = x - CX, z - CZ\n            if dx * dx + dz * dz < (ARENA_R + HIT_R) ^ 2 then\n                hits[w][#hits[w] + 1] = { x = x, z = z }\n            end\n        end\n    end\nend\nlocal function waveTime(w)\n    if w <= 0 then return 0.0 end\n    return firstImpact + waveOffsets[w]\nend\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal baseFlags = Argus2.RenderFlags.FLAG_OCCLUSION_BASE | overlay\nlocal cutFlags = Argus2.RenderFlags.FLAG_OCCLUDE | overlay\nlocal base = TensorCore.getCachedFlatDrawer(0x5500FF00, 0x5500FF00, 0x5500FF00, 0xFFFFFFFF, 2, channel, baseFlags)\nbase:setHeightOffset(height)\nbase:addTimedCircle(waveTime(WAVES) + linger, CX, CY, CZ, ARENA_R, 0, false, true, baseFlags)\nlocal cut = TensorCore.getStaticFlatDrawer(0x00000000, 0.0, channel, cutFlags)\ncut:setHeightOffset(height)\nif iceIn then\n    cut:addTimedDonut(inOutRemaining + linger, bossX, CY, bossZ, 8.0, ARENA_R, 0, false, true, cutFlags)\nelse\n    cut:addTimedCircle(inOutRemaining + linger, bossX, CY, bossZ, 8.0, 0, false, true, cutFlags)\nend\nfor w = 1, WAVES do\n    local startMs = waveTime(w - 1)\n    local duration = waveTime(w) - startMs + linger\n    for _, p in ipairs(hits[w]) do\n        cut:addTimedCircle(duration, p.x, CY, p.z, HIT_R, startMs, false, true, cutFlags)\n    end\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"c69a6fea-03b0-1379-8119-c30111a4a77b",
									true,
								},
							},
							name = "Draw Exaflare Safe Area",
							uuid = "39d9788f-515e-3087-9a04-a3c910a6d791",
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
							eventEntityContentID = 11319,
							eventSpellID = 28060,
							name = "Thordan Aura",
							uuid = "c69a6fea-03b0-1379-8119-c30111a4a77b",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 25,
				mechanicTime = 1553,
				name = "[Draw] P7 Exaflare Safe Spot 1",
				timeRange = true,
				timelineIndex = 244,
				timerEndOffset = -2,
				timerStartOffset = -12,
				uuid = "ba8d1c95-d282-52b7-a2be-d5ecf073e94e",
				version = 2,
			},
		},
	},
	[257] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "33dd0be3-edec-b608-bac1-698479d61801",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if eventArgs.entityContentID ~= 11319 then self.used = true return end\nlocal aura = eventArgs.newActiveAura1\nif aura ~= 1119 and aura ~= 1120 then self.used = true return end\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nif boss == nil or boss.pos == nil then self.used = true return end\nlocal nowMs = Now()\nlocal bossX, bossZ = boss.pos.x, boss.pos.z\nlocal iceIn = aura == 1120\nlocal CX, CY, CZ = 100.0, 0.0, 100.0\nlocal lines, count, hitAt = {}, 0, nil\nfor _, a in ipairs(Argus.getCurrentAOEs()) do\n    if a.aoeID == 28060 then\n        count = count + 1\n        if a.aoeCastType ~= 2 or a.aoeLength == nil or a.aoeLength <= 0 then self.used = true return end\n        lines[count] = { x = a.x, z = a.z, h = a.heading, r = a.aoeLength }\n        local t = a.startTime + a.duration * 1000.0\n        if hitAt == nil or t < hitAt then hitAt = t end\n    end\nend\nif count < 3 or hitAt == nil then self.used = true return end\nlocal HIT_R = lines[1].r\nfor i = 2, count do\n    if math.abs(lines[i].r - HIT_R) > 0.01 then self.used = true return end\nend\nlocal ARENA_R, STEP = 20.0, 7.0\nlocal WAVES = 5\nlocal firstImpact = hitAt - nowMs + 270.0\nlocal inOutRemaining = hitAt - nowMs - 900.0\nif inOutRemaining <= 0 then self.used = true return end\nlocal waveOffsets, linger = {0, 1860, 3720, 5580, 7330}, 300.0\nlocal channel, height = 7, 0.05\nlocal hits = {}\nfor w = 1, WAVES do hits[w] = {} end\nlocal halfPi = math.pi * 0.5\nfor _, s in ipairs(lines) do\n    hits[1][#hits[1] + 1] = { x = s.x, z = s.z }\n    for w = 2, WAVES do\n        local d = STEP * (w - 1)\n        for b = -1, 1 do\n            local hd = s.h + b * halfPi\n            local x, z = s.x + math.sin(hd) * d, s.z + math.cos(hd) * d\n            local dx, dz = x - CX, z - CZ\n            if dx * dx + dz * dz < (ARENA_R + HIT_R) ^ 2 then\n                hits[w][#hits[w] + 1] = { x = x, z = z }\n            end\n        end\n    end\nend\nlocal function waveTime(w)\n    if w <= 0 then return 0.0 end\n    return firstImpact + waveOffsets[w]\nend\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal baseFlags = Argus2.RenderFlags.FLAG_OCCLUSION_BASE | overlay\nlocal cutFlags = Argus2.RenderFlags.FLAG_OCCLUDE | overlay\nlocal base = TensorCore.getCachedFlatDrawer(0x5500FF00, 0x5500FF00, 0x5500FF00, 0xFFFFFFFF, 2, channel, baseFlags)\nbase:setHeightOffset(height)\nbase:addTimedCircle(waveTime(WAVES) + linger, CX, CY, CZ, ARENA_R, 0, false, true, baseFlags)\nlocal cut = TensorCore.getStaticFlatDrawer(0x00000000, 0.0, channel, cutFlags)\ncut:setHeightOffset(height)\nif iceIn then\n    cut:addTimedDonut(inOutRemaining + linger, bossX, CY, bossZ, 8.0, ARENA_R, 0, false, true, cutFlags)\nelse\n    cut:addTimedCircle(inOutRemaining + linger, bossX, CY, bossZ, 8.0, 0, false, true, cutFlags)\nend\nfor w = 1, WAVES do\n    local startMs = waveTime(w - 1)\n    local duration = waveTime(w) - startMs + linger\n    for _, p in ipairs(hits[w]) do\n        cut:addTimedCircle(duration, p.x, CY, p.z, HIT_R, startMs, false, true, cutFlags)\n    end\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"9bff105c-5da8-c192-a5e1-20e6dedad702",
									true,
								},
							},
							name = "Draw Exaflare Safe Area",
							uuid = "6446047c-ff9d-b7e6-a0f5-a4449c24ffc2",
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
							eventEntityContentID = 11319,
							eventSpellID = 28060,
							name = "Thordan Aura",
							uuid = "9bff105c-5da8-c192-a5e1-20e6dedad702",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 25,
				mechanicTime = 1632,
				name = "[Draw] P7 Exaflare Safe Spot 2",
				timeRange = true,
				timelineIndex = 257,
				timerEndOffset = -2,
				timerStartOffset = -12,
				uuid = "31dfd636-e40a-4c3a-907e-683e03da38af",
				version = 2,
			},
		},
	},
	[270] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Draws",
				uuid = "22473a95-6975-6022-af04-06e25bd8a84e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "if eventArgs.entityContentID ~= 11319 then self.used = true return end\nlocal aura = eventArgs.newActiveAura1\nif aura ~= 1119 and aura ~= 1120 then self.used = true return end\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nif boss == nil or boss.pos == nil then self.used = true return end\nlocal nowMs = Now()\nlocal bossX, bossZ = boss.pos.x, boss.pos.z\nlocal iceIn = aura == 1120\nlocal CX, CY, CZ = 100.0, 0.0, 100.0\nlocal lines, count, hitAt = {}, 0, nil\nfor _, a in ipairs(Argus.getCurrentAOEs()) do\n    if a.aoeID == 28060 then\n        count = count + 1\n        if a.aoeCastType ~= 2 or a.aoeLength == nil or a.aoeLength <= 0 then self.used = true return end\n        lines[count] = { x = a.x, z = a.z, h = a.heading, r = a.aoeLength }\n        local t = a.startTime + a.duration * 1000.0\n        if hitAt == nil or t < hitAt then hitAt = t end\n    end\nend\nif count < 3 or hitAt == nil then self.used = true return end\nlocal HIT_R = lines[1].r\nfor i = 2, count do\n    if math.abs(lines[i].r - HIT_R) > 0.01 then self.used = true return end\nend\nlocal ARENA_R, STEP = 20.0, 7.0\nlocal WAVES = 5\nlocal firstImpact = hitAt - nowMs + 270.0\nlocal inOutRemaining = hitAt - nowMs - 900.0\nif inOutRemaining <= 0 then self.used = true return end\nlocal waveOffsets, linger = {0, 1860, 3720, 5580, 7330}, 300.0\nlocal channel, height = 7, 0.05\nlocal hits = {}\nfor w = 1, WAVES do hits[w] = {} end\nlocal halfPi = math.pi * 0.5\nfor _, s in ipairs(lines) do\n    hits[1][#hits[1] + 1] = { x = s.x, z = s.z }\n    for w = 2, WAVES do\n        local d = STEP * (w - 1)\n        for b = -1, 1 do\n            local hd = s.h + b * halfPi\n            local x, z = s.x + math.sin(hd) * d, s.z + math.cos(hd) * d\n            local dx, dz = x - CX, z - CZ\n            if dx * dx + dz * dz < (ARENA_R + HIT_R) ^ 2 then\n                hits[w][#hits[w] + 1] = { x = x, z = z }\n            end\n        end\n    end\nend\nlocal function waveTime(w)\n    if w <= 0 then return 0.0 end\n    return firstImpact + waveOffsets[w]\nend\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal baseFlags = Argus2.RenderFlags.FLAG_OCCLUSION_BASE | overlay\nlocal cutFlags = Argus2.RenderFlags.FLAG_OCCLUDE | overlay\nlocal base = TensorCore.getCachedFlatDrawer(0x5500FF00, 0x5500FF00, 0x5500FF00, 0xFFFFFFFF, 2, channel, baseFlags)\nbase:setHeightOffset(height)\nbase:addTimedCircle(waveTime(WAVES) + linger, CX, CY, CZ, ARENA_R, 0, false, true, baseFlags)\nlocal cut = TensorCore.getStaticFlatDrawer(0x00000000, 0.0, channel, cutFlags)\ncut:setHeightOffset(height)\nif iceIn then\n    cut:addTimedDonut(inOutRemaining + linger, bossX, CY, bossZ, 8.0, ARENA_R, 0, false, true, cutFlags)\nelse\n    cut:addTimedCircle(inOutRemaining + linger, bossX, CY, bossZ, 8.0, 0, false, true, cutFlags)\nend\nfor w = 1, WAVES do\n    local startMs = waveTime(w - 1)\n    local duration = waveTime(w) - startMs + linger\n    for _, p in ipairs(hits[w]) do\n        cut:addTimedCircle(duration, p.x, CY, p.z, HIT_R, startMs, false, true, cutFlags)\n    end\nend\nself.used = true\n",
							conditions = 
							{
								
								{
									"84fe600a-fc56-1adb-8f38-8f25200dca16",
									true,
								},
							},
							name = "Draw Exaflare Safe Area",
							uuid = "c2776b9c-77ed-60e3-9d45-491d1a79420b",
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
							eventEntityContentID = 11319,
							eventSpellID = 28060,
							name = "Thordan Aura",
							uuid = "84fe600a-fc56-1adb-8f38-8f25200dca16",
							version = 3,
						},
					},
				},
				displayPath = "Draws",
				eventType = 25,
				mechanicTime = 1712,
				name = "[Draw] P7 Exaflare Safe Spot 3",
				timeRange = true,
				timelineIndex = 270,
				timerEndOffset = -2,
				timerStartOffset = -12,
				uuid = "05f1fb0d-4e02-0843-bc77-055194b9f8ff",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "dsw",
	version = "1.0.5",
}



return tbl