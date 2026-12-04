Hi please add https://github.com/Jacob5800/UltimateDraws this to your AnyoneCore third party sources.

The draws in here are mostly centered around LPDU strats in the Europe region but may work for other regions, feel free to make your own edits.

Currently supported:

UWU: LPDU  

UCOB: LPDU 

FRU: LPDU

TOP: LPDU 

TEA: [AA AutoSim](TimelineReactions/TEA/%5BAA%5D%20Autosim%20-%20TEA.lua) 

## Changelog

### Deep Dungeons

- Added boss draws and callouts for Palace of the Dead floors 10–40 and Pilgrim's Traverse floors 10–90. (01-12-2026)

### General profiles

- New "Ultimate Settings" general profile: opens one window, outside combat, to change the UWU, UCOB, TEA, DSR, TOP and FRU (LPDU draws, AutoSim) settings in town. Changes are saved and used on your next pull. (03-12-2026)

- On ACRs without AutoSim, the AutoSim settings windows, AutoSim-folder DoT blacklists and potion toggles, and the shared dungeon cooldown pooling in the dungeon profile are now inactive too. (30-11-2026)

- Alliance raid, dungeon, Normal raids, Trials, Delubrum Reginae, Sil'dihn and Quantum 40 profiles: AutoSim setup, boss targeting and forecasts now run only on AutoSim ACRs and wait for AutoSim to finish loading. Draws and mitigations keep working on any ACR, and the Alliance raid Heavy Artillery tower timers no longer need an AutoSim ACR. (30-11-2026)

### Advanced Variant

- Published a new Advanced Variant general profile under Field duties for The Merchant's Tale (Advanced): draws and guidance for all three bosses, including a forced-march end point that turns you to a safe spot, Tidal Wave knockback immunity, safe sides for the Lone Swordmaster's debuffs, tether callouts, AutoSim setup, and Addle, Feint or Troubadour on raidwides. (01-12-2026)

### Criterion-merchant

- Lone Swordmaster: Malefic Portent tells players without a tether to take one and draws a line to the nearest holder; Waiting Wounds calls the last row to spawn, then the first row to step into, instead of a fixed marker; Near/Far from Heaven spots use the middle line of the arena, so any waymark layout works; Lash of Light side cleaves show the safe sides green as soon as the first pair is cast, then the second pair red once the first hits; Malefic Quartering 4 sends you to the middle when the rocks appear, calls your chain corner and tells you which Fallen Rock to hide behind for the wall lines; Malefic Quartering 2 circles the open exits next to your own bar and points the arrow at the closest one; Malefic Quartering 3 also marks the safe spot for the last set during the Portent tethers; Maw of the Wolf shows the second half green until the first hit, then red; the wrong "Bait at 1" callout is removed; the star dodge callout after Silent Eight waits until the puddles drop; Moogle telegraphs for Will of the Underworld and Unyielding Will are suppressed. (04-12-2026)
- Darya: Echoed Serenade waves show early, one wave at a time, with a green spot and arrow in your own quadrant; Surging Current shows the second wave green until the first hits; one Ceaseless Current line ahead; Aqua Spear spots; delayed Sunken Treasure draws; corrected second Alluring Order corners; more Moogle telegraphs suppressed; all draws use the Moogle layer and no longer flicker. (04-12-2026)
- Suppressed Moogle telegraphs for Piercing Plunge during the Darya encounter. (04-12-2026)
- Added configurable party roles, Darya familiar and spear tile guidance, Swordmaster assignment and rock-bait previews, and Pari carpet, tether and Doubling tower guidance. (04-12-2026)
- Published a new Criterion-merchant general profile under Field duties for Another Merchant's Tale (Criterion): draws and guidance for all three bosses, forced marches that turn you to your pair's corner or donut, Swordmaster debuff-aware cones and safe sides, tether and stack/spread circles, puddles, a Fallen Rock DoT blacklist, AutoSim setup, and Addle, Feint or Troubadour on raidwides. (01-12-2026)

### Zadnor

- Published a new Zadnor general profile under Field duties for Zadnor and Dalriada: automatic Lost Flare Star and Lost Font of Magic, draws per critical engagement, duel and Dalriada boss (one folder each), and automatic Surecast or Arm's Length shortly before knockbacks such as Looks to Die For, Tsunami and Turbine. (02-12-2026)

### Delubrum Reginae

- Added an Aetherial Ward DoT blacklist for Bard, Black Mage, Samurai and Reaper. (29-11-2026)

- Published the Delubrum Reginae general profile under Field duties, for Delubrum Reginae normal mode only (not Savage): boss draws including subtractive safe areas for Seeker's Mercy Fourfold, Dahu's shockwaves, the Phantom's miasma and Pawn Off; Trinity Avowed weapon draws, in/out callouts and an arrow safe square; the Queen's guard crosses, movement squares, Judgment Blade and a knockback callout that names the bomb to aim for; plus AutoSim setup and Lost action helpers. It also hides the game and Moogle telegraphs that these draws replace. (29-11-2026)

### Eureka

- Pyros: Leucosia's Eyes of Anguish now turns you away automatically with Lock Face and releases it after the cast. (29-11-2026)

