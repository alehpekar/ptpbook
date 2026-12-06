# Prompt to Production: companion repository

Materials from the book **"Prompt to Production: A Practitioner's Guide
to DevOps and SRE in the AI Era"** by Aleh Pekar, so you don't have to
type anything out of a paper book.

## What's here

**[prompts/](prompts/)** is the full prompt library from the back
matter: 36 prompts, grouped by topic, each labeled with when to reach
for it and which chapter explains it.

- [Prompting patterns](prompts/01-prompting-patterns.md)
- [Working with agents](prompts/02-working-with-agents.md)
- [Infrastructure as Code](prompts/03-infrastructure-as-code.md)
- [CI/CD and scripting](prompts/04-ci-cd-and-scripting.md)
- [Observability and incidents](prompts/05-observability-and-incidents.md)
- [Security and compliance](prompts/06-security-and-compliance.md)
- [Documentation and diagrams](prompts/07-documentation-and-diagrams.md)
- [Working safely](prompts/08-working-safely.md)

**[templates/](templates/)** holds the five templates from appendix B
as ready files: an AGENTS.md for a DevOps repository, a skill, the
plan-gate hook, the one-page AI policy, and the internal model card.

## How to use it

The prompts are starting points, not magic strings. Copy them, swap in
your names and conventions, and keep the ones that prove useful. The
templates are meant to be stolen (the appendix is literally called
"Templates You Can Steal"): fill them in for your environment and put
them in version control next to the code they govern.

The book explains the reasoning behind every file here. The materials
travel fine without it, but they were written to be read with it.

## The back cover

Saw the terminal on the back cover? The command is real. Clone the
repository and run it:

```
./publi.sh --isbn
```

## About the book

Written by a DevOps practitioner with sixteen years across sysadmin
work, networks, security, and infrastructure teams. It covers how LLMs
actually behave, how to prompt them, and how to put them to work on
IaC, CI/CD, observability, incidents, security, and documentation
without losing the engineering discipline that keeps production up.

Available on Amazon:

- [Paperback](https://www.amazon.com/dp/B0HBSVLSCS)
- [Hardcover](https://www.amazon.com/dp/B0HBSNMQD2)
- [Kindle](https://www.amazon.com/dp/B0HBCH7RSV)

Find the author on LinkedIn: [linkedin.com/in/alehpekar](https://www.linkedin.com/in/alehpekar)

## Use and copyright

Use the prompts and templates freely in your own work and your own
repositories; that's what they're for. The book text itself is
copyrighted, and this repository is not a substitute for it.
