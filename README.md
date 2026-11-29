Hi please add https://github.com/Jacob5800/UltimateDraws this to your AnyoneCore third party sources.

The draws in here are mostly centered around LPDU strats in the Europe region but may work for other regions, feel free to make your own edits.

Currently supported:

UWU: LPDU  

UCOB: LPDU 

FRU: LPDU

TOP: LPDU 

TEA: [AA AutoSim](TimelineReactions/TEA/%5BAA%5D%20Autosim%20-%20TEA.lua) 

## Changelog

### Delubrum Reginae

- Published the Delubrum Reginae general profile under Field duties, for Delubrum Reginae normal mode only (not Savage): boss draws including subtractive safe areas for Seeker's Mercy Fourfold, Dahu's shockwaves, the Phantom's miasma and Pawn Off; Trinity Avowed weapon draws, in/out callouts and an arrow safe square; the Queen's guard crosses, movement squares, Judgment Blade and a knockback callout that names the bomb to aim for; plus AutoSim setup and Lost action helpers. It also hides the game and Moogle telegraphs that these draws replace. (29-11-2026)

### Eureka

- Pyros: Leucosia's Eyes of Anguish now turns you away automatically with Lock Face and releases it after the cast. (29-11-2026)

- Pyros: fixed Penthesilea's Center of Convection callout, which now says "In"; added In/Out callouts for Ying-Yang, Lumber Jack and Dux, and a draw for Ying-Yang's circle Ravening Shadow. (29-11-2026)

- Hydatos Stegodon: added Tusk Charge lines, Trunk Tawse and Siphon cones and an early Tusk Butt warning, with a stronger fill for rough ground. (28-11-2026)

- Penthesilea: added a "Move away from boss" callout for Center of Convection and a circle for the first Rain of Ire. (28-11-2026)

- Ying-Yang: added draws for Sadistic Attack (pointing where it really hits), Ravening Shadow and the Dark circles, and hid Moogle's telegraphs for the first two. (28-11-2026)

- Published the Eureka general profile under Field duties: a weather and night forecast window with NM respawn timers (hide it with its button or `/e forecast`), a chat message with a clickable map flag when an NM pops, Pyros draws and knockback immunity for Dux, Penthesilea, Graffiacane and other NMs, a Pyros adds DoT blacklist, and bunny chest, fairy and dragon helpers. (28-11-2026)

### UWU

- AutoSim prepull: melee DPS use True North at 2s on the countdown, and Viper, Samurai (needs Kenki) and Reaper dash toward Garuda at 0.5s. (29-11-2026)

- AutoSim: at the Garuda opening, melee and tanks now switch to a Satin Plume only once it is in melee range. (29-11-2026)

- Fixed UWU AutoSim failing to set up on melee jobs whose ACR has no DoT blacklist, which also stopped Satin Plume targeting. (29-11-2026)

- Caster AutoSim no longer gets stuck recasting on an Ifrit nail it is softening: when AutoSim cancels the cast or the nail stops losing HP, it moves on to the next nail. (28-11-2026)

- Caster AutoSim now stops softening Ifrit nails at 45% HP, giving the party more room before awakening. (25-11-2026)

- Black Mage's Manaward after the first nail explosion now also casts directly if the ACR is slow to use it, so it lands right after the explosion instead of several seconds late. (21-11-2026)

- Vulcan Burst Surecast fallback now starts about 2 seconds earlier, so it can slot into a weave gap instead of landing just before the knockback. (21-11-2026)

- Fixed the Ifrit eruption-bait movement windows in the AutoSim forecast: the first was planned about 7 seconds too early and the second opened too late. Both now open about 2 seconds before the eruptions start, so you can reach your bait position, and cover the whole set. (21-11-2026)

- New General option 'Log forecast timing (diagnostics)', off by default. When enabled it writes the planned eruption-bait movement windows to the fight log; it does not change behaviour. (21-11-2026)

