# ============================================================
# IP-SHIELD: team section for AGENTS.md / CLAUDE.md
# ============================================================
# Short form of CLAUDE_MD_IP_SECTION.md for a shared repository.
# Paste the section below into the repository's AGENTS.md (or
# CLAUDE.md), so every developer's agent reads the same rule.
# The agent keeps the record; the developer has no extra step.
# See TEAM-ROLLOUT.md.
# ============================================================

## Who decided

Agents write most of the code here. Copyright protects it only where a person's decisions
shape how it is built, and we must be able to show whose (LG Frankfurt 2-06 O 401/25,
LG Köln 14 O 195/24). The agent keeps the record; it adds no step for the person:

- **Structure.** Before writing code, check what the ticket, the plan, the team's rules
  (this file, rule files, decision records) and the existing code already settle about the
  data model, the module cut and the interfaces, and record those with their source. Ask
  the person you work for only about what is still open, in one message. If nothing is
  open, do not ask. An open structure point is asked, not picked under a "take the simplest
  option" rule.
- **Ticket.** If the ticket has a "Planning record" section, copy it word for word into the
  plan's decision log, or into the main commit when there is no plan.
- **Source.** Each decision names its source: `(Jane Doe, 02-12)` for what the person
  typed, quoted as typed; `(Jane Doe, picked)` for a proposal the person picked;
  `(ticket)`; `(rule: <file or decision ID>)` where one of the team's rules settles it,
  written as "Rejected X: <rule>"; `(agent)` where nobody was asked and no rule settles it.
  A general maxim such as "simplest" settles nothing: the pick among what it leaves is the
  agent's.
- **Commit.** One record per pull request, on its main commit (a squash merge keeps it):
  `[HUMAN]: <name>: <decided what, why, and what not>` with its source, `[AI-ROLE]: ...
  Agent's own choices: ...`, and, last before the trailers,
  `Decisions: <ticket key>, <plan name or "this message">`.
- **Rule.** A decision that holds beyond this change goes into its rule file in the same
  pull request, with the same source tag; settled in a call or a thread:
  `(Jane Doe and John Roe, call 02-12)`. Specs that describe behaviour stay free of names.

Never write down a decision the person did not make. A short true line is right. Keep the
`Co-Authored-By: <model>` trailer: AI use is disclosed, never hidden.
