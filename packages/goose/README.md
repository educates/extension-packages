# goose

The [goose](https://github.com/aaif-goose/goose) command line tool,
`goose`, version 1.63.0, for linux/amd64 and linux/arm64. goose is an AI
agent that works in the terminal with the model provider it is given.

## What it provides

- `goose` on `PATH` in every terminal.
- Bash completion for `goose` in every new terminal. When the session
  starts, a setup script writes the completion to
  `~/.local/share/goose/completion.bash` and adds one line sourcing it to
  `~/.bashrc`.
- A configuration file, `~/.config/goose/config.yaml`, which a setup script
  writes when the session starts, unless the session already has one.
  Without a configuration file, `goose` run with no command starts its
  first-time setup, even when the environment names a model provider.
- `goose`'s telemetry turned off. `goose` shares usage data only with
  consent, and asks for it until it has an answer. The configuration file
  gives that answer, and a setup script also sets
  `GOOSE_TELEMETRY_ENABLED=false` in the session's environment, which every
  terminal inherits and which overrides the file. A workshop that wants the
  telemetry on sets `GOOSE_TELEMETRY_ENABLED` in a setup script of its own,
  which runs after the package's.

The package holds only the command line tool, in its standard Linux build,
not the desktop application or the build with Vulkan support.

## Using it

The package needs Educates 4.0 or later. Declare it in the workshop
definition:

```yaml
spec:
  workshop:
    packages:
    - name: goose
      image: ghcr.io/educates/extension-packages/goose:1.63.0
```

An idle `goose session` uses about 250 MB of memory, which counts against
the workshop's memory limit, as do the commands and extensions it runs.

`goose` needs a model provider, which the package does not configure. A
workshop names one in the `GOOSE_PROVIDER` and `GOOSE_MODEL` environment
variables and supplies its API key, such as in `OPENAI_API_KEY`, or has
the workshop user run `goose configure`. The session must be able to reach
the provider. Where there is no system keyring, `goose configure` stores
the key in plain text in `~/.config/goose/secrets.yaml`.

By default `goose` runs the commands its model asks for without asking the
user first. A workshop that wants each one approved sets `GOOSE_MODE` to
`approve`.

`goose` also downloads a catalog of models from `https://models.dev` when
it runs, and has no setting that turns this off. It carries on without the
catalog when the download fails.
