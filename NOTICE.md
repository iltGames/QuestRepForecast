# Quest Rep Forecast notices

Quest Rep Forecast is distributed under the GNU General Public License, version 3. See [LICENSE](LICENSE).

The setup interface adapts Quest XP Forecast by iltGames. Its original MIT notice is included in [LICENSE-QuestXPForecast.txt](LICENSE-QuestXPForecast.txt).

`TurnInData.lua` is an adapted subset of the [Polestar forever-db 2026.11.2 release](https://github.com/fitzforge/polestar/releases/tag/data-v2026.11.2). On November 26, 2026, Quest Rep Forecast extracted quest and faction IDs, minimum levels, repeatability flags, and item IDs and counts for quests with item-only objectives and positive reputation rewards. It also extracted quest IDs for cloth exclusions. The result omits the original quest text and reward amounts. The original credits and notices are included in [Polestar-NOTICE.md](Polestar-NOTICE.md).

To regenerate, download `forever-db-2026.11.2.sqlite.zst` from the source release and run `node scripts/Generate-TurnInData.mjs path/to/forever-db-2026.11.2.sqlite.zst` with Node.js 24 or later. The script checks the database checksum before reading it.

The generator supplements Polestar with [Beads for Brerufa](https://www.wowhead.com/forever/quest=93925/beads-for-brerufa). Its prerequisite, Balance Through Strength, comes from QuestieDB's WoW Forever data.

The generator also supplements Polestar with the mote requirements for [Unstable Magic](https://db.icy-veins.com/wow-forever/quests/96603) and [More Unstable Magic](https://db.icy-veins.com/wow-forever/quests/96602), plus the [Honored cutoff for the repeatable](https://www.wowhead.com/forever/quest=96602/more-unstable-magic#comments).

`scripts/SupplementalTurnIns.json` also includes the item-only reputation quests found in a comparison with [QuestieDB 1.1.11 for Forever](https://www.curseforge.com/wow/addons/questiedb/files/10085708). Quest IDs, candidate factions, item IDs, and level and repeatability data come from QuestieDB. Item quantities were checked against the [Icy Veins Forever quest database](https://db.icy-veins.com/wow-forever/quests), with [Partial Mystical Notes](https://db.icy-veins.com/wow-forever/quests/95384) counted as a single quest-starting scroll. The [Horde mote repeatable](https://www.wowhead.com/forever/quest=98476/more-unstable-magic#comments) uses the same Honored cutoff as the Kirin Tor version.

World of Warcraft and Blizzard Entertainment are trademarks of Blizzard Entertainment, Inc. Quest Rep Forecast is an independent addon.
