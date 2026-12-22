# Quick by Quorfee — Seed-to-Bloom Bootstrapper

**Quick by Quorfee** hydrates an entire application or game lifecycle from Markdown ledgers and numbered one-document-per-item tickets—without shipping a single line of application code.

## Ownership, Licence & Disclaimer
- **Product:** Quick by Quorfee
- **Concept Ownership:** Original concept by Quorfee (use free, fork free; see `LICENSE.txt` for full terms and warranty disclaimer).

## Hydration Contract (Read Order)
1. `README.md` & `bootstrap.manifest.yaml`
2. `00-seed/ethos.md`, `00-seed/app-profile.md`, `00-seed/coding-preferences.md`
3. `01-identity/branding.md`, `01-identity/glossary.md`, `01-identity/tokens/design-tokens.json`
4. `02-governance/roles-raci.md`, `02-governance/challenge-protocol.md`, `02-governance/test-strategy.md`
5. `03-product/requirements.md`, `03-product/features.md`, `03-product/vision-and-ideas.md`
6. `04-execution/tickets/` & `04-execution/templates/`
7. `05-hydration/interrogation-prompts.md` (plus `game-mode/` or `app-mode/` overlay) and `05-hydration/bloom-checklist.md`
8. `06-distribution/` (stays `DORMANT` until release mode is enabled)

**Hard Stop:** Do not generate implementation code while active `[UNRESOLVED]` blockers exist in `00-seed` through `05-hydration`.

## One-Document-Per-Item Ticket System
All concrete changes, decisions, tasks, and regressions live as individual numbered files under `04-execution/tickets/`:
- Change Requests: `04-execution/tickets/cr/CR-0001-<slug>.md`
- Architecture Decision Records: `04-execution/tickets/adr/ADR-0001-<slug>.md`
- Tasks: `04-execution/tickets/task/TASK-0001-<slug>.md`
- Regressions: `04-execution/tickets/reg/REG-0001-<slug>.md`

Templates live in `04-execution/templates/`.

## Portable Scripts (SCM/CI Agnostic)
- `./scripts/lint-seed.sh .` — Validates structure, frontmatter, and `[UNRESOLVED]` gates (`--strict`, `--release`).
- `./scripts/render-status.sh .` — Generates read-only `views/status.md` with Mermaid diagrams.
