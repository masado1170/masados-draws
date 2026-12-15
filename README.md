# TensorReactions draws and mitigation

My own TensorReactions timeline profiles: a full set of solver draws for The Omega Protocol (TOP), draws for Dragonsong's Reprise (DSR), NAUR DPS mitigation for The Epic of Alexander (TEA), and NAUR draws for TEA, The Unending Coil of Bahamut (UCOB) and The Weapon's Refrain (UWU), adapted from [Jacob5800/UltimateDraws](https://github.com/Jacob5800/UltimateDraws). Every profile is standalone except `New_Universal` (see Files): they inherit nothing, and store modules and other authors' profiles are not included.

> **Disclaimer:** these reactions use Anyone's Party Roster function (AnyoneCore), so AnyoneCore with a filled-in Party Roster is needed for them to work.

## Files

| File | Fight / timeline | Contents |
| --- | --- | --- |
| `TimelineReactions/Masado1170/TOP Draws.lua` | TOP (`top` 1.0.3) | Solver draws for every phase plus `[Mit]` DPS mitigation, with an in-game options window |
| `TimelineReactions/Masado1170/New_Universal.lua` | TOP (`top` 1.0.3) | Combined profile that inherits Anyone's `store\anyone\top\universal` and `TOP Draws`; you need Anyone's universal profile for its parts to work |
| `TimelineReactions/Masado1170/DSR Draws.lua` | DSR (`dsw` 1.0.5) | P2 Meteor guidance, P4 red chain, P6 Wroth Flames spots (NA or JP Mana) and Akh Morn puddle side, P7 exaflare safe spots and step-by-step guide, P1 interrupt picker and Hyperdimensional Slash lines, P2 Sanctity and P3 arrow callouts |
| `TimelineReactions/Masado1170/TEA NAUR Draws.lua` | TEA (`tea` 1.0.2) | NAUR solver draws for every phase (untested, see below) |
| `TimelineReactions/Masado1170/UCOB NAUR Draws.lua` | UCOB (`ucob` 1.0.3) | NAUR solver draws (untested, see below) |
| `TimelineReactions/Masado1170/UWU NAUR Draws.lua` | UWU (`uwu` 1.0.2) | NAUR solver draws for Garuda, Ifrit, Titan and Ultima (untested, see below) |
| `GeneralReactions/Masado1170/E7N.lua` | Eden's Verse: Iconoclasm (E7N, general profile) | Safe-area draw for the cloud lanes and portals, tankbuster circles and the Stygian Stake line |

Each file is a live profile in TensorReactions' own save format.

### TOP Draws

Solvers draw your own spot and the boss's attacks for each mechanic:

| Tag | Phase / mechanic |
| --- | --- |
| `[Roster]` | Opens the Party Roster at the start of the pull |
| `[Looper]` | P1 Program Loop towers and tethers (with the Options window) |
| `[Panto]` | P1 Pantokrator flex and bait callouts |
| `[Synergy]`, `[Limitless]` | P2 Party Synergy spots, Limitless Synergy tank tether arrow |
| `[Intermission]`, `[Hello]`, `[Conga]` | P3 intermission and Hello World |
| `[Monitor]`, `[Face]` | P3 Oversampled Wave Cannon spots by sign marker, monitor facing |
| `[Delta]`, `[Sigma]`, `[Omega]`, `[Worlds]` | P5 Run: Dynamis Delta, Sigma and Omega spots, clone AoE predraws, Hello World |
| `[UWC]`, `[Exa]`, `[Clock Spot]` | P6 Wave Cannon / exaflare arrows, Cosmo Arrow safe area, clock spots and Flare |
| `[Boss AoE]` | Boss attack predraws from the game's own AoE data: P2 Optical Laser and Sagittarius Arrow, P4 Wave Cannon lines, P5 Delta laser and fist puddles, P5 Sigma Rear Lasers (each with an on/off row) |
| `[Mit]` | DPS mitigation (Feint, Addle, party mitigation, Dismantle) from the NA mit sheet |

**Strat presets:** the options window has a Preset line with **NA** (default), **Elemental**, **OCE**, **LDPU** and **Mana**. NA is complete; the other presets are converted phase by phase, and phases not yet converted fall back to NA. A **Mitigation** line turns the `[Mit]` reactions on (NA) or Off. Settings are saved to `LuaMods\TensorReactions\TopLooperSettings.lua`.

### DSR Draws

Draws for a few Dragonsong's Reprise mechanics:

| Phase | Draws |
| --- | --- |
| P2 Sanctity of the Ward (Meteors) | Remembers who got Prey, flags them and draws the meteor drop path |
| P4 | Red chain circles and a flash on the player who gets hit |
| P6 Wroth Flames | Your spread or stack spot, a faint dot for every other spot and an arrow to yours; remembers the Akh Morn puddle side |
| P1 | Optional Head Graze / Interject on Ser Adelphel's Holiest Hallowing casts you tick |
| P1 Hyperdimensional Slash | A line through each marked player on both slashes: magenta for yours, red for everyone else's, with a white outline |
| P7 | Exaflare safe area for each of the three sets, plus a step-by-step guide placed from Thordan's facing: wait, step in, out, then back in. Solid yellow circle and arrow = go here now; thin white ring = next spot |
| Callouts | P2 Sanctity of the Ward: "Clockwise" or "Counterclockwise" from where Ser Janlenoux starts. P3 Dive from Grace: your number and arrow, e.g. "2 Down Arrow" |

**DSR Options window:** out of combat at the start of the pull, a small **DSR Options** window shows:
- **P6 Wroth Flames layout:** **JP Mana** (default) or **NA**; NA is the same layout flipped. Spread priority comes from your Party Roster slot.
- **P1 Holiest Hallowing:** tick the casts you interrupt (1st ~72s, 2nd ~90s, 3rd ~109s). All are off by default. Turn off your ACR's own auto-interrupt if you only want the ticked ones.
- **P7 Exaflares:** turn the guide arrow on (default) or off. **Guide:** **My steps** (default) or **Nearest safe spot**, which points to the nearest spot that is safe for the next two waves and the in/out. **Start side** (My steps only): **West** (default), **East** or **Both**; Both shows both start spots and points to the nearer one.
- **Callouts:** turns both callouts on (default) or off. **TTS** (off by default) also reads them aloud. Each callout has its own box below.

Choices are saved to `LuaMods\DSR_DRAWS_WrothSettings.lua`.

### TEA, UCOB and UWU NAUR Draws

Adapted from [Jacob5800/UltimateDraws](https://github.com/Jacob5800/UltimateDraws) (their LPDU draws for TEA, UCOB and UWU) and converted to the NAUR strat. Big thanks to them for the original work.

> **Untested:** these draws have not been checked in real pulls yet. If you run them, please send me your Duty Recorder replay (the `.dat` file from `Documents\My Games\FINAL FANTASY XIV - A Realm Reborn\replay`) by [opening a GitHub issue](https://github.com/masado1170/masados-draws/issues) on this repo. Attach the file or a link to it, and say your role/slot and which phase looked wrong.

What changed from the LPDU versions:
- **TEA:** spots and assignments for each phase follow NAUR's toolboxes (P1, Limit Cut, BJCC, Stasis/Inception, Wormhole, Perfect Alexander).
- **UWU:**
  - Garuda: the OT takes the Spiny Plume west of D. For the double Mistral Song, the MT takes the first sister clockwise from north and the OT takes the other.
  - Ifrit: after the nails, the MT pulls to the intercardinal where the last nail died. The Searing Wind healer goes to the intercardinal counter-clockwise of the party. The second eruptions end on the cardinal clockwise of the party.
  - Titan: Gaols 1 line-up on the line from Titan to the Upheaval safe spot, Attack 1 nearest Titan. Mario Kart uses the uptime dodges: ranged go clockwise three times; melee go counter-clockwise, back, counter-clockwise.
  - Ultima: Annihilation orbs are soaked 2-2-1-1 (MT and OT for orbs 1 and 2, MT alone for orbs 3 and 4).

The LPDU UWU profile also inherited Anyone's `store\anyone\uwu` modules. They are not included here, so inherit them from your own profile if you want them.

### E7N

A **general** profile (not a timeline) for Eden's Verse: Iconoclasm (E7N, map 904). Its reactions only run in that map:
- **Safe area:** green shows where to stand for the next wave of Light's/Dark's Course lanes and portal exits. With Astral or Umbral Effect, green is only the next lane of the colour you must be hit by.
- With **ArgusDraws+** enabled the green is a subtractive area; without it, the same area is built from full 10x10 tiles (keep a step in from a tile's edge next to a lane). With ArgusDraws+ the green stays 1.5y back from every lane.
- **Moogle blacklist:** while ArgusDraws+ is off, hides Moogle's own lane telegraphs in this map and gives them back when you leave.
- **Tankbuster circles** and the **Stygian Stake** line.

It does not need the Party Roster. It is meant to be inherited: add `Masado1170\E7N` as an inherited profile under your normal job profile, so your own general reactions keep running alongside it.

## Requirements

- TensorReactions and TensorCore.
- AnyoneCore with the Party Roster filled in (slots T1 T2 H1 H2 M1 M2 R1 R2). Role and spot assignment comes from your roster slot.
- `[Mit]` reactions: mitigation is used by your ACR, so the only requirement is an ACR that has Feint and/or Addle.

## Using the reactions

### Auto-updates with AnyoneCore (recommended)

1. In AnyoneCore, go to SYSTEM > Third Party, then the Sources tab.
2. Add this repository's URL as a source (branch `main`):

   ```
   https://github.com/masado1170/masados-draws
   ```

3. AnyoneCore copies the `TimelineReactions/Masado1170` and `GeneralReactions/Masado1170` folders into your TensorReactions folder and checks GitHub for new commits itself. After adding the source or when a new version is out, press Update and then Reload in the Updater tab, otherwise new profiles don't show up in TensorReactions.
4. In TensorReactions, select the profile for the fight, e.g. `Masado1170\TOP Draws`, `Masado1170\DSR Draws`, `Masado1170\TEA NAUR Draws`, `Masado1170\UCOB NAUR Draws` or `Masado1170\UWU NAUR Draws`. `Masado1170\E7N` is a general profile, so it is under Masado1170 in the **general** reactions, not the timeline ones.

Updates replace files in the `Masado1170` folder. To customise a profile, copy it outside that folder first.

### Manual install

1. Close the game or reload TensorReactions, and keep a backup of your TensorReactions folder.
2. Copy a file from `TimelineReactions/Masado1170` into `TensorReactions/TimelineReactions/Masado1170`. For `E7N`, copy it from `GeneralReactions/Masado1170` into `TensorReactions/GeneralReactions/Masado1170` and select it (or inherit it) as your general profile.
3. Select it as the profile for that fight in TensorReactions.

To add the reactions to a profile you already use, inherit this profile from yours instead of merging files. Manual copies do not auto-update.

## Changelog

See [CHANGELOG.md](CHANGELOG.md).
