# SI migration plan

Last updated: 2026-12-09 [claude]
Status: EXECUTED 2026-12-04 ~16:57 PKT from the office PC, except as noted below.

Decision (owner, 2026-12-04): all projects move under one `SI` root on OneDrive; iCloud holds only projects the owner pins there.

## Result

- Moved as planned: rows 2–9, and every item of `SPL Office Work` except one.
- Row 1 ran item by item instead of as one folder move, because `SPL Office Work/EMAIL for LLM` was locked by a running process. That folder is still at `SPL Office Work/EMAIL for LLM`; move it to `SI/Office/EMAIL for LLM` once whatever holds it is closed, then remove the empty `SPL Office Work` folder.
- Rows 10–12 not moved: owner has not yet chosen SI/Personal or iCloud.
- Old paths still written inside project packs (not edited; review per project): `SI/Office/Coca Cola Fsd 2.4MW` (AGENTS.md, CURRENT_HANDOVER.md, SHARED_LEARNINGS.md and older copies), `SI/Office/PITCO PARCO` (DOCUMENT_REGISTER.md, OPEN_ACTIONS.md, PROJECT_CONTEXT.md), `SI/Office/PROJECT_HANDOVER_REGISTRY.md`, `SI/Office/PROJECT_INDEX.md`.
- Still to do by hand on both machines: re-point Claude and Codex project shortcuts to the new folders.

## Root clean-up 2026-12-09 [claude]

Owner decisions (2026-12-09): root folder name stays `SI` (not renamed); long-term intent is to move from OneDrive to Google Drive, `SI` moving as one unit.

Moved (office PC, paths relative to the OneDrive root):

| From | To |
|---|---|
| `China Five-year plan` | `SI/Personal/China Five-year plan` (registered as `china-five-year-plan`) |
| `Contacts cleanup` | `SI/Personal/Contacts cleanup` |
| `Cloud Cleanup`, `Supabase retirement backups 2026-11-07`, `Legacy OneDrive Recovery - MacBook 2026-08-24`, `Tung Time Final Package.zip` | `SI/Personal/99 Archive/` |
| `outputs/gui-verification` | `SI/Personal/99 Archive/gui-verification 2026-09-20` |
| `Documents/Codex`, `Documents/Open Brain` | `SI/Personal/99 Archive/Tool scratch folders/` |
| `Microsoft Teams Chat Files/*.docx` (3 MANAR documents) | `SI/Personal/MANAR Projects/company-profile/from Teams chat files/` |
| 8 loose office files (root and `Documents`) | `SI/Office/00 To file/` — owner deleted the 8 files and the folder was removed 2026-12-09 |

Deleted (empty): `Reema Exam Paper`, `Microsoft Copilot Chat Files`, `Documents/Technical Reviews`, `outputs`.

Open:

- `SPL Office Work/EMAIL for LLM` moved to `SI/Office/EMAIL for LLM` on 2026-12-09 ~11:40 PKT (owner instruction); empty `SPL Office Work` removed. Task Scheduler tasks `Email Memory Nightly`, `Email Morning Brief` and `Email Memory Links` on the office PC were re-pointed to the new path by the owner the same day (confirmed from task output).
- Owner decision 2026-12-09: no iCloud; all three go to `SI/Personal`. Moved: `Documents/Stock Investments`, `Documents/Canada Family Immigration`. `Tax Returns` moved to `SI/Personal/Tax Returns` later the same day, item by item (the folder itself was held open by another program; its contents were not).
- Left in place: `Documents/Claude/Scheduled` (live Claude scheduled task), `Documents/Codex Settings Backups` (Windows scheduled task writes here), `Documents/Personal`, `Desktop`, `Pictures`, `Attachments`, `Apps`, two identical root PDFs (`42456bf...pdf`).

## Planned moves (paths relative to the OneDrive root)

| # | From | To | Note |
|---|---|---|---|
| 1 | `SPL Office Work` (whole folder) | `SI/Office` | One move. Carries the 8 office projects, the shared reference folders (Company (SPL), O&M, Asset Tracker, Technical Library, 99 Archive) and the two legacy index files. Internal structure unchanged. |
| 2 | `SI/Office/MANAR Projects` | `SI/Personal/MANAR Projects` | Personal category in INDEX.md |
| 3 | `SI/Office/AI Master Class` | `SI/Personal/AI Master Class` | Empty folder, status Review; alternative: close and remove |
| 4 | `Desktop/Shams-Zoho-Mail-Connector` | `SI/Office/Shams-Zoho-Mail-Connector` | Status Review |
| 5 | `Documents/Open Brain/BUFC Korangi BESS Study` | `SI/Office/BUFC Korangi BESS Study` | Status Review |
| 6 | `Documents/Technical Reviews/Skeleton BESS` | `SI/Office/Skeleton BESS` | Status Review |
| 7 | `Tung Taleem Portal` | `SI/Personal/Tung Taleem Portal` | |
| 8 | `Tung Time Final Package` | `SI/Personal/Tung Time Final Package` | |
| 9 | `Documents/Codex/Tstop` | `SI/Personal/Tstop` | Review outputs only; code stays in GitHub |
| 10 | `Documents/Canada Family Immigration` | `SI/Personal/...` or iCloud pin | Owner to choose |
| 11 | `Documents/Stock Investments` | `SI/Personal/...` or iCloud pin | Owner to choose |
| 12 | `Tax Returns` | `SI/Personal/...` or iCloud pin | Owner to choose |

Not covered (unregistered, left in place until the owner decides): `Documents/Claude`, `Documents/Codex` (other than Tstop), `Documents/Open Brain` (remainder), `outputs`, `Cloud Cleanup`, `Contacts cleanup`, `China Five-year plan`, `Reema Exam Paper`, recovery and backup folders.

## What breaks on the move and must be re-pointed

- Claude and Codex project shortcuts and folder permissions, on both machines.
- Absolute paths inside project packs and skills. Known: `skills/spl-office-work-flat-structure/SKILL.md` names `D:\iCloudDrive\SP Laptop\SPL Office Work`, which is already out of date.
- INDEX.md `Files location` cells and `refs.md` paths.
- Any scheduled task or script that names an old path.

## Execution conditions

1. No other AI session or Office file open in the affected folders on either machine.
2. OneDrive fully synced on both machines before starting; move from one machine only; wait for sync to settle before opening anything on the other.
3. Move in the order above; update INDEX.md in the same session; commit.
4. Afterwards run "tidy my projects" to confirm every row resolves.
