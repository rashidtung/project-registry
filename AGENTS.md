# Project Registry — Operating Rules for AI Agents

This repository is the single master index of Rashid's projects. It applies equally to Claude, Codex, Gemini and ChatGPT. No tool's own memory, chat history or project feature is authoritative; this repository and the project folders it points to are.

## Locations

- Registry (this repo): GitHub `rashidtung/project-registry`. Office PC clone: `C:\Users\rashid.iqbal\project-registry`. Never clone it inside OneDrive.
- Project files: OneDrive, under one root folder named `SI` (`SI/Office/<project>`, `SI/Personal/<project>`). Paths in INDEX.md are relative to the OneDrive root:
  - Office PC: `D:\OneDrive`
  - Mac: `~/OneDrive` (Finder shows it as `OneDrive`)
- `SI` marks everything Rashid works on with AI tools. If the storage provider changes, the whole `SI` folder moves as one unit and only the root paths above change. Never create a project folder on OneDrive outside `SI`.
- Migration into `SI` ran on 2026-12-04 (record: `docs/SI_MIGRATION_PLAN.md`). A row whose path does not start with `SI/` has not moved yet; use the path as written and do not move it yourself.
- iCloud Drive is not used for project work (owner decision 2026-12-09, replacing the earlier iCloud-pin rule): the office PC cannot work from it. Everything worked on with AI tools lives under `SI` on OneDrive. Planned later move: `SI` to Google Drive as one unit.
- A project lives on exactly one drive. Never keep working copies of the same project on both.
- Registry clone on the Mac: `~/dev/project-registry`. When an instruction names a Windows path (`C:\Users\rashid.iqbal\...`, `D:\OneDrive\...`), use the equivalent location on the Mac.

## Both machines, always

Rashid works on every project from either his Mac or his office PC. Anything you create or change must be reachable from both:
- Project files go in OneDrive; registry, skills and code go in GitHub and are pushed before the session ends. Unpushed commits or files saved only on one machine (local Documents, Desktop, temp folders, `~/.codex`, `~/.claude`) count as not saved.
- Code work on a branch is pushed at every checkpoint, even if unfinished.
- If something can only be set up per machine (app settings, global instruction files, scheduled tasks), keep its master copy in this repo under `docs/` and tell Rashid it must also be applied on the other machine.

## Where generated files go

Applies to every tool and every file produced for a project (documents, spreadsheets, drawings, exports, scripts). Decided 2026-12-04.

### SI boundary (owner rule, 2026-12-09)

Every file a tool generates for the owner is saved inside `SI`, whether the work belongs to a project or to a chat session with no project. Nothing generated is left anywhere else on OneDrive or on either machine. The owner must be able to find, copy or move all generated work from one location.

- Project work: the project's folder under `SI`, resolved in the order below.
- Chat or task with no registered project: the `SI` folder the owner names. If he names none, ask once where under `SI/Office` or `SI/Personal` the file goes. Never save outside `SI` as a fallback.
- Tool sandboxes, temp folders and scratch folders are working space only. Copy the result into `SI` before the reply that delivers it.
- Not covered: this registry, skills and code, which live in GitHub (see Both machines, always).
- If the session cannot reach `SI`, say so, hand the file over in the chat and state the `SI` path where it belongs. Do not write it to another local folder instead.

Each project has folders in three roles:

- **Primary** — exactly one: the `Files location` in INDEX.md. Default destination.
- **Routed** — optional: a folder that receives one named document type (e.g. BOQs, correspondence).
- **Reference** — optional: source material. Read only; never write here.

Routed and reference folders are listed under a `Folders` heading in the project's status location (`refs.md` for `repo` projects, the pack's AGENTS.md for `OneDrive pack` projects). No list means the primary folder is the only one.

Resolve the destination in this order:

1. The owner's explicit instruction in the session.
2. A routed folder that matches the document type.
3. The primary folder, following its existing subfolder structure and any folder rules in its own AGENTS.md.
4. If the right place is still unclear, ask once, then record the answer under `Folders` so it is not asked again.

Rules:

- Never write to a folder that is not registered for the project. No registered folder, or `No folder found`: ask before saving.
- A deliverable is not delivered while it exists only in a chat, a tool sandbox, Downloads, Desktop, Documents or a tool's own folder (`Documents/Claude`, `Documents/Codex`, `outputs`).
- State the saved path in the reply.

## Where project status lives

Each project has exactly one status location, given in the `Context` column of INDEX.md:

- `OneDrive pack` — the project folder holds its own context files (AGENTS.md, PROJECT_CONTEXT.md, OPEN_ACTIONS.md etc.). Follow that folder's AGENTS.md. Do not duplicate its status here.
- `repo` — status lives in `projects/<id>/STATUS.md` in this repo.

## Session start

1. `git pull`.
2. Read INDEX.md to identify the project and its ID.
3. Read the project's status location (above). Do not rely on your own memory for project state.

## When to update (write-through)

Chats have no reliable end. Update the status location and INDEX.md:
- after every material decision, document revision or change in action status;
- immediately when the user says **checkpoint**;
- before giving a final answer that closes a piece of work.

## Session end

1. Update the project's status location: current state, open actions, blockers. Record confirmed decisions with date (`DECISIONS.md` in the repo, or the pack's DECISION_REGISTER.md).
2. Update the project's row in INDEX.md: Status, Next action, Last updated.
3. Commit and push. Message format: `<project-id>: <summary> [<tool>] YYYY-MM-DD`, where `<tool>` is `claude`, `codex`, `gemini` or `chatgpt`.