- Pyros: fixed Penthesilea's Center of Convection callout, which now says "In"; added In/Out callouts for Ying-Yang, Lumber Jack and Dux, and a draw for Ying-Yang's circle Ravening Shadow. (29-11-2026)

- Hydatos Stegodon: added Tusk Charge lines, Trunk Tawse and Siphon cones and an early Tusk Butt warning, with a stronger fill for rough ground. (28-11-2026)

- Penthesilea: added a "Move away from boss" callout for Center of Convection and a circle for the first Rain of Ire. (28-11-2026)

- Ying-Yang: added draws for Sadistic Attack (pointing where it really hits), Ravening Shadow and the Dark circles, and hid Moogle's telegraphs for the first two. (28-11-2026)

- Published the Eureka general profile under Field duties: a weather and night forecast window with NM respawn timers (hide it with its button or `/e forecast`), a chat message with a clickable map flag when an NM pops, Pyros draws and knockback immunity for Dux, Penthesilea, Graffiacane and other NMs, a Pyros adds DoT blacklist, and bunny chest, fairy and dragon helpers. (28-11-2026)

### UWU

- LPDU draws:
  - Every Feather Rain now has a purple circle until it hits.
  - Feather Rain warns earlier: when Garuda or a sister jumps, a purple circle marks where each party member stands, then switches to the real drop spots and disappears the moment each Feather Rain lands.
  - Eruption baits (Ifrit and Ultima Suppression): the yellow ring now stays on each baiter for all four of their drops and disappears after their own 4th. Suppression follows all three baiters.
  - Ultima Suppression green safe area now starts with the Eruptions (1202-1232), also cuts out the Mistral Song cones, and keeps the Aetherochemical Laser line cut out between the three lasers.
  - Eruptions work like Liquid Hell: the yellow ring on each baiter is the preview, and every dropped Eruption is a red danger circle that fills in until it hits.
  - Ultima phase: every damaging boss AoE (wheels, Eye of the Storm, cyclones, plumes, bombs, landslides, lasers, Light Pillars, Mistral Song) now has a danger draw in your Moogle Telegraphs colors that fills in until it hits, and the Light Pillar baiter gets a red ring until the 6th pillar drops.
  - The melee light orb callout now only fires for the orb at the end of Titan, and only for melee DPS jobs.
  - The "Bait Eruption" and "Move to edge" callouts now use TensorReactions' own alert text and voice, sized so they fit on screen.
  - "Go opposite of Titan" shows a second earlier, and "Dodge 2x + landslides" now appears when Weight of the Land starts casting.
  - Titan Landslide safe areas (671, 699, 727) now only cut out the Landslides actually being cast, so your real safe spot stays green, and the deadly arena edge is no longer shown as safe.
  - Eruption baits: a yellow 8y ring follows each predicted baiter (the players farthest from Ifrit without Searing Wind) before the first Eruption, then stays on the actual baiters, so they can place the drops ahead of time.
  - Green safe areas (every AoE cut out) now also show during the Titan Landslides at 671, 699 and 727 (not the gaol Landslides at 644), and at 1406-1410.
  - At 1111 and 1223 a green stack circle follows the Flaming Crush marker until the stack hits.
  - New "Move out of Afterburn" call at 1128, and the 1208 green marker now also calls "Hide behind tanks".
  - Aetheric Boom is added to the Moogle Telegraphs blacklist. (03-12-2026)

- LPDU draws: Ultimate Predation now shows the safe area as a green arena with every dash and AoE cut out, first for the first set of dashes, then for the second. From 1072 to 1080 the same kind of safe area shows during the middle rocks, Radiant Plumes and Landslides, from 1125 to 1130 during the Crimson Cyclones and Landslides, and from 1215 to 1230 during the Feather Rains, Great Whirlwinds, Aetherochemical Lasers and Landslides. R1 and R2 now get a "Dodge left, away from orb" call when the first Ultima orb appears. The "OT takes Homing: stay away" call is removed; the OT still gets the invuln call. (03-12-2026)

- LPDU draws: the Garuda "Wait for Feather Rain" call now comes 0.5 seconds later, and the first Titan "Go opposite of Titan" call 0.5 seconds earlier. The Titan "Dodge 2x + landslides" call now comes the moment Weight of the Land starts casting. (03-12-2026)

- LPDU draws: the Ifrit Eruption bait route for R1/R2 now places your first two Eruptions on your first nail and the last two on your front nail (relative), and the last arrow back to the group works again. The Ifrit "Stack" call now comes when the Flaming Crush stack marker appears. (03-12-2026)

- LPDU draws: the Garuda call for the caster to take the west tether now comes 3 seconds earlier, and the "Move to 3 (SE)" call 3 seconds earlier. The second Friction "Move outside" call also comes 0.3 seconds earlier. (03-12-2026)

- LPDU draws: the Ifrit Eruption bait route preview has been rewritten (same circle and arrows) and now appears 3.5 seconds earlier. (03-12-2026)

- LPDU draws: the first Garuda Friction now has a "Wait" call for everyone except M1, M2 and OT, as soon as Garuda starts casting it. (03-12-2026)

- LPDU draws: during Ultima's Suppression gaols, the jailed player now gets an arrow and circle to waymark 3, starting when Titan throws the rock. (02-12-2026)

