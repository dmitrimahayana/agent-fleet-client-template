# CLAUDE.md

Read by every fleet agent before it touches this repo. Keep it short and true. When an agent repeats a mistake, prefer a lint rule or a type over a new line here.

## What this repo is
<!-- One paragraph: what it does, who uses it, how it is deployed. -->

## Commands
<!-- Exact commands. The same ones go in .fleet/repo.yaml. -->
- Install: `npm ci`
- Test: `npm test`
- Lint: `npm run lint`
- Types: `npm run typecheck`
- Run locally: `npm run dev`

## Layout
<!-- Where things live, e.g. src/routes, src/services, migrations/ -->

## Patterns to copy
<!-- Point at the best existing example of each, e.g. "New endpoint: copy src/routes/orders.ts" -->

## Patterns to avoid
<!-- Known bad code that agents should not imitate, and what to do instead. -->

## Never
- Change `.github/workflows/`, deploy config or secrets.
- Add a dependency without saying why in the PR.
