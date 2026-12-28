# TBill's Civ6 XP Mod

Removes the Civilization VI Barbarian experience cap so your units earn normal combat XP against Barbarians for the entire game—including all XP modifiers from governments, policy cards, city-states (minor powers), Encampment buildings, wonders, and Great People.

## What It Changes

Updates two values in Civ6's `GlobalParameters` database table via `Data/TBillsCiv6XPMod.sql`:

| Parameter | Vanilla Default | Mod Value | Effect |
| :--- | :---: | :---: | :--- |
| `EXPERIENCE_MAX_BARB_LEVEL` | `2` | `6` | Raises the max unit level that earns full XP from Barbarians to match Civ6's `EXPERIENCE_MAX_LEVEL` (`6`). |
| `EXPERIENCE_BARB_SOFT_CAP` | `1` | `8` | Raises the post-cap Barbarian XP limit to `8` so units continue earning full combat XP. |

Because the Barbarian cap is never triggered, Civ6 uses the exact same XP calculation and applies all normal XP bonuses just like fighting a major civilization or city-state.

## Compatibility

- Works with **Base Game**, **Rise and Fall**, **Gathering Storm**, and all DLCs/passes (`CompatibleVersions`: `1.2,2.0`).
- Uses `LoadOrder` `1000` so it applies after base game and expansion rulesets.
- Safe to toggle (`AffectsSavedGames` is `0`).

## Installation

1. Copy the entire `TBillsCiv6XPMod` folder into your Civilization VI `Mods` directory:
   ```text
   Documents\My Games\Sid Meier's Civilization VI\Mods\TBillsCiv6XPMod
   ```
   Make sure `TBillsCiv6XPMod.modinfo` is directly inside that folder (not nested inside an extra subfolder).
2. Launch **Civilization VI**.
3. Open **Additional Content** -> **Mods**.
4. Find **TBill's Civ6 XP Mod** and click **Enable**.
5. Start a new game (or load a save) and test attacking a Barbarian with a Level 2+ unit.

## Troubleshooting

If the mod doesn't appear or doesn't seem to take effect, check the Civ6 logs at:
```text
Documents\My Games\Sid Meier's Civilization VI\Logs\
```
- `Modding.log` — confirms `TBillsCiv6XPMod.modinfo` loaded without path errors.
- `Database.log` — confirms `Data/TBillsCiv6XPMod.sql` ran without SQL errors.