- LPDU draws: the 1-3 signs are now cleared 9 seconds after the last Granite Gaol is gone (was 4), for both the Titan and the Suppression gaols. (02-12-2026)

- LPDU draws: the debug log now also lists the profiles your timeline and general reaction profiles inherit, once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the debug log now also records which ACR you are using (for example TensorRequiem4 for ACR4), once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the Party Roster state is now written to the debug log once per pull, to help diagnose missing role guidance. (01-12-2026)

- LPDU draws: signs 1-3 are now cleared straight from each player (no chat commands), within about a second after the Granite Gaols and after a wipe, and only resent while a sign is still up. (01-12-2026)

- LPDU draws: the 1-3 signs are now cleared a few seconds after the Granite Gaols are gone, and after a wipe too. The three signs are now removed one at a time, so all of them clear. (30-11-2026)

- LPDU draws: Black Mage's Aetherial Manipulation for Wicked Wheel now fires earlier and interrupts a cast only while you are still inside the circle. (30-11-2026)

### UCOB

- LPDU draws: P2 Nael quotes and Fellruin Dynamo show danger and safe areas together. Fellruin spreads show party circles, Quickmarch Twisters mark confirmed drops, and unmarked Tenstrike players get a north arrow when waymark 4 is missing. (03-12-2026)
- LPDU draws: added countdowns to Nael's In/Out calls, the lightning spread debuff and the 124.6 Fireball stack, a Spread call before the 205 Meteor Streams, a P1-end Heavensfall knockback landing arrow, Twister circles for the 540 and 681 Twisting Dives, and a donut for the P3 Fellruin Lunar Dynamo. (03-12-2026)
- LPDU draws: "Liquid Hell, keep moving" now only plays for the player baiting the puddles, and "Dodge clockwise around boss" no longer shows twice. (03-12-2026)
- LPDU draws: Earth Shaker cones are drawn at 550 and in Tenstrike (green with a white line for yours, red for others), Tenstrike spreads now cover all 8 Meteor Streams, the Megaflare Dive line follows Bahamut's facing until he dives, and Twintania's last Grand Octet lane only shows once she starts her own dive. (03-12-2026)
- LPDU draws: Gigaflare is added to the Moogle Telegraphs blacklist. (03-12-2026)
- LPDU draws: every Twister now shows the bait circle under you and the red drop circles, like the first Twister already did. (03-12-2026)
- LPDU draws: Nael's quote callouts (In, Out, Spread) now play once instead of twice. (03-12-2026)
- LPDU draws: Twister's red circles now sit on the real twisters instead of where players stood a moment before they spawned. (03-12-2026)
- LPDU draws: all callouts now use TensorReactions' own alert text and voice instead of AnyoneCore, sized so long callouts fit on screen. (03-12-2026)
- LPDU draws: the debug log now also lists the profiles your timeline and general reaction profiles inherit, once per pull, next to the Party Roster state. (02-12-2026)

### TEA

- AutoSim: phase lengths (Living Liquid push, both P2 bosses dead, Alexander Prime push, Perfect Alexander kill) can now be changed in Ultimate Settings > TEA > AutoSim. Off by default, so the current timings stay unless you turn it on. (03-12-2026)

- LPDU draws: all callouts now use TensorReactions' own alert text and voice instead of AnyoneCore, sized so long callouts fit on screen. (03-12-2026)

- ACR3 Opti: while the True Heart is up during Inception, ACR3 turns CD and Burn off so cooldowns aren't wasted on the heart, then turns CD back on when Alexander Prime returns. Works on every ACR3 job. Reaper also holds Soul Gauge, Enshroud and Harvest Moon, Monk holds The Forbidden Chakra, Dragoon holds Geirskogul and all jumps, Ninja holds Ninki, Trick Attack, Bunshin and Phantom Kamaitachi, Machinist holds Hypercharge, Queen, Wildfire and Reassemble, and Dancer holds Saber Dance, Fan Dance, Technical Finish and Flourish, during the heart. (03-12-2026)

- LPDU draws: the debug log now also lists the profiles your timeline and general reaction profiles inherit, once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the debug log now also records which ACR you are using (for example TensorRequiem4 for ACR4), once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the Party Roster state is now written to the debug log once per pull, to help diagnose missing role guidance. (01-12-2026)

- AutoSim prepull: melee DPS use True North at 2s on the countdown, and Viper, Samurai (needs Kenki) and Reaper dash toward Living Liquid at 0.5s. (29-11-2026)

- Limit Cut now shows your full route from the first Hawk Blaster: a small green circle on your spot for each wave plus a dimmer one for the next, inner circle for active numbers and outer circle for inactive numbers (1256 start West/Northeast, 3478 start East/Southwest). It stops once your own bait has hit. It replaces the yellow stop preview and can be toggled in LPDU Settings. (23-11-2026)

- Fate Calibration β now shows the J Jump target circles 5 seconds before the jumps land, instead of 3. (23-11-2026)

- Perfect Alexander now draws the Ordained Capital Punishment shared tankbuster circle and the Ordained Punishment spread circle. (23-11-2026)

- Plasma Shield in the Brute Justice and Cruise Chaser phase shows its open front side and calls to hit it from the front (not shown to tanks). (23-11-2026)

