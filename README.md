Hi please add https://github.com/Jacob5800/UltimateDraws this to your AnyoneCore third party sources.

The draws in here are mostly centered around LPDU strats in the Europe region but may work for other regions, feel free to make your own edits.

Currently supported:

UWU: LPDU  

UCOB: LPDU 

FRU: LPDU

TOP: LPDU 

TEA: [AA AutoSim](TimelineReactions/TEA/%5BAA%5D%20Autosim%20-%20TEA.lua) 

P12S: [AA AutoSim](TimelineReactions/P12S/%5BAA%5D%20Autosim%20-%20P12S.lua) 

P8S: [AA AutoSim](TimelineReactions/P8S/%5BAA%5D%20Autosim%20-%20P8S.lua) 

## Changelog

### Deep Dungeons

- Added boss draws and callouts for Palace of the Dead floors 10–40 and Pilgrim's Traverse floors 10–90. (01-12-2026)

### General profiles

- New "Fight Timer" general profile, inherited by the Trials, Normal raids, Alliance raid, dungeon and Ultimate Settings profiles: echoes the clear time, wipe time and your best time per duty in chat (also written to the fight log). In UCOB, UWU, TEA, DSR, TOP, FRU and DMU it also shows phase splits and your best time for each phase. Put "Fight Timer.lua" in your GeneralReactions folder next to the other profiles. The Sil'dihn, Mount Rokkon, Quantum 40 and Criterion-merchant profiles now inherit it too. So do the Variant, Advanced Variant and Delubrum Reginae profiles. If your profile inherits more than one of these, the timer still reports each pull and phase once. Trials, Normal raids and the dungeon profiles no longer inherit it; to use it there, add Fight Timer to that profile's inheritance yourself. The same now goes for the Alliance raid, Ultimate Settings and Variant profiles. (08-12-2026)

- New "Ultimate Settings" general profile: opens one window, outside combat, to change the UWU, UCOB, TEA, DSR, TOP and FRU (LPDU draws, AutoSim) settings in town. Changes are saved and used on your next pull. (03-12-2026)

- On ACRs without AutoSim, the AutoSim settings windows, AutoSim-folder DoT blacklists and potion toggles, and the shared dungeon cooldown pooling in the dungeon profile are now inactive too. (30-11-2026)

- Alliance raid, dungeon, Normal raids, Trials, Delubrum Reginae, Sil'dihn and Quantum 40 profiles: AutoSim setup, boss targeting and forecasts now run only on AutoSim ACRs and wait for AutoSim to finish loading. Draws and mitigations keep working on any ACR, and the Alliance raid Heavy Artillery tower timers no longer need an AutoSim ACR. (30-11-2026)

### Advanced Variant

- Published a new Advanced Variant general profile under Field duties for The Merchant's Tale (Advanced): draws and guidance for all three bosses, including a forced-march end point that turns you to a safe spot, Tidal Wave knockback immunity, safe sides for the Lone Swordmaster's debuffs, tether callouts, AutoSim setup, and Addle, Feint or Troubadour on raidwides. (01-12-2026)

### Criterion-merchant