- Black Mage now requests Manaward when the first Infernal Nail explodes (Infernal Surge), whenever that happens, under the existing Automatic Manaward option. (21-11-2026)

- Casters and healers now cast Surecast directly shortly before Vulcan Burst if the ACR hasn't used it yet, so the knockback immunity no longer depends on the ACR finding a gap. (21-11-2026)

- Garuda opening: once your tethered Satin Plume dies, AutoSim moves to the nearest other Satin Plume above 30% HP, then the next, instead of leaving the target empty. (21-11-2026)

- Added a P1 setting, on by default: in the Garuda opening, AutoSim switches to a Satin Plume tethered to you, even mid-cast. The stack-ready Spiny Plume targeting and its settings were removed. (21-11-2026)

- Spiny Plume targeting switches immediately, even mid-cast, and stays quiet when turned off. (21-11-2026)

### UCOB

- AutoSim prepull: melee DPS use True North at 2s on the countdown, and Viper, Samurai (needs Kenki) and Reaper dash toward Twintania at 0.5s. (29-11-2026)

- Fixed the Golden Exaflare draw: it was one blast late, so the blast about to land was left uncovered. Both draw modes now cover the next blast plus the two after it in every lane, and the Subtractive mode no longer hides itself when a lane update arrives late. (23-11-2026)

- Fixed the AutoSim forecast's boss lookup so it can track boss presence and targetability. (22-11-2026)

- Fixed the personal Earthshaker cone during Quickmarch and Tenstrike, which could not find its source. (22-11-2026)

- Quickmarch and both Tenstrike Earthshaker waves show every cone. Your cone is green when clear or red when it clips a teammate. (19-11-2026)

- The first Adds quote shows player-attached In and Out countdowns in sequence. (19-11-2026)

- Grand Octet now previews your Twister bait near the towers and marks actual Twister spawns. (19-11-2026)

- Tenstrike shows all three neurolinks during Hatch assignment, bases the move-out arrow on the link actually soaked, and shortens the spread callout to Spread away from 4. (19-11-2026)

- Nael shows player-attached Out and In countdowns for the quotes around 266 and 298 once the preceding step resolves. (19-11-2026)

- The opening Twister previews your current bait position, then marks the actual spawned Twisters. (19-11-2026)

- Adds Hatch shows a staging arrow for the south neurolink before Twister. Both Adds spread countdowns can recover from a missed quote using the observed cast sequence. (19-11-2026)

### TEA

- Limit Cut now shows your full route from the first Hawk Blaster: a small green circle on your spot for each wave plus a dimmer one for the next, inner circle for active numbers and outer circle for inactive numbers (1256 start West/Northeast, 3478 start East/Southwest). It stops once your own bait has hit. It replaces the yellow stop preview and can be toggled in LPDU Settings. (23-11-2026)

- Fate Calibration β now shows the J Jump target circles 5 seconds before the jumps land, instead of 3. (23-11-2026)

- Perfect Alexander now draws the Ordained Capital Punishment shared tankbuster circle and the Ordained Punishment spread circle. (23-11-2026)

- Plasma Shield in the Brute Justice and Cruise Chaser phase shows its open front side and calls to hit it from the front (not shown to tanks). (23-11-2026)

- Limit Cut settings add a player-following bait countdown. (22-11-2026)

- First and second Protean bait markers open earlier. Non-tanks get a tornado-relative north Drainage marker and a dodge callout. (22-11-2026)

- AutoSim prioritizes Living Liquid for all roles when both P1 bosses reach 10% HP or lower. (22-11-2026)

- First Cascade and Protean 2 Feint follow the M1 assignment. Duplicate unrestricted Feint reactions are disabled. (22-11-2026)

- Limit Cut numbers 5 through 8 now hear “Start outside” with their assignment. (22-11-2026)

- Reaper ACR3 checks for your tethered doll below 40% HP directly in the Disable Soul Gauge reaction and restores the toggle when the doll resolves. (19-11-2026)

