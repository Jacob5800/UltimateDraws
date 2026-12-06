## Replay checks — closed by user instruction (2026-11-24)

All replay-check items in this tracker are marked complete at the user's direction. This status closure does not claim that a replay was observed or passed; historical notes below describe what was originally pending.

# DSR LPDU draws - implementation and replay tracking

- 2026-12-05 — P6 Wroth puddle steps and return to middle compare each cross hit with estimated lane occupancy at 6y/s. Destination clearance includes two seconds after arrival. Saved and read back through TensorCore, with eight isolated Lua timing checks passed. Full Wroth replay observation pending.

## 20-11-2026 - P1 beam markers and knockback cue

- Runtime revision 88 saves and reads back the 9.5-yalm beam spots and an announcement flag owned by the prepare-knockback sequence. Replay both Slash waves and verify the cue plays once while the arrow continues to track.
- Runtime revision 89 opens the P1 Faith Unmoving immunity request 2.8 seconds before the estimated cast end. In the 02:03 pull, the old timing produced the local buff 145 ms after the hit. Verify the earlier buff application in a fresh pull.
- Runtime revision 90 queues the ranged cue on the second Holiest Hallowing by cast count and keeps the existing Head Graze attempt. Removed the finish-both-bosses cue while preserving enrage countdowns. Verify the three interrupt casts in replay.
- Runtime revision 91 removes the two P1 door-boss enrage countdowns (25292 and 25293). Verified via live profile read-back.
- Runtime revision 92 records the second tower announcement on the meteor sequence, so rebuilding the tower draw cannot repeat the cue. Live profile read-back passed. Verify in replay.
- Runtime revision 93 silences predicted Dive from Grace tower calls and keeps their guide geometry. Confirm the predicted-to-live handoff still announces the soak cue in replay.
- Runtime revision 94 shows text-only IN when late Dive from Grace Gnashing Wheel resolves into Lashing Wheel. Verified read-back. Check timing and absence of speech in replay.
- Revision 95 uses raw entity queries for Azure and Gilded Price. Prior replay logged nil orb IDs despite the local blue soak at 786.946. Verify raw discovery, radius growth, and one blue soak cue in replay.
- Revision 96 removes the blocked Pure of Heart route callout. The route remains hidden while blocked and resumes when clear. Verified profile read-back.
- Revision 99 preserves the Wrath charge and Death knockback endpoint circle when the direct route crosses an AoE. Wrath Twister predictions use player positions at charge resolution and yield to ground effect 2001168. P5 meteor countdowns removed. Verified profile read-back. Replay both handoffs and Twister capture.
- Revision 100 adds two endpoint-only P2 Strength spread markers, one for the assigned role and one mirrored. This is a reversible trial requested by the user. To undo through TensorCore, remove the spreadMarkers block and its renderer from the runtime action and increment its revision; the existing route solver and arrow are unchanged. Verify in replay around 329.
- Revisions 101-102 preview the centered P2 ride position 2 seconds after the second tower wave becomes known, then use the actual cast source. P3 sends one dodge cue per Geirskogul wave, previews personal line bait after confirmed tower soaks, and uses text-only In/Out for both Gnash and Lash steps. Verify in replay.
- Revision 103 records the Pure of Heart puddle-drop cue on the assigned wave. Temporary draw suppression and recreation no longer rearm the callout. Verified via profile read-back.
- Revisions 104-105 add the once-per-Wrath bait callout after two consecutive observed puddle centers identify the local player, shift pre-Lightning Doom spread points one yalm out, and show the 16-yalm Faith Unmoving landing projection when an assigned setup point is unavailable. Profile read-back, Lua compile, Doom spread bounds and isolated fallback/expiry checks passed. Native replay confirmation remains pending.
- Revision 106 draws the personal assigned Faith Unmoving landing beside existing setup guidance, including confirmed non-Doom cross pairs. The landing circle clears on the hit. Lua validation and profile read-back passed. Replay confirmation remains pending.
- Revision 107 announces P3 Geirskogul bait from the tower resolution and deduplicates the draw and callout. Late P3 tower preposition stays silent and clears when the actual tower is assigned. Profile validation, read-back, and isolated bait deduplication passed. Native replay checks around 658, 673 and 678 remain pending.
- Revision 108 centers the ready blue soak draw on the fixed Azure Price spawn coordinates confirmed in 21 logs. Waiting and radius-based readiness retained. Gold spawns in those same logs were fixed at (83,100) and (117,100), with the current soak offset 4.5y inward. Gold pair handling was inspected only. Lua validation and read-back passed. Replay confirmation remains pending.
- Revisions 109-110 center the gold soak marker on the fixed Gilded Price spawn as soon as growth is detected, without requiring the partner to occupy a staging point. Lua validation and profile read-back passed. Replay confirmation remains pending.
- Revision 111 limits Geirskogul route searches to unsafe positions and active tower or jump objectives. Confirmed soak can still issue a bait cue without resolved tower coordinates. Lua validation, read-back, and isolated safe/unsafe/tower/jump tests passed. Replay confirmation remains pending.
- Revision 112 suppresses the red ring and duplicate centered destination circle on the assigned P3 Dive tower. The assigned tower still shows green with its arrow and countdown, and an offset safe point can still be marked. Lua validation and read-back passed. Replay confirmation remains pending.
- Revision 113 checks Soul Tether movement against active Geirskogul lanes. Blocked routes lose the arrow and yield to dodge guidance. Tether holders remain marked and gain a moving 5-yalm danger outline. Lua validation, read-back and six isolated line intersection tests passed. Replay confirmation is pending.
- Revision 114 adds the default-enabled P3 assignment queue. Up to four ordered tasks advance on native jump, soak, stack and Geirskogul events. Estimates use observed timing relative to the Dive from Grace channel and are marked with a tilde. Assigned tower casts replace soak estimates when available. Both rows validated and read back, and isolated sequence checks passed for orders 1-3. Native replay and screen placement confirmation remain pending.
- Revision 115 suppresses only the Dimensional Collapse (25564) world countdown. The danger draw is retained. Validated and read back. Replay confirmation pending.
- Revision 116 also suppresses the Heavens' Stake (28591) world countdown during Ice Pair. Validated and read back. Replay confirmation pending.
- Revision 117 adds a default-enabled P3 toggle for other players predicted jump landing circles and their debug labels. Own landing guidance remains available. Both live rows validated and read back. Replay and restart persistence confirmation remain pending.
- Revision 118 moves the P3 queue up 5% of screen height and scales its text to 125%. Profile validation and read-back passed. In-game HUD alignment remains pending.
- Revision 119 uses native GUI window dragging for the P3 queue. Its default position is applied on first use. Profile validation and read-back passed. In-game dragging and position persistence remain pending.
- Revision 120 uses the live observed R1 staging position (90.26, 96.17) mirrored for the other blue orbs. The ready assigned orb has a blue 6-yalm Flare Star effect outline. Lua validation and read-back passed. Visual replay confirmation remains pending.
- Revision 121 removes the 6-yalm Flare Star effect outline. At the damage event the furthest nearest recorded hit player among 117 logged casts across 30 files was 4.02 yalms from the orb. This is resolution evidence without a trigger snapshot. No trigger ring is drawn. Validated and read back.
- Revision 122 adds an optional 4-yalm blue orb trigger estimate in P4 settings, off by default. Only the assigned orb is outlined during blue orb guidance. Both rows validated and read back. Replay visualization, settings persistence and activation distance confirmation remain pending.
- Revision 123 issues a one-second Move cue when a nearby Skyblind helper begins the puddle cast near the personal drop deadline during Pure of Heart. It clears that drop assignment once. Profile validation, read-back and isolated timing/proximity/deduplication checks passed. Native replay confirmation remains pending.
- Revision 124 fixes Wrath Spiral Pierce side from BossMod OrthoL and excludes the player own bait lane from the route test. Personal Twister callout has one owner, Empty Dimension calls In for players outside, and Wrath end clears Liquid Heaven overlays. Lua validation, read-back and isolated own-lane checks passed.
- Revision 125 recomputes the Heavy Impact destination around active lanes in Death of the Heavens. Lua validation, read-back and isolated relocation checks passed.
- Revision 126 colors the predicted Faith Unmoving landing blue in bounds and red beyond the edge. Validated and read back. Native replay checks for revisions 124-126 remain pending.
- Revision 127 limits the P5 meteor LB cue to Black Mage, Summoner, Red Mage and Pictomancer. Profile validation and read-back passed. Replay confirmation remains pending.
- Revision 128 adds the default-on P5 predicted knockback landing toggle for the Faith Unmoving fallback. Both rows validated and read back. In-game replay and restart persistence confirmation remain pending.
- P3 Hard Lock Face now requires territory 968 on the native Stop All Actions request. Resume and owned cleanup retain their links. Profile validation and read-back passed. Replay confirmation remains pending.

## 27-10-2026 — runtime 50–51 follow-up

- Published runtime 54/live profile unchanged as `TimelineReactions/DSR/Lpdu draws(beta).lua` to UltimateDraws/main, commit `8124d47196f82823946f240b5681e2d1b5bb4e0d`. Source/copy SHA256 `c34409337704afe9862d5530b2265b7c2aef8872ff5602446ce63e3b3fd0d3f4` matched. README beta listing/changelog and future publishing instructions included. Remote branch matches commit; Discord changelog Actions run `40554861247` succeeded. Client-side updater download/import not exercised; native replay checks remain pending.

- Runtime 54 and GUI saved/read back: P4 `Regroup south after eyes` is now a persisted checkbox, default OFF, with plain-language tooltip identifying it as a party preference. Both-eye death always clears old eye guidance; south circle/arrow/call only appear while enabled. Isolated default-off, enable/disable cleanup and GUI persistence checks passed. Native replay observation pending.

- Online follow-up: south regroup is NOT established as universal LPDU. Alninio's P4 guide around 16:03 and Grisama_VOD's LPDU PF clear (`6xPTB8C5SVw`, 9:19–9:22, immediately before rewind) show players clustered near the eye/central area, not an all-eight south-edge stack. Written Icy Veins/Ultimate Uncoiled guides do not prescribe a post-eyes south stack. Current south guidance is a chosen regroup destination, not a mechanic-required safe spot; native replay check remains pending.

- Runtime 52 saved/read back: P3 line bait guidance retained; dodge-lines call retained with green circle/arrow/debug destination label suppressed; OUTRANGE CONE call/green guidance removed while red cone telegraph remains. Updated isolated P3 tests pass. Native replay observation pending.
- Runtime 53 saved/read back: once both known P4 eyes (11317/11318) are confirmed dead, remove stale finish-eye target and switch to arena south `(100,119)` for transition regroup; partner/dive indicators end. One dead eye or missing actors cannot trigger this. Isolated P4 phase/cleanup test passed; native replay pending.
- P4 evidence comparison: early EU logs 20-10 03:21, 03:41 and 05:09 reach eye death and all show a south regroup subset around `(100,119)`. Other recorded players remain west; these logs do NOT prove all eight universally stack south. Evidence saved in `cache/dsr-p4-south-evidence.json`.

- Saved/read back runtime 50 and GUI: Strength Mercy group bait now leads to a 3.5-yalm inner stack on the established spread side. If that side was not captured, waits for a clear group before choosing its direction. Ring/charge safety gates and hold-preposition override remain.
- Saved/read back runtime 51: blue jump choices rotate with the live paladins (Thordan opposite them is relative north); side choices retain the southward offset away from Thordan. Claims require 250ms within 3 yalms, release when a player leaves, and do not assign a contested spot. Personal arrow only after the other two choices are claimed; no role priority or racing nearest-player assignment.
- Strength tower post-jump/stack handoff delay reduced from 400ms to 100ms. A clear, uncontested preposition claim can show 300ms earlier; ambiguous claims still wait. Existing tower solver retained.
- Guide evidence: Alninio P2 video 9:39–12:53 confirms relative north, flexible W/E/S claims, side offset, crossed tank tethers, and flexible tower body language. Debug window around 333–335 seconds shows group members near 3–4 yalms from centre before cones.
- Isolated checks passed: eight rotated spread/blue layouts, claim settling/release/conflicts, near-middle stack/default override/readiness, four rotated tether layouts, and tower timing at 99/101ms.
- Pending replay: native blue marker delivery and guidance replacing stack call; inner group stack timing through earthquake rings; earlier tower handoff and front-tower match for blue players. These isolated checks do not establish native playback safety.

Updated 20-10-2026. Live authoring destination: dsrreactions\lpdu strats, dsw 1.0.5.

## Implemented
- 28 live reactions, verified through TensorCore readback.
- General settings above collapsible phase menus; readable hover explanations.
- Settings persist in namespaced Settings.FFXIVMINION fields. Existing choices are preserved.
- Defaults: LPDU east-facing DFG; clockwise enumeration flex; force N/S meteors; clockwise role rotation when both preys must move; 3-3-2 Akh Morn; T1 rear invuln when optional 6-1-1 is selected; M1 Mortal Vow preference; automatic circle-side preposition. Role/group follow AnyoneCore roster by default.
- Gaze lock defaults on. Look-away call remains available; optional lock avoids both gaze sources and releases on hit, expiry, disable, death or wipe.
- Duty Helper disabled once at pull start when its setting is ready.
- Continuous tower countdowns from actual cast durations, including enrage towers. Fixed-position AoE countdowns for supported danger draws. Countdown toggles default on.
- Destinations do not read placed waymarks; use arena coordinates and mechanic entities.
- P1: four-player beam sets N then S with fixed assignments; symbol knockback/break positions; symbol-colored destination and matching-partner circles plus YOUR PARTNER label; dimensions; interrupt reminder; HMRT Charibert baits/Skyblind and return-to-group arrow, including after final tank bait.
- P1 Shining Blade: eight rotated dash-route cases, group safe corner, actual-target tank landing separation after flare clearance, actual flare danger/countdowns, tear-aware knockback position.
- P1 tether: OT intercept/isolate, single handoff call per ownership, duplicate/removed tether suppression, Bash-to-six-hit cleave cleanup.
- P1 knockback: default-on GUI toggle and native Surecast ACR Hotbar request for first knockback; symbol knockback deliberately ridden. Native Arm's Length Hotbar request saved and verified on DNC; physical jobs use the shared suffix mapping.
- P2: Strength safe sides/lightning spread, Heavy Impact/protean calls, unique tower claims after leaps and rage resolve, meteor role swaps/first and second tower destinations, Broad Swing, gaze.
- P3: DFG number/direction guidance, north stacks, actual tower assignments, Gnash/Lash handoff, Geirskogul/Drachenlance danger, enumeration H/R anchor and T/M CW/CCW/across flex.
- P4: initial chain/eye group guidance; stops before dive swap mechanics.
- P5: Wrath blue/tether destinations and Twister handoff; actual dive danger.
- P6: Akh Afah, wings/tail, Hallowed Wings role calls, Wroth spread/stack indicators, Mortal Vow pass guidance, fire/ice debuff calls.
- P7: exact fire/ice gate, Exaflare initial/clear/back steps, configurable Akh grouping, Gigaflare steps and Trinity order.

## Validation completed
- Structural/syntax validation and saved readback with no invalid references.
- Isolated inactive/death, hit cleanup, Strength readiness, enum flex and P1/P7 stage tests.
- 72 assignment variants covering meteor splits and all-role P7 grouping.
- 113 historical door-boss events and 121 matching EU door-boss events simulated; not an in-game replay confirmation.
- Eight rotated dash cases, flare-clearance gate, actual/unknown tank targets, one-shot tether transfer, all four symbol colors/partner labels and cleanup tested.
- P1 video transcript checked for symbol positions, circle flex, mandatory symbol knockback, interrupt order and HMRT bait/drop/return sequence. Video in-game symbol colors inspected. Full phase audit remains pending.
- Mocked two-eye facing safety/toggle/hit cleanup, dropdown bounds, tooltip coverage and persisted option writes.