### Sil'dihn

- Sil'dihn reactions that do not apply no longer wait in the queue, the final-trash cooldown reserve runs only when needed, and Prepull Helper is disabled only inside the criterion dungeon. (27-11-2026)

- Fixed the Gladiator and Zeless Gah add lookups, made three Silkie and AutoSim checks return a strict true/false, removed leftover settings-path code, and stopped the Silkie guide from scanning entities outside Sil'dihn. (22-11-2026)

### Dungeons

- dungeon lol: on map 1279, Moogle Telegraphs no longer draws Brushfire, Whirling Gaol, Paranormal Activity, Violet Bolt, Fulgurous Howl or Electrowave. (03-12-2026)

- highleveldungeons: added The Tam-Tara Deepcroft (Hard): hazard draws for the enemy ground attacks, AutoSim boss targeting and kill-time forecast for Liavinne, Spare Body and Avere Bravearm, a Moogle telegraph blacklist for Tantrum, and a Bard, Black Mage, Samurai and Reaper DoT blacklist for the short-lived adds. (02-12-2026)

- dungeon lol: the Meso Terminal Hellmaker DoT blacklist now also covers Samurai and Reaper. (29-11-2026)

- Added DoT blacklists for short-lived adds in ten older dungeons in levelling dungeons and highleveldungeons, for Bard, Black Mage, Samurai and Reaper. (29-11-2026)

- The Mimiclot, Prodigious Punutiy and Ruins Crawler DoT blacklists now cover Bard, Black Mage, Samurai and Reaper. (29-11-2026)

- Added Pharos Sirius (Hard), Halatali (Hard) and The Keeper of the Lake to highleveldungeons: attack draws, boss targeting, combat helper setup and AutoSim kill-time estimates per boss. (27-11-2026)

- levelling dungeons reactions for other duties no longer wait in the queue. (27-11-2026)

- levelling dungeons and highleveldungeons: duty setup and cooldown holds now run only when there is something to do, reducing console spam. (27-11-2026)

- In dungeon lol, the cooldown pooling, dying-add cast, Thunder and Radiant Finale holds now run only when a hold is needed or due for renewal, reducing console spam. (27-11-2026)

- dungeon lol and levelling dungeons: reactions for other maps or inactive states no longer wait in the queue. (27-11-2026)

- More highleveldungeons reactions, including the shared cooldown holds and the Lost City of Amdapor (Hard) draws, no longer wait in the queue when they do not apply. Without an AutoSim ACR, highleveldungeons AutoSim reactions now skip quietly instead of printing errors. (27-11-2026)

- In levelling dungeons, the saved dungeon settings now load once instead of re-running every second and filling the console. (27-11-2026)

### DSR

- AA AutoSim: new "P6 dragon HP switch cue" setting (off by default) for ranged and casters: when the other dragon is 2% or more ahead on HP and in range, a callout tells you to hit it. Change it in the pre-pull settings window or on the DSR AutoSim tab of Ultimate Settings. The settings window now also shows on Bard, Machinist and Dancer. (04-12-2026)
- AA AutoSim: in P5, when no Meteor Circle is targeted, you now target the closest one, and the next one when it dies. Turn it off with "Auto-target Meteor Circles" in the pre-pull settings window or on the DSR AutoSim tab of Ultimate Settings. (04-12-2026)
- LPDU draws: Moogle Telegraphs no longer draws King Thordan's Aetheric Burst. "Soak tower" in P3 is spoken once per tower. (04-12-2026)
- LPDU draws: P3 opens with "SPREAD SOUTH OF NIDHOGG" instead of "GROUP SOUTH", so you can see your limit cut number. The same P3 instruction no longer shows twice on screen. (04-12-2026)
- LPDU draws: P3 Dive from Grace has far fewer voice calls. You now only hear "soak tower", "bait line out", "stack north" (instead of "dodge lines"), "face east/west", and one "go in"/"go out" when Gnash/Lash switches. Other instructions still show as text. (04-12-2026)
- LPDU draws: in P3 Dive from Grace, the in/out call is now part of your dive instruction (for example "OUT - MOVE TO YOUR EAST DROP SPOT") instead of a separate callout. "FACE EAST" stays its own call. (04-12-2026)
- LPDU draws: in P3 Dive from Grace, if someone dies before their jump, your jump guidance and the Geirskogul bait/dodge calls no longer come one wave late. (04-12-2026)
- LPDU draws: in P3 Dive from Grace, your soak arrow now disappears as soon as that wave's towers are done, even if you missed your tower or its jumper died, instead of staying until it timed out. (04-12-2026)
- LPDU draws: in P2 Strength of the Ward, the arrow to your group's stack spot no longer disappears behind "WAIT FOR RING". It now points straight to the spot, since you can walk through the rings. (04-12-2026)
- LPDU draws: in P3 Dive from Grace, towers are now predicted from the direction each jumper is actually facing, so your arrow points at a misplaced tower as soon as the jump happens. Each tower also stays linked to the player who made it, so the right group is sent to it. (04-12-2026)
- LPDU draws: in P3 Dive from Grace, if a jumper puts your east/west tower on the wrong side, the arrow now sends the west soaker to the westernmost tower and the east soaker to the other, instead of disappearing. (04-12-2026)

