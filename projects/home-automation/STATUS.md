# home-automation — Status

Last updated: 2026-12-12 12:25 PKT [claude]

> 2026-12-12 12:25 PKT [claude]: r54 (`d061c01`, branch `claude/lan-server`) pushed to `release` on Rashid's "publish" and his confirmed battery values; it installs by itself when the element is off. Contents: (1) new screens from the approved mockups, dark theme, phone and lounge-panel layout: Dashboard power flow with power-cut state, Solar battery first (gauge with stop / half-current / reserve marks, current limit, battery temperature, 24 h grid strip), Heating tank with plan bar, target selector and temperature curve; details as closed rows in Solar and Heating (no Data tab). (2) Battery: reserve follows battery temperature (cold at or below 26°C: 90%; warm after daily minimum above 27°C for 3 days: 70%), discharge guard off, battery never feeds the heater (heater hold + element off on battery discharge). Finding 12 Dec (24,400 readings): BMS gives 50 A instead of 100 A when SoC <= 60% and battery <= 25.0°C; all 3 dark events (7, 8, 11 Dec) had 50 A; reserve 90% keeps 100 A while on-grid. (3) Heater: one target for the whole day (55°C, selectable 50-65 on the Heating tab, Setting `heater.morning_target_c`), element keeps the target in the shower time, morning start from heat rate 7°C/h (earliest 03:00/05:00), solar surplus 08:30-16:30, grid keeps the target in the day, hand-set target wins, notices (not ready / cold / controller offline). Also live since r40/r41: transfer recorder (10 s reads in power cuts + 10 min after). Open: refill control (cause of the cold fills in showers unproven; needs a test with controller level preset or a smart switch on the fill pump, on Rashid's typed words); what draws the ~1.1 kW battery step at grid return (read `/transfers` after the next power cut); verify r54 install.

> 2026-12-12 08:15 PKT [gemini]: Automated daily backup configured and verified: `~/.solarpulse-monitor/work/backup/backup.sh` (master copy in `docs/autotung-backup.sh`) runs daily at 03:15 PKT via launchd `com.rashidiqbal.autotung.backup`. Uses SQLite online backup + `PRAGMA quick_check`, excludes secrets (`pushover.env`, `app_access.json`, Tuya keys), writes latest snapshot to `SI/Personal/Home Automation/backups/latest/` and keeps 14 days of `.tar.gz` archives in `backups/archive/` (first run 4.1 MB).

> 2026-12-12 08:11 PKT [gemini]: Created OneDrive folder `SI/Personal/Home Automation` (owner requested handover to Gemini). Verified live runtime data in `~/.solarpulse-monitor/work/` (`battery_diagnostics.sqlite3`, `solar_billing.sqlite3`, `geyser_history.sqlite3`, `mobile_alerts.sqlite3`, `activity.jsonl`, `tariff.json`, state/mode files). `Auto-Tung.app` is currently on r38 (Data tab, `d18b739`); `origin/release` is at `a486e03` (Transfer recorder), queued by `autotung-updater` while the heater element is on.

> 2026-12-10 10:10 PKT: r35-r37 (9 Dec): r35 10 s controller watch in the shower window; r36 all-day fill control ran 1.5 min; Rashid directed "understand the controller logic first, do not override", so r37 (e861191, installed 09:14, current) has fill control and shower hold OFF by default, record only. Morning 10 Dec: heat on 05:02 at 38°C, 55°C at 07:00 (ready 07:15 met). Showers: tank 54 -> 43°C in 27 min (07:11-07:38), level 100 -> 80 -> 100 twice, fill switch (DP101) never on at the 10 s watch, no Auto-Tung fill since 6 Dec. Boost 07:43-09:31 to 50°C. 9 Dec evening: Boost 19:47, 48°C at 20:30; tank 49 -> 41°C 21:32-22:23 at a constant 100% level. Working hypothesis (not proven): cold water enters the tank through the hot pipe at a mixer (pressurized cold line, non-pressurized tank), not through the controller's fill. Asked Rashid about mixers/pressure pump; test = close the geyser hot outlet valve and watch the level, or fit a non-return valve. Temperature preset still 75 (prior 50). No power cut, restart or controller outage in the morning; 1 inverter read lost overnight.

