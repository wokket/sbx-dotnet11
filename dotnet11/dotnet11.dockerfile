ARG DOTNET_SDK_TAG=11.0

# .NET 11 SDK from Microsoft's official image.
FROM mcr.microsoft.com/dotnet/sdk:${DOTNET_SDK_TAG} AS sdk

# .NET 10 (LTS) runtimes, so net10.0 apps, tests and tools can run.
# Delete this stage and its COPY below if you only need .NET 11.
#FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS net10

# ICU, built for Debian 13 to match Docker's built-in copilot sandbox.
FROM debian:trixie-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends libicu76
COPY --from=sdk /usr/share/dotnet /out/usr/share/dotnet
RUN set -eu; \
    test -f /out/usr/share/dotnet/dnx; \
    mkdir -p /out/usr/local/bin; \
    ln -s /usr/share/dotnet/dotnet /out/usr/local/bin/dotnet; \
    ln -s /usr/share/dotnet/dnx /out/usr/local/bin/dnx; \
    ln -s usr/lib /out/lib; \
    for dir in /usr/lib/*-linux-gnu; do \
      mkdir -p "/out$dir"; cp -a "$dir"/*.so* "/out$dir"/; \
    done; \
    for file in /lib/ld-linux* /lib64/ld-linux*; do \
      if [ -e "$file" ]; then \
        mkdir -p "/out$(dirname "$file")"; \
        cp -a "$file" "/out$(dirname "$file")/"; \
      fi; \
    done; \
    for file in /bin/dash /bin/sh /usr/bin/cut /usr/bin/dirname /usr/bin/pwd /usr/bin/readlink /usr/bin/tail; do \
      mkdir -p "/out$(dirname "$file")"; \
      cp -a "$file" "/out$file"; \
    done

# Mixin overlay: only the files added to the Copilot sandbox.
FROM scratch
COPY --from=build /out/ /
ENV DOTNET_ROOT=/usr/share/dotnet \
    DOTNET_NOLOGO=1 \
    DOTNET_CLI_TELEMETRY_OPTOUT=1