## Pending EU replay observations
- New 20-10 EU replay logs are populating. Compare actual coordinates/timing; historical placed waymarks may be NAUR and must not set destinations.
- Verify actual draw rendering, steady text, countdown alignment, P1 four beam positions, P3 tower and bait transitions.
- Revisions 217-219 (06-12-2026): Sanctity callout is just CLOCKWISE/COUNTERCLOCKWISE; SAFESPOT arrival cue (2y); traffic-light arrow (option sanctityTrafficLight, default on, mirrored) red while waiting at the first safespot, orange 1 s before the predicted threshold hit (last orb-hit interval x hits remaining), green on the move. Not replayed: confirm orange timing and that WAIT has no TTS.
- Revision 216 (06-12-2026): P2 Sanctity direction world text on the player (option sanctityDirText, default on, mirrored in Ultimate Settings; refreshed every 900 ms for 1000 ms). Not replayed: confirm it shows for the whole move and switches to INTO CLEARED ORBS.
- Revision 215 (06-12-2026): P7 Exaflare subtractive safe area (option p7ExaSubtractive, default on, mirrored in Ultimate Settings) ported from Masado1170 DSR Draws (waves at first channel end +270 ms, offsets 0/1860/3720/5580/7330, 7y steps forward/left/right, r6; in/out cut from S.sword around the 28059 cast position). Not replayed: confirm wave timing/positions and in/out cut against a P7 replay.
- Verify raw 2056 status count availability for P7; unknown counts intentionally do not produce guessed pre-hit arrows.
- Verify gaze map-effect index/state mapping and ACR face-lock release in replay/live behavior. Isolated tests are not runtime proof.
- Check Moogle coverage before extending duplicate AoE shapes. Existing supported danger shapes are not proof all Moogle omissions have been audited.

## Deferred implementation / phase completion gaps
- P1: finish video/toolbox coverage audit and in-game observations; Arm's Length and Surecast are both saved and verified as native ACR Hotbar requests. Do not mark P1 complete yet.
- P2 Sanctity DRK-relative 4/4 flex plus full safe charge/orb movement route; continuous meteor run path (currently clockwise call and final tower gate).
- P3 explicit Geirskogul bait-return stages and tank tether variants.
- P4 orb/dive swap routes.
- P5 Death/doom/Playstation 2 routes.
- P6 Wyrmsbreath triangle/5-1 routes and full Wroth J/L pair routing.
- P7 rotating enrage soak/death assignments.
- Do not call any phase fully complete until its gaps and replay observations are resolved.

## Latest review notes
- Video links the same LPDU P1 Toolbox (802461081524561) used for implementation. Treat this as the strategy reference, not proof of an independently official guide.
- Matching-partner labels use the supplied AnyoneCore entity-text API, refreshed before expiry and stopped on mechanic resolution. Visual placement still needs replay confirmation.
- P2 meteor E/W pairs and P3 enum base pairs require the received LPDU correction before those phases can be completed.

- 20-10-2026: confirmed DNC live catalog Arm's Length = ACR_RikuDNC3_Hotbar_ArmsLength, Hotbar action 7548; created and read back physical-job reaction. No direct Skill fallback, no Action CD condition, End Reaction if Used disabled. Actual knockback execution still needs replay/live observation.

## P1 audit update (20-10-2026)
- User confirmed the linked LPDU Toolbox as strategy authority and requested preposition-following beams with Toolbox fallback.
- Replaced entity-ID/x-sort beam assignments with clear nearest-spot claims; freeze personal claim, wait on duplicate/central ambiguity, infer final free Toolbox spot only after three clear claims.
- Added role-based opening arrows, Holiest of Holy mitigation call/countdown, PlayStation preposition and post-explosion return arrow, and MT/ranged/OT interrupt-order callouts.
- Fixed dash-start lookup to allow untargetable Adelphel. Added regression check for that actual mechanic state.
- Verified saved runtime v9 and native channel filter through TensorCore; 27 reactions remain.
- Video transcript and relevant in-game/Toolbox visuals reviewed for opening, dash/landing, symbols and HMRT. Compared all 25 Toolbox step notes with implemented guidance.
- Isolated claim ambiguity/freeze/final-spot, prep/return, final HMRT return, untargetable-start, eight rotated dash-route and matching EU event simulations pass.
- Still pending before full P1 completion: actual replay rendering/placement and timer alignment; audit Moogle overlap for beam/charge/tear/Heavensflame AoEs. Current personal routes are implemented, but this is not a claim that every helpful danger overlay is covered.

## P2 progress (20-10-2026)
- User explicitly deferred the Moogle overlap audit. Do not block further phase implementation on it; keep it deferred, without claiming it passed.
- Corrected P2 meteor base pairs to N MT/R1, E H2/M2, S OT/R2, W H1/M1, per LPDU strategy handoff.
- Ice-pair guidance now uses actual prey markers and a ready roster before the full tower set is available; personal tower assignment still waits for all eight actual towers.
- Runtime v10 saved and verified through TensorCore. All 72 assignment variants pass, plus fixed LPDU pair and pre-tower ice guidance assertions.
- New matching P2 evidence selected through TensorCore: 20261020-0341-968-6.txt. Sword markers 50/51 at 102.237 timeline seconds; Sacred Sever 25571 alternates targets at 110.343/112.134/113.918. Zephirin content ID 3633, Janlenoux 3635. Do not confuse BossMod OIDs with these Minion content IDs.
- P2 remains incomplete: Strength positioning/tether route audit, Sanctity role-partner 4/4 and orb movement steps, full meteor run path, then P2 video/Toolbox verification. Existing tests do not establish those routes.

## P2 Sanctity implementation (20-10-2026)
- Saved runtime v11 and native Sanctity sword-marker reaction at timeline index 64 (385.6s), range -12..35s, event markers 50/51. Verified persisted profile through TensorCore.
- Actual sword markers determine G1 away from Zephirin / G2 toward him. Wrong-side marked players swap with their role partner; require a ready complete roster and exactly 4/4 before guiding.
- Charge direction comes from both paladins' initial positions/headings, frozen at setup; rejects unsupported geometry and waits rather than guessing.
- First personal wall position uses the BossMod early/late 15/11.7 degree offset, then 33.3 degrees after the actual third/fifth primary-route flare resolves. Stops after all nine primary flares; no placed-waymark dependency.
- Tests: 56 ordered marker pairs, 4/4 uniqueness, role-partner balancing, reverse charge direction, duplicate flare protection, unknown roster waits and finish cleanup. 18 actual flare events from 20261020-0341-968-6.txt advance/finish the route in isolation.
- Pending: visual P2 replay observation and video/Toolbox route comparison; Strength full movement/tether audit and meteor running path remain incomplete. No claim that P2 is complete.

## Timeline organization and console correction (20-10-2026)
- User requested named mechanic-specific timeline rows for finding and fixing behavior.
- Split broad update Lua into isolated mechanic handlers; created 31 named guidance rows on mechanic timeline entries with bounded windows and active-state conditions. Kept shared rendering/settings helpers. Disabled the old full-fight Active mechanic guidance row.
- Pending Lua actions now remain open during one active interval, refreshing at 100 ms, rather than completing/requeuing each pulse. Isolated five-second check: 50 refreshes, one completion; this is not an FPS benchmark or a measured console result.
- Fixed missing-request/missing-runtime nil returns: all 39 owned Lua conditions now return explicit booleans. Both immunity predicates verified for active request, disabled toggle and no request; absent/inactive runtime tested across all 39 predicates. Verified saved readback through TensorCore.
- Live log was still at timeline 0 during inspection, so active-mechanic console behavior needs observation. No claim the screenshot spam is confirmed eliminated in combat yet.
- Strength tether/stack draft remains staged in dsr-strength-staged.lua, NOT saved. Resume its tests and native event authoring after this refactor. P2 remains incomplete.

## P2 Strength saved (20-10-2026)
- Runtime v14 revision 2: Strength is an isolated handler under the new timeline structure.
- Created native P2 Strength blue-marker (330), tether-change (84), and stack/cross-tether guidance reactions on Strength index 45, bounded -3..65s.
- Tracks the actual two tether sources/owners; non-tank handoff warning fires once per ownership, then clears on transfer. Tanks pick a clearly nearer unclaimed tether; ambiguous equal-distance choices wait. Owned tethers lead to the opposite side of the stack axis (crossing tethers), with a mitigation call. Non-marked non-tanks stack under Thordan; blue-marked players get a spread call and no guessed personal spread path.
- Stops after both charges and leap/rage resolve; tower guidance still waits for resolved leap/rage and actual tower casts. No direct action or invuln request added.
- Four rotated-layout tests pass for handoff deduplication, transferred-player stack, own cross placement, separation from P1 state, and completion cleanup. Saved/read back all three reactions and runtime through TensorCore.
- User requested checking actual meteor paths before choosing GUI alternatives. Three matching EU logs (0341-968-6,0331-968-4,0321-968-2) show 42 comet drops across six clockwise half-circle paths, radial distances about 17..20.7y. Mostly outer-edge movement with local radial adjustments; no single consistent prescribed zigzag. Drop snapshots establish positions, not a continuous collision-free path. Evidence saved in dsr-eu-meteor-drop-paths.json and dsr-eu-meteor-comparison.json.
- Meteor path authoring and P2 video audit remain pending. Initial P2 video transcript export was unavailable; inspect guide visuals/chapters instead of inventing a fixed safe path.

## P1 missing-guidance correction and cross-phase audit (20-10-2026)
- Root cause established with live probes: numeric ContentID subgroup returned no entities; documented {contentid=...} form returned the actual NPCs. Previous isolated stubs were too permissive. Corrected all live runtime ContentID calls through one actors helper and tightened the test stubs.
- P1, P2 Strength and P2 Sanctity use those NPC lookups. Added event/cast NPC identity caching and a documented Minion EntityList("") setup-only scan for untargetable actors (Dev/dev.lua verified). Ambiguous duplicate NPCs do not override an observed caster identity. No per-frame world scan.
- P1 opposite-Adelphel preparation can begin after beam two; preserved actual dash-hit advancement and tank landing separation.
- Added a small .8y current-tether-holder circle, following actual ownership and disappearing on detach or Bash. Its own named OnDraw row is attached to the P1 timeline.
- Interrupt reminders now appear only for tanks/physical ranged (13-job positive/negative test), retaining MT/ranged/OT order.
- Runtime v14 revision5 and two new NPC-cache/holder rows saved/read back. Strength handler compatibility guard updated for later revisions.
- Tests: strict ContentID options, cached untargetable actor, early preposition/dash, holder transfer/hit cleanup, interrupt job gate; Sanctity 56 marker pairs, Strength four rotations and scoped lifecycle tests pass.
- User is checking P1 live; missing screenshot guidance is not considered visually fixed until re-observed after replaying the relevant events. Continue P2 meteor work without requiring another continue prompt, as requested.

## 20-10-2026 — Native event lifecycle and rendering correction
- Implemented and verified through TensorCore: 22 reusable event capture reactions across P1–P7 now have Loop Reaction enabled. Native timeline event rows with Loop disabled stopped receiving later occurrences after their first successful use.
- Evidence: EU replay 20261020-0541-968-1 queued/executed Door boss channels at 6.000/6.146, but did not queue it for actual Hyperdimensional Slash at 38.658 or Faith Unmoving at 55.840/82.350. Beam/PS capture likewise handled its first marker wave but missed later waves.
- Implemented: shared personal arrows/danger circles and P1 tether-holder circle moved from OnDraw to OnFrame, the supported callback for immediate ShapeDrawer world submissions. GUI/settings remain OnDraw.
- Verified saved projections: 24 rows updated, event windows/identity links preserved; native one-use knockback requests and Duty Helper setup remain non-looping; broad updater remains disabled. Static regression dsr_test_native_lifecycle.py passes.
- Pending replay observation: fresh P1 beam 43s, first KB/dash 55–65s, PS 85–90s. No claim of visual pass or phase completion. Other phases received the same lifecycle correction but still require their own mechanic observations.
- Additional verification against the saved live runtime (not the staged meteor draft): P1 live-fix, beam-claim, scoped-lifecycle and cross-phase draw tests pass. These are isolated Lua tests and do not replace the pending native replay visibility check.

## 20-10-2026 — P1 south beam fan in melee
- Saved/verified runtime revision 7 through TensorCore. South beam destinations now use offsets (-8.66,+5), (-5,+8.66), (+5,+8.66), (+8.66,+5) from arena centre: radius 10, preserving the four south fan directions and real-preposition claims.
- Evidence: 20261020-0541-968-1.txt, actual Hyperdimensional Slash hits at 51.816–51.900 show targets at (108.537,104.997), (91.569,104.875), (105.089,108.751), (95.018,108.354).
- North fan unchanged in this focused correction. Pending visual replay check; maintenance may interrupt Tensor.
- Independent meteor-route draft preserved separately; it was not published with this change.

## 20-10-2026 — P2 meteor route implementation after maintenance
- Reconnected to new game PID 51784 and confirmed live editable dsrreactions\lpdu strats / dsw v1.0.5. Read back all 64 existing owned rows; P1 lifecycle/render and south-melee changes survived the restart.
- Saved/read back runtime revision 8, P2 Meteor running path selector and timeline-attached Holy Comet capture (Hiemal Storm 417.4, active 405.4–447.4). Native ContentID 11321 gate; Loop enabled for every actual comet spawn.
- LPDU default clockwise zigzag, alternate clockwise outer-edge route based on observed EU drops. Arrows check the entire next short segment against four actual fire puddles, four actual ice puddles and known comets; incomplete data or blocked geometry withholds an arrow. Seven unambiguous own comet spawns finish running guidance; duplicate entity events do not increment.
- Reused segment helpers and route point; no per-update hazard-table reconstruction or nested solver closures. Calculations remain in scoped meteor OnUpdate, with existing world renderer only rendering established state.
- Runtime revisions now defer replacing existing pull state during combat; new solver takes effect on next encounter reset rather than disrupting the user's replay in progress.
- Tests: 144 route mode/angle cases, whole-segment puddle clearance, missing-data wait, blocked comet, own seven-drop completion/dedup, saved preferences, P1 cached actors/KB/tether/interrupt, scoped lifecycle and updated south-melee beam regression all pass in isolated Lua.
- Pending: native meteor replay observation, cursed-pattern visual route audit, P2 Faith Unmoving inner/outer distinction and corresponding immunity, full P2 guide audit. P2 is not considered complete.
- Logs were reorganized after maintenance. Recovered the selected 03:41 EU pull as Ultimate/Dragonsong's Reprise (Ultimate)/26-10-20/2026-10-20 - Dragonsong's Reprise (Ultimate) - 03-41.txt; previous short filename is obsolete.

## 20-10-2026 — P2 Faith Unmoving inner/outer guidance and immunity
- Saved and verified runtime revision 9 and P2 outer-tower knockback immunity toggle (default enabled), with tooltip explaining that inner players deliberately ride the knockback.
- Faith Unmoving 25308 added to the bounded P2 native channel capture. P2 meteor state now selects a separate handling branch; it does not create P1 Shining Blade guidance.
- Inner first-tower assignment: guide to the point 16y inward from the actual assigned second tower along the knockback source/tower axis. Actual Faith hit clears preparation guidance and resumes the second-tower destination. Eight-direction projection tests pass.
- Outer first-tower assignment: native ACR Hotbar requests for exact catalog-confirmed Arm's Length / Surecast, job-filtered and single-use, active at Hiemal Storm 417.4 +0..20 seconds. Both saved after user switched Sage/DNC for editor validation. End Reaction if Used and Fallthrough remain disabled; no Action CD added.
- Evidence: organized EU 03:41 pull has actual second towers at 423.955 (radius18, cast10.7s), Faith channel428.044 for3.7s, hit431.971. BossMod P2SanctityOfTheWard2Knockback confirms16y and outer-player immunity.
- Saved projections and isolated tests pass: inner no immunity, outer request/default/toggle, real-hit cleanup, no P1 misclassification; meteor144 cases and P1 regressions remain passing.
- Pending native replay observation and remaining full P2 guide/coverage audit. No phase completion claim.

## 20-10-2026 — Strength earthquake step coverage
- Saved/read back runtime revision10: initial Heavy Impact now gives an explicit 7y position along the player's current radial direction from the actual earthquake source, just outside the6y first hit. Exact-centre ambiguity uses a callout rather than inventing a direction.
- On the first actual hit, guide into cleared centre. Draw each subsequent6y expanding ring (6–12,12–18,18–24,24–30) with its own1.9s continuous countdown, and clear on the actual next hit. Final hit clears the inward guidance immediately.
- Evidence: BossMod HeavyImpact.cs / DSW2Enums.cs confirm6y increments and1.9s progression. LPDU Toolbox Strength steps6–8 require dodging earthquake, then grouped protean bait until cast end.
- Tests: initial step from3 starting ranges, four ring bounds, actual-hit handoff/final cleanup and exactly one countdown per wave pass. P1 and P2 knockback regressions remain passing.
- Pending visual observation and remaining P2 guide audit; no phase completion claim.

