# AI tools at [COMPANY]: the one page

Approved tools (these, not personal accounts):
- [chat + agent vendor, team plan]: company
  workspace. Chat, IDE, terminal.
- [internal model box]: https://models.internal.
  Everything, incl. Class 3.
- [cloud API, enterprise terms]: company API keys.
  Pipelines, after review.

Data classes:
- Class 1, public: docs, public code, general
  questions. Any approved tool.
- Class 2, internal: our code, our configs, logs
  after scrubbing. Approved cloud tools with
  enterprise terms, or the internal box.
- Class 3, sensitive: customer data, secrets,
  incident payloads, anything regulated. Internal
  box only. No exceptions at 3 a.m.

Always, whatever the class:
- No credentials in prompts. Scrub before pasting:
  REDACTED, HOST_A, 10.0.0.X.
- Agents get read-only credentials by default.
  Writes need approval mode.
- Generated code gets reviewed like human code.
  Same bar.

Want a new tool? Ask [OWNER] in [#CHANNEL]. Usually
takes a day, usually yes.

Owner: [OWNER]. Last reviewed: [DATE]. Lives in:
[REPO].