- LPDU draws: the debug log now also lists the profiles your timeline and general reaction profiles inherit, once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the debug log now also records which ACR you are using (for example TensorRequiem4 for ACR4), once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the Party Roster state is now written to the debug log once per pull, to help diagnose missing role guidance. (01-12-2026)

- LPDU draws: Moogle now hides the Revenge of the Horde telegraph. (01-12-2026)

- LPDU draws: fixed the P5 Death of the Heavens conga lineup being skipped. The draws now stay active between Wrath of the Heavens and Death of the Heavens, and find the untargetable warrior used for the north reference. (30-11-2026)

- LPDU draws: P2 Strength keeps Move In guidance and uses your light party’s side, with a thicker ice partner line. P3 Gnash and Lash previews switch on the first hit. P5 Twister and knockback call once, third-ring guidance looks for a clear nearby path, and green meteor circles are removed. P6 removes the first breath status rings, shows both Mortal Vow participants and a holder-only countdown, and shows only your own Wroth Flames status circle. Moogle hides Ancient Quaga and Hot Wing. The final Wroth Flames orb cross previews appear up to two seconds later. Wroth Flames calls out whether to stack with your partner or spread and stay clear of stacks. Hallowed Plume previews rank living players and still show with an incomplete party. P5 adds an optional Wrath safe floor and post-knockback Heavensflame circles, and calls the third-ring move once. P6 reduces other players' breath cone fill, shows the initial Mortal Vow spread circles and countdown in the last five seconds, limits Mortal Vow pass circles to the last five seconds, improves the holder countdown, and marks all four Wroth Flames spread spots. Moogle hides Steep in Rage. (30-11-2026)

- LPDU draws: fixed the Sanctity of the Ward safe floor keeping finished charge paths marked as danger, made "Dave south puddle" apply to every Skyblind wave with the drop behind the waiting party at the north edge of the prison, and fixed newer options not being saved. P2 Strength's cone stack call now follows the side your group spread to, and the cone dodge spot stays visible when its arrow is blocked. P3 "Bait line out" and its draw no longer go missing after some tower soaks. Removed the P4 personal Mirage Dive countdown and its option: the dive targets can't be predicted, so it could count down for players who weren't next. P5 now calls "You are baiting puddles - keep moving" from the first Liquid Heaven that drops on you. P5 Death of the Heavens keeps the conga spots up and still reads the order when the party lines up just after Deathstorm, and only the later Doom Anchor call says "Doom Anchor". The knockback partner ring now clears when your chain breaks, and the P5 Thordan enrage callout and countdown are removed. The Akh Afah standing spot is a lighter green than the stack circle. The call after Akh Afah is now just "Middle". P6 draws its own Akh Morn stack circle (the Moogle one is hidden), and the Akh Morn puddle calls are no longer repeated on every hit. The light-blue Hallowed Plume preview is now always shown (option removed) and replaces the red Moogle one. P2 Strength now calls only one spread callout. The P3 jump standing spot disappears once you are on it and returns if you step off. P2 Strength "Wait for ring" is spoken once and shows where to hold. "Dave south puddle" now picks the north or the old south drop spot, whichever is farther from the puddles already down. P3 Soul Tether: a tank holding the tether now shows purple for non-tanks (green stays for tanks) and red still marks a wrong holder. P4 Mirage Dive target circles now clear after the fourth dive wave instead of staying on players still holding a red chain. P5 Death of the Heavens: the green warrior circle and "WARRIOR - FACE" label now clear once the Dooms go out, and the late "Check your conga spot - order unclear" call is removed. P6 Wyrmsbreath 1 no longer stacks two circles under you (your own fire/ice ring only shows when wrong), and the fixed WB1 triangle spot stays visible instead of vanishing when a cone covers it. The P2 Strength tether-holder ring is a darker blue. The line to your ice partner is slightly thicker. P3 "Dodge lines" is now also called after you bait the last line wave from an Enumeration tower. P4 marks your chain-swap partner with a purple circle so it no longer matches your hold-spot circle, and the Mirage Dive target circles also clear on the dive schedule when a hit is missed. (30-11-2026)

- LPDU draws: added a P1 Shining Blade green safe area (subtractive) in the P1 menu: the arena is shaded green with unexploded Bright Flares cut out. It and "Blue jump: nearest available spot arrow" are now on by default for new settings; an option you already have saved keeps its value. P1 now circles the Aetherial Tears (the clouds on the arena edge), and the green safe area covers the full square arena and leaves the tears out. (30-11-2026)

- LPDU draws: added an optional alternate Pure of Heart puddle spot for P1 and the rewind. P2 Strength gives north and south group stack and cone-dodge guidance, with a darker blue tether-holder ring. P3 Dodge Lines only calls for confirmed baiters and clears on the line hits. P4 gold-pair waiting uses the blue-orb staging spot. P5 cone bait no longer shows a green destination circle, and the Doom Anchor bait call plays once. P6 hides the Moogle Swirling Blizzard donut and offers an optional light-blue Hallowed Plume preview. (30-11-2026)

- AutoSim prepull: melee DPS target King Thordan at 3s when they are there, use True North at 2s, and Viper, Samurai (needs Kenki) and Reaper dash at 0.5s. (29-11-2026)

