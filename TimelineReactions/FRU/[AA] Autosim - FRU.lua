local tbl = 
{
	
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
				eventType = 16,
				execute = "-- AutoSim v3: P4 slot 0 is Ryne, then Gaia from Gaia spawn; Ryne is slot 1 from Gaia spawn for\n-- every job. From Gaia spawn \"AutoSim | P4 slots follow target\" keeps slot 0 on the player's\n-- target and slot 1 on the other boss (AS-015, user 2026-10-22; replaces the one-slot P4 setup).\n-- FRU forecast: source pull 20261014-2124-1238-5.txt, seconds since combat start.\n-- Encounter geometry retains the source-pull clock; one-shot returns reanchor remaining windows.\n-- RaidBuff boundaries average per-pull first/last teammate status applications, aligned by phase.\n-- Samples: 20261016-1558, 20261016-1521, 20261015-1800, 20261014-2124 (P5: two pulls).\n-- Each buff is assumed to last 20s; Bard casts and the isolated old Dancer window are excluded.\n-- P4 opener raid buffs: Gaia +3s, 20s duration, weight 1.2.\n-- Ice Veil damage discount starts 2s after the logged first attack.\nlocal acr = TensorCore.API.TensorACR\n-- Viper and Samurai (user 2026-10-31) value raid buff windows at 1.1; other jobs retain 1.4.\nlocal job = TensorCore.mGetPlayer().job\nlocal reaper = job == 39\nlocal raidBuffWeight = (job == 41 or job == 34) and 1.1 or 1.4\n-- Samurai (user 2026-10-31): the intermission window keeps 1.4; Viper uses 1.25 (user 2026-12-09, was 1.2);\n-- other jobs use raidBuffWeight.\nlocal intermissionRaidBuffWeight = job == 34 and 1.4 or job == 41 and 1.25 or raidBuffWeight\n-- End useful post-CT uptime at Morn Afah's damage after the Akh Morns.\n-- Pull 20261016-1558-1238-3.txt: CT return 743.031s, Morn damage 758.187s (ACR clock).\n-- 15.156s is shorter than the assumed 20s raid buffs; preserve source coordinates for reanchors.\nlocal postCTCutoff = 754.093 + 15.156\n-- Post-CT HP lock (user 2026-10-26): Ryne and Gaia are both at 0.1% HP a median 14.31s after CT\n-- return in 75 current-patch FFLogs execution-ranked kills (p25 11.59s, p75 19.53s; kills that\n-- never locked count as late). Data: fflogs stuff\\samples\\1079_futures_rewritten\\\n-- p4_hp_lock_study\\locks.json. Post-CT damage is worth full value until then and nothing after;\n-- \"AutoSim | P4 HP lock cut-off\" moves this earlier if both bosses really reach 0.1% sooner.\n-- Default P4 HP lock set to 10s after the CT return (user 2026-12-09; their locks 8.1-12.3s, median 9.0s).\nlocal p4Lock = 754.093 + 10\n-- Lock uncertainty (AS-017): the sample standard deviation of the user's 3 logged locks (small sample),\n-- measured from the CT return reanchor: \"AutoSim | P4 HP lock cut-off\" fired at +5.781s\n-- (20261031-1650-1238-1), +10.859s (20261030-1355-1238-1) and +15.266s (20261027-1628-1238-5).\n-- 20261027-1651-1238-7 and 20261027-1745-1238-13 reached P5 without locking. p4Lock stays the FFLogs\n-- median (user 2026-10-26).\n-- Margin set to 4.225s, the value in AA\\[AA] Autosim - FRU (user 2026-12-13).\nlocal p4LockUncertainty = 4.225\nlocal p4EarliestLock = 754.093 + 5.781\n-- Your Light Crystal (AS-017, user 2026-11-02), measured from the Ice Veil reanchor (371.983): in 45 user\n-- pulls with \"AutoSim | Correct crystal death\" the player's crystal died a median 18.921s after the Ice\n-- Veil became targetable (sd 2.314s; fastest 13.781s, 20261019-1227-1238-4; slowest 23.750s,\n-- 20261023-1423-1238-4). Observed death corrects this estimate.\nlocal crystalEnd = 371.983 + 18.921\nlocal crystalUncertainty = 2.293\nlocal crystalEarliest = 371.983 + 13.781\n-- P1 kill (AS-017, user 2026-11-02): 274 user pulls reached the P2 push. Fatebreaker went untargetable\n-- a median 75.594s after his P1 return (sd 4.696s; fastest 63.266s, 20260802-2231-1238-2; slowest\n-- 81.672s, 20261007-2234-1238-3). The source pull took 76.641s (80.015 -> 156.656), so until P1 ends\n-- apply() moves everything from P1's end (its availability end, p1EndCut) onward by p1EndShift;\n-- earlier P1 mechanics stay put. The return itself varies only 79.891-80.469s.\n-- Default P1 kill set to 70.985s after the return (whole P1 151s), user 2026-12-09.\nlocal p1EndShift = 70.985 - 76.641\nlocal p1EndCut = 156.656 - 0.5\nlocal p1Uncertainty = 4.696\nlocal p1Earliest = 80.015 + 63.266\n-- P5 kill (AS-017, user 2026-11-02): the user's 8 P5 kills came a median 265.719s after Pandora became\n-- targetable (sd 2.847s; fastest 260.609s, 20261017-0132-1238-3; slowest 269.611s, 20261013-1508-1238-2).\n-- The source pull's 1127.03 (P5 start + 272.734s) was the Paradise Lost enrage, as were 4 other wipes\n-- (271.890-272.594s).\nlocal p5Kill = 854.296 + 265.719\nlocal p5KillUncertainty = 2.847\nlocal p5Earliest = 854.296 + 260.609\n-- Each uncertainty span starts this long before its kill's earliest logged time (AS-016; rikudou\n-- 2026-11-02: roughly 1-5s before the earliest point the boss can die).\nlocal uncertaintyLead = 3\n-- Ice Veil (user 2026-11-02): targetable at 371.983, dead at 411.249 (39.266s) in the source pull.\n-- 134 kills in the user's logs died 39.09-40.66s after it became targetable, and P3 started\n-- 27.50-27.69s after the death. If it is still targetable at its forecast death, its phase runs to the\n-- Endless Ice Age (40259) enrage: untargetable without dying a median 40.968s after targetable\n-- (40.891-41.047s) in 13 wiped pulls (e.g. 20261023-1452-1238-2, 20261030-2248-1238-3); none reached P3.\nlocal iceVeilEnd = 411.249\nlocal iceVeilEnrage = 371.983 + 40.968\n-- P2 Diamond Dust: Shiva untargetable at 196.046 (20261014-2124-1238-5.txt). Start this downtime\n-- 0.5s earlier than the logged untargetable time (user request 2026-10-20); apply() still adds\n-- its usual 0.5s early-start buffer on top.\nlocal diamondDustStart = 196.046 - 0.5\ndata.fru_rpr_forecast = {\n    version = 2,\n    phase = 1,\n    p2_returns = 0,\n    kill_time = p5Kill,\n    ice_veil_end = iceVeilEnd,\n    ice_veil_enrage = iceVeilEnrage,\n    schedule = {\n        {\"FullDowntime\", 34.781, 80.015, 1, 0},\n        {\"FullDowntime\", 156.656, 160.968, 1, 0},\n        {\"FullDowntime\", diamondDustStart, 233.109, 1, 0},\n        {\"FullDowntime\", 292.905, 321.905, 1, 0},\n        {\"FullDowntime\", 346.202, 368.015, 1, 0},\n        {\"FullDowntime\", iceVeilEnd, 438.796, 1, 0, tag = \"ice_downtime\"},\n        {\"FullDowntime\", 600.436, 606.015, 1, 0},\n        {\"FullDowntime\", 705.483, 754.093, 1, 0},\n        {\"FullDowntime\", postCTCutoff, 854.296, 1, 0},\n        -- P2-to-intermission: Absolute Zero freeze (status 1150) stuns the party until just\n        -- before the Light crystals become targetable. Source 20261014-2124-1238-5.txt, ACR clock:\n        -- player status 350.077 -> freeze released 365.874 (crystals targetable 368.077).\n        -- Offsets from Absolute Zero (40224) cast: base +3.875 -> +19.672;\n        -- 20261018-0104-1238-4.txt +3.953 -> +19.625; 20261017-0132-1238-3.txt +3.719 -> +19.594.\n        {\"Stun\", 350.077, 365.874, 1, 0},\n        -- Actual P4-to-P5 transition; distinct from the earlier useful-damage cutoff.\n        {\"Stun\", 778.296, 854.296, 1, 0},\n        {\"CasterDowntime\", 34.781, 80.015, 1, 0},\n        {\"CasterDowntime\", 156.656, 160.968, 1, 0},\n        {\"CasterDowntime\", diamondDustStart, 233.109, 1, 0},\n        {\"CasterDowntime\", 292.905, 321.905, 1, 0},\n        {\"CasterDowntime\", 346.202, 368.015, 1, 0},\n        {\"CasterDowntime\", iceVeilEnd, 438.796, 1, 0, tag = \"ice_downtime\"},\n        -- All jobs: P3 Darkest Dance knockback (40183) -> following Dark Water III stack (40271).\n        -- Source 20261014-2124-1238-5.txt, ACR clock: 573.890 -> 577.936.\n        -- Corroborated by 20261018-0104-1238-4.txt (569.968 -> 573.952)\n        -- and 20261017-0132-1238-3.txt (566.235 -> 570.345); phase reanchors shift these bounds.\n        {\"CasterDowntime\", 573.890, 577.936, 1, 0},\n        {\"CasterDowntime\", 600.436, 606.015, 1, 0},\n        {\"CasterDowntime\", 705.483, 754.093, 1, 0},\n        {\"CasterDowntime\", postCTCutoff, 854.296, 1, 0},\n        -- All jobs: P5 Wings cast completion -> first DPS Explosion (second Explosion overall).\n        -- Base clock: 20261014-2124-1238-5.txt Wings completions 910.686 / 1028.202.\n        -- Earliest cast-to-second-Explosion delay among three valid P5 pulls: 3.890s for each.\n        -- 20261016-1558-1238-3.txt: 893.828 -> 897.750 (3.922s), 1011.250 -> 1015.140 (3.890s).\n        -- 20261017-0132-1238-3.txt: 897.939 -> 901.829 (3.890s), 1015.282 -> 1019.173 (3.891s).\n        -- Base pull delays are 3.954s / 3.922s. Retain the earliest aligned delay, not absolute pull time.\n        -- Exact starts honor the requested cast completion; reanchors shift both boundaries.\n        {\"CasterDowntime\", 910.686, 914.576, 1, 0, exactStart = true},\n        {\"CasterDowntime\", 1028.202, 1032.092, 1, 0, exactStart = true},\n        {\"TargetLifetime\", 0, 156.656, 1, 0},\n        {\"TargetLifetime\", 160.968, 346.202, 1, 0},\n        -- Intermission uses slot 0 only, for every job (user 2026-10-22): the player's Light Crystal,\n        -- then whatever they target next (another crystal or the Ice Veil), so the ACR never plans\n        -- around a distant target (\"AutoSim | Intermission slot 0 follows target\").\n        -- Two lifetimes only (user 2026-10-22): target switches don't start new ones. The crystal\n        -- lifetime ends when the slot-0 crystal first dies (\"AutoSim | Correct crystal death\");\n        -- until then the end is a source-pull estimate.\n        {\"TargetLifetime\", 368.015, crystalEnd, 1, 0, tag = \"crystal_lifetime\"},\n        {\"TargetLifetime\", crystalEnd, iceVeilEnd, 1, 0, tag = \"ice_lifetime\"},\n        {\"TargetLifetime\", 438.796, 600.436, 1, 0},\n        {\"TargetLifetime\", 854.296, p5Kill, 1, 0},\n        -- Preserve lifetimes through temporary untargetability; split only availability.\n        {\"DotAvailability\", 0, 34.781 - 0.5, 1, 0},\n        {\"DotAvailability\", 80.015, 156.656 - 0.5, 1, 0},\n        {\"DotAvailability\", 160.968, diamondDustStart - 0.5, 1, 0},\n        {\"DotAvailability\", 233.109, 292.905 - 0.5, 1, 0},\n        {\"DotAvailability\", 321.905, 346.202 - 0.5, 1, 0},\n        {\"DotAvailability\", 368.015, crystalEnd - 0.5, 1, 0, tag = \"crystal_availability\"},\n        {\"DotAvailability\", crystalEnd, iceVeilEnd - 0.5, 1, 0, tag = \"ice_availability\"},\n        {\"DotAvailability\", 438.796, 600.436 - 0.5, 1, 0},\n        {\"DotAvailability\", 854.296, p5Kill, 1, 0},\n        -- P4 has one DoT target in slot 0 for every job: Ryne from phase start until Gaia spawns,\n        -- then a fresh lifetime on the same slot, reassigned to Gaia's entity.\n        -- Gaia's lifetime persists across CT; only availability and cleave stop during downtime.\n        {\"TargetLifetime\", 606.015, 631.436, 1, 0},\n        {\"TargetLifetime\", 631.436, 776.358, 1, 0},\n        -- AoE windows keep the two-target cleave; DD availability follows slot 0 only.\n        -- Uptime ends 0.5s early, matching the downtime ghosting buffer.\n        -- Ryne disappears first at 704.374; Gaia remains until 705.483.\n        {\"SelfCircle5Yd\", 631.436, 704.374 - 0.5, 2, 0},\n        {\"SelfCircle5Yd\", 754.093, postCTCutoff - 0.5, 2, 0},\n        {\"DotAvailability\", 606.015, 631.436, 1, 0},\n        {\"DotAvailability\", 631.436, 705.483 - 0.5, 1, 0},\n        {\"DotAvailability\", 754.093, postCTCutoff - 0.5, 1, 0},\n        {\"BossModifier\", 395.155, iceVeilEnd, 0.5, 0, tag = \"ice_discount\"},\n        -- Full value until the post-CT HP lock; damage on bosses at 0.1% has no value.\n        {\"BossModifier\", 754.093, p4Lock, 1, 0},\n        {\"BossModifier\", p4Lock, postCTCutoff, 0, 0},\n        {\"RaidBuff\", 5.008, 26.781, raidBuffWeight, 0},\n        {\"RaidBuff\", 125.453, 147.308, raidBuffWeight, 0},\n        {\"RaidBuff\", 249.914, 272.344, raidBuffWeight, 0},\n        {\"RaidBuff\", 370.785, 395.05, intermissionRaidBuffWeight, 0},\n        {\"RaidBuff\", 504.136, 526.675, raidBuffWeight, 0},\n        {\"RaidBuff\", 634.436, 654.436, 1.2, 0},\n        {\"RaidBuff\", 859.007, 881.312, raidBuffWeight, 0},\n        {\"RaidBuff\", 979.593, 1002.64, raidBuffWeight, 0},\n        {\"RaidBuff\", 1101.171, 1123.023, raidBuffWeight, 0},\n    }\n}\nlocal forecast = data.fru_rpr_forecast\n-- Every job: late P1 Blastburn (40130) -> Explosion; start at the mechanic itself.\n-- Reaper is included again (user 2026-10-27); it was skipped from 2026-10-18 so Communio fit.\n-- 20261017-0132-1238-3.txt: 143.891 -> 145.813, gap 1.922s.\n-- 20261016-1521-1238-3.txt: 143.781 -> 145.734, gap 1.953s.\n-- Align the 1.922s observed gap to base-pull Explosion 145.687\n-- (20261014-2124-1238-5.txt; that pull uses the alternate Burnout pattern).\nforecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", 143.765, 145.687, 1, 0, exactStart = true}\n-- Samurai only (user 2026-10-24): the same Blastburn -> Explosion window is melee downtime, with\n-- Tendo Setsugekka / Tendo Kaeshi Setsugekka (6y) and Ogi Namikiri / Kaeshi: Namikiri (8y)\n-- planned from outside melee. Same sources and exact start as the CasterDowntime window above.\nif job == 34 then\n    forecast.schedule[#forecast.schedule + 1] = {\"MeleeDowntime\", 143.765, 145.687, 1, 0, exactStart = true}\n    forecast.schedule[#forecast.schedule + 1] = {\"Range6Yd\", 143.765, 145.687, 1, 0}\n    forecast.schedule[#forecast.schedule + 1] = {\"Range8Yd\", 143.765, 145.687, 1, 0}\nend\n-- Reaper (user 2026-10-27): the same Blastburn -> Explosion window is melee downtime too. Same\n-- sources and exact start as above; Reaper also has the CasterDowntime window above.\nif reaper then\n    forecast.schedule[#forecast.schedule + 1] = {\"MeleeDowntime\", 143.765, 145.687, 1, 0, exactStart = true}\nend\n-- Additional movement forecasts are BLM-only; extend to other caster jobs as AutoSim supports them.\nif TensorCore.mGetPlayer().job == 25 then\n    -- Movement between the two post-Scythe Kick House of Light volleys.\n    -- Source pull 20261014-2124-1238-5.txt: first volley ends 265.077, second starts 274.921.\n    -- End movement 3s before the second volley; preserve source coordinates for phase reanchoring.\n    forecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", 265.077, 271.921, 1, 0}\n    -- P3 after Spirit Taker: timeline Dark Eruption 635.4 -> Dark Water III 642.1.\n    -- Source pull resolves at 561.952 and 568.874; stop movement 2s before Water.\n    forecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", 561.952, 566.874, 1, 0}\n    -- P4: timeline Path of Light 749.3 -> Spirit Taker 752.3, source pull cast completions.\n    forecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", 650.999, 654.061, 1, 0}\n    -- Ley Lines (user 2026-10-29): leave the field before Mirror Mirror's Scythe Kick (40203) and stay out.\n    -- 5 BLM pulls left 2.78-8.12s before the kick, median 4.30s (20261018-1739-1238-4, 20261023-0018-1238-4,\n    -- 20261023-0034-1238-5, 20261023-1503-1238-3, 20261023-2005-1238-11); base Scythe Kick 264.186.\n    -- Ends where the House of Light CasterDowntime above takes over.\n    forecast.schedule[#forecast.schedule + 1] = {\"GroundFieldMovement\", 264.186 - 4.30, 265.077, 1, 0}\n    -- Ley Lines (user 2026-10-29): leave around the first Banish III and stay out until Light Rampant's\n    -- downtime. Weak evidence: 4 BLM pulls left -1.56..+7.82s from the Banish III cast, median +4.03s\n    -- (20261022-1755-1238-8, 20261022-1806-1238-9, 20261023-0008-1238-1, 20261023-1950-1238-8);\n    -- base Banish III (40220) 280.34.\n    forecast.schedule[#forecast.schedule + 1] = {\"GroundFieldMovement\", 280.34 + 4.03, 292.905, 1, 0}\n    -- P5 Polarizing Strikes/Paths (user 2026-10-30): movement from the first party-wide hit to the\n    -- last hit of the same set; two sets. Each set is four Cruel Path of Light/Darkness (40317/40318)\n    -- hits, one after Polarizing Strikes (40316) and one after each of the three Polarizing Paths.\n    -- Base clock 20261014-2124-1238-5.txt: 932.780 -> 946.780 and 1045.015 -> 1058.952.\n    -- 35 complete sets in 21 user pulls (2026-07-04..10-30): first hit +0.47..+0.65s, last hit\n    -- +14.35..+14.61s after the Polarizing Strikes cast. Exact starts honor the first hit.\n    forecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", 932.780, 946.780, 1, 0, exactStart = true}\n    forecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", 1045.015, 1058.952, 1, 0, exactStart = true}\n    -- P5 Fulgent Blade (user 2026-10-31): movement from 3.5 Pandora auto-attacks after each Fulgent Blade\n    -- (40306) cast, i.e. midway between the 3rd and 4th auto (40114), to halfway through Pandora's\n    -- Akh Morn (40310, 7.7s channel). Base clock 20261014-2124-1238-5.txt: casts 865.546 / 978.874 /\n    -- 1069.671; starts 876.585 / 989.937 / 1080.734 (+11.04..+11.06s); ends channel + 3.85 =\n    -- 888.255 / 1001.677 / 1092.427 (+22.71..+22.80s). 20261031-1650-1238-1.txt matches\n    -- (+11.01..+11.10s, +22.69..+22.88s). Exact starts honor the auto-attack timing.\n    -- Ley Lines (user 2026-10-31): CasterDowntime leaves the field at each window's start, and there is\n    -- deliberately no GroundFieldMovement re-entry, so the sim plans as if Ley Lines is lost afterwards.\n    local fulgentMovement = {\n        {876.585, 888.255},\n        {989.937, 1001.677},\n        {1080.734, 1092.427},\n    }\n    for i = 1, #fulgentMovement do\n        local window = fulgentMovement[i]\n        forecast.schedule[#forecast.schedule + 1] = {\"CasterDowntime\", window[1], window[2], 1, 0, exactStart = true}\n    end\n    -- P1 Cyclonic Break spread (40148) is added at the cast by \"AutoSim | [BLM] Cyclonic Break spread Ley Lines\".\nend\n-- Every job: Ryne becomes DoT slot 1 when Gaia takes slot 0 (new slot, new lifetime), so the\n-- boss the player is not targeting keeps a DoT slot (AS-015, user 2026-10-22; was BLM-only).\n-- Her lifetime persists through Crystallize Time; availability overlaps the two-boss\n-- SelfCircle5Yd windows (AS-003/AS-004).\nforecast.schedule[#forecast.schedule + 1] = {\"TargetLifetime\", 631.436, 778.296, 1, 1}\nforecast.schedule[#forecast.schedule + 1] = {\"DotAvailability\", 631.436, 704.374 - 0.5, 1, 1}\nforecast.schedule[#forecast.schedule + 1] = {\"DotAvailability\", 754.093, postCTCutoff - 0.5, 1, 1}\n-- Incidental two-boss cleave comes from many shapes (e.g. Reaper Gluttony/Communio/Perfectio,\n-- Bard Ladonsbite/Apex Arrow, Samurai cones). P4 is the only multi-target part of the fight.\n-- Mirror the two-boss SelfCircle5Yd windows for BRD, BLM, SAM, RPR and VPR across every other\n-- AoE shape; each ACR ignores shapes it does not use.\nlocal targetAoe = job == 23 or job == 25 or job == 34 or job == 39 or job == 41\nlocal targetAoeTypes = {\n    \"SelfCircle8Yd\", \"Cone8Yd\", \"Cone12Yd\", \"Line10Yd\", \"Line15Yd\", \"Line25Yd\",\n    \"TargetCircle5YdRange3Yd\", \"TargetCircle5YdRange5Yd\", \"TargetCircle5YdRange20Yd\",\n    \"TargetCircle5YdRange25Yd\", \"TargetCircle8YdRange25Yd\",\n}\nif targetAoe then\n    for i = 1, #targetAoeTypes do\n        forecast.schedule[#forecast.schedule + 1] = {targetAoeTypes[i], 631.436, 704.374 - 0.5, 2, 0}\n        forecast.schedule[#forecast.schedule + 1] = {targetAoeTypes[i], 754.093, postCTCutoff - 0.5, 2, 0}\n    end\nend\n-- This helper and template live only for this pull.\nfunction forecast.apply(anchor, actual)\n    local api = TensorCore.API.TensorACR\n    -- Source time -> AutoSim time. Until P1 ends (\"AutoSim | Reanchor P1 end\", anchor 156.656), P1's\n    -- end and everything after it move by p1EndShift, so P1 ends at the median kill and P2 follows it.\n    local function at(t)\n        if anchor < 156.656 and t >= p1EndCut then t = t + (forecast.p1_end_shift or p1EndShift) end\n        return actual + t - anchor\n    end\n    local kill = at(forecast.kill_time)\n    api.setAutoSimKillTime(kill)\n    api.clearAutoSimPhases(\"FullDowntime\")\n    api.clearAutoSimPhases(\"CasterDowntime\")\n    api.clearAutoSimPhases(\"Stun\")\n    api.clearAutoSimPhases(\"SelfCircle5Yd\")\n    -- Samurai and Reaper only: other jobs keep their automatic melee downtime; only Samurai\n    -- schedules the range phases.\n    if job == 34 or reaper then\n        api.clearAutoSimPhases(\"MeleeDowntime\")\n    end\n    if job == 34 then\n        api.clearAutoSimPhases(\"Range6Yd\")\n        api.clearAutoSimPhases(\"Range8Yd\")\n    end\n    -- Listed jobs only: other jobs keep their automatic phases for these AoE shapes.\n    if targetAoe then\n        for i = 1, #targetAoeTypes do api.clearAutoSimPhases(targetAoeTypes[i]) end\n    end\n    api.clearAutoSimPhases(\"BossModifier\")\n    api.clearAutoSimPhases(\"RaidBuff\")\n    -- BLM only: Ley Lines exits and re-entries; other jobs have no ground field.\n    if job == 25 then api.clearAutoSimPhases(\"GroundFieldMovement\") end\n    for slot = 0, 5 do\n        api.clearAutoSimPhases(\"TargetLifetime\", slot)\n        api.clearAutoSimPhases(\"DotAvailability\", slot)\n        if job == 25 then api.clearAutoSimPhases(\"DotAvailability\", slot, 1) end\n    end\n    for i = 1, #forecast.schedule do\n        local window = forecast.schedule[i]\n        if window[3] > anchor then\n            -- Begin downtime 0.5s early to avoid GCDs resolving after uptime ends.\n            -- Preserve canonical source times for reanchors and leave return times unchanged.\n            local sourceStart = window[2]\n            if not window.exactStart and (window[1] == \"FullDowntime\" or window[1] == \"MeleeDowntime\" or\n               window[1] == \"CasterDowntime\" or window[1] == \"Stun\") then\n                sourceStart = sourceStart - 0.5\n            end\n            local start = math.max(actual, at(sourceStart))\n            -- Reanchoring a surviving target must preserve its original lifetime start.\n            -- A new lifetime would discard its carried Death's Design/DoT state.\n            if window[1] == \"TargetLifetime\" then\n                start = at(window[2])\n            end\n            local finish = at(window[3])\n            -- TensorCore 0.3.63 (2026-12-14) rejects longer phases with an error that aborts the\n            -- whole schedule; keep each window inside its type's maximum length.\n            local maxLength = ({GroundFieldMovement = 8, CasterDowntime = 30, MeleeDowntime = 30,\n                Positional = 30, Range6Yd = 30, Range8Yd = 30, RaidBuff = 60, FullDowntime = 150,\n                BossModifier = 150, Stun = 150})[window[1]]\n            if maxLength and finish - start > maxLength then finish = start + maxLength end\n            api.addAutoSimPhase(window[1], start, finish, window[4], window[5])\n            -- AoE Thunder has independent availability but shares the primary target lifetime.\n            if job == 25 and window[1] == \"DotAvailability\" then\n                api.addAutoSimPhase(window[1], start, finish, window[4], window[5], 1)\n            end\n        end\n    end\n    -- Keep normal damage outside the post-CT discount; phases must not overlap.\n    if anchor >= 438.796 then\n        if anchor < 754.093 then\n            api.addAutoSimPhase(\"BossModifier\", actual, actual + math.min(150, 754.093 - anchor), 1)\n        end\n        local p5Start = actual + math.max(0, 854.296 - anchor)\n        -- Neutral (1.0) modifier; capped at TensorCore's 150s BossModifier limit.\n        api.addAutoSimPhase(\"BossModifier\", p5Start, math.min(kill, p5Start + 150), 1)\n    end\n    -- Rebuild uncertainty on the same clock as the reanchored schedule (AS-016 to AS-018, user and\n    -- rikudou 2026-11-02). Only kill times get uncertainty. Each span starts uncertaintyLead before its\n    -- kill's earliest logged time and ends 1ms after its estimate; fixed windows outside the spans stay\n    -- exact. Each kill's resync rebuilds from that moment, so its span closes, and later spans move with\n    -- the schedule and keep their amounts:\n    -- P1 kill: starts at 140.281, so the late-P1 Blastburn downtime (143.765-145.687) and the P1 raid buff\n    -- end (147.308) carry +/-p1Uncertainty too (rikudou's placement, user 2026-11-02).\n    -- Resync: \"AutoSim | Reanchor P1 end\".\n    -- Your Light Crystal. Resync: \"AutoSim | Correct crystal death\".\n    -- Post-CT HP lock. Resync: \"AutoSim | P4 HP lock cut-off\", only when the lock comes early.\n    -- P5 kill: the end of the fight.\n    local crystalLifetimeEnd = crystalEnd\n    local p4LockEnd = p4Lock\n    for i = 1, #forecast.schedule do\n        local window = forecast.schedule[i]\n        if window.tag == \"crystal_lifetime\" then crystalLifetimeEnd = window[3] end\n        if window[1] == \"BossModifier\" and window[4] == 0 and window[3] == postCTCutoff then p4LockEnd = window[2] end\n    end\n    -- A kill seen before its lead point pulls the span start back with it, so changes stay in order.\n    local levels = {\n        {0, 0},\n        {p1Earliest - uncertaintyLead, p1Uncertainty},\n        {156.656 + 0.001, 0},\n        {math.min(crystalEarliest - uncertaintyLead, crystalLifetimeEnd), crystalUncertainty},\n        {crystalLifetimeEnd + 0.001, 0},\n        {math.min(p4EarliestLock - uncertaintyLead, p4LockEnd), p4LockUncertainty},\n        {p4LockEnd + 0.001, 0},\n        {math.min(p5Earliest, forecast.kill_time) - uncertaintyLead, p5KillUncertainty},\n        {forecast.kill_time + 0.001, 0},\n    }\n    -- The level in effect at the anchor starts now; later changes follow on the same clock.\n    -- Two changes can't share a time, so changes at or before the anchor are skipped.\n    api.clearAutoSimUncertainty()\n    local current = levels[1][2]\n    for i = 2, #levels do\n        if levels[i][1] <= anchor then current = levels[i][2] end\n    end\n    api.addAutoSimUncertainty(actual, current)\n    for i = 2, #levels do\n        if levels[i][1] > anchor then\n            api.addAutoSimUncertainty(at(levels[i][1]), levels[i][2])\n        end\n    end\n    forecast.anchor = anchor\n    forecast.actual = actual\nend\n-- Ice Veil death (user 2026-11-02): its lifetime, availability and damage discount end, and the\n-- transition downtime starts, at sourceEnd. \"AutoSim | Ice Veil enrage extension\" moves this to the\n-- enrage when the Veil outlives its forecast; \"AutoSim | Reanchor Ice Veil death\" restores it.\nfunction forecast.setIceVeilEnd(sourceEnd)\n    for i = 1, #forecast.schedule do\n        local window = forecast.schedule[i]\n        if window.tag == \"ice_lifetime\" or window.tag == \"ice_discount\" then\n            window[3] = sourceEnd\n        elseif window.tag == \"ice_availability\" then\n            window[3] = sourceEnd - 0.5\n        elseif window.tag == \"ice_downtime\" then\n            window[2] = sourceEnd\n        end\n    end\nend\n-- Crystal kills depend on party damage, not the fixed spawn timeline.\nfunction forecast.correctCrystalDeath(actual)\n    local sourceDeath = forecast.anchor + actual - forecast.actual\n    for i = 1, #forecast.schedule do\n        local window = forecast.schedule[i]\n        if window.tag == \"crystal_lifetime\" then\n            window[3] = sourceDeath\n        elseif window.tag == \"crystal_availability\" then\n            window[3] = sourceDeath - 0.5\n        elseif window.tag == \"ice_availability\" then\n            window[2] = sourceDeath\n        elseif window.tag == \"ice_lifetime\" then\n            window[2] = sourceDeath\n        end\n    end\n    -- This coordinate change preserves every other predicted mechanic timestamp.\n    forecast.apply(sourceDeath, actual)\n    forecast.crystal_dead = true\nend\nlocal darkCrystal = acr.addAOEBlacklistEntry(13556, \"Crystal of Darkness\")\ndarkCrystal.enabled = true\nforecast.apply(0, 0)\nself.used = true",
				executeType = 2,
				mechanicTime = 13.7,
				name = "AutoSim | FRU baseline",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.699999809265,
				timerStartOffset = -73.699996948242,
				uuid = "819f37bc-ecad-a70a-99d9-12f42380241b",
				version = 2,
			},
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
									"42daa217-a051-bbe9-8a7e-1a8e264a48b3",
									true,
								},
								
								{
									"e4a36387-db20-5893-a58e-97fe67b8d17a",
									true,
								},
								
								{
									"43748c72-42ed-214e-b2d5-d54978108c0c",
									true,
								},
							},
							gVar = "ACR_TensorReaper4_Hotbar_HellsIngressTarget",
							uuid = "de2697ce-f7b8-bd33-a525-0d87b09f8301",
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
							conditionType = 13,
							jobValue = "REAPER",
							name = "Reaper",
							uuid = "42daa217-a051-bbe9-8a7e-1a8e264a48b3",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							comparator = 2,
							eventCountdownTime = 1,
							name = "Countdown <= 1s",
							uuid = "e4a36387-db20-5893-a58e-97fe67b8d17a",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventCountdownTime = 0.05,
							name = "Countdown > 0",
							uuid = "43748c72-42ed-214e-b2d5-d54978108c0c",
							version = 3,
						},
					},
				},
				eventType = 16,
				mechanicTime = 13.7,
				name = "Prepull -1s Ingress <t>",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.7,
				timerStartOffset = -73.7,
				uuid = "efb5462d-0d83-7016-9ba4-f2c332b75e64",
				version = 2,
			},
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
									"01636a06-e5aa-6c8e-a1db-ad7b54f11c3e",
									true,
								},
								
								{
									"66ae4f0d-82a5-a350-b7d5-298aab3a3555",
									true,
								},
								
								{
									"60c2881e-d1bb-7afb-93cd-1eecbdbd4cbe",
									true,
								},
							},
							gVar = "ACR_TensorViper4_Hotbar_TrueNorth",
							uuid = "57ff652d-00de-c142-bef1-50a5f6acc43b",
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
							conditionType = 9,
							name = "Melee",
							partyTargetType = "Melee DPS",
							uuid = "01636a06-e5aa-6c8e-a1db-ad7b54f11c3e",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							comparator = 2,
							eventCountdownTime = 2,
							name = "Countdown <= 2s",
							uuid = "66ae4f0d-82a5-a350-b7d5-298aab3a3555",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventCountdownTime = 0.05,
							name = "Countdown > 0",
							uuid = "60c2881e-d1bb-7afb-93cd-1eecbdbd4cbe",
							version = 3,
						},
					},
				},
				eventType = 16,
				mechanicTime = 13.7,
				name = "Prepull -2s True North",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.699999809265,
				timerStartOffset = -73.699996948242,
				uuid = "c26b0a9e-4459-71ca-83f3-096481851e2f",
				version = 2,
			},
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
									"5e5d4479-4f96-7063-be20-78a2eb3a10bf",
									true,
								},
								
								{
									"8cfac0d3-36d5-665d-aa17-0937b7bac7c5",
									true,
								},
								
								{
									"12259efc-7643-e3e3-93dc-a3f46d98c322",
									true,
								},
							},
							gVar = "ACR_TensorViper4_Hotbar_Slither",
							uuid = "22e26c2b-019c-b944-8759-759d8dfca08a",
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
							conditionType = 13,
							jobValue = "VIPER",
							name = "Viper",
							uuid = "5e5d4479-4f96-7063-be20-78a2eb3a10bf",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							comparator = 2,
							eventCountdownTime = 1,
							name = "Countdown <= 1s",
							uuid = "8cfac0d3-36d5-665d-aa17-0937b7bac7c5",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventCountdownTime = 0.05,
							name = "Countdown > 0",
							uuid = "12259efc-7643-e3e3-93dc-a3f46d98c322",
							version = 3,
						},
					},
				},
				eventType = 16,
				mechanicTime = 13.7,
				name = "Prepull -1s Slither",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.699999809265,
				timerStartOffset = -73.699996948242,
				uuid = "46566d23-669b-ad00-b863-9fadf6f52ab2",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- BLM spread Cyclonic Break (user 2026-10-29): walk out of Ley Lines after the first protean and\n-- back in after the second. Stack (40144) keeps the BLM inside, so it adds nothing.\n-- 19 BLM pulls 2026-10-18..10-23: out at cast +0.80..+2.16s (median +1.53s), back inside at\n-- +2.22..+5.33s (median +3.36s); e.g. 20261023-1935-1238-6, 20261023-1953-1238-9, 20261023-0012-1238-3.\nlocal forecast = data.fru_rpr_forecast\nlocal api = TensorCore.API.TensorACR\nlocal actual = api.getAutoSimTime()\nif actual <= 0 then return end\n-- Keep the window in the schedule on the source clock so later reapplies retain it.\nlocal sourceCast = forecast.anchor + actual - forecast.actual\nforecast.schedule[#forecast.schedule + 1] = {\"GroundFieldMovement\", sourceCast + 1.53, sourceCast + 3.36, 2, 0}\napi.addAutoSimPhase(\"GroundFieldMovement\", actual + 1.53, actual + 3.36, 2)\nforecast.cyclonic_spread = true\nself.used = true",
							conditions = 
							{
								
								{
									"ebfccb1c-ac0d-2b61-ae55-574a1e470721",
									true,
								},
							},
							name = "Predict Ley Lines walk-out and return",
							uuid = "e066c78b-6331-e0d6-ab80-4639f726817a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local forecast = data.fru_rpr_forecast\nreturn TensorCore.mGetPlayer().job == 25 and forecast ~= nil and forecast.version == 2 and forecast.phase == 1 and not forecast.cyclonic_spread and eventArgs.spellID == 40148",
							dequeueIfLuaFalse = true,
							name = "BLM, spread Cyclonic Break",
							uuid = "ebfccb1c-ac0d-2b61-ae55-574a1e470721",
							version = 3,
						},
					},
				},
				eventType = 2,
				mechanicTime = 13.7,
				name = "AutoSim | [BLM] Cyclonic Break spread Ley Lines",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 3,
				timerStartOffset = -5,
				uuid = "55043696-088d-aa6e-aafd-3f7ef5416dde",
				version = 2,
			},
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
									"adbd5640-4322-1f0f-9abe-94f1483e5828",
									true,
								},
								
								{
									"cace214a-194c-8568-991b-98c9fccb11ed",
									true,
								},
							},
							name = "Target Fatebreaker",
							setTarget = true,
							targetContentID = 9707,
							targetType = "ContentID",
							uuid = "4f5009c4-2ba7-7157-8908-6389ae0ef5eb",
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
							comparator = 2,
							eventCountdownTime = 3,
							name = "Countdown <= 3s",
							uuid = "adbd5640-4322-1f0f-9abe-94f1483e5828",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							eventCountdownTime = 0.05,
							name = "Countdown > 0",
							uuid = "cace214a-194c-8568-991b-98c9fccb11ed",
							version = 3,
						},
					},
				},
				eventType = 16,
				mechanicTime = 13.7,
				name = "Prepull -3s Target Fatebreaker",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.7,
				timerStartOffset = -73.7,
				uuid = "614d7cb9-5349-656c-ace6-bc5eb5fbc402",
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
				eventType = 16,
				execute = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1238 then return end\nif AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.PrepullHelper then\n    AnyoneCore.Settings.PrepullHelper.enabled = false\n    self.used = true\nend",
				executeType = 2,
				mechanicTime = 13.7,
				name = "[AA] Disable Prepull Helper on countdown",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -8.7,
				timerStartOffset = -73.7,
				uuid = "76db605d-fe6d-79c8-b820-6468eaeb87ab",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "4591b938-0c87-4225-ad5d-c5cae3a73b14",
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
				displayPath = "AutoSim",
				execute = "-- Before a pull: remove temporary small-crystal DoT blacklist entries left by an earlier wipe, early\n-- departure or reload. Only entries recorded as ours are deleted.\nlocal own = _G.FRU_AutoSimTempDot\nif not own or next(own) == nil then return end\nlocal acr = TensorCore.API.TensorACR\nfor id in pairs(own) do\n  if acr.deleteBlacklistEntry then acr.deleteBlacklistEntry(id) end\n  own[id] = nil\n  TensorCore.timelineLogToFile('[AutoSim DoT blacklist] cleared stale ' .. id .. '\\n')\nend",
				executeType = 2,
				mechanicTime = 13.7,
				name = "AutoSim | Clear stale temp DoT blacklist",
				throttleTime = 1000,
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.7,
				timerStartOffset = -73.7,
				uuid = "106cab9f-d303-6a3a-bd71-7be6fb2bb313",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "ACR_TensorRequiem4_SmartAOE = true\nFruBrdSmartAoeOff = nil\nself.used = true",
							conditions = 
							{
								
								{
									"7610652c-d3d9-5182-b13e-a6febdfdabcf",
									true,
								},
							},
							name = "Smart AOE on",
							uuid = "60ce62b8-5907-de25-9bac-84613d8433bd",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (FruBrdSmartAoeOff == true and p and p.job == 23)",
							dequeueIfLuaFalse = true,
							name = "Still off from last pull",
							uuid = "7610652c-d3d9-5182-b13e-a6febdfdabcf",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 16,
				mechanicTime = 13.7,
				name = "[BRD] Restore Smart AOE after intermission wipe",
				timelineIndex = 1,
				uuid = "2190742c-d45a-b68b-9eac-94c3ada58f61",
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
				eventType = 16,
				execute = "-- Merged from AA\\[AA] Autosim - FRU (user 2026-11-26). Adjusts the schedule \"AutoSim | FRU baseline\" just built.\n-- Same countdown event and window as the baseline; until its fresh forecast exists, return without\n-- marking used so the queued reaction checks again.\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.aa_merge then return end\nif forecast.phase ~= 1 or forecast.anchor ~= 0 then return end\nif TensorCore.API.TensorACR.getAutoSimTime() >= 0 then return end\nlocal job = TensorCore.mGetPlayer().job\nlocal postCTCutoff = 754.093 + 15.156\n-- Intermission raid buff weight (user 2026-11-27): Samurai and Black Mage 1.2, Viper 1.25 (user 2026-12-09), other jobs 1.3.\n-- Replaces the baseline's intermissionRaidBuffWeight.\nlocal intermissionWeight = job == 41 and 1.25 or (job == 34 or job == 25) and 1.2 or 1.3\n-- Estimated kill times (user 2026-11-27), editable in the \"FRU AutoSim\" window before the pull. Saved in\n-- TensorReactions\\Settings; defaults apply while \"Edit estimated killtimes\" is off.\nlocal defaults = {enabled = false, p1 = 70.985, crystal = 18.594, lock = 10, p5 = 265.719}\nlocal K = FRUAutoSimKillTimes\nif not K then\n    local path = GetLuaModsPath() .. [[TensorReactions\\Settings\\FRU_AutoSimKillTimes.lua]]\n    K = FileExists(path) and FileLoad(path) or {}\n    if type(K) ~= \"table\" then K = {} end\n    for key, value in pairs(defaults) do if type(K[key]) ~= type(value) then K[key] = value end end\n    FRUAutoSimKillTimes = K\nend\nlocal function estimate(key, low, high)\n    if not K.enabled then return defaults[key] end\n    return math.max(low, math.min(high, K[key]))\nend\nlocal crystalEnd = 371.983 + estimate(\"crystal\", 10, 35)\nlocal p4Lock = 754.093 + estimate(\"lock\", 5, 15)\nlocal oldP5Kill = 854.296 + 265.719\nlocal p5Kill = 854.296 + estimate(\"p5\", 200, 290)\n-- P1: seconds after Fatebreaker returns; the baseline's apply() shifts P1's end and everything after it.\nforecast.p1_end_shift = estimate(\"p1\", 66, 85) - 76.641\nforecast.kill_time = p5Kill\nfor i = #forecast.schedule, 1, -1 do\n    local window = forecast.schedule[i]\n    if window[3] == oldP5Kill then window[3] = p5Kill end\n    if window.tag == \"crystal_lifetime\" then\n        window[3] = crystalEnd\n    elseif window.tag == \"crystal_availability\" then\n        window[3] = crystalEnd - 0.5\n    elseif window.tag == \"ice_lifetime\" or window.tag == \"ice_availability\" then\n        window[2] = crystalEnd\n    elseif window[1] == \"BossModifier\" and window[2] == 754.093 and window[4] > 0 then\n        window[3] = p4Lock\n    elseif window[1] == \"BossModifier\" and window[4] == 0 and window[2] >= 754.093 then\n        window[2] = p4Lock\n    end\n    -- Raid buff weights outside the intermission (user 2026-11-27): the P4 opener is 1.1 for every\n    -- job; Black Mage uses 1.1 for all the others too (like Viper and Samurai).\n    if window[1] == \"RaidBuff\" and window[2] ~= 370.785 and (window[2] == 634.436 or job == 25) then\n        window[4] = 1.1\n    end\n    local slotRow = (window[1] == \"TargetLifetime\" or window[1] == \"DotAvailability\")\n        and window[2] >= 606.015 and window[2] < 854\n    -- Samurai: these downtimes are not movement windows, so Meditate can be planned there.\n    local samRow = job == 34 and window[1] == \"CasterDowntime\"\n        and (window.tag == \"ice_downtime\" or (window[2] == postCTCutoff and window[3] == 854.296))\n    if slotRow or samRow then\n        table.remove(forecast.schedule, i)\n    elseif job == 39 and window[1] == \"RaidBuff\" and window[2] == 634.436 then\n        -- Reaper: P4 opener buff starts after the usual Whorl of Death.\n        window[2] = 631.436 + 3.75\n    elseif window[1] == \"RaidBuff\" and window[2] == 370.785 then\n        window[4] = intermissionWeight\n    end\nend\n-- Fixed P4 slots, every job: Ryne is slot 0 for all of P4, Gaia is slot 1 from Gaia spawn.\nfor _, row in ipairs({\n    {\"TargetLifetime\", 606.015, 778.296, 1, 0},\n    {\"TargetLifetime\", 631.436, 776.358, 1, 1},\n    {\"DotAvailability\", 606.015, 704.374 - 0.5, 1, 0},\n    {\"DotAvailability\", 754.093, postCTCutoff - 0.5, 1, 0},\n    {\"DotAvailability\", 631.436, 705.483 - 0.5, 1, 1},\n    {\"DotAvailability\", 754.093, postCTCutoff - 0.5, 1, 1},\n}) do\n    forecast.schedule[#forecast.schedule + 1] = row\nend\nforecast.aa_merge = true\nforecast.apply(0, 0)\nself.used = true",
				executeType = 2,
				mechanicTime = 13.7,
				name = "AutoSim | Fixed P4 slots, Reaper opener, SAM downtimes",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.7,
				timerStartOffset = -73.7,
				uuid = "2e2fede2-376e-83c1-a143-d1ccd0bbb088",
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
				eventType = 16,
				execute = "-- Black Mage only (user 2026-11-11): Ley Lines can't be used from the start of Ultimate Relativity until\n-- Shell Crusher, so the field is left there and not re-entered. GroundFieldMovement value 1 = outside\n-- from the window's start. Base clock 20261014-2124-1238-5.txt: Ultimate Relativity (40266) channel\n-- start 447.140, Shell Crusher (40287) hit 505.436. Fixed mechanic, no uncertainty.\nif TensorCore.mGetPlayer().job ~= 25 then\n    self.used = true\n    return\nend\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.blm_ur_no_leylines then return end\nif forecast.phase ~= 1 or forecast.anchor ~= 0 then return end\nif TensorCore.API.TensorACR.getAutoSimTime() >= 0 then return end\nforecast.schedule[#forecast.schedule + 1] = {\"GroundFieldMovement\", 447.140, 505.436, 1, 0}\nforecast.blm_ur_no_leylines = true\nforecast.apply(0, 0)\nself.used = true",
				executeType = 2,
				mechanicTime = 13.7,
				name = "AutoSim | [BLM] Ultimate Relativity no Ley Lines",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = -13.7,
				timerStartOffset = -73.7,
				uuid = "331af4ae-2345-4113-9478-946f47f2397c",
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
				eventType = 13,
				execute = "-- Window for the AutoSim's estimated kill times. Read by \"AutoSim | Fixed P4 slots, Reaper opener, SAM\n-- downtimes\" at the countdown. Hides 15s into the pull (this reaction's timeline range), like the LPDU\n-- FRU settings windows.\nlocal player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1238 then return end\nlocal defaults = {enabled = false, p1 = 70.985, crystal = 18.594, lock = 10, p5 = 265.719}\nlocal folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\nlocal path = folder .. [[FRU_AutoSimKillTimes.lua]]\nlocal K = FRUAutoSimKillTimes\nif not K then\n    K = FileExists(path) and FileLoad(path) or {}\n    if type(K) ~= \"table\" then K = {} end\n    for key, value in pairs(defaults) do if type(K[key]) ~= type(value) then K[key] = value end end\n    FRUAutoSimKillTimes = K\nend\nlocal function changedNow() FRUAutoSimKillTimesDirty = Now() end\nlocal visible = GUI:Begin('FRU AutoSim', true)\nif visible then\n    local enabled, toggled = GUI:Checkbox('Edit estimated killtimes', K.enabled)\n    if toggled then K.enabled = enabled; changedNow() end\n    if GUI:IsItemHovered() then GUI:SetTooltip('Off: the profile defaults are used. On: your values below are used from the next countdown.') end\n    if K.enabled then\n        local function slider(phase, label, key, low, high, help, offset)\n            GUI:Text(phase)\n            local value, changed = GUI:SliderFloat(label, K[key] + (offset or 0), low + (offset or 0), high + (offset or 0), '%.1f')\n            if changed then K[key] = math.max(low, math.min(high, value - (offset or 0))); changedNow() end\n            if GUI:IsItemHovered() then GUI:SetTooltip(help .. ' Default ' .. string.format('%.1f', defaults[key] + (offset or 0)) .. 's.') end\n        end\n        slider('P1 - Fatebreaker (from the pull)', 'Kill (s)##frup1', 'p1', 66, 85, 'Seconds from the pull to Fatebreaker dying. He leaves at about 35s and always returns at about 80s; only the time after that changes.', 80.015)\n        slider('Intermission - Light Crystal', 'Crystal dies (s)##frucrystal', 'crystal', 10, 35, 'Seconds from the Ice Veil appearing to your Light Crystal dying.')\n        slider('P4 - Ryne and Gaia', 'HP lock (s)##frulock', 'lock', 5, 15, 'Seconds from the Crystallize Time return to both bosses locking at 0.1% HP.')\n        slider('P5 - Pandora', 'Kill (s)##frup5', 'p5', 200, 290, 'Seconds from Pandora becoming targetable to the kill.')\n        GUI:Text('Set before the countdown. Observed events still correct the plan.')\n        if GUI:Button('Reset to defaults') then\n            for key, value in pairs(defaults) do if key ~= 'enabled' then K[key] = value end end\n            changedNow()\n        end\n    end\nend\nGUI:End()\n-- Save once changes settle, not on every frame while a slider is dragged.\nif FRUAutoSimKillTimesDirty and Now() - FRUAutoSimKillTimesDirty > 500 then\n    if not FolderExists(folder) then FolderCreate(folder) end\n    FileSave(path, K)\n    FRUAutoSimKillTimesDirty = nil\nend",
				executeType = 2,
				mechanicTime = 13.7,
				name = "AutoSim | Kill time settings window",
				timeRange = true,
				timelineIndex = 1,
				timerEndOffset = 1.3,
				timerStartOffset = -73.7,
				uuid = "a6c1c3bb-1574-8a48-bc63-2b125ce4cac6",
				version = 2,
			},
		},
	}, 
	[21] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "812e6b09-7a65-1ccb-a99f-5d0292255b2b",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "85f04a94-7a6d-cd9e-a792-3a286be36af6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(80.015, actual)\nforecast.phase = 1\nself.used = true",
							conditions = 
							{
								
								{
									"c2096141-f0b7-9293-8aba-0c0a5f1e57bc",
									true,
								},
							},
							name = "Apply P1 return forecast",
							uuid = "f2ba588b-4194-0bdb-ba24-5864f38869c6",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "728c9332-77b6-c4bf-97f1-5d2e2de57ebe",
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
									"728c9332-77b6-c4bf-97f1-5d2e2de57ebe",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P1 return present",
							partyTargetContentID = 9707,
							uuid = "c2096141-f0b7-9293-8aba-0c0a5f1e57bc",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 80,
				name = "AutoSim | Reanchor P1 return",
				timeRange = true,
				timelineIndex = 21,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "1252c40d-e725-461d-a67c-7be9df2118dc",
				version = 2,
			},
		},
	},
	[35] = 
	{
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "ACR",
							gVar = "ACR_TensorReaper4_Hotbar_HellsIngressTarget",
							uuid = "2c6d614c-446c-12d9-944d-8ff796e434ff",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "ACR",
							gVar = "ACR_TensorViper4_Hotbar_Slither",
							uuid = "f4c9a2d9-f590-2c28-8ea6-e314bd7e05ae",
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
									"63df3dc2-6a1c-d9d3-9bb9-bb4fbcc074cb",
									true,
								},
							},
							gVar = "ACR_TensorWeeb4_Hotbar_Gyoten",
							uuid = "8a2ae14a-c6e8-76af-97ef-337ededccedf",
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
							conditionType = 13,
							jobValue = "SAMURAI",
							name = "Samurai",
							uuid = "63df3dc2-6a1c-d9d3-9bb9-bb4fbcc074cb",
							version = 3,
						},
					},
				},
				mechanicTime = 145.6,
				name = "dash in",
				timelineIndex = 35,
				timerOffset = -0.5,
				uuid = "26241946-9687-3fa0-b3ac-a8b74fd49170",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "a1abc3f8-3fe4-0047-8e68-d2b9694ea53e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "48b1b04f-15e9-2e76-b678-d6b395eda2d7",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- P1 end (AS-018, user 2026-11-02): Fatebreaker goes untargetable when P1 is killed. Resync there so the\n-- P1 kill's uncertainty ends and P2 follows the real kill (P2 starts 4.31-4.48s later in the user's logs).\nlocal forecast = data.fru_rpr_forecast\nlocal actual = TensorCore.API.TensorACR.getAutoSimTime()\nif actual <= 0 then return end\nforecast.p1_dead = true\nforecast.apply(156.656, actual)\nself.used = true",
							conditions = 
							{
								
								{
									"9b859925-dfdb-4b2e-b931-622fe35fc3e6",
									true,
								},
							},
							name = "Apply P1 end",
							uuid = "bd84fae2-c0c9-49d2-9190-e531585d7a0e",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local forecast = data.fru_rpr_forecast\nreturn forecast ~= nil and forecast.version == 2 and forecast.phase == 1 and not forecast.p1_dead and forecast.anchor >= 80.015 and eventArgs.entityContentID == 9707 and eventArgs.isTargetable == false",
							dequeueIfLuaFalse = true,
							name = "Fatebreaker lost",
							uuid = "9b859925-dfdb-4b2e-b931-622fe35fc3e6",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				mechanicTime = 145.6,
				name = "AutoSim | Reanchor P1 end",
				timeRange = true,
				timelineIndex = 35,
				timerEndOffset = 25,
				timerStartOffset = -10,
				uuid = "373d42bc-12e4-47f7-a211-6b7214d7c5ad",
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
				name = "AutoSim",
				uuid = "b9eea840-d801-49a9-82e8-89644fb30906",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "a844f4b7-4dc4-14b4-aa19-2ad70222fee6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(160.968, actual)\nforecast.phase = 2\nself.used = true",
							conditions = 
							{
								
								{
									"39131dfe-2bf1-0244-a1e6-040f87c78a0f",
									true,
								},
							},
							name = "Apply P2 start forecast",
							uuid = "a9437a17-cf4b-4c57-9ff3-f70bce5c4f73",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "70e14899-1d7e-af4c-960e-360178930936",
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
									"70e14899-1d7e-af4c-960e-360178930936",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P2 start present",
							partyTargetContentID = 12809,
							uuid = "39131dfe-2bf1-0244-a1e6-040f87c78a0f",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 203.8,
				name = "AutoSim | Reanchor P2 start",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "4c9a4d2d-676a-bf7d-ad95-ed3e96ae6bc9",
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
				name = "AutoSim",
				uuid = "8c1f2528-2447-1ff1-8413-3b5b275f949a",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "992bb9e2-ab29-2ecf-a48f-7c5b91c86603",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(233.109, actual)\nforecast.phase = 2\nself.used = true",
							conditions = 
							{
								
								{
									"bb6523bb-84ed-ac0c-b6be-caf2a65fc9f1",
									true,
								},
							},
							name = "Apply P2 Diamond Dust return forecast",
							uuid = "8c5234b9-b4ea-dffe-a321-ab2c3f7b6c2d",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "25ff72e3-7dab-1c82-a617-317a6bb8db2e",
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
									"25ff72e3-7dab-1c82-a617-317a6bb8db2e",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P2 Diamond Dust return present",
							partyTargetContentID = 12809,
							uuid = "bb6523bb-84ed-ac0c-b6be-caf2a65fc9f1",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 276.1,
				name = "AutoSim | Reanchor P2 Diamond Dust return",
				timeRange = true,
				timelineIndex = 62,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "08be34f4-f5d9-c3e7-b9da-718e865c9033",
				version = 2,
			},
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
							gVar = "ACR_TensorViper4_Hotbar_Slither",
							uuid = "1542f904-2bfc-763a-89e1-c2509d0c4783",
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
									"7d9a2ee3-be4b-2031-9b8b-91f6354a7d21",
									true,
								},
							},
							gVar = "ACR_TensorWeeb4_Hotbar_Gyoten",
							uuid = "b167c58e-2ba3-9e6c-848b-946c199856ba",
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
							conditionType = 13,
							jobValue = "SAMURAI",
							name = "Samurai",
							uuid = "7d9a2ee3-be4b-2031-9b8b-91f6354a7d21",
							version = 3,
						},
					},
				},
				mechanicTime = 276.1,
				name = "dash in",
				timeRange = true,
				timelineIndex = 62,
				timerEndOffset = 2,
				timerStartOffset = -1,
				uuid = "8434ef19-3150-fb5c-ba38-fcb25a915cee",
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
				name = "AutoSim",
				uuid = "cf1c5416-a23d-1f2c-978c-88ccd6e850ec",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "3b953877-725a-ff88-88bf-a5e2d61d8736",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(321.905, actual)\nforecast.phase = 2\nself.used = true",
							conditions = 
							{
								
								{
									"d2538a73-ab82-0ee1-9738-fd98070266ca",
									true,
								},
							},
							name = "Apply P2 Light Rampant return forecast",
							uuid = "4549c114-6024-d3fa-aa98-ea10f03daed7",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "fd771a5c-f9d9-f3cf-b5dc-cc07a04f6694",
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
									"fd771a5c-f9d9-f3cf-b5dc-cc07a04f6694",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P2 Light Rampant return present",
							partyTargetContentID = 12809,
							uuid = "d2538a73-ab82-0ee1-9738-fd98070266ca",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 363.5,
				name = "AutoSim | Reanchor P2 Light Rampant return",
				timeRange = true,
				timelineIndex = 93,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "2d7017d0-5310-46d3-bc30-72008b12ef81",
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
				name = "AutoSim",
				uuid = "cf90a035-ca71-d873-89f4-70bca303cea1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "eeebcfc5-1215-dda8-85b0-b2fb615120e2",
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
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				execute = "-- P2 end (user 2026-11-15): resync when Shiva (Usurper of Frost, 12809) goes untargetable for the\n-- Absolute Zero enrage, source 346.202 (20261014-2124-1238-5), so the intermission and everything after\n-- it line up with the real P2 end. Several Shiva entities can go untargetable; the anchor check makes\n-- only the first one apply.\nif eventArgs.entityContentID ~= 12809 or eventArgs.isTargetable ~= false then return end\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.phase ~= 2 or forecast.anchor >= 346.202 then return end\nlocal actual = TensorCore.API.TensorACR.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(346.202, actual)\nself.used = true",
				executeType = 2,
				mechanicTime = 387.8,
				name = "AutoSim | Reanchor P2 end",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 15,
				timerStartOffset = -10,
				uuid = "06a2b301-164a-0f9b-9579-97b3cf948fc0",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- outside pull data so a wipe in the intermission can still restore it\nFruBrdSmartAoeOff = true\nACR_TensorRequiem4_SmartAOE = false\nself.used = true",
							conditions = 
							{
								
								{
									"8a0b5590-883e-bc75-98bb-9e21024ecd47",
									true,
								},
							},
							name = "Smart AOE off",
							uuid = "f8512aa7-c524-0297-94fd-93eda3b0c51c",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nreturn not not (p and p.job == 23 and eventArgs.entityContentID == 12809 and eventArgs.isTargetable == false and ACR_TensorRequiem4_SmartAOE == true)",
							dequeueIfLuaFalse = true,
							name = "P2 ended on Bard",
							uuid = "8a0b5590-883e-bc75-98bb-9e21024ecd47",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				eventType = 26,
				mechanicTime = 387.8,
				name = "[BRD] Smart AOE off for intermission",
				timeRange = true,
				timelineIndex = 99,
				timerEndOffset = 15,
				timerStartOffset = -10,
				uuid = "d9b3de87-ef17-8e3b-8678-5660575b5e3a",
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
				name = "AutoSim",
				uuid = "2c0df4cc-b06e-498f-a5ab-453eb68560eb",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "c9aed8e2-1f93-82a9-88ba-604812bcb499",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(368.015, actual)\nforecast.phase = 2.5\n-- The assigned Light Crystal is resolved by \"AutoSim | Intermission slot 0 follows target\"\n-- (roster slot -> waymark -> nearest crystal). The first crystal event is not the player's crystal.\nforecast.crystal_id = nil\nforecast.crystal_pending = true\nfor slot = 1, 5 do acr.clearAutoSimTarget(slot) end\n-- Temporary DoT blacklist for the small crystals (user 2026-11-23), BLM/BRD/SAM/RPR only. The middle Ice\n-- Veil (9358) stays DoT-able. Only entries created here are removed again (\"AutoSim | Release temp DoT\n-- blacklist\" at P3, \"AutoSim | Clear stale temp DoT blacklist\" before the next pull); entries the\n-- user already had are left untouched.\nlocal job = TensorCore.mGetPlayer().job\nif job == 25 or job == 23 or job == 34 or job == 39 then\n  if acr.getBlacklistEntry and acr.addBlacklistEntry then\n    local own = _G.FRU_AutoSimTempDot\n    if not own then own = {}; _G.FRU_AutoSimTempDot = own end\n    for _, id in ipairs({13555, 13556}) do\n      if own[id] then\n        -- already ours\n      elseif acr.getBlacklistEntry(id) then\n        TensorCore.timelineLogToFile('[AutoSim DoT blacklist] ' .. id .. ' already present, left unchanged\\n')\n      else\n        local entry = acr.addBlacklistEntry(id, 'FRU small crystal (AutoSim temp)')\n        entry.enabled = true\n        own[id] = true\n        TensorCore.timelineLogToFile('[AutoSim DoT blacklist] added ' .. id .. '\\n')\n      end\n    end\n  else\n    TensorCore.timelineLogToFile('[AutoSim DoT blacklist] unavailable: current ACR has no DoT blacklist\\n')\n  end\nend\nself.used = true",
							conditions = 
							{
								
								{
									"c8b02612-6f3f-e43d-bfa7-2525f9f8f493",
									true,
								},
							},
							name = "Apply Light crystals forecast",
							uuid = "7a0c417d-f3b2-893a-a542-83ab99a7191f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "39329c74-4df0-4370-b571-a6022a70452c",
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
									"39329c74-4df0-4370-b571-a6022a70452c",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "Light crystals present",
							partyTargetContentID = 13555,
							uuid = "c8b02612-6f3f-e43d-bfa7-2525f9f8f493",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 418.8,
				name = "AutoSim | Reanchor Light crystals",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "ddbd1966-4224-6131-aaae-bcda72811aa0",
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
				displayPath = "AutoSim",
				execute = "-- Intermission, slot 0 only (user 2026-10-22): slot 0 is the player's assigned Light Crystal until it\n-- dies, then whatever they target next (another Light Crystal or the Ice Veil). Keeps the ACR from\n-- planning around distant targets. Only the slot identity changes: lifetimes stay as scheduled\n-- (user 2026-10-22: keeps the schedule simple; see AS-002). Stops at P3 (\"AutoSim | Reanchor P3\", phase 3).\n-- Ranged DPS (physical + caster, user 2026-11-23) also advance slot 0 on their own: own crystal ->\n-- nearest other outer Light Crystal -> middle Ice Veil. Melee, tanks and healers only follow their own\n-- target, so a far crystal never makes the ACR plan ranged attacks.\n-- Bard is excluded from the auto-advance (user 2026-11-26): it only follows the player's own target.\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.phase < 2.5 or forecast.phase >= 3 then return end\nlocal acr = TensorCore.API.TensorACR\n-- Assigned crystal: roster slot -> waymark (same mapping as ACR3 opti crystal targeting) -> nearest\n-- Light Crystal. Resolved once, only while all four crystals are alive and targetable.\nif forecast.crystal_pending and not forecast.crystal_id then\n  local roster = AnyoneCore.Roster\n  if roster and roster.current() ~= nil and roster.isReady() then\n    local markBySlot = {T1=1,R1=1,H1=4,M1=4,T2=2,R2=2,H2=3,M2=3}\n    local mark = markBySlot[roster.mySlot()]\n    if mark then\n      local x, y, z, active = Argus.getWaymarkInfo(mark)\n      if not active then x, y, z, active = Argus.getWaymarkInfo(mark + 4) end\n      if active then\n        local best, bestD, count = nil, nil, 0\n        for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 13555}) or {}) do\n          if e.pos and e.alive and e.targetable then\n            count = count + 1\n            local d = TensorCore.getDistance2d(e.pos, {x = x, y = y, z = z})\n            if not bestD or d < bestD then best, bestD = e, d end\n          end\n        end\n        if best and count >= 4 then\n          forecast.crystal_id = best.id\n          forecast.crystal_pending = nil\n          acr.setAutoSimTarget(0, best.id)\n          for slot = 1, 5 do acr.clearAutoSimTarget(slot) end\n        end\n      end\n    end\n  end\nend\n-- Ranged auto-advance once the current slot-0 target is gone. The short wait lets \"AutoSim | Correct\n-- crystal death\" read the dying crystal's id before it is replaced.\nif forecast.crystal_id and not forecast.crystal_pending then\n  local p = TensorCore.mGetPlayer()\n  -- Role check instead of a job list, so new ranged DPS jobs are covered automatically. Bard (23) opts out.\n  if p and p.job ~= 23 and TensorCore.isRanged(p, true) then\n    local cur = TensorCore.mGetEntity(forecast.crystal_id)\n    if cur and cur.alive and cur.targetable then\n      forecast.crystal_gone_at = nil\n    else\n      forecast.crystal_gone_at = forecast.crystal_gone_at or Now()\n      if Now() - forecast.crystal_gone_at >= 300 then\n        local nextTarget, nextD\n        for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 13555}) or {}) do\n          if e.pos and e.alive and e.targetable and e.id ~= forecast.crystal_id then\n            local d = TensorCore.getDistance2d(p.pos, e.pos)\n            if not nextD or d < nextD then nextTarget, nextD = e, d end\n          end\n        end\n        if not nextTarget then\n          for _, e in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid = 9358}) or {}) do\n            if e.alive and e.targetable and e.id ~= forecast.crystal_id then nextTarget = e break end\n          end\n        end\n        if nextTarget then\n          forecast.crystal_id = nextTarget.id\n          forecast.crystal_gone_at = nil\n          acr.setAutoSimTarget(0, nextTarget.id)\n          for slot = 1, 5 do acr.clearAutoSimTarget(slot) end\n        end\n      end\n    end\n  end\nend\nlocal t = TensorCore.mGetTarget()\nif not t or not t.targetable or not t.alive then return end\nif t.contentid ~= 13555 and t.contentid ~= 9358 then return end\nif t.id == forecast.crystal_id then return end\n-- crystal_id also lets \"AutoSim | Correct crystal death\" end the crystal lifetime when this crystal dies.\nforecast.crystal_id = t.id\nforecast.crystal_pending = nil\nforecast.crystal_gone_at = nil\nacr.setAutoSimTarget(0, t.id)\nfor slot = 1, 5 do acr.clearAutoSimTarget(slot) end",
				executeType = 2,
				mechanicTime = 418.8,
				name = "AutoSim | Intermission slot 0 follows target",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 45,
				timerStartOffset = -1,
				uuid = "7f19aceb-ffe6-46a1-b615-e048609bc77e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "Targeting",
				uuid = "e3ca9ad3-1190-ac36-9b17-6cb6bc976bc4",
			},
			objectType = "folder",
		},
	},
	[103] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "53c3fa9d-f34b-5779-b088-1c8e4029657b",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "23178739-b648-1cd8-bd13-2a77734eaf2c",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(371.983, actual)\nforecast.phase = 2.75\n-- Slot 0 only: the Ice Veil takes slot 0 once the player targets it\n-- (\"AutoSim | Intermission slot 0 follows target\").\nself.used = true",
							conditions = 
							{
								
								{
									"38135c68-23fc-169b-8017-17949a3de5be",
									true,
								},
							},
							name = "Apply Ice Veil forecast",
							uuid = "c4401641-8b70-4419-abed-a4bcb07bc7df",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "e4d0d48c-7701-c975-ab2e-f37d4d557286",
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
									"e4d0d48c-7701-c975-ab2e-f37d4d557286",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "Ice Veil present",
							partyTargetContentID = 9358,
							uuid = "38135c68-23fc-169b-8017-17949a3de5be",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 423.6,
				name = "AutoSim | Reanchor Ice Veil",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "ca13fc3a-481e-a073-aa4b-d94f0153811b",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Ice Veil still targetable at its forecast death (user 2026-11-02): extend its phase to the\n-- Endless Ice Age enrage. \"AutoSim | Reanchor Ice Veil death\" undoes this if it dies first.\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.phase ~= 2.75 or forecast.ice_dead then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nlocal source = forecast.anchor + actual - forecast.actual\nif source < forecast.ice_veil_end then return end\nforecast.setIceVeilEnd(forecast.ice_veil_enrage)\nforecast.ice_extended = true\nforecast.apply(source, actual)\nself.used = true",
							conditions = 
							{
								
								{
									"dac1e675-7309-4735-8788-8a7c5170210f",
									true,
								},
							},
							name = "Extend Ice Veil to enrage",
							uuid = "bb9ffe09-14a7-4df4-9299-613dd80e34d4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "f90c971f-abe5-44e3-b5d3-f796b8019ba0",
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
									"f90c971f-abe5-44e3-b5d3-f796b8019ba0",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "Ice Veil still targetable",
							partyTargetContentID = 9358,
							uuid = "dac1e675-7309-4735-8788-8a7c5170210f",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 423.6,
				name = "AutoSim | Ice Veil enrage extension",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 50,
				timerStartOffset = 30,
				uuid = "13f7cfa7-7b16-4a06-9141-2ad3ab42bfaf",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Ice Veil death (user 2026-11-02): P3 starts a fixed 27.50-27.69s after it in the user's logs, so\n-- reanchor the transition and P3 on the real death. Restore the forecast death time first, in case\n-- \"AutoSim | Ice Veil enrage extension\" moved it to the enrage.\nlocal forecast = data.fru_rpr_forecast\nlocal actual = TensorCore.API.TensorACR.getAutoSimTime()\nif actual <= 0 then return end\nforecast.setIceVeilEnd(forecast.ice_veil_end)\nforecast.ice_dead = true\nforecast.apply(forecast.ice_veil_end, actual)\nself.used = true",
							conditions = 
							{
								
								{
									"528077ad-887c-4903-999c-2e496817669b",
									true,
								},
							},
							name = "Apply Ice Veil death",
							uuid = "c9bfd295-4728-42df-9279-69dcbdcd3061",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local forecast = data.fru_rpr_forecast\nreturn forecast ~= nil and forecast.version == 2 and forecast.phase == 2.75 and not forecast.ice_dead and eventArgs.entityContentID == 9358 and eventArgs.isTargetable == false",
							dequeueIfLuaFalse = true,
							name = "Ice Veil lost",
							uuid = "528077ad-887c-4903-999c-2e496817669b",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				eventType = 26,
				mechanicTime = 423.6,
				name = "AutoSim | Reanchor Ice Veil death",
				timeRange = true,
				timelineIndex = 103,
				timerEndOffset = 50,
				timerStartOffset = 30,
				uuid = "71382ca2-9bbd-4214-95f2-737f64d326d6",
				version = 2,
			},
		},
	},
	[120] = 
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
							actionLua = "local forecast = data.fru_rpr_forecast\nlocal actual = TensorCore.API.TensorACR.getAutoSimTime()\nif actual <= 0 then return end\nforecast.correctCrystalDeath(actual)\nself.used = true",
							conditions = 
							{
								
								{
									"35c206dc-61c6-5bd2-be02-70ec884ad705",
									true,
								},
							},
							name = "Apply observed crystal death",
							uuid = "8e4b73b8-4f7c-5926-a705-217b49ec852a",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local forecast = data.fru_rpr_forecast\nreturn forecast ~= nil and forecast.version == 2 and forecast.phase >= 2.5 and forecast.phase < 3 and not forecast.crystal_dead and eventArgs.entityContentID == 13555 and eventArgs.entityID == forecast.crystal_id and eventArgs.isTargetable == false",
							dequeueIfLuaFalse = true,
							name = "Assigned crystal lost",
							uuid = "35c206dc-61c6-5bd2-be02-70ec884ad705",
							version = 3,
						},
					},
				},
				eventType = 26,
				mechanicTime = 514,
				name = "AutoSim | Correct crystal death",
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = -14,
				timerStartOffset = -102,
				uuid = "9b2527b3-e904-4414-bdea-e7f93372a761",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "bf2e724c-7788-021c-a82e-f7d8c74d96fb",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "74a0d71b-5aa6-e7f7-9897-bca66e6643fb",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(438.796, actual)\nforecast.phase = 3\n-- Retire intermission targets when the new Gaia entity becomes available.\nacr.setAutoSimTarget(0, eventArgs.detectionTargetID)\nfor slot = 1, 5 do acr.clearAutoSimTarget(slot) end\nself.used = true",
							conditions = 
							{
								
								{
									"0d9f7568-9587-5570-948e-a11bfc6687a6",
									true,
								},
							},
							name = "Apply P3 start forecast",
							uuid = "b9400c2d-927d-f97a-823c-7934da8fcf25",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "58b0d10b-509e-7a93-bd69-5a45a59a2774",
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
									"58b0d10b-509e-7a93-bd69-5a45a59a2774",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P3 start present",
							partyTargetContentID = 9832,
							uuid = "0d9f7568-9587-5570-948e-a11bfc6687a6",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 514,
				name = "AutoSim | Reanchor P3 start",
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "4740fa6f-8c88-595a-980f-ef3304fb313e",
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
				displayPath = "AutoSim",
				execute = "-- Release the temporary small-crystal DoT blacklist entries created by \"AutoSim | Reanchor Light crystals\"\n-- once P3 starts. Only entries recorded as ours are deleted.\nlocal own = _G.FRU_AutoSimTempDot\nif not own or next(own) == nil then return end\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.phase < 3 then return end\nlocal acr = TensorCore.API.TensorACR\nfor id in pairs(own) do\n  if acr.deleteBlacklistEntry then acr.deleteBlacklistEntry(id) end\n  own[id] = nil\n  TensorCore.timelineLogToFile('[AutoSim DoT blacklist] released ' .. id .. '\\n')\nend",
				executeType = 2,
				mechanicTime = 514,
				name = "AutoSim | Release temp DoT blacklist",
				throttleTime = 500,
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = 60,
				timerStartOffset = -5,
				uuid = "a5c9ec40-d3c1-92ec-b546-17afe4dd04ce",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local before = tostring(ACR_TensorRequiem4_AOE) .. '/' .. tostring(ACR_TensorRequiem4_SmartAOE)\nACR_TensorRequiem4_AOE = true\nACR_TensorRequiem4_SmartAOE = true\nFruBrdSmartAoeOff = nil\nTensorCore.timelineLogToFile('[AutoSim AOE] P3 start on: AOE/Smart before ' .. before .. ' after ' .. tostring(ACR_TensorRequiem4_AOE) .. '/' .. tostring(ACR_TensorRequiem4_SmartAOE) .. '\\n')\nself.used = true",
							conditions = 
							{
								
								{
									"d15d03bb-24f1-15b3-b71d-455c24eef090",
									true,
								},
							},
							name = "AOE and Smart AOE on",
							uuid = "11784637-5b0b-b74d-b037-b5e81385fe80",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "if FruBrdSmartAoeOff ~= true then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p or p.job ~= 23 then return false end\nreturn next(TensorCore.getEntityGroupList(\"ContentID\", {contentid=9832}) or {}) ~= nil",
							name = "Oracle targetable",
							uuid = "d15d03bb-24f1-15b3-b71d-455c24eef090",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 514,
				name = "[BRD] Smart AOE back on at P3 start",
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = 30,
				timerStartOffset = -5,
				uuid = "20352f24-5599-2fbe-895e-7d5d74ea080c",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Failsafe: P3 has started (10 s past the Oracle window start), so nothing intended to keep AoE off any longer.\nlocal before = tostring(ACR_TensorRequiem4_AOE) .. '/' .. tostring(ACR_TensorRequiem4_SmartAOE)\nACR_TensorRequiem4_AOE = true\nACR_TensorRequiem4_SmartAOE = true\nFruBrdSmartAoeOff = nil\nTensorCore.timelineLogToFile('[AutoSim AOE] failsafe on: AOE/Smart before ' .. before .. ' after ' .. tostring(ACR_TensorRequiem4_AOE) .. '/' .. tostring(ACR_TensorRequiem4_SmartAOE) .. '\\n')\nself.used = true",
							conditions = 
							{
								
								{
									"81584951-6adf-cac2-b3d8-778107f5e4a7",
									true,
								},
							},
							name = "AOE and Smart AOE on",
							uuid = "6aa8809f-e732-9ef4-baf6-61bc8ad9e26f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local p = TensorCore.mGetPlayer()\nif not p or p.job ~= 23 then return false end\nreturn FruBrdSmartAoeOff == true or ACR_TensorRequiem4_AOE == false or ACR_TensorRequiem4_SmartAOE == false",
							dequeueIfLuaFalse = true,
							name = "AOE still off",
							uuid = "81584951-6adf-cac2-b3d8-778107f5e4a7",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim",
				mechanicTime = 514,
				name = "[BRD] AOE failsafe after intermission",
				timeRange = true,
				timelineIndex = 120,
				timerEndOffset = 150,
				timerStartOffset = 10,
				uuid = "5b2fb4a4-3a90-3b58-ae47-762d16726a80",
				version = 2,
			},
		},
	},
	[141] = 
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
				enabled = false,
				eventType = 26,
				execute = "-- Passive simulator identity mapping only; never changes the player's target.\n-- Limited to P4 by this reaction's timeline range.\nif eventArgs.isTargetable then\n    if eventArgs.entityContentID == 12809 then\n        TensorCore.API.TensorACR.setAutoSimTarget(1, eventArgs.entityID)\n    elseif eventArgs.entityContentID == 9832 then\n        TensorCore.API.TensorACR.setAutoSimTarget(2, eventArgs.entityID)\n    end\nend\nself.used = true",
				executeType = 2,
				mechanicTime = 604.5,
				name = "AutoSim | P4 boss slots",
				timeRange = true,
				timelineIndex = 141,
				timerEndOffset = 180,
				timerStartOffset = -5,
				uuid = "7fba1c6c-db56-f65e-bad8-e9efadf99b98",
				version = 2,
			},
		},
	},
	[149] = 
	{
		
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
									"5863fbff-766e-0b58-afcd-0f74b91b00f0",
									true,
								},
							},
							gVar = "ACR_TensorWeeb4_Hold10Kenki",
							uuid = "67783026-5640-91fb-8c41-9eed6faecc7f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Self",
							conditionType = 13,
							jobValue = "SAMURAI",
							name = "Samurai",
							uuid = "5863fbff-766e-0b58-afcd-0f74b91b00f0",
							version = 3,
						},
					},
				},
				mechanicTime = 642.1,
				name = "hold10 on",
				timelineIndex = 149,
				uuid = "da1ad121-5afb-b3e3-9a47-41f0a54a4ca2",
				version = 2,
			},
		},
	},
	[151] = 
	{
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "ACR",
							gVar = "ACR_TensorReaper4_Hotbar_HellsIngressTarget",
							uuid = "0e946001-4112-809a-870f-114eba2cccdd",
							variableTogglesType = 2,
							version = 2.1,
						},
					},
				},
				conditions = 
				{
				},
				mechanicTime = 647.2,
				name = "ingress",
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = 1.5,
				timerStartOffset = 0.75,
				uuid = "573d92c4-2d6e-b7d4-a983-c188ac953c1f",
				version = 2,
			},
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
									"f7424359-e976-2eaf-a5d4-13e2916f0c9f",
									true,
								},
							},
							gVar = "ACR_TensorWeeb4_KBCancel",
							uuid = "81dc3b3f-b241-685c-a0e8-eb60335b86ac",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Self",
							conditionType = 13,
							jobValue = "SAMURAI",
							name = "Samurai",
							uuid = "f7424359-e976-2eaf-a5d4-13e2916f0c9f",
							version = 3,
						},
					},
				},
				mechanicTime = 647.2,
				name = "antikb on [SAM]",
				timelineIndex = 151,
				timerOffset = -4,
				uuid = "6bdd48f4-c72a-2239-a72a-45fc509957fe",
				version = 2,
			},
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
									"6104c278-2712-7b2b-a625-af86de77b087",
									true,
								},
							},
							gVar = "ACR_TensorWeeb4_KBCancel",
							gVarValue = 2,
							uuid = "6045e5f8-7de9-a5a5-96b6-a83eef663a2c",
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
									"6104c278-2712-7b2b-a625-af86de77b087",
									true,
								},
							},
							gVar = "ACR_TensorWeeb4_Hold10Kenki",
							gVarValue = 2,
							uuid = "634bc5ee-a1c6-6ffd-88eb-4f9dd5856f64",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Self",
							conditionType = 13,
							jobValue = "SAMURAI",
							name = "Samurai",
							uuid = "6104c278-2712-7b2b-a625-af86de77b087",
							version = 3,
						},
					},
				},
				mechanicTime = 647.2,
				name = "antikb off [SAM]",
				timelineIndex = 151,
				timerOffset = 2,
				uuid = "7a77527d-41d8-6053-ab81-a89481528060",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Darkest Dance knockback lands ~647.0 and players finish flying by ~649.0 (3 logged pulls); dash back in once.\nACR_TensorViper4_Hotbar_Slither = true\nself.used = true",
							conditions = 
							{
								
								{
									"a0a15d30-6632-1f0a-8eeb-fb17cb485419",
									true,
								},
								
								{
									"e7faaecd-5bd1-9745-a11b-15a03ab23483",
									true,
								},
							},
							uuid = "3f22821f-d852-f5ee-bf20-995c6596980f",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Self",
							conditionType = 13,
							jobValue = "VIPER",
							name = "Viper",
							uuid = "a0a15d30-6632-1f0a-8eeb-fb17cb485419",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "-- Only dash when the current target is the attackable boss, never a party member.\nlocal t = Player:GetTarget()\nreturn not not (t and t.contentid == 9832 and t.attackable and t.alive)",
							name = "Target is Oracle of Darkness",
							uuid = "e7faaecd-5bd1-9745-a11b-15a03ab23483",
							version = 3,
						},
					},
				},
				mechanicTime = 647.2,
				name = "Slither to boss after knockback [VPR]",
				timeRange = true,
				timelineIndex = 151,
				timerEndOffset = 6,
				timerStartOffset = 2,
				uuid = "cd48c606-bd96-4012-ba81-1f787b59ff9a",
				version = 2,
			},
		},
	},
	[156] = 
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
							actionLua = "-- GUI gates: selected P4 boss at <=3% HP.\n-- Short rolling holds preserve Soul/Shroud and stored burst attacks.\n-- Slice/Waxing Slice/Infernal Slice and other gauge builders remain unrestricted.\n-- No global reset: each hold expires within 500ms after this gate stops matching.\nif data.fru_rpr_hp_lock_hold_ids == nil then\n    data.fru_rpr_hp_lock_hold_ids = {\n        24382, -- Gibbet\n        24383, -- Gallows\n        24384, -- Guillotine\n        24385, -- Plentiful Harvest\n        24388, -- Harvest Moon\n        24389, -- Blood Stalk\n        24390, -- Unveiled Gibbet\n        24391, -- Unveiled Gallows\n        24392, -- Grim Swathe\n        24393, -- Gluttony\n        24394, -- Enshroud\n        24395, -- Void Reaping\n        24396, -- Cross Reaping\n        24397, -- Grim Reaping\n        24398, -- Communio\n        24399, -- Lemure's Slice\n        24400, -- Lemure's Scythe\n        36969, -- Sacrificium\n        36970, -- Executioner's Gibbet\n        36971, -- Executioner's Gallows\n        36972, -- Executioner's Guillotine\n        36973, -- Perfectio\n    }\nend\nlocal ids = data.fru_rpr_hp_lock_hold_ids\nlocal holdUntil = Now() + 500\nfor i = 1, #ids do\n    TensorCore.API.TensorACR.holdActionUntil(ids[i], holdUntil)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"225f560d-be30-b647-9aeb-46cf54fca041",
									true,
								},
								
								{
									"1ee7f4ef-18e2-1ab7-b1d6-5d5e02c4a478",
									true,
								},
							},
							name = "Hold resource attacks (500ms)",
							uuid = "d3179592-eb01-c709-a419-15355de41043",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							comparator = 2,
							conditionType = 3,
							hpValue = 3,
							name = "HP <= 3%",
							uuid = "225f560d-be30-b647-9aeb-46cf54fca041",
							version = 3,
						},
					},
					
					{
						data = 
						{
							conditionType = 2,
							contentid = 12809,
							name = "Frost",
							uuid = "1b65a868-dfb5-9468-b9cd-78b61e847c31",
							version = 3,
						},
					},
					
					{
						data = 
						{
							conditionType = 2,
							contentid = 9832,
							name = "Oracle",
							uuid = "8673f43c-5f69-551d-bbca-9cd1f33dbdf4",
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
									"1b65a868-dfb5-9468-b9cd-78b61e847c31",
									true,
								},
								
								{
									"8673f43c-5f69-551d-bbca-9cd1f33dbdf4",
									true,
								},
							},
							matchAnyBuff = true,
							name = "P4 boss",
							partyTargetNumber = 0,
							uuid = "1ee7f4ef-18e2-1ab7-b1d6-5d5e02c4a478",
							version = 3,
						},
					},
				},
				enabled = false,
				mechanicTime = 705.3,
				name = "AutoSim | P4 HP lock resource hold",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = 180,
				timerStartOffset = -5,
				uuid = "dccebf06-bad5-ad08-9373-2a8521a23b25",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "3787b849-a17c-4b90-9b19-4fb26ee459e2",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "e4107fa9-c727-a65e-ac92-0973847dedaf",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(606.015, actual)\nforecast.phase = 4\n-- Ryne is the sole primary DoT target until Gaia is targetable.\nacr.setAutoSimTarget(0, eventArgs.detectionTargetID)\n-- BLM only: Gaia start moves Ryne to slot 1 for AoE Thunder coverage.\nforecast.p4_ryne_id = eventArgs.detectionTargetID\nfor slot = 1, 5 do\n    acr.clearAutoSimTarget(slot)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"ef26d38f-4315-2271-9057-6b3d3482d0a9",
									true,
								},
							},
							name = "Apply P4 Frost start forecast",
							uuid = "9bbacf15-8e19-ff4b-8e1e-511c8270b5b3",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "0e9f6d84-0c00-9185-b15b-81ee63724c9f",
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
									"0e9f6d84-0c00-9185-b15b-81ee63724c9f",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P4 Frost start present",
							partyTargetContentID = 12809,
							uuid = "ef26d38f-4315-2271-9057-6b3d3482d0a9",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 705.3,
				name = "AutoSim | Reanchor P4 Frost start",
				timeRange = true,
				timelineIndex = 156,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "4db00481-677a-6198-a41a-ce62371f7de6",
				version = 2,
			},
		},
	},
	[162] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "b25dac6f-6055-3ae4-9144-8bfb261942bc",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "d4262b74-73ab-599a-a5cd-ffddad0126f6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(631.436, actual)\nforecast.phase = 4\n-- This action is gated by Gaia's live targetability filter.\n-- Fixed P4 slots, every job (merged from the AA copy, user 2026-11-26): Gaia takes slot 1 when she\n-- becomes targetable and Ryne stays in slot 0 (set at Frost start). \"AutoSim | P4 slots follow\n-- target\" is disabled.\nacr.setAutoSimTarget(1, eventArgs.detectionTargetID)\nforecast.p4_gaia_id = eventArgs.detectionTargetID\nif forecast.p4_ryne_id then\n    acr.setAutoSimTarget(0, forecast.p4_ryne_id)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"957534fc-5ea5-f692-87c8-51a74952b106",
									true,
								},
							},
							name = "Apply P4 Gaia start forecast",
							uuid = "bf9f6b03-d629-32ab-a17a-7ade2015799c",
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
									"957534fc-5ea5-f692-87c8-51a74952b106",
									true,
								},
							},
							name = "Focus Gaia",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "844213af-2862-e033-a73b-97fd9d52a4e4",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "556a7011-2548-7c41-8a55-5590eea59fb9",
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
									"556a7011-2548-7c41-8a55-5590eea59fb9",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P4 Gaia start present",
							partyTargetContentID = 9832,
							uuid = "957534fc-5ea5-f692-87c8-51a74952b106",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 729.2,
				name = "AutoSim | Reanchor P4 Gaia start",
				timeRange = true,
				timelineIndex = 162,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "01d84b29-407d-917b-b9dc-a09bbe9a8a2f",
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
				displayPath = "AutoSim",
				enabled = false,
				execute = "-- AS-015 (user 2026-10-22): P4 needs Ryne and Gaia HP-balanced, so slot 0 follows the player's\n-- current target and slot 1 holds the other boss. Without this the ACR chases whichever boss has\n-- the player's DoT (Death's Design) instead of the player's target.\n-- Runs from Gaia spawn (\"AutoSim | Reanchor P4 Gaia start\" records both boss IDs) until P5 start,\n-- which sets phase 5 and puts the scheduled slots back. Other targets (party members, nothing) are\n-- ignored; P4 has no third enemy.\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.phase ~= 4 then return end\nlocal ryne, gaia = forecast.p4_ryne_id, forecast.p4_gaia_id\nif not ryne or not gaia then return end\nlocal tid = TensorCore.mGetPlayer().targetid\nif tid ~= ryne and tid ~= gaia then return end\nif tid == forecast.p4_slot0 then return end\nlocal acr = TensorCore.API.TensorACR\nacr.setAutoSimTarget(0, tid)\nacr.setAutoSimTarget(1, tid == ryne and gaia or ryne)\nforecast.p4_slot0 = tid",
				executeType = 2,
				mechanicTime = 729.2,
				name = "AutoSim | P4 slots follow target",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 162,
				timerEndOffset = 250,
				timerStartOffset = -2,
				uuid = "4ee59857-13dd-d814-b494-9d4772371b3f",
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
				name = "AutoSim",
				uuid = "b8488a49-4223-4d35-90e6-f5498299b6c0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Buff holds",
				uuid = "9ea19a2f-71cc-8288-afd8-370fa58bda44",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\n-- Cover the predicted P5 return plus a 30s drift margin; release on observed P5 targetability.\nlocal p5Time = forecast.actual + 854.296 - forecast.anchor\nlocal deadline = Now() + (math.max(0, p5Time - actual) + 30) * 1000\nacr.holdActionUntil(118, deadline) -- Battle Voice\nacr.holdActionUntil(25785, deadline) -- Radiant Finale\nacr.holdActionUntil(101, deadline) -- Raging Strikes (Archer/Bard)\nacr.holdActionUntil(107, deadline) -- Barrage (Archer/Bard)\ndata.fru_brd_postct_buff_hold = true\nself.used = true",
							conditions = 
							{
								
								{
									"adf676e1-0b86-93ed-be95-6390d6562c71",
									true,
								},
							},
							name = "Hold Bard offensive buffs",
							uuid = "ffc203bd-9816-7bb3-9c35-c24489d4b821",
							version = 2.1,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\n-- Cover the predicted P5 return plus a 30s drift margin; release on observed P5 targetability.\nlocal p5Time = forecast.actual + 854.296 - forecast.anchor\nlocal deadline = Now() + (math.max(0, p5Time - actual) + 30) * 1000\nacr.holdActionUntil(24405, deadline) -- Arcane Circle (Reaper raid buff)\ndata.fru_rpr_postct_buff_hold = true\nself.used = true",
							conditions = 
							{
								
								{
									"d0b23c5c-aea1-651d-a2ac-37cfb55e3a51",
									true,
								},
							},
							name = "Hold Reaper Arcane Circle",
							uuid = "94f9d9d5-1e9a-0956-9794-58fcc8ccf7d0",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Self",
							conditionType = 13,
							dequeueIfLuaFalse = true,
							jobValue = "BARD",
							name = "Bard",
							uuid = "adf676e1-0b86-93ed-be95-6390d6562c71",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Self",
							conditionType = 13,
							dequeueIfLuaFalse = true,
							jobValue = "REAPER",
							name = "Reaper",
							uuid = "d0b23c5c-aea1-651d-a2ac-37cfb55e3a51",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Buff holds",
				mechanicTime = 798.9,
				name = "[BRD/RPR] Hold post-CT buffs for P5",
				timeRange = true,
				timelineIndex = 179,
				timerEndOffset = 8,
				uuid = "8736ce0c-ce41-f567-8eb8-3d23bc25eb0e",
				version = 2,
			},
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "bc307d06-0f5e-c37e-8538-0620e322228a",
			},
			objectType = "folder",
		},
	},
	[201] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "7726c250-91d6-12a8-aba9-13a212bc3fba",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "81ea29ec-0394-4bad-95de-3b0d317d4bd5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "local forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(754.093, actual)\nforecast.phase = 4\nself.used = true",
							conditions = 
							{
								
								{
									"4c052ab3-8c31-c580-810d-e8bbf716a90d",
									true,
								},
							},
							name = "Apply P4 Crystallize Time return forecast",
							uuid = "031a94df-177c-0581-81ad-35e74b9fafbd",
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
									"31a0685e-64af-96a0-b840-5e97cb0a4bed",
									true,
								},
							},
							name = "Focus Gaia",
							setTarget = true,
							targetType = "Detection Target",
							uuid = "b63e3867-6c21-7847-85d9-68cf7bae1454",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "7836b56f-ac03-bd46-95ca-70d6f1af54ba",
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
									"7836b56f-ac03-bd46-95ca-70d6f1af54ba",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P4 Crystallize Time return present",
							partyTargetContentID = 12809,
							uuid = "7d0251e5-2300-f5b0-9e0e-49b81d8d4611",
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
									"7836b56f-ac03-bd46-95ca-70d6f1af54ba",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "Gaia present",
							partyTargetContentID = 9832,
							uuid = "31a0685e-64af-96a0-b840-5e97cb0a4bed",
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
									"7d0251e5-2300-f5b0-9e0e-49b81d8d4611",
									true,
								},
								
								{
									"31a0685e-64af-96a0-b840-5e97cb0a4bed",
									true,
								},
							},
							matchAnyBuff = true,
							name = "Either boss returned",
							partyTargetNumber = 0,
							uuid = "4c052ab3-8c31-c580-810d-e8bbf716a90d",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 850.2,
				name = "AutoSim | Reanchor P4 Crystallize Time return",
				timeRange = true,
				timelineIndex = 201,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "4819d5b9-6211-3f62-b1f5-a8ff48c7c7f1",
				version = 2,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Both P4 bosses sit at the 0.1% HP floor (user 2026-10-25): any further damage before P5 is\n-- wasted. The baseline ends post-CT damage value at a fixed FFLogs-median lock time (p4Lock); this\n-- moves that boundary to now when both bosses really reach 0.1% sooner, so every job's sim saves\n-- burst and resources for P5. The ACR keeps attacking; downtime, availability and AoE windows are\n-- unchanged. Both bosses must be locked because BossModifier applies to every target (AS-014).\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 or forecast.p4_hp_lock_cut then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\n-- Wait for \"AutoSim | Reanchor P4 Crystallize Time return\" to anchor the post-CT clock.\nif forecast.phase ~= 4 or forecast.anchor < 754.093 then return end\nlocal source = forecast.anchor + actual - forecast.actual\nlocal valued, worthless\nfor i = 1, #forecast.schedule do\n    local window = forecast.schedule[i]\n    if window[1] == \"BossModifier\" and window[2] == 754.093 and window[4] > 0 then\n        valued = i\n    elseif window[1] == \"BossModifier\" and window[4] == 0 and window[2] >= 754.093 then\n        worthless = i\n    end\nend\nif not worthless then return end\n-- Already past the zero-value boundary: nothing to correct.\nif source >= forecast.schedule[worthless][2] then\n    forecast.p4_hp_lock_cut = true\n    self.used = true\n    return\nend\nsource = math.max(source, 754.093)\nif valued then forecast.schedule[valued][3] = source end\nforecast.schedule[worthless][2] = source\nforecast.p4_hp_lock_cut = true\n-- apply() skips the zero-length valued window when the lock was already in place at CT return.\nforecast.apply(source, actual)\nself.used = true",
							conditions = 
							{
								
								{
									"fa28db89-dc35-9a03-814f-0ddc9697524e",
									true,
								},
								
								{
									"89184cae-27b1-0c40-aa55-6e5206df648b",
									true,
								},
							},
							name = "End post-CT damage value now",
							uuid = "7ca9d6ff-2f12-69fd-8862-abd5299bf1c2",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "d0305f7f-cd1f-9873-b283-8d5afbb1aeba",
							version = 3,
						},
					},
					
					{
						data = 
						{
							category = "Party",
							comparator = 2,
							conditionType = 2,
							hpValue = 0.15,
							name = "HP <= 0.15%",
							partyTargetType = "Detection Target",
							uuid = "ae203885-bed9-e7bd-b3a1-7b74ec23a72a",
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
									"d0305f7f-cd1f-9873-b283-8d5afbb1aeba",
									true,
								},
								
								{
									"ae203885-bed9-e7bd-b3a1-7b74ec23a72a",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "Ryne at HP floor",
							partyTargetContentID = 12809,
							uuid = "fa28db89-dc35-9a03-814f-0ddc9697524e",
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
									"d0305f7f-cd1f-9873-b283-8d5afbb1aeba",
									true,
								},
								
								{
									"ae203885-bed9-e7bd-b3a1-7b74ec23a72a",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "Gaia at HP floor",
							partyTargetContentID = 9832,
							uuid = "89184cae-27b1-0c40-aa55-6e5206df648b",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 850.2,
				name = "AutoSim | P4 HP lock cut-off",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 201,
				timerEndOffset = 20,
				timerStartOffset = -5,
				uuid = "0bffa30c-9e3a-3ac9-b835-35e464cf01a8",
				version = 2,
			},
		},
	},
	[207] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "AutoSim",
				uuid = "a042c989-3191-1291-91fa-3011a50f2df6",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "AutoSim",
				name = "Reanchors",
				uuid = "16235971-8084-41d1-8612-6a80ec71f1b5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "-- Expire only the four holds owned by the Bard post-CT reaction.\nif data.fru_brd_postct_buff_hold then\n    local acr = TensorCore.API.TensorACR\n    local releaseTime = Now()\n    acr.holdActionUntil(118, releaseTime)\n    acr.holdActionUntil(25785, releaseTime)\n    acr.holdActionUntil(101, releaseTime)\n    acr.holdActionUntil(107, releaseTime)\n    data.fru_brd_postct_buff_hold = nil\nend\n-- Expire the Arcane Circle hold owned by the Reaper post-CT action.\nif data.fru_rpr_postct_buff_hold then\n    TensorCore.API.TensorACR.holdActionUntil(24405, Now())\n    data.fru_rpr_postct_buff_hold = nil\nend\nlocal forecast = data.fru_rpr_forecast\nif not forecast or forecast.version ~= 2 then return end\nlocal acr = TensorCore.API.TensorACR\nlocal actual = acr.getAutoSimTime()\nif actual <= 0 then return end\nforecast.apply(854.296, actual)\nforecast.phase = 5\n-- Retire the P4 assignments when Pandora becomes targetable.\nacr.setAutoSimTarget(0, eventArgs.detectionTargetID)\nfor slot = 1, 5 do\n    acr.clearAutoSimTarget(slot)\nend\nself.used = true",
							conditions = 
							{
								
								{
									"80e0af3c-d210-16e1-9a70-7cbe88e78cf2",
									true,
								},
							},
							name = "Apply P5 start forecast",
							uuid = "7c6abc07-4bca-36cb-a01b-02d973ff93dd",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.detectionTargetID)\nreturn entity ~= nil and entity.targetable == true",
							name = "Targetable",
							uuid = "1de89f86-6e5c-d8fc-a9c1-5a43f951ace9",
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
									"1de89f86-6e5c-d8fc-a9c1-5a43f951ace9",
									true,
								},
							},
							filterTargetType = "ContentID",
							name = "P5 start present",
							partyTargetContentID = 13561,
							uuid = "80e0af3c-d210-16e1-9a70-7cbe88e78cf2",
							version = 3,
						},
					},
				},
				displayPath = "AutoSim/Reanchors",
				mechanicTime = 972.3,
				name = "AutoSim | Reanchor P5 start",
				timeRange = true,
				timelineIndex = 207,
				timerEndOffset = 12,
				timerStartOffset = -5,
				uuid = "ec9427e4-e3d8-88a6-8e2d-bc29afe530d6",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "fru",
	version = "1.0.5",
}



return tbl