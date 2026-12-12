# confighub-skills

A Claude Code reference for the [full ConfigHub platform](https://docs.confighub.com/) and its CLI, `cub`. For app development, install the [ConfigHub mini plugin](https://github.com/confighubai/confighub-mini-plugin#readme) on its own.

ConfigHub changes quickly, so the plugin doesn't try to carry ConfigHub's behavior: `cub` does. Its one skill, `confighub-lookup`, sends the agent to `cub help agent`, `cub`'s overview for agents, which gives the rules for changing configuration safely and lists the help topics. The agent then reads the topic for its task and the help of each command it is about to run. The skill has the agent set `CONFIGHUB_AGENT=claude-code` on every `cub` command, so that ConfigHub records the changes it makes as an agent's and `cub`'s help is written for an agent. It keeps only the rules that are about how an agent works rather than about `cub`: one literal command per write, no untrusted text in arguments, and secrets kept out of the conversation.

The reference opens for platform commands and questions about shared resources, and the first time a session runs `cub`. For everyday app work it stays quiet.

`cub help agent` and the topics need `cub` v0.11.39 or later; the skill tells the agent to read `cub --help-overview` with an older one. The skill's commands were last checked against ConfigHub **v0.11.39**.

## Install or update

To look up CLI commands, put `cub` on `PATH`. Sign in to the relevant hub when working on shared resources. For local app setup and settings history, start with the [app plugin](https://github.com/confighubai/confighub-mini-plugin#readme). `kubectl`, `argocd` and `flux` are optional, for reading what is running. Helm onboarding needs the `cub-helm` plugin: `cub plugin install confighub/cub-helm`. Kubernetes guardrail packs come from the `cub-manage` plugin: `cub plugin install confighub/cub-manage`.

Install with these two commands:

```bash
claude plugin marketplace add https://github.com/confighub/confighub-skills
```

```bash
claude plugin install confighub-skills@confighub-skills
```

Update an existing installation with these two commands, then restart Claude Code:

```bash
claude plugin marketplace update confighub-skills
```

```bash
claude plugin update confighub-skills@confighub-skills
```

### Moving an older installation

Run `claude plugin marketplace list` and check which repository supplies `confighub`.

- If it points to `confighubai/confighub-mini-plugin`, keep it and use the install commands above to add the skills alongside it.
- If it points to `confighub/confighub-skills`, remove the old skills registration first. If the old plugin is installed, run `claude plugin uninstall --keep-data confighub-skills@confighub`. Then run `claude plugin marketplace remove confighub` and use the install commands above.

With both installed, `claude plugin list` shows `confighub@confighub` and `confighub-skills@confighub-skills` as enabled.

## How commands run

The skill grants no tool permissions (`allowed-tools: []`). The host's permission settings decide whether each command runs. The skill asks the agent to:

- submit each change as one command with literal arguments;
- say what the command will change first;
- read back what it did afterwards.

## Repository layout

```text
.claude-plugin/   plugin and marketplace manifests
hooks/            reminders for full ConfigHub platform questions and the first cub command of a session
skills/           the confighub-lookup skill
tools/            validation
```

## Validate

```bash
./tools/validate
```

It checks that:

- each skill's frontmatter names its directory and grants no tools;
- each `bash` block holds one command;
- the manifests and the hooks' output are valid JSON, and the hooks speak up when they should.

When `cub` is on `PATH`, or `CUB` names it, it also checks that each `cub` command the skill shows exists and takes the flags it is shown with. Commands of the `cub-helm` and `cub-manage` plugins are skipped when the plugin is not installed. Run it with the newest `cub` release after each ConfigHub release, and update the version above.

## Earlier skills

Up to version 0.4.5, this repository held fifteen task-specific skills (`confighub-core`, `cub-query`, `cub-mutate`, `release-publish`, `promote-release` and others), plus a compatibility apparatus that pinned them to one `cub` release. Version 0.5.0 replaced them with `confighub-lookup`. The knowledge they carried that is still true is now in `cub`'s help and the ConfigHub docs. Git history keeps them.