> 2026-12-09 08:40 PKT: 8 Dec 20:30 tank was 48°C (no evening rule; large draw + 50 min controller refill at 10:30; tubes peaked 51°C). r34 (9c15ffa) self-installed 08:35: evening hot-water target in Settings (default OFF; 55°C at 20:30; heats before the 17:00 peak to target + loss) - Rashid to switch on. Temperature preset 75 did NOT stop the small fill after a shower (9 Dec 07:29-07:45, fill switch never on); cause open, asked Rashid how cold water feeds the geyser; preset still 75 (prior 50). Morning 55°C met at 07:07.

> 2026-12-08 08:50 PKT: Controller filled itself at 06:45 (level 80%, tank 50°C, <2 min, -2°C); no Auto-Tung write. Working rule: controller adds cold water when tank >= temperature preset and not full. Rashid approved and typed the request: temperature preset (DP106) 50 -> 75 written 06:57 (rollback 50); not yet tested by a shower, review 9 Dec 08:45. r33 (fa03e30) self-installed 08:11: refill hold has its own start time (weekday 06:00, Settings). Morning heat reached 55°C only at 07:58 (shower at 06:42); ready time is his to move in Settings. Dongle bound to RP-AX56 extender 7 Dec 21:28: link stable, 1 lost read in 11 h.

> 2026-12-07 18:30 PKT: r32 (66bdae0) self-installed 18:23: Heating "Element energy" card (daily kWh by grid/solar/battery from element on-time x 1.65 kW, grid totals; element power and days in Settings; counts from install). Inverter dongle WiFi link degraded all day since the 06:54 router restart (ping loss 10% at 09:40, 70% at 18:26; 4-9 lost reads/h): Rashid asked to power-cycle the dongle; LAN cable is the permanent fix. Tubes alone took the tank 48 -> 58°C today.

> 2026-12-07 09:40 PKT: r30 installed 07:46, r31 (074bb24) self-installed 09:22. r31: shower-time refill hold (switches off a controller-started fill from ready to showers end; on/off + level limit in Settings; unproven on the controller until 8 Dec showers) and heater history (work/geyser_history.sqlite3, GET /geyser/history, Heating "Last 24 hours"). Refill today: no fill in Rashid's shower; controller's own fill at ~50% after the second shower; 49->45°C drop cause open (tube cold water suspected). Boost 55 ended on the 2 h limit at 48°C. Open: inverter read failures rose 07:00-09:30 (5-min missing-data rule cut the boost 9 min).

> 2026-12-07 07:35 PKT: Trip 06:54: inverter went to backup with grid V present; backup output then dropped ~9 s (06:54:51-06:55:00, Mac charger log), router (on backup output) rebooted, LAN down to 07:01. No inverter/BMS error now; cause needs the SolarGo/SEMS event code (asked Rashid). Advised: router mini UPS. Morning target 55°C (r29). Standing rule (Rashid): nothing he may change is fixed in code. r30 (f893f64) released: Settings > Rules and targets edits heater times/targets, boost range, solar top-up, night, peak hours, grid watch, grid-fail volts, battery reserve/limit (hard caps kept). Installs after the element is off. Lesson: inverter answers one Modbus client; no side reads while the service runs.

> 2026-12-06 19:15 PKT: r28 (f7065a9) self-installed unattended 19:03 (34 s). Rashid: no siren, plain notification; grid watch every 30 s (his choice), 10 s only while a phone screen is open (~2 reads/min, 0 failures). Mac window gives desktop grid notice (needs his Allow) and opens at login.

