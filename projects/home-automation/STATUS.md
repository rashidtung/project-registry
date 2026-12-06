# home-automation — Status

Last updated: 2026-12-06 [claude]

> 2026-12-06 11:10 PKT: SolarPulse restarted on the new code at 10:12 PKT (listening 0.0.0.0:8787, poll loop and heater logic running, no new errors). One app with Tstop tabs on top (Dashboard, Solar, Heating) is live in web/. Next: measure Mac load; Rashid to approve the DMG approach.

## Current state

- Home automation for Rashid's house, built on SolarPulse, the Python service on the MacBook (`~/.solarpulse-monitor`, launchd `com.rashidiqbal.goodwe-mobile-alerts`). SolarPulse reads the GoodWe GW12K-ET inverter and the Tuya solar water-heater controller over the LAN every 60 s, runs the battery discharge guard and the water-heater logic (live since 2026-12-06 08:27 PKT), and sends Pushover alerts.
- Home Assistant (`~/homeassistant-trial`) is a trial dashboard only and is to be replaced by Rashid's own app.
- Next phase: a LAN-only web app served by SolarPulse for the phones and a wall-mounted touch panel (household HMI) in the TV lounge. Plan: Claude Doc "Home energy app: architecture and first-screen plan" (https://claude.ai/artifact/BdZkCFhAH738CMAB4HPBdM), awaiting Rashid's approval.
- Standing rules (battery limits, single 60 s poller, Rashid's OK before manual inverter/heater writes, Tuya local keys never exposed) are in the SolarPulse brief; see refs.md.

## Open actions

| # | Action | Owner | Due | Status |
|---|---|---|---|---|
| 1 | Approve the app plan (architecture, Now screen, wall panel, control protection) | Rashid | | Open |
| 2 | Create private GitHub repo `rashidtung/home-automation` | Rashid | | Done 2026-12-06 |
| 3 | Grant Claude folder access to `~/.solarpulse-monitor` (done) and OneDrive `SI/Personal` (open) | Rashid | | Partly done |
| 4 | Create OneDrive folder `SI/Personal/Home Automation`; save plan copy there | Claude | | Blocked by 3 |
| 5 | Put SolarPulse code under git in the repo (exclude `work/` data, `pushover.env`, Tuya keys) | Claude | | Done 2026-12-06 (main) |
| 6 | Phase 1: LAN bind + subnet check, owner/panel tokens, static serving, `/events` live updates | Claude | | Built on branch `claude/lan-server`, 48 new tests pass |
| 6a | Phone Now screen (Control room look) + lounge wall panel (Calm home look) + pairing page | Claude | | Built on branch `claude/lan-server` (app/ source, solarpulse/web/ build); checked against sample data |
| 6b | Deploy server + app together to the Mac and restart SolarPulse | Claude/Rashid | | Files swapped in 2026-12-06 10:10 PKT (backup `bridge/solar_bridge.py.bak-2026-12-06-lan`; tests pass on the Mac venv). Restart awaits Rashid running `launchctl kickstart -k gui/$(id -u)/com.rashidiqbal.goodwe-mobile-alerts` (Mac permission check blocked Claude) |
| 6d | Tabs (Home, Solar, Heating) built and copied into ~/.solarpulse-monitor/web (live after the restart) | Claude | | Done 2026-12-06 |
| 6c | Pair devices via http://localhost:8787/pair on the Mac; allow Python incoming connections if macOS asks (firewall is on) | Rashid | | Open |
| 9 | Installable Mac app (DMG): Swift WKWebView + menu-bar shell | Claude | | Approved 2026-12-06; building |
| 7 | Give weekend hot-water times (placeholders in use) | Rashid | | Open |
| 8 | Verify first live weekday morning heater run (Mon 2026-12-07 05:00) and first solar-surplus run | Claude/Rashid | 2026-12-07 | Open |

## Blockers

- Deploy (restart of the live service, LAN port opened) awaits Rashid's go.
- OneDrive `SI/Personal` folder access (action 4).
