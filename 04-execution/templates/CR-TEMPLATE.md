---
ticket_id: CR-XXXX
type: change-request
status: PROPOSED # PROPOSED | APPROVED | APPLIED | ROLLED_BACK
blast_radius: Core # Core | Shell | Storage/Save | Branding | Build/CI
linked_adr: ADR-XXXX
linked_task: TASK-XXXX
owner: Office-Manager
created: YYYY-MM-DD
---

# CR-XXXX: <Short Imperative Title>

## Summary
<1-2 sentences describing what changes.>

## Invariants That Must NOT Change
- <Explicitly name preserved behavior.>

## Verification & Regression
- Tests: `<command / test ID>`
- Follow-up Ticket: `REG-XXXX` (if bugfix)

## Rollback Plan
<Exact steps to revert safely.>