- TEA ACR3 Opti enables the AoE quick toggle once all four Jagd Dolls resolve. (19-11-2026)

- TEA ACR3 Opti uses LPDU doll quadrants, prioritizes confirmed personal tethers, and returns to Living Liquid when doll targeting is unsafe. (19-11-2026)

- Reaper, Viper, and Samurai AutoSim give the assigned Jagd Doll a 0.80 planning multiplier while targeting it. (19-11-2026)

- TEA AutoSim turns off the ACR AoE quick toggle at pull start and turns it back on after all four Jagd Dolls resolve. (19-11-2026)

### Sil'dihn

- Sil'dihn reactions that do not apply no longer wait in the queue, the final-trash cooldown reserve runs only when needed, and Prepull Helper is disabled only inside the criterion dungeon. (27-11-2026)

- Fixed the Gladiator and Zeless Gah add lookups, made three Silkie and AutoSim checks return a strict true/false, removed leftover settings-path code, and stopped the Silkie guide from scanning entities outside Sil'dihn. (22-11-2026)

### Dungeons

- Added Pharos Sirius (Hard), Halatali (Hard) and The Keeper of the Lake to highleveldungeons: attack draws, boss targeting, combat helper setup and AutoSim kill-time estimates per boss. (27-11-2026)

- levelling dungeons reactions for other duties no longer wait in the queue. (27-11-2026)

- levelling dungeons and highleveldungeons: duty setup and cooldown holds now run only when there is something to do, reducing console spam. (27-11-2026)

- In dungeon lol, the cooldown pooling, dying-add cast, Thunder and Radiant Finale holds now run only when a hold is needed or due for renewal, reducing console spam. (27-11-2026)

- dungeon lol and levelling dungeons: reactions for other maps or inactive states no longer wait in the queue. (27-11-2026)

- More highleveldungeons reactions, including the shared cooldown holds and the Lost City of Amdapor (Hard) draws, no longer wait in the queue when they do not apply. Without an AutoSim ACR, highleveldungeons AutoSim reactions now skip quietly instead of printing errors. (27-11-2026)

- In levelling dungeons, the saved dungeon settings now load once instead of re-running every second and filling the console. (27-11-2026)

- highleveldungeons reactions no longer sit in the queue outside their own dungeon. (27-11-2026)

- Added The Sunken Temple of Qarn (Hard) to highleveldungeons: boss cast draws, walking mummy lane gaps, boss targeting and a Ruins Crawler DoT blacklist. The optional Paglth'an Surecast reaction was removed. (27-11-2026)

- In levelling dungeons, the Origenics DoT blacklists for the Deceiver sentries and Superfluity now apply once instead of re-running constantly. (27-11-2026)

### DSR

- P6: the Wroth Flames spread/pair and fire/ice debuffs are now also read directly from the party, so their calls no longer depend on the game announcing them. (29-11-2026)

- Fixed the P5 Death of the Heavens green warrior circle and "WARRIOR - FACE" label pointing the wrong way: they now appear on the knight to face after it lands, matching the conga spots. (27-11-2026)

- Added an optional P6 setting that stops actions and movement for the Pyretic from the fire debuff and resumes afterwards: "Pyretic: stop actions and movement" (off by default). (27-11-2026)

- Fixed line AoEs being drawn half their length too far forward, the P5 conga spots not showing and the Death of the Heavens knockback spot not appearing. Your Wrath of the Heavens bait cone has a white outline. In P6, the first breath shows a fire and ice pair in green and a wrong mix in red, with cones and player rings limited to an adjustable range. P6 line AoEs stay inside the arena and darken until they hit, and Nidhogg's lane shows early on the first Hallowed Wings. Added an optional Akh Morn green safe area (off by default). Debug labels use readable names. (27-11-2026)

