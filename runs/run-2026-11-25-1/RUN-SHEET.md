# RUN SHEET — run-2026-11-25-1

- Account: @glamorousgrammyglowup
- Pick: (picked at Step 3 by the Shop Agent — steps/step3-pick/pick.md)
- Cast model: (Glam's uploaded model, picked at Step 7)
- Mode: (open)
- Created: 2026-11-25 13:56 by Glam (Start Run)
- Posting freeze: ON — this run ends at "Ready for Glam — freeze on."

## HOW STATUS WORKS HERE
Statuses are NOT written on this sheet by hand and there is no status field
to edit. The runner derives them from the evidence files in `steps/` every
time `status` runs, and rewrites the block below. Evidence map:
photo in steps/step4-photo/ → Step 4 · match verdict signed by a checker who
is not the grabber → Step 5 · script + Glam's approval marker → Step 6 ·
package passing lint → Step 8 · build files → Step 9 · Mila's PASS verdict
in steps/step10-qc/ → Step 10 · Step 11 is freeze-locked, always.

<!-- DERIVED-STATUS:BEGIN -->
```
RUN run-2026-11-25-1 — BASK AND LATHER Scalp Stimulator Hair Growth Oil - Lightweight Rosemary & Mint Blend for Thicker, Fuller Hair, Alopecia Support & Hair Regrowth · (model at Step 7) · (mode open) · @glamorousgrammyglowup
Status derived from evidence on disk at 2026-11-25 15:01 — never set by hand.

  Step 1  Start Run                    CLEARED  run created; config recorded from operator input
  Step 2  Scout                        CLEARED  scout findings + story sentence on file (smart story check passed)
  Step 3  Pick                         CLEARED  pick recorded: BASK AND LATHER Scalp Stimulator Hair Growth Oil - Lightweight Rosemary & Mint Blend for Thicker, Fuller Hair, Alopecia Support & Hair Regrowth
  Step 4  Product Photo                CLEARED  listing photo attached: bask-lather-scalp-stimulator-listing-1729385609961706380.png
  Step 5  Photo Match Check            CLEARED  photo MATCH recorded by Photo Match Checker (grabber: TikTok Shop Agent) against the listing's own image
  Step 6  Script                       WAITING  an approval is on file but Mila's key isn't registered yet (farm-rules.json mila_signing.public_key is empty) — Mila's own session makes it with runner.py mila-keygen — waiting on Mila's signed script approval
  Step 7  Styled Image                 WAITING  no model photo on file (steps/step7-styled/) — the Casting / Image Agent submits Glam's uploaded model photo
  Step 8  Package                      WAITING  no package on file (steps/step8-package/package.md)
  Step 9  Build                        WAITING  no build files on file (steps/step9-builds/)
  Step 10 Checks — Mila (QC owner)     WAITING  no QC verdict collected — human gate: Mila's check (QC owner) has not ruled on this build
  Step 11 Caption & Post               FROZEN   posting freeze is ON — the runner has no posting action; Step 11 never clears here

HEADLINE: BLOCKED at Step 6 (Script) — an approval is on file but Mila's key isn't registered yet (farm-rules.json mila_signing.public_key is empty) — Mila's own session makes it with runner.py mila-keygen — waiting on Mila's signed script approval
```
<!-- DERIVED-STATUS:END -->

## GATE LOG (appended by the runner only — never hand-edited)
- [2026-11-25 13:56] Run created by Glam (Start Run). Statuses start empty; they are earned by evidence only.
- [2026-11-25 13:56] CHAIN: Start a Run → TikTok Scout (Step 2) — handed off
- [2026-11-25 14:12] SUBMIT: Step 2 by TikTok Scout — scout.md
- [2026-11-25 14:12] CHAIN: TikTok Scout → TikTok Scout (Step 2) — sent back
- [2026-11-25 14:12] SUBMIT: Step 2 by TikTok Scout — scout.md
- [2026-11-25 14:13] CHAIN: TikTok Scout → TikTok Shop Agent (Step 3) — handed off
- [2026-11-25 14:40] SUBMIT: Step 3 by TikTok Shop Agent — pick.md
- [2026-11-25 14:40] CHAIN: TikTok Shop Agent → TikTok Shop Agent (Step 4) — handed off
- [2026-11-25 14:42] Step 4: listing photo attached (bask-lather-scalp-stimulator-listing-1729385609961706380.png), grabbed by TikTok Shop Agent.
- [2026-11-25 14:42] CHAIN: TikTok Shop Agent → Photo Match checker (Step 5) — handed off
- [2026-11-25 14:44] Step 5: match verdict recorded — MATCH by Photo Match Checker (grabber: TikTok Shop Agent).
- [2026-11-25 14:44] CHAIN: Photo Match Checker → Story Agent (Step 6) — handed off
- [2026-11-25 14:44] Step 5: match verdict recorded — MATCH by Photo Match Checker (grabber: TikTok Shop Agent).
- [2026-11-25 14:44] CHAIN: Photo Match Checker → Story Agent (Step 6) — handed off
- [2026-11-25 14:45] SUBMIT: Step 6 by Story Agent — script.md
- [2026-11-25 14:45] CHAIN: Story Agent → Story Agent (Step 6) — sent back
- [2026-11-25 14:46] SUBMIT: Step 6 by Story Agent — script.md
- [2026-11-25 14:46] CHAIN: Story Agent → Mila (Step 6) — waiting on Mila
- [2026-11-25 14:47] SUBMIT: Step 6 by Story Agent — script.md
- [2026-11-25 14:47] CHAIN: Story Agent → Mila (Step 6) — waiting on Mila
- [2026-11-25 14:48] Step 6: Mila's signed verdict placed — SENDBACK.
- [2026-11-25 14:48] CHAIN: Mila → Story Agent (Step 6) — sent back
- [2026-11-25 14:48] SUBMIT: Step 6 by Story Agent — script.md
- [2026-11-25 14:48] CHAIN: Story Agent → Mila (Step 6) — waiting on Mila
- [2026-11-25 14:49] Step 6: Mila's signed verdict placed — SENDBACK.
- [2026-11-25 14:49] CHAIN: Mila → Story Agent (Step 6) — sent back
- [2026-11-25 14:49] SUBMIT: Step 6 by Story Agent — script.md
- [2026-11-25 14:49] CHAIN: Story Agent → Mila (Step 6) — waiting on Mila
- [2026-11-25 14:50] Step 6: Mila's signed verdict placed — APPROVE.
- [2026-11-25 14:50] CHAIN: Mila → Casting / Image Agent (Step 7) — handed off
- [2026-11-25 17:29] CHAIN: Mila → TikTok Shop Agent (Step 3) — sent back
- [2026-12-03 14:57] CHAIN: no agent hand-in → Mila (Step 6) — waiting on Mila
