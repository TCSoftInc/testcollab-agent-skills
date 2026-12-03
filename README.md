# TestCollab agent skills

Skills that let an AI coding agent do test work with TestCollab.

TestCollab is a test management tool. A team keeps its test cases there, runs them, and reports the results. With these skills, an agent runs the team's test cases in the app and reports each result with evidence. People still write the test cases, review the failures, and decide the release.

## What you need

- A TestCollab account. Start at https://testcollab.com/for-ai-agents
- The TestCollab MCP server, version 1.6.0 or later, connected to your agent: https://testcollab.com/integrations/mcp-server
- A browser tool for the agent, for example the Playwright MCP server. TestCollab does not run a browser.

## Skills

| Skill | What the agent does |
|---|---|
| `testcollab-qa` | Runs a test plan that exists. Or tests a new feature or a change in up to three rounds: first the feature, then what the change can affect, then the full set. Reports each result with evidence on its steps. |

The skill is short on purpose. It tells the agent to read the guide at https://testcollab.com/agents.md and to follow one of two sections there:

- "Run a test plan with the MCP server", for a plan that exists.
- "Test a change in rounds", for a new feature or a change.

So the procedure has one source, and the skill does not go out of date when the procedure changes.

## Install

Claude Code (OpenCode reads the same folder):

```bash
curl -fsSL https://raw.githubusercontent.com/TCSoftInc/testcollab-agent-skills/main/install.sh | bash -s -- claude-code
```

Codex:

```bash
curl -fsSL https://raw.githubusercontent.com/TCSoftInc/testcollab-agent-skills/main/install.sh | bash -s -- codex
```

Hermes Agent:

```bash
curl -fsSL https://raw.githubusercontent.com/TCSoftInc/testcollab-agent-skills/main/install.sh | bash -s -- hermes
```

The installer copies one file, `SKILL.md`, into the skills folder of the agent:

| Agent | Folder |
|---|---|
| Claude Code, OpenCode | `~/.claude/skills/testcollab-qa/` |
| Codex | `~/.codex/skills/testcollab-qa/` |
| Hermes Agent | `~/.hermes/skills/software-development/testcollab-qa/` |

You can also copy the file by hand from `skills/testcollab-qa/<agent>/SKILL.md`.

## Use

Start the agent in the folder of your app and ask in plain words:

- "Run the test plan Smoke against http://localhost:3000."
- "The feature Withdraw claim is done. Test it in rounds."

## Test each feature in rounds (Claude Code)

Claude Code can keep a project skill with the name `verify` in `.claude/skills/verify/SKILL.md`. To make the rounds a part of that skill, add this block to the file:

```markdown
## TestCollab rounds

- Project: <project id>
- Rounds: core, impact
- Feature cases: <where they are, for example the suite with the name of the feature>
- Release: <release title, or none>

When the feature is done, download https://testcollab.com/agents.md with curl
and read the whole file. Then do the section "Test a change in rounds" with
these settings. Do it one time for the feature, not for each commit. Put the
summary of the rounds into the commit message.
```

Keep this block in the project, not in your personal skills folder. Its settings are for one project.

## Limits

- A pass from an agent says that each expected result was met. It does not say that the feature is right for the user. A person judges that.
- In the impact round, the agent chooses the test cases from the diff. It writes its reasons into the test plan, but it can miss a feature.
- Version 1.6.0 of the MCP server has no gate that stops a pipeline, no import of a result file, no build record, and no new run of a plan.

## License

MIT. See [LICENSE](LICENSE).
