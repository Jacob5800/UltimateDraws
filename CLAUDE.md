# Repository guidance for coding agents

- Keep this README user-facing. When a change alters behavior users can see, add a concise entry to its `Changelog` under one heading for the fight or general duty category (for example, `### UWU`). Put AutoSim, LPDU, mitigation, and optimization changes under that same heading. Mention the profile in the entry when it helps readers. Append the date as trailing metadata in `(DD-MM-YYYY)` format; keep the description wording separate and unchanged just to add its date.
- When pruning, delete only Changelog entries whose `(DD-MM-YYYY)` date is more than 10 days before the current date; never prune descriptive README copy or other sections. Remove empty fight or duty-category headings left behind by pruning.
- Per user request, also cap each Changelog section at its 10 most recent entries, even within that 10-day window. Sort dated entries newest first, preserve existing order for ties, and keep undated entries after dated entries. This entry cap applies independently to every fight or duty-category section and the Discord preview.
- Keep implementation notes, workflow steps, and agent-only instructions in this file rather than in the README.

## Shared reaction authoring and publishing

This procedure applies to every mapped profile below. Keep one procedure here; profile rows supply only their identities, paths and implementation notes. The Agent workspace's CLAUDE.md retains mechanic-specific rules.

- If a fight/profile has no established GitHub destination file, ask the user whether to create and publish one before creating the destination or adding a mapping. Suggest a concrete filename in the existing checkout. The user may decline; in that case, keep the authorized changes local and do not publish that profile. Record the choice in its TODO notes, and do not ask again unless the user changes that choice or the publishing scope materially changes. A mapped destination that is unexpectedly missing is not automatic authorization to recreate it; follow step 6.

1. Author through TensorCore in the mapped live profile. Confirm the selected editable profile and timeline/version before mutations; do not save overrides in a job profile unless explicitly requested. Use the listed timeline versions where specified; confirm FRU's live timeline/version rather than guessing.
2. After a successful update, verify the saved reactions through TensorCore and update the mapped TODO file. Separate completed implementation from pending replay observations; syntax/read-back checks do not establish runtime success.
3. Copy the authoritative source to the mapped destination, replacing that published copy. Never move/cut the original. Verify matching source/destination SHA256 hashes. The Agent workspace is a sibling of TimelineReactions, not its parent.
4. Update the relevant user-facing README changelog entry, following the date, retention and entry-cap rules above. Keep replay-check and pending-validation status in TODO notes rather than changelog entries.
5. Commit the intended reaction file(s), matching README entry and applicable instruction changes together. Before pushing, confirm the current branch and origin URL and ensure the intended commit is the only local outgoing commit. Leave unrelated working changes alone; if unrelated outgoing commits exist, report them rather than pushing or rewriting them automatically. Fetch before copying: if local `main` is behind origin, pull first (other agents publish too). A commit whose push the user declines or postpones goes on its own branch, not `main`, so `main` never diverges from origin.
6. After any change, offer to push it, but never push automatically: push only after the user says yes for that change; an earlier approval does not carry over to later work. Then push to the configured origin branch and verify the remote branch matches the intended commit. If the authoritative source or existing checkout is unavailable, report it and obtain the current path; do not create a replacement checkout or folder.

### Canonical profile mapping

