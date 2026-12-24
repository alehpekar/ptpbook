# Internal models: what runs on the box

Endpoint: https://models.internal/v1
(OpenAI-compatible, SSO token)
Owner: platform team, #ai-platform
Logging: prompts and responses kept 90 days;
auditors can read them. Data classes: AI policy.

| Model | Pinned | Data (max) | Use it for |
|---|---|---|---|
| qwen3-coder-30b | 2026-05, Q8 | Class 3 | code/IaC |
| deepseek-r-32b | 2026-03, Q8 | Class 3 | reasoning |
| small-embed | v1.5 | Class 3 | the RAG index |

Rules of the box:
- Versions are pinned. Upgrades are announced in
  #ai-platform a week ahead, like any deploy.
  Behavior shifts between versions: retest your
  prompts, re-run your failure file.
- Batch jobs run overnight. The interactive lane
  stays clear during working hours.
- Missing a model, hitting limits, seeing something
  strange? Ticket to the platform team.