- Removed the P5 behind-boss tank cleave draw and callout. P5 Death of the Heavens marks the warrior to face. With configured conga prepositions on, all eight conga spots show their role labels with your own spot in green. P6 breath cones show fire in green and ice in blue, and your pair partner's cone is now visible; standing in another player's cone turns it and yours red. (27-11-2026)

- AutoSim: in P6, Bard now only plans for two targets at times when ranged AoE can normally reach both dragons. (26-11-2026)

- Fixed a missing render flag on the optional P4 blue-orb outline label. (22-11-2026)

- P1 Holiest Hallowing interrupt cues follow MT, R1, then OT. An optional P2 setting hides Dimensional Collapse cast circles for blue-marked Strength players. The P2 ice-pair partner marker is always enabled. Removed the Wrath of the Heavens opening Middle draw and callout. Added an optional personal P4 Mirage Dive countdown. Pure of Heart keeps the Skyblind drop marker at the assigned spot. Wrath calls out a clearly confirmed Liquid Heaven bait on the first drop. Removed the Check your spread position callout. Removed the overlapping Dodge north callout during P3 Geirskogul. The P4 Go west callout now says Go middle. The personal Mirage Dive countdown follows the observed dive cadence and clears after the fourth wave. Wrath of the Heavens calls Lightning spread for players with Chain Lightning. Faith Unmoving displays the assigned landing independently of the movement arrow and can recover circle partners from recorded Doom positions. Added optional P2 meteor spacing circles showing the 5.5-yalm clearance around landed comets. (21-11-2026)

- Moved P1 Hyperdimensional Slash beam markers from 8.5 to 9.5 yalms and limited the Adelphel knockback preparation callout to once per sequence. P1 requests knockback immunity one second earlier. Physical ranged get a callout on the second Holiest Hallowing. Removed the P1 finish-both-bosses callout and enrage countdowns. The second meteor tower callout plays once per sequence. P3 Dive from Grace tower preposition draws are silent and the soak cue still plays. Added a text-only IN alert for the late Out-to-In transition. P4 detects untargetable Eyes orbs for the soak cue. Blue and gold soak markers are centered on the assigned orbs. The gold soak cue follows orb readiness. Blue orb staging now sits beside each Eye. P4 settings include an optional estimated 4-yalm blue orb trigger outline. Removed the Pure of Heart puddles-and-cones wait callout. P5 Wrath and Death show safe assigned destinations when the direct route crosses an AoE. Wrath previews Twisters and then shows their confirmed positions. Removed the P5 meteor countdowns. P2 Strength shows safe role destinations for both sides during Lightning Storm. P2 meteor knockback positions preview about two seconds earlier. P3 calls Geirskogul bait once at tower resolution and keeps the late tower preposition draw silent until the assigned tower cue. Gnash and Lash have text-only In/Out cues. Geirskogul dodge arrows are limited to players who need to dodge or reach a tower or jump spot. P3 Hard Lock Face can only stop actions in DSR. Your assigned Dive from Grace tower shows a single green tower ring. Soul Tether shows the buster splash and suppresses movement arrows through active Geirskogul lines. The optional P3 assignment queue lists your next four drops, tower soaks, line baits and group stacks. The queue sits higher, uses larger text, and can be dragged by its title bar. P3 settings can hide other players' predicted jump landings. Dimensional Collapse and Heavens' Stake keep their danger draws with no countdowns. Pure of Heart calls the puddle drop once per assigned wave. A short Move cue follows when your puddle is placed. Wrath calls out confirmed puddle baits. Death of the Heavens Doom spread markers sit one yalm farther out and Faith Unmoving marks your assigned landing alongside the setup arrow, with an optional blue in-bounds landing prediction when the assignment is unavailable. Wrath tether arrows use the corrected side, Twister calls once, and Empty Dimension calls In for players outside. Liquid Heaven rings clear with Wrath. Death of the Heavens earthquake guidance adjusts around active dive lanes. The P5 north meteor LB cue is caster-only. Faith Unmoving prepositions follow the LPDU symbol diagram. Late P2 Broad Swing tracks Thordan before the cast resolves and realigns the remaining cones on the first hit. (20-11-2026)