- Pari of Plenty: Wheel of Fireflight now draws a green safe area over the arena that shrinks as the Wheel of Fableflight lines, the half-circle cones that follow and the Scattered Kindling spread circles appear, and clears once they have hit. (10-12-2026)
- Lone Swordmaster: on the last Malefic Quartering 3 hit, a player holding a Malefic Portent tether is now guided to the corner of their safe quadrant instead of the spot near the middle. Moogle Telegraphs no longer doubles the Plummet circles. Malefic Portent no longer tells you to take a tether while you have the Unyielding Will lines on you. Circle AoEs (such as the ones around Into the Center) now use your Moogle Telegraphs colours instead of flat red. Malefic Quartering 2: the arrow still goes to the closest safe spot, and any other side with a safe spot (for example both north and south) now gets a ring too. Last Malefic Quartering 3 hit: the spot now follows your tether direction (as in the Splatoon solver) and the callout says which way to go, instead of sending tether holders to the corner. Malefic Quartering 4: instead of "Go to D (middle)", each role is sent to its spot around the middle (tank north-west, healer north-east, melee south-west, ranged south-east). Moogle Telegraphs no longer draws the other Will of the Underworld cast, Mortal Fate, Heat Burst or Sun Circlet. Pari of Plenty: when Fireflight ends in spreads, the other players now get a small spread circle until it hits. Wheel of Fableflight: the rotating half-circles now point the right way, so the safe corner is no longer drawn red. Witch Hunt: the callout now only tells you your own bait (far: healer then ranged; close: tank then melee) or to stay just outside. Impassioned Sparks: each Burning Pillar bait spot is shown one at a time and stays fixed once chosen; after the last one you are sent to the middle and then to your corner for the chains. Moogle Telegraphs no longer draws Pari's Curse, Spurning Flames or Scouring Scorn. Doubling: the first set of tether cleaves now points the right way. Charmed Flight: Four Nights (late in the fight): the side cleaves now show at the right time and on the right side. Moogle Telegraphs no longer draws Burning Gleam. Pari's Curse: spread (red) and stack (green) circles are drawn on the cursed players until Fire Powder, and you get a callout for your own curse. Darya, Aqua Spear: the tile draws now line up with the game's tiles instead of sitting half a tile north. Echoed Serenade: the green safe floor now leaves out the water tiles. Malefic Quartering 2: the safe spots now sit in the middle of each safe area instead of at its edge. (05-12-2026)
- Lone Swordmaster: Maw of the Wolf colours were swapped; the half that gets hit is now red and the safe half green. (05-12-2026)
- Lone Swordmaster: the Malefic Quartering 2 safe-spot arrow now points to a spot with clear room from the lines and bars instead of right on their edge. (05-12-2026)
- Lone Swordmaster: Near/Far from Heaven pre-draws the circle and donut on the marked players as soon as the cast starts (first hit red, second faint until it is next); Echoing Hush pre-draws the Echoing Orbit donut that follows; Moogle Telegraphs no longer doubles Echoing Hush, Echoing Orbit and Waiting Wounds. (05-12-2026)
- Pari of Plenty: Fireflight calls whether it ends in a spread or a stack, Kindled Flame shows the two stacks on the tank and healer, and Four Long Nights marks who takes the spread and who takes the stack (close/far). (05-12-2026)
- Lone Swordmaster: Lash of Light shows only the pair that hits next in red, then the first pair's quadrants green once they have hit; Malefic Quartering 2 points you to the closest spot that is safe for your own debuff instead of a fixed exit. (05-12-2026)
- Darya: Ceaseless Current lines are orange, with the next line faintly ahead; each lane moves on when its own hit lands instead of on a fixed timer. (05-12-2026)
- Lone Swordmaster: Malefic Quartering 3 shows a green circle and arrow to your safe spot for each of the first three slash sets, based on your debuff; Maw of the Wolf draws both cleaves as soon as the cast starts; Moogle telegraphs for Lash of Light and Maw of the Wolf are suppressed. (04-12-2026)
- Lone Swordmaster: Malefic Portent tells players without a tether to take one and draws a line to the nearest holder; Waiting Wounds calls the last row to spawn, then the first row to step into, instead of a fixed marker; Near/Far from Heaven spots use the middle line of the arena, so any waymark layout works; Lash of Light side cleaves show the safe sides green as soon as the first pair is cast, then the second pair red once the first hits; Malefic Quartering 4 sends you to the middle when the rocks appear, calls your chain corner and tells you which Fallen Rock to hide behind for the wall lines; Malefic Quartering 2 circles the open exits next to your own bar and points the arrow at the closest one; Malefic Quartering 3 also marks the safe spot for the last set during the Portent tethers; Maw of the Wolf shows the second half green until the first hit, then red; the wrong "Bait at 1" callout is removed; the star dodge callout after Silent Eight waits until the puddles drop; Moogle telegraphs for Will of the Underworld and Unyielding Will are suppressed. (04-12-2026)
- Darya: Echoed Serenade waves show early, one wave at a time, with a green spot and arrow in your own quadrant; Surging Current shows the second wave green until the first hits; one Ceaseless Current line ahead; Aqua Spear spots; delayed Sunken Treasure draws; corrected second Alluring Order corners; more Moogle telegraphs suppressed; all draws use the Moogle layer and no longer flicker. (04-12-2026)
- Suppressed Moogle telegraphs for Piercing Plunge during the Darya encounter. (04-12-2026)
- Added configurable party roles, Darya familiar and spear tile guidance, Swordmaster assignment and rock-bait previews, and Pari carpet, tether and Doubling tower guidance. (04-12-2026)
- Published a new Criterion-merchant general profile under Field duties for Another Merchant's Tale (Criterion): draws and guidance for all three bosses, forced marches that turn you to your pair's corner or donut, Swordmaster debuff-aware cones and safe sides, tether and stack/spread circles, puddles, a Fallen Rock DoT blacklist, AutoSim setup, and Addle, Feint or Troubadour on raidwides. (01-12-2026)

### Bozja

- Lost Spellforge is now cast automatically on you and on party members who are not healers or casters when your target has Magical Aversion. (10-12-2026)
- Castrum Lacus Litore: Dawon's Obey marks are now drawn in order, his Pentagust cones are drawn from the start of the cast, and the plume areas are drawn after the Flutter knockback. Pentagust and Flutter are hidden from Moogle Telegraphs. (10-12-2026)
- Lyon the Beast King: Winds' Peak is drawn only if you stand on Lyon's floor, so players at Dawon no longer see a circle that cannot hit them; it is hidden from Moogle Telegraphs. (10-12-2026)
- Castrum Lacus Litore: Adrammelech's Fire IV is now hidden from Moogle Telegraphs too. (10-12-2026)
- Castrum Lacus Litore: Brionac's False Thunder cone now matches the game's telegraph: it starts from the correct point beside Brionac, points the right way and has the full width. (10-12-2026)
- Castrum Lacus Litore: Brionac's orb shapes now come with a Go to the light orb / Stay out of the dark orbs callout when they appear. Dawon's Molting Plumage and Frigid Pulse are hidden from Moogle Telegraphs, and Frigid Pulse's donut is drawn from the start of its cast. (09-12-2026)
- Castrum Lacus Litore: Adrammelech's Holy IV, Aero IV and Water IV are hidden from Moogle Telegraphs, the Aero IV donut is drawn from the start of its cast, each element (water, fire, blizzard, aero, thunder) gets a callout, and Arcane Spheres are added to your ACR's DoT blacklist (restored when you leave). (09-12-2026)
- Castrum Lacus Litore: while Albeleo is invincible, targeting now switches to his adds and back to him when it ends (AutoSim plans that stretch as normal damage); Smart DoT is turned off for his fight and restored afterwards; one of his adds' Baleful Gaze now gets a Look away callout; the False Thunder cone is a little narrower. (09-12-2026)
- Castrum Lacus Litore: Adrammelech's Warped Light charges are drawn in order; Brionac's orb shapes follow BossMod (donut or circle 6s before the burst, at the spot it will burst, re-timed by Pole Shift); the False Thunder cone uses BossMod's width; boss targeting switches to Brionac's Magitek Core when it is up on your floor; False Thunder and Lightning Shower are hidden from Moogle Telegraphs; AutoSim gets caster-downtime windows for the movement mechanics and a kill time for all four bosses. (09-12-2026)
- Added The Battle of Castrum Lacus Litore: attack draws for the Gate (Helldivers, shown only on the floor you stand on), Brionac, Albeleo and Adrammelech, an AutoSim kill time for the Helldivers and Brionac, and for Adrammelech a stop on Fire IV (Pyretic) plus automatic Surecast or Arm's Length before the Water IV knockback. The Critical Engagement kill-time estimate no longer runs inside the raid. (09-12-2026)