- Authoritative-source root: `C:\Users\matth\Documents\Bots\FFXIVMinion64\LuaMods\TensorReactions\TimelineReactions\`.
- Published-destination root: `C:\Users\matth\OneDrive\Documenten\GitHub\UltimateDraws\TimelineReactions\`.
- TODO root: `C:\Users\matth\Documents\Bots\FFXIVMinion64\LuaMods\TensorReactions\Agent\`.
- Source and destination columns below are relative to their respective roots. The live profile name is the source path without `.lua`.

| Fight/profile | Timeline / version | Authoritative source | Published destination | TODO file |
|---|---|---|---|---|
| FRU LPDU | Confirm live | `Frureactions\lpdu strats.lua` | `FRU\lpdu strats.lua` | `FRU-REACTIONS-TODO.md` |
| FRU ACR3 Opti | `fru` / `1.0.5` | `Frureactions\\ACR3 opti FRU.lua` | `FRU\\ACR3 opti FRU.lua` | `FRU-REACTIONS-TODO.md` |
| FRU AA AutoSim | `fru` / `1.0.5` | `Frureactions\[AA] Autosim - FRU.lua` | `FRU\[AA] Autosim - FRU.lua` | `FRU-REACTIONS-TODO.md` |
| UWU LPDU | `uwu` / `1.0.2` | `OwOReactions\Draws LPDU.lua` | `UWU\Draws LPDU.lua` | `UWU-REACTIONS-TODO.md` |
| UWU AA AutoSim | `uwu` / `1.0.2` | `OwOReactions\[AA] Autosim - UWU.lua` | `UWU\[AA] Autosim - UWU.lua` | `UWU-REACTIONS-TODO.md` |
| UCOB LPDU | `ucob` / `1.0.3` | `Ucobreactions\LPDU Draws.lua` | `UCOB\LPDU Draws.lua` | `UCOB-DRAWS-TODO.md` |
| UCOB ACR3 Optimization | `ucob` / `1.0.3` | `Ucobreactions\\ACR3 optimization UCOB.lua` | `UCOB\\ACR3 optimization UCOB.lua` | `UCOB-DRAWS-TODO.md` |
| TOP LPDU draws | `top` / `1.0.3` | `TOPReactions\lpdudraws.lua` | `TOP\lpdudraws.lua` | `TOP-LPDU-DRAWS-TODO.md` |
| TOP LPDU mitigations | `top` / `1.0.3` | `TOPReactions\lpdu mits.lua` | `TOP\lpdu mits.lua` | `TOP-LPDU-MITS-TODO.md` |
| DSR LPDU | `dsw` / `1.0.5` | `dsrreactions\lpdu strats.lua` | `DSR\Lpdu draws(beta).lua` | `DSR-LPDU-DRAWS-TODO.md` |
| TEA LPDU draws | `tea` / `1.0.2` | `Teareactions\LPDU Draws.lua` | `TEA\LPDU Draws.lua` | `TEA-PROFILE-SPLIT-TODO.md` |
| TEA LPDU mitigations | `tea` / `1.0.2` | `Teareactions\LPDU mits.lua` | `TEA\LPDU mits.lua` | `TEA-PROFILE-SPLIT-TODO.md` |
| TEA ACR3 optimizations | `tea` / `1.0.2` | `Teareactions\ACR3 Opti.lua` | `TEA\ACR3 Opti.lua` | `TEA-PROFILE-SPLIT-TODO.md` |
| TEA AA AutoSim | `tea` / `1.0.2` | `Teareactions\[AA] Autosim - TEA (1) (1).lua` | `TEA\[AA] Autosim - TEA.lua` | `TEA-AUTOSIM-DOLLS-TODO.md` |
| M4S Draws | `r4s` / `1.0.2` | `M4S Draws.lua` | `M4S\M4S Draws.lua` | `M4S-PROFILE-SPLIT-TODO.md` |
| M1S Draws | `r1s` / `1.0.3` | `hectorstratr1s.lua` | `M1S\hectorstratr1s.lua` | `M1S-DRAWS-TODO.md` |

UCOB has one canonical published draws file, `LPDU Draws.lua`; do not recreate its removed beta duplicate. Preserve DSR's distinct beta filename. TEA's removed `autosim TEA Tramadol.lua` download is not a substitute for AA AutoSim. TEA `LPDU Draws` and `ACR3 Opti` are separate profiles with no inheritance between them. `ACR3 Opti` contains the moved Reaper/Pictomancer optimizations; `LPDU Draws` contains the copied remaining reactions, including `[RPR] Second Wind`. Do not publish the original `rpr tea` as either profile.

## Discord changelog updater

- `.github/workflows/discord-changelog.yml` posts only new/updated README changelog entries on pushes to `main`, compared with the push's before revision. Formatting-only whitespace and removals do not post. Keep checkout history available for that baseline; fail rather than silently reposting history if it cannot be read.
- Configure the repository Actions secret `DISCORD_WEBHOOK_URL` with the webhook URL.
- Discord output must retain every fight or duty-category section with new entries, capped at 10 entries each. Paginate descriptions and messages within Discord limits; never truncate after the first section. Manual dispatch may explicitly request a full snapshot; otherwise it compares against HEAD^.

## General dungeon profiles

User-approved published copies (14-11-2026): live `GeneralReactions\dungeon lol.lua`, `GeneralReactions\levelling dungeons.lua`, and `GeneralReactions\highleveldungeons.lua` map respectively to `GeneralReactions\Dungeons\dungeon lol.lua`, `GeneralReactions\Dungeons\levelling dungeons.lua`, and `GeneralReactions\Dungeons\highleveldungeons.lua` in this checkout. The live root files are authoritative; similarly named live Dungeons subfolder files are older copies. Apply the shared copy/hash/changelog/commit/push checks. General profiles do not use timeline versions. TODO: `DUNGEON-AUTOSIM-TODO.md` in the Agent workspace.

## Mount Rokkon general profile

Live `GeneralReactions\Mountrokkon.lua` publishes to the existing `GeneralReactions\Mountrokkon.lua` in this checkout. Ask before pushing any update (the 15-11-2026 approval covered only the updates of that day). Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `MOUNT-ROKKON-DRAWS-TODO.md`; detailed reviews: `MOUNT-ROKKON-P1-REVIEW-2026-11-15.md` and `MOUNT-ROKKON-MOKO-REVIEW-2026-11-15.md` in the Agent workspace.

## Alliance raid general profile

Live `GeneralReactions\Alliance raid.lua` is authoritative and publishes to `GeneralReactions\Alliance Raid\Alliance raid.lua` in this checkout (note the differently named destination subfolder). The live `GeneralReactions\Alliance Raid\Alliance raid.lua` is an older copy; do not publish it. Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `ALLIANCE-RAID-AUTOSIM-TODO.md` in the Agent workspace.

## Trials general profile

Live `GeneralReactions\Trials.lua` publishes to `GeneralReactions\Trials\Trials.lua` in this checkout (created 22-11-2026 with user approval). Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. No TODO file (the Cinder Drift TODO was removed 24-11-2026).


## Eureka general profile

Live `GeneralReactions\Eureka.lua` publishes to `GeneralReactions\Field duties\Eureka.lua` in this checkout (created 28-11-2026 at the user's request). Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `EUREKA-TODO.md` in the Agent workspace.

## Delubrum Reginae general profile

Live `GeneralReactions\Delubrum Reginae.lua` publishes to `GeneralReactions\Field duties\Delubrum Reginae.lua` in this checkout (created 29-11-2026 at the user's request). Normal mode only; changelog entries must say so. Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `DELUBRUM-REGINAE-TODO.md` in the Agent workspace.

## Zadnor general profile

Live `GeneralReactions\Field duties\Zadnor.lua` publishes to `GeneralReactions\Field duties\Zadnor.lua` in this checkout (created 02-12-2026 at the user's request). It covers Zadnor and Dalriada (same instance, map 975): Lost action helpers, per-CE/boss/duel draws, and knockback immunity (Surecast or Arm's Length). Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `ZADNOR-TODO.md` in the Agent workspace.

## Variant general profile

Live `GeneralReactions\Variant.lua` publishes to `GeneralReactions\Field duties\Variant\Variant.lua` in this checkout (created 30-11-2026 at the user's request). Variant difficulty only (Aloalo Island 1176, Sil'dihn Subterrane 1069); Advanced and Criterion difficulties do not belong here. Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `VARIANT-TODO.md` in the Agent workspace.

## Advanced Variant general profile

Live `GeneralReactions\Advanced Variant.lua` publishes to `GeneralReactions\Field duties\Variant\Advanced Variant.lua` in this checkout (created 01-12-2026 with user approval). Advanced difficulty only (The Merchant's Tale (Advanced), map 1316). Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: `ADVANCED-VARIANT-TODO.md` in the Agent workspace.

## Criterion-merchant general profile

Live `GeneralReactions\Criterion-merchant.lua` publishes to `GeneralReactions\Field duties\Variant\Criterion-merchant.lua` in this checkout (created 01-12-2026 with user approval). Criterion difficulty only (Another Merchant's Tale, map 1317). Apply the shared copy/hash/changelog/commit/push checks; general profile without a timeline version. TODO: `CRITERION-MERCHANT-TODO.md` in the Agent workspace.

## Normal raids general profile

Live GeneralReactions\Normal raids.lua publishes to GeneralReactions\Normal Raids\Normal raids.lua in this checkout (created 22-11-2026 with user approval). Apply the shared copy/hash/changelog/commit/push checks; this is a general profile without a timeline version. TODO: NORMAL-RAIDS-TODO.md in the Agent workspace.

## Fight Timer general profile

Live `GeneralReactions\Fight Timer.lua` publishes to `GeneralReactions\Fight Timer.lua` in this checkout (created 08-12-2026 at the user's request). Sil'dihn, Mountrokkon, q40, Criterion-merchant, Advanced Variant and Delubrum Reginae inherit it. Trials, Normal raids, the three dungeon profiles, Alliance raid, Ultimate Settings and Variant do not (removed 08-12-2026 at the user's request, so users add it themselves there); do not re-add it to generic profiles. When publishing an inheriting profile, diff it against the repo first: the live replay-client copy can be older than the repo (dungeon lol was on 08-12-2026), so add only the intended change in that case. Apply the shared copy/hash/changelog/commit/push checks; general profile without a timeline version. TODO: `FIGHT-TIMER-TODO.md` in the Agent workspace.