- Added debug log details for Dive from Grace facing and action stops. (20-11-2026)

- Removed raidwide mitigation callouts, including Ultimate End, and raidwide countdowns. Removed the Nidhogg enrage callout and countdown. Removed the Heal Haurchefant – Damage Spear callout and Pierce countdown. Removed lingering Liquid Heaven puddle timers after Wrath of the Heavens. Blue jump guidance shows the nearest available spot earlier and redirects when another player claims it. Removed knockback immunity announcements. Removed the Eyes bleed heal callout and consolidated overlapping blue-orb and Mirage Dive instructions. Simplified the Mirage Dive chain-swap callouts. Added explicit P4 gold and blue orb soak callouts with higher draw priority. Moved P1 beam spread guides one yalm farther out. Corrected the second Dive from Grace drop positions and cleared conga guidance when Doom begins. Added an optional personal Brightwing countdown. Physical ranged get one Head Graze attempt on the second Holiest Hallowing while Adelphel is still casting. Meteor route arrows stay silent so spacing warnings are clear. Added Dive from Grace facing and landing previews with optional facing lock and automatic action stop and resume. Post-Strength cleave draws follow Thordan as he turns. Strength of the Ward calls “Your tower” once, one second before it resolves. (19-11-2026)

### TOP

- P5 Delta now calls "Wait: don't go far" (blue tether) or "Wait: don't break" (green tether) while anyone still has a Ruin or vulnerability debuff, so you hold the tether until it's safe. The inner blue tether also waits until the monitors appear. (23-11-2026)

- Hello World now calls "Wait for the vuln" for the blue tether holder at the last tower set, with a green circle and label on their spot, before the tether break. (23-11-2026)

- Added a "Masado(LPDU) P5" option in TOP LPDU Settings (on by default). It swaps our P5 draws for Masado1170's Delta, Sigma and Omega guidance, world bounces, monitor facing and boss AoE draws (LPDU preset, used with his permission). Our spoken and text callouts stay on. Switch it off to keep our own P5 draws. (23-11-2026)

- Added a "Masado(LPDU)" option in TOP LPDU Settings (P3 Intermission, on by default). When on, it swaps our Intermission spread/pair and hand slam guidance for Masado1170's: the conga line, named wall spots, an arrow to your spot and the hand dodge. Used with his permission. (23-11-2026)

- Moved the non-tank end-of-P1 bait circles closer to Omega while keeping the spots separated. (19-11-2026)

- Reduced P1 reaction activity by limiting number capture to assignment windows and handling each Ballistic Impact in one reaction. (19-11-2026)

- Pantokrator locks the opening cone arrow to the gap occupied by your nearby party before choosing a cone edge. The second Testing puddle favors the outer edge farthest from the party within the same cone gap. (19-11-2026)

- Pantokrator Testing spread guides you inward toward the opposite cone, back away from the group, then back to your group. (19-11-2026)

- Program Loop tower countdowns track tower hits and refine upcoming timings after each wave. (19-11-2026)

- Pantokrator guides each group to the leading cone edge, then shows the sweep direction. Program Loop shows up to two personal assignment countdowns, with the later one dimmed. (19-11-2026)

- Fixed the repeated “Preposition parties” callout before Pantokrator. (19-11-2026)

### FRU

- AutoSim: Bard now turns Smart AOE off for the intermission and back on when P3 starts. (29-11-2026)

- AutoSim: the "FRU AutoSim" kill time window now hides 15 seconds into the pull, like the other FRU settings windows. (27-11-2026)

