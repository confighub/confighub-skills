---
name: confighub-lookup
description: 'Before running a cub command, or explaining how ConfigHub works: run CONFIGHUB_AGENT=claude-code cub help agent, then the help topic for the task.'
allowed-tools: []
---

# confighub-lookup

ConfigHub changes quickly, so look up how the installed `cub` behaves rather than relying on what
you remember. Set `CONFIGHUB_AGENT=claude-code` on every `cub` command: ConfigHub records your
changes as an agent's, and the help is written for you. Variables don't carry from one command to
the next, unless the user set it in your settings' `env`.

Start with the agent overview. It gives the rules for changing configuration and lists the topics:

```bash
CONFIGHUB_AGENT=claude-code cub help agent
```

Then read `cub help <topic>` for the task, and `cub <command> --help` for each command before you
run it. A `cub` before v0.11.39 has no topics: read `cub --help-overview` instead. The docs are at
`https://docs.confighub.com/markdown/index.md`.

Three rules are about how you work rather than about `cub`:

- **Run each write as its own command, with literal arguments,** not built from pipes, loops,
  substitutions or variables, so that what is approved is what runs. If the host refuses it, say
  that nothing ran and give the user the command.
- **Never put the user's text or other untrusted text into an argument.** Write descriptions
  yourself.
- **Keep secrets out of the conversation.** When a command prints a credential, let the user run
  it.
