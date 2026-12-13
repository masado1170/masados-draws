local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Normal Raids",
			uuid = "d1cbe6cb-e0d1-2816-820f-876efdc0bcd1",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Normal Raids",
			name = "Eden's Verse: Iconoclasm",
			uuid = "c42aba85-9098-02b9-b114-03fa5472fb00",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Records the AoEs the safe-area draw uses.\n-- Bird cloud lanes (Light's/Dark's Course): 10y wide rects from the cloud, 50y long (25y when it ends in the centre portal).\n-- Each lane remembers its colour, so the draw can keep the lane your aspect needs.\n-- Portal exits: the side rows the clouds come back out on. An exit has the SAME colour as the lane that went in\n-- (light 19518 -> light exits 19520, dark 19521 -> dark exits 19523), so it swaps your aspect like that lane.\n-- Stygian Sword (the ground circle) is left to Moogle's normal draw, not the subtractive one.\nlocal a = eventArgs\nif not (a.contentID == 9299 and (a.aoeWidth or 0) > 0) then self.used = true return end\nlocal p = TensorCore.mGetPlayer()\nlocal now = Now()\ndata.e7nHz = data.e7nHz or {}\nlocal list = data.e7nHz\nfor i = #list, 1, -1 do\n    if list[i].t < now then table.remove(list, i) end\nend\nlocal function add(hz, dur)\n    hz.s = now + dur * 1000\n    hz.t = hz.s + 300\n    list[#list + 1] = hz\nend\nlocal id = a.aoeID\nlocal dark = id == 19517 or id == 19521 or id == 19491\nadd({ rect = true, dark = dark, x = a.x, z = a.z, h = a.heading or 0, L = a.aoeLength or 50, W = a.aoeWidth }, a.duration or 6.7)\nlocal st = data.e7nPortal\nif st and p then\n    local west = st.fx[6] or st.fx[7]\n    local east = st.fx[8] or st.fx[9]\n    if west or east then\n        local wx, wh = 75, 1.5708\n        if east then wx, wh = 125, -1.5708 end\n        local night = TensorCore.hasBuff(p, 2238) or TensorCore.hasBuff(p, 2239)\n        local lx = math.floor(a.x + 0.5)\n        local rows, delay\n        if st.fx[13] and id == 20067 then\n            -- Centre portals (Words of Motion): lane 95 comes out first, lane 105 second\n            if west then rows = { lx == 95 and 115 or 105 } else rows = { lx == 95 and 105 or 115 } end\n            delay = 13\n        elseif st.fx[11] and (id == 19518 or id == 19521) then\n            -- South portals: the lanes that enter the portal are 19518 (light) and, in Words of Night, also 19521 (dark).\n            -- Rows 115+95 when it is the inner lane nearer the exit side (105 for east, 95 for west), else rows 105+85.\n            -- Matches every south-portal round in your logs (Motion and Night, both colours).\n            local near = (east and lx == 105) or (west and lx == 95)\n            rows = near and { 115, 95 } or { 105, 85 }\n            delay = night and 10.1 or 13\n        end\n        if rows then\n            for _, z in ipairs(rows) do\n                add({ rect = true, exit = true, dark = dark, x = wx, z = z, h = wh, L = 50, W = 10 }, delay)\n            end\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"c378d158-9d99-d2d5-9ff7-161add7d7f54",
								true,
							},
						},
						name = "Record lanes and portal exits",
						uuid = "c2b9b787-0bc9-5045-940d-399d90c4a671",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "c378d158-9d99-d2d5-9ff7-161add7d7f54",
						version = 3,
					},
				},
			},
			displayPath = "Normal Raids/Eden's Verse: Iconoclasm",
			eventType = 18,
			execute = "-- Eden's Verse: Iconoclasm (map 904). Records the AoEs the safe-area draw uses.\n-- Bird cloud lanes (Light's/Dark's Course): 10y wide rects from the cloud, 50y long (25y when it ends in the centre portal).\n-- Each lane remembers its colour, so the draw can keep the lane your aspect needs.\n-- Stygian Sword: 6y circle at its target spot.\n-- Portal exits: the side rows the clouds come back out on. They count as light (they swap your aspect like a light hit).\nlocal a = eventArgs\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 904 then return end\nlocal now = Now()\ndata.e7nHz = data.e7nHz or {}\nlocal list = data.e7nHz\nfor i = #list, 1, -1 do\n    if list[i].t < now then table.remove(list, i) end\nend\nlocal function add(hz, dur)\n    hz.s = now + dur * 1000\n    hz.t = hz.s + 300\n    list[#list + 1] = hz\nend\nif a.contentID == 9299 and (a.aoeWidth or 0) > 0 then\n    local id = a.aoeID\n    local dark = id == 19517 or id == 19521 or id == 19491\n    add({ rect = true, dark = dark, x = a.x, z = a.z, h = a.heading or 0, L = a.aoeLength or 50, W = a.aoeWidth }, a.duration or 6.7)\n    local st = data.e7nPortal\n    if st then\n        local west = st.fx[6] or st.fx[7]\n        local east = st.fx[8] or st.fx[9]\n        if west or east then\n            local wx, wh = 75, 1.5708\n            if east then wx, wh = 125, -1.5708 end\n            local night = TensorCore.hasBuff(p, 2238) or TensorCore.hasBuff(p, 2239)\n            local lx = math.floor(a.x + 0.5)\n            local rows, delay\n            if st.fx[13] and id == 20067 then\n                -- Centre portals (Words of Motion): lane 95 comes out first, lane 105 second\n                if west then rows = { lx == 95 and 115 or 105 } else rows = { lx == 95 and 105 or 115 } end\n                delay = 13\n            elseif st.fx[11] and id == 19518 and not night then\n                -- South portals in Words of Motion, two waves: both lanes of a wave come out together\n                st.waves = st.waves + 1\n                local first = st.waves == 1\n                if east then rows = first and { 115, 95 } or { 105, 85 }\n                else rows = first and { 105, 85 } or { 115, 95 } end\n                delay = 13\n            elseif st.fx[11] and id == 19518 and night then\n                -- South portals in Words of Night: rows 115+95 when the light portal lane (this one) is\n                -- the inner lane nearer the exit side (105 for east, 95 for west), else rows 105+85.\n                local near = (east and lx == 105) or (west and lx == 95)\n                rows = near and { 115, 95 } or { 105, 85 }\n                delay = 10.1\n            end\n            if rows then\n                for _, z in ipairs(rows) do\n                    add({ rect = true, exit = true, x = wx, z = z, h = wh, L = 50, W = 10 }, delay)\n                end\n            end\n        end\n    end\n    self.used = true\nelseif a.aoeID == 19541 then\n    add({ x = a.x, z = a.z, r = a.aoeLength or 6 }, a.duration or 3.7)\n    self.used = true\nend\n",
			name = "Record AoEs",
			uuid = "f2900363-a863-e531-9399-2ab0fc36ab77",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Green = where to stand.\n-- No aspect: the 40x40 arena minus the NEXT wave of cloud lanes / portal exits.\n--   Only the next wave, because all waves together can cover the whole arena (e.g. the first portal set).\n-- With Astral Effect (2238) you must be hit by dark, with Umbral Effect (2239) by light:\n-- then green is only the next lane (or portal exit) of your colour to go off, minus everything else.\n-- With ArgusDraws+ enabled this is a subtractive green area (subtractive draws only work there).\n-- Without it, the same green area is built from 10x10 squares instead.\nlocal list = data.e7nHz\nif not list or #list == 0 then self.used = true return end\nlocal now = Now()\nlocal any = false\nfor i = 1, #list do\n    if list[i].t >= now then any = true break end\nend\nif not any then data.e7nHz = nil self.used = true return end\nlocal p = TensorCore.mGetPlayer()\nif not p then self.used = true return end\nlocal need\nif TensorCore.hasBuff(p, 2238) then need = \"dark\" elseif TensorCore.hasBuff(p, 2239) then need = \"light\" end\n-- first = the next lanes of your colour still to go off (the aspect swaps after each hit)\n-- nextS = the next wave of any lanes still to go off\nlocal first, nextS\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.rect and hz.s >= now - 150 then\n        if not nextS or hz.s < nextS then nextS = hz.s end\n        if need and (hz.dark and \"dark\" or \"light\") == need and (not first or hz.s < first) then first = hz.s end\n    end\nend\n-- Sort into green (safe) and blocked (mask) shapes.\nlocal safeL, maskL = {}, {}\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.t >= now then\n        if not hz.rect then\n            maskL[#maskL + 1] = hz\n        elseif first and (hz.dark and \"dark\" or \"light\") == need then\n            if math.abs(hz.s - first) < 500 then safeL[#safeL + 1] = hz end\n        elseif first or (nextS and math.abs(hz.s - nextS) < 500) or hz.s < now then\n            maskL[#maskL + 1] = hz\n        end\n    end\nend\nlocal y = p.pos.y\n-- Lanes hit about 1.2y past their drawn edge (your hitbox), so green stays P yalms back from them.\nlocal P = 1.5\nlocal ADP = rawget(_G, \"ArgusDrawsPlus\")\nif ADP ~= nil and ADP.getEnabled() == true then\n    local ch = Argus2.getNextUnusedChannel(true)\n    if ch == 1 then ch = Argus2.getNextUnusedChannel(true) end\n    if not ch or ch <= 1 then self.used = true return end\n    local f = Argus2.RenderFlags\n    local bF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUSION_BASE\n    local mF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUDE\n    local safe = TensorCore.getStaticDrawer(0x5000FF00, 1, ch, bF)\n    local mask = TensorCore.getStaticDrawer(0xFFFFFFFF, 0, ch, mF)\n    if not first then\n        safe:addRect(100, y, 80, 40, 40, 0, false, bF)\n    end\n    for _, hz in ipairs(safeL) do safe:addRect(hz.x, y, hz.z, hz.L, hz.W - 2 * P, hz.h, false, bF) end\n    for _, hz in ipairs(maskL) do\n        if hz.rect then\n            mask:addRect(hz.x, y, hz.z, hz.L, hz.W + 2 * P, hz.h, false, mF)\n        else\n            mask:addCircle(hz.x, y, hz.z, hz.r + P, false, mF)\n        end\n    end\n    self.used = true\n    return\nend\n-- No ArgusDraws+ (no subtractive draws): build the same green area out of 10x10 squares.\n-- Every lane and portal exit sits on the arena's 10y grid, so a square is green when no blocked\n-- lane touches it (and, with an aspect, when it lies inside the lane of your colour going off next).\nlocal function inside(hz, px, pz)\n    if not hz.rect then\n        local dx, dz = px - hz.x, pz - hz.z\n        return dx * dx + dz * dz <= hz.r * hz.r\n    end\n    local sh, chh = math.sin(hz.h), math.cos(hz.h)\n    local dx, dz = px - hz.x, pz - hz.z\n    local along = dx * sh + dz * chh\n    local across = dx * chh - dz * sh\n    return along >= 0 and along <= hz.L and math.abs(across) <= hz.W / 2\nend\nlocal green = {}\nfor c = 80, 110, 10 do\n    green[c] = {}\n    for r = 80, 110, 10 do\n        local ok = true\n        if first then\n            ok = false\n            for _, hz in ipairs(safeL) do\n                if inside(hz, c + 5, r + 5) then ok = true break end\n            end\n        end\n        if ok then\n            for sx = c + 1, c + 9, 2 do\n                for sz = r + 1, r + 9, 2 do\n                    for _, hz in ipairs(maskL) do\n                        if inside(hz, sx, sz) then ok = false break end\n                    end\n                    if not ok then break end\n                end\n                if not ok then break end\n            end\n        end\n        green[c][r] = ok\n    end\nend\n-- Each green square pulls its side in by P wherever the square next to it is blocked.\nlocal function g(c, r) return c < 80 or c > 110 or r < 80 or r > 110 or green[c][r] end\nlocal dr = TensorCore.getStaticDrawer(0x5000FF00, 0)\nfor c = 80, 110, 10 do\n    for r = 80, 110, 10 do\n        if green[c][r] then\n            local x1, x2, z1, z2 = c, c + 10, r, r + 10\n            if not g(c - 10, r) then x1 = x1 + P end\n            if not g(c + 10, r) then x2 = x2 - P end\n            if not g(c, r - 10) then z1 = z1 + P end\n            if not g(c, r + 10) then z2 = z2 - P end\n            dr:addRect((x1 + x2) / 2, y, z1, z2 - z1, x2 - x1, 0, false)\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"72397ae6-9d38-bfc9-87be-14a7ef724c24",
								true,
							},
						},
						name = "Draw the safe area",
						uuid = "eb7150a4-444a-8152-88e3-6ac0c9b67af8",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "72397ae6-9d38-bfc9-87be-14a7ef724c24",
						version = 3,
					},
				},
			},
			displayPath = "Normal Raids/Eden's Verse: Iconoclasm",
			eventType = 13,
			execute = "-- Green = where to stand.\n-- No aspect: the 40x40 arena minus the NEXT wave of cloud lanes / portal exits (and Stygian Sword).\n--   Only the next wave, because all waves together can cover the whole arena (e.g. the first portal set).\n-- With Astral Effect (2238) you must be hit by dark, with Umbral Effect (2239) by light:\n-- then green is only the next lane of your colour to go off, minus the other colour and Stygian Sword.\nlocal list = data.e7nHz\nif not list or #list == 0 then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 904 then data.e7nHz = nil return end\nlocal now = Now()\nlocal any = false\nfor i = 1, #list do\n    if list[i].t >= now then any = true break end\nend\nif not any then data.e7nHz = nil return end\nlocal need\nif TensorCore.hasBuff(p, 2238) then need = \"dark\" elseif TensorCore.hasBuff(p, 2239) then need = \"light\" end\n-- first = the next lanes of your colour still to go off (the aspect swaps after each hit)\n-- nextS = the next wave of any lanes still to go off\nlocal first, nextS\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.rect and hz.s >= now - 150 then\n        if not nextS or hz.s < nextS then nextS = hz.s end\n        if need and (hz.dark and \"dark\" or \"light\") == need and (not first or hz.s < first) then first = hz.s end\n    end\nend\nlocal ch = Argus2.getNextUnusedChannel(true)\nif ch == 1 then ch = Argus2.getNextUnusedChannel(true) end\nif not ch or ch <= 1 then return end\nlocal f = Argus2.RenderFlags\nlocal bF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUSION_BASE\nlocal mF = f.FLAG_WARP_TERRAIN + f.FLAG_OCCLUDE\nlocal safe = TensorCore.getStaticDrawer(0x5000FF00, 1, ch, bF)\nlocal mask = TensorCore.getStaticDrawer(0xFFFFFFFF, 0, ch, mF)\nlocal y = p.pos.y\nif not first then\n    safe:addRect(100, y, 80, 40, 40, 0, false, bF)\nend\nfor i = 1, #list do\n    local hz = list[i]\n    if hz.t >= now then\n        if not hz.rect then\n            mask:addCircle(hz.x, y, hz.z, hz.r, false, mF)\n        elseif first and (hz.dark and \"dark\" or \"light\") == need then\n            if math.abs(hz.s - first) < 500 then\n                safe:addRect(hz.x, y, hz.z, hz.L, hz.W, hz.h, false, bF)\n            end\n        elseif first or (nextS and math.abs(hz.s - nextS) < 500) or hz.s < now then\n            mask:addRect(hz.x, y, hz.z, hz.L, hz.W, hz.h, false, mF)\n        end\n    end\nend\n",
			name = "Safe area",
			uuid = "1bd40033-9fc4-177c-8a80-bca98a1396b7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Betwixt Worlds portals, from map effects (read from your logs):\n-- 13 = centre portals (lanes 95/105), 11 = portals at the south end of the lanes,\n-- 6/7 = west side exits, 8/9 = east side exits. a2 = 1 when they appear, 4 when they go.\nlocal a = eventArgs\nlocal i = a.a1\nif i == 6 or i == 7 or i == 8 or i == 9 or i == 11 or i == 13 then\n    if a.a2 == 1 then\n        local now = Now()\n        local st = data.e7nPortal\n        if not st or now - st.t > 3000 then\n            st = { t = now, fx = {}, waves = 0 }\n            data.e7nPortal = st\n        end\n        st.fx[i] = true\n    elseif a.a2 == 4 then\n        data.e7nPortal = nil\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"7e924085-8bfd-0381-8999-72c28b103369",
								true,
							},
							
							{
								"ae2d48f7-54c0-2ac4-8402-f6e30caea55c",
								true,
							},
							
							{
								"435273cb-535f-da91-af44-b3ca5f6313f9",
								true,
							},
						},
						name = "Remember which portals lit up",
						uuid = "3e9006f7-350e-701b-8b38-cdc2e2cb11b8",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "7e924085-8bfd-0381-8999-72c28b103369",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventIntValue = 6,
						name = "Map effect index >= 6",
						uuid = "ae2d48f7-54c0-2ac4-8402-f6e30caea55c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 2,
						eventIntValue = 13,
						name = "Map effect index <= 13",
						uuid = "435273cb-535f-da91-af44-b3ca5f6313f9",
						version = 3,
					},
				},
			},
			displayPath = "Normal Raids/Eden's Verse: Iconoclasm",
			eventType = 14,
			execute = "-- Betwixt Worlds portals, from map effects (read from your logs):\n-- 13 = centre portals (lanes 95/105), 11 = portals at the south end of the lanes,\n-- 6/7 = west side exits, 8/9 = east side exits. a2 = 1 when they appear, 4 when they go.\nlocal a = eventArgs\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 904 then return end\nlocal i = a.a1\nif i ~= 6 and i ~= 7 and i ~= 8 and i ~= 9 and i ~= 11 and i ~= 13 then return end\nlocal now = Now()\nif a.a2 == 1 then\n    local st = data.e7nPortal\n    if not st or now - st.t > 3000 then\n        st = { t = now, fx = {}, waves = 0 }\n        data.e7nPortal = st\n    end\n    st.fx[i] = true\nelseif a.a2 == 4 then\n    data.e7nPortal = nil\nend\nself.used = true\n",
			name = "Track portals",
			uuid = "28378fdd-b433-b46b-b77c-45632a289106",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Hides Moogle's own draws of the Iconoclasm cloud lanes while you are in map 904.\n-- Skipped while ArgusDraws+ is enabled.\n-- Each entry is tagged source = \"Iconoclasm\" so leaving only removes what this added.\nlocal ADP = rawget(_G, \"ArgusDrawsPlus\")\nif ADP ~= nil and ADP.getEnabled() == true then\n    self.used = true\n    return\nend\nlocal M = rawget(_G, \"MoogleTelegraphs\")\nif type(M) == \"table\" and type(M.Settings) == \"table\" then\n    local bl = M.Settings.aoeIDUserBlacklist\n    if type(bl) ~= \"table\" then\n        bl = {}\n        M.Settings.aoeIDUserBlacklist = bl\n    end\n    local ids = {\n        [19516] = \"Light's Course\", [20067] = \"Light's Course (to portal)\", [19518] = \"Light's Course (into portal)\",\n        [19490] = \"Light's Course fast\", [19517] = \"Dark's Course\", [19521] = \"Dark's Course (into portal)\",\n        [19491] = \"Dark's Course fast\",\n    }\n    for id, label in pairs(ids) do\n        if bl[id] == nil then\n            bl[id] = { label = label .. \" (Iconoclasm)\", source = \"Iconoclasm\" }\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"8c706cc1-7dcf-8aef-b30b-968a9318af76",
								true,
							},
						},
						name = "Blacklist the lanes in Moogle",
						uuid = "7d4c8b5f-2d8e-ae6f-bd63-b1aa6820176f",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Leaving map 904: remove only the entries tagged source = \"Iconoclasm\".\nlocal M = rawget(_G, \"MoogleTelegraphs\")\nif type(M) == \"table\" and type(M.Settings) == \"table\" then\n    local bl = M.Settings.aoeIDUserBlacklist\n    if type(bl) == \"table\" then\n        for _, id in ipairs({ 19516, 20067, 19518, 19490, 19517, 19521, 19491 }) do\n            local e = bl[id]\n            if type(e) == \"table\" and e.source == \"Iconoclasm\" then bl[id] = nil end\n        end\n    end\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"cf5a220c-05ea-77b6-9efa-03150d41b27b",
								true,
							},
						},
						name = "Give the lanes back to Moogle",
						uuid = "3c2285f4-0d97-e4be-b527-ed70c69d5450",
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
						comparator = 3,
						eventArgType = 2,
						eventIntValue = 904,
						name = "Entering Iconoclasm",
						uuid = "8c706cc1-7dcf-8aef-b30b-968a9318af76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						eventIntValue = 904,
						name = "Leaving Iconoclasm",
						uuid = "cf5a220c-05ea-77b6-9efa-03150d41b27b",
						version = 3,
					},
				},
			},
			displayPath = "Normal Raids/Eden's Verse: Iconoclasm",
			eventType = 11,
			name = "Moogle blacklist",
			uuid = "9b67966e-5ae9-207e-9241-12bb98547383",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Silver Sledge (19540, 4.7s) and Silver Shot (20093, 7.7s): 6y circle on the targeted tank.\n-- Size and timing come from the game's own AoE data (aoeLength = radius).\nlocal a = eventArgs\nif (a.aoeID == 19540 or a.aoeID == 20093) and a.targetAttach and a.targetAttach > 0 then\n    local d = TensorCore.getStaticDrawer(0x400000FF, 2)\n    d:addTimedCircleOnEnt((a.duration or 4.7) * 1000, a.targetAttach, a.aoeLength or 6)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"9bb92ef0-7d73-b6dd-af9e-e0441635fc58",
								true,
							},
						},
						name = "Draw Silver Sledge / Silver Shot",
						uuid = "63d7932c-567f-2dd2-9640-ef02e536f1fa",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "9bb92ef0-7d73-b6dd-af9e-e0441635fc58",
						version = 3,
					},
				},
			},
			displayPath = "Normal Raids/Eden's Verse: Iconoclasm",
			eventType = 18,
			name = "Tankbuster circles",
			uuid = "985b9171-e29e-b9e4-8f82-27faa1fdd4fc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Unshadowed Stake: the boss tethers a tank (tether 37), then Stygian Stake (19507) hits\n-- a 6y-wide line from the boss through that tank about 5.2s later.\n-- The line follows the tank while it moves (length kept, heading updated).\nlocal a = eventArgs\nif a.newTargetID and a.newTargetID > 0 then\n    local d = TensorCore.getStaticDrawer(0x400000FF, 2)\n    d:addTimedRectOnEnt(5200, a.sourceEntityID, 100, 6, a.newTargetID, 0, true)\nend\nself.used = true\n",
						conditions = 
						{
							
							{
								"eb300588-c138-81f4-bd31-65051aaec1de",
								true,
							},
							
							{
								"92c8758f-eefd-3764-8c06-493802eccadb",
								true,
							},
						},
						name = "Draw the line to the tethered tank",
						uuid = "ede80e43-2236-6c96-b5e8-11f39749d0d3",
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
						localmapid = 904,
						name = "In Iconoclasm (map 904)",
						uuid = "eb300588-c138-81f4-bd31-65051aaec1de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						eventArgType = 5,
						eventIntValue = 37,
						name = "Tankbuster tether (37)",
						uuid = "92c8758f-eefd-3764-8c06-493802eccadb",
						version = 3,
					},
				},
			},
			displayPath = "Normal Raids/Eden's Verse: Iconoclasm",
			eventType = 15,
			name = "Stygian Stake line",
			uuid = "d8cdf251-1c70-5c63-9f5f-1486de03a39b",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl