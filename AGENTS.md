# Working on WoWForeverReputations

- Target the WoW Forever client in `_forever_`. Interface 16001 matches a locally installed addon. Check compatibility in-game before changing it.
- Keep runtime Lua and the matching .toc in WoWForeverReputations/. List new files in load order. Use Lua 5.1 syntax, local variables and the WFR prefix for shared names.
- Keep main releasable. Branch from main with feature/<topic> or fix/<topic>, run tests, then open a pull request against main. Keep commits focused.
- Run `luajit tests/smoke.lua` from the repository root. Check /wfr with and without a watched faction in-game when possible. Report any untested client behavior.
- Keep README commands current. For a requested release, update the .toc version, run `sh package.sh`, inspect the ZIP and attach it to the matching vX.Y.Z GitHub release from main.
- Never commit game files, logs, WTF settings, credentials or generated archives.
