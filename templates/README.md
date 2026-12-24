# Templates

The five templates from appendix B, as ready files. The first three are
written for Helios, the fictional company used through the book, so the
names are concrete. Adapt, don't adopt: change the names, delete what isn't
true for you, and keep each one short enough that people actually read
it. All five belong in version control, next to the code they govern.

| File | What it is | Where the book explains it |
|---|---|---|
| [AGENTS.md](AGENTS.md) | Project instruction file for a DevOps repository | Chapter 9, appendix B.1 |
| [skills/deploy-check/SKILL.md](skills/deploy-check/SKILL.md) | A skill: one procedure, loaded on demand | Chapter 9, appendix B.2 |
| [hooks/plan-gate.sh](hooks/plan-gate.sh) + [hooks/settings.json](hooks/settings.json) | Hook that blocks `terraform apply` and `destroy` without a reviewed plan | Chapter 9, appendix B.3 |
| [ai-policy.md](ai-policy.md) | The one-page AI usage policy | Chapter 10, appendix B.4 |
| [model-card.md](model-card.md) | Internal model card for a shared inference box | Appendix A, appendix B.5 |

Notes on the hook: the `settings.json` wiring is Claude Code's hook
format (it goes to `.claude/settings.json` at the root of your
repository, the script to `.claude/hooks/plan-gate.sh`). Start the agent
in that directory, or the hook doesn't load. The script needs `jq` and
reads the command from `.tool_input.command` in the JSON on stdin. Other
agents have equivalents, some with other field names: adapt the `jq`
line, then test the hook once before you trust it. Put `tfplan` and
`.plan-reviewed` in `.gitignore`: a plan file can hold secrets in plain
text.
