---
title: kagent
---

The kagent package puts the kagent command line tool, `kagent`, on `PATH`,
and sets up its bash completion when the session starts.

## Running the tool

Run `kagent` to print its version, which needs no kagent controller:

```terminal:execute
command: |-
  kagent version --client
```

It should print a line of JSON with `"kagent_version":"1.1.0"`.

## Completion in a new terminal

When the session started, the package's setup script wrote the completion
for `kagent` to `~/.local/share/kagent/completion.bash`, and added a line
sourcing it to `~/.bashrc`:

```terminal:execute
command: |-
  grep -n kagent ~/.bashrc
```

There should be exactly one such line, which every new terminal runs. Open
a new terminal:

```dashboard:reload-dashboard
name: kagent
url: terminal:kagent
```

Check that the new terminal has the completion for `kagent`:

```terminal:execute
command: |-
  complete -p kagent
session: kagent
```

It should print a `complete` command ending in `kagent`. To see the
completion at work, type `kagent` and a space in that terminal and press
Tab twice: bash lists the commands of `kagent`.