> 2026-12-06 18:40 PKT: r25 live (self-installed 18:35): 10 s grid watch (Rashid's choice) + siren push retried until sent (internet drops in power cuts: 2 of 7 outages lost on 6 Dec); alarms banner + 24 h list; boost 40-60°C; one-glance Dashboard; UI text to Rashid's writing rules. r26 (window at login) released. FileVault on: after restart, log in once. Open: router on backup circuit?

> 2026-12-06 18:25 PKT: First self-update proven: r24 (de349da, window crash fix) installed by the updater 18:23:21-18:23:52 PKT, healthy, r23 kept in work/updater/previous. Window app runs. Release process: push to branch `release`.

> 2026-12-06 18:20 PKT: App renamed **Auto-Tung** (Rashid). Cutover done 18:17 PKT with Rashid's OK: /Applications/Auto-Tung.app (r23, 45dfd8a) carries service + screens + updater; launchd com.rashidiqbal.autotung.service replaces com.rashidiqbal.goodwe-mobile-alerts (old plist kept as .disabled; undo macos/rollback-to-solarpulse.sh); updater com.rashidiqbal.autotung.updater every 15 min installs pushes to branch `release` (tests, build, swap, 3-min health, auto-rollback; not 04:30-07:30, power cut, element on). Data unchanged in ~/.solarpulse-monitor/work. Window crashed on start (nil URL); fix r24 de349da released 18:19 as first auto-update test.

> 2026-12-06 13:35 PKT: r22 live (383cbc8, restart 13:30, backups *.bak-2026-12-06-lastgood): screens keep last good readings + age when an inverter read fails (server lastGood in live snapshot, phone caches last snapshot), top-bar spinner while reconnecting/retrying, banner only after 5 min; Solar tab bought/sold from grid meter. Cause of dashes: fresh page loads (iOS background eviction, auto-reload on deploy), not inverter: 0 failed reads 6 Dec, 24 on 5 Dec.

> 2026-12-06 13:15 PKT: App header shows revision + update time (r21 · 6 Dec 13:13, commit ce96b36, web-only deploy, backup web.bak-2026-12-06-rev). Open screens poll /build.json every 60 s and reload on a new revision. Rashid's iPhone paired as owner 13:14 PKT. Meter card shows only today + billing month (21st-20th), GoodWe analyzer only.

> 2026-12-06 12:45 PKT: Live since 12:39 (af55f96): Boost/Cancel immediate; viewer-driven 10 s light inverter reads while Dashboard/Solar visible (ONE-DAY TRIAL from 6 Dec: review drop stats in /status polling + daily log line on 7 Dec; auto-stops on 3/20 failures; rollback echo off > work/fast_poll_mode); utility meter registers estimated from Sep 2026 bill (work/meter_baseline.json overrides). Rates from Sep bill saved (MDI 3.6304). Heater safety fixes live 12:31. Pending small fix 5b0... (state swap keeps heater/polling blocks) committed, deploy at next restart.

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
| 4 | Create OneDrive folder `SI/Personal/Home Automation`; save plan copy there | Gemini/Rashid | | Folder created 2026-12-12 [gemini]; plan copy from Claude still to be placed there |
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
| 14 | Rates from Sep 2026 bill | Claude | | Done 2026-12-06 (MDI 3.6304; FPA/QTR adj vary monthly, not modelled) |
| 15 | Fast-read trial review (drops at 10 s vs 60 s) | Claude/Rashid | 2026-12-07 | Open |
| 10 | Air conditioning tab (5 Gree units) | Claude | | Tab built 2026-12-06 (not-connected state). Next: Rashid binds units to home WiFi in Gree+ app, fixed IPs, names rooms; then local read in the 60 s poll; control only after Rashid's OK |
| 7 | Give weekend hot-water times (placeholders in use) | Rashid | | Open |
| 8 | Verify first live weekday morning heater run (Mon 2026-12-07 05:00) and first solar-surplus run | Claude/Rashid | 2026-12-07 | Open |

## Blockers

- Deploy (restart of the live service, LAN port opened) awaits Rashid's go.
- Plan copy from Claude project "Home Automation" still to be copied into `SI/Personal/Home Automation`.
