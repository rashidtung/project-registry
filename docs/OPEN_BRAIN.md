# Open Brain — setup and how to connect

Last checked: 2026-12-03 [claude]

Open Brain is Rashid's vendor-neutral memory: one Postgres table of "thoughts" with vector search, reachable from any AI tool over MCP, with Slack as the quick capture inbox. Built 2026-03 from Nate B. Jones' OB1 pattern. GitHub (this repo) stays the official record of project state; Open Brain holds reusable knowledge (prices, decisions, lessons, references).

## Content rule

Never store passwords, PINs, API keys, bank or card numbers in Open Brain. Company-sensitive knowledge goes in redacted: generic client and vendor labels (e.g. "textile client, Faisalabad"), with normalized numbers kept (size, technology, year, PKR/kWp, USD/kWh, tariff, O&M).

## Components

| Part | Where | Notes |
|---|---|---|
| Supabase project | "Open Brain", ref `qxpvwwvuwwjtrxndhmlc`, region ap-southeast-2 (Sydney) | Free plan: pauses after ~7 days with no activity. Restore from the Supabase dashboard or via the Supabase connector. |
| Table `public.thoughts` | id, content, embedding vector(1536), metadata jsonb, created_at, updated_at | HNSW cosine index on embedding, GIN on metadata. RLS on, service role only. |
| Function `match_thoughts` | SQL, cosine similarity with threshold + jsonb filter | Used by search. |
| Edge function `open-brain-mcp` | `https://qxpvwwvuwwjtrxndhmlc.supabase.co/functions/v1/open-brain-mcp` | MCP server (streamable HTTP). Tools: `capture_thought`, `search_thoughts`, `list_thoughts`, `thought_stats`. Auth: access key in `?key=` or header `x-brain-key`. |
| Edge function `ingest-thought` | `.../functions/v1/ingest-thought` | Slack Events API endpoint. Captures every human message in the capture channel and replies in thread with type/topics. |
| Slack | workspace `tungbaka`, private channel `#capture` (C0AK4J3SZK2), bot "open brain" | Post a message there and it is saved. Bot replies "Captured as ...". |
| Embeddings and tagging | OpenRouter: `openai/text-embedding-3-small` and `openai/gpt-4o-mini` | Small per-capture cost on the OpenRouter account. |
| Other tables | `household_*`, `life_engine_*` + `household-knowledge-mcp` function | OB1 extensions from March; empty / not in use. |

## Secrets (names only, values are NOT in this repo)

Stored as Supabase Edge Function secrets (Dashboard > Edge Functions > Secrets): `OPENROUTER_API_KEY`, `MCP_ACCESS_KEY`, `SLACK_BOT_TOKEN`, `SLACK_CAPTURE_CHANNEL`. A working copy of the MCP URL with key is in the Codex config on the office PC (`C:\Users\rashid.iqbal\.codex\config.toml`). Copy it from there when connecting a new tool. If the key ever leaks, set a new `MCP_ACCESS_KEY` secret and update every client below.

Note: the key travels in the URL, so it shows in Supabase edge logs. That is acceptable for a personal project (Claude.ai custom connectors cannot send custom headers), but do not paste the full URL into chats, emails or shared docs.

## Connect each tool

Use the full URL `https://qxpvwwvuwwjtrxndhmlc.supabase.co/functions/v1/open-brain-mcp?key=<MCP_ACCESS_KEY>`.

Main client: **Claude**. Planned next: **Gemini**. Codex is not in active use (2026-12-03) and is kept below for reference only.

**Claude (claude.ai web, desktop and mobile, one setup covers all)**
1. claude.ai > Settings > Connectors > Add custom connector.
2. Name `Open Brain`, URL = full URL above. No OAuth fields. Add.
3. In a chat, enable the connector and ask "Open Brain thought stats" to test.

**Claude Code (CLI)**: `claude mcp add --transport http --scope user open-brain "<full URL>"`

**Gemini (future)**
- Gemini CLI: in `~/.gemini/settings.json` add
  ```json
  { "mcpServers": { "open-brain": { "httpUrl": "<full URL>" } } }
  ```
- The Gemini web app does not take custom MCP servers; use Slack capture, or Gemini CLI for search.

**Codex (reference only)**: was connected on the office PC (last used 2026-12-02). Config in `~/.codex/config.toml`:
```toml
[mcp_servers.open-brain]
url = "<full URL>"
```

## How to use

- Capture from phone or desktop: post in Slack `#capture`. One idea per message, written so it makes sense alone later.
- Capture from an AI chat: "save this to Open Brain: ...".
- Retrieve: "search Open Brain for BESS price per kWh 2026" in any connected tool.
- Slack is for capture only; search happens in the AI tools.

## Health check (2026-12-03)

- Project ACTIVE_HEALTHY; schema, indexes and functions intact; 110 thoughts (100 via MCP, 10 via Slack, 2026-03-04 to 2026-07-26).
- Live MCP capture + search test: passed.
- Slack capture test in `#capture`: passed (row landed with source=slack, bot replied in thread).
- Nothing needed fixing. The gap was only that Claude had no connector to it.

## Phase 2 (pending)

Pilot a redacted knowledge load from the EMAIL for LLM memory pages (Rashid, Manzar, PITCO mailboxes): one project first, sample records reviewed by Rashid before any bulk load.
