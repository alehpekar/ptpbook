# CI/CD and scripting

### Generate a pipeline (chapter 12)

Reach for this when a new service needs the same pipeline shape as the rest. Give it the stack, the conventions, and the reusable pieces it must call rather than reinvent. Paste the reusable workflow file too, or the model makes up its inputs.

```
Context: Helios. AWS deployment via Terraform.
Application code in Python, dependencies managed with
uv. Tests with pytest. Container builds via Docker. We
deploy to ECS Fargate using terraform apply against
our prod and staging workspaces. Our CI runs on GitHub
Actions, using the matrix of Python versions we
support (3.11, 3.12, 3.13).

Conventions:
- All workflows use the .github/workflows/ directory
  and the naming convention <service>.yml, one file
  per service (payments-api.yml, api-gateway.yml).
- We pin GitHub Actions by SHA, not by tag.
- We use OIDC for AWS auth, no long-lived credentials.
- The deploy step always runs against staging first,
  requires a manual approval for prod.
- Notifications go to our #deploys Slack channel via
  the existing 'helios-bot' webhook.

Task: Write a GitHub Actions workflow for a new
service called events-processor. It should:
- Lint with ruff.
- Run pytest with coverage, fail under 80%.
- Build a container image and push to ECR repository
  hel-prod-events-processor-images.
- Tag the image with the commit SHA and 'latest' on
  main.
- Trigger a Terraform apply against the
  events-processor module in the staging workspace on
  push to main. Wait for manual approval before prod
  apply.

Constraints:
- Pin every action by SHA.
- Use the existing reusable workflow
  .github/workflows/reusable-terraform-apply.yml for
  the deploy steps, not new code.
- No secrets in plain text. Use OIDC for AWS, repo
  secrets for the Slack webhook.
- Single workflow file. No multiple files.
```

### Translate a script between languages (chapter 12)

Reach for this when a Bash script outgrows itself. Name the target idioms, and pin the contract: same flags, same exit codes, because other things depend on them.

```
Translate this Bash script to Python 3.12. Use
argparse for the CLI, pathlib for paths,
subprocess.run with check=True for external commands,
and logging for errors. Keep the same flags, stdout,
and exit codes: other scripts call this one and
depend on them. Fail fast; no bare except.

[script follows]
```

### Diagnose a failed pipeline (chapter 12)

Reach for this when a run goes red and the log is long. Ask for the cause and the next move, with line citations so you can check it.

```
Here is the failed CI log from our staging deploy.
Read it. Tell me what likely failed, why, and what to
look at next. Quote the log lines behind each claim.
```

### Write a helper script with the rails on (chapter 12)

Reach for this for one-off tooling that touches state. Standard library only, no silent exception handling, and dry-run as the default.

```
Write a Python 3.12 script that finds Kubernetes
secrets older than 90 days across all namespaces and
prints name, namespace, and age, oldest first. kubectl
is available and authenticated; shell out with
subprocess.run(check=True). Standard library only. Do
not catch exceptions silently. Add a --rotate flag
that annotates the secret for rotation, and make
dry-run the default: without --no-dry-run, print what
would change instead of changing it.
```

### Generate a config against a checklist (chapter 12)

Reach for this when the config type has known best practices. The model respects the requirements you name, so name all of them.

```
Write a Dockerfile for a Python 3.12 FastAPI service.
Multi-stage: install dependencies with uv in the build
stage, copy only the virtualenv and the app code into
python:3.12-slim. Run as a non-root user. apt-get with
--no-install-recommends, clean the lists. EXPOSE 8000
explicitly. Pin every image tag; no latest. Add a
HEALTHCHECK against /healthz.
```

### Direct log triage (chapter 12)

Reach for this for a one-off look at a raw log. Bound the window, ask specific questions, demand cited lines, and allow "not enough data" as an answer.

```
Below is our Nginx access log for 14:00-14:30 UTC.
Users reported timeouts starting somewhere in this
window. Find when the problem started, which upstreams
and paths are affected, and whether the pattern points
at one backend or all of them. Cite specific log lines
for each claim. If the log doesn't contain enough to
decide, say exactly what's missing.

[log follows]
```