### Zadnor

- Dalriada D1: the Anti-personnel Missile squares are drawn one wave at a time; Terminus Est only draws the lanes that will hit you and turns you so your weak side faces away; Painful Gust, Frigid Pulse, the next Stormcall orb and the South/North Wind safe strip plus your landing spot are drawn. Dalriada D3: a line shows where Burgeoning Dread's forced march takes you, and you are turned at the last second so the march misses the puddles; Ambient Pulsation circles show countdowns, and Black Mage/Viper dash to a safe party member when standing in the next wave. (10-12-2026)
- Legion Satellite corridor: the electric floor panels show how long they stay active and when they turn on next, and the High-powered Laser lanes are drawn about 23 seconds before they fire, with a countdown. Personal Spoils get a gold circle under them. Terminus Est, Sanctified Quake III, Frigid Pulse, Putrified Soul, Burgeoning Dread, Ambient Pulsation and Ghastly Aura are hidden from Moogle Telegraphs. (10-12-2026)
- Dalriada now has its own folder with a subfolder per boss, plus an AutoSim kill time per boss (scaled by the HP it has left) and automatic targeting of the nearest boss on your floor. (10-12-2026)
- Dalriada Diablo Armament: the four Ruinous Pseudomen dashes are drawn as soon as the cast starts, the Diabolic Gate arena edge is drawn, Advanced Death Ray and the Pillar of Shamash spread lines follow the marked players until they hit, the Pillar of Shamash line stack is drawn in green, and you stop moving and acting just before Acceleration Bomb goes off. (10-12-2026)
- Dalriada Saunion: Mobile Crossray and Mobile Halo are drawn where Saunion will land. Dalriada D1: Surecast or Arm's Length is now also used before the North and South Wind knockbacks. (10-12-2026)
- Lost Spellforge is now cast automatically on you and on party members who are not healers or casters when your target has Magical Aversion. Diabolic Gate, Aetheric Boom, Aetheric Explosion and Void Systems Overload are hidden from Moogle Telegraphs. (10-12-2026)
- New FATEs are now echoed in chat with a clickable map flag when they spawn. This can be turned off in the new Zadnor Settings window. (09-12-2026)
- With Diremite and Main: Hailfire lanes are now drawn from the boss to each marked player. The AutoSim kill time is now estimated automatically for Critical Engagement bosses from how fast their HP drops. (09-12-2026)
- Spread and stack circles that are aimed at a player (Roxxor, Aethertide, Controlled Burn, Magitek Blaster, Levinbolt and similar) now follow that player until the cast resolves, while circles aimed at a spot on the ground stay put. (09-12-2026)

- Missing attacks added from BossMod: donut attacks that were drawn as full circles or not at all (From Beyond the Grave Soul Purge, There Would Be Blood Plague of Locusts, Never Cry Wolf Storm Without, Worn to a Shadow Frigid Pulse, With Diremite and Main Earthbreaker rings, Here Comes the Cavalry Far Afield, and the Dalriada Frigid Pulse, Magitek Halo and Ultimate Pseudoterror), Purifying Light, the Magitek Crossray and Fire Brand crosses, spread circles on players in Saunion and Dawon, Chain Cannon in Feeling the Burn, and the moving Cloud to Ground exaflare lines in Looks to Die For. (09-12-2026)

### Delubrum Reginae

- Added an Aetherial Ward DoT blacklist for Bard, Black Mage, Samurai and Reaper. (29-11-2026)

- Published the Delubrum Reginae general profile under Field duties, for Delubrum Reginae normal mode only (not Savage): boss draws including subtractive safe areas for Seeker's Mercy Fourfold, Dahu's shockwaves, the Phantom's miasma and Pawn Off; Trinity Avowed weapon draws, in/out callouts and an arrow safe square; the Queen's guard crosses, movement squares, Judgment Blade and a knockback callout that names the bomb to aim for; plus AutoSim setup and Lost action helpers. It also hides the game and Moogle telegraphs that these draws replace. (29-11-2026)

### Eureka