- AutoSim: new "Edit estimated killtimes" option in a "FRU AutoSim" window before the pull, to set your own P1, Light crystal, P4 HP lock and P5 timings. The intermission raid buff is now 1.2 for Viper, Samurai and Black Mage, the P4 opener buff counts 1.1, Black Mage's other raid buffs count 1.1, and the damage value after Crystallize Time now stops counting when P4 uptime ends. (27-11-2026)

- AutoSim: the intermission raid buff now counts less (1.1 for Viper, Samurai and Black Mage, 1.3 for other jobs), and the planned Light crystal death and P4 HP lock come slightly earlier. (27-11-2026)

- AutoSim: the forecast now resyncs when P2 ends, and in P4 Ryne and Gaia keep fixed target slots instead of following your target. Reaper's P4 opener buff window starts slightly later, Black Mage plans without Ley Lines during Ultimate Relativity, and Samurai can plan Meditate in two more downtimes, dashes in with Gyoten and holds Kenki in P4. (26-11-2026)

- LPDU P5 Subtractive exaflare mode: shows more of the real safe area (only the next explosion on each line is cut out), hides the game's own exaflare telegraphs while the mode is selected, and no longer shares a drawing channel with the other LPDU guides. (26-11-2026)

- LPDU P4 and P5: the Darklit protean bait cone is now green and follows you; Crystallize Time shows countdowns on the first two exploding hourglasses; the first Akh Morn no longer draws a second set of circles over your group marker. Crystallize Time has fewer callouts (one place-rewind call, "Stand still" for healers, a shorter knockback call and no second-knockback call), and the repeat "Bait in front" in Polarizing Strikes is now on-screen text only. (26-11-2026)

- AutoSim: Bard no longer moves on to the next intermission target by itself. It still starts on your assigned Light crystal and then follows the crystal or Ice Veil you target. (26-11-2026)

- Updated the subtractive draw for all three P5 exaflare sets. The green arena now appears only while incoming exaflare lines are being cut out. (26-11-2026)

- Added an optional "Exaflare draw" setting in the P5 section of the FRU settings (Standard or Subtractive). Subtractive shows only the safe area, with the incoming exaflare lines cut out of the green arena, and hides the green triangles. Standard stays the default. (23-11-2026)

### M1S

- Added the M1S draws profile (hectorstratr1s): Quadruple Crossing and One-two Paw pre-draws with bait guidance and swap callouts, Mouser safe tiles, marked-player jump draws, Shockwave knockback line and spread callout, and tank, light party and raid callouts. (27-11-2026)

### M4S

- Sabertail exaflares: only the next two upcoming explosion circles per lane are shown, and each circle disappears as soon as its explosion goes off. (24-11-2026)

- Electrope Edge 2: the partners (Four Star) arrow now sends each role slot (T1/T2, H1/H2, M1/M2, R1/R2) to its own spot for 2 or 3 hits instead of one spot per role group. (24-11-2026)

- Electrope Edge 2: the Witchgleam clock-spot arrow now appears 5 seconds earlier (from 145 seconds). (24-11-2026)

- Added the M4S Draws profile for Wicked Thunder: side cannons, Witch Hunt baits, Spark rectangles, Witchgleam lines, Electrope Edge positions, Electron Stream and Ion Cluster, intermission cones and Sabertail lanes. (24-11-2026)

- Electrope Edge 2: the spread/partners arrow now shows and follows the boss's Four Star or Eight Star variant. Short/Long hit counts appear above each player during the Witchgleam lines, and the Lightning Cage arrow sends you to your count cell on your wave (shorts first, longs second). (24-11-2026)

- Ion Cluster: the blue tank markers only show while an Electron Stream is being cast and hide during the debuff phase. (24-11-2026)

### Q40

- Q40 reactions for other duties no longer wait in the queue. (27-11-2026)

- Cleaned up leftover settings-path code in the Q40 settings and setup reactions and made the Assist Enabled check return a strict true/false. (22-11-2026)

### Mount Rokkon

