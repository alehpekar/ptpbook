# Working with agents

### The fenced task brief (chapter 8)

Reach for this when handing work to a terminal agent. The task and the boundary travel together.

```
Task: add a --json flag to scripts/report.sh that
outputs the same data as the text report.

Boundaries: work only in scripts/ and tests/. Do not
touch the CI config. After every change run
shellcheck and the tests in tests/report/, and
iterate until both pass. Show me the diff and the
test output. Do not commit.
```

### The spec interview (chapter 9)

Reach for this at the start of any change too big for one prompt. The model asks; you answer; the spec writes itself.

```
I want to move our cron jobs to EventBridge
Scheduler. Before writing any code or any plan,
interview me about it: constraints, edge cases,
rollout and rollback, cost, and anything I have not
thought about. One question at a time. When we're
done, write the spec to specs/eventbridge.md with
sections: problem, solution, interfaces, out of
scope, tests, open questions.
```

### Success criteria and stop rules (chapter 9)

Reach for this at the bottom of every agent task. Without the first half the agent stops at "looks done"; without the second it orbits forever.

```
Done means: terraform plan shows only the intended
change, and every test in tests/ passes.

If the same step fails three times, stop and report
what you tried. If information is missing, ask for
the smallest piece that unblocks you. "This cannot
be done with what I have" is an acceptable answer.
```
