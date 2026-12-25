# Files for each product repo

Copy these into every repo listed in `fleet.yaml`, or run `scripts/bootstrap.sh <path-to-local-clone> <your-github-login>`.

| File | Edit it to |
| --- | --- |
| `CLAUDE.md` | Describe the repo, its commands and the patterns to copy or avoid |
| `.fleet/repo.yaml` | List the exact check commands, and preview commands if any |
| `.github/CODEOWNERS` | Name the human verifier |

Then in the repo settings:

1. Branch protection (or a ruleset) on the default branch: require a pull request, 1 approval, review from Code Owners, the CI checks, and dismiss stale approvals.
2. General → Pull Requests: allow auto-merge, allow squash merging.
3. Install the fleet GitHub App on the repo.

No fleet secrets or workflows go into product repos.