- Kotengu Backward, Leftward and Rightward Blows cones now turn with the Kotengu instead of pointing where it faced when the cast started. (29-11-2026)

- Shishio: Rokujo Revel shows the current cloud wave in red and the next two lighter, with a green area that stays clear of the first two waves, and the arrow now points there. Noble Pursuit shows the whole charge sequence, numbered, with a green area safe for all of it. Cloud to Cloud uses a green safe area in place of the beam overlays. Ghost circles now stay solid and follow the ghosts. Your own spread circle is hidden while other players' circles and your countdown stay. The extra outer cloud timers are removed, and Moogle telegraphs that these draws replace are hidden. (29-11-2026)

- Mount Rokkon cleanup reactions no longer wait in the queue when there is nothing to clean up. (27-11-2026)

- Shishio now highlights gaps between Cloud to Cloud beams with a green floor overlay in place of its red beam overlays. (22-11-2026)

- Added trash draws: Fuko Twister stack ring, Penghou Tornado circle, Kotengu Blade of the Tengu cones and the Raiko Barreling Smash charge line. (22-11-2026)

- Added Gorai draws for the Humble Hammer orb blasts and Flintlock line, the Torching Torment circle, and the Impure and Pointed Purgation bait cones. (22-11-2026)

### Alliance raids

- Orbonne Monastery, Ultima: red Time Eruption clocks with green safe squares, early Towerfall lanes, a Hammerfall circle, circles that follow the water tornadoes and the binding traps, Eastward/Westward March lanes with a green safe area (Grand Cross now shifts with the March too), Ruination added to the BRD and SAM DoT blacklist, and a shorter Acceleration Bomb callout. (29-11-2026)

- In Orbonne Monastery, Ultima now shows where Holy IV spreads land and previews Grand Cross in red with green safe areas. (29-11-2026)

- In Orbonne Monastery, Agrias now has Judgment Blade shield timing, tracking Cleansing Flame circles, Divine Ruination bait beams, and an optional Heavenly Sword assist for Halidoms and Emblazoned Shields. Emblazoned Shields are on the BRD, BLM and SAM DoT blacklists. The Thunder God now calls Duskblade tower soaks, shows green safe areas for Holy Sword and add-phase Hallowed Bolt, marks locked Shadowblade drops, and has an optional Divine Ruination preview. Holy Sword hazard circles are darker. (29-11-2026)

- Added Mustadio Unseen lockface for Last Testament. Ballistic Impact circles now follow their targets until the missiles land. (29-11-2026)

- Jeuno: new Burning Moat and Burning Keep draws, solid red from cast start for all Burning attacks, Implosion and Giga Slash, a green safe area during Giga Slash with a yellow next-safespot marker, automatic Ark Shield targeting, and an optional Black Mage dash out of Guillotine (off by default). (27-11-2026)

- Big Jeuno update: new Ark Angels and Shadow Lord draws (including Rampage, Havoc Spiral, knockback landing lines, Giga Slash order, Implosion and Umbra Smash waves) that replace some Moogle telegraphs, a run-away callout when a clone chases you, green safe areas for Offensive Posture, an earlier Brittle Impact ring, a Samurai DoT blacklist for Darters, and an optional Black Mage dash out of Spike Flail (off by default, new Jeuno settings window). (27-11-2026)

- Fafnir in Jeuno: fixed the Spike Flail cone pointing the wrong way, added green safe areas for Spike Flail and for the Hurricane Wing and Great Whirlwind sequence, and the unsafe ring during Offensive Posture now shows early. (27-11-2026)

- Prishe's green knockback landing line in Jeuno is now slightly thicker. (27-11-2026)

- Fixed the 9S-operated Walking Fortress airstrikes that fire sideways showing the whole platform green instead of their red lanes. (27-11-2026)

- Added 9S-operated Walking Fortress draws in The Copied Factory: early Marx Impact circles, airstrike lanes and Anti-personnel Missile squares in red with a green safe area, and the safe spot behind the Goliath Tank during Hack Goliath Tank. (27-11-2026)