### TOP

- AutoSim: phase lengths (Omega push, Omega-M and Omega-F deaths, P3 push, Alpha Omega kill) can now be changed in Ultimate Settings > TOP > AutoSim. Off by default, so the current timings stay unless you turn it on. (03-12-2026)
- LPDU draws: all callouts now use TensorReactions' own alert text and voice instead of AnyoneCore, sized so long callouts fit on screen. (03-12-2026)
- LPDU draws: the debug log now also lists the profiles your timeline and general reaction profiles inherit, once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the debug log now also records which ACR you are using (for example TensorRequiem4 for ACR4), once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the Party Roster state is now written to the debug log once per pull, to help diagnose missing role guidance. (01-12-2026)

- TOP LPDU fixes the Monitor lineup to put healers first, labels Pantokrator puddles in debug mode, removes the south transition circle, and adds Hello, World to the Moogle blacklist. (01-12-2026)

- TOP LPDU adds a Party Synergy destination label toggle, shorter Hello World destination instructions and callouts, and an optional subtractive safe floor for P6 exasquares. (01-12-2026)

- TOP LPDU Intermission guidance starts two seconds earlier, shows MT and OT, and identifies its circles and arrow when Label our draws is enabled. The monitor conga shows labels and circles for all eight roles. (01-12-2026)

- TOP LPDU Draws shows the P3 south lineup spot without an arrow and hides the duplicate Moogle telegraph for Critical Error. (01-12-2026)

- LPDU draws: Omega's Firewall is now added to the Moogle Telegraphs blacklist. (01-12-2026)

- LPDU P1 Pantokrator: reduced flickering of the movement arrow. If a missile route can't be recalculated, the arrow now stays and moves to the closest safe spot on your party's side instead of disappearing. It also stays marked while you stand on a spread spot and no longer blinks on the edge of it. (30-11-2026)

- AutoSim prepull: melee DPS use True North at 2s on the countdown, and Viper, Samurai (needs Kenki) and Reaper dash toward Omega at 0.5s. (29-11-2026)

### FRU

- LPDU draws: the debug log now also lists the profiles your timeline and general reaction profiles inherit, once per pull, next to the Party Roster state. (02-12-2026)

- AutoSim: Bard now turns both AOE and Smart AOE back on when P3 starts, and a failsafe turns them on again after the intermission if either is still off. (02-12-2026)

- LPDU draws: the debug log now also records which ACR you are using (for example TensorRequiem4 for ACR4), once per pull, next to the Party Roster state. (02-12-2026)

- LPDU draws: the Party Roster state is now written to the debug log once per pull, to help diagnose missing role guidance. (01-12-2026)

- LPDU P5: the subtractive exaflare safe area is a brighter green with an outline and is no longer washed out by spell effects. The doubled "dark first / light first" callout during Paradise Regained is gone; the draws are unchanged. (01-12-2026)

- LPDU Darklit Dragonsong: the Spirit Taker spread now shows a single callout instead of two; the spot draw is unchanged. (01-12-2026)

- LPDU Diamond Dust, Axe Kick (out): the move-in countdown for cone baiters now ends as soon as Axe Kick resolves, about a second earlier, and "Swap in" is called then instead of after the cone. The old timing left players standing in the first icicles too long. Marked players now get the center arrow only after their puddle drops, and their puddle countdown ends slightly later in the in pattern to match the drop. The center arrow for the others appears right after the kick. (30-11-2026)

- LPDU: new optional "Warn about roster role mismatches" setting under General in the FRU settings (off by default). It lists any job sitting in another role's roster slot before the pull and calls it out at the P3 Apocalypse water swap, because a wrong roster order makes the swap draws wrong. (30-11-2026)

- AutoSim: Bard now turns Smart AOE off for the intermission and back on when P3 starts. (29-11-2026)

- AutoSim: the "FRU AutoSim" kill time window now hides 15 seconds into the pull, like the other FRU settings windows. (27-11-2026)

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

- Gorai uses both Malformed Prayer debuff numbers to call the correct tower color or tether for each wave. An active assigned tower takes priority. (30-11-2026)

- Shishio: players now use Sprint when Rokujo Revel (the numbered cloud waves) starts, if Sprint is ready. The Rokujo Revel arrow keeps at least 1 yalm clear of each cloud blast instead of stopping right on its edge. Gorai: Brazen Ballad and the exaflares now show a green safe floor with every hit cut out, exaflares show the next two hits as well as the current one, the bait cone callout plays once instead of once per cone, and Malformed Prayer calls your role each wave: your tower when it is your number's turn, and "Take a tether" in wave 1 for number 2 and afterwards for the two players who just soaked. Humble Hammer marks the orb that gets shrunk with a green circle, so you can see which side is safe. Worldly Pursuit (limit cut) now shows the next jump's cross, and its personal limit-cut number callout and guidance work again. Pair stack and spread countdowns now follow the player instead of staying where they started. (30-11-2026)

- Kotengu Backward, Leftward and Rightward Blows cones now turn with the Kotengu instead of pointing where it faced when the cast started. (29-11-2026)

