# home-automation — Status

Last updated: 2026-12-06 11:30 PKT [claude]

> 2026-12-06 12:35 PKT: Heater safety fixes live 12:31 (cd076be): grid carries non-solar heats (guard raises on-grid min SoC to current SoC, releases after; approved by Rashid), element off after 5 min missing inverter data, stop writes unthrottled/unbudgeted, lost off-write not a hand press. Backups *.bak-2026-12-06-safety. Editable tariff rates in Settings (work/tariff.json) + billing window 21st-20th on Dashboard (17b534f) deploying. Mon 05:00 = first heater-hold run.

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
| 9 | Installable Mac app (DMG): Swift WKWebView + menu-bar shell | Claude | | Built 2026-12-06: ~/dev/home-automation/macos/dist/Home-0.1.0.dmg; Rashid to install and test. Unsigned (right-click Open first time), this Mac only |
| 11 | Settings: WiFi device search + Dashboard meter card | Claude/Rashid | | Live 2026-12-06 11:46 |
| 12 | Heater 'tubes first' rule (no element before 14:00; 14:00-15:30 top-up to 50 °C only if tube rise won't reach it by 16:30; stop on first grid/battery draw) | Claude/Rashid | | Approved 2026-12-06, live 2026-12-06 11:46 (backup geyser_logic.py.bak-2026-12-06-tubes) |
| 13 | Review safety fixes 1,2,5,10 | Claude | | Live 2026-12-06 12:31 |
| 14 | Peak/off-peak rates from Rashid -> Settings › Electricity rates | Rashid | | Open |
| 10 | Air conditioning tab (5 Gree units) | Claude | | Tab built 2026-12-06 (not-connected state). Next: Rashid binds units to home WiFi in Gree+ app, fixed IPs, names rooms; then local read in the 60 s poll; control only after Rashid's OK |
| 7 | Give weekend hot-water times (placeholders in use) | Rashid | | Open |
| 8 | Verify first live weekday morning heater run (Mon 2026-12-07 05:00) and first solar-surplus run | Claude/Rashid | 2026-12-07 | Open |

## Blockers

- Deploy (restart of the live service, LAN port opened) awaits Rashid's go.
- OneDrive `SI/Personal` folder access (action 4).
