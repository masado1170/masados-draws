# Changelog

## 2026-12-16

UCOB NAUR Draws:
- P1 Liquid Hell: fixed the callout naming the wrong player. It now goes to whoever the first puddle lands on, for every P1 volley.

## 2026-12-15

DSR Draws:
- P7 exaflares: new step-by-step guide ("My steps"), placed from Thordan's facing. Wait beside him, step in behind him, go out, then come back in, with on-screen text at each step. If a step's spot would be hit, it points to the nearest safe spot instead.
- The guide is now yellow so it stands out on the green safe area. The next spot is a thin white ring.
- DSR Options, P7 Exaflares: new **Guide** choice (My steps / Nearest safe spot) and **Start side** choice (West / East / Both).
- P1 Hyperdimensional Slash: new line through each marked player, on both slashes. Yours is magenta, everyone else's is red, all with a white outline.

## 2026-12-13

E7N (new, general profile for Eden's Verse: Iconoclasm; file `GeneralReactions/Masado1170/E7N.lua`):
- Safe-area draw for the cloud lanes and portal exits, aspect-aware (Astral/Umbral Effect).
- Subtractive draw with ArgusDraws+ (kept 1.5y back from lanes); full 10x10 tiles without it.
- Moogle lane telegraphs hidden in map 904 only while ArgusDraws+ is off.
- Tankbuster circles and Stygian Stake line.

## 2026-12-10

UCOB NAUR Draws:
- Party Roster: seats no longer reset when someone dies. The last full roster is kept until you change instance.
- End of P1 and the P2-P3 intermission: the regroup arrow points to your D waymark. If D isn't placed, it points to the biggest stack of players.
- P1 Liquid Hell: for the volley right after a double Hatch, the callout follows the puddles instead of assuming the farthest player is the target.
- Alert text uses commas instead of long dashes, which could show as garbled characters.

## 2026-12-09

DSR Draws:
- New callouts: P2 Sanctity of the Ward "Clockwise" or "Counterclockwise" (from Ser Janlenoux's start side, same as cactbot), and P3 Dive from Grace "number + arrow" (e.g. "2 Down Arrow").
- DSR Options: new **Callouts** box (on by default) and **TTS** box (off by default), plus one box per callout.

TEA NAUR Draws:
- Mitigation is now built in: NAUR DPS mits plus the full LPDU mit set (tanks, healers and DPS), picked with a new "Mitigation plan" box (NAUR / LPDU) in the TEA settings window.
- Bard: auto-cleanse Throttle now works with the Requiem3 ACR and cleanses yourself first.

TEA NAUR DPS Mitigation:
- Removed. Its mits are now inside TEA NAUR Draws (Mitigation plan: NAUR).

## 2026-12-08

TEA, UCOB and UWU NAUR Draws:
- Updated for TensorReactions' new buff event (OnBuffChange). Buff-based reactions now react only when a buff is gained, not when it drops or refreshes. TEA: Water tracker and Throttle Paean. UCOB: the Neurolink hatch soakers. UWU: all buff-based reactions.

UWU NAUR Draws:
- Guide arrows now use the shared arrow style setting (same as TEA and UCOB).
- Uses the Party Roster when it is set, falling back to Anyone's roster.

## 2026-12-07 (2)

UCOB NAUR Draws:
- DPS Mitigation: the Feint/Addle slot now comes from the Party Roster. M2 uses the Secondary list and every other seat uses the Primary list. The Mitigation slot option is now "Auto (Party Roster)" by default and can still force Primary or Secondary.
- P4 Adds Megaflare: Addle is no longer used there, so it is off cooldown for Adds Quote 2 and Adds Megaflare 2.
- Removed the draws ported from LPDU.

## 2026-12-07

UCOB NAUR Draws:
- Tenstrike Trio: the Hatch orb arrow now sends you to the Neurolink you are standing in. Pairs are re-checked until the first Hatch hits, and a second set of Hatch markers becomes the second soakers. The second soaker waits beside the link and comes in from the side.
- Tenstrike Trio: spread arrows to the raidplan QM spots (L1-L4 / R1-R4) with on-screen text, and Earthshaker spots that never follow another player.
- Red circles on every Twister in all phases (not only P1).
- P2 Thunder automarker rebuilt like the TOP one (game marker action, retries, clears its own marks when Thunderstruck drops).
- Fixed flashing draws from P1 into P2 (Meteor Stream circles, regroup and spread arrows).
## 2026-12-06 (3)

DSR Draws:
- The settings window is now **DSR Options** (was "DSR Wroth Layout"). Your saved Wroth layout carries over.
- P1: pick which Holiest Hallowing casts you interrupt (1st / 2nd / 3rd) in DSR Options. Head Graze or Interject is used on Ser Adelphel only for the ticked casts.
- P7: a guide arrow to the nearest spot that is safe for the next two exaflare waves and the in/out. It can be turned off in DSR Options.

## 2026-12-06 (2)

TEA NAUR Draws:
- Limit Cut: countdowns for Cruise Chaser's cleaves.
- Wormhole: guidance after the Super Jump bait, a "stay" warning when Cruise Chaser's cleave is next to you, and facing Cruise Chaser's Alpha Sword cleave out of the arena.
- Party Roster: MT/OT seat is set from who holds Living Liquid's aggro (once per pull).
- P4 Fate Alpha: Defamation / Aggravated Assault / Shared Sentence spots now always show (the role is read from the clone casts instead of counting tethers).

TEA NAUR DPS Mitigation:
- Updated profile (Doll Feeds Tactician, Enumeration party mit retimed to the sheet, Addle targets the boss and switches back).

## 2026-12-06

TOP Draws:
- Feint: when you are the only melee in the party, you Feint on P1 Stack 1, Hello World, Critical Error, Delta, Omega and Cosmo Dive 2. With two or more melee, your M1/M2 slot decides as before.

DSR Draws (new):
- Added a DSR profile: P2 Meteor Prey guidance and drop path, P4 red chain circles, P6 Wroth Flames spots with a JP Mana / NA layout choice and Akh Morn puddle side, and P7 exaflare safe spots.

## 2026-12-04

TOP Draws:
- Fixed a reaction that could randomly freeze Minion.
- Conga line spots are spread out more.
- Tank mitigation: adds Paladin sets (including Paladin with Warrior, Dark Knight or Gunbreaker) and more Dark Knight and Gunbreaker presses, and retimes several existing Warrior, Dark Knight and Gunbreaker presses.
- Adds tank LB3 for Cosmo Memory and Magic Number, and Warrior Onslaught and potion timings.

## 2026-11-27

TOP Draws:
- Updated profile. Adds Warrior tank mitigation for P1 and P2 and a Warrior/Paladin Provoke before P5 Sigma's Solar Ray, plus clearing automarkers on wipe and new world hit and jump entries.

New_Universal (new):
- Added a TOP profile that combines Anyone's universal TOP profile with TOP Draws. It needs Anyone's `store\anyone\top\universal`.

## 2026-11-23 (3)

TOP Draws:
- LPDU: Delta blue baiters fixed (inner blues bait the middle, outer blues the Beetle-side arms).
- LPDU: P3 Monitor line-up fixed (R1 M1 T1 H1 H2 T2 M2 R2).
- Party Roster: the Region now follows the Preset automatically (NA caster R1, others phys ranged R1).

## 2026-11-23 (2)

TOP Draws:
- Minor bugfixes.

## 2026-11-23

TOP Draws:

New
- Tank mitigation (On/Off in Masado's draws): Warrior, Dark Knight and Gunbreaker sets from TOP Mitty, timed to real hits, with prepull presses.
- Automarkers (in Masado's draws, off by default): P3 Transition/Monitors and P5 Delta/Sigma/Omega, marking by party slot without targeting.
- Boss ground AOEs drawn from the game's own data for all phases; P5 Solar Ray tankbuster ring that follows the boss's target until the second hit.
- Spread/stack rings (P2 Fire III, P3 Intermission), P6 tank auto rings, Hello World Defamation ring while soaking.
- P2 Limitless: tank wall spot avoids the Sagittarius Arrow and keeps the cleave off non-tanks; follows the clone whose tether you actually hold.
- LB3: caster LB3 waits until out of the Cosmo Meteor ground AOE; phys ranged LB3 follows the caster's LB3 at once.
- Sigma arm tether holder ring; tether reads logged for checking.

Fixed
- P4 Blue Screen spread spots match where the party stands; NA monitor spots match real positions.
- Hello World tower outlines are thicker and the right size; soaker spots use waymarks.
- Program Loop tether handoffs no longer flicker.

Notes
- Not yet verified in a live pull: most of the above.

## 2026-11-12

TEA NAUR Draws:

New
- P2 Enumeration: live "x / 3 in" count on each Enumeration marker (green = 3, yellow = short, red = too many).
- P2 Hidden Minefield: each mine drawn as a normal telegraph at its real 5y size until the OT pops it (hidden for the OT).
- P3 Wormhole: faint slash cones and dash lanes for every other number's Cruise Chaser attack.
- P3 Wormhole: "MOVE" callout (text + voice) the moment Cruise Chaser's Alpha Sword / Super Blassty Charge hits you.
- P3 Wormhole: Incinerating Heat stack circle with a live "x / y in" count and a late "Get in the stack" call.

Fixed
- P3 Inception Flarethrower: spots follow NAUR "Alex = North" - MT on BJ's side away from Alex, OT on D, party on the NW/NE red dot.
- P4/P5 Final Word: the 2nd Ordained word (~926) was read wrong - auto Motion/Stillness and the callout now use the correct word.
- P4/P5 Fate Alpha: the 2nd Motion/Stillness is now detected for everyone, not just players whose clone showed it.
- P4/P5 Fate Beta: Light + Restraining Order goes to the north wall and Dark + House Arrest to the north group (were swapped); each role has its own lineup spot.
- P4/P5 Almighty Judgment: trine arrow follows NAUR "1/3/4/Center, no diagonals" (start on 4, step to 1 after the first explosion).
- Stillness: your rotation now always resumes after the check.

Changed
- P4/P5 auto Motion/Stillness is back (settings: "Ordained Motion" / "Ordained Stillness"): jumps for Motion; pauses the rotation and stops your character for Stillness.
- P4/P5 guide spots show only your own assignment, at the NAUR toolbox board positions.
- Fate Beta lineup callouts name the exact role and corner of the 2 marker.

Notes
- Final Word Light Beacon stays at the north wall ("as far north as possible") rather than the diagram's spot, which puts followers in Divine Retribution range.
- Not yet verified in a live pull: P5 Ordained automation, Fate Alpha/Beta spots, Judgment trines, Flarethrower spots, Wormhole MOVE call, mine telegraphs.

## 2026-11-11

- TEA, UCOB and UWU: "Voice callouts (TTS)" toggle and an "Open Party Roster" button in the settings window + minor bugfixes
- Added UCOB draws + minor bugfix

New profiles:
- `TEA NAUR Draws` and `UWU NAUR Draws`, adapted from [Jacob5800/UltimateDraws](https://github.com/Jacob5800/UltimateDraws) (LPDU) to the NAUR strat. Thanks to them for the original draws. Both are untested, so replays are welcome through GitHub issues.

TOP Draws:
- New `[Boss AoE]` predraws: P2 Optical Laser and Sagittarius Arrow, P4 Wave Cannon lines, P5 Delta laser and fist puddles, P5 Sigma Rear Lasers. Shapes, sizes and timings come from the game's AoE data; each has an on/off row in the options window.
- P5 Delta fist swap reminder is shown to everyone: gold rings on a pair's same-colour fists, "SWAP" for the two inner players and a note for that colour's outer players.
- P2 Party Synergy, LDPU preset: on Remote Glitch the right column is now G-P-O-B from the eye (left stays B-P-O-G); the flex reminder follows.
- P2 Party Synergy: new "Which stack flexes" option (Strat default / Closest to eye / Furthest from eye).
- P3 conga line follows the preset: Elemental and LDPU H1 H2 T1 T2 M1 M2 R1 R2, Mana T1 T2 M1 M2 R1 R2 H1 H2 (NA unchanged).
- P6 first Exasquare: the arrow goes to the corner closest to you when it starts, for every role and preset.
- P6 "Side dodges" shows ticked while the LDPU preset is selected (LDPU already uses that layout).

## 2026-11-10

- First release: `TOP Draws` (TOP) and `TEA NAUR DPS Mitigation` (TEA).