- Shishio: Rokujo Revel shows the current cloud wave in red and the next two lighter, with a green area that stays clear of the first two waves, and the arrow now points there. Noble Pursuit shows the whole charge sequence, numbered, with a green area safe for all of it. Cloud to Cloud uses a green safe area in place of the beam overlays. Ghost circles now stay solid and follow the ghosts. Your own spread circle is hidden while other players' circles and your countdown stay. The extra outer cloud timers are removed, and Moogle telegraphs that these draws replace are hidden. (29-11-2026)

- Mount Rokkon cleanup reactions no longer wait in the queue when there is nothing to clean up. (27-11-2026)

- Shishio now highlights gaps between Cloud to Cloud beams with a green floor overlay in place of its red beam overlays. (22-11-2026)

- Added trash draws: Fuko Twister stack ring, Penghou Tornado circle, Kotengu Blade of the Tengu cones and the Raiko Barreling Smash charge line. (22-11-2026)

- Added Gorai draws for the Humble Hammer orb blasts and Flintlock line, the Torching Torment circle, and the Impure and Pointed Purgation bait cones. (22-11-2026)

### Variant dungeons

- Published the Variant general profile under Field duties for Aloalo Island and the Sil'dihn Subterrane (variant difficulty): cast hazard draws, boss targeting and helper setup, plus boss AutoSim estimates for Quaqua, Ketuduke and Lala. (30-11-2026)

### Alliance raids

- San d'Oria: The Second Walk: red draws for Ultima and Omega (Tractor Beam, Citadel Buster, Ion Efflux, Surface Missile), Kam'lanaut (Sublime elements, Great Wheel, Elemental Resonance) and Ealdnarche (Cronos Sling, Warp lines, tiles, Duplicate crosses that follow the Visions of Paradise tile swap, plus a green safe area). Those attacks, Impact Roar, Shockwave, Enspirited Swordplay and Excelsior are on the Moogle Telegraphs blacklist. Gaea Stream previews no longer flicker, and the Ealdnarche AutoSim stun timing is corrected. (02-12-2026)

- Rabanastre, Hashmal: AutoSim now knows when Black Mage and Samurai have to move (Jagged Edge puddles, Hammerfall, Falling Rock, Landwaster and the tower lanes), and Falling Rock spread circles follow each player until they drop. (01-12-2026)

- Added the Royal City of Rabanastre. Mateus: red AOE, spread and Snowpierce charge draws, an approximate Ball of Ice spiral preview, green soak and air-bubble circles, callouts, countdown boss targeting and AutoSim. Hashmal: early red lanes where the Control Towers will fall, Hammerfall circles, attack draws, AutoSim, and Quake IV added to the Moogle Telegraphs blacklist. Ice Azer, Flume Toad, Blizzard III, Archaeodemons, Shades and Shards of Emptiness are on a DoT blacklist for Bard, Black Mage, Samurai and Reaper, and Jeuno's Darter blacklist now covers Reaper too. Rofocale: draws for its charges, cleaves, lines, circles, binding traps and Trample, green Dark Geas soak circles, charge and Trample callouts, and AutoSim. Argath: AOE draws and Judgment Blade squares, automatic handling of Divine Commandment (keeps you still, jumps, or faces you the right way for Mask of Truth and Mask of Lies, with callouts), and AutoSim. (30-11-2026)

- Reaper added to the short-lived target DoT blacklists in Orbonne Monastery and the Copied Factory, and new blacklists for Jeuno's Vanguard's Slime and the Copied Factory's Marx L for Bard, Black Mage, Samurai and Reaper. (29-11-2026)

- Orbonne Monastery, Ultima: red Time Eruption clocks with green safe squares, early Towerfall lanes, a Hammerfall circle, circles that follow the water tornadoes and the binding traps, Eastward/Westward March lanes with a green safe area (Grand Cross now shifts with the March too), Ruination added to the BRD and SAM DoT blacklist, and a shorter Acceleration Bomb callout. (29-11-2026)

- In Orbonne Monastery, Ultima now shows where Holy IV spreads land and previews Grand Cross in red with green safe areas. (29-11-2026)

- In Orbonne Monastery, Agrias now has Judgment Blade shield timing, tracking Cleansing Flame circles, Divine Ruination bait beams, and an optional Heavenly Sword assist for Halidoms and Emblazoned Shields. Emblazoned Shields are on the BRD, BLM and SAM DoT blacklists. The Thunder God now calls Duskblade tower soaks, shows green safe areas for Holy Sword and add-phase Hallowed Bolt, marks locked Shadowblade drops, and has an optional Divine Ruination preview. Holy Sword hazard circles are darker. (29-11-2026)

- Added Mustadio Unseen lockface for Last Testament. Ballistic Impact circles now follow their targets until the missiles land. (29-11-2026)

- Jeuno: new Burning Moat and Burning Keep draws, solid red from cast start for all Burning attacks, Implosion and Giga Slash, a green safe area during Giga Slash with a yellow next-safespot marker, automatic Ark Shield targeting, and an optional Black Mage dash out of Guillotine (off by default). (27-11-2026)