### Trials

- Added The Navel (Hard): Landslide, Weight of the Land and Bomb Boulder draws, Geocrush, Titan's Heart and Granite Gaol callouts, boss targeting, combat helper setup, an AutoSim forecast and a Granite Gaol DoT blacklist for Bard, Black Mage and Samurai. (29-11-2026)

- Added Thornmarch (Hard): moogle circle and cone attack draws, the Mog Stone stack circle and callout, combat helper setup and an AutoSim kill-time estimate. (27-11-2026)

- Added an auto lockface for the arrow sequence in Hells' Kier: while you stand on a spot, your character faces the direction its floor arrow shows until the orb arrives. (27-11-2026)

- Zelenia reactions no longer queue in other duties. (27-11-2026)

- Added Hells' Kier: Suzaku attack draws, spread circles and tower markers, knockback, tankbuster and tether callouts, automatic Arm's Length or Surecast for Ruthless Refrain, boss targeting, an AutoSim forecast and a Scarlet Lady DoT blacklist for Bard, Black Mage and Samurai. (27-11-2026)

- The Bowl of Embers, Bismarck and Seat of Sacrifice AutoSim forecasts no longer keep running after joining a fight late. (27-11-2026)

- Many trial reactions for other maps or inactive states no longer wait in the queue. Without an AutoSim ACR, AutoSim reactions now skip quietly instead of printing errors. (27-11-2026)

- Added The Striking Tree (Hard) with Thunderstorm, Thunderspark and Thunderbolt hazard draws, boss targeting, an AutoSim kill-time estimate and a Bard DoT blacklist for the Grey Arbiter adds. (25-11-2026)

- Added Surecast for Light of Ascalon and Suiton: San. (23-11-2026)

- Added The Bowl of Embers AutoSim, Eruption draws, and Infernal Nail and Hellfire callouts. (23-11-2026)

### Normal raids

- Eden's Verse: Refulgence: added Axe Kick, Scythe Kick, Driving Frost and Biting Frost (including reflected) draws, now disables Prepull Helper, and updated the AutoSim estimate for the last phase. (29-11-2026)

- Added Alexander - The Fist of the Son: bird and monkey pool labels, a guide to the purple pool before Gobswing, and a Smartbomb DoT blacklist for BRD, BLM and SAM. (27-11-2026)

- Added Alexander - The Cuff of the Father: Blitzstrahl circle draws, combat helper setup and an AutoSim kill-time estimate. (27-11-2026)

- M9N targeting and blacklist-restore reactions no longer queue in other duties. (27-11-2026)

- O12N targeting now runs only when needed, and the E6N and Eden's Promise: Umbra forecasts no longer keep running after a late join. (27-11-2026)

- Some normal raid reactions that do not currently apply no longer wait in the queue. Without an AutoSim ACR, AutoSim reactions now skip quietly instead of printing errors. (27-11-2026)

- The Bard Fatal Flail DoT blacklist in M9N now applies once and is also restored when you change job inside the duty. (27-11-2026)

- Added Arm’s Length for Lindwurm’s Shockwave and Surecast for Furor’s Downburst. (23-11-2026)

- Added Eden’s Promise: Umbra AutoSim, hazard draws, callouts, and Arm’s Length or Surecast for Waste Away. (23-11-2026)

- Added Eden's Verse: Furor draws, AutoSim, and Downburst Arm's Length. Conflag Strike's cone appears in the final five seconds. Also draws Irresistible Pull, predicted Tumultuous Nexus explosions, Hot Foot orb circles and Touchdown. (22-11-2026)

- Published the Normal raids general profile (Alexander, Deltascape, Sigmascape, Alphascape, Eden's Gate and Verse, Abyssos and AAC raid draws, AutoSim and boss-targeting reactions). (22-11-2026)
