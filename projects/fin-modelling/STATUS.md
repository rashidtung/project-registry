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
| 2 | Get answers from Finance/tax consultant to 5 tax questions (Clause 132 on ESA income; WHT 5%/15% final or adjustable; seller entity; revenue timing and depreciation; current ST rates) — see 02 Tax working note | Rashid | — | Open |

## Blockers

- None. Awaiting strategy decision.

## Notes (2026-12-16)

- Decisions: PKR/kWh standard; hybrid shows three pricing views; target 25% equity IRR pre-tax; internal board summary; annual timeline incl. debt.
- Tax working note: `SI/Office/Financial Modeling/02 Tax under the deferred-payment model - working note.md`. Key finding: client WHT (5% equipment / 15% CC+O&M per LUMS Nov 2025 email) ≈ 1.47 PKR/kWh at 24.48 (~6% revenue) is not in any current model.
- 2026-12-16: Workflow agreed: Excel is the tool; one master file `PPA Model vX.xlsx`, new version per step (never overwrite), Changelog on Cover tab, Review tab for Rashid's comments, Notes tab per block. Lever Lab (`04 Lever Lab - AkzoNobel.xlsx`) and levers note (`04 Financing levers - explained.md`) are learning companions.
- 2026-12-16: **PPA Model v0.1** (step 1, solar engine, pre-tax) saved in `SI/Office/Financial Modeling`. Reconciled to AkzoNobel: 24.481 PKR/kWh, min DSCR 1.318, payback 4.06; tax regime switch (default off) gives 18.33% after-tax IRR in regime 2. Next: Rashid reviews v0.1; step 2 = BESS mode reconciled to Huawei Option A.
- 2026-12-16: Rashid builds the Excel from chat: one change per request, new version file each time, plus a live view of the Model sheet (private artifact "PPA Model — live view"). v0.2 = name fix (E1 → Energy1), no change to results.
- 2026-12-16: **PPA Model v0.3** = new-plant model. Rashid decided a combined old + new plant tariff is rarely needed, so the existing-plant buy-in and two-plant energy table are removed. Example and project name: AkzoNobel Faisalabad 198.7 kWp ground-mount extension. Capex block: plant size, EPC price PKR/W, EPC cost (calculated), non-EPC rule, other capex (default 0). Standalone result: 23.75 PKR/kWh (IRR test binds), min DSCR 1.320, payback 4.07, LCOE 23.01, project cost 28,135,125 PKR. Engine unchanged (old combined case still gives 24.48 when its inputs are typed in). Next: Rashid reviews capex/energy options; then step 2 BESS mode.
- 2026-12-16: **PPA Model v0.4**. Rashid is reviewing the Model sheet row by row from the top; descriptions are agreed as we go. Tariff override kept and renamed "Test a tariff (0 = model solves)"; results flag "TESTED, not solved" and a check fails while a test price is in. Solved results unchanged (23.75).
- 2026-12-16: **PPA Model v0.5**, wording only: tax switch renamed "Income tax view (0 to 3)" with the four views described. Rashid has had the four tax views explained on the 198.7 kWp case (after-tax IRR 20.5% / 18.3% / 17.3%). Open point for the tax step: add tax-loss carry-forward (current method follows the AkzoNobel review lines, none).
- 2026-12-16: **PPA Model v0.6**. Energy block rebuilt on PVsyst specific yield: P50 and P90 inputs with a position slider (0% = P90, 100% = P50); CUF is a check; solved tariff shown at both ends. Rashid confirmed: client is billed on metered kWh, and client suppression/curtailment is billed as deemed energy measured from the weather station, so it is not an energy haircut. P90 yield in the file is a placeholder (1,351 kWh/kWp); Rashid to supply the PVsyst figure. At P50 23.75, at placeholder P90 25.41.
- 2026-12-16: **PPA Model v0.7**, wording only. Rashid: this is the final company template, so input descriptions must be generic (no client names, emails or "confirm" flags); he confirms rates himself. DSCR-on-P90 option deferred and listed under "Planned for later versions" on the Notes tab. Tax inputs under discussion.
- 2026-12-16: **PPA Model v0.8**. Tax inputs reviewed with Rashid. Decisions: non-depreciable cost (e.g. financing cost) is a separate input, default 0, and tax depreciation runs on the remainder; equipment share of tariff stays a plain input (normally 90%, can vary); sales tax is outside the model and explained in Notes. Open: Rashid to give the typical non-depreciable amount or rule.
- 2026-12-16: **PPA Model v0.9**. Rashid: non-depreciable cost is already defined in section 2 (non-EPC: development, legal, finance). It is now linked: non-EPC cost × share input (default 100%), so tax depreciation runs on EPC cost only. After-tax IRR view 2 17.7%, view 3 16.9%.
- 2026-12-16: **PPA Model v0.10**. Operating cost reviewed. Inverter reserve method kept (annual reserve, lender-style); inverter replacement cost 12 PKR/W is now an explicit input with build-up years 10, yearly reserve calculated. The 12 PKR/W is a typed figure carried from the earlier tariff model, not linked to EPC; Rashid to confirm it against the costing sheet. O&M escalation 12.5% and insurance basis left for Rashid to evaluate.
- 2026-12-16: **PPA Model v0.11**. Rashid decided: inverter replacement basis = actual inverter price typed per project, divided equally over the build-up years, not inflated by default. Optional input "Inverter price change per year" added, default 0% (3% adds 0.27 and 5% adds 0.49 PKR/kWh to the tariff on the 198.7 kWp case). Next: Financing block.
- 2026-12-16: **PPA Model v0.12**. Financing block reviewed. Interest rate split into KIBOR + bank spread inputs (12.5% + 3.0% is an illustrative split of the 15.5%; Rashid to enter actual KIBOR and spread). Quarterly payments and construction/grace period deferred to "Planned for later versions". All input blocks have now been walked through once.
- 2026-12-16: **PPA Model v0.13**. Loan tenor capped at contract term (input "Loan tenor offered by the bank", calculated "Loan tenor used"), so the contract term (1 to 25 years) can be changed alone. Loan types explained to Rashid (annuity vs equal principal vs sculpted); model stays on annuity. Open: Rashid to confirm whether bank loans are equal total instalments or equal principal. Cash flow and return metrics walked through; next = section 8 tariff solve.
- 2026-12-16: **PPA Model v0.14**, wording only in the tariff solve (Equity price / Bank price / Gap). Tariff solve walked through; next = section 9 results.
- 2026-12-16: **PPA Model v0.15**. Rashid: use one standard tax treatment for now, then he will ask the CFO which applies. Standard set to income tax view 2 (profit taxed at 29%, client WHT credited, minimum tax 1.25% as floor); after-tax equity IRR 17.7% on the 198.7 kWp case, tariff still solved pre-tax (23.75). Build-up rows added (income tax on profit, minimum tax). Open action: Rashid to confirm applicable tax treatment with the CFO.
- 2026-12-16: Solar model settled at v0.15. Decision: no technology switch; separate tabs Solar / BESS / Hybrid in the same file, each of Solar and BESS with its own full input set (option A), Hybrid reads both and checks that shared assumptions match. BESS tab layout proposed to Rashid from the Huawei sample; build waits for his answers on tariff form and capex detail.