- NM AutoSim (Pyros, Hydatos): with an AutoSim ACR, the NM's kill time is now estimated live from how fast its HP drops, so cooldowns are planned for the actual fight length. (08-12-2026)
- Frostmane and King Goldemar (Hydatos): added draws for the claw and tail cones, Heavy Tail Swing, Brutal Beast Charge, Dunur Strike and Hellclap, and hid Moogle's telegraphs for them. (06-12-2026)
- Daphne (Hydatos): added draws for Roiling Reach (cross), Upburst and Wallop (tentacles), and hid Moogle's telegraphs for them. (06-12-2026)
- Fixed a repeated forecast window error when the Spirit Dart L minimum target HP slider was visible. (06-12-2026)
- Chilling Glare (Hydatos): you automatically face away during the cast and get control back once it resolves. (05-12-2026)
- Provenance Watcher (Hydatos): Ice and Levin now draws its donut (safe within 11y of the boss). (05-12-2026)
- Provenance Watcher (Hydatos): added draws for The Scarlet Whisper, The Scarlet Price, Euhedral Swat, Pillar Pierce, Pillar Impact and Thunderstorm, and hid Moogle's telegraphs for them. (05-12-2026)
- Spirit Dart L (Pyros, Hydatos): a new toggle in the forecast window casts it on your target when the target doesn't already have Spirit Dart. Targets below a max-HP threshold (500k minimum, adjustable upward) are skipped. (05-12-2026)
- Demonic Flame: hid Moogle's telegraph. (05-12-2026)
- Flauros (Pyros): you automatically face away during Erratic Blaster and get control back once it resolves. (05-12-2026)

### UWU

- [AA] Autosim: updated for the new TensorReactions buff event. Gaol and Fetters stun handling now starts only when you gain Fetters, not again when it falls off. (08-12-2026)
- Draws LPDU: updated for the new TensorReactions buff event. Searing Wind circles, arrows and callouts now trigger only when the debuff is gained, not again when it falls off, and the circle lasts the full debuff. (08-12-2026)
- AA AutoSim: cancelling and restarting the countdown no longer leaves AutoSim without the UWU fight plan, which could stop all reactions when the Ifrit nails spawn. The Titan triple gaol cleanup no longer errors after a countdown cancel. (07-12-2026)
- LPDU draws: Moogle Telegraphs no longer draws Aerial Blast or Hellfire. The Searing Wind circle disappears as soon as the debuff ends early (end of Ifrit, start of Titan). The Landslide gap spot for jailed players is now purple. The Flaming Crush stack around 405 gets a green circle on the marked player. At 970 tanks get a reminder to move into position. (05-12-2026)
- LPDU draws: Wicked Wheel shows a red circle around Garuda while she casts it; every Searing Wind player gets a red circle, with a lighter fill when it's you. (04-12-2026)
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

- LPDU Draws: the phase 4 adds Nael quote now draws the In/Out danger shape on Nael (circle or donut, with the safe area) and the spread circles around every player. (10-12-2026)
- LPDU Draws: in Grand Octet the player without a marker is now sent to the middle once the last bait is placed, instead of keeping the rim arrow until the Twintania dive locks. (10-12-2026)
- LPDU Draws: the Tenstrike Earthshaker cones for you (green or red depending on whether the party stands in your cone) now show while Bahamut is untargetable. (10-12-2026)
- LPDU Draws: the Liquid Hell puddle outlines and the "Next puddle" marker now disappear when Twintania leaves at the end of phase 1. (10-12-2026)
- LPDU Draws: Tenstrike Hatch links are assigned by the shortest total walk, re-checked while players move into their links, and the link search retries if the links are not there yet. (10-12-2026)
- [AA] Autosim: updated for the new TensorReactions buff event. Down for the Count stuns and Phoenix Blessing handling now start only when you gain the status, not again when it falls off, and the stun lasts the real debuff length. (08-12-2026)
- LPDU Draws: updated for the new TensorReactions buff event. Hatch soak tracking (P1, Tenstrike and the adds phase) now counts a soak only when the debuff is gained, not again when it falls off. (08-12-2026)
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

- LPDU Draws: the Bard Warden's Paean cleanse for Throttle now works with TensorRequiem3 as well as TensorRequiem4, picking the one you have selected. (09-12-2026)
- LPDU Draws: updated for the new TensorReactions buff event. BJCC Compressed Water handoffs now follow the player who receives the debuff, so the previous holder losing it no longer counts as a handoff. (08-12-2026)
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

### P8S

- New AutoSim profile for the whole fight (both halves): targets Hephaistos at the start of each half, with melee True North and a gap closer before the pull. The AutoSim-only parts (target selection, helper disabling, True North and gap closer) only run on ACRs with AutoSim. New draws and callouts for everyone: your Into the Shadows cone preview, an automatic look-away from the two gorgon pairs, red circles that follow the tanks for Tyrant's Unholy Darkness, and Natural Alignment guidance with a stack/spread callout, a spread circle, an arrow to the middle for the stack, and callouts after each part resolves. Fire and Ice guidance uses fixed spots chosen with an EU/NA data centre toggle in the "[AA] Autosim P8S" window (NA: DPS west, alignment targets in the middle, tanks together east, all in the free lane between the End of Days clones). Tyrant's Flare calls "Stack together for puddle" and then "MOVE". Gorgon DoT blacklist for Bard, Black Mage, Samurai and Reaper, and Genesis of Flame, Aioniopyr and the other P8S telegraphs are on the Moogle Telegraphs blacklist. (07-12-2026)

### P12S

- The red unsafe areas of Trinity of Souls now use the same red as the Moogle Telegraphs. (07-12-2026)

- Paradeigma II tower holders now follow BossMod's spot selection, drawn on the number waymark positions, and tethered players get an arrow to the tower holder whose tower they soak before the towers drop. Alpha and Beta for Classical Concepts and Palladian Ray are now read from the Concept shape tether, and the phase 2 Ultima that was still showing its telegraph is on the Moogle Telegraphs blacklist. (07-12-2026)

