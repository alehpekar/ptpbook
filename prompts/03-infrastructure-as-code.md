# Infrastructure as Code

### Generate a module to your conventions (chapter 11)

Reach for this when you start a new service that looks like ones you already run. Front-load the conventions, spell out the requirements, forbid the shortcuts.

```
Context: We are Helios, a mid-size SaaS on AWS. Our
IaC conventions:
- All resources tagged with: Owner, CostCenter,
  Environment, Service, ManagedBy=terraform.
- Names follow the pattern:
  hel-<env>-<service>-<resource>.
- IAM policies are scoped narrowly: actions and
  resources are explicit, no wildcards, no managed
  policies attached to roles.
- ECS services use Fargate, awsvpc network mode, our
  shared cluster `hel-prod-shared`.
- All log groups use 30-day retention.
- All S3 buckets have versioning enabled, public
  access blocked, and SSE-KMS with the team's CMK
  alias `hel-data-kms`.
- We use the Terraform AWS provider version 5.x,
  modular structure, one resource type per file.

Task: Write a Terraform module for a new
background-job service called events-processor.

Requirements:
- ECS Fargate task definition. CPU: 512. Memory: 1024.
- IAM role and policy: read from SQS queue
  hel-prod-events-processor-input, write to S3 bucket
  hel-prod-events-processor-output (one prefix:
  outputs/), publish failures to SQS dead-letter queue
  hel-prod-events-processor-dlq, put metrics in custom
  namespace Helios/EventsProcessor.
- SQS queues: input (visibility timeout 90s, max
  receives 3 before going to DLQ), DLQ (retention 14
  days).
- S3 bucket for outputs as described above. Lifecycle:
  STANDARD_IA at 30 days, delete all versions at 365.
- CloudWatch alarms:
  - DLQ message count > 0 for 5 min => alarm to our
    existing SNS topic hel-prod-alerts.
  - ECS task failures (EventBridge rule) => same SNS
    topic.

Constraints:
- No wildcards in IAM unless AWS allows nothing else.
  Spell out actions and resource ARNs.
- No comments in the code unless they explain a
  non-obvious decision.
- One file per resource type, in a directory called
  events-processor/.
- Output the file structure first, then each file in a
  labeled code block.
```

### Drift review from a plan (chapter 11)

Reach for this on the weekly drift check. The model categorizes the noise; you judge the dangerous rows.

```
Below is terraform plan output for a module nobody
has changed, so every diff is drift. Categorize each
change: likely an AWS-side update, likely a manual
human change, or dangerous (anything touching
security groups, IAM, public access, encryption).
For the dangerous ones, quote the diff lines and say
what to check before we touch anything.

[plan output follows]
```

### Native tests for a module (chapter 11)

Reach for this when a shared module needs its tests/ directory. Describe the cases in plain language, let the model write the HCL.

```
Below is our Terraform module for an S3 bucket with
lifecycle rules, plus our test conventions. Write
native terraform test files for it: one happy-path
case asserting versioning, encryption, and the
lifecycle transition, and two negative cases (public
access left open, missing DataClassification tag)
that must fail. One file per case in tests/, named
test_<case>.tftest.hcl.

[module and conventions follow]
```
