# AGENTS.md - Helios platform repository

## What this repository is
Terraform for everything Helios runs in AWS
(eu-west-1; accounts hel-dev, hel-stage, hel-prod),
plus the GitHub Actions workflows that apply it.
Around 40 ECS services. Changes here reach production.

## Conventions
- Terraform AWS provider pinned ~> 5.0. One resource
  type per file.
- Names: hel-<env>-<service>-<resource>. Tags: Owner,
  CostCenter, Environment, Service, ManagedBy.
- Python tooling: uv for dependencies, ruff for
  linting, pytest with coverage failing under 80%.
- GitHub Actions are pinned by commit SHA and
  authenticate via OIDC. No long-lived cloud keys,
  anywhere, ever.
- Alerts are symptom-based and go to #alerts via SNS.
  Nobody pages on CPU.

## Commands you may run
- terraform init, validate, plan; checkov; tflint:
  anytime.
- terraform apply: never. A human applies after
  reading the plan.
- ./scripts/dev-env.sh up|down: local sandbox, safe
  to break.

## Dangerous areas
- modules/state/: remote state configuration. Don't
  touch it unless the task explicitly says so.
- prod-dns/: customer-facing. Propose changes, never
  apply them.
- *.auto.tfvars files carry environment values. Ask
  before editing.

## When unsure
Say so in the plan. A wrong guess in a plan costs
minutes. A wrong guess in an apply costs a weekend.
