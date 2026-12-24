# Copilot CLI sandbox with .NET 11

A v3 kit layered on Docker's built-in `copilot` sandbox (Debian 13).

You need a current `sbx` and Docker to build the local kit. Kits are Early Access, so the format may change.

## What you get

- .NET 11 SDK
- Network access for NuGet restore and package search
- dotnet/skills plugins: dotnet, dotnet11, dotnet-msbuild, dotnet-nuget, dotnet-test
- [AmazingMCP](https://github.com/remleo/AmazingMCP) for richer code semantics
- [Squad](https://github.github.io/squad/)

## Run

From the folder containing `dotnet11/`:

If you've never used `sbx` before you'll need to auth to gihub and set the auth token as a sbx secret:
``` bash
    sbx login
    gh login
    sbx secret set github --command 'gh auth token'
    sbx secret set copilot --command 'gh auth token'
```

To create the sandbox:
``` bash
    sbx run copilot --name your-name-here --kit ./dotnet11 /path/to/your/repo
```

You can monitor the logs and tweak network policies from inside `sbx`, or using `sbx policy log your-sandbox-name-here`

`--kit` applies only when a sandbox is created. After editing the kit:
``` bash
    sbx rm dotnet11
``` 
and recreate to trigger a re-read of the kit files
