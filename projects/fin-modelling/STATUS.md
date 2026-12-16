# fin-modelling — Status

Last updated: 2026-12-16 [claude]

## Current state

- Goal: build expert-level financial-modelling capability and reusable templates for Rashid's EPC / C&I PPA / BESS / IPP work.
- 2026-12-16: `SI/Office/Financial Modeling` created. 72 financial model files (113 MB) copied (not moved) from `SI/Office/EMAIL for LLM/work` into `Source copies/`, original sub-paths kept.
- 2026-12-16 (later): Rashid chose a fresh start. Deleted the other 70 copies; `Source copies/` keeps only `_general/Tariffs/Tariff Model - Solar and BESS-AkzoNobel FSD.xlsx` (24.48 PKR/kWh final) and its handover note. Originals in EMAIL for LLM unchanged. Rashid to add one more sample model.
- Inventory and strategy written: `SI/Office/Financial Modeling/00 Inventory and Strategy.md`. Eight model families (F1–F8). Main gaps: no tax, flat annuity debt (no construction/IDC/sculpting/DSRA), one file per client/scenario, hard-codes in formulas, EPC cost re-keyed by hand.
- Superseded 2026-12-16: Rashid wants ONE modular PPA model (Solar / BESS / Hybrid switch), top-to-bottom layout like his BESS sample `Source copies/BESS_Huawei_Packages_LCOS_Board_20yr.xlsx`, covering tax, tariff solve, analysis and board summary; EPC costing sheet stays separate and feeds it. Structure draft: `SI/Office/Financial Modeling/01 PPA Model Structure - discussion draft.md`.

## Open actions

| # | Action | Owner | Due | Status |
|---|---|---|---|---|
| 1 | Answer 5 structure questions (tariff forms, hybrid billing, tax entity and pre/post-tax target, board format, timeline) | Rashid | — | Open |
| 2 | Confirm current Pakistan tax treatment and debt terms before T3 goes live on a bid | Claude/Rashid | — | Open |

## Blockers

- None. Awaiting strategy decision.
