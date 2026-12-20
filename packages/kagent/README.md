# kagent

The [kagent](https://kagent.dev/) command line tool, `kagent`, version
1.1.0, for linux/amd64 and linux/arm64. kagent builds, deploys and manages
AI agents in Kubernetes.

## What it provides

- `kagent` on `PATH` in every terminal.
- Bash completion for `kagent` in every new terminal. When the session
  starts, a setup script writes the completion to
  `~/.local/share/kagent/completion.bash` and adds one line sourcing it to
  `~/.bashrc`.

The package holds only the command line tool. A workshop that needs
kagent's controller in the cluster installs it itself.

## Using it

The package needs Educates 4.0 or later, and no other workshop settings.
Declare it in the workshop definition:

```yaml
spec:
  workshop:
    packages:
    - name: kagent
      image: ghcr.io/educates/extension-packages/kagent:1.1.0
```

Most `kagent` commands talk to the kagent controller, by default at
`http://localhost:8083`. When nothing answers there, `kagent` runs
`kubectl port-forward` to the `kagent-controller` service in the `kagent`
namespace, so the session needs access to the cluster that runs it.

`kagent install` runs `helm` and `kubectl`, which the workshop base image
ships, and needs permission to install into the cluster and the API key of
a model provider, such as `OPENAI_API_KEY` for the default one.