- Black Mages use Aetherial Manipulation during the Gaiaochos cast to dash to a party member standing in the safe circle, and the Geocentrism arrow now also puts a small green circle on your spot. (07-12-2026)

- Paradeigma II tower holders now get an arrow to an intercardinal spot next to the tethered player of the opposite element (supports from North clockwise, DPS from North-West counter-clockwise), and tethered players get an arrow across the boss to stretch their tether. (07-12-2026)

- Palladian Grasp's unsafe and safe areas stay on until the hit lands. Your Alpha or Beta is remembered when you gain it, so the Classical Concepts and Palladian Ray arrows keep showing one green spot after the debuff is gone. "Ultima" is on the Moogle Telegraphs blacklist, and the P12S draws reset on a wipe. (07-12-2026)

- Trinity of Souls (phase 1) shows the pending cone in red with the rest of the arena as a green safe area, and calls "stay" or when to move. Paradeigma II now guides tower holders to the tethered player of the opposite colour (supports clockwise from North, DPS counter-clockwise from North-West) and tethered players across the boss to stretch their tether; the old drop-mark arrow is gone. Trinity of Souls is on the Moogle Telegraphs blacklist. (07-12-2026)

- AutoSim timings updated from five clears: phase 1 ends about 6 seconds earlier, the phase 2 kill is about 2 seconds shorter, and phase 2 buffs and movement windows follow the real phase start. "The Classical Concepts" is also on the Moogle Telegraphs blacklist. (07-12-2026)

- New AutoSim profile for phase 1 and 2: targets Athena and Pallas Athena at the start of each phase, with melee True North and a gap closer before the pull, and plans casters' movement before Missing Link and during The Classical Concepts in phase 2. New draws: an arrow to your spot for Geocentrism (phase 2, by role) and an arrow to your role's tower drop mark for Paradeigma II (phase 1; hidden while you hold a tether or after you dropped a tower). Palladian Grasp shows the cleaved half in red and the safe half in green, Classical Concepts draws an arrow to your safe spot, a countdown shows when the Missing Link buff lands after Summon Darkness, an arrow points supports and DPS to their safe side of Ultima Ray, Palladian Ray shows an arrow to your column spot with a MOVE callout once the cones lock in, and "On the Soul" is on the Moogle Telegraphs blacklist. (06-12-2026)

### Sil'dihn

- Updated for the new TensorReactions buff event. Silkie Forked Lightning spread circles and safe spreads, the Zeless Gah flame numbers and the Brand 5 bait tracking now react only when the debuff is gained, not again when it falls off, and use the real debuff length. (08-12-2026)
- Sil'dihn reactions that do not apply no longer wait in the queue, the final-trash cooldown reserve runs only when needed, and Prepull Helper is disabled only inside the criterion dungeon. (27-11-2026)

- Fixed the Gladiator and Zeless Gah add lookups, made three Silkie and AutoSim checks return a strict true/false, removed leftover settings-path code, and stopped the Silkie guide from scanning entities outside Sil'dihn. (22-11-2026)

### Dungeons

