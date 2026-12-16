---
title: goose
---

The goose package puts the goose AI agent's command line tool, `goose`, on
`PATH`, and sets up its bash completion, writes its configuration file and
turns off its telemetry when the session starts.

## Running the tool

Run `goose` to print its version, which needs no model provider:

```terminal:execute
command: |-
  goose --version
```

It should print `1.63.0`.

Check that the package turned off `goose`'s telemetry:

```terminal:execute
command: |-
  echo "GOOSE_TELEMETRY_ENABLED=$GOOSE_TELEMETRY_ENABLED"
```

It should print `GOOSE_TELEMETRY_ENABLED=false`.

Check that the package wrote `goose`'s configuration file:

```terminal:execute
command: |-
  cat ~/.config/goose/config.yaml
```

It should print `GOOSE_TELEMETRY_ENABLED: false`. Then run `goose` with no
command:

```terminal:execute
command: |-
  goose
```

It should print that no provider is configured, and not ask whether to
share usage data.

## Completion in a new terminal

When the session started, the package's setup script wrote the completion
for `goose` to `~/.local/share/goose/completion.bash`, and added a line
sourcing it to `~/.bashrc`:

```terminal:execute
command: |-
  grep -n /goose/ ~/.bashrc
```

There should be exactly one such line, which every new terminal runs. Open
a new terminal:

```dashboard:reload-dashboard
name: goose
url: terminal:goose
```

Check that the new terminal has the completion for `goose`:

```terminal:execute
command: |-
  complete -p goose
session: goose
```

It should print a `complete` command ending in `goose`. To see the
completion at work, type `goose` and a space in that terminal and press
Tab twice: bash lists the commands of `goose`.