- Big Jeuno update: new Ark Angels and Shadow Lord draws (including Rampage, Havoc Spiral, knockback landing lines, Giga Slash order, Implosion and Umbra Smash waves) that replace some Moogle telegraphs, a run-away callout when a clone chases you, green safe areas for Offensive Posture, an earlier Brittle Impact ring, a Samurai DoT blacklist for Darters, and an optional Black Mage dash out of Spike Flail (off by default, new Jeuno settings window). (27-11-2026)

### Trials
- The Unmaking and The Crown of the Immaculate: updated Moogle telegraph exclusions and AutoSim cutscene timing. Innocence gains Enthrall Lock Face and a Forgiven Venery DoT blacklist. (02-12-2026)
- Added Castrum Fluminis (Tsukuyomi, normal mode): fan, blade, moonlight, cone, line stack and stack draws, boss targeting, combat helper setup and an AutoSim forecast. (30-11-2026)
- The Icy Hands, Meteor and Comet Circle, Vapor Bubble, Scarlet Lady and Granite Gaol DoT blacklists now cover Bard, Black Mage, Samurai and Reaper, and The Navel (Hard) adds Bomb Boulders. (29-11-2026)
- Added The Navel (Hard): Landslide, Weight of the Land and Bomb Boulder draws, Geocrush, Titan's Heart and Granite Gaol callouts, boss targeting, combat helper setup, an AutoSim forecast and a Granite Gaol DoT blacklist for Bard, Black Mage and Samurai. (29-11-2026)
- Added Thornmarch (Hard): moogle circle and cone attack draws, the Mog Stone stack circle and callout, combat helper setup and an AutoSim kill-time estimate. (27-11-2026)
- Added an auto lockface for the arrow sequence in Hells' Kier: while you stand on a spot, your character faces the direction its floor arrow shows until the orb arrives. (27-11-2026)
- Zelenia reactions no longer queue in other duties. (27-11-2026)
- Added Hells' Kier: Suzaku attack draws, spread circles and tower markers, knockback, tankbuster and tether callouts, automatic Arm's Length or Surecast for Ruthless Refrain, boss targeting, an AutoSim forecast and a Scarlet Lady DoT blacklist for Bard, Black Mage and Samurai. (27-11-2026)
- The Bowl of Embers, Bismarck and Seat of Sacrifice AutoSim forecasts no longer keep running after joining a fight late. (27-11-2026)
- Many trial reactions for other maps or inactive states no longer wait in the queue. Without an AutoSim ACR, AutoSim reactions now skip quietly instead of printing errors. (27-11-2026)

### Normal raids
- Wicked Thunder (M4N): the blast reset reactions no longer queue in other duties such as FRU; they now run only while an M4N blast is being tracked. (02-12-2026)
- Added Eden's Verse: Refulgence (E8N) updates: Moogle telegraphs hidden for Absolute Zero and Diamond Frost, automatic turning away from Shining Armor's gaze, Holy meteor draws, automatic Arm's Length or Surecast for Heavenly Strike, automatic targeting of the Earthen, Aqueous and Electric Aethers (and back to Shiva afterwards), stun phases for the add-phase transition and the ending cutscene in the AutoSim forecast, and an Aether DoT blacklist for BRD, BLM, SAM and RPR. (02-12-2026)
- Red Hot & Deep Blue (M10N): the boss is now auto-targeted at the start (Red Hot) and re-targeted whenever a boss comes back after jumping away, Moogle telegraphs are hidden for Diver's Dare and Firesnaking, and Arm's Length or Surecast is used automatically for the Sick Swell knockback. The profile folders are also grouped by expansion in release order. (02-12-2026)
- Wicked Thunder: hide the Wrath of Zeus AoE, highlight safe floor for each Threefold and Fourfold Blast hit, and preview Stampeding Thunder earlier. (02-12-2026)
- Added Abyssos: The Eighth Circle (P8N): Moogle telegraphs hidden for Genesis of Flame, Gorgoneion and Ektothermos, automatic turning away from the Gorgons' petrifying gaze, a "kill the gorgons" alert, attack draws (Scorching Fang, Sun's Pinion, Torch Flame, Chthonic Vent, Gorgospit), automatic Surecast or Arm's Length for the Blazing Footfalls knockbacks, boss targeting, helper setup, an AutoSim kill-time estimate and a Gorgon DoT blacklist for BRD, BLM, SAM and RPR. (02-12-2026)
- Added Alexander - The Fist of the Father: Photon Spaser line and Resin Bomb circle draws, boss targeting, helper setup and an AutoSim kill-time estimate. (30-11-2026)
- Added Alexander - The Burden of the Son: automatic Arm's Length for Brute Justice's Transform knockback (physical jobs), hazard draws, boss targeting, helper setup, an AutoSim estimate and a Steam Regulator DoT blacklist for BRD, BLM, SAM and RPR. (30-11-2026)
- Reaper added to the A5N Smartbomb and M9N Fatal Flail DoT blacklists. (29-11-2026)
- Eden's Verse: Refulgence: added Axe Kick, Scythe Kick, Driving Frost and Biting Frost (including reflected) draws, now disables Prepull Helper, and updated the AutoSim estimate for the last phase. (29-11-2026)
- Added Alexander - The Fist of the Son: bird and monkey pool labels, a guide to the purple pool before Gobswing, and a Smartbomb DoT blacklist for BRD, BLM and SAM. (27-11-2026)