- highleveldungeons: added Hullbreaker Isle (Hard): enemy and boss attack draws, boss targeting, AutoSim timing for Ymir and the final fight, and trash targeting that skips the Firesand Kegs. (08-12-2026)
- levelling dungeons: in Ktisis Hyperboreia, Ladon Lord's second Pyric Breath is previewed as soon as the first one starts, and Moogle Telegraphs no longer draws Pyric Breath or Intimidation. (08-12-2026)
- levelling dungeons: in Ktisis Hyperboreia, Lyssa's Punishing Slice and landing spot are now drawn as soon as the boss leaves. (08-12-2026)
- highleveldungeons: added The Grand Cosmos: attack draws (including Lugus's cleaves and crosses, broom circles and green furniture while you have Mortal Flame), marker callouts, boss targeting, AutoSim boss timing, Arm's Length for Ireful Wind, and trash targeting. (08-12-2026)
- levelling dungeons: added Dohn Mheg. It draws Aenc Thon's Hydrofall and Laughing Leap, Griaule's Swinge, and the second Aenc Thon's Toad Choir, Corrosive Bile and Bile Bombardment. AutoSim targets each boss when its first attack starts and estimates its kill time. Bard, Black Mage, Samurai and Reaper no longer DoT Griaule's short-lived Painted Roots. (07-12-2026)
- highleveldungeons: added The Fractal Continuum. It draws the boss and trash attacks, including Phantom Ray's Double Sever and Atmospheric Compression, and the Minotaur's 11-tonze Swipe, 10-tonze Slash and 111-tonze Swing, which have no in-game telegraph. AutoSim targets Phantom Ray, the Minotaur and The Curator before the pull and estimates each boss's kill time. Bard, Black Mage, Samurai and Reaper no longer DoT The Curator's short-lived Clockwork Alarums. (07-12-2026)
- dungeon lol: added The Porta Decumana. Moogle Telegraphs no longer draws Hellfire, and casters and healers use Surecast against Titan's Landslide and Ifrit's Vulcan Burst knockbacks. AutoSim forecasts both fights, with downtime for the cutscenes and, for casters and healers, movement for the dodgeable ground attacks. (07-12-2026)
- highleveldungeons: added Brayflox's Longstop (Hard). It draws the boss attacks, including Illuminati Commander's bomb lines, Magitek Vangob's Drill Cannons and a 12y blast circle that follows each of Gobmachine G-VI's rolling bombs. AutoSim targets each boss and estimates its kill time, and it plans for Gobmachine's two untargetable bomb phases. Bard, Black Mage, Samurai and Reaper no longer DoT Illuminati Gliders during the Magitek Vangob fight, or Illuminati Snipers and the Gobmachine bombs. With AutoSim, you target the nearest bomb within 15y so your attacks push it away, and switch when another bomb comes closer. The no-target trash fallback never picks a bomb. (06-12-2026)
- levelling dungeons: fixed the last-pack cooldown hold and boss guides that read saved fight state, which stopped working after the first combat. In The Tower of Babil, the Barnabas magnet guide now shows where to stand with an arrow and a CLOSE or OUT label on you until the magnet resolves. (06-12-2026)
- levelling dungeons: in The Tower of Babil, the Erupting Pain circles now follow the targeted players until they go off. (06-12-2026)

### DSR

- LPDU draws: the P1 Pure of Heart Brightwing cones now follow the two tethered players smoothly instead of jumping a few times per second. The same goes for the P5 Wrath protean cones, the P6 breath cones and your P3 Dive from Grace facing preview ring. (09-12-2026)
- LPDU draws: updated for the new TensorReactions buff event. Personal debuff guidance (Spiral Pierce/jump orders, Skyblind, Wroth Flames, Doom, Vow, fire/ice) and the Dragonking sword read now react only when a status is gained, and use the real debuff length for their timers. (08-12-2026)
- LPDU draws: Sanctity of the Ward callouts reworked: SAFESPOT when the icons appear; once you reach your spot it calls CLOCKWISE or COUNTERCLOCKWISE, and that direction stays visible above you until the dodge is done. (06-12-2026)
- LPDU draws: during P2 Sanctity of the Ward, CLOCKWISE / COUNTERCLOCKWISE (then INTO CLEARED ORBS) now stays visible above your character, so you no longer depend on the TTS. The callout now just says CLOCKWISE or COUNTERCLOCKWISE, and says SAFESPOT - CW / CCW once you reach your spot. New traffic-light arrow (P2 settings, on by default): at your first safespot the arrow to the cleared orbs is red while you wait, orange about 1 second before you move, and green when you go. Toggle "Sanctity: direction text above you" in the P2 settings (on by default). (06-12-2026)
- LPDU draws: new P7 Exaflare green safe area (on by default, P7 settings). It cuts out the in/out and every exaflare wave, including the sideways spread, until that wave has hit. Thanks to Masado's DSR Draws. (06-12-2026)
- LPDU draws now checks when you will cross each P6 Wroth Flames lane and allows two seconds at your destination. In P2, "Dodge cones" is callout-only and the return cue says "Move north, behind the boss". In P3, LPDU handles Drachenlance cones without duplicate Moogle draws. (05-12-2026)
- New LPDU DSR mits profile with M1/M2 Feint assignments, primary and secondary plans for Addle and physical ranged mitigation, and early AM2 plus late AM3 coverage in the default primary ranged plan. (04-12-2026)
- LPDU draws: the P1 partner label follows your PlayStation partner continuously. The P2 Spiral Thrust safe-side ring stays visible across a blocked charge lane, and the arrow returns when the route clears. (04-12-2026)
- LPDU draws: the P5 Death conga arrow, green circle and label now follow your selected DSR role, including fake melee. Other positions stay white. (04-12-2026)
- AA AutoSim: new "P6 dragon HP switch cue" setting (off by default) for ranged and casters: when the other dragon is 2% or more ahead on HP and in range, a callout tells you to hit it. Change it in the pre-pull settings window or on the DSR AutoSim tab of Ultimate Settings. The settings window now also shows on Bard, Machinist and Dancer. (04-12-2026)
- AA AutoSim: in P5, when no Meteor Circle is targeted, you now target the closest one, and the next one when it dies. Turn it off with "Auto-target Meteor Circles" in the pre-pull settings window or on the DSR AutoSim tab of Ultimate Settings. (04-12-2026)
- LPDU draws: Moogle Telegraphs no longer draws King Thordan's Aetheric Burst. "Soak tower" in P3 is spoken once per tower. (04-12-2026)
- LPDU draws: P3 opens with "SPREAD SOUTH OF NIDHOGG" instead of "GROUP SOUTH", so you can see your limit cut number. The same P3 instruction no longer shows twice on screen. (04-12-2026)
- LPDU draws: P3 Dive from Grace has far fewer voice calls. You now only hear "soak tower", "bait line out", "stack north" (instead of "dodge lines"), "face east/west", and one "go in"/"go out" when Gnash/Lash switches. Other instructions still show as text. (04-12-2026)
- LPDU draws: in P3 Dive from Grace, the in/out call is now part of your dive instruction (for example "OUT - MOVE TO YOUR EAST DROP SPOT") instead of a separate callout. "FACE EAST" stays its own call. (04-12-2026)

### TOP

- LPDU draws: updated for the new TensorReactions buff event. Program Loop and Pantokrator numbers, Hello World roles and tether breaks, P2 glitch and P5 Delta/Sigma assignments now react only when a status is gained, not when it is refreshed or falls off. (08-12-2026)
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

- AA AutoSim: the default P1 kill time is now 151s from the pull (was about 155.6s). The P1 slider in the "FRU AutoSim" and Ultimate Settings windows now shows the time from the pull instead of from Fatebreaker's return; your saved value carries over. The default P4 HP lock is now 10s after the Crystallize Time return (was about 14.3s). Viper values the intermission raid buff window at 1.25 (was 1.2). (09-12-2026)
- LPDU strats: on-screen callouts now use the TensorCore alert text (same wording, timing and spoken callouts as before), matching the other ultimates. (08-12-2026)
- LPDU strats: updated for the new TensorReactions buff event. The Crystallize Time Rewind guidance now clears only when your Rewind position is recorded, not when that status later falls off. (08-12-2026)
- AA AutoSim: Viper values the intermission raid buff window at 1.2 (was 1.1). (04-12-2026)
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

- Updated for the new TensorReactions buff event. The healer Doom Esuna alert, Shackled Abilities capture and Stillness tracking now react only when the status is gained, so cleansing Doom no longer repeats the Esuna alert. (08-12-2026)
- Q40 reactions for other duties no longer wait in the queue. (27-11-2026)

- Cleaned up leftover settings-path code in the Q40 settings and setup reactions and made the Assist Enabled check return a strict true/false. (22-11-2026)

### Mount Rokkon

- Updated for the new TensorReactions buff event. Shishio Wail and the stack/spread debuff circles, plus Gorai's personal tower order, now react only when the debuff is gained, not again when it falls off, and the circles use the real debuff length. (08-12-2026)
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

- Windurst: The Third Walk: AutoSim now loads each boss's kill time and movement windows as soon as the boss appears, before the pull, like Jeuno and San d'Oria. (09-12-2026)

- San d'Oria, Eald'narche: Gaea Stream is now on the Moogle Telegraphs blacklist, so its lanes are no longer drawn twice. (09-12-2026)

- Jeuno and San d'Oria: AutoSim now loads each boss's kill time and movement windows as soon as the boss appears, so the fight is planned before the pull instead of waiting for a countdown or the first cast. (09-12-2026)

- Jeuno, Ark Angels: while you have a Hero assignment, Smart DoT is now turned off along with AoE, so you no longer DoT angels that aren't yours. Your setting comes back when the assignment ends. (09-12-2026)

- Jeuno: Sprinklers are now on the DoT blacklist for Bard, Black Mage, Samurai and Reaper. (09-12-2026)

- The World of Darkness: Angra Mainyu's frontal Stare beam is now drawn ahead of time, following the direction the boss faces. (08-12-2026)

- Windurst: The Third Walk: targets the boss at the pull and switches to the right adds (skipping shielded Gordius Systems, and following you between Shinryu's upper and lower floor with AoE off so it cannot cleave the other part), resyncs AutoSim when a boss returns, turns Duty Helper, Prepull Helper and Start Combat off, uses Surecast or Arm's Length before knockbacks, faces the right way for gazes, and stops or jumps for Shinryu's move icons. (08-12-2026)

- Updated for the new TensorReactions buff event. Ark Angels assignment targeting and colour markers, the Red Girl hacking colour reminder and the Eald'narche AutoSim stun sync now react only when the status is gained, so losing an assignment no longer redraws its 10-minute marker. (08-12-2026)

- Syrcus Tower: red cone in front of Amon for Coloratura. Bard, Black Mage, Samurai and Reaper no longer DoT Staff of Eldering, Doga's Clone, Unei's Clone, Clockwork Wright, Stonefall Circle, Experimental By-product #33/#66 or Kichiknebik. (06-12-2026)

- San d'Oria: The Second Walk: red draws for Ultima and Omega (Tractor Beam, Citadel Buster, Ion Efflux, Surface Missile), Kam'lanaut (Sublime elements, Great Wheel, Elemental Resonance) and Ealdnarche (Cronos Sling, Warp lines, tiles, Duplicate crosses that follow the Visions of Paradise tile swap, plus a green safe area). Those attacks, Impact Roar, Shockwave, Enspirited Swordplay and Excelsior are on the Moogle Telegraphs blacklist. Gaea Stream previews no longer flicker, and the Ealdnarche AutoSim stun timing is corrected. (02-12-2026)

### EX1 Valigarmanda

- Autosim (Valigarmanda) forecasts a 4:39.7 kill and adjusts when the boss returns after Beacons. It targets the boss and available Beacons, waiting for your current cast before switching. (06-12-2026)

### EX5 Necron

- [AA] Autosim Necro: on a countdown, melee use True North at 2 s and dash in on Necron at 0.5 s (Viper Slither, Samurai Gyoten, Reaper Hell's Ingress after facing the boss). (06-12-2026)

- New [AA] Autosim Necro profile for the Minstrel's Ballad: Necron's Embrace (timeline necron-ex): AutoSim forecast with an adjustable kill time (hard enrage about 658 s), downtime for the jail intermission, caster downtime for Cold Grip, End's Embrace and Grand Cross, party burst windows that skip the adds and jail and restart at P2 (adjustable strength), no DoTs on the hands for BRD, BLM, SAM and RPR, and automatic Necron targeting. Settings window out of combat. (06-12-2026)

### EX7 Doomtrain

- New [AA] Autosim Doomtrain profile for Hell on Rails (Extreme) (timeline doomtrain-ex): AutoSim forecast with an adjustable kill time (hard enrage about 655 s), downtime for the three boss departures, the Aether orb intermission until Doomtrain is back in reach, and the later P2 departures, melee downtime for the Electray car at 1:32, caster downtime for the P2 movement, and party burst windows that wait for Doomtrain to return after the orb (adjustable strength). It also targets Doomtrain automatically, and on a countdown melee use True North and dash in when still out of melee range (Viper, Samurai, Reaper). Settings window out of combat. (06-12-2026)

### EX8 Enuo

- HectorEU: Samurai and Viper dash in at the start, Viper mitigation for Meteorain, Deep Freeze, Lightless World and Almagest, cooldowns held at 230 and released at 490, and drift holds through both Vacuums. Each Empty Shadow tower shows a countdown until it resolves. ACR3 profiles that use DoTs (BRD, WHM, BLM, SCH, AST, SAM, RPR, SGE) no longer DoT the Shadow adds or the Beacon in the Dark. (08-12-2026)

### Trials
- Added The Voidcast Dais (Golbez): attack draws including Gale Spheres and soak towers, a healer line-stack callout, Arm's Length for Dragon's Descent, boss targeting, AutoSim timing with the mid-fight downtime, and Moogle telegraphs hidden for the arena-wide circles. (08-12-2026)
- Innocence: Forgiven Shame adds are now on the DoT blacklist too (BRD, BLM, SAM, RPR); they only live about 15-30 s. Reprobation Moogle telegraphs are hidden, and when Forgiven Venery tethers a Forgiven Shame (around 4:47 and 5:01) your target switches to that Shame. (06-12-2026)
- The Unmaking and The Crown of the Immaculate: updated Moogle telegraph exclusions and AutoSim cutscene timing. Innocence gains Enthrall Lock Face and a Forgiven Venery DoT blacklist. (02-12-2026)
- Added Castrum Fluminis (Tsukuyomi, normal mode): fan, blade, moonlight, cone, line stack and stack draws, boss targeting, combat helper setup and an AutoSim forecast. (30-11-2026)
- The Icy Hands, Meteor and Comet Circle, Vapor Bubble, Scarlet Lady and Granite Gaol DoT blacklists now cover Bard, Black Mage, Samurai and Reaper, and The Navel (Hard) adds Bomb Boulders. (29-11-2026)
- Added The Navel (Hard): Landslide, Weight of the Land and Bomb Boulder draws, Geocrush, Titan's Heart and Granite Gaol callouts, boss targeting, combat helper setup, an AutoSim forecast and a Granite Gaol DoT blacklist for Bard, Black Mage and Samurai. (29-11-2026)
- Added Thornmarch (Hard): moogle circle and cone attack draws, the Mog Stone stack circle and callout, combat helper setup and an AutoSim kill-time estimate. (27-11-2026)
- Added an auto lockface for the arrow sequence in Hells' Kier: while you stand on a spot, your character faces the direction its floor arrow shows until the orb arrives. (27-11-2026)
- Zelenia reactions no longer queue in other duties. (27-11-2026)
- Added Hells' Kier: Suzaku attack draws, spread circles and tower markers, knockback, tankbuster and tether callouts, automatic Arm's Length or Surecast for Ruthless Refrain, boss targeting, an AutoSim forecast and a Scarlet Lady DoT blacklist for Bard, Black Mage and Samurai. (27-11-2026)

### Normal raids
- Added Alphascape V2.0 (O10N, Midgardsormr): early previews of the Out, In and Cross spin results, Earth Shaker cones, Akh Morn stack, Thunderstorm, Horrid Roar, Dry Ice puddles with their growth, Exaflare lines and Akh Rhai circles, Cauterize and Scarlet Thread lanes, callouts for Earth Shaker, Dry Ice and Thin Ice, boss targeting before the pull and after the dragon phase, AutoSim timing with that downtime, and Moogle telegraphs hidden for the drawn attacks and raidwides. (09-12-2026)
- Added Asphodelos: The Second Circle (P2N, Hippokampos): Cataract, Dissociation, Eruption and Flood draws, a stack circle for Doubled Impact, callouts, Arm's Length for Shockwave, boss targeting, AutoSim timing, and Moogle telegraphs hidden for the arena-wide circles. (08-12-2026)
- Honey B. Lovely (M2N): the Call Me Honey AoE is now hidden in Moogle Telegraphs. (08-12-2026)
- Added Alexander - The Eyes of the Creator (A9N): Stockpile is hidden in Moogle Telegraphs, AutoSim forecasts Refurbisher 0 with caster downtime for Scrapline, and BLM, BRD and SAM skip DoTs on Panzer Doll Scrap and Gobtank Scrap. (07-12-2026)
- Added Alexander - The Arm of the Father (A3N): Protean Wave cone previews, Sluice ground puddle draws, and a Living Liquid AutoSim forecast. (07-12-2026)
- Added Alexander - The Breath of the Creator (A10N): AutoSim forecast, automatic switching to Gobpress R-VI and back to Lamebrix, and lane previews for Illuminati Hand Cannon and Steam Roller. (07-12-2026)
- Added Alexander - The Arm of the Son (A7N): Quickthinx AutoSim and encounter targeting, Sizzlebeam and Zoomdoom previews, and a Panzer Doll and Sturm Doll DoT blacklist for BLM, BRD, SAM and RPR. (07-12-2026)
- Anabaseios: The Ninth Circle (P9N): casters and healers now use Surecast automatically for the Archaic Rockbreaker and Beastly Roar knockbacks. (06-12-2026)
- Added Anabaseios: The Ninth Circle (P9N, Kokytos): Swinging Kick cone draws after the Combinations, Comet Impact and Touchdown circles, a green hiding spot behind the comet that survives Ecliptic Meteor, Charybdis puddle draws, a stretch-tether callout for Gluttonous Rampage, Moogle telegraphs hidden for those big circles and Beastly Roar, plus boss targeting and an AutoSim forecast. (06-12-2026)
- Wicked Thunder (M4N): the blast reset reactions no longer queue in other duties such as FRU; they now run only while an M4N blast is being tracked. (02-12-2026)
