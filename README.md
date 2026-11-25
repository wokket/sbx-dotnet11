# Copilot CLI sandbox with .NET 11

A v3 mixin kit layered on Docker's built-in `copilot` sandbox (Debian 13).

You need a current `sbx` (v3 kits need 0.45 or later) and Docker with Buildx
to build the local kit. Kits are Early Access, so the format may change.

## What you get

- .NET 11 SDK
- Network access for NuGet restore and package search
- dotnet/skills plugins: dotnet, dotnet11, dotnet-msbuild, dotnet-nuget, dotnet-test
- [AmazingMCP](https://github.com/remleo/AmazingMCP) for richer code semantics

## Run

From the folder containing `dotnet11/`:

If you've never used `sbx` before:
``` bash
    sbx login
    sbx secret set github --command 'gh auth token'
```

To create the sandbox:
``` bash
    sbx run copilot --name your-name-here --kit ./dotnet11 /path/to/your/repo
```

You can monitor the logs and tweak network policies from inside `sbx`, or using `sbx policy log your-sandbox-name-here`

Approve the kit's permission request if prompted.
If Copilot says you aren't authorised, also store a Copilot token (a
fine-grained token with the "Copilot Requests" permission), then recreate:
``` bash
    sbx secret set copilot
```

`--kit` applies only when a sandbox is created. After editing the kit:

    sbx rm dotnet11


