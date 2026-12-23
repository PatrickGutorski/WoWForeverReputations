# WoW Forever Reputations

Type `/wfr` to see your watched faction, standing and points left to the next rank.

## Install

1. [Download the addon ZIP](https://github.com/PatrickGutorski/WoWForeverReputations/releases/latest/download/WoWForeverReputations.zip) and unzip it.
2. Copy the folder containing the .toc into `World of Warcraft/_forever_/Interface/AddOns/`. The file should be at `AddOns/WoWForeverReputations/WoWForeverReputations.toc`.
3. Restart WoW Forever, enable the addon at character select, then choose a faction to watch in the Reputation panel.

## Develop

Branch from `main` with `git switch -c feature/my-change`. Run `luajit tests/smoke.lua` and open a pull request to `main`. Run `sh package.sh` to package the latest commit into `dist/`.
