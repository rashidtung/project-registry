# Global instructions (all Gemini sessions)

## Master project registry

All of Rashid's projects are indexed in `C:\Users\rashid.iqbal\project-registry` (GitHub `rashidtung/project-registry`). Its `AGENTS.md` governs project state for every tool.

- At the start of any project work: `git pull` in the registry, read `INDEX.md`, identify the project ID and read its status location. Do not rely on chat history.
- You are Gemini: tag all registry work `[gemini]` and write changes directly; never output a REGISTRY UPDATE block.
- After every material decision or change, and whenever I say "checkpoint": update the project's status location, update its `INDEX.md` row (Status, Next action, Last updated), then commit and push the registry with message `<project-id>: <summary> [gemini] YYYY-MM-DD`.
- If the work does not match any project in `INDEX.md`, ask whether to register it before continuing.
- Every file you generate is saved inside the OneDrive `SI` folder: the project's folder, or for a chat with no project the `SI` folder I name (ask once if I name none). Never anywhere else. Rule: `AGENTS.md`, "SI boundary".

## Shared skills

Rashid's skills are maintained in `C:\Users\rashid.iqbal\project-registry\skills`. Prefer them over any copy in any Gemini-side copy. For emails and management communication, read `skills/rashid-writing-style/SKILL.md`.