## 20-10-2026 — Earthquake far-player correction
- Video transcript5:27–5:46 confirms groups can enter after different rings; the far group waits for a later cleared ring. Corrected the prior unconditional initial7y move and first-hit move-in instruction.
- Saved/read back revision11: players already >9y from the source hold their existing outside position before the first hit. After each actual ring hit, only guide inward when the remaining distance to the cleared radius is <=6y; otherwise hold until a later ring. This leaves movement time before the next1.9s hit and avoids sending distant players across the expanding rings.
- Tests now cover starting radii2,10,18,30, including delayed entry, all ring bounds, single countdowns and final cleanup. Pending visual replay observation.

## 20-10-2026 — P2 Mercy bait/dodge
- Saved/read back revision12 and scoped drivers at Ascalon's Mercy301.6 and335.3, each -4..+4s. Actual25545 hits now clear the solver.
- Opening party bait south6y, MT north6y. Strength gives group-bait call while preserving active earthquake state instead of discarding it at Mercy cast start.
- After actual helper cone channels, choose the nearest reachable lateral destination outside all captured30-degree cones with2-degree margin, inside arena, and on the same safe side of the pending earthquake ring. No clear geometry means no guessed arrow.
- Reuses candidate/best scratch points; calculations remain100ms and mechanic-scoped. Existing renderer only displays results.
- Tests: eight rotations with neighboring cones, maximum movement distance, opening roles, actual-hit cleanup and concurrent earthquake preservation pass.
- Evidence: BossMod DSW2.cs cone half-angle15 degrees; P2 video1:00–1:22 and5:49–6:24; Toolbox Strength notes require grouped bait then moving at cast end.
- Pending Strength group-bait destination visual comparison and native replay checks. No P2 completion claim.

## 20-10-2026 — P2 Might / Heavenly Heel / Quaga
- Saved/read back revision13. Timeline-scoped three-cleave handlers at303.2 and371.3 (range-1.8..+5.5s), each finishes after actual third25541 hit. Red50y/60-degree cone follows current boss heading; non-target players get rear6y arrow/circle, actual target gets mitigation reminder.
- Heavenly Heel25543: label actual target TANKBUSTER; other tank gets front-of-boss swap preparation and TAKE AGGRO on actual hit. No automatic provoke or mitigation added.
- Ancient Quaga25542: raidwide mitigation call and continuous cast countdown. Added exact IDs to bounded native P2 capture/hit rows.
- Evidence: BossMod DSW2.cs/DSW2Enums.cs and P2 guide opening tank-cleave description. Live timeline mechanics41/60 provide exact303.2/371.3 attachments.
- Tests: actual target vs rear guidance, three-hit cleanup, Heel actual-hit swap pass; Mercy and earthquake regressions pass.
- Pending native replay observation, tankbuster/guide visual audit and remaining P2 return/Ultimate End coverage.

## 20-10-2026 — Strength bait GUI from matching EU evidence
- User requested checking debug logs before choosing GUI options. Selected organized EU03:41 pull, bounded lines3010–3409. Actual335.385 Mercy helper headings group around-0.8 and+2.36rad: two opposing NE/SW stacks. WHM/DRG positions near(97.6,102.2) while Monk's preceding position was near(112.8,88.3), confirming unequal approach distances as earthquake resolves.
- Saved/read back runtime revision14 and P2 Strength protean bait Combo: Follow light-party stack / observed EU (default), or Keep my preposition. No fixed waymark coordinates.
- Default requires complete ready roster, actual assigned four-player light party including self, and all four within4y of centroid. Ambiguous/unready state withholds guidance. Alternative snapshots own bait position at cast start.
- Both bait and dodge paths check the complete segment against the active earthquake disk/ring. Reused existing segment helper; no extra entity scans.
- Corrected Might startup to query actual targetable3632 boss directly, because Mercy helper casters share content ID3632 and may occupy the event cache. Disabled draws now gate Might setup before timers/scans.
- Tests: opposite group centroids, both GUI modes, ambiguous spread group, roster readiness, Mercy eight rotations, three-hit tank cleaves, settings persistence/tooltips pass.
- Pending native replay observation, full visual video comparison, and post-meteor return/Ultimate End coverage before P2 completion.

## 20-10-2026 — P2 ending countdowns
- Saved/read back revision15: Ultimate End visual25533 starts mitigation call and continuous countdown to the exposed452.7 timeline effect (mechanic84); no per-frame countdown recreation. Added native actual-visual capture.
- Added Aetheric Burst25539 native channel capture, ENRAGE call and actual cast-duration countdown.
- Evidence: matching EU03:41 visual444.237, damage452.772; exposed timeline visual444.3/effect452.7 and enrage484.9; BossMod IDs confirmed. Countdown uses the selected timeline timer and is guarded to the expected <=10s interval.
- Remaining P2 implementation/audit: return path from second towers to north boss must be established without routing through puddles/comets; visual guide audit and native replay observations still pending. Do not mark P2 complete yet.
- Ending countdown tests pass: timeline deadline, late-event suppression, actual enrage duration, disabled gates. Group-bait and P1 saved-runtime regressions pass.

## P1 replay corrections — 20-10-2026
Implemented in live runtime revision17 through TensorCore; exact source readback verified.
- Both beam waves now use radius7.5 melee rays from observed current EU replay, preserving unique preposition claims and marker-independent geometry.
- Pure of Heart shows both current nearest-player Brightwing/tether cones to everyone: own cone green, other cone red. Stops after four paired waves and cast expiry.
- Removed Charibert-relative +/-7 Skyblind destinations. P1 drops use interior prison positions (84/94,100); bait destinations remain within the prison; return starts after personal Skyblind duration expires.
- Rewind positional guidance withheld until its separate prison geometry is established; cones still render.
Validation: isolated Lua check passed for two cone identities, rendering, interior drop, return after snapshot deadline, final-wave and expiry cleanup. Native replay delivery/visuals not yet observed.
Pending: confirm waiting side against latest replay/user preference (south if safe, currently centre); verify live puddle path against existing mines and both bait cones before declaring mechanic complete. P1 remains incomplete. P2 return-north draft remains staged separately in dsr-return-north-staged.lua.

