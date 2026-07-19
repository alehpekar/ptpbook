# Observability and incidents

### Write an alert rule (chapter 13)

Reach for this in the calm before the incident. Give the metric shape and your alerting convention, ask for the rule only.

```
Context: Prometheus + Grafana. Our services expose
http_request_duration_seconds as a histogram, labeled
with service, route, and status_code. Our alerting
convention: alerts fire on user-visible symptoms,
route to the team channel first, page only if
sustained.

Task: Write a Prometheus alerting rule for the
payments-api service: alert when p99 latency over 5
minutes is above 800ms, sustained for 10 minutes.
Severity label "warning". Include a one-line
annotation a half-asleep engineer will understand.

Output: the alerting rule YAML only.
```

### Triage logs into ranked hypotheses (chapter 13)

Reach for this mid-incident. State what you've already ruled out, demand evidence and a next check for each guess, and let "I don't know" be a valid answer.

```
Below are logs from three services (api-gateway,
payments-api, postgres) covering 13:40 to 14:10 UTC.
Symptoms: 5xx rate on payments-api rose from ~0 to 12%
around 13:55. Already ruled out: no deploys today, no
infra changes in Terraform since Monday, database CPU
and connections look normal.

Task: list the three most likely explanations, ranked.
For each: the supporting evidence as quoted log lines
with timestamps, and what I should check next to
confirm or kill it. If the logs don't support a
confident answer, say so.

[logs follow]
```

### Reconstruct the incident timeline (chapter 13)

Reach for this after the incident, when somebody has to turn a chaotic channel into a record. A source for every row, no interpretation.

```
Below: the #inc-4312 Slack export, the alert history,
and the deploy log for today 09:00-11:30 UTC. Build
the incident timeline as a table: time (UTC), event,
source (quote the Slack message, alert, or deploy
entry it comes from). Include what was tried and what
changed the symptoms. No interpretation, no root
cause, just the record. Flag any gaps where the
sources disagree on timing.
```

### Attack your own post-mortem (chapter 13)

Reach for this after you write the draft and before the review meeting. The model finds the soft spots before your colleagues do.

```
Here is our post-mortem draft for Tuesday's payment
outage. Act as a careful reviewer. List the questions
you would ask in the review meeting: what is asserted
without evidence, what alternative explanation fits
the same timeline, which action item is too vague to
ever be checked as done. Quote the sentence you are
questioning each time. Do not rewrite the draft.
```
