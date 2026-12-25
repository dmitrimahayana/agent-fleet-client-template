# Plug-in checklist

Tick these off for each new client. Details: [agent-fleet onboarding](https://github.com/dmitrimahayana/agent-fleet/blob/main/docs/onboarding.md).

## GitHub
- [ ] Fleet GitHub App created under the client's owner (no Workflows permission), installed on this repo, the product repos, and the engine repo while it is private
- [ ] App webhook on: `/v1/intake/githubapp`, secret = relay's `GITHUB_APP_WEBHOOK_SECRET`, event Pull request review
- [ ] This repo created from the template, private
- [ ] `fleet.yaml` filled in: repos with descriptions, `protected` for deploy or infra, reviewers, models
- [ ] Secrets: `FLEET_APP_ID`, `FLEET_APP_PRIVATE_KEY`, `CLAUDE_CODE_OAUTH_TOKEN`, `GLM_API_KEY`, `FLEET_RELAY_SECRET`
- [ ] Variable: `RELAY_URL` (and `FLEET_RUNS_ON` if using a self-hosted runner)
- [ ] `fleet-validate` is green

## Each product repo
- [ ] `CLAUDE.md`, `.fleet/repo.yaml`, `.github/CODEOWNERS` added and filled in
- [ ] Checks in `.fleet/repo.yaml` pass on the default branch today
- [ ] Branch protection: PR required, 1 approval, Code Owner review, CI checks required
- [ ] Auto-merge allowed
- [ ] Deploy workflow runs on push to the default branch (unchanged; agents never deploy)

## Relay VM (not production)
- [ ] DNS for `RELAY_DOMAIN` (and `GLITCHTIP_DOMAIN`)
- [ ] `control-plane/.env` filled in, `FLEET_CONTROL_REPO` = this repo
- [ ] `docker compose up -d`, and `https://<RELAY_DOMAIN>/healthz` lists the intakes

## Intakes (only the ones the client uses)
- [ ] Slack app with request URL `/v1/intake/slack`, events `app_mention` and `message.channels`, scopes `app_mentions:read`, `chat:write`, `channels:history`, and `SLACK_ALLOWED_USERS` set
- [ ] Discord interactions URL `/v1/intake/discord`, `/issue` command, and `DISCORD_ALLOWED_USERS` set
- [ ] Telegram `setWebhook` to `/v1/intake/telegram`
- [ ] Email forwarder to `/v1/intake/email`
- [ ] Jira webhook to `/v1/intake/jira?token=...` with Issue created, Issue updated and Comment created, label `agent`
- [ ] GlitchTip alert webhook, Grafana contact point

## First run
- [ ] A small, real issue from one intake reaches a PR, and the reply lands in the same thread
- [ ] An answer in the thread restarts the analyst (sandbox scenario 9), and "Request changes" restarts the implementer (scenario 10)
