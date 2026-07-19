# Security and compliance

### Triage logs for credential misuse (chapter 14)

Reach for this when you want a second pair of eyes on access patterns across sources. Force it to make "nothing suspicious" an acceptable answer.

```
Below are three log extracts from the same 20-minute
window (UTC timestamps): SSH auth log from the
bastion, VPN concentrator log, and AWS CloudTrail for
the production account. Scrubbed per our policy:
usernames are USER_1..N, source IPs are EXT_A/EXT_B
for external, 10.x for internal.

Question: do these logs together suggest credential
misuse? Look specifically at ordering: any external
access pattern that precedes internal actions which
don't normally follow it. List anything suspicious as:
timeline, quoted lines, how confident you are, and
what additional log source would confirm or kill it.
If nothing here is suspicious, say so plainly.

[logs follow]
```

### Draft controls in count-only mode (chapter 14)

Reach for this when generating any rule that can block real traffic. Watch first, enforce second.

```
Context: AWS WAFv2, JSON rule format, web ACL for a
public API behind CloudFront. We already block by rate
(2000 req / 5 min per IP).

Task: draft rules to block requests with path
traversal patterns (encoded and double-encoded
variants) and requests whose User-Agent matches common
scanners (sqlmap, nikto, masscan). Count-only mode
first, blocking off, so we can watch false positives
for a week.

Output: the JSON rules only, one per concern, named
waf-traversal and waf-scanners.
```

### Review an IAM policy against least privilege (chapter 14)

Reach for this on any role you inherited. Ask for the worst realistic abuse of each statement, not a yes/no on "secure."

```
Here is an IAM policy attached to our CI deploy role.
Review it line by line against least privilege. For
every statement: what can this actually do, what's the
worst realistic abuse, and what would you narrow. Pay
attention to wildcards in actions and resources, and
to iam:* anything.

[policy follows]
```

### Triage a vulnerability scan by environment (chapter 14)

Reach for this when the scanner hands you hundreds of context-free rows. Supply the environment facts the scanner doesn't have, and rank by real blast radius.

```
Below: this week's vulnerability scan export (CSV) and
a description of our environment. Environment facts
that matter: hosts tagged "dmz" face the internet;
hosts tagged "internal" are VPN-only; the payments-*
services handle cardholder data (PCI scope);
everything in the batch-* group runs isolated, no
inbound, egress to S3 only.

Task: rank the findings by real exploitability and
blast radius in THIS environment, not by CVSS alone.
For each of your top items: why it ranks high here,
which environment fact drove the ranking, and the
remediation order you'd suggest. Flag anything where a
compensating control we already have (VPN-only, no
inbound) actually reduces the urgency, and say which
findings you'd accept the risk on this quarter.

[CSV follows]
```

### Threat-model from the attacker's seat (chapter 14)

Reach for this on a new design before it ships. Two starting positions, ranked paths, and the cheapest changes that close the most of them.

```
Here's the design for our new events-processor service
(description below). Walk it as an attacker would: for
each component and each trust boundary, what would you
try first? Assume the attacker starts with (a) a
foothold on one internal host, and separately (b) only
external access. Rank the paths by effort-to-impact.
Then list the three cheapest changes that would remove
the most paths.
```