## Tool identification

- Codex in any form (app, CLI, IDE extension, cloud) tags its work `codex`, even though it runs under a ChatGPT account. Codex writes and commits directly and never outputs a `REGISTRY UPDATE` block.
- Claude tags `claude`. Gemini in any form (CLI, app, IDE) tags `gemini` and, where it has file and git access, writes and commits directly like Codex. ChatGPT chat tags `chatgpt`.
- All registry commits go to `main`. If your environment can only push to a side branch (e.g. `claude/...`), say so in your reply and give the branch name so the owner can merge it; never leave registry state on a branch silently.
- Every update also sets the `Last updated: YYYY-MM-DD [tool]` line in the status file and the `Last updated` cell of the project's INDEX.md row, even when Status and Next action are unchanged.

## Switching tools (owner framework, 2026-12-09)

The owner works with three tools, Claude, Codex and Gemini, and may switch between them at any time on any project folder under `SI`. The tools are interchangeable; the state is not theirs.

- Project files live in the project's folder under `SI`. Project state lives in its status location. The registry (this repo) is the index. Nothing else counts: not a tool's memory, chat history, project feature or scratch folder.
- One tool at a time per project folder. Do not start work in a folder while another tool's session is still writing there.
- Handover out: before the owner switches away, or on "checkpoint", bring the status location and the INDEX.md row up to date, commit and push. A session that ends without this has not handed over.
- Handover in: run Session start (pull, INDEX.md, status location) before any work, even if the same tool worked on the project earlier.
- If the status location and the files on disk disagree, say so and ask; do not resolve it from your own memory.
- Entry files: every tool must reach this AGENTS.md. Codex reads `AGENTS.md`; Claude reads `CLAUDE.md`; Gemini reads `GEMINI.md`. The last two are one-line pointers to AGENTS.md. Keep rules only in AGENTS.md, never in the pointers. Global (per-machine) instruction files have master copies in `docs/` (`claude-global-CLAUDE.md`, `codex-global-AGENTS.md`, `gemini-global-GEMINI.md`).
- Architecture, three layers: GitHub (this registry) owns the structure and rules; the drive holds the files under `SI`; the tools do the work and are chosen per task by capability. When a tool cannot do a task, say so plainly and name the limitation so the owner can switch; record it in `docs/TOOL_CAPABILITIES.md`. Check that file before starting an unfamiliar task type.
- Storage: the `SI` root is on OneDrive now; Google Drive is the planned later home. A provider change moves `SI` as one unit and edits only the root paths under Locations.

## Project lifecycle (the registry decides; app sidebars follow)

Claude projects and Codex projects are shortcuts only. A project exists when it has a row in INDEX.md, and it is closed when that row says Closed. Never treat an app's project list as authoritative.

- **Register** ("register project X at <folder>"): confirm the folder exists; assign a permanent ID; add the INDEX.md row under Office or Personal; create `projects/<id>/` from `_template` unless the folder already has a context pack; commit. Then tell the user the shortcuts to create: a Claude project named `<id>` from the folder, and a Codex project for the same folder.
- **Close** ("close project X"): set Status to Closed with today's date and a one-line closing note in the status location; commit. Ask before moving the folder to `SI/Office/99 Archive` (Office) or an archive folder chosen by the user (Personal); never delete. Then tell the user which Claude and Codex entries to remove.
- **Guard**: at session start, if the working folder is not in INDEX.md, or its row is Closed, warn the user before doing any work and offer to register or reopen it.
- **Tidy** ("tidy my projects"): compare INDEX.md with the folders on disk and report, in one short table: rows whose folder is missing; Active rows with no update in 30 days; project-like folders not in the index; and Closed rows whose folder has not been archived. Change nothing without approval.

## Shared skills

- Master copies of Rashid's skills live in `skills/` in this repo (office PC: `C:\Users\rashid.iqbal\project-registry\skills`). Edit only these copies; commit every change.
- Codex reads them from this folder. Claude keeps its own saved copy of each skill; when the user says "sync my skills", Claude compares its copies with `skills/` and proposes updates. The repo copy always wins.
- Skills hold working method and style only: no client data, credentials or personal identifiers.
- For any email, message, review note or management communication, use `skills/rashid-writing-style/SKILL.md`.

## Rules

- Project IDs are short lowercase slugs and never change once assigned. Category (Office/Personal) and Type may change; move the row, keep the ID.
- Never store large files, contracts, client documents, credentials or personal identity documents in this repo. Store a OneDrive path in `refs.md` instead.
- Dates in YYYY-MM-DD. Entries factual and concise. Do not infer technical, contractual or commercial facts from file names or timestamps.
- Status `Review` means the owner has not yet decided whether to keep the project. Do not delete or archive anything without explicit owner approval.
- OneDrive conflict copies (files with a device-name suffix such as `-Rashid's MacBook Pro`) must never be overwritten or deleted without owner review.

## Allowed values

- Category: Office, Personal
- Type: EPC, O&M, Consulting, Internal, Software, Personal
- Status: Active, On hold, Review, Closed

## Tools that cannot write to this repo (e.g. ChatGPT)

On "checkpoint", output one fenced block titled `REGISTRY UPDATE` containing: project ID, date, tool, the new INDEX.md row values (Status, Next action), and the exact text to add to the status location (current state, open actions, decisions). The user will paste it into Codex or Claude, which applies it and commits.
