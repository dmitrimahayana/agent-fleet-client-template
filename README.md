# Fleet control repo

This repo runs an agent fleet for one client. Make one per client from this template ("Use this template", keep it private).

Issues come in from chat, Jira or monitoring through the relay. Agents triage, analyse, implement, verify and review them in this repo's Actions, and open pull requests in the client's product repos. You do the final check: approve the PR and it merges and deploys.

The engine lives in [agent-fleet](https://github.com/dmitrimahayana/agent-fleet). Its [onboarding guide](https://github.com/dmitrimahayana/agent-fleet/blob/main/docs/onboarding.md) has every step in detail.

## Set up

Work through [docs/checklist.md](docs/checklist.md). In short:

1. Edit `fleet.yaml`.
2. Add the secrets `FLEET_APP_ID`, `FLEET_APP_PRIVATE_KEY`, `CLAUDE_CODE_OAUTH_TOKEN`, `GLM_API_KEY`, `FLEET_RELAY_SECRET` and the variable `RELAY_URL`.
3. Run the `fleet-validate` workflow until it is green.
4. Add the files in `product-repo/` to each product repo (`scripts/bootstrap.sh`) and turn on branch protection.
5. Point the relay's `FLEET_CONTROL_REPO` at this repo.

## Workflows

| Workflow | Runs when | Does |
| --- | --- | --- |
| `fleet-intake` | The relay sends a new issue | Triage |
| `fleet-role` | The previous role finishes, or you run it by hand | The next role |
| `fleet-gardener` | Mondays 01:00 UTC | One cleanup PR per repo with `gardener: true` |
| `fleet-resume` | Every 30 minutes | Restarts parked runs (open `fleet-paused` issues): no free slot, or a usage limit |
| `fleet-validate` | `fleet.yaml` changes, or by hand | Checks config, secrets and repo access |

Optional variable `FLEET_RUNS_ON=self-hosted` runs agents on your own runner, which the verifier needs for Docker preview stacks.

## Upgrading the engine

The workflows call `dmitrimahayana/agent-fleet/...@main`. For real clients pin a tag: change `@main`, `fleet_ref: main` and `ref: main` to the same tag, e.g. `v0.1.0`, in all five workflows.

Keep the `run-name: fleet:<role> ...` lines: the engine counts running agents per login by them.
