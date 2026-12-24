# Prompting patterns

### The training-data distance test (chapter 2)

Reach for this pair to feel where a model stops knowing and starts guessing. The first prompt sits on a million Stack Overflow answers and comes back solid.

```
Write a Bash one-liner that finds all files larger
than 100 MB under /var/log and prints their size and
path, sorted from largest to smallest.
```

Then step off the well-trodden path. The command looks just as finished, but now it rests on guesses, so read what the model says it assumed:

```
Now do the same thing, but the file system is some
custom in-memory FS we built internally, and `du`
doesn't work on it, only our own `myfs-du` tool which
takes the path as `--path=`.
```

### Zero-shot, just ask (chapter 6)

Reach for this when the task is routine and well understood. No ceremony, no examples.

```
Write a Bash function that takes a directory path and
prints the size of each subdirectory in human-readable
form, sorted from largest to smallest.
```

### Few-shot by example (chapter 6)

Reach for this when you want output in your team's house style. Show two examples, then ask.

```
Examples of our commit messages:

- "iac/eks: tighten worker SG egress to ECR + S3 only"
- "monitoring: add p99 alert on payments-api with 5m
  hold-down"

Now write a commit message in this style for the
following diff: [diff here]
```

### Step-back for design questions (chapter 6)

Reach for this when the answer depends on trade-offs. Get the principles first, then the specific call.

```
Before answering, list the general principles that
should guide whether to put a piece of application
state in a cache (like Redis) versus a primary store
(like Postgres). Then apply those principles to my
specific case below.

My specific case: [description]
```

### Specific beats vague (chapter 5)

Reach for this when a first try came back generic. Name the context, the task, the constraints, and the output shape, and the answer narrows to something usable.

```
I have a Terraform module for an AWS Lambda function.
The Lambda has IAM permissions that look too broad to
me, and I want to tighten them to the minimum needed
for the function to do its job, which is reading from
one specific S3 bucket and writing to one specific
DynamoDB table. Show me the IAM policy I should use,
and explain which permissions you removed and why. Use
Terraform syntax. Code: the policy resource only, no
surrounding wrapper.

[module follows]
```

### Structured output for pipelines (chapter 5)

Reach for this when a script will parse the answer. Name the schema, forbid the preamble.

```
Classify each log line below by severity and
component.

Output: a JSON array, one object per line, with keys
"line" (integer, 1-based), "severity" (one of "info",
"warning", "error", "critical"), "component" (string,
lowercase), and "reason" (one short sentence).
Output the JSON only. No preamble, no code fences.

[log lines follow]
```

### The correction that sticks (chapter 5)

Reach for this when the first answer is close but wrong in specific ways. Name each problem with its reason, and fence off what was already right.

```
That's close, but two problems. The policy grants
s3:* on the bucket and I asked for read-only:
replace it with GetObject and ListBucket on the
exact ARNs. And drop the comments, our convention
is code without comments. Keep everything else
exactly as it is.
```

### Visible reasoning (chapter 6)

Reach for this on a local model, when you want to check its steps as well as its answer.

```
Before producing the final answer, show me your
reasoning as a numbered list of steps. Then give the
final answer.
```

### The debug brief (chapter 6)

Reach for this when something fails and you want hypotheses you haven't already eliminated. Environment, command, tried, expected, actual.

```
Debug this. The script and the error are below.

Environment: Ubuntu 24.04, Bash 5.2, awscli 2.17.
Command run: ./rotate_logs.sh --dry-run
Already tried: bash -x (trace attached), file
permissions (all correct), running as root (same
error).

Expected: a list of the logs the script would rotate.
Actual: exit code 1 with the error below, no output.

[script, trace, and error follow]
```

### Dashboard triage from a screenshot (chapter 6)

Reach for this with an image attached. State what you see and when; ask for ranked causes with evidence.

```
Attached is a screenshot of our API dashboard in
Grafana, taken at 14:20 UTC. The p99 latency jumped
at 14:05 while the request rate stayed flat. What
are the most likely causes, in order? For each one,
name the panel that supports it and the next thing
you would check.
```

### Grounded answers with citations (chapter 7)

Reach for this whenever you paste private material. The escape hatch and the quote demand keep the model from blending your docs with the internet's average.

```
Answer only from the runbook excerpts below. If the
answer is not in them, say "not in the runbooks";
do not answer from general knowledge. Quote the
exact lines you used, with the file name for each
quote.

Question: how do we rotate the production database
password?

[runbook excerpts follow]
```