## P2 replay fixes — 20-10-2026, runtime revision18
- Saved through TensorCore and exact runtime readback verified (save helper's old printed revision17 label is stale; source is revision18).
- Tank cleave rear guidance survives intermediate hits, announces once for unchanged sequence, and reannounces only when destination moves over3y and player needs repositioning. Third hit clears it.
- Removed unsafe personal spread arrow during active lightning/Spiral charges, including stale guidance; spread circles and callout remain. No replacement path claimed safe.
- Isolated tests passed: unchanged-sequence suppression, required-reposition announcement, third-hit cleanup, spread-arrow suppression. Existing P2 buster tests passed. Native replay observations pending.
- Pending user video: second-tower/knockback instruction sequencing and remaining P2 unsafe/missing guidance; user will record P2 for review and suggestions.

## Ownership diagnostics — 20-10-2026, runtime revision20
- Added persistent general GUI option `Debug: label LPDU draws`, off by default, with plain-language hover help.
- Labels owned active hazards, selected personal guidance, separate meteor landing marker, own/other Brightwing cones, symbol partner and P1 tether holder. Labels use the supported fixed-world-text API, throttled to750ms with <=850ms lifetime; no per-frame text recreation or console output. Does not claim to identify external/Moogle draws.
- Validated/saved runtime and GUI together through TensorCore, exact source readback verified. Old save helper console message names revision14; actual saved runtime is revision20.
- Tests passed: default-off, refresh throttling, toggle-off, expired-state suppression, P2 tower-sequence regression. Visual label readability remains pending replay observation.

## P2 footage review and tower sequencing — 20-10-2026
Reviewed visual samples across supplied recording _ZFGPKH_1-k (3:24), including opening, Strength spread/charges ~1:00, Strength tower ~1:20, Sanctity ~1:55–2:10, meteor/knockback ~2:35–2:45, return ~2:55 and Broad Swing ~3:15. This is a visual sampling review, not audio verification or exhaustive frame-by-frame validation.
- Confirmed unsafe spread/charge overlap in the recorded older version; spread arrow suppression already saved in revision18.
- Revision19 saved and verified: inner first-tower players see silent green second-tower landing marker; no premature run-to-tower arrow/call. Actual KB channel guides to `KNOCKBACK POSITION`, changes to `HOLD HERE - RIDE KNOCKBACK` on arrival. Actual hit releases second-tower arrow/call. Outer immunity logic preserved. 8-direction geometry and sequence regression tests passed.
- Suggestions still pending implementation/evidence: coordinate earthquake/charge movement so no other guide points through active lanes; finish return-north staged route; examine Broad Swing handoffs; attribute apparent red tower overlays with new ownership labels rather than guessing Moogle/LPDU from colour. User notes red may be Moogle. P2 not declared complete.

## P2 follow-ups — 20-10-2026, runtime revisions21–22
Saved/read back through TensorCore; native actual-hit event row expanded to25532 and remains looping.
- Whole-segment charge-lane guard shared by all personal guidance rendering and announcements, including earthquake guides. Allows outward escape when already in a lane; rejects crossing/entering a lane.
- Charge protection lasts through actual three distinct knight hits (or short expiry fallback), not just nominal cast-end time. Historical matching log shows324.216 starts/330.157 hits versus5.7s cast, so nominal deadline alone released early.
- Personal second-tower resolution starts return north in existing meteor scope/window; actual boss return25532 refines destination. Finishes on arrival, expiry, or withholds for unfinished seven-meteor run.
- Broad Swing next danger cone and countdown advances on actual hits (right/left/rear); existing behind->first-cleaved-sector destination handoff preserved. All cleanup after third hit.
Tests passed: lane crossing/same-side/escape, unsafe arrow+call suppression, three-swing transitions/cleanup, actual personal tower return gate/arrival/meteor-run gate, KB/tower call sequence, buster and debug-label regressions. Native replay verification pending; no measured performance claim. User screenshot labels confirm problematic arrow is owned earthquake guidance; runtime updates defer until reset, so screenshot alone does not establish testing of new revision.

## P2 blacklist, spread, tether and tower corrections — 20-10-2026
- Added native Start-row setup reaction `[LPDU DSR] Moogle draw blacklist`, UUID3af92496-d5fd-4b0d-a014-d4cb04a0c259. Non-looping OnUpdate,0..30, waits for Moogle readiness. IDs25545 Ascalon's Mercy Concealed,25564 Dimensional Collapse,25567 Conviction; exact source `LPDU reactions - DSR`. Saved/read back and applied live through documented Moogle settings; exact three source strings verified. No unrelated IDs changed.
- Runtime revision23 saved/read back. Tether-holder circles follow current captured P2 target and disappear after actual tankbuster. Green for tank holder, red for non-tank holder; debug labels identify ours.
- Ascalon's opening bait cue now explicitly says `STACK BEHIND BOSS - BAIT CONES` for non-MT players; MT retains separate front bait cue. Strength light-party strategy remains separate.
- Replaced global minimum-total-distance six-tower solver with unique personal preposition claims (<=8y, nearest-vs-next >=2y, no duplicate current claim); blue-marked players claim after leap; personal guidance waits for leap+stack resolution. No forced ID tie-break assignment. Toolbox says non-marked preposition left/forward/right. Ambiguous stack calls to preposition rather than assigning the wrong tower.
- Restored personal spread routing: Toolbox T formation in safe charge wedge, bounded direct/one-bend path search, whole-segment charge+earthquake+other-spread checks, reachability budget from deadline,300ms recomputation, stable goal while valid. No arrow when no checked route exists. Intended limitations: one-bend search is conservative and may withhold a route even if a more complex route exists; safety is conditional on captured events and current player positions, not guaranteed future player movement.
- Tests passed: stable reachable spread destination, ambiguous-vs-clear tower claim, pre-leap withholding, tether holder movement and hit cleanup, lane/Broad Swing, busters, debug labels, KB/tower sequencing and return-north regressions. Native current-replay visual observations remain pending; P2 not declared complete.

## P2 guide/implementation coverage audit — 20-10-2026, revision24
- Full30-step approved LPDU Toolbox review, video transcript and relevant visual/role-position review, Splatoon archived P2 and BossMod corroboration recorded in `DSR-P2-COVERAGE-AUDIT.md`.
- Found/fixed missing following blue-leap indicators and explicit Sacred Sever stack rings; own four-player stack green, other stack neutral. Added25571to native actual-hit capture; four distinct native casts confirmed in matching historical pull. Cleanup tested after actual leap/fourth Sever.
- Runtime and capture saved/validated/read back; fresh projections for all72rows have no invalid references. Relevant24event/source checks retained in `dsr-p2-audit-event-evidence.json`. Historical evidence is not a new-revision replay pass.
- All relevant regression tests passed; preferences fixture updated to account for twentieth hover explanation from debug-label toggle.
- Coverage audit complete, current-revision replay validation NOT complete. Remaining observations and conservative solver limits are explicitly listed in audit. No phase completion or replay waiver inferred.

## P3 implementation pass — 20-10-2026, revisions25–30
- Saved/validated/read back through TensorCore in `dsrreactions\lpdu strats`, dsw1.0.5. Added looping native order-marker and Soul Tether capture rows; existing P1/P2 tether windows did not cover P3.
- Corrected personal tower ownership/hit cleanup, in/out-compatible tower destinations, plain preposition claims, own jump completion, healer/melee enumeration homes and capacity search. All31 enumeration count patterns totaling8 satisfy exact capacity in isolated tests.
- Added outward line-bait and actual-line dodge steps, helper-based Drachenlance outrange, enumeration preposition, following tether-holder indicators, tank pickup/default middle invuln instructions and alternate separate-tank GUI plan. Stack guidance now survives until actual stack hit. Only assigned P3 towers receive continuous countdowns, without duplicate timers.
- Extended relevant late P3 solver window through final Drachenlance; world submissions remain rendering-only OnFrame. Actual stack/buster hit filters expanded to26388/26396. GUI plan persists and has plain hover explanation; LPDU middle invuln default.
- Evidence,24-step coverage and limitations: `DSR-P3-COVERAGE-AUDIT.md`. Video transcript plus movement/enumeration/final-cone visual samples checked against approved Toolbox and higher-priority references.
- Tests: isolated P3 assignment/follow-up/GUI checks passed, along with P2 assignment, blue leap/stack and lane/Broad Swing regressions. Configuration lifecycle checks verify native capture setup; repeated native delivery remains unobserved.
- Pending: fresh replay/reset on revision30, especially plain spot claims, all3 tower waves, line route readability, native tether transfers/buster cleanup and final cone. No26396 hit found in available matching October20 logs. P3 is NOT declared complete and no replay waiver is inferred.

## P2 replay feedback corrections — 20-10-2026, revisions31–32
- Saved/read back through TensorCore: spread guide no longer resets its announcement each update; one announcement per sequence survives temporary route withholding. Current players are checked for destination spacing, not treated as permanent circular walls throughout movement. Actual charge and earthquake path constraints remain.
- Early Strength spread preparation observes the three actual outer charge knights and their inward facing before the cast, within the existing Strength update window. No fixed320 destination is guessed. Real channels replace preparatory state/deadlines. Native timing remains replay-pending.
- Strength tower claims continue reevaluating unique prepositions; occupied/ambiguous claims clear instead of retaining a stale first assignment. Targeted duplicate-claim invalidation passed.
- Ring-to-protean guidance yields to the established bait destination when the full path clears the current ring; otherwise the call explains waiting for the ring before baiting.
- P2 tether cleave indicators follow source/current holder, range16/90degrees from BossMod; own cone green, other cones red. Initial dash retains follow-up cleave state for6500ms. Holder circle blue for tank, red for non-tank, per user preference. This lifetime still needs native sequence verification.
- Last orb resolution starts coordinate-based LPDU ice-partner preposition until actual meteor state begins. Plain labels added for P3 assigned tower/Soul Tether and P2 tether cleaves; existing generic danger/guidance labels already cover P1/P3. Optional ownership labels remain off by default.
- Targeted checks passed: early observed-lane route,12 update pulses without repeating spread call, real-channel handoff, occupied tower invalidation, bait options, earthquake stages, P3 assignments/followups, debug labels, P2 lane/Broad Swing and preferences. Isolated tests do not establish native replay success.
- User's new recording `https://www.youtube.com/live/xXRQMnPh8vE` predates these fixes; do not use it to claim a current-revision pass. Browser access restored after Work setting change. Visual samples reviewed0:45,1:15,1:45,2:15,2:30,3:04,3:49,3:54,4:09,4:24. Additional candidate: P3 DROP2 and generic DODGE LINES compete around3:49; movement priority needs coordinated jump/dodge handling. Review ongoing; no phase completion inferred.

## P3 simultaneous line/jump/tower guidance — 21-10-2026, revision34
- Rediscovered the current game process24772 and confirmed the editable live DSR profile/version. Live revision33 matched the local source before mutation.
- Coordinated line-dodge destinations with unresolved personal jumps and towers. Jump drop uses its established exact destination; tower dodge candidates remain within4.3y of the assigned5y tower. Generic arena dodge candidates are used only without an active personal drop/tower objective. Combined instructions identify both obligations.
- Objective identity changes invalidate the300ms route cache, so jump/tower handoff does not reuse an unrelated safe point. If no checked objective-compatible endpoint exists, no generic escape destination is substituted.
- Validated/saved/read back through TensorCore. P3 assignment and follow-up tests passed, including exact DROP2 preservation, impossible overlap withholding and tower containment. These are isolated checks; fresh native replay observation remains pending. P3 not declared complete.

## Orb handoff and P3 landing previews — 21-10-2026, revisions35–36
- Fixed P2 Sanctity expiry cleanup deleting its successor ice-partner preposition arrow on the first update. Successor is created after expired orb-state cleanup; it does not override an active Sanctity route. All56 ordered sword-marker cases passed with the new handoff expectation.
- Added P3 predicted jump-landing circles for the active numbered wave only. Uses captured exact direction status and observed player heading: forward/backward offset14y, centre0, radius5. Own landing green; other active landings red. These are predicted landing indicators, not a claim that facing is correct or a tower assignment. Unknown directions receive no prediction.
- Scoped Dive update establishes preview positions; OnFrame only renders stored positions. Personal jump hits remove that player's preview on the next update; expired state suppresses rendering. Optional debug ownership labels explicitly say predicted landing.
- Validated/saved/read back live runtime36. Tests passed for forward/backward projection and heading change, P3 assignment/capacity and overlap guidance, and debug-label throttling. Native visual readability and repeated-event playback remain pending. No phase completion inferred.

## P1 and P3 implementation/guide audit — 21-10-2026, revisions37–38
- Completed listed-mechanic matrices in `DSR-P1-COVERAGE-AUDIT.md` and `DSR-P3-COVERAGE-AUDIT.md`, checked against approved Toolbox notes/diagrams, saved guide transcripts/previous visual checks, Splatoon and BossMod references. These current summaries supersede older implementation TODOs for P1/P3; replay and Moogle-overlap observations are not marked passed.
- Added P1 linked-boss enrage call/countdowns and Pure of Heart full-cast countdown/actual-resolution cleanup; native capture expanded25292/25293/25316.
- Added P3 Final Chorus visual/hit capture26376/26377, deduplicated2632ms opening countdown, actual-hit role positioning and Dive handoff; enrage29750 actual-cast countdown/call. Scoped P3 updater starts595.2 to include opening and ends735.2 after final cone/enrage, with state/guide gates retaining cheap inactive behavior.
- Compared4 prison log files at the user's request. Matching EU P1 log1336 has6 non-baiters waiting north, medianz98.425–98.6495 across4waves; baiters nearz107. Other P1 layout corroborates3waves. Two late logs are duplicate rewind recordings, not independent P1 evidence. Saved evidence in `dsr-p1-prison-log-comparison.json`.
- North waiting/return point now(89,98.5). Added conservative fixed-puddle/other-cone path checking and bounded intermediate steps inside the established prison route envelope. Withholds an unsafe destination rather than routing through it.
- Saved/validated/read back runtime38 and event filters through TensorCore. Passed8-targeted suites: P1 live fixes, prison, claims, routes; P3 assignments, follow-ups; opening/enrage audit; native lifecycle configuration. Includes blocked-puddle detour/withholding, all31 enum capacity patterns,8dash rotations and13job interrupt filter. No native replay pass or measured performance improvement claimed.
- P1/P3 implementation audit complete. Remaining: fresh runtime38 native replay observations detailed in each audit; Moogle overlap review remains explicitly deferred. Do not infer phase completion/replay waiver.
# P4 implementation update — 21 October 2026

- Saved runtime revision 39 to live `dsrreactions\lpdu strats` through TensorCore, validated and exact readback verified.
- Added south soul-buff setup, initial chain correction, paired gold orbs, partner chain exchange, personal blue orbs, fixed LPDU Mirage lineup and all three event-driven swaps. Mirage no longer destroys the eye state at cast start.
- Added default-on eligible Mirage target circles and P4 menu/hover help; own green / others red, debug ownership labels, last-two-wave exclusion. Gold entry waits for a nearby red partner.
- Added actual P4 hit/channel capture IDs, NPC setup capture, early scoped timeline window, Steep/enrage countdowns, and rewind LB3/heal/Pierce reminders without per-Shockwave spam.
- Isolated P4 behavior and P3/preferences/native-lifecycle regression checks passed. See `DSR-P4-COVERAGE-AUDIT.md` for sources and mechanic coverage.
- **Pending native replay:** actual hitradius readiness, repeated orb/dive events, live swap movement, rewind reminder/route timing. P4 is implemented for review, not yet declared complete; no replay waiver recorded. Moogle overlap remains deferred.

# P5 accuracy review — revision 42, 27 October 2026

- Saved/read back missing non-Doom cross knockback assignments, partner marking on both sides, one-to-one cleanse assignment, stable conga capture, fixed Toolbox-style non-Doom Twister diagonals and footprint avoidance.
- P5 gaze now remains locked after the first gaze and releases on the second native gaze (25554), with looping event coverage verified structurally.
- Expanded isolated tests and P3/P4/preferences regressions pass. Identified source-review defects are addressed; actual replay behavior remains pending as requested. No replay success or phase completion is claimed. Moogle overlap remains deferred.

# P5 first implementation — 27 October 2026

- User requested adding P5 now, then replay-checking phase by phase later. P4 remains replay-pending; this is not a completion waiver.
- Saved/read back runtime revision 41 through TensorCore in `dsrreactions\lpdu strats` / `dsw` 1.0.5. Added Wrath tether/blue/green/Twister/cone/puddle/lightning guidance and Death conga/Doom/ring/colored-partner/actual-cleanse/knockback/gaze/meteor guidance. Added P5 GUI settings and native capture coverage.
- Verified video, Splatoon, BossMod and both approved linked Toolbox exports. Native 17-28 log reaches P5, including Death and meteors, but does not establish a clean conga/cleanse pattern; its 17-37 duplicate is not independent evidence. Auto assignments require an established unambiguous line and valid actual cleanse geometry.
- Isolated P5 tests, P4/P3 regressions, GUI persistence/hover tests and native capture lifecycle structural checks passed. Native replay behavior is **not yet verified**; Moogle overlap remains deferred. See `DSR-P5-COVERAGE-AUDIT.md`.

# P6 implementation update — 27-10-2026

- Guide/source coverage audit completed with restored browser access. Saved/read back revision 46 fixes stale Hot pattern reuse at second Wings, early north-wall guidance after both final dives (with fire-status hold), full first Wroth puddle exit/curved steps, and enrage countdowns. All 20 balanced fire/ice distributions passed isolated checks for each breath wave. P4/P5/GUI and event-configuration regressions pass. Native replay remains pending; Wroth uses documented role priority rather than AM numbering. See `DSR-P6-COVERAGE-AUDIT.md`.
- Latest saved/read-back runtime revision 45 adds middle preposition after both Afah hits and guards duplicate dragon-add delivery from resetting P6 state. Native capture configuration audit passes for all 27 reusable event rows; this is structural evidence only, not observed native repeated delivery.
- Follow-up saved/read back revision 44: breath tankbuster circles use blue (6-yalm shared / 15-yalm solo); glowing fixed breath cones are red. Added Vow partner circle and one continuous rendezvous countdown per pass, initial Vow spread/next-stack preparation, Ice movement waypoints, and P7 state cleanup. Regression tests remain passing. Native replay not yet observed.
- Saved/read back runtime revision 43 through TensorCore in `dsrreactions\lpdu strats`, `dsw` 1.0.5. Added P6 scoped solver, repeated native breath tether capture, expanded native cast/hit/NPC filters, and persistent middle-tank GUI choice.
- LPDU middle priority defaults to GNB > DRK > PLD > WAR, with T1/T2 overrides. Both breath formations, two Afah hits, quarter/combined Wings, Wroth cross casts and four-hit route, role-priority spread/pairs, Vow ordering/deduplication, final fire/ice sides and north wall are implemented.
- Isolated tests passed: repeated breath waves, fire/ice pairing, five north/one south, tank priority and first Wings geometry, dual Afah resolution, Vow buff-before-hit ordering, four Wroth hits and independent spread/pair cleanup. P4/P5 and GUI regression tests passed. These are mocked Lua tests, not native replay observations.
- Guide check: browser access restored; reviewed P6 video transcript and Wroth diagrams, alongside linked LPDU Toolbox, archived Splatoon P6 presets, BossMod components and matching 03-21 native log. Further visual/geometry review and native event delivery remain pending; P6 is not called complete.
- Pending: full P6 replay across both Wings variants, all breath color permutations, Wroth route timing/puddles, matching party-marker ordering, final fire/ice stop timing, wild-charge front positions and Touchdown. Audit personal Vow partner labels and intervening preposition guidance. Moogle overlap audit remains deferred by user.

# P1 beam choices update — 27-10-2026

- User confirmed there are no fixed personal beam positions: first set north, second set south. Saved/read back runtime revision 47 in the live LPDU profile.
- Cast-start preview shows four green melee spot circles. After all four beam markers arrive, only marked beam players can occupy these spots. A clear nearest spot must remain established for 250 ms before it is hidden from other players; leaving reopens the spot. Your own occupied spot remains visible with a hold call and no movement arrow.
- No fixed assignment or early guessed personal arrow. Only the last free spot receives a personal arrow; unmarked players retain the opposite-side stack arrow. Second-side preview starts after the first hit, with a 500 ms duplicate-helper guard so subsequent first-wave hits do not clear it. Debug labels cover available spots.
- Isolated tests passed for preview before markers, ambiguous choices, occupancy debounce, last-free arrow, own hold, released spot, unmarked stack, north/south handoff, repeated helper hits and cleanup. P1 dash/tether and P6 regressions also passed. Native replay observation remains pending.

# P2 spread/jump positions update — 27-10-2026

- Saved/read back runtime revision 48. Strength Lightning Storm now uses a stable T formation for each of the two opposite safe sides, calculated against the three actual charge lanes. Tank back centre, healer front centre, melee left and ranged right while looking toward centre/boss. Actual destination stays visible if a ring blocks the arrow; paths do not cross current earthquake hazards. Temporary teammate positions no longer move or suppress the agreed role destination.
- Added the three initial blue-marker jump choices from actual stack/knight heading (-100°, 180°, +100°), following BossMod's source geometry and user's provided Toolbox step. Occupied choices hide for other marked players; a unique own claim gets hold guidance, and the last free spot gets an arrow only if its route is clear of recorded puddles/tether cones. Tower assignment/claim logic was left unchanged.
- Isolated tests passed: eight rotated patterns/all eight roles, >5.5-yalm destination spacing, charge clearance, healer/front tank/back melee-left ranged-right, blocked-ring destination preview, blue-choice/last-free/hold/leap-hit cleanup; existing early-spread, tower, Strength tether/bait tests pass. Native replay remains pending.

# P3 jump / P2 safety follow-up — 27-10-2026

- Saved/read back runtime revision 49. P3 active jump guidance has priority over the anticipatory Gnash/Lash personal arrow until the player's actual jump hit. Shows a small standing circle and a side/face/next-dodge call. On hit, hands off to the correct landing-side in/out position; each dodge step advances on its actual native hit. Old jumps cannot impose their landing side on later sequences indefinitely.
- Plain unassigned active jump groups get open standing-choice circles (E/W/S, or E/W for order 2); another player's established slot hides that choice. A unique last spot can resolve the personal position. Does not overwrite tower assignments.
- Increased P2 role spread centres to at least 9.5 yalms from charge centre-lines (8-yalm half-width): 1.5-yalm clearance, including the 0.8-yalm destination marker. Role spacing remains >5.5 yalms in isolated rotated-pattern checks.
- Isolated tests passed for P3 jump hold vs premature Gnash guidance, actual jump hit transition, out/in hits, ambiguous plain choices/last spot, and forward-arrow landing-side handoff. P1 beam/P2 role-spread/P3 line/tether/P6 regressions pass; native event configuration audit remains passing. Runtime replay observations are pending.



## Optifine settings audit (05-11-2026)
- Completed implementation: DSR independent FileSave preferences shared by draw and mitigation gates. Structural validation and exact saved Lua read-back passed. See OPTIFINE-SETTINGS-AUDIT-2026-11-05.md for paths and scope.
- Pending runtime observation: reload/restart persistence on Optifine; Anyone-owned inherited reactions were excluded by user instruction.


## P1 quieter wait cues — 16-11-2026

- Runtime revision55 saved/read back through TensorCore. Safe-corner wait and north-Charibert waiting guides remain drawn but are already marked announced. Bait/drop and movement instructions remain on the normal callout path.
- Prison blocked-path warning is limited by pure.waitWarnedWave, independent of route-clear/blocked oscillation; one warning per bait wave. Applies to the shared P1/rewind prison helper. No global alert/TTS interception.
- Lua compilation and exact saved readback passed. Native replay confirmation of reduced repetition and later movement/TTS remains pending. Existing pull uses its initialized runtime until next setup/reset; no mid-pull state replacement forced.
- Source copied to mapped DSR beta destination with matching SHA256.

## P1 role-specific interrupts — 16-11-2026

Runtime56 saved/read back. First reminder T1/MT only, second interrupt-capable R-slot only, third T2/OT only. Uses existing manual-role/Party Roster resolver and job capability gate. Unknown roles and later unassigned casts do not receive generic reminders. Other calls unchanged. Lua compilation and isolated MT/OT/physical-ranged/caster/melee/healer/missing-role checks passed; native replay remains pending. Copied to mapped destination with matching SHA256.

## Sanctity safe floor / flex and Strength resolved gate — 16-11-2026

Runtime57, settings and two existing looping native capture rows validated/saved/read back through TensorCore. No LPDU group, meteor or tower assignment changes.

- Strict initial knight positions/headings and both sword markers establish two three-segment charge paths and nine predicted spheres per knight. BossMod P2SanctityOfTheWard1 geometry: charge width6, orb radius9, rolling first6 unresolved spheres per knight. Frog supplied the predictive occlusion concept; its fixed channel/timed shapes were not copied.
- OnFrame uses an isolated Argus2.getNextUnusedChannel(true) channel, immediate visible FLAG_OCCLUSION_BASE circle radius21 and invisible FLAG_OCCLUDE circles/rectangles; all use terrain warp + render UI, oldDraw=false. No channel0 fallback or retained channel. Unknown actual spawn position, mismatched dash destination, no free channel or expired state suppresses the safe base. Pending positions retry at500ms in the existing scoped updater. Scope state includes the floor independently of personal orb-route completion.
- Actual Brightsphere ContentID4385 spawn and BrightFlare25295 cast/hit correct/remove blockers; native ShiningBlade25294 destinations retire each knight's segment and no longer enter the unrelated P1 dash route while this preview is active. Duplicate sphere-hit IDs do not retire another prediction. Unresolved forecasts remain blocked until hit or the bounded mechanic deadline. Confirmed concurrent circle dangers also cut the base. Green indicates clearance from these hazards, not clearance from gazes or permission to abandon the four-person stack.
- Cyan circle/line follows the actual roster role partner only when the personal group changed, until four Sacred Sever hits, expiry, death or state reset. No recurring partner callout.
- Existing independent settings store migrates missing Sanctity options once while preserving valid prior choices; toggles live under P2, default-on. No core Settings dependency.
- Strength bug: actual25549 now sets lightningResolved in its mechanic state, clears owned spread guide/prep, blocks further early prediction and delayed channel rearming. Spread-announcement ownership also survives route reconstruction. Fresh25555 initializes new state for future pulls/sequences. P5 Death lightning handling remains separate.
- Verification: Lua compilation; bulk prevalidation and exact saved readback; isolated geometry/channel/flags checks, actual spawn/hit/duplicate-hit progression, pending-spawn suppression/retry, expiry/off/mismatch guards, flex selection, P2/P1 dash separation, and repeated post-resolution spread updates passed. Tests: cache/levelling-authoring/test-dsr-sanctity.py. Native replay of graphics, source/destination timing, both charge rotations, partner marker cleanup, updated persistence on Optifine and reduced late spread callouts remains pending. No native or performance pass claimed. Runtime initializes on next pull/reset; active mechanic state was not replaced mid-pull.
- Copied authoritative source to mapped DSR beta destination with matching SHA256; README describes visible changes.

## Clearer Strength cues — 16-11-2026

Runtime58 validated/saved/read back. Strength ring steps use WAIT FOR RING / MOVE IN; bait guide uses STACK WITH YOUR GROUP (or HOLD YOUR SPOT for saved hold policy); cone release uses DODGE CONES. Removed redundant generic stack-then-move alert. The mechanic state owns stack/dodge announcement completion, so recreating its guide every update cannot repeat those alerts. Ring state remembers its last announced instruction across recreated guides. These specific ring/bait alerts last1200ms instead of3000ms, reducing overlap; unrelated alerts continue normally. No global callout/text/TTS interception or renderer replacement.

Isolated test passed repeated wait, movement transition, repeated stack-guide recreation, once-only dodge after native release,1200ms duration and subsequent unrelated raidwide text. Exact saved readback and Lua compile passed. Native replay readability/audio and later normal AnyoneCore text/TTS still need observation; not claimed passed. Next pull/reset loads runtime58; no live state replacement forced. Mapped source/destination SHA256 matched before publication.

## P5 cross identity and observed conga recovery — 16-11-2026

Runtime59 validated/saved/read back. Corrected non-Doom cross branch283(square) to284(cross), confirmed BossMod enums and Frog branch. Existing opposite N/S symbol-time prepositions, actual cleanse assignment, ridden knockback and chain separation retained. The older test incorrectly used283 for cross; corrected isolated test uses284 for both partners.

First native27540 captures all live party positions once; if stable pre-Doom conga capture is missing, an eight-player snapshot with distinct lateral separation and less than3y depth recovers actual order. Missing/overlapping layouts never fall back to jobs or entity IDs. Native25548 establishes late verification at700ms before spread end. Both Doom/non-Doom observed formations must have all4 players, separated W/E inner/outer pairs and4y depth distinction; rank must remain unchanged200ms and be within final300ms before the hit before adoption. Recovery/changed observed ranks are explicitly announced once. Ambiguous layouts warn without replacing ranks. Verification ends on native lightning hit, and all work stays in existing scoped P5 solver.

Lua compile, exact readback and isolated existing P5 regression passed with true284 cross markers for both partners. Added snapshot recovery, missing/overlap rejection, stable observed spread recovery, explicit mismatch update, one-shot alert and invalid-formation checks passed. Test fixture: cache/levelling-authoring/test-dsr-conga.lua. Native repeated event delivery, final verification timing and practical movement/knockback remain pending; no replay pass claimed. Next pull/reset initializes updated runtime; no mid-pull runtime replacement forced. Copied mapped source/destination with matching SHA256.

## Personal arrow visibility — 16-11-2026

Runtime60 validated/saved/read back. Shared personal navigation arrow now uses opaque green, FLAG_RENDER_OVERLAY + FLAG_WARP_TERRAIN, oldDraw=false, ordinary non-occlusion channel0. This is not a subtractive base/channel allocation; Sanctity isolated occlusion channels remain unchanged. Other danger/assignment rings retain their prior scene rendering. Destination, lifetime, priority, noWorld/noArrow, arrival-distance and charge-path gates retained. Public Argus Helpers definitions establish overlay-above-scene and terrain-following flags.

Lua compilation, structural validation, exact readback and retained-gate checks passed. Native visual confirmation of the complete shaft over the Sanctity arena trim remains pending; screenshot alone cannot prove the precise renderer cause. No late-start timing or path gate was removed. Next pull/reset loads updated runtime. Mapped source/destination SHA256 matched.

## Optional Frog frozen-wave P3 preset — 16-11-2026

Runtime61, settings and looping hit capture validated/saved/read back. Added P3 selector: Our LPDU - live claims (default0), Frog Westhogg - frozen assignments (1). Existing facing preference remains preserved for our method; Frog mode fixes west-facing for that Dive. Preset/facing are captured on native26381 channel setup; changing GUI during Dive applies next setup. Added26381 to existing looping hit row: actual cast resolution snapshots live party positions once, matching Frog's position-capture stage.

Optional solver waits for all8 snapshot entries, native number markers and direction statuses, exact3/2/3 counts and unique spots. Plain second pair uses distinct W/E snapshot order; other plain groups use captured W/S/E prepositions; directional groups retain established direction mapping. Partial or duplicate claims produce no frozen personal assignment. Once ready, all8 spots freeze together. Our default live-claim block is preserved in the alternate branch without a snapshot requirement. Existing jump/tower event progression, current actual landing previews, tower timers, enumeration homes/CW flex, roster/manual role handling and cleanup stay shared. No automatic facing lock/movement hold from Frog was introduced.

Independent store migrates missing p3Preset default without resetting valid prior settings, including false toggles and saved facing. GUI under P3 hides the irrelevant custom-facing control while Frog mode is selected.

Isolated tests passed default Easthogg preservation, plain3/2/3 snapshot assignment, missing status and duplicate-position rejection, frozen stability after input movement, directional group mapping, native once-only snapshot capture, and next-Dive preset switching. Lua compile, bulk validation and exact readback passed. Native full-wave timing, later tower routes and Optifine persistence remain unobserved; not a replay pass. Next pull/reset initializes runtime61. Authoritative/published hashes matched.

## P2 ice-pair partner marker — 16-11-2026

Runtime62/settings validated, saved and read back. Existing scoped Sanctity/meteor updates establish the exact other player in the assigned ice quadrant; early prep uses canonical role pairing and final prey/quadrant assignments supersede it. Missing ready roster, unresolved prey assignment or non-unique quadrant withholds the marker. Following1.1y circle and thin line use established state in OnFrame, not proximity guesses or per-frame party scans. Actual25575 clears owned marker immediately; renderer also checks stormDone, death and expiry. P2 checkbox Mark my ice-pair partner is default-on, persisted independently while preserving prior choices. Existing ice destinations and meteor/tower assignments unchanged.

Lua compilation, bulk validation, exact readback and isolated normal-pair/prey-readiness/final-flex/duplicate-quadrant/opt-out/native-cleanup/no-reentry/expiry tests passed. Initial test fixture passed a shadowed function instead of the player entity; corrected fixture to TensorCore.mGetPlayer(), then all checks passed. Native following-marker visibility and assignment timing remain pending, not a replay pass. Next pull/reset initializes runtime62. Mapped source/destination SHA256 matched before publication.

## Earlier Strength spread arrow — 16-11-2026

Runtime63 and existing native NPC identity condition validated/saved/read back. Added3636/3637/3638 to one-time setup identity cache and existing looping actor-add cache. Existing content-ID lookup can therefore use cached untargetable actors before channel start. Retained all3 outer-position/facing readiness, live path and formation gates; no blind324s timer or guessed waymarks added.

Evidence: completed20261116-1639-968-9.txt selected from list_fight_logs and searched narrowly through MCP. All3 knights at outer positions/facing on322.672 warp_end->idle; actual25556 channels at324.188. This supports earlier availability, not a guaranteed display second in every pull. Actor readiness may still delay guidance. Scoped predictor was already active before324; timeline window was not the blocker.

Also corrected S.chargePathClear centreline edge: within0.05y of centreline can exit toward a valid outside endpoint; prior a*b<=0 rejected even starting exactly on the line. Existing endpoint-outside and moving-away checks remain, as do crossing prevention when already on one side and outside-to-inside rejection. This affects the existing Strength charge-route helper only.

Isolated test with charge knights deliberately omitted by filtered ContentID lookup passed: setup cache, inner-position rejection, pre-channel personal arrow from historical outer geometry, actual lightning resolved gate, centreline exit, side-to-side crossing rejection and lane-entry rejection. Compilation, bulk validation and exact readback passed. Native replay display improvement and exact earlier timing remain pending; no measured improvement claim. Next pull/reset loads updated runtime. Mapped source/destination hashes matched.

## P3 preposition/line handoff, P2 choices, 405 successor — 16-11-2026

Runtime64 and GUI validated/saved/read back. Both existing P3 presets retain their assignment rules. Actual jump casts26382/3/4 establish predicted tower centres using BossMod's source position +14y caster rotation for directional jumps, zero offset for plain jumps. Expected soaker order uses actual tower-hit stage. Predictions expire after8.5s, yield to actual26385 source/cast positions, and clear on native tower hit/new Dive setup. Assigned number3 players receive PREPOSITION FOR YOUR TOWER before cast bars; later predicted waves share the same mechanism. Forecasts do not create countdowns; first actual cast for that source starts one continuous timer. Invalid or ambiguous actual matches do not fall back to predictions. No matching tower retires stale prediction guidance.

Geirskogul route priority9 now exceeds drop8/tower7 and renders in world. Existing route sampling, line/in-out constraints and assigned-tower radius4.3 remain. If no safe objective-preserving endpoint exists, lower-priority jump/tower world guidance is withheld rather than pointing through a confirmed line. Own tower ring remains assignment information.

P2 Strength candidates: existing actual six-tower set and captured light-party bait heading must establish exactly3 towers on the personal side. Three small green circles show available choices; eligible non-tank unique proximity claims use the existing <=8y /2y separation rules, then require250ms stability before hiding someone else's position. Own position remains visible. Marked blue-jump players cannot claim until leap completion. Ambiguous/currently lost claims reappear; candidates clear if full six-tower wave no longer exists or expires. Does not change actual tower assignment/ready timing. Default-on P2 toggle Show unclaimed Strength towers added with independent settings migration preserving choices.

Sanctity last required orb criterion unchanged (existing nine-hit route completion). That event now clears old Sanctity state and calls its existing scoped update immediately to establish icePrep successor/partner, avoiding the next100ms scope pulse. Does not anticipate an uncleared orb.

Compilation, bulk validation/readback and isolated tests passed for early number3 prediction, native cast/source handoff and once-only actual countdown, visible priority9 dodge within assigned tower, actual tower cleanup; three P2 side candidates,250ms other claim hiding, own claim retained, blue-jump exclusion and tower resolution cleanup; same-event405 ice successor without advancing clock. Fixtures cache/levelling-authoring/test-dsr-p3-fixes.lua, test-dsr-p2-options.lua, test-dsr-405-handoff.lua. Native VOD/replay route/timing/visual checks remain pending. No performance or runtime pass claimed. Next pull/reset initializes runtime64. Authoritative/published SHA256 matched.

## P2 candidate visibility and assignment-aware immunity diagnostics — 16-11-2026

Runtime65, GUI and both existing immunity Lua gates bulk-validated/saved/read back. Candidate circles incorrectly depended on earlier Strength spread baitHeadings, unrelated to the later stack/jump orientation and sometimes absent. Replaced that gate with current st.h derived from actual tether knights. Rank all6 actual towers by projection toward the current stack axis: nearest3 for unmarked stack players, complementary3 for marked jump players. Require a clear >0.5y projection split; ambiguous geometry withholds candidates. Avoids losing the boundary towers that a strict half-plane test would exclude. Existing stable-claim hiding remains. Candidate circles now radius1.2 on terrain-following overlay rendering for visibility over raised trim. GUI explanation updated. Actual tower/meteor assignments unchanged.

Native20261116-1639-968-9.txt Conviction channels at339.079 provide actual six centres:91.515/108.485,91.515/91.515,112/100,108.485/108.485,100/88,108.485/91.515. Real layout used by isolated both-side test; prior simplified symmetric fixture missed the dependency/boundary issue. Candidates still require actual tower positions, not guessed pre-spawn geometry.

Knockback already distinguished inner/outer FIRST tower in runtime. Hardened both Arm's Length/Surecast conditions to call owned p2KnockbackAllowed: enabled toggle, live player, active unresolved Faith cast, known first tower, first tower >=7y from centre, own first tower resolved, matching current request source and1800ms pre-hit window. Inner first-tower players ride KB to the second tower; current proximity alone never selects immunity. Unknown/stale assignment and missing/expired KB clear cached requests; toggle off clears request. No direct Skill substitution or new ability requests.

Diagnostics use documented TensorCore.timelineLogToFile plus d, prefix [LPDU P2 KB]. Log decision/reason, allowed, toggle, first-tower source/radius, firstDone, playerRadius, msToHit and observedAction. Throttled to decision changes or2s; native7548/7559 is logged separately as observedAction, with current permission evaluated independently (a manual/other-profile cast is not proof our reaction was allowed). No request log is represented as successful immunity.

Isolated inner/outer, toggle off, stale source, first-hit readiness, diagnostic throttle, observed native ability, stale request cleanup and both real tower-side choice tests passed. Fixture initially omitted normal meteor.quadrants; corrected fixture then passed. Compilation, validation and exact readback passed. Native replay action timing, successful immunity/ridden KB, candidate visibility and later AnyoneCore text/TTS remain pending. Next pull/reset initializes runtime65; new gates safely fail closed until owned helper exists. Mapped source/destination SHA256 matched.

## User correction: KB follows current middle/outer position — 16-11-2026

Runtime66 supersedes runtime65's first-tower-radius policy. User explicitly means players CURRENTLY near the middle around430; all second towers are outer. Runtime request creation and both existing native conditions' shared owned helper now classify current player distance from actual KB source: <10y middle => no automatic immunity; >=10y outside => eligible with GUI enabled, known current assignment/source, own first tower completed and active1.8s request window. Earlier first-tower radius remains diagnostic context only, never the deciding inner/outer policy. Middle clears cached request; native condition rechecks live position before issuing the ACR request. It does not cancel an ability another controller already queued. Existing ridden-KB positioning guidance is retained for middle players. GUI label/help explains actual current-position rule.

Diagnostics retain [LPDU P2 KB], now report standing-middle / standing-outside decision and playerRadius relative to the actual KB source. No global callout or ACR changes. Isolated tests passed outer earlier tower + current middle denied/cleared, earlier inner tower + current outer allowed, movement into middle invalidating request,10y boundary, toggle off and log distance/reason. Compilation, bulk validation/readback passed. Native playback/ability timing/ridden KB remain pending. Next pull/reset initializes runtime66. Copied mapped source/destination SHA256 matched.

## VOD-confirmed P3 number3 handoff / P4 optional45% — 16-11-2026

Runtime67/settings validated/saved/read back. User clip20261116-1712-03.3880892.mp4 is40.1s; inspected representative frames and dense transition samples26–40s. Our default Easthogg is selected. Player4 has order3/forward, BossMod shows SpotW. At~36s first tower resolves; ~38s our guide wrongly recreates STACK NORTH before DROP3. Native20261116-1659-968-15 corroborates Player4 marker321 and first towers resolving636.818. This is a sequence bug, not a claim the observed west assignment or first tower was itself wrong.

Personal assigned tower completion now counts own soaks; number3 after first soak establishes a low-priority early jump-preposition guide. Outward line bait stays priority6 above early prep5; confirmed line route9 remains highest; active own jump placement remains8. Number3 no longer returns north after first jump wave. Line objective uses explicit jumpPlacement ownership rather than string prefix; allows a <=2.5y staging zone near the assigned third-jump point while confirmed lines are active, then returns exact point/facing after resolution. Existing line and in/out endpoint/path checks remain. Actual own jump finishes placement. Immediate owned tower-hit handoff establishes dive and generalP3 successors. Applies to shared pipeline for both presets, preserving their facing/assignment choices.

Isolated test reproduces order3 forward/west in clip: own first tower -> line bait -> checked nearby west staging -> exact west/east-facing jump -> completion, with no north-stack detour. Pass is isolated logic, not replay of changed code. Source evidence agrees with BossMod SafeSpots (third order stacks only before first3 jumps) and Frog third-order tower-to-placement staging. Native full sequence still pending, including other numbers/directions, duplicate events and practical paths.

Added P4 Tanks: east eye until45% option, defaultfalse and independently persisted via store migration. Only after personal gold/blue orb duties and before Mirage Dive phase, tanks can stay at actual east-eye actor11317 while alive/east/known HP>45%; at45% or below use prior west regroup. Mirage swap guidance takes precedence. No targeting or AutoSim mutation. Isolated off-default,60% east hold,45% west return and Mirage-priority tests pass. Native HP/handoff and Optifine persistence remain pending. Test fixtures cache/levelling-authoring/test-dsr-vod-p3.lua and test-dsr-vod-p4.lua. Next pull/reset initializes runtime67. Mapped source/destination SHA256 matched.

## Death conga display / repeated rings — 16-11-2026
- Runtime68: Warrior-relative transverse centre conga line and facing arrow before Doom; no invented personal conga rank. Requires ready roster and known Warrior axis. Ends on Doom, expiry, wipe/re-entry state reset.
- Ring cue ownership now deduplicates identical successive instructions in every Heavy Impact wave, rather than P2 Strength only. Next wave retains its announcement. Unrelated AnyoneCore text/TTS untouched.
- Exact saved readback and Lua validation passed; isolated repeated-wave/new-wave announcement test passed. Native replay visibility and 1108 callout check pending.

## Runtime70 P6/P7 comparison and current replay fixes —16-11-2026
See DSR-FROG-LPDU-P6-P7-COMPARISON-2026-11-16.md for exact decisions, retained explicit P7 choices, tests and native observations still required. Runtime70/GUI bulk validated, saved and exact readback verified. Published source hash verified. P2 native pattern evidence from completed log20261116-1836-968-18.txt corroborates charge sources. P3 in/out now stages safely and releases only after own resolved jump/landing, with native-hit transitions. No phase completion or native playback success claimed.

## Blue-marker tower preview —16-11-2026
Runtime71 excludes blue-marked players from early Strength candidate creation and rendering, including after leap; actual tower claiming/assigned arrow and countdown are unchanged. GUI hover explanation updated. Both Lua patches validated and exact readbacks matched. Source/destination hash matched. Native replay visibility and actual tower handoff remain unobserved; next pull/reset initializes updated solver.

## Trinity advance warnings / early Vow partner —16-11-2026
Runtime72 saved/validated/read back exactly. Trinity uses16 scheduled dsw1.0.5 times read through MCP, including1747/1751.1 absent from Frog14-entry table. Personal6s advance notice; move-in from2.2s with existing actual preceding-mechanic completion gate. Own-role windows evaluated independently so second-auto early warning is not blocked by unresolved first auto. Each warning/move cue once per index; native28065 retires matched schedule index and existing guide; no late rearm past final schedule. Scope idle outside relevant windows. Vow partner follows actual assigned holder/receiver at<=10s, only for those two; immunity/dead/identity checks; movement remains last3.7s; nativepass clears partner. Isolated tests cover thresholds including floating point2.2 boundary, safety gate, repeated pulses, actual hit cleanup, overlapping own warnings, final pair and Vow nonparticipants/early vs movement windows. Native replay timing, actual-hit repeated delivery, ring visibility, TTS and timeline sync observations pending. No runtime playback pass claimed.

## WB1 chosen-anchor test option and dragon HP —16-11-2026
Runtime74 and GUI bulk validated, saved and exact readbacks matched. New P6 chosen G1 anchor option defaults false; independent settings migration preserves prior values. G1 candidate waits for both casts/all6 cones, both paired tethers stretched, arena bounds and other breath/fixed-cone/tankbuster clearance; stable400ms within0.35y before freezing position. Rechecks confirmed hazards and latches fixed fallback if an accepted point becomes unsafe. Checking never publishes a green move destination. G2 actual partner-follow behavior retained. Fixed triangle remains default; option can be toggled to rearm captures. This validation covers present geometry, not future player movement or proven native reliability.
Separate HP window defaults on with P6 toggle; actual current/max HP sampled250ms, both percentages, percentage-point gap, higher HP highlight. OnDraw only, persists closed/off state, works with settings hidden; no targeting or rotation changes. Hides outside active P6/when both dragons dead. Tests passed for candidate readiness/stability/holding, hazard and short-tether/outside rejection, off/on reset, G2 exclusion; HP percentage/gap/high selection,250ms cache, inactive/off/close guards; Trinity/Vow regression. Native replay chosen-position stability/fallback, cone margins, window visibility/moving/close persistence and Optifine persistence remain unobserved. Updated runtime initializes next pull/reset. Mapped copy SHA256 matched.

## EU preset correction / tower assignment / blue-viewer clutter —16-11-2026
Runtime75 and GUI bulk validated, saved and exact readbacks matched. Fresh Frog GUI source maps LPDU to Easthogg choice2, EU sets LPDU; user screenshot corroborates. Earlier Westhogg interpretation was wrong and the main comparison report has been corrected. Removed the optional frozen/Westhogg preset, its solver/snapshot path and west-facing control; migrated removed facing/preset preferences out of the settings file while preserving unrelated preferences. P3 is EU Easthogg only.
Native log20261116-1844-968-20.txt at634.424 has first towers atS(100.068,107.198),E(107.465,99.883),W(91.551,100.040);636.898 Player4 actually soaks east. Saved settings already showed east0,p3Preset0, so preset cannot be claimed as the sole cause of the screenshot. Assignment now matches explicit physical EU side from direction/claimed lane; an actual wave suppresses fallback forecasts if the assigned actual side is missing/ambiguous. Transition-based [LPDU P3 Tower] logs order/direction/side/source/predicted/coordinates for replay verification.
Separate confirmed forecast error: at640.462 backward helper heading-2.078 differs from target heading1.540. Old helper-facing+14 predicted the wrong location; signed target-facing-14 predicts~92.38,91.63, matching the later actual west tower92.399,91.540. Forward forecasts likewise use target facing+14; missing target withholds forecast. This fixes a demonstrated prediction formula, but the reported first-wave arrow still needs updated native playback to establish resolution.
Tank tether-holder circles are hidden only when the local P2 Strength viewer has a blue marker; other viewers still see them, and cone hazards remain. Tests passed for first actual east tower, old facing ignored, actual-wave no-forecast fallback, signed backward geometry, blue-only marker filtering, plus prior P3 VOD/Gnash, Trinity/Vow and WB1 option regressions. Native replay graphics/side selection and transition diagnostics remain pending; no phase completion claimed. Next pull/reset initializes updated runtime. Mapped hash matched.

## Easthogg arena-axis correction — 16-11-2026
Live replay confirmed local status 2757. Runtime76 uses the current local direction debuff before choosing a tower and projects directional previews along arena east, withholding them if east facing is unconfirmed. Actual tower matching remains relative to arena centre. Isolated check selected east with west player position and stale forward direction. Saved readback and published copy hash matched. Native replay confirmation pending after reset.

## P2 blue jump cue and optional arrow — 16-11-2026
Runtime77 and GUI bulk validated and read back. Personal marker cue deduplicates the later position update. Optional preview defaults off and holds the nearest clear available spot until invalidated. Mapped copy hash verified. Native replay checks pending for marker delivery, spot claims and cleanup.

## P3 post-jump line dodge — 16-11-2026
Runtime78 prefers the north regroup area after a confirmed landing when there is no pending tower or jump placement. The existing line and Gnash route checks apply. New line casts invalidate the cached route. Isolated normal-update cases passed for clear north, blocked north fallback and expiry. Saved readback and copy hash matched. Native replay verification pending.

## P4 chain cues and partners — 16-11-2026
Runtime79 uses exact LPDU roster orb pairs, marks both sides of each Mirage handoff, confirms swaps from both exclusive chain colors, and distinguishes orb success from failure. Isolated roster pair, incomplete swap and Mirage completion cases passed. Saved readback and copy hash matched. Replay confirmation pending.

## Healer-only Rewind marker — 16-11-2026
Runtime80 limits the green Haurchefant circle to healer jobs. Validated and read back, with matching published source hash. Native visual verification pending.

## P5 Wrath cone announcement — 16-11-2026
Runtime81 uses one cast-owned announcement for the cone bait and keeps the local position draw quiet. Duplicate cast delivery is gated in Wrath state. Validated and read back with matching published hash. Native replay audio check pending.

## P5 Wrath donut and spreads — 16-11-2026
Runtime82 assigns both native Chain Lightning targets separated positions inside Empty Dimension and keeps the party behind them. Rotates the formation if known puddles block it and withholds blocked movement. Isolated north spread, south group and blocked floor cases passed. Native replay pending. Log 20261116-1926-968-23.txt confirms the shared 1050.764 resolution and Quaga at 1057.432. Liquid Heaven ground effects are persistent and exact despawn was not established, so existing cleanup was retained.

## P5 open conga prepositions — 16-11-2026
Runtime83 shows four open spots per half of the Warrior-relative line before Doom with a central facing arrow. Actual player positions determine conga order. Validated and read back, published hash matched. Native replay visibility and handoff pending.

## P5 conga occupancy and lineup editor — 16-11-2026
Runtime84 and GUI validated and read back. Free lineup hides occupied slots and restores them when vacated. Optional configured preposition uses saved drag-to-swap roster order with R1 MT H1 OT M1 H2 M2 R2 as editable starting values. Post-Doom order still uses observed positions. Isolated occupation, vacancy and configured order cases passed. Native GUI drag and replay visibility pending. Published source hash matched.

Configured conga default updated to M1 MT H1 OT M2 R2 H2 R1 as requested. Existing saved order is preserved. Runtime and GUI default readbacks and publication hash verified.

## P5 twister and cross handoff / P6 breath and Wroth preview — 16-11-2026
Runtime87 saved and read back. Removed stale conga hold speech and clear the spread guide on native Lightning. Cross knockback bypasses missing conga rank only for a confirmed non-Doom pair with observed relative order. Breath keeps the clear destination when its path is temporarily blocked. Wroth uses observed fourth Scarlet Price plus the dragon lane, clears opening guidance at first Akh Morn hit or cast deadline plus 500 ms, and keeps normal follow-up pacing. Isolated cross, Lightning cleanup and four-orb/expiry checks passed. Native replay remains pending.

- 17-11-2026: Added P2 meteor tower side preference. Existing middle/right/left retained as default; middle/left/right selectable. Maximum separation remains first, preference breaks equal choices. All six settings initializers migrate the new persistent field. MCP readback and isolated side/separation checks passed. Replay and restart persistence not observed.

- 17-11-2026: New/unset meteor priority defaults to middle-left-right; saved settings retained. Eyes finds blue orbs by side/N-S and explicitly calls move in once grown. Tank LB3 reminder role-gated. Readback and isolated Eyes/default checks passed. Native replay and restart persistence pending.

- 17-11-2026: Added once-only blue-orb next-step cue for confirmed red-chain H/R after gold; transition diagnostics throttled. Removed exact requested finish-eyes, lower-Charibert and finish-spear calls. MCP/syntax readback passed. Native call sequencing and subsequent unrelated text/TTS checks remain pending.

- 17-11-2026: Might behind-boss instruction now owns a sequence-level announcement latch. MCP syntax/readback passed; native repeated-hit and later call checks pending.

- 17-11-2026: Strength tower assignment remembers prior personal assignment for this mechanic and suppresses generic preposition fallback after contention. MCP syntax/readback passed; native contested/reassignment and next-pull reset observations pending.
- 19-11-2026: Verified removal of four Raidwide – Mitigate callouts from runtime setup. Preserved AoE timers, Eyes enrage, and mitigation logic. Replay audio verification pending.
- 19-11-2026: Verified removal of six raidwide countdown paths and deferred Strength personal tower callout. Preserved the assigned tower draws and enrage cues. Replay audio verification pending.
- 19-11-2026: Verified the Ultimate End mitigation callout was removed. Replay audio verification pending.
- 19-11-2026: Validated and read back removal of the P3 Nidhogg enrage callout and timer. Replay verification pending.
- 19-11-2026: Validated and read back removal of the Haurchefant healing/spear callout and Pierce timer. Replay verification pending.
- 19-11-2026: Verified Liquid Heaven ground circles no longer enqueue standalone 22-second countdowns. Log sample placed five drops at 1043 to 1048; Quaga at 1056.894 clears hazard draws. Replay check pending.

- 2026-11-19: Blue jump optional nearest-spot arrow can guide out of a hazard at the starting position, still checks the destination and avoids crossing other hazards, and reuses live 250 ms claims to choose the next nearest route when a spot is taken. Removed immunity announcements; kept the Death ride instruction. TensorCore validation and read-back passed. Replay pending for early multi-spot arrow, claim handoff, and immunity callout removal.

- 2026-11-19: Removed Eyes bleed heal announcement and redundant post-swap blue-orb cues. Wait and soak instructions now follow orb availability and the existing guide. TensorCore validation and read-back passed. Replay pending for the post-swap transition.

- 2026-11-19: Removed the duplicate blue-orb success callout at the Mirage Dive handoff. TensorCore validation and read-back passed. Replay pending.

- 2026-11-19: Removed redundant Mirage Dive chain-swap completion cue and replaced the west fallback with Go west. TensorCore validation and read-back passed. Replay pending for the chain handoff.

- 2026-11-19: Added an opt-in P7 Trinity countdown using the existing personal schedule. TensorCore validation and read-back passed. Replay pending for timing, placement, and settings persistence.

- 2026-11-19: Corrected the requested countdown to P1 Charibert Brightwing and restricted physical ranged Holiest Hallowing prompts to the second cast window. Validated and read back; replay pending.

- 2026-11-19: Added one guarded Head Graze attempt at second Holiest Hallowing. TensorCore validation and read-back passed. Replay pending for active cast state at event delivery and action acceptance.

- 2026-11-19: Suppressed meteor route narration while preserving route arrows and spacing warnings. TensorCore validation and read-back passed. Replay pending for a blocked-to-clear transition.

- 2026-11-19: Added personal P3 directional dive facing and landing previews, plus opt-in Hard Lock Face for actions that would turn the player. TensorCore validation and read-back passed. Replay pending for all three numbered dives, misplaced bait handling, and lock release.

- 2026-11-19: Added native Stop All Actions and Resume All Actions to the opt-in directional dive lock, with owned wipe cleanup. TensorCore validation and read-back passed. Replay pending for stop/resume ordering and release on hit, timeout and wipe.

- 2026-11-19: Post-Strength Ascalon's Might cone and rear arrow follow live Thordan facing through three confirmed hits. Suppressed predicted per-hit countdowns for this set. TensorCore validation and read-back passed. Replay pending for late turns.

- 2026-11-19: Explicit one-time P4 gold/blue soak cues at readiness, with higher guide priority. TensorCore validated and read back. Replay pending.

- 2026-11-19: Moved the P1 beam guidance and claim spots from 7.5 to 8.5 yalms on both sides, preserving angles. TensorCore validated and read back. Replay pending.

- 2026-11-19: Clear P5 conga on Deathstorm or first Doom. P3 second-dive drop guidance uses Z 89.5, corroborated by Nov 16–17 native hit positions. TensorCore validated and read back. Replay pending for facing-lock acquisition and Doom handoff.

- 2026-11-20: Added directional dive decision, hit and native action diagnostics. Validated and read back. Replay pending.

- Revisions 129-130 map Faith Unmoving symbols to the supplied diagram, rotated to Guerrique-relative north, with a 3-yalm setup and 19-yalm intended landing. 64 isolated rotation and symbol checks passed. Late P2 Broad Swing follows Thordan until its visual cast resolves and the first actual cleave anchors the remaining cone sequence. Two logged direction sequences matched within 0.002 radians. Both revisions validated and read back. Native replay confirmation remains pending.

- 21-11-2026: Added default-off P2 meteor spacing circles using the route's 5.5-yalm clearance around confirmed Holy Comet spawns. Six saved Lua projections verified. Isolated checks passed for active, disabled, complete and expired runs. Pull 10 cursed layout replay and settings persistence remain to be verified.

- 21-11-2026: Matched Holiest Hallowing prompts and R1 Head Graze to log 20261120-1903-968-1 order: Paladin first, Dark Knight second, Strife Head Graze third. Added source and duplicate delivery gates. Lua checks/read-back passed; replay timing and Head Graze acceptance pending.

- 21-11-2026: Newer unfiltered logs 2141 and 2007 show Strife Head Graze on cast two, with the 2007 OT also trying the same cast later. Restored MT/R1/OT order while retaining strict Adelphel/R1 and duplicate gates. Read-back passed. In-game verification pending.

- 21-11-2026: Matched screenshot to 25564 in 2153 raw log and hid owned red cast circles/debug labels for Strength blue-marked players only. Retained hazard state, towers, and other draws. Gate checks and MCP read-back passed. Replay visibility pending.

- 21-11-2026: Made blue-only Strength Collapse circle suppression opt-in under P2. Saved/read back all settings sources. Default-off, blue, non-blue, and expired state checks passed. Replay and restart persistence pending.

- 21-11-2026: Removed the P2 ice-pair partner checkbox and made existing assignment guidance unconditional. Previous opt-outs no longer affect the marker. Syntax and exact read-back passed. In-game visibility pending.

- 21-11-2026: Removed the opening Wrath Middle guide and its callout while preserving state initialization. Syntax and exact read-back passed. In-game verification pending.

- 21-11-2026: Added default-off P4 personal Mirage Dive countdown using next-wave ring eligibility and observed 01:35 log cadence. Own 26820 clears the text. Pure of Heart drop marker now stays at the assigned spot with the direct arrow gated by hazard clearance. Lua validation and exact MCP read-back passed. In-game timing and Skyblind blocked-route visuals pending.

- 21-11-2026: Liquid Heaven calls on a close confirmed personal drop or consecutive matches. Removed only the spread-position callout. P5 renders the assigned landing independently and recovers ambiguous circle snapshots using verified Doom-spread sides. Added transition logs for assignment availability. Isolated bait/circle-recovery checks and saved read-back passed. Screenshot confirms the old prediction-only case; new behavior pending replay.

- 21-11-2026: Silenced the northward Geirskogul guide announcement while retaining its draw and the native Dodge lines cue. Lua compilation and saved read-back passed. Replay at 661 pending.

- 21-11-2026: Updated the P4 Go west callout to Go middle, with draw geometry preserved. TensorCore read-back passed. Mirage Dive timer may persist after the final wave (reported at 818, latest reviewed final hits 814.956 and 815.140). Timer patch pending because live TensorCore MCP was unavailable.

- 21-11-2026: Revision 144 bounds the personal Mirage Dive timer to the four observed waves, anchors to the first actual hit when available, and clears on own hit or the final wave. Lua checks confirmed wave four estimate 814.999 against recorded 814.956/815.140, plus missed-batch and inactive cases. Saved MCP read-back passed. Native replay pending.

- 21-11-2026: Revision 145 adds a once-per-Wrath personal Chain Lightning spread cue independent of route availability. Validation and exact read-back passed. Native timing pending.

## 22-11-2026 - flags fix
In the Runtime setup action S.labelOwnedDraws (debug labels, only when debugLabels is on) used 'flags' for the P4 blue-orb outline before any local existed; added local flags=Argus2.RenderFlags.FLAG_RENDER_UI at the top of that function (saved source edited directly with a backup; reload the profile in Minion). Published to DSR\Lpdu draws(beta).lua. Pending: check the outline when debug labels and the P4 blue trigger are enabled.

- 27-11: P5 Ascalon's Might (~1070-1080): removed the 'BEHIND BOSS - TANK CLEAVES' guide draw and callout for non-targets on user request (setup Lua updates.might, gated on S.p5; P2 unchanged; tank mitigate call and cleave danger draw kept). File edit with profile switched away and back; loads and compiles. Replay check and publish pending.

- 27-11: P5 Death of the Heavens: new reaction marks the warrior (visible Ser Guerrique 3641/12637): green circle, short arrow toward them and 'WARRIOR - FACE' label for 20 s from the 27538 call. Replay check and publish pending.
- 27-11: Warrior marker: arrow removed on user request (circle and label only).
- 27-11: Warrior marker was on the wrong knight (Guerrique); now Ser Grinnaux 3639/12602 (user: the one near waymark 4; live at 91.5,91.5). Note the profile's P5 north still comes from Guerrique's Heavy Impact (25558): unchanged, ask if wrong. Replay check pending.

- 27-11-2026: P5 Death warrior marker label: removed a stale 'WARRIOR - FACE' text left on Ser Guerrique; the reaction now removes its own old label before labelling Ser Grinnaux. Pending replay check. Not published.
- 27-11-2026: P5 Death configured conga: new '[LPDU DSR] P5 Death - all conga spots' (OnFrame, 05cc9a8e) and '... conga role labels' (OnDraw, 447e716d): 8 rings + labels, own slot green. Free-conga mode unchanged. Pending replay check. Not published.
- 27-11-2026: P6 Wyrmsbreath cones (file edit in Runtime setup): fire (194) green, ice (195) blue, own cone white outline; standing in another cone turns it and own cone red; partner cone now shown in its colour and never triggers red. Glowing fixed cones unchanged. Compiles; pending replay check. Not published.
- 27-11-2026: Published UltimateDraws 87c5b92 (P5 behind-boss cleave removal, P5 warrior marker, conga spots/labels, P6 breath cone colours). Replay checks above still pending.
- 27-11-2026: P5 Wrath (1042) own protean bait cone now has a white outline (file edit in Runtime setup). Compiles; pending replay check. Not published.
- 27-11-2026: User: conga showed only own spot. Cause of the two separate reactions not showing NOT established (no Lua errors in log). Moved 8 rings into S.draw's configured-conga block and labels into S.drawConga (called by Strategy settings OnDraw); deleted reactions 05cc9a8e and 447e716d. Compiles; pending replay check. Not published (published 87c5b92 still has the non-working version).
- 27-11-2026: P6 breath cones: fill alpha +about 5 points; first Wyrmsbreath only: ring per player in a tether cone, green = exactly 1 fire + 1 ice, red otherwise (incl. single hit). Compiles; pending replay check. Not published.
- 27-11-2026: Bug fixed: every 'rect' danger draw passed the rectangle midpoint to addRect (which takes the near end), shifting all line AoEs half a length forward (P3 Geirskogul, P5 lines/tethers, P6 wings/Cauterize/Hot/Wroth crosses). Also added early Cauterize lane for first Hallowed Wings from Nidhogg's dive position. Compiles; replay check pending for P3/P5/P6 lines. Not published.
- 27-11-2026: Runtime setup revision 145 -> 146. Earlier file edits today kept 145, so a running pull kept the old closures until a rewind/wipe. Bump the revision with every setup Lua edit. User's 1264 screenshot showed the old rect placement.
- 27-11-2026: Wroth Flames previews: next 3 orb crosses in spawn order + Hraesvelgr Cauterize lane before cast (wave size 3 is assumed; log only covered the spawn). Optional P6 'Akh Morn: green safe area (subtractive)' (p6AkhSubtractive, default off). Setup revision 148. Compiles; pending replay check. Not published.
- 27-11-2026: P6 danger draws clipped to the square arena (79..121) with a per-frame occlusion channel (revision 149). Other phases not clipped (arena shapes not verified). Compiles; pending replay check. Not published.
- 27-11-2026: P5 Death knockback spots missing: log 20261127-1912 showed dooms=5 (symbols=8, warrior ok), only 4 Doom buffs. Deathstorm hitTargets is now filtered to party members; KB log line adds doomIds. Fifth entry assumed to be a non-party id, unconfirmed. Revision 150, compiles; pending replay check. Not published.
- 27-11-2026: P6 breath cones: new slider 'Breath cones within yalms (0 = all)' p6BreathRange, default 6; own and partner cones always drawn; hit rings and red logic unchanged. Revision 151, compiles; pending replay check. Not published.
- 27-11-2026: P6 breath hit rings now follow p6BreathRange too (self and partner always, 0 = all). Revision 152, compiles; pending replay check. Not published.
- 27-11-2026: Occlusion clip of P6 line AoEs did not hold (user screenshot at 12:21); replaced with S.clipRect geometry clip (axis-aligned rects fitted to 79..121). Clip maths tested in client for 7 cases. Circles not clipped. Revision 153; pending replay check. Not published.
- 27-11-2026: P6 line AoEs are progressive ('fill grows to hit', user choice): alpha 0x18 to 0x70 from first draw to expiry; previews stay faint. Circles unchanged. Revision 154, compiles; pending replay check. Not published.
- 27-11-2026: Removed the early preview of the centre (100,100) orb cross on user request; other early crosses and its real cast draw remain. Revision 155, compiles; pending replay check. Not published.
- 27-11-2026: P6 breath cones: element mapping verified against log tethers (Nidhogg=fire/194=green, Hraesvelgr=ice/195=blue). First breath: cones no longer turn red when the player is in exactly 1 fire + 1 ice cone. Revision 156, compiles; pending replay check. Not published.
- 27-11-2026: Removed the early Hraesvelgr lane (p6HraePre) and restored the centre orb's early cross (user choice). 'Debug: label LPDU draws' now gives danger draws readable names placed on the drawn area, one per cross. Revision 158, compiles; pending replay check. Not published.
- 27-11-2026: Breath cone model checked against log 20261127-1912 damage (1230.084): 20-degree cones give 1 fire + 1 ice for all six players and for the 1235 screenshot spot, matching damage. So revision 156+ should show no red there; screenshot at 7:58 predates that load. On-screen check still pending.
- 27-11-2026: P5 KB still unresolved: logged doomIds held 4 real ids plus an invalid one (1.844674407371e+19). Invalid ids are now removed before counting (revision 159). Replay check pending. Not published.
- 27-11-2026: First breath: both cones containing a player with exactly 1 fire + 1 ice now draw green (stronger fill/outline; own keeps white outline), for any player; red still wins. Revision 160, compiles; pending replay check. Not published.
- 27-11-2026: First breath cone colours: exactly 1 fire + 1 ice = green; any other overlap of 2+ cones = red (e.g. 2 ice + 1 fire), for any player; single cone = element colour. Revision 161, compiles; pending replay check. Not published.
- 27-11-2026: Removed all early orb cross previews in Wroth Flames (user request); crosses draw once they cast. Revision 162, compiles; pending replay check. Not published.
- 27-11-2026: Published UltimateDraws b73a32d (all DSR changes up to setup revision 162). Replay checks listed above remain pending unless confirmed.

- 27-11-2026: optional P6 Pyretic auto-stop (toggle p6PyreticStop, off by default; reaction 66f89aa5). Stops 1s before Boiling 2898 expires or while Pyretic 960; own hold _G.DSR_P6PyreticHold. Local only. Pending replay: 960 never appeared in 3 local logs with 2898; verify stop, resume and death release.
- 27-11-2026: P6 Pyretic toggle published (user approved). Replay check still pending.

- 27-11-2026: P5 Death warrior circle/label (0389a3da, DSR\Lpdu draws(beta)) moved from Grinnaux (3639, left at jump) to the Heavy Impact knight (3641) once visible 8-10y from centre. Basis: log 20261127-2015-968-3 (spawn 108.5,108.5 at 1080.1; landed 109,100 at 1089.7) and a teammate report. Replay check and publish pending.
- 27-11-2026: Warrior marker change also saved in the authoritative dsrreactions\lpdu strats (identical file hash) and published on user instruction. Replay check pending.

- 29-11-2026: P6 debuff fallback: S.p6PollDebuffs reads 2758/2759 (during Wroth) and 2898/2899 (after Wroth, until Touchdown) off the roster every 250ms, since the debug logs never show these source-less debuffs; the buff event still works first. Setup revision 163. Compile + mock tested; replay check pending (confirm TensorCore.getBuff sees them). Fire/ice timing after Wroth is assumed (no log reaches it). Local, unpublished.

- 29-11-2026: P6 debuff fallback published as d42e0b5 at the user's request before replay; replay check still pending.

> 29-11-2026: DSR AutoSim (DSR\ -> UltimateDraws DSR\, copied over AA\ which the last pulls loaded): prepull Thordan target/TN/dash, countdown-cancel record, Reaper-only DoT blacklist for Spear of the Fury (11320). Pending countdown and in-fight check.
## P2 Strength of the Ward Mercy movement

- Local DSW LPDU changes use Thordan-relative stack points, group 1 north and group 2 south. The existing Hold Your Spot override is retained. Generic Heavy Impact Move In is suppressed while Strength Mercy owns guidance. The shared dodge waits for all eight locked cone headings and checks each live member's path against cones, the active ring, and charges before placing a marker.
- Replay-check the pull near 335 (all helper channels at 335.300, cone impact at 336.926), both groups, blocked-ring behavior, incomplete roster or cone data, and arrow cleanup. TensorReactions validation and readback passed. Publication pending.

- Darkened the P2 Strength tank tether-holder ring from light blue to a deeper blue at the same opacity. Saved readback passed. Check contrast in replay.
- Local P3 DODGE LINES callout now requires confirmed participation in the preceding Geirskogul bait setup via the local player's tower or enumeration hit. The cue is consumed once per wave. Hazard and dodge guidance still renders independently. Replay-check a baiter and a non-baiter across consecutive waves.
- P3 Geirskogul hit now clears the cached dodge point immediately. The guidance window is recomputed from any still-pending lines, and ends at the final hit or the recorded deadline. Replay-check simultaneous and staggered lines.
- P4 Eyes Wait for Gold Pair now uses the same assigned pre-orb staging point as Wait for Blue Orb to Grow. Verify both sides and light parties in replay.
- Added local P1 Dave south puddle lol toggle, off by default. It redirects the second Pure of Heart Skyblind wave to (83.6, 102.8), based on the two drop snapshots near 929 in the 19-12 log. This matched pull labels the droppers Monk and Reaper. Verify wave selection, clear path and cue in replay.
- The Dave toggle uses the same Pure of Heart handler in opening P1 and the rewind. Opening P1 logs near 229 also show second-wave puddles at the southwest spot, including (83.12, 103.04) and (82.99, 103.50) in the November 16 16-12 log. Replay verification with the toggle enabled is pending for both occurrences.
- Local P5 Wrath cone bait no longer draws the green personal destination circle during Bait Your Cone – Keep Apart near 1043. The live cone previews and callout remain. Saved readback passed. Replay-check the visual result.
- Local P5 Doom Anchor – Bait Circle callout is latched per Death of the Heavens so a temporarily blocked and recreated guide cannot repeat the cue. The destination still updates. Verify exactly one callout in replay.
- Local P6 Swirling Blizzard (27960) remains on the Moogle draw blacklist. Its custom 20–35-yalm donut is disabled and retained in the profile by request. Saved readback passed. Replay-check that the telegraph stays hidden.
- P6 Hallowed Plume splash prediction is now a light-blue 10-yalm preview with an off-by-default persistent toggle. It reuses the existing closest/farthest target prediction from Hallowed Wings and clears on 27945. Verify both variants and toggle persistence in replay.
## DSR LPDU publication — 30 November 2026

- Published the pending P1–P6 changes in UltimateDraws commit `e4ca8de`. The copied profile matched the live source SHA256 and remote main matched the commit. The individual replay checks remain pending.


## 30-11-2026 - P1 Shining Blade subtractive option (runtime revision 164)

- P1 menu checkbox `p1BladeSubtractive` (default off): green r22 arena, unexploded Bright Flares cut at r9, plus active `S.danger` shapes (Execution not cut for its target). File-level edit (user approved), 138 snippets compile, mock draw test passed.
- Pending replay: rendering, flare removal timing, checkbox persistence.

## 30-11-2026 - Sanctity floor, Dave spot, option saving (runtime revision 165)

- Sanctity charge lanes now retire on 25570 (was only wired to P1's 25294).
- Dave south puddle moved from (83.6,102.8) to (89,107.3), user choice 'south edge, past Charibert'; still second Skyblind wave only. Spot is near the later bait positions (87/91,107): check in replay.
- Settings store guard p1OptionsV1 so daveSouthPuddle and p1BladeSubtractive are saved (confirmed in Settings\DSR-LPDU.lua).
- Pending replay: Sanctity floor, new Dave spot.

## 30-11-2026 - P2 Strength mercy stack side and dodge dropout (runtime revision 166)

- Mercy stack side follows the group's spread spot (`strengthState.groupSpot`); east/west or no spread data keeps G1 north / G2 south.
- Strength cone dodge keeps the destination circle (no arrow) when the path check fails, instead of removing it.
- Mock tested. Pending replay. The user's 'draw disappeared' was not positively identified.

## 30-11-2026 - Defaults on: blueJumpArrow, p1BladeSubtractive

- Both default true in all default lists and GUI; saved values are preserved (no migration, so users with a saved false stay off).

## 30-11-2026 - P1 Aetherial Tear circles (runtime revision 167)

- 9y outline circles on tracked tears (ContentID 3293), as BossMod (its radius is marked TODO verify). Shown while tracked (45s from spawn).
- Fixed the P1 subtractive base from a r22 circle to the 44x44 square arena and cut the tears out of it.
- Mock tested. Pending replay: circle size against the clouds, lifetime.

- Revision 168 (user request): tear tracking shortened from 45s to 40s after spawn (circles end about 1:25 and 1:32). Pending replay.

- Revision 169 (user): Dave puddle option applies to all four Skyblind waves, drop at (89,92.7) (logged BRD/PCT drops at 88.9,92.4). Replaces the second-wave-only south-edge spot. P1 only; rewind arena is still gated off. Pending replay.

- Revision 170: P3 tower soak also counted when the player is within 5.2y of the tower at 26385 (tower expiry preceded the hit by 0.23s and cleared diveChosen; hitTargets unreliable). Mock tested with the user's 646.8 positions. Pending replay.

- Revision 171 (user): removed the P4 personal Mirage Dive countdown and checkbox (targets are not predictable). Target circles remain. The p4DiveTimer saved key is left unused.

- Revision 172 (user): Wrath puddle bait call after one Liquid Heaven (player <=2y from it, everyone else >=2.5y farther); no hitTargets, no first-two-waves limit; text 'YOU ARE BAITING PUDDLES - KEEP MOVING'. Mock tested. Pending replay.

- Revision 173 (user): P5 Death conga - in the 30-11 pull the line formed about 1.2s after Deathstorm, so no order was captured. Line capture and the conga spot circles/labels now stay open up to 2.5s after Deathstorm while no order is known (S.lineupOpen). File-level edit, compiled; capture replayed from logged positions (captured at 1093.4). Pending replay from the pull start. SHA256 9AED3936E3706B48A164FC981EE97279E86228A5258F5E5FD780E290084BD762
30-11-2026: pushed deb1f2d..87b8aa0 to origin/main (user approved).

- Revision 174 (user): P5 Death 'INTO CLEARED RING - DOOM ANCHOR' shortened to 'INTO CLEARED RING' so 'Doom Anchor' is not called twice. Compiled; pending replay. SHA256 EABD29B4AC90F5FAAA192AEF699BB2CA4F087FC81F73F1E6C0C73CE9A3B710DE
30-11-2026: pushed dd0a4da to origin/main (user approved).

- Revision 177 (user): Death of the Heavens partner ring (d.partner) now clears when the player's chain (tether type 9) disappears after the knockback, or 4s after it if no chain is read (S.releaseDeathPartner); it used to stay until the 70s state expiry. Removed the P5 'ENRAGE - FINISH THORDAN' callout and its countdown. Compiled and mock tested; pending replay from the pull start. SHA256 F6E501827F282A95D96F07460C8EF261EA81E6FD47D6C998DA49850E85269EDF
30-11-2026: pushed 6c1eb2f to origin/main (user approved).

- Revision 178 (user): the Akh Afah guide circle (standing spot) uses lighter green 0x8899FF99 so it differs from the 4y stack circle. Compiled; pending visual check. SHA256 F8CBD4ADE55D13EE0B44FFACD3D5B79C7784D725B296E66ED50B4CDF5078E6BE
30-11-2026: pushed 34a2307 to origin/main (user approved).

- Revision 179 (user): 'MIDDLE - PREPARE WINGS' shortened to 'MIDDLE'. Pending replay. SHA256 92A80B5451438E08ABBE146F07FB7AB48E14B58D763A096E7BDC45C42D72066F

- Revision 180 (user): added 27974 to the Moogle blacklist and an own green 6y stack circle on the Akh Morn target (AOE entry: type 2, length 6, attached to target), cleared after 4 hits. Puddle guide calls ('STACK - BAIT AKH MORN', 'MOVE TO NEXT PUDDLE SPOT') now speak once per Wroth Flames; WAIT states are silent (the guide was cleared on each hit and re-announced). Compiled only; pending replay from the pull start (blacklist writes in the first 30s). Other callout sources during ~1298 not verified: callouts are not logged. SHA256 EEAE20A45E9023C5AB28F6D49417D81549697CB7C98602943B74E07F89167862
30-11-2026: pushed b9c9968 and 795b7f0 to origin/main (user approved).

- Revision 181 (user): Hallowed Plume light-blue 10y preview always on; checkbox removed (saved p6PlumePreview key unused). 27945 Hallowed Plume added to the Moogle blacklist; assumed the red preview is Moogle's (no AOE entry for 27945 in the 27-11 log). Pending replay. SHA256 B858C7CDCB1E1A2F834B5010FB9AAA61F9CD9B84385E46EE41FE5981F15BFF4B
30-11-2026: pushed 49a3cdd to origin/main (user approved).

- Revision 182 (user): P2 Strength 'SPREAD' (Lightning Storm cast) and 'SPREAD - AVOID CHARGES' guide no longer both speak: whichever comes first suppresses the other for 12s. Draws unchanged. Compiled; pending replay. SHA256 2839E68016595BA68905D02271DD4AF2CEBED560293BF32EA3BD71F7969BB02A

- Revision 183 (user): P3 jump standing spot (jumpChoices circle/label and the dive guide circle) hidden while the player is within 1y of it; returns if they step off. Guide text and facing hold unchanged. Compiled; pending replay. SHA256 065775ABB4C5750DBC0E56DE378B60B9F8828BCA4F1AC42491FF252F8774E7BC
30-11-2026: pushed 9c75316 and f10a532 to origin/main (user approved).

- Revision 184 (user): P2 Strength Ascalon's Mercy stack step: when the route to the stack crosses an earthquake ring, 'WAIT FOR RING' was spoken every 1.2s with all guides cleared (no draw). Now a hold guide at the player's spot (no arrow) is shown and spoken once per Mercy. Compiled; pending replay. SHA256 09A6F0A8C339784CA5389C28342117DA1DC70A05F99856DDDEA3A9B5CDEBD803

- Revision 185 (user): Dave option drop spot per Skyblind wave = north (89,92.7) or old south (89,107.3), whichever is farther from puddles (25370 positions recorded during Pure of Heart); north on ties. Choice fixed per wave. Compiled, choice mock tested; pending replay. SHA256 42EA4379973FA7E9CE31A24DE7B28AF00770C457B788A00402C6CA0A04515681
- P2 near 330: the Strength-specific Mercy branch now preserves Move In to the cleared ring center when the group stack path is blocked and the center route passes ring and charge checks. Wait for Ring is the fallback. Cone lock-in still takes over. Saved readback passed. Replay-check the blocked-stack/clear-center case and both unsafe routes.
- P2 Strength bait and shared cone dodge now anchor to the light party's assigned side from the charge setup, with recorded bait heading as a fallback. No fixed north/south mapping. Verify north/south and east/west pulls and missing assignment data. Saved readback passed.
- P3 Gnash and Lash first preview now uses cast duration plus 4.2 seconds as a fallback deadline. Confirmed first impact switches to the other shape and establishes its 3.1-second fallback. The 19-12 log has first-impact offsets of roughly 11.2 and 11.4 seconds from channel start. Verify both variants and guidance overlap in replay.
- [ ] Replay P5 around 1130: verify green meteor circles are gone. Verify Moogle suppresses Ancient Quaga (25542) after DSR setup. Both changes validated and read back.
- [ ] Replay P6 first breath around 1232: verify the red/green player rings are gone and confirm cone and personal guidance still render. Saved Lua validated and read back.
- [x] (user-confirmed 30-11-2026, not independently tested) Replay Mortal Vow as a non-participant. Confirm both live player markers appear once the receiver is eligible in the final 10 seconds and expire at the pass. Saved Lua validated and read back.
- [x] (user-confirmed 30-11-2026, not independently tested) Replay Mortal Vow as holder and receiver. Verify the continuous final 3.7-second countdown appears at the pass destination only for the holder with AoE countdowns enabled. Saved Lua validated and read back.
- [ ] Replay P6 Wroth Flames around 1299. Verify only the local player status circle is shown after the fourth hit. Saved Lua validated and read back.
- [ ] Replay P6 Hot Wing (27948) after DSR setup and confirm Moogle suppresses its telegraph. Blacklist entry saved, validated and read back.
- User confirmed the P5 conga is fixed. Recent DSR changes were published as dfe1ffd. The two earlier local P5 commits were excluded from that push.
- [ ] Replay Steep in Rage (26813) after DSR setup and confirm Moogle suppresses the telegraph. Saved and verified in the live profile.
- [ ] Replay optional P5 Wrath safe area around 1045. Check Empty Dimension, Cauterize and Altar Flare cutouts, hazard expiry, and cleanup at Ancient Quaga cast start. Renderer and default-off GUI toggle saved and verified.
- [ ] Replay P5 third-ring guidance around 1107 and confirm the callout plays once even when the arrow disappears and returns. Saved and verified through TensorCore.
- [ ] Replay P5 Faith Unmoving at 1115.388 through Heavensflame at 1117.792. Verify 10-yalm live circles follow other party members only and clear on resolution. Saved and verified through TensorCore.
- [ ] Replay P6 breath around 1236. Confirm other-player cone fills are about 25% lighter across all color states, with personal fill and outlines intact. Saved and verified through TensorCore.
- [x] (user-confirmed 30-11-2026, not independently tested) Replay initial P6 Mortal Vow spread: confirm other-player circles and center countdown only in the final five seconds before the initial hit. For passes, verify holder marker and personal countdown also work without a resolved receiver assignment. Saved and verified through TensorCore.
- [ ] Replay Wroth Flames final three orb crosses. The logged final wave channeled at 1296.767 and hit at 1301.765. Confirm the two-second visual delay, at least 2.5 seconds of configured cast warning, and unchanged path checks. Saved and verified through TensorCore.
- Published the final orb cross preview delay as b7d89f14d535cb4a273d8f6e5d9e3bc484d6a882. Replay verification remains pending.
- [ ] Replay Wroth Flames as a Spreading Flames player. Confirm the assigned marker and arrow plus three faint spot outlines align for Hot Wing and Hot Tail and disappear after the spread. Saved and verified through TensorCore.
- [ ] Replay Wroth Flames on both assignments and confirm the stack-with-partner or stay-out-of-stacks callout. Saved and verified through TensorCore.
- Published Wroth Flames callouts as a324fccba3d5c3366ee2047dc10aacfe79f379c6. Replay verification remains pending.
- [ ] Replay Hallowed Plume around 1335 with party deaths. Verify both near and far variants pick up to two living targets and compare to actual Plume targets. Saved and verified through TensorCore.

- Published Hallowed Plume living-target selection as 2cb46aa7ddb7f52f6fc93408bb545eef02d08c57. Replay verification remains pending.

- Published the seven pending DSR draw, callout and blacklist updates as a76145178afa028b8b035931105955944830facb. Replay checks remain pending.

- Published final five-second Mortal Vow pass circles as e6867d923bc9a237c99a0ff937a97eb735e76e88. Verify initial and pass circle timing in replay.
- P5 conga fix (user-confirmed working): temporary [DSR Conga] log removed, live revision 201. Published to origin/main as 3edcd5d (30-11-2026). Revision 201 not replay-tested.
- [ ] Replay P2 Strength ~330: a cleared-ring MOVE IN guide is no longer overwritten by WAIT FOR RING. Re-applied from the lost local commit 31e5b02 as live revision 202 and published a61931d (30-11-2026). Compiled only.

- 04-12-2026 revision 203: P3 dive tower fallback. When the assigned E/W side has no tower in the actual wave (log 20261204-0201-968-2: #2 Elusive faced SE, both #2 towers landed east, NW missing, wipe), the two non-south towers of the wave are paired west-to-east with the W/E soakers; far towers skip the gnash in/out offset. File-level edit (240 KB action), compiled via loadstring, pairing checked against the log positions. Replay pending.

- 04-12-2026 r204: P3 dive towers predicted from jumper heading (sin/cos h, +-14) instead of east-only; tower order from jumper's #N (1->3, 2->1, 3->2 or south->1, per Strife: soak next tower in line, loops); jumper id kept on predicted/real tower. Backup r203: TimelineReactions\dsrreactions\backup\lpdu strats.r203.bak.lua. Replay validation pending (check heading sign with wipe pull 20261204-0201-968-2: Hundreds' tower should predict ~(118,79)).
- 04-12-2026 r205: P2 Strength (~334s) stack arrow ignores Heavy Impact rings (clearRing dropped in strengthMercyGuide; charge path check kept). Backup r204 in dsrreactions\backup. Replay validation pending.
- 04-12-2026 r206: P3 dive soak guide clears when no tower of its order remains (on any 26385 resolve). Backup r205 in dsrreactions\backup. Replay validation pending.
- 04-12-2026 r207: P3 wave from players' #N: S.diveActiveOrder (lowest alive unjumped order, count fallback), S.diveTowerWave (tower jumper order, count fallback) for personalSoaks + S.lastTowerWave for Geirskogul. Backup r206 in dsrreactions\backup. Replay validation pending: clean pull + a pull with a pre-jump death.
- 04-12-2026 r208: P3 Gnash/Lash IN/OUT folded into dive guide text (not into FACE EAST/WEST, kept separate for non-lockface users); standalone IN/OUT alert skipped only when diveTower or a non-FACE dive guide carries it. Backup r207 in dsrreactions\backup. Replay validation pending.
- 04-12-2026 r209: in/out alert suppressed only when the shown dive/diveTower text itself contains IN/OUT (S.diveCarriesInOut); fixes STACK NORTH / FACE / no-in-out tower text losing the call. Backup r208.
- 04-12-2026 r210 (Strife feedback): P3 dive TTS whitelist via S.p3DiveCall (SOAK TOWER, FACE EAST/WEST, BAIT LINE OUT, STACK NORTH replaces DODGE LINES); other P3 dive guide text shown without voice; Gnash/Lash switch says GO IN/GO OUT once, first in/out text-only. Backup r209. Replay validation pending (listen to TTS count).
- 04-12-2026 r211: text-only P3 alerts deduped against S.lastText (3 s), say() records S.lastText; P3 open text SPREAD SOUTH OF NIDHOGG (Strife; position unchanged 100,106). Backup r210. Clip 20261204-0038 showed STACK NORTH twice at ~34s.

- r212 (04-12-2026): SOAK TOWER spoken once per 9 s; the geirDodge repeat at ~646 is text-only. Backup r211. Pending replay/TTS check.
- r213 (04-12-2026): Moogle blacklist + 27528 Aetheric Burst (Thordan). Backup r212.
04-12-2026: Configured P5 Death conga now uses the shared effective role for personal guidance, ring and label. All eight positions retained. Caster meteor LB call already checks job. Saved and read back; fake-melee replay check pending.
04-12-2026: P1 PlayStation partner label now draws from the current partner entity position each GUI frame during the pair window. Removed the 750ms timed-label refresh. Saved and read back; moving-partner replay verification pending.
04-12-2026: P2 Spiral Thrust SAFE SIDE ring remains visible at a charge-safe endpoint when the path crosses a lane. Arrow re-evaluates path each frame; spread waypoint arrows retain their route checks. Validated and read back; replay pending.

## DSR DPS mitigation profile (04-12-2026)

- Created local timeline profile dsrreactions\LPDU DSR mits on dsw 1.0.5. Source plan https://pastebin.com/vMrQsfpS. 141 ACR Hotbar mitigation rows, a settings window and a cast tracker. Saved rows were read back, with replay confirmation pending.
- Physical ranged and Addle have separate Primary and Secondary selectors. Feint uses AnyoneCore Party Roster M1 and M2. Dismantle, Nature's Minne, Magick Barrier and Improvisation are shared. Rechecked actual job Hotbar selectors. Sage and its previous TOP profile were restored.
- Full-length timing sample: 2026-10-19 17:13. Real combat seconds include Strength 58.336, Ultimate End 164.383, second P3 stack 246.969, rewind third cleave 433.665, second Plume 775.673, Alternative End 876.953, and AM2/AM3 997.074/1077.122. AM2 to AM3 is ~80s, so these are alternate phys-range schedules. P2 Strength vs Ultimate End is a Magick Barrier choice (120s recast). Secondary ranged uses the second stack if ready, with P4 bleed as fallback if the cast did not happen. Wrath uses a short readiness window because rewind-to-Wrath spacing can be tight.
- Hraesvelgr Plume, Nidhogg Wroth and Charibert rewind debuffs check the selected boss, so a request will not land on the wrong target. P2 Heel is opt-in for non-invuln groups. Default Dismantle P5 coverage is second Quaga. Verify heel-only replacement, rewind LB alignment, phase-skip windows and ACR weave behavior in replay before calling coverage complete.
04-12-2026: Default primary physical ranged P7 plan now tries direct self mitigation at AM2 -8.0 to -7.3s and AM3 +2.05 to +5.8s. Ignore Weave Rules is scoped to these six explicit Skill rows. Existing AM2 Hotbar remains as a later fallback. Validated and read back. Replay must confirm actual activation and hits covered.
04-12-2026: Published LPDU DSR mits to UltimateDraws main under TimelineReactions/DSR/LPDU DSR mits.lua. Verified live copy SHA256 F32C15A1C544BC0C1D33D9A51AE44198B680644B81024A3D789D1D3BE810E661 and remote commit 0cd2eee. In-game replay checks pending.
05-12-2026: P2 Strength DODGE CONES now skips personal arrow, destination circle and associated debug label. Existing callout and cone telegraphs retained. Validated and read back. Replay pending.
05-12-2026: Changed the return-north cue to "Move north, behind the boss". Validated and read back in the local DSR profile.
05-12-2026: Added P3 Drachenlance boss visual 26379 and helper cone 26380 to the DSR Moogle blacklist. Existing LPDU cone coverage confirmed for both casts in the timeline and debug evidence. Validated and read back. Replay visual check pending.
