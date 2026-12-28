# .NET 11 SDK from Microsoft's official image.
FROM mcr.microsoft.com/dotnet/sdk:11.0.101@sha256:d50f6bd1a60bcc7a16eb0ea542e5663a7ddba5308a35f106c53e5c4465873831 AS sdk

# ICU, built for Debian 13 to match Docker's built-in copilot sandbox.
FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979 AS build
RUN apt-get update && apt-get install -y --no-install-recommends libicu76=76.1-4

COPY --from=sdk /usr/share/dotnet /out/usr/share/dotnet

RUN set -eu; \
    test -f /out/usr/share/dotnet/dnx; \
    mkdir -p /out/usr/local/bin; \
    ln -s /usr/share/dotnet/dotnet /out/usr/local/bin/dotnet; \
    ln -s /usr/share/dotnet/dnx /out/usr/local/bin/dnx; \
    # Copy ONLY libicu into /out/usr/lib/<arch>-linux-gnu (never /out/lib or /out/bin!)
    for dir in /usr/lib/*-linux-gnu; do \
      mkdir -p "/out$dir"; \
      cp -a "$dir"/libicu*.so* "/out$dir"/; \
    done

# Mixin overlay: only the files added to the Copilot sandbox.
FROM scratch
COPY --from=build /out/ /
ENV DOTNET_ROOT=/usr/share/dotnet \
    DOTNET_NOLOGO=1 \
    DOTNET_CLI_TELEMETRY_OPTOUT=1