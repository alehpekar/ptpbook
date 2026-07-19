# Documentation and diagrams

### Generate a runbook from an incident (chapter 15)

Reach for this right after a postmortem, while the commands are still in your shell history. Turn the timeline into the runbook the next on-call needs.

```
Below: the timeline of Tuesday's incident (from our
scribe flow), the commands we ran with their output,
and the current half-page runbook for this service.

Task: draft an updated runbook section "Database
failover when the replica lags". Structure: symptoms
(what on-call actually sees), checks in order with
exact commands, decision points, rollback, who to page
when this doesn't work. Write for an engineer at 3
a.m. who has never touched this service. Keep it under
a page. Where the timeline shows we wasted twenty
minutes, add a warning at that step.
```

### Detect doc drift after a change (chapter 15)

Reach for this in CI on every merge. The model finds the stale sentences, a human approves the patch.

```
Here is a diff that just merged, plus the README and
the deploy runbook for the same service. List every
statement in these documents that this diff makes
false or incomplete. For each: quote the stale
sentence, say what changed, and propose replacement
wording. If nothing is stale, answer exactly "no
drift".
```

### Turn config into a diagram (chapter 15)

Reach for this when you need an architecture picture that won't rot. Generate it from the source of truth, commit the text.

```
Read this docker-compose.yml. Generate a Mermaid
flowchart of the services and their dependencies: an
arrow from each service to what it depends_on, labeled
with the port where one is published. Output only the
Mermaid code.
```
