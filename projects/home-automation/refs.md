# home-automation — References

OneDrive folder: `SI/Personal/Home Automation` (created 2026-12-12)

Code: GitHub `rashidtung/home-automation`. Runtime copy on the MacBook: `~/.solarpulse-monitor` (launchd service runs from there). Home Assistant trial: `~/homeassistant-trial` (to be retired).

Key documents:

- SolarPulse Home Energy project brief (2026-12-06), held in the Claude project "Home Automation"; copy to `SI/Personal/Home Automation`.
- App plan: https://claude.ai/artifact/BdZkCFhAH738CMAB4HPBdM

Never store here: Tuya local keys (`~/homeassistant-trial/tuya_local_keys.json`), `work/pushover.env`, or the sqlite data stores.

## Folders

Primary folder is the `Files location` in INDEX.md. List only additional folders here.

| Folder | Role (Routed / Reference) | Receives |
|---|---|---|
| Mac `~/.solarpulse-monitor` | Reference (runtime) | Live service code and data; code changes are committed to the GitHub repo |
| `SI/Personal/Home Automation/backups` | Routed (daily backup) | Automated daily 03:15 PKT online SQLite backups + non-secret config/state (`latest/` and 14-day `archive/`) via `com.rashidiqbal.autotung.backup` |
