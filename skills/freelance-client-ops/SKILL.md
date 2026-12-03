---
name: freelance-client-ops
description: >-
  Operations playbook for solo freelancers and boutique agencies. Converts raw
  client notes into structured project scopes, milestone schedules, itemized
  quotes, onboarding checklists, and pre-delivery QA audits.
---

# Freelance & Agency Client Operations

Use this playbook to turn messy client messages, voice notes, or discovery call transcripts into clean, scope-protected project documentation and smooth deliveries.

## 1. Raw Notes -> Structured Scope of Work (SOW)

Extract and organize raw client notes into:
1. **Project Objective**: 1–2 sentences defining what success looks like.
2. **In-Scope Deliverables**: Numbered list with exact formats, counts, and dimensions (e.g., *"4 Instagram Carousels (1080x1350 JPG) + 2 Reels (1080x1920 MP4)"*).
3. **Explicit Exclusions (Out of Scope)**: What is *not* included (e.g., raw source files, ad spend management, >2 revision rounds).
4. **Client Dependencies**: Assets, logins, or approvals required from the client before work starts.

## 2. Milestone Schedule & Itemized Quote Template

```markdown
### Project Proposal & Quote
**Client**: <Client Name>  |  **Date**: <YYYY-MM-DD>  |  **Valid Until**: <Date>

| Item / Deliverable | Description | Qty / Hours | Rate | Subtotal |
| :--- | :--- | :--- | :--- | :--- |
| <Deliverable 1> | <Specific scope> | <Qty> | $<Rate> | $<Total> |
| <Deliverable 2> | <Specific scope> | <Qty> | $<Rate> | $<Total> |
| **Total** | | | | **$<Grand Total>** |

### Milestone Schedule & Payment Terms
- **Milestone 1 (Deposit — 50%)**: Kickoff, asset intake, and creative direction approval.
- **Milestone 2 (Draft Delivery — 25%)**: First complete reviewable version; up to 2 consolidated revision rounds.
- **Milestone 3 (Final Handoff — 25%)**: Final approved exports delivered upon receipt of balance.
```

## 3. Client Onboarding Checklist

Send immediately after deposit is received:
- [ ] Signed SOW / agreement & deposit invoice settled.
- [ ] Shared folder (Drive/Dropbox) created with clear naming (`01_Raw_Assets`, `02_Drafts`, `03_Final_Exports`).
- [ ] Brand assets collected (logos, fonts, color hex codes, reference examples).
- [ ] Communication channel & response SLA confirmed (e.g., async updates every 48h).
- [ ] Target kickoff and first-draft dates locked on calendar.

## 4. Pre-Delivery QA Audit

Run before sending any final files to the client:
- [ ] **Specs match SOW**: Exact resolution, aspect ratio, file format, and naming convention.
- [ ] **Zero placeholder text**: No "Lorem ipsum", "TODO", or missing glyph boxes.
- [ ] **Brand consistency**: Correct logo version, colors, and spelling of client/product names.
- [ ] **Playback / Render check**: Open every exported image/video to confirm clean framing, audio sync, and crisp text.
- [ ] **Handoff note**: Include a concise summary of files, how to use them, and a polite prompt for testimonial/referral if appropriate.
