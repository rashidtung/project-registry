# home-automation — Decision Log

| Date | Decision | Basis |
|---|---|---|
| 2026-12-06 | Build the app by coding directly on the Mac; no Firebase. Runtime fully local: SolarPulse serves the app on the home WiFi | Firebase Studio closed to new workspaces 2026-06-22 and shuts down 2027-03-22; cloud hosting conflicts with the LAN-only, low-latency goal. Rashid chose this option |
| 2026-12-06 | Project ID `home-automation`; code in private GitHub repo `rashidtung/home-automation` | Rashid's instruction; registry rule that code lives in GitHub |
| 2026-12-06 | Add a TV-lounge wall touch panel as a household HMI (view open to all, limited control scope) | Rashid's requirement |
| 2026-12-06 | Deploy server changes and the app together (no interim restart) | Rashid's choice |
| 2026-12-06 | Design: Control room look (dark, technical) on phones; Calm home look (plain words, light by day, dim at night) on the lounge wall panel | Rashid's choice from three directions |
| 2026-12-06 | App restyled on the Tstop template (tokens, Inter, cards, tiles, buttons from rashidtung/tstop tstop-components.css), replacing the Control room / Calm home looks | Rashid: "use the template I finalized for Tstop" |
| 2026-12-06 | Phone app is tabbed like Tstop: Home (common dashboard), Solar, Heating; each future system gets its own tab. Lounge panel stays the dashboard view | Rashid's instruction |
| 2026-12-06 | Focus on ONE app first: Tstop tabs along the top (Dashboard, then a tab per system); phone and lounge-panel variants later | Rashid |
| 2026-12-06 | End state: installable Mac app (DMG). Recommended: native Swift WKWebView + menu-bar shell over SolarPulse; Electron rejected for load | Approved by Rashid 2026-12-06 11:07 PKT (Swift over Tauri/Electron) |

## 2026-12-06 — Air conditioning tab [claude]
- Rashid asked for an Air conditioning tab. Added as tab 4 (#/aircon). The 5 Gree units are not on the LAN, so each shows "Not connected" until SolarPulse publishes `aircon.units` in /status.
- Path to connect: Gree+ app WiFi binding, fixed IPs, one-time local bind (Gree local UDP protocol, e.g. greeclimate), read inside the single 60 s SolarPulse poll. No AC control without Rashid's OK.

## 2026-12-06 — Heater: tubes first [claude]
- Rashid: the geyser is an evacuated-tube solar unit; sun heats it directly. Chose 'Tubes first, late top-up': no element before 14:00; 14:00-15:30 element top-up to 50 °C on solar surplus only if measured tube rise won't reach 50 °C by 16:30; stop on first reading of grid import or battery draw.

## 2026-12-06 — Grid carries the element [claude]
- Rashid: no battery for the water-heater element. Approved new automatic inverter write: before morning/floor/manual heats the discharge guard sets on-grid min SoC (battery_discharge_depth) to current SoC; releases to 50% after. Not for the afternoon solar top-up. Off-grid never. Release exempt from the 24/day budget. Plus review fixes 1, 2, 5.

## 2026-12-06 — Export credit varies [claude]
- Rashid: society (Model Town) credits exports at the off-peak rate but only the share absorbed inside Model Town (LESCO doesn't pay it for the rest); varies monthly, can't be modelled. Bill estimate now a range: full credit vs export_credit_share (default 71% = Sep 2026, 353/497), editable in Settings. Live 12:49 (d56d3dd).
