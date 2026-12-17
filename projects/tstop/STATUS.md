# tstop — Tstop

Last updated: 2026-12-17 [claude]




## 2026-12-17 19:07 PKT checkpoint [claude]: design-system audit fixes merged and published, web 20261217.08 live

- Owner decision 16:51 PKT on the card "Publish the fixed dashboard as shown in the before and after pictures?": Publish as shown.
- tstop PR #274 merged (main fe792f4). Publish run 50046385574 (web only): job `design` (the new rendered check) and job `web` passed. Web 20261217.08 read back on halspot.com, tstop.web.app and the dashboard host.
- Live now: the 18 audit fixes (F01 to F18) on the website. The rendered design-system check runs in PR checks and is the first job of every publish.
- Not live: the same changes in the Windows shared pages. They go with the next Windows release, which needs the owner's approval.
- Open: (1) the release audit is NOT CLEAN on main (about 25 checks not updated for the round 4 to 9 pages); the owner accepted this for this publish, the checks must be brought up to date; (2) touch size for links, chips, day segments and switches; (3) Approve a computer text boxes are 40 px (named debt in the rendered check).

## 2026-12-17 16:15 PKT checkpoint [claude]: design-system audit fixes built, tstop PR #274 open, waiting for the owner

- Owner instruction 14:14 PKT: "implement everything" (the 18 findings F01 to F18 and the rendered check).
- tstop PR #274 (branch `claude/project-thread-i2yayj`, head 5e07445, web label 20261217.08; includes main 422a0b0 with the round 9 Time page). Not merged, not published.
- Built: dialogs and sign-in on the catalogue (new scope `@T`, `.tc-dialog`, `.tc-label`); one drop-down (`.tc-select`, catalogue arrow); older `--ts-*` names give catalogue values; Today pass buttons; Family row; phone frame (six menu items incl. Family, switcher and alerts on the dark bar), phone tiles, phone Family rows, phone Settings rows, Usage figures, old Apps and Time phone rows; touch size 44 px for buttons, tabs, text boxes, drop-downs (`--m-ctl`, `--m-touch`). Catalogue written and visual pages updated.
- New gate: `tools/design-rendered.check.mjs` (dashboard drawn at 1440 and 390 px): 213 faults on main before, 0 on the branch; in PR checks and first job `design` of the publish workflow. One named debt: 40 px text boxes of Approve a computer.
- Checks: 638 web and tooling tests, 60 function tests, components gate 5 of 5, hosted PR checks green. Release audit: NOT CLEAN on the branch (25 failed) and on main (27 failed); the branch fixes L1.01 to L1.04 and closes ledger entries F27 (L1.01), A29, A30; the remaining failures are on main too (checks not updated for the round 4 to 9 pages).
- Open: (1) owner decision to publish as shown (catalogue changes were not shown to him before the build); (2) the release audit checks that are out of date on main; (3) touch size for links, chips, day segments, switches; (4) Approve a computer text boxes. Pictures: project files `design-system-audit-2026-12-17/after/`.

## 2026-12-17 12:00 PKT checkpoint [claude]: design-system audit of the parent dashboard (findings only, nothing changed)

- Owner asked 17 Dec for a page-by-page audit against the catalogue, desktop and phone. Done on tstop main 4579cea (web 20261217.04): 76 views at 1440 and 390 px, light and dark, on the simulated family; computed looks of every text, control and box compared with the catalogue.
- 18 findings (F01-F18): 5 broken or unreadable (new Apps page rows and Settings sideways scroll at 390 px, phone top area and alert contrast, Family cell overlap at 1440, Usage figures at 390), 9 off-catalogue (dialogs and sign-in on the old design-system.css tokens, native selects, Today buttons, Time 18 px heading, 10.8 px text on Family), 4 weak phone layouts with no catalogue rule.
- The publish gate (tools/components.test.mjs) passes 5 of 5 on this build: it reads stylesheet text only, skips index.html and design-system.css, and renders nothing at 390 px. Six gaps listed in the report.
- Report: project files design-system-audit-2026-12-17/ (HTML with pictures, MD list, captures, scripts). Copy to SI/Personal/Tstop pending the office PC link.
- Next: owner ranks the fixes; fixes follow the catalogue-first rule (catalogue and mockup, approval, build). Proposed: a rendered design-system check in the gate; phone frame and touch-size rules in the catalogue.

## 2026-12-17 07:05 PKT checkpoint [claude]: daily-use round 9, the Time tab (D166-D187)

