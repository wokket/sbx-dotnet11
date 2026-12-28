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

## Published mixin

Releases are published as signed Docker Sandbox v3 mixin images:

``` bash
sbx run copilot --name your-name-here \
  --kit docker.io/wokket/sbx-dotnet11:v1.0.0 \
  /path/to/your/repo
```

Replace `v1.0.0` with the release you want. Release tags are immutable; use
the image digest instead of a tag when a fully reproducible environment is
required. Published images target `linux/amd64` and `linux/arm64`.

The release image includes BuildKit provenance and SBOM attestations and is
signed with keyless Sigstore. Verify the signature and provenance before use
when your environment requires supply-chain verification.
