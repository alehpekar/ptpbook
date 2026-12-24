---
name: deploy-check
description: Verify a Helios production deploy went
  out clean. Use after any prod deploy, or when
  someone asks whether a deploy is healthy.
---

# Deploy check, the Helios way

Run the steps in order. Stop at the first FAIL.

1. Rollout: `aws ecs wait services-stable
   --cluster hel-prod-shared --services <service>`.
   A timeout or an old task definition is FAIL.
2. Errors: query Prometheus for the service 5xx
   rate, 15 minutes after vs the 30 minutes before
   the deploy. A rise above 20% is FAIL.
3. Latency: the same comparison for p95. A rise
   above 25% is FAIL.
4. Canary dashboard (Grafana folder "Canary",
   service view): any red panel is FAIL.

On FAIL: do not roll back on your own. Post the
failing step and its numbers to #deploys, tag the
deploy author, and stop.

Report one line per step: PASS, FAIL or NOT CHECKED,
with the number or reason. NOT CHECKED is not clean.