- grill-with-ui (fc0de40, localhost on the owner's MacBook) run with Rashid; 22 questions, all answered as recommended (send #1, 02:02 UTC).
- Decisions: keep Shared time + Own time ("Individual time" renamed); time set only on Time, Apps cards link there; School days / Weekend rows; one sentence per row, allowed hours optional and for all limited activities; one week view ("only this day / every Saturday"); one "Give extra time today", waiting for an offline PC until midnight; weekly pass = 1h extra Shared time (wording follows code); Time shows only the PC's applied plan, no tiles; "at most Xh" per day; per-child plan; offline restart gets only the 30m offline time; done = stranger, sentence and clock tests.
- 44 Time states (TM1-TM44), 11 can show something wrong today, 24 with no check. Branch claude/grill-round9 pushed (docs only, no PR yet). Copy in SI/Personal/Tstop/grill-round9-time-2026-12-17.md.
- Next: website release removing the wrong figures (D187); mockup of the new Time page for Rashid; Windows items need his approval.

## 2026-12-15 08:30 PKT checkpoint [claude]: Windows 0.1.32 released (daily-use rounds 1-3); release date moved

- Daily-use grill rounds 2 (Today, Settings; D15-D28) and 3 (Usage, Family, Protection & browsers; D29-D44) done; owner approved both wording mockups "as shown". Built and merged: tstop PRs #220-#225, #227-#231, #233 (web), #234 (Windows). Not built: D21 (needs a database rules deploy), D36 "incl. extra" Used cell.
- GitHub Actions stopped 14 Dec 14:38 PKT (billing). Local checks on the office PC failed: its security software blocks creating repo files (extension scripts, test files) and drops the Remote Control session. Owner raised the Actions budget 15 Dec 06:58 PKT; included minutes reset on 31 Dec, so keep Actions use lean.
- Web UI 20261215.01 then 20261215.02 published, read back on all 3 hosts. CI caught a D32 regression (clock rollback added time), fixed before merge.
- Owner chose "Release 0.1.32 now" 15 Dec 08:22 PKT: PR #236 merged (main 37103f6), release run 49454553016, release 0.1.32-c321ec903dc6. Family PCs auto-update within ~6 h.
- Schedule: 17 Dec go/no-go held. Owner tests until 20 Dec, away 21-30 Dec. New plan (owner card 14 Dec): go/no-go 2 Jan 2027, invites ~5 Jan.
- Next: owner tests 0.1.32; D21 rules field + deploy card; Windows layout for the Browsers card (mockup); fail-first checks for open first-use gaps.
## 2026-12-14 10:35 PKT checkpoint [claude]: round 1 daily-use fixes merged; web 20261214.01 live

- Rashid approved the 12-screen round 1 wording mockup "as shown" (09:08 PKT).
- Merged to tstop main: #220 counting (idle stops after 2 min, clock forward gives no new day, only what is on screen counts), #221 Time (Individual-time move asks "Give more time", no hidden caps, saved time zone shown), #222 Apps (every change saves by itself, "Applied on <PC> at <time>" with one Undo, website line), #223 Usage (bad figure shows Unknown, Today shows only Used/limit, Usage measure line), #224 web label.
- Web UI 20261214.01 published (release run 49217877702, web only), read back on halspot.com, tstop.web.app and the dashboard host.
- Windows side of these fixes is merged, NOT released: needs film + built screens beside the mockup, then Rashid's release card (0.1.32).
- Still to build: New apps on Today (D5), deleted activity names in Usage (D6 PC side), row status only from the PC (A11, A23, A24), spent not reserved time (L3), server-clock report times (L17, L18), T14, T29, A15, L14. Then rounds 2 and 3.

## 2026-12-14 09:10 PKT checkpoint [claude]: daily-use states round 1 (Time, Apps & websites, time logging), docs PR #219

- grill-with-ui (fc0de40, localhost on the office PC) run with Rashid; 14 questions, all answered as recommended (send #1, 09:00 PKT).
- Decisions: idle stops counting after 2 min (not a playing video or a game in front); only what is on screen counts; forward clock jump gives no new day (server clock); one save model, every Apps/Time change saves by itself with one Undo; Move to Individual copies Shared time and asks as more time; deleted activity keeps history as "<name> (deleted)"; rules zone defines today; Today shows only Used / limit.
- docs/design/DAILY_USE_STATES.md: 80 states (T30, A25, L25), 22 with no check, 24 marked as possibly wrong on screen today (trust rule), each with a fix. tstop PR #219 (docs only, open). Copy in SI/Personal/Tstop.
- Next: Rashid reviews PR #219; catalogue + mockups for the new wording; failing checks before fixes; rounds 2 and 3.

## 2026-12-14 07:45 PKT checkpoint [claude]: Windows 0.1.31 and web 20261213.05 released (first-use wording)

- Owner approved the 15-screen first-use wording mockup 13 Dec 21:25 PKT. Web part (W2, W5, A2, A8, A9, A11, D3) live 13 Dec as web 20261213.04 (tstop PR #217).
- Windows part, tstop PR #218 (main 7621d4e): Setup link "without an online account" removed (S1/S6); Update from X to Y / already installed / removed-from-family screens (S7-S10); pairing "No internet" (P4, only when Windows reports no network); code expiry in the QR link (A8); child window "Tstop is updating" with reopen after the update (C10); Settings "Updated to <version> at <time>" from the verified install receipt (C11).
- Gates: PR checks, full Windows verify, first-install film (pairing ready 21 s), smoothness capture, audit CLEAN 20261214-021713. Built screens beside mockup sent; owner chose "Release 0.1.31 now" 14 Dec 07:17 PKT. Release run 49198537423; Web UI 20261213.05 read back on halspot.com, tstop.web.app and the dashboard host.
- Lesson: a CI run started by dispatch did not notify the thread; it sat green overnight. Check run state directly.
- Next: owner hands-on test of 0.1.31; fail-first checks for main-path gaps W1 S4 P3 P6 P7 A7 and C9; audit exit criteria per D8; go/no-go 17 Dec.

## 2026-12-13 20:45 PKT checkpoint [claude]: first-use states written (grill-with-ui design interview)

- Owner asked to use the grill-with-ui skill (github.com/jasonku09/grill-with-ui) because 0.1.26 to 0.1.30 each failed his first-use test. Vetted: MIT, Node built-ins only, no outside network calls, localhost only; 60 unit tests pass. Run on the owner's MacBook by Remote Control from a copy pinned at fc0de40; nothing installed into his skills, no software installed.
- Owner took 14 decisions (all as recommended), incl.: "This computer only" hidden for the private release; a screen that is not sure says only the fact and one next step, with a time limit on every waiting line; Setup tells apart update / already installed / removed from family; only the family owner's Google account approves; a removed PC is uninstalled and set up fresh; GO needs the main path to pass, other gaps signed off one by one.
- docs/design/FIRST_USE_STATES.md: 63 states, 18 with no check. Main-path gaps for GO: W1, S4, P3, P6, P7, A2, A7; C9 (PC's own password replaced at pairing) not proven in code, needs a fail-first check. tstop PR #216 (docs only).
- Next: catalogue update and mockup of the new wording rows for owner approval; fail-first checks for the 7 main-path gaps and C9; audit exit criteria per D14; build, film every row; go/no-go 17 Dec.

## 2026-12-13 17:05 PKT checkpoint [claude]: Windows 0.1.30 and web 20261213.03 released (owner faults R14, R15 from Reema's laptop)

- Owner installed 0.1.29 on Reema's laptop "on this computer only" (13:31 PKT) and found: R14 Settings > Connect to parent portal stuck on "Opening the pairing screen…"; R15 after the Parent controls password "another window pops up" instead of the parent view in place.
- Causes: R14 the pairing dialog opened inside the Settings page's WebView2 message handler (no WebView2 events reach a dialog loop run there). R15 Parent controls were shown in front at once, blank for about 1 s, 10 px off the child window near the screen edge.
- Checks written first and failing on 0.1.29: Settings pairing UI check; new smoothness capture of the drop-down unlock. Both pass on 0.1.30. tstop PR #214 merged (main 263f70e); all PR checks green; audit CLEAN (20261213-092447). Built sheet: project files local-install-fixes-2026-12-13/.
- Owner chose "Release 0.1.30 now" (16:52 PKT). Release run 49106165127: clean-pilot 0.1.30-a245989ceca7; read back: signed-in release check returns 0.1.30, Web UI 20261213.03 on all three hosts. Docs PR #215.
- Watch: Apps editor UI check "adding a website stays unsaved" failed once and passed on the next run (now logs service calls on failure).
- Next: Reema's laptop updates to 0.1.30 then pairs from Settings; family PCs auto-update; R11 (Settings first frame); go/no-go 17 Dec.

## 2026-12-13 13:35 PKT checkpoint [claude]: Windows 0.1.29 and web 20261213.02 released (pairing fixes, Uninstall and Quit in Settings; carries 0.1.28)

- Owner approved the pairing/Uninstall mockup (08:23 PKT), chose Quit for parents only with the family password (08:24 PKT), and approved the Quit mockup by message ("add these improvement get 1.0.29 ready", 12:39 PKT). 0.1.28 was folded into 0.1.29 and never released on its own (PR #211 closed as shipped in #212).
- tstop PR #212 merged (main 5fa48f6): R12 phone approval (computer name from the QR link, reason above Approve, reset link on a wrong password); R13 "Connect your parent" on a computer not yet approved; Settings > Uninstall without a second password; Quit (tray item and Settings, family password checked by the service, closed note kept until Tstop opens again, phone Check this PC "Tstop closed"). Wording deviations for the trust rule named in the catalogue (Q2/Q4).
- Gates: unit 571 pass, Windows CI, film, capture and check pass on the release head; audit CLEAN (run 20261213-080125). Built pictures beside the mockups sent (project files pairing-uninstall-built-2026-12-13/, quit-built-2026-12-13/).
- Owner chose "Release 0.1.29 now" (13:11 PKT). Release run 49085777025: clean-pilot 0.1.29-7568b2eb9018; read back: signed-in release check returns 0.1.29, Web UI 20261213.02 on all three hosts. Docs PR #213.
- Next: family PCs auto-update within about 6 hours (then a phone password reset reaches them); owner pairs Reema's laptop; R11 (Settings first frame); go/no-go 17 Dec.

## 2026-12-13 08:35 PKT checkpoint [claude]: catalogue C deployed and published; pairing faults R12/R13; Uninstall in Settings mockup

- Owner ran deploy-tstop-37d3017.sh (~07:59 PKT): all 18 functions incl. resetFamilyPassword and deviceStanding; live probes answer 401 without credentials. Web publish run 49059191784 read back on halspot.com/tstop, tstop.web.app/tstop and the dashboard host: "Reset family password…" live (revision label still 20261212.02; 20261213.01 comes with 0.1.28).
- tstop PR #211 (draft): Windows 0.1.28 version bump (build 2026121301) plus BACKEND_STATE and ONLINE_PROJECT updates. Release card posted; merge and release only after owner approval.
- Owner test on Reema's laptop (fresh 0.1.27): pairing stuck. R12: phone Approve stayed grey (no child preselected with two children, computer name empty; reason written below the button), so the password was never checked; family credential set, not reset. R13: a PC not yet approved shows a parent password box that cannot work. Owner given the steps to pair.
- Owner request 08:20 PKT: uninstall available in Settings for parents. Mockup sent (project files pairing-uninstall-mocks-2026-12-13/): R12 web fix, R13 and computer-name prefill and Settings > Uninstall (no second password, Windows admin prompt once) in Windows 0.1.29. Approval card open.
- Next: owner cards (0.1.28 release; mockup); failing checks before fixes; R11; go/no-go 17 Dec.

## 2026-12-12 23:40 PKT checkpoint [claude]: family password reset from the phone and uninstall way out built (catalogue C), not deployed

- Owner approved the C3 mockup "as shown" (22:36 PKT). tstop PR #210 merged (main 37d3017): cloud functions resetFamilyPassword (Google sign-in from the last 5 minutes; only a new salt and hash leave the browser) and deviceStanding (a computer asks with its own secret: member + new check value, or removed for 30 days after Remove); web Family password section and reset dialog (each computer shown only from its own report); Windows 0.1.28 code: the PC takes the new password, says once "changed from your phone", uninstall window "Forgot the family password?" and uninstall without password once the server says the computer was removed.
- Gates: unit 562 pass, server tests pass, smoke PA-25 pass, audit CLEAN (run 20261212-175410), Windows CI pass (first run hung on a service call inside the unlock dialog constructor; fixed in 62a5348), film and smoothness capture pass.
- Not deployed, not published, not released. Asked the privacy thread for the combined Cloud Shell deploy from 37d3017 (owner runs it). Order: functions deploy and read-back, then web publish, then Windows 0.1.28 release (owner approval).
- R11 (Settings first frame) still open.

## 2026-12-12 21:20 PKT checkpoint [claude]: Windows 0.1.27 and web 20261212.02 released (clean uninstall, reinstall fix)

- R10 (high, owner 20:35 PKT): 0.1.26 reinstall on Reema study showed "Update Tstop" and no pairing. Cause: Setup chose update whenever C:\ProgramData\Tstop\settings.json existed; the uninstall had left the data folder (connection to a computer already removed from the family). Manual clean-up steps sent. First-install film now runs after leaving that data (check W7.06): failed on 0.1.26 (run 48992672321), passes on the fix.
- Owner 20:44 PKT: publish the fix; wants a clean one-click uninstall with no restart.
- tstop PR #208 merged (main 6569873): Setup updates only an installed Tstop and clears leftover data before a fresh install; one-window uninstall in the Tstop look (catalogue B: always removes everything, ends Tstop's own programs, retries 15 s so no restart unless a file stays locked, honest restart/failure states); pressed buttons (catalogue A) on web and Windows; version 0.1.27 build 2026121202. Gates: unit 555, audit CLEAN (79 pass), Windows build + uninstall UI test pass, film W7.02-06 pass (QR 23.8 s).
- Smoothness capture showed one 80 ms partial Settings frame (R11, low; same pages passed on the previous build). Owner chose "Release now" (21:00 PKT).
- Release run 48995511059: clean-pilot 0.1.27-32f35ee75e1b; read back 12 Dec ~21:15 PKT: Web UI 20261212.02 on all three hosts, signed-in download check returns 0.1.27. Docs PR #209.
- Next: owner uninstalls Reema study (old uninstaller, Keep settings unticked) and installs 0.1.27; family PCs auto-update to 0.1.27; fix R11; C3 phone password-reset mockup for approval, then C (needs a functions deploy); go/no-go 17 Dec.

## 2026-12-12 20:30 PKT checkpoint [claude]: Windows 0.1.26 and web 20261212.01 released (install flow v2)

- 9 Dec: independent review of 0.1.25 (Fable 5.2): 0 critical, 1 high (R01), 2 medium (R02, R03), 5 low (R04-R08).
- 12 Dec owner test on a third PC (Reema study, his family account): install worked; faults: phone plan refused by the PC (R01), Chrome/Edge blocked by the plan (R09), setup card lingered, download step unclear, phone sign-in after scan gave no context.
- Owner decisions 12 Dec (cards): starting plan chosen "On the PC in Setup" (15:16 PKT); install flow v2 mockup "Approve as shown" (16:17 PKT); "Release both now" (20:02 PKT).
- tstop PR #206 merged (main a6560dd): R01-R03, R09, install flow v2 (Setup Start with chips, plan written before the service starts, parity fixture with the web plan, QR carries the choice, phone hides Start with and ticks the plan only from the PC's rules, "Now open the file" download page), version bump 0.1.26 build 2026121201. Gates: unit 552 pass, audit CLEAN, Windows build + UI tests pass, first-install film W7.02-05 pass (QR 23.8 s), smoke PA-23 new.
- Release run 48989954262: website deployed, clean-pilot release 0.1.26-db1c7c6eee50 (setup 25,512,960 B). Read back 12 Dec ~20:25 PKT: Web UI 20261212.01 on halspot.com/tstop, tstop.web.app/tstop and the dashboard host; signed-in download check returns 0.1.26. Docs PR #207 (current state).
- Owner reset Reema study (removed from family, uninstalled) and will reinstall 0.1.26.
- Owner approved (20:17 PKT) the mockup for 0.1.27 (project files uninstall-mocks-2026-12-12): A pressed buttons keep their size with a spinner, nothing moves; B uninstall window in the Tstop look with steps, Tstop closes its own parts, no "keep settings" box; C forgotten family password: remove from family then uninstall without password, plus a phone reset of the family password (Google re-auth). C needs a cloud function deploy (owner approval at deploy time).
- Open question to owner: where tstop.native / the connector were listed during uninstall.
- Next: confirm both family PCs report 0.1.26; owner's reinstall result; build 0.1.27; go/no-go 17 Dec.

## 2026-12-09 07:35 PKT checkpoint [claude]: stale PR triage applied (owner chose "Apply all as recommended")

- Closed with a note: tstop #60, #89, #105, #125, #109 (branches shared no history with main; fixes on main or superseded).
- S08 action pinning redone: tstop PR #204 merged (main 2f07271). Every workflow action pinned to the commit its tag ran on 9 Dec; new check tools/workflow-pins.test.mjs fails on an unpinned action. Audit CLEAN; film and capture runs passed. Not done (owner's call): "production" environment gate (would add approval to every web publish) and branch protection on main (owner-only setting).
- tstop #166 (audit check D6.07, finds A43 date format) updated to main and merged (main d080148); audit CLEAN, 12 expected-fail; ledger now 17 (13 medium, 4 low).
- ONLINE_PROJECT.md current state updated (PR #205). No open tstop PRs.

## 2026-12-08 22:45 PKT checkpoint [claude]: tstop handover docs refreshed for Claude/Codex/Gemini (PR #203 merged)

- Owner asked for clean Claude ↔ Gemini handoffs through the tstop repo. tstop PR #203 merged (main f821bd4; audit change run CLEAN, 75 pass; suites 538/538, functions 56/56); docs only, no publish.
- ONLINE_PROJECT.md top = "Current state — 8 December 2026" table with evidence per line. Confirmed: web 20261208.01 read back 8 Dec on halspot.com/tstop, tstop.web.app/tstop and the dashboard host; Windows 0.1.25 published 7 Dec (run 47758445146); 0.1.24 was never published; functions + rules deployed 6 Dec 17:34 UTC from cf64d9c; halspot.com /privacy and /terms are 404 (S06 open); soojha.com is redirect-only, not retired. Family PCs on 0.1.25 per 7 Dec device reports (not re-read 8 Dec).
- docs/BACKEND_STATE.md: last-deploy record and main-vs-deployed difference (one allowedOrigins line from PR #193, not needed while the env var holds).
- AGENTS.md "Handover documents" rule: PRs that ship or change release state update ONLINE_PROJECT.md top; functions/rules PRs and owner deploys update BACKEND_STATE.md. AGENTS.md is the only home for shared rules; new CLAUDE.md and GEMINI.md only point to it.
- Owner list item B1 is out of date: 0.1.25 is already published and on both family PCs. Still open for the owner: office-desktop install test, soojha.com cleanup, S06 wording, SECP objection reply, S04, S08 branch protection.
- Stale PR triage (#60, #89, #105, #109, #125, #166) sent to the owner for a decision (applied 9 Dec, entry above).

## 2026-12-07 10:50 PKT checkpoint [claude]: Windows 0.1.25 released (owner approved on card)

- Owner asked for 0.1.25 to test the install on his office desktop, then chose "Publish to website now" on the card (7 Dec 10:07 PKT), knowing the same channel updates Muid's and Bazil's PCs within about 6 hours.
- tstop PR #201 (version bump: 0.1.25, build 2026120701, UI 20261206.09) merged, main 4e7fbe0; Windows verify, PR checks and full audit CLEAN.
- Release run 47758445146 (unsigned): website deployed, clean-pilot channel release 0.1.25-53124189bd57. Read back: the signed-in download check returns setup 25,422,848 bytes and update 25,422,336 bytes, matching the published manifest.
- M09 fixed 6 Dec (PR #198): the one-day browser check now runs on a fixed clock; it had failed between 23:30 and midnight PKT.
- The independent review planned before 11 Dec has not run yet; it now reviews the released build.
- A64: no rule save on the family computers since the 6 Dec 22:34 PKT redeploy; next passive check 8 Dec.
- Next: confirm both family PCs report 0.1.25; owner's office-desktop install test.

## 2026-12-07 09:50 PKT checkpoint [claude]: Halspot website Release 1 (part) live: home, help, contact

- Owner agreed design B (one design system) and said "lets publish". tstop PR #200 merged (main 9c6bd40): public-site components added to the catalogue (section 11, site.css); home rewritten with the whole Tstop story (Tstop product page removed, /products/tstop redirects to /); new /help and /contact. Copy written to the owner's writing-style skill; unverified claims removed. Audit change run CLEAN (75 pass, 11 expected fails); first-install film and smoothness capture pass (base capture flaked once, re-run passed). Web published (release run 47749688932); read back live on halspot.com.
- Note: home page shows the 0.1.25 QR pairing flow; the live installer is still 0.1.23 until the RC.
- Waiting on owner: approve privacy policy and pilot terms wording (Claude Doc https://claude.ai/artifact/7S6a9aaZf6dz5A4imetPeW; proposals: PKR 10,000 liability cap, 14-day notice, Lahore courts). Then build /privacy and /terms and link them in the footer.
- Open: tools.html and download.html still use the old soojha.css look.

## 2026-12-07 08:45 PKT checkpoint [claude]: Halspot website proposal; halspot.com email forwarding live

- Owner asked to start the Halspot company website. Proposal (Claude Doc): https://claude.ai/artifact/Vx9b7YpQQVf3TfreKuYUPv. Release 1 by 11 Dec (Home, Tstop, Help, Privacy, Contact) so the 13 Dec RC film starts at the site; Release 2 after SECP (About, legal name). Gaps found: no privacy policy, contact or company identity on halspot.com (blocks Google sign-in brand verification, Play, store listings); product page still describes code pairing, not 0.1.25; home and product pages use studio.css outside the design-system gate.
- Owner decisions: he is named operator until SECP approves; site shows "Lahore, Pakistan" only.
- Done: Cloudflare Email Routing on halspot.com (MX, SPF, DKIM added); support@halspot.com and privacy@halspot.com forward to the owner's Gmail (verified destination). Site A record unchanged; halspot.com read back OK.
- Waiting on owner: design direction (recommended B, one design system), terms of use in Release 1 or 2.

## 2026-12-07 00:10 PKT checkpoint [claude]: halspot.com live; soojha.com redirects to it

- Owner: "let make halspot live", and soojha.com is to be sold. Done in the owner's Mac Chrome: Firebase Hosting halspot.com connected (certificate live), www.halspot.com -> halspot.com; Cloudflare records DNS only; Auth authorised domain and OAuth client origin/redirect for halspot.com.
- Functions allow halspot.com: combined deploy deploy-tstop-cf64d9c-b.sh run by the owner 6 Dec 22:34 PKT (privacy thread).
- tstop PR #193 merged (409342e): site, sign-in, pairing, QR and Windows links (0.1.25) to Halspot / halspot.com; web published (run 47687390788, after the M09 day-boundary test fix PR #198).
- tstop PR #199 merged (6213704): last soojha.com links on tools and download pages, CSP frame-src, new brand-links test; audit CLEAN (75 pass); web published (run 47688907132); read back live: 0 soojha on /, /tools, /download.
- Firebase Hosting: soojha.com and www.soojha.com now redirect to halspot.com. Verified: soojha.com/tstop -> halspot.com/tstop; www.soojha.com/pair#device..code -> halspot.com/pair with the QR shown (path and hash kept). Installed 0.1.23/0.1.24 parent links keep working.
- Sale of soojha.com: not before 0.1.25 is on both family PCs AND soojha.com is removed from Auth domains, OAuth client, functions origins (hard-coded list in index.js = code PR + functions deploy via the privacy thread), hosting and DNS. Earliest ~20 Dec (Cloudflare buyer); other registrar from 13 Jan 2027. Plan section 6.
- Open: homepage wording "Hal means solution." awaiting owner OK.

## 2026-12-06 13:05 PKT checkpoint [claude]: Windows 0.1.25 install and pairing flow merged (not released); phone approval screens live (web 20261206.09)

- tstop PR #196 merged (main 0613396): Setup screens 1, 2, 6, 8 native; Setup hands its exact place to the pairing window drawn by the child's own Tstop app (screens 3 and 5), QR inside Tstop. First-install film W7.02 to W7.05 all pass (pairing ready 24 s after Install, one window, no empty desktop); A63 ledger entries removed; change run CLEAN (72 pass, 0 out of date). Windows 0.1.25 is not released: owner approval at RC (13 Dec).
- Found and fixed on the way: the built pairing page lagged its model (test now fails on a stale build); a hidden WebView2 gets no animation frames, so the window appeared only on its 25 s fallback; the film's QR check could read the Device ID before the QR.
- tstop PR #197 (draft): phone screen 4 and dashboard screen 7 (approve.html): child chips, computer name, Start with (same rules as another computer / recommended plan / no limits) sent after the computer connects; web 20261206.09. Four deviations from the mockup sent to the owner for approval before publish (chips, family password field, "Device ID" sub line, progress checklist).
- 13:05 PKT: owner approved the 0.1.25 film ("This is fine") and the four deviations (card "Approve and publish"). PR #197 merged (main cf64d9c, audit CLEAN 75 pass) and web 20261206.09 published; read back live on soojha.com/tstop, tstop.web.app and the dashboard host.
- Waiting on owner: rules deploy (A64); functions deploy (A62); email invites (A60); exit criteria 15-16.

## 2026-12-06 10:25 PKT checkpoint [claude]: Halspot rebrand built and held; cutover plan

- Owner asked to revise the soojha.com site to the new company name Halspot (Tstop stays the product). Legal name not printed until SECP approves.
- Inventory done (repo + live DNS): soojha.com is Firebase Hosting site `tstop` (DNS only, no email); halspot.com is on the same Cloudflare account with no records. Installed PCs call the functions host directly, so they keep working; soojha.com is only in two parent links.
- tstop PR #193 (draft, held): website, sign-in, pairing and QR text and hosts to Halspot / halspot.com; functions allow halspot.com (soojha.com kept); Windows links and installer Publisher for 0.1.25. Text only, no look change. Tests pass (470 + 56).
- Recommendation: land before the 0.1.25 RC (13 Dec), domain live by 10 Dec; if owner steps miss 11 Dec, 0.1.25 ships fully as Soojha (no half rename).
- Plan: project files halspot-rebrand-2026-12-06/ (copy OneDrive SI/Personal/Tstop/halspot-rebrand-2026-12-06).
- Waiting on owner: approve website wording; Firebase custom domain halspot.com + Cloudflare records (grey cloud); Auth authorised domains; OAuth client redirect URI; functions deploy with the new origins (fold into next combined script); then soojha.com set to redirect.

## 2026-12-06 09:30 PKT checkpoint [claude]: SECP incorporation of Halspot started; name reservation submitted and paid

- Rashid asked to do the SECP registration now (company name Halspot chosen 6 Dec; halspot.com registered).
- Guide and paste-ready application text prepared from SECP sources: project files secp-halspot-2026-12-06/ and OneDrive SI/Personal/Tstop/secp-halspot-2026-12-06/. Online fees per S.R.O. 1806(I)/2024: name reservation PKR 1,000; incorporation (capital up to PKR 100,000) PKR 5,500; NTN auto via FBR.
- Recommended: Single Member Company "Halspot (SMC-Private) Limited", authorised capital PKR 100,000 (10,000 x PKR 10), real registered address from day one (must match D-U-N-S and Play exactly).
- Decided (Rashid 6 Dec): sole owner, SMC; nominee wife (Spouse); registered office 128-E, Model Town, Lahore.
- 09:53 PKT: name reservation HALSPOT (SMC-PRIVATE) LIMITED submitted and paid by Rashid (Application ID 20261206_45280329; card charge PKR 1,244); SECP status "under review". Next: wife's LEAP account + PIN, then incorporation after approval (PKR 5,500).

## 2026-12-06 09:00 PKT checkpoint [claude]: company and umbrella brand name changed — Halspot (supersedes Mufeedo)

- Rashid chose **Halspot** ("lets go with halspot", 6 Dec 08:56 PKT). *Hal* (حل, हल) = solution in Urdu, Arabic and Hindi; "the place for solutions". Two syllables, plain spelling. Company to be "Halspot (Private) Limited" (or SMC-Private). Supersedes the 5 Dec Mufeedo decision; Tstop stays a product name.
- Checks on 6 Dec 2026: halspot.com free (Verisign RDAP, rechecked 08:56 PKT) and halspot.app free (Google Registry); SECP name search clear (Halspot, Hal Spot); USPTO HALSPOT no results; Google Play no results. Readings: no negative reading found; Hindi हल also means plough (harmless); bare "HAL" evokes HAL 9000 / Hindustan Aeronautics but the compound reads as one word. WIPO and Pakistan IPO not searched.
- Rejected on the way (6 Dec): Soojkit (sooj = swelling), Faizkit, Fazekit (fazekit.com taken), Halkit (halkit.com held at Namecheap to 2031, not for sale). Alternative noted: Halkits (.com free, SECP clear).
- Nothing bought or registered by Claude. Shortlist: project files brand-naming/Tstop-brand-name-shortlist-2026-11-26.md.

### Open actions (naming) — replace the 5 Dec list
1. DONE 6 Dec 2026: halspot.com registered at Cloudflare Registrar (owner account, Active, auto-renew on, expires 6 Dec 2027). halspot.app not registered (optional).
2. Owner: SECP name reservation and incorporation of Halspot (Private) Limited; Claude drafts once owner answers: shareholders/SMC, directors, registered address, authorised capital, business line, eServices email and mobile.
3. Owner: D-U-N-S with the exact SECP legal name and address; then Google Play company account with the same name and address.
4. Lawyer: WIPO Global Brand Database and Pakistan IPO trademark search before filing.

## 2026-12-05 10:55 PKT checkpoint [claude]: company and umbrella brand name chosen — Mufeedo (SUPERSEDED 6 Dec by Halspot)

- Rashid chose **Mufeedo** (from Arabic/Urdu *mufeed*, "useful") as the company and umbrella brand name. It replaces Soojha/soojha.com as the umbrella; Tstop stays a product name. Company to be registered as "Mufeedo (Private) Limited" (or SMC-Private) with SECP, then D-U-N-S, then the company Google Play account.
- Checks on 5 Dec 2026: mufeedo.com free (Verisign RDAP, rechecked 10:55 PKT) and mufeedo.app free (Google Registry); SECP name search clear (Mufeed 1: Sitara Mufeed Enterprises; Mufid 0); USPTO MUFEEDO and MUFEED no results; Google Play no Mufeedo app (a few "Mufeed" Arabic-learning apps); no sanctions or negative association found. WIPO search did not complete; Pakistan IPO not searched online.
- Risks: mufeed.com is owned by Mufeed Company (Saudi listed events firm); mofeedo.com and mufido.com are held by others, and mofeed.com redirects to a scam page, so the name should always be shown written. Nothing bought or registered by Claude.
- Shortlist and every round of checks: project files brand-naming/Tstop-brand-name-shortlist-2026-11-26.md.

### Open actions (naming)
1. Owner: register mufeedo.com and mufeedo.app today (standard price).
2. Owner: SECP name reservation and incorporation of Mufeedo (Private) Limited.
3. Owner: D-U-N-S application with the exact SECP legal name and address; then Google Play company account with the same name and address on the payments profile.
4. Lawyer: WIPO Global Brand Database and Pakistan IPO trademark search before filing a trademark.

## 2026-12-04 22:05 PKT checkpoint [claude]: Muid's old plan restored; A64 rule saves refused since 3 Dec (web fix live, rules deploy pending); first-install film

- Owner said "send Muid's old plan": the old PC's rules were sent to "Muid — Study Computer" (the expired 20 Nov exception was dropped). The PC applied them at 21:39 PKT and its report matches the old rules exactly.
- A64 (critical): the database rules deployed on 3 Dec do not allow `changesJson` on a command, and every dashboard rule save sends it, so every save since 3 Dec ~16:15 PKT was refused. This is why "Use starter limits" did nothing. Fix in tstop PR #191 (main b30e107): web 20261204.08 resends a refused save without the change record (Recent changes misses those saves); `Current/database.rules.json` accepts `changesJson` (emulator tests pass). The rules deploy is with the privacy thread (rules-only Cloud Shell script); it needs owner approval.
- Web 20261204.07 (recommended plan on the setup card, download progress; PR #190) published. Web .08 publishing.
- First-install film: a new workflow (windows-first-install.yml) runs the real installer on a clean GitHub Windows runner and films every screen. The 0.1.23 film shows a blank first paint, 7.5 s of empty desktop after Install, a blank white window, then two overlapping windows before pairing. Sheet in project files first-install-film-2026-12-04/. Every 0.1.25 build will be filmed against the 28 Nov mockups.
- Waiting on owner: rules-only deploy (A64), functions deploy for fast download (A62), email invitations (A60).

## 2026-12-04 21:35 PKT checkpoint [claude]: fresh install on Muid's reset PC; approved install flow to be built, release candidate 13 Dec

- Muid's PC was reset; the owner installed 0.1.23 from soojha.com like a new parent. It paired (new computer "Muid — Study Computer"), but the owner judged the experience jittery and unprofessional.
- Review against the approved 28 Nov install and pairing mockups (8 screens): they were never built. Review doc: https://claude.ai/artifact/3jeJYKfcvWnh7j9R13SBHz. Findings A61 (no default plan offered at install; download page wording), A62 (installer download 4-9 min through the function, no progress), A63 (install and pairing flow not as approved; plan button did nothing visible).
- Owner decision (card 16:30 UTC): build the approved flow into Windows 0.1.25; release candidate 13 Dec (was 11), soak 14-16 Dec, go/no-go 17 Dec, invites ~18 Dec.
- Web: FW07 live (20261204.06, tstop PR #189). PR #190 (web .07: recommended plan on the setup card, download progress) in checks; audit clean.
- Waiting on owner: functions deploy for fast download (A62); "send Muid's old plan" to the new PC; email invitations (A60) for his brother as the first new family. Old Muid entry TT-DQ0J stays until he removes it. Install guide drafted (Claude Doc).

## 2026-12-04 14:35 PKT checkpoint [claude]: Android v1 scope decided (apps and websites); company Play account

- Rashid: v1 needs full Windows parity, apps and websites (YouTube, TikTok, Instagram in app or browser), so Accessibility is in the first Play submission. Play account to be under a company.
- Company route: D-U-N-S free from Dun & Bradstreet (up to 30 days), registration document matching the D-U-N-S name, representative ID, payments profile matching exactly, USD 25. The 12-tester closed test is stated for personal accounts only. Plan section 9 (project files android-app-2026-12-04/).
- Waiting on Rashid: registered entity name for D-U-N-S, Muid's phone OS/model, spare test phone, mockup approval.

## 2026-12-04 14:30 PKT checkpoint [claude]: Android app plan and mockup proposed (no build yet)

- Rashid asked to start the Android child app on Google Play, same look as Windows, rolled out fast.
- Proposal: Kotlin native app showing the catalogue pages in a WebView (identical look; design-system check unchanged); v1 = apps only, limits per phone, exact minutes from usage access, time's-up screen, persistent notification; websites (Accessibility) v1.1; shared PC+phone budget v2 (leases).
- Play facts checked 4 Dec: new personal accounts need 12 testers x 14 days closed test (organisation account exempt, needs D-U-N-S); isMonitoringTool=child_monitoring + persistent notification; no device-admin uninstall blocking; target API 36; privacy policy S06 must be fixed before submission. Fee USD 25 once; Play App Signing, no certificate cost.
- Files: project files android-app-2026-12-04/ (plan + mockup), copy in OneDrive Documents/Codex/Tstop/android-app-2026-12-04.
- Waiting on Rashid: v1 scope card, account type (personal/organisation), Muid's phone OS and model, test phone, 12 testers, mockup approval.

## 2026-12-04 15:35 PKT checkpoint [claude]: private Windows release targeted for ~18 Dec; clock faults fixed in code

- Owner timeline (4 Dec): private release of the Windows app to invited families in about 2 weeks (~18 Dec); Android and iOS later. Owner chose "Unsigned, with an install guide" for that release (signing decided before the public release).
- Plan: web faults this week; one Windows release candidate on 11 Dec (Fable review); freeze and soak 12 to 16 Dec, including a clean-machine install; go or no-go 17 Dec. The Windows smoothness thread keeps FC07 and 0.1.25 (merged to main by 10 Dec); 0.1.24 is merged and still awaits the owner's release approval.
- Live: web 20261204.02 (tstop PR #185: FW19, FW20, FW22) read back on soojha.com/tstop. tstop PR #186 merged (FC06, FC08: times judged on the server clock on web and PC; web 20261204.03); the PC side reaches computers with the next Windows release. Fable review of #186: 1 high and 1 medium fixed before merge; residual clock items logged as A59.
- Risks to 18 Dec: unsigned installer (guide to write); clean-machine install and pairing unproven (needs Windows Sandbox on Muid's PC, owner); Edge not checking in on the reporting PC; Windows release approvals.
- Child Usage page approved (4 Dec 14:21 PKT), built with the child view after the release audit (not in the 18 Dec release).

## 2026-12-04 14:21 PKT checkpoint [claude]: child Usage page approved (build with the child view)

- Rashid asked that the Usage detail be available to the child. Mockup: project files `child-view-mock-2026-12-03/usage-2026-12-04/` (pictures and `Child-usage-addendum-2026-12-04.md`). Same Usage page as the parent's, for the child's own PC only: no records switch, no Review button, no delay line. It now shows the computer use total and chat visits, which the 3 Dec child proposal had hidden.
- Owner chose "Approve, build with child view" (4 Dec 14:21 PKT). Build waits for the release audit, together with the child window rebuild; the child projection over the local pipe carries computer activity days and apps only, which also closes the child pipe data-exposure finding. Needs a Windows release (owner approval at that time).

## 2026-12-04 12:15 PKT checkpoint [claude]: Usage page rebuilt from the catalogue (web UI 20261204.01 live)

- Rashid asked why Today's top apps lost their minutes (his son noticed) and said Usage ("All apps & history") was off-template. Reason given: A46/A51 (app minutes and plan totals come from two PC records). He chose names only on Today (5b) after seeing the clash in a mockup, and approved the Usage mockup (4 Dec 11:04 PKT).
- Built and live: tstop PR #184 (main 2282ec4), web UI 20261204.01, read back on soojha.com/tstop. Usage uses catalogue parts only (new day-bar rows), "1h 4m" minutes, one name for unlisted apps, no stale browser banner; delay line follows the dashboard's reporting judgement. New audit check D4.06; trust register T42-T45; audit CLEAN; Fable review found 8 issues, all fixed. M05 fixed.
- New finding A58 (Activity records vs Today one-minute plan figure difference; pre-existing, undecided). The Usage change reaches the Windows parent window with the next Windows release.
- Live family: the reporting PC's last report was 07:25 PKT; Chrome stopped and Edge never connected at that report.

## 2026-12-04 07:05 PKT checkpoint [claude]: alerts framework live (web .14)

- The owner ran deploy-rules.sh (4 Dec). The alertAcks rule was checked live from his signed-in dashboard: deleting a key that does not exist is now allowed, where the old rules refused it. Nothing was changed.
- Web UI 20261203.14 was published from main 0ee3046 and read back live on soojha.com/tstop.
- Family now shows the top bar "⚠ 2 alerts". One PC shows "Check this PC · Administrator account · Edge not checked in since Tstop started"; the Edge problem was hidden behind the administrator reason before. The other PC is not reporting.
- Next: the owner can Accept the administrator account on Today. That PC's Edge check-in needs fixing (not acceptable by design).

## 2026-12-03 17:20 PKT checkpoint [claude]: activity model live (web .12); alerts framework approved and built (PR #183)

- Activity model (owner-approved): one list of activities, managed only on Apps (+ and ⋯ Rename / Move / Delete); Time has Shared time and Individual time. tstop PR #182 merged (main bd02f9c); audit CLEAN; published and read back live as web UI 20261203.12.
- Alerts: owner reported that Bazil's administrator-account alert never clears. Root causes: the top-bar count had no acknowledge; OK on Today was local to one browser; "Check this PC" showed only the first reason, so an admin account could hide a Tstop problem (trust fault).
- Alerts framework approved by the owner (3 Dec 16:41 PKT, option A: acknowledgements saved in the parent account). Proposal and mockups: project files release-audit-2026-12-01/alerts-framework/ (OneDrive Documents/Codex/Tstop/alerts-framework-2026-12-03).
- tstop PR #183 (web UI 20261203.14): one alert list per computer; Seen for events, Accept for the admin account and App limits off (parent-only database record, SR-17); no time-outs; catalogue Alerts section; audit D4.05. Audit CLEAN; Fable review found 6 issues, all fixed.
- Order: merge #183, then a rules-only Cloud Shell deploy (privacy thread builds it; needs owner approval), then publish web .14.
- Known limit: an accepted condition that ends and returns while no dashboard is open stays accepted (shown as accepted); a full fix needs the PC to report when a condition started (Windows release).
- Rules loosened is not counted as an alert (it is the parent's own change); Keep it now syncs through the same record.

## 2026-12-03 16:30 PKT checkpoint [claude] — privacy fixes live

- Owner ran the combined Cloud Shell deploy (16:10 PKT): new database rules, 16 functions from e11e464 (main 7152e03 with reconnect fix PR #180, plus PR #173), test parent invited, daily cleanup 03:00 UTC. Owner confirmed both family PCs show "Monitoring on" afterwards.
- tstop PR #181 merged (main 5b830be, audit CLEAN): Menu > Account and data with Delete account (typed confirmation, Google re-sign-in after 10 minutes); Remove dialog now says history is deleted and the PC keeps its last rules (old text "stops following your rules" was false); catalogue "Confirm dialog" section. Web UI 20261203.12 live, read back (deleteAccount answers 401 signed out).
- Owner created the "Protect main" ruleset (PR required, 0 approvals, check must pass, no force-push or deletion), verified via API.

### Open actions (privacy and security)
1. Claude: enforce the Content-Security-Policy (now report-only) after a signed-in read-back with no violations.
2. Owner: operator name and contact for the privacy page (S06); publisher signing enrolment (S04); website-name minimisation decision (S16); privacy-lawyer review.
3. Child "What your parent can see" notice (approved) ships with the child view Windows build after the audit.
4. New request (16:28 PKT): a framework for acknowledging and managing alerts (Bazil's PC administrator-account alert stays after acknowledgement). Separate thread.

## 2026-12-03 16:15 PKT checkpoint [claude] — test parent invited; test dashboard opens with an empty family

- Owner ran the single combined Cloud Shell deploy (privacy thread's `deploy-tstop.sh`) at 16:10 PKT: new rules, 16 functions from commit e11e464, daily cleanup, test parent added to the allowlist and its pilot entry stored.
- `invite-test-parent.sh` is retired (stub, changes nothing). Function deploys are issued only by the privacy and security thread.
- Read back 16:13 PKT, read-only: the test account (rashidatatung@gmail.com) opens soojha.com/tstop on Family with "0 children · 0 computers".
- Next (owner): enable Windows Sandbox as admin on Muid's PC and pair a Sandbox Tstop install under the riqba login to the test account. Then Claude proves F04, F06, F30, F07 and removal there. Sandbox cannot prove restart, reinstall or overnight cases.

## 2026-12-03 16:05 PKT checkpoint [claude]: Windows 0.1.24 merged (tstop PR #177), release awaiting owner approval

- Windows 0.1.23 + web .07 were published 3 Dec 12:46 PKT (release 0.1.23-a73681438c0e).
- PR #177 (merged, main 28b59b1) holds the owner-approved parent unlock drop-down, the Update now results and the compact Windows Today. New catalogue components: tc-popover, tc-input-error, tc-field-msg, tc-status.
- It also fixes W04 (blank Settings frame), FX02 (service restarts on failure), FX16 (lockout message) and FC02 (critical: app lists went blank once the activity summary passed 95 KB). The soak capture now runs without admin and exits 4 on setup failure.
- The Today count tiles are held back on Windows until they match the web counts exactly (A04, trust rule); this is planned for 0.1.25.
- Checks: audit CLEAN (64 pass, 12 expected fail); Windows build run 47088364259 green; smoothness capture 0 faults in light and dark.
- The version bump (0.1.24, web 20261203.13) is prepared on tstop branch claude/project-thread-8m6i3t (594f318).
- Waiting on the owner: release approval (card in the thread "Audit Windows app smoothness").
- FC04: the reconnect function will send the loosening confirmations (the audit thread owns this; it needs a function deploy approval).
- Next for 0.1.25: FX03, FX01, then FX13 to FX15, the native count tiles, and mockups for FX19 to FX21 and FX26.

## 2026-12-03 15:30 PKT checkpoint [claude] — privacy fixes merged, web published; one combined deploy with owner

- Owner approved all six fix groups and "Deploy now via Cloud Shell". tstop PR #173 merged (main 5ff811d) after hosted checks, Windows checks and the release audit (CLEAN). It contains: new database rules (S01: a computer reads/writes only while its enrolment is active and can add itself only to its enrolled owner's list; M3/M5 closed fields); rules emulator tests SR-01..SR-16 in pr-checks (S02; SR-11/SR-12 fail on the old rules); deletion on Remove, a deleteAccount endpoint and a daily retention prune at 03:00 UTC (S03, M1, M4, M6); token revocation for removed/replaced PCs (M2); hashed enrolment rate keys; child status snapshot no longer carries undo rules (S19, ships with the next Windows release); report-only CSP header.
- Web published from main 5ff811d (release.yml web_only, run 47085280589, both hosting sites "release complete"). Live read-back not possible from the cloud (hosts blocked).
- One combined Cloud Shell deploy owns all function changes: project files `tstop-release/deploy-tstop.sh` (privacy fixes + reconnect fix PR #180 + test-parent invitation; keeps the live allowlist). invite-test-parent.sh and deploy-privacy-fixes.sh are retired. Only one thread may issue a functions deploy script at a time.

### Open actions (privacy and security)
1. Owner: run `bash deploy-tstop.sh` in Cloud Shell and report "deployed" (rules + 16 functions + daily cleanup). The first cleanup permanently deletes data of computers removed more than 30 days ago.
2. Claude after deploy: confirm both PCs still report; enforce the CSP after a clean read-back; change the Remove dialog text (history is now deleted); catalogue mockups for Delete account and the child "what your parent can see" notice.
3. Owner: operator name and contact for the privacy page (S06); publisher signing enrolment (S04); decide website-name minimisation (S16); one-hour privacy-lawyer review.

## 2026-12-03 12:35 PKT checkpoint [claude]: Windows smoothness fix ready (W01-W03), awaiting Windows release approval

- Owner reported jitter and a white flash on Windows tab switches and after the parent password. Root causes: W01 high, a new WebView2 per overlay tab with no background colour, with the old page destroyed first (1 to 3 blank frames per switch); W02 medium, window placement applied after the window was shown; W03 medium, dashboard revealed in stages. The new check also found the rail stayed on Apps while Time limits was shown.
- tstop PR #172: pages start on the theme canvas; overlay pages are swapped in only after they have painted; placement is applied before first draw; the password dialog stays until the dashboard is drawn. New check windows-smoothness.yml (tests/SmoothnessCapture.cs, tools/Measure-WindowsSmoothness.ps1) records real frames on a GitHub Windows runner, base vs branch, light and dark, and fails any blank frame. Base: 17 to 19 faults per theme; branch: 0.
- Fable 5.2 review: 1 high, 4 medium, all fixed. Audit runner CLEAN; PR checks, smoothness capture and the full Windows check are green.
- Evidence: project files windows-smoothness-2026-12-03/.
- Waiting on owner: approve Windows 0.1.23 release (card in thread "Audit Windows app smoothness").
- Next (Claude): release on approval; the soak thread adds the capture to the morning soak on Muid's PC (light only, prebuilt exe; needs owner approval for the WebView2 files on that PC).

## 2026-12-03 11:50 PKT checkpoint [claude] — privacy and security review for public release (research only)

- Owner asked (3 Dec 11:39 PKT) how to present Tstop credibly as secure and privacy-minimal. Code review of tstop main a012312 plus an independent Fable 5.2 review. No code changed, nothing deployed.
- Proven strengths: the PC opens no network port (outbound HTTPS only; local pipes reject remote clients); the dashboard can send only six command kinds, checked by the rules and on the PC; the extension has no network code and reports hostnames only; no analytics or ad SDKs; signed update manifests; Google encryption in transit and at rest.
- Release blockers: S01 rules let any device token add a computer to another parent's list (and, with an empty parentUid, show fake status); S02 no database rules tests (the CI step runs a script that does not exist); S03 no retention or deletion (Remove leaves all data; commands never pruned); S04 Windows binaries not Authenticode-signed; S06 published privacy policy is the old Tung Time extension page. Also M1 de-invited parents keep access, M2 retired PCs never revoked, S19 child snapshot exposes UndoRules (from the child-view thread).
- Outputs: `D:\OneDrive\Documents\Codex\Tstop\privacy-security-2026-12-03\` (review with 19 S and 12 M findings, fix grouping; draft public privacy and security page with [needs] markers). Audit thread lists S01, S03, S19 as release blockers.

### Open actions (privacy and security)
1. Owner: approve the fix plan (rules PR + tests, functions PR for deletion/retention/revocation, Windows child snapshot, web CSP, repo protection). Rules and function deploys need approval each time.
2. Owner: operator name and contact for the privacy page; publisher signing enrolment; decide on website-name minimisation (S16); one-hour privacy-lawyer review.

## 2026-12-03 11:48 PKT checkpoint [claude]: child view mockup approved (build after the release audit)

- Owner chose "Approve as shown" on the card for the read-only child view mockup. Project files `child-view-mock-2026-12-03/` (copy in Documents/Codex/Tstop). Catalogue unchanged: existing components only.
- Scope: the child's own Tstop window on the PC, rebuilt on the catalogue frame with Today, Apps and Time. Shown: time left by plan, closing time, weekly pass and ask for more time, last block with its reason, the whole week, every app's rule (always allowed included). Hidden: computer status reasons, undecided apps, alerts, sign-ins, edit controls, Family/siblings, Settings. While paused: "Limits paused until midnight", no time-left figure.
- Finding for the audit ledger (exists today): the PC service's status reply to the child's Windows account includes UndoRules, AuditOnly, browser states and the app approval list. Writes are already parent-only. Fix with the build: a child projection for non-parent callers.
- A list of today's blocks needs a Windows change (the PC keeps only the latest block). Web/phone child view (child accounts, database child role) is phase 2, only if wanted.
- Next: build after the public release audit closes.
## 2026-12-03 11:25 PKT checkpoint [claude] — web UI 20261203.05 published: A25 and A46; audit CLEAN, no open critical or high finding

- tstop PR #171 merged by Claude (main a012312), release run 47048514143 green. A25 (owner card): Family child header on two lines below 900 px, so a phone shows the same facts as a desktop. A46 (owner card "drop now, tag later"): day row lists top apps by name only; Fable 5.2 traced the cause (two PC records). A47 fixed as a side effect of A04.
- Audit: 64 pass, 12 expected fail, 0 out of date; CLEAN with no open critical/high finding in the checks that ran. Release verdict still needs phase 3 (real PC on test account) and phase 4 (catalogue cases on frozen candidate).
- Live read-back of .05 pending: Browser 1 (Windows) stopped responding at 11:20 PKT.
- Open (Claude): A46 PC-side per-plan app minutes (next Windows release); verify whether today's plan parts are stale (activity history uploads daily); A50, A45 residual, A43; Fable low points from the A04 review.

## 2026-12-03 10:50 PKT checkpoint [claude] — web UI 20261203.04 live: A03 and A04 fixed (same counts on Family, Today and Apps)

- tstop PR #170 merged by Claude (main 1467766), release run 47044067922 green. Apps tiles count only rows a parent can find (A03); Family and Today show the Apps tile counts, including a change still waiting for the computer (A04). Numbers only, no look change.
- Fable 5.2 review before merge: 3 medium points (waiting changes on Family, malformed data breaking the page, recount cost) all fixed in the PR; low points recorded in report section 13.
- Read back live (Browser 1, read only): Muid's Study Desktop shows 14 on a time plan, 1 blocked, 9 always allowed on Family, Today and Apps; "Need a decision" 1 (was 72).
- Audit CLEAN FOR MERGE (63 pass, 13 expected fail); 1 high open: A25 (Family child header on phones). Owner decision card posted for the two-line phone header; built and waiting.

## 2026-12-03 10:25 PKT checkpoint [claude] — web UI 20261203.03 live: A12 built (never a computer the parent did not choose)

- tstop PR #169 merged by Claude (main 3d88137), release run 47039625690 green. After sign-in the computer last chosen on this browser opens; one computer opens itself; otherwise none is chosen and pages about one computer open the computer list. Database order no longer used. Catalogue section "Which computer is open".
- First Fable 5.2 critical-point pass (owner instruction 08:45 PKT): independent review before merge found 4 gaps; all fixed in the PR.
- Read back live (Browser 1, Windows, read only): 20261203.03 served; no computer chosen; Apps opens the computer list.
- Audit CLEAN FOR MERGE; 3 high open (A03, A04, A25). Next (Claude): A03/A04 counts, A25 phone facts.

## 2026-12-03 09:40 PKT checkpoint [claude] — web UI 20261203.01 and .02 live: minutes rule (A21), page head spacing (A49)

- Owner decisions on cards (08:30 PKT): A21 minutes rule = used rounds down, left = limit minus used shown, parts add up to the total; A12 = after sign-in open the computer last chosen on this browser, a new browser asks first.
- tstop PR #167 merged by Claude (main 586d8ee), release run 47031595001 green: web UI 20261203.01, one minutes rule on every page, catalogue section "Minutes", ledger D1.01/D1.03/D3.01/D3.02 removed.
- Owner report (08:44 PKT): Today's tile spacing differs from the other tabs. Measured at 1440 px: tiles at 143 px on Today against 136 on Family, 134 on Apps/Time and 132 on Settings. tstop PR #168 merged (main e17b558), release run 47034343084 green: web UI 20261203.02 puts title and tiles at the same height on every page through the component file; new audit check L2.02; Appendix A A49, A50 (Apps/Time row 15 px short of the right edge, to build).
- Read back live (Browser 1, Windows, read only): soojha.com serves 20261203.02; title 66 px and tiles 135 px on Family, Today, Apps and Settings; Muid's Today "10m of 2h 30m · 2h 20m left".
- Audit on each change: CLEAN FOR MERGE, 4 high open (A03, A04, A12, A25). Next (Claude): A12 build.
- Owner asked (08:45 PKT) that Fable 5.2 be used at the audit's critical points before 11 Dec (free resets lapse).

## 2026-12-03 08:45 PKT checkpoint [claude] — test parent account named; invitation waits on one Cloud Shell run

- Rashid named rashidatatung@gmail.com as the test parent account (2 Dec 20:43 PKT). It signs in at soojha.com but is not invited. riqbal@gmail.com is only the Windows test login on Muid's PC.
- Decisions by Rashid: invite it (card, 2 Dec 20:46 PKT); the sign-in function stores an invited parent's pilot entry (card, 3 Dec 08:14 PKT). Built in tstop PRs #160 to #164, main 8840eda: the parent allowlist is now the one invitation list once deployed.
- GitHub Actions cannot finish an invitation: the release account may not look up accounts, write the database or deploy functions. Five runs deployed nothing. Functions deploys stay in Cloud Shell (owner choice, 1 Dec).
- Waiting on owner: run `invite-test-parent.sh` (project files `tstop-release/`) in Cloud Shell, then say "invited".
- Then: confirm the dashboard opens for the test account with an empty family; pair a Windows Sandbox Tstop install under the test login on Muid's PC (Sandbox still to be enabled as admin). The audit thread waits on these steps.
- Tests: smoke cases PA-11 and PA-13 (first-setup card, starter limits) added, tstop PR #165 merged (main 865ca64). Audit 54 passed, CLEAN FOR MERGE, 4 critical or high open.

## 2026-12-03 08:40 PKT checkpoint [claude] — release audit resumed: baseline on main, live read-back

- Audit on main 8840eda (web 20261202.09, Windows 0.1.22): 52 passed, 21 expected fail, 0 unexplained; CLEAN FOR MERGE; 4 high open (A03, A04, A12, A25). A01 and A10 closed. A cloud container now needs `npm ci` in tools/audit as well as in enrollment-service/functions, or the layout layer fails by name.
- Live, read only (Browser 1, Windows, chosen by owner 3 Dec): soojha.com serves 20261202.09; Muid's PC reports 0.1.22; Bazil's row reads "Check this PC · Bazil's account is an administrator" (A01 fixed live).
- Simulated family: A44 fixed (never-reported PC reads "Waiting for first report"); A45 fixed except a low residual.
- New: A21 has another place ("Computer use 11m" against "Computer use today: 10m" on one page); A46 medium (category 7m against its top site 10m, to trace); A43 extended (date line in two formats); A47 low ("Eadesktop"). Report section 11, copied to OneDrive.
- Owner decision cards (3 Dec): one minutes rule (A21), which computer opens after sign-in (A12).

## 2026-12-02 16:55 PKT checkpoint [claude] — A10 fixed: web 20261202.08, Windows 0.1.22 with web .09 published

- A10 traced on live data (read only, owner's office Chrome): Muid's Monday "2h 52m / 2h 30m" had no parent grant; his weekly pass was redeemed this week. The PC kept a day's extra time only locally.
- Owner approved (card 16:22 PKT): web .08 (PR #158, run 46873366751) shows only "2h 52m used" on an over-limit day when extra time is not reported; catalogue section "Day used and limit" added; ledger A10 removed.
- Owner approved Windows 0.1.22 on a card (16:50 PKT). PR #159 merged (main 5a50a98), release run 46875284865 green: website 20261202.09 and Windows pilot. The PC now reports ExtraMinutes per day (archived at midnight); rows read "used / real limit · incl. Xm extra". Days before 0.1.22 stay "used" only.
- Audit CLEAN FOR MERGE, 4 critical/high open. Live read-back of .09 and both PCs on 0.1.22 not yet confirmed.
- Next (Claude): Usage page mockup, A29, A32, A36.

## 2026-12-02 16:00 PKT checkpoint [claude] — web UI 20261202.07 published (Family page centred)

- Owner confirmed the Family-gap screenshot was the web dashboard. On wide screens Family filled the full width against the rail while other pages are max 1480 px and centred. tstop PR #157 merged by Claude (main 4b8173e), release run 46865826360 green. Catalogue Page frame rule added. Audit CLEAN FOR MERGE, 5 critical/high open.
- Live read-back still blocked by two Google sign-in popups in the office PC browser pane.
- Waiting on owner: did Muid get extra time on Monday (A10)?

## 2026-12-02 15:25 PKT checkpoint [claude] — web UI 20261202.05 and .06 published (M02 fixed; Usage browser line removed)

- tstop PR #155 merged by Claude (main b096042), release run 46857268039 green: Apps rule choices no longer cut at 621 to 760 px (M02, high). Ledger entry removed. Release now blocked by 5 critical/high (was 6).
- tstop PR #156 merged by Claude (main 08ff402), release run 46858997924 green: the Usage page no longer prints the PC's own browser coverage text ("Chrome: not currently reporting ..."), which could contradict "Monitoring on". Catalogue rule added: browser check-ins are shown only through the computer status and the Settings browser words.
- Both PRs: audit CLEAN FOR MERGE, suites 414/414, design-system check 5/5. Live read-back not done: the office PC browser pane has two Google sign-in popups open, which block page scripts.
- Owner reported at 14:36 to 14:44 PKT: (1) Muid's Monday week row "2h 52m / 2h 30m" — matches open A10 (base limit shown on a day with extra time); asked whether Muid had extra time Monday. (2) The Usage page is not on the design template; it needs a mockup, then a rebuild. (3) Family page sits flush against the rail in his screenshot; the web build has the normal gap at 1024 and 1440 px, so it is probably the Windows app; asked him to confirm.
- Next (Claude): A10 fix once owner answers, Usage page mockup, A29, A32, A36.

## 2026-12-02 14:35 PKT checkpoint [claude] — Windows 0.1.21 and web UI 20261202.04 published (A34: pause ends at midnight)

- Owner approved Windows 0.1.21 at 14:05 PKT ("approve now, and I publish once all checks pass"). tstop PR #154 merged by Claude (main 86f6c67). Hosted check, Windows check and audit change run (51 passed, 22 expected fail, CLEAN FOR MERGE, 6 critical/high open) green. Release run 46850825161: website deployed and Windows 0.1.21 published to the clean-pilot channel (release 0.1.21-c3cc5ac95d9a).
- Read back 14:35 PKT in the office PC's built-in browser: soojha.com/tstop, tstop.web.app/tstop and the dashboard host all serve Web UI 20261202.04 (which also confirms .02 and .03 went live).
- Contents: a parent's pause now ends at the PC's next local midnight, and the PC reports when it began (a pause started under 0.1.20 still lasts until resumed). The web shows "Limits paused · since HH:MM · back on at midnight" and asks "Paused until midnight". The Windows app's own dashboard shows the computer status words. The phone/tablet Today layout reaches the PC app.
- Both boys' PCs pick up 0.1.21 through automatic update. Not yet confirmed on the PCs.
- Next (Claude): M02 (high, Apps rule buttons cut at 768 px), A29, A32, A36 labels.

## 2026-12-02 14:00 PKT checkpoint [claude] — release audit stage 2 begun: control and naming checks (tstop PRs #151 to #153)

- Merged by Claude, each after a change run of CLEAN FOR MERGE (6 critical/high open) and a green hosted check; tools and documents only. Main d35adce.
- #151: C1.02 Escape closes every menu and question (finds M08, row menu); C1.03 no navigation button does nothing (finds A39, empty family Apps/Time; and F27 at 390 px).
- #152: naming checks over every string of the 157 shipped program files: L3.01 no family name (finds F07, Windows preview text "Account: muidt"), L3.02 no personal pronoun (finds F26, "His weekly pass is active"), L3.03 no "not built"/"planned" text (finds F15).
- #153: L3.04 no retired status word ("Protected", "Needs attention", "Unknown"...) on any page at 1440/390 px; fails on web UI 20261202.02, passes on .03.
- Back-test 29 of 73 recorded faults (40%), was 25. Audit thread confirmed A28 was a false positive of the old sweep.
- Remaining in stage 2: data checks (rows against saved rules, plan members, recounts, one definition of needs attention), looks (status colour table, one page frame, one row template per plan), each control lands on its target, every save confirms.

## 2026-12-02 13:25 PKT checkpoint [claude] — release audit stage 1: layout and accessibility checks in the one-command run (tstop PRs #147, #150)

- tstop PR #147 (merged 11:17 PKT): each catalogue case runs on its own (rule 8.2.8); exit criteria 9 to 14 adopted by the owner (release needs all 14).
- tstop PR #150 merged by Claude (main 386674e); hosted check green. Tools and documents only: no product code, no publish. Change run on the branch merged with main 62cebbe: 67 checks, 50 pass, 17 expected-fail, 0 unexplained, 0 out of date; "CLEAN FOR MERGE. Release is still blocked by 6 open critical or high finding(s)".
- New layer (step 7, `tools/audit/checks/layout.mjs`): every main page at 390/768/1024/1440 px, light and dark, plus 15 page states at 1440 and 390 px. L1.01 to L1.07 (opens from navigation, text cut, off screen, sideways scroll, text over text, state reached, text under another element) and L4.01 to L4.03 (contrast, names, other WCAG 2.2 A/AA) with axe-core 4.14.1 (MPL-2.0, pinned, audit only, under the owner's approval of 11:20 PKT) inside every frame.
- Calibration: L1.00 and L4.00 run the probe and axe-core on a page with planted faults first; checks are trusted only when both find exactly the planted faults (framework rule 8.2.9). The page clock is paused while a view is read; two runs gave identical results subject by subject.
- Ledger entries may now name subjects (one entry per finding); an unnamed failing subject or a named subject that no longer fails makes the run not clean.
- Findings: F27, A29, A30, A32 now caught mechanically; A27, A31, A34 also re-found by the new checks on 20261201.05. A28 not reproduced on any build (headings hide on phones, wrap at 768 px). New: M02 high (Apps rule choices "Bloc…"/"Alwa…" at 768 px; the A27 fix covers only 620 px and below), M03 to M07 medium (day buttons' spoken names; Time limits list role; Usage scroll area not keyboard-reachable; row menu button target size; never-reported Today step 3 covered at 390 px), M08 low (row menu does not close with Escape; check to build). Web UI 20261202.03's new words fall under A29 ("Monitoring on" cut at 390 px) and A32 (amber warning on the teal tint, 4.43:1).
- Back-test 25 of 73 recorded faults (34%), was 21.

### Open actions (release audit framework, update)
1. Claude: framework stage 2 (data, naming, looks and control checks, including Escape closes every menu).
2. Fix candidates from stage 1: M02 (high) first; A29, A30, A32, M03 to M07 with catalogue approval where the look changes.

## 2026-12-02 13:10 PKT checkpoint [claude] — web UI 20261202.03 live: computer status words (Monitoring on replaces Protected)

- tstop PR #149 merged by Claude (main 62cebbe). Hosted check and Windows check green. Audit change run: CLEAN FOR MERGE, 5 critical/high open (was 6). Web publish run 46837564972 green. Live read-back not done: the office PC browser was not connected.
- One status function (`Current/remote-dashboard/computer-status.mjs`, the approved catalogue table) now drives Family (the "Monitoring" column, filters and tiles), the top bar, the Today computer tile and the Settings tile. Six words: Tstop removed / Waiting for first report / No report since HH:MM / Check this PC + one reason / Limits paused / Monitoring on. The retired words are gone from the web pages. The separate "Protected" tile on Today is removed; the status is on the computer tile.
- Closed: A01 (critical, D4.03 now proves all six rows on Family, Today and Settings), A23 (report age on the server clock, D6.02), A44 (a never-reported PC shows "Waiting for first report" with empty cells), A45 (each PC counted once per filter).
- Trust rule applied: Windows 0.1.20 does not report browser check-in times or when a pause began, so no times are shown there. Row 5 reads "Until you resume" until the A34 Windows change. The catalogue was updated to say so.
- The Windows app's own dashboard keeps its older words until the next Windows release (it does not receive the family status).
- Screens: project files `release-audit-2026-12-01/status-words/`.
- Next (Claude): A36 labels; A34 Windows change (owner confirms the version first).

## 2026-12-02 12:40 PKT checkpoint [claude] — web UI 20261202.02 live: Today uses the desktop layout at every width (A25)

- Owner approved the phone and tablet Today mockup ("Approve and publish"). tstop PR #148 merged by Claude (main 81cdeeb): Today on phones and tablets shows the same cards in the same order as on a computer, one column below 1000 px; the older phone layout is gone. New smoke case UI-18 proves the order at 390, 768 and 1440 px. Side-by-sides in project files `release-audit-2026-12-01/a25-phone-today/`.
- The first Windows check failed: the bypass button was 32 px tall at phone width (Windows UI check needs 44 px). Fixed in the same PR with a phone-only 44 px rule. Windows check run 46824690723 green; audit runner on the final head: CLEAN FOR MERGE, 6 critical/high open (D6.04 still expected to fail until the status words land).
- Web publish run 46825658455 green; Firebase reported release complete on tstop and the dashboard host at 11:38 PKT. Live read-back not yet done: the office PC browser was not reachable from the cloud at the time.
- Windows still 0.1.20 on both PCs; this change reaches the Windows app only with the next Windows release.
- Next (Claude): status words build (catalogue PR #146 approved: "Monitoring on" and the six states, with A44, A45 and the midnight text on row 5); A36 labels ("Counted against limit", "Time on screen"); A34 Windows part (bypass ends at midnight; owner to confirm the Windows version before release).

## 2026-12-02 11:00 PKT checkpoint [claude] — release audit: fix list mapped into the framework, back-test recounted (tstop PRs #144, #145)

- Audit thread (tstop PR #144, merged): trust register verdicts for the last 12 rows (proven T03, T07, T16; remove T40; fixable to proven T04, T06, T18, T24, T29, T32, T35, T39; "Checks complete" still no everywhere); appendix A rows for F04 to F32; new finding A43 (medium): the date line uses the parent's own browser date, not the family's day.
- Recount (tstop PR #145, merged by Claude, main a7e74b0): appendix A now holds 73 recorded faults; Running 21, Outside 8, To build 34, Decision first 6, Waits 4. Back-test 20 of 73 (27%), was 18 of 47 (38%). By build stage: 40%, 85%, 86%, 94.5%, 100%. With the fix list included, the 95% target needs stage 5 (test Google account and Windows Sandbox). F11 and F29 were never used; F14 is V2, to confirm on a PC (catalogue case WB-10).

## 2026-12-02 10:35 PKT checkpoint [claude] — release audit made mechanical: framework document and one-command runner (tstop PR #143)

- Owner (2 Dec 08:27 PKT): the audit, until now the "soak test", must be mechanical and follow one framework document on every run; every fix, however small, ships as soon as it is ready.
- tstop PR #143 merged by Claude (main ca8e7b0); hosted check green. Tools and documents only: no product code, no look change, no web publish, no Windows release.
- Framework: tstop `docs/testing/RELEASE_AUDIT_FRAMEWORK.md` (14 steps per run, a stated source of truth for every kind of check, eight measured numbers in place of "99%", ledger of known failures, hold points, exit criteria, build order). Copy with the first run record in `D:\OneDrive\Documents\Codex\Tstop\release-audit-framework-2026-12-02\`. tstop `AGENTS.md` has a new "Release audit" section that binds agents to it: change run before every merge, NOT CLEAN blocks the merge, a ledger entry is deleted with its fix, a fault found by a person gets a failing check before its fix.
- Runner: `NODE_PATH=$(npm root -g) node tools/audit/run.mjs` (about 5.5 minutes, cloud, simulated family, fixed test moment Wed 2 Dec 10:00 PKT). Trust register `docs/testing/TRUST_REGISTER.csv` (40 rows, 140 facts on the five main pages). Ledger `tools/audit/ledger.json`.
- First runs on web UI 20261202.01: 53 checks, 39 pass, 14 fail and are each tied to a recorded finding, 0 unexplained; verdict "CLEAN FOR MERGE. Release is still blocked by 6 open critical or high finding(s)" (A01 critical; A03, A04, A10, A12, A25 high). It re-finds A01, A03, A04, A10, A12, A21, A23, A24, A25 with no human judgment. Runs on the same build before and after the fixed test moment are identical in every check and value. Pointed at four earlier builds it is not clean on each and stops on the faults live then (F03; F31; F33 and F34; A26, A27, A31, A34, A35).
- The back-tests found two faults in the test tools, both fixed in the PR: simulated computers started switched off once the real time passed the fixed test moment; the pause-all case (TP-25) stopped the whole script on a build that does not ask, instead of failing by name. New framework rule 8.2.8: a check that cannot go on fails by name; a script that stops makes the run not clean.
- New facts for the fix list: (1) A12 is not fully fixed: after sign-in Family still draws one computer as chosen, Apps, Time limits and Settings open it, and which one depends on the database key order. (2) The rounding fault A21 has three more places: Today "54m left" against Apps rows "55 min left"; used + left one minute short of the limit; "Games 1h 7m" + "Streaming 29m" beside a total of "1h 35m". (3) New low finding M01: an 18 px heading on Time limits and 18 px and 11.2 px symbols on Today are sizes the component catalogue does not contain.
- The eight numbers today: facts proven 0 of 140 (79 have a check, 11 pass all their checks); catalogue cases run 25 of 356; back-test 18 of 47 recorded faults (38%, target 95%); mutation score 49% on the one module tried (target 85%); screens, controls and strings not yet measured; escapes counted from 2 Dec.
- Exit criteria: the eight of 30 Nov are unchanged and still read "on one frozen release candidate" (the ten clean school days are counted after the freeze). Six more are proposed (9 every fact proven or removed, 10 coverage complete, 11 back-test 95% and mutation 85%, 12 three clean full runs on three days, 13 no escape in 10 school days, 14 final human check); decision card sent to the owner.

### Open actions (release audit framework)
1. Owner: decide on exit criteria 9 to 14 (card in the thread "Write the mechanical release audit framework").
2. Owner: separate test Gmail, Windows Sandbox on the test PC and the vocabulary approval (actions 1, 2 and 5 of the consolidated list) unblock framework stages 4 and 5.
3. Owner: direction on A12 (which computer, if any, is chosen after sign-in) and on one rounding rule for minutes (A21).
4. Claude: framework stage 1 (give the layout sweep pass rules; wire it, the page-state script and the live probe into the runner; run catalogue cases one by one), then stage 2 (17 data, naming, looks and control checks). Every fix pull request carries the change run verdict line and deletes its ledger entry.

## 2026-12-02 09:05 PKT checkpoint [claude] — web UI 20261202.01 live: audit fixes A35, A26, A27, A31, A34 (confirmation)

- tstop PR #142 merged (main 8e1c8e8); hosted checks and Windows check (run 46805334284) green; web publish run 46806269056 green. Read back 09:05 PKT in the office PC's built-in browser: soojha.com/tstop, tstop.web.app/tstop and the dashboard host all serve Web UI 20261202.01; soojha.com serves the A35 and A27 changes.
- A35: offline Today shows no "left"; the last-report day reads "<used> used at <time>", later days show no usage. A26: a newly opened page starts at its top. A27: rule choices fit on phones up to 620 px (621 to 760 px still tight, A28). A31: rail buttons named. A34: "Bypass all entertainment limits" asks "Give more access?" first (existing dialog); expiry and status wording still need owner direction.
- No look change (no new component; layout widths and text only). Tests 387/387, functions 45/45, smoke 27/27; new checks TD-19, UI-15, UI-16, UI-17, TP-25 fail on 20261201.05 and pass on 20261202.01.
- Windows: the shared pages in the Windows app carry A35, A26, A31 from the next Windows release; 0.1.20 stays. Bypass confirmation is web only.
- Still need owner direction or catalogue approval: A25 (phone Today old layout), A28 to A30, A32 (contrast tokens), A34 expiry and status tile, A36 (Today vs Usage minutes), A01 to A11 vocabulary.

## 2026-12-02 08:25 PKT checkpoint [claude] — consolidated: one thread going forward; nothing merged is unreleased

- Owner (2 Dec 08:20 PKT): one consolidated thread ("Consolidate Tstop work and roll out pending changes") from now on; both boys' PCs run Windows 0.1.20.
- Live now: web UI 20261201.05 (tstop main cd1f0bd, PR #141; read back 1 Dec 17:30 PKT); Windows 0.1.20 (build 2026120102, ships web 20261201.04); cloud functions from main 19215cb (1 Dec 11:07 PKT).
- Merged but not released: none for the web (main = live .05). For Windows, the only product change since 0.1.20 is PR #141, whose PC copy is a regenerated embed with no behaviour change on the PC (the picker fix is skipped inside the Windows app). No Windows release is needed; next Windows release goes out with the first PC-side fix.
- tstop PR #138 (daily soak tools, tools/soak only, no product code) merged by Claude 2 Dec (main 09d88ac): hosted check green, components 5/5, soak 9/9, functions 45/45, tracked tests 381 pass / 4 fail (the 4 are soojha-build tests that need the generated `Current/soojha-site`, failing identically on main).
- Registry PRs #15, #21 and #23 folded into this one consolidated registry update (their checkpoints kept below).
- Open tstop PRs not from Claude, untouched since 18 to 28 Nov: #125 (codex, Recent changes heading), #109 (pin release actions), #105 (device write rules), #89 (app discovery), #60 (closing times / extra time scope). Owner to keep or close.

### Open actions (consolidated, supersedes the lists below)
1. Owner: decide direction on audit findings A01 to A13 and approve the vocabulary/catalogue proposal ("Protected" replacement, "Need a decision" count, inconsistent counts). No UI fix is built before that approval.
2. Owner: separate test Gmail (pilot allow-list then needs a functions redeploy in Cloud Shell). Blocks audit Phase 3, soak write tests and the F06 / starter-limits proofs.
3. Owner: native windows review on 0.1.20 (limit card, app approval pop-up, parent password window).
4. Owner, when ready: reinstall test on Muid's login (on hold at his request).
5. Owner: Muid's PC Fast Startup off and BIOS wake 06:50; enable Windows Sandbox (admin) for Windows app tests.
6. Owner: offline-queue design discussion (5 questions, 28 Nov; draft patch in project files offline-changes/).
7. Owner: keep or close stale tstop PRs #125, #109, #105, #89, #60.
8. Owner/Cloud: verify `tstop-github` WIF provider excludes ManarProjects repo id 1465046093; functions deploy rights for release.yml (Cloud Shell route in use).
9. Claude: audit Phase 1 remainder (Usage, dialogs, phone widths), then Phase 2 on the simulated family; daily soak continues to 22 Dec.

## 2026-12-01 17:30 PKT checkpoint [claude] — pre-release audit Phase 1: not ready, 2 critical and 11 high

- Owner asked for one comprehensive pre-release audit (2 to 3 weeks, phased), with a governing rule: information shown that cannot be proven correct must not be shown. "Protected" is to be replaced (antivirus language).
- Phase 1 (live, read-only, real family, Windows Chrome): report in project files `release-audit-2026-12-01/Tstop-release-audit-phase1.md` and `D:\OneDrive\Documents\Codex\Tstop\release-audit-2026-12-01\`.
- "72 need a decision" explained: the Apps tile counts every website Muid visited (71 + Discord row); real pending decisions 0 (Bazil 54 shown, 3 real).
- Critical: "Protected" shown while Bazil's account is Administrator and browsers show "awaiting first connection" (A01); browser extension status vs recorded YouTube time after 0.1.20 (A02, verify on PC).
- Known bugs explained: picker behind Apps/Time/Settings (stacked iframes, A13); sign-in selects devices[0] = Muid (A12).
- Untested until a separate test Gmail exists (plus allow-list functions redeploy): everything that saves, and all PC-side behaviour.

### Open actions
1. Owner: create a separate test Gmail for Phase 3.
2. Owner: approve the vocabulary proposal and fix direction for A01 to A13 (catalogue and mockups first).
3. Claude: Phase 1 remainder (Usage, dialogs, phone widths), then Phase 2 on the simulated family.

## 2026-12-01 17:30 PKT checkpoint [claude] — web UI 20261201.05 published: sign-in stays on Family, computer picker on top

- tstop PR #141 merged (main cd1f0bd) after all checks incl. Windows passed; web-only publish run 46644536761 succeeded.
- Read back in Rashid's Windows Chrome (he picked it on a card): soojha.com/tstop, tstop.web.app/tstop and tung-time-parent-control-34544.web.app all serve 20261201.05 with both fixes.
- Live signed-in check, read-only (navigation only, no rule touched): the dashboard stayed on Family for 6 s after load; on Apps & websites, Time limits and Settings all 6 picker rows were the top thing on screen (0 covered).
- Soak thread added SI-13 and UI-12 to the daily run (tstop branch claude/project-thread-amyr9m); first live run when Muid's PC is back online.
- New governing rule from Rashid (17:14 PKT): information that cannot be made 100% correct must not be shown. The trust audit of displayed values is owned by the thread "Audit Tstop for public release"; its findings come to this thread as fixes.
- Open: prove F04, F06, F30, F07 on a real PC (0.1.20); F32; owner: test Google account, merge registry PR #15.

## 2026-12-01 17:15 PKT checkpoint [claude] — two owner-found dashboard bugs fixed on tstop PR #141 (not yet published)

- Rashid reported (16:55 PKT): after sign-in the dashboard opens Family then moves by itself to a computer's Today page (F33); the computer picker opens behind Apps & websites (F34, also Time limits and Settings).
- Decision [claude, open to Rashid's correction]: every sign-in lands on Family and stays there; the first computer loads in the background.
- Fix: tstop PR #141, web UI 20261201.05. F34 is web only; the picker look is unchanged (radius and shadow read from the catalogue component).
- Why tests missed them: the simulated family answered instantly and no check watched the page after sign-in; the picker was only opened on Family and Today. Now the simulated family can answer with delay, and smoke has five new checks (SI-13, SI-14, UI-12, UI-13, UI-14; catalogue now 351 cases). Four of the five fail on live 20261201.04 and all pass on the fix. Smoke 20 of 20.
- Soak test thread told to add both kinds of check to the daily runs.
- Next: Windows check on PR #141, merge and web publish under the delegated rule, read back (browser choice card open with Rashid).

## 2026-12-01 14:00 PKT checkpoint [claude] — Windows 0.1.20 and web UI 20261201.04 published

- Owner said "go ahead" for the Windows release (13:32 PKT). tstop PR #140 merged (dff53d7); "Publish approved pilot" run 46609187522 succeeded: release 0.1.20-65aeffc2eb0b, build 2026120102, channel clean-pilot, unsigned as before (sign=false).
- Read back in the owner's Browser 1: all three sites serve Web UI 20261201.04, release 0.1.20.
- 0.1.20 carries the PC-side confirmation guard for more time (F30), neutral wording (F07) and today's shared screens. Published is not installed: each PC takes it on its next update.
- All approved critical and high fix-list items are now released. Remaining for rollout readiness: prove F04, F06 starter limits, F30 and F07 on a real PC (needs the test Google account or a soak-thread check after the PCs update), reinstall re-test, extension 0.5.5 in stores, medium and low findings not yet approved (incl. new F32).

## 2026-12-01 13:25 PKT checkpoint [claude] — approved mockups published as web UI 20261201.03

- Owner chose "Publish when checks are green" (13:10 PKT). tstop PR #139 merged to main (b78a6c9); web-only publish run 46604620986 succeeded.
- Read back in the owner's Browser 1: soojha.com/tstop, tstop.web.app/tstop and the dashboard host serve Web UI 20261201.03 with the first-setup card and the "Not enforced yet" label.
- Live on the web now: F04, F05 label, F06 setup card, F08, F10, F31, web part of F30. Waiting for a Windows release (owner approval): F30 PC guard, F07 wording; the Windows app also shows the new shared screens only after that release.
- Fix-list doc has a status table and a new medium finding F32 (Time limits row keeps the unsaved value after "Keep current rule").
- Not proven on a real PC: starter limits, F04 switches. Still needed from owner: test Google account; OK for a Windows release; merge registry PR #15.

## 2026-12-01 13:10 PKT checkpoint [claude] — web UI 20261201.02 read back; approved mockups built on PR #139 (not published)

- Read-back done in the owner's Browser 1: soojha.com/tstop, tstop.web.app/tstop and the dashboard host all serve Web UI 20261201.02.
- Built on tstop branch `claude/project-thread-d46xk4` (PR #139, web UI 20261201.03): catalogue gains the switched-off button component; F05 "Not enforced yet" for rules on non-YouTube websites; F06 first-setup card on Today with "Use starter limits" (2h 30m Mon to Thu, 4h 30m Fri to Sun, 06:00 to 21:15, new-app approval) and "Set my own"; F10 switched-off look, including Bypass on an offline computer.
- Differences from the mockups: F06 step-3 buttons are off until the first report; F05 note keeps the browser line and its button.
- Checks: dashboard and tool tests pass, simulated-family smoke 15/15, Windows check dispatched. Starter limits not proven on a real PC.
- Waiting on owner: publish decision for PR #139 (side-by-sides in project files `rollout-readiness/built-2026-12-01/`); test Google account; OK for a Windows release.

## 2026-12-01 12:30 PKT checkpoint [claude] — critical and high fixes merged; web UI 20261201.02 published; three mockups approved

- tstop PR #134 merged to main (7d564fb) under the delegated rule: F04, F07, F08, F10, F30, F31 plus the simulated-family test harness. Checks before merge: dashboard and tool suites, functions suite, simulated-family smoke 15/15, Windows check (run 46595575069) green.
- Web UI 20261201.02 published from main by "Publish approved pilot" web-only run 46597087263 (success). Read-back on soojha.com, tstop.web.app and the dashboard host is pending: the cloud workspace cannot reach those hosts and the owner has to pick a browser.
- The Windows parts (F30 guard on the PC, F07 neutral wording) are in main but reach PCs only with the next Windows release, which needs owner approval. No functions or rules deploy.
- Owner approved all three mockups at 12:28 PKT (F06 first-report setup card, F05 "Not enforced yet" label, F10 switched-off buttons). Next: catalogue update, build, show built screens beside the mockups before publishing.
- Still needed from owner: test Google account; browser choice for the read-back; OK for a Windows release.

## 2026-12-01 12:00 PKT checkpoint [claude] — approved critical and high fixes built on a branch (not merged, not published)

- Owner approved all critical and high fix-list items on 1 Dec ("approve critical and high"), including F31.
- Built and pushed on tstop branch `claude/project-thread-d46xk4` (PR #134): F04 (Settings switches send, confirm in their row, or say why not), F31 (family view opens a named computer or says why), F08 (Apps & websites saves every change by itself and recovers from a rejected change), F10 (offline computer says why time pass and bypass are off), F30 (more time is confirmed on dashboard and PC), F07 (no hard-coded child name in the Windows program). F01 to F03 were already fixed on main by the duplicate-computer thread.
- New defect found while fixing F04: turning App limits off while New apps approval is on is refused by the rules, but the dashboard asked the parent to confirm and then dropped it silently. New defect found while fixing F30: on a family whose rules were never edited on the timeline, the first increase in time was sent with no confirmation.
- Checks: dashboard tests 353 pass, components gate passes, simulated-family smoke 15 of 15. Windows source changes (F30, F07) are not proven until the "Verify and build Windows pilot" run on the branch finishes (started 11:57 PKT).
- Waiting on owner: approval of three mockups in project files `rollout-readiness/mockups-2026-12-01/` (F06 first-report setup card, F05 "Not enforced yet" for non-YouTube sites, F10 switched-off button look). Still needed: a test Google account.
- Not done: no merge to main, no web publish, no Windows release, no cloud deploy.

## 2026-12-01 17:20 PKT checkpoint [claude] — soak scope narrowed; daily regression pass for the two 1 Dec bugs

- Day 1 morning soak (09:40–12:20 PKT): 156 loops / 780 tab visits, p95 under 0.5 s on all tabs, 0 console/server errors, page memory flat. Only failure was F31 (Apps stuck on whole-family view), fixed live in web 20261201.02. Afternoon and evening read-only runs started; Muid's PC went offline about 16:21 PKT, results pending.
- Scope (owner, 1 Dec): the soak covers stability, speed, memory, hangs, the Tstop service, and regression re-checks after each release. The one-time look, wording and rules-logic review belongs to the "Audit Tstop for public release" thread. The daily screenshot review is dropped.
- New tstop/tools/soak/regression.mjs (branch claude/project-thread-amyr9m, 7f5594a), read-only. SI-13 checks sign-in lands on Family and stays there (sampled every 0.2 s). UI-12 checks the computer picker is on top on all 5 tabs. Also covers the switcher (FA-10/FA-09/ST-01), FA-15, popups on top, and sideways scroll at desktop and phone width. In parent-sim it fails on the old build and passes on PR 141. Run-Soak.ps1 runs it once before the daily soak. Deployment to the PC is queued until it is back online.

### Open actions (soak)
1. Rashid: merge tstop PR #138 (its branch now also carries 7f5594a) and registry PR #21.
2. Rashid: Fast Startup off and BIOS RTC alarm 06:50 on Muid's PC; optionally run Register-SoakTask.ps1 so the task runs while signed out.
3. Rashid: a separate test Gmail for write tests; admin to enable Windows Sandbox for Windows app tests.

## 2026-12-01 08:55 PKT checkpoint [claude] — daily read-only soak on Muid's PC: first findings; task ready for owner to start

- Owner (06:52 PKT) allowed his own parent account for the soak. Implemented as read-only mode: the run opens and times every tab every 60 s and never saves, grants passes or removes computers. Write tests wait for a separate test family.
- First signed-in runs (web 20261130.01): sign-in 1.9 s and survives reload (SI-01 pass); Family, Today, Time limits, Settings under 0.6 s over three rounds; page memory flat.
- Finding: Apps & websites does nothing on the whole-family view (nav highlights, page stays on Family, no message, still stuck at 30 s); opens in about 0.5 s once a computer is selected. Sent to the rollout thread's fix list.
- parentDevices holds an archived Bazil pairing (hidden by the dashboard; soak now skips it). muidt shows Not reporting since 12 Nov.
- Owner chose daily runs for 3 weeks (to 22 Dec) and a BIOS power-on timer (PC on UPS). Owner: run `Register-SoakTask.ps1` as riqba at the PC (task runs without sign-in, wakes from sleep, deletes itself after 22 Dec; starts today's run), turn off Fast Startup, set BIOS ErP off and RTC alarm daily 06:50 (MSI PRO H610M-E).
- Not recommended: auto sign-in of riqba (unrestricted account whose test browser is signed in to the parent dashboard).
- tstop branch `claude/project-thread-amyr9m`: tools/soak (guards, read-only mode, per-tab ready checks, Run-Soak.ps1, Register-SoakTask.ps1); 9 unit tests pass.

## 2026-12-01 06:55 PKT checkpoint [claude] — soak tools installed on Muid's PC; trial run stopped safely

- Muid's PC (muidpc, Windows 11 Pro build 26300, 16 GB) connected to Claude through Remote Control in the test login `riqba` (standard user, own Windows session; Muid's session and live Tstop untouched).
- Owner approved ("go soak install", 06:47 PKT): Playwright 1.49.1 and Chromium 131 installed inside C:\Users\riqba\TStopSoak only (528 MB). 8 unit tests pass on the PC.
- Trial run against https://soojha.com/tstop (no sign-in): page loads in 1.4 s, stops at the account guard ("signed in as nobody"), no data touched. Dashboard URL is /tstop without a trailing slash (/tstop/ is a 404).
- Owner: create a separate test Gmail (riqbal@gmail.com owns the real family and is refused by the guard); turn on Windows Sandbox as administrator for the Windows app tests.

## 2026-12-01 06:30 PKT checkpoint [claude] — soak testing resumed; waiting for access to Muid's PC

- Owner (06:19 PKT): test login now exists on Muid's PC; begin testing on one machine. Test basis: rollout catalogue (project files rollout-readiness/), 12 cases targeted at the daily soak (SI-01, IN-13, TD-01, TD-02, AP-14, WB-01, WB-02, CK-13, OF-15, MC-07, WR-18, WR-19); exit criteria include 10 clean school days on both PCs.
- Muid's PC is not connected to Claude (only the office PC is). Asked the owner to connect the Claude desktop app in the test login (card), and for the Windows edition, the test Google account and whether the test login is a Tstop child.
- tstop branch `claude/project-thread-amyr9m` a3b8f9f: soak guards, tab loop, SI-01 sign-in check, daily summary; 8 unit tests pass. Not yet run against the live service.
## 2026-12-01 checkpoint [chatgpt] — rashidtung Actions restored; ManarProjects workflows retired

- Verified GitHub Actions on rashidtung/tstop are available after the expected reset: PR checks 46572327942 and 46572493504 passed; release run 46571369103 passed. The existing owner-approved release from main 744d418 deployed web UI 20261201.01 and Windows 0.1.19; the release workflow completed website deployment and Windows channel publication/readback. This ChatGPT run did not publish a build.
- Retired the temporary ManarProjects/tstop-testing Actions path: removed all 15 workflow definitions from its main branch, including temporary-hosting-access, preview deployment, windows-pilot, all request-windows dispatchers and the old Windows verification workflow. The repository and historical Actions runs remain. The workflow directory now returns 404 (empty); no new Manar runs appeared after retirement.
- Google Cloud access still needing confirmation: rashidtung/tstop release.yml uses workload identity provider `projects/276337642092/locations/global/workloadIdentityPools/tstop-github/providers/github` to impersonate `tstop-release@tung-time-parent-control-34544.iam.gserviceaccount.com`. Manar workflow files are gone, but this runtime could not read the provider attribute condition or service-account IAM bindings. Verify ManarProjects/tstop-testing repository ID `1465046093` is excluded, while rashidtung/tstop repository ID `1449901768` remains allowed; remove any residual Manar principal binding if present.
- GitHub Actions account/billing block is no longer observed: owner-repository PR and release runs succeeded. Separate Google Cloud IAM block remains: functions-only run 46571171362 received 403 `cloudfunctions.functions.get` while copying live function settings. The deploy step was skipped; no functions were changed. Reinstall recognition remains inactive until the approved functions deployment.
- No trial renewal, spending-limit change, or new/unapproved build publication was made.

### Open actions
1. Verify the `tstop-github` provider condition and `tstop-release` service-account binding in Google Cloud; remove ManarProjects repository ID `1465046093` if still trusted.
2. Resolve the minimum Cloud Functions read/deploy permissions for the approved functions-only workflow, or use the owner-controlled Cloud Shell route. After an approved deploy, run `node tools/Check-ParentFunctions.mjs` and verify reinstall recognition.


## 2026-12-01 11:10 PKT checkpoint [claude] — cloud functions deployed; reinstall recognition live

- Owner ran `deploy-functions.sh` (project files `tstop-release/`, source tstop main 19215cb) in Cloud Shell, 11:07 PKT. First attempt (~09:00) left approveChildEnrollment and beginDeviceEnrollment on pre-19-Nov code, which refused soojha.com (403 origin-not-allowed): pairing from soojha.com was broken until now.
- Checked 11:08 PKT from soojha.com: all 8 website parent routes answer 401 missing-auth signed out; signed in, revokeDevice 404 for a fake id, approveChildEnrollment 400 for bad input, windowsParentRelease session 200.
- Reinstall recognition now live end to end (functions + Windows 0.1.19). Not yet proven on a real PC.
- Next: reinstall test on a Windows login (not the soak login before 12:45 PKT): pair under a "Test" child, reinstall, pair again, expect "replaces" message and one entry; then remove the test entry. Owner enters the family password.
- Office desktop has no gcloud; functions deploys stay in Cloud Shell (owner choice, 1 Dec).

## 2026-12-01 09:05 PKT checkpoint [claude] — Windows 0.1.19 and web UI 20261201.01 published from rashidtung; functions deploy blocked on deploy rights

- Owner approved the cloud functions deploy and Windows 0.1.19 (08:41 PKT, via the project chat).
- tstop PR #136 merged (main 744d418): version bump, and a `functions_only` job in release.yml that copies live function settings into a temporary dotenv, deploys, deletes it and probes. Windows check run 46570606455 green. PR #137 merged: a refused settings read now stops the job.
- Windows 0.1.19: release.yml run 46571369103 (rashidtung) green; channel clean-pilot release 0.1.19-9e76fd270217 (unsigned Authenticode, tstop-rsa-sha256 manifest). Read back 09:00 PKT through windowsParentRelease from the signed-in dashboard: version 0.1.19. Website on Web UI 20261201.01. Published is not installed: each PC updates at its next check.
- Functions deploy NOT done: run 46571171362 stopped at the settings copy (tstop-release service account lacks `cloudfunctions.functions.get`); nothing deployed, live functions unchanged. Until the functions deploy, 0.1.19 sends its machine key but the live service ignores it, so a reinstall still adds a second computer.
- Owner: choose a deploy route (grant the release identity deploy rights once, or deploy from Cloud Shell).

## 2026-12-01 08:50 PKT checkpoint [claude] — new merge/publish rule; PR #135 merged; web UI 20261130.02 live

- Owner decisions (1 Dec, card 08:23 PKT and message 08:23 PKT): Claude merges its own PRs and publishes the website without asking when the gate passes; Windows releases, cloud function deploys, rules deploys and real family data still need the owner each time. All GitHub work uses rashidtung, not ManarProjects. Written into tstop AGENTS.md ("Delegated merge and web publish"; runner section).
- tstop PR #135 merged by Claude (main e7ee01f): reinstall recognition, diagnosable Remove failures, Rename or move fix, rules text. Hosted PR checks green; Windows check run 46568439439 on rashidtung green; local functions 45/45, dashboard and tools 402/402.
- Web publish run 46569148876 (rashidtung release.yml, web only) green. Read back: soojha.com/tstop, tstop.web.app/tstop and the dashboard host all serve Web UI 20261130.02; soojha.com serves the new Remove message, approval message and Rename fix.
- Still owner-approved: cloud functions deploy (activates reinstall recognition and the requireParent order; then run `node tools/Check-ParentFunctions.mjs`), Windows 0.1.19.
- Owner: update project instructions text ("never main, tell me the branch name") to match the new rule.

## 2026-12-01 08:22 PKT checkpoint [claude] — Remove computer works again; Muid's stale entry removed

- Owner redeployed `revokeDevice` from Cloud Shell with `PARENT_UID_ALLOWLIST` and `PARENT_WEB_ORIGINS` copied from `windowsParentRelease` (08:19 PKT). An in-place `gcloud run services update` failed first: the function's build image had been cleaned up, so changing a setting needs a redeploy from its stored source.
- Checked live 08:21 PKT: a made-up device id now answers 404 device-not-found (was 503).
- Owner chose on a card (30 Nov) to remove the stale entry: `TT-LBEG7QA…` "muidt" removed 08:21 PKT (answer: revoked). Muid now has one computer, `TT-DQ0JDJZ…` "Study Desktop", unchanged.
- Still open: reinstall recognition is on tstop branch `claude/project-thread-50a1mo` (b7320fa), not merged or released (needs functions deploy, web 20261130.02, Windows 0.1.19). Live `requireParent` still checks sign-in first, so `tools/Check-ParentFunctions.mjs` gives a true result only after that functions deploy.

## 2026-12-01 07:10 PKT checkpoint [claude] — soak finding F31 added to fix list and catalogue

- First read-only soak run on the live site (web 20261130.01) reported: from the whole-family view, clicking Apps & websites highlights the nav item but the page stays on Family with no message.
- On the simulated family the same click opens Apps for the first computer while the top bar still says "Family" (rules of one child shown without that child being chosen).
- Recorded as F31 (high) in the fix list; catalogue cases FA-15 and FA-16 added (346 cases; tstop 15ee878 on `claude/project-thread-d46xk4`). Fix list now 28 findings: 3 critical, 8 high. Nothing built.

## 2026-11-30 08:15 PKT checkpoint [claude] — rollout exit criteria confirmed (all eight)

- Owner chose "Confirm all eight criteria" on a card (08:15 PKT). Rollout is approved only when, on one frozen release candidate: (1) no open critical or high finding; (2) every catalogue case passed once, all 200 critical and high cases pass, a failed medium or low case needs written owner acceptance; (3) 10 consecutive clean school days on both PCs; (4) extension 0.5.5 live in both stores or website rules limited to YouTube; (5) install, uninstall, reinstall and remove leave exactly one entry then none on both PCs; (6) fresh-family test under 10 minutes with a new Google account; (7) post-deploy probes pass; (8) rollback proven once for Windows and web.
- Still needed from owner: a test Google account for the real-service cases; approval of which fix-list items to build.
- tstop PR #134 check did not run (GitHub Actions billing lock, job ended in 1 second with no log); same suites pass locally (395 of 395, functions 36 of 36).

## 2026-11-30 07:35 PKT checkpoint [claude] — parent experience review, fix list and test catalogue delivered (nothing built)

- Owner approved parts 1 and 2 of the rollout plan (06:55 PKT): a parent-experience review on a test family and a functional test catalogue. He then gave the calibration example (06:57 PKT): duplicate computer after reinstall and "Not removed. Try again."
- Method: live dashboard code (web UI 20261130.01, tstop 5a94001) run in headless Chromium against a simulated family and simulated PCs. No real family data read or changed. Harness: tstop `tools/parent-sim` on branch `claude/project-thread-d46xk4` (fb60842, not merged).
- Fix list: 27 findings (3 critical, 7 high, 13 medium, 4 low) with screenshots and a proposed change each; Claude Doc "Tstop parent experience review and fix list". Critical: remove computer fails (F01), reinstall duplicates the computer (F02), Rename or move writes the selected computer's child and name onto another computer (F03). F01 to F03 are being fixed in thread "Fix duplicate computer and failed removal" (tstop branch `claude/project-thread-50a1mo`).
- New high findings: first Settings switch change after opening the dashboard is dropped silently (F04); website rules beyond YouTube are not enforced until extension 0.5.5 is in the stores (F05); a new family starts with no limits and no guidance (F06); "Muid" is hard-coded in Windows program text (F07); two save models on Apps & websites (F08); offline computer shows Bypass as the main action (F10); PC-side loosening guard does not cover added minutes or wider hours (F30).
- Test catalogue: 344 cases (72 critical, 128 high, 108 medium, 36 low; 269 automated, 75 manual) in tstop `docs/testing/TEST_CATALOGUE.csv` and project files `rollout-readiness/Tstop-test-catalogue.xlsx`. 57 cases fail today against the fix list; 29 passed on the simulated family.
- Proposed exit criteria (awaiting owner): no open critical or high; every case passed once on a frozen release candidate; 10 consecutive clean school days on both PCs; extension 0.5.5 live or website rules limited to YouTube; install, uninstall, reinstall, remove proven on both PCs; fresh-family test under 10 minutes; post-deploy probes green; rollback proven once.
- Owner: confirm the exit criteria; approve which fix-list items to build (catalogue and mockup first for interface items); provide a test Google account for the real-service cases; merge tstop branch `claude/project-thread-d46xk4` and this registry branch.
- Open: Windows parent screens not walked (need a test PC); five items to confirm on a real PC (V1 to V5 in the fix list).

## 2026-11-30 07:15 PKT checkpoint [claude] — duplicate computer after reinstall and failed Remove: causes found, fixes on a branch (not deployed)

- Owner reported two computers under Muid after a reinstall, and Remove computer saying "Not removed. Try again."
- Remove cause (checked live 07:05 PKT from the owner's signed-in dashboard, with a non-existent device id, nothing removed): the deployed `revokeDevice` function answers 503 `parent-allowlist-not-configured`; it was deployed without `PARENT_UID_ALLOWLIST`. Other parent functions answer normally. Not caused by the frame or Recent changes edits.
- Duplicate cause: a reinstall asks `beginChildEnrollment` for a new random device id and the parent approves it as a new computer; nothing tells the service it is the same PC. Muid's entries: stale `TT-LBEG7QA…` ("muidt", paired 29 Sep, last report 12 Nov 08:40 PKT) and current `TT-DQ0JDJZ…` ("Study Desktop", paired 12 Nov 09:54 PKT, reporting now). Bazil's earlier duplicate was already archived through Reconnect (22 Nov).
- Fix: tstop branch `claude/project-thread-50a1mo` head b7320fa (on top of 5a94001 / PR #133), web UI 20261130.02. Windows sends a salted SHA-256 of MachineGuid + child SID; the service keeps `parentMachines/<parent>/<key>` and an approval from the same PC and child replaces the old entry (archived, history kept, app choices carried over, old enrollment retired). `requireParent` checks the allowlist before sign-in so a signed-out probe shows a misconfigured function; `tools/Check-ParentFunctions.mjs` (probe) and `tools/Repair-FunctionAllowlist.cjs` (owner Cloud Shell, report then `--apply`). Dashboard names the server cause. Also fixed: Rename or move edited the selected computer, not the clicked one (found by the rollout test thread).
- Verified: functions 45/45, dashboard and tools 401/401 including the design-system check (no look changed; text only). Windows code not compiled here: needs the Windows verify run.
- Owner: (1) run `node tools/Repair-FunctionAllowlist.cjs` then `--apply` in Cloud Shell, which makes Remove work on the live site without any release; (2) OK removing the stale `TT-LBEG7QA…` "muidt" entry; (3) merge/PR the branch; (4) releases needed for the reinstall fix: functions deploy, web 20261130.02, Windows 0.1.19 (recognition only from 0.1.19 on).
- Open: ManarProjects trial runner ends 30 Nov midnight PKT.

## 2026-11-30 06:55 PKT checkpoint [claude] — parent sign-in fixed, web UI 20261130.01 live

- Owner reported the parent dashboard would not sign in. Cause: Codex's "Remove Recent changes" (7547c2e, first published in web 20261129.01) took `#refresh` and `#events` out of index.html while app.js still set `$('refresh').onclick`; the error stopped app.js before the sign-in listener ran. Not caused by the frame change; rolling back would not have helped.
- Fix: tstop 5a94001 (PR #133, unmerged) guards both elements; new test `portal-elements.test.mjs` fails if app.js uses an element index.html lacks. 395 of 395 tests pass.
- Owner approved push and publish on a card. Windows verify run 46336225342 passed; web publish run 46337015488 live 06:49 PKT. Live page serves app.js 20261130.01 with no console error and a working Sign in button. Windows stays 0.1.18.
- Owner: try signing in; merge tstop PR #133. PR checks on rashidtung/tstop fail in 2 s with no runner (account Actions billing, red on main too).
- Open: Windows child window and PC-only view still on the old 192px frame; remove dormant chat code; ManarProjects trial runner ends 30 Nov midnight PKT.

## 2026-11-29 22:35 PKT checkpoint [claude] — side menu and top bar (frame Option B) live, web UI 20261129.02

- Owner chose frame Option B (76px icon rail) and asked to remove the Messages button (22:03 and 22:07 PKT), then said "ok publish" (22:11) and approved the push to the testing runner on a card (22:15).
- Catalogue first: new chrome tokens (`--m-chromeink/-muted/-line/-on/-accent`), `.tc-rail`, `.tc-rail-item(-on)`, `.tc-rail-count`, `.tc-rail-line`; top bar on the tokens (brand 16px, logo 28px); `--m-navsel` and the outlined Messages item retired. Mockups: project files `frame-mocks-2026-11-29/`.
- Rail labels are 14px, not the mockup's 12px: the Windows design check requires 14px button text (first verify run 46288601689 failed on it).
- Messages: button hidden for parent and child, child "Ask parent" removed; chat code left dormant.
- tstop branch `claude/project-thread-a26o6t` head 70beed8 (not merged). Windows verify run 46289365860 passed; web publish run 46289973262 published and read back both sites. Windows stays 0.1.18.
- Open: owner to merge the branch; Windows child window and PC-only view still use the old 192px frame (outside the catalogue scope); remove dormant chat code later.

## 2026-11-30 06:25 PKT checkpoint [claude] — daily soak tests on Muid's PC: plan sent, awaiting owner answers

- Owner wants the web dashboard and Windows app soak-tested daily for about a month before rollout, at $0, on Muid's PC, 07:00 to 13:00 PKT (02:00 to 08:00 UTC).
- Plan (Claude Doc, https://claude.ai/artifact/KxyJbip1zuo4UDUXuZSgug): separate test parent Google account (own family); Windows app under test inside Windows Sandbox with its own Tstop install paired to the test family; separate Windows user TstopSoak; hard stop 12:45/12:50 PKT. Muid's live install, rules and usage are never touched.
- Finding: rashidtung/tstop Actions jobs are refused with "recent account payments have failed or your spending limit needs to be increased" (run 46290641613). Self-hosted minutes are free per GitHub docs, but one public report says self-hosted jobs are blocked under this lock too. Recommended trigger: Windows Task Scheduler (decision card open).
- Owner: answer Windows edition and RAM, PC state at 07:00, test Google account and pilot invite, install approvals, runner choice. Nothing installed yet.

## 2026-11-29 22:10 PKT checkpoint [claude] — Windows 0.1.18 and web UI 20261129.01 published

- Owner chose "Publish Windows 0.1.18 now" on a card (21:50 PKT) and merged tstop PR #131 (21:50 PKT). Source: tstop 06026ab.
- Web: run 46286842381 on ManarProjects/tstop-testing, live 21:58 PKT, read back on soojha.com, tstop.web.app and the dashboard host. The first attempt (46286297449) stopped before going live because the publish workflow still read back `streaming-history.mjs`, which tstop main removed in 7547c2e; that file was taken off the readback list.
- Windows: request run 46287398814 and publication run 46287409634 (candidate run 46285321537, artifact 15319303618); the signed update channel was read back by the run, 22:04 PKT.
- This web publish is also the first to carry Codex's "Remove Recent changes" (7547c2e): the earlier Codex publish run 46238787368 had failed, so the live site still showed Recent changes until now.
- Published is not installed: each PC moves to 0.1.18 at its next update check. Not yet seen on a family PC.
- Owner: confirm 0.1.18 on each PC and look at the limit card, app approval pop-up and parent password window; merge registry PR #12.
- Open: approval pop-up dropdown shows a faint inner line; remaining native surfaces (52 colours, 7 fonts); fixed clock for `OneDayAllowanceTests`; ManarProjects trial runner ends 30 Nov midnight PKT, no release possible after that without a runner decision.

## 2026-11-29 21:55 PKT checkpoint [claude] — Windows 0.1.18 candidate ready, awaiting publish decision

- Owner merged tstop PR #130 and registry PR #11 (21:36 PKT) and chose "Prepare a Windows release now" on a card (21:39 PKT). tstop main is b819ddc.
- Candidate: tstop 06026ab (PR #131), Windows 0.1.18 with web UI 20261129.01. Contents beyond live: native windows rebuilt on the catalogue in Inter, unused native windows removed, the web pages inside the app brought up to web UI 20261128.13.
- Verified: 394 web and tool tests; full Windows check and native pictures green on `verify/windows/06026ab` (run 46285321537, artifact `tstop-windows-candidate` 15319303618). Not checked on a family PC.
- Not published: live stays Windows 0.1.17 and web UI 20261128.13. Owner: answer the publish card; merge PR #131.
- Open: approval pop-up dropdown shows a faint inner line; remaining native surfaces (52 colours, 7 fonts); fixed clock for `OneDayAllowanceTests`; ManarProjects trial runner ends 30 Nov midnight PKT.

## 2026-11-29 20:15 PKT checkpoint [claude] — native windows rebuilt on the catalogue, in Inter (PR #130, not released)

- Owner merged tstop PR #127 and registry PR #10 (19:40 PKT), replied "Ok" to the native windows proposal (19:38 PKT) and asked for a Windows-compatible Inter file (19:54 PKT).
- tstop PR #130: `TstopDesign.cs` mirrors the catalogue tokens and provides native button, danger button, input, alert, tag and card. Limit card, app approval pop-up, parent password window and setup window draw only from it. New catalogue component `.tc-btn-danger`. Native looks baseline 84 colours / 9 fonts down to 52 / 7.
- Inter 4.0 TrueType from the official rsms/inter release (SIL OFL) in `Current/Windows Source/src/assets/fonts`, embedded in Tstop.Child.exe and Tstop.Parent.exe (about 1.2 MB each); fallback Segoe UI.
- Removed as unreachable: old native rule editor, "Set days together", native "Review changes", "Review applications" (the last one was found unreachable during the build, beyond the three in the proposal).
- Verified: full Windows check green on `verify/windows/e17313e` (run 46275926798); runner pictures on `evidence/native/e17313e...`; before/after sheet in project files `tstop-design-system/native-windows/native-windows-before-after.png`. Not checked on a family PC.
- Not released: Windows stays on 0.1.17. Owner: merge PR #130; decide on a Windows release.
- Open: remaining native surfaces (dashboard frame, setup wizard, pairing window, legacy time surface: 52 colours, 7 fonts); fixed clock for `OneDayAllowanceTests`; ManarProjects trial runner ends 30 Nov midnight PKT.

## 2026-11-29 19:10 PKT checkpoint [claude] — native window pictures from the test runner; proposal awaiting approval

- Owner chose "Screenshots from the test runner" on a card (18:19 PKT) as the way to verify Windows native windows.
- tstop PR #127 (head a54e117, merged with main 7547c2e): native looks gate (`tools/native-looks.test.mjs`, 84 colours and 9 fonts may only go down), picture program `tests/NativeWindowPictures.cs`, `tools/Draw-NativeWindows.ps1`, and a separate runner job `native-pictures` that saves PNGs to `evidence/native/<sha>` on ManarProjects/tstop-testing. Only that job has write permission. No window changes its looks.
- First run drew all eight groups (28 pictures) with no failures. Finding: the child and parent dashboard windows already show the shared web pages; the truly native windows are the limit card, app approval pop-up, parent password window, setup window and review applications. The old native rule editor, "Set days together" and native "Review changes" appear unused by the installed app (candidate to retire).
- Proposal for approval (before pictures, catalogue mockups, native token mapping): project files `tstop-design-system/native-windows/native-windows-proposal.html` and `.png`. Includes one new catalogue component (danger button).
- Owner: merge PR #127; approve or correct the native windows proposal. No native window is changed until then.
- Open: fixed clock for `OneDayAllowanceTests`; Windows release; Applied-on-PC dates; PC pop-ups; installer; ManarProjects trial runner ends 30 Nov midnight PKT.

## 2026-11-29 11:30 PKT checkpoint [claude] — web UI 20261128.13 published

- Owner chose "Publish web UI 20261128.13" on a card (11:17 PKT). Published from tstop 376f8eb (Family overlap fix plus Codex's four-entry Recent changes): web run 46232843384, second attempt (the first stopped at the known dashboard-preview 404 before going live). Windows verify run 46180188448 had passed.
- Owner merged PR #124 at 11:18 PKT; tstop main is 094feb9.
- Checked live at 11:28 PKT: Family columns line up, "used at last report" stays in its own column, Apps & websites still shows four Recent changes.
- Windows stays on 0.1.17.
- Open: fixed clock for `OneDayAllowanceTests`; Windows native screens and child-view rules into the catalogue and gate; Windows release; Applied-on-PC dates; PC pop-ups; installer.

## 2026-11-29 00:20 PKT checkpoint [claude] — web UI 20261128.12 published; .13 awaiting publish decision

- Owner chose "Publish web UI 20261128.12" on a card (28 Nov 23:34 PKT). Published from tstop a9d1392: web run 46176648458. Live check: Family starts at the same left edge as the other pages and the children's columns line up.
- That live check found a fault .12 introduced: on a computer that is not reporting, "used at last report" runs into the Rules column. Fixed in PR #124, web UI 20261128.13: fixed Family columns from 901px, Today bar hidden between 901px and 1279px, long text wraps inside its own cell. Not published.
- Codex then published tstop 0167164 (a9d1392 plus four-entry Recent changes; see next section). To avoid reverting it, PR #124 now also merges `codex/four-recent-changes`: head 376f8eb, Windows check running on `verify/windows/376f8eb`.
- Windows test `OneDayAllowanceTests` reads the live Pakistan clock: it failed at 23:46 PKT and passed unchanged at 00:07 PKT (a Codex run at 23:39 PKT failed too). Open: give that test a fixed clock.
- Two workstreams (Claude thread, Codex) edit the same publish workflow on tstop-testing main; each publish must start from the source that is live, or it reverts the other.
- Owner: answer the publish card for 20261128.13; merge #124.
## 2026-11-29 — Streaming media history [codex]

Owner requested streaming-only Recent changes. [PR #128](https://github.com/rashidtung/tstop/pull/128) merged as `b13064b`. Filters to the assigned streaming/video/media time plan and includes moves into or out of that plan. Local streaming/Gaming filter checks and four rule-history tests passed. ManarProjects publishing workflow updated at `8eb711b` to deploy and read back both web hosts. Publication status unavailable through the connected GitHub Actions tools.

## 2026-11-28 — Four recent rule changes on the live website

Owner approved showing four entries. Published source 0167164964bb16af996edd9867ed67bb62a38dbd on the live Family-page baseline. Hosting run [46178434198](https://github.com/ManarProjects/tstop-testing/actions/runs/46178434198) checked five saved changes produce four rows and verified the live module on soojha.com. Existing records retained. Web release only. Open: reconcile [PR #126](https://github.com/rashidtung/tstop/pull/126); heading-only #125 is separate and unpublished.

## 2026-11-28 checkpoint [claude] — web UI 20261128.11 published

- Owner chose "Publish web UI 20261128.11" on a decision card (23:03 PKT). Published from tstop 1166ff9: web run 46174367599 on ManarProjects/tstop-testing (first attempt 46173744510 stopped at the source-tree guard because the workflow still held the old tree; nothing was published by it). Owner merged PR #122 at 23:03 PKT; main is ee3c670.
- Checked live at 23:17 PKT (Family, Today, Apps & websites, Time limits, Settings): all five take the catalogue looks and the Inter font.
- Seen live, to fix through the catalogue flow: Family page starts further in from the left than the other four pages; on Family the columns of one child's table do not line up with the next child's.
- Windows stays on 0.1.17.
- Next: the two Family alignment fixes; Windows native screens and child-view rules into the catalogue and gate; Windows release; Applied-on-PC dates; PC pop-ups; installer.

## 2026-11-28 checkpoint [claude] — component catalogue and publish gate; web UI 20261128.11 built, awaiting publish decision

- Owner (17:40 to 18:10 PKT): the live pages still differed from the mockups in text size, colour and buttons; he wants one written template that every page follows, without which neither the website nor the Windows app can be published, and every change documented there first.
- Built: `Current/shared-ui/tstop-components.css` is the single source for looks (tokens and named components). Page stylesheets keep layout only. `tools/components.test.mjs` fails the build if a page styles things itself; it runs first in `tools/Verify.ps1` (Windows and release workflows), in PR checks and in web publication. Inter font is served from the site (SIL OFL).
- Change flow (tstop `AGENTS.md`, PR template): catalogue first, owner approves the changed catalogue page, build, gate. Catalogue: `docs/design/COMPONENT_CATALOGUE.md` and `component-catalogue.html`; viewing copies in project files `tstop-design-system/`.
- Owner merged PR #121 into main at 18:13 PKT. Follow-up PR #122 (tstop 1166ff9): Apps & websites no longer overflows a narrow window; Windows layout check updated for the switcher in the top bar. Windows verify run 46149340609 passed.
- Web UI 20261128.11 is not published. Live stays 20261128.10 and Windows 0.1.17.
- Owner: review the component catalogue page.
- Next: Windows native screens and the remaining child-view rules into the catalogue and gate; Windows release; Applied-on-PC dates; PC pop-ups; installer.

## 2026-11-28 checkpoint [claude] — web UI 20261128.10 published

- Owner chose "Publish web UI 20261128.10" on a decision card (17:19 PKT). Published from tstop 646d711 (PR #121, unmerged): web run 46144111469 on ManarProjects/tstop-testing. Checked live at 17:27 PKT: Family and Time limits show the new layout with real data.
- Windows stays on 0.1.17; the Windows app, PC pop-ups and installer still need a Windows release to match the mockups.
- Known small defect: Time limits tile "Shared time per week" shows "No limit" although each day has a limit.
- Owner: review the live pages, run the test list, merge #121.

## 2026-11-28 checkpoint [claude] — mockup audit; web UI 20261128.10 built (history)

- Owner (15:36 PKT): the live dashboard does not look like the agreed mockups. Cause: releases were judged on test counts; several items were reported as built when only the behaviour existed.
- Audit done screen by screen against the approved mockups: project files `mockup-audit-2026-11-28/` (Gap-list.md and side-by-side pictures).
- 16:41 PKT: owner chose "Wait until all web pages match" on the publish card. Coordinator decided the top bar follows the mockup (arrows and page title removed on the web).
- Now at tstop 646d711 (Windows verify run 46143031223 passed), web UI 20261128.10, not published. Added since .07: Family Rules column, Protection wording, Changes waiting tile, Open inside the row and menu; Today computer and Protected tiles; Time limits day stepper, Every/This week choice, Copy this day; web top bar without arrows and title.
- Built on tstop 742ed73 (PR #121, Windows verify run 46137807137 passed), web UI 20261128.07, not published: Time limits week grid with Edit rows, plan tabs, tiles, "What counts" card; Recent changes with Undo on Apps & websites and Time limits; Apps tiles and tab counts; Today rules tiles; Settings switches and Alerts card; Family column headings.
- The Windows app shows the same pages, so it matches only after a new Windows release (live is 0.1.17).
- Not yet matching: "Applied on PC" dates (the PC does not report them), inline more-time confirmation (a pop-up is used), switcher position in the top bar, all PC pop-ups, installer screens, add-in pop-ups (need a store release).

## 2026-11-28 checkpoint [claude] — web fixes published: web UI 20261128.04 and 20261128.05

- Sign-in failure (owner report, 15:02 PKT): web UI 20261128.03 failed at page start in the Today rules summary, so the dashboard never loaded. Fixed in tstop 728b010, published as 20261128.04 (owner approved on a card; run 46133428137, third attempt). A start-up test now covers a page with no computer selected.
- Apps & websites on the web (owner report, 15:16 PKT): the web page still had the rule dropdown and Save changes; the three-way switch had only been built in the Windows app's page. Built for the web in tstop 7a97939 and published as 20261128.05 (owner approved on a card; Windows verify run 46134853727, web run 46135423826). Checked live at 15:31 PKT.
- Windows stays on 0.1.17. Muid's Study Desktop is reporting again and is on 0.1.17.
- Still not built on the web Apps & websites page: summary tiles and the date in "Applied on PC".
- Owner: test a rule change on a row (not clicked live by Claude, to avoid changing real rules); continue the test list; merge #121.

## 2026-11-28 checkpoint [claude] — published: Windows 0.1.17, web UI 20261128.03

- Owner asked for the complete remaining set in one release (28 Nov, 11:05 PKT) and chose "Publish 0.1.17 now" on a decision card (12:23 PKT).
- Published from rashidtung/tstop 9f7b18b (PR #121, unmerged): Windows verify run 46116232408, web run 46121026616, Windows publication run 46121395689 on ManarProjects/tstop-testing.
- Contents: rule changes wait up to 30 days for a PC that is off; tamper alerts on Today (Tstop stopped, clock moved, unprotected browser, administrator notice); child's read-only "My rules" with Ask parent; Settings tiles and Protection card; web pop-ups in one card style; uninstall reports to the dashboard.
- Owner deployed the `revokeDevice` cloud function on 28 Nov 11:20 PKT (Remove computer now works). Firebase project ID stays `tung-time-parent-control-34544`.
- Test list (31 numbered tests): https://claude.ai/artifact/RGbDQ3e9zRckTEUWkfHmnn
- Not built: installer/pairing redesign and add-in guide, PC pop-up window redesign, extension limit screen, automatic restore of differing rules, child notice, email, Settings switches, week-grid Time limits.
- Open: Muid's Study Desktop has not reported since 28 Nov 02:54 PKT and is on 0.1.14; owner to check internet and the Tstop service on that PC.
- Owner: run the test list with the boys; merge #121.

## 2026-11-28 checkpoint [claude] — published: Windows 0.1.16, web UI 20261128.02

- Owner chose "Release today's build, rest next" on a decision card (28 Nov, 08:50 PKT).
- Published from rashidtung/tstop 2b3b707 (PR #121, unmerged): web run 46107038694, Windows verify run 46106462277, publication run 46107519135 on ManarProjects/tstop-testing.
- Contents: complete uninstall with parent password; family switcher and Family page (rename, move, remove computer); Today loosening alert with Put back and rules summary; Apps & websites three-way switch with per-row saving; Time limits per-day auto-save on the web dashboard and hours bar.
- Test list for the owner (20 numbered tests): https://claude.ai/artifact/RGbDQ3e9zRckTEUWkfHmnn
- Next release (one batch): cloud-held rules and offline saves, tamper alerts, installer/pairing screens and add-in guide, child read-only view, Settings and pop-up restyle, unpair on uninstall.
- Owner: run the test list with the boys; deploy cloud functions (enables Remove computer); merge #121.

## 2026-11-28 checkpoint [claude] — second batch built on PR #121, not published

- Owner instruction (28 Nov): no piecemeal publishing; one release for the remaining work, then a numbered test list.
- Built and unit-tested on `claude/project-thread-p1crg4` (head 4dbb10f): complete uninstall with parent password (Windows runner passed at ecbef12); family switcher; Family page (tiles, filters, collapsible children, rename/move, remove computer); Today loosening alert with Put back and rules summary; Apps & websites three-way switch with per-row saving; Time limits per-day auto-save and allowed-hours bar.
- Remove computer depends on the `revokeDevice` function being deployed (owner's Google Cloud functions deploy, still outstanding).
- Not built: Settings and pop-up restyle, installer/pairing screens and add-in guide, tamper alerts, child read-only view, cloud-held rules and offline saves, unpair on uninstall.
- Windows runner pass for 4dbb10f pending.

## 2026-11-28 checkpoint [claude] — safety fix published: Windows 0.1.15, web UI 20261128.01

- Owner chose (decision card) to publish the tested safety core now and build the rest after.
- Source: rashidtung/tstop 68919ba on `claude/project-thread-p1crg4` (draft PR #121, not merged). Windows verification run 46099466916 passed; web publish run 46099920460 passed with live read-back; Windows publish run 46100297354 passed with signed-channel read-back (all on ManarProjects/tstop-testing).
- Contents: dashboard save sends only the parent's own edits; one-click confirmation before any loosening; PC refuses unconfirmed loosening; Recent changes strip with Undo; app limits off/on restores website limits; installer no longer overwrites another program's forced add-in slot; flat icon.
- Publication is not installation: the family PCs update automatically; installed version on each PC not yet confirmed.
- Open: owner to restore Muid's youtube.com to Streaming and merge PR #121. Remaining change-list items still to build.

## 2026-11-28 checkpoint [claude] — rule-safety release build started (draft PR #121)

- Owner decision: ONE release with every item in the agreed change list (project files `youtube-rule-investigation-2026-11-28/Rule-safety-change-list.md`); his sons test at home. New flat icon (option A) goes in the same release.
- Built so far on `claude/project-thread-p1crg4` (rashidtung/tstop draft PR #121): dashboard save sends only the parent's own edits (incident replay test); one-click confirmation before any loosening; Windows service rejects unconfirmed loosening; app limits off/on restores website limits; flat icon in all sizes. Dashboard tests 318/318. Windows verification run on ManarProjects/tstop-testing for f3adf9a pending.
- Not yet built: per-row saving UI, cloud-held rules and offline saves, family switcher, rename/remove computer, tamper alerts, pop-ups, installer and complete uninstall, add-in guide, child read-only view.
- Nothing published. Muid's youtube.com is still Always allowed until the owner restores it.

## 2026-11-28 checkpoint [claude] — Muid's YouTube rule found set to Always allowed

- Firebase commands show the YouTube rule was loosened by two web-dashboard saves from the parent account (27 Nov 18:47 PKT; 28 Nov 01:11 PKT). The installer and updater changed nothing. The 01:11 save was a stale dashboard draft (18:47 state + 4 new games) that silently reverted a 19:57 restore.
- Cause: SetRules replaces the whole config; the dashboard's staleness guard (acknowledgedRevisions) passes on A→B→A revisions; no confirmation/alert on loosening. Report: project files youtube-rule-investigation-2026-11-28/.
- Live now: youtube.com = Always allowed on Muid's PC. Owner to restore YouTube to Streaming.
- Proposed fix (awaiting owner review, not built): changed-items-only saves with three-way merge on the PC, pinned base revision, protected-rule confirmation + PC-side loosen check, rule-change history and alerts, Windows SetAuditMode keeps website limits.

- 28 Nov 06:45 PKT owner decisions: cloud-held rules agreed, must also work with no dashboard (PC-only); no forced standard account, detect-and-inform approach; email alerts deferred (kept as recommendation); one combined rollout after 30 Nov on rashidtung Actions. Running list: project files youtube-rule-investigation-2026-11-28/Rule-safety-change-list.md. Owner will add more comments before build.
## 2026-11-27 22:30 PKT checkpoint [claude] — 0.1.14 released: Today style on every tab

- Owner approved the mocks ("lets begin"). Children (Muid, Bazil) can open today/past days in the week grid for their minutes; used time reads "1h 35m / 2h" with an orange dot when the limit was reached. Apps & websites, Time limits and Settings use the compact Today style on wide screens (Save in the title bar, hover outline, today's schedule row outlined, past days greyed in "Adjust this week", Settings as one card).
- PR #120 merged (a2637bd; source 834b5d2). Node 347/347; browser suites 73/113/20. First Windows run failed on a test expecting the old "30m of 2h" text; test updated; run 46036779440 passed.
- Web UI 20261127.05 live (run 46037474476, 17 live checks). Windows 0.1.14-4406cfea0a82, build 2026112704, published to pilot (request run 46037689427, pilot run 46037704167).

## Open actions — reconciled 2026-11-27 21:50 PKT [claude]

This list replaces the "Next"/"Open actions" lists in the older checkpoints below. It folds in three threads: compact dashboard (this one), "Review soojha.com site and sign-in UX", and "Fix chat UI findings before pilot". Items carried from 26 Nov were not re-checked today unless marked.

Done and shipped (for reference): #114 chat fixes (H3/H4/W1) and the soojha-thread Today fix (in #115) shipped in 0.1.11. Releases 0.1.11, 0.1.12 and 0.1.13 are live on web and the Windows pilot channel.

1. **Owner: merge registry PR #8.** It already clears the conflict markers left on main by #5, so registry PR #6 is superseded and closed.
2. ~~Owner: approve 0.1.14 mocks~~ Done: 0.1.14 released 27 Nov 22:30 PKT (see checkpoint above).
3. **Owner: confirm 0.1.14 on each pilot PC** (Settings → version) and that orange used-minute marks appear after play.
4. **Owner: rename the live "Chatting Apps" plan to "Chat & social"** in Time limits (code does not rename existing plans; from #114).
5. **Owner: run the pilot chat test** (docs/PILOT_101_CHAT_TEST.md; corrected copy in project files tstop-release/) the day after install, then decide: visit counted again after >60 s idle? 60 s reading grace chargeable?
6. **soojha.com / sign-in findings (not started):** (a) no privacy, terms or contact pages; (b) three hosts (soojha.com, tstop.web.app, tung-time-parent-control-34544.web.app) each with their own sign-in; (c) conflicting offline numbers on Today; (d) slimmer web header and one consistent page shell (web only). Item (d) partly covered by 0.1.11 and the 0.1.14 work.
7. **Extension 0.5.5 store submissions** (Chrome, Edge) — needed for web chat timing. Status not re-checked since 26 Nov.
8. **Backend deploys:** functions for #112 (revocation), and #105 rules after the owner's live-rules export and diff (#105 still open). #109 open: needs the WIF condition update.
9. **ManarProjects/tstop-testing trial ends 2026-11-30 19:00 UTC.** After that, web and Windows releases need GitHub Actions on rashidtung/tstop, which has refused jobs (billing/spending limit) since 23 Nov. Owner: fix billing or arrange another runner.
11. **Accept settings changes while the target PC is offline (owner request 28 Nov; discuss before implementing).** Today the dashboard refuses rule edits, passes, extra time and bypass when the PC is offline. Proposal for discussion: rule edits (Apps & websites, Time limits) queue and apply on reconnect; dashboard shows "waiting for the computer" until confirmed; Windows keeps queued edits up to 7 days and applies only the newest. Passes/extra time stay online-only. Constraints: installed app ignores queued commands older than 24 h; a second offline edit conflicts without the Windows change; queued commands cannot be cancelled without a database-rules deploy. Draft Windows patch (not applied): project files `offline-changes/draft-windows-queue.patch`. Windows part needs a release before the ManarProjects trial ends (30 Nov) or another runner.
10. Older open tstop PRs not reviewed in this pass: #41, #56, #60, #79, #82, #88, #89, #90.

## 2026-11-27 16:40 PKT checkpoint [claude] — Usage merged into a compact Today; web and Windows 0.1.13 released

- Owner rule: every screen as compact as possible without losing readability. Today now has one slim banner row (ring, time pass actions, computer status; 66 px tall at full screen, also on the 1280 px Windows window). Tapping today or a past day in the week grid opens a one-line usage strip (activities, chat visits, computer use, top apps, link to full history). Usage tab hidden; Activity availability removed from the parent Today view. Earlier the same day (PR #118, web UI 20261127.03) the browser-connection notice moved into the Computer card, collapsed.
- PR #119 merged (147fdc9; source 6cd70a8). Node 347/347; browser suites 73/113/20 pass. GitHub Actions on rashidtung/tstop did not start (account billing/spending limit); commented on the PR.
- Windows candidate run 45990364471 passed (verify commit 49bb8c4, artifact 15194250039). Web UI 20261127.04 published from 6cd70a8 (run 45991169642), live verified on all three sites.
- Owner approved Windows publish (17:04 PKT). Windows 0.1.13-c14729f674e4, build 2026112703, uiRevision 20261127.04 published to clean-pilot (request commit 671022e, pilot run 45995682554, success).

### Next
1. Owner: confirm each pilot PC shows 0.1.13 after the automatic update (within about 6 h).
2. Apply the compact rule to Apps & websites, Time limits and Settings.
3. ManarProjects trial ends 2026-11-30 19:00 UTC.

## 2026-11-27 16:05 PKT checkpoint [claude] — 0.1.12 released: week bar shows minutes played

- Owner asked to see when entertainment allowance was used each day ("This is perfect, publish immediately" on the per-minute mock). Built: the Windows service records each local minute in which shared entertainment time is charged ([start,end) runs per date, 9 days, max 240 runs/day). Status carries Played, UsedSeconds and LimitMinutes per week day. The week bar draws played minutes in orange inside the green window, greys elapsed time, and shows "used of limit" and the allowance left today. History starts from the 0.1.12 install; earlier days show no marks.
- PR #117 merged (68a7d5f; source a45be31, same tree). Node tests 347/347; browser suites pass; Windows run 45985836506 passed (Entertainment timing 74 checks, EntertainmentUiTests played-minutes check).
- Web published from a45be31 (run 45986703174, live byte checks passed). Windows 0.1.12-85e7085a9bfb, build 2026112702, uiRevision 20261127.02 published to clean-pilot (request run 45986913579, pilot run 45986933189).

### Next
1. Owner: confirm each pilot PC shows 0.1.12; check orange marks appear after play.
2. ManarProjects trial ends 2026-11-30 19:00 UTC.

## 2026-11-27 15:10 PKT checkpoint [claude] — 0.1.11 released: compact wide dashboard + week timeline grid + auto dark theme

- Design (owner choices): compact top row as three cards (time, parent controls, computer); full-week timeline grid (one row per day on a 24-hour scale, today highlighted with now line and time left, past days muted); same wide frame (canvas, up to 1480px, white panels) on Apps & websites, Time limits, Usage and Settings at 1150px and wider; dark green theme that follows the Windows/browser light-dark setting (light look unchanged). Options page: https://claude.ai/artifact/UmFASKMuNoJ7SeVfpVQRjU. Screenshots, Node port of Build-SharedEditor.ps1: project files `dashboard-compact-2026-11-27/`.
- Code: PR #115 merged (6ce988d; includes Today-hierarchy fix, merge of #114, InstallerUpgradeTests "Games" fix, version bump to Windows 0.1.11 / web UI 20261127.01). PR #116 merged (5dc19ba): update build advanced to 2026112701. Node tests 347/347; browser suites 73/73, 113/113, 20/20.
- Web: published from 6ce988d (ManarProjects run 45977463893): preview byte checks, then live on soojha.com, tstop.web.app and tung-time-parent-control-34544.web.app verified byte-for-byte. Web files identical in 5dc19ba.
- Windows: first 0.1.11 publish (run 45978150922, releaseId 0.1.11-250550602b0f) carried build 2026112502, equal to 0.1.10, so 0.1.10 PCs would not auto-update. Fixed in #116; candidate run 45978502027 passed (service, dashboard, extension, installer, fresh install, upgrade); republished as 0.1.11-bf014bc6f3f3, build 2026112701, uiRevision 20261127.01 (request run 45979397789, pilot run 45979414840, publish=true, success). Current clean-pilot manifest is the corrected release.
- Lesson: a Windows release bump must also advance `InstalledBuild` in CloudUpdates.cs.
- Owner chose next design step (10:08 UTC): week bar shows entertainment time used as a darker fill sized to minutes used against the daily limit (option A, mock first). Past-day limits are not in the dashboard model today (EntertainmentWindowSummary drops SharedMinutes), so past days need either a small Windows model change or limits from the web rule document.

### Next
1. Owner: confirm each pilot PC shows 0.1.11 (Settings → version) after the automatic update; check the new dashboard on web and Windows, light and dark.
2. Claude: mock option A (used-time fill in the week bar) for owner review.
3. ManarProjects trial ends 2026-11-30 19:00 UTC; plan any further Windows release before then.

## 2026-11-26 checkpoint [claude] — UI review H3/H4/W1 fixed in PR #114

- PR #114 (branch `claude/project-thread-6lm03w`): Chat & social tab in Apps & websites; Time limits lists what counts toward each plan; one category vocabulary (Games, Streaming, Chat & social) across Apps, Usage, native popup and new-family defaults; parent mode text fixed. Tests 347/347; WebReviewBrowser 73/73 in Chromium. C# build and native UI tests not run (needs ManarProjects Windows run). Not deployed.
- W1 finding: unlocking settings does **not** pause counting; only parent mode does (FamilyTime.cs:354). The #101 pilot script was wrong on this; corrected copy in PR #114 (`docs/PILOT_101_CHAT_TEST.md`) and project files `tstop-release/PILOT_101_CHAT_TEST.md`. OneDrive release copy not updated (folder not granted to this session).
- 2026-11-26 21:52 PKT: #114 merged by owner (main now includes it). Not deployed: web publish and a Windows candidate build are needed before the family sees it.
- Owner: rename the live "Chatting Apps" plan to "Chat & social" (existing family names are not changed by code); confirm label choice (answers open action 5, chat label).

## 2026-11-26 21:55 PKT checkpoint [claude] — Windows 0.1.10 IS published (correction)

- Correction to the 14:35 checkpoint: Windows 0.1.10 was published to the pilot channel at 15:02 PKT by a Claude session. Request commit 3233607 on ManarProjects/tstop-testing → windows-pilot.yml run 45797634820 (publish=true): installer hashes, embedded files and live dashboard verified; publish and signed-channel readback succeeded. Source 0243d62, candidate run 45782329074.
- Web: published from 0243d62 at 14:30 PKT (run 45792596594), preview and live byte compare passed.
- Installed-client status: unknown. PCs update through the normal automatic updater; confirm installed version on each PC.
- Still not done: extension 0.5.5 store submissions (web chat timing needs 0.5.5; desktop chat timing works without it); functions deploy (#112); #105 rules (open); #109 WIF condition.
- Pilot-PC test (docs/PILOT_101_CHAT_TEST.md) is now post-publication acceptance, not a gate.

### Next
1. Owner: confirm 0.1.10 installed on each PC (dashboard Settings → version) and run the pilot chat test the day after install.
2. Owner: submit extension 0.5.5 to Chrome and Edge stores (packages: run 45782329074 artifacts).
3. Owner: live rules export + functions list; then deploy functions for #112 and rules for #105.

## 2026-11-26 14:35 PKT checkpoint [claude] — merged, web published, Windows 0.1.10 candidate verified

### Current state
- rashidtung/tstop main = 0243d62 (owner-approved merges by Claude: #111, #113 into #105's branch, #104, #112, #101, #100; #107 closed as superseded by #112). Tests on main: backend 36/36, dashboard/tooling 342/342.
- Web published from 0243d62 (owner approved) via ManarProjects/tstop-testing `temporary-hosting-access.yml` (the only workflow the WIF condition admits). Preview run 45792231443 matched byte for byte; live diff limited to #99, #101, #106. Publish run 45792596594 read back app.js, settings.mjs, firebase-config.js, dashboard, activity-history on soojha.com, tstop.web.app and tung-time-parent-control-34544.web.app. Live label: Web UI 20261125.01 / 0.1.10. #99 Today report is now also on the parent dashboard site (was missing there).
- Windows 0.1.10 candidate from 0243d62 verified: ManarProjects run 45782329074 (build, SYSTEM recovery, fresh install, full verify, browser packages, full upgrade all passed). Artifacts: installers 15099665397, browser packages 15098534566. Verification branch verify/windows/0243d62… (enterprise commit 537e862, identical tree 0e06f47).
- Not published: Windows 0.1.10 pilot channel, extension 0.5.5 store submissions. Not deployed: functions (#102/#112 revocation), database rules (#105, still open; emulator test passes).

### Open actions
1. Owner: pilot-PC test of 0.1.10 + extension 0.5.5 per docs/PILOT_101_CHAT_TEST.md (run the day after install). Installer: run 45782329074 artifact tstop-windows-candidate.
2. After a passing pilot: publish Windows 0.1.10 via windows-pilot.yml (needs setup/update SHA-256 from the artifact) and submit extension 0.5.5 to Chrome/Edge stores. ManarProjects trial ends 2026-11-30 19:00 UTC.
3. Owner: export live database rules for the #105 diff; then merge/deploy #105. Deploy functions for #112.
4. #109: WIF condition update, then Windows build-only run.
5. Owner decisions from the pilot script: chat label, visit definition after >60 s idle, chargeable reading grace.

## 2026-11-26 checkpoint [chatgpt]

### Current state
- Main is at d20d8137 (PR #99). The Today page keeps the last reported computer use visible when a PC goes offline. Live deployment was not verified at this checkpoint.
- PR #101 adds active chat minutes and visit counts across Windows apps and browser activity. Its verification run produced a Windows installer and browser packages. Web chat timing requires extension 0.5.5. Physical-PC verification, store submission and pilot publication remain pending.

### Open actions
1. Test #101 on one pilot PC. Compare a timed sequence of desktop chat, browser chat, switching between them and time spent away from chat against the reported minutes and visits. Confirm that the separate chat plan is charged once for each active interval.
2. Reconcile the overlapping enrollment changes in #102 and #107 before merge. #102 is merged; PR #112 (combined) merges cleanly onto main, backend 36/36. #105 emulator suite never ran (bad firebase-admin require path); fixed on branch `claude/fix-105-emulator-test`, now 1/1 pass, mutation check fails as expected. Still needed before deploying #105: live-rules export and diff (owner).
3. Complete hosted verification for #104 and a Windows build-only run for #109. Local replay of the #104 workflow on main + #111 + #105-fix: functions 34/34, dashboard/tooling 342/342, rules 1/1. Without #111: 340/342. Hosted run and #109 Windows run need Actions billing or the ManarProjects/tstop-testing runner.
4. **PR open (#111)** — Fix the two failing browser-extension tests on main: generated content.js was stale vs its template; regenerated; 341/341 pass. Merge before #101 so the fix ships in extension 0.5.5.
5. **Done (branch `claude/pilot-101-chat-test`)** — Pilot-PC test script for PR #101: `docs/PILOT_101_CHAT_TEST.md`; copy in `Documents/Codex/Tstop/release-2026-11-26`. Ten timed intervals, parent controls locked before each; run the day after install (visits are blank on the install day).

### 2026-11-26 12:25 checkpoint [claude] — release in progress (owner said "publish")

- Merged by Claude: #103, #108, #110, #102, #106. Nothing deployed.
- Awaiting owner merge on GitHub (auto-merge by Claude was blocked): #112 (revocation combined with #102; supersedes #107), #111 (content.js regen; owner merge = second review), #101 (0.1.10), #100 (device events).
- Do not publish web before #101 is merged (cache-bust version lives in #101).
- After merges: Claude publishes web via ManarProjects/tstop-testing (build from merged main, generator-sync check, full tests, preview channel, live byte compare), then Windows 0.1.10 candidate build on ManarProjects (verify/windows/<sha>), then owner pilot-PC test of #101, then Windows publish (windows-pilot.yml) + signed channel readback.
- ManarProjects connector is attached to Claude (push access). Trial workflows stop at 2026-11-30 19:00 UTC.
- Owner steps outside the release: gcloud functions list + live rules export; functions deploy (#102/#112); rules deploy (#105 after emulator run).

## 2026-11-26 checkpoint [claude] — Fable hardening PRs reviewed

- Fable tasks 1–9 were implemented by Codex as PRs #102–#110 (open). Claude reviewed all nine (comments on each PR).
- #102 ready; #107 conflicts with #102 → use branch `claude/combine-102-107` (36/36 tests). #105 rules logic approved; emulator suite not yet run (needs Java 11+ and internet; blocked in Codex and Claude workspaces). #106 approve (299/299), UI-check record outstanding. #109 approve; OIDC subject change needs WIF condition update. #103 Agents section to be updated for Claude as implementer. #108, #110 approve.
- rashidtung Actions refuse all jobs (billing) since 2026-11-23. Windows and web publication run via ManarProjects/tstop-testing through 2026-11-30.
- Two failing tests on main: `Current/Windows Source/tests/browser-content-visibility.test.mjs` (action 4) — will block #104 once Actions run.

### Next
1. Owner merges in order: #103/#108/#110 → #102 → claude/combine-102-107 → #105 (after emulator run + live-rules diff) → #109 (after WIF condition) → #104 (after action 4) → #106 → #101 → #100.
2. Owner steps: gcloud functions list + live rules export; functions deploy; rules deploy.
3. Claude: action 4 done as PR #111 (awaiting second review/merge). Next: ManarProjects/tstop-testing access for web/Windows release.

### 2026-11-26 checkpoint [claude] — release path
- Open questions raised by the #101 script (owner): chat label (Social vs Chat), whether returning after >60 s idle should count as a new visit, and whether the 60 s reading grace is chargeable.
- #101 web files (Web UI 20261125.01) carry the visit display; the dashboard shows visits only after they are deployed. #99 is merged but not deployed (drafted action 6 awaits owner approval).
- Branches `claude/pilot-101-chat-test` and `claude/fix-105-emulator-test` pushed to rashidtung/tstop with owner approval (PRs not yet opened).

## Roles
- Proposed 2026-11-26 (awaiting owner confirmation): Claude Code primary developer; Codex optional reviewer.

## Blockers
- Windows publication pending pilot-PC verification of #101.
